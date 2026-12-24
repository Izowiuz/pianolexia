#pragma once

#include <QObject>
#include <QtQml/qqmlregistration.h>

namespace pianolexia::profile
{

class Settings final : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(Settings)
    QML_ELEMENT
    QML_UNCREATABLE("Owned by Pianolexia C++ side")

public:
    using QObject::QObject;

private:
};

}   // namespace pianolexia::profile
