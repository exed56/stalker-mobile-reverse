// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameTask {
public:
    auto ActiveObjectiveIdx() const;
    auto AddObjective_script(SGameTaskObjective*);
    CGameTask();
    CGameTask(shared_str const&);
    auto ChangeStateCallback();
    auto FillEncyclopedia() const;
    auto GetID_script() const;
    auto GetObjective_script(unsigned short);
    auto GetObjectivesCount(bool) const;
    auto GetPriority_script() const;
    auto HasObjectiveInProgress() const;
    auto LinkedMapLocation();
    auto Load(shared_str const&);
    auto Load_script(char const*);
    auto Objective(unsigned short);
    auto ObjectiveState(unsigned short) const;
    auto OnArrived();
    auto SetActiveObjective(unsigned short);
    auto SetID_script(char const*);
    auto SetPriority_script(int);
    auto SetTaskState(ETaskState, unsigned short);
    auto load(IReader&);
    auto save(IWriter&);
    auto script_register(lua_State*);
};
