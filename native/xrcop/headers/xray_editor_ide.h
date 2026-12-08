// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace editor {
class ide {
public:
    auto IR_OnActivate();
    auto IR_OnControllerAttitudeChange(_vector3<float>);
    auto IR_OnControllerHold(int, ControllerAxisState const&);
    auto IR_OnControllerPress(int, ControllerAxisState const&);
    auto IR_OnControllerRelease(int, ControllerAxisState const&);
    auto IR_OnDeactivate();
    auto IR_OnKeyboardHold(int);
    auto IR_OnKeyboardPress(int);
    auto IR_OnKeyboardRelease(int);
    auto IR_OnMouseHold(int);
    auto IR_OnMouseMove(int, int);
    auto IR_OnMousePress(int);
    auto IR_OnMouseRelease(int);
    auto IR_OnMouseWheel(float, float);
    auto IR_OnTextInput(char const*);
    auto InitBackend();
    auto OnAppActivate();
    auto OnAppDeactivate();
    auto OnFrame();
    auto ProcessEvent(SDL_Event const&);
    auto RegisterTool(xray::editor::ide_tool*);
    auto SetState(xray::editor::ide::visible_state);
    auto ShowMain();
    auto SwitchToNextState();
    auto UnregisterTool(xray::editor::ide_tool const*);
    auto UpdateMouseCursor();
    auto UpdateMouseData();
    auto UpdateTextInput(bool);
    auto get_default_window_flags() const;
    ide();
    auto is_shown() const;
    ~ide();
};
} // namespace editor
} // namespace xray
