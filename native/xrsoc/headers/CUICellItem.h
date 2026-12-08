// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUICellItem {
public:
    CUICellItem();
    auto ChildsCount();
    auto CreateDragItem();
    auto Draw();
    auto EqualTo(CUICellItem*);
    auto HasChild(CUICellItem*);
    auto Mark(bool);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto PopChild(CUICellItem*);
    auto PushChild(CUICellItem*);
    auto SetCustomDraw(ICustomDrawCellItem*);
    auto SetOwnerList(CUIDragDropListEx*);
    auto SwapData(CUICellItem*);
    auto Update();
    auto UpdateConditionProgressBar();
    auto UpdateItemText();
    auto init();
    auto ns_condition_bar_fallback();
    ~CUICellItem();
};
