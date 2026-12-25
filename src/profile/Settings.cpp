#include "Settings.hpp"

#include <QFile>
#include <QSettings>

#include "Logging.hpp"

namespace pianolexia::profile
{

bool Settings::isValid(QString const& filePath)
{
    // File?
    if (!QFile::exists(filePath)) {
        qCWarning(lcProfile()) << "No settings file under:" << filePath;

        return false;
    }

    // profileName entry?
    auto settings = QSettings{ filePath, QSettings::IniFormat };
    if (settings.status() != QSettings::NoError) {
        qCWarning(lcProfile()) << "Error reading settings file:" << settings.status();

        return false;
    }

    if (settings.value("profileName").toString().isEmpty()) {
        qCWarning(lcProfile()) << "No profileName entry in settings file:" << filePath;

        return false;
    }

    return true;
}

QString Settings::fileNameForProfile(QString const& profileName)
{
    return profileName + "-settings.ini";
}

std::expected<void, QString> Settings::create(QString const& filePath, QString const& profileName)
{
    QSettings settings{ filePath, QSettings::IniFormat };
    settings.setValue("profileName", profileName);
    settings.sync();

    if (settings.status() != QSettings::NoError) {
        qCWarning(lcProfile()) << "Cannot write settings file:" << filePath << settings.status();

        return std::unexpected(tr("Cannot write settings file: %1").arg(filePath));
    }

    return {};
}

}   // namespace pianolexia::profile
