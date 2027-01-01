#!/bin/bash
# peon-ping: Warcraft III Peon voice lines for Claude Code hooks
# Replaces notify.sh — handles sounds, tab titles, and notifications
set -uo pipefail

# Repeated tool events need no full hook work once this session is working.
# Identify only unescaped primitive ROOT fields in a bounded prefix. Stop before
# nested values, and fall back if either identity key occurs again anywhere in
# the tail (including nested data), or Unicode key escapes make that uncertain.
# The tail checks are native regex scans, not a Bash character loop over large
# tool responses. Canonical root metadata remains a zero-external-command exit.
_PEON_FAST_READ=false
_PEON_FAST_SID=""
_PEON_FAST_INPUT=""
_PEON_FAST_DIR=""
_PEON_FAST_INSTALL_DIR=""
if [ -n "${CLAUDE_PEON_DIR:-}" ]; then
  # The data resolver keeps this override only when it contains packs. A
  # packless override can select profile/shared fallback data, so decline the
  # shortcut rather than trusting a marker for an unproven data root.
  if [ -d "$CLAUDE_PEON_DIR/packs" ]; then
    _PEON_FAST_DIR="$CLAUDE_PEON_DIR/.working"
  fi
else
  # TMPDIR is shared/untrusted. Keep default markers in a private user cache,
  # namespaced by invoked install path AND Claude profile. Package launchers
  # share one script across profiles whose config, state and titles differ.
  # Reversible builtin-only escaping keeps repeat lookups free of subprocesses.
  _peon_fast_install="${BASH_SOURCE[0]}"
  [[ $_peon_fast_install = /* ]] || _peon_fast_install="$PWD/$_peon_fast_install"
  _peon_fast_install="${_peon_fast_install//!/!!}"
  _peon_fast_install="${_peon_fast_install//\//!s}"
  _peon_fast_profile="${CLAUDE_CONFIG_DIR:-${HOME:-}/.claude}"
  [[ $_peon_fast_profile = /* ]] || _peon_fast_profile="$PWD/$_peon_fast_profile"
  _peon_fast_profile="${_peon_fast_profile//!/!!}"
  _peon_fast_profile="${_peon_fast_profile//\//!s}"
  if [ -n "${HOME:-}" ] && [ "${#_peon_fast_install}" -le 240 ] &&
     [ "${#_peon_fast_profile}" -le 240 ]; then
    _PEON_FAST_INSTALL_DIR="$HOME/.cache/peon-ping/working/$_peon_fast_install"
    _PEON_FAST_DIR="$_PEON_FAST_INSTALL_DIR/$_peon_fast_profile"
  fi
fi
if [ $# -eq 0 ] && [ ! -t 0 ]; then
  IFS= read -r -d '' -t 2 _PEON_FAST_INPUT || true
  _PEON_FAST_READ=true
  _peon_fast_prefix="${_PEON_FAST_INPUT:0:4096}"
  _peon_fast_offset=0
  _peon_fast_event=""
  _peon_fast_event_seen=false
  _peon_fast_sid_seen=false
  _peon_fast_root='^[[:space:]]*\{[[:space:]]*'
  _peon_fast_pair='^[[:space:]]*"([A-Za-z_][A-Za-z0-9_]*)"[[:space:]]*:[[:space:]]*("([^"\\]*)"|true|false|null|-?[0-9]+([.][0-9]+)?([eE][+-]?[0-9]+)?)[[:space:]]*([,}])'
  if [[ $_peon_fast_prefix =~ $_peon_fast_root ]]; then
    _peon_fast_offset=${#BASH_REMATCH[0]}
    _peon_fast_prefix="${_peon_fast_prefix:$_peon_fast_offset}"
    for ((_peon_fast_fields=0; _peon_fast_fields<32; _peon_fast_fields++)); do
      [[ $_peon_fast_prefix =~ $_peon_fast_pair ]] || break
      _peon_fast_match=${#BASH_REMATCH[0]}
      _peon_fast_key=${BASH_REMATCH[1]}
      _peon_fast_value=${BASH_REMATCH[3]:-}
      case "$_peon_fast_key" in
        hook_event_name)
          [ "$_peon_fast_event_seen" = false ] || break
          _peon_fast_event_seen=true
          _peon_fast_event=$_peon_fast_value ;;
        session_id)
          [ "$_peon_fast_sid_seen" = false ] || break
          _peon_fast_sid_seen=true
          _PEON_FAST_SID=$_peon_fast_value ;;
      esac
      _peon_fast_offset=$((_peon_fast_offset + _peon_fast_match))
      _peon_fast_prefix="${_peon_fast_prefix:$_peon_fast_match}"
      [ "$_peon_fast_event_seen" = true ] && [ "$_peon_fast_sid_seen" = true ] && break
    done
  fi
  _peon_fast_identity='^[A-Za-z0-9_.-]{1,128}$'
  _peon_fast_repeated='"(hook_event_name|session_id)"[[:space:]]*:'
  _peon_fast_unicode='\\u'
  _peon_fast_tail="${_PEON_FAST_INPUT:$_peon_fast_offset}"
  _peon_fast_trusted=false
  if [ -n "$_PEON_FAST_DIR" ] && [ -d "$_PEON_FAST_DIR" ] &&
     [ -O "$_PEON_FAST_DIR" ] && [ ! -L "$_PEON_FAST_DIR" ] &&
     [ -d "$_PEON_FAST_DIR/@private" ] && [ -O "$_PEON_FAST_DIR/@private" ] &&
     [ ! -L "$_PEON_FAST_DIR/@private" ]; then
    if [ -n "${CLAUDE_PEON_DIR:-}" ]; then
      [ -O "$CLAUDE_PEON_DIR" ] && [ ! -L "$CLAUDE_PEON_DIR" ] && _peon_fast_trusted=true
    elif [ -O "$HOME" ] && [ ! -L "$HOME" ] &&
         [ -O "$HOME/.cache" ] && [ ! -L "$HOME/.cache" ] &&
         [ -O "$HOME/.cache/peon-ping" ] && [ ! -L "$HOME/.cache/peon-ping" ] &&
         [ -O "$HOME/.cache/peon-ping/working" ] && [ ! -L "$HOME/.cache/peon-ping/working" ] &&
         [ -O "$_PEON_FAST_INSTALL_DIR" ] && [ ! -L "$_PEON_FAST_INSTALL_DIR" ]; then
      _peon_fast_trusted=true
    fi
  fi
  if [ "$_peon_fast_trusted" = true ] &&
     { [ "$_peon_fast_event" = PreToolUse ] || [ "$_peon_fast_event" = PostToolUse ]; } &&
     [[ $_PEON_FAST_SID =~ $_peon_fast_identity ]] &&
     [ "$_PEON_FAST_SID" != . ] && [ "$_PEON_FAST_SID" != .. ] &&
     ! [[ $_peon_fast_tail =~ $_peon_fast_repeated ]] &&
     ! [[ $_PEON_FAST_INPUT =~ $_peon_fast_unicode ]] &&
     [ -d "$_PEON_FAST_DIR/$_PEON_FAST_SID" ] &&
     [ -O "$_PEON_FAST_DIR/$_PEON_FAST_SID" ] &&
     [ ! -L "$_PEON_FAST_DIR/$_PEON_FAST_SID" ] &&
     [ ! -e "/tmp/peon-ping-popups/.session-$_PEON_FAST_SID" ]; then
    exit 0
  fi
fi

# --- Platform detection ---
detect_platform() {
  case "$(uname -s)" in
    Darwin)
      if [ -n "${SSH_CONNECTION:-}" ] || [ -n "${SSH_CLIENT:-}" ]; then
        echo "ssh"
      else
        echo "mac"
      fi ;;
    Linux)
      # Check for devcontainer/Docker BEFORE checking for WSL
      # (devcontainers on WSL2 have both indicators)
      if [ "${REMOTE_CONTAINERS:-}" = "true" ] || [ "${CODESPACES:-}" = "true" ] || [ -f /.dockerenv ]; then
        echo "devcontainer"
      elif grep -qi microsoft /proc/version 2>/dev/null; then
        echo "wsl"
      elif [ -n "${SSH_CONNECTION:-}" ] || [ -n "${SSH_CLIENT:-}" ]; then
        echo "ssh"
      else
        echo "linux"
      fi ;;
    MSYS_NT*|MINGW*) echo "msys2" ;;
    *) echo "unknown" ;;
  esac
}
PEON_PLATFORM=${PEON_PLATFORM:-$(detect_platform)}

# Detect if headphones/external audio is connected
# Returns 0 (true) if headphones detected, 1 (false) if built-in speakers only
detect_headphones() {
  case "$PEON_PLATFORM" in
    mac)
      local output default_section
      output=$(system_profiler SPAudioDataType 2>/dev/null) || return 0
      # Get the device section containing "Default Output Device: Yes" (10 lines before, 5 after)
      default_section=$(echo "$output" | grep -B10 -A5 "Default Output Device: Yes" | tr '[:upper:]' '[:lower:]')
      # Check if this section has built-in transport AND speaker in the name
      if echo "$default_section" | grep -q "transport: built-in" && echo "$default_section" | grep -q "speaker"; then
        return 1  # Built-in speakers, no headphones
      fi
      return 0  # Default: assume headphones
      ;;
    linux)
      local out
      if command -v wpctl &>/dev/null; then
        out=$(wpctl inspect @DEFAULT_AUDIO_SINK@ 2>/dev/null | tr '[:upper:]' '[:lower:]') || return 0
        if [[ "$out" == *"speaker"* && "$out" != *"headphone"* ]]; then
          return 1
        fi
      elif command -v pactl &>/dev/null; then
        out=$(pactl list sinks 2>/dev/null | tr '[:upper:]' '[:lower:]') || return 0
        if [[ "$out" == *"analog-output-speaker"* && "$out" != *"headphone"* ]]; then
          return 1
        fi
      fi
      return 0
      ;;
    wsl)
      local out
      out=$(powershell.exe -NoProfile -Command 'Get-PnpDevice -Class AudioEndpoint -Status OK -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FriendlyName' 2>/dev/null | tr '[:upper:]' '[:lower:]') || return 0
      local has_speakers=false has_headphones=false
      [[ "$out" == *"speaker"* ]] && has_speakers=true
      [[ "$out" == *"headphone"* || "$out" == *"headset"* || "$out" == *"airpod"* || "$out" == *"buds"* || "$out" == *"earphone"* ]] && has_headphones=true
      if [[ "$has_speakers" == true && "$has_headphones" == false ]]; then
        return 1
      fi
      return 0
      ;;
    *)
      return 0  # Other platforms: assume headphones/allow sound
      ;;
  esac
}

# Detect if user is in an active meeting/call
# Returns 0 (true) if meeting detected, 1 (false) if not
detect_meeting() {
  case "$PEON_PLATFORM" in
    mac)
      # Check if any microphone is in use (CoreAudio)
      local _meeting_detect
      _meeting_detect="$(find_bundled_script "meeting-detect")" || true
      if [ -n "$_meeting_detect" ] && [ -x "$_meeting_detect" ]; then
        local mic_status
        mic_status=$("$_meeting_detect" 2>/dev/null) || true
        [ "$mic_status" = "MIC_IN_USE" ] && return 0
      fi
      return 1
      ;;
    linux)
      # Check mic via PipeWire/PulseAudio
      if command -v pw-dump &>/dev/null; then
        # A source node runs only while something captures from it.
        pw-dump 2>/dev/null | python3 -c "
import json, sys
for o in json.load(sys.stdin):
    info = o.get('info') or {}
    if info.get('state') == 'running' and info.get('props', {}).get('media.class') == 'Audio/Source':
        sys.exit(0)
sys.exit(1)
" 2>/dev/null && return 0
      elif command -v pactl &>/dev/null; then
        # pactl: any source-output that isn't a peak detector means mic is in use
        local total peak
        total=$(pactl list source-outputs 2>/dev/null | grep -c 'Source Output #') || true
        peak=$(pactl list source-outputs 2>/dev/null | grep -c 'media\.name = "Peak detect"') || true
        [ "${total:-0}" -gt "${peak:-0}" ] && return 0
      fi
      return 1
      ;;
    *)
      return 1
      ;;
  esac
}

# Detect if a macOS Focus / Do Not Disturb mode is active.
# Sounds (afplay/CoreAudio) and the overlay (a custom Cocoa window) bypass
# Notification Center entirely, so the OS Focus toggle never reaches them.
# We read the DND daemon's assertion store to honor Focus ourselves.
# Fails open: any unexpected format or error returns 1 so sounds keep working.
# Returns 0 (true) if a Focus is on, 1 (false) otherwise.
detect_focus() {
  case "$PEON_PLATFORM" in
    mac)
      # Path is overridable for tests. Defaults to the live DND assertion store.
      local _f="${PEON_DND_ASSERTIONS_FILE:-$HOME/Library/DoNotDisturb/DB/Assertions.json}"
      [ -f "$_f" ] || return 1
      # Focus is active iff storeAssertionRecords holds at least one assertion.
      # (When a Focus ends, the record moves to storeInvalidationRecords and the
      # active array becomes empty.) Fast path scans the compact JSON the daemon
      # writes. Fall back to a tolerant parse only if the quick scan is unclear.
      if grep -q '"storeAssertionRecords":\[[[:space:]]*{' "$_f" 2>/dev/null; then
        return 0
      fi
      if grep -q '"storeAssertionRecords":\[[[:space:]]*\]' "$_f" 2>/dev/null; then
        return 1
      fi
      local _on
      _on=$(/usr/bin/python3 - "$_f" 2>/dev/null <<'PY'
import json, sys
try:
    d = json.load(open(sys.argv[1]))
    if any(e.get('storeAssertionRecords') for e in d.get('data', [])):
        print('1')
except Exception:
    pass
PY
)
      [ "$_on" = "1" ] && return 0
      return 1
      ;;
    *)
      return 1
      ;;
  esac
}

_peon_invoked_dir=""
if [ -n "${CLAUDE_PEON_DIR:-}" ]; then
  PEON_DIR="$CLAUDE_PEON_DIR"
else
  _peon_script="${BASH_SOURCE[0]}"
  _peon_invoked_dir="$(cd "$(dirname "$_peon_script")" && pwd)"
  while [ -L "$_peon_script" ]; do
    _peon_link="$(readlink "$_peon_script")" || break
    case "$_peon_link" in
      /*) _peon_script="$_peon_link" ;;
      *) _peon_script="$(cd "$(dirname "$_peon_script")" && pwd)/$_peon_link" ;;
    esac
  done
  PEON_DIR="$(cd "$(dirname "$_peon_script")" && pwd)"
  unset _peon_script _peon_link
fi
# Save original install directory for finding bundled scripts (Nix, Homebrew)
_INSTALL_DIR="$PEON_DIR"
# Homebrew/Nix/adapter installs: script lives in read-only store but packs/config are elsewhere.
# Priority: the invoking hooks dir with packs, then the configured Claude hooks
# dir, then CESP shared path as fallback (fixes #250: CLI must write config to the
# same location the hook reads from).
if [ ! -d "$PEON_DIR/packs" ]; then
  _hooks_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/hooks/peon-ping"
  if [ -n "$_peon_invoked_dir" ] && [ -d "$_peon_invoked_dir/packs" ]; then
    PEON_DIR="$_peon_invoked_dir"
  elif [ -d "$_hooks_dir/packs" ]; then
    PEON_DIR="$_hooks_dir"
  elif [ -d "$HOME/.openpeon/packs" ]; then
    PEON_DIR="$HOME/.openpeon"
  else
    # Neither exists — use ~/.openpeon as default user data dir (Nix, fresh install)
    PEON_DIR="$HOME/.openpeon"
  fi
  unset _hooks_dir
fi
unset _peon_invoked_dir
# Ensure the data dir exists before any config/state write (#561: fresh install
# has no ~/.openpeon yet, and the setup wizard writes config.json directly).
mkdir -p "$PEON_DIR" 2>/dev/null || true
# Local project config overrides global config
_local_config="${PWD}/.claude/hooks/peon-ping/config.json"
if [ -f "$_local_config" ]; then
  CONFIG="$_local_config"
else
  CONFIG="$PEON_DIR/config.json"
fi
unset _local_config
# Global config is always the install-level file; used by CLI commands that
# manage user-wide settings (trainer, rotation, volume) so they persist
# regardless of which project directory the user is in.
GLOBAL_CONFIG="$PEON_DIR/config.json"
STATE="$PEON_DIR/.state.json"

# MSYS2/MinGW: Windows Python can't read /c/... paths — convert to C:/... via cygpath
# Also set PYTHONUTF8=1 to avoid cp932/cp1252 codec errors when settings.json contains Unicode
if [ "$PEON_PLATFORM" = "msys2" ]; then
  export PYTHONUTF8=1
  CONFIG_PY="$(cygpath -m "$CONFIG")"
  GLOBAL_CONFIG_PY="$(cygpath -m "$GLOBAL_CONFIG")"
  STATE_PY="$(cygpath -m "$STATE")"
  PEON_DIR_PY="$(cygpath -m "$PEON_DIR")"
else
  CONFIG_PY="$CONFIG"
  GLOBAL_CONFIG_PY="$GLOBAL_CONFIG"
  STATE_PY="$STATE"
  PEON_DIR_PY="$PEON_DIR"
fi

# --- Export paths for Python blocks (avoids shell→Python string injection) ---
export PEON_ENV_CONFIG="$CONFIG_PY"
export PEON_ENV_GLOBAL_CONFIG="$GLOBAL_CONFIG_PY"
export PEON_ENV_STATE="$STATE_PY"
export PEON_ENV_PEON_DIR="$PEON_DIR_PY"
export PEON_ENV_PLATFORM="$PEON_PLATFORM"

# --- Shared Python state I/O helpers (DRY: single definition used by all inline Python blocks) ---
# Included via ${_PEON_STATE_PY_HELPERS} in python3 -c strings.
# Requires: import json, os, time, tempfile (caller must import these before expanding).
read -r -d '' _PEON_STATE_PY_HELPERS <<'PYHELPERS' || true
def _write_state(st, path, indent=None):
    """Atomically write state dict to path via temp+rename."""
    d = os.path.dirname(path) or '.'
    os.makedirs(d, exist_ok=True)
    fd, tmp = tempfile.mkstemp(dir=d, suffix='.tmp')
    try:
        with os.fdopen(fd, 'w') as f:
            json.dump(st, f, indent=indent)
        os.replace(tmp, path)
    except Exception:
        try: os.unlink(tmp)
        except OSError: pass
        raise

def _read_state(path):
    """Read state dict from path with retry on transient I/O failures.
    Short-circuits on FileNotFoundError (first run) to avoid 350ms retry delay."""
    if not os.path.exists(path):
        return {}
    delays = [0.05, 0.1, 0.2]
    for attempt in range(len(delays) + 1):
        try:
            with open(path) as f:
                return json.load(f)
        except FileNotFoundError:
            return {}
        except (json.JSONDecodeError, OSError):
            if attempt < len(delays):
                time.sleep(delays[attempt])
    return {}

# Aliases used by the main hook Python block (public API names)
write_state = _write_state
read_state = _read_state
PYHELPERS

# --- Safe eval: only allow lines matching VAR=value (defense-in-depth for Python output) ---
safe_eval_python() {
  local output="$1"
  [ -z "$output" ] && return 0
  # Reject any line that doesn't look like a shell variable assignment
  while IFS= read -r line; do
    [ -z "$line" ] && continue
    if [[ ! "$line" =~ ^[A-Za-z_][A-Za-z0-9_]*= ]]; then
      return 1
    fi
  done <<< "$output"
  eval "$output"
}

# --- Resolve a bundled script from scripts/ (handles local + Homebrew/Cellar installs) ---
# Prints the resolved path on success, prints nothing on failure.
# Skips the BASH_SOURCE fallback in test mode to preserve "missing script" test cases.
find_bundled_script() {
  local name="$1" path
  # Standard local install: $PEON_DIR is the install root
  path="$PEON_DIR/scripts/$name"
  [ -f "$path" ] && { printf '%s\n' "$path"; return 0; }
  # Homebrew/adapter install: peon.sh lives in the Cellar, scripts/ is a sibling
  if [ "${PEON_TEST:-0}" != "1" ]; then
    path="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/scripts/$name"
    [ -f "$path" ] && { printf '%s\n' "$path"; return 0; }
  fi
  return 1
}

resolve_pack_download() {
  local pack_dl
  pack_dl="$(find_bundled_script "pack-download.sh")" && { printf '%s\n' "$pack_dl"; return 0; }
  echo "Error: pack-download.sh not found. Run 'peon update' or reinstall peon-ping to fix." >&2
  return 1
}

# --- Linux audio backend detection ---
detect_linux_player() {
  local override="${1:-}"
  # Helper to check if a player is available (respects test-mode disable markers)
  player_available() {
    local cmd="$1"
    command -v "$cmd" &>/dev/null || return 1
    # In test mode, check for disable marker
    [ "${PEON_TEST:-0}" = "1" ] && [ -f "${CLAUDE_PEON_DIR}/.disabled_${cmd}" ] && return 1
    return 0
  }

  # If user configured a preferred player, try it first
  if [ -n "$override" ] && player_available "$override"; then
    echo "$override"
    return 0
  fi

  if player_available pw-play; then
    echo "pw-play"
  elif player_available paplay; then
    echo "paplay"
  elif player_available ffplay; then
    echo "ffplay"
  elif player_available mpv; then
    echo "mpv"
  elif player_available play; then
    echo "play"
  elif player_available aplay; then
    echo "aplay"
  else
    # Warn only once per process to avoid spam
    if [ -z "${WARNED_NO_LINUX_AUDIO_BACKEND:-}" ]; then
      echo "WARNING: No audio backend found. Please install one of: pw-play, paplay, ffplay, mpv, play (SoX), or aplay" >&2
      WARNED_NO_LINUX_AUDIO_BACKEND=1
    fi
    return 1
  fi
}

# --- Linux audio playback with backend-specific volume handling ---
play_linux_sound() {
  local file="$1" vol="$2" player="$3"

  # Skip playback if no backend available
  [ -z "$player" ] && return 0

  # Background mode: use nohup & for async playback (default)
  # Synchronous mode: no nohup/& for tests (when PEON_TEST=1)
  local use_bg=true
  [ "${PEON_TEST:-0}" = "1" ] && use_bg=false

  case "$player" in
    pw-play)
      # pw-play (PipeWire) expects volume as float 0.0-1.0 (unlike paplay 0-65536, ffplay/mpv 0-100)
      if [ "$use_bg" = true ]; then
        nohup env LC_ALL=C pw-play --media-role=Notification --volume "$vol" "$file" >/dev/null 2>&1 &
      else
        LC_ALL=C pw-play --media-role=Notification --volume "$vol" "$file" >/dev/null 2>&1
      fi
      ;;
    paplay)
      local pa_vol
      pa_vol=$(PEON_ENV_VOL="$vol" python3 -c "import os; v=float(os.environ.get('PEON_ENV_VOL','0.5')); print(max(0, min(65536, int(v * 65536))))")
      if [ "$use_bg" = true ]; then
        nohup paplay --volume="$pa_vol" "$file" >/dev/null 2>&1 &
      else
        paplay --volume="$pa_vol" "$file" >/dev/null 2>&1
      fi
      ;;
    ffplay)
      local ff_vol
      ff_vol=$(PEON_ENV_VOL="$vol" python3 -c "import os; v=float(os.environ.get('PEON_ENV_VOL','0.5')); print(max(0, min(100, int(v * 100))))")
      if [ "$use_bg" = true ]; then
        nohup ffplay -nodisp -autoexit -volume "$ff_vol" "$file" >/dev/null 2>&1 &
      else
        ffplay -nodisp -autoexit -volume "$ff_vol" "$file" >/dev/null 2>&1
      fi
      ;;
    mpv)
      local mpv_vol
      mpv_vol=$(PEON_ENV_VOL="$vol" python3 -c "import os; v=float(os.environ.get('PEON_ENV_VOL','0.5')); print(max(0, min(100, int(v * 100))))")
      if [ "$use_bg" = true ]; then
        nohup mpv --no-video --volume="$mpv_vol" "$file" >/dev/null 2>&1 &
      else
        mpv --no-video --volume="$mpv_vol" "$file" >/dev/null 2>&1
      fi
      ;;
    play)
      if [ "$use_bg" = true ]; then
        nohup play -v "$vol" "$file" >/dev/null 2>&1 &
      else
        play -v "$vol" "$file" >/dev/null 2>&1
      fi
      ;;
    aplay)
      if [[ "$file" != *.wav ]]; then
        # aplay only supports WAV (and raw). If we try to play mp3/ogg, it will likely fail or play static.
        if [ -z "${WARNED_APLAY_FORMAT:-}" ]; then
          echo "Warning: aplay can only play WAV files, but '$file' is not a WAV. Install pw-play, paplay, ffplay, mpv, or play (SoX) for better support." >&2
          WARNED_APLAY_FORMAT=1
        fi
        return 0
      fi
      if [ "$use_bg" = true ]; then
        nohup aplay -q "$file" >/dev/null 2>&1 &
      else
        aplay -q "$file" >/dev/null 2>&1
      fi
      ;;
  esac
}

# --- Kill any previously playing peon-ping sound ---
# macOS must stop/register/start under one kernel lock. Separate shell reads and
# writes let simultaneous hooks all kill the same prior PID, then overlap. flock
# releases automatically after crashes; no polling lock processes or stale locks.
_start_mac_sound() {
  python3 -I - "$PEON_DIR/.sound.pid" "$@" <<'PY_AUDIO'
import fcntl, json, os, pathlib, signal, subprocess, sys, tempfile, time

pidfile = pathlib.Path(sys.argv[1])
identityfile = pidfile.with_name('.sound.identity')

def identity(pid):
    if pid <= 1:
        return None
    try:
        if os.getpgid(pid) != pid:
            return None
        fields = subprocess.check_output(
            ['ps', '-p', str(pid), '-o', 'lstart=', '-o', 'stat=', '-o', 'command='],
            text=True, stderr=subprocess.DEVNULL).strip().split(None, 6)
        if len(fields) != 7 or fields[5].startswith('Z'):
            return None
        return [' '.join(fields[:5]), fields[6]]
    except (OSError, subprocess.CalledProcessError):
        return None

def write_atomic(path, text):
    fd, name = tempfile.mkstemp(dir=path.parent, prefix=path.name + '.')
    try:
        with os.fdopen(fd, 'w') as output:
            output.write(text)
        os.replace(name, path)
    finally:
        if os.path.exists(name):
            os.unlink(name)

with open(pidfile.with_name('.sound.lock'), 'a') as lock:
    fcntl.flock(lock, fcntl.LOCK_EX)
    try:
        old_pid = int(pidfile.read_text().strip())
        old = json.loads(identityfile.read_text())
    except (OSError, ValueError):
        old_pid, old = 0, {}
    # Never signal a legacy/reused/unrelated PID merely because its number is
    # in a file. This record is written only for a detached player we launched.
    recorded_identity = old.get('identity') if isinstance(old, dict) else None
    if (old_pid > 1 and isinstance(recorded_identity, list) and len(recorded_identity) == 2
            and old.get('pid') == old_pid and recorded_identity == identity(old_pid)):
        try:
            os.kill(old_pid, signal.SIGTERM)
        except ProcessLookupError:
            pass
        deadline = time.monotonic() + 0.3
        while identity(old_pid) == old.get('identity'):
            if time.monotonic() >= deadline:
                sys.exit(0)  # a backend ignoring TERM must not cause overlap
            time.sleep(0.01)
    child = subprocess.Popen(sys.argv[2:], stdin=subprocess.DEVNULL,
                             stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                             start_new_session=True)
    child_identity = identity(child.pid)
    if child_identity is None and child.poll() is None:
        child.terminate()  # cannot safely identify this backend for later interruption
    if child_identity is not None:
        write_atomic(identityfile, json.dumps({'pid': child.pid, 'identity': child_identity}))
        write_atomic(pidfile, str(child.pid) + '\n')
PY_AUDIO
}

kill_previous_sound() {
  local pidfile="$PEON_DIR/.sound.pid"
  if [ -f "$pidfile" ]; then
    local old_pid
    old_pid=$(cat "$pidfile" 2>/dev/null)
    if [ -n "$old_pid" ] && kill -0 "$old_pid" 2>/dev/null; then
      kill "$old_pid" 2>/dev/null
    fi
    rm -f "$pidfile"
  fi
}

save_sound_pid() {
  [ -n "${1:-}" ] || return 0
  echo "$1" > "$PEON_DIR/.sound.pid"
}

# _peon_log stub — replaced with a real implementation later in the script
# (after the main Python block that sets _PEON_LOG_FILE). Defined here so
# functions like play_sound can safely call it before the main block runs
# (e.g., via `peon preview` or `peon play` CLI commands).
_peon_log() { :; }

# --- Kill any previously running TTS process ---
kill_previous_tts() {
  local pidfile="$PEON_DIR/.tts.pid"
  if [ -f "$pidfile" ]; then
    local old_pid
    old_pid=$(cat "$pidfile" 2>/dev/null)
    if [ -n "$old_pid" ] && kill -0 "$old_pid" 2>/dev/null; then
      kill "$old_pid" 2>/dev/null
    fi
    rm -f "$pidfile"
  fi
}

save_tts_pid() {
  echo "$1" > "$PEON_DIR/.tts.pid"
}

# --- TTS backend resolution ---
# Maps config values to script filenames. The caller (speak()) resolves
# to an absolute path via find_bundled_script.
_resolve_tts_backend() {
  local backend="${1:-auto}"
  case "$backend" in
    native)     echo "tts-native.sh" ;;
    elevenlabs) echo "tts-elevenlabs.sh" ;;
    minimax)    echo "tts-minimax.sh" ;;
    piper)      echo "tts-piper.sh" ;;
    auto)
      # Probe in priority order: prefer premium when installed.
      # Each candidate is resolved inline (no recursive self-call).
      local candidate
      for candidate in tts-elevenlabs.sh tts-minimax.sh tts-piper.sh tts-native.sh; do  # keep in sync with named cases above
        find_bundled_script "$candidate" >/dev/null 2>&1 || continue
        echo "$candidate" && return 0
      done
      return 1  # no backend available
      ;;
    *) return 1 ;;
  esac
}

# --- TTS speech function ---
# Invokes the resolved TTS backend with text on stdin.
# Args: text
# Reads TTS_BACKEND, TTS_VOICE, TTS_RATE, TTS_VOLUME from environment.
speak() {
  local text="$1"
  [ -z "$text" ] && return 0

  kill_previous_tts

  # _resolve_tts_backend returns a script filename (e.g., "tts-native.sh").
  # find_bundled_script resolves it to an absolute path.
  local script_name
  script_name="$(_resolve_tts_backend "${TTS_BACKEND:-auto}")" || {
    [ "${PEON_DEBUG:-0}" = "1" ] && echo "[tts] no backend resolved for '${TTS_BACKEND:-auto}'" >&2
    return 0
  }
  local abs_script
  abs_script="$(find_bundled_script "$script_name")" 2>/dev/null || {
    [ "${PEON_DEBUG:-0}" = "1" ] && echo "[tts] backend script '$script_name' not found" >&2
    return 0
  }
  [ -x "$abs_script" ] || return 0

  local voice="${TTS_VOICE:-default}"
  local rate="${TTS_RATE:-1.0}"
  local vol="${TTS_VOLUME:-0.5}"

  [ "${PEON_DEBUG:-0}" = "1" ] && echo "[tts] speak: backend=$script_name voice=$voice rate=$rate vol=$vol text='${text:0:60}'" >&2

  if [ "${PEON_TEST:-0}" = "1" ]; then
    printf '%s\n' "$text" | "$abs_script" "$voice" "$rate" "$vol" >/dev/null 2>&1
  else
    # printf '%s\n' is used instead of echo to avoid flag interpretation
    # (e.g., text starting with "-n" or "-e"). Text is passed as $0 to sh -c,
    # avoiding shell interpolation of metacharacters in the text content.
    nohup sh -c 'printf "%s\n" "$0" | "$1" "$2" "$3" "$4"' \
      "$text" "$abs_script" "$voice" "$rate" "$vol" >/dev/null 2>&1 &
    save_tts_pid $!
    [ "${PEON_DEBUG:-0}" = "1" ] && echo "[tts] started PID $!" >&2
  fi
}

# SSH audio routing mode.
# relay (default): current behavior, require relay endpoint.
# auto: try relay first, fallback to local host playback.
# local: always use local host playback.
ssh_audio_mode() {
  local mode="${PEON_SSH_AUDIO_MODE:-relay}"
  case "$mode" in
    relay|auto|local) ;;
    *) mode="relay" ;;
  esac
  echo "$mode"
}

# --- Platform-aware audio playback ---
play_sound() {
  local file="$1" vol="$2"
  _peon_log play "backend=$PEON_PLATFORM file=$(basename "$file") volume=$vol async=true"
  [ "$PEON_PLATFORM" = "mac" ] || kill_previous_sound
  case "$PEON_PLATFORM" in
    mac)
      local player="afplay"
      if [ "${USE_SOUND_EFFECTS_DEVICE:-true}" != "false" ]; then
        local _peon_play
        _peon_play="$(find_bundled_script "peon-play")" && [ -x "$_peon_play" ] && player="$_peon_play"
      fi
      if [ "${PEON_TEST:-0}" = "1" ]; then
        "$player" -v "$vol" "$file" >/dev/null 2>&1
      else
        _start_mac_sound "$player" -v "$vol" "$file"
      fi
      ;;
    wsl)
      local backend="${PEON_WSL_AUDIO_BACKEND:-auto}"
      case "$backend" in auto|soundplayer|mediaplayer) ;; *) backend=auto ;; esac

      _wsl_mediaplayer_probe() {
        local build cache_file probe_wav wpath result
        build=$(powershell.exe -NoProfile -NonInteractive -Command '[System.Environment]::OSVersion.Version.Build' 2>/dev/null | tr -d '\r\n ')
        [ -z "$build" ] && { echo no; return; }
        cache_file="$PEON_DIR/.wsl-mediaplayer-probe-$build"
        if [ -f "$cache_file" ]; then
          cat "$cache_file"
          return
        fi
        probe_wav=$(find "$PEON_DIR/packs" -name '*.wav' -type f 2>/dev/null | head -1)
        [ -z "$probe_wav" ] && { echo no; return; }
        wpath=$(wslpath -w "$probe_wav" 2>/dev/null) || { echo no; return; }
        result=$(powershell.exe -NoProfile -NonInteractive -Command "
          Add-Type -AssemblyName PresentationCore,WindowsBase
          \$disp = [System.Windows.Threading.Dispatcher]::CurrentDispatcher
          \$p = New-Object System.Windows.Media.MediaPlayer
          \$script:opened = \$false
          \$p.add_MediaOpened({ \$script:opened = \$true; \$disp.InvokeShutdown() })
          \$p.add_MediaFailed({ \$disp.InvokeShutdown() })
          \$timer = New-Object System.Windows.Threading.DispatcherTimer
          \$timer.Interval = [TimeSpan]::FromSeconds(2)
          \$timer.add_Tick({ \$disp.InvokeShutdown() })
          \$timer.Start()
          \$p.Open([Uri]'$wpath')
          [System.Windows.Threading.Dispatcher]::Run()
          \$p.Close()
          if (\$script:opened) { 'yes' } else { 'no' }
        " 2>/dev/null | tr -d '\r\n ' | tail -c 3)
        [ "$result" != "yes" ] && result=no
        echo "$result" > "$cache_file" 2>/dev/null
        _peon_log play "wsl_mediaplayer_probe build=$build result=$result"
        echo "$result"
      }

      _wsl_play_mediaplayer() {
        local wpath
        wpath=$(wslpath -w "$file" 2>/dev/null) || { _peon_log play "error=\"wslpath failed\" file=$(basename "$file")"; return 1; }
        powershell.exe -NoProfile -NonInteractive -Command "
          Add-Type -AssemblyName PresentationCore
          \$p = New-Object System.Windows.Media.MediaPlayer
          \$p.Volume = $vol
          Register-ObjectEvent -InputObject \$p -EventName MediaOpened -SourceIdentifier PeonWslOpened | Out-Null
          Register-ObjectEvent -InputObject \$p -EventName MediaFailed -SourceIdentifier PeonWslFailed | Out-Null
          \$p.Open([Uri]'$wpath')
          \$p.Play()
          # Pump the WPF dispatcher so MediaOpened fires and NaturalDuration resolves.
          # Polling \$p.Position against NaturalDuration broke on Windows builds
          # where the duration is not yet available right after Open (HasTimeSpan
          # is False, so TimeSpan reads 00:00:00), which cut playback to ~0ms and
          # left hook events silent (issue #558).
          \$deadline = [datetime]::UtcNow.AddSeconds(5)
          \$opened = \$false
          while ([datetime]::UtcNow -lt \$deadline) {
            [System.Windows.Threading.Dispatcher]::CurrentDispatcher.Invoke(
              [System.Windows.Threading.DispatcherPriority]::Background, [Action]{ }
            )
            if (Get-Event -SourceIdentifier PeonWslFailed -ErrorAction SilentlyContinue) { break }
            if (Get-Event -SourceIdentifier PeonWslOpened -ErrorAction SilentlyContinue) { \$opened = \$true; break }
            Start-Sleep -Milliseconds 50
          }
          if (\$opened) {
            if (\$p.NaturalDuration.HasTimeSpan) {
              \$secs = [math]::Min(\$p.NaturalDuration.TimeSpan.TotalSeconds, 10)
              Start-Sleep -Seconds ([math]::Ceiling(\$secs))
            } else {
              Start-Sleep -Seconds 3
            }
          }
          Unregister-Event -SourceIdentifier PeonWslOpened -ErrorAction SilentlyContinue
          Unregister-Event -SourceIdentifier PeonWslFailed -ErrorAction SilentlyContinue
          \$p.Stop()
          \$p.Close()
        " &>/dev/null &
        save_sound_pid $!
      }

      _wsl_play_soundplayer() {
        local tmpdir tmpwin tmplinux
        tmpdir=$(powershell.exe -NoProfile -NonInteractive -Command '[System.IO.Path]::GetTempPath()' 2>/dev/null | tr -d '\r')
        [ -z "$tmpdir" ] && { _peon_log play "error=\"could not resolve windows temp dir\""; return 1; }
        tmpwin="${tmpdir}peon-ping-sound.wav"
        tmplinux="$(wslpath -u "$tmpwin")" || return 1
        if command -v ffmpeg &>/dev/null; then
          ffmpeg -y -i "$file" -filter:a "volume=$vol" "$tmplinux" 2>/dev/null || return 1
        elif [[ "$file" == *.wav ]]; then
          cp "$file" "$tmplinux" || return 1
        else
          return 1
        fi
        powershell.exe -NoProfile -NonInteractive -Command "
          (New-Object System.Media.SoundPlayer '$tmpwin').PlaySync()
        " &>/dev/null &
        save_sound_pid $!
      }

      case "$backend" in
        mediaplayer)
          _wsl_play_mediaplayer
          ;;
        soundplayer)
          _wsl_play_soundplayer || _peon_log play "error=\"soundplayer backend failed\" file=$(basename "$file")"
          ;;
        auto)
          if [ "$(_wsl_mediaplayer_probe)" = "yes" ]; then
            _wsl_play_mediaplayer
          else
            _wsl_play_soundplayer || _wsl_play_mediaplayer
          fi
          ;;
      esac
      ;;
    devcontainer|ssh)
      local relay_host_default="host.docker.internal"
      [ "$PEON_PLATFORM" = "ssh" ] && relay_host_default="localhost"
      local relay_host="${PEON_RELAY_HOST:-$relay_host_default}"
      local relay_port="${PEON_RELAY_PORT:-19998}"
      local rel_path="${file#$PEON_DIR/}"
      local encoded_path
      encoded_path=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$rel_path" 2>/dev/null || echo "$rel_path")

      local ssh_mode="relay"
      [ "$PEON_PLATFORM" = "ssh" ] && ssh_mode="$(ssh_audio_mode)"

      # SSH local mode bypasses relay and plays on the SSH host.
      if [ "$PEON_PLATFORM" = "ssh" ] && [ "$ssh_mode" = "local" ]; then
        local player
        player=$(detect_linux_player "${LINUX_AUDIO_PLAYER:-}") || player=""
        if [ -n "$player" ]; then
          play_linux_sound "$file" "$vol" "$player"
          [ "${PEON_TEST:-0}" = "1" ] || save_sound_pid $!
        fi
      # SSH auto mode tries relay first, then falls back to local playback.
      elif [ "$PEON_PLATFORM" = "ssh" ] && [ "$ssh_mode" = "auto" ]; then
        if curl -sf --connect-timeout 1 --max-time 2 -H "X-Volume: $vol" \
          "http://${relay_host}:${relay_port}/play?file=${encoded_path}" >/dev/null 2>&1; then
          :
        else
          local player
          player=$(detect_linux_player "${LINUX_AUDIO_PLAYER:-}") || player=""
          if [ -n "$player" ]; then
            play_linux_sound "$file" "$vol" "$player"
            [ "${PEON_TEST:-0}" = "1" ] || save_sound_pid $!
          fi
        fi
      else
        if [ "${PEON_TEST:-0}" = "1" ]; then
          curl -sf -H "X-Volume: $vol" \
            "http://${relay_host}:${relay_port}/play?file=${encoded_path}" 2>/dev/null
        else
          nohup curl -sf -H "X-Volume: $vol" \
            "http://${relay_host}:${relay_port}/play?file=${encoded_path}" >/dev/null 2>&1 &
          save_sound_pid $!
        fi
      fi
      ;;
    linux)
      local player
      player=$(detect_linux_player "${LINUX_AUDIO_PLAYER:-}") || player=""
      if [ -n "$player" ]; then
        play_linux_sound "$file" "$vol" "$player"
        [ "${PEON_TEST:-0}" = "1" ] || save_sound_pid $!
      else
        _peon_log play "error=\"no audio backend found\" searched=\"pw-play,paplay,ffplay,mpv,play,aplay\""
      fi
      ;;
    msys2)
      # Try native MSYS2 players first (ffplay, mpv, play), fall back to PowerShell
      local msys_player
      msys_player=$(detect_linux_player "${LINUX_AUDIO_PLAYER:-}") || msys_player=""
      if [ -n "$msys_player" ]; then
        play_linux_sound "$file" "$vol" "$msys_player"
        [ "${PEON_TEST:-0}" = "1" ] || save_sound_pid $!
      else
        # PowerShell fallback via win-play.ps1
        local wpath win_play_script
        wpath=$(cygpath -w "$file")
        win_play_script="$(find_bundled_script "win-play.ps1")" 2>/dev/null || true
        if [ -n "$win_play_script" ]; then
          local wscript
          wscript=$(cygpath -w "$win_play_script")
          if [ "${PEON_TEST:-0}" = "1" ]; then
            powershell.exe -NoProfile -NonInteractive -File "$wscript" -path "$wpath" -vol "$vol" >/dev/null 2>&1
          else
            nohup powershell.exe -NoProfile -NonInteractive -File "$wscript" -path "$wpath" -vol "$vol" >/dev/null 2>&1 &
            save_sound_pid $!
          fi
        fi
      fi
      ;;
  esac
}

# --- Live tmux client context (click-to-focus) ---
# Echoes "<bundle_id>|<client_tty>|<terminal_pid>" describing the client attached
# to this pane's session at this instant — empty fields when nothing is attached,
# and an empty bundle id off macOS. Memoized because both consumers below want a
# slice of it and the lookup forks ps/lsappinfo a few times.
_peon_tmux_client_context() {
  if [ -n "${_PEON_TMUX_CTX_RESOLVED:-}" ]; then
    printf '%s\n' "${_PEON_TMUX_CTX:-}"
    return 0
  fi
  _PEON_TMUX_CTX_RESOLVED=1
  _PEON_TMUX_CTX=""
  { [ -n "${TMUX:-}" ] && [ -n "${TMUX_PANE:-}" ]; } || return 0
  local _helper
  _helper="$(find_bundled_script "local-focus.sh")" 2>/dev/null || return 0
  [ -x "$_helper" ] || return 0
  _PEON_TMUX_CTX="$("$_helper" --print-context "${TMUX%%,*}" "$TMUX_PANE" "" "$(command -v tmux 2>/dev/null)" 2>/dev/null)"
  printf '%s\n' "$_PEON_TMUX_CTX"
}

# --- Terminal bundle ID detection (macOS click-to-focus) ---
# Returns the macOS bundle identifier for the current terminal emulator,
# or empty string if unknown. Used with terminal-notifier -activate and
# mac-overlay.js click handler to focus the right terminal on notification click.
_mac_terminal_bundle_id() {
  # Inside tmux, ask tmux — not this process's environment. The env below names
  # the emulator the session was FIRST attached from and never updates, so it
  # goes stale the moment the terminal is restarted or the session is re-attached
  # from another one, and it is empty for emulators that export no identity at
  # all (kitty, alacritty). scripts/local-focus.sh derives the app from the
  # client attached right now; see its header for the full rationale.
  if [ -n "${TMUX:-}" ] && ! _is_cmux_session; then
    local _live_bundle
    _live_bundle="$(_peon_tmux_client_context)"
    _live_bundle="${_live_bundle%%|*}"
    [ -n "$_live_bundle" ] && { echo "$_live_bundle"; return; }
  fi

  case "${TERM_PROGRAM:-}" in
    ghostty)
      if _is_cmux_session; then
        _mac_cmux_bundle_id
      else
        echo "com.mitchellh.ghostty"
      fi ;;
    iTerm.app)      echo "com.googlecode.iterm2" ;;
    WarpTerminal)   echo "dev.warp.Warp-Stable" ;;
    Apple_Terminal) echo "com.apple.Terminal" ;;
    zed)            echo "dev.zed.Zed" ;;
    WezTerm)        echo "com.github.wez.wezterm" ;;
    vscode)
      # IDE embedded terminal (Cursor, VS Code, Windsurf all set TERM_PROGRAM=vscode).
      # Async hooks are orphaned from the process tree, so _mac_ide_pid() won't find
      # the IDE. Instead, check which IDE is actually running and return its bundle ID.
      local _bid
      for _candidate in Cursor "Code" Windsurf; do
        _bid=$(osascript -e "tell application \"System Events\" to get bundle identifier of first process whose name is \"$_candidate\"" 2>/dev/null) && [ -n "$_bid" ] && { echo "$_bid"; return; }
      done
      echo "" ;;
    *)
      # Fallback: detect terminal via env vars that survive tmux/screen
      if _is_cmux_session; then
        _mac_cmux_bundle_id
      elif [ -n "${GHOSTTY_RESOURCES_DIR:-}" ]; then
        echo "com.mitchellh.ghostty"
      elif [ -n "${ITERM_SESSION_ID:-}" ]; then
        echo "com.googlecode.iterm2"
      elif [ -n "${WARP_IS_LOCAL_SHELL_SESSION:-}" ]; then
        echo "dev.warp.Warp-Stable"
      elif [ -n "${KITTY_WINDOW_ID:-}" ] || [ -n "${KITTY_PID:-}" ]; then
        # kitty and alacritty set no TERM_PROGRAM, so they only ever reach here.
        echo "net.kovidgoyal.kitty"
      elif [ -n "${ALACRITTY_WINDOW_ID:-}" ] || [ -n "${ALACRITTY_SOCKET:-}" ]; then
        echo "org.alacritty"
      elif [ -n "${__CFBundleIdentifier:-}" ]; then
        # GUI hosts that run the agent without a terminal emulator — Codex desktop
        # (com.openai.codex), Claude Code desktop (com.anthropic.claudefordesktop) —
        # set no TERM_PROGRAM at all, so nothing above matches and the overlay is
        # click-through. Every process launched from a macOS app bundle inherits
        # the host's __CFBundleIdentifier, which is exactly the app showing the
        # session; activating it is the right click-to-focus target. Known
        # terminals never reach this arm: their TERM_PROGRAM/env cases win above.
        echo "$__CFBundleIdentifier"
      else
        echo ""
      fi ;;
  esac
}

_is_cmux_session() {
  { [ -n "${CMUX_SURFACE_ID:-}" ] || [ -n "${CMUX_PANEL_ID:-}" ]; } && { [ -n "${CMUX_SOCKET_PATH:-}" ] || [ -n "${CMUX_SOCKET:-}" ]; }
}

_cmux_cli_path() {
  if [ -n "${CMUX_BUNDLED_CLI_PATH:-}" ] && [ -x "${CMUX_BUNDLED_CLI_PATH:-}" ]; then
    printf '%s\n' "$CMUX_BUNDLED_CLI_PATH"
    return
  fi
  command -v cmux 2>/dev/null || true
}

_mac_cmux_bundle_id() {
  [ -n "${PEON_CMUX_BUNDLE_ID:-}" ] && { echo "$PEON_CMUX_BUNDLE_ID"; return; }

  local _name _bid
  for _name in cmux "cmux DEV" "cmux NIGHTLY"; do
    _bid=$(osascript -e "tell application \"System Events\" to get bundle identifier of first process whose name is \"$_name\"" 2>/dev/null) && [ -n "$_bid" ] && { echo "$_bid"; return; }
  done

  echo "com.cmuxterm.app"
}

_cmux_surface_is_current() {
  local cmux_cli
  cmux_cli="$(_cmux_cli_path)"
  [ -n "$cmux_cli" ] || return 1
  [ -n "${CMUX_SURFACE_ID:-}" ] || return 1

  local identify_json
  if [ -n "${CMUX_WORKSPACE_ID:-}" ]; then
    identify_json=$("$cmux_cli" --json identify --workspace "$CMUX_WORKSPACE_ID" --surface "$CMUX_SURFACE_ID" 2>/dev/null || true)
  else
    identify_json=$("$cmux_cli" --json identify --surface "$CMUX_SURFACE_ID" 2>/dev/null || true)
  fi
  [ -n "$identify_json" ] || return 1

  # cmux identify payloads have used both surface/panel and id/ref fields. Accept
  # all known shapes so focus suppression does not depend on one CLI revision.
  IDENTIFY_JSON="$identify_json" python3 - "$CMUX_SURFACE_ID" "${CMUX_WORKSPACE_ID:-}" <<'PY' >/dev/null 2>&1
import json
import os
import sys

expected_surface = sys.argv[1]
expected_workspace = sys.argv[2] if len(sys.argv) > 2 else ""

try:
    payload = json.loads(os.environ.get("IDENTIFY_JSON", ""))
except Exception:
    sys.exit(1)

focused = payload.get("focused") or {}
caller = payload.get("caller") or {}
if not isinstance(focused, dict):
    sys.exit(1)
if not isinstance(caller, dict):
    caller = {}

focused_surface = focused.get("surface_id") or focused.get("surface_ref") or focused.get("tab_id") or focused.get("tab_ref")
caller_surface = caller.get("surface_id") or caller.get("surface_ref") or caller.get("tab_id") or caller.get("tab_ref") or expected_surface
focused_workspace = focused.get("workspace_id") or focused.get("workspace_ref")
caller_workspace = caller.get("workspace_id") or caller.get("workspace_ref") or expected_workspace

if focused_surface and caller_surface and focused_surface == caller_surface:
    if not caller_workspace or not focused_workspace or focused_workspace == caller_workspace:
        sys.exit(0)

sys.exit(1)
PY
}

# --- Update the cmux sidebar status pill for this workspace ---
# The helper owns cmux-specific policy and CLI calls; peon.sh only forwards the
# upstream status context it already computed.
_cmux_update_status() {
  local cmux_status_presentation
  cmux_status_presentation="$(find_bundled_script "cmux-status-presentation.sh")" 2>/dev/null || return 0
  "$cmux_status_presentation" update "${EVENT:-}" "${STATUS:-}" "${IDE_LABEL:-}" "${SESSION_ID:-}" >/dev/null 2>&1 || true
}

_cmux_update_status_async() {
  if [ "${PEON_TEST:-0}" = "1" ]; then
    _cmux_update_status
  else
    # Status mirroring is cosmetic; it should not delay sounds, notifications,
    # or the hook process returning control to the IDE.
    ( _cmux_update_status ) >/dev/null 2>&1 &
  fi
}

# --- IDE ancestor PID detection (macOS click-to-focus for GUI IDEs) ---
# Walks up the process tree from the current PID looking for a known IDE.
# Returns the IDE PID, or 0 if none found. Skips "Helper" child processes.
_mac_ide_pid() {
  local _check=$$
  local _ide_pid=0
  local _i _comm
  for _i in 1 2 3 4 5 6 7 8 9 10; do
    _check=$(ps -p "$_check" -o ppid= 2>/dev/null | tr -d ' ')
    [ -z "$_check" ] || [ "$_check" = "1" ] || [ "$_check" = "0" ] && break
    _comm=$(ps -p "$_check" -o comm= 2>/dev/null)
    echo "$_comm" | grep -qi "helper" && continue
    if echo "$_comm" | grep -qi "cursor\|windsurf\|zed\| code"; then
      _ide_pid=$_check
      break
    fi
  done
  echo "$_ide_pid"
}

# --- Derive bundle ID from a running process PID (macOS) ---
# Uses lsappinfo (macOS built-in) to look up the bundle identifier of a
# running application by its PID. Returns empty string on failure.
_mac_bundle_id_from_pid() {
  local pid="$1"
  [ -z "$pid" ] || [ "$pid" = "0" ] && return
  lsappinfo info -only bundleid -app pid:"$pid" 2>/dev/null \
    | sed -n 's/.*="\([^"]*\)".*/\1/p'
}

# --- Resolve session TTY (for iTerm2 tab-level focus detection) ---
# Walks the process tree to find an ancestor with a real tty, then exports
# PEON_SESSION_TTY. No-ops if already resolved.
_resolve_session_tty() {
  [ -n "${PEON_SESSION_TTY:-}" ] && return 0
  if [ -n "${TMUX:-}" ]; then
    # Take the tty from the same deterministic client pick the click path uses:
    # with several clients on one session, an untargeted `display-message`
    # answers for whichever tmux considers current, which need not be ours.
    PEON_SESSION_TTY="$(_peon_tmux_client_context)"
    PEON_SESSION_TTY="${PEON_SESSION_TTY#*|}"
    PEON_SESSION_TTY="${PEON_SESSION_TTY%%|*}"
    [ -z "$PEON_SESSION_TTY" ] && \
      PEON_SESSION_TTY=$(tmux display-message -p '#{client_tty}' 2>/dev/null || true)
  else
    # Walk the full process tree; keep the LAST (highest ancestor) tty found.
    # Claude Code spawns hooks from worker processes that may have their own
    # ptys, so the first tty in the tree is often a worker pty, not the
    # terminal tty. The highest ancestor with a tty is the terminal session.
    # The hook has usually done this exact walk already (_PEON_HOOK_TTY, same
    # $PPID, same rule), so reuse it; the CLI paths that get here first walk now.
    local last_tty
    if [ -n "${_PEON_HOOK_TTY+set}" ]; then
      last_tty="$_PEON_HOOK_TTY"
    else
      last_tty=$(_peon_walk_tty)
    fi
    PEON_SESSION_TTY="${last_tty:+/dev/$last_tty}"
  fi
  export PEON_SESSION_TTY
}

# Prints the tty of the highest ancestor process that has one (see above for
# why the highest). Runs on every hook event, so it reads the process table
# with one `ps` and walks it in awk: the old walk ran a `ps | sed` pair twice
# per ancestor, about 50 processes per event.
_peon_walk_tty() {
  local _w="${PPID:-}" _last="" _t
  _last=$(ps -A -o pid=,ppid=,tty= 2>/dev/null | awk -v p="$_w" '
    { pp[$1] = $2; tt[$1] = $3 }
    END {
      if (NR == 0) { print "-"; exit }   # no table: tell the caller to fall back
      last = ""
      # The step cap only guards against a malformed table that loops.
      for (n = 0; p + 0 > 1 && (p in pp) && n < 256; n++) {
        if (tt[p] != "" && tt[p] != "??") last = tt[p]
        p = pp[p]
      }
      print last
    }')
  if [ "$_last" = "-" ]; then
    # No process table (a ps without -A or -o): walk with one ps per step.
    _last=""
    while [ -n "$_w" ] && [ "$_w" -gt 1 ] 2>/dev/null; do
      _t=$(ps -p "$_w" -o tty= 2>/dev/null | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' || true)
      [ -n "$_t" ] && [ "$_t" != "??" ] && _last="$_t"
      _w=$(ps -p "$_w" -o ppid= 2>/dev/null | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' || true)
    done
  fi
  echo "$_last"
}

# --- Ghostty active terminal match ---
# Titles and working directories collide between tabs. Newer Ghostty versions
# expose the terminal TTY; only that exact session identity can suppress a
# notification. Older versions (or disabled scripting) must fail open and notify.
_ghostty_terminal_is_current() {
  local active_tty
  [ -n "${PEON_SESSION_TTY:-}" ] || return 1
  active_tty=$(osascript -e 'tell application "Ghostty"
    try
      return tty of (focused terminal of selected tab of front window)
    on error
      return ""
    end try
  end tell' 2>/dev/null || true)
  [ -n "$active_tty" ] && [ "$active_tty" = "$PEON_SESSION_TTY" ]
}

# --- Platform-aware notification ---
# Args: msg, title, color (red/blue/yellow)
send_notification() {
  local msg="$1" title="$2" color="${3:-red}"
  local icon_path="${4:-}"

  # Synchronous mode for tests (avoid race with backgrounded processes)
  local use_bg=true
  [ "${PEON_TEST:-0}" = "1" ] && use_bg=false

  case "$PEON_PLATFORM" in
    mac|wsl|linux|msys2)
      # Delegate to shared notify.sh script
      local notify_script
      notify_script="$(find_bundled_script "notify.sh")" 2>/dev/null || true
      [ -z "$notify_script" ] && return 0

      # Set env vars for notify.sh
      export PEON_PLATFORM
      export PEON_NOTIF_STYLE="${NOTIF_STYLE:-overlay}"
      export PEON_NOTIF_POSITION="${NOTIF_POSITION:-top-center}"
      export PEON_NOTIF_DISMISS="${NOTIF_DISMISS:-4}"
      export PEON_NOTIF_ALL_SCREENS="${NOTIF_ALL_SCREENS:-true}"
      export PEON_DIR
      export PEON_SYNC="0"
      [ "${PEON_TEST:-0}" = "1" ] && export PEON_SYNC="1"
      if [ "$PEON_PLATFORM" = "mac" ]; then
        # Prime the live tmux client lookup here, in this shell: both consumers
        # below run in command substitutions, where the memoization would die
        # with the subshell and the lookup would run twice.
        _peon_tmux_client_context >/dev/null
        export PEON_BUNDLE_ID="$(_mac_terminal_bundle_id)"
        export PEON_IDE_PID="$(_mac_ide_pid)"
        # Warp's per-session deep link; opening it on click focuses the exact tab.
        export PEON_WARP_FOCUS_URL="${WARP_FOCUS_URL:-}"
        _peon_cmux_surface="${CMUX_SURFACE_ID:-${CMUX_PANEL_ID:-}}"
        _peon_cmux_cli="$(_cmux_cli_path)"
        if [ -n "${CMUX_WORKSPACE_ID:-}" ] && [ -n "$_peon_cmux_surface" ] && [ -n "$_peon_cmux_cli" ]; then
          export PEON_CMUX_WORKSPACE_ID="${CMUX_WORKSPACE_ID:-}"
          export PEON_CMUX_SURFACE_ID="$_peon_cmux_surface"
          export PEON_CMUX_SOCKET_PATH="${CMUX_SOCKET_PATH:-${CMUX_SOCKET:-}}"
          export PEON_CMUX_CLI="$_peon_cmux_cli"
        else
          export PEON_CMUX_WORKSPACE_ID=""
          export PEON_CMUX_SURFACE_ID=""
          export PEON_CMUX_SOCKET_PATH=""
          export PEON_CMUX_CLI=""
        fi
        # Fallback: if no terminal bundle ID but we found an IDE ancestor,
        # derive the bundle ID from the IDE PID (for embedded terminals like Cursor)
        if [ -z "$PEON_BUNDLE_ID" ] && [ "${PEON_IDE_PID:-0}" != "0" ]; then
          PEON_BUNDLE_ID="$(_mac_bundle_id_from_pid "$PEON_IDE_PID")"
        fi
        # Resolve session TTY for iTerm2 tab/window focus
        _resolve_session_tty
      fi
      export PEON_MSG_SUBTITLE="${MSG_SUBTITLE:-}"
      export PEON_NOTIFY_TYPE="${NOTIFY_TYPE:-}"
      export PEON_NOTIF_CLOSE_BUTTON="${NOTIF_CLOSE_BUTTON:-true}"
      export PEON_SESSION_ID="${SESSION_ID:-}"
      export PEON_NOTIF_STACKING="${NOTIF_STACKING:-true}"
      bash "$notify_script" "$msg" "$title" "$color" "$icon_path"
      ;;
    devcontainer|ssh)
      local relay_host_default="host.docker.internal"
      [ "$PEON_PLATFORM" = "ssh" ] && relay_host_default="localhost"
      local relay_host="${PEON_RELAY_HOST:-$relay_host_default}"
      local relay_port="${PEON_RELAY_PORT:-19998}"
      local json_title json_msg
      json_title=$(python3 -c "import json,sys; print(json.dumps(sys.argv[1]))" "$title" 2>/dev/null || echo "\"$title\"")
      json_msg=$(python3 -c "import json,sys; print(json.dumps(sys.argv[1]))" "$msg" 2>/dev/null || echo "\"$msg\"")

      # Build the request body, embedding click-to-focus context in a `focus`
      # object so the Mac can, on click, raise the terminal tab hosting this ssh
      # session and switch the *remote* tmux to this agent's pane. Everything is
      # assembled by python3 (fed via env, never shell-interpolated) so untrusted
      # strings can't break out of the JSON. `focus` is only emitted for real SSH
      # sessions inside tmux — a devcontainer's tmux socket lives in the container
      # and is unreachable from the Mac, so it stays out.
      # Resolve the tmux binary that runs THIS session's server. The host must
      # use the same binary when it reaches back in over ssh — a stock
      # non-interactive ssh often lands on a different/older tmux (e.g. system
      # 2.8 vs the server's 3.7b), and a version-mismatched client just prints
      # "lost server" and the pane never switches. $TMUX is
      # "<socket>,<server_pid>,<session>", so /proc/<server_pid>/exe is the
      # exact server binary; fall back to whatever tmux is on PATH.
      local _pp_tmux_bin=""
      if [ -n "${TMUX:-}" ]; then
        local _pp_spid
        _pp_spid="$(printf '%s' "$TMUX" | cut -d, -f2)"
        [ -n "$_pp_spid" ] && _pp_tmux_bin="$(readlink -f "/proc/$_pp_spid/exe" 2>/dev/null)"
        [ -z "$_pp_tmux_bin" ] && _pp_tmux_bin="$(command -v tmux 2>/dev/null)"
      fi

      local relay_body=""
      relay_body=$(
        PP_TITLE="$title" PP_MSG="$msg" PP_COLOR="$color" \
        PP_PLATFORM="$PEON_PLATFORM" \
        PP_HOST="$(hostname -f 2>/dev/null || hostname 2>/dev/null || echo '')" \
        PP_SSH_CONN="${SSH_CONNECTION:-}" \
        PP_TMUX="${TMUX:-}" PP_TMUX_PANE="${TMUX_PANE:-}" \
        PP_TMUX_BIN="$_pp_tmux_bin" \
        PP_SESSION_ID="${SESSION_ID:-}" PP_RELAY_PORT="$relay_port" \
        python3 - <<'PYBODY' 2>/dev/null
import json, os
body = {
    "title": os.environ.get("PP_TITLE", ""),
    "message": os.environ.get("PP_MSG", ""),
    "color": os.environ.get("PP_COLOR", "red") or "red",
}
platform = os.environ.get("PP_PLATFORM", "")
tmux = os.environ.get("PP_TMUX", "")
if platform == "ssh" and tmux:
    ssh_conn = os.environ.get("PP_SSH_CONN", "")
    parts = ssh_conn.split()
    server_ip = parts[2] if len(parts) >= 3 else ""
    body["focus"] = {
        "host": os.environ.get("PP_HOST", ""),
        "server_ip": server_ip,
        "tmux_socket": tmux.split(",", 1)[0],
        "tmux_pane": os.environ.get("PP_TMUX_PANE", ""),
        "tmux_bin": os.environ.get("PP_TMUX_BIN", ""),
        "session_id": os.environ.get("PP_SESSION_ID", ""),
        "ssh_conn": ssh_conn,
        "relay_port": os.environ.get("PP_RELAY_PORT", ""),
    }
print(json.dumps(body))
PYBODY
      )
      # Fallback when python3 is unavailable: minimal body, no focus context.
      [ -z "$relay_body" ] && relay_body="{\"title\":${json_title},\"message\":${json_msg},\"color\":\"$color\"}"

      if [ "$use_bg" = true ]; then
        nohup curl -sf -X POST \
          -H "Content-Type: application/json" \
          -d "$relay_body" \
          "http://${relay_host}:${relay_port}/notify" >/dev/null 2>&1 &
      else
        curl -sf -X POST \
          -H "Content-Type: application/json" \
          -d "$relay_body" \
          "http://${relay_host}:${relay_port}/notify" >/dev/null 2>&1
      fi
      ;;
  esac
}

# --- Platform-aware terminal focus check ---
# Returns 0 if the agent's own tmux pane is the one currently on screen
# (active pane, active window, attached session); 1 if it's in a background
# tmux window/pane or a detached session. No-op (returns 0) outside tmux or
# when the state can't be determined, so callers fall through to app checks.
_tmux_pane_is_current() {
  [ -n "${TMUX:-}" ] || return 0
  local pane info attached window_active pane_active
  pane="${TMUX_PANE:-}"
  if [ -n "$pane" ]; then
    info=$(tmux display-message -p -t "$pane" '#{session_attached} #{window_active} #{pane_active}' 2>/dev/null || true)
  else
    info=$(tmux display-message -p '#{session_attached} #{window_active} #{pane_active}' 2>/dev/null || true)
  fi
  [ -z "$info" ] && return 0
  attached=$(printf '%s\n' "$info" | awk '{print $1}')
  window_active=$(printf '%s\n' "$info" | awk '{print $2}')
  pane_active=$(printf '%s\n' "$info" | awk '{print $3}')
  if [ "${attached:-0}" -ge 1 ] 2>/dev/null && [ "$window_active" = "1" ] && [ "$pane_active" = "1" ]; then
    return 0
  fi
  return 1
}

terminal_is_focused() {
  # tmux-aware short-circuit: if this agent's pane isn't the one on screen
  # (background window/pane or detached session), treat as NOT focused so the
  # notification fires regardless of which terminal app is frontmost.
  if [ -n "${TMUX:-}" ] && ! _tmux_pane_is_current; then
    return 1
  fi
  case "$PEON_PLATFORM" in
    mac)
      local frontmost
      frontmost=$(osascript -e 'tell application "System Events" to get name of first process whose frontmost is true' 2>/dev/null)
      case "$frontmost" in
        iTerm2)
          # iTerm2 is frontmost, but check if OUR tab/pane is active.
          # Scan ALL windows (not just "current window") because users may
          # have multiple iTerm2 windows; try/catch handles special windows
          # (hotkey windows, etc.) that have no tabs.
          local my_tty="${PEON_SESSION_TTY:-}"
          if [ -z "$my_tty" ]; then
            return 0  # No TTY info, assume focused
          fi
          local active_ttys
          active_ttys=$(osascript -e 'tell application "iTerm2"
            set ttys to {}
            repeat with w in windows
              try
                set end of ttys to tty of current session of current tab of w
              end try
            end repeat
            return ttys
          end tell' 2>/dev/null || true)
          local IFS=','
          for _t in $active_ttys; do
            _t="${_t## }"  # trim leading space from AppleScript list format
            [ "$_t" = "$my_tty" ] && return 0
          done
          return 1  # Different tab/pane is active in all windows — notify
          ;;
        Ghostty|ghostty)
          # Desktop focus gating runs before send_notification(), even when
          # sound-focus suppression is off. Resolve our session identity here;
          # the cached hook TTY avoids a second process-tree walk.
          _resolve_session_tty
          _ghostty_terminal_is_current
          return $?
          ;;
        cmux|cmux\ *)
          if _is_cmux_session; then
            _cmux_surface_is_current
            return $?
          fi
          return 0
          ;;
        Terminal|Warp|Alacritty|kitty|WezTerm) return 0 ;;
        *) return 1 ;;
      esac
      ;;
    wsl|msys2)
      # Checking Windows focus from WSL/MSYS2 adds too much latency; always notify
      return 1
      ;;
    devcontainer|ssh)
      # Cannot detect host window focus from a container/remote; always notify
      return 1
      ;;
    linux)
      # Only use xdotool on X11; fallback to always notify on Wayland or if xdotool is missing
      if [ "${XDG_SESSION_TYPE:-}" = "x11" ] && command -v xdotool &>/dev/null; then
        local win_name win_class win_name_lower win_class_lower
        win_name=$(xdotool getactivewindow getwindowname 2>/dev/null || echo "")
        win_class=$(xdotool getactivewindow getwindowclassname 2>/dev/null || echo "")
        win_name_lower=$(printf '%s' "$win_name" | tr '[:upper:]' '[:lower:]')
        win_class_lower=$(printf '%s' "$win_class" | tr '[:upper:]' '[:lower:]')

        case "$win_class_lower" in
          alacritty|kitty|org.wezfurlong.wezterm|wezterm|foot|tilix|gnome-terminal|gnome-terminal-server|xterm|xfce4-terminal|sakura|terminator|st|st-256color|urxvt|ghostty|konsole)
            return 0
            ;;
        esac

        case "$win_name_lower" in
          *terminal*|*konsole*|*alacritty*|*kitty*|*wezterm*|*foot*|*tilix*|*gnome-terminal*|*xterm*|*xfce4-terminal*|*sakura*|*terminator*|*urxvt*|*ghostty*)
            return 0
            ;;
        esac
      fi
      return 1
      ;;
    *)
      return 1
      ;;
  esac
}

