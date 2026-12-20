#include "LibreMidiEngine.hpp"

#include "Logging.hpp"

namespace pianolexia::midi
{

LibreMidiEngine::LibreMidiEngine(QObject* parent)
    : MidiEngine{ parent }
{
    m_midiObserver = std::make_unique<libremidi::observer>(libremidi::observer_configuration{
        .on_error = [this](std::string_view text,
                           auto const& sourceLocation) { onError(text, sourceLocation); },
        .on_warning = [](std::string_view text, auto const&) {},
        .input_added = [this](libremidi::input_port const& port) { onInputAdded(port); },
        .input_removed = [this](libremidi::input_port const& port) { onInputRemoved(port); },
    });

    m_midiInput = std::make_unique<libremidi::midi_in>(libremidi::input_configuration{
        .on_message = [this](libremidi::message&& msg) { onMidiMessage(std::move(msg)); },
    });
}

QStringList LibreMidiEngine::inputs() const
{
    return {};
}

QString LibreMidiEngine::currentInput() const
{
    return {};
}

void LibreMidiEngine::setInput(QString const& name) {}

bool LibreMidiEngine::connected() const
{
    return false;
}

void LibreMidiEngine::onError(std::string_view const errorText,
                              std::source_location const& sourceLocation)
{
    qCritical(lcMidi) << "libremidi error:" << errorText << "at:" << sourceLocation;
}

void LibreMidiEngine::onWarning(std::string_view const errorText,
                                std::source_location const& sourceLocation)
{
    qCWarning(lcMidi) << "libremidi warning:" << errorText << "at:" << sourceLocation;
}

void LibreMidiEngine::onInputAdded(libremidi::input_port const& port)
{
    qCInfo(lcMidi) << "MIDI input added:" << port.port_name;
}

void LibreMidiEngine::onInputRemoved(libremidi::input_port const& port)
{
    qCInfo(lcMidi) << "MIDI input removed:" << port.port_name;
}

void LibreMidiEngine::onMidiMessage(libremidi::message&& message) {}

}   // namespace pianolexia::midi