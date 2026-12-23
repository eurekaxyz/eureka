#!/usr/bin/env bash
# Eureka checker: sets up one checker on your own Linux machine, and starts it.
#
#   curl -fsSLO https://eurekadotfun.xyz/checker.sh
#   less checker.sh                 # read it first: it runs as root
#   sudo bash checker.sh
#
# What it does: takes the code from github.com/eurekaxyz/eureka, installs Lean and Mathlib in the versions Eureka uses,
# builds the library of definitions, makes your key (it never leaves this machine), tests the whole check on this machine
# and starts it as a service. Everything is in /opt/eureka-checker. Outside of it: a user "eureka-checker", the service,
# the command eureka-checker, a few system packages and, where Ubuntu blocks sandboxes, one AppArmor profile.
# Safe to run again: finished steps are skipped, your key and settings stay.
#
# options: --rpc <url>       a Solana node of your own (default: the public one)
#          --ref <commit>    a commit or tag of the code (default: main)
#          --program <id>    the launch program (default: the one the site runs, shown at the end)
#          --api <url>       the launchpad's API (default: https://eurekadotfun.xyz)
#          --force           go on with less memory or disk than recommended

main() {
set -uo pipefail
export DEBIAN_FRONTEND=noninteractive NEEDRESTART_SUSPEND=1 LC_ALL=C.UTF-8
cd /   # the checker's user may not be allowed into the folder this was started from
E=/opt/eureka-checker; S=$E/src; R=$E/lean; P=$R/check; PK=$R/packages; L=$R/eureka_lib; U=eureka-checker
REPO=${EUREKA_REPO:-https://github.com/eurekaxyz/eureka}; API=""; RPC=""; PROGRAM=""; REF=main; FORCE=""; NODE_MAJOR=22
ARGS=("$@")
step() { echo; echo "== $*"; }
fail() { echo; echo "STOPPED: $*"; echo "Nothing is running. Fix this and run the same command again: finished steps are skipped."; exit 1; }
while [ $# -gt 0 ]; do case "$1" in
  --rpc) RPC=${2:?}; shift 2;; --ref) REF=${2:?}; shift 2;; --program) PROGRAM=${2:?}; shift 2;; --api) API=${2:?}; shift 2;; --force) FORCE=1; shift;;
  *) echo "unknown option: $1"; exit 2;; esac; done
as_checker() { runuser -u $U -- env -i HOME=$E/home PATH="$E/home/.elan/bin:$E/node/bin:/usr/bin:/bin" LANG=C.UTF-8 MATHLIB_NO_CACHE_ON_UPDATE=1 "$@"; }

if [ -z "${EUREKA_STAGE:-}" ]; then
step "This machine"
[ "$(id -u)" = 0 ] || fail "run it as root: sudo bash checker.sh"
[ "$(uname -s)" = Linux ] || fail "Linux only: the check runs in a Linux sandbox. Any rented Ubuntu machine will do"
command -v apt-get >/dev/null || fail "made for Ubuntu 22.04 or newer and Debian 12 or newer"
[ -d /run/systemd/system ] || fail "systemd is not running (inside a container?): the checker runs as a systemd service"
case "$(uname -m)" in x86_64) ;; aarch64) ;; *) fail "only x86_64 and arm64";; esac
mem=$(awk '/MemTotal/{print int($2/1048576+0.5)}' /proc/meminfo); mkdir -p $E; disk=$(df --output=avail -BG $E | tail -1 | tr -dc 0-9)
echo "$(. /etc/os-release; echo "$PRETTY_NAME"), $(uname -m), $(nproc) cores, $mem GB of memory, $disk GB free"
if [ -z "$FORCE" ]; then
  [ "$mem" -ge 8 ] || fail "8 GB of memory is the least, 16 is better: a large proof runs out of it otherwise (--force to try anyway)"
  [ -d $PK ] || [ "$disk" -ge 25 ] || fail "25 GB of free disk is needed (--force to try anyway)"
fi

step "System packages: the sandbox (bubblewrap), Python, git"
apt-get update -qq && apt-get install -y -qq bubblewrap python3 git curl ca-certificates xz-utils >/dev/null || fail "apt-get"
bwrap --version