# --- Mobile push notification ---
# Sends push notifications to phone via ntfy.sh, Pushover, or Telegram.
# Config: config.json → mobile_notify: { service, topic/user_key/chat_id, ... }
send_mobile_notification() {
  local msg="$1" title="$2" color="${3:-red}"
  local config="$CONFIG_PY"

  # Read mobile config via Python (fast, single invocation)
  local mobile_vars
  export PEON_ENV_CONFIG_RO="$config"
  mobile_vars=$(python3 -c "
import json, sys, shlex, os
q = shlex.quote
try:
    cfg = json.load(open(os.environ.get('PEON_ENV_CONFIG_RO', '')))
    mn = cfg.get('mobile_notify', {})
except Exception:
    mn = {}
if not mn or not mn.get('enabled', True):
    print('MOBILE_SERVICE=')
    sys.exit(0)
service = mn.get('service', '')
print('MOBILE_SERVICE=' + q(service))
print('MOBILE_TOPIC=' + q(mn.get('topic', '')))
print('MOBILE_SERVER=' + q(mn.get('server', 'https://ntfy.sh')))
print('MOBILE_TOKEN=' + q(mn.get('token', '')))
print('MOBILE_USER_KEY=' + q(mn.get('user_key', '')))
print('MOBILE_APP_TOKEN=' + q(mn.get('app_token', '')))
print('MOBILE_CHAT_ID=' + q(mn.get('chat_id', '')))
print('MOBILE_BOT_TOKEN=' + q(mn.get('bot_token', '')))
print('MOBILE_PRIORITY=' + q(str(mn.get('priority', '') or '')))
" 2>/dev/null) || return 0

  safe_eval_python "$mobile_vars" || return 0

  [ -z "$MOBILE_SERVICE" ] && return 0

  # Map color to priority
  local priority="default"
  case "$color" in
    red) priority="high" ;;
    yellow) priority="default" ;;
    blue) priority="low" ;;
  esac

  # An explicit priority in config overrides the color-derived default.
  # Accepts ntfy priority names (max/urgent, high, default, low, min) or
  # numbers 1-5. Invalid values are ignored so behavior stays predictable.
  # Useful on iOS, where lower tiers often arrive silently.
  if [ -n "${MOBILE_PRIORITY:-}" ]; then
    case "$MOBILE_PRIORITY" in
      max|urgent|5|high|4|default|3|low|2|min|1) priority="$MOBILE_PRIORITY" ;;
    esac
  fi

  # Synchronous mode for tests (avoid race with backgrounded curl)
  local use_bg=true
  [ "${PEON_TEST:-0}" = "1" ] && use_bg=false

  case "$MOBILE_SERVICE" in
    ntfy)
      [ -z "$MOBILE_TOPIC" ] && return 0
      local ntfy_url="${MOBILE_SERVER}/${MOBILE_TOPIC}"
      local -a auth_args=()
      [ -n "$MOBILE_TOKEN" ] && auth_args=(-H "Authorization: Bearer ${MOBILE_TOKEN}")
      if [ "$use_bg" = true ]; then
        nohup curl -sf \
          -H "Title: $title" \
          -H "Priority: $priority" \
          -H "Tags: video_game" \
          "${auth_args[@]+"${auth_args[@]}"}" \
          -d "$msg" \
          "$ntfy_url" >/dev/null 2>&1 &
      else
        curl -sf \
          -H "Title: $title" \
          -H "Priority: $priority" \
          -H "Tags: video_game" \
          "${auth_args[@]+"${auth_args[@]}"}" \
          -d "$msg" \
          "$ntfy_url" >/dev/null 2>&1
      fi
      ;;
    pushover)
      [ -z "$MOBILE_USER_KEY" ] || [ -z "$MOBILE_APP_TOKEN" ] && return 0
      local po_priority=0
      case "$priority" in
        max|urgent|5) po_priority=1 ;;
        high|4) po_priority=1 ;;
        low|2) po_priority=-1 ;;
        min|1) po_priority=-2 ;;
      esac
      if [ "$use_bg" = true ]; then
        nohup curl -sf \
          -d "token=${MOBILE_APP_TOKEN}" \
          -d "user=${MOBILE_USER_KEY}" \
          -d "title=${title}" \
          -d "message=${msg}" \
          -d "priority=${po_priority}" \
          "https://api.pushover.net/1/messages.json" >/dev/null 2>&1 &
      else
        curl -sf \
          -d "token=${MOBILE_APP_TOKEN}" \
          -d "user=${MOBILE_USER_KEY}" \
          -d "title=${title}" \
          -d "message=${msg}" \
          -d "priority=${po_priority}" \
          "https://api.pushover.net/1/messages.json" >/dev/null 2>&1
      fi
      ;;
    telegram)
      [ -z "$MOBILE_BOT_TOKEN" ] || [ -z "$MOBILE_CHAT_ID" ] && return 0
      local tg_text="${title}%0A${msg}"
      if [ "$use_bg" = true ]; then
        nohup curl -sf "https://api.telegram.org/bot$MOBILE_BOT_TOKEN/sendMessage" \
          -d "chat_id=$MOBILE_CHAT_ID" \
          -d "text=${tg_text}" >/dev/null 2>&1 &
      else
        curl -sf "https://api.telegram.org/bot$MOBILE_BOT_TOKEN/sendMessage" \
          -d "chat_id=$MOBILE_CHAT_ID" \
          -d "text=${tg_text}" >/dev/null 2>&1
      fi
      ;;
  esac
}

# --- CLI subcommands (must come before INPUT=$(cat) which blocks on stdin) ---
PAUSED_FILE="$PEON_DIR/.paused"

# --- Sync shared config to OpenCode adapter config ---
# The OpenCode adapter is a standalone TypeScript plugin with its own config.json.
# After any CLI command that writes config or paused state, we sync shared keys
# so changes take effect in OpenCode without manual editing.
_ADAPTER_CONFIG_DIRS=()
_xdg="${XDG_CONFIG_HOME:-$HOME/.config}"
[ -d "$_xdg/opencode/peon-ping" ] && _ADAPTER_CONFIG_DIRS+=("$_xdg/opencode/peon-ping")
unset _xdg

