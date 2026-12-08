// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CBurer {
public:
    auto ActivateShield();
    CBurer();
    auto CanDeactivateShieldEarly() const;
    auto CheckSpecParams(unsigned int);
    auto DeactivateShield();
    auto Die(IGameObject*);
    auto Hit(SHit*);
    auto Load(char const*);
    auto PostLoad(char const*);
    auto StaminaHit();
    auto StartGraviPrepare();
    auto StartTeleObjectParticle(CGameObject*);
    auto StopGraviPrepare();
    auto StopTeleObjectParticle(CGameObject*);
    auto UpdateCL();
    auto UpdateGraviObject();
    auto face_enemy();
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto reinit();
    auto reload(char const*);
    auto script_register(lua_State*);
    auto shedule_Update(unsigned int);
    ~CBurer();
};
