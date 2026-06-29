#!/usr/bin/env bash

# 자동 텍스트 변환 비활성화
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# 스페이스 두 번 입력 시 마침표 자동 입력 비활성화
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