sync_adapter_configs() {
  [ ${#_ADAPTER_CONFIG_DIRS[@]} -eq 0 ] && return 0
  for _dir in "${_ADAPTER_CONFIG_DIRS[@]}"; do
    _target="$_dir/config.json"
    export PEON_ENV_SYNC_SRC="$CONFIG_PY" PEON_ENV_SYNC_DST="$_target"
    python3 -c "
import json, sys, os

src_path = os.environ.get('PEON_ENV_SYNC_SRC', '')
dst_path = os.environ.get('PEON_ENV_SYNC_DST', '')

# Keys shared between peon.sh and standalone adapters
SHARED_KEYS = (
    'default_pack', 'active_pack', 'volume', 'enabled', 'desktop_notifications',
    'pack_rotation', 'pack_rotation_mode', 'path_rules', 'exclude_dirs',
    'ide_rules', 'mobile_notify'
)

try:
    src = json.load(open(src_path))
except Exception:
    sys.exit(0)

try:
    dst = json.load(open(dst_path))
except Exception:
    dst = {}

changed = False
for key in SHARED_KEYS:
    if key in src and src[key] != dst.get(key):
        dst[key] = src[key]
        changed = True

src_categories = src.get('categories')
if isinstance(src_categories, dict):
    dst_categories = dst.get('categories')
    if not isinstance(dst_categories, dict):
        dst_categories = {}
    merged_categories = dict(dst_categories)
    for key, value in src_categories.items():
        if merged_categories.get(key) != value:
            merged_categories[key] = value
            changed = True
    if merged_categories != dst.get('categories'):
        dst['categories'] = merged_categories
        changed = True

threshold_map = (
    ('annoyed_threshold', 'spam_threshold'),
    ('annoyed_window_seconds', 'spam_window_seconds'),
)
for src_key, dst_key in threshold_map:
    if src_key in src and src[src_key] != dst.get(dst_key):
        dst[dst_key] = src[src_key]
        changed = True

if changed:
    os.makedirs(os.path.dirname(dst_path), exist_ok=True)
    json.dump(dst, open(dst_path, 'w'), indent=2)
" 2>/dev/null || true
  done
}

sync_adapter_paused() {
  [ ${#_ADAPTER_CONFIG_DIRS[@]} -eq 0 ] && return 0
  for _dir in "${_ADAPTER_CONFIG_DIRS[@]}"; do
    if [ -f "$PAUSED_FILE" ]; then
      touch "$_dir/.paused"
    else
      rm -f "$_dir/.paused"
    fi
  done
}

LOG_DIR="$PEON_DIR/logs"

# Prune log files older than debug_retention_days.
# Uses filename-based date parsing (peon-ping-YYYY-MM-DD.log) for cross-platform consistency.
_prune_old_logs() {
  local retention_days="${1:-7}"
  [ ! -d "$LOG_DIR" ] && return 0
  local today_epoch
  today_epoch=$(date +%s)
  local cutoff_epoch=$(( today_epoch - retention_days * 86400 ))
  for logfile in "$LOG_DIR"/peon-ping-*.log; do
    [ -f "$logfile" ] || continue
    local basename="${logfile##*/}"
    # Extract YYYY-MM-DD from peon-ping-YYYY-MM-DD.log
    local date_part="${basename#peon-ping-}"
    date_part="${date_part%.log}"
    # Validate date format (YYYY-MM-DD)
    case "$date_part" in
      [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;;
      *) continue ;;
    esac
    # Parse date to epoch (portable: use date -d on Linux, date -j on macOS)
    local file_epoch
    if date -d "$date_part" +%s >/dev/null 2>&1; then
      file_epoch=$(date -d "$date_part" +%s 2>/dev/null) || continue
    elif date -j -f "%Y-%m-%d" "$date_part" +%s >/dev/null 2>&1; then
      file_epoch=$(date -j -f "%Y-%m-%d" "$date_part" +%s 2>/dev/null) || continue
    else
      continue
    fi
    if [ "$file_epoch" -lt "$cutoff_epoch" ]; then
      rm -f "$logfile"
    fi
  done
}

case "${1:-}" in
  pause|mute)   touch "$PAUSED_FILE"; sync_adapter_paused; echo "peon-ping: sounds paused (run 'peon toggle' to unpause)"; exit 0 ;;
  resume|unmute)  rm -f "$PAUSED_FILE"; sync_adapter_paused; echo "peon-ping: sounds resumed"; exit 0 ;;
  toggle)
    if [ -f "$PAUSED_FILE" ]; then rm -f "$PAUSED_FILE"; echo "peon-ping: sounds resumed"
    else touch "$PAUSED_FILE"; echo "peon-ping: sounds paused (run 'peon toggle' to unpause)"; fi
    sync_adapter_paused; exit 0 ;;
  status)
    [ -f "$PAUSED_FILE" ] && echo "peon-ping: paused" || echo "peon-ping: active"
    # Run headphone detection in bash before Python
    _headphones_detected=true
    detect_headphones || _headphones_detected=false
    _verbose_flag="${2:-}"
    # Linux audio player must be probed in bash (Python can't shell out
    # to the priority chain). Other platforms map to a fixed string in Python.
    _linux_player=""
    if [ "$PEON_PLATFORM" = "linux" ]; then
      _linux_player=$(detect_linux_player "${LINUX_AUDIO_PLAYER:-}" 2>/dev/null || true)
    fi
    # Relay status (ssh/devcontainer): kill -0 needs shell.
    _relay_status=""
    if [ "$PEON_PLATFORM" = "ssh" ] || [ "$PEON_PLATFORM" = "devcontainer" ]; then
      _relay_host_default="localhost"
      [ "$PEON_PLATFORM" = "devcontainer" ] && _relay_host_default="host.docker.internal"
      _relay_host="${PEON_RELAY_HOST:-$_relay_host_default}"
      _relay_port="${PEON_RELAY_PORT:-19998}"
      _relay_pid_file="$PEON_DIR/.relay.pid"
      if [ -f "$_relay_pid_file" ]; then
        _rpid=$(cat "$_relay_pid_file" 2>/dev/null)
        if [ -n "$_rpid" ] && kill -0 "$_rpid" 2>/dev/null; then
          _relay_status="running on ${_relay_host}:${_relay_port}"
        else
          _relay_status="not running (stale pid file at ${_relay_pid_file})"
        fi
      else
        _relay_status="not running"
      fi
    fi
    export PEON_STATUS_LINUX_PLAYER="$_linux_player"
    export PEON_STATUS_RELAY_STATUS="$_relay_status"
    export PEON_ENV_HEADPHONES_DETECTED="$_headphones_detected"
    export PEON_ENV_VERBOSE="$_verbose_flag"
    python3 -c "
import json, os, sys, fnmatch, datetime, re

config_path = os.environ.get('PEON_ENV_CONFIG', '')
global_config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
state_path = os.environ.get('PEON_ENV_STATE', '')
peon_dir = os.environ.get('PEON_ENV_PEON_DIR', '')
platform = os.environ.get('PEON_ENV_PLATFORM', '')
linux_player = os.environ.get('PEON_STATUS_LINUX_PLAYER', '')
relay_status = os.environ.get('PEON_STATUS_RELAY_STATUS', '')
headphones_detected = os.environ.get('PEON_ENV_HEADPHONES_DETECTED', '') == 'true'
verbose = os.environ.get('PEON_ENV_VERBOSE', '') == '--verbose'

def pp(s=''):
    print(s)

_section_open = False
def section(name):
    global _section_open
    if _section_open:
        print('')
    _section_open = True
    pp('-- ' + name + ' --')

try:
    c = json.load(open(config_path))
except Exception:
    c = {}

state = {}
try:
    state = json.load(open(state_path)) if state_path else {}
except Exception:
    pass

# Audio backend display string — must match play_sound() selection in this
# file; keep in sync if a new platform is added.
_backend_map = {
    'mac': 'afplay',
    'wsl': 'MediaPlayer (PowerShell)',
    'msys2': 'MediaPlayer (PowerShell)',
    'devcontainer': 'relay (http)',
    'ssh': 'relay (http)',
}
if platform == 'linux':
    audio_backend = linux_player or '(none found)'
else:
    audio_backend = _backend_map.get(platform, 'unknown')

config_source = 'project-local' if config_path != global_config_path else 'global'

packs_dir = os.path.join(peon_dir, 'packs')

def get_display_name(pack):
    for mname in ('openpeon.json', 'manifest.json'):
        mpath = os.path.join(packs_dir, pack, mname)
        if os.path.exists(mpath):
            try:
                return json.load(open(mpath)).get('display_name', pack)
            except Exception:
                return pack
    return pack

pack_count = 0
if os.path.isdir(packs_dir):
    for d in os.listdir(packs_dir):
        dpath = os.path.join(packs_dir, d)
        if os.path.isdir(dpath) and (
            os.path.exists(os.path.join(dpath, 'openpeon.json')) or
            os.path.exists(os.path.join(dpath, 'manifest.json'))
        ):
            pack_count += 1

default_pack = c.get('default_pack', c.get('active_pack', 'peon'))
default_display = get_display_name(default_pack)

# Hoisted: used by both resolve_active_pack() and the verbose 'packs' section.
rotation_list = c.get('pack_rotation', []) or []
rotation_mode = c.get('pack_rotation_mode', 'random')
rules = c.get('path_rules', []) or []
exclude_dirs = c.get('exclude_dirs', []) or []
ide_rules = c.get('ide_rules', []) or []

IDE_ALIASES = {
    'claude': 'claude',
    'claude-code': 'claude',
    'claude_code': 'claude',
    'claudecode': 'claude',
    'codex': 'codex',
    'openai-codex': 'codex',
    'openai_codex': 'codex',
    'cursor': 'cursor',
    'opencode': 'opencode',
    'open-code': 'opencode',
    'open_code': 'opencode',
    'kilo': 'kilo',
    'kiro': 'kiro',
    'gemini': 'gemini',
    'copilot': 'copilot',
    'windsurf': 'windsurf',
    'kimi': 'kimi',
    'antigravity': 'antigravity',
    'amp': 'amp',
    'deepagents': 'deepagents',
    'deep-agents': 'deepagents',
    'deep_agents': 'deepagents',
    'openclaw': 'openclaw',
    'open-claw': 'openclaw',
    'open_claw': 'openclaw',
    'rovodev': 'rovodev',
    'rovo': 'rovodev',
    'grok': 'grok',
    'grok-build': 'grok',
}

def normalize_ide_id(value):
    raw = str(value or '').strip().lower()
    if not raw:
        return ''
    key = raw.replace(' ', '-').replace('_', '-')
    return IDE_ALIASES.get(key, key)

def normalize_path_value(value):
    raw = str(value or '').strip()
    if not raw:
        return ''
    return os.path.normpath(os.path.expanduser(raw))

def path_pattern_matches(path_value, pattern):
    path_norm = normalize_path_value(path_value)
    pat_raw = str(pattern or '').strip()
    if not path_norm or not pat_raw:
        return False
    pat = os.path.expanduser(pat_raw)
    pat_norm = os.path.normpath(pat) if (pat.startswith('~') or '/' in pat) else pat
    if fnmatch.fnmatch(path_norm, pat_norm):
        return True
    if not any(ch in pat_norm for ch in '*?['):
        return path_norm == pat_norm or path_norm.startswith(pat_norm + os.sep)
    return False

status_ide = normalize_ide_id(
    os.environ.get('PEON_IDE', '') or
    os.environ.get('PEON_SESSION_SOURCE', '') or
    os.environ.get('PEON_SOURCE', '')
) or 'claude'

# Read-only approximation of the hook's resolver — intentionally skips
# session_packs, round-robin index mutation, and subagent inheritance
# (those are runtime state, not answerable from cwd alone).
def resolve_active_pack():
    cwd = os.getcwd()
    silenced_pattern = next((pat for pat in exclude_dirs if path_pattern_matches(cwd, pat)), None)

    # 1. Path rules.
    for r in rules:
        pat = r.get('pattern', '')
        pack = r.get('pack', '')
        if cwd and pat and pack and path_pattern_matches(cwd, pat):
            return (pack, 'path rule: ' + pat + ' -> ' + pack, None, False, silenced_pattern)

    # 2. IDE rules.
    for r in ide_rules:
        ide = normalize_ide_id(r.get('ide', ''))
        pack = r.get('pack', '')
        if status_ide and ide and pack and status_ide == ide:
            return (pack, 'IDE rule: ' + ide + ' -> ' + pack, None, False, silenced_pattern)

    # 3. Rotation (if active).
    if rotation_list and rotation_mode in ('random', 'round-robin', 'shuffle'):
        # Rotation reason is redundant with the rotation list line shown below.
        return (rotation_mode + ' rotation', None, None, True, silenced_pattern)

    # 4. Default (session_override note only).
    session_note = None
    if rotation_mode in ('session_override', 'agentskill'):
        session_note = 'session-override mode: per-session pack set via /peon-ping-use'
    return (default_pack, None, session_note, False, silenced_pattern)

resolved_pack, reason, session_note, is_rotation, silenced_pattern = resolve_active_pack()
resolved_display = default_display if resolved_pack == default_pack else get_display_name(resolved_pack)
differs_from_default = resolved_pack != default_pack

enabled = c.get('enabled', True)
enabled_str = 'sounds enabled' if enabled else 'sounds DISABLED'

vol_raw = c.get('volume', 0.5)
try:
    vol_f = float(vol_raw)
except Exception:
    vol_f = 0.5
vol_pct = int(vol_f * 100)
vol_str = str(vol_pct) + '%'
if not (0.0 <= vol_f <= 1.0):
    vol_str += ' (out of range)'

debug_enabled = c.get('debug', False)
debug_status = 'enabled' if debug_enabled else 'disabled'

def print_active_pack_line():
    if is_rotation:
        pp('active pack (here): ' + resolved_pack)
    else:
        pp('active pack (here): ' + resolved_pack + ' (' + resolved_display + ')')

if not verbose:
    pp(enabled_str)
    pp('volume: ' + vol_str)
    pp('default pack: ' + default_pack + ' (' + default_display + ')')
    if is_rotation or differs_from_default:
        print_active_pack_line()
    pp(str(pack_count) + ' pack(s) installed')
    pp('debug logging: ' + debug_status)
    pp('run \"peon status --verbose\" for full details')
    sys.exit(0)

section('core')
pp(enabled_str)
pp('volume: ' + vol_str)
pp('platform: ' + platform)
pp('audio backend: ' + audio_backend)
pp('config: ' + config_path)
if config_source == 'project-local' and global_config_path and global_config_path != config_path:
    pp('  (global config: ' + global_config_path + ')')

section('packs')
pp('default pack: ' + default_pack + ' (' + default_display + ')')
print_active_pack_line()
if reason:
    pp('  reason: ' + reason)
if session_note:
    pp('  ' + session_note)
pp('rotation mode: ' + rotation_mode)
if rotation_list:
    pp('rotation list: ' + ', '.join(rotation_list))
else:
    pp('rotation list: none')
pp('IDE source (status): ' + status_ide)
pp('path rules: ' + str(len(rules)) + ' configured')
pp('silenced dirs (exclude_dirs): ' + str(len(exclude_dirs)) + ' configured')
if silenced_pattern:
    pp('  SILENCED here: cwd matched exclude_dirs -> ' + silenced_pattern)
pp('IDE rules: ' + str(len(ide_rules)) + ' configured')
pp('installed: ' + str(pack_count) + ' pack(s)')

section('categories (CESP events)')
cats = c.get('categories', {}) or {}
display_order = ['session.start', 'task.acknowledge', 'task.complete', 'task.error',
                 'input.required', 'resource.limit', 'user.spam']
seen = set()
for cat in display_order:
    if cat in cats:
        mark = '[x]' if cats.get(cat) else '[ ]'
        pp('  ' + mark + ' ' + cat)
        seen.add(cat)
for cat in cats:
    if cat not in seen:
        mark = '[x]' if cats.get(cat) else '[ ]'
        pp('  ' + mark + ' ' + cat)

section('notifications')
dn = c.get('desktop_notifications', True)
pp('desktop notifications ' + ('on' if dn else 'off (sounds still play)'))
pp('position: ' + str(c.get('notification_position', 'top-center')))
nd = c.get('notification_dismiss_seconds', 4)
pp('dismiss: ' + (str(nd) + 's' if nd > 0 else 'persistent (click to dismiss)'))
all_screens = c.get('notification_all_screens', True)
pp('all screens: ' + ('yes' if all_screens else 'no'))
pp('title includes IDE: ' + ('yes' if c.get('notification_title_ide', False) else 'no'))
_lbl = c.get('notification_title_override', '')
if _lbl:
    pp('label override: ' + _lbl)
_mrk = c.get('notification_title_marker', '●')
if _mrk != '●':
    pp('title marker: ' + (_mrk if _mrk else '(disabled)'))
_pmap = c.get('project_name_map', {}) or {}
if _pmap:
    pp('project name map: ' + str(len(_pmap)) + ' pattern(s)')
_tpls = c.get('notification_templates', {}) or {}
if _tpls:
    pp('notification templates:')
    for _tk, _tv in _tpls.items():
        print('  ' + _tk + ' = \"' + str(_tv) + '\"')

mn = c.get('mobile_notify', {}) or {}
if mn and mn.get('service'):
    menabled = mn.get('enabled', True)
    svc = mn.get('service', '?')
    pp('mobile notifications ' + ('on' if menabled else 'off') + ' (' + svc + ')')
else:
    pp('mobile notifications not configured')

section('audio routing')
headphones_only = c.get('headphones_only', False)
pp('headphones_only: ' + ('on' if headphones_only else 'off'))
hstatus = 'connected' if headphones_detected else 'not detected'
if headphones_only and not headphones_detected:
    hstatus += ' (sounds muted)'
pp('headphones: ' + hstatus)
pp('meeting detect: ' + ('on' if c.get('meeting_detect', False) else 'off'))
pp('focus detect: ' + (('on (suppresses: ' + str(c.get('focus_detect_mode', 'all')) + ')') if c.get('focus_detect', False) else 'off'))
pp('suppress when tab focused: ' + ('on' if c.get('suppress_sound_when_tab_focused', False) else 'off'))
if platform in ('ssh', 'devcontainer'):
    pp('ssh audio mode: ' + str(c.get('ssh_audio_mode', 'relay')))
    if relay_status:
        pp('relay: ' + relay_status)

section('behavior timings')
at = c.get('annoyed_threshold', 3)
aw = c.get('annoyed_window_seconds', 10)
pp('annoyed threshold: ' + str(at) + ' prompts / ' + str(aw) + 's')
sw = c.get('silent_window_seconds', 0)
pp('silent window: ' + (str(sw) + 's' if sw > 0 else '0s (off)'))
ssc = c.get('session_start_cooldown_seconds', 30)
pp('session start cooldown: ' + str(ssc) + 's')
pp('suppress subagent complete: ' + ('on' if c.get('suppress_subagent_complete', False) else 'off'))
pp('suppress delegate sessions: ' + ('on' if c.get('suppress_delegate_sessions', False) else 'off'))
pp('subagent input required passthrough: ' + ('on' if c.get('subagent_input_required', False) else 'off'))

trainer_cfg = c.get('trainer', {}) or {}
if trainer_cfg.get('enabled', False):
    section('trainer')
    pp('trainer: on')
    exercises = trainer_cfg.get('exercises', {'pushups': 300, 'squats': 300}) or {}
    today = datetime.date.today().isoformat()
    ts = state.get('trainer', {}) or {}
    if ts.get('date', '') == today:
        reps = ts.get('reps', {}) or {}
    else:
        reps = {}
    parts = []
    for ex, goal in exercises.items():
        done = reps.get(ex, 0)
        parts.append(ex + ' ' + str(done) + '/' + str(goal))
    if parts:
        pp('today: ' + ', '.join(parts))
    ri = trainer_cfg.get('reminder_interval_minutes', 20)
    rg = trainer_cfg.get('reminder_min_gap_minutes', 5)
    pp('reminder: every ' + str(ri) + 'm (min gap ' + str(rg) + 'm)')

tts_cfg = c.get('tts', {}) or {}
if tts_cfg.get('enabled', False):
    section('tts')
    backend = tts_cfg.get('backend', 'auto')
    pp('tts: on (' + str(backend) + ')')
    voice = tts_cfg.get('voice', 'default')
    rate = tts_cfg.get('rate', 1.0)
    mode = tts_cfg.get('mode', 'sound-then-speak')
    pp('voice: ' + str(voice) + ', rate ' + str(rate) + ', mode ' + str(mode))

section('debug')
pp('debug logging: ' + debug_status)
_log_dir = os.path.join(peon_dir, 'logs')
pp('  log dir: ' + _log_dir + '/')
_retention = c.get('debug_retention_days', 7)
pp('  retention: ' + str(_retention) + ' days')

section('IDEs')
home = os.path.expanduser('~')
claude_dir = os.environ.get('CLAUDE_CONFIG_DIR', os.path.join(home, '.claude'))
xdg_config = os.environ.get('XDG_CONFIG_HOME', os.path.join(home, '.config'))
opencode_dir = os.path.join(xdg_config, 'opencode')

ides = []

claude_hooks_dir = os.path.join(claude_dir, 'hooks', 'peon-ping')
if os.path.isdir(claude_dir):
    if os.path.exists(os.path.join(claude_hooks_dir, 'peon.sh')):
        ides.append(('Claude Code', claude_dir, 'installed'))
    else:
        ides.append(('Claude Code', claude_dir, 'detected (not set up)'))

opencode_plugin = os.path.join(opencode_dir, 'plugins', 'peon-ping.ts')
if os.path.isdir(opencode_dir):
    if os.path.exists(opencode_plugin):
        ides.append(('OpenCode', opencode_dir, 'installed'))
    else:
        ides.append(('OpenCode', opencode_dir, 'detected (not set up)'))

rovodev_dir = os.path.join(home, '.rovodev')
rovodev_config = os.path.join(rovodev_dir, 'config.yml')
rovodev_config_yaml = os.path.join(rovodev_dir, 'config.yaml')
if os.path.isdir(rovodev_dir):
    config_file = rovodev_config if os.path.isfile(rovodev_config) else rovodev_config_yaml if os.path.isfile(rovodev_config_yaml) else None
    if config_file:
        try:
            with open(config_file) as f:
                content = f.read()
            if 'rovodev.sh' in content:
                ides.append(('Rovo Dev CLI', rovodev_dir, 'installed'))
            else:
                ides.append(('Rovo Dev CLI', rovodev_dir, 'detected (not set up)'))
        except Exception:
            ides.append(('Rovo Dev CLI', rovodev_dir, 'detected'))
    else:
        ides.append(('Rovo Dev CLI', rovodev_dir, 'detected (not set up)'))

gemini_dir = os.environ.get('GEMINI_CONFIG_DIR', os.path.join(home, '.gemini'))
gemini_settings = os.path.join(gemini_dir, 'settings.json')
if os.path.isfile(gemini_settings):
    try:
        with open(gemini_settings) as f:
            settings = json.load(f)
            hooks = settings.get('hooks', {})
            if any('gemini.sh' in str(h) for h in hooks.values()):
                ides.append(('Gemini CLI', gemini_dir, 'installed'))
            else:
                ides.append(('Gemini CLI', gemini_dir, 'detected (not set up)'))
    except Exception:
        ides.append(('Gemini CLI', gemini_dir, 'detected'))

codex_dir = os.environ.get('CODEX_HOME', os.path.join(home, '.codex'))
codex_config = os.path.join(codex_dir, 'config.toml')
if os.path.isdir(codex_dir):
    codex_installed = False
    if os.path.isfile(codex_config):
        try:
            codex_cfg_text = open(codex_config).read()
            codex_installed = (
                'adapters/codex.sh' in codex_cfg_text or
                'adapters/codex.ps1' in codex_cfg_text or
                'adapters\\\\codex.ps1' in codex_cfg_text
            )
        except Exception:
            codex_installed = False
    codex_hooks = os.path.join(codex_dir, 'hooks.json')
    if not codex_installed and os.path.isfile(codex_hooks):
        try:
            with open(codex_hooks, encoding='utf-8-sig') as f:
                codex_hooks_cfg = json.load(f)
            events = codex_hooks_cfg.get('hooks', {}) if isinstance(codex_hooks_cfg, dict) else {}
            if isinstance(events, dict):
                for groups in events.values():
                    if not isinstance(groups, list):
                        continue
                    for group in groups:
                        handlers = group.get('hooks', []) if isinstance(group, dict) else []
                        if not isinstance(handlers, list):
                            continue
                        for handler in handlers:
                            if not isinstance(handler, dict) or handler.get('type') != 'command':
                                continue
                            for key in ('command', 'commandWindows'):
                                command = handler.get(key)
                                if isinstance(command, str) and re.search(
                                    r'(?<![\w.-])adapters/codex\.(?:sh|ps1)(?![\w./-])',
                                    command.replace(chr(92), '/'), re.IGNORECASE,
                                ):
                                    codex_installed = True
        except (OSError, ValueError):
            pass
    if codex_installed:
        ides.append(('OpenAI Codex', codex_dir, 'installed'))
    else:
        ides.append(('OpenAI Codex', codex_dir, 'detected (not set up)'))

grok_dir = os.path.join(home, '.grok')
grok_hooks = os.path.join(grok_dir, 'hooks', 'peon-ping.json')
if os.path.isdir(grok_dir):
    grok_installed = False
    if os.path.isfile(grok_hooks):
        try:
            grok_text = open(grok_hooks).read()
            grok_installed = 'grok.sh' in grok_text or 'grok.ps1' in grok_text
        except Exception:
            grok_installed = False
    if grok_installed:
        ides.append(('Grok Build', grok_dir, 'installed'))
    else:
        ides.append(('Grok Build', grok_dir, 'detected (not set up)'))

# This Antigravity adapter is a background watcher, so 'installed' here means
# its daemon is set up to run. Native Antigravity hook registration is separate.
ag_dir = next(
    (d for d in (
        os.environ.get('ANTIGRAVITY_DIR', ''),
        os.path.join(home, '.gemini', 'antigravity-cli'),
        os.path.join(home, '.gemini', 'antigravity'),
        os.path.join(home, '.gemini', 'antigravity-ide'),
    ) if d and os.path.isdir(d)),
    None,
)
if ag_dir:
    ag_installed = any(os.path.exists(p) for p in (
        os.path.join(home, 'Library', 'LaunchAgents',
                     'com.peonping.antigravity-py-adapter.plist'),
        os.path.join(claude_hooks_dir, '.antigravity-py-adapter.pid'),
    ))
    ides.append(('Antigravity', ag_dir,
                 'installed' if ag_installed else 'detected (not set up)'))

if ides:
    for name, path, st in ides:
        marker = '[x]' if st == 'installed' else '[ ]'
        print(f'  {marker} {name:12s} {path} ({st})')
else:
    pp('no supported IDEs detected')
"
    exit 0 ;;
  notifications)
    case "${2:-}" in
      on)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['desktop_notifications'] = True
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: desktop notifications on')
"
        sync_adapter_configs; exit 0 ;;
      off)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['desktop_notifications'] = False
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: desktop notifications off')
"
        sync_adapter_configs; exit 0 ;;
      overlay)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['notification_style'] = 'overlay'
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: notification style set to overlay')
"
        sync_adapter_configs; exit 0 ;;
      standard)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['notification_style'] = 'standard'
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: notification style set to standard')
"
        sync_adapter_configs; exit 0 ;;
      position)
        POS_ARG="${3:-}"
        if [ -z "$POS_ARG" ]; then
          python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
    print('peon-ping: notification position ' + cfg.get('notification_position', 'top-center'))
except Exception:
    print('peon-ping: notification position top-center')
"
          exit 0
        fi
        POS_ARG="$POS_ARG" python3 -c "
import json, sys, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
pos = os.environ.get('POS_ARG', '')
valid = ('top-center', 'top-right', 'top-left', 'bottom-right', 'bottom-left', 'bottom-center')
if pos not in valid:
    print(f'peon-ping: invalid position \"{pos}\" — use one of: ' + ', '.join(valid), file=sys.stderr)
    sys.exit(1)
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['notification_position'] = pos
json.dump(cfg, open(config_path, 'w'), indent=2)
print(f'peon-ping: notification position set to {pos}')
"
        _rc=$?; [ "$_rc" -ne 0 ] && exit "$_rc"
        sync_adapter_configs; exit 0 ;;
      dismiss)
        DISMISS_ARG="${3:-}"
        if [ -z "$DISMISS_ARG" ]; then
          python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
    d = cfg.get('notification_dismiss_seconds', 4)
    if d <= 0:
        print('peon-ping: dismiss time persistent (click to dismiss)')
    else:
        print(f'peon-ping: dismiss time {d}s')
except Exception:
    print('peon-ping: dismiss time 4s')
"
          exit 0
        fi
        DISMISS_ARG="$DISMISS_ARG" python3 -c "
import json, sys, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
dismiss_arg = os.environ.get('DISMISS_ARG', '')
try:
    secs = int(dismiss_arg)
except ValueError:
    print(f'peon-ping: invalid dismiss time \"{dismiss_arg}\" — use a number (0 = persistent)', file=sys.stderr)
    sys.exit(1)
if secs < 0:
    print('peon-ping: dismiss time cannot be negative', file=sys.stderr)
    sys.exit(1)
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['notification_dismiss_seconds'] = secs
json.dump(cfg, open(config_path, 'w'), indent=2)
if secs == 0:
    print('peon-ping: notifications set to persistent (click to dismiss)')
else:
    print(f'peon-ping: dismiss time set to {secs}s')
"
        _rc=$?; [ "$_rc" -ne 0 ] && exit "$_rc"
        sync_adapter_configs; exit 0 ;;
      label)
        LABEL_ARG="${3:-}"
        if [ -z "$LABEL_ARG" ]; then
          python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
    lbl = cfg.get('notification_title_override', '')
    pmap = cfg.get('project_name_map', {})
    if lbl:
        print(f'peon-ping: label override: {lbl}')
    else:
        print('peon-ping: no label override set')
    if pmap:
        print(f'peon-ping: project name map ({len(pmap)} patterns):')
        for pat, name in pmap.items():
            print(f'  {pat} → {name}')
except Exception:
    print('peon-ping: no label override set')
"
          exit 0
        fi
        if [ "$LABEL_ARG" = "reset" ]; then
          python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['notification_title_override'] = ''
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: label override cleared')
"
          sync_adapter_configs; exit 0
        fi
        python3 -c "
import json, sys, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
label = sys.argv[1][:50]
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['notification_title_override'] = label
json.dump(cfg, open(config_path, 'w'), indent=2)
print(f'peon-ping: label override set to "{label}"')
" "$LABEL_ARG"
        _rc=$?; [ "$_rc" -ne 0 ] && exit "$_rc"
        sync_adapter_configs; exit 0 ;;
      marker)
        # Distinguish "no arg" (show current) from "explicit empty arg"
        # (disable marker). `${3:-}` collapses both cases; use $# instead.
        if [ "$#" -lt 3 ]; then
          python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
    m = cfg.get('notification_title_marker', '●')
    if m == '●':
        print('peon-ping: title marker: ● (default)')
    elif m:
        print(f'peon-ping: title marker: {m}')
    else:
        print('peon-ping: title marker: (disabled)')
except Exception:
    print('peon-ping: title marker: ● (default)')
"
          exit 0
        fi
        MARKER_ARG="$3"
        python3 -c "
import json, sys, os
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
marker = sys.argv[1]
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['notification_title_marker'] = marker
json.dump(cfg, open(config_path, 'w'), indent=2)
if marker == '●':
    print('peon-ping: title marker reset to default ●')
elif marker:
    print(f'peon-ping: title marker set to \"{marker}\"')
else:
    print('peon-ping: title marker disabled')
" "$MARKER_ARG"
        _rc=$?; [ "$_rc" -ne 0 ] && exit "$_rc"
        sync_adapter_configs; exit 0 ;;
      test)
        # Read config to check if notifications are enabled and get style
        _py_out="$(python3 -c "
import json, shlex, os
q = shlex.quote
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
dn = cfg.get('desktop_notifications', True)
ns = cfg.get('notification_style', 'overlay')
np = cfg.get('notification_position', 'top-center')
nd = cfg.get('notification_dismiss_seconds', 4)
na = cfg.get('notification_all_screens', True)
print('_NOTIF_ENABLED=' + ('true' if dn else 'false'))
print('NOTIF_STYLE=' + q(ns))
print('NOTIF_POSITION=' + q(np))
print('NOTIF_DISMISS=' + q(str(nd)))
print('NOTIF_ALL_SCREENS=' + ('true' if na else 'false'))
")"
        safe_eval_python "$_py_out" || true
        if [ "$_NOTIF_ENABLED" != "true" ]; then
          echo "peon-ping: desktop notifications are off (run 'peon notifications on' to enable)" >&2
          exit 1
        fi
        echo "peon-ping: sending test notification (style: $NOTIF_STYLE)"
        PEON_TEST=1 send_notification "This is a test notification" "peon-ping" "blue"
        exit 0 ;;
      template)
        TPL_KEY="${3:-}"
        TPL_VAL="${4:-}"
        if [ -z "$TPL_KEY" ]; then
          # Show all templates
          python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
    tpls = cfg.get('notification_templates', {})
except Exception:
    tpls = {}
if not tpls:
    print('peon-ping: no notification templates configured (using defaults)')
else:
    valid = ('stop', 'permission', 'error', 'idle', 'question')
    for k in valid:
        v = tpls.get(k, '')
        if v:
            print(f'peon-ping: template {k} = \"{v}\"')
    extra = set(tpls) - set(valid)
    for k in sorted(extra):
        print(f'peon-ping: template {k} = \"{tpls[k]}\" (unknown key)')
"
          exit 0
        fi
        if [ "$TPL_KEY" = "--reset" ]; then
          python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg.pop('notification_templates', None)
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: notification templates cleared')
"
          sync_adapter_configs; exit 0
        fi
        # Validate key and set/show value
        TPL_KEY="$TPL_KEY" python3 -c "
import json, sys, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
key = os.environ.get('TPL_KEY', '')
valid = ('stop', 'permission', 'error', 'idle', 'question')
if key not in valid:
    print(f'peon-ping: invalid template key \"{key}\" — use one of: ' + ', '.join(valid), file=sys.stderr)
    sys.exit(1)
val = sys.argv[1] if len(sys.argv) > 1 else ''
if not val:
    # Show single template
    try:
        cfg = json.load(open(config_path))
        tpls = cfg.get('notification_templates', {})
    except Exception:
        tpls = {}
    v = tpls.get(key, '')
    if v:
        print(f'peon-ping: template {key} = \"{v}\"')
    else:
        print(f'peon-ping: template {key} not set (default: \"{{project}}\")')
    sys.exit(0)
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
tpls = cfg.get('notification_templates', {})
tpls[key] = val
cfg['notification_templates'] = tpls
json.dump(cfg, open(config_path, 'w'), indent=2)
print(f'peon-ping: template {key} set to \"{val}\"')
" "$TPL_VAL"
        _rc=$?; [ "$_rc" -ne 0 ] && exit "$_rc"
        sync_adapter_configs; exit 0 ;;
      *)
        echo "Usage: peon notifications <on|off|overlay|standard|position|dismiss|label|template|test>" >&2; exit 1 ;;
    esac ;;
  popups)
    # Alias for 'notifications' command - same behavior
    case "${2:-}" in
      on)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['desktop_notifications'] = True
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: desktop notifications on')
"
        sync_adapter_configs; exit 0 ;;
      off)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['desktop_notifications'] = False
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: desktop notifications off')
"
        sync_adapter_configs; exit 0 ;;
      *)
        echo "Usage: peon popups on|off" >&2
        exit 1 ;;
    esac ;;
  volume)
    VOL_ARG="${2:-}"
    if [ -z "$VOL_ARG" ]; then
      export PEON_ENV_CONFIG_RO="$CONFIG_PY"
      python3 -c "
import json, os
try:
    cfg = json.load(open(os.environ.get('PEON_ENV_CONFIG_RO', '')))
    print('peon-ping: volume ' + str(cfg.get('volume', 0.5)))
except Exception:
    print('peon-ping: volume 0.5')
"
      exit 0
    fi
    export PEON_ENV_VOL_ARG="$VOL_ARG"
    python3 -c "
import json, sys, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
vol_arg = os.environ.get('PEON_ENV_VOL_ARG', '')
try:
    vol = float(vol_arg)
except ValueError:
    print('peon-ping: invalid volume \"' + vol_arg + '\" — use a number between 0.0 and 1.0', file=sys.stderr)
    sys.exit(1)
if not (0.0 <= vol <= 1.0):
    print('peon-ping: volume must be between 0.0 and 1.0', file=sys.stderr)
    sys.exit(1)
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['volume'] = round(vol, 2)
json.dump(cfg, open(config_path, 'w'), indent=2)
print(f'peon-ping: volume set to {vol}')
"
    _rc=$?; [ $_rc -eq 0 ] && sync_adapter_configs; exit $_rc ;;
  rotation)
    ROT_ARG="${2:-}"
    if [ -z "$ROT_ARG" ]; then
      export PEON_ENV_CONFIG_RO="$CONFIG_PY"
      python3 -c "
import json, os
try:
    cfg = json.load(open(os.environ.get('PEON_ENV_CONFIG_RO', '')))
    mode = cfg.get('pack_rotation_mode', 'random')
    rotation = cfg.get('pack_rotation', [])
    print('peon-ping: rotation mode: ' + mode)
    if rotation:
        print('peon-ping: rotation packs: ' + ', '.join(rotation))
    else:
        print('peon-ping: rotation packs: (none — using default_pack)')
except Exception:
    print('peon-ping: rotation mode: random')
"
      exit 0
    fi
    case "$ROT_ARG" in
      random|round-robin|shuffle|session_override|agentskill)
        export PEON_ENV_ROT_ARG="$ROT_ARG"
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
# Normalize agentskill alias to session_override
mode = os.environ.get('PEON_ENV_ROT_ARG', '')
if mode == 'agentskill':
    mode = 'session_override'
cfg['pack_rotation_mode'] = mode
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: rotation mode set to ' + mode)
"
        _rc=$?; [ $_rc -eq 0 ] && sync_adapter_configs; exit $_rc ;;
      *)
        echo "Usage: peon rotation <random|round-robin|shuffle|session_override>" >&2
        echo "" >&2
        echo "Modes:" >&2
        echo "  random           Pick a random pack each session (default)" >&2
        echo "  round-robin      Cycle through packs in order each session" >&2
        echo "  shuffle          Pick a random pack for every sound event" >&2
        echo "  session_override Use /peon-ping-use to assign pack per session" >&2
        exit 1 ;;
    esac ;;
  packs)
    case "${2:-}" in
      list)
        if [ "${3:-}" = "--registry" ]; then
          LIST_LANG=""
          for _larg in "${@:4}"; do
            case "$_larg" in
              --lang=*) LIST_LANG="$_larg" ;;
            esac
          done
          PACK_DL="$(resolve_pack_download)" || exit 1
          bash "$PACK_DL" --list-registry --dir="$PEON_DIR" $LIST_LANG
          exit 0
        fi
        python3 -c "
import json, os
no_color = os.environ.get('NO_COLOR', '')
CYAN = '' if no_color else '\033[36m'
GREEN = '' if no_color else '\033[32m'
DIM = '' if no_color else '\033[90m'
RST = '' if no_color else '\033[0m'
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    _cfg_list = json.load(open(config_path))
    active = _cfg_list.get('default_pack', _cfg_list.get('active_pack', 'peon'))
except Exception:
    active = 'peon'
packs_dir = os.path.join(os.environ.get('PEON_ENV_PEON_DIR', ''), 'packs')
entries = []
for d in sorted(os.listdir(packs_dir)):
    for mname in ('openpeon.json', 'manifest.json'):
        mpath = os.path.join(packs_dir, d, mname)
        if os.path.exists(mpath):
            info = json.load(open(mpath))
            display = info.get('display_name', info.get('name', d))
            sdir = os.path.join(packs_dir, d, 'sounds')
            count = len(os.listdir(sdir)) if os.path.isdir(sdir) else 0
            entries.append((d, display, count))
            break
if not entries:
    print('  No packs installed.')
else:
    max_w = max(len(e[0]) for e in entries) + 2
    name_w = max(max_w, 24)
    print()
    print(f'  {CYAN}Installed packs ({len(entries)}){RST}')
    print()
    for d, display, count in entries:
        marker = f'  {GREEN}<-- active{RST}' if d == active else ''
        count_str = f'{DIM}{str(count).rjust(4)} sounds{RST}'
        disp_str = f'   {DIM}{display}{RST}' if display != d else ''
        print(f'  {d:<{name_w}}{count_str}{disp_str}{marker}')
    print()
"
        exit 0 ;;
      use)
        # Parse --install flag and pack name from args 3/4
        USE_INSTALL=0
        PACK_ARG=""
        for arg in "${3:-}" "${4:-}"; do
          case "$arg" in
            --install) USE_INSTALL=1 ;;
            "") ;;
            *) PACK_ARG="$arg" ;;
          esac
        done
        if [ -z "$PACK_ARG" ]; then
          echo "Usage: peon packs use <name> [--install]" >&2; exit 1
        fi

        # Check if pack exists locally
        PACK_EXISTS=0
        PACKS_DIR="$PEON_DIR/packs"
        if [ -d "$PACKS_DIR/$PACK_ARG" ] && { [ -f "$PACKS_DIR/$PACK_ARG/openpeon.json" ] || [ -f "$PACKS_DIR/$PACK_ARG/manifest.json" ]; }; then
          PACK_EXISTS=1
        fi

        # If pack missing (or --install always fetches), download it
        if [ "$USE_INSTALL" -eq 1 ]; then
          PACK_DL="$(resolve_pack_download)" || exit 1
          bash "$PACK_DL" --dir="$PEON_DIR" --packs="$PACK_ARG" || exit 1
        fi

        PACK_ARG="$PACK_ARG" python3 -c "
