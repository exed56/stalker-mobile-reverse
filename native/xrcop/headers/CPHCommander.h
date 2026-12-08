// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHCommander {
public:
    auto AddCallDeferred(CPHCondition*, CPHAction*);
    auto RemoveCallsDeferred(CPHReqComparerV*);
    auto UpdateDeferred();
    auto add_call(CPHCondition*, CPHAction*);
    auto add_call_threadsafety(CPHCondition*, CPHAction*);
    auto add_call_unique(CPHCondition*, CPHReqComparerV*, CPHAction*, CPHReqComparerV*);
    auto clear();
    auto find_call(CPHReqComparerV*, CPHReqComparerV*);
    auto has_call(CPHReqComparerV*, CPHReqComparerV*);
    auto remove_call(CPHReqComparerV*, CPHReqComparerV*);
    auto remove_call(std::__ndk1::__wrap_iter<CPHCall**>);
    auto remove_calls(CPHReqComparerV*);
    auto remove_calls_threadsafety(CPHReqComparerV*);
    auto update();
    auto update_threadsafety();
    ~CPHCommander();
};
