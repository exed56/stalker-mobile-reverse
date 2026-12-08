// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CExplosive {
public:
    auto ActivateExplosionBox(_vector3<float> const&, _vector3<float>&);
    CExplosive();
    auto Explode();
    auto ExplodeParams(_vector3<float> const&, _vector3<float> const&);
    auto ExplodeWaveProcess();
    auto ExplodeWaveProcessObject(collide::rq_results&, CPhysicsShellHolder*);
    auto ExplosionEffect(collide::rq_results&, CExplosive*, CPhysicsShellHolder*, _vector3<float> const&, float);
    auto FindNormal(_vector3<float>&);
    auto GenExplodeEvent(_vector3<float> const&, _vector3<float> const&);
    auto GetExplDirection(_vector3<float>&);
    auto GetExplPosition(_vector3<float>&);
    auto GetExplVelocity(_vector3<float>&);
    auto GetExplosionBox(_vector3<float>&);
    auto GetRayExplosionSourcePos(_vector3<float>&);
    auto GetRaySourcePos(CExplosive*, _vector3<float> const&, _vector3<float>&);
    auto HideExplosive();
    auto Initiator();
    auto LightCreate();
    auto LightDestroy();
    auto Load(CInifile const*, char const*);
    auto Load(char const*);
    auto OnAfterExplosion();
    auto OnBeforeExplosion();
    auto OnEvent(NET_Packet&, unsigned short);
    auto PositionUpdate();
    auto SetExplosionSize(_vector3<float> const&);
    auto StartLight();
    auto StopLight();
    auto TestPassEffect(_vector3<float> const&, _vector3<float> const&, float, float, collide::rq_results&, IGameObject*);
    auto UpdateCL();
    auto UpdateExplosionParticles();
    auto Useful() const;
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto script_register(lua_State*);
    ~CExplosive();
};
