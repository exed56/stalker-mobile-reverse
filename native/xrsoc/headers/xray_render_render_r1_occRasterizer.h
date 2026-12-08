// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class occRasterizer {
public:
    auto clear();
    occRasterizer();
    auto on_dbg_render();
    auto propagade();
    auto rasterize(xray::render::render_r1::occTri*);
    auto test(float, float, float, float, float);
    ~occRasterizer();
};
} // namespace render_r1
} // namespace render
} // namespace xray