step "The code, from $REPO"
if [ -d $S/.git ]; then git -C $S fetch -q origin || fail "the code could not be fetched"
else rm -rf $S && git clone -q --filter=blob:none --no-checkout "$REPO" $S && git -C $S sparse-checkout set backend checker catalog/lib docs || fail "the code could not be fetched"; fi
if git -C $S rev-parse -q --verify "origin/$REF^{commit}" >/dev/null; then at="origin/$REF"; else at=$REF; fi
git -C $S -c advice.detachedHead=false checkout -q --force --detach "$at" || fail "no such commit: $REF"
echo "commit $(git -C $S log -1 --format='%h, %cs, %s')"
[ -f $S/checker/install.sh ] || fail "this commit has no checker"
# from here on the script in the repository runs, whatever copy was downloaded: what you read there is what happens
EUREKA_STAGE=2 exec bash $S/checker/install.sh "${ARGS[@]+"${ARGS[@]}"}"
fi

TAG=$(cat $S/checker/mathlib-version)
step "User $U"
id $U >/dev/null 2>&1 || useradd --system --home-dir $E/home --no-create-home --shell /usr/sbin/nologin $U || fail "useradd"
mkdir -p $E/home $E/state $E/keys $R; chown $U:$U $E/home $E/state $R; chown root:$U $E/keys; chmod 750 $E/keys; chmod 700 $E/home $E/state

step "Node $NODE_MAJOR, in $E/node"
if [[ "$($E/node/bin/node -v 2>/dev/null)" != v$NODE_MAJOR.* ]]; then
  case "$(uname -m)" in x86_64) A=x64;; aarch64) A=arm64;; esac
  T=$(mktemp -d); B=https://nodejs.org/dist/latest-v$NODE_MAJOR.x
  curl -fsSL $B/SHASUMS256.txt -o $T/sums || fail "nodejs.org"
  F=$(grep -oE "node-v$NODE_MAJOR\.[0-9.]+-linux-$A\.tar\.xz" $T/sums | head -1)
  curl -fsSL "$B/$F" -o "$T/$F" && (cd $T && grep " $F\$" sums | sha256sum -c --quiet -) || fail "Node: the download does not match its checksum"
  rm -rf $E/node && mkdir -p $E/node && tar -xJf "$T/$F" -C $E/node --strip-components=1; rm -rf $T
fi
$E/node/bin/node -v || fail "Node does not start"
(cd $S/backend && PATH=$E/node/bin:$PATH npm_config_update_notifier=false npm ci --omit=dev --ignore-scripts --no-audit --no-fund >/dev/null) || fail "npm ci"
chmod -R a+rX $S && chmod a+x $S/backend/checker/check-lean.py

step "Lean and Mathlib $TAG (a few GB)"
if [ ! -x $E/home/.elan/bin/elan ]; then
  T=$(mktemp -d); curl -fsSL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -o $T/elan.sh && chmod 755 $T $T/elan.sh || fail "elan"
  as_checker sh $T/elan.sh -y --default-toolchain none --no-modify-path >/dev/null || fail "elan"; rm -rf $T
fi
as_checker git config --global --replace-all safe.directory '*' || fail "git config"
if [ "$(cat $P/.mathlib-tag 2>/dev/null)" != "$TAG" ]; then
  rm -rf $P $PK $L && as_checker mkdir -p $P
  as_checker bash -c "cd $P && curl -fsSL https://raw.githubusercontent.com/leanprover-community/mathlib4/$TAG/lean-toolchain -o lean-toolchain" || fail "Mathlib $TAG"
  as_checker tee $P/lakefile.toml >/dev/null <<TOML
name = "eureka_check"
defaultTargets = ["Challenge", "Solution"]

