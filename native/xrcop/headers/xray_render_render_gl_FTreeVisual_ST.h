// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class FTreeVisual_ST {
public:
    auto Copy(xray::render::render_gl::dxRender_Visual*);
    FTreeVisual_ST();
    auto Load(char const*, IReader*, unsigned int);
    auto Release();
    auto Render(xray::render::render_gl::CBackend&, float, bool);
    ~FTreeVisual_ST();
};
} // namespace render_gl
} // namespace render
} // namespace xray
