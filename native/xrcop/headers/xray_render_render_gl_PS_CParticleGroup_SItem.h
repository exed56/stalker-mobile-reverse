// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
namespace PS {
namespace CParticleGroup {
class SItem {
public:
    auto Clear();
    auto IsPlaying() const;
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto OnFrame(unsigned int, xray::render::render_gl::PS::CPGDef::SEffect const&, Fbox3&, bool&);
    auto ParticlesCount();
    auto Play();
    auto Set(xray::render::render_gl::dxRender_Visual*);
    auto StartFreeChild(xray::render::render_gl::PS::CParticleEffect*, char const*, PAPI::Particle&);
    auto StartRelatedChild(xray::render::render_gl::PS::CParticleEffect*, char const*, PAPI::Particle&);
    auto Stop(int);
    auto StopRelatedChild(unsigned int);
    auto UpdateParent(Fmatrix const&, _vector3<float> const&, int);
};
} // namespace CParticleGroup
} // namespace PS
} // namespace render_gl
} // namespace render
} // namespace xray
