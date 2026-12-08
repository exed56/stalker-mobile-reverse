// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPatrolPathStorage {
public:
    auto add_alias_if_exist(shared_str, shared_str);
    auto load(IReader&);
    auto load_raw(CLevelGraph const*, CGameLevelCrossTable const*, CGameGraph const*, IReader&);
    auto save(IWriter&);
    ~CPatrolPathStorage();
};
