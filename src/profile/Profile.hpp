#pragma once

#include <QString>
#include <cstdint>

namespace pianolexia::profile
{

// All the stuff concerning user profile.

enum class Type : std::uint8_t { Default = 0, Normal = 1 };

struct ProfileParameters {
    Type type{ Type::Normal };
    QString name;
};

}   // namespace pianolexia::profile
