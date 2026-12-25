#pragma once

#include <QDir>
#include <QObject>
#include <QtQml/qqmlregistration.h>
#include <expected>

#include "Profile.hpp"
#include "ProfilesModel.hpp"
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
    Q_PROPERTY(ProfilesModel* profilesModel READ profilesModel CONSTANT)
    Q_PROPERTY(
        QString activeProfile READ activeProfile WRITE setActiveProfile NOTIFY activeProfileChanged)

public:
    explicit ProfileManager(QDir const& applicationDataDirectory, QObject* parent);

    // Initializes ProfileManager. Can potentially fail with reason returned.
    std::expected<void, QString> initialize();

    // Creates profile with specified parameters.
    std::expected<void, QString> createProfile(ProfileParameters&& parameters);

    // Creates profile with specified name. Version mainly for QML.
    // Also sets created profile as active.
    Q_INVOKABLE void createProfile(QString const& profileName);

    // Validates if profile is valid. Profile is valid if:
    //  * `profiles/path` exists
    //  * `profiles/path/path-settings.ini` exists
    //  * `profiles/path/path-settings.ini` contains valid [General].profileName
    bool profileIsValid(QString const& profileName) const;

    // Q_PROPERTY getters --->

    ProfilesModel* profilesModel() const;
    QString activeProfile() const;

    // Q_PROPERTY getters <---

    // Q_PROPERTY setters --->

    void setActiveProfile(QString const& profileName);

    // Q_PROPERTY setters <---

signals:
    // Emitted when ProfileManager requests notification to be shown.
    void notificationRequested(pianolexia::notification::Notification const& notification);

    // Emitted when active profile was successfully changed.
    void activeProfileChanged(QString const& profileName);

private:
    QDir m_profilesDirectory;
    Settings* m_profileSettings{ nullptr };
    ProfilesModel* m_profilesModel{ nullptr };
    QString m_activeProfile;

    // Makes sure that `default` profile exists. Can report fails when its creation fails.
    std::expected<void, QString> ensureDefaultProfile();

    // Makes profile name less horrible.
    QString sanitizeProfileName(QString const& profileName) const;

    // Scans for valid profiles and sets them in model.
    void scanForProfiles() const;
};

}   // namespace pianolexia::profile
