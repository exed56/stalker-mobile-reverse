// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace Opcode {
class AABBTreeNode {
public:
    AABBTreeNode();
    auto Split(unsigned int, Opcode::AABBTreeBuilder*);
    auto Subdivide(Opcode::AABBTreeBuilder*);
    auto _BuildHierarchy(Opcode::AABBTreeBuilder*);
    auto destroy(Opcode::AABBTreeBuilder*);
    ~AABBTreeNode();
};
} // namespace Opcode
