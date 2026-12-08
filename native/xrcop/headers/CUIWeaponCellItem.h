// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIWeaponCellItem {
public:
    CUIWeaponCellItem(CWeapon*);
    auto CreateDragItem();
    auto CreateIcon(CUIWeaponCellItem::eAddonType);
    auto DestroyIcon(CUIWeaponCellItem::eAddonType);
    auto Draw();
    auto EqualTo(CUICellItem*);
    auto GetIcon(CUIWeaponCellItem::eAddonType);
    auto InitAddon(CUIStatic*, char const*, _vector2<float>, bool);
    auto OnAfterChild(CUIDragDropListEx*);
    auto RefreshOffset();
    auto SetTextureColor(unsigned int);
    auto Update();
    auto is_launcher();
    auto is_scope();
    auto is_silencer();
    ~CUIWeaponCellItem();
};
