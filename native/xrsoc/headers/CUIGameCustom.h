// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIGameCustom {
public:
    auto AddCustomStatic(char const*, bool, float);
    CUIGameCustom();
    auto CommonMessageOut(char const*);
    auto CurrentItemAtCell();
    auto FillDebugInfo();
    auto FillDebugTree(CUIDebugState const&);
    auto GetCustomStatic(char const*);
    auto HideActorMenu();
    auto HideMessagesWindow();
    auto HidePdaMenu();
    auto Load();
    auto OnConnected();
    auto OnFrame();
    auto OnInventoryAction(CInventoryItem*, unsigned short);
    auto OnUIReset();
    auto RemoveCustomStatic(char const*);
    auto Render();
    auto SetClGame(game_cl_GameState*);
    auto ShowActorMenu();
    auto ShowGameIndicators(bool);
    auto ShowMessagesWindow();
    auto ShowPdaMenu();
    auto UnLoad();
    auto UpdateActorMenu();
    auto UpdatePda();
    auto enable_fake_indicators(bool);
    auto script_register(lua_State*);
    auto update_fake_indicators(unsigned char, float);
    ~CUIGameCustom();
};
