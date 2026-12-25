#pragma once

#include <QDir>
#include <QQmlEngine>
#include <expected>

#include "midi/MidiEngine.hpp"
#include "notification/NotificationCenter.hpp"
#include "profile/ProfileManager.hpp"

namespace pianolexia
{

// Main application class.
// Also, interop entry point for the QML API.

class Pianolexia final : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON
    Q_DISABLE_COPY_MOVE(Pianolexia)
    Q_PROPERTY(pianolexia::midi::MidiEngine* midiEngine READ midiEngine CONSTANT)
    Q_PROPERTY(pianolexia::profile::ProfileManager* profileManager READ profileManager CONSTANT)
    Q_PROPERTY(pianolexia::notification::NotificationCenter* notificationCenter READ
                   notificationCenter CONSTANT)

public:
    explicit Pianolexia(QObject* parent);
    ~Pianolexia() override = default;

    // Called by the QML. Ownership needs to stay on the C++ side.
    static Pianolexia* create(QQmlEngine const* engine, QJSEngine const* scriptEngine)
    {
        Q_ASSERT(m_instance != nullptr);
        Q_ASSERT(engine->thread() == scriptEngine->thread());

        QJSEngine::setObjectOwnership(m_instance, QJSEngine::CppOwnership);
        return m_instance;
    }

    // Initializes Pianolexia and its modules. Can potentially fail with reason returned.
    std::expected<void, QString> initialize() const;

    // Q_PROPERTY getters --->

    midi::MidiEngine* midiEngine() const;
    profile::ProfileManager* profileManager() const;
    notification::NotificationCenter* notificationCenter() const;

    // Q_PROPERTY getters <---

    // Helper that copies specified text to the system clipboard.
    Q_INVOKABLE void copyToClipboard(QString const& text) const;

private:
    inline static Pianolexia* m_instance{ nullptr };
    QDir m_applicationDataDirectory;
    midi::MidiEngine* m_midiEngine{ nullptr };
    profile::ProfileManager* m_profileManager{ nullptr };
    notification::NotificationCenter* m_notificationCenter{ nullptr };

    // Handles notification request
    void handleNotificationRequest(notification::Notification const& notification) const;
};

}   // namespace pianolexia