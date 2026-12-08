// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class FTreeVisual_ST {
public:
    auto Copy(xray::render::render_r1::dxRender_Visual*);
    FTreeVisual_ST();
    auto Load(char const*, IReader*, unsigned int);
    auto Release();
    auto Render(xray::render::render_r1::CBackend&, float, bool);
    ~FTreeVisual_ST();
};
} // namespace render_r1
} // namespace render
} // namespace xray
