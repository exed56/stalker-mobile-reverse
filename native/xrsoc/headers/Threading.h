// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class Threading {
public:
    auto GetCurrentProcessPriorityClass();
    auto GetCurrentThreadPriorityLevel();
    auto SetCurrentProcessPriorityClass(Threading::priority_class);
    auto SetCurrentThreadName(char const*);
    auto SetCurrentThreadPriorityLevel(Threading::priority_level);
};
