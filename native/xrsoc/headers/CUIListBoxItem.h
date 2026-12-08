// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIListBoxItem {
public:
    auto AddIconField(float);
    auto AddTextField(char const*, float);
    CUIListBoxItem(float);
    auto Draw();
    auto FieldsLength() const;
    auto GetData();
    auto GetFont();
    auto GetTAG();
    auto GetText();
    auto GetTextColor();
    auto GetTextItem() const;
    auto InitDefault();
    auto OnFocusReceive();
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseDown(int);
    auto SetData(void*);
    auto SetFont(CGameFont*);
    auto SetTAG(unsigned int);
    auto SetText(char const*);
    auto SetTextColor(unsigned int);
    auto script_register(lua_State*);
    ~CUIListBoxItem();
};
