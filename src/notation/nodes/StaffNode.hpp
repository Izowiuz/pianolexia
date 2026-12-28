#pragma once

#include <QSGTransformNode>

#include "StaffState.hpp"

namespace pianolexia::notation
{

// QSG node modeling musical staff.

class StaffLinesNode;

class StaffNode final : public QSGTransformNode
{
    Q_DISABLE_COPY_MOVE(StaffNode)

public:
    explicit StaffNode(std::size_t staffIndex);
    ~StaffNode() override = default;

    // Updates StaffNode according to the specified parameters.
    void apply(SystemData const& parameters, StateChanges stateChanges);

private:
    // Staff lines of the staff.
    StaffLinesNode* m_staffLines{ nullptr };

    // Index of this staff.
    std::size_t m_staffIndex{ 0 };
};

}   // namespace pianolexia::notation
