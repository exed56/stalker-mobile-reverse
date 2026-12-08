// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ImGuiInputTextState {
public:
    auto ClearSelection();
    auto CursorAnimReset();
    auto CursorClamp();
    auto GetCursorPos() const;
    auto GetPreferredOffsetX() const;
    auto GetSelectionEnd() const;
    auto GetSelectionStart() const;
    auto HasSelection() const;
    ImGuiInputTextState();
    auto OnCharPressed(unsigned int);
    auto OnKeyPressed(int);
    auto ReloadUserBufAndKeepSelection();
    auto ReloadUserBufAndMoveToEnd();
    auto ReloadUserBufAndSelectAll();
    auto SelectAll();
    auto SetSelection(int, int);
    ~ImGuiInputTextState();
};
