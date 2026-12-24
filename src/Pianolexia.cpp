#include "Pianolexia.hpp"

#include <QClipboard>
#include <QGuiApplication>

#include "midi/LibreMidiEngine.hpp"
#include "notification/NotificationCenter.hpp"
#include "profile/ProfileManager.hpp"

namespace pianolexia
{

Pianolexia::Pianolexia(QObject* parent)
    : QObject{ parent }
    , m_midiEngine{ new midi::LibreMidiEngine{ this } }
    , m_profileManager{ new profile::ProfileManager{ this } }
    , m_notificationCenter{ new notification::NotificationCenter{ this } }
{
    m_instance = this;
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