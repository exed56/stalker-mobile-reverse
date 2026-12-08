// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHScriptObjectAction {
public:
    CPHScriptObjectAction(CPHScriptObjectAction const&);
    CPHScriptObjectAction(luabind::adl::object const&, char const*);
    auto compare(CPHScriptObjectAction const*) const;
    auto obsolete() const;
    auto run();
    ~CPHScriptObjectAction();
};
