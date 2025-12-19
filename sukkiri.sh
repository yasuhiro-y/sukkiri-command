#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Sukkiri
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🧹
# @raycast.packageName Cleanup

# Documentation:
# @raycast.description Close all apps except Raycast/Finder and clean desktop.

# ------------------------------------------------
# 1. デスクトップのファイルをゴミ箱へ
# ------------------------------------------------
osascript -e '
tell application "Finder"
    try
        delete (every item of folder "Desktop" of home)
    on error
        -- エラー無視
    end try
end tell
'

# ------------------------------------------------
# 2. 指定したアプリ以外をすべて終了
# ------------------------------------------------
osascript -e '
-- 【重要】ここに閉じたくないアプリを追加できます
set safeApps to {"Raycast"}

tell application "System Events"
    set visibleApps to name of every application process whose visible is true
end tell

repeat with appName in visibleApps
    set appNameStr to appName as string -- 文字列として確実に認識させる
    
    if safeApps does not contain appNameStr then
        try
            tell application appNameStr to quit
        end try
    end if
end repeat
'

echo "Desktop cleaned & Apps closed (Safely). 🍵"