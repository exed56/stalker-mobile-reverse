// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptMovementAction {
public:
    CScriptMovementAction(MonsterSpace::EBodyState, MonsterSpace::EMovementType, DetailPathManager::EDetailPathType, CPatrolPathParams*, float);
    CScriptMovementAction(MonsterSpace::EScriptMonsterMoveAction, CPatrolPathParams*, float);
    CScriptMovementAction(MonsterSpace::EScriptMonsterMoveAction, CPatrolPathParams*, float, MonsterSpace::EScriptMonsterSpeedParam);
    CScriptMovementAction(MonsterSpace::EScriptMonsterMoveAction, CScriptGameObject*, float);
    CScriptMovementAction(MonsterSpace::EScriptMonsterMoveAction, _vector3<float>*, float);
    CScriptMovementAction(MonsterSpace::EScriptMonsterMoveAction, unsigned int, _vector3<float>*, float);
    CScriptMovementAction(_vector3<float>*, float);
    auto SetBodyState(MonsterSpace::EBodyState);
    auto SetInputKeys(CScriptMovementAction::EInputKeys);
    auto SetMovementType(MonsterSpace::EMovementType);
    auto SetObjectToGo(CScriptGameObject*);
    auto SetPathType(DetailPathManager::EDetailPathType);
    auto SetPosition(_vector3<float> const&);
    auto script_register(lua_State*);
};
