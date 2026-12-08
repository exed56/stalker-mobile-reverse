// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUICursor {
public:
    CUICursor();
    auto GetCursorPosition() const;
    auto GetCursorPositionDelta() const;
    auto InitInternal();
    auto OnDeviceReset();
    auto OnRender();
    auto OnUIReset();
    auto SetUICursorPosition(_vector2<float>);
    auto UpdateCursorPosition(_vector2<float>);
    auto WarpToWindow(CUIWindow const*, bool);
    ~CUICursor();
};
