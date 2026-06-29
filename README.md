# dotfiles

개인용 각종 설정 모음집

## init

```bash
cd ~/
git clone https://github.com/krepe90/dotfiles.git
```

## shell

공통 설정은 `sh/` 아래에 두고, bash/zsh별 초기화 파일에서 source한다.

```text
sh/env.sh        # 공통 환경변수
sh/aliases.sh    # 공통 alias
sh/functions.sh  # 공통 함수
```

### bash

```bash
echo '. "$HOME/dotfiles/bash/.bash_profile"' >> "$HOME/.bash_profile"
```

### zsh

```bash
ln -s "$HOME/dotfiles/zsh/.zprofile" "$HOME/.zprofile"
ln -s "$HOME/dotfiles/zsh/.zshrc" "$HOME/.zshrc"
```

## git

아래 내용을 `~/.gitconfig` 파일에 추가
(credential 및 gpg 등의 설정은 각 환경별로 각자 설정하기)

```
[include]
    path = ~/dotfiles/git/.gitconfig
```

## brew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

eval "$(/opt/homebrew/bin/brew shellenv)"

brew bundle --file ~/dotfiles/brew/Brewfile
brew bundle check --file ~/dotfiles/brew/Brewfile --verbose
```

## macOS system defaults

macOS 시스템 기본 설정은 `macos/system.bash`에서 적용한다. 각 설정은
`macos/system/` 아래에 영역별로 분리한다.

```text
macos/system/general.bash          # 화면 모드, 스크롤바, 문서 저장 위치, 키 반복
macos/system/dock.bash             # Dock 크기, 위치, 최소화 효과, 자동 숨김
macos/system/finder.bash           # Finder 시작 경로, 표시 항목, 숨김 파일, .DS_Store
macos/system/input.bash            # 자동 대문자, 스마트 따옴표, 맞춤법, 마침표 자동 입력
macos/system/keyboard.bash         # 기능키 열, UI 컨트롤 키보드 포커스
macos/system/mission-control.bash  # 핫 코너
macos/system/screenshots.bash      # 스크린샷 파일 형식
macos/system/trackpad.bash         # 트랙패드 후보 설정, 기본 적용 제외
```

실행:

```bash
bash ~/dotfiles/macos/system.bash
```

## vim

```bash
ln -s ~/dotfiles/vim/.vimrc ~/.vimrc
```

## Firefox

```bash
cd ~/Library/Application Support/Firefox/Profiles/{여기에 프로필 입력}/chrome
ln -s $HOME/dotfiles/firefox/userChrome.css ./userChrome.css
```

## Claude Code

### settings

```bash
# claude code 설정 파일 symlink로 추가
ln -s ~/dotfiles/claude/settings.json ~/.claude/settings.json
```

### slash commands

[Claude Code: Custom slash commands](https://docs.anthropic.com/en/docs/claude-code/slash-commands#custom-slash-commands)

```bash
# 자주 사용하는 명령어 symlink로 추가
# claude code 내에서 `/{command}` 혹은 `/c:{command}` 형태로 사용 가능
# c는 common의 c (별로같기도...)
ln -s ~/dotfiles/claude/commands ~/.claude/commands/c
```

## mise

```bash
curl https://mise.run | sh
```

```bash
mise trust
mkdir -p ~/.config/mise
ln -s ~/dotfiles/mise/config.toml ~/.config/mise/config.toml
mise i
```

## ghostty

```bash
mkdir -p ~/.config/ghostty
ln -s ~/dotfiles/ghostty/config ~/.config/ghostty/config
```
