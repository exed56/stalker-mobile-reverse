// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CInput {
public:
    CInput(bool);
    auto ControllerUpdate();
    auto CurrentIR();
    auto DisableTextInput();
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto EnableTextInput();
    auto ExclusiveMode(bool);
    auto Feedback(CInput::FeedbackType, float, float, float);
    auto GetKeyName(int, char*, int);
    auto GrabInput(bool);
    auto InputIsGrabbed() const;
    auto IsExclusiveMode() const;
    auto IsTextInputEnabled() const;
    auto KeyUpdate();
    auto MouseUpdate();
    auto OnAppActivate();
    auto OnAppDeactivate();
    auto OnFrame();
    auto OpenController(int);
    auto RegisterKeyMapChangeWatcher(pureKeyMapChanged*, int);
    auto RemoveKeyMapChangeWatcher(pureKeyMapChanged*);
    auto SetCurrentInputType(CInput::InputType);
    auto SetCursor(SDL_SystemCursor);
    auto ShowCursor(bool);
    auto iCapture(IInputReceiver*);
    auto iGetAsyncKeyState(int);
    auto iGetAsyncMousePos(_vector2<int>&, bool) const;
    auto iGetAsyncScrollPos(_vector2<int>&) const;
    auto iIsCaptured(IInputReceiver const*) const;
    auto iRelease(IInputReceiver*);
    auto iSetMousePos(_vector2<int> const&, bool) const;
    ~CInput();
};
