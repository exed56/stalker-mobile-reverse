// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUITrackBar {
public:
    CUITrackBar();
    auto Draw();
    auto Enable(bool);
    auto GetCheck();
    auto GetFValue();
    auto GetIValue();
    auto InitTrackBar(_vector2<float>, _vector2<float>);
    auto IsChangedOptValue() const;
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMessage(char const*);
    auto OnMouseAction(float, float, EUIMessages);
    auto SaveBackUpOptValue();
    auto SaveOptValue();
    auto SetCheck(bool);
    auto SetCurrentOptValue();
    auto SetInvert(bool);
    auto SetOptFBounds(float, float);
    auto SetOptIBounds(int, int);
    auto SetStep(float);
    auto SetType(bool);
    auto StepLeft();
    auto StepRight();
    auto UndoOptValue();
    auto Update();
    auto UpdatePos();
    auto UpdatePosRelativeToMouse();
    auto ns_get_value() const;
    auto ns_set_bool(bool);
    auto ns_set_max(float);
    auto ns_set_min(float);
    auto ns_set_token(bool);
    auto ns_set_value(float);
    ~CUITrackBar();
};
