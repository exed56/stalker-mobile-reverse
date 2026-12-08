// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CRender {
public:
    auto AfterWorldRender();
    auto BeforeWorldRender();
    auto BeginPdaUI();
    CRender();
    auto Calculate();
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto End();
    auto EndPdaUI();
    auto GetCurrentContext() const;
    auto LoadBuffers(CStreamReader*, bool);
    auto LoadLights(IReader*);
    auto LoadSWIs(CStreamReader*);
    auto LoadSectors(IReader*);
    auto LoadVisuals(IReader*);
    auto MakeContextCurrent(IRender::RenderContext);
    auto OnCameraUpdated();
    auto OnFrame();
    auto Render();
    auto RenderMenu();
    auto Screenshot(IRender::ScreenshotMode, char const*);
    auto SetPostProcessParams(SPPInfo const&);
    auto addShaderOption(char const*, char const*);
    auto add_SkeletonWallmark(Fmatrix const*, IKinematics*, IWallMarkArray*, _vector3<float> const&, _vector3<float> const&, float);
    auto add_SkeletonWallmark(Fmatrix const*, xray::render::render_gl::CKinematics*, resptr_core<xray::render::render_gl::Shader, xray::render::render_gl::resptrcode_shader>&, _vector3<float> const&, _vector3<float> const&, float);
    auto add_SkeletonWallmark(intrusive_ptr<xray::render::render_gl::CSkeletonWallmark, intrusive_base>);
    auto add_StaticWallmark(FactoryPtr<IUIShader> const&, _vector3<float> const&, float, CDB::TRI*, _vector3<float>*);
    auto add_StaticWallmark(IWallMarkArray*, _vector3<float> const&, float, CDB::TRI*, _vector3<float>*);
    auto add_StaticWallmark(resptr_core<xray::render::render_gl::Shader, xray::render::render_gl::resptrcode_shader>&, _vector3<float> const&, float, CDB::TRI*, _vector3<float>*);
    auto add_Visual(unsigned int, IRenderable*, IRenderVisual*, Fmatrix&);
    auto blender_create(unsigned long);
    auto blender_destroy(xray::render::render_gl::IBlender*&);
    auto clear_static_wallmarks();
    auto create();
    auto destroy();
    auto drain_frame_tasks();
    auto getIB(int, bool);
    auto getSWI(int);
    auto getShader(int);
    auto getVB(int, bool);
    auto getVB_Format(int, bool);
    auto getVisual(int);
    auto glow_create();
    auto level_Load(IReader*);
    auto level_Unload();
    auto light_create();
    auto model_Create(char const*, IReader*);
    auto model_CreateChild(char const*, IReader*);
    auto model_CreateDM(IReader*);
    auto model_CreatePE(char const*);
    auto model_CreateParticles(char const*);
    auto model_Delete(IRenderVisual*&, bool);
    auto model_Delete(xray::render::render_gl::IRender_DetailModel*&);
    auto model_Duplicate(IRenderVisual*);
    auto models_Clear(bool);
    auto models_Prefetch();
    auto occ_visible(Fbox3&);
    auto occ_visible(svector<_vector3<float>, 48ul>&);
    auto occ_visible(vis_data&);
    auto render_forward();
    auto render_indirect(xray::render::render_gl::light*) const;
    auto render_lights(xray::render::render_gl::light_Package&);
    auto reset_begin();
    auto reset_end();
    auto rimp_select_sh_dynamic(xray::render::render_gl::dxRender_Visual*, float, unsigned int);
    auto rimp_select_sh_static(xray::render::render_gl::dxRender_Visual*, float, unsigned int);
    auto rmFar(xray::render::render_gl::CBackend&);
    auto rmNear(xray::render::render_gl::CBackend&);
    auto rmNormal(xray::render::render_gl::CBackend&);
    auto ros_create(IRenderable*);
    auto ros_destroy(IRender_ObjectSpecific*&);
    auto shader_compile(char const*, IReader*, char const*, char const*, unsigned int, void*&);
    auto texture_load(char const*, unsigned int&, unsigned int&, _vector2<int>*);
    auto texture_prepare(char const* const*, unsigned long);
    auto texture_prepare_drop();
    ~CRender();
};
} // namespace render_gl
} // namespace render
} // namespace xray
