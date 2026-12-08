// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CDemoRecord {
public:
    auto IR_OnControllerAttitudeChange(_vector3<float>);
    auto IR_OnControllerHold(int, ControllerAxisState const&);
    auto IR_OnControllerPress(int, ControllerAxisState const&);
    auto IR_OnControllerRelease(int, ControllerAxisState const&);
    auto IR_OnKeyboardHold(int);
    auto IR_OnKeyboardPress(int);
    auto IR_OnKeyboardRelease(int);
    auto IR_OnMouseHold(int);
    auto IR_OnMouseMove(int, int);
    auto OnRender();
    ~CDemoRecord();
};
