// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CLight_DB {
public:
    CLight_DB();
    auto Create();
    auto Load(IReader*);
    auto LoadHemi();
    auto Unload();
    auto Update();
    auto add_light(xray::render::render_gl::light*);
    ~CLight_DB();
};
} // namespace render_gl
} // namespace render
} // namespace xray
