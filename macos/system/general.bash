#!/usr/bin/env bash

# 스크롤바 표시 방식
defaults write NSGlobalDomain AppleShowScrollBars -string "WhenScrolling"

# 화면 모드
defaults write NSGlobalDomain AppleInterfaceStyle -string "Dark"

# 새 문서 기본 저장 위치를 로컬 디스크로 지정
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

# 키 반복 속도와 반복 시작 지연
defaults write NSGlobalDomain InitialKeyRepeat -int 30
defaults write NSGlobalDomain KeyRepeat -int 2
