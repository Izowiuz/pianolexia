#pragma once

#include <QSGNode>

#include "StaffState.hpp"

namespace pianolexia::notation
{

// QSG node modeling musical staff.

class StaffLinesNode;

class StaffNode final : public QSGNode
{
    Q_DISABLE_COPY_MOVE(StaffNode)

public:
    StaffNode();
    ~StaffNode() override = default;

    // Updates StaffNode according to the specified parameters.
    void apply(SystemData const& parameters, StateChanges stateChanges) const;

private:
    // Staff lines of the staff.
    StaffLinesNode* m_staffLines{ nullptr };
};

}   // namespace pianolexia::notation
