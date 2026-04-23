#!/bin/bash

# ===========================================
# Niri Dotfiles Installer
# ===========================================

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

echo "==========================================="
echo "Niri Dotfiles Installer"
echo "==========================================="
echo ""

backup_and_link() {
    local src="$1"
    local dest="$2"
    local name="$3"
    
    if [ -e "$dest" ] || [ -L "$dest" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "📦 Backing up $name..."
        cp -r "$dest" "$BACKUP_DIR/" 2>/dev/null || true
        rm -rf "$dest"
    fi
    
    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
    echo "✅ $name installed"
}

install_config() {
    local config_dir="$DOTFILES_DIR/$1"
    local config_name="$1"
    
    if [ ! -d "$config_dir" ]; then
        echo "⚠️  Config $config_name not found, skipping"
        return
    fi
    
    echo ""
    echo "━━━ Installing $config_name ━━━"
    
    for file in "$config_dir"/*; do
        if [ -f "$file" ]; then
            local filename=$(basename "$file")
            local dest="$HOME/.config/$config_name/$filename"
            backup_and_link "$file" "$dest" "$config_name/$filename"
        fi
    done
}

install_fastfetch() {
    local config_dir="$DOTFILES_DIR/fastfetch"
    local dest_dir="$HOME/.config/fastfetch"
    
    if [ ! -d "$config_dir" ]; then
        echo "⚠️  Config fastfetch not found, skipping"
        return
    fi
    
    echo ""
    echo "━━━ Installing fastfetch ━━━"
    
    mkdir -p "$dest_dir"
    
    if [ -e "$dest_dir" ] || [ -L "$dest_dir" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "📦 Backing up fastfetch..."
        cp -r "$dest_dir" "$BACKUP_DIR/" 2>/dev/null || true
        rm -rf "$dest_dir"
    fi
    
    mkdir -p "$dest_dir"
    
    if [ "$IS_EOS" = "yes" ]; then
        ln -s "$config_dir/config.jsonc" "$dest_dir/config.jsonc"
        ln -s "$config_dir/logo.txt" "$dest_dir/logo.txt"
        echo "✅ fastfetch installed (with EndeavourOS logo)"
    else
        ln -s "$config_dir/config-generic.jsonc" "$dest_dir/config.jsonc"
        echo "✅ fastfetch installed (auto logo)"
    fi
}

check_deps() {
    echo "🔍 Checking dependencies..."
    
    local deps=("niri" "waybar" "fuzzel" "foot" "fastfetch")
    local missing=()
    
    for dep in "${deps[@]}"; do
        if ! command -v "$dep" &> /dev/null; then
            missing+=("$dep")
        fi
    done
    
    if [ ${#missing[@]} -ne 0 ]; then
        echo "⚠️  Not found: ${missing[*]}"
        echo "   Install them before running this script"
        echo ""
    else
        echo "✅ All dependencies installed"
    fi
}

main() {
    echo ""
    echo "Dotfiles directory: $DOTFILES_DIR"
    echo "Backup directory: $BACKUP_DIR"
    echo ""
    
    read -p "Is this EndeavourOS? (y/n): " -r
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        IS_EOS="yes"
    else
        IS_EOS="no"
    fi
    echo ""
    
    check_deps
    
    install_config "niri"
    install_config "waybar"
    install_config "fuzzel"
    install_config "foot"
    install_fastfetch
    
    if [ -f "$DOTFILES_DIR/niri/space.png" ]; then
        mkdir -p "$HOME/.config/niri"
        cp "$DOTFILES_DIR/niri/space.png" "$HOME/.config/niri/space.png"
        echo "✅ Wallpaper space.png copied"
    fi
    
    echo ""
    echo "==========================================="
    echo "✅ Installation complete!"
    echo "==========================================="
    echo ""
    echo "Restart niri to apply changes"
    echo "Or run: fastfetch to verify"
}

main "$@"