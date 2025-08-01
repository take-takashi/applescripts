#!/bin/bash

TRIGGER_DIR="$HOME/Library/Mobile Documents/com~apple~CloudDocs/TriggerTailscale"
SCRIPT_PATH="$(pwd)/trigger_tailscale.scpt"

# フォルダがなければ作成
if [ ! -d "$TRIGGER_DIR" ]; then
    echo "フォルダが存在しません。作成します: $TRIGGER_DIR"
    mkdir -p "$TRIGGER_DIR"
fi

# スクリプトの存在チェック
if [ ! -f "$SCRIPT_PATH" ]; then
    echo "Error: スクリプトが存在しません: $SCRIPT_PATH"
    exit 1
fi

# AppleScriptでアタッチ状況を確認・解除・再アタッチ
osascript <<EOF
set posixFolderPath to "$(echo "$TRIGGER_DIR")"
set posixScriptPath to "$(echo "$SCRIPT_PATH")"

tell application "System Events"
    if not folder actions enabled then
        set folder actions enabled to true
    end if

    set theFolder to posixFolderPath as POSIX file
    set theScript to posixScriptPath as POSIX file

    -- Check and delete existing folder action
    repeat with fa in folder actions
        try
            if POSIX path of (path of folder of fa) = posixFolderPath then
                delete fa
            end if
        end try
    end repeat

    try
        attach action to folder theFolder using theScript
    on error errMsg number errNum
        display dialog "エラー: " & errMsg & " (" & errNum & ")"
    end try
end tell
EOF