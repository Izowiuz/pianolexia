#include "Pianolexia.hpp"

#include <QClipboard>
#include <QGuiApplication>
#include <QStandardPaths>

#include "midi/LibreMidiEngine.hpp"
#include "notification/NotificationCenter.hpp"
#include "profile/ProfileManager.hpp"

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

notification::NotificationCenter* Pianolexia::notificationCenter() const
{
    return m_notificationCenter;
}

void Pianolexia::copyToClipboard(QString const& text) const
{
    QGuiApplication::clipboard()->setText(text);
}

}   // namespace pianolexia