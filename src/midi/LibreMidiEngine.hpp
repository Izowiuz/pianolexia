#pragma once

#include <libremidi/libremidi.hpp>
#include <memory>
#include <source_location>

#include "midi/MidiEngine.hpp"

namespace pianolexia::midi
{

class LibreMidiEngine final : public MidiEngine
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(LibreMidiEngine)

public:
    explicit LibreMidiEngine(QObject* parent);
    ~LibreMidiEngine() override = default;

    // MidiEngine interface --->

    QStringList inputs() const override;
    QString currentInput() const override;
    void setInput(QString const& name) override;
    bool connected() const override;

    // MidiEngine interface <---

private:
    std::unique_ptr<libremidi::observer> m_midiObserver;
    std::unique_ptr<libremidi::midi_in> m_midiInput;

    // LibreMidi handlers --->

    void onError(std::string_view errorText, std::source_location const& sourceLocation);
    void onWarning(std::string_view errorText, std::source_location const& sourceLocation);
    void onInputAdded(libremidi::input_port const& port);
    void onInputRemoved(libremidi::input_port const& port);
    void onMidiMessage(libremidi::message&& message);

    // LibreMidi handlers <---
};

}   // namespace pianolexia::midi