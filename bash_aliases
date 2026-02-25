echo "loading .bash_aliases"

# ~/.vim or nvim
alias nv='nvim' # install neovim using brew on macOS

# fzf
alias fvn='nv `fzf`'

# aliases
alias alias-grep='alias | grep'
alias alias-edit='nv ~/.bash_aliases'
alias alias-source='source ~/.bash_aliases'

# config files
alias edit-bashrc='nv ~/.bashrc'
alias edit-bash-profile='nv ~/.bash_profile'
alias source-bashrc='source ~/.bashrc'
alias source-profile='source ~/.bash_profile'
function add-path-tail() {
  set -u
  local current_path=$(pwd)
  echo "append current path to the tail of PATH" \
    "or add following code to ~/.profile_bash"
  echo "PATH=\"\$PATH:$current_path\""
  export PATH="$PATH:$current_path"
  set +u
}
function add-path-head() {
  set -u
  local current_path=$(pwd)
  echo "add current path to the head of PATH" \
    "or add following code to ~/.profile_bash"
  echo "PATH=\"$current_path:\$PATH\""
  export PATH="$current_path:$PATH"
  set +u
}

# navigation
alias ll='ls -aFGhl'
alias ..='cd ../'
alias ...='cd ../../'
alias ....='cd ../../../'
alias c='clear'
alias fcd='cd `find . -type d | fzf`'

# find
alias find-exe='fdfind -t x '
alias ff='find . -type f -name'
alias fjava='find . -type f -name "*.java"'
alias fcpp='find . -type f -name "*.cpp"'
alias fh='find . -type f -name "*.h"'
alias chmodx='chmod +x'
function add-quick-cd() {
  set -u
  alias cd-$1="cd $(pwd)"
  set +u
}

# file transfer
alias scpr='scp -r'

# grep
alias grep='grep --color=auto -In'
alias grepw='grep -Iwr'
alias grep-env='env | grep'
alias grep-alias='alias | grep'
alias grep-history='history | grep'
alias grep-cpp='grep --color=auto -Irn --include=*.cpp'
alias grep-cc='grep --color=auto -Irn --include=*.cc'
alias grep-h='grep --color=auto -Irn --include=*.h'
alias rgrep='grep --color=auto -Irn'
alias rgrep-md='grep --color=auto -Irn --include=*.md'
alias rgrepw='grep --color=auto -Irwn'
# grep cheat sheet
alias cs-grep='echo "
- search by file pattern under a dir

  rg -g "*.suffix" pattern dir

  rgrep --include="*.suffix" pattern dir

"'

# proxy
alias proxy='env | grep proxy'
alias proxy-on='source ~/workspace/bin/proxy-on.sh ; proxy'
alias proxy-off='unset https_proxy; unset http_proxy; unset all_proxy'

# ssh
alias ssh-config-cat='cat ~/.ssh/config'
alias ssh-config-edit='nvim ~/.ssh/config'
alias ssh-pwd='ssh -o PreferredAuthentications=password -o PubkeyAuthentication=no'
alias ssh-publickey='ssh -o PreferredAuthentications=publickey -o PubkeyAuthentication=yes'

# ~/.bash_profile
alias bash-profile-vim='vim ~/.bash_profile'
alias bash-profile-source='source ~/.bash_profile'

# work dirs
alias cd-repo='cd ~/workspace/repo'
alias cd-sdk='cd ~/workspace/sdk'
alias cd-bin='cd ~/workspace/bin'

# tmux
alias tmux-config-vim='vim ~/.tmux.conf'
alias tmux-ns='tmux new-session -s'
alias tmux-a='tmux attach'

# git
alias git-config-vim='vim ~/.gitconfig'
alias g='git'
alias gs='git status'
alias gd='git diff'
alias gds='git diff --stat'
alias gdc='git diff --cached'
alias gdcs='git diff --cached --stat'
alias gac='git add .'
alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit --amend'
alias gckc='git checkout .'
alias gcl='git clean -d -f'
alias gb='git branch'
alias gl='git log'
alias glno='git log --name-only'
alias glol='git log --oneline'
alias gfr='git fetch && git rebase'
alias grb='git rebase'
alias grc='git rebase --continue'
alias gcp='git cherry-pick'
alias gsp='git stash pop'
alias grsa='git restore --stage .'
alias gap='git add -p'
alias gpf='git push -f'
function git-pull-subdir() {
  dir=$(pwd)
  for sub_dir in "$dir"/*/; do
    cd "$sub_dir"
    git status 1>/dev/null 2>&1
    if [[ $? -eq 0 ]]; then
      echo "run git pull in $sub_dir"
      git pull
    fi
    cd $dir
  done
}

# mvn
alias mvn-cc='mvn clean compile'
alias mvn-ccj='mvn clean compile jar:jar'
alias mvn-cp='mvn clean package'
alias mvn-cps='mvn clean package -Dmaven.test.skip=true'
alias mvn-ci='mvn clean install'
alias mvn-cis='mvn clean install -Dmaven.test.skip=true'
alias mvno-cc='mvn -o clean compile'
alias mvno-ccj='mvn -o clean compile jar:jar'
alias mvno-cp='mvn -o clean package'
alias mvno-cps='mvn -o clean package -Dmaven.test.skip=true'
alias mvno-ci='mvn -o clean install'
alias mvno-cis='mvn -o clean install -Dmaven.test.skip=true'

# gradle
alias cd-gradle-repo='cd ~/.gradle/caches/modules-2/files-2.1'

# plantuml
alias plantuml='java -jar ~/workspace/app/binaries/plantuml.jar'

# shell
function touch-exec() {
  if [[ -z $1 ]]; then
    echo "no file name"
    return
  fi
  local file_name="$1"
  if [[ -f $file_name ]]; then
    echo "file $file_name exist"
    return
  fi
  touch $file_name
  chmod +x $file_name
}

function hex-diff() {
  local hex_start="$1"
  local hex_end="$2"
  dec_start=$(printf "%d" "$hex_start")
  dec_end=$(printf "%d" "$hex_end")
  diff=$((dec_end - dec_start))
  echo "decimal diff:" $diff
  hex_diff=$(printf "0x%x\n" "$diff")
  echo "hex diff:" $hex_diff
}

function b2mb() {
  local bytes="$1"
  mb=$((bytes / 1024 / 1024))
  echo "$mb MB"
  exit 0
}

alias hex2dec='printf "%d\n"'
alias dec2hex='printf "0x%x\n"'
alias dev-info-java='java -version; gradle -v; mvn -v'
alias dev-info-cpp='g++ --version; cmake --version'

# cmake
alias cmake-gen='cmake -E make_directory build && cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -S . -B build && cmake -E create_symlink build/compile_commands.json compile_commands.json'
alias cmake-gen-debug='cmake -E make_directory build && cmake -DCMAKE_BUILD_TYPE=Debug -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -S . -B build && cmake -E create_symlink build/compile_commands.json compile_commands.json'
alias cmake-gen-release='cmake -E make_directory build && cmake -DCMAKE_BUILD_TYPE=Release -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -S . -B build && cmake -E create_symlink build/compile_commands.json compile_commands.json'
alias cmake-build='cmake --build build'
alias cmake-build-target='cmake --build build --target '
alias cmake-install='sudo cmake --install build'
