// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CBaseGraviZone {
public:
    auto Affect(SZoneObjectInfo*);
    auto AffectPull(CPhysicsShellHolder*, _vector3<float> const&, float);
    auto AffectPullAlife(CEntityAlive*, _vector3<float> const&, float);
    auto AffectPullDead(CPhysicsShellHolder*, _vector3<float> const&, float);
    auto AffectThrow(SZoneObjectInfo*, CPhysicsShellHolder*, _vector3<float> const&, float);
    auto BlowoutState();
    CBaseGraviZone();
    auto CheckAffectField(CPhysicsShellHolder*, float);
    auto IdleState();
    auto Load(char const*);
    auto PlayTeleParticles(CGameObject*);
    auto RelativePower(float, float);
    auto StopTeleParticles(CGameObject*);
    auto ThrowInCenter(_vector3<float>&);
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    auto shedule_Update(unsigned int);
};
