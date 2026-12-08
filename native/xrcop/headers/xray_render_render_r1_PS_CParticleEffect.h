// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
namespace PS {
class CParticleEffect {
public:
    CParticleEffect();
    auto Compile(xray::render::render_r1::PS::CPEDef*);
    auto Copy(xray::render::render_r1::dxRender_Visual*);
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto OnFrame(unsigned int);
    auto ParticleRenderStream(xray::render::render_r1::FVF::LIT*, unsigned int, PAPI::Particle*);
    auto ParticlesCount();
    auto Play();
    auto RefreshShader();
    auto Render(xray::render::render_r1::CBackend&, float, bool);
    auto SetBirthDeadCB(void (*)(void*, unsigned int, PAPI::Particle&, unsigned int), void (*)(void*, unsigned int, PAPI::Particle&, unsigned int), void*, unsigned int) const;
    auto Stop(int);
    auto UpdateParent(Fmatrix const&, _vector3<float> const&, int);
    ~CParticleEffect();
};
} // namespace PS
} // namespace render_r1
} // namespace render
} // namespace xray
