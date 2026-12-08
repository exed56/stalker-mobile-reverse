// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CBulletManager {
public:
    auto AddBullet(_vector3<float> const&, _vector3<float> const&, float, float, float, unsigned short, unsigned short, ALife::EHitType, float, CCartridge const&, float, bool, bool, int);
    CBulletManager();
    auto Clear();
    auto CommitEvents();
    auto CommitRenderSet();
    auto DynamicObjectHit(CBulletManager::_event&);
    auto FireShotmark(SBullet*, _vector3<float> const&, _vector3<float> const&, collide::rq_result&, unsigned short, _vector3<float> const&, bool);
    auto Load();
    auto ObjectHit(SBullet_Hit*, SBullet*, _vector3<float> const&, collide::rq_result&, unsigned short, _vector3<float>&);
    auto PlayExplodePS(Fmatrix const&);
    auto PlayWhineSound(SBullet*, IGameObject*, _vector3<float> const&);
    auto RegisterEvent(CBulletManager::EventType, int, SBullet*, _vector3<float> const&, collide::rq_result&, unsigned short);
    auto Render();
    auto SoCMaterialHit(SBullet_Hit*, SBullet*, _vector3<float> const&, _vector3<float> const&, SGameMtl const*, float, float);
    auto StaticObjectHit(CBulletManager::_event&);
    auto UpdateWorkload();
    auto add_bullet_point(_vector3<float> const&, _vector3<float>&, _vector3<float> const&, _vector3<float> const&, float, float);
    auto firetrace_callback(collide::rq_result&, void*);
    auto process_bullet(collide::rq_results&, SBullet&, float);
    auto test_callback(collide::ray_defs const&, IGameObject*, void*);
    auto trajectory_check_error(_vector3<float>&, collide::rq_results&, SBullet&, float&, float&, _vector3<float> const&, float);
    ~CBulletManager();
};
