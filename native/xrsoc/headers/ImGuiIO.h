// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ImGuiIO {
public:
    auto AddFocusEvent(bool);
    auto AddInputCharacter(unsigned int);
    auto AddInputCharacterUTF16(unsigned short);
    auto AddInputCharactersUTF8(char const*);
    auto AddKeyAnalogEvent(ImGuiKey, bool, float);
    auto AddKeyEvent(ImGuiKey, bool);
    auto AddMouseButtonEvent(int, bool);
    auto AddMousePosEvent(float, float);
    auto AddMouseSourceEvent(ImGuiMouseSource);
    auto AddMouseViewportEvent(unsigned int);
    auto AddMouseWheelEvent(float, float);
    auto ClearEventsQueue();
    auto ClearInputKeys();
    auto ClearInputMouse();
    ImGuiIO();
    auto SetAppAcceptingEvents(bool);
    auto SetKeyEventNativeData(ImGuiKey, int, int, int);
};
