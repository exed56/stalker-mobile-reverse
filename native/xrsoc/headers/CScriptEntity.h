// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptEntity {
public:
    auto AddAction(CScriptEntityAction const*, bool);
    CScriptEntity();
    auto CheckObjectVisibility(CGameObject const*);
    auto CheckTypeVisibility(char const*);
    auto ClearActionQueue();
    auto GetActionByIndex(unsigned int) const;
    auto GetActionCount() const;
    auto GetCurrentAction();
    auto GetCurrentCorpse();
    auto GetCurrentEnemy();
    auto GetPatrolPathName();
    auto GetScriptControl() const;
    auto GetScriptControlName() const;
    auto GetUpdatedMatrix(shared_str, _vector3<float> const&, _vector3<float> const&);
    auto ProcessScripts();
    auto ResetScriptData(void*);
    auto SetScriptControl(bool, shared_str);
    auto UpdateCL();
    auto _construct();
    auto bfAssignAnimation(CScriptEntityAction*);
    auto bfAssignMonsterAction(CScriptEntityAction*);
    auto bfAssignMovement(CScriptEntityAction*);
    auto bfAssignObject(CScriptEntityAction*);
    auto bfAssignParticles(CScriptEntityAction*);
    auto bfAssignSound(CScriptEntityAction*);
    auto bfAssignWatch(CScriptEntityAction*);
    auto bfScriptAnimation();
    auto get_enemy_strength();
    auto init();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto process_sound_callbacks();
    auto reinit();
    auto shedule_Update(unsigned int);
    auto sound_callback(IGameObject const*, int, _vector3<float> const&, float);
    auto vfFinishAction(CScriptEntityAction*);
    auto vfUpdateParticles();
    auto vfUpdateSounds();
    ~CScriptEntity();
};
