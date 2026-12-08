// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class TaskManager {
public:
    auto AllocateTask();
    auto ExecuteOneTask() const;
    auto ExecuteTask(Task&);
    auto GetCurrentWorkerID();
    auto GetStats(unsigned long&, unsigned long&, unsigned long&);
    auto GetWorkersCount() const;
    auto PushTask(Task&);
    auto RegisterThisThreadAsWorker();
    auto RunTask(Task&);
    auto SetThreadStatus(bool);
    auto SpawnThreads();
    TaskManager();
    auto TaskWorkerStart();
    auto TryToSteal() const;
    auto UnregisterThisThreadAsWorker();
    auto Wait(Task const&, bool) const;
    ~TaskManager();
};
