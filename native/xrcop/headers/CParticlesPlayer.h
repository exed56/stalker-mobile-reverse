// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CParticlesPlayer {
public:
    auto AutoStopParticles(shared_str const&, unsigned short, unsigned int);
    CParticlesPlayer();
    auto GetBonePos(IGameObject*, unsigned short, _vector3<float> const&, _vector3<float>&);
    auto GetNearestBone(IKinematics*, unsigned short);
    auto LoadParticles(IKinematics*);
    auto MakeXFORM(IGameObject*, unsigned short, _vector3<float> const&, _vector3<float> const&, Fmatrix&);
    auto StartParticles(shared_str const&, Fmatrix const&, unsigned short, int, bool);
    auto StartParticles(shared_str const&, _vector3<float> const&, unsigned short, int, bool);
    auto StartParticles(shared_str const&, unsigned short, Fmatrix const&, unsigned short, int, bool);
    auto StartParticles(shared_str const&, unsigned short, _vector3<float> const&, unsigned short, int, bool);
    auto StopParticles(shared_str const&, unsigned short, bool);
    auto StopParticles(unsigned short, unsigned short, bool);
    auto UpdateParticles();
    auto get_nearest_bone_info(IKinematics*, unsigned short);
    auto net_DestroyParticles();
    auto net_SpawnParticles();
    ~CParticlesPlayer();
};
