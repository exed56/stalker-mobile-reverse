// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CLight_DB {
public:
    CLight_DB();
    auto Create();
    auto Load(IReader*);
    auto Unload();
    auto Update();
    auto add_light(xray::render::render_r1::light*);
    ~CLight_DB();
};
} // namespace render_r1
} // namespace render
} // namespace xray
