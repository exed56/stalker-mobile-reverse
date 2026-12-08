// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CItemManager {
public:
    CItemManager(CCustomMonster*);
    auto do_evaluate(CGameObject const*) const;
    auto evaluate(CGameObject const*) const;
    auto is_useful(CGameObject const*) const;
    auto on_restrictions_change();
    auto remove_links(IGameObject*);
    auto update();
    auto useful(CGameObject const*) const;
};
