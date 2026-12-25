#include "LibreMidiEngine.hpp"

#include "Logging.hpp"

namespace pianolexia::midi
{

LibreMidiEngine::LibreMidiEngine(QObject* parent)
    : MidiEngine{ parent }
{
}

std::expected<void, QString> LibreMidiEngine::initialize()
{
    m_midiObserver = std::make_unique<libremidi::observer>(libremidi::observer_configuration{
        .on_error =
            [this](std::string_view const text, auto const& sourceLocation) {
                QMetaObject::invokeMethod(
                    this,
                    [this,
                     convertedText = QString::fromUtf8(text.data(),
                                                       static_cast<qsizetype>(text.size())),
                     sourceLocation] { onError(convertedText, sourceLocation); },
                    Qt::QueuedConnection);
            },
        .on_warning =
            [this](std::string_view const text, auto const& sourceLocation) {
                QMetaObject::invokeMethod(
                    this,
                    [this,
                     convertedText = QString::fromUtf8(text.data(),
                                                       static_cast<qsizetype>(text.size())),
                     sourceLocation] { onWarning(convertedText, sourceLocation); },
                    Qt::QueuedConnection);
            },
        .input_added =
            [this](libremidi::input_port const& port) {
                QMetaObject::invokeMethod(
                    this, [this, port = port] { onInputAdded(port); }, Qt::QueuedConnection);
            },
        .input_removed =
            [this](libremidi::input_port const& port) {
                QMetaObject::invokeMethod(
                    this, [this, port = port] { onInputRemoved(port); }, Qt::QueuedConnection);
            },
    });

    m_midiInput = std::make_unique<libremidi::midi_in>(libremidi::input_configuration{
        .on_message =
            [this](libremidi::message&& message) {
                QMetaObject::invokeMethod(
                    this,
                    [this, message = std::move(message)] mutable {
                        onMidiMessage(std::move(message));
                    },
                    Qt::QueuedConnection);
            },
    });

    connect(this,
            &LibreMidiEngine::selectedInputChanged,
            this,
            &LibreMidiEngine::onSelectedInputChanged);

    return {};
}

QStringList LibreMidiEngine::inputs() const
{
    QStringList inputs;
    inputs.reserve(m_inputs.size());

    for (auto const& input : m_inputs) {
        inputs.append(QString::fromStdString(input.port_name));
    }

    return inputs;
}

QString LibreMidiEngine::selectedInput() const
{
    return m_selectedInput;
}

void LibreMidiEngine::setInput(QString const& name)
{
    if (name == m_selectedInput) {
        return;
    }

    m_selectedInput = name;

    qCInfo(lcMidi()) << "Selected MIDI input changed to:" << m_selectedInput;

    emit selectedInputChanged();
}

bool LibreMidiEngine::connected() const
{
    return m_midiInput->is_port_open();
}

void LibreMidiEngine::onError(QString const& errorText, std::source_location const& sourceLocation)
{
    qCritical(lcMidi) << "libremidi error:" << errorText << "at:" << sourceLocation;

    emit notificationRequested(
        { .severity = notification::Severity::Error,
          .message = tr("The MIDI system has an error: %1").arg(errorText) });
}

void LibreMidiEngine::onWarning(QString const& warningText,
                                std::source_location const& sourceLocation)
{
    qCWarning(lcMidi) << "libremidi warning:" << warningText << "at:" << sourceLocation;

    emit notificationRequested(
        { .severity = notification::Severity::Warning,
          .message = tr("The MIDI system has a warning: %1").arg(warningText) });
}

void LibreMidiEngine::onInputAdded(libremidi::input_port const& port)
{
    // TODO: forward to user-facing, notification bus
    qCInfo(lcMidi) << "MIDI input added:" << port.port_name;

    m_inputs.emplace_back(port);

    emit inputsChanged();

    // Input materialized. Let's see if it is currently the one requested and if so, try to open it.
    if (port.port_name == m_selectedInput.toStdString() && !m_midiInput->is_port_open()) {
        if (tryToOpenMidiPort(port)) {
            emit connectedChanged();

            emit notificationRequested(
                { .severity = notification::Severity::Info,
                  .message = tr("The MIDI input: %1 is connected.").arg(m_selectedInput) });
        }
    }
}

void LibreMidiEngine::onInputRemoved(libremidi::input_port const& port)
{
    qCInfo(lcMidi) << "MIDI input removed:" << port.port_name;

    std::erase_if(m_inputs,
                  [&](libremidi::input_port const& p) { return p.port_name == port.port_name; });

    emit inputsChanged();

    // Input closed. Let's see if it is currently the one requested and if so, try to close it.
    if (port.port_name == m_selectedInput.toStdString() && m_midiInput->is_port_open()) {
        emit notificationRequested(
            { .severity = notification::Severity::Warning,
              .message = tr("The MIDI input: %1 is disconnected.").arg(m_selectedInput) });

        if (tryToCloseMidiPort()) {
            emit connectedChanged();
        }
    }
}

void LibreMidiEngine::onMidiMessage(libremidi::message&& message)
{
    qCDebug(lcMidi()) << "Got MIDI message:" << message.bytes;
}

void LibreMidiEngine::onSelectedInputChanged()
{
    // User selected input changed. If we have port open, lets close it.
    if (m_midiInput->is_port_open()) {
        if (tryToCloseMidiPort()) {
            emit connectedChanged();
        }
    }

    // Let's see if I still have it.
    auto const it = std::ranges::find(
        m_inputs, m_selectedInput.toStdString(), &libremidi::input_port::port_name);

    if (it == m_inputs.end()) {
        qCWarning(lcMidi()) << "MIDI input:" << m_selectedInput << "is not currently connected.";
        return;
    }

    if (tryToOpenMidiPort(*it)) {
        emit connectedChanged();
    }
}

bool LibreMidiEngine::tryToOpenMidiPort(libremidi::input_port const& port)
{
    if (auto const err = m_midiInput->open_port(port); err != stdx::error{}) {
        qCWarning(lcMidi) << "libremidi::open_port failed:" << QUtf8StringView(err.message());

        emit notificationRequested({ .severity = notification::Severity::Error,
                                     .message = tr("Pianolexia cannot open the MIDI input: %1.")
                                                    .arg(QString::fromStdString(port.port_name)) });

        return false;
    }

    return true;
}

bool LibreMidiEngine::tryToCloseMidiPort()
{
    if (auto const err = m_midiInput->close_port(); err != stdx::error{}) {
        // TODO: forward to user-facing, notification bus
        qCWarning(lcMidi) << "libremidi::close_port failed:" << QUtf8StringView(err.message());

        return false;
    }

    return true;
}

}   // namespace pianolexia::midi