// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEntity {
public:
    CEntity();
    auto CalcCondition(float);
    auto ChangeTeam(int, int, int);
    auto Die(IGameObject*);
    auto Hit(SHit*);
    auto IsFocused() const;
    auto IsMyCamera() const;
    auto KillEntity(unsigned short, bool);
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto _construct();
    auto create_entity_condition(CEntityConditionSimple*);
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto on_after_change_team();
    auto on_before_change_team();
    auto reinit();
    auto reload(char const*);
    auto set_death_time();
    auto set_ready_to_save();
    auto shedule_Update(unsigned int);
    ~CEntity();
};
