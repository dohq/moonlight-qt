TEMPLATE = app
TARGET = tst_vrrpreferences
QT += gui qml testlib
CONFIG += console testcase c++17
CONFIG -= app_bundle
# StreamingPreferences enumerates microphone devices through SDL.
macx:!disable-prebuilts {
    INCLUDEPATH += $$PWD/../../libs/mac/include $$PWD/../../libs/mac/include/SDL2
    LIBS += -L$$PWD/../../libs/mac/lib -lSDL2
} else:win32 {
    DEFINES += SDL_MAIN_HANDLED
    INCLUDEPATH += $$PWD/../../libs/windows/include/x64 $$PWD/../../libs/windows/include/x64/SDL2
    LIBS += -L$$PWD/../../libs/windows/lib/x64 -lSDL2 -luser32
} else {
    CONFIG += link_pkgconfig
    PKGCONFIG += sdl2
}
INCLUDEPATH += $$PWD/../../app
SOURCES += $$PWD/tst_vrrpreferences.cpp \
    $$PWD/../../app/cli/commandlineparser.cpp \
    $$PWD/../../app/settings/streamingpreferences.cpp \
    $$PWD/../../app/streaming/vrrratepolicy.cpp \
    $$PWD/../../app/diagnostics/diagnosticcapture.cpp \
    $$PWD/../../app/diagnostics/diagnosticzip.cpp
HEADERS += $$PWD/../../app/settings/streamingpreferences.h \
    $$PWD/../../app/settings/vrrtimingoptions.h
