// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CGlowManager {
public:
    CGlowManager();
    auto Load(IReader*);
    auto Render();
    auto Unload();
    auto add(resptr_core<IRender_Glow, resptrcode_glow>);
    auto render_hw();
    auto render_selected();
    auto render_sw();
    ~CGlowManager();
};
} // namespace render_r1
} // namespace render
} // namespace xray
