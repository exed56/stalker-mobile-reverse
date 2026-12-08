// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class VertexStreamBuffer {
public:
    auto Create(unsigned long);
    auto Destroy();
    auto IsValid() const;
    auto Map(unsigned long, unsigned long, bool, bool);
    auto Unmap();
    auto Unmap(unsigned long);
    ~VertexStreamBuffer();
};
} // namespace render_gl
} // namespace render
} // namespace xray
