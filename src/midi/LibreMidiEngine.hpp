#pragma once

#include <expected>
#include <libremidi/libremidi.hpp>
#include <memory>
#include <optional>
#include <source_location>
#include <vector>

#include "midi/MidiEngine.hpp"

namespace pianolexia::midi
{

// LibreMidi based MidiEngine.
// I treat all LibreMidi's callback handlers as potentially running on a different thread.

class LibreMidiEngine final : public MidiEngine
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(LibreMidiEngine)
    QML_UNCREATABLE("Owned by Pianolexia C++ side")

public:
    explicit LibreMidiEngine(QObject* parent);
    ~LibreMidiEngine() override = default;

    // MidiEngine interface --->

    std::expected<void, QString> initialize() override;
    QStringList inputs() const override;
    QString selectedInput() const override;
    void setInput(QString const& name) override;
    bool connected() const override;

    // MidiEngine interface <---

private:
    std::unique_ptr<libremidi::observer> m_midiObserver;
    std::unique_ptr<libremidi::midi_in> m_midiInput;
    std::vector<libremidi::input_port> m_inputs;
    QString m_selectedInput;
    std::optional<libremidi::input_port> m_selectedInputPort;

    // LibreMidi handlers --->

    void onError(QString const& errorText, std::source_location const& sourceLocation);
    void onWarning(QString const& warningText, std::source_location const& sourceLocation);
    void onInputAdded(libremidi::input_port const& port);
    void onInputRemoved(libremidi::input_port const& port);
    void onMidiMessage(libremidi::message&& message);

    // LibreMidi handlers <---

    // Internal state handlers --->

    void onSelectedInputChanged();

    // Internal state handlers <---

    bool tryToOpenMidiPort(libremidi::input_port const& port);
    bool tryToCloseMidiPort();
};

}   // namespace pianolexia::midi