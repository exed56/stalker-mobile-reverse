// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
class render_r1 {
public:
    auto BuildMatrix(Fmatrix&, float, _vector3<float>, _vector3<float> const&);
    auto ConvertVertexDeclaration(_D3DVERTEXELEMENT9 const*, xray::render::render_r1::SDeclaration*);
    auto GetDeclLength(_D3DVERTEXELEMENT9 const*);
    auto GetDeclVertexSize(_D3DVERTEXELEMENT9 const*, unsigned int);
    auto GetFVFVertexSize(unsigned int);
    auto GetRendererModule();
    auto OnDebugCallback(unsigned int, unsigned int, unsigned int, unsigned int, int, char const*, void const*);
    auto OnGroupParticleBirth(void*, unsigned int, PAPI::Particle&, unsigned int);
    auto OnGroupParticleDead(void*, unsigned int, PAPI::Particle&, unsigned int);
    auto PLCCalc(int&, int&, int&, _vector3<float> const&, _vector3<float> const*, _vector3<float> const&, xray::render::render_r1::light const*, float, _vector3<float> const&);
    auto SetGLVertexPointer(xray::render::render_r1::SDeclaration*, unsigned long);
    auto SetVertexDeclaration(_D3DVERTEXELEMENT9 const*, unsigned long);
    auto Skin1W(xray::render::render_r1::vertRender*, vertBoned1W*, unsigned int, CBoneInstance*);
    auto Skin2W(xray::render::render_r1::vertRender*, vertBoned2W*, unsigned int, CBoneInstance*);
    auto Skin3W(xray::render::render_r1::vertRender*, vertBoned3W*, unsigned int, CBoneInstance*);
    auto Skin4W(xray::render::render_r1::vertRender*, vertBoned4W*, unsigned int, CBoneInstance*);
    auto UpdateVSync();
    auto bwdithermap(int, int (*) [16]);
    auto calc_texture_size(int, unsigned int, unsigned long);
    auto clipD(float);
    auto cmp_rt(xray::render::render_r1::CRT const*, xray::render::render_r1::CRT const*);
    auto cmp_tl(std::__ndk1::pair<unsigned int, resptr_core<xray::render::render_r1::CTexture, xray::render::render_r1::resptrcode_texture> > const&, std::__ndk1::pair<unsigned int, resptr_core<xray::render::render_r1::CTexture, xray::render::render_r1::resptrcode_texture> > const&);
    auto fix_texture_name(char*);
    auto fix_texture_thm_name(char*);
    auto get_pos_bones(vertBoned1W const&, _vector3<float>&, xray::render::render_r1::CKinematics*);
    auto get_pos_bones(vertBoned2W const&, _vector3<float>&, xray::render::render_r1::CKinematics*);
    auto get_pos_bones(vertBoned3W const&, _vector3<float>&, xray::render::render_r1::CKinematics*);
    auto get_pos_bones(vertBoned4W const&, _vector3<float>&, xray::render::render_r1::CKinematics*);
    auto get_texture_load_lod(char const*);
    auto gl_draw_check_after(unsigned int);
    auto gl_draw_check_before(unsigned int);
    auto gles_has_bptc();
    auto gles_has_s3tc();
    auto glow_compare(resptr_core<IRender_Glow, resptrcode_glow>, resptr_core<IRender_Glow, resptrcode_glow>);
    auto i_edge(int, int, int, int);
    auto i_scan(int, float, float, float, float, float, float);
    auto i_section_b0();
    auto i_section_b1();
    auto i_section_t0();
    auto i_section_t1();
    auto i_test(int, int);
    auto open_shader(char const*);
    auto ped_sort_pred(xray::render::render_r1::PS::CPEDef const*, xray::render::render_r1::PS::CPEDef const*);
    auto pgd_sort_pred(xray::render::render_r1::PS::CPGDef const*, xray::render::render_r1::PS::CPGDef const*);
    auto shared(xray::render::render_r1::occTri*, xray::render::render_r1::occTri*);
    auto simplify_texture(char (&) [8192]);
    auto texture_preread(char const*);
    auto texture_preread_clear();
    auto texture_prewarm(char const*);
    auto xrRender_initconsole();
};
} // namespace render
} // namespace xray
