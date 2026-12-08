// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
class render_gl {
public:
    auto BuildMatrix(Fmatrix&, float, _vector3<float>, _vector3<float> const&);
    auto ConvertVertexDeclaration(_D3DVERTEXELEMENT9 const*, xray::render::render_gl::SDeclaration*);
    auto GenerateStrips(unsigned short const*, int, std::__ndk1::vector<xray::render::render_gl::PrimitiveGroup, xalloc<xray::render::render_gl::PrimitiveGroup> >&);
    auto GetDeclLength(_D3DVERTEXELEMENT9 const*);
    auto GetDeclVertexSize(_D3DVERTEXELEMENT9 const*, unsigned int);
    auto GetFVFVertexSize(unsigned int);
    auto GetRendererModule();
    auto OnDebugCallback(unsigned int, unsigned int, unsigned int, unsigned int, int, char const*, void const*);
    auto OnGroupParticleBirth(void*, unsigned int, PAPI::Particle&, unsigned int);
    auto OnGroupParticleDead(void*, unsigned int, PAPI::Particle&, unsigned int);
    auto RemapIndices(std::__ndk1::vector<xray::render::render_gl::PrimitiveGroup, xalloc<xray::render::render_gl::PrimitiveGroup> > const&, unsigned short, std::__ndk1::vector<xray::render::render_gl::PrimitiveGroup, xalloc<xray::render::render_gl::PrimitiveGroup> >&);
    auto SetCacheSize(unsigned int);
    auto SetGLVertexPointer(xray::render::render_gl::SDeclaration*, unsigned long);
    auto SetListsOnly(bool);
    auto SetMinStripSize(unsigned int);
    auto SetStitchStrips(bool);
    auto SetVertexDeclaration(_D3DVERTEXELEMENT9 const*, unsigned long);
    auto Skin1W(xray::render::render_gl::vertRender*, vertBoned1W*, unsigned int, CBoneInstance*);
    auto Skin2W(xray::render::render_gl::vertRender*, vertBoned2W*, unsigned int, CBoneInstance*);
    auto Skin3W(xray::render::render_gl::vertRender*, vertBoned3W*, unsigned int, CBoneInstance*);
    auto Skin4W(xray::render::render_gl::vertRender*, vertBoned4W*, unsigned int, CBoneInstance*);
    auto UpdateVSync();
    auto bwdithermap(int, int (*) [16]);
    auto calc_texture_size(int, unsigned int, unsigned long);
    auto cmp_rt(xray::render::render_gl::CRT const*, xray::render::render_gl::CRT const*);
    auto cmp_tl(std::__ndk1::pair<unsigned int, resptr_core<xray::render::render_gl::CTexture, xray::render::render_gl::resptrcode_texture> > const&, std::__ndk1::pair<unsigned int, resptr_core<xray::render::render_gl::CTexture, xray::render::render_gl::resptrcode_texture> > const&);
    auto fix_texture_name(char*);
    auto fix_texture_thm_name(char*);
    auto fpack(float);
    auto fpackZ(float);
    auto get_pos_bones(vertBoned1W const&, _vector3<float>&, xray::render::render_gl::CKinematics*);
    auto get_pos_bones(vertBoned2W const&, _vector3<float>&, xray::render::render_gl::CKinematics*);
    auto get_pos_bones(vertBoned3W const&, _vector3<float>&, xray::render::render_gl::CKinematics*);
    auto get_pos_bones(vertBoned4W const&, _vector3<float>&, xray::render::render_gl::CKinematics*);
    auto get_texture_load_lod(char const*);
    auto gl_draw_check_after(unsigned int);
    auto gl_draw_check_before(unsigned int);
    auto gles_has_bptc();
    auto gles_has_s3tc();
    auto hclip(float, float);
    auto i_edge(int, int, int, int);
    auto i_scan(int, float, float, float, float, float, float);
    auto i_section_b0();
    auto i_section_b1();
    auto i_section_t0();
    auto i_section_t1();
    auto i_test(int, int);
    auto manually_assign_texture(resptr_core<xray::render::render_gl::Shader, xray::render::render_gl::resptrcode_shader>&, char const*, char const*);
    auto open_shader(char const*);
    auto ped_sort_pred(xray::render::render_gl::PS::CPEDef const*, xray::render::render_gl::PS::CPEDef const*);
    auto pgd_sort_pred(xray::render::render_gl::PS::CPGDef const*, xray::render::render_gl::PS::CPGDef const*);
    auto shared(xray::render::render_gl::occTri*, xray::render::render_gl::occTri*);
    auto simplify_texture(char (&) [8192]);
    auto texture_preread(char const*);
    auto texture_preread_clear();
    auto texture_prewarm(char const*);
    auto tri_vs_sphere_intersect(_vector3<float>&, float, _vector3<float>&, _vector3<float>&, _vector3<float>&);
    auto uber_deffer(xray::render::render_gl::CBlender_Compile&, bool, char const*, char const*, int, char const*, bool);
    auto vpack(_vector3<float> const&);
    auto vunpack(_vector3<int> const&);
    auto vunpack(int, int, int);
    auto xrRender_initconsole();
    auto xrRender_test_hw();
    auto xrSimulate(std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&, int);
    auto xrStripify(std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&, std::__ndk1::vector<unsigned short, xalloc<unsigned short> >&, int, int);
};
} // namespace render
} // namespace xray
