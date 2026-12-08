// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class FTreeVisual_PM {
public:
    auto Copy(xray::render::render_gl::dxRender_Visual*);
    FTreeVisual_PM();
    auto Load(char const*, IReader*, unsigned int);
    auto Release();
    auto Render(xray::render::render_gl::CBackend&, float, bool);
    ~FTreeVisual_PM();
};
} // namespace render_gl
} // namespace render
} // namespace xray
