// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptProfiler {
public:
    auto AttachLuaHook();
    CScriptProfiler(CScriptEngine*);
    auto GetHookReportFilename();
    auto GetRecordsCount() const;
    auto GetSamplingReportFilename();
    auto GetTypeString() const;
    auto LogHookReport(unsigned int);
    auto LogReport(unsigned int);
    auto LogSamplingReport(unsigned int);
    auto LuaDebugStackInfo(lua_State*, int, char const*);
    auto LuaIsJitProfilerDefined();
    auto LuaJitProfilerDump(lua_State*, char const*, int);
    auto LuaJitProfilerDumpToString(lua_State*, char const*, int);
    auto LuaJitProfilerStart(lua_State*, char const*, void (*)(void*, lua_State*, int, int), void*);
    auto LuaJitProfilerStop(lua_State*);
    auto LuaJitSamplingProfilerAttach(CScriptProfiler*, unsigned int);
    auto LuaMemoryUsed(lua_State*);
    auto OnDispose(lua_State*);
    auto OnLuaHookCall(lua_State*, lua_Debug*);
    auto OnReinit(lua_State*);
    auto Reset();
    auto SaveHookReport(shared_str);
    auto SaveReport();
    auto SaveSamplingReport(shared_str);
    auto Start(CScriptProfilerType);
    auto StartHookMode();
    auto StartSamplingMode(unsigned int);
    auto Stop();
    auto lua() const;
    auto script_register(lua_State*);
    ~CScriptProfiler();
};
