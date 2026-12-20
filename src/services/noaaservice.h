#pragma once

#include <QObject>

class NoaaService : public QObject
{
    Q_OBJECT

    Q_PROPERTY(bool loading
               READ loading
               NOTIFY loadingChanged)

    Q_PROPERTY(bool hasData
               READ hasData
               NOTIFY dataChanged)

    Q_PROPERTY(double kpIndex
               READ kpIndex
               NOTIFY dataChanged)

public:
    explicit NoaaService(QObject *parent = nullptr);

    bool loading() const
    {
        return m_loading;
    }

    bool hasData() const
    {
        return m_hasData;
    }

    double kpIndex() const
    {
        return m_kp;
    }

    Q_INVOKABLE void refresh();

signals:
    void loadingChanged();
    void dataChanged();

private:
    bool m_loading = false;
    bool m_hasData = false;

    double m_kp = 0.0;
};