import json, os, glob, sys
config_path = os.environ.get('PEON_ENV_CONFIG', '')
pack_arg = os.environ.get('PACK_ARG', '')
packs_dir = os.path.join(os.environ.get('PEON_ENV_PEON_DIR', ''), 'packs')
names = sorted([
    d for d in os.listdir(packs_dir)
    if os.path.isdir(os.path.join(packs_dir, d)) and (
        os.path.exists(os.path.join(packs_dir, d, 'openpeon.json')) or
        os.path.exists(os.path.join(packs_dir, d, 'manifest.json'))
    )
])
if pack_arg not in names:
    print(f'Error: pack \"{pack_arg}\" not found.', file=sys.stderr)
    print(f'Available packs: {\", \".join(names)}', file=sys.stderr)
    sys.exit(1)
manifest_path = os.path.join(packs_dir, pack_arg, 'openpeon.json')
if os.path.exists(manifest_path):
    try:
        m = json.load(open(manifest_path))
    except Exception:
        m = {}
    if m.get('x_openpeon_draft'):
        print(f'Error: pack \"{pack_arg}\" is an unapproved draft — run: peon eval {pack_arg}', file=sys.stderr)
        sys.exit(1)
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['default_pack'] = pack_arg
cfg.pop('active_pack', None)
try:
    json.dump(cfg, open(config_path, 'w'), indent=2)
except PermissionError:
    # Config is likely managed by Nix (symlink to store)
    if os.path.islink(config_path):
        print(f'Error: Cannot write to {config_path} — it is managed by Nix/Home Manager.', file=sys.stderr)
        print('To switch packs, update your Nix configuration:', file=sys.stderr)
        print('', file=sys.stderr)
        print('  programs.peon-ping.settings.default_pack = "' + pack_arg + '";', file=sys.stderr)
        print('', file=sys.stderr)
        print('Then rebuild your Nix configuration (e.g. darwin-rebuild switch --flake <path-to-your-flake>)', file=sys.stderr)
        sys.exit(1)
    else:
        print(f'Error: Cannot write to {config_path} — permission denied.', file=sys.stderr)
        sys.exit(1)
display = pack_arg
for mname in ('openpeon.json', 'manifest.json'):
    mpath = os.path.join(packs_dir, pack_arg, mname)
    if os.path.exists(mpath):
        display = json.load(open(mpath)).get('display_name', pack_arg)
        break
print(f'peon-ping: switched to {pack_arg} ({display})')
" || exit 1
        sync_adapter_configs; exit 0 ;;
      bind)
        # Parse --install, --pattern flags and pack name from remaining args
        BIND_INSTALL=0
        BIND_PATTERN=""
        PACK_ARG=""
        _skip_next=0
        for arg in "${@:3}"; do
          if [ "$_skip_next" -eq 1 ]; then
            BIND_PATTERN="$arg"
            _skip_next=0
            continue
          fi
          case "$arg" in
            --install) BIND_INSTALL=1 ;;
            --pattern) _skip_next=1 ;;
            --pattern=*) BIND_PATTERN="${arg#--pattern=}" ;;
            "") ;;
            *) PACK_ARG="$arg" ;;
          esac
        done
        if [ -z "$PACK_ARG" ]; then
          echo "Usage: peon packs bind <pack> [--pattern <glob>] [--install]" >&2; exit 1
        fi

        # If --install, download pack first
        if [ "$BIND_INSTALL" -eq 1 ]; then
          PACK_DL="$(resolve_pack_download)" || exit 1
          bash "$PACK_DL" --dir="$PEON_DIR" --packs="$PACK_ARG" || exit 1
        fi

        PACK_ARG="$PACK_ARG" BIND_PATTERN="$BIND_PATTERN" python3 -c "
import json, os, sys

config_path = os.environ.get('PEON_ENV_CONFIG', '')
pack_arg = os.environ.get('PACK_ARG', '')
bind_pattern = os.environ.get('BIND_PATTERN', '')
packs_dir = os.path.join(os.environ.get('PEON_ENV_PEON_DIR', ''), 'packs')
cwd = os.getcwd()

# Validate pack exists
names = sorted([
    d for d in os.listdir(packs_dir)
    if os.path.isdir(os.path.join(packs_dir, d)) and (
        os.path.exists(os.path.join(packs_dir, d, 'openpeon.json')) or
        os.path.exists(os.path.join(packs_dir, d, 'manifest.json'))
    )
])
if pack_arg not in names:
    print(f'Error: pack \"{pack_arg}\" not found.', file=sys.stderr)
    print(f'Available packs: {\", \".join(names)}', file=sys.stderr)
    sys.exit(1)

# Determine pattern
if not bind_pattern:
    bind_pattern = cwd

# Load config
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

path_rules = cfg.get('path_rules', [])

# Update existing rule or append new one
found = False
for rule in path_rules:
    if rule.get('pattern') == bind_pattern:
        rule['pack'] = pack_arg
        found = True
        break
if not found:
    path_rules.append({'pattern': bind_pattern, 'pack': pack_arg})

cfg['path_rules'] = path_rules
json.dump(cfg, open(config_path, 'w'), indent=2)
print(f'peon-ping: bound {pack_arg} to {bind_pattern}')
if not os.environ.get('BIND_PATTERN', ''):
    print(f'Tip: use --pattern \"*/{os.path.basename(cwd)}\" to match any directory named {os.path.basename(cwd)}')
" || exit 1
        sync_adapter_configs; exit 0 ;;
      unbind)
        # Parse --pattern flag from remaining args
        UNBIND_PATTERN=""
        _skip_next=0
        for arg in "${@:3}"; do
          if [ "$_skip_next" -eq 1 ]; then
            UNBIND_PATTERN="$arg"
            _skip_next=0
            continue
          fi
          case "$arg" in
            --pattern) _skip_next=1 ;;
            --pattern=*) UNBIND_PATTERN="${arg#--pattern=}" ;;
          esac
        done

        UNBIND_PATTERN="$UNBIND_PATTERN" python3 -c "
import json, os, sys, fnmatch

config_path = os.environ.get('PEON_ENV_CONFIG', '')
unbind_pattern = os.environ.get('UNBIND_PATTERN', '')
cwd = os.getcwd()

# Load config
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

path_rules = cfg.get('path_rules', [])
if not path_rules:
    print('No pack bindings configured.')
    sys.exit(0)

# Determine which pattern to remove
target = unbind_pattern if unbind_pattern else cwd

# Try exact match first
new_rules = [r for r in path_rules if r.get('pattern') != target]
if len(new_rules) < len(path_rules):
    cfg['path_rules'] = new_rules
    json.dump(cfg, open(config_path, 'w'), indent=2)
    print(f'peon-ping: unbound {target}')
    sys.exit(0)

# No exact match — try fnmatch to find rules that match current directory
if not unbind_pattern:
    matching = [r for r in path_rules if fnmatch.fnmatch(cwd, r.get('pattern', ''))]
    if matching:
        print(f'No binding for \"{target}\", but found rules matching this directory:', file=sys.stderr)
        for r in matching:
            pat = r.get('pattern', '')
            pk = r.get('pack', '')
            print(f'  {pat} -> {pk}', file=sys.stderr)
        print(f'Use --pattern to remove a specific rule.', file=sys.stderr)
        sys.exit(1)

print(f'No binding found for \"{target}\".')
" || exit 1
        sync_adapter_configs; exit 0 ;;
      bindings)
        python3 -c "
import json, os, fnmatch

config_path = os.environ.get('PEON_ENV_CONFIG', '')
cwd = os.getcwd()

def _normalize_rule_path(value):
    if not value:
        return ''
    expanded = os.path.expanduser(os.path.expandvars(str(value)))
    norm = os.path.normpath(expanded).replace('\\\\', '/')
    return norm.rstrip('/')

def path_pattern_matches(path_value, pattern):
    if not path_value or not pattern:
        return False
    p = _normalize_rule_path(path_value)
    pat = _normalize_rule_path(pattern)
    if any(ch in pat for ch in ['*', '?', '[']):
        return fnmatch.fnmatch(p, pat)
    return p == pat or p.startswith(pat + '/')

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

path_rules = cfg.get('path_rules', [])
if not path_rules:
    print('No pack bindings configured.')
else:
    for rule in path_rules:
        pattern = rule.get('pattern', '')
        pack = rule.get('pack', '')
        marker = ' *' if path_pattern_matches(cwd, pattern) else ''
        print(f'  {pattern} -> {pack}{marker}')
"
        exit 0 ;;
      ide-bind)
        IDE_ARG=""
        PACK_ARG=""
        IDE_INSTALL=0
        for arg in "${@:3}"; do
          case "$arg" in
            --install) IDE_INSTALL=1 ;;
            "") ;;
            *)
              if [ -z "$IDE_ARG" ]; then
                IDE_ARG="$arg"
              elif [ -z "$PACK_ARG" ]; then
                PACK_ARG="$arg"
              fi
              ;;
          esac
        done
        if [ -z "$IDE_ARG" ] || [ -z "$PACK_ARG" ]; then
          echo "Usage: peon packs ide-bind <ide> <pack> [--install]" >&2; exit 1
        fi

        if [ "$IDE_INSTALL" -eq 1 ]; then
          PACK_DL="$(resolve_pack_download)" || exit 1
          bash "$PACK_DL" --dir="$PEON_DIR" --packs="$PACK_ARG" || exit 1
        fi

        IDE_ARG="$IDE_ARG" PACK_ARG="$PACK_ARG" python3 -c "
import json, os, sys

config_path = os.environ.get('PEON_ENV_CONFIG', '')
ide_arg = os.environ.get('IDE_ARG', '')
pack_arg = os.environ.get('PACK_ARG', '')
packs_dir = os.path.join(os.environ.get('PEON_ENV_PEON_DIR', ''), 'packs')

IDE_ALIASES = {
    'claude': 'claude', 'claude-code': 'claude', 'claude_code': 'claude', 'claudecode': 'claude',
    'codex': 'codex', 'openai-codex': 'codex', 'openai_codex': 'codex',
    'cursor': 'cursor', 'opencode': 'opencode', 'open-code': 'opencode', 'open_code': 'opencode',
    'kilo': 'kilo', 'kiro': 'kiro', 'gemini': 'gemini', 'copilot': 'copilot', 'windsurf': 'windsurf',
    'kimi': 'kimi', 'antigravity': 'antigravity', 'amp': 'amp', 'deepagents': 'deepagents',
    'deep-agents': 'deepagents', 'deep_agents': 'deepagents', 'openclaw': 'openclaw',
    'open-claw': 'openclaw', 'open_claw': 'openclaw', 'rovodev': 'rovodev', 'rovo': 'rovodev',
    'grok': 'grok', 'grok-build': 'grok',
}
KNOWN_IDES = ['claude', 'codex', 'cursor', 'opencode', 'kilo', 'kiro', 'gemini', 'copilot', 'windsurf',
              'kimi', 'antigravity', 'amp', 'deepagents', 'openclaw', 'rovodev', 'grok']

def normalize_ide_id(value):
    raw = str(value or '').strip().lower()
    if not raw:
        return ''
    key = raw.replace(' ', '-').replace('_', '-')
    return IDE_ALIASES.get(key, key)

names = sorted([
    d for d in os.listdir(packs_dir)
    if os.path.isdir(os.path.join(packs_dir, d)) and (
        os.path.exists(os.path.join(packs_dir, d, 'openpeon.json')) or
        os.path.exists(os.path.join(packs_dir, d, 'manifest.json'))
    )
])
if pack_arg not in names:
    print(f'Error: pack \"{pack_arg}\" not found.', file=sys.stderr)
    print(f'Available packs: {\", \".join(names)}', file=sys.stderr)
    sys.exit(1)

ide_id = normalize_ide_id(ide_arg)
if not ide_id:
    print('Error: IDE id must not be empty.', file=sys.stderr)
    sys.exit(1)

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

rules = cfg.get('ide_rules', [])
found = False
for rule in rules:
    if normalize_ide_id(rule.get('ide', '')) == ide_id:
        rule['ide'] = ide_id
        rule['pack'] = pack_arg
        found = True
        break
if not found:
    rules.append({'ide': ide_id, 'pack': pack_arg})

cfg['ide_rules'] = rules
json.dump(cfg, open(config_path, 'w'), indent=2)
print(f'peon-ping: bound {pack_arg} to IDE {ide_id}')
if ide_id not in KNOWN_IDES:
    print('Known IDE ids: ' + ', '.join(KNOWN_IDES))
" || exit 1
        sync_adapter_configs; exit 0 ;;
      ide-unbind)
        IDE_ARG="${3:-}"
        if [ -z "$IDE_ARG" ]; then
          echo "Usage: peon packs ide-unbind <ide>" >&2; exit 1
        fi
        IDE_ARG="$IDE_ARG" python3 -c "
import json, os

config_path = os.environ.get('PEON_ENV_CONFIG', '')
ide_arg = os.environ.get('IDE_ARG', '')

IDE_ALIASES = {
    'claude': 'claude', 'claude-code': 'claude', 'claude_code': 'claude', 'claudecode': 'claude',
    'codex': 'codex', 'openai-codex': 'codex', 'openai_codex': 'codex',
    'cursor': 'cursor', 'opencode': 'opencode', 'open-code': 'opencode', 'open_code': 'opencode',
    'kilo': 'kilo', 'kiro': 'kiro', 'gemini': 'gemini', 'copilot': 'copilot', 'windsurf': 'windsurf',
    'kimi': 'kimi', 'antigravity': 'antigravity', 'amp': 'amp', 'deepagents': 'deepagents',
    'deep-agents': 'deepagents', 'deep_agents': 'deepagents', 'openclaw': 'openclaw',
    'open-claw': 'openclaw', 'open_claw': 'openclaw', 'rovodev': 'rovodev', 'rovo': 'rovodev',
    'grok': 'grok', 'grok-build': 'grok',
}

def normalize_ide_id(value):
    raw = str(value or '').strip().lower()
    if not raw:
        return ''
    key = raw.replace(' ', '-').replace('_', '-')
    return IDE_ALIASES.get(key, key)

ide_id = normalize_ide_id(ide_arg)
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

rules = cfg.get('ide_rules', [])
new_rules = [r for r in rules if normalize_ide_id(r.get('ide', '')) != ide_id]
if len(new_rules) == len(rules):
    print(f'No IDE binding found for \"{ide_id}\".')
else:
    cfg['ide_rules'] = new_rules
    json.dump(cfg, open(config_path, 'w'), indent=2)
    print(f'peon-ping: unbound IDE {ide_id}')
" || exit 1
        sync_adapter_configs; exit 0 ;;
      ide-bindings)
        python3 -c "
import json, os

config_path = os.environ.get('PEON_ENV_CONFIG', '')
state_path = os.path.join(os.environ.get('PEON_ENV_PEON_DIR', ''), '.state.json')
current_ide = os.environ.get('PEON_IDE', '') or os.environ.get('PEON_SESSION_SOURCE', '') or os.environ.get('PEON_SOURCE', '') or 'claude'

IDE_ALIASES = {
    'claude': 'claude', 'claude-code': 'claude', 'claude_code': 'claude', 'claudecode': 'claude',
    'codex': 'codex', 'openai-codex': 'codex', 'openai_codex': 'codex',
    'cursor': 'cursor', 'opencode': 'opencode', 'open-code': 'opencode', 'open_code': 'opencode',
    'kilo': 'kilo', 'kiro': 'kiro', 'gemini': 'gemini', 'copilot': 'copilot', 'windsurf': 'windsurf',
    'kimi': 'kimi', 'antigravity': 'antigravity', 'amp': 'amp', 'deepagents': 'deepagents',
    'deep-agents': 'deepagents', 'deep_agents': 'deepagents', 'openclaw': 'openclaw',
    'open-claw': 'openclaw', 'open_claw': 'openclaw', 'rovodev': 'rovodev', 'rovo': 'rovodev',
    'grok': 'grok', 'grok-build': 'grok',
}
KNOWN_IDES = ['claude', 'codex', 'cursor', 'opencode', 'kilo', 'kiro', 'gemini', 'copilot', 'windsurf',
              'kimi', 'antigravity', 'amp', 'deepagents', 'openclaw', 'rovodev', 'grok']

def normalize_ide_id(value):
    raw = str(value or '').strip().lower()
    if not raw:
        return ''
    key = raw.replace(' ', '-').replace('_', '-')
    return IDE_ALIASES.get(key, key)

current_ide = normalize_ide_id(current_ide) or 'claude'
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
try:
    state = json.load(open(state_path))
except Exception:
    state = {}

rules = cfg.get('ide_rules', [])
if not rules:
    print('No IDE bindings configured.')
else:
    for rule in rules:
        ide = normalize_ide_id(rule.get('ide', ''))
        pack = rule.get('pack', '')
        marker = ' *' if ide and ide == current_ide else ''
        print(f'  {ide} -> {pack}{marker}')

recent = state.get('recent_ide_sources', {})
if isinstance(recent, dict) and recent:
    ordered = [name for name, _ in sorted(recent.items(), key=lambda item: item[1], reverse=True)]
    print('Recent IDEs: ' + ', '.join(ordered[:5]))
print('Supported IDE ids: ' + ', '.join(KNOWN_IDES))
"
        exit 0 ;;
      exclude)
        EXCLUDE_ACTION="${3:-list}"
        EXCLUDE_PATTERN="${4:-}"
        EXCLUDE_ACTION="$EXCLUDE_ACTION" EXCLUDE_PATTERN="$EXCLUDE_PATTERN" python3 -c "
import json, os, sys, fnmatch

config_path = os.environ.get('PEON_ENV_CONFIG', '')
action = os.environ.get('EXCLUDE_ACTION', 'list')
pattern = os.environ.get('EXCLUDE_PATTERN', '')
cwd = os.getcwd()

def normalize_path_value(value):
    raw = str(value or '').strip()
    if not raw:
        return ''
    return os.path.normpath(os.path.expanduser(raw))

def path_pattern_matches(path_value, pattern):
    path_norm = normalize_path_value(path_value)
    pat_raw = str(pattern or '').strip()
    if not path_norm or not pat_raw:
        return False
    pat = os.path.expanduser(pat_raw)
    pat_norm = os.path.normpath(pat) if (pat.startswith('~') or '/' in pat) else pat
    if fnmatch.fnmatch(path_norm, pat_norm):
        return True
    if not any(ch in pat_norm for ch in '*?['):
        return path_norm == pat_norm or path_norm.startswith(pat_norm + os.sep)
    return False

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

exclude_dirs = cfg.get('exclude_dirs', [])

if action == 'add':
    if not pattern:
        print('Usage: peon packs exclude add <glob-or-dir>', file=sys.stderr)
        sys.exit(1)
    if pattern in exclude_dirs:
        print(f'peon-ping: already silencing sounds in: {pattern}')
    else:
        exclude_dirs.append(pattern)
        cfg['exclude_dirs'] = exclude_dirs
        json.dump(cfg, open(config_path, 'w'), indent=2)
        print(f'peon-ping: sounds & notifications silenced for {pattern}')
elif action == 'remove':
    if not pattern:
        print('Usage: peon packs exclude remove <glob-or-dir>', file=sys.stderr)
        sys.exit(1)
    new_dirs = [item for item in exclude_dirs if item != pattern]
    if len(new_dirs) == len(exclude_dirs):
        print(f'No silenced path found for \"{pattern}\".')
    else:
        cfg['exclude_dirs'] = new_dirs
        json.dump(cfg, open(config_path, 'w'), indent=2)
        print(f'peon-ping: no longer silencing {pattern}')
elif action == 'list':
    if not exclude_dirs:
        print('No silenced paths configured.')
    else:
        print('Silenced paths (no sounds or notifications when cwd matches):')
        for item in exclude_dirs:
            marker = ' *' if path_pattern_matches(cwd, item) else ''
            print(f'  {item}{marker}')
else:
    print('Usage: peon packs exclude <add|remove|list> [glob-or-dir]', file=sys.stderr)
    sys.exit(1)
" || exit 1
        sync_adapter_configs; exit 0 ;;
      next)
        python3 -c "
import json, os, glob
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
active = cfg.get('default_pack', cfg.get('active_pack', 'peon'))
packs_dir = os.path.join(os.environ.get('PEON_ENV_PEON_DIR', ''), 'packs')
names = sorted([
    d for d in os.listdir(packs_dir)
    if os.path.isdir(os.path.join(packs_dir, d)) and (
        os.path.exists(os.path.join(packs_dir, d, 'openpeon.json')) or
        os.path.exists(os.path.join(packs_dir, d, 'manifest.json'))
    )
])
if not names:
    print('Error: no packs found', flush=True)
    raise SystemExit(1)
try:
    idx = names.index(active)
    next_pack = names[(idx + 1) % len(names)]
except ValueError:
    next_pack = names[0]
cfg['default_pack'] = next_pack
cfg.pop('active_pack', None)
json.dump(cfg, open(config_path, 'w'), indent=2)
# Read display name
for mname in ('openpeon.json', 'manifest.json'):
    mpath = os.path.join(packs_dir, next_pack, mname)
    if os.path.exists(mpath):
        display = json.load(open(mpath)).get('display_name', next_pack)
        break
print(f'peon-ping: switched to {next_pack} ({display})')
"
        sync_adapter_configs; exit 0 ;;
      remove)
        REMOVE_ARG="${3:-}"
        if [ "$REMOVE_ARG" = "--all" ]; then
          PACKS_TO_REMOVE=$(python3 -c "
import json, os, sys

config_path = os.environ.get('PEON_ENV_CONFIG', '')
peon_dir = os.environ.get('PEON_ENV_PEON_DIR', '')
packs_dir = os.path.join(peon_dir, 'packs')

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
active = cfg.get('default_pack', cfg.get('active_pack', 'peon'))

installed = sorted([
    d for d in os.listdir(packs_dir)
    if os.path.isdir(os.path.join(packs_dir, d)) and (
        os.path.exists(os.path.join(packs_dir, d, 'openpeon.json')) or
        os.path.exists(os.path.join(packs_dir, d, 'manifest.json'))
    )
])

removable = [p for p in installed if p != active]
if not removable:
    print(f'No packs to remove — only the default pack (\"{active}\") is installed.', file=sys.stderr)
    sys.exit(1)

print(','.join(removable))
" 2>&1) || { echo "$PACKS_TO_REMOVE" >&2; exit 1; }
        elif [ -n "$REMOVE_ARG" ]; then
          PACKS_TO_REMOVE=$(REMOVE_ARG="$REMOVE_ARG" python3 -c "
import json, os, sys

config_path = os.environ.get('PEON_ENV_CONFIG', '')
peon_dir = os.environ.get('PEON_ENV_PEON_DIR', '')
packs_dir = os.path.join(peon_dir, 'packs')
remove_arg = os.environ.get('REMOVE_ARG', '')

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
active = cfg.get('default_pack', cfg.get('active_pack', 'peon'))

installed = sorted([
    d for d in os.listdir(packs_dir)
    if os.path.isdir(os.path.join(packs_dir, d)) and (
        os.path.exists(os.path.join(packs_dir, d, 'openpeon.json')) or
        os.path.exists(os.path.join(packs_dir, d, 'manifest.json'))
    )
])

requested = [p.strip() for p in remove_arg.split(',') if p.strip()]
errors = []
valid = []
for p in requested:
    if p not in installed:
        errors.append(f'Pack \"{p}\" not found.')
    elif p == active:
        errors.append(f'Cannot remove \"{p}\" — it is the default pack. Switch first with: peon packs use <other>')
    else:
        valid.append(p)

if errors:
    for e in errors:
        print(e, file=sys.stderr)
    sys.exit(1)

remaining = len(installed) - len(valid)
if remaining < 1:
    print('Cannot remove all packs — at least 1 must remain.', file=sys.stderr)
    sys.exit(1)

print(','.join(valid))
" 2>&1) || { echo "$PACKS_TO_REMOVE" >&2; exit 1; }
        else
          echo "Usage: peon packs remove <pack1,pack2,...>" >&2
          echo "       peon packs remove --all" >&2
          echo "Run 'peon packs list' to see installed packs." >&2
          exit 1
        fi

        # If we got here with packs to remove, confirm and delete
        if [ -z "$PACKS_TO_REMOVE" ]; then
          exit 0
        fi

        # Count packs
        PACK_COUNT=$(echo "$PACKS_TO_REMOVE" | tr ',' '\n' | wc -l | tr -d ' ')
        read -r -p "Remove ${PACK_COUNT} pack(s)? [y/N] " CONFIRM
        case "$CONFIRM" in
          [yY]|[yY][eE][sS]) ;;
          *) echo "Cancelled."; exit 0 ;;
        esac

        # Delete pack directories and clean config
        export PEON_ENV_PACKS_TO_REMOVE="$PACKS_TO_REMOVE"
        python3 -c "
import json, os, shutil

config_path = os.environ.get('PEON_ENV_CONFIG', '')
peon_dir = os.environ.get('PEON_ENV_PEON_DIR', '')
packs_dir = os.path.join(peon_dir, 'packs')
to_remove = os.environ.get('PEON_ENV_PACKS_TO_REMOVE', '').split(',')

for pack in to_remove:
    pack_path = os.path.join(packs_dir, pack)
    if os.path.isdir(pack_path):
        shutil.rmtree(pack_path)
        print(f'Removed {pack}')

# Clean pack_rotation in config
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
rotation = cfg.get('pack_rotation', [])
if rotation:
    cfg['pack_rotation'] = [p for p in rotation if p not in to_remove]
    json.dump(cfg, open(config_path, 'w'), indent=2)
"
        sync_adapter_configs; exit 0 ;;
      install)
        INSTALL_ARG=""
        INSTALL_LANG=""
        for _iarg in "${@:3}"; do
          case "$_iarg" in
            --lang=*) INSTALL_LANG="$_iarg" ;;
            *) [ -z "$INSTALL_ARG" ] && INSTALL_ARG="$_iarg" ;;
          esac
        done
        PACK_DL="$(resolve_pack_download)" || exit 1
        if [ "$INSTALL_ARG" = "--all" ]; then
          bash "$PACK_DL" --dir="$PEON_DIR" --all $INSTALL_LANG
        elif [ -n "$INSTALL_ARG" ]; then
          bash "$PACK_DL" --dir="$PEON_DIR" --packs="$INSTALL_ARG" $INSTALL_LANG
        else
          echo "Usage: peon packs install <pack1,pack2,...>" >&2
          echo "       peon packs install --all" >&2
          echo "       peon packs install --all --lang=<en,fr,...>" >&2
          echo "" >&2
          echo "Run 'peon packs list --registry' to see available packs." >&2
          exit 1
        fi
        exit 0 ;;
      install-local)
        LOCAL_SRC="${3:-}"
        LOCAL_FORCE=0
        # Parse --force flag from any position
        for _arg in "${@:3}"; do
          case "$_arg" in
            --force) LOCAL_FORCE=1 ;;
            *) [ -z "$LOCAL_SRC" ] || [ "$LOCAL_SRC" = "--force" ] && LOCAL_SRC="$_arg" ;;
          esac
        done
        [ "$LOCAL_SRC" = "--force" ] && LOCAL_SRC="${4:-}"
        if [ -z "$LOCAL_SRC" ]; then
          echo "Usage: peon packs install-local <path> [--force]" >&2
          echo "  Install a pack from a local directory (must contain openpeon.json)" >&2
          exit 1
        fi
        # Resolve to absolute path
        LOCAL_SRC="$(cd "$LOCAL_SRC" 2>/dev/null && pwd)" || { echo "Error: directory not found: ${3}" >&2; exit 1; }
        # Validate and copy via Python
        LOCAL_SRC="$LOCAL_SRC" LOCAL_FORCE="$LOCAL_FORCE" python3 -c "
import json, os, shutil, sys

src = os.environ['LOCAL_SRC']
force = os.environ.get('LOCAL_FORCE', '0') == '1'
packs_dir = os.path.join(os.environ.get('PEON_ENV_PEON_DIR', ''), 'packs')

manifest_name = 'openpeon.json' if os.path.exists(os.path.join(src, 'openpeon.json')) else 'manifest.json'
if os.path.exists(os.path.join(src, manifest_name)):
    manifest = json.load(open(os.path.join(src, manifest_name)))
else:
    print('Error: no openpeon.json or manifest.json found in ' + src, file=sys.stderr)
    sys.exit(1)
pack_name = manifest.get('name', os.path.basename(src))
dest = os.path.join(packs_dir, pack_name)
if os.path.exists(dest) and not force:
    print(f'Pack \"{pack_name}\" already exists. Use --force to overwrite.', file=sys.stderr)
    sys.exit(1)
if force and os.path.exists(dest):
    shutil.rmtree(dest)
warnings = []
for category in manifest.get('categories', {}).values():
    for sound in category.get('sounds', []):
        sf = sound.get('file')
        if sf and not os.path.exists(os.path.join(src, sf)):
            warnings.append(sf)
if warnings:
    print(f'Warning: {len(warnings)} missing sound file(s):', file=sys.stderr)
    for w in warnings:
        print(f'  {w}', file=sys.stderr)
shutil.copytree(src, dest)
print(f'Installed {pack_name}')
print(f'Use peon packs use {pack_name} to activate it')
" || exit 1
        sync_adapter_configs; exit 0 ;;
      rotation)
        ROT_SUB="${3:-}"
        ROT_INSTALL=0
        ROT_ARG=""
        for arg in "${4:-}" "${5:-}"; do
          case "$arg" in
            --install) ROT_INSTALL=1 ;;
            "") ;;
            *) ROT_ARG="$arg" ;;
          esac
        done
        case "$ROT_SUB" in
          add)
            if [ -z "$ROT_ARG" ]; then
              echo "Usage: peon packs rotation add <pack1,pack2,...> [--install]" >&2; exit 1
            fi
            # Download requested packs if --install
            if [ "$ROT_INSTALL" -eq 1 ]; then
              PACK_DL="$(resolve_pack_download)" || exit 1
              bash "$PACK_DL" --dir="$PEON_DIR" --packs="$ROT_ARG" || exit 1
            fi
            ROT_ARG="$ROT_ARG" python3 -c "
import json, os, sys

config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
peon_dir = os.environ.get('PEON_ENV_PEON_DIR', '')
packs_dir = os.path.join(peon_dir, 'packs')
add_arg = os.environ.get('ROT_ARG', '')

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

installed = sorted([
    d for d in os.listdir(packs_dir)
    if os.path.isdir(os.path.join(packs_dir, d)) and (
        os.path.exists(os.path.join(packs_dir, d, 'openpeon.json')) or
        os.path.exists(os.path.join(packs_dir, d, 'manifest.json'))
    )
])

requested = [p.strip() for p in add_arg.split(',') if p.strip()]
rotation = cfg.get('pack_rotation', [])
added = []
errors = []
for p in requested:
    if p not in installed:
        errors.append(f'Pack \"{p}\" not found.')
    elif p in rotation:
        errors.append(f'Pack \"{p}\" already in rotation.')
    else:
        rotation.append(p)
        added.append(p)

if errors:
    for e in errors:
        print(e, file=sys.stderr)
    if not added:
        sys.exit(1)

cfg['pack_rotation'] = rotation
json.dump(cfg, open(config_path, 'w'), indent=2)
for p in added:
    print(f'Added {p} to rotation')
print('Rotation: ' + ', '.join(rotation))
" || exit 1
            sync_adapter_configs; exit 0 ;;
          remove)
            if [ -z "$ROT_ARG" ]; then
              echo "Usage: peon packs rotation remove <pack1,pack2,...>" >&2; exit 1
            fi
            ROT_ARG="$ROT_ARG" python3 -c "
import json, os, sys

config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
remove_arg = os.environ.get('ROT_ARG', '')

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

rotation = cfg.get('pack_rotation', [])
requested = [p.strip() for p in remove_arg.split(',') if p.strip()]
removed = []
errors = []
for p in requested:
    if p not in rotation:
        errors.append(f'Pack \"{p}\" not in rotation.')
    else:
        rotation.remove(p)
        removed.append(p)

if errors:
    for e in errors:
        print(e, file=sys.stderr)
    if not removed:
        sys.exit(1)

cfg['pack_rotation'] = rotation
json.dump(cfg, open(config_path, 'w'), indent=2)
for p in removed:
    print(f'Removed {p} from rotation')
print('Rotation: ' + ', '.join(rotation))
" || exit 1
            sync_adapter_configs; exit 0 ;;
          clear)
            local _tmp
            _tmp=$(mktemp)
            sed -e ':a' -e 'N' -e '$!ba' \
                -e 's/"pack_rotation": \[[^]]*\]/"pack_rotation": []/' \
                "$PEON_ENV_GLOBAL_CONFIG" > "$_tmp" \
              && mv "$_tmp" "$PEON_ENV_GLOBAL_CONFIG" \
              || { rm -f "$_tmp"; exit 1; }
            echo "Rotation cleared"
            sync_adapter_configs; exit 0 ;;
          list|"")
            python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
rotation = cfg.get('pack_rotation', [])
mode = cfg.get('pack_rotation_mode', 'random')
print(f'Rotation mode: {mode}')
if rotation:
    for p in rotation:
        print(f'  {p}')
else:
    print('  (empty)')
"
            exit 0 ;;
          *)
            echo "Usage: peon packs rotation <list|add|remove|clear>" >&2; exit 1 ;;
        esac ;;
      community)
        python3 -c "
import json, os, urllib.request
no_color = os.environ.get('NO_COLOR', '')
CYAN = '' if no_color else '\033[36m'
GREEN = '' if no_color else '\033[32m'
DIM = '' if no_color else '\033[90m'
RST = '' if no_color else '\033[0m'
packs_dir = os.path.join(os.environ.get('PEON_ENV_PEON_DIR', ''), 'packs')
installed = set()
if os.path.isdir(packs_dir):
    installed = set(os.listdir(packs_dir))
try:
    req = urllib.request.urlopen('https://peonping.github.io/registry/index.json', timeout=10)
    reg = json.loads(req.read().decode())
except Exception as e:
    print(f'Error: could not fetch registry: {e}', flush=True)
    raise SystemExit(1)
packs = reg.get('packs', [])
grouped = {}
for p in packs:
    tier = p.get('trust_tier', 'unknown')
    grouped.setdefault(tier, []).append(p)
max_w = max((len(p['name']) for p in packs), default=20) + 2
name_w = max(max_w, 24)
tier_order = ['official'] + sorted(k for k in grouped if k != 'official')
print()
print(f'  {CYAN}Registry packs ({len(packs)} available){RST}')
print()
for tier in tier_order:
    if tier not in grouped:
        continue
    tier_packs = sorted(grouped[tier], key=lambda p: p['name'])
    tier_label = tier.capitalize()
    inst_count = sum(1 for p in tier_packs if p['name'] in installed)
    info = f'{len(tier_packs)} packs'
    if inst_count > 0:
        info += f', {inst_count} installed'
    print(f'  {DIM}--- {tier_label} ({info}) ---{RST}')
    for p in tier_packs:
        is_inst = p['name'] in installed
        check = f'{GREEN}\u2713{RST} ' if is_inst else '  '
        scount = p.get('sound_count')
        count_str = f'{DIM}{str(scount).rjust(4)} sounds{RST}' if scount else f'{DIM}   ? sounds{RST}'
        dname = p.get('display_name', '')
        disp_str = f'   {DIM}{dname}{RST}' if dname else ''
        print(f'  {check}{p[\"name\"]:<{name_w}}{count_str}{disp_str}')
    print()
"
        exit $? ;;
      search)
        if [ -z "${3:-}" ]; then
          echo "Usage: peon packs search <query>" >&2; exit 1
        fi
        export PEON_ENV_SEARCH_QUERY="${3}"
        python3 -c "
import json, os, urllib.request
no_color = os.environ.get('NO_COLOR', '')
CYAN = '' if no_color else '\033[36m'
GREEN = '' if no_color else '\033[32m'
DIM = '' if no_color else '\033[90m'
RST = '' if no_color else '\033[0m'
query = os.environ.get('PEON_ENV_SEARCH_QUERY', '').lower()
packs_dir = os.path.join(os.environ.get('PEON_ENV_PEON_DIR', ''), 'packs')
installed = set()
if os.path.isdir(packs_dir):
    installed = set(os.listdir(packs_dir))
try:
    req = urllib.request.urlopen('https://peonping.github.io/registry/index.json', timeout=10)
    reg = json.loads(req.read().decode())
except Exception as e:
    print(f'Error: could not fetch registry: {e}', flush=True)
    raise SystemExit(1)
matches = [p for p in reg.get('packs', []) if query in p.get('name', '').lower()]
if not matches:
    print(f'No packs matching \"{os.environ.get(\"PEON_ENV_SEARCH_QUERY\", \"\")}\".')
    raise SystemExit(0)
matches.sort(key=lambda p: p['name'])
max_w = max(len(p['name']) for p in matches) + 2
name_w = max(max_w, 24)
raw_query = os.environ.get('PEON_ENV_SEARCH_QUERY', '')
print()
print(f'  {CYAN}Search results for \"{raw_query}\" ({len(matches)} found){RST}')
print()
for p in matches:
    is_inst = p['name'] in installed
    check = f'{GREEN}\u2713{RST} ' if is_inst else '  '
    tier = p.get('trust_tier', 'unknown')
    scount = p.get('sound_count')
    count_str = f'{DIM}{str(scount).rjust(4)} sounds{RST}' if scount else f'{DIM}   ? sounds{RST}'
    dname = p.get('display_name', '')
    disp_str = f'   {DIM}{dname}{RST}' if dname else ''
    tier_str = f'  {DIM}[{tier}]{RST}'
    print(f'  {check}{p[\"name\"]:<{name_w}}{count_str}{disp_str}{tier_str}')
print()
"
        exit $? ;;
      *)
        echo "Usage: peon packs <list|use|next|install|install-local|remove|rotation|bind|unbind|bindings|community|search>" >&2; exit 1 ;;
    esac ;;
  sounds)
    SOUNDS_ACTION="${2:-}"
    case "$SOUNDS_ACTION" in
      list)
        SOUNDS_PACK_ARG="${3:-}"
        export PEON_ENV_SOUNDS_PACK="$SOUNDS_PACK_ARG"
        python3 -c "
import json, os, sys
no_color = os.environ.get('NO_COLOR', '')
CYAN = '' if no_color else '\033[36m'
GREEN = '' if no_color else '\033[32m'
RED = '' if no_color else '\033[31m'
DIM = '' if no_color else '\033[90m'
RST = '' if no_color else '\033[0m'
config_path = os.environ.get('PEON_ENV_CONFIG', '')
peon_dir = os.environ.get('PEON_ENV_PEON_DIR', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
pack = os.environ.get('PEON_ENV_SOUNDS_PACK', '') or cfg.get('default_pack', cfg.get('active_pack', 'peon'))
pack_dir = os.path.join(peon_dir, 'packs', pack)
manifest = None
for mname in ('openpeon.json', 'manifest.json'):
    mpath = os.path.join(pack_dir, mname)
    if os.path.exists(mpath):
        manifest = json.load(open(mpath))
        break
if not manifest:
    print(f'Error: pack \"{pack}\" not found.', file=sys.stderr)
    sys.exit(1)
disabled_map = cfg.get('disabled_sounds', {}).get(pack, {})
categories = manifest.get('categories', {})
total = sum(len(c.get('sounds', [])) for c in categories.values())
print()
print(f'  {CYAN}Sounds in \"{pack}\" ({total} total){RST}')
for cat in sorted(categories.keys()):
    sounds = categories[cat].get('sounds', [])
    if not sounds:
        continue
    disabled = set(disabled_map.get(cat, []) or [])
    print()
    print(f'  {CYAN}{cat}{RST}')
    max_w = max(len(os.path.basename(str(s.get('file', '')))) for s in sounds) + 2
    name_w = max(max_w, 28)
    for s in sounds:
        fname = os.path.basename(str(s.get('file', '')))
        label = str(s.get('label', ''))
        is_disabled = fname in disabled
        marker = f'  {RED}<-- disabled{RST}' if is_disabled else ''
        label_str = f'{DIM}{label}{RST}' if label else ''
        print(f'    {fname:<{name_w}}{label_str}{marker}')
print()
"
        exit $? ;;
      disable|enable)
        SOUNDS_CAT="${3:-}"
        SOUNDS_FILE="${4:-}"
        SOUNDS_PACK=""
        for _a in "${@:5}"; do
          case "$_a" in
            --pack=*) SOUNDS_PACK="${_a#--pack=}" ;;
          esac
        done
        if [ -z "$SOUNDS_CAT" ] || [ -z "$SOUNDS_FILE" ]; then
          echo "Usage: peon sounds $SOUNDS_ACTION <category> <file> [--pack=<name>]" >&2; exit 1
        fi
        export PEON_ENV_SOUNDS_ACTION="$SOUNDS_ACTION"
        export PEON_ENV_SOUNDS_CAT="$SOUNDS_CAT"
        export PEON_ENV_SOUNDS_FILE="$SOUNDS_FILE"
        export PEON_ENV_SOUNDS_PACK="$SOUNDS_PACK"
        python3 -c "
