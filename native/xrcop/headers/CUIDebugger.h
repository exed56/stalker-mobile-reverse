// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIDebugger {
public:
    CUIDebugger();
    auto OnUIReset();
    auto Register(CUIDebuggable*);
    auto SetSelected(CUIDebuggable*);
    auto Unregister(CUIDebuggable*);
    auto apply_setting(char const*);
    auto estimate_settings_size() const;
    auto on_tool_frame();
    auto reset_settings();
    auto save_settings(ImGuiTextBuffer*) const;
};
