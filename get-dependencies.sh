#!/bin/sh

set -eu

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm \
	breeze                  \
	breeze-icons            \
	kclock                  \
	kcolorscheme            \
	kconfig                 \
	kcoreaddons             \
	kdbusaddons             \
	kdeclarative            \
	ki18n                   \
	kiconthemes             \
	kio                     \
	kirigami                \
	kirigami-addons         \
	knotifications          \
	kstatusnotifieritem     \
	ksvg                    \
	kvantum                 \
	kwindowsystem           \
	lxqt-qtplugin           \
	ocean-sound-theme       \
	qqc2-desktop-style      \
	qt6ct                   \
	qt6-declarative         \
	qt6-imageformats        \
	qt6-multimedia          \
	qt6-multimedia-ffmpeg   \
	qt6-svg                 \
	sound-theme-freedesktop

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano kiconthemes-mini
