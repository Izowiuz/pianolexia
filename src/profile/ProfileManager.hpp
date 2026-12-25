#pragma once

#include <QDir>
#include <QObject>
#include <QtQml/qqmlregistration.h>
#include <expected>

#include "Profile.hpp"
#include "notification/Notification.hpp"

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
    std::expected<void, QString> initialize();

    // Creates profile with specified parameters.
    std::expected<void, QString> createProfile(ProfileParameters const& parameters);

    // Validates if profile is valid. Profile is valid if:
    //  * `profiles/path` exists
    //  * `profiles/path/path-settings.ini` exists
    //  * `profiles/path/path-settings.ini` contains valid [General].profileName
    bool profileIsValid(QString const& profileName) const;

signals:
    // Emitted when ProfileManager requests notification to be shown.
    void notificationRequested(pianolexia::notification::Notification const& notification);

private:
    QDir m_profilesDirectory;
    Settings* m_profileSettings{ nullptr };

    // Makes sure that `default` profile exists. Can report fails when its creation fails.
    std::expected<void, QString> ensureDefaultProfile();

    // Makes profile name less horrible.
    QString sanitizeProfileName(QString const& profileName) const;
};

}   // namespace pianolexia::profile
