// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CBlender_Compile {
public:
    CBlender_Compile();
    auto PassBegin();
    auto PassEnd();
    auto PassSET_Blend(int, unsigned int, unsigned int, int, unsigned int);
    auto PassSET_LightFog(int, int);
    auto PassSET_Shaders(char const*, char const*, char const*, char const*, char const*);
    auto PassSET_ZB(int, int, int);
    auto PassSET_ablend_aref(int, unsigned int);
    auto PassSET_ablend_mode(int, unsigned int, unsigned int);
    auto SampledImage(char const*, char const*, shared_str);
    auto SetMapping();
    auto SetParams(int, bool);
    auto SetupSampler(unsigned int, char const*);
    auto StageBegin();
    auto StageEnd();
    auto StageSET_Address(unsigned int);
    auto StageSET_Alpha(unsigned int, unsigned int, unsigned int);
    auto StageSET_Color(unsigned int, unsigned int, unsigned int);
    auto StageSET_Color3(unsigned int, unsigned int, unsigned int, unsigned int);
    auto StageSET_TMC(char const*, char const*, char const*, int);
    auto StageSET_XForm(unsigned int, unsigned int);
    auto StageTemplate_LMAP0();
    auto Stage_Constant(char const*);
    auto Stage_Matrix(char const*, int);
    auto Stage_Texture(char const*, unsigned int, unsigned int, unsigned int, unsigned int);
    auto _cpp_Compile(xray::render::render_gl::ShaderElement*);
    auto _lua_Compile(char const*, char const*);
    auto i_Address(unsigned int, unsigned int);
    auto i_BorderColor(unsigned int, unsigned int);
    auto i_Comparison(unsigned int, unsigned int);
    auto i_Filter(unsigned int, unsigned int, unsigned int, unsigned int);
    auto i_Filter_Aniso(unsigned int, unsigned int);
    auto i_Filter_Mag(unsigned int, unsigned int);
    auto i_Filter_Min(unsigned int, unsigned int);
    auto i_Filter_Mip(unsigned int, unsigned int);
    auto i_Projective(unsigned int, bool);
    auto i_Sampler(char const*) const;
    auto i_Texture(unsigned int, char const*);
    auto r_ColorWriteEnable(bool, bool, bool, bool);
    auto r_Constant(char const*, xray::render::render_gl::R_constant_setup*);
    auto r_CullMode(_D3DCULL);
    auto r_End();
    auto r_Pass(char const*, char const*, bool, int, int, int, _D3DBLEND, _D3DBLEND, int, unsigned int);
    auto r_Pass(char const*, char const*, char const*, bool, int, int, int, _D3DBLEND, _D3DBLEND, int, unsigned int);
    auto r_Sampler(char const*, char const*, bool, unsigned int, unsigned int, unsigned int, unsigned int);
    auto r_Sampler_clf(char const*, char const*, bool);
    auto r_Sampler_clw(char const*, char const*, bool);
    auto r_Sampler_cmp(char const*, char const*, bool);
    auto r_Sampler_rtf(char const*, char const*, bool);
    auto r_Stencil(int, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int);
    auto r_StencilRef(unsigned int);
    ~CBlender_Compile();
};
} // namespace render_gl
} // namespace render
} // namespace xray
