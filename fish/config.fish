# ─────────────────────────────────────────────────────────────────────────────
#  fish configuration — "dusk" theme
#  Palette: bg #0d0a0f · surface #1f1925 · border #382759 · accent #8a5cf0
#           bright #ba9bff · text #e6dee5 · dim #8c7d8f · faint #615362
#  Prompt: tide (universal vars) · theme: ~/.config/fish/themes/dusk.theme
#  Banner: functions/fish_greeting.fish (disable: set -U dusk_greeting 0)
# ─────────────────────────────────────────────────────────────────────────────

# Extra tools from the Pi agent environment (fd, rg, ...) — keep near the top
fish_add_path "/home/code_smith/.pi/agent/bin"

# ── Environment ──────────────────────────────────────────────────────────────
# Editor
if not set -q EDITOR
    set -gx EDITOR nvim
end
if not set -q VISUAL
    set -gx VISUAL nvim
end

# bat: custom dusk theme (syntax in ~/.config/bat/themes/dusk.tmTheme)
set -gx BAT_THEME dusk

# eza: always show icons + dusk truecolor palette
set -gx EZA_ICONS_AUTO 1
set -gx EZA_COLORS 'reset:di=1;38;2;186;155;255:ex=38;2;158;192;163:fi=38;2;230;222;229:ln=38;2;127;176;197:or=38;2;255;90;76:pi=38;2;222;177;130:so=38;2;186;126;207:bd=38;2;222;177;130:cd=38;2;222;177;130:su=1;38;2;255;90;76:sg=1;38;2;255;90;76:tw=38;2;222;177;130:ow=38;2;222;177;130:st=1;38;2;222;177;130:ur=38;2;158;192;163:uw=38;2;222;177;130:ux=38;2;158;192;163:ue=38;2;158;192;163:gr=38;2;158;192;163:gw=38;2;222;177;130:gx=38;2;158;192;163:tr=38;2;140;125;143:sf=1;38;2;255;90;76:xa=38;2;255;170;40:oc=38;2;140;125;143:sn=38;2;230;222;229:sb=38;2;140;125;143:df=38;2;140;125;143:ds=38;2;140;125;143:uu=38;2;158;192;163:uR=1;38;2;255;170;40:un=38;2;140;125;143:gu=38;2;140;125;143:gR=38;2;255;170;40:gn=38;2;97;83;98:lc=38;2;140;125;143:lm=38;2;140;125;143:ga=38;2;158;192;163:gm=38;2;222;177;130:gd=38;2;255;90;76:gv=38;2;127;176;197:gt=38;2;186;126;207:gi=38;2;97;83;98:gc=38;2;255;90;76:Gm=1;38;2;186;155;255:Go=38;2;186;155;255:Gc=38;2;158;192;163:Gd=38;2;222;177;130:xx=38;2;97;83;98:da=38;2;140;125;143:in=38;2;97;83;98:bl=38;2;97;83;98:hd=1;38;2;186;155;255:lp=38;2;140;125;143:cc=38;2;255;90;76:sp=38;2;230;222;229:mp=38;2;127;176;197:im=38;2;186;126;207:vi=38;2;186;126;207:mu=38;2;127;176;197:lo=38;2;127;176;197:cr=38;2;222;177;130:do=38;2;127;176;197:co=38;2;255;90;76:tm=38;2;97;83;98:cm=38;2;140;125;143:bu=38;2;222;177;130:*.rs=38;2;203;148;91:*.py=38;2;222;177;130:*.pyc=38;2;97;83;98:*.fish=38;2;186;155;255:*.sh=38;2;158;192;163:*.bash=38;2;158;192;163:*.zsh=38;2;158;192;163:*.md=38;2;127;176;197:*.txt=38;2;230;222;229:*.rst=38;2;127;176;197:*.toml=38;2;186;126;207:*.yaml=38;2;186;126;207:*.yml=38;2;186;126;207:*.json=38;2;186;155;255:*.js=38;2;222;177;130:*.mjs=38;2;222;177;130:*.ts=38;2;127;176;197:*.tsx=38;2;127;176;197:*.jsx=38;2;222;177;130:*.go=38;2;127;176;197:*.c=38;2;135;153;207:*.h=38;2;135;153;207:*.cpp=38;2;135;153;207:*.hpp=38;2;135;153;207:*.cc=38;2;135;153;207:*.html=38;2;203;148;91:*.css=38;2;135;153;207:*.scss=38;2;186;126;207:*.zip=38;2;255;90;76:*.gz=38;2;255;90;76:*.xz=38;2;255;90;76:*.tar=38;2;255;90;76:*.zst=38;2;255;90;76:*.7z=38;2;255;90;76:*.rar=38;2;255;90;76:*.png=38;2;186;126;207:*.jpg=38;2;186;126;207:*.jpeg=38;2;186;126;207:*.webp=38;2;186;126;207:*.svg=38;2;186;126;207:*.gif=38;2;186;126;207:*.pdf=38;2;255;90;76:*.lock=38;2;97;83;98:*.log=38;2;140;125;143:*.mp3=38;2;127;176;197:*.flac=38;2;127;176;197:*.wav=38;2;127;176;197:*.ogg=38;2;127;176;197:*.mp4=38;2;186;126;207:*.mkv=38;2;186;126;207:*.webm=38;2;186;126;207:*.mov=38;2;186;126;207:*.db=38;2;203;148;91:*.sqlite=38;2;203;148;91'

