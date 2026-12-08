// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class IGame_Persistent {
public:
    auto Disconnect();
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto GetArchiveHeader(char const*, char const*);
    IGame_Persistent();
    auto IsMainMenuActive() const;
    auto Level_Append(char const*);
    auto Level_ID(char const*, char const*, bool);
    auto Level_Scan();
    auto Level_Set(unsigned int);
    auto LoadBegin();
    auto LoadDraw() const;
    auto LoadEnd();
    auto LoadStage(bool);
    auto LoadTitle(char const*, bool, shared_str);
    auto MainMenuActiveOrLevelNotExist() const;
    auto OnAppActivate();
    auto OnAppDeactivate();
    auto OnAppEnd();
    auto OnAppStart();
    auto OnAssetsChanged();
    auto OnEvent(CEvent*, unsigned long, unsigned long);
    auto OnFrame();
    auto OnGameEnd();
    auto OnGameStart();
    auto PreStart(char const*);
    auto Prefetch();
    auto ShowLoadingScreen(bool) const;
    auto Start(char const*);
    auto destroy_particles(bool const&);
    auto load_draw_internal() const;
    ~IGame_Persistent();
};
