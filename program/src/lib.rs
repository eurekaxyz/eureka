//! Eureka launch program, stage 3.
//!
//! One theorem, one coin, and nothing on trust that can be on chain:
//! - the open list of problems (unsolved problems already stated in Lean) is a Merkle root the admin may replace
//!   as problems are added or dropped; a problem is registered, by anyone, only with a proof that it is in the
//!   current list, and once registered its statements can never change;
//! - an author commits a hash of the proof (tied to his wallet) from his own wallet;
//! - a claim stands once 2 of 3 independent checkers sign the same verdict on that commit; votes for "true" and for
//!   "false" are counted apart, so one checker who is wrong or hostile cannot stop the other two;
//! - an earlier commit with its own 2-of-3 verdict replaces a later one; while an earlier commit is still being
//!   checked, a checker holds the later claim's launch back (for a limited time);
//! - a commit withdrawn by the mathematicians never comes back; one that was only replaced does, as next in line;
//! - then the objection window (set at init; Eureka uses 60 minutes): any checker (their agents do it by themselves
//!   for every objection) or mathematician pauses the clock, 2 of 3 mathematicians decide to withdraw the claim or
//!   let the clock run on;
//! - launch opens a twentieth of the window later (3 minutes for 60), so an objection sent in the last second can
//!   still stop the clock; then anyone may launch: the coin's mint is a PDA of this program (seeds "mint", id), the
//!   Meteora DBC pool (paired with SOL) is created by a CPI and the creator role goes to the author.

use solana_account_info::{next_account_info, AccountInfo};
use solana_clock::Clock;
use solana_cpi::invoke_signed;
use solana_instruction::{AccountMeta, Instruction};
use solana_msg::msg;
use solana_program_error::{ProgramError, ProgramResult};
use solana_pubkey::Pubkey;
use solana_rent::Rent;
use solana_sdk_ids::system_program;
use solana_sysvar::Sysvar;
use solana_sha256_hasher::hashv;

#[cfg(not(feature = "no-entrypoint"))]
solana_program_entrypoint::entrypoint!(process_instruction);

#[cfg(all(feature = "custom-panic", target_os = "solana", not(feature = "no-entrypoint")))]
#[no_mangle]
fn custom_panic(_info: &core::panic::PanicInfo<'_>) {
    msg!("eureka: panic");
}

pub const DBC_PROGRAM_ID: Pubkey = Pubkey::from_str_const("dbcij3LWUppWqq96dh6gJWwBifmcGfLSB5D4DuSMaqN");
pub const UPGRADEABLE_LOADER_ID: Pubkey = Pubkey::from_str_const("BPFLoaderUpgradeab1e11111111111111111111111");
pub const NATIVE_MINT: Pubkey = Pubkey::from_str_const("So11111111111111111111111111111111111111112");

/// sha256("global:<name>")[..8] of the DBC instructions used here
const DBC_INIT_SPL: [u8; 8] = [140, 85, 215, 176, 102, 54, 104, 79];
const DBC_TRANSFER_CREATOR: [u8; 8] = [20, 7, 169, 33, 58, 147, 166, 33];

pub const CONFIG_SEED: &[u8] = b"config";
pub const PROBLEM_SEED: &[u8] = b"problem";
pub const COMMIT_SEED: &[u8] = b"commit";
pub const VERDICT_SEED: &[u8] = b"verdict";
pub const RULING_SEED: &[u8] = b"ruling";
pub const MINT_SEED: &[u8] = b"mint";
pub const CREATOR_SEED: &[u8] = b"creator";

/// config: tag | admin | DBC config | checkers[3] | mathematicians[3] | list root | objection seconds i64 | bump
pub const CONFIG_TAG: &[u8; 8] = b"EUCONFG2";
const C_ADMIN: usize = 8;
const C_DBC: usize = 40;
const C_CHECKERS: usize = 72;
const C_MATHS: usize = 168;
const C_ROOT: usize = 264;
const C_WINDOW: usize = 296;
const C_BUMP: usize = 304;
pub const CONFIG_LEN: usize = C_BUMP + 1;

/// problem: tag | id | statement "true" hash | statement "false" hash | kind u8 (0: open list) | status u8 | side u8 |
/// round u16 | author | commit | commit time i64 | ready at i64 | paused at i64 | name | symbol | uri | bump
pub const PROBLEM_TAG: &[u8; 8] = b"EUPROBL2";
const P_ID: usize = 8;
pub const P_LEVEL: usize = 104;
const P_STATUS: usize = 105;
pub const P_SIDE: usize = 106;
const P_ROUND: usize = 107;
const P_AUTHOR: usize = 109;
const P_COMMIT: usize = 141;
const P_CTIME: usize = 173;
const P_READY: usize = 181;
const P_PAUSED: usize = 189;
const P_NAME: usize = 197;
const P_SYMBOL: usize = P_NAME + 33;
const P_URI: usize = P_SYMBOL + 11;
const P_BUMP: usize = P_URI + 201;
pub const PROBLEM_LEN: usize = P_BUMP + 1;
pub const OPEN: u8 = 0;
pub const CLAIMED: u8 = 1;
pub const LAUNCHED: u8 = 2;
/// an upheld objection closed the problem: wrong statement, or already proved elsewhere
pub const CLOSED: u8 = 3;

