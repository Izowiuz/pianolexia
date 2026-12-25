#pragma once

#include <QObject>
#include <QtQml/qqmlregistration.h>
#include <expected>

#include "notification/Notification.hpp"

namespace pianolexia::midi
{

// Interface for MIDI engine.
// There is a (light) assumption that the MIDI engine is working on a separate thread, so all
// communications with public interface functions must go through signal / slot / QInvokeMethod
// stuff.

class MidiEngine : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(MidiEngine)
    QML_ELEMENT
    QML_UNCREATABLE("Interface")
    Q_PROPERTY(QStringList inputs READ inputs NOTIFY inputsChanged)
    Q_PROPERTY(QString selectedInput READ selectedInput WRITE setInput NOTIFY selectedInputChanged)
    Q_PROPERTY(bool connected READ connected NOTIFY connectedChanged)

public:
    using QObject::QObject;

    ~MidiEngine() override = default;

    // Initializes MIDI engine. Can fail with reason returned.
    virtual std::expected<void, QString> initialize() = 0;

    // List of available MIDI inputs.
    virtual QStringList inputs() const = 0;

    // Currently selected MIDI input.
    virtual QString selectedInput() const = 0;

    // Sets the currently selected MIDI input to the `name` one.
    virtual void setInput(QString const& name) = 0;

    // Returns true if the currently selected MIDI input is connected.
    virtual bool connected() const = 0;

signals:
    // Emitted when engine-observed MIDI inputs changed.
    void inputsChanged();

    // Emitted when currently selected MIDI input changed.
    void selectedInputChanged();

    // Emitted when currently selected MIDI input connection state changed.
    void connectedChanged();

    // Note starts playing.
    void noteOn(int note, int velocity, qint64 timeNs);

    // Note stops playing!
    void noteOff(int note, qint64 timeNs);

    // Control change (CC stuff, non-note events).
    void control(int cc, int value, qint64 timeNs);

    // Emitted when the MIDI engine requests a notification to be shown.
    void notificationRequested(pianolexia::notification::Notification const& notification);
};

}   // namespace pianolexia::midi