// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
namespace PS {
class CPEDef {
public:
    CPEDef();
    auto CreateShader();
    auto DestroyShader();
    auto ExecuteAnimate(PAPI::Particle*, unsigned int, float);
    auto ExecuteCollision(PAPI::Particle*, unsigned int, float, xray::render::render_r1::PS::CParticleEffect*, int (*)(xray::render::render_r1::PS::CParticleEffect*, PAPI::Particle&, _vector3<float> const&, _vector3<float> const&)) const;
    auto Load(IReader&);
    auto Load2(CInifile&);
    auto Save(IWriter&);
    auto Save2(CInifile&);
    auto SetName(char const*);
    ~CPEDef();
};
} // namespace PS
} // namespace render_r1
} // namespace render
} // namespace xray
