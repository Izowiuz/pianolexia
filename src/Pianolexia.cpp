#include "Pianolexia.hpp"

#include <QClipboard>
#include <QGuiApplication>
#include <QStandardPaths>

#include "Logging.hpp"
#include "midi/LibreMidiEngine.hpp"

namespace pianolexia
{

Pianolexia::Pianolexia(QObject* parent)
    : QObject{ parent }
    , m_applicationDataDirectory{ QStandardPaths::writableLocation(
          QStandardPaths::AppDataLocation) }
    , m_midiEngine{ new midi::LibreMidiEngine{ this } }
    , m_profileManager{ new profile::ProfileManager{ m_applicationDataDirectory, this } }
    , m_notificationCenter{ new notification::NotificationCenter{ this } }
{
    m_instance = this;

    qCInfo(lcApp()) << "Data directory:" << m_applicationDataDirectory.absolutePath();

    connect(m_midiEngine,
            &midi::MidiEngine::notificationRequested,
            this,
            &Pianolexia::handleNotificationRequest);

    connect(m_profileManager,
            &profile::ProfileManager::notificationRequested,
            this,
            &Pianolexia::handleNotificationRequest);
}

std::expected<void, QString> Pianolexia::initialize() const
{
    if (auto const profileManagerInitializationResult = m_profileManager->initialize();
        !profileManagerInitializationResult) {
        return profileManagerInitializationResult;
    }

    if (auto const midiEngineInitializationResult = m_midiEngine->initialize();
        !midiEngineInitializationResult) {
        return midiEngineInitializationResult;
    }

    return {};
}

midi::MidiEngine* Pianolexia::midiEngine() const
{
    return m_midiEngine;
}

profile::ProfileManager* Pianolexia::profileManager() const
{
    return m_profileManager;
}

notification::NotificationCenter* Pianolexia::notificationCenter() const
{
    return m_notificationCenter;
}

void Pianolexia::copyToClipboard(QString const& text) const
{
    QGuiApplication::clipboard()->setText(text);
}

void Pianolexia::handleNotificationRequest(notification::Notification const& notification) const
{
    m_notificationCenter->notificationsModel()->prepend(notification);
}

}   // namespace pianolexia