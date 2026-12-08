// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHScriptObjectCondition {
public:
    CPHScriptObjectCondition(CPHScriptObjectCondition const&);
    CPHScriptObjectCondition(luabind::adl::object const&, char const*);
    auto compare(CPHScriptObjectCondition const*) const;
    auto is_true();
    auto obsolete() const;
    ~CPHScriptObjectCondition();
};
