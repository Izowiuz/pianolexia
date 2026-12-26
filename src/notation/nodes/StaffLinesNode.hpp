#pragma once

#include <QSGGeometryNode>

#include "StaffState.hpp"

namespace pianolexia::notation
{

// QSG node modeling musical staff lines.

class StaffLinesNode final : public QSGGeometryNode
{
public:
    StaffLinesNode();

    // Updates StaffLinesNode according to the specified parameters.
    void apply(StaffParameters const& parameters, StateChanges stateChanges);
};

}   // namespace pianolexia::notation