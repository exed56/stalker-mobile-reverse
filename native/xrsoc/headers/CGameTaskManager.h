// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameTaskManager {
public:
    auto ActiveTask(ETaskType);
    CGameTaskManager();
    auto DumpTasks();
    auto EnsureTaskXml();
    auto GetGameTasks();
    auto GetTaskCount(ETaskState, ETaskType);
    auto GetTaskIndex(CGameTask*, ETaskState, ETaskType);
    auto GiveGameTaskToActor(CGameTask*, unsigned int, bool, unsigned int);
    auto GiveGameTaskToActor(shared_str const&, unsigned int, bool, unsigned int);
    auto HasGameTask(CMapLocation const*, bool);
    auto HasGameTask(shared_str const&, bool);
    auto IterateGet(CGameTask*, ETaskState, ETaskType, bool);
    auto MapLocationRelcase(CMapLocation*);
    auto SetActiveTask(CGameTask*);
    auto SetActiveTask(CGameTask*, unsigned short);
    auto SetTaskState(CGameTask*, ETaskState, unsigned short);
    auto SetTaskState(shared_str const&, ETaskState, unsigned short);
    auto UpdateActiveTask();
    auto UpdateTasks();
    ~CGameTaskManager();
};
