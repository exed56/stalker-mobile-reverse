// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUITabControl {
public:
    auto AddItem(CUITabButton*);
    auto AddItem(char const*, char const*, _vector2<float>, _vector2<float>);
    CUITabControl();
    auto Enable(bool);
    auto GetAcceleratorsMode() const;
    auto GetActiveId_script() const;
    auto GetActiveIndex() const;
    auto GetButtonById(shared_str const&);
    auto GetButtonById_script(char const*);
    auto GetButtonByIndex(unsigned int) const;
    auto GetTabsCount() const;
    auto IsChangedOptValue() const;
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnStaticFocusLost(CUIWindow*);
    auto OnStaticFocusReceive(CUIWindow*);
    auto OnTabChange(shared_str const&, shared_str const&);
    auto RemoveAll();
    auto RemoveItemById(shared_str const&);
    auto RemoveItemById_script(char const*);
    auto RemoveItemByIndex(unsigned int);
    auto ResetTab();
    auto SaveBackUpOptValue();
    auto SaveOptValue();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetAcceleratorsMode(bool);
    auto SetActiveTab(shared_str const&);
    auto SetActiveTabByIndex(unsigned int);
    auto SetActiveTab_script(char const*);
    auto SetCurrentOptValue();
    auto SetNextActiveTab(bool, bool);
    auto UndoOptValue();
    auto script_register(lua_State*);
    ~CUITabControl();
};