import json, os, sys
config_path = os.environ.get('PEON_ENV_CONFIG', '')
peon_dir = os.environ.get('PEON_ENV_PEON_DIR', '')
action = os.environ.get('PEON_ENV_SOUNDS_ACTION', '')
category = os.environ.get('PEON_ENV_SOUNDS_CAT', '')
fname = os.path.basename(os.environ.get('PEON_ENV_SOUNDS_FILE', ''))
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
pack = os.environ.get('PEON_ENV_SOUNDS_PACK', '') or cfg.get('default_pack', cfg.get('active_pack', 'peon'))
pack_dir = os.path.join(peon_dir, 'packs', pack)
manifest = None
for mname in ('openpeon.json', 'manifest.json'):
    mpath = os.path.join(pack_dir, mname)
    if os.path.exists(mpath):
        manifest = json.load(open(mpath))
        break
if not manifest:
    print(f'Error: pack \"{pack}\" not found.', file=sys.stderr)
    sys.exit(1)
cat_sounds = manifest.get('categories', {}).get(category, {}).get('sounds', [])
if not cat_sounds:
    print(f'Error: category \"{category}\" has no sounds in pack \"{pack}\".', file=sys.stderr)
    sys.exit(1)
valid = {os.path.basename(str(s.get('file', ''))) for s in cat_sounds}
if fname not in valid:
    print(f'Error: sound \"{fname}\" not found in {pack}/{category}.', file=sys.stderr)
    print(f'Available: {\", \".join(sorted(valid))}', file=sys.stderr)
    sys.exit(1)
ds = cfg.setdefault('disabled_sounds', {})
pack_map = ds.setdefault(pack, {})
cur = list(pack_map.get(category, []) or [])
if action == 'disable':
    if fname not in cur:
        cur.append(fname)
    pack_map[category] = sorted(cur)
    msg = f'peon-ping: disabled {fname} in {pack}/{category}'
else:
    cur = [f for f in cur if f != fname]
    if cur:
        pack_map[category] = sorted(cur)
    else:
        pack_map.pop(category, None)
    if not pack_map:
        ds.pop(pack, None)
    if not ds:
        cfg.pop('disabled_sounds', None)
    msg = f'peon-ping: enabled {fname} in {pack}/{category}'
json.dump(cfg, open(config_path, 'w'), indent=2)
print(msg)
"
        _rc=$?; [ $_rc -eq 0 ] && sync_adapter_configs; exit $_rc ;;
      *)
        echo "Usage: peon sounds <list|disable|enable> [args]" >&2; exit 1 ;;
    esac ;;
  mobile)
    case "${2:-}" in
      ntfy)
        TOPIC="${3:-}"
        if [ -z "$TOPIC" ]; then
          echo "Usage: peon mobile ntfy <topic> [--server=URL] [--token=TOKEN] [--priority=max|urgent|high|default|low|min]" >&2
          echo "" >&2
          echo "Setup:" >&2
          echo "  1. Install ntfy app on your phone (ntfy.sh)" >&2
          echo "  2. Subscribe to your topic in the app" >&2
          echo "  3. Run: peon mobile ntfy my-unique-topic" >&2
          echo "" >&2
          echo "Tip: on iOS, lower priorities can arrive silently. Use" >&2
          echo "     --priority=max for an audible alert on every event." >&2
          exit 1
        fi
        NTFY_SERVER="https://ntfy.sh"
        NTFY_TOKEN=""
        NTFY_PRIORITY=""
        for arg in "${@:4}"; do
          case "$arg" in
            --server=*)   NTFY_SERVER="${arg#--server=}" ;;
            --token=*)    NTFY_TOKEN="${arg#--token=}" ;;
            --priority=*) NTFY_PRIORITY="${arg#--priority=}" ;;
          esac
        done
        export PEON_ENV_NTFY_TOPIC="$TOPIC" PEON_ENV_NTFY_SERVER="$NTFY_SERVER" PEON_ENV_NTFY_TOKEN="$NTFY_TOKEN" PEON_ENV_NTFY_PRIORITY="$NTFY_PRIORITY"
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['mobile_notify'] = {
    'enabled': True,
    'service': 'ntfy',
    'topic': os.environ.get('PEON_ENV_NTFY_TOPIC', ''),
    'server': os.environ.get('PEON_ENV_NTFY_SERVER', 'https://ntfy.sh'),
    'token': os.environ.get('PEON_ENV_NTFY_TOKEN', '')
}
_prio = os.environ.get('PEON_ENV_NTFY_PRIORITY', '')
if _prio:
    cfg['mobile_notify']['priority'] = _prio
json.dump(cfg, open(config_path, 'w'), indent=2)
"
        echo "peon-ping: mobile notifications enabled via ntfy"
        echo "  Topic:  $TOPIC"
        echo "  Server: $NTFY_SERVER"
        [ -n "$NTFY_PRIORITY" ] && echo "  Priority: $NTFY_PRIORITY"
        echo ""
        echo "Install the ntfy app and subscribe to '$TOPIC'"
        # Send test notification
        curl -sf -H "Title: peon-ping" -H "Tags: video_game" \
          -d "Mobile notifications connected!" \
          "${NTFY_SERVER}/${TOPIC}" >/dev/null 2>&1 && echo "Test notification sent!" || echo "Warning: could not reach ntfy server"
        sync_adapter_configs; exit 0 ;;
      pushover)
        USER_KEY="${3:-}"
        APP_TOKEN="${4:-}"
        if [ -z "$USER_KEY" ] || [ -z "$APP_TOKEN" ]; then
          echo "Usage: peon mobile pushover <user_key> <app_token>" >&2
          exit 1
        fi
        export PEON_ENV_PO_USER_KEY="$USER_KEY" PEON_ENV_PO_APP_TOKEN="$APP_TOKEN"
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['mobile_notify'] = {
    'enabled': True,
    'service': 'pushover',
    'user_key': os.environ.get('PEON_ENV_PO_USER_KEY', ''),
    'app_token': os.environ.get('PEON_ENV_PO_APP_TOKEN', '')
}
json.dump(cfg, open(config_path, 'w'), indent=2)
"
        echo "peon-ping: mobile notifications enabled via Pushover"
        sync_adapter_configs; exit 0 ;;
      telegram)
        BOT_TOKEN="${3:-}"
        CHAT_ID="${4:-}"
        if [ -z "$BOT_TOKEN" ] || [ -z "$CHAT_ID" ]; then
          echo "Usage: peon mobile telegram <bot_token> <chat_id>" >&2
          exit 1
        fi
        export PEON_ENV_TG_BOT_TOKEN="$BOT_TOKEN" PEON_ENV_TG_CHAT_ID="$CHAT_ID"
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['mobile_notify'] = {
    'enabled': True,
    'service': 'telegram',
    'bot_token': os.environ.get('PEON_ENV_TG_BOT_TOKEN', ''),
    'chat_id': os.environ.get('PEON_ENV_TG_CHAT_ID', '')
}
json.dump(cfg, open(config_path, 'w'), indent=2)
"
        echo "peon-ping: mobile notifications enabled via Telegram"
        sync_adapter_configs; exit 0 ;;
      off)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
mn = cfg.get('mobile_notify', {})
mn['enabled'] = False
cfg['mobile_notify'] = mn
json.dump(cfg, open(config_path, 'w'), indent=2)
"
        echo "peon-ping: mobile notifications disabled"
        sync_adapter_configs; exit 0 ;;
      on)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
mn = cfg.get('mobile_notify', {})
if not mn.get('service'):
    print('peon-ping: no mobile service configured. Run: peon mobile ntfy <topic>')
    raise SystemExit(1)
mn['enabled'] = True
cfg['mobile_notify'] = mn
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: mobile notifications enabled')
"
        _rc=$?; [ $_rc -eq 0 ] && sync_adapter_configs; exit $_rc ;;
      status)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
    mn = cfg.get('mobile_notify', {})
except Exception:
    mn = {}
if not mn or not mn.get('service'):
    print('peon-ping: mobile notifications not configured')
    print('  Run: peon mobile ntfy <topic>')
else:
    enabled = mn.get('enabled', True)
    service = mn.get('service', '?')
    status = 'on' if enabled else 'off'
    print(f'peon-ping: mobile notifications {status} ({service})')
    if service == 'ntfy':
        topic = mn.get('topic', '?')
        server = mn.get('server', 'https://ntfy.sh')
        print(f'  Topic:  {topic}')
        print(f'  Server: {server}')
        prio = mn.get('priority')
        if prio:
            print(f'  Priority: {prio}')
    elif service == 'pushover':
        ukey = mn.get('user_key', '?')
        print(f'  User:   {ukey[:8]}...')
    elif service == 'telegram':
        chat = mn.get('chat_id', '?')
        print(f'  Chat:   {chat}')
"
        exit 0 ;;
      test)
        python3 -c "
import json, sys, os
config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
    mn = cfg.get('mobile_notify', {})
except Exception:
    mn = {}
if not mn or not mn.get('service') or not mn.get('enabled', True):
    print('peon-ping: mobile notifications not configured or disabled')
    sys.exit(1)
print('service=' + mn.get('service', ''))
" > /dev/null 2>&1 || { echo "peon-ping: mobile not configured" >&2; exit 1; }
        PEON_TEST=1
        if send_mobile_notification "Test notification from peon-ping" "peon-ping" "blue"; then
          echo "peon-ping: test notification sent"
          exit 0
        else
          echo "peon-ping: test notification failed" >&2
          exit 1
        fi ;;
      *)
        echo "Usage: peon mobile <ntfy|pushover|telegram|on|off|status|test>" >&2
        echo "" >&2
        echo "Quick start (free, no account needed):" >&2
        echo "  1. Install ntfy app on your phone (ntfy.sh)" >&2
        echo "  2. Subscribe to a unique topic in the app" >&2
        echo "  3. Run: peon mobile ntfy <your-topic>" >&2
        echo "" >&2
        echo "Commands:" >&2
        echo "  ntfy <topic>                Set up ntfy.sh notifications" >&2
        echo "  pushover <user> <app>       Set up Pushover notifications" >&2
        echo "  telegram <bot_token> <chat>  Set up Telegram notifications" >&2
        echo "  on                          Enable mobile notifications" >&2
        echo "  off                         Disable mobile notifications" >&2
        echo "  status                      Show current mobile config" >&2
        echo "  test                        Send a test notification" >&2
        exit 1 ;;
    esac ;;
  ssh-audio)
    SSH_MODE_ARG="${2:-}"
    if [ -z "$SSH_MODE_ARG" ]; then
      python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
print('peon-ping: ssh audio mode ' + cfg.get('ssh_audio_mode', 'relay'))
"
      exit 0
    fi
    if [ "$SSH_MODE_ARG" != "relay" ] && [ "$SSH_MODE_ARG" != "auto" ] && [ "$SSH_MODE_ARG" != "local" ]; then
      echo "Usage: peon ssh-audio [relay|auto|local]" >&2
      exit 1
    fi
    SSH_MODE_ARG="$SSH_MODE_ARG" python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
mode = os.environ.get('SSH_MODE_ARG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['ssh_audio_mode'] = mode
json.dump(cfg, open(config_path, 'w'), indent=2)
print('peon-ping: ssh audio mode set to ' + mode)
"
    sync_adapter_configs; exit 0 ;;
  relay)
    # Find relay.sh - use original install dir (Nix, Homebrew), then PEON_DIR (legacy)
    RELAY_SCRIPT=""
    # _INSTALL_DIR is set at startup and preserved even when PEON_DIR changes to ~/.openpeon
    [ -f "${_INSTALL_DIR}/relay.sh" ] && RELAY_SCRIPT="${_INSTALL_DIR}/relay.sh"
    # Fallback: PEON_DIR (legacy install where relay.sh is in user dir)
    [ -z "$RELAY_SCRIPT" ] && [ -f "$PEON_DIR/relay.sh" ] && RELAY_SCRIPT="$PEON_DIR/relay.sh"
    if [ -z "$RELAY_SCRIPT" ] || [ ! -f "$RELAY_SCRIPT" ]; then
      echo "Error: relay.sh not found" >&2
      echo "Re-run the installer to get the relay script." >&2
      exit 1
    fi
    shift
    exec bash "$RELAY_SCRIPT" "$@"
    ;;
  preview)
    PREVIEW_CAT="${2:-session.start}"
    # --list: show all categories and sound counts in the active pack
    if [ "$PREVIEW_CAT" = "--list" ]; then
      python3 -c "
import json, os, sys

peon_dir = os.environ.get('PEON_ENV_PEON_DIR', '')
config_path = os.environ.get('PEON_ENV_CONFIG', '')

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
active_pack = cfg.get('default_pack', cfg.get('active_pack', 'peon'))

pack_dir = os.path.join(peon_dir, 'packs', active_pack)
if not os.path.isdir(pack_dir):
    print('peon-ping: pack \"' + active_pack + '\" not found.', file=sys.stderr)
    sys.exit(1)
manifest = None
for mname in ('openpeon.json', 'manifest.json'):
    mpath = os.path.join(pack_dir, mname)
    if os.path.exists(mpath):
        manifest = json.load(open(mpath))
        break
if not manifest:
    print('peon-ping: no manifest found for pack \"' + active_pack + '\".', file=sys.stderr)
    sys.exit(1)

display_name = manifest.get('display_name', active_pack)
categories = manifest.get('categories', {})
print('peon-ping: categories in ' + display_name)
print()
for cat in sorted(categories):
    sounds = categories[cat].get('sounds', [])
    count = len(sounds)
    unit = 'sound' if count == 1 else 'sounds'
    print(f'  {cat:24s} {count} {unit}')
