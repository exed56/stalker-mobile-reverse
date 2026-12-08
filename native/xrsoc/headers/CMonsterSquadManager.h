// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterSquadManager {
public:
    CMonsterSquadManager();
    auto get_squad(CEntity const*);
    auto get_squad(unsigned char, unsigned char, unsigned char);
    auto register_member(unsigned char, unsigned char, unsigned char, CEntity*);
    auto remove_links(IGameObject*);
    auto remove_member(unsigned char, unsigned char, unsigned char, CEntity*);
    auto update(CEntity*);
    ~CMonsterSquadManager();
};
