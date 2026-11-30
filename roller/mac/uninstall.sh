#!/bin/bash
pkill -x ThumbRoller 2>/dev/null || true
osascript -e 'tell application "System Events" to if exists login item "ThumbRoller" then delete login item "ThumbRoller"' >/dev/null 2>&1 || true
rm -rf "$HOME/Applications/ThumbRoller.app"
echo "썸네일 뽑기 메뉴 막대 앱을 지웠어요."
