on adding folder items to this_folder after receiving added_items
    repeat with i from 1 to number of items in added_items
        set this_item to item i of added_items
        tell application "System Events"
            set theName to name of (this_item as alias)
        end tell

        if theName is equal to "on.txt" then
            do shell script "screen -dmS tailscale sudo /opt/homebrew/bin/tailscaled"
        else if theName is equal to "off.txt" then
            do shell script "screen -S tailscale -X quit"
        end if
    end repeat
end adding folder items to