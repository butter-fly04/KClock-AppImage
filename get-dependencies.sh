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
	qt6-multimedia          \
	qt6-multimedia-ffmpeg   \
	qt6-svg                 \
	sound-theme-freedesktop

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
# KClock only plays alarm sounds (Vorbis/Opus/FLAC/MP3/AAC/WAV), so a
# decoder-only FFmpeg is enough. ffmpeg-nano drops all encoders, network
# support and every external codec library, which also removes the librsvg,
# gdk-pixbuf2 and glycin chain that the distro FFmpeg pulls in.
get-debloated-pkgs --add-common --prefer-nano kiconthemes-mini ffmpeg-nano
