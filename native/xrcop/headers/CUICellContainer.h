// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUICellContainer {
public:
    auto AddSimilar(CUICellItem*);
    CUICellContainer(CUIDragDropListEx*);
    auto ClearAll(bool);
    auto Draw();
    auto DrawBlocker() const;
    auto FindFreeCell(_vector2<int> const&);
    auto FindSimilar(CUICellItem*);
    auto GetCellAt(_vector2<int> const&);
    auto GetCellIdx(unsigned long);
    auto GetCellsInRange(_rect<int> const&, std::__ndk1::vector<CUICell, xalloc<CUICell> >&);
    auto GetItemPos(CUICellItem*);
    auto GetTexUVLT(_vector2<float>&, unsigned int, unsigned int, unsigned char);
    auto Grow();
    auto HasFreeSpace(_vector2<int> const&);
    auto IsRoomFree(_vector2<int> const&, _vector2<int> const&);
    auto PickCell(_vector2<float> const&);
    auto PlaceItemAtPos(CUICellItem*, _vector2<int>&);
    auto ReinitSize();
    auto RemoveItem(CUICellItem*, bool);
    auto SetCellSize(_vector2<int> const&);
    auto SetCellsCapacity(_vector2<int> const&);
    auto SetCellsSpacing(_vector2<int> const&);
    auto Shrink();
    auto TopVisibleCell();
    auto ValidCell(_vector2<int> const&) const;
    auto clear_select_armament();
};
