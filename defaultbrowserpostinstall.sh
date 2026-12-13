#!/bin/bash
# Installs: browser-check binary, Dock swap script, and a per-user LaunchAgent
# that makes Chrome the default browser and replaces Safari in the Dock.
# Must run as root. Save with LF (Unix) line endings.
set -euo pipefail

mkdir -p /Library/Scripts

# 1. Default-browser checker (prints the .app name that opens https:// links)
base64 --decode << 'PAYLOAD' | gunzip > /Library/Scripts/check-default-browser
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
P82u3XPFypmvSLe/+LB+8f4X61ql75hRAQA=
PAYLOAD
chmod 755 /Library/Scripts/check-default-browser
xattr -d com.apple.quarantine /Library/Scripts/check-default-browser 2>/dev/null || true

# 2. Dock script
cat << 'EOF' > /Library/Scripts/browserdock.py
import os, plistlib, subprocess
CHROME = "/Applications/Google Chrome.app"
if not os.path.isdir(CHROME):
    raise SystemExit("Google Chrome isn't in /Applications - nothing changed.")

p = plistlib.loads(subprocess.check_output(["defaults", "export", "com.apple.dock", "-"]))
if "persistent-apps" not in p:
    # Brand-new account: the Dock hasn't written its defaults yet. Writing now
    # would leave the user with a Dock containing only Chrome. Try next login.
    raise SystemExit("Dock not initialised yet - skipping this login.")
apps = p["persistent-apps"]
url = "file:///Applications/Google%20Chrome.app/"

def td(a): return a.get("tile-data", {})
def is_chrome(a):
    return (td(a).get("bundle-identifier") == "com.google.Chrome"
            or td(a).get("file-label") == "Google Chrome"
            or td(a).get("file-data", {}).get("_CFURLString") == url)
def is_safari(a):
    return td(a).get("bundle-identifier") == "com.apple.Safari" or td(a).get("file-label") == "Safari"

chrome_tile = {"tile-type": "file-tile", "tile-data": {
    "file-label": "Google Chrome", "bundle-identifier": "com.google.Chrome", "file-type": 41,
    "file-data": {"_CFURLString": url, "_CFURLStringType": 15}}}

has_chrome = any(is_chrome(a) for a in apps)
new_apps = []
for a in apps:
    if is_safari(a):
        if not has_chrome:
            new_apps.append(chrome_tile)
            has_chrome = True
        continue
    new_apps.append(a)
if not has_chrome:
    new_apps.append(chrome_tile)

if new_apps != apps:
    p["persistent-apps"] = new_apps
    subprocess.run(["defaults", "import", "com.apple.dock", "-"], input=plistlib.dumps(p), check=True)
    subprocess.run(["killall", "Dock"], check=True)
    print("Dock updated.")
else:
    print("Nothing to change.")
EOF
chmod 644 /Library/Scripts/browserdock.py

# 3. Per-login script
cat << 'EOF' > /Library/Scripts/setdefaultbrowser.sh
#!/bin/bash
mkdir -p ~/Library/Logs
exec >> ~/Library/Logs/escg_defaultbrowser.out.log 2>> ~/Library/Logs/escg_defaultbrowser.err.log
echo "=== $(date) ==="

# Wait (up to 60s) for this user's Dock to start, then give it a moment to
# finish loading its preferences before we read or change them.
for i in $(seq 1 60); do
    /usr/bin/pgrep -x -u "$(id -u)" Dock >/dev/null && break
    sleep 1
done
if ! /usr/bin/pgrep -x -u "$(id -u)" Dock >/dev/null; then
    echo "Dock not running after 60s - skipping this login."
    exit 0
fi
sleep 5

# Pick a real Python. /usr/bin/python3 is only a stub until the Command Line
# Tools are installed, and calling it pops an "install developer tools" dialog.
PY=""
for c in /usr/local/bin/managed_python3 \
         /Library/ManagedFrameworks/Python/Python3.framework/Versions/Current/bin/python3; do
    [ -x "$c" ] && PY="$c" && break
done
if [ -z "$PY" ] && /usr/bin/xcode-select -p >/dev/null 2>&1; then PY=/usr/bin/python3; fi
if [ -n "$PY" ]; then
    "$PY" /Library/Scripts/browserdock.py
else
    echo "No usable python3 - skipped Dock change."
fi

SETTER=/opt/macadmins/bin/default-browser
browser=$(/Library/Scripts/check-default-browser)
echo "Current default: $browser"
if [ "$browser" = "Safari.app" ]; then
    if [ ! -x "$SETTER" ]; then
        echo "$SETTER not installed - can't change default browser."
        exit 0
    fi
    # Ask once; macOS shows a confirmation dialog. Then wait for the answer
    # instead of re-triggering the dialog every 10 seconds.
    "$SETTER" --identifier com.google.Chrome
    for i in $(seq 1 12); do
        sleep 10
        browser=$(/Library/Scripts/check-default-browser)
        [ "$browser" != "Safari.app" ] && break
    done
    echo "Default after prompt: $browser"
fi
exit 0
EOF
chmod 755 /Library/Scripts/setdefaultbrowser.sh

# 4. LaunchAgent
cat << 'EOF' > /Library/LaunchAgents/escg.defaultbrowser.plist
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
  <dict>
    <key>Label</key>
    <string>escg.defaultbrowser</string>
    <key>ProgramArguments</key>
    <array>
      <string>/Library/Scripts/setdefaultbrowser.sh</string>
    </array>
    <key>LimitLoadToSessionType</key>
    <string>Aqua</string>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <false/>
  </dict>
</plist>
EOF
chown root:wheel /Library/LaunchAgents/escg.defaultbrowser.plist
chmod 644 /Library/LaunchAgents/escg.defaultbrowser.plist

# 5. Default browser for accounts created from now on (user template).
#    Needs Full Disk Access (MDM usually has it). If this fails, the
#    install carries on and the LaunchAgent still handles those users.
TPL_PREFS="/Library/User Template/Non_localized/Library/Preferences"
LS_DIR="$TPL_PREFS/com.apple.LaunchServices"
LS_PLIST="$LS_DIR/com.apple.launchservices.secure.plist"
if mkdir -p "$LS_DIR" 2>/dev/null && cat > "$LS_PLIST" 2>/dev/null << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>LSHandlers</key>
  <array>
    <dict>
      <key>LSHandlerURLScheme</key><string>http</string>
      <key>LSHandlerRoleAll</key><string>com.google.chrome</string>
      <key>LSHandlerPreferredVersions</key><dict><key>LSHandlerRoleAll</key><string>-</string></dict>
    </dict>
    <dict>
      <key>LSHandlerURLScheme</key><string>https</string>
      <key>LSHandlerRoleAll</key><string>com.google.chrome</string>
      <key>LSHandlerPreferredVersions</key><dict><key>LSHandlerRoleAll</key><string>-</string></dict>
    </dict>
    <dict>
      <key>LSHandlerContentType</key><string>public.html</string>
      <key>LSHandlerRoleAll</key><string>com.google.chrome</string>
      <key>LSHandlerPreferredVersions</key><dict><key>LSHandlerRoleAll</key><string>-</string></dict>
    </dict>
    <dict>
      <key>LSHandlerContentType</key><string>public.xhtml</string>
      <key>LSHandlerRoleAll</key><string>com.google.chrome</string>
      <key>LSHandlerPreferredVersions</key><dict><key>LSHandlerRoleAll</key><string>-</string></dict>
    </dict>
  </array>
</dict>
</plist>
EOF
then
    chown -R root:wheel "$LS_DIR"
    chmod 755 "$LS_DIR"
    chmod 644 "$LS_PLIST"
    /usr/bin/plutil -lint "$LS_PLIST" >/dev/null && echo "User template: Chrome set as default browser for new accounts."
else
    echo "WARNING: couldn't write to the user template (needs Full Disk Access). New accounts will be handled by the LaunchAgent instead." >&2
fi

# 6. Start it now for whoever is logged in (otherwise it waits for next login)
user=$(stat -f %Su /dev/console)
if [ -n "$user" ] && [ "$user" != "root" ] && [ "$user" != "loginwindow" ]; then
    uid=$(id -u "$user")
    launchctl bootout "gui/$uid/escg.defaultbrowser" 2>/dev/null || true
    launchctl bootstrap "gui/$uid" /Library/LaunchAgents/escg.defaultbrowser.plist || true
fi
exit 0
