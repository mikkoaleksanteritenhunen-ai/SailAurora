#include "noaaservice.h"

#include <QTimer>

NoaaService::NoaaService(QObject *parent)
    : QObject(parent)
{
}

void NoaaService::refresh()
{
    if (m_loading) {
        return;
    }

    m_loading = true;
    emit loadingChanged();

    QTimer::singleShot(500, this, [this]() {
        m_loading = false;
        m_hasData = true;

        emit loadingChanged();
        emit dataChanged();
    });
}
