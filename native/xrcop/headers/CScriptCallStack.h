// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptCallStack {
public:
    auto Add(char const*, char const*, int);
    CScriptCallStack(CScriptDebugger*);
    auto Clear();
    auto GotoStackTraceLevel(int);
    auto SetStackTraceLevel(int);
    ~CScriptCallStack();
};
