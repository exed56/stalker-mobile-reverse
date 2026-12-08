// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CBaseMonster {
public:
    auto GetCurrentCorpse();
    auto GetCurrentEnemy();
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto ProcessScripts();
    auto SetScriptControl(bool, shared_str);
    auto UpdateCL();
    auto _construct();
    auto bfAssignAnimation(CScriptEntityAction*);
    auto bfAssignMonsterAction(CScriptEntityAction*);
    auto bfAssignMovement(CScriptEntityAction*);
    auto bfAssignObject(CScriptEntityAction*);
    auto bfAssignSound(CScriptEntityAction*);
    auto bfAssignWatch(CScriptEntityAction*);
    auto feel_sound_new(IGameObject*, int, resptr_core<CSound_UserData, resptr_base<CSound_UserData> > const&, _vector3<float> const&, float);
    auto feel_touch_contact(IGameObject*);
    auto feel_vision_isRelevant(IGameObject*);
    auto get_enemy_strength();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto on_before_sell(CInventoryItem*);
    auto reinit();
    auto reload(char const*);
    auto shedule_Update(unsigned int);
    auto vfFinishAction(CScriptEntityAction*);
    ~CBaseMonster();
};
