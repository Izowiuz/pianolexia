#include "ProfileManager.hpp"

#include <QDir>

#include "Logging.hpp"
#include "Settings.hpp"

namespace
{
constexpr QStringView PROFILE_DIRECTORY = u"profiles";
}

namespace pianolexia::profile
{

ProfileManager::ProfileManager(QDir const& applicationDataDirectory, QObject* parent)
    : QObject{ parent }
    , m_applicationDataDirectory{ applicationDataDirectory }
    , m_profileSettings{ new Settings{ this } }
{
}

std::expected<void, QString> ProfileManager::initialize() const
{
    // Profile directory is needed.
    if (!m_applicationDataDirectory.mkpath(PROFILE_DIRECTORY.toString())) {
        qCCritical(lcProfile()) << "Cannot create the profiles folder:"
                                << m_applicationDataDirectory.filePath(
                                       PROFILE_DIRECTORY.toString());

        return std::unexpected(
            tr("Cannot create the profiles folder: %1")
                .arg(m_applicationDataDirectory.filePath(PROFILE_DIRECTORY.toString())));
    }

    return {};
}

}   // namespace pianolexia::profile
