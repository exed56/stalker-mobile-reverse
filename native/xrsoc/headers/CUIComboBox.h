// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIComboBox {
public:
    auto AddItem_(char const*, int);
    CUIComboBox();
    auto ClearList();
    auto CurrentID();
    auto Draw();
    auto GetSelectedIDX();
    auto GetSize() const;
    auto GetText() const;
    auto GetTextOf(int);
    auto InitComboBox(_vector2<float>, float);
    auto IsChangedOptValue() const;
    auto OnBtnClicked();
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnFocusLost();
    auto OnFocusReceive();
    auto OnKeyboardAction(int, EUIMessages);
    auto OnListItemSelect();
    auto OnMouseAction(float, float, EUIMessages);
    auto OnRender();
    auto SaveBackUpOptValue();
    auto SaveOptValue();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetCurrentOptValue();
    auto SetItemIDX(int);
    auto SetItemToken(int);
    auto SetListLength(int);
    auto SetNextItemSelected(bool, bool);
    auto SetSelectedIDX(unsigned int);
    auto SetText(char const*);
    auto SetVertScroll(bool);
    auto ShowList(bool);
    auto UndoOptValue();
    auto Update();
    auto disable_id(int);
    auto enable_id(int);
    auto script_register(lua_State*);
    ~CUIComboBox();
};
