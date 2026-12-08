// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CParticlesObject {
public:
    CParticlesObject(char const*, int, bool);
    auto Init(char const*, unsigned long, int);
    auto IsAutoRemove();
    auto IsPlaying();
    auto Name();
    auto PerformAllTheWork(unsigned int);
    auto PerformAllTheWork_mt();
    auto Play(bool);
    auto Position() const;
    auto SetAutoRemove(bool);
    auto SetHudMode(bool);
    auto SetXFORM(Fmatrix const&);
    auto Stop(int);
    auto UpdateParent(Fmatrix const&, _vector3<float> const&);
    auto UpdateSpatial();
    auto play_at_pos(_vector3<float> const&, int);
    auto renderable_Render(unsigned int, IRenderable*);
    auto shedule_Scale() const;
    auto shedule_Update(unsigned int);
    ~CParticlesObject();
};
