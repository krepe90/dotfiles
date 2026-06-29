#!/usr/bin/env bash

# 스크린샷 파일 형식
defaults write com.apple.screencapture type -string "png"

killall SystemUIServer >/dev/null 2>&1 || true
