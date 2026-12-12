#!/bin/sh

set -eu

ARCH=$(uname -m)
VERSION=$(pacman -Q kclock | awk '{print $2; exit}')
export ARCH VERSION
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=/usr/share/icons/hicolor/scalable/apps/org.kde.kclock.svg
export DESKTOP=/usr/share/applications/org.kde.kclock.desktop
export STARTUPWMCLASS=org.kde.kclock
export DEPLOY_KF=1

# Deploy dependencies
quick-sharun \
	/usr/bin/kclock                    \
	/usr/bin/kclockd                   \
	/usr/share/sounds                  \
	/usr/share/knotifications6/kclockd.notifyrc

# The desktop actions point at /usr/bin/kclock, which does not exist on the
# host. Make them use the AppImage entry point instead.
sed -i -e 's|Exec=/usr/bin/kclock|Exec=kclock|g' ./AppDir/org.kde.kclock.desktop

# Register kclockd with the host session bus when the app starts.
cp -v ./kclockd-dbus.hook ./AppDir/bin/

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Run the app under Xvfb and fail if it exits early
quick-sharun --test ./dist/*.AppImage
