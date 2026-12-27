#include "StaffLinesNode.hpp"

#include <QSGFlatColorMaterial>

namespace pianolexia::notation
{

StaffLinesNode::StaffLinesNode()
{
    // defaultAttributes_Point2D is an `attribute set` (struct with a bunch of data) describing
    // drawing points in 2D. So this is `what I want to draw`.
    auto* geometry = new QSGGeometry{ QSGGeometry::defaultAttributes_Point2D(), 30 };
    geometry->setDrawingMode(QSGGeometry::DrawTriangles);
    setGeometry(geometry);

    // And this is `how I want to draw it`.
    auto* material = new QSGFlatColorMaterial;
    material->setColor(QColor{ 0xFF, 0xFF, 0xFF, 0xFF });
    setMaterial(material);

    setFlags(OwnsGeometry | OwnsMaterial);
}

void StaffLinesNode::apply(SystemData const& parameters, StateChanges const stateChanges)
{
    // Geometry change.
    if (stateChanges.testFlag(StateChange::Geometry)) {
        float const thickness = std::max(1.0F, std::round(parameters.linesThickness));

        float const left = 0;
        float const right = parameters.width;
        float const top = std::round(parameters.height / 2 - 2 * parameters.staffSpace -
                                     thickness / 2);
        float const bottom = top + thickness;

        auto* v = geometry()->vertexDataAsPoint2D();
        for (std::size_t i = 0; i < 5; ++i) {
            auto const offset = std::round(parameters.staffSpace * i);
            auto const vertexPositionOffset = i * 6;

            v[0 + vertexPositionOffset].set(left, top + offset);
            v[1 + vertexPositionOffset].set(right, top + offset);
            v[2 + vertexPositionOffset].set(left, bottom + offset);

            v[3 + vertexPositionOffset].set(right, top + offset);
            v[4 + vertexPositionOffset].set(right, bottom + offset);
            v[5 + vertexPositionOffset].set(left, bottom + offset);
        }

        markDirty(DirtyGeometry);
    }

    // Appearance change.
    if (stateChanges.testFlag(StateChange::Appearance)) {
        static_cast<QSGFlatColorMaterial*>(material())->setColor(parameters.linesColor);

        markDirty(DirtyMaterial);
    }
}

}   // namespace pianolexia::notation