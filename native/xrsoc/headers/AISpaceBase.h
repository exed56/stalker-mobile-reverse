// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class AISpaceBase {
public:
    AISpaceBase();
    auto Initialize();
    auto Load(char const*);
    auto SetGameGraph(CGameGraph*);
    auto Unload(bool);
    auto Validate(unsigned int) const;
    auto cross_table() const;
    auto get_cross_table() const;
    auto patrol_path_storage(IReader&);
    auto patrol_path_storage_raw(IReader&);
    ~AISpaceBase();
};
