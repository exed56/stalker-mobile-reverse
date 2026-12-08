// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CRenderTarget {
public:
    CRenderTarget();
    auto accum_direct(xray::render::render_gl::CBackend&, unsigned int);
    auto accum_direct_blend(xray::render::render_gl::CBackend&);
    auto accum_direct_cascade(xray::render::render_gl::CBackend&, unsigned int, Fmatrix&, Fmatrix&, float);
    auto accum_direct_f(xray::render::render_gl::CBackend&, unsigned int);
    auto accum_direct_lum(xray::render::render_gl::CBackend&);
    auto accum_direct_volumetric(unsigned int, unsigned int, Fmatrix const&);
    auto accum_omnip_geom_create();
    auto accum_omnip_geom_destroy();
    auto accum_point(xray::render::render_gl::CBackend&, xray::render::render_gl::light*);
    auto accum_point_geom_create();
    auto accum_point_geom_destroy();
    auto accum_reflected(xray::render::render_gl::CBackend&, xray::render::render_gl::light*);
    auto accum_spot(xray::render::render_gl::CBackend&, xray::render::render_gl::light*);
    auto accum_spot_geom_create();
    auto accum_spot_geom_destroy();
    auto accum_volumetric(xray::render::render_gl::CBackend&, xray::render::render_gl::light*);
    auto accum_volumetric_geom_create();
    auto accum_volumetric_geom_destroy();
    auto anomaly_copy_generic(float, float);
    auto anomaly_screen_quad(resptr_core<xray::render::render_gl::Shader, xray::render::render_gl::resptrcode_shader>&, float, float);
    auto begin_pda();
    auto build_textures();
    auto copy_scope();
    auto create_minmax_SM(xray::render::render_gl::CBackend&);
    auto disable_aniso();
    auto draw_volume(xray::render::render_gl::CBackend&, xray::render::render_gl::light*);
    auto enable_dbt_bounds(xray::render::render_gl::light*);
    auto enable_scissor(xray::render::render_gl::light*);
    auto end_pda();
    auto increment_light_marker(xray::render::render_gl::CBackend&);
    auto mark_msaa_edges();
    auto need_to_render_sunshafts();
    auto phase_3dss_reticle();
    auto phase_accumulator(xray::render::render_gl::CBackend&);
    auto phase_anomaly_gasmask();
    auto phase_anomaly_sunshafts();
    auto phase_bloom();
    auto phase_combine();
    auto phase_combine_volumetric();
    auto phase_downsamp();
    auto phase_luminance();
    auto phase_occq();
    auto phase_pp();
    auto phase_scene_begin();
    auto phase_scene_end();
    auto phase_scene_prepare();
    auto phase_smap_direct(xray::render::render_gl::CBackend&, xray::render::render_gl::light*, unsigned int);
    auto phase_smap_direct_tsh(xray::render::render_gl::CBackend&, xray::render::render_gl::light*, unsigned int);
    auto phase_smap_spot(xray::render::render_gl::CBackend&, xray::render::render_gl::light*);
    auto phase_smap_spot_clear(xray::render::render_gl::CBackend&);
    auto phase_smap_spot_tsh(xray::render::render_gl::CBackend&, xray::render::render_gl::light*);
    auto phase_ssao();
    auto phase_vol_accumulator(xray::render::render_gl::CBackend&);
    auto phase_wallmarks();
    auto reset_light_marker(xray::render::render_gl::CBackend&, bool);
    auto s3ds_copy_depth();
    auto u_DBT_disable();
    auto u_DBT_enable(float, float);
    auto u_calc_tc_duality_ss(_vector2<float>&, _vector2<float>&, _vector2<float>&, _vector2<float>&);
    auto u_calc_tc_noise(_vector2<float>&, _vector2<float>&);
    auto u_compute_texgen_jitter(xray::render::render_gl::CBackend&, Fmatrix&);
    auto u_compute_texgen_screen(xray::render::render_gl::CBackend&, Fmatrix&);
    auto u_need_CM();
    auto u_need_PP();
    auto u_setrt(xray::render::render_gl::CBackend&, resptr_core<xray::render::render_gl::CRT, xray::render::render_gl::resptrcode_crt> const&, resptr_core<xray::render::render_gl::CRT, xray::render::render_gl::resptrcode_crt> const&, resptr_core<xray::render::render_gl::CRT, xray::render::render_gl::resptrcode_crt> const&);
    auto u_setrt(xray::render::render_gl::CBackend&, resptr_core<xray::render::render_gl::CRT, xray::render::render_gl::resptrcode_crt> const&, resptr_core<xray::render::render_gl::CRT, xray::render::render_gl::resptrcode_crt> const&, resptr_core<xray::render::render_gl::CRT, xray::render::render_gl::resptrcode_crt> const&, resptr_core<xray::render::render_gl::CRT, xray::render::render_gl::resptrcode_crt> const&);
    auto u_setrt(xray::render::render_gl::CBackend&, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int);
    auto u_stencil_optimize(xray::render::render_gl::CBackend&, xray::render::render_gl::CRenderTarget::eStencilOptimizeMode);
    auto use_minmax_sm_this_frame();
    ~CRenderTarget();
};
} // namespace render_gl
} // namespace render
} // namespace xray