/// commit (seeds: "commit", author, hash): tag | hash | problem id | author | time i64 | name | symbol | uri | bump
pub const COMMIT_TAG: &[u8; 8] = b"EUCOMMT2";
const K_HASH: usize = 8;
const K_ID: usize = 40;
const K_AUTHOR: usize = 72;
const K_TIME: usize = 104;
const K_NAME: usize = 112;
const K_BUMP: usize = K_NAME + 33 + 11 + 201;
pub const COMMIT_LEN: usize = K_BUMP + 1;

/// verdict on a commit (seeds: "verdict", commit record): tag | commit hash | votes for "false" (bits) | votes for "true" (bits) |
/// withdrawn u8 | bump. Each checker votes once; two votes on the same side are a verdict.
pub const VERDICT_TAG: &[u8; 8] = b"EUVERDT3";
const V_VOTES: usize = 40; // + side
const V_WITHDRAWN: usize = 42;
pub const VERDICT_LEN: usize = 8 + 32 + 4;

/// ruling on one objection round: tag | problem id | round u16 | reopen votes | reject votes | close votes (bits) | bump
pub const RULING_TAG: &[u8; 8] = b"EURULNG2";
pub const RULING_LEN: usize = 8 + 32 + 2 + 4;

pub const INIT_TAG: &[u8; 8] = b"eu:init_";
pub const LIST_TAG: &[u8; 8] = b"eu:list_";
pub const PROBLEM_IX_TAG: &[u8; 8] = b"eu:probl";
pub const COMMIT_IX_TAG: &[u8; 8] = b"eu:commt";
pub const APPROVE_TAG: &[u8; 8] = b"eu:apprv";
pub const PAUSE_TAG: &[u8; 8] = b"eu:pause";
pub const HOLD_TAG: &[u8; 8] = b"eu:hold_";
pub const RULE_TAG: &[u8; 8] = b"eu:rule_";
pub const LAUNCH_TAG: &[u8; 8] = b"eu:launc";

#[repr(u32)]
pub enum EurekaError {
    BadConfig = 1,
    NotAdmin = 2,
    BadAccount = 3,
    BadInput = 4,
    AlreadyInitialized = 5,
    NotUpgradeAuthority = 6,
    AlreadyRegistered = 7,
    AlreadyLaunched = 8,
    TooEarly = 9,
    WrongAuthor = 10,
    WrongDbcConfig = 11,
    WrongMint = 12,
    NotChecker = 13,
    NotMathematician = 14,
    AlreadyVoted = 15,
    Withdrawn = 16,
    LaterCommit = 17,
    NotClaimed = 18,
    NotPaused = 19,
    ListUnchanged = 20,
    ListNotSet = 21,
    NotInList = 22,
    WrongProblem = 23,
    Paused = 24,
    WindowOver = 25,
    Closed = 26,
    NothingToHoldFor = 27,
}
impl From<EurekaError> for ProgramError {
    fn from(e: EurekaError) -> Self { ProgramError::Custom(e as u32) }
}

fn bytes<const N: usize>(d: &[u8], o: usize) -> Option<[u8; N]> {
    d.get(o..o.checked_add(N)?)?.try_into().ok()
}
fn rd32(d: &[u8], o: usize) -> Result<Pubkey, ProgramError> {
    bytes::<32>(d, o).map(Pubkey::new_from_array).ok_or(ProgramError::InvalidAccountData)
}
fn rd_i64(d: &[u8], o: usize) -> Result<i64, ProgramError> {
    bytes::<8>(d, o).map(i64::from_le_bytes).ok_or(ProgramError::InvalidAccountData)
}
fn wr(d: &mut [u8], o: usize, src: &[u8]) -> ProgramResult {
    let end = o.checked_add(src.len()).ok_or(ProgramError::InvalidAccountData)?;
    let dst = d.get_mut(o..end).ok_or(ProgramError::InvalidAccountData)?;
    for (a, b) in dst.iter_mut().zip(src) {
        *a = *b;
    }
    Ok(())
}
/// a length-prefixed string field: len u8 | bytes padded to `cap`
fn rd_str(d: &[u8], o: usize, cap: usize) -> Result<&[u8], ProgramError> {
    let len = *d.get(o).ok_or(ProgramError::InvalidAccountData)? as usize;
    if len > cap {
        return Err(ProgramError::InvalidAccountData);
    }
    d.get(o + 1..o + 1 + len).ok_or(ProgramError::InvalidAccountData)
}
fn now() -> Result<i64, ProgramError> {
    Ok(Clock::get()?.unix_timestamp)
}
fn count(bits: u8) -> u32 {
    bits.count_ones()
}

pub fn process_instruction(program_id: &Pubkey, accounts: &[AccountInfo], data: &[u8]) -> ProgramResult {
    let tag = &bytes::<8>(data, 0).ok_or(ProgramError::InvalidInstructionData)?;
    let rest = data.get(8..).unwrap_or(&[]);
    match tag {
        t if t == INIT_TAG => init_config(program_id, accounts, rest),
        t if t == LIST_TAG => set_list(program_id, accounts, rest),
        t if t == PROBLEM_IX_TAG => register_problem(program_id, accounts, rest),
        t if t == COMMIT_IX_TAG => commit(program_id, accounts, rest),
        t if t == APPROVE_TAG => approve(program_id, accounts, rest),
        t if t == PAUSE_TAG => pause(program_id, accounts),
        t if t == HOLD_TAG => hold(program_id, accounts),
        t if t == RULE_TAG => rule(program_id, accounts, rest),
        t if t == LAUNCH_TAG => launch(program_id, accounts, &bytes::<32>(rest, 0).ok_or(ProgramError::InvalidInstructionData)?),
        _ => Err(ProgramError::InvalidInstructionData),
    }
}

