// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CRenderDevice {
public:
    auto AddSeqFrame(pureFrame*, bool);
    auto BeforeFrame();
    auto CalcFrameStats();
    auto CleanupVideoModes();
    auto Clear();
    auto Create();
    auto Destroy();
    auto DestroyImGui();
    auto DoRender();
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto FillVideoModes();
    auto FrameMove();
    auto GetApplicationWindow();
    auto GetApplicationWindowHandle() const;
    auto Initialize();
    auto InitializeImGui();
    auto OnCameraUpdated();
    auto OnErrorDialog(bool);
    auto OnFatalError();
    auto OnWindowActivate(SDL_Window*, bool);
    auto Pause(bool, bool, bool, char const*);
    auto Paused();
    auto PreCache(unsigned int, bool);
    auto ProcessEvent(SDL_Event const&);
    auto ProcessFrame();
    auto RemoveSeqFrame(pureFrame*);
    auto RenderBegin();
    auto RenderEnd();
    auto Reset(bool);
    auto Run();
    auto SelectResolution(bool);
    auto SetWindowDraggable(bool);
    auto SetupStates();
    auto Shutdown();
    auto UpdateWindowProps();
    auto UpdateWindowRects();
    auto overdrawBegin();
    auto overdrawEnd();
    auto script_register(lua_State*);
    auto time_factor(float);
};
