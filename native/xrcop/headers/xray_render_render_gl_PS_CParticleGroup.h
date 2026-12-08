// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
namespace PS {
class CParticleGroup {
public:
    CParticleGroup();
    auto Compile(xray::render::render_gl::PS::CPGDef*);
    auto GetHudMode();
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto OnFrame(unsigned int);
    auto ParticlesCount();
    auto Play();
    auto SetHudMode(int);
    auto Stop(int);
    auto UpdateParent(Fmatrix const&, _vector3<float> const&, int);
    ~CParticleGroup();
};
} // namespace PS
} // namespace render_gl
} // namespace render
} // namespace xray
