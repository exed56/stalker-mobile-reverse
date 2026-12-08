// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIListWnd {
public:
    auto ActivateList(bool);
    CUIListWnd();
    auto DetachChild(CUIWindow*);
    auto Draw();
    auto DrawActiveBackFrame(_rect<float> const&, CUIListItem*);
    auto EnableActiveBackground(bool);
    auto EnableScrollBar(bool);
    auto FindItem(void*);
    auto FindItemWithValue(int);
    auto GetFocusedItem();
    auto GetItem(int);
    auto GetItemPos(CUIListItem*);
    auto GetItemsCount();
    auto GetListPosition() const;
    auto GetSelectedItem();
    auto GetVertFlip();
    auto InitListWnd(_vector2<float>, _vector2<float>, float);
    auto IsListActive();
    auto IsScrollBarEnabled();
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto RemoveAll();
    auto RemoveItem(int);
    auto Reset();
    auto ResetFocusCapture();
    auto ScrollToBegin();
    auto ScrollToEnd();
    auto ScrollToPos(int, float);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetFocusedItem(int);
    auto SetHeight(float);
    auto SetItemHeight(float);
    auto SetItemWidth(float);
    auto SetSelectedItem(int);
    auto SetTextColor(unsigned int);
    auto SetVertFlip(bool);
    auto SetWidth(float);
    auto ShowSelectedItem(bool);
    auto Update();
    auto UpdateList();
    auto UpdateScrollBar();
    auto create_active_back();
    auto destroy_active_back();
    auto script_register(lua_State*);
    ~CUIListWnd();
};
