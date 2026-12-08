// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHScriptCondition {
public:
    CPHScriptCondition(CPHScriptCondition const&);
    CPHScriptCondition(luabind::functor<bool> const&);
    auto is_true();
    auto obsolete() const;
    ~CPHScriptCondition();
};