if status is-interactive
    # ── Theme (fish 4.3+: per-session; file in ~/.config/fish/themes/) ───────
    # dvtm cannot report terminal colors; use the dark variant there only.
    if set -q DVTM
        fish_config theme choose dusk --color-theme=dark
    else
        fish_config theme choose dusk
    end

    # ── Jump around ──────────────────────────────────────────────────────────
    # zoxide: `z <partial-dir>` jumps to frecent directories, `zi` is interactive
    zoxide init fish | source

    # ── eza / bat aliases ────────────────────────────────────────────────────
    alias ls='eza --icons --group-directories-first'
    alias ll='eza -lh --icons --group-directories-first'
    alias la='eza -lah --icons --group-directories-first'
    alias l='eza -1 --icons --group-directories-first'
    alias lt='eza --tree --level=2 --icons --git-ignore'
    alias cat='bat --style=plain --paging=never'

    # ── Abbreviations ────────────────────────────────────────────────────────
    # Parent-directory shortcuts: typing `..` + space/enter expands to `cd ..`
    abbr --add dotdot --regex '^\.\.$' 'cd ..'
    abbr --add dotdotdot --regex '^\.\.\.$' 'cd ../..'
    abbr --add dotdotdotdot --regex '^\.\.\.\.$' 'cd ../../..'

    # Git
    abbr --add gs 'git status'
    abbr --add ga 'git add'
    abbr --add gc 'git commit'
    abbr --add gcm 'git commit -m'
    abbr --add gp 'git push'
    abbr --add gl 'git pull'
    abbr --add gf 'git fetch'
    abbr --add gd 'git diff'
    abbr --add gds 'git diff --staged'
    abbr --add gco 'git checkout'
    abbr --add gb 'git branch'
    abbr --add grs 'git restore'
    abbr --add gss 'git stash'
    abbr --add glog 'git log --oneline --graph --decorate'

    # ── fzf (key bindings come from the fzf.fish plugin) ─────────────────────
    set -gx FZF_DEFAULT_OPTS "\
--color=bg+:#1f1925,bg:#0d0a0f,spinner:#ba9bff,hl:#ffaa28 \
--color=fg:#e6dee5,header:#9ec0a3,info:#8c7d8f,pointer:#ba9bff,marker:#7fb0c5 \
--color=fg+:#ffffff,prompt:#ba9bff,hl+:#ffaa28 \
--color=border:#382759,separator:#382759,scrollbar:#52378b,label:#8c7d8f \
--color=query:#e6dee5,disabled:#615362,preview-bg:#151019,preview-fg:#e6dee5 \
--height=80% --layout=reverse --border=rounded --info=inline-right \
--prompt=' ❯ ' --pointer='▶' --marker='✓' --separator='─' \
--preview-window=border-rounded,wrap"

    # fzf.fish plugin previews: bat for files, eza tree for directories
    set -g fzf_preview_file_cmd 'bat --style=numbers,changes --color=always'
    set -g fzf_preview_dir_cmd 'eza --tree --level=2 --icons=always --color=always'

    # ── man pages (fish-colored-man plugin) ─────────────────────────────────
    set -g man_bold ba9bff
    set -g man_underline 7fb0c5
    set -g man_standout ffaa28
    set -g man_blink ff5a4c
end

# local binaries
fish_add_path -g ~/.local/bin

# Auto-start truecolor dvtm in st terminals only when its wrapper exists.
# Direct-color terminfo is installed in ~/.terminfo and passed to child apps.
# dvtm sets DVTM and its own TERM, preventing recursive launches.
# urxvt and other terminals are unaffected.
if status is-interactive; and test "$TERM" = st-256color; and not set -q DVTM; and test -x "$HOME/.local/bin/dvtm-truecolor"
    exec env TERM=dvtm-xterm-direct COLORTERM=truecolor DVTM_TERM=dvtm-xterm-direct "$HOME/.local/bin/dvtm-truecolor"
end
