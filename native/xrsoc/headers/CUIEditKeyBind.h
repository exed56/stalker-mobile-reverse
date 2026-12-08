// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIEditKeyBind {
public:
    auto AssignProps(shared_str const&, shared_str const&);
    auto BindAction2Key();
    CUIEditKeyBind(bool, bool);
    auto InitKeyBind(_vector2<float>, _vector2<float>);
    auto IsChangedOptValue() const;
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnFocusLost();
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMessage(char const*);
    auto OnMouseDown(int);
    auto SaveBackUpOptValue();
    auto SaveOptValue();
    auto SetCurrentOptValue();
    auto SetEditMode(bool);
    auto SetText(char const*);
    auto SetValue();
    auto UndoOptValue();
    auto Update();
    ~CUIEditKeyBind();
};
