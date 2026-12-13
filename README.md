# dotfiles

개인용 각종 설정 모음집

## init

```bash
cd ~/
git clone https://github.com/krepe90/dotfiles.git
```

## 연결 방식

관리 도구 없이 파일 성격에 따라 세 가지 방식만 쓴다.

- **wrapper / include**: 다른 프로그램이 홈 파일에 내용을 덧붙이는 경우
  (셸 rc, gitconfig). 홈 파일은 dotfiles를 불러오는 한 줄 + 머신별 설정만 둔다.
- **sync 스크립트**: 프로그램이 설정 파일 자체를 고쳐 쓰는데 include 기능이 없는
  경우 (Claude Code, Codex). 홈 파일은 일반 파일이고 `sync.py`가
  저장소 기본값으로 다시 만든다.
- **symlink**: 그 외 순수 설정 파일. `ln -sfn <source> <target>` 사용.

주의: target이 실제 디렉터리이면 `ln -sfn`도 그 디렉터리 안에 링크를 만들 수
있다. 기존 대상이 dotfiles 링크인지 먼저 확인하고, 일반 파일/디렉터리이면
백업하거나 삭제한 뒤 실행한다.

## shell

zsh가 기본, bash는 보조(원격 서버 등). 프레임워크(oh-my-zsh) 없이 쓴다.

```text
sh/env.sh        # 로그인 셸 환경변수, Homebrew, PATH (POSIX sh)
sh/aliases.sh    # 공통 alias
sh/functions.sh  # 공통 함수
zsh/.zprofile    # env.sh 로드
zsh/.zshrc       # 옵션, 히스토리, 자동완성, 키 바인딩, 프롬프트
bash/.bash_profile  # env.sh 로드 후 .bashrc 로드
bash/.bashrc        # 히스토리, 자동완성, 프롬프트
```

**profile과 rc의 역할 구분**

| 파일 | 언제 읽나 | 무엇을 두나 |
|---|---|---|
| `.zprofile` / `.bash_profile` | 로그인 셸 시작 시 1회 | 환경변수, PATH (`sh/env.sh`) — export되어 자식 프로세스가 물려받음 |
| `.zshrc` / `.bashrc` | 인터랙티브 셸마다 | 옵션, 히스토리, 자동완성, 키, alias, 함수, 프롬프트 — 상속되지 않음 |

macOS 터미널(Ghostty 포함)은 로그인 셸로 시작하므로 `/etc/zprofile`(path_helper)
→ `.zprofile` → `.zshrc` 순서로 둘 다 읽는다. 셸 안에서 다시 `zsh`를 띄우면
`.zshrc`만 읽고 환경은 부모에게서 물려받는다. bash는 로그인 셸이 `.bashrc`를
자동으로 읽지 않으므로 `.bash_profile`이 직접 불러온다.

홈 파일은 wrapper로 둔다. OrbStack, JetBrains Toolbox 등이 자동으로 추가하는
줄은 wrapper 아래에 그대로 남는다.

```bash
echo '. "$HOME/dotfiles/zsh/.zprofile"'     > "$HOME/.zprofile"
echo '. "$HOME/dotfiles/zsh/.zshrc"'        > "$HOME/.zshrc"
echo '. "$HOME/dotfiles/bash/.bash_profile"' > "$HOME/.bash_profile"
echo '. "$HOME/dotfiles/bash/.bashrc"'      > "$HOME/.bashrc"
```

(기존 파일이 있으면 덮어쓰기 전에 머신별 내용을 확인할 것)

### prompt (starship)

bash/zsh 공통 프롬프트. 설치되어 있지 않으면 각 rc의 기본 프롬프트를 쓴다.

```bash
mkdir -p "$HOME/.config"
ln -sfn "$HOME/dotfiles/starship/starship.toml" "$HOME/.config/starship.toml"
```

## git

아래 내용을 `~/.gitconfig` 파일에 추가
(credential 및 gpg 등의 설정은 각 환경별로 각자 설정하기)

```
[include]
    path = ~/dotfiles/git/.gitconfig
```

전역 ignore 파일:

```bash
ln -sfn "$HOME/dotfiles/git/.gitignore" "$HOME/.gitignore"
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
ln -sfn "$HOME/dotfiles/vim/.vimrc" "$HOME/.vimrc"
```

## Firefox

```bash
bash ~/dotfiles/firefox/init.sh
```

## Claude Code / Codex 설정

두 프로그램 모두 사용자 설정 파일에 머신 상태를 직접 쓰고(`/model`, auto mode
설정, 프로젝트 신뢰 목록 등) 다른 파일을 불러오는 기능이 없다. 그래서 symlink
대신 저장소 파일을 기본값으로 홈 파일을 다시 만든다.

| 저장소 (공통 기본값) | 홈 (일반 파일) | 머신 전용으로 유지되는 키 |
|---|---|---|
| `claude/settings.json` | `~/.claude/settings.json` | `autoMode` |
| `codex/config.toml` | `~/.codex/config.toml` | `[projects.*]`, `[tui.model_availability_nux]` |

```bash
./sync.py          # 파일별 diff를 보여주고 확인 후 씀
./sync.py --check  # diff만 보여줌 (바뀔 게 있으면 exit 1)
./sync.py --yes    # 묻지 않고 씀
```

- `git pull` 뒤에 실행한다. 처음 실행하면 기존 symlink가 일반 파일로 바뀐다.
- 머신 전용 키 외의 값은 저장소 값으로 덮어쓴다. 이 머신에서 바꾼 값(예:
  `/model`)을 남기려면 diff를 보고 저장소에 먼저 옮긴다.
- 이전 홈 파일은 `<파일>.bak`으로 남는다.
- 머신 전용 키 목록은 스크립트 상단의 `CLAUDE_KEEP` / `CODEX_KEEP`.
- PEP 723 스크립트라 `uv`로 실행된다 (python 3.12+를 uv가 맞춰 줌). uv 없이 `python3 sync.py`도 되지만 3.12 이상이어야 한다.

## Claude Code

### slash commands

[Claude Code: Custom slash commands](https://docs.anthropic.com/en/docs/claude-code/slash-commands#custom-slash-commands)

```bash
# claude code 내에서 `/{command}` 혹은 `/c:{command}` 형태로 사용 가능
# c는 common의 c (별로같기도...)
mkdir -p "$HOME/.claude/commands"
ln -sfn "$HOME/dotfiles/claude/commands" "$HOME/.claude/commands/c"
```

## mise

```bash
curl https://mise.run | sh
```

```bash
mise trust
mkdir -p "$HOME/.config/mise"
ln -sfn "$HOME/dotfiles/mise/config.toml" "$HOME/.config/mise/config.toml"
mise i
```

## ghostty

```bash
mkdir -p "$HOME/.config/ghostty"
ln -sfn "$HOME/dotfiles/ghostty/config" "$HOME/.config/ghostty/config"
```
