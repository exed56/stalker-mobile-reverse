// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPatrolPoint {
public:
    CPatrolPoint(CLevelGraph const*, CGameLevelCrossTable const*, CGameGraph const*, CPatrolPath const*, _vector3<float> const&, unsigned int, unsigned int, shared_str);
    CPatrolPoint(CPatrolPath const*);
    auto game_vertex_id() const;
    auto level_vertex_id() const;
    auto load(IReader&);
    auto load_raw(CLevelGraph const*, CGameLevelCrossTable const*, CGameGraph const*, IReader&);
    auto save(IWriter&);
};
