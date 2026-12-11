# bitwarden
function bwfind() {
  bw list items --search $1 | jq '.[] | .name,.login'
}
alias bwf="bwfind"

function bwsession() {
  export BW_SESSION=$(bw unlock --raw)
}
alias bws="bwsession"

# node utils
function nscripts() {
  cat package.json | jq '.scripts'
}

# shell helpers
# make directory and cd into it
function mkdircd() {
  mkdir -p $1 && cd $_
}

function travel() {
  local options=()
  # Get recent directories and create an array of local options.
  # Can't directly `select` over $(dirs -p) due to formatting
  while read -r dir; do
    options+=("$dir")
  done < <(dirs -p)

  select dir in "${options[@]}"; do test -n "$dir" && break; echo "Invalid Selection"; done
  eval cd "$dir"
}

function espresso() {

  if [[ "$1" == "-h" || "$1" == "--help" ]]; then
  cat << 'EOF'
Usage: espresso [command...]

Prevents system idle sleep using caffeinate.

Arguments:
  duration    Optional. Time to keep system awake. Accepts:
              - Any valid argument to `sleep`
              - No argument: runs indefinitely
              - Numbers with suffixes: 30s, 5m, 2h, 1d
              - Plain numbers: treated as seconds

Examples:
  espresso                    # Prevent sleep indefinitely (Ctrl+C to stop)
  espresso 1hr                # Prevent sleep for 1 hour
  espresso -h                 # Show this help

Note: Only prevents idle sleep, not display sleep or forced sleep.
EOF
  return 0
  fi


  # echo "Starting caffeinate...Press Ctrl+C to stop"
  # caffeinate -i -d -m -s -u sleep 28800
  # caffeinate -i -d -m -s -u
  if [[ -n "$1" ]]; then
    echo "Starting caffeinate for $1...Press Ctrl+C to stop early"
    caffeinate -i -d -m -s -u sleep "$1"
  else
    echo "Starting caffeinate...Press Ctrl+C to stop"
    caffeinate -i -d -m -s -u
  fi
}

function mem() {
  top -l 1 | grep PhysMem
}
}
