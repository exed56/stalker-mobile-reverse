// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIListBox {
public:
    auto AddExistingItem(CUIListBoxItem*);
    auto AddItem();
    auto AddTextItem(char const*);
    CUIListBox();
    auto GetFont();
    auto GetIdxByTAG(unsigned int);
    auto GetItemByIDX(int);
    auto GetItemByTAG(unsigned int);
    auto GetItemByText(char const*);
    auto GetItemHeight();
    auto GetLongestLength();
    auto GetSelectedIDX();
    auto GetSelectedItem();
    auto GetSelectedText();
    auto GetText(int);
    auto GetTextColor();
    auto MoveSelectedDown();
    auto MoveSelectedUp();
    auto OnMouseAction(float, float, EUIMessages);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetFont(CGameFont*);
    auto SetImmediateSelection(bool);
    auto SetItemHeight(float);
    auto SetSelectedIDX(unsigned int);
    auto SetSelectedTAG(unsigned int);
    auto SetSelectedText(char const*);
    auto SetSelectionTexture(char const*);
    auto SetTextColor(unsigned int);
    auto script_register(lua_State*);
};
