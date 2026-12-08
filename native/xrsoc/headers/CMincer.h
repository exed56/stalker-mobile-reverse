// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMincer {
public:
    auto AffectPullAlife(CEntityAlive*, _vector3<float> const&, float);
    auto AffectThrow(SZoneObjectInfo*, CPhysicsShellHolder*, _vector3<float> const&, float);
    auto BlowoutRadiusPercent(CPhysicsShellHolder*);
    auto BlowoutState();
    CMincer();
    auto Center(_vector3<float>&) const;
    auto Load(char const*);
    auto NotificateDestroy(CPHDestroyableNotificate*);
    auto OnStateSwitch(CCustomZone::EZoneState);
    auto ThrowInCenter(_vector3<float>&);
    auto feel_touch_contact(IGameObject*);
    auto feel_touch_new(IGameObject*);
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto script_register(lua_State*);
    ~CMincer();
};
