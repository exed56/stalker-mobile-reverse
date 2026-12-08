// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace PAPI {
class CParticleManager {
public:
    CParticleManager();
    auto CreateAction(PAPI::PActionEnum);
    auto CreateActionList();
    auto CreateEffect(unsigned int);
    auto DestroyActionList(int);
    auto DestroyEffect(int);
    auto GetActionListPtr(int);
    auto GetEffectPtr(int);
    auto GetParticles(int, PAPI::Particle*&, unsigned int&);
    auto GetParticlesCount(int);
    auto LoadActions(int, IReader&);
    auto PlayEffect(int, int);
    auto RemoveParticle(int, unsigned int);
    auto Render(int);
    auto SaveActions(int, IWriter&);
    auto SetCallback(int, void (*)(void*, unsigned int, PAPI::Particle&, unsigned int), void (*)(void*, unsigned int, PAPI::Particle&, unsigned int), void*, unsigned int);
    auto SetMaxParticles(int, unsigned int);
    auto StopEffect(int, int, bool);
    auto Transform(int, Fmatrix const&, _vector3<float> const&);
    auto Update(int, int, float);
    ~CParticleManager();
};
} // namespace PAPI
