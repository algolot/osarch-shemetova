<<<<<<< HEAD
=======
cd ~/labs/lab08-bandit
cat <<'EOF' > scripts/bandit.sh
>>>>>>> aca1eb23d1bbc52b1a82a5d11d20de103b662661
#!/usr/bin/env bash
set -euo pipefail

# Connect to an OverTheWire Bandit level over SSH.
# Usage: ./bandit.sh <level>

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <level>" >&2
  exit 1
fi

if [[ ! "$1" =~ ^[0-9]+$ ]]; then
  echo "Error: level must be a non-negative integer (got '$1')." >&2
  exit 1
fi

level="$1"

if (( 10#level < 0 || 10#level > 12 )); then
  echo "Error: level must be between 0 and 12 (got '$level')." >&2
  exit 1
fi

user="bandit${level}"
host="bandit.labs.overthewire.org"

<<<<<<< HEAD
ssh -p 2220 "${user}@${host}"
=======
ssh -p 2220 "${user}@${host}"
EOF
chmod +x scripts/bandit.sh
>>>>>>> aca1eb23d1bbc52b1a82a5d11d20de103b662661
