// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptEntityAction {
public:
    auto CheckIfActionCompleted();
    auto CheckIfAnimationCompleted() const;
    auto CheckIfMovementCompleted() const;
    auto CheckIfObjectCompleted() const;
    auto CheckIfParticleCompleted() const;
    auto CheckIfSoundCompleted() const;
    auto CheckIfTimeOver();
    auto CheckIfWatchCompleted() const;
    auto SetAction(CScriptActionCondition&);
    auto SetAction(CScriptAnimationAction&);
    auto SetAction(CScriptMonsterAction&);
    auto SetAction(CScriptMovementAction&);
    auto SetAction(CScriptObjectAction&);
    auto SetAction(CScriptParticleAction&);
    auto SetAction(CScriptSoundAction&);
    auto SetAction(CScriptWatchAction&);
    auto script_register(lua_State*);
};
