#include "ProfileManager.hpp"

#include "Settings.hpp"

namespace pianolexia::profile
{

ProfileManager::ProfileManager(QObject* parent)
    : QObject{ parent }
    , m_settings{ new Settings{ this } }
{
}

}   // namespace pianolexia::profile