fn rent_exempt(len: usize) -> Result<u64, ProgramError> {
    #[allow(deprecated)]
    let r = Rent::get()?;
    #[allow(deprecated)]
    let base = (128 + len as u64) * r.lamports_per_byte_year;
    #[allow(deprecated)]
    Ok(if r.exemption_threshold.to_bits() == 1.0f64.to_bits() { base } else { base * 2 })
}

fn system_ix(keys: &[&Pubkey], signers: usize, parts: &[&[u8]]) -> Instruction {
    Instruction {
        program_id: system_program::ID,
        accounts: keys.iter().enumerate().map(|(i, k)| AccountMeta::new(**k, i < signers)).collect(),
        data: parts.concat(),
    }
}

/// Creates a PDA owned by this program (also when someone sent lamports to its address first).
fn create_pda<'a>(program_id: &Pubkey, payer: &AccountInfo<'a>, target: &AccountInfo<'a>, len: usize, seeds: &[&[u8]]) -> ProgramResult {
    let rent = rent_exempt(len)?;
    let have = target.try_lamports()?;
    let space = (len as u64).to_le_bytes();
    if have == 0 {
        let ix = system_ix(&[payer.key, target.key], 2, &[&0u32.to_le_bytes(), &rent.to_le_bytes(), &space, program_id.as_ref()]);
        return invoke_signed(&ix, &[payer.clone(), target.clone()], &[seeds]);
    }
    if *target.owner != system_program::ID || !target.try_data_is_empty()? {
        return Err(EurekaError::BadAccount.into());
    }
    if have < rent {
        let ix = system_ix(&[payer.key, target.key], 1, &[&2u32.to_le_bytes(), &(rent - have).to_le_bytes()]);
        solana_cpi::invoke(&ix, &[payer.clone(), target.clone()])?;
    }
    invoke_signed(&system_ix(&[target.key], 1, &[&8u32.to_le_bytes(), &space]), &[target.clone()], &[seeds])?;
    invoke_signed(&system_ix(&[target.key], 1, &[&1u32.to_le_bytes(), program_id.as_ref()]), &[target.clone()], &[seeds])
}

fn upgrade_authority(program_id: &Pubkey, program_data: &AccountInfo) -> Result<Option<Pubkey>, ProgramError> {
    let (expected, _) = Pubkey::find_program_address(&[program_id.as_ref()], &UPGRADEABLE_LOADER_ID);
    if *program_data.key != expected || *program_data.owner != UPGRADEABLE_LOADER_ID {
        return Err(EurekaError::BadAccount.into());
    }
    let d = program_data.try_borrow_data()?;
    if d.len() < 45 || d.get(..4) != Some(&[3u8, 0, 0, 0][..]) {
        return Err(EurekaError::BadAccount.into());
    }
    Ok(if d.get(12) == Some(&1) { Some(rd32(&d, 13)?) } else { None })
}

struct Config {
    admin: Pubkey,
    dbc_config: Pubkey,
    checkers: [Pubkey; 3],
    maths: [Pubkey; 3],
    root: [u8; 32],
    window: i64,
}
impl Config {
    /// between the end of the objections and the launch: time for the last objection to reach the chain
    fn grace(&self) -> i64 { self.window / 20 }
    /// one hold keeps the launch closed for this long (15 minutes for 60)
    fn hold_step(&self) -> i64 { self.window / 4 }
    /// and no hold reaches further than this after the earlier commit it is for (6 hours for 60 minutes)
    fn hold_most(&self) -> i64 { self.window.saturating_mul(6) }
}

fn load_config(program_id: &Pubkey, config: &AccountInfo) -> Result<Config, ProgramError> {
    let d = config.try_borrow_data()?;
    if config.owner != program_id || d.len() < CONFIG_LEN || d.get(..8) != Some(&CONFIG_TAG[..]) {
        return Err(EurekaError::BadConfig.into());
    }
    let bump = *d.get(C_BUMP).ok_or(EurekaError::BadConfig)?;
    if Pubkey::create_program_address(&[CONFIG_SEED, &[bump]], program_id).ok() != Some(*config.key) {
        return Err(EurekaError::BadConfig.into());
    }
    let three = |o: usize| -> Result<[Pubkey; 3], ProgramError> { Ok([rd32(&d, o)?, rd32(&d, o + 32)?, rd32(&d, o + 64)?]) };
    Ok(Config {
        admin: rd32(&d, C_ADMIN)?,
        dbc_config: rd32(&d, C_DBC)?,
        checkers: three(C_CHECKERS)?,
        maths: three(C_MATHS)?,
        root: bytes::<32>(&d, C_ROOT).ok_or(EurekaError::BadConfig)?,
        window: rd_i64(&d, C_WINDOW)?,
    })
}

/// the voter's bit in a 2-of-3 set, if the key is in it and signed
fn member(set: &[Pubkey; 3], who: &AccountInfo) -> Option<u8> {
    if !who.is_signer {
        return None;
    }
    set.iter().position(|k| k == who.key).map(|i| 1u8 << i)
}

/// Accounts: config (w), upgrade authority (signer, pays), program data, system program.
/// Data: admin | DBC config | checkers[3] | mathematicians[3] | objection window seconds i64
fn init_config(program_id: &Pubkey, accounts: &[AccountInfo], data: &[u8]) -> ProgramResult {
    let it = &mut accounts.iter();
    let config = next_account_info(it)?;
    let authority = next_account_info(it)?;
    let program_data = next_account_info(it)?;
    let _system = next_account_info(it)?;
    if !authority.is_signer || upgrade_authority(program_id, program_data)? != Some(*authority.key) {
        return Err(EurekaError::NotUpgradeAuthority.into());
    }
    let body = data.get(..64 + 192 + 8).ok_or(EurekaError::BadInput)?;
    // six distinct keys: a checker cannot also be a mathematician, nobody holds two seats
    let keys: Vec<&[u8]> = body[64..256].chunks(32).collect();
    for i in 0..keys.len() {
        if keys[i] == [0u8; 32] || keys[i + 1..].contains(&keys[i]) {
            return Err(EurekaError::BadInput.into());
        }
    }
    if rd_i64(body, 256)? <= 0 {
        return Err(EurekaError::BadInput.into());
    }
    let (expected, bump) = Pubkey::find_program_address(&[CONFIG_SEED], program_id);
    if *config.key != expected {
        return Err(EurekaError::BadConfig.into());
    }
    if !config.try_data_is_empty()? {
        return Err(EurekaError::AlreadyInitialized.into());
    }
    create_pda(program_id, authority, config, CONFIG_LEN, &[CONFIG_SEED, &[bump]])?;
    let mut d = config.try_borrow_mut_data()?;
    wr(&mut d, 0, CONFIG_TAG)?;
    wr(&mut d, C_ADMIN, &body[..256])?; // admin | dbc | checkers | maths
    wr(&mut d, C_WINDOW, &body[256..264])?;
    wr(&mut d, C_BUMP, &[bump])?;
    msg!("eureka: config created");
    Ok(())
}

/// Accounts: config (w), admin (signer). Data: Merkle root of the open problem list.
/// The admin replaces it when problems are added or dropped; problems already registered keep their statements.
fn set_list(program_id: &Pubkey, accounts: &[AccountInfo], data: &[u8]) -> ProgramResult {
    let it = &mut accounts.iter();
    let config = next_account_info(it)?;
    let admin = next_account_info(it)?;
    let cfg = load_config(program_id, config)?;
    if !admin.is_signer || *admin.key != cfg.admin {
        return Err(EurekaError::NotAdmin.into());
    }
    let root = bytes::<32>(data, 0).ok_or(EurekaError::BadInput)?;
    if root == [0u8; 32] {
        return Err(EurekaError::BadInput.into());
    }
    if root == cfg.root {
        return Err(EurekaError::ListUnchanged.into());
    }
    wr(&mut config.try_borrow_mut_data()?, C_ROOT, &root)?;
    msg!("eureka: problem list updated");
    Ok(())
}

/// leaf = sha256(0x00 | id | statement true | statement false | kind); node = sha256(0x01 | low | high)
fn merkle_ok(root: &[u8; 32], leaf_body: &[u8], proof: &[u8]) -> bool {
    let mut h = hashv(&[&[0u8], leaf_body]).to_bytes();
    for sib in proof.chunks_exact(32) {
        h = if h.as_slice() <= sib { hashv(&[&[1u8], &h, sib]) } else { hashv(&[&[1u8], sib, &h]) }.to_bytes();
    }
    h == *root
}

/// Accounts: config, payer (signer), problem record (w), system program.
/// Data: id | statement true hash | statement false hash | kind u8 | proof nodes (32 each)
fn register_problem(program_id: &Pubkey, accounts: &[AccountInfo], data: &[u8]) -> ProgramResult {
    let it = &mut accounts.iter();
    let config = next_account_info(it)?;
    let payer = next_account_info(it)?;
    let record = next_account_info(it)?;
    let _system = next_account_info(it)?;
    let cfg = load_config(program_id, config)?;
    if cfg.root == [0u8; 32] {
        return Err(EurekaError::ListNotSet.into());
    }
    let leaf = data.get(..97).ok_or(EurekaError::BadInput)?;
    let proof = &data[97..];
    if proof.len() % 32 != 0 || proof.len() > 32 * 20 || !merkle_ok(&cfg.root, leaf, proof) {
        return Err(EurekaError::NotInList.into());
    }
    let id = &leaf[..32];
    let (expected, bump) = Pubkey::find_program_address(&[PROBLEM_SEED, id], program_id);
    if *record.key != expected {
        return Err(EurekaError::BadAccount.into());
    }
    if !record.try_data_is_empty()? {
        return Err(EurekaError::AlreadyRegistered.into());
    }
    create_pda(program_id, payer, record, PROBLEM_LEN, &[PROBLEM_SEED, id, &[bump]])?;
    let mut d = record.try_borrow_mut_data()?;
    wr(&mut d, 0, PROBLEM_TAG)?;
    wr(&mut d, P_ID, leaf)?; // id | true | false | kind
    wr(&mut d, P_BUMP, &[bump])?;
    msg!("eureka: problem registered");
    Ok(())
}

fn check_problem<'a>(program_id: &Pubkey, record: &AccountInfo<'a>) -> Result<[u8; 32], ProgramError> {
    let d = record.try_borrow_data()?;
    if record.owner != program_id || d.len() < PROBLEM_LEN || d.get(..8) != Some(&PROBLEM_TAG[..]) {
        return Err(EurekaError::BadAccount.into());
    }
    let id = bytes::<32>(&d, P_ID).ok_or(EurekaError::BadAccount)?;
    let bump = *d.get(P_BUMP).ok_or(EurekaError::BadAccount)?;
    if Pubkey::create_program_address(&[PROBLEM_SEED, &id, &[bump]], program_id).ok() != Some(*record.key) {
        return Err(EurekaError::BadAccount.into());
    }
    Ok(id)
}

/// Accounts: config, author (signer, pays), commit record (w), problem record, system program.
/// Data: hash (sha256 of proof | wallet | salt) | problem id | name (len + 32) | symbol (len + 10) | uri (len + 200)
fn commit(program_id: &Pubkey, accounts: &[AccountInfo], data: &[u8]) -> ProgramResult {
    let it = &mut accounts.iter();
    let config = next_account_info(it)?;
    let author = next_account_info(it)?;
    let record = next_account_info(it)?;
    let problem = next_account_info(it)?;
    let _system = next_account_info(it)?;
    load_config(program_id, config)?;
    if !author.is_signer {
        return Err(EurekaError::WrongAuthor.into());
    }
    const BODY: usize = 32 + 32 + 33 + 11 + 201;
    let body = data.get(..BODY).ok_or(EurekaError::BadInput)?;
    let (hash, id) = (&body[..32], &body[32..64]);
    let (name, symbol, uri) = (rd_str(body, 64, 32)?, rd_str(body, 97, 10)?, rd_str(body, 108, 200)?);
    if name.is_empty() || symbol.is_empty() || uri.len() < 9 || uri.get(..8) != Some(&b"https://"[..]) {
        return Err(EurekaError::BadInput.into());
    }
    if check_problem(program_id, problem)? != id {
        return Err(EurekaError::WrongProblem.into());
    }
    match problem.try_borrow_data()?.get(P_STATUS) {
        Some(&LAUNCHED) => return Err(EurekaError::AlreadyLaunched.into()),
        Some(&CLOSED) => return Err(EurekaError::Closed.into()),
        _ => {}
    }
    // seeded by the author too: copying someone's hash cannot block his commit
    let (expected, bump) = Pubkey::find_program_address(&[COMMIT_SEED, author.key.as_ref(), hash], program_id);
    if *record.key != expected {
        return Err(EurekaError::BadAccount.into());
    }
    if !record.try_data_is_empty()? {
        return Err(EurekaError::AlreadyRegistered.into());
    }
    create_pda(program_id, author, record, COMMIT_LEN, &[COMMIT_SEED, author.key.as_ref(), hash, &[bump]])?;
    let mut d = record.try_borrow_mut_data()?;
    wr(&mut d, 0, COMMIT_TAG)?;
    wr(&mut d, K_HASH, &body[..64])?; // hash | id
    wr(&mut d, K_AUTHOR, author.key.as_ref())?;
    wr(&mut d, K_TIME, &now()?.to_le_bytes())?;
    wr(&mut d, K_NAME, &body[64..])?; // name | symbol | uri
    wr(&mut d, K_BUMP, &[bump])?;
    msg!("eureka: commit recorded");
    Ok(())
}

struct Commit {
    hash: [u8; 32],
    id: [u8; 32],
    author: Pubkey,
    time: i64,
    /// name | symbol | uri
    meta: Vec<u8>,
}
fn load_commit(program_id: &Pubkey, record: &AccountInfo) -> Result<Commit, ProgramError> {
    let d = record.try_borrow_data()?;
    if record.owner != program_id || d.len() < COMMIT_LEN || d.get(..8) != Some(&COMMIT_TAG[..]) {
        return Err(EurekaError::BadAccount.into());
    }
    let hash = bytes::<32>(&d, K_HASH).ok_or(EurekaError::BadAccount)?;
    let author = rd32(&d, K_AUTHOR)?;
    let bump = *d.get(K_BUMP).ok_or(EurekaError::BadAccount)?;
    if Pubkey::create_program_address(&[COMMIT_SEED, author.as_ref(), &hash, &[bump]], program_id).ok() != Some(*record.key) {
        return Err(EurekaError::BadAccount.into());
    }
    Ok(Commit { hash, id: bytes::<32>(&d, K_ID).ok_or(EurekaError::BadAccount)?, author, time: rd_i64(&d, K_TIME)?, meta: d[K_NAME..K_BUMP].to_vec() })
}

/// Accounts: config, checker (signer, pays), verdict record (w), commit record, problem record (w), system program.
/// Data: side u8 (1 = the statement is true, 0 = it is false). The second vote on the same side applies the verdict.
/// A checker who has voted may send it again: that changes no vote, it only gives the problem back to a commit that
/// had its two votes and lost the problem to an earlier commit which was withdrawn since.
fn approve(program_id: &Pubkey, accounts: &[AccountInfo], data: &[u8]) -> ProgramResult {
    let it = &mut accounts.iter();
    let config = next_account_info(it)?;
    let checker = next_account_info(it)?;
    let verdict = next_account_info(it)?;
    let commit_rec = next_account_info(it)?;
    let problem = next_account_info(it)?;
    let _system = next_account_info(it)?;
    let cfg = load_config(program_id, config)?;
    let bit = member(&cfg.checkers, checker).ok_or(EurekaError::NotChecker)?;
    let side = *data.first().ok_or(EurekaError::BadInput)?;
    if side > 1 {
        return Err(EurekaError::BadInput.into());
    }
    let c = load_commit(program_id, commit_rec)?;
    if check_problem(program_id, problem)? != c.id {
        return Err(EurekaError::WrongProblem.into());
    }
    // the vote
    let (expected, vbump) = Pubkey::find_program_address(&[VERDICT_SEED, commit_rec.key.as_ref()], program_id);
    if *verdict.key != expected {
        return Err(EurekaError::BadAccount.into());
    }
    if verdict.try_data_is_empty()? {
        create_pda(program_id, checker, verdict, VERDICT_LEN, &[VERDICT_SEED, commit_rec.key.as_ref(), &[vbump]])?;
        let mut d = verdict.try_borrow_mut_data()?;
        wr(&mut d, 0, VERDICT_TAG)?;
        wr(&mut d, 8, &c.hash)?;
        wr(&mut d, V_VOTES, &[0, 0, 0, vbump])?;
    } else if verdict.owner != program_id || verdict.try_borrow_data()?.get(..8) != Some(&VERDICT_TAG[..]) {
        return Err(EurekaError::BadAccount.into());
    }
    let (again, votes) = {
        let mut d = verdict.try_borrow_mut_data()?;
        if d[V_WITHDRAWN] != 0 {
            return Err(EurekaError::Withdrawn.into());
        }
        let again = (d[V_VOTES] | d[V_VOTES + 1]) & bit != 0;
        if !again {
            d[V_VOTES + side as usize] |= bit;
        }
        (again, count(d[V_VOTES + side as usize]))
    };
    let mut d = problem.try_borrow_mut_data()?;
    // the commit that holds the problem (or launched on it) already: a third vote is only written down
    let holds = matches!(d[P_STATUS], CLAIMED | LAUNCHED) && rd32(&d, P_AUTHOR)? == c.author && d.get(P_COMMIT..P_COMMIT + 32) == Some(&c.hash[..]);
    if votes < 2 || holds {
        if again {
            return Err(EurekaError::AlreadyVoted.into());
        }
        msg!("eureka: verdict vote recorded");
        return Ok(());
    }
    // 2 of 3: the claim stands, unless an earlier commit already holds the problem
    match d[P_STATUS] {
        LAUNCHED => return Err(EurekaError::AlreadyLaunched.into()),
        CLOSED => return Err(EurekaError::Closed.into()),
        CLAIMED if rd_i64(&d, P_CTIME)? <= c.time => return Err(EurekaError::LaterCommit.into()),
        _ => {}
    }
    let round = u16::from_le_bytes([d[P_ROUND], d[P_ROUND + 1]]);
    if d[P_STATUS] == CLAIMED {
        // the earlier commit replaces the later one; any objection round on the old claim ends
        wr(&mut d, P_ROUND, &round.wrapping_add(1).to_le_bytes())?;
    }
    wr(&mut d, P_STATUS, &[CLAIMED, side])?;
    wr(&mut d, P_AUTHOR, c.author.as_ref())?;
    wr(&mut d, P_COMMIT, &c.hash)?;
    wr(&mut d, P_CTIME, &c.time.to_le_bytes())?;
    wr(&mut d, P_READY, &now()?.checked_add(cfg.window).ok_or(EurekaError::BadInput)?.to_le_bytes())?;
    wr(&mut d, P_PAUSED, &0i64.to_le_bytes())?;
    wr(&mut d, P_NAME, &c.meta)?;
    msg!("eureka: verdict applied, objection window open");
    Ok(())
}

/// Accounts: config, checker (signer), problem record (w), an earlier commit on the same problem, its verdict record.
/// The earlier commit is still being checked: the later claim that holds the problem now may not launch meanwhile.
/// Each hold moves the end of the clock to at least a quarter of the window from now; the last one possible ends six
/// windows after the earlier commit, so nobody can keep a launch closed for good with it.
fn hold(program_id: &Pubkey, accounts: &[AccountInfo]) -> ProgramResult {
    let it = &mut accounts.iter();
    let config = next_account_info(it)?;
    let checker = next_account_info(it)?;
    let problem = next_account_info(it)?;
    let earlier = next_account_info(it)?;
    let verdict = next_account_info(it)?;
    let cfg = load_config(program_id, config)?;
    member(&cfg.checkers, checker).ok_or(EurekaError::NotChecker)?;
    let c = load_commit(program_id, earlier)?;
    if check_problem(program_id, problem)? != c.id {
        return Err(EurekaError::WrongProblem.into());
    }
    if *verdict.key != Pubkey::find_program_address(&[VERDICT_SEED, earlier.key.as_ref()], program_id).0 {
        return Err(EurekaError::BadAccount.into());
    }
    if !verdict.try_data_is_empty()? && verdict.try_borrow_data()?.get(V_WITHDRAWN) != Some(&0) {
        return Err(EurekaError::Withdrawn.into());
    }
    let t = now()?;
    let mut d = problem.try_borrow_mut_data()?;
    if d[P_STATUS] != CLAIMED {
        return Err(EurekaError::NotClaimed.into());
    }
    if rd_i64(&d, P_PAUSED)? != 0 {
        return Err(EurekaError::Paused.into());
    }
    let ready = rd_i64(&d, P_READY)?;
    if t >= ready.checked_add(cfg.grace()).ok_or(EurekaError::BadInput)? {
        return Err(EurekaError::WindowOver.into());
    }
    let until = t.checked_add(cfg.hold_step()).ok_or(EurekaError::BadInput)?.min(c.time.checked_add(cfg.hold_most()).ok_or(EurekaError::BadInput)?);
    if c.time >= rd_i64(&d, P_CTIME)? || until <= ready {
        return Err(EurekaError::NothingToHoldFor.into());
    }
    wr(&mut d, P_READY, &until.to_le_bytes())?;
    msg!("eureka: an earlier commit is being checked, launch held back");
    Ok(())
}

/// Accounts: config, mathematician or checker (signer), problem record (w). Stops the clock of a claim.
fn pause(program_id: &Pubkey, accounts: &[AccountInfo]) -> ProgramResult {
    let it = &mut accounts.iter();
    let config = next_account_info(it)?;
    let who = next_account_info(it)?;
    let problem = next_account_info(it)?;
    let cfg = load_config(program_id, config)?;
    // stopping the clock only delays a launch, so the checkers' machines may do it too; what follows is for the mathematicians
    member(&cfg.maths, who).or(member(&cfg.checkers, who)).ok_or(EurekaError::NotMathematician)?;
    check_problem(program_id, problem)?;
    let t = now()?;
    let mut d = problem.try_borrow_mut_data()?;
    if d[P_STATUS] != CLAIMED {
        return Err(EurekaError::NotClaimed.into());
    }
    if rd_i64(&d, P_PAUSED)? != 0 {
        return Err(EurekaError::Paused.into());
    }
    if t >= rd_i64(&d, P_READY)?.checked_add(cfg.grace()).ok_or(EurekaError::BadInput)? {
        return Err(EurekaError::WindowOver.into()); // launch is open: nothing to pause
    }
    wr(&mut d, P_PAUSED, &t.to_le_bytes())?;
    msg!("eureka: objection, clock paused");
    Ok(())
}

/// Accounts: config, mathematician (signer, pays), ruling record (w), problem record (w), verdict record of the commit that
/// holds the problem (w), system program.
/// Data: vote u8: 0 = objection rejected, the clock runs on; 1 = upheld, the claim is withdrawn and the
/// problem reopens (the proof is someone else's); 2 = upheld, the claim is withdrawn and the problem closes
/// (the statement is wrong, or it was proved before). A withdrawn commit can never hold the problem again. Two upholds of either kind withdraw the claim; the problem
/// closes only if two of them say close, so three voters always reach a decision.
fn rule(program_id: &Pubkey, accounts: &[AccountInfo], data: &[u8]) -> ProgramResult {
    let it = &mut accounts.iter();
    let config = next_account_info(it)?;
    let math = next_account_info(it)?;
    let ruling = next_account_info(it)?;
    let problem = next_account_info(it)?;
    let verdict = next_account_info(it)?;
    let _system = next_account_info(it)?;
    let cfg = load_config(program_id, config)?;
    let bit = member(&cfg.maths, math).ok_or(EurekaError::NotMathematician)?;
    let vote = *data.first().ok_or(EurekaError::BadInput)?;
    if vote > 2 {
        return Err(EurekaError::BadInput.into());
    }
    let id = check_problem(program_id, problem)?;
    let (round, paused_at, author, hash) = {
        let d = problem.try_borrow_data()?;
        if d[P_STATUS] != CLAIMED {
            return Err(EurekaError::NotClaimed.into());
        }
        (u16::from_le_bytes([d[P_ROUND], d[P_ROUND + 1]]), rd_i64(&d, P_PAUSED)?, rd32(&d, P_AUTHOR)?, bytes::<32>(&d, P_COMMIT).ok_or(EurekaError::BadAccount)?)
    };
    // the verdict that gave this claim the problem: it is struck out if the claim is withdrawn
    let (commit_key, _) = Pubkey::find_program_address(&[COMMIT_SEED, author.as_ref(), &hash], program_id);
    if *verdict.key != Pubkey::find_program_address(&[VERDICT_SEED, commit_key.as_ref()], program_id).0 || verdict.owner != program_id {
        return Err(EurekaError::BadAccount.into());
    }
    if paused_at == 0 {
        return Err(EurekaError::NotPaused.into());
    }
    let rb = round.to_le_bytes();
    let (expected, rbump) = Pubkey::find_program_address(&[RULING_SEED, &id, &rb], program_id);
    if *ruling.key != expected {
        return Err(EurekaError::BadAccount.into());
    }
    if ruling.try_data_is_empty()? {
        create_pda(program_id, math, ruling, RULING_LEN, &[RULING_SEED, &id, &rb, &[rbump]])?;
        let mut d = ruling.try_borrow_mut_data()?;
        wr(&mut d, 0, RULING_TAG)?;
        wr(&mut d, 8, &id)?;
        wr(&mut d, 40, &rb)?;
        wr(&mut d, 45, &[rbump])?;
    } else if ruling.owner != program_id || ruling.try_borrow_data()?.get(..8) != Some(&RULING_TAG[..]) {
        return Err(EurekaError::BadAccount.into());
    }
    let (reopen, down, close) = {
        let mut d = ruling.try_borrow_mut_data()?;
        if (d[42] | d[43] | d[44]) & bit != 0 {
            return Err(EurekaError::AlreadyVoted.into());
        }
        d[[43, 42, 44][vote as usize]] |= bit;
        (d[42], d[43], d[44])
    };
    let mut d = problem.try_borrow_mut_data()?;
    let next = round.wrapping_add(1).to_le_bytes();
    if count(reopen | close) >= 2 {
        // withdrawn: the problem is open again, or closed for good
        let closed = count(close) >= 2;
        wr(&mut d, P_STATUS, &[if closed { CLOSED } else { OPEN }, 0])?;
        wr(&mut d, P_ROUND, &next)?;
        wr(&mut d, P_AUTHOR, &[0u8; 32 + 32 + 8 + 8 + 8])?; // author | commit | times
        wr(&mut verdict.try_borrow_mut_data()?, V_WITHDRAWN, &[1])?;
        msg!(if closed { "eureka: objection upheld, problem closed" } else { "eureka: objection upheld, claim withdrawn" });
    } else if count(down) >= 2 {
        // rejected: the clock runs on with the time that was left
        let ready = rd_i64(&d, P_READY)?.checked_add(now()? - paused_at).ok_or(EurekaError::BadInput)?;
        wr(&mut d, P_READY, &ready.to_le_bytes())?;
        wr(&mut d, P_PAUSED, &0i64.to_le_bytes())?;
        wr(&mut d, P_ROUND, &next)?;
        msg!("eureka: objection rejected, clock runs on");
    } else {
        msg!("eureka: ruling vote recorded");
    }
    Ok(())
}

/// Accounts: config, problem record (w), author, creator PDA, DBC program, then the accounts of
/// DBC initialize_virtual_pool_with_spl_token in its order: DBC config, pool authority, creator,
/// base mint (w), quote mint, pool (w), base vault (w), quote vault (w), mint metadata (w),
/// metadata program, payer (signer, w), quote token program, token program, system program,
/// event authority, DBC program. Anyone may call it once the claim has run its window unpaused.
fn launch(program_id: &Pubkey, accounts: &[AccountInfo], id: &[u8; 32]) -> ProgramResult {
    let (head, dbc) = accounts.split_at_checked(5).ok_or(ProgramError::NotEnoughAccountKeys)?;
    let [config, record, author, creator, dbc_program] = head else { return Err(ProgramError::NotEnoughAccountKeys) };
    if dbc.len() < 16 {
        return Err(ProgramError::NotEnoughAccountKeys);
    }
    let cfg = load_config(program_id, config)?;
    if *dbc_program.key != DBC_PROGRAM_ID || *dbc[15].key != DBC_PROGRAM_ID {
        return Err(EurekaError::BadAccount.into());
    }
    if check_problem(program_id, record)? != *id {
        return Err(EurekaError::WrongProblem.into());
    }
    let (name, symbol, uri) = {
        let d = record.try_borrow_data()?;
        match d[P_STATUS] {
            LAUNCHED => return Err(EurekaError::AlreadyLaunched.into()),
            CLAIMED => {}
            _ => return Err(EurekaError::NotClaimed.into()),
        }
        if rd_i64(&d, P_PAUSED)? != 0 {
            return Err(EurekaError::Paused.into());
        }
        if rd32(&d, P_AUTHOR)? != *author.key {
            return Err(EurekaError::WrongAuthor.into());
        }
        if now()? < rd_i64(&d, P_READY)?.checked_add(cfg.grace()).ok_or(EurekaError::BadInput)? {
            return Err(EurekaError::TooEarly.into());
        }
        (rd_str(&d, P_NAME, 32)?.to_vec(), rd_str(&d, P_SYMBOL, 10)?.to_vec(), rd_str(&d, P_URI, 200)?.to_vec())
    };
    // the pool goes on the Eureka DBC config, with the mint and the creator that only this program can sign for
    if *dbc[0].key != cfg.dbc_config {
        return Err(EurekaError::WrongDbcConfig.into());
    }
    let (creator_key, creator_bump) = Pubkey::find_program_address(&[CREATOR_SEED], program_id);
    let (mint_key, mint_bump) = Pubkey::find_program_address(&[MINT_SEED, id], program_id);
    if *creator.key != creator_key || *dbc[2].key != creator_key {
        return Err(EurekaError::BadAccount.into());
    }
    if *dbc[3].key != mint_key {
        return Err(EurekaError::WrongMint.into());
    }
    if *dbc[4].key != NATIVE_MINT {
        return Err(EurekaError::BadAccount.into());
    }
    // mark it launched first: whatever happens next, a second launch is impossible
    wr(&mut record.try_borrow_mut_data()?, P_STATUS, &[LAUNCHED])?;

    // 1. the pool: DBC InitializePoolParameters { name, symbol, uri } (borsh strings)
    let mut data = DBC_INIT_SPL.to_vec();
    for s in [&name, &symbol, &uri] {
        data.extend_from_slice(&(s.len() as u32).to_le_bytes());
        data.extend_from_slice(s);
    }
    let writable = [false, false, false, true, false, true, true, true, true, false, true, false, false, false, false, false];
    let metas = dbc[..16]
        .iter()
        .zip(writable)
        .enumerate()
        .map(|(i, (a, w))| AccountMeta { pubkey: *a.key, is_signer: i == 2 || i == 3 || i == 10, is_writable: w })
        .collect();
    let ix = Instruction { program_id: DBC_PROGRAM_ID, accounts: metas, data };
    invoke_signed(&ix, &dbc[..16], &[&[CREATOR_SEED, &[creator_bump]], &[MINT_SEED, id, &[mint_bump]]])?;

    // 2. the creator role (and the creator share of fees) goes to the author
    let ix = Instruction {
        program_id: DBC_PROGRAM_ID,
        accounts: vec![
            AccountMeta::new(*dbc[5].key, false),
            AccountMeta::new_readonly(*dbc[0].key, false),
            AccountMeta::new_readonly(creator_key, true),
            AccountMeta::new_readonly(*author.key, false),
            AccountMeta::new_readonly(*dbc[14].key, false),
            AccountMeta::new_readonly(DBC_PROGRAM_ID, false),
        ],
        data: DBC_TRANSFER_CREATOR.to_vec(),
    };
    invoke_signed(
        &ix,
        &[dbc[5].clone(), dbc[0].clone(), creator.clone(), author.clone(), dbc[14].clone(), dbc[15].clone()],
        &[&[CREATOR_SEED, &[creator_bump]]],
    )?;
    msg!("eureka: theorem coin launched");
    Ok(())
}
