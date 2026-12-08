// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CRender {
public:
    auto AfterWorldRender();
    auto ApplyBlur2(xray::render::render_r1::FVF::TL2uv*, unsigned int) const;
    auto ApplyBlur4(xray::render::render_r1::FVF::TL4uv*, unsigned int, unsigned int, float) const;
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
    auto OnDeviceCreate(char const*);
    auto OnFrame();
    auto Render();
    auto RenderMenu();
    auto Screenshot(IRender::ScreenshotMode, char const*);
    auto SetPostProcessParams(SPPInfo const&);
    auto add_SkeletonWallmark(Fmatrix const*, IKinematics*, IWallMarkArray*, _vector3<float> const&, _vector3<float> const&, float);
    auto add_SkeletonWallmark(Fmatrix const*, xray::render::render_r1::CKinematics*, resptr_core<xray::render::render_r1::Shader, xray::render::render_r1::resptrcode_shader>&, _vector3<float> const&, _vector3<float> const&, float);
    auto add_SkeletonWallmark(intrusive_ptr<xray::render::render_r1::CSkeletonWallmark, intrusive_base>);
    auto add_StaticWallmark(FactoryPtr<IUIShader> const&, _vector3<float> const&, float, CDB::TRI*, _vector3<float>*);
    auto add_StaticWallmark(IWallMarkArray*, _vector3<float> const&, float, CDB::TRI*, _vector3<float>*);
    auto add_StaticWallmark(resptr_core<xray::render::render_r1::Shader, xray::render::render_r1::resptrcode_shader>&, _vector3<float> const&, float, CDB::TRI*, _vector3<float>*);
    auto add_Visual(unsigned int, IRenderable*, IRenderVisual*, Fmatrix&);
    auto apply_object(xray::render::render_r1::CBackend&, IRenderable*);
    auto blender_create(unsigned long);
    auto blender_destroy(xray::render::render_r1::IBlender*&);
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
    auto model_Delete(xray::render::render_r1::IRender_DetailModel*&);
    auto model_Duplicate(IRenderVisual*);
    auto models_Clear(bool);
    auto models_Prefetch();
    auto occ_visible(Fbox3&);
    auto occ_visible(svector<_vector3<float>, 48ul>&);
    auto occ_visible(vis_data&);
    auto reset_begin();
    auto reset_end();
    auto rimp_select_sh_dynamic(xray::render::render_r1::dxRender_Visual*, float, unsigned int);
    auto rimp_select_sh_static(xray::render::render_r1::dxRender_Visual*, float, unsigned int);
    auto rmFar(xray::render::render_r1::CBackend&);
    auto rmNear(xray::render::render_r1::CBackend&);
    auto rmNormal(xray::render::render_r1::CBackend&);
    auto ros_create(IRenderable*);
    auto ros_destroy(IRender_ObjectSpecific*&);
    auto set_Object(IRenderable*, unsigned int);
    auto shader_compile(char const*, IReader*, char const*, char const*, unsigned int, void*&);
    auto texture_load(char const*, unsigned int&, unsigned int&, _vector2<int>*);
    auto texture_prepare(char const* const*, unsigned long);
    auto texture_prepare_drop();
    ~CRender();
};
} // namespace render_r1
} // namespace render
} // namespace xray
