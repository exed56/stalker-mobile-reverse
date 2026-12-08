// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGamePersistent {
public:
    CGamePersistent();
    auto CanBePaused();
    auto CreateLevel();
    auto DestroyLevel(IGame_Level*&);
    auto Disconnect();
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    auto GetCurrentDof(_vector3<float>&);
    auto OnAppActivate();
    auto OnAppDeactivate();
    auto OnAppEnd();
    auto OnAppStart();
    auto OnAssetsChanged();
    auto OnEvent(CEvent*, unsigned long, unsigned long);
    auto OnFrame();
    auto OnGameEnd();
    auto OnGameStart();
    auto OnRenderPPUI_PP();
    auto OnRenderPPUI_main();
    auto OnRenderPPUI_query();
    auto OnSectorChanged(unsigned long);
    auto PreStart(char const*);
    auto RestoreEffectorDOF();
    auto SetBaseDof(_vector3<float> const&);
    auto SetEffectorDOF(_vector3<float> const&);
    auto SetPickableEffectorDOF(bool);
    auto Start(char const*);
    auto UpdateDof();
    auto UpdateGameType();
    auto WeathersUpdate();
    auto game_loaded();
    auto start_game_intro();
    auto start_logo_intro();
    auto update_game_intro();
    auto update_game_loaded();
    auto update_logo_intro();
    ~CGamePersistent();
};
