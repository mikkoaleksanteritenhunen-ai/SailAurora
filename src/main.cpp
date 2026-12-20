#include <sailfishapp.h>

#include <QGuiApplication>
#include <QQuickView>
#include <QQmlContext>

#include "services/fmiservice.h"
#include "services/noaaservice.h"

int main(int argc, char *argv[])
{
    QGuiApplication *application =
            SailfishApp::application(
                argc,
                argv
            );

    QQuickView *view =
            SailfishApp::createView();

    FmiService fmiService;
    NoaaService noaaService;

    view->rootContext()->setContextProperty(
                QStringLiteral("fmiService"),
                &fmiService
            );

    view->rootContext()->setContextProperty(
                QStringLiteral("noaaService"),
                &noaaService
            );

    view->setSource(
                SailfishApp::pathTo(
                    QStringLiteral(
                        "qml/harbour-sailaurora.qml"
                    )
                )
            );

    view->show();

    const int result =
            application->exec();

    delete view;
    delete application;

    return result;
}
