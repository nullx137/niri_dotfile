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

# Функция для резервного копирования
backup_and_link() {
    local src="$1"
    local dest="$2"
    local name="$3"
    
    # Создаём резервную копию если целевой файл существует
    if [ -e "$dest" ] || [ -L "$dest" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "📦 Резервное копирование $name..."
        cp -r "$dest" "$BACKUP_DIR/" 2>/dev/null || true
        rm -rf "$dest"
    fi
    
    # Создаём директорию назначения
    mkdir -p "$(dirname "$dest")"
    
    # Создаём symlink
    ln -s "$src" "$dest"
    echo "✅ $name установлен"
}

# Функция установки конфига
install_config() {
    local config_dir="$DOTFILES_DIR/$1"
    local config_name="$1"
    
    if [ ! -d "$config_dir" ]; then
        echo "⚠️  Конфиг $config_name не найден, пропускаем"
        return
    fi
    
    echo ""
    echo "━━━ Установка $config_name ━━━"
    
    # Для каждого файла в конфиге
    for file in "$config_dir"/*; do
        if [ -f "$file" ]; then
            local filename=$(basename "$file")
            local dest="$HOME/.config/$config_name/$filename"
            backup_and_link "$file" "$dest" "$config_name/$filename"
        fi
    done
}

# Функция установки fastfetch с учётом дистрибутива
install_fastfetch() {
    local config_dir="$DOTFILES_DIR/fastfetch"
    local dest_dir="$HOME/.config/fastfetch"
    
    if [ ! -d "$config_dir" ]; then
        echo "⚠️  Конфиг fastfetch не найден, пропускаем"
        return
    fi
    
    echo ""
    echo "━━━ Установка fastfetch ━━━"
    
    # Создаём директорию назначения
    mkdir -p "$dest_dir"
    
    if [ -e "$dest_dir" ] || [ -L "$dest_dir" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "📦 Резервное копирование fastfetch..."
        cp -r "$dest_dir" "$BACKUP_DIR/" 2>/dev/null || true
        rm -rf "$dest_dir"
    fi
    
    mkdir -p "$dest_dir"
    
    if [ "$IS_EOS" = "yes" ]; then
        # Для EndeavourOS - используем кастомный logo.txt
        ln -s "$config_dir/config.jsonc" "$dest_dir/config.jsonc"
        ln -s "$config_dir/logo.txt" "$dest_dir/logo.txt"
        echo "✅ fastfetch установлен (с кастомным лого EndeavourOS)"
    else
        # Для других дистрибутивов - используем автоопределение лого
        ln -s "$config_dir/config-generic.jsonc" "$dest_dir/config.jsonc"
        echo "✅ fastfetch установлен (с автолого дистрибутива)"
    fi
}

# Проверяем зависимости
check_deps() {
    echo "🔍 Проверка зависимостей..."
    
    local deps=("niri" "waybar" "fuzzel" "foot" "fastfetch")
    local missing=()
    
    for dep in "${deps[@]}"; do
        if ! command -v "$dep" &> /dev/null; then
            missing+=("$dep")
        fi
    done
    
    if [ ${#missing[@]} -ne 0 ]; then
        echo "⚠️  Не найдены: ${missing[*]}"
        echo "   Установите их перед запуском этого скрипта"
        echo ""
    else
        echo "✅ Все зависимости установлены"
    fi
}

# Главная функция
main() {
    echo ""
    echo "Директория dotfiles: $DOTFILES_DIR"
    echo "Резервные копии: $BACKUP_DIR"
    echo ""
    
    # Задаём вопрос о дистрибутиве
    read -p "Это EndeavourOS? (y/n): " -r
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        IS_EOS="yes"
    else
        IS_EOS="no"
    fi
    echo ""
    
    check_deps
    
    # Устанавливаем конфиги
    install_config "niri"
    install_config "waybar"
    install_config "fuzzel"
    install_config "foot"
    install_fastfetch
    
    echo ""
    echo "==========================================="
    echo "✅ Установка завершена!"
    echo "==========================================="
    echo ""
    echo "Перезапустите niri для применения изменений"
    echo "Или выполните: fastfetch для проверки"
}

# Запуск
main "$@"