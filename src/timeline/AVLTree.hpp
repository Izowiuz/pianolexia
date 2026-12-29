#pragma once

#include <algorithm>
#include <cstdint>
#include <limits>
#include <vector>

namespace pianolexia::timeline
{

// AVL tree implementation for Pianolexia nefarious timeline purposes.
// If I did everything correctly there are good chances that this is it:
// https://en.wikipedia.org/wiki/AVL_tree
template <typename NodeData>
class AVLTree
{
    // Null index definition.
    static constexpr std::uint32_t NO_POSITION = std::numeric_limits<std::uint32_t>::max();

    struct Node {
        // Our beautiful data.
        NodeData nodeData;
        // Start tick of this Node.
        std::uint32_t startTick{ 0 };
        // End tick of this Node.
        std::uint32_t endTick{ 0 };
        // Furthest end of all Nodes in subtree starting at this Node.
        std::uint32_t furthestEnd{ 0 };
        // Left child handle.
        std::uint32_t leftIndex{ NO_POSITION };
        // Right child handle.
        std::uint32_t rightIndex{ NO_POSITION };
        // `Height` of this Node.
        std::uint32_t height{ 0 };
        // Parent of this Node.
        std::uint32_t parent{ NO_POSITION };
    };

public:
    AVLTree()
    {
        // Root node creation.
        m_nodes.emplace_back(Node{
            .nodeData = {},
            .startTick = 0,
            .endTick = 0,
            .leftIndex = NO_POSITION,
            .rightIndex = NO_POSITION,
            .height = 1,
            .parent = NO_POSITION,
        });
    }

    void insert(NodeData const& nodeData,
                std::uint32_t const startTick,
                std::uint32_t const endTick)
    {
        auto const index = static_cast<std::uint32_t>(m_nodes.size());

        std::uint32_t currentPosition = 0;
        // On each tree branch we can either go left, or right.
        while (true) {
            bool const goingLeft = m_nodes[currentPosition].startTick > startTick;
            auto const nextPosition = goingLeft ? m_nodes[currentPosition].leftIndex :
                                                  m_nodes[currentPosition].rightIndex;

            // If new Node endTick if further than furthestEnd of the parent, update it.
            if (m_nodes[currentPosition].furthestEnd < endTick) {
                m_nodes[currentPosition].furthestEnd = endTick;
            }

            if (nextPosition == NO_POSITION) {
                // End of the road. I can create a Node now.
                m_nodes.emplace_back(Node{
                    .nodeData = nodeData,
                    .startTick = startTick,
                    .endTick = endTick,
                    .furthestEnd = endTick,
                    .leftIndex = NO_POSITION,
                    .rightIndex = NO_POSITION,
                    // Height includes `this Node`, so never 0.
                    .height = 1,
                    // Parent is just currentPosition.
                    .parent = currentPosition,
                });

                // Need to tell Node's parent that it has a new child.
                goingLeft ? m_nodes[currentPosition].leftIndex = index :
                            m_nodes[currentPosition].rightIndex = index;

                // Now, now I need to recalculate heights in `other` direction.
                currentPosition = index;
                while (true) {
                    currentPosition = m_nodes[currentPosition].parent;

                    if (currentPosition == NO_POSITION) {
                        // I hit bottom (or top, I'm having problems visualizing).
                        return;
                    }

                    m_nodes[currentPosition].height = calculateNodeHeight(currentPosition);

                    // I need to rebalance the tree.
                    auto const height = getChildrenHeightDifference(currentPosition);

                    // I lost track a bit, this `should` be double rotate from wikipedia.
                    if (currentPosition != 0 && height == 2) {
                        if (getChildrenHeightDifference(m_nodes[currentPosition].rightIndex) < 0) {
                            rotate(m_nodes[currentPosition].rightIndex);
                        }
                        rotate(currentPosition);
                    } else if (currentPosition != 0 && height == -2) {
                        if (getChildrenHeightDifference(m_nodes[currentPosition].leftIndex) > 0) {
                            rotate(m_nodes[currentPosition].leftIndex);
                        }
                        rotate(currentPosition);
                    }
                }
            }

            currentPosition = nextPosition;
        }
    }

private:
    std::vector<Node> m_nodes;

    // Returns height of the specified Node.
    std::uint32_t calculateNodeHeight(std::uint32_t const nodeIndex) const
    {
        auto& node = m_nodes[nodeIndex];
        auto const leftHeight = node.leftIndex == NO_POSITION ? 0 : m_nodes[node.leftIndex].height;
        auto const rightHeight = node.rightIndex == NO_POSITION ? 0 :
                                                                  m_nodes[node.rightIndex].height;

        return (leftHeight < rightHeight ? rightHeight : leftHeight) + 1;
    }

    std::uint32_t calculateFurthestEnd(std::uint32_t const nodeIndex) const
    {
        auto& node = m_nodes[nodeIndex];
        auto const nodeEnd = node.endTick;
        auto const leftEnd = node.leftIndex == NO_POSITION ? 0 :
                                                             m_nodes[node.leftIndex].furthestEnd;
        auto const rightEnd = node.rightIndex == NO_POSITION ? 0 :
                                                               m_nodes[node.rightIndex].furthestEnd;

        return std::max({ nodeEnd, leftEnd, rightEnd });
    }

    // Returns difference in `height` of children of specified Node with its index.
    // - left leaning
    // + right leaning
    std::int32_t getChildrenHeightDifference(std::uint32_t const nodeIndex) const
    {
        auto& node = m_nodes[nodeIndex];
        return (node.rightIndex == NO_POSITION ? 0 : calculateNodeHeight(node.rightIndex)) -
               (node.leftIndex == NO_POSITION ? 0 : calculateNodeHeight(node.leftIndex));
    }

    // Unsurprisingly, rotates nodes in tree.
    void rotate(std::uint32_t const nodeIndex)
    {
        auto& node = m_nodes[nodeIndex];
        // + rotate left
        // - rotate right
        // 0 no rotate
        auto const childrenHeightDifference = getChildrenHeightDifference(nodeIndex);

        if (childrenHeightDifference == 0) {
            // Even heights and nothing to do, yo.
            return;
        }

        /*
         * Initial state:
         *
         *           pp
         *           |
         *           p
         *         /   \
         *       cl     cr
         *      /  \   /  \
         *     a    b c    d
         *
         * Rotate left (c moves from cr to p):
         *
         *             pp
         *             |
         *             cr
         *            /  \
         *           p    d
         *         /   \
         *       cl     c
         *      /  \
         *     a    b
         *
         * Rotate right (b moves from cl to p):
         *
         *         pp
         *         |
         *         cl
         *        /  \
         *       a    p
         *          /   \
         *         b     cr
         *              /  \
         *             c    d
         */

        auto const p = nodeIndex;
        auto const pp = node.parent;

        auto rotateImpl = [this, &p, &pp, rotateLeft = (childrenHeightDifference > 0)](
                              std::uint32_t const nodeToRotate,
                              std::uint32_t const childNodeToRotate) {
            // cr changes.
            m_nodes[nodeToRotate].parent = pp;
            if (rotateLeft) {
                m_nodes[nodeToRotate].leftIndex = p;
            } else {
                m_nodes[nodeToRotate].rightIndex = p;
            }

            // p changes.
            if (rotateLeft) {
                m_nodes[p].rightIndex = childNodeToRotate;
            } else {
                m_nodes[p].leftIndex = childNodeToRotate;
            }
            m_nodes[p].parent = nodeToRotate;

            // c changes.
            if (childNodeToRotate != NO_POSITION) {
                m_nodes[childNodeToRotate].parent = p;
            }

            // pp changes.
            m_nodes[pp].leftIndex == p ? m_nodes[pp].leftIndex = nodeToRotate :
                                         m_nodes[pp].rightIndex = nodeToRotate;

            // height changes.
            m_nodes[p].height = calculateNodeHeight(p);
            m_nodes[nodeToRotate].height = calculateNodeHeight(nodeToRotate);

            // furthestEnd changes.
            m_nodes[p].furthestEnd = calculateFurthestEnd(p);
            m_nodes[nodeToRotate].furthestEnd = calculateFurthestEnd(nodeToRotate);
        };

        if (childrenHeightDifference > 0) {
            // Rotate left.
            auto const cr = m_nodes[p].rightIndex;
            auto const c = m_nodes[cr].leftIndex;

            rotateImpl(cr, c);

        } else {
            // Rotate right.
            auto const cl = m_nodes[p].leftIndex;
            auto const b = m_nodes[cl].rightIndex;

            rotateImpl(cl, b);
        }
    }
};

}   // namespace pianolexia::timeline
