#!/usr/bin/env bash

# Dock 아이콘 크기와 위치
defaults write com.apple.dock tilesize -int 44
defaults write com.apple.dock orientation -string "bottom"
defaults write com.apple.dock mineffect -string "scale"

# Dock 자동 숨김, 최근 사용 앱 숨김
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock show-recents -bool false

killall Dock >/dev/null 2>&1 || true
