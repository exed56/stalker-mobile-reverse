// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHCall {
public:
    CPHCall(CPHCondition*, CPHAction*);
    auto check();
    auto equal(CPHReqComparerV*, CPHReqComparerV*);
    auto find_by_id(unsigned int);
    auto is_any(CPHReqComparerV*);
    auto obsolete();
    auto set_pause(unsigned int);
    ~CPHCall();
};