[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4"
rev = "$TAG"

[[lean_lib]]
name = "Challenge"

[[lean_lib]]
name = "Solution"
TOML
  as_checker bash -c "cd $P && echo 'theorem placeholder : True := trivial' | tee Challenge.lean > Solution.lean && lake update 2>&1 | tail -3 && lake exe cache get 2>&1 | tail -3; exit \${PIPESTATUS[0]}" || fail "Mathlib did not download"
  [ -f $P/.lake/packages/mathlib/.lake/build/lib/lean/Mathlib.olean ] || fail "Mathlib came without its built files: run this again"
  as_checker bash -c "echo $TAG > $P/.mathlib-tag"; rm -rf $E/home/.cache/mathlib
fi
# a proof is a program, so what it is checked against must be out of its reach: outside the project, owned by root
if [ -d $P/.lake/packages ]; then rm -rf $PK; mv $P/.lake/packages $PK || fail "packages"; fi
[ -d $PK/mathlib ] || fail "Mathlib is missing: remove $P and run this again"
grep -q '^packagesDir' $P/lakefile.toml || sed -i '0,/^defaultTargets.*/s##&\npackagesDir = "../packages"#' $P/lakefile.toml
[ -f $P/lake-manifest.json ] && sed -i 's#"packagesDir": *"[^"]*"#"packagesDir": "../packages"#' $P/lake-manifest.json
as_checker bash -c "cd $P && lean --version" || fail "Lean does not start"

step "The library of definitions (built here: minutes on a fast machine, up to an hour on a small one)"
want=$(cd $S/catalog/lib && find FormalConjecturesForMathlib -name '*.lean' -print0 | sort -z | xargs -0 sha256sum | sha256sum | cut -c1-64)-$(cat $P/lean-toolchain)-$TAG
if [ "$(cat $L/.built 2>/dev/null)" != "$want" ]; then
  if [ "$(cat $L/.compiled 2>/dev/null)" != "$want" ]; then
    rm -rf $L && mkdir -p $L && cp -R $S/catalog/lib/FormalConjecturesForMathlib $S/catalog/lib/LICENSE $P/lean-toolchain $L/
    cat > $L/lakefile.toml <<TOML
name = "eureka_lib"
defaultTargets = ["FormalConjecturesForMathlib"]

[leanOptions]
pp.unicode.fun = true
autoImplicit = false
relaxedAutoImplicit = false

[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4"
rev = "$TAG"

[[lean_lib]]
name = "FormalConjecturesForMathlib"
globs = ["FormalConjecturesForMathlib.+"]

[[lean_lib]]
name = "EurekaLib"
TOML
    # before Mathlib, so that Mathlib's own versions of the shared packages win
    grep -q '^name = "eureka_lib"' $P/lakefile.toml || sed -i '0,/^\[\[require\]\]/s##[[require]]\nname = "eureka_lib"\npath = "../eureka_lib"\n\n[[require]]#' $P/lakefile.toml
  fi
  chown -R $U:$U $L $PK $P
  as_checker bash -c "cd $P && lake update eureka_lib 2>&1 | tail -2"
  grep -q '"name": "eureka_lib"' $P/lake-manifest.json || fail "the library did not join the project"
  if [ "$(cat $L/.compiled 2>/dev/null)" != "$want" ]; then
    # modules written for an older Mathlib do not all build: they are left out, and so are the problems that need them
    as_checker bash -c "cd $P && lake build FormalConjecturesForMathlib" > $E/library.log 2>&1
    echo "$want" > $L/.compiled
  fi
  cp $S/backend/deploy/make-root.py $L/.make-root.py; chmod a+r $L/.make-root.py
  as_checker python3 $L/.make-root.py $L $P || fail "the library did not build, see $E/library.log"
  echo "$want" > $L/.built
fi
chown -R root:root $PK $L && chmod -R a+rX,go-w $PK $L; rm -rf "${P:?}/.lake"
as_checker bash -c "cd $P && lake env true" || fail "the Lean project does not open"
as_checker sh -c "touch $PK/x 2>/dev/null || touch $L/x 2>/dev/null" && fail "the packages are still writable for the checker's user"
echo "ready, and read-only for the checks"

step "The sandbox"
try() { as_checker bwrap --unshare-all --ro-bind / / --dev /dev true 2>&1; }
if ! err=$(try); then
  echo "blocked: $err"
  [ -d /etc/apparmor.d ] || fail "unprivileged user namespaces are off on this machine"
  cat > /etc/apparmor.d/bwrap-eureka-checker <<'AA'
abi <abi/4.0>,
include <tunables/global>
profile bwrap-eureka-checker /usr/bin/bwrap flags=(unconfined) {
  userns,
  include if exists <local/bwrap-eureka-checker>
}
AA
  apparmor_parser -r /etc/apparmor.d/bwrap-eureka-checker 2>/dev/null; err=$(try) || { rm -f /etc/apparmor.d/bwrap-eureka-checker; fail "the sandbox still does not start: $err"; }
  echo "added an AppArmor profile that lets /usr/bin/bwrap make its sandbox"
fi
echo "works"

step "Your key and settings"
ENVF=$E/checker.env; was() { sed -n "s/^$1=//p" $ENVF 2>/dev/null | head -1; }
if [ ! -f $E/keys/checker.json ]; then
  (umask 077; cd $S/backend && $E/node/bin/node --input-type=module -e 'import fs from "node:fs"; import { Keypair } from "@solana/web3.js"; fs.writeFileSync(process.argv[1], JSON.stringify([...Keypair.generate().secretKey]), { flag: "wx", mode: 0o600 });' $E/keys/checker.json) || fail "the key could not be made"
fi
chown $U:$U $E/keys/checker.json; chmod 400 $E/keys/checker.json
API=${API:-$(was BACKEND)}; API=${API:-https://eurekadotfun.xyz}; API=${API%/}
ask() { curl -fsS -m 60 "$API/api/state" | python3 -c 'import json,sys; print(json.load(sys.stdin).get(sys.argv[1]) or "")' "$1"; }
PROGRAM=${PROGRAM:-$(was PROGRAM_ID)}; PROGRAM=${PROGRAM:-$(ask programId)}
[ -n "$PROGRAM" ] || fail "the launchpad does not answer at $API"
RPC=${RPC:-$(was RPC_URL)}
[ -n "$RPC" ] || case "$(ask network)" in mainnet) RPC=https://api.mainnet-beta.solana.com;; devnet) RPC=https://api.devnet.solana.com;; testnet) RPC=https://api.testnet.solana.com;; *) fail "name a Solana node with --rpc <url>";; esac
(umask 077; cat > $ENVF.new <<ENV
# settings of this checker; after a change: systemctl restart eureka-checker
BACKEND=$API
RPC_URL=$RPC
PROGRAM_ID=$PROGRAM
CHECKER_KEY=$E/keys/checker.json
CHECK_CMD=$S/backend/checker/check-lean.py
EUREKA_LEAN=$P
SEEN_FILE=$E/state/seen.json
CHECK_TIMEOUT_MS=21600000
HOME=$E/home
PATH=$E/home/.elan/bin:$E/node/bin:/usr/bin:/bin
ENV
); mv $ENVF.new $ENVF

cat > /etc/systemd/system/eureka-checker.service <<UNIT
[Unit]
Description=Eureka checker
Wants=network-online.target
After=network-online.target

[Service]
User=$U
WorkingDirectory=$S/backend
EnvironmentFile=$ENVF
ExecStart=$E/node/bin/node checker-agent.mjs
Restart=always
RestartSec=10
MemoryMax=85%
TasksMax=1024
NoNewPrivileges=yes
PrivateTmp=yes

[Install]
WantedBy=multi-user.target
UNIT
install -m 755 $S/checker/eureka-checker /usr/local/bin/eureka-checker
systemctl daemon-reload; systemctl stop eureka-checker 2>/dev/null

step "Self-test: good proofs must pass; sorry, native_decide, a changed statement, an axiom of its own and an attack on this machine must not"
eureka-checker test || fail "the self-test did not pass: this machine must not check proofs. Please open an issue with the lines above: https://github.com/eurekaxyz/eureka/issues"

step "Start"
systemctl enable -q --now eureka-checker && sleep 5
systemctl is-active --quiet eureka-checker || { journalctl -u eureka-checker -n 20 --no-pager -o cat; fail "the service does not stay up"; }
ADDRESS=$(eureka-checker address) && [ -n "$ADDRESS" ] || fail "the key does not read: $ADDRESS"
eureka-checker status
cat <<END

DONE. The checker is running.

  Your checker's address:  $ADDRESS

Send this address to Eureka: it is public. Never send the file $E/keys/checker.json to anyone, us included.
Until the address has a seat on chain, this machine observes: it checks every proof and signs nothing.

  eureka-checker            what it can do: status, logs, check a proof yourself, update, remove
END
}

main "$@"
