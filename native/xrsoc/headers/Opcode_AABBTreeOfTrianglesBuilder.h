// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace Opcode {
class AABBTreeOfTrianglesBuilder {
public:
    auto ComputeGlobalBox(unsigned int const*, unsigned int, Meshmerizer::AABB&) const;
    auto GetSplittingValue(unsigned int const*, unsigned int, Meshmerizer::AABB const&, unsigned int) const;
    auto GetSplittingValue(unsigned int, unsigned int) const;
};
} // namespace Opcode
