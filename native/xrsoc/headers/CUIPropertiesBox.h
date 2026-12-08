// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIPropertiesBox {
public:
    auto AddItem(char const*, void*, unsigned int);
    auto AddItem_script(char const*);
    auto AutoUpdateSize();
    CUIPropertiesBox(CUIPropertiesBox*);
    auto Draw();
    auto GetClickedItem();
    auto Hide();
    auto InitPropertiesBox(_vector2<float>, _vector2<float>);
    auto OnItemReceivedFocus(CUIWindow*, void*);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto RemoveAll();
    auto RemoveItemByTAG(unsigned int);
    auto SendMessage(CUIWindow*, short, void*);
    auto Show(_rect<float> const&, _vector2<float> const&);
    auto ShowSubMenu();
    auto Update();
    auto script_register(lua_State*);
    ~CUIPropertiesBox();
};
