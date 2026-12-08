// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterCoverManager {
public:
    CMonsterCoverManager(CBaseMonster*);
    auto find_cover(_vector3<float> const&, _vector3<float> const&, float, float, float);
    auto find_cover(_vector3<float> const&, float, float, float);
    auto less_cover_direction(_vector3<float>&);
    auto load();
    ~CMonsterCoverManager();
};
