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

# quick-sharun deploys every QML plugin shipped by the installed Qt packages,
# including modules KClock never imports. Drop the test, 3D audio and Qt 5
# compatibility modules (Koko trims the same set).
rm -rf ./AppDir/lib/qt6/qml/QtTest \
	./AppDir/lib/qt6/qml/QtQuick3D \
	./AppDir/lib/qt6/qml/Qt5Compat
rm -f ./AppDir/lib/libQt6Test.so* \
	./AppDir/lib/libQt6QuickTest.so* \
	./AppDir/lib/libQt6Quick3D*.so* \
	./AppDir/lib/libQt6SpatialAudio*.so* \
	./AppDir/lib/libQt6ShaderTools.so*

# libplasma is only pulled in by the org.kde.plasma and org.kde.activities QML
# plugins. Neither kclock nor kclockd links Plasma and no QML file imports
# those modules (the plasmoid is not shipped), so drop them and their libs.
rm -rf ./AppDir/lib/qt6/qml/org/kde/plasma \
	./AppDir/lib/qt6/qml/org/kde/activities
rm -f ./AppDir/lib/libPlasma*.so*

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Run the app under Xvfb and fail if it exits early
quick-sharun --test ./dist/*.AppImage
