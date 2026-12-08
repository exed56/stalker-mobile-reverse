// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CBackend {
public:
    auto DestroyDebugDraw();
    auto InitializeDebugDraw();
    auto Invalidate();
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto OnFrameBegin();
    auto OnFrameEnd();
    auto SetupStates();
    auto apply_lmaterial();
    auto dbg_DIP(_D3DPRIMITIVETYPE, resptr_core<xray::render::render_gl::SGeometry, xray::render::render_gl::resptrcode_geom>, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int);
    auto dbg_DP(_D3DPRIMITIVETYPE, resptr_core<xray::render::render_gl::SGeometry, xray::render::render_gl::resptrcode_geom>, unsigned int, unsigned int);
    auto dbg_OverdrawBegin();
    auto dbg_OverdrawEnd();
    auto dbg_SetRS(_D3DRENDERSTATETYPE, unsigned int);
    auto dbg_SetSS(unsigned int, _D3DSAMPLERSTATETYPE, unsigned int);
    auto set_ClipPlanes(unsigned int, Fmatrix*, unsigned int);
    auto set_ClipPlanes(unsigned int, Fplane*, unsigned int);
    auto set_Textures(xray::render::render_gl::STextureList*);
};
} // namespace render_gl
} // namespace render
} // namespace xray
