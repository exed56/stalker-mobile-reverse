// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class R_dsgraph_structure {
public:
    auto add_leafs_dynamic(IRenderable*, xray::render::render_r1::dxRender_Visual*, Fmatrix&);
    auto add_leafs_static(xray::render::render_r1::dxRender_Visual*);
    auto add_static(xray::render::render_r1::dxRender_Visual*, CFrustum const&, unsigned int);
    auto anomaly_valuable(xray::render::render_r1::dxRender_Visual*, Fmatrix const*) const;
    auto build_subspace();
    auto detect_sector(_vector3<float> const&);
    auto detect_sector(_vector3<float> const&, _vector3<float>&);
    auto insert_dynamic(IRenderable*, xray::render::render_r1::dxRender_Visual*, Fmatrix&, _vector3<float>&);
    auto insert_static(xray::render::render_r1::dxRender_Visual*);
    auto load(std::__ndk1::vector<xray::render::render_r1::CSector::level_sector_data_t, xalloc<xray::render::render_r1::CSector::level_sector_data_t> > const&, std::__ndk1::vector<xray::render::render_r1::CPortal::level_portal_data_t, xalloc<xray::render::render_r1::CPortal::level_portal_data_t> > const&);
    auto render_R1_box(unsigned long, Fbox3&, int);
    auto render_distort();
    auto render_emissive();
    auto render_graph(unsigned int);
    auto render_hud();
    auto render_hud_ui(bool);
    auto render_lods(bool, bool);
    auto render_scope_sorted();
    auto render_sorted();
    auto render_wmarks();
    auto scope_hud();
    auto scope_hud_sorted();
    auto unload();
};
} // namespace render_r1
} // namespace render
} // namespace xray
