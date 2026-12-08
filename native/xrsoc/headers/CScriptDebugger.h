// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptDebugger {
public:
    auto Active();
    auto AddGlobalVariable(char const*, char const*, char const*);
    auto AddLocalVariable(Variable const&);
    auto AddStackTrace(char const*, char const*, int);
    auto AddThread(SScriptThread&);
    CScriptDebugger(CScriptEngine*);
    auto CheckNewMessages();
    auto ClearGlobalVariables();
    auto ClearLocalVariables();
    auto ClearStackTrace();
    auto ClearThreads();
    auto Connect(char const*);
    auto DebugBreak(char const*, int);
    auto DebugMessage(unsigned int, unsigned long, long);
    auto DrawCurrentState();
    auto DrawThreadInfo(int);
    auto DrawVariableInfo(char*);
    auto ErrorBreak(char const*, int);
    auto Eval(char const*, char*, int);
    auto FillBreakPointsIn(CMailSlotMsg*);
    auto FunctionHook(char const*, int, int);
    auto GetBreakPointsFromIde();
    auto GetStackTraceLevel();
    auto HasBreakPoint(char const*, int);
    auto LineHook(char const*, int);
    auto PrepareLua(lua_State*);
    auto PrepareLuaBind();
    auto SendMessageToIde(CMailSlotMsg&);
    auto StackLevelChanged();
    auto TranslateIdeMessage(CMailSlotMsg*);
    auto UnPrepareLua(lua_State*, int);
    auto WaitForReply(bool);
    auto Write(char const*);
    auto _SendMessage(unsigned int, unsigned long, long);
    auto initiateDebugBreak();
    ~CScriptDebugger();
};
