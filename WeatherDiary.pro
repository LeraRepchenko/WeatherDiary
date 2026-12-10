QT += widgets network

CONFIG += c++17
TEMPLATE = app
TARGET = WeatherDiary

# Параметр console открывает окно консоли в Windows,
# где виден журнал обмена (qDebug из MainWindow::log).
win32: CONFIG += console

SOURCES += \
    main.cpp \
    mainwindow.cpp \
    weatherclient.cpp \
    weatherdata.cpp

HEADERS += \
    mainwindow.h \
    weatherclient.h \
    weatherdata.h

# UTF-8 в исходниках (важно для русских строковых литералов).
msvc: QMAKE_CXXFLAGS += /utf-8

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target
