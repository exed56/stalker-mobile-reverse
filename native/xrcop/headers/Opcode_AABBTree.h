// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace Opcode {
class AABBTree {
public:
    AABBTree();
    auto Build(Opcode::AABBTreeBuilder*);
    auto ComputeDepth() const;
    auto GetUsedBytes() const;
    auto IsComplete() const;
    ~AABBTree();
};
} // namespace Opcode
