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

    return {};
}

std::expected<void, QString> ProfileManager::createProfile(ProfileParameters const& parameters)
{
    QString const profileName = sanitizeProfileName(parameters.name);

    if (profileName.isEmpty()) {
        qCWarning(lcProfile()) << "Got invalid profile name:" << parameters.name;

        return std::unexpected(tr("Got invalid profile name: %1").arg(parameters.name));
    }

    if (!m_profilesDirectory.exists(profileName)) {
        if (!m_profilesDirectory.mkdir(profileName)) {
            qCWarning(lcProfile()) << "Could not create profile directory:"
                                   << m_profilesDirectory.filePath(profileName);

            return std::unexpected(tr("Pianolexia could not create profile directory: %1")
                                       .arg(m_profilesDirectory.filePath(profileName)));
        }

        qCInfo(lcProfile()) << "Profile directory:" << m_profilesDirectory.filePath(profileName)
                            << "created.";
    }

    QDir const profileDirectory{ m_profilesDirectory.filePath(profileName) };
    QString const settingsFile = profileDirectory.filePath(
        Settings::fileNameForProfile(profileName));

    if (auto const settingsFileCreationResult = Settings::create(settingsFile, profileName);
        !settingsFileCreationResult) {
        qCWarning(lcProfile()) << "Could not create profile settings file:" << settingsFile;

        return settingsFileCreationResult;
    }

    return {};
}

bool ProfileManager::profileIsValid(QString const& profileName) const
{
    QDir const profileDirectory{ m_profilesDirectory.filePath(profileName) };
    if (!profileDirectory.exists()) {
        return false;
    }

    return Settings::isValid(profileDirectory.filePath(Settings::fileNameForProfile(profileName)));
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

}   // namespace pianolexia::profile
