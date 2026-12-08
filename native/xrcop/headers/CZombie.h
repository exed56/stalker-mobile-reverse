// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CZombie {
public:
    auto BoneCallback(CBoneInstance*);
    CZombie();
    auto Hit(SHit*);
    auto Load(char const*);
    auto fake_death_fall_down();
    auto fake_death_stand_up();
    auto net_Spawn(CSE_Abstract*);
    auto reinit();
    auto reload(char const*);
    auto script_register(lua_State*);
    auto shedule_Update(unsigned int);
    auto vfAssignBones();
    ~CZombie();
};
