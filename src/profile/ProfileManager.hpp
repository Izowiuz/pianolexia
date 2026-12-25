#pragma once

#include <QDir>
#include <QObject>
#include <QtQml/qqmlregistration.h>
#include <expected>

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
    explicit ProfileManager(QDir const& applicationDataDirectory, QObject* parent);

    // Initializes ProfileManager. Can potentially fail with reason returned.
    std::expected<void, QString> initialize() const;

private:
    QDir m_applicationDataDirectory;
    Settings* m_profileSettings{ nullptr };
};

}   // namespace pianolexia::profile
