#include "ProfileManager.hpp"

#include <QDir>

#include "Logging.hpp"
#include "Settings.hpp"

namespace
{
constexpr QStringView PROFILE_DIRECTORY = u"profiles";
constexpr QStringView DEFAULT_PROFILE = u"default";
}   // namespace

namespace pianolexia::profile
{

ProfileManager::ProfileManager(QDir const& applicationDataDirectory, QObject* parent)
    : QObject{ parent }
    , m_profilesDirectory{ applicationDataDirectory.filePath(PROFILE_DIRECTORY.toString()) }
    , m_profileSettings{ new Settings{ this } }
    , m_profilesModel{ new ProfilesModel{ this } }
{
}

std::expected<void, QString> ProfileManager::initialize()
{
    // Profile directory is needed.
    if (!m_profilesDirectory.mkpath(".")) {
        qCCritical(lcProfile()) << "Pianolexia cannot create the folder:"
                                << m_profilesDirectory.absolutePath();

        return std::unexpected(
            tr("Pianolexia cannot create the folder: %1").arg(m_profilesDirectory.absolutePath()));
    }

    // Default profile is also needed!
    if (auto const defaultProfileCreationResult = ensureDefaultProfile();
        !defaultProfileCreationResult) {
        return defaultProfileCreationResult;
    }

    scanForProfiles();
    setActiveProfile(DEFAULT_PROFILE.toString());

    return {};
}

std::expected<void, QString> ProfileManager::createProfile(ProfileParameters&& parameters)
{
    auto params = std::move(parameters);
    params.name = sanitizeProfileName(params.name);

    if (params.name.isEmpty()) {
        qCWarning(lcProfile()) << "Got invalid profile name:" << params.name;

        return std::unexpected(tr("Got invalid profile name: %1").arg(params.name));
    }

    // Maybe I already have this profile created?
    if (profileIsValid(params.name)) {
        return std::unexpected(tr("Profile with name: %1 already exists.").arg(params.name));
    }

    if (!m_profilesDirectory.exists(params.name)) {
        if (!m_profilesDirectory.mkdir(params.name)) {
            qCWarning(lcProfile()) << "Could not create profile directory:"
                                   << m_profilesDirectory.filePath(params.name);

            return std::unexpected(tr("Pianolexia could not create profile directory: %1")
                                       .arg(m_profilesDirectory.filePath(params.name)));
        }

        qCInfo(lcProfile()) << "Profile directory:" << m_profilesDirectory.filePath(params.name)
                            << "created.";
    }

    QDir const profileDirectory{ m_profilesDirectory.filePath(params.name) };
    QString const settingsFile = profileDirectory.filePath(
        Settings::fileNameForProfile(params.name));

    if (auto const settingsFileCreationResult = Settings::create(settingsFile, params.name);
        !settingsFileCreationResult) {
        qCWarning(lcProfile()) << "Could not create profile settings file:" << settingsFile;

        return settingsFileCreationResult;
    }

    m_profilesModel->append(params);

    return {};
}

void ProfileManager::createProfile(QString const& profileName)
{
    ProfileParameters profileParameters{ .type = Type::Normal, .name = profileName };

    auto const profileCreationResults = createProfile(std::move(profileParameters));
    if (!profileCreationResults) {
        emit notificationRequested(notification::Notification{
            .severity = notification::Severity::Error, .message = profileCreationResults.error() });

        return;
    }

    emit notificationRequested(
        notification::Notification{ .severity = notification::Severity::Info,
                                    .message = tr("Profile: %1 created.").arg(profileName) });

    setActiveProfile(profileName);
}

bool ProfileManager::profileIsValid(QString const& profileName) const
{
    QDir const profileDirectory{ m_profilesDirectory.filePath(profileName) };
    if (!profileDirectory.exists()) {
        qCWarning(lcProfile()) << "Profile directory:" << m_profilesDirectory.filePath(profileName)
                               << "not found.";

        return false;
    }

    return Settings::isValid(profileDirectory.filePath(Settings::fileNameForProfile(profileName)));
}

ProfilesModel* ProfileManager::profilesModel() const
{
    return m_profilesModel;
}

QString ProfileManager::activeProfile() const
{
    return m_activeProfile;
}

void ProfileManager::setActiveProfile(QString const& profileName)
{
    if (profileName != m_activeProfile && m_profilesModel->profileExists(profileName)) {
        m_activeProfile = profileName;

        qCInfo(lcProfile()) << "Active profile set to:" << m_activeProfile;

        emit activeProfileChanged(m_activeProfile);
    }
}

std::expected<void, QString> ProfileManager::ensureDefaultProfile()
{
    // Let's start by checking if I already got `default` profile.
    if (profileIsValid(DEFAULT_PROFILE.toString())) {
        qCInfo(lcProfile()) << "Got valid `default` profile.";

        return {};
    }

    // No valid default profile, let's try to make it.
    return createProfile({ .type = Type::Default, .name = DEFAULT_PROFILE.toString() });
}

QString ProfileManager::sanitizeProfileName(QString const& profileName) const
{
    return profileName.trimmed();
}

void ProfileManager::scanForProfiles() const
{
    QStringList const maybeProfiles = m_profilesDirectory.entryList(QDir::Dirs |
                                                                    QDir::NoDotAndDotDot);

    QList<ProfileParameters> foundProfiles;

    for (auto const& profile : maybeProfiles) {
        if (profileIsValid(profile)) {
            foundProfiles.append(
                { .type = (profile == DEFAULT_PROFILE.toString() ? Type::Default : Type::Normal),
                  .name = profile });
        }
    }

    m_profilesModel->reset(foundProfiles);
}

}   // namespace pianolexia::profile
