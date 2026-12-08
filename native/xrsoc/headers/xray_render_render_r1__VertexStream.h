// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class _VertexStream {
public:
    auto Create();
    auto Destroy();
    auto Lock(unsigned int, unsigned int, unsigned int&);
    auto Unlock(unsigned int, unsigned int);
    auto reset_begin();
    auto reset_end();
    auto ring_create();
    auto ring_destroy();
    auto ring_switch();
};
} // namespace render_r1
} // namespace render
} // namespace xray
