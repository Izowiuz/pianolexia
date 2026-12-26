#include "StaffNode.hpp"

#include "StaffLinesNode.hpp"

namespace pianolexia::notation
{

StaffNode::StaffNode()
    : m_staffLines{ new StaffLinesNode }
{
    // My staff lines.
    appendChildNode(m_staffLines);
}

void StaffNode::apply(StaffParameters const& parameters, StateChanges const stateChanges) const
{
    // Update staff lines.
    m_staffLines->apply(parameters, stateChanges);
}

}   // namespace pianolexia::notation