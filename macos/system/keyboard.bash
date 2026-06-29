#!/usr/bin/env bash

# 기능키 열 동작 방식: 밝기, 음량, 미디어 키 우선
# F1/F2 같은 표준 기능키는 Fn 키와 함께 사용
defaults write com.apple.HIToolbox AppleFnUsageType -int 2
defaults write NSGlobalDomain com.apple.keyboard.fnState -bool false

# Tab/Shift-Tab으로 UI 컨트롤 포커스 이동 비활성화
defaults write NSGlobalDomain AppleKeyboardUIMode -int 0
