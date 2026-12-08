// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class IInputReceiver {
public:
    auto IR_Capture();
    auto IR_GetKeyState(int) const;
    auto IR_OnActivate();
    auto IR_OnDeactivate();
    auto IR_Release();
    ~IInputReceiver();
};