"
      exit $? ;
    fi
    # Use Python to load config, find manifest, and list sounds for the category
    PREVIEW_OUTPUT=$(PREVIEW_CAT="$PREVIEW_CAT" python3 -c "
import json, os, sys

peon_dir = os.environ.get('PEON_ENV_PEON_DIR', '')
config_path = os.environ.get('PEON_ENV_CONFIG', '')

# Load config
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
volume = cfg.get('volume', 0.5)
use_sound_effects_device = cfg.get('use_sound_effects_device', True)
active_pack = cfg.get('default_pack', cfg.get('active_pack', 'peon'))

# Load manifest
pack_dir = os.path.join(peon_dir, 'packs', active_pack)
if not os.path.isdir(pack_dir):
    print('ERROR:Pack \"' + active_pack + '\" not found.', file=sys.stderr)
    sys.exit(1)
manifest = None
for mname in ('openpeon.json', 'manifest.json'):
    mpath = os.path.join(pack_dir, mname)
    if os.path.exists(mpath):
        manifest = json.load(open(mpath))
        break
if not manifest:
    print('ERROR:No manifest found for pack \"' + active_pack + '\".', file=sys.stderr)
    sys.exit(1)

category = os.environ.get('PREVIEW_CAT', 'session.start')
categories = manifest.get('categories', {})
cat_data = categories.get(category)
if not cat_data or not cat_data.get('sounds'):
    avail = ', '.join(sorted(c for c in categories if categories[c].get('sounds')))
    print('ERROR:Category \"' + category + '\" not found in pack \"' + active_pack + '\".', file=sys.stderr)
    print('Available categories: ' + avail, file=sys.stderr)
    sys.exit(1)

display_name = manifest.get('display_name', active_pack)
print('PACK_DISPLAY=' + repr(display_name))
print('VOLUME=' + str(volume))
print('USE_SOUND_EFFECTS_DEVICE=' + str(use_sound_effects_device).lower())
print('LINUX_AUDIO_PLAYER=' + repr(cfg.get('linux_audio_player', '')))                                                                                                                                                                    
print('PEON_SSH_AUDIO_MODE=' + repr(cfg.get('ssh_audio_mode', 'relay')))

sounds = cat_data['sounds']
for i, s in enumerate(sounds):
    file_ref = s.get('file', '')
    label = s.get('label', file_ref)
    if '/' in file_ref:
        fpath = os.path.realpath(os.path.join(pack_dir, file_ref))
    else:
        fpath = os.path.realpath(os.path.join(pack_dir, 'sounds', file_ref))
    pack_root = os.path.realpath(pack_dir) + os.sep
    if not fpath.startswith(pack_root):
        continue
    print('SOUND:' + fpath + '|' + label)
" 2>"$PEON_DIR/.preview_err")
    PREVIEW_RC=$?
    if [ $PREVIEW_RC -ne 0 ]; then
      cat "$PEON_DIR/.preview_err" | sed 's/^ERROR:/peon-ping: /' >&2
      rm -f "$PEON_DIR/.preview_err"
      exit 1
    fi
    rm -f "$PEON_DIR/.preview_err"

    # Parse output
    PREVIEW_VOL=$(echo "$PREVIEW_OUTPUT" | grep '^VOLUME=' | head -1 | cut -d= -f2)
    PREVIEW_VOL="${PREVIEW_VOL:-0.5}"
    USE_SOUND_EFFECTS_DEVICE=$(echo "$PREVIEW_OUTPUT" | grep '^USE_SOUND_EFFECTS_DEVICE=' | head -1 | cut -d= -f2)
    USE_SOUND_EFFECTS_DEVICE="${USE_SOUND_EFFECTS_DEVICE:-true}"
    PACK_DISPLAY=$(echo "$PREVIEW_OUTPUT" | grep '^PACK_DISPLAY=' | head -1 | sed "s/^PACK_DISPLAY=//;s/^'//;s/'$//")
    LINUX_AUDIO_PLAYER=$(echo "$PREVIEW_OUTPUT" | grep '^LINUX_AUDIO_PLAYER=' | head -1 | sed "s/^LINUX_AUDIO_PLAYER=//;s/^'//;s/'$//")                                                                                              
    PEON_SSH_AUDIO_MODE=$(echo "$PREVIEW_OUTPUT" | grep '^PEON_SSH_AUDIO_MODE=' | head -1 | sed "s/^PEON_SSH_AUDIO_MODE=//;s/^'//;s/'$//")

    echo "peon-ping: previewing [$PREVIEW_CAT] from $PACK_DISPLAY"
    echo ""

    echo "$PREVIEW_OUTPUT" | grep '^SOUND:' | while IFS='|' read -r filepath label; do
      filepath="${filepath#SOUND:}"
      if [ -f "$filepath" ]; then
        echo "  ▶ $label"
        play_sound "$filepath" "$PREVIEW_VOL"
        wait
        sleep 0.3
      fi
    done
    exit 0 ;;
  create)
    # Parse --name/--flavor/--vibe flags (mirrors the `packs use` flag-parsing
    # loop: iterate the args, case-match each one, fall through on the rest).
    CREATE_NAME=""
    CREATE_FLAVOR=""
    CREATE_VIBE=""
    shift
    while [ $# -gt 0 ]; do
      case "$1" in
        --name) [ $# -ge 2 ] || { echo "Error: --name needs a value" >&2; exit 1; }; CREATE_NAME="$2"; shift 2 ;;
        --flavor) [ $# -ge 2 ] || { echo "Error: --flavor needs a value" >&2; exit 1; }; CREATE_FLAVOR="$2"; shift 2 ;;
        --vibe) [ $# -ge 2 ] || { echo "Error: --vibe needs a value" >&2; exit 1; }; CREATE_VIBE="$2"; shift 2 ;;
        *)
          echo "Usage: peon create [--name <name>] [--flavor sfx|voice] [--vibe \"<text>\"]" >&2
          exit 1 ;;
      esac
    done

    # Interactive prompts for whatever flags were not supplied.
    if [ -z "$CREATE_NAME" ]; then
      read -r -p "Pack name (lowercase letters/digits/-/_, e.g. calm-focus): " CREATE_NAME
    fi
    if ! [[ "$CREATE_NAME" =~ ^[a-z0-9][a-z0-9_-]*$ ]]; then
      echo "Error: name must match ^[a-z0-9][a-z0-9_-]*\$ (lowercase letters, digits, - and _; can't start with - or _)." >&2
      exit 1
    fi

    if [ -z "$CREATE_FLAVOR" ]; then
      read -r -p "Flavor (sfx = wordless tones, voice = spoken lines): " CREATE_FLAVOR
    fi
    if [ "$CREATE_FLAVOR" != "sfx" ] && [ "$CREATE_FLAVOR" != "voice" ]; then
      echo "Error: flavor must be \"sfx\" or \"voice\"." >&2
      exit 1
    fi

    if [ -z "$CREATE_VIBE" ]; then
      read -r -p "One-line vibe description: " CREATE_VIBE
    fi
    if [ -z "$CREATE_VIBE" ]; then
      echo "Error: a vibe description is required." >&2
      exit 1
    fi

    CREATE_DRAFT_ROOT="$HOME/.peon-ping/drafts"
    if [ -d "$CREATE_DRAFT_ROOT/$CREATE_NAME" ]; then
      echo "Error: a draft named \"$CREATE_NAME\" already exists at $CREATE_DRAFT_ROOT/$CREATE_NAME" >&2
      echo "Run: peon eval $CREATE_NAME" >&2
      exit 1
    fi

    CREATE_CLAUDE_BIN="${PEON_CLAUDE_BIN:-claude}"
    CREATE_PROMPT="Use the peon-ping-create-pack skill to draft a pack: name=$CREATE_NAME flavor=$CREATE_FLAVOR vibe=$CREATE_VIBE draft_root=$CREATE_DRAFT_ROOT. Follow the skill exactly."
    echo "peon-ping: drafting pack \"$CREATE_NAME\" ($CREATE_FLAVOR) ..."
    # B3(a): grant the spawned Claude Code write access to the drafts root and
    # the peon-ping install — under --permission-mode default (most users) an
    # agent with no --add-dir grant here cannot write the draft it's supposed
    # to author, or run pack-render.py, yet used to still exit 0.
    CREATE_ADD_DIRS=()
    [ -n "$CREATE_DRAFT_ROOT" ] && mkdir -p "$CREATE_DRAFT_ROOT" 2>/dev/null
    [ -n "$CREATE_DRAFT_ROOT" ] && [ -d "$CREATE_DRAFT_ROOT" ] && CREATE_ADD_DIRS+=(--add-dir "$CREATE_DRAFT_ROOT")
    [ -n "$PEON_DIR" ] && [ -d "$PEON_DIR" ] && CREATE_ADD_DIRS+=(--add-dir "$PEON_DIR")
    "$CREATE_CLAUDE_BIN" "${CREATE_ADD_DIRS[@]+"${CREATE_ADD_DIRS[@]}"}" -p "$CREATE_PROMPT"
    CREATE_RC=$?
    if [ $CREATE_RC -ne 0 ]; then
      echo "Error: pack drafting failed (exit $CREATE_RC)." >&2
      exit $CREATE_RC
    fi
    if [ ! -f "$CREATE_DRAFT_ROOT/$CREATE_NAME/openpeon.json" ]; then
      echo "Error: drafting finished but no draft was written to $CREATE_DRAFT_ROOT/$CREATE_NAME" >&2
      exit 1
    fi

    # Hand off to the eval code path so creation NEVER ends with an installed
    # pack — the draft always has to clear the eval gate.
    exec "$0" eval "$CREATE_NAME" ;;
  eval)
    EVAL_ARG="${2:-}"
    if [ -z "$EVAL_ARG" ]; then
      echo "Usage: peon eval <name-or-path>" >&2
      exit 1
    fi

    # Shared by cases (1) and (3) below: copy a foreign pack/draft dir into
    # ~/.peon-ping/drafts/<basename>, stamp the copy as a draft, and (R10)
    # synthesize a stub prompts.json when the source has none — otherwise
    # every reroll on a re-drafted installed pack fails mid-job because the
    # peon-ping-remix skill has no prompts.json to read.
    _peon_eval_copy_stamp_draft() {
      EVAL_SRC="$1" EVAL_DEST="$2" python3 -c "
import json, os, shutil, sys

src = os.environ['EVAL_SRC']
dest = os.environ['EVAL_DEST']
if os.path.exists(dest):
    print(f'Error: a draft named \"{os.path.basename(dest)}\" already exists at {dest}', file=sys.stderr)
    sys.exit(1)
os.makedirs(os.path.dirname(dest), exist_ok=True)
shutil.copytree(src, dest)
manifest_path = os.path.join(dest, 'openpeon.json')
m = json.load(open(manifest_path))
m['x_openpeon_draft'] = True
json.dump(m, open(manifest_path, 'w'), indent=2)

prompts_path = os.path.join(dest, 'prompts.json')
if not os.path.exists(prompts_path):
    stub = {}
    for cat in m.get('categories', {}).values():
        for sound in cat.get('sounds', []):
            f = sound.get('file')
            if not f:
                continue
            label = sound.get('label') or f
            voice_id = m.get('x_voice_id')
            if voice_id:
                stub[f] = {'type': 'tts', 'text': label, 'voice_id': voice_id}
            else:
                stub[f] = {'type': 'sfx',
                            'prompt': label + ' — no prompt on file; write a fresh one honoring the caption'}
    json.dump(stub, open(prompts_path, 'w'), indent=2)
"
    }

    DRAFT_DIR=""
    DRAFTS_ROOT="$HOME/.peon-ping/drafts"
    if [ -d "$EVAL_ARG" ] && [ -f "$EVAL_ARG/openpeon.json" ]; then
      EVAL_ARG_REAL="$(cd "$EVAL_ARG" && pwd)"
      mkdir -p "$DRAFTS_ROOT"
      DRAFTS_ROOT_REAL="$(cd "$DRAFTS_ROOT" && pwd)"
      case "$EVAL_ARG_REAL" in
        "$DRAFTS_ROOT_REAL"|"$DRAFTS_ROOT_REAL"/*)
          # (1a) Already inside the drafts root — eval it in place.
          DRAFT_DIR="$EVAL_ARG_REAL" ;;
        *)
          # (1b) B5: a foreign directory with an openpeon.json — e.g.
          # `peon eval ~/.claude/hooks/peon-ping/packs/glados` pointed straight
          # at an INSTALLED pack. Never eval a foreign directory in place (an
          # approve would then shutil.move it OUT of wherever it lives). Copy
          # + stamp into the drafts root instead, exactly like case (3).
          EVAL_FOREIGN_NAME="$(basename "$EVAL_ARG_REAL")"
          DRAFT_DIR="$DRAFTS_ROOT/$EVAL_FOREIGN_NAME"
          _peon_eval_copy_stamp_draft "$EVAL_ARG_REAL" "$DRAFT_DIR" || exit 1
          ;;
      esac
    elif [ -f "$DRAFTS_ROOT/$EVAL_ARG/openpeon.json" ]; then
      # (2) An already-drafted pack, resolved by name.
      DRAFT_DIR="$DRAFTS_ROOT/$EVAL_ARG"
    elif [ -f "$PEON_DIR/packs/$EVAL_ARG/openpeon.json" ]; then
      # (3) An installed pack — re-draft: copy it into ~/.peon-ping/drafts and
      # stamp the COPY as a draft. The installed original is left untouched.
      DRAFT_DIR="$DRAFTS_ROOT/$EVAL_ARG"
      _peon_eval_copy_stamp_draft "$PEON_DIR/packs/$EVAL_ARG" "$DRAFT_DIR" || exit 1
    else
      echo "Error: pack or draft \"$EVAL_ARG\" not found." >&2
      exit 1
    fi

    # Live-lockfile reuse: if an eval server is already running for this draft
    # (PID still alive), print its URL instead of starting a second one.
    EVAL_LOCK="$DRAFT_DIR/.eval-server.json"
    if [ -f "$EVAL_LOCK" ]; then
      _eval_lock_out="$(EVAL_LOCK_PATH="$EVAL_LOCK" python3 -c "
import json, os, re
try:
    lock = json.load(open(os.environ['EVAL_LOCK_PATH']))
except Exception:
    lock = {}
token = str(lock.get('token', ''))
if not re.fullmatch(r'[A-Za-z0-9_-]*', token):
    token = ''  # safe_eval_python only accepts shell-safe VAR=value lines
print('EVAL_LOCK_PID=' + str(lock.get('pid', '')))
print('EVAL_LOCK_PORT=' + str(lock.get('port', '')))
print('EVAL_LOCK_TOKEN=' + token)
")"
      safe_eval_python "$_eval_lock_out" || true
      if [ -n "${EVAL_LOCK_PID:-}" ] && [ -n "${EVAL_LOCK_PORT:-}" ] && kill -0 "$EVAL_LOCK_PID" 2>/dev/null; then
        echo "peon-ping: eval server already running for this draft"
        # B1: the URL must carry the session's token or the UI 403s against its own server.
        echo "http://127.0.0.1:${EVAL_LOCK_PORT}/?t=${EVAL_LOCK_TOKEN:-}"
        exit 0
      fi
    fi

    EVAL_SERVER="$(find_bundled_script "eval-server.py")" || {
      echo "Error: eval-server.py not found. Run 'peon update' or reinstall peon-ping to fix." >&2
      exit 1
    }

    # Export PEON_DIR so the eval server (and the `claude -p` reroll child it
    # spawns headlessly) can resolve scripts/pack-render.py via $PEON_DIR/scripts
    # (see skills/peon-ping-remix/SKILL.md step 5) instead of guessing.
    export PEON_DIR

    EVAL_CMD=(python3 "$EVAL_SERVER" --draft "$DRAFT_DIR")
    [ "${PEON_EVAL_NO_OPEN:-0}" = "1" ] && EVAL_CMD+=(--no-open)
    # R12: PEON_CLAUDE_BIN was honored by `peon create` but silently ignored
    # by `peon eval` — a user who set it to point at a non-default claude
    # binary got the reroll worker spawning the wrong one.
    [ -n "${PEON_CLAUDE_BIN:-}" ] && EVAL_CMD+=(--claude-bin "$PEON_CLAUDE_BIN")

    if [ "${PEON_EVAL_DRY_RUN:-0}" = "1" ]; then
      printf '%s\n' "${EVAL_CMD[*]}"
      exit 0
    fi

    exec "${EVAL_CMD[@]}" ;;
  update)
    echo "Updating peon-ping..."
    # Migrate config keys (active_pack → default_pack, agentskill → session_override)
    python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
changed = False
migrations = []
if 'active_pack' in cfg and 'default_pack' not in cfg:
    cfg['default_pack'] = cfg.pop('active_pack')
    changed = True
    migrations.append('active_pack -> default_pack')
elif 'active_pack' in cfg:
    cfg.pop('active_pack')
    changed = True
    migrations.append('active_pack removed')
if cfg.get('pack_rotation_mode') == 'agentskill':
    cfg['pack_rotation_mode'] = 'session_override'
    changed = True
    migrations.append('agentskill -> session_override')
if 'debug' not in cfg:
    cfg['debug'] = False
    changed = True
    migrations.append('debug')
if 'debug_retention_days' not in cfg:
    cfg['debug_retention_days'] = 7
    changed = True
    migrations.append('debug_retention_days')
if 'exclude_dirs' not in cfg:
    cfg['exclude_dirs'] = []
    changed = True
    migrations.append('exclude_dirs')
if 'ide_rules' not in cfg:
    cfg['ide_rules'] = []
    changed = True
    migrations.append('ide_rules')
if 'pack_rotation_active_window_seconds' not in cfg:
    cfg['pack_rotation_active_window_seconds'] = 0
    changed = True
    migrations.append('pack_rotation_active_window_seconds')
if 'notification_all_screens' not in cfg:
    _theme = cfg.get('overlay_theme', '')
    # Default overlay always showed on all screens; themed overlays (glass/jarvis/sakura) only showed on the focused screen
    cfg['notification_all_screens'] = _theme not in ('glass', 'jarvis', 'sakura')
    changed = True
    migrations.append('notification_all_screens')
if 'notification_title_marker' not in cfg:
    cfg['notification_title_marker'] = '●'
    changed = True
    migrations.append('notification_title_marker')
if 'suppress_idle_prompt_repeats' not in cfg:
    cfg['suppress_idle_prompt_repeats'] = True
    changed = True
    migrations.append('suppress_idle_prompt_repeats')
if 'idle_prompt_suppress_window_seconds' not in cfg:
    cfg['idle_prompt_suppress_window_seconds'] = 3600
    changed = True
    migrations.append('idle_prompt_suppress_window_seconds')
if 'notification_title_ide' not in cfg:
    cfg['notification_title_ide'] = False
    changed = True
    migrations.append('notification_title_ide')
if 'focus_detect' not in cfg:
    cfg['focus_detect'] = False
    changed = True
    migrations.append('focus_detect')
if 'focus_detect_mode' not in cfg:
    cfg['focus_detect_mode'] = 'all'
    changed = True
    migrations.append('focus_detect_mode')
if changed:
    json.dump(cfg, open(config_path, 'w'), indent=2)
    print('peon-ping: config keys updated (' + ', '.join(migrations) + ')')
" 2>/dev/null || true
    INSTALL_SCRIPT="$PEON_DIR/install.sh"
    if [ -f "$INSTALL_SCRIPT" ]; then
      bash "$INSTALL_SCRIPT"
    else
      curl -fsSL https://raw.githubusercontent.com/PeonPing/peon-ping/main/install.sh | bash
    fi
    exit $? ;;
  setup)
    echo ""
    echo "  ╔══════════════════════════════════════╗"
    echo "  ║       peon-ping  setup wizard        ║"
    echo "  ╚══════════════════════════════════════╝"
    echo ""
    python3 -c "
import json, sys, os

config_path = os.environ.get('PEON_ENV_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

def ask(prompt, options, current):
    for i, (key, label) in enumerate(options):
        marker = ' \u2190' if key == current else ''
        print(f'    {i+1}) {label}{marker}')
    while True:
        try:
            choice = input(f'  > {prompt} [{current}]: ').strip()
        except (EOFError, KeyboardInterrupt):
            print(); sys.exit(0)
        if not choice:
            return current
        try:
            idx = int(choice) - 1
            if 0 <= idx < len(options):
                return options[idx][0]
        except ValueError:
            for key, label in options:
                if choice.lower() in (key, label.lower()):
                    return key
        print('    Invalid choice, try again.')

def ask_bool(prompt, current):
    label = 'on' if current else 'off'
    while True:
        try:
            choice = input(f'  > {prompt} [on/off] ({label}): ').strip().lower()
        except (EOFError, KeyboardInterrupt):
            print(); sys.exit(0)
        if not choice:
            return current
        if choice in ('on', 'true', 'yes', 'y', '1'):
            return True
        if choice in ('off', 'false', 'no', 'n', '0'):
            return False
        print('    on or off?')

def ask_number(prompt, current, min_val=0, max_val=100):
    while True:
        try:
            choice = input(f'  > {prompt} ({current}): ').strip()
        except (EOFError, KeyboardInterrupt):
            print(); sys.exit(0)
        if not choice:
            return current
        try:
            val = float(choice)
            if min_val <= val <= max_val:
                return val if val != int(val) else int(val)
            print(f'    Must be between {min_val} and {max_val}.')
        except ValueError:
            print('    Enter a number.')

print('  \u2500\u2500 Volume \u2500\u2500')
cfg['volume'] = ask_number('Volume (0.0 - 1.0)', cfg.get('volume', 0.5), 0, 1)
print()

print('  \u2500\u2500 Sound categories \u2500\u2500')
cats = cfg.get('categories', {})
cat_list = [
    ('session.start', 'Session start'),
    ('task.acknowledge', 'Task acknowledge'),
    ('task.complete', 'Task complete'),
    ('task.error', 'Task error'),
    ('input.required', 'Input required (permissions, questions)'),
    ('resource.limit', 'Resource limit (context compaction)'),
    ('user.spam', 'User spam (rapid prompts)'),
]
defaults_off = {'task.acknowledge'}
for key, label in cat_list:
    default = False if key in defaults_off else True
    current = cats.get(key, default)
    cats[key] = ask_bool(f'  {label}', current)
cfg['categories'] = cats
print()

print('  \u2500\u2500 Notifications \u2500\u2500')
cfg['desktop_notifications'] = ask_bool('Desktop notifications', cfg.get('desktop_notifications', True))

if cfg['desktop_notifications']:
    themes = [
        ('neon', 'Neon (cyberpunk)'),
        ('glass', 'Glass (translucent)'),
        ('sakura', 'Sakura (cherry blossom)'),
        ('jarvis', 'Jarvis (iron man)'),
    ]
    print()
    print('  Overlay theme:')
    cfg['overlay_theme'] = ask('Theme', themes, cfg.get('overlay_theme', 'neon'))

    positions = [
        ('top-center', 'Top center'),
        ('top-right', 'Top right'),
        ('top-left', 'Top left'),
        ('bottom-center', 'Bottom center'),
        ('bottom-right', 'Bottom right'),
        ('bottom-left', 'Bottom left'),
    ]
    print()
    print('  Notification position:')
    cfg['notification_position'] = ask('Position', positions, cfg.get('notification_position', 'top-center'))

    print()
    dismiss_opts = [
        (0, 'Persistent (click to dismiss)'),
        (3, '3 seconds'),
        (4, '4 seconds'),
        (5, '5 seconds'),
        (8, '8 seconds'),
    ]
    print('  Auto-dismiss:')
    cfg['notification_dismiss_seconds'] = ask('Dismiss time', dismiss_opts, cfg.get('notification_dismiss_seconds', 4))

print()
json.dump(cfg, open(config_path, 'w'), indent=2)
print('  \u2713 Configuration saved!')
print()
print('  \u2500\u2500 Summary \u2500\u2500')
print(f'    Volume:        {cfg[\"volume\"]}')
dn = 'on' if cfg.get('desktop_notifications', True) else 'off'
print(f'    Notifications: {dn}')
if cfg.get('desktop_notifications', True):
    print(f'    Theme:         {cfg.get(\"overlay_theme\", \"neon\")}')
    print(f'    Position:      {cfg.get(\"notification_position\", \"top-center\")}')
    d = cfg.get('notification_dismiss_seconds', 4)
    print(f'    Dismiss:       {\"persistent\" if d == 0 else str(d) + \"s\"}')
cats_on = [k for k, v in cfg.get('categories', {}).items() if v]
print(f'    Categories:    {\", \".join(cats_on)}')
print()
"
    sync_adapter_configs; exit 0 ;;
  help|--help|-h)
    cat <<'HELPEOF'
Usage: peon <command>

Commands:
  pause                Mute sounds
  resume               Unmute sounds
  mute                 Alias for 'pause'
  unmute               Alias for 'resume'
  toggle               Toggle mute on/off
  status               Check if paused or active
  volume [0.0-1.0]     Get or set volume level
  rotation [mode]      Get or set pack rotation mode (random|round-robin|shuffle|session_override)
  notifications on        Enable desktop notification popups (sounds continue playing)
  notifications off       Disable desktop notification popups (sounds continue playing)
  notifications overlay   Use large overlay banners (default)
  notifications standard  Use standard system notifications
  notifications position [pos]  Get or set overlay position
                       Positions: top-center (default), top-right, top-left,
                       bottom-right, bottom-left, bottom-center
  notifications dismiss [N]  Get or set auto-dismiss time in seconds (0 = persistent)
  notifications label [text|reset]  Get, set, or reset notification label override
  notifications template [key] [fmt]  Get/set message templates (keys: stop, permission, error, idle, question)
  notifications test      Send a test notification
  popups on|off         Alias for 'notifications' - toggle desktop notification popups
  preview [category]   Play all sounds from a category (default: session.start)
  preview --list       List all categories and sound counts in the active pack
                       Categories: session.start, task.acknowledge, task.complete,
                       task.error, input.required, resource.limit, user.spam
  create               Draft a new sound pack from a vibe (prompts for name/flavor/vibe;
                       renders via your Claude Code, then hands off to eval)
  create --name <n> --flavor sfx|voice --vibe "<text>"  Non-interactive create
  eval <name-or-path>  Listen to and approve a draft pack (rerolls via your Claude Code)
  debug on             Enable debug logging
  debug off            Disable debug logging
  debug status         Show debug state, log directory, file count, total size
  logs                 Show last 50 lines of today's log
  logs --last N        Show last N lines across all log files
  logs --session ID    Filter today's log by session ID
  logs --session ID --all  Search across all log files for session ID
  logs --clear         Delete all log files (with confirmation)
  setup                Interactive setup wizard
  update               Update peon-ping and refresh all sound packs
  help                 Show this help

Pack management:
  packs list              List installed sound packs
  packs list --registry   List all available packs from registry
  packs list --registry --lang=<codes> Filter registry list by language
  packs install <p1,p2>   Download and install new packs
  packs install --all     Download all packs from registry
  packs install --all --lang=<codes> Download packs matching language(s)
  packs install-local <path> Install a pack from a local directory
  packs use <name>        Switch to a specific pack
  packs use --install <n> Switch to pack, installing from registry if needed
  packs next              Cycle to the next pack
  packs remove <p1,p2>    Remove specific packs
  packs remove --all      Remove all packs except the active one
  packs bind <name>       Bind a pack to the current directory
  packs bind --pattern <g> Bind a pack to a path glob
  packs unbind            Remove the current directory binding
  packs unbind --pattern <g> Remove a specific path binding
  packs bindings          List all path-based pack bindings
  packs ide-bind <ide> <pack> [--install]  Bind a pack to an IDE id
  packs ide-unbind <ide>  Remove an IDE binding
  packs ide-bindings      List all IDE-based pack bindings
  packs exclude add <g>   Silence sounds & notifications when cwd matches
  packs exclude remove <g> Stop silencing the given path
  packs exclude list      List silenced paths
  packs rotation list     Show current rotation list and mode
  packs rotation add <p>  Add pack(s) to rotation (comma-separated)
  packs rotation add --install <p>  Add to rotation, installing from registry if needed
  packs rotation remove <p> Remove pack(s) from rotation
  packs rotation clear    Clear all packs from rotation

Sound management (per-sound toggles within a pack):
  sounds list [pack]                      List sounds in a pack, marking disabled ones
  sounds disable <cat> <file> [--pack=<p>] Disable a specific sound within a category
  sounds enable <cat> <file> [--pack=<p>]  Re-enable a previously disabled sound

Mobile notifications:
  mobile ntfy <topic>      Set up ntfy.sh push notifications
  mobile pushover          Set up Pushover push notifications
  mobile telegram          Set up Telegram bot notifications
  mobile on                Re-enable mobile notifications (after off)
  mobile off               Disable mobile notifications
  mobile status            Show mobile config
  mobile test              Send a test notification

Trainer (exercise reminders):
  trainer on           Enable trainer mode
  trainer off          Disable trainer mode
  trainer status       Show today's progress
  trainer log <n> <ex> Log completed reps (e.g. log 25 pushups)
  trainer goal <n>     Set daily goal for all exercises
  trainer goal <ex> <n> Set daily goal for one exercise
  trainer help         Show trainer help

Debug logging:
  debug on               Enable debug logging
  debug off              Disable debug logging
  debug status           Show debug logging state

Log management:
  logs                   Show last 50 lines of the most recent log
  logs --last N          Show last N lines of the most recent log
  logs --session <id>    Filter log entries by session ID
  logs --session <id> --all  Search across all log files
  logs --prune           Delete log files older than debug_retention_days
  logs --clear           Delete all log files

Relay (SSH/devcontainer/Codespaces):
  ssh-audio [mode]        SSH routing mode: relay (default), auto, or local
  relay [--port=N]        Start audio relay on your local machine
  relay --bind=<addr>     Bind relay to a specific address (default: 127.0.0.1)
  relay --daemon          Start relay in background
  relay --stop            Stop background relay
  relay --status          Check if relay is running
HELPEOF
    exit 0 ;;
  trainer)
    shift
    case "${1:-help}" in
      on)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
trainer = cfg.get('trainer', {})
trainer['enabled'] = True
if 'exercises' not in trainer:
    trainer['exercises'] = {'pushups': 300, 'squats': 300}
if 'reminder_interval_minutes' not in trainer:
    trainer['reminder_interval_minutes'] = 20
if 'reminder_min_gap_minutes' not in trainer:
    trainer['reminder_min_gap_minutes'] = 5
cfg['trainer'] = trainer
json.dump(cfg, open(config_path, 'w'), indent=2)
"
        echo "peon-ping: trainer enabled"
        exit 0 ;;
      off)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
trainer = cfg.get('trainer', {})
trainer['enabled'] = False
cfg['trainer'] = trainer
json.dump(cfg, open(config_path, 'w'), indent=2)
"
        echo "peon-ping: trainer disabled"
        exit 0 ;;
      status)
        python3 -c "
import json, datetime, sys, os, time, tempfile

config_path = os.environ.get('PEON_ENV_CONFIG', '')
state_path = os.environ.get('PEON_ENV_STATE', '')

${_PEON_STATE_PY_HELPERS}

WEEKDAY_ABBREV = {
    'monday': 'mon', 'tuesday': 'tue', 'wednesday': 'wed',
    'thursday': 'thu', 'friday': 'fri', 'saturday': 'sat', 'sunday': 'sun'
}

def resolve_goal(exercise, exercises, schedule, day_abbrev):
    \"\"\"Resolve exercise goal: check schedule first, then uniform goal.\"\"\"
    # Check schedule for this day
    if day_abbrev in schedule and exercise in schedule[day_abbrev]:
        return schedule[day_abbrev][exercise]
    # Fall back to uniform daily goal
    return exercises.get(exercise, 0)

def get_all_exercises(exercises, schedule):
    \"\"\"Get union of all exercises from both exercises and schedule.\"\"\"
    all_ex = set(exercises.keys())
    for day_goals in schedule.values():
        all_ex.update(day_goals.keys())
    return sorted(all_ex)

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

trainer_cfg = cfg.get('trainer', {})
if not trainer_cfg.get('enabled', False):
    print('peon-ping: trainer not enabled')
    print('Run \"peon trainer on\" to enable.')
    sys.exit(0)

exercises = trainer_cfg.get('exercises', {'pushups': 300, 'squats': 300})
schedule = trainer_cfg.get('schedule', {})
all_exercises = get_all_exercises(exercises, schedule)

state = _read_state(state_path)

trainer_state = state.get('trainer', {})
today = datetime.date.today()
today_iso = today.isoformat()
weekday_full = today.strftime('%A').lower()
weekday_cap = today.strftime('%A')
day_abbrev = WEEKDAY_ABBREV[weekday_full]

# Auto-reset if date changed
if trainer_state.get('date', '') != today_iso:
    trainer_state = {'date': today_iso, 'reps': {k: 0 for k in all_exercises}, 'last_reminder_ts': 0}
    state['trainer'] = trainer_state
    _write_state(state, state_path, indent=2)

reps = trainer_state.get('reps', {})

print(f'peon-ping: trainer status ({today_iso}, {weekday_cap})')
print('')

bar_width = 16
for ex in all_exercises:
    goal = resolve_goal(ex, exercises, schedule, day_abbrev)
    done = reps.get(ex, 0)
    if goal == 0:
        # Rest day for this exercise
        if done > 0:
            print(f'{ex}:  [REST DAY] ({done} logged)')
        else:
            print(f'{ex}:  [REST DAY]')
    else:
        pct = min(done / goal, 1.0)
        filled = int(pct * bar_width)
        empty = bar_width - filled
        bar = '\u2588' * filled + '\u2591' * empty
        pct_str = str(int(pct * 100))
        print(f'{ex}:  {bar}  {done}/{goal}  ({pct_str}%)')
"
        exit 0 ;;
      log)
        shift
        COUNT="${1:-}"
        EXERCISE="${2:-}"
        if [ -z "$COUNT" ] || [ -z "$EXERCISE" ]; then
          echo "Usage: peon trainer log <count> <exercise>" >&2
          echo "Example: peon trainer log 25 pushups" >&2
          exit 1
        fi
        # Validate numeric
        case "$COUNT" in
          ''|*[!0-9]*) echo "peon-ping: count must be a number" >&2; exit 1 ;;
        esac
        COUNT="$COUNT" EXERCISE="$EXERCISE" python3 -c "
import json, datetime, sys, os, time, tempfile

config_path = os.environ.get('PEON_ENV_CONFIG', '')
state_path = os.environ.get('PEON_ENV_STATE', '')
count = int(os.environ.get('COUNT', '0'))
exercise = os.environ.get('EXERCISE', '')

${_PEON_STATE_PY_HELPERS}

WEEKDAY_ABBREV = {
    'monday': 'mon', 'tuesday': 'tue', 'wednesday': 'wed',
    'thursday': 'thu', 'friday': 'fri', 'saturday': 'sat', 'sunday': 'sun'
}

def resolve_goal(ex, exercises, schedule, day_abbrev):
    \"\"\"Resolve exercise goal: check schedule first, then uniform goal.\"\"\"
    if day_abbrev in schedule and ex in schedule[day_abbrev]:
        return schedule[day_abbrev][ex]
    return exercises.get(ex, 0)

def get_all_exercises(exercises, schedule):
    \"\"\"Get union of all exercises from both exercises and schedule.\"\"\"
    all_ex = set(exercises.keys())
    for day_goals in schedule.values():
        all_ex.update(day_goals.keys())
    return sorted(all_ex)

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

trainer_cfg = cfg.get('trainer', {})
exercises = trainer_cfg.get('exercises', {'pushups': 300, 'squats': 300})
schedule = trainer_cfg.get('schedule', {})
all_exercises = get_all_exercises(exercises, schedule)

if exercise not in all_exercises:
    print('peon-ping: unknown exercise \"' + exercise + '\"', file=sys.stderr)
    if all_exercises:
        print('Known exercises: ' + ', '.join(all_exercises), file=sys.stderr)
    print('Add it first: peon trainer goal ' + exercise + ' <daily-goal>', file=sys.stderr)
    sys.exit(1)

today = datetime.date.today()
today_iso = today.isoformat()
weekday_full = today.strftime('%A').lower()
day_abbrev = WEEKDAY_ABBREV[weekday_full]
goal = resolve_goal(exercise, exercises, schedule, day_abbrev)

state = _read_state(state_path)

trainer_state = state.get('trainer', {})

# Auto-reset if date changed
if trainer_state.get('date', '') != today_iso:
    trainer_state = {'date': today_iso, 'reps': {k: 0 for k in all_exercises}, 'last_reminder_ts': 0}

reps = trainer_state.get('reps', {})
reps[exercise] = reps.get(exercise, 0) + count
trainer_state['reps'] = reps
trainer_state['date'] = today_iso
state['trainer'] = trainer_state
_write_state(state, state_path, indent=2)

done = reps[exercise]

if goal == 0:
    # Rest day - allow logging but show info message
    print(f'peon-ping: logged {count} {exercise} ({done} total)')
    print(f'  (Today is a rest day for {exercise})')
else:
    pct = min(done / goal, 1.0)
    bar_width = 16
    filled = int(pct * bar_width)
    empty = bar_width - filled
    bar = '\u2588' * filled + '\u2591' * empty
    print(f'peon-ping: logged {count} {exercise} ({done}/{goal})')
    print(f'  {bar}  {int(pct*100)}%')
"
        exit $? ;;
      goal)
        shift
        ARG1="${1:-}"
        ARG2="${2:-}"
        ARG3="${3:-}"
        if [ -z "$ARG1" ]; then
          echo "Usage: peon trainer goal <number>                  Set all exercises (every day)" >&2
          echo "       peon trainer goal <exercise> <number>       Set uniform daily goal" >&2
          echo "       peon trainer goal <exercise> <weekday> <n>  Set goal for specific day" >&2
          echo "       peon trainer goal <weekday> <number>        Set all exercises for that day" >&2
          exit 1
        fi
        ARG1="$ARG1" ARG2="$ARG2" ARG3="$ARG3" python3 -c "
import json, sys, os

config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
arg1 = os.environ.get('ARG1', '')
arg2 = os.environ.get('ARG2', '')
arg3 = os.environ.get('ARG3', '')

# Short weekday abbreviations
WEEKDAYS = {'mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'}
WEEKDAY_FULL = {
    'monday': 'mon', 'tuesday': 'tue', 'wednesday': 'wed',
    'thursday': 'thu', 'friday': 'fri', 'saturday': 'sat', 'sunday': 'sun'
}

def normalize_weekday(s):
    \"\"\"Convert weekday input to short form (mon, tue, etc.).\"\"\"
    s = s.lower()
    if s in WEEKDAYS:
        return s
    if s in WEEKDAY_FULL:
        return WEEKDAY_FULL[s]
    return None

def is_weekday(s):
    return normalize_weekday(s) is not None

def is_number(s):
    try:
        int(s)
        return True
    except ValueError:
        return False

def get_all_exercises(exercises, schedule):
    \"\"\"Get union of all exercises from both exercises and schedule.\"\"\"
    all_ex = set(exercises.keys())
    for day_goals in schedule.values():
        all_ex.update(day_goals.keys())
    return sorted(all_ex)

def remove_from_schedule(schedule, exercise):
    \"\"\"Remove an exercise from all days in schedule.\"\"\"
    for day in schedule:
        if exercise in schedule[day]:
            del schedule[day][exercise]
    # Clean up empty days
    empty_days = [d for d, goals in schedule.items() if not goals]
    for d in empty_days:
        del schedule[d]

try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}

trainer = cfg.get('trainer', {})
exercises = trainer.get('exercises', {'pushups': 300, 'squats': 300})
schedule = trainer.get('schedule', {})

# Determine which form was used based on arguments
if arg3:
    # goal <exercise> <weekday> <n>
    exercise = arg1
    day_abbrev = normalize_weekday(arg2)
    if day_abbrev is None:
        print(f'peon-ping: unknown weekday \"{arg2}\"', file=sys.stderr)
        print('Valid weekdays: mon, tue, wed, thu, fri, sat, sun', file=sys.stderr)
        sys.exit(1)
    try:
        num = int(arg3)
    except ValueError:
        print('peon-ping: goal must be a number', file=sys.stderr)
        sys.exit(1)

    # Add to schedule
    if day_abbrev not in schedule:
        schedule[day_abbrev] = {}
    schedule[day_abbrev][exercise] = num

    # Remove from uniform exercises (mutual exclusion)
    if exercise in exercises:
        del exercises[exercise]
        print(f'peon-ping: {exercise} {day_abbrev} goal set to {num} (removed uniform goal)')
    else:
        print(f'peon-ping: {exercise} {day_abbrev} goal set to {num}')

elif arg2:
    if is_weekday(arg1) and is_number(arg2):
        # goal <weekday> <n> — set all current exercises for that weekday
        day_abbrev = normalize_weekday(arg1)
        num = int(arg2)
        all_ex = get_all_exercises(exercises, schedule)
        if not all_ex:
            print('peon-ping: no exercises configured', file=sys.stderr)
            sys.exit(1)
        if day_abbrev not in schedule:
            schedule[day_abbrev] = {}
        for ex in all_ex:
            schedule[day_abbrev][ex] = num
            # Remove from uniform exercises
            if ex in exercises:
                del exercises[ex]
        print(f'peon-ping: all exercises on {day_abbrev} set to {num}')
    elif is_number(arg2):
        # goal <exercise> <n> — set uniform daily goal
        exercise = arg1
        num = int(arg2)
        is_new = exercise not in get_all_exercises(exercises, schedule)

        # Set uniform goal
        exercises[exercise] = num

        # Remove from schedule (mutual exclusion)
        had_schedule = any(exercise in schedule.get(d, {}) for d in schedule)
        remove_from_schedule(schedule, exercise)

        if is_new:
            print(f'peon-ping: new exercise added — {exercise} goal set to {num}')
        elif had_schedule:
            print(f'peon-ping: {exercise} goal set to {num} (cleared schedule)')
        else:
            print(f'peon-ping: {exercise} goal set to {num}')
    else:
        print('peon-ping: goal must be a number', file=sys.stderr)
        sys.exit(1)

else:
    # goal <n> — reset all exercises to uniform, clear schedule
    try:
        num = int(arg1)
    except ValueError:
        print('peon-ping: goal must be a number', file=sys.stderr)
        sys.exit(1)
    all_ex = get_all_exercises(exercises, schedule)
    if not all_ex:
        all_ex = ['pushups', 'squats']  # Default if nothing configured
    exercises = {ex: num for ex in all_ex}
    schedule = {}  # Clear all schedules
    print(f'peon-ping: all exercise goals set to {num} (cleared schedule)')

trainer['exercises'] = exercises
trainer['schedule'] = schedule
cfg['trainer'] = trainer
json.dump(cfg, open(config_path, 'w'), indent=2)
"
        exit $? ;;
      help|*)
        cat <<'TRAINER_HELP'
Usage: peon trainer <command>

Commands:
  on                   Enable trainer mode
  off                  Disable trainer mode
  status               Show today's progress
  log <count> <exercise>  Log completed reps (e.g. log 25 pushups)
  goal <number>        Set daily goal for all exercises (uniform)
  goal <exercise> <n>  Set uniform daily goal for one exercise
  goal <exercise> <day> <n>  Set goal for specific day of week
  goal <day> <n>       Set all exercises for a specific day
  help                 Show this help

Schedule vs Uniform Goals:
  Exercises can have either a uniform daily goal OR a per-day schedule.
  Setting a uniform goal removes any schedule for that exercise.
  Setting a day-specific goal removes any uniform goal.

  Days: mon, tue, wed, thu, fri, sat, sun

  Examples:
    peon trainer goal pushups 300         # 300 pushups every day
    peon trainer goal pushups mon 400     # Override: 400 on Monday
    peon trainer goal squats sun 0        # Rest day for squats on Sunday
    peon trainer goal fri 150             # Light day for all exercises

  On rest days (goal=0), reminders are skipped and status shows "[REST DAY]".

Exercises: pushups, squats (add more with goal <name> <n>)
TRAINER_HELP
        exit 0 ;;
    esac ;;
  debug)
    shift
    case "${1:-}" in
      "")
        echo "Usage: peon debug <on|off|status>"; exit 0 ;;
      on)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['debug'] = True
if 'debug_retention_days' not in cfg:
    cfg['debug_retention_days'] = 7
json.dump(cfg, open(config_path, 'w'), indent=2)
"
        mkdir -p "$LOG_DIR"
        echo "peon-ping: debug logging enabled"
        echo "peon-ping: logs directory: $LOG_DIR"
        exit 0 ;;
      off)
        python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
cfg['debug'] = False
json.dump(cfg, open(config_path, 'w'), indent=2)
"
        echo "peon-ping: debug logging disabled"
        exit 0 ;;
      status)
        python3 -c "
import json, os, glob
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
enabled = cfg.get('debug', False)
retention = cfg.get('debug_retention_days', 7)
print('peon-ping: debug logging ' + ('on' if enabled else 'off'))
print('peon-ping: log retention: ' + str(retention) + ' days')
"
        echo "peon-ping: logs directory: $LOG_DIR"
        if [ -d "$LOG_DIR" ]; then
          _count=$(find "$LOG_DIR" -name "peon-ping-*.log" 2>/dev/null | wc -l | tr -d ' ')
          echo "peon-ping: log files: $_count"
        fi
        exit 0 ;;
      *)
        echo "Usage: peon debug <on|off|status>" >&2; exit 1 ;;
    esac ;;
  logs)
    shift
    case "${1:---last}" in
      --prune)
        _retention=$(python3 -c "
import json, os
config_path = os.environ.get('PEON_ENV_GLOBAL_CONFIG', '')
try:
    cfg = json.load(open(config_path))
except Exception:
    cfg = {}
print(cfg.get('debug_retention_days', 7))
" 2>/dev/null)
        _retention="${_retention:-7}"
        if [ ! -d "$LOG_DIR" ]; then
          echo "peon-ping: no logs directory found"
          exit 0
        fi
        # Count files before pruning
        _before=$(find "$LOG_DIR" -name "peon-ping-*.log" 2>/dev/null | wc -l | tr -d ' ')
        _prune_old_logs "$_retention"
        _after=$(find "$LOG_DIR" -name "peon-ping-*.log" 2>/dev/null | wc -l | tr -d ' ')
        _removed=$(( _before - _after ))
        if [ "$_removed" -gt 0 ]; then
          echo "peon-ping: pruned $_removed log file(s) older than ${_retention} days"
        else
          echo "peon-ping: no log files older than ${_retention} days"
        fi
        exit 0 ;;
      --clear)
        if [ -d "$LOG_DIR" ]; then
          _count=$(find "$LOG_DIR" -name "peon-ping-*.log" 2>/dev/null | wc -l | tr -d ' ')
          if [ "$_count" -gt 0 ]; then
            rm -f "$LOG_DIR"/peon-ping-*.log
            echo "peon-ping: cleared $_count log file(s)"
          else
            echo "peon-ping: no log files to clear"
          fi
        else
          echo "peon-ping: no logs directory found"
        fi
        exit 0 ;;
      --last)
        _n="${2:-50}"
        if [ -d "$LOG_DIR" ]; then
          _files=$(ls -1 "$LOG_DIR"/peon-ping-*.log 2>/dev/null | sort)
          if [ -n "$_files" ]; then
            cat $_files | tail -n "$_n"
          else
            echo "peon-ping: no log files found"
          fi
        else
          echo "peon-ping: no logs directory found"
        fi
        exit 0 ;;
      --session)
        _sid="${2:-}"
        if [ -z "$_sid" ]; then
          echo "Usage: peon logs --session <id> [--all]" >&2; exit 1
        fi
        _all_flag="${3:-}"
        if [ "$_all_flag" = "--all" ]; then
          # Search across all log files in chronological order
          if [ ! -d "$LOG_DIR" ] || [ -z "$(ls "$LOG_DIR"/peon-ping-*.log 2>/dev/null)" ]; then
            echo "peon-ping: no log files found"
            exit 0
          fi
          _matches=$(ls -1 "$LOG_DIR"/peon-ping-*.log 2>/dev/null | sort | xargs grep -F "session=$_sid" 2>/dev/null)
          if [ -z "$_matches" ]; then
            echo "peon-ping: no entries for session=$_sid across all log files"
          else
            echo "$_matches" | sed 's/^[^:]*://'
          fi
          exit 0
        fi
        # Default: search today's log only
        _today=$(date +%Y-%m-%d)
        _logfile="$LOG_DIR/peon-ping-${_today}.log"
        if [ ! -f "$_logfile" ]; then
          echo "peon-ping: no log file for today ($_today)"
          exit 0
        fi
        grep -F "session=$_sid" "$_logfile" || echo "peon-ping: no entries for session=$_sid"
        exit 0 ;;
      *)
        echo "Usage: peon logs [--last N | --session <id> [--all] | --prune | --clear]" >&2; exit 1 ;;
    esac ;;
  --*)
    echo "Unknown option: $1" >&2
    echo "Run 'peon help' for usage." >&2; exit 1 ;;
  ?*)
    echo "Unknown command: $1" >&2
    echo "Run 'peon help' for usage." >&2; exit 1 ;;
esac

# Skip non-interactive Claude sessions (claude -p).
# CLAUDE_CODE_ENTRYPOINT is undocumented; if unset or unrecognised, do nothing.
if [ "${PEON_ALLOW_HEADLESS:-0}" != "1" ] && [ "${CLAUDE_CODE_ENTRYPOINT:-}" = "sdk-cli" ]; then
  exit 0
fi

# If no CLI arg was given and stdin is a terminal (not a pipe from Claude Code),
# the user likely ran `peon` bare — show help instead of blocking on cat.
if [ -t 0 ]; then
  echo "Usage: peon <command>"
  echo ""
  echo "Run 'peon help' for full command list."
  exit 0
fi

# Bounded stdin read — on Windows git-bash, Claude Code's hook stdin pipe
# sometimes never closes, causing plain `cat` to hang until the outer hook
# timeout fires (surfacing as "SessionStart:* hook error" in the UI). Cap
# the read at 2s; empty INPUT is handled gracefully by the Python block
# below (json.load fails → PEON_EXIT=true → clean exit with rc 0).
if [ "$_PEON_FAST_READ" = true ]; then
  INPUT=$_PEON_FAST_INPUT
elif command -v timeout >/dev/null 2>&1; then
  INPUT=$(timeout 2 cat 2>/dev/null) || INPUT=""
elif command -v gtimeout >/dev/null 2>&1; then
  INPUT=$(gtimeout 2 cat 2>/dev/null) || INPUT=""
else
  INPUT=$(cat)
fi

# Debug log (uncomment to troubleshoot)
# echo "$(date): peon hook — $INPUT" >> /tmp/peon-ping-debug.log

PAUSED=false
[ -f "$PEON_DIR/.paused" ] && PAUSED=true

# Walk the process tree to find the terminal TTY — stable across /clear (the process tree doesn't
# change when session_id resets) and unique per terminal tab (each tab has its own PTY).
# Using raw $PPID was unreliable because hooks run from worker subprocesses whose PIDs change per event.
# (_peon_walk_tty is defined next to _resolve_session_tty.)
_PEON_HOOK_TTY=$(_peon_walk_tty)
export PEON_ENV_PAUSED="$PAUSED"
export PEON_ENV_HOOK_TTY="$_PEON_HOOK_TTY"

# --- Single Python call: config, event parsing, agent detection, category routing, sound picking ---
# Consolidates 5 separate python3 invocations into one for ~120-200ms faster hook response.
# Outputs shell variables consumed by the bash play/notify/title logic below.
#
# Body is written to a tempfile and invoked by path. Passing this block via
# `python3 -c` overflows the Windows CreateProcess argv limit (~32 KB) on
# msys2/git-bash, causing silent E2BIG and a hook that exits 0 with no logs.
# See https://github.com/PeonPing/peon-ping/issues/488
_PEON_PY_TMP=$(mktemp 2>/dev/null || echo "${TMPDIR:-/tmp}/peon-py-$$.py")
trap 'rm -f "$_PEON_PY_TMP"' EXIT
cat > "$_PEON_PY_TMP" <<PEON_LOCAL_PY_EOF
import sys, json, os, re, random, time, shlex, tempfile, fnmatch
q = shlex.quote
_peon_start = time.monotonic()

config_path = os.environ.get('PEON_ENV_CONFIG', '')
state_file = os.environ.get('PEON_ENV_STATE', '')
peon_dir = os.environ.get('PEON_ENV_PEON_DIR', '')
paused = os.environ.get('PEON_ENV_PAUSED', '') == 'true'
hook_tty = os.environ.get('PEON_ENV_HOOK_TTY', '')
agent_modes = {'delegate', 'dangerouslySkipPermissions'}
state_dirty = False

# --- Atomic state I/O helpers (shared definition from _PEON_STATE_PY_HELPERS) ---
${_PEON_STATE_PY_HELPERS}

# --- Load config ---
_config_error = None
try:
    cfg = json.load(open(config_path))
except Exception as _ce:
    cfg = {}
    _config_error = str(_ce)

if str(cfg.get('enabled', True)).lower() == 'false':
    print('PEON_EXIT=true')
    sys.exit(0)

# --- Structured debug logging (ADR-002) ---
_inv = os.urandom(2).hex()
_log_enabled = cfg.get('debug', False) or os.environ.get('PEON_DEBUG') == '1'
_log_fh = None

if _log_enabled:
    import datetime as _dt
    _log_dir = os.path.join(peon_dir, 'logs')
    try:
        os.makedirs(_log_dir, exist_ok=True)
        _log_date = _dt.date.today().isoformat()
        _log_path = os.path.join(_log_dir, 'peon-ping-' + _log_date + '.log')
        _log_is_new = not os.path.exists(_log_path)
        _log_fh = open(_log_path, 'a')
    except Exception:
        _log_enabled = False
        _log_fh = None

    def _log_quote(v):
        s = str(v)
        if ' ' in s or '\"' in s or '=' in s or '\n' in s or '\r' in s or not s:
            s = s.replace('\\\\', '\\\\\\\\').replace('\"', '\\\\\"')
            # Escape newlines/CR after backslash escaping to avoid double-escape.
            # Preserves the one-line-per-entry log invariant.
            s = s.replace('\r', '\\\\r').replace('\n', '\\\\n')
            return '\"' + s + '\"'
        return s

    def log(phase, **kw):
        if not _log_fh:
            return
        _now = _dt.datetime.now()
        ts = _now.strftime('%Y-%m-%dT%H:%M:%S.') + f'{_now.microsecond // 1000:03d}'
        parts = [f'{ts} [{phase}] inv={_inv}']
        for k, v in kw.items():
            parts.append(f'{k}={_log_quote(v)}')
        try:
            print(' '.join(parts), file=_log_fh, flush=True)
        except Exception:
            pass

    # Prune old logs on first file of the day
    if _log_is_new and _log_fh:
        _retention = int(cfg.get('debug_retention_days', 7))
        try:
            _cutoff = (_dt.date.today() - _dt.timedelta(days=_retention)).isoformat()
            for f in os.listdir(_log_dir):
                if f.startswith('peon-ping-') and f.endswith('.log'):
                    fdate = f[len('peon-ping-'):-len('.log')]
                    if fdate < _cutoff:
                        os.remove(os.path.join(_log_dir, f))
        except Exception:
            pass
else:
    log = lambda phase, **kw: None

# Log config error if config load failed (captured before logging was initialized)
if _config_error:
    log('config', error=_config_error, fallback='defaults')

# --- Parse event JSON from stdin ---
event_data = json.load(sys.stdin)

# Normalize camelCase aliases to snake_case so the rest of this script
# stays simple. GitHub Copilot CLI's permissionRequest event leaks
# camelCase fields ("hookName", "sessionId", "toolName", "toolInput")
# even when registered with the PascalCase event key that should
# produce the VS Code-compatible payload. Without this normalization,
# every Copilot CLI permission popup goes silent. Defensive - covers
# any future camelCase-leaky surface as well.
_camel_to_snake = {
    'hookName': 'hook_event_name',
    'sessionId': 'session_id',
    'toolName': 'tool_name',
    'toolInput': 'tool_input',
    'toolArgs': 'tool_input',
    'toolResult': 'tool_result',
    'permissionMode': 'permission_mode',
    'notificationType': 'notification_type',
    'transcriptPath': 'transcript_path',
    'stopReason': 'stop_reason',
    'agentName': 'agent_name',
    'initialPrompt': 'initial_prompt',
    'workspaceRoots': 'workspace_roots',
}
for _camel, _snake in _camel_to_snake.items():
    if _camel in event_data and not event_data.get(_snake):
        event_data[_snake] = event_data[_camel]

raw_event = event_data.get('hook_event_name', '')
session_source = event_data.get('source', '')

opencode_cfg = os.path.join(os.environ.get('XDG_CONFIG_HOME', os.path.join(os.path.expanduser('~'), '.config')), 'opencode', 'peon-ping', 'config.json')
session_source_key = str(session_source or '').strip().lower().replace(' ', '-').replace('_', '-')
if session_source_key in ('opencode', 'open-code'):
    session_source_key = 'opencode'
if session_source_key == 'opencode' and os.path.isfile(opencode_cfg):
    try:
        opencode_override = json.load(open(opencode_cfg))
    except Exception:
        opencode_override = {}
    if isinstance(opencode_override, dict):
        for key in ('default_pack', 'active_pack', 'volume', 'enabled', 'desktop_notifications',
                    'pack_rotation', 'pack_rotation_mode', 'path_rules', 'exclude_dirs',
                    'ide_rules', 'mobile_notify'):
            if key in opencode_override:
                cfg[key] = opencode_override[key]
        if isinstance(opencode_override.get('categories'), dict):
            merged_categories = dict(cfg.get('categories', {}) or {})
            merged_categories.update(opencode_override['categories'])
            cfg['categories'] = merged_categories
        if 'spam_threshold' in opencode_override:
            cfg['annoyed_threshold'] = opencode_override['spam_threshold']
        if 'spam_window_seconds' in opencode_override:
            cfg['annoyed_window_seconds'] = opencode_override['spam_window_seconds']

volume = cfg.get('volume', 0.5)
desktop_notif = cfg.get('desktop_notifications', True)
use_sound_effects_device = cfg.get('use_sound_effects_device', True)
linux_audio_player = cfg.get('linux_audio_player', '')
tab_color_cfg = cfg.get('tab_color', {})
tab_color_enabled = str(tab_color_cfg.get('enabled', True)).lower() != 'false'
active_pack = cfg.get('default_pack', cfg.get('active_pack', 'peon'))
pack_rotation = cfg.get('pack_rotation', [])
annoyed_threshold = int(cfg.get('annoyed_threshold', cfg.get('spam_threshold', 3)))
annoyed_window = float(cfg.get('annoyed_window_seconds', cfg.get('spam_window_seconds', 10)))
silent_window = float(cfg.get('silent_window_seconds', 0))
suppress_subagent_complete = str(cfg.get('suppress_subagent_complete', False)).lower() == 'true'
suppress_delegate = str(cfg.get('suppress_delegate_sessions', False)).lower() == 'true'
# Subagent permission prompts and elicitation dialogs block on the user, so they can bypass subagent suppression
subagent_input_required = str(cfg.get('subagent_input_required', False)).lower() == 'true'
headphones_only = str(cfg.get('headphones_only', False)).lower() == 'true'
meeting_detect = str(cfg.get('meeting_detect', False)).lower() == 'true'
focus_detect = str(cfg.get('focus_detect', False)).lower() == 'true'
focus_detect_mode = str(cfg.get('focus_detect_mode', 'all')).lower()
if focus_detect_mode not in ('all', 'sound', 'notifications'):
    focus_detect_mode = 'all'
terminal_tab_title = str(cfg.get('terminal_tab_title', True)).lower() != 'false'
suppress_sound_when_tab_focused = str(cfg.get('suppress_sound_when_tab_focused', False)).lower() == 'true'
# Opt-in passthrough of the tab title/color escapes through tmux's DCS wrapper.
# Default off: a tmux client multiplexes many panes onto ONE host terminal tab,
# so with several concurrent sessions these escapes (which have no per-pane
# addressing) stomp the single shared tab on a last-writer-wins basis — including
# from background panes. Off keeps per-session state where tmux can scope it.
tmux_passthrough = str(cfg.get('tmux_passthrough', False)).lower() == 'true'

log('config', loaded=config_path, volume=volume, pack=active_pack, enabled=True)

cats = cfg.get('categories', {})
cat_enabled = {}
default_off = {'task.acknowledge'}
for c in ['session.start','task.acknowledge','task.complete','task.error','input.required','resource.limit','user.spam']:
    default = False if c in default_off else True
    cat_enabled[c] = str(cats.get(c, default)).lower() == 'true'

# Cursor IDE sends lowercase camelCase event names via its Third-party skills
# (Claude Code compatibility) mode. Map them to the PascalCase names used below.
# Claude Code's own PascalCase names pass through unchanged via dict.get fallback.
# Copilot CLI usually sends PascalCase (when registered with PascalCase keys),
# but its permissionRequest event leaks camelCase as of CLI 1.0.48-1; the
# Copilot fallbacks below let those through too.
_cursor_event_map = {
    'sessionStart': 'SessionStart',
    'sessionEnd': 'SessionEnd',
    'beforeSubmitPrompt': 'UserPromptSubmit',
    'stop': 'Stop',
    'preToolUse': 'UserPromptSubmit',
    'postToolUse': 'Stop',
    'subagentStop': 'SubagentStop',
    'subagentStart': 'SubagentStart',
    'preCompact': 'PreCompact',
    # Copilot CLI camelCase fallbacks
    'permissionRequest': 'PermissionRequest',
    'notification': 'Notification',
    'agentStop': 'Stop',
    'userPromptSubmitted': 'UserPromptSubmit',
    'postToolUseFailure': 'PostToolUseFailure',
}
event = _cursor_event_map.get(raw_event, raw_event)

ntype = event_data.get('notification_type', '')
# Cursor sends workspace_roots[] instead of cwd
_roots = event_data.get('workspace_roots', [])
cwd = event_data.get('cwd', '') or (_roots[0] if _roots else '')
session_id = event_data.get('session_id', '') or event_data.get('conversation_id', '')
# Marker updates use the authoritative decoded root identity, including fallback paths.
print('_PEON_FAST_SID=' + q(session_id if isinstance(session_id, str) and session_id not in ('.', '..') and re.fullmatch('[A-Za-z0-9_.-]{1,128}', session_id) else ''))
perm_mode = event_data.get('permission_mode', '')
session_source = event_data.get('source', '')
# Claude Code sets agent_id only on hook events fired from inside a Task-tool
# subagent (PostToolUseFailure, PermissionRequest, ...); absent on parent events
agent_id = event_data.get('agent_id', '')

IDE_ALIASES = {
    'claude': 'claude',
    'claude-code': 'claude',
    'claude_code': 'claude',
    'claudecode': 'claude',
    'codex': 'codex',
    'openai-codex': 'codex',
    'openai_codex': 'codex',
    'cursor': 'cursor',
    'opencode': 'opencode',
    'open-code': 'opencode',
    'open_code': 'opencode',
    'kilo': 'kilo',
    'kiro': 'kiro',
    'gemini': 'gemini',
    'copilot': 'copilot',
    'windsurf': 'windsurf',
    'kimi': 'kimi',
    'antigravity': 'antigravity',
    'amp': 'amp',
    'deepagents': 'deepagents',
    'deep-agents': 'deepagents',
    'deep_agents': 'deepagents',
    'openclaw': 'openclaw',
    'open-claw': 'openclaw',
    'open_claw': 'openclaw',
    'rovodev': 'rovodev',
    'rovo': 'rovodev',
    'omp': 'omp',
    'oh-my-pi': 'omp',
    'oh_my_pi': 'omp',
    'pi': 'omp',
    'qwen': 'qwen',
    'qwen-code': 'qwen',
    'iflow': 'iflow',
    'iflow-cli': 'iflow',
    'trae': 'trae',
    'kiro-ide': 'kiro-ide',
    'eca': 'eca',
    'grok': 'grok',
    'grok-build': 'grok',
}

def normalize_ide_id(value):
    raw = str(value or '').strip().lower()
    if not raw:
        return ''
    key = raw.replace(' ', '-').replace('_', '-')
    return IDE_ALIASES.get(key, key)

def detect_session_ide(source_value, event_payload, session_value):
    source_key = normalize_ide_id(source_value)
    if source_key and source_key not in ('resume', 'compact'):
        return source_key
    if event_payload.get('workspace_roots'):
        return 'cursor'
    sid = str(session_value or '').lower()
    prefix_map = (
        ('codex-', 'codex'),
        ('cursor-', 'cursor'),
        ('oc-', 'opencode'),
        ('kilo-', 'kilo'),
        ('kiro-ide-', 'kiro-ide'),
        ('kiro-', 'kiro'),
        ('gemini-', 'gemini'),
        ('copilot-', 'copilot'),
        ('windsurf-', 'windsurf'),
        ('kimi-', 'kimi'),
        ('antigravity-', 'antigravity'),
        ('amp-', 'amp'),
        ('deepagents-', 'deepagents'),
        ('openclaw-', 'openclaw'),
        ('rovodev-', 'rovodev'),
        ('omp-', 'omp'),
        ('qwen-', 'qwen'),
        ('iflow-', 'iflow'),
        ('trae-', 'trae'),
        ('eca-', 'eca'),
        ('grok-', 'grok'),
    )
    for prefix, ide in prefix_map:
        if sid.startswith(prefix):
            return ide
    return 'claude'

IDE_DISPLAY_NAMES = {
    'claude': 'Claude Code',
    'codex': 'OpenAI Codex',
    'cursor': 'Cursor',
    'opencode': 'OpenCode',
    'kilo': 'Kilo CLI',
    'kiro': 'Kiro',
    'gemini': 'Gemini CLI',
    'copilot': 'GitHub Copilot',
    'windsurf': 'Windsurf',
    'kimi': 'Kimi Code',
    'antigravity': 'Antigravity',
    'amp': 'Amp',
    'deepagents': 'DeepAgents',
    'openclaw': 'OpenClaw',
    'rovodev': 'Rovo Dev CLI',
    'omp': 'oh-my-pi',
    'qwen': 'Qwen Code',
    'iflow': 'iFlow CLI',
    'trae': 'Trae',
    'kiro-ide': 'Kiro IDE',
    'eca': 'ECA',
    'grok': 'Grok Build',
}

def display_ide_name(ide_id):
    key = normalize_ide_id(ide_id)
    if not key:
        return ''
    return IDE_DISPLAY_NAMES.get(key, key.replace('-', ' ').title())

def normalize_path_value(value):
    raw = str(value or '').strip()
    if not raw:
        return ''
    return os.path.normpath(os.path.expanduser(raw))

def path_pattern_matches(path_value, pattern):
    path_norm = normalize_path_value(path_value)
    pat_raw = str(pattern or '').strip()
    if not path_norm or not pat_raw:
        return False
    pat = os.path.expanduser(pat_raw)
    pat_norm = os.path.normpath(pat) if (pat.startswith('~') or '/' in pat) else pat
    if fnmatch.fnmatch(path_norm, pat_norm):
        return True
    if not any(ch in pat_norm for ch in '*?['):
        return path_norm == pat_norm or path_norm.startswith(pat_norm + os.sep)
    return False

session_ide = detect_session_ide(session_source, event_data, session_id)

log('hook', event=event, session=session_id, cwd=cwd, paused=paused)

# --- exclude_dirs: silence all sounds/notifications when cwd matches ---
# Checked before state load so excluded dirs are cheap no-ops.
_excluded_dir_pattern = next(
    (pat for pat in (cfg.get('exclude_dirs', []) or []) if path_pattern_matches(cwd, pat)),
    None,
)
if _excluded_dir_pattern:
    log('route', category='none', suppressed=True, reason='excluded_dir', pattern=_excluded_dir_pattern)
    log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
    print('PEON_EXIT=true')
    sys.exit(0)

# Lock a sidecar file because atomic writes replace the state file's inode.
# Keep it open until the state is saved, or until an early exit.
os.makedirs(os.path.dirname(state_file) or '.', exist_ok=True)
state_lock = open(state_file + '.lock', 'a+b')
if os.name == 'nt':
    import errno, msvcrt
    state_lock.seek(0)
    # The blocking CRT call retries only once per second.
    lock_deadline = time.monotonic() + 8
    while True:
        try:
            msvcrt.locking(state_lock.fileno(), msvcrt.LK_NBLCK, 1)
            break
        except OSError as exc:
            if exc.errno != errno.EACCES or time.monotonic() >= lock_deadline:
                raise
            time.sleep(0.02)
else:
    import fcntl
    fcntl.flock(state_lock, fcntl.LOCK_EX)
state = read_state(state_file)

log('state', sessions=len(state.get('agent_sessions', [])), rotation_index=state.get('rotation_index', 0), last_stop=state.get('last_stop_time', 0))

# --- Agent detection ---
agent_sessions = set(state.get('agent_sessions', []))
if suppress_delegate:
    if perm_mode and perm_mode in agent_modes:
        agent_sessions.add(session_id)
        state['agent_sessions'] = list(agent_sessions)
        state_dirty = True
        log('route', category='none', suppressed=True, reason='delegate_mode')
        log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
        print('PEON_EXIT=true')
        write_state(state, state_file)
        sys.exit(0)
    elif session_id in agent_sessions:
        log('route', category='none', suppressed=True, reason='agent_session')
        log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
        print('PEON_EXIT=true')
        sys.exit(0)

# --- Session cleanup: expire old sessions ---
now = time.time()
cutoff = now - cfg.get('session_ttl_days', 7) * 86400
session_packs = state.get('session_packs', {})
session_packs_clean = {}
for sid, pack_data in session_packs.items():
    if isinstance(pack_data, dict):
        # New format with timestamp
        if pack_data.get('last_used', 0) > cutoff:
            pack_data['last_used'] = now if sid == session_id else pack_data['last_used']
            session_packs_clean[sid] = pack_data
    elif sid == session_id:
        # Old format, upgrade active session
        session_packs_clean[sid] = dict(pack=pack_data, last_used=now)
    elif isinstance(pack_data, str):
        # Old format for inactive sessions - keep only if we can't determine age
        # This is a migration path; on next use, it will be upgraded
        session_packs_clean[sid] = pack_data
session_packs = session_packs_clean
if session_packs != state.get('session_packs', {}):
    state['session_packs'] = session_packs
    state_dirty = True

recent_ide_sources = state.get('recent_ide_sources', {})
if not isinstance(recent_ide_sources, dict):
    recent_ide_sources = {}
recent_ide_sources[session_ide] = now
recent_cutoff = now - 30 * 86400
recent_ide_sources = dict(
    (ide, ts) for ide, ts in recent_ide_sources.items()
    if isinstance(ts, (int, float)) and ts > recent_cutoff
)
if recent_ide_sources != state.get('recent_ide_sources', {}):
    state['recent_ide_sources'] = recent_ide_sources
    state_dirty = True

# --- Pack rotation: pin a pack per session ---
rotation_mode = cfg.get('pack_rotation_mode', 'random')

# --- Path rules and IDE rules: first match wins in each layer ---
# session_override > path_rules > ide_rules > rotation > default_pack
# Note: exclude_dirs is handled earlier as a full silence short-circuit.
_path_rule_pack = None
for _rule in cfg.get('path_rules', []):
    _pat = _rule.get('pattern', '')
    _candidate = _rule.get('pack', '')
    if cwd and _pat and _candidate and path_pattern_matches(cwd, _pat):
        if os.path.isdir(os.path.join(peon_dir, 'packs', _candidate)):
            _path_rule_pack = _candidate
            break

_ide_rule_pack = None
for _rule in cfg.get('ide_rules', []):
    _ide = normalize_ide_id(_rule.get('ide', ''))
    _candidate = _rule.get('pack', '')
    if session_ide and _ide and _candidate and session_ide == _ide:
        if os.path.isdir(os.path.join(peon_dir, 'packs', _candidate)):
            _ide_rule_pack = _candidate
            break

_default_pack = cfg.get('default_pack', cfg.get('active_pack', 'peon'))

if rotation_mode in ('session_override', 'agentskill'):
    # Explicit per-session assignments (from /peon-ping-use skill)
    session_packs = state.get('session_packs', {})
    if session_id in session_packs and session_packs[session_id]:
        pack_data = session_packs[session_id]
        # Handle both old string format and new dict format
        if isinstance(pack_data, dict):
            candidate = pack_data.get('pack', '')
        else:
            candidate = pack_data
        # Validate pack exists, fallback to path_rule or default_pack if missing
        candidate_dir = os.path.join(peon_dir, 'packs', candidate)
        if candidate and os.path.isdir(candidate_dir):
            active_pack = candidate
            # Update timestamp for this session
            session_packs[session_id] = dict(pack=candidate, last_used=time.time())
            state['session_packs'] = session_packs
            state_dirty = True
        else:
            # Pack was deleted or invalid, fall through hierarchy
            active_pack = _path_rule_pack or _ide_rule_pack or _default_pack
            # Clean up invalid entry
            del session_packs[session_id]
            state['session_packs'] = session_packs
            state_dirty = True
    else:
        # No assignment: check session_packs 'default' key (for Cursor users without conversation_id)
        default_data = session_packs.get('default')
        if default_data:
            candidate = default_data.get('pack', default_data) if isinstance(default_data, dict) else default_data
            candidate_dir = os.path.join(peon_dir, 'packs', candidate)
            if candidate and os.path.isdir(candidate_dir):
                active_pack = candidate
            else:
                active_pack = _path_rule_pack or _ide_rule_pack or _default_pack
        else:
            active_pack = _path_rule_pack or _ide_rule_pack or _default_pack
elif _path_rule_pack:
    # Path rule beats IDE rules, rotation, and default.
    active_pack = _path_rule_pack
elif _ide_rule_pack:
    # IDE rule beats rotation and default when no path rule matched.
    active_pack = _ide_rule_pack
elif pack_rotation and rotation_mode in ('random', 'round-robin', 'shuffle'):
    if rotation_mode == 'shuffle':
        # Shuffle: pick a random pack for every sound event, no session caching
        active_pack = random.choice(pack_rotation)
    else:
        # Automatic rotation: reuse a pinned pack, or inherit only when the
        # event identifies the same conversation or a spawned subagent.
        active_window = cfg.get('pack_rotation_active_window_seconds', 0)
        avoid_active_packs = type(active_window) in (int, float) and active_window > 0
        session_packs = state.get('session_packs', {})
        _sp_entry = session_packs.get(session_id)
        _sp_pack = _sp_entry.get('pack', '') if isinstance(_sp_entry, dict) else (_sp_entry or '')
        if session_id in session_packs and _sp_pack in pack_rotation:
            active_pack = _sp_pack
        else:
            inherited = False
            if event == 'SessionStart':
                last_active = state.get('last_active', {})
                la_sid = last_active.get('session_id', '')
                la_ts = last_active.get('timestamp', 0)
                la_evt = last_active.get('event', '')
                la_pack = last_active.get('pack', '')
                # Resume: keep whatever pack was last used for this session
                if (session_source == 'resume' and session_id and la_sid == session_id
                        and la_pack in pack_rotation):
                    active_pack = la_pack
                    inherited = True
                # A recent spawn alone cannot identify a child: unrelated
                # sessions can start while the parent is working.
                elif (agent_id and state.get('pending_subagent_pack')
                        and agent_id == state['pending_subagent_pack'].get('agent_id')
                        and time.time() - state['pending_subagent_pack'].get('ts', 0) < 30):
                    parent_pack = state['pending_subagent_pack'].get('pack', '')
                    if parent_pack in pack_rotation:
                        active_pack = parent_pack
                        inherited = True
                    # Mark this session as a subagent so Stop can suppress its completion sound
                    subagent_sessions = state.get('subagent_sessions', {})
                    subagent_sessions[session_id] = time.time()
                    # Prune entries older than 5 minutes to avoid unbounded growth
                    now_ts = time.time()
                    subagent_sessions = dict((sid, ts) for sid, ts in subagent_sessions.items() if now_ts - ts < 300)
                    state['subagent_sessions'] = subagent_sessions
                    state_dirty = True
                # An explicit compact can change the session ID in the same
                # terminal. Timing or a shared cwd alone cannot prove continuity.
                elif (session_source == 'compact' and hook_tty
                        and hook_tty == last_active.get('tty')
                        and cwd and cwd == last_active.get('cwd')
                        and la_sid and la_sid != session_id and la_pack in pack_rotation
                        and la_evt not in ('Stop', 'SessionEnd')
                        and time.time() - la_ts < 15):
                    active_pack = la_pack
                    inherited = True
            if not inherited:
                candidates = pack_rotation
                if avoid_active_packs:
                    recent_packs = {}
                    for entry in session_packs.values():
                        if isinstance(entry, dict):
                            pack = entry.get('pack')
                            last_used = entry.get('last_used', 0)
                            if pack in pack_rotation and last_used >= now - active_window:
                                recent_packs[pack] = max(last_used, recent_packs.get(pack, 0))
                    candidates = [pack for pack in pack_rotation if pack not in recent_packs]
                    if not candidates:
                        oldest_use = min(recent_packs.values())
                        candidates = [pack for pack in pack_rotation if recent_packs[pack] == oldest_use]
                if rotation_mode == 'round-robin':
                    rotation_index = state.get('rotation_index', 0) % len(pack_rotation)
                    while pack_rotation[rotation_index] not in candidates:
                        rotation_index = (rotation_index + 1) % len(pack_rotation)
                    active_pack = pack_rotation[rotation_index]
                    state['rotation_index'] = rotation_index + 1
                else:
                    active_pack = random.choice(candidates)
            session_packs[session_id] = dict(pack=active_pack, last_used=now) if avoid_active_packs else active_pack
            state['session_packs'] = session_packs
            state_dirty = True
else:
    # Default: path/IDE rule if matched, otherwise default_pack
    active_pack = _path_rule_pack or _ide_rule_pack or _default_pack

# --- Track last active session for diagnostics and identified continuity ---
state['last_active'] = dict(session_id=session_id, pack=active_pack,
                            timestamp=time.time(), event=event, cwd=cwd, tty=hook_tty)
state_dirty = True

# --- Project name (priority chain: session_names[id] > CLAUDE_SESSION_NAME > .peon-label > notification_title_script > project_name_map > title_override > git repo > folder) ---
def resolve_project():
    project = None
    project_from_title_override = False

    # -1. State-based session name (set via /peon-ping-rename, highest priority)
    if session_id:
        _sn_state = state.get('session_names', {}).get(session_id, '').strip()
        if _sn_state: project = re.sub(r'[^a-zA-Z0-9 ._-]', '', _sn_state[:50])

    # -0.5. TTY-based session name fallback — persists across /clear (terminal PTY doesn't change when
    # session_id resets) and is unique per terminal tab (each tab has its own PTY).
    # Composite key tty::cwd adds project-level isolation as a safety net.
    hook_tty_key = (hook_tty + '::' + cwd) if hook_tty else cwd
    if not project and hook_tty_key:
        _sn_tty = state.get('tty_names', {}).get(hook_tty_key, '').strip()
        if _sn_tty: project = re.sub(r'[^a-zA-Z0-9 ._-]', '', _sn_tty[:50])

    # 0. CLAUDE_SESSION_NAME env var (per-terminal session override)
    if not project:
        _sn = os.environ.get('CLAUDE_SESSION_NAME', '').strip()
        if _sn: project = re.sub(r'[^a-zA-Z0-9 ._-]', '', _sn[:50])

    # 1. .peon-label file in project root
    if not project and cwd:
        _lf = os.path.join(cwd, '.peon-label')
        if os.path.isfile(_lf):
            try:
                _l = open(_lf).read().strip().split('\n')[0][:50]
                if _l: project = _l
            except Exception: pass

    # 1.5. notification_title_script (dynamic shell command)
    if not project:
        _script = cfg.get('notification_title_script', '').strip()
        if _script:
            try:
                import subprocess as _sp
                _env = {**os.environ, 'PEON_SESSION_ID': session_id or '', 'PEON_CWD': cwd or '',
                        'PEON_HOOK_EVENT': event or '', 'PEON_IDE': session_ide or '',
                        'PEON_SESSION_NAME': os.environ.get('CLAUDE_SESSION_NAME', '')}
                _r = _sp.run(_script, shell=True, capture_output=True, text=True, timeout=2, env=_env)
                _out = _r.stdout.strip()[:50]
                if _r.returncode == 0 and _out:
                    project = re.sub(r'[^a-zA-Z0-9 ._-]', '', _out)
            except Exception:
                pass

    # 2. project_name_map (glob pattern matching)
    if not project:
        for _pat, _label in cfg.get('project_name_map', {}).items():
            if cwd and fnmatch.fnmatch(cwd, _pat):
                project = str(_label)[:50]; break

    # 3. Static override
    if not project:
        _ov = cfg.get('notification_title_override', '')
        if _ov:
            project = str(_ov)[:50]
            project_from_title_override = True

    # 4. Git repo name
    if not project and cwd:
        try:
            import subprocess
            _git_remote = subprocess.check_output(
                ['git', 'remote', 'get-url', 'origin'],
                cwd=cwd, stderr=subprocess.DEVNULL, timeout=2
            ).decode().strip()
            project = _git_remote.rstrip('/').rsplit('/', 1)[-1].removesuffix('.git')
        except Exception:
            pass

    # 5. Folder name fallback
    if not project and cwd:
        project = cwd.rsplit('/', 1)[-1]
    if not project:
        # Codex adapter can emit empty/root cwd when launched outside a workspace.
        # Keep labels agent-specific instead of falling back to "claude".
        _bundle = os.environ.get('__CFBundleIdentifier', '')
        if session_ide == 'codex' or str(session_id).startswith('codex-') or _bundle == 'com.openai.codex':
            project = 'codex'
        else:
            project = 'claude'
    project = re.sub(r'[^a-zA-Z0-9 ._-]', '', project)
    return project, project_from_title_override

def print_project_after_unlock():
    state_lock.close()
    print('PROJECT=' + q(resolve_project()[0]))

cmux_session = (
    bool(os.environ.get('CMUX_SURFACE_ID') or os.environ.get('CMUX_PANEL_ID')) and
    bool(os.environ.get('CMUX_WORKSPACE_ID'))
)
cmux_notification_path = cmux_session and cfg.get('notification_style', 'overlay') == 'standard'

def first_excerpt(*values):
    for value in values:
        if not isinstance(value, str):
            continue
        cleaned = re.sub(r'\s+', ' ', value).strip()
        if cleaned:
            return cleaned[:120]
    return ''

message_excerpt = first_excerpt(
    event_data.get('transcript_summary', ''),
    event_data.get('summary', ''),
    event_data.get('last-assistant-message', ''),
    event_data.get('last_assistant_message', ''),
    event_data.get('message', ''),
    event_data.get('body', ''),
    event_data.get('text', ''),
)

def notification_message(status_value, *details):
    parts = [str(status_value or '').strip()]
    parts.extend(str(detail or '').strip() for detail in details)
    parts = [part for part in parts if part]
    if cmux_notification_path:
        if message_excerpt:
            return message_excerpt
        if parts:
            if parts[0] == 'done':
                return 'Idle'
            if parts[0] == 'question':
                return parts[1] if len(parts) > 1 else 'Question pending'
            if parts[0] == 'needs approval':
                return 'Requires permissions'
    if len(parts) <= 1:
        return parts[0] if parts else ''
    return parts[0] + ': ' + ' - '.join(parts[1:])

# --- Event routing ---
category = ''
status = ''
marker = ''
notify = ''
notify_color = ''
msg = ''
msg_subtitle = ''

# --- Auto-dismiss: kill pending overlays when user resumes interaction ---
# UserPromptSubmit = user typed/accepted, Stop = task finished,
# PostToolUseFailure/Notification = tool ran (permission was granted) — dismiss stale notifications
_dismiss_events = ('UserPromptSubmit', 'Stop', 'PreToolUse', 'PostToolUse', 'PostToolUseFailure', 'Notification')
if event in _dismiss_events and session_id and cfg.get('notification_stacking', True):
    _slot_dir = '/tmp/peon-ping-popups'
    _sf = os.path.join(_slot_dir, '.session-' + session_id)
    if os.path.isfile(_sf):
        try:
            _parts = open(_sf).read().strip().split('|')
            if len(_parts) >= 2:
                for _kpid in _parts[1].split():
                    try:
                        os.kill(int(_kpid), 15)
                    except (OSError, ValueError):
                        pass
            os.unlink(_sf)
        except Exception:
            pass

# --- Subagent suppression via agent_id ---
# Events fired from inside a subagent are identified directly by the agent_id
# field, so no SubagentStart/SessionStart timing heuristic is needed and
# parallel subagents cannot race the single pending_subagent_pack slot. This
# sits after the auto-dismiss block so subagent tool activity still clears
# stale notifications. SubagentStart/SubagentStop are excluded: their handlers
# below cover pack inheritance and the flag-gated completion sound.
subagent_needs_input = subagent_input_required and (
    event == 'PermissionRequest'
    or (event == 'Notification' and ntype in ('permission_prompt', 'elicitation_dialog')))
if suppress_subagent_complete and agent_id and event not in ('SubagentStart', 'SubagentStop') and not subagent_needs_input:
    log('route', category='none', suppressed=True, reason='subagent_event')
    log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
    write_state(state, state_file)
    print_project_after_unlock()
    print('STATUS=working')
    print('MARKER=')
    print('PEON_EXIT=true')
    sys.exit(0)

if event == 'SessionStart':
    source = event_data.get('source', '')
    if source == 'compact':
        # Compaction is mid-conversation — greeting makes no sense, but maintain title
        write_state(state, state_file)
        log('route', category='none', suppressed=True, reason='compact_source')
        log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
        print_project_after_unlock()
        print('STATUS=ready')
        print('MARKER=')
        print('PEON_EXIT=true')
        sys.exit(0)
    category = 'session.start'
    status = 'ready'
elif event == 'UserPromptSubmit':
    status = 'working'
    if cat_enabled.get('user.spam', True):
        all_ts = state.get('prompt_timestamps', {})
        if isinstance(all_ts, list):
            all_ts = {}
        now = time.time()
        ts = [t for t in all_ts.get(session_id, []) if now - t < annoyed_window]
        ts.append(now)
        all_ts[session_id] = ts
        state['prompt_timestamps'] = all_ts
        state_dirty = True
        if len(ts) >= annoyed_threshold:
            category = 'user.spam'
    if not category and cat_enabled.get('task.acknowledge', False):
        category = 'task.acknowledge'
        status = 'working'
    if silent_window > 0:
        prompt_starts = state.get('prompt_start_times', {})
        prompt_starts[session_id] = time.time()
        state['prompt_start_times'] = prompt_starts
        state_dirty = True
elif event == 'Stop':
    category = 'task.complete'
    # Suppress completion sound/notification for known sub-agent sessions
    if suppress_subagent_complete and session_id in state.get('subagent_sessions', {}):
        log('route', category='task.complete', suppressed=True, reason='subagent_session')
        log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
        write_state(state, state_file)
        print('PEON_EXIT=true')
        sys.exit(0)
    silent = False
    if silent_window > 0:
        prompt_starts = state.get('prompt_start_times', {})
        # start_time=0 when no prior prompt; 0 is falsy so short-circuits to not-silent
        start_time = prompt_starts.pop(session_id, 0)
        if start_time and (time.time() - start_time) < silent_window:
            silent = True
        state['prompt_start_times'] = prompt_starts
        state_dirty = True
    status = 'done'
    if not silent:
        marker = '\u25cf '
        notify = '1'
        notify_color = 'blue'
        msg = notification_message(status)
        msg_subtitle = ''
    else:
        category = ''
elif event == 'Notification':
    if ntype == 'permission_prompt':
        # Sound is handled by the PermissionRequest event; only set tab title here
        status = 'needs approval'
        marker = '\u25cf '
    elif ntype == 'idle_prompt':
        category = 'task.complete'
        status = 'done'
        marker = '\u25cf '
        notify = '1'
        notify_color = 'yellow'
        msg = notification_message(status)
    elif ntype == 'elicitation_dialog':
        category = 'input.required'
        status = 'question'
        marker = '\u25cf '
        notify = '1'
        notify_color = 'blue'
        msg = notification_message(status, 'Question pending')
        msg_subtitle = 'Question pending'
    else:
        # Unknown notification type — maintain tab title (e.g. plan mode events)
        log('route', category='none', suppressed=True, reason='unknown_notification')
        log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
        print_project_after_unlock()
        print('STATUS=working')
        print('MARKER=')
        print('PEON_EXIT=true')
        sys.exit(0)
elif event == 'PermissionRequest':
    # Suppress permission sound/notification for known sub-agent sessions
    if suppress_subagent_complete and not subagent_input_required and session_id in state.get('subagent_sessions', {}):
        log('route', category='input.required', suppressed=True, reason='subagent_session')
        log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
        write_state(state, state_file)
        print('PEON_EXIT=true')
        sys.exit(0)
    category = 'input.required'
    status = 'needs approval'
    marker = '\u25cf '
    notify = '1'
    notify_color = 'red'
    _tool = event_data.get('tool_name', '')
    msg = notification_message(status, _tool)
elif event == 'PostToolUseFailure':
    # Bash failures arrive here with error field (e.g. Exit code 1)
    tool_name = event_data.get('tool_name', '')
    error_msg = event_data.get('error', '')
    # Claude Code labels the shell tool "Bash" and fires PostToolUseFailure for
    # every tool, so it is gated to Bash to avoid noise. Copilot CLI instead
    # sends lowercase "bash" or "unknown" (for its generic errorOccurred event)
    # and only surfaces real failures. omp reports failed native tools and
    # OpenCode reports failed executions, neither of which should masquerade as
    # Bash. Their explicit failure signals with error text sound task.error;
    # Claude Code's per-tool noise filter remains unchanged.
    if error_msg and (tool_name == 'Bash' or session_source in ('copilot', 'omp', 'opencode')):
        category = 'task.error'
        status = 'error'
    else:
        # Non-Bash tool failure — no sound, but maintain tab title
        log('route', category='none', suppressed=True, reason='non_bash_tool_failure')
        log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
        print_project_after_unlock()
        print('STATUS=working')
        print('MARKER=')
        print('PEON_EXIT=true')
        sys.exit(0)
elif event == 'SubagentStop':
    # Subagent finished — suppress sound when configured, skip silently
    if suppress_subagent_complete:
        log('route', category='task.complete', suppressed=True, reason='subagent_stop_suppressed')
        log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
        write_state(state, state_file)
        print_project_after_unlock()
        print('STATUS=working')
        print('MARKER=')
        print('PEON_EXIT=true')
        sys.exit(0)
    # When not suppressed, fall through to sound logic as task.complete
    category = 'task.complete'
    status = 'done'
    marker = '\u25cf '
    notify = '1'
    notify_color = 'blue'
    msg = notification_message(status)
    msg_subtitle = ''
elif event == 'SubagentStart':
    # Record parent's pack so spawned subagent sessions inherit it, then stay silent
    state['pending_subagent_pack'] = dict(ts=time.time(), pack=active_pack, agent_id=agent_id)
    state_dirty = True
    write_state(state, state_file)
    # Maintain parent's tab title while subagent runs (no sound)
    log('route', category='none', suppressed=True, reason='subagent_start')
    log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
    print_project_after_unlock()
    print('STATUS=working')
    print('MARKER=')
    print('PEON_EXIT=true')
    sys.exit(0)
elif event == 'PreCompact':
    # Context window filling up — compaction about to start
    category = 'resource.limit'
    status = 'compacting'
    marker = '\u25cf '
    notify = '1'
    notify_color = 'red'
    msg = notification_message(status, 'Context compacting')
elif event == 'SessionEnd':
    # Clean up state for this session
    for key in ('session_packs', 'prompt_timestamps', 'session_start_times', 'prompt_start_times', 'subagent_sessions', 'last_task_complete'):
        d = state.get(key, {})
        if session_id in d:
            del d[session_id]
            state[key] = d
    agent_sessions.discard(session_id)
    state['agent_sessions'] = list(agent_sessions)
    state_dirty = True
    write_state(state, state_file)
    log('route', category='none', suppressed=True, reason='session_end_cleanup')
    log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
    print('EVENT=' + q(event))
    print('PEON_EXIT=true')
    sys.exit(0)
elif event in ('PreToolUse', 'PostToolUse'):
    # Tool use events indicate Claude is actively working — clear needs_approval tab color
    status = 'working'
else:
    # Unknown event (plan mode, etc.) — no sound, but maintain tab title
    log('route', category='none', suppressed=True, reason='unknown_event')
    log('exit', duration_ms=int((time.monotonic() - _peon_start) * 1000), exit=0)
    print_project_after_unlock()
    print('STATUS=working')
    print('MARKER=')
    print('PEON_EXIT=true')
    sys.exit(0)

# --- Debounce rapid Stop events (e.g. background task completions) ---
if event == 'Stop':
    now = time.time()
    last_stop = state.get('last_stop_time', 0)
    if now - last_stop < 5:
        log('route', category='task.complete', suppressed=True, reason='debounce_5s')
        category = ''
        notify = ''
    state['last_stop_time'] = now
    state_dirty = True

# --- Dedupe idle_prompt repeats against a recent task.complete (issue #486) ---
# Claude Code re-fires Notification+idle_prompt every ~60s while the terminal is
# unfocused. Without dedupe, the task.complete sound replays on every poke. Suppress
# when a task.complete already fired for the same session inside the configured window.
# Skip when session_id is empty: adapters that omit it would otherwise share a single
# bucket and cross-suppress unrelated terminals.
if (event == 'Notification' and ntype == 'idle_prompt'
        and category == 'task.complete'
        and session_id
        and cfg.get('suppress_idle_prompt_repeats', True)):
    _idle_window = float(cfg.get('idle_prompt_suppress_window_seconds', 3600) or 0)
    if _idle_window > 0:
        _last_tc_map = state.get('last_task_complete', {}) or {}
        try:
            _prev_tc = float(_last_tc_map.get(session_id, 0) or 0)
        except (TypeError, ValueError):
            # Hand-edited state with a non-numeric value — treat as no record.
            _prev_tc = 0.0
        if _prev_tc and (time.time() - _prev_tc) < _idle_window:
            log('route', category='task.complete', suppressed=True, reason='idle_prompt_repeat')
            category = ''
            notify = ''

# --- Suppress sounds during session replay (claude -c) ---
# When continuing a session, Claude fires SessionStart then immediately replays
# old events. Suppress all sounds within 3s of SessionStart for the same session.
now = time.time()
if event == 'SessionStart':
    session_starts = state.get('session_start_times', {})
    session_starts[session_id] = now
    state['session_start_times'] = session_starts
    state_dirty = True
    # --- Debounce rapid SessionStart events (e.g. multi-workspace IDE startup) ---
    # When IDEs open many workspaces at once, each fires SessionStart simultaneously.
    # Only the first one plays the greeting; the rest stay quiet until the cooldown expires.
    _ss_cooldown = float(cfg.get('session_start_cooldown_seconds', 30))
    if _ss_cooldown > 0:
        _last_ss = state.get('last_session_start_sound_time', 0)
        if now - _last_ss < _ss_cooldown:
            log('route', category='session.start', suppressed=True, reason='session_start_cooldown')
            category = ''  # another workspace just greeted — stay quiet
        else:
            state['last_session_start_sound_time'] = now
            state_dirty = True
elif category:
    session_starts = state.get('session_start_times', {})
    start_time = session_starts.get(session_id, 0)
    if start_time and (now - start_time) < 3:
        log('route', category=category, suppressed=True, reason='replay_suppression')
        category = ''
        notify = ''

# --- Check if category is enabled ---
if category and not cat_enabled.get(category, True):
    log('route', category=category, suppressed=True, reason='category_disabled')
    category = ''
    notify = ''
    notify_color = ''

# --- Track most recent task.complete fire per session (powers idle_prompt dedupe) ---
# Only record when session_id is non-empty so unrelated sessions without an id
# (some adapters omit it) don't clobber each other's bucket.
if category == 'task.complete' and session_id and not paused:
    _last_tc_map = state.get('last_task_complete', {}) or {}
    _last_tc_map[session_id] = time.time()
    # Prune entries older than the suppression window to avoid unbounded growth
    # (mirrors the subagent_sessions pruning pattern above).
    _prune_window = float(cfg.get('idle_prompt_suppress_window_seconds', 3600) or 0)
    if _prune_window > 0:
        _now_ts = time.time()
        _last_tc_map = dict(
            (sid, ts) for sid, ts in _last_tc_map.items()
            if isinstance(ts, (int, float)) and _now_ts - ts < _prune_window
        )
    state['last_task_complete'] = _last_tc_map
    state_dirty = True

# --- Log route decision ---
if category:
    _route_reason = 'paused' if paused else ''
    log('route', category=category, suppressed=bool(paused), reason=_route_reason)
elif not category:
    # No-op: category was cleared by a prior suppression (debounce, replay, cooldown)
    # that already emitted its own [route] log entry.
    pass

# --- Pick sound (skip if no category or paused) ---
sound_file = ''
icon_path = ''
icon_url = ''
if category and not paused:
    pack_dir = os.path.join(peon_dir, 'packs', active_pack)
    try:
        manifest = None
        for mname in ('openpeon.json', 'manifest.json'):
            mpath = os.path.join(pack_dir, mname)
            if os.path.exists(mpath):
                manifest = json.load(open(mpath))
                break
        if not manifest:
            manifest = {}
        sounds = manifest.get('categories', {}).get(category, {}).get('sounds', [])
        disabled_list = cfg.get('disabled_sounds', {}).get(active_pack, {}).get(category, []) or []
        if disabled_list:
            sounds = [s for s in sounds if os.path.basename(str(s.get('file', ''))) not in disabled_list]
        if sounds:
            last_played = state.get('last_played', {})
            last_file = last_played.get(category, '')
            candidates = sounds if len(sounds) <= 1 else [s for s in sounds if s['file'] != last_file]
            pick = random.choice(candidates)
            last_played[category] = pick['file']
            state['last_played'] = last_played
            state_dirty = True
            file_ref = str(pick.get('file', ''))
            if '/' in file_ref:
                sound_path = os.path.join(pack_dir, file_ref)
            else:
                sound_path = os.path.join(pack_dir, 'sounds', file_ref)
            candidate = os.path.realpath(sound_path)
            pack_root = os.path.realpath(pack_dir) + os.sep
            if candidate.startswith(pack_root):
                # Preserve the install path so relay requests stay relative when packs is a symlink.
                sound_file = sound_path
            # Icon resolution chain (CESP §5.5)
            icon_candidate = ''
            if pick.get('icon'):
                icon_candidate = str(pick['icon'])
            elif manifest.get('categories', {}).get(category, {}).get('icon'):
                icon_candidate = str(manifest['categories'][category]['icon'])
            elif manifest.get('icon'):
                icon_candidate = str(manifest['icon'])
            elif os.path.isfile(os.path.join(pack_dir, 'icon.png')):
                icon_candidate = 'icon.png'
            if icon_candidate:
                if icon_candidate.startswith(('http://', 'https://')):
                    icon_url = icon_candidate
                else:
                    icon_resolved = os.path.realpath(os.path.join(pack_dir, icon_candidate))
                    if icon_resolved.startswith(pack_root) and os.path.isfile(icon_resolved):
                        icon_path = icon_resolved
    except Exception as _e:
        log('sound', error=str(_e), fallback='none')

if sound_file:
    log('sound', file=os.path.basename(sound_file), pack=active_pack, candidates=len(candidates) if 'candidates' in dir() else 0, no_repeat=True)
elif category and not paused:
    log('sound', error='no sound found', pack=active_pack, fallback='none')

# --- Trainer reminder check ---
trainer_sound = ''
trainer_msg = ''
trainer_cfg = cfg.get('trainer', {})
if trainer_cfg.get('enabled', False):
    import datetime
    from datetime import date as _date
    today = _date.today().isoformat()
    weekday_full = _date.today().strftime('%A').lower()
    _weekday_abbrev = {
        'monday': 'mon', 'tuesday': 'tue', 'wednesday': 'wed',
        'thursday': 'thu', 'friday': 'fri', 'saturday': 'sat', 'sunday': 'sun'
    }
    day_abbrev = _weekday_abbrev[weekday_full]

    def resolve_goal(ex, exercises, schedule, day):
        # Check schedule first, then uniform goal
        if day in schedule and ex in schedule[day]:
            return schedule[day][ex]
        return exercises.get(ex, 0)

    def get_all_exercises(exercises, schedule):
        all_ex = set(exercises.keys())
        for dg in schedule.values():
            all_ex.update(dg.keys())
        return sorted(all_ex)

    trainer_state = state.get('trainer', {})
    _default_ex = dict(pushups=300, squats=300)
    exercises = trainer_cfg.get('exercises', _default_ex)
    schedule = trainer_cfg.get('schedule', {})
    all_exercises = get_all_exercises(exercises, schedule)
    if trainer_state.get('date') != today:
        trainer_state = dict(date=today, reps=dict.fromkeys(all_exercises, 0), last_reminder_ts=0)
    reps = trainer_state.get('reps', {})
    # Resolve goals for today
    resolved_goals = {}
    for ex in all_exercises:
        resolved_goals[ex] = resolve_goal(ex, exercises, schedule, day_abbrev)
    # Check if all exercises with goal > 0 are done
    active_exercises = {}
    for ex, g in resolved_goals.items():
        if g > 0:
            active_exercises[ex] = g
    all_done = all(reps.get(ex, 0) >= goal for ex, goal in active_exercises.items()) if active_exercises else True
    # Skip reminder if all goals are 0 (full rest day)
    if not all_done and active_exercises:
        now_ts = time.time()
        last_ts = trainer_state.get('last_reminder_ts', 0)
        interval = trainer_cfg.get('reminder_interval_minutes', 20) * 60
        min_gap = trainer_cfg.get('reminder_min_gap_minutes', 5) * 60
        elapsed = now_ts - last_ts
        is_session_start = (event == 'SessionStart')
        if is_session_start or (elapsed >= interval and elapsed >= min_gap):
            trainer_manifest_path = os.path.join(peon_dir, 'trainer', 'manifest.json')
            try:
                tm = json.load(open(trainer_manifest_path))
                if is_session_start:
                    tcat = 'trainer.session_start'
                else:
                    hour = datetime.datetime.now().hour
                    total_reps = sum(reps.get(ex, 0) for ex in active_exercises)
                    total_goal = sum(active_exercises.values())
                    pct = total_reps / total_goal if total_goal > 0 else 1.0
                    if hour >= 12 and pct < 0.25:
                        tcat = 'trainer.slacking'
                    else:
                        tcat = 'trainer.remind'
                sounds = tm.get(tcat, [])
                if sounds:
                    pick = random.choice(sounds)
                    sfile = os.path.join(peon_dir, 'trainer', pick['file'])
                    if os.path.isfile(sfile):
                        trainer_sound = sfile
                        parts = []
                        for ex, goal in resolved_goals.items():
                            if goal > 0:
                                done = reps.get(ex, 0)
                                parts.append(f'{ex}: {done}/{goal}')
                        trainer_msg = ' | '.join(parts)
            except Exception:
                pass
            trainer_state['last_reminder_ts'] = int(now_ts)
            state_dirty = True
    state['trainer'] = trainer_state
    state_dirty = True
    log('trainer', active=True, reminder=bool(trainer_sound), exercise=list(exercises.keys())[0] if exercises else '', reps=sum(reps.values()), goal=sum(exercises.values()))
elif not trainer_cfg.get('enabled', False):
    log('trainer', active=False, reminder=False)

# --- Write state once ---
if state_dirty:
    write_state(state, state_file)
state_lock.close()

project, project_from_title_override = resolve_project()
ide_label = display_ide_name(session_ide)
notification_project = f'{project} - {ide_label}' if cfg.get('notification_title_ide', False) and ide_label else project

# Remote icons only affect presentation. Avoid waiting for them under the state lock.
if icon_url:
    icon_tmp = None
    try:
        import hashlib, shutil, urllib.request
        cache_dir = os.path.join(peon_dir, '.icon_cache')
        os.makedirs(cache_dir, exist_ok=True)
        url_hash = hashlib.md5(icon_url.encode()).hexdigest()
        ext_parts = icon_url.split('?')[0].rsplit('.', 1)
        ext = ext_parts[1][:5] if len(ext_parts) > 1 else 'png'
        cached = os.path.join(cache_dir, url_hash + '.' + ext)
        if not os.path.isfile(cached):
            with urllib.request.urlopen(icon_url, timeout=2) as response:
                with tempfile.NamedTemporaryFile(dir=cache_dir, delete=False) as dst:
                    icon_tmp = dst.name
                    shutil.copyfileobj(response, dst)
            os.replace(icon_tmp, cached)
            icon_tmp = None
        icon_path = cached
    except Exception as _e:
        log('sound', icon_error=str(_e))
    finally:
        if icon_tmp is not None:
            try: os.unlink(icon_tmp)
            except OSError: pass

if state_dirty:
    # --- Relay state push ---
    if state.get('last_active'):
        import urllib.request as _ureq
        _relay_platform = os.environ.get('PEON_ENV_PLATFORM', '')
        _relay_host = os.environ.get('PEON_RELAY_HOST',
            'host.docker.internal' if _relay_platform == 'devcontainer' else 'localhost')
        _relay_port = os.environ.get('PEON_RELAY_PORT', '19998')
        try:
            _body = json.dumps({'last_active': state['last_active']}).encode()
            _req = _ureq.Request(
                f'http://{_relay_host}:{_relay_port}/state',
                data=_body,
                headers={'Content-Type': 'application/json'},
                method='POST',
            )
            _ureq.urlopen(_req, timeout=1)
        except Exception:
            pass

# --- iTerm2 tab color mapping ---
# Configurable via config.json: tab_color.enabled (default true),
# tab_color.colors.(ready|working|done|needs_approval) as [r,g,b] arrays.
tab_color_rgb = ''
if tab_color_enabled:
    default_colors = {
        'ready':          [65, 115, 80],   # muted green
        'working':        [130, 105, 50],  # muted amber
        'done':           [65, 100, 140],  # muted blue
        'needs_approval': [150, 70, 70],   # muted red
    }
    custom = tab_color_cfg.get('colors', {})
    color_profiles = tab_color_cfg.get('color_profiles', {})
    if project in color_profiles and isinstance(color_profiles[project], dict):
        custom = dict(custom, **color_profiles[project])
    colors = dict((k, custom.get(k, v)) for k, v in default_colors.items())
    status_key = status.replace(' ', '_') if status else ''
    if status_key in colors:
        rgb = colors[status_key]
        tab_color_rgb = f'{rgb[0]} {rgb[1]} {rgb[2]}'

# --- Notification message template resolution ---
from collections import defaultdict as _defaultdict
def _template_summary(d):
    for key in (
        'last_assistant_message',
        'last-assistant-message',
        'prompt_response',
        'transcript_summary',
        'message',
    ):
        value = d.get(key, '')
        if isinstance(value, str):
            value = value.strip()
            if value:
                return value[:120]
    return ''

_templates = cfg.get('notification_templates', {})
_tpl_key_map = {
    'task.complete': 'stop',
    'task.error': 'error',
}
_tpl_key = _tpl_key_map.get(category, '')
if event == 'Notification':
    if ntype == 'idle_prompt': _tpl_key = 'idle'
    elif ntype == 'elicitation_dialog': _tpl_key = 'question'
elif event == 'PermissionRequest':
    _tpl_key = 'permission'
_tpl = _templates.get(_tpl_key, '')
_tpl_vars = _defaultdict(str, {
    'project': project,
    'summary': _template_summary(event_data),
    'excerpt': message_excerpt,
    'tool_name': event_data.get('tool_name', ''),
    'status': status,
    'event': event,
    'ide': ide_label,
    'ide_id': session_ide,
})
if _tpl:
    try:
        msg = _tpl.format_map(_tpl_vars)
    except Exception:
        pass

log('notify', desktop=bool(desktop_notif and notify), mobile=bool(cfg.get('mobile_notify', {}).get('service')), template=_tpl or '', rendered=msg)

# --- TTS speech text resolution ---
tts_cfg = cfg.get('tts', {})
tts_enabled = tts_cfg.get('enabled', False) and not paused
tts_text = ''
tts_backend = tts_cfg.get('backend', 'auto')
tts_voice = tts_cfg.get('voice', 'default')
tts_rate = tts_cfg.get('rate', 1.0)
tts_volume = tts_cfg.get('volume', 0.5)
tts_mode = tts_cfg.get('mode', 'sound-then-speak')

if tts_enabled and category:
    # Chain: manifest speech_text -> notification template -> default
    if pick and pick.get('speech_text'):
        _speech_tpl = pick['speech_text']
    elif _tpl:
        _speech_tpl = _tpl  # already resolved notification template
    else:
        _speech_tpl = '{project} \u2014 {status}'

    try:
        tts_text = _speech_tpl.format_map(_tpl_vars)
    except Exception:
        tts_text = ''

    # Empty after interpolation -> skip
    tts_text = tts_text.strip()
    if tts_text == '\u2014' or not tts_text:
        tts_text = ''

# After trainer reminder logic (which already computes trainer_msg):
trainer_tts_text = trainer_msg if (tts_enabled and trainer_msg) else ''

# --- Log exit ---
_duration_ms = int((time.monotonic() - _peon_start) * 1000)
log('exit', duration_ms=_duration_ms, exit=0)

# --- Export log variables for bash-side [play] logging ---
if _log_enabled and _log_fh:
    try:
        _log_fh.close()
    except Exception:
        pass
    print('_PEON_LOG_FILE=' + q(_log_path))
    print('_PEON_INV_ID=' + q(_inv))

# --- Output shell variables ---
print('PEON_EXIT=false')
print('EVENT=' + q(event))
print('VOLUME=' + q(str(volume)))
print('PROJECT=' + q(project))
print('PROJECT_FROM_TITLE_OVERRIDE=' + ('true' if project_from_title_override else 'false'))
print('IDE_LABEL=' + q(ide_label))
print('NOTIFICATION_TITLE_IDE=' + ('true' if cfg.get('notification_title_ide', False) else 'false'))
print('CWD=' + q(cwd))
print('STATUS=' + q(status))
print('MARKER=' + q(marker))
print('NOTIFY=' + q(notify))
print('NOTIFY_COLOR=' + q(notify_color))
_notify_type = ''
if event == 'Stop': _notify_type = 'complete'
elif event == 'PermissionRequest': _notify_type = 'permission'
elif event == 'PreCompact': _notify_type = 'limit'
elif event == 'Notification':
    if ntype == 'idle_prompt': _notify_type = 'idle'
    elif ntype == 'elicitation_dialog': _notify_type = 'question'
print('NOTIFY_TYPE=' + q(_notify_type))
print('MSG=' + q(msg))
print('NOTIFY_PROJECT=' + q(notification_project))
print('MSG_SUBTITLE=' + q(msg_subtitle))
print('DESKTOP_NOTIF=' + ('true' if desktop_notif else 'false'))
print('NOTIF_STYLE=' + q(cfg.get('notification_style', 'overlay')))
print('NOTIF_POSITION=' + q(cfg.get('notification_position', 'top-center')))
print('NOTIF_DISMISS=' + q(str(cfg.get('notification_dismiss_seconds', 4))))
print('NOTIF_ALL_SCREENS=' + ('true' if cfg.get('notification_all_screens', True) else 'false'))
print('NOTIF_MARKER=' + q(cfg.get('notification_title_marker', '●')))
print('NOTIF_CLOSE_BUTTON=' + ('true' if cfg.get('notification_close_button', True) else 'false'))
print('NOTIF_STACKING=' + ('true' if cfg.get('notification_stacking', True) else 'false'))
print('SESSION_ID=' + q(session_id))
print('USE_SOUND_EFFECTS_DEVICE=' + q(str(use_sound_effects_device).lower()))
print('LINUX_AUDIO_PLAYER=' + q(linux_audio_player))
print('PEON_SSH_AUDIO_MODE=' + q(str(cfg.get('ssh_audio_mode', 'relay'))))
mn = cfg.get('mobile_notify', {})
mobile_on = bool(mn and mn.get('service') and mn.get('enabled', True))
print('MOBILE_NOTIF=' + ('true' if mobile_on else 'false'))
print('HEADPHONES_ONLY=' + ('true' if headphones_only else 'false'))
print('MEETING_DETECT=' + ('true' if meeting_detect else 'false'))
print('FOCUS_DETECT=' + ('true' if focus_detect else 'false'))
print('FOCUS_DETECT_MODE=' + q(focus_detect_mode))
print('TERMINAL_TAB_TITLE=' + ('true' if terminal_tab_title else 'false'))
print('TMUX_PASSTHROUGH=' + ('true' if tmux_passthrough else 'false'))
print('SUPPRESS_SOUND_WHEN_TAB_FOCUSED=' + ('true' if suppress_sound_when_tab_focused else 'false'))
print('SOUND_FILE=' + q(sound_file))
print('ICON_PATH=' + q(icon_path))
print('TRAINER_SOUND=' + q(trainer_sound))
print('TRAINER_MSG=' + q(trainer_msg))
print('TTS_ENABLED=' + ('true' if tts_enabled else 'false'))
print('TTS_TEXT=' + q(tts_text))
print('TTS_BACKEND=' + q(tts_backend))
print('TTS_VOICE=' + q(tts_voice))
print('TTS_RATE=' + q(str(tts_rate)))
print('TTS_VOLUME=' + q(str(tts_volume)))
print('TTS_MODE=' + q(tts_mode))
print('TRAINER_TTS_TEXT=' + q(trainer_tts_text))
print('TAB_COLOR_RGB=' + q(tab_color_rgb))
# Auto-prune: emit retention days so bash can prune without spawning another python3
_auto_debug = cfg.get('debug', False) or os.environ.get('PEON_DEBUG') == '1'
if _auto_debug:
    print('PEON_AUTO_PRUNE=' + q(str(cfg.get('debug_retention_days', 7))))
PEON_LOCAL_PY_EOF
# Stderr intentionally NOT suppressed: silent failures here masked issue #488
# for multiple releases. Any future exec error will surface in `peon debug`.
# -I (isolated): the script lives in $TMPDIR, and Python otherwise prepends a
# script's own directory to sys.path. That made $TMPDIR an import location on
# every event: Python listed the whole directory at startup (355k leaked
# entries hung every hook call in getdirentries64 and froze the agent waiting
# on it), and a stray json.py or shlex.py there replaced the stdlib module.
# Config arrives through PEON_ENV_* and stdin, which -I leaves alone.
_PEON_PYOUT=$(python3 -I "$_PEON_PY_TMP" <<< "$INPUT")
eval "$_PEON_PYOUT"

# Update the optimization only through an owned, private directory descriptor.
# Directory markers are created atomically with mkdirat: an existing marker
# symlink is never followed or truncated. Unsafe cache paths merely disable the
# optimization and leave the full hook behavior available.
if [ -n "$_PEON_FAST_DIR" ] && [ -n "$_PEON_FAST_SID" ]; then
  python3 -I - "$_PEON_FAST_DIR" "$_PEON_FAST_SID" "${STATUS:-}" <<'PEON_WORKING_MARKER'
import os, stat, sys
root, sid, status = sys.argv[1:]
fds = []
try:
    uid = os.getuid()
    flags = os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW
    # Resolve platform-owned aliases such as /var -> /private/var first, then
    # walk descriptors without following replaceable path components.
    parent, leaf = os.path.split(os.path.abspath(root))
    parent = os.path.realpath(parent)
    fd = os.open(os.path.sep, flags)
    fds.append(fd)
    for part in parent.split(os.path.sep):
        if not part:
            continue
        try:
            os.mkdir(part, 0o700, dir_fd=fd)
        except FileExistsError:
            pass
        child = os.open(part, flags, dir_fd=fd)
        fds.append(child)
        info = os.fstat(child)
        sticky_root = info.st_uid == 0 and info.st_mode & stat.S_ISVTX
        if info.st_uid not in (0, uid) or (info.st_mode & 0o022 and not sticky_root):
            raise PermissionError('unsafe marker parent')
        fd = child
    try:
        os.mkdir(leaf, 0o700, dir_fd=fd)
    except FileExistsError:
        pass
    fd = os.open(leaf, flags, dir_fd=fd)
    fds.append(fd)
    info = os.fstat(fd)
    if info.st_uid != uid or info.st_mode & 0o077:
        raise PermissionError('marker directory must be private')
    # This owned directory attests that the slow path validated this cache.
    # '@' cannot occur in a session ID, so it cannot alias a session marker.
    try:
        os.mkdir('@private', 0o700, dir_fd=fd)
    except FileExistsError:
        pass
    if status == 'working':
        try:
            os.mkdir(sid, 0o700, dir_fd=fd)
        except FileExistsError:
            pass  # no replacement and no following an existing symlink
    else:
        try:
            os.rmdir(sid, dir_fd=fd)
        except FileNotFoundError:
            pass
except (OSError, AttributeError, NotImplementedError):
    pass
finally:
    for fd in reversed(fds):
        os.close(fd)
PEON_WORKING_MARKER
fi

# A cmux workspace's title is set by the user and doesn't have to match cwd/git
# remote, so ask cmux directly when CMUX_WORKSPACE_ID is in the env.
if [ "${PROJECT_FROM_TITLE_OVERRIDE:-false}" != "true" ] && [ -n "${CMUX_WORKSPACE_ID:-}" ] && [ -n "${MSG:-}" ]; then
  _cmux_workspace_field_helper="$(find_bundled_script "cmux-workspace-field.sh")" 2>/dev/null || _cmux_workspace_field_helper=""
  if [ -n "$_cmux_workspace_field_helper" ]; then
    _cmux_title=$(bash "$_cmux_workspace_field_helper" title "$(_cmux_cli_path)" "" "$CMUX_WORKSPACE_ID" 2>/dev/null)
    if [ -n "$_cmux_title" ]; then
      PROJECT="$_cmux_title"
    fi
  fi
fi
if [ -n "${MSG:-}" ] && [ -n "${PROJECT:-}" ]; then
  NOTIFY_PROJECT="$PROJECT"
  if [ "${NOTIFICATION_TITLE_IDE:-false}" = "true" ] && [ -n "${IDE_LABEL:-}" ]; then
    NOTIFY_PROJECT="${PROJECT} - ${IDE_LABEL}"
  fi
fi

# --- Bash-side debug log function for [play] and [notify] phases ---
if [ -n "${_PEON_LOG_FILE:-}" ]; then
  # Detect millisecond timestamp capability once at definition time.
  # GNU date (Linux, Git Bash, WSL) supports %N nanoseconds; BSD date (macOS stock) does not.
  if date '+%Y-%m-%dT%H:%M:%S.%3N' 2>/dev/null | grep -qE '\.[0-9]{3}$'; then
    _peon_log() {
      local phase="$1"; shift
      local ts
      ts=$(date '+%Y-%m-%dT%H:%M:%S.%3N')
      printf '%s [%s] inv=%s %s\n' "$ts" "$phase" "$_PEON_INV_ID" "$*" >> "$_PEON_LOG_FILE" 2>/dev/null
    }
  else
    # Fallback: use python3 for ms (already a dependency). If python3 is
    # unavailable, fall back to .000 (known limitation on stock macOS bash).
    if command -v python3 >/dev/null 2>&1; then
      _peon_log() {
        local phase="$1"; shift
        local ts
        ts=$(python3 -c "import datetime as d;n=d.datetime.now();print(n.strftime('%Y-%m-%dT%H:%M:%S.')+f'{n.microsecond//1000:03d}')")
        printf '%s [%s] inv=%s %s\n' "$ts" "$phase" "$_PEON_INV_ID" "$*" >> "$_PEON_LOG_FILE" 2>/dev/null
      }
    else
      # No ms source available — document as known limitation
      _peon_log() {
        local phase="$1"; shift
        local ts
        ts=$(date '+%Y-%m-%dT%H:%M:%S.000')
        printf '%s [%s] inv=%s %s\n' "$ts" "$phase" "$_PEON_INV_ID" "$*" >> "$_PEON_LOG_FILE" 2>/dev/null
      }
    fi
  fi
else
  _peon_log() { :; }
fi

# Auto-prune old log files in the background if debug is enabled.
# PEON_AUTO_PRUNE is set by the main Python block above — no extra python3 process needed.
if [ -n "${PEON_AUTO_PRUNE:-}" ]; then
  ( _prune_old_logs "$PEON_AUTO_PRUNE" ) &>/dev/null &
fi

# If Python signalled early exit (disabled, agent, unknown event), bail out
if [ "${PEON_EXIT:-true}" = "true" ]; then
  # On session end, kill any lingering overlay popups (macOS only)
  if [ "${EVENT:-}" = "SessionEnd" ] && [ "$PEON_PLATFORM" = "mac" ]; then
    pkill -f "mac-overlay" 2>/dev/null || true
  fi
  # Maintain tab title even on suppressed events (plan mode, unknown events, subagent start).
  # PROJECT is only emitted by paths that should maintain the title; agent/disabled paths omit it.
  if [ "${TERMINAL_TAB_TITLE:-true}" = "true" ] && [ -n "${PROJECT:-}" ] && [ "${EVENT:-}" != "SessionEnd" ]; then
    _peon_title="${NOTIF_MARKER-${MARKER}}${PROJECT}: ${STATUS:-working}"
    [ "${PEON_TEST:-0}" = "1" ] && printf '%s\n' "$_peon_title" > "$PEON_DIR/.tab_title"
    # Target the pane that owns this hook process, not the focused pane (issue #548).
    _peon_early_tty="/dev/tty"
    [ -n "${PEON_ENV_HOOK_TTY:-}" ] && [ -w "/dev/${PEON_ENV_HOOK_TTY}" ] && _peon_early_tty="/dev/${PEON_ENV_HOOK_TTY}"
    { printf '\033]0;%s\007' "$_peon_title" > "$_peon_early_tty"; } 2>/dev/null || true
  fi
  _cmux_update_status_async
  exit 0
fi

# Test-mode flag: evaluated once, used for sync/async dispatch and test observability writes.
_PEON_SYNC=false
[ "${PEON_TEST:-0}" = "1" ] && _PEON_SYNC=true

# Resolve session tty early so _run_sound_and_notify can check tab focus
if [ "${SUPPRESS_SOUND_WHEN_TAB_FOCUSED:-false}" = "true" ]; then
  _resolve_session_tty
fi

# --- Check for updates (SessionStart only, once per day, non-blocking) ---
if [ "$EVENT" = "SessionStart" ]; then
  (
    CHECK_FILE="$PEON_DIR/.last_update_check"
    NOW=$(date +%s)
    LAST_CHECK=0
    [ -f "$CHECK_FILE" ] && LAST_CHECK=$(cat "$CHECK_FILE" 2>/dev/null || echo 0)
    ELAPSED=$((NOW - LAST_CHECK))
    # Only check once per day (86400 seconds)
    if [ "$ELAPSED" -gt 86400 ]; then
      echo "$NOW" > "$CHECK_FILE"
      LOCAL_VERSION=""
      [ -f "$PEON_DIR/VERSION" ] && LOCAL_VERSION=$(cat "$PEON_DIR/VERSION" | tr -d '[:space:]')
      REMOTE_VERSION=$(curl -fsSL --connect-timeout 3 --max-time 5 \
        "https://raw.githubusercontent.com/PeonPing/peon-ping/main/VERSION" 2>/dev/null | tr -d '[:space:]')
      if [ -n "$REMOTE_VERSION" ] && [ -n "$LOCAL_VERSION" ] && [ "$REMOTE_VERSION" != "$LOCAL_VERSION" ]; then
        # Write update notice to a file so we can display it
        echo "$REMOTE_VERSION" > "$PEON_DIR/.update_available"
      else
        rm -f "$PEON_DIR/.update_available"
      fi
    fi
  ) &>/dev/null &
fi

# --- Show update notice (if available, on SessionStart only) ---
if [ "$EVENT" = "SessionStart" ] && [ -f "$PEON_DIR/.update_available" ]; then
  NEW_VER=$(cat "$PEON_DIR/.update_available" 2>/dev/null | tr -d '[:space:]')
  CUR_VER=""
  [ -f "$PEON_DIR/VERSION" ] && CUR_VER=$(cat "$PEON_DIR/VERSION" | tr -d '[:space:]')
  if [ -n "$NEW_VER" ] && [ "$NEW_VER" != "$CUR_VER" ]; then
    echo "peon-ping update available: ${CUR_VER:-?} → $NEW_VER — run: curl -fsSL https://raw.githubusercontent.com/PeonPing/peon-ping/main/install.sh | bash" >&2
  elif [ "$NEW_VER" = "$CUR_VER" ]; then
    rm -f "$PEON_DIR/.update_available"
  fi
fi

# --- Show pause status on SessionStart ---
if [ "$EVENT" = "SessionStart" ] && [ "$PAUSED" = "true" ]; then
  echo "peon-ping: sounds paused — run 'peon resume' or '/peon-ping-toggle' to unpause" >&2
fi

# --- Relay guidance on SessionStart (devcontainer/SSH) ---
# Backgrounded in production to avoid blocking the greeting sound while curl times out.
_relay_guidance() {
  if [ "$PEON_PLATFORM" = "devcontainer" ]; then
    RELAY_HOST="${PEON_RELAY_HOST:-host.docker.internal}"
    RELAY_PORT="${PEON_RELAY_PORT:-19998}"
    if ! curl -sf --connect-timeout 1 --max-time 2 "http://${RELAY_HOST}:${RELAY_PORT}/health" >/dev/null 2>&1; then
      echo "peon-ping: devcontainer detected but audio relay not reachable at ${RELAY_HOST}:${RELAY_PORT}" >&2
      echo "peon-ping: run 'peon relay' on your host machine to enable sounds" >&2
    fi
  elif [ "$PEON_PLATFORM" = "ssh" ]; then
    local _ssh_mode
    _ssh_mode="$(ssh_audio_mode)"
    # In local/auto mode, SSH can play locally without relay.
    [ "$_ssh_mode" = "relay" ] || return 0
    RELAY_HOST="${PEON_RELAY_HOST:-localhost}"
    RELAY_PORT="${PEON_RELAY_PORT:-19998}"
    if ! curl -sf --connect-timeout 1 --max-time 2 "http://${RELAY_HOST}:${RELAY_PORT}/health" >/dev/null 2>&1; then
      echo "peon-ping: SSH session detected but audio relay not reachable at ${RELAY_HOST}:${RELAY_PORT}" >&2
      echo "peon-ping: on your LOCAL machine, run: peon relay" >&2
      echo "peon-ping: then reconnect with: ssh -R 19998:localhost:19998 <host>" >&2
    fi
  fi
}
if [ "$EVENT" = "SessionStart" ] && { [ "$PEON_PLATFORM" = "devcontainer" ] || [ "$PEON_PLATFORM" = "ssh" ]; }; then
  if [ "$_PEON_SYNC" = "true" ]; then
    _relay_guidance
  else
    _relay_guidance &
  fi
fi

# --- Build notification title ---
TITLE="${NOTIF_MARKER-${MARKER}}${PROJECT}: ${STATUS}"
NOTIFY_TITLE="${NOTIFY_PROJECT:-$PROJECT}"

# --- Resolve TTY for escape sequences ---
# Write to /dev/tty so the escape sequence reaches the terminal directly.
# Claude Code captures hook stdout, so plain printf would be swallowed.
# Inside tmux, /dev/tty may not be available from hook subprocesses;
# fall back to the tmux pane's TTY in that case.
_peon_tty=""
# Prefer the ancestor-walked session TTY: it identifies the pane that actually
# owns this hook process. Inside tmux, `display-message` with no -t target
# returns the *active/focused* pane's TTY, which is wrong when the user has
# switched focus to another pane while the agent works (issue #548). Fall back
# to tmux's pane lookup, then to /dev/tty.
if [ -n "${PEON_ENV_HOOK_TTY:-}" ] && [ -w "/dev/${PEON_ENV_HOOK_TTY}" ]; then
  _peon_tty="/dev/${PEON_ENV_HOOK_TTY}"
elif [ -n "${TMUX:-}" ]; then
  _peon_tty=$(tmux display-message -p '#{pane_tty}' 2>/dev/null || true)
fi
if [ -z "$_peon_tty" ]; then
  # Claude Code (and other agents) run hook commands without a controlling
  # terminal, so /dev/tty is unavailable and escape writes silently fail.
  _peon_tty="/dev/tty"
fi
# In test mode the real TTY isn't writable, so redirect escapes to a file the
# BATS suite can read back to assert on what would (or would not) be emitted.
[ "${PEON_TEST:-0}" = "1" ] && _peon_tty="$PEON_DIR/.osc_out"

# Helper: emit a terminal escape sequence (tab title / tab color) to the session TTY.
#
# Inside tmux the escape only fires when tmux_passthrough is enabled (default off),
# in which case it's wrapped in tmux's DCS passthrough so the host terminal (iTerm2,
# Ghostty, etc.) receives it — requires tmux 3.3a+ with `set -g allow-passthrough on`.
# Passthrough is off by default because a tmux client multiplexes many panes/windows
# onto a SINGLE host terminal tab with no per-pane addressing: with multiple Claude
# Code sessions, every hook — including from BACKGROUND panes — would stomp the one
# visible tab on a last-writer-wins basis, so the tab reflects "most recent hook
# anywhere", not any single session. Users with a 1-window-per-tab layout can opt back
# in via "tmux_passthrough": true. Outside tmux (1 tab = 1 session) we always emit.
_peon_esc() {
  if [ -n "${TMUX:-}" ]; then
    [ "${TMUX_PASSTHROUGH:-false}" = "true" ] || return 0
    { printf '\033Ptmux;\033%s\033\\' "$1" > "$_peon_tty"; } 2>/dev/null || true
  else
    { printf '%s' "$1" > "$_peon_tty"; } 2>/dev/null || true
  fi
}

# --- Set tab title via ANSI escape (works in Warp, iTerm2, Terminal.app, etc.) ---
if [ "${TERMINAL_TAB_TITLE:-true}" = "true" ] && [ -n "$TITLE" ]; then
  [ "${PEON_TEST:-0}" = "1" ] && printf '%s\n' "$TITLE" > "$PEON_DIR/.tab_title"
  _peon_esc "$(printf '\033]0;%s\007' "$TITLE")"
fi

# --- Mirror the status into cmux's sidebar pill ---
_cmux_update_status_async

# --- Set iTerm2 tab color (OSC 6) ---
# Detects iTerm2 via ITERM_SESSION_ID (persists inside local tmux where TERM_PROGRAM=tmux)
# or LC_TERMINAL=iTerm2, the only iTerm2 signal that survives SSH — forwarded via the
# LC_* SendEnv whitelist — and tmux, where ITERM_SESSION_ID and TERM_PROGRAM are lost.
# In test mode, write resolved values to files for BATS verification.
if [ "$_PEON_SYNC" = "true" ]; then
  [ -n "$TAB_COLOR_RGB" ] && echo "$TAB_COLOR_RGB" > "$PEON_DIR/.tab_color_rgb"
  [ -n "$ICON_PATH" ] && echo "$ICON_PATH" > "$PEON_DIR/.icon_path"
  echo "${TTS_ENABLED:-false}" > "$PEON_DIR/.tts_enabled"
  echo "${TTS_TEXT:-}" > "$PEON_DIR/.tts_text"
  echo "${TTS_BACKEND:-}" > "$PEON_DIR/.tts_backend"
  echo "${TTS_VOICE:-}" > "$PEON_DIR/.tts_voice"
  echo "${TTS_RATE:-}" > "$PEON_DIR/.tts_rate"
  echo "${TTS_VOLUME:-}" > "$PEON_DIR/.tts_volume"
  echo "${TTS_MODE:-}" > "$PEON_DIR/.tts_mode"
  echo "${TRAINER_TTS_TEXT:-}" > "$PEON_DIR/.trainer_tts_text"
fi
if [ -n "$TAB_COLOR_RGB" ] && { [[ "${TERM_PROGRAM:-}" == "iTerm.app" ]] || [ -n "${ITERM_SESSION_ID:-}" ] || [ "${LC_TERMINAL:-}" = "iTerm2" ]; }; then
  read -r _R _G _B <<< "$TAB_COLOR_RGB"
  _peon_esc "$(printf '\033]6;1;bg;red;brightness;%d\a' "$_R")"
  _peon_esc "$(printf '\033]6;1;bg;green;brightness;%d\a' "$_G")"
  _peon_esc "$(printf '\033]6;1;bg;blue;brightness;%d\a' "$_B")"
fi

_run_sound_and_notify() {
  # Kill stale mac-overlay processes from prior invocations
  if [ "$PEON_PLATFORM" = "mac" ] && command -v pgrep &>/dev/null; then
    local _stale_pids
    _stale_pids=$(pgrep -f "mac-overlay" 2>/dev/null || true)
    if [ -n "$_stale_pids" ]; then
      for _sp in $_stale_pids; do
        local _etime
        _etime=$(ps -o etime= -p "$_sp" 2>/dev/null | sed 's/^[[:space:]]*//' ) || continue
        case "$_etime" in
          *-*|*:*:*) kill "$_sp" 2>/dev/null || true ;;
          *:*)
            local _mins="${_etime%%:*}"
            [ "${_mins:-0}" -gt 0 ] && kill "$_sp" 2>/dev/null || true
            ;;
        esac
      done
    fi
  fi

  local _focused=""  # lazy: empty = not yet checked
  local _in_focus=""  # lazy: empty = not yet checked

  # The checks below each start processes (a CoreAudio query, a Focus file
  # parse, osascript), and most events have nothing to play or show. So run
  # each one only when its answer could change what happens.
  local _would_play=false _would_notify=false
  [ -n "${SOUND_FILE:-}" ] && [ -f "$SOUND_FILE" ] && _would_play=true
  [ "${TTS_ENABLED:-false}" = "true" ] && [ -n "${TTS_TEXT:-}" ] && _would_play=true
  [ -n "${NOTIFY:-}" ] && [ "$PAUSED" != "true" ] && [ "${DESKTOP_NOTIF:-true}" = "true" ] && _would_notify=true

  # --- Shared suppression checks (apply to both sound and TTS) ---
  local _skip_sound=false
  # Check headphones_only: skip sound if enabled but no headphones detected
  if [ "$_would_play" = "true" ] && [ "${HEADPHONES_ONLY:-false}" = "true" ]; then
    detect_headphones || _skip_sound=true
  fi
  # Check meeting_detect: skip sound if in a meeting
  if [ "$_would_play" = "true" ] && [ "$_skip_sound" = "false" ] && [ "${MEETING_DETECT:-false}" = "true" ]; then
    detect_meeting && _skip_sound=true
  fi
  # Check focus_detect: skip sound if a macOS Focus / Do Not Disturb mode is
  # active and the suppression scope covers sound (mode 'all' or 'sound').
  if [ "$_would_play" = "true" ] && [ "$_skip_sound" = "false" ] && [ "${FOCUS_DETECT:-false}" = "true" ] \
     && { [ "${FOCUS_DETECT_MODE:-all}" = "all" ] || [ "${FOCUS_DETECT_MODE:-all}" = "sound" ]; }; then
    [ -z "$_in_focus" ] && { detect_focus && _in_focus=true || _in_focus=false; }
    [ "$_in_focus" = "true" ] && _skip_sound=true
  fi
  # Check suppress_sound_when_tab_focused: skip sound if tab is focused
  if [ "$_would_play" = "true" ] && [ "$_skip_sound" = "false" ] && [ "${SUPPRESS_SOUND_WHEN_TAB_FOCUSED:-false}" = "true" ]; then
    [ -z "$_focused" ] && { terminal_is_focused && _focused=true || _focused=false; }
    [ "$_focused" = "true" ] && _skip_sound=true
  fi

  # --- Play sound and/or TTS based on mode ---
  if [ "$_skip_sound" = "false" ]; then
    # Determine if TTS should fire
    local _do_tts=false
    if [ "${TTS_ENABLED:-false}" = "true" ] && [ -n "${TTS_TEXT:-}" ]; then
      _do_tts=true
    fi

    case "${TTS_MODE:-sound-then-speak}" in
      sound-then-speak)
        [ -n "$SOUND_FILE" ] && [ -f "$SOUND_FILE" ] && play_sound "$SOUND_FILE" "$VOLUME"
        [ "$_do_tts" = "true" ] && speak "$TTS_TEXT"
        ;;
      speak-only)
        if [ "$_do_tts" = "true" ]; then
          speak "$TTS_TEXT"
        else
          [ "${PEON_DEBUG:-0}" = "1" ] && echo "[tts] speak-only mode but TTS unavailable (enabled=${TTS_ENABLED:-false}, text='${TTS_TEXT:-}')" >&2
        fi
        ;;
      speak-then-sound)
        [ "$_do_tts" = "true" ] && speak "$TTS_TEXT"
        [ -n "$SOUND_FILE" ] && [ -f "$SOUND_FILE" ] && play_sound "$SOUND_FILE" "$VOLUME"
        ;;
      *)
        # Unknown mode — fall back to sound-then-speak
        [ -n "$SOUND_FILE" ] && [ -f "$SOUND_FILE" ] && play_sound "$SOUND_FILE" "$VOLUME"
        [ "$_do_tts" = "true" ] && speak "$TTS_TEXT"
        ;;
    esac
  fi

  # --- Smart notification: only when terminal is NOT frontmost ---
  # Focus / Do Not Disturb also suppresses the overlay+notification, which
  # otherwise bypasses Notification Center the same way the sound does, but
  # only when the suppression scope covers notifications (mode 'all' or
  # 'notifications').
  local _focus_block=false
  if [ "$_would_notify" = "true" ] && [ "${FOCUS_DETECT:-false}" = "true" ] \
     && { [ "${FOCUS_DETECT_MODE:-all}" = "all" ] || [ "${FOCUS_DETECT_MODE:-all}" = "notifications" ]; }; then
    [ -z "$_in_focus" ] && { detect_focus && _in_focus=true || _in_focus=false; }
    [ "$_in_focus" = "true" ] && _focus_block=true
  fi
  if [ -n "$NOTIFY" ] && [ "$PAUSED" != "true" ] && [ "${DESKTOP_NOTIF:-true}" = "true" ] && [ "$_focus_block" = "false" ]; then
    local _force_cmux_standard_notify=false
    if [ "$PEON_PLATFORM" = "mac" ] && [ "${NOTIF_STYLE:-overlay}" = "standard" ] && _is_cmux_session; then
      _force_cmux_standard_notify=true
    fi
    [ -z "$_focused" ] && { terminal_is_focused && _focused=true || _focused=false; }
    _peon_log notify "gate event=${EVENT:-} focused=$_focused paused=$PAUSED desktop=${DESKTOP_NOTIF:-true} style=${NOTIF_STYLE:-overlay} cmux_standard=$_force_cmux_standard_notify title=$(printf '%q' "$NOTIFY_TITLE") msg=$(printf '%q' "$MSG")"
    if [ "$_focused" != "true" ] || [ "$_force_cmux_standard_notify" = "true" ]; then
      _peon_log notify "dispatch event=${EVENT:-} focused=$_focused style=${NOTIF_STYLE:-overlay} cmux_standard=$_force_cmux_standard_notify"
      send_notification "$MSG" "$NOTIFY_TITLE" "${NOTIFY_COLOR:-red}" "${ICON_PATH:-}"
    else
      _peon_log notify "suppressed event=${EVENT:-} focused=$_focused style=${NOTIF_STYLE:-overlay}"
    fi
  fi

  # --- Mobile push notification (always sends when configured, regardless of focus) ---
  if [ -n "$NOTIFY" ] && [ "$PAUSED" != "true" ] && [ "${MOBILE_NOTIF:-false}" = "true" ]; then
    send_mobile_notification "$MSG" "$NOTIFY_TITLE" "${NOTIFY_COLOR:-red}"
  fi
}

# In test mode run synchronously; in production background to avoid blocking the IDE
if [ "$_PEON_SYNC" = "true" ]; then
  _run_sound_and_notify
else
  _run_sound_and_notify & disown
fi

# --- Trainer reminder sound (after main sound finishes) ---
# Honor `peon pause` / mute: the trainer is a sound like any other, so it must
# stay silent when PAUSED is set (mirrors the notification guards below). See #528.
if [ -n "${TRAINER_SOUND:-}" ] && [ -f "$TRAINER_SOUND" ] && [ "$PAUSED" != "true" ]; then
  if [ "$_PEON_SYNC" = "true" ]; then
    play_sound "$TRAINER_SOUND" "$VOLUME"
    # Speak trainer TTS text after trainer sound when TTS enabled
    if [ "${TTS_ENABLED:-false}" = "true" ] && [ -n "${TRAINER_TTS_TEXT:-}" ]; then
      speak "$TRAINER_TTS_TEXT"
    fi
  else
    (
      # Wait for the main pack sound to finish before playing trainer sound
      _pidfile="$PEON_DIR/.sound.pid"
      if [ -f "$_pidfile" ]; then
        _main_pid=$(cat "$_pidfile" 2>/dev/null)
        if [ -n "$_main_pid" ] && kill -0 "$_main_pid" 2>/dev/null; then
          # Wait up to 10s for main sound to finish
          _waited=0
          while kill -0 "$_main_pid" 2>/dev/null && [ "$_waited" -lt 100 ]; do
            sleep 0.1
            _waited=$((_waited + 1))
          done
        fi
      fi
      # Wait for main TTS to finish too (prevents overlap in sound-then-speak mode)
      _tts_pidfile="$PEON_DIR/.tts.pid"
      if [ -f "$_tts_pidfile" ]; then
        _tts_pid=$(cat "$_tts_pidfile" 2>/dev/null)
        if [ -n "$_tts_pid" ] && kill -0 "$_tts_pid" 2>/dev/null; then
          _waited=0
          while kill -0 "$_tts_pid" 2>/dev/null && [ "$_waited" -lt 100 ]; do
            sleep 0.1
            _waited=$((_waited + 1))
          done
        fi
      fi
      # Brief pause after main sound/TTS ends for natural spacing
      sleep 0.5
      _trainer_focused=""
      if [ "${SUPPRESS_SOUND_WHEN_TAB_FOCUSED:-false}" = "true" ]; then
        terminal_is_focused && _trainer_focused=true || _trainer_focused=false
        [ "$_trainer_focused" != "true" ] && play_sound "$TRAINER_SOUND" "$VOLUME"
      else
        play_sound "$TRAINER_SOUND" "$VOLUME"
      fi
      # Speak trainer TTS text after trainer sound when TTS enabled
      if [ "${TTS_ENABLED:-false}" = "true" ] && [ -n "${TRAINER_TTS_TEXT:-}" ]; then
        speak "$TRAINER_TTS_TEXT"
      fi
      if [ -n "$NOTIFY" ] && [ "$PAUSED" != "true" ] && [ "${DESKTOP_NOTIF:-true}" = "true" ]; then
        [ -z "$_trainer_focused" ] && { terminal_is_focused && _trainer_focused=true || _trainer_focused=false; }
        [ "$_trainer_focused" != "true" ] && send_notification "Peon Trainer" "${TRAINER_MSG:-Time for reps!}" "blue"
      fi
    ) & disown 2>/dev/null
  fi
fi

exit 0
