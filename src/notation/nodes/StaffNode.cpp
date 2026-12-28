#include "StaffNode.hpp"

#include "StaffLinesNode.hpp"

namespace pianolexia::notation
{

StaffNode::StaffNode(std::size_t const staffIndex)
    : m_staffLines{ new StaffLinesNode }
    , m_staffIndex{ staffIndex }
{
    // My staff lines.
    appendChildNode(m_staffLines);
}

void StaffNode::apply(SystemData const& parameters, StateChanges const stateChanges)
{
    auto const yOffset = std::round(2 * parameters.staffSpace +
                                    (4 * parameters.staffSpace + 5 * parameters.staffSpace) *
                                        m_staffIndex);

    // Them pesky matrices.
    QMatrix4x4 identityMatrix;
    identityMatrix.translate(0, yOffset);
    setMatrix(identityMatrix);

    // Update staff lines.
    m_staffLines->apply(parameters, stateChanges);
}

}   // namespace pianolexia::notation