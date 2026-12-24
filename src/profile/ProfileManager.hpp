#pragma once

#include <QObject>
#include <QtQml/qqmlregistration.h>

namespace pianolexia::profile
{

class Settings;

class ProfileManager final : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(ProfileManager)
    QML_ELEMENT
    QML_UNCREATABLE("Owned by Pianolexia C++ side")

public:
    explicit ProfileManager(QObject* parent);

private:
    Settings* m_settings{ nullptr };
};

}   // namespace pianolexia::profile
