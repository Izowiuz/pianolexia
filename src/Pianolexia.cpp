#include "Pianolexia.hpp"

#include "midi/LibreMidiEngine.hpp"

namespace pianolexia
{

Pianolexia::Pianolexia(QObject* parent)
    : QObject(parent)
    , m_midiEngine(new midi::LibreMidiEngine(this))
{
    m_instance = this;
}

midi::MidiEngine* Pianolexia::midi() const
{
    return m_midiEngine;
}

}   // namespace pianolexia