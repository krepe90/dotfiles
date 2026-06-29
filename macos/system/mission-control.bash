#!/usr/bin/env bash

# 핫 코너 설정
# wvous 값: 1 비활성, 2 Mission Control, 12 알림 센터
defaults write com.apple.dock wvous-tr-corner -int 12
defaults write com.apple.dock wvous-tr-modifier -int 0
defaults write com.apple.dock wvous-bl-corner -int 1
defaults write com.apple.dock wvous-bl-modifier -int 0
defaults write com.apple.dock wvous-br-corner -int 2
defaults write com.apple.dock wvous-br-modifier -int 0

killall Dock >/dev/null 2>&1 || true
