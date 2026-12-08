// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class game_cl_TeamDeathmatch {
public:
    auto CanBeReady();
    auto CanCallBuyMenu();
    auto CanCallInventoryMenu();
    auto CanCallSkinMenu();
    auto CanCallTeamSelectMenu();
    auto GetGameScore(char (&) [32]);
    auto GetMapEntities(std::__ndk1::vector<SZoneMapEntityData, xalloc<SZoneMapEntityData> >&);
    auto GetTeamMenu(short);
    auto Init();
    auto IsEnemy(CEntityAlive*, CEntityAlive*);
    auto IsEnemy(game_PlayerState*);
    auto IsPlayerInTeam(game_PlayerState*, ETeam);
    auto LoadSndMessages();
    auto OnConnected();
    auto OnGameMenuRespond_ChangeTeam(NET_Packet&);
    auto OnKeyboardPress(int);
    auto OnMapInfoAccept();
    auto OnRender();
    auto OnSkinMenuBack();
    auto OnSpectatorSelect();
    auto OnSwitchPhase(unsigned int, unsigned int);
    auto OnSwitchPhase_InProgress();
    auto OnTeamChanged();
    auto OnTeamMenuBack();
    auto OnTeamMenu_Cancel();
    auto OnTeamSelect(int);
    auto PlayRankChangesSndMessage();
    auto SetCurrentBuyMenu();
    auto SetCurrentSkinMenu();
    auto SetGameUI(CUIGameCustom*);
    auto SetScore();
    auto TranslateGameMessage(unsigned int, NET_Packet&);
    auto UpdateMapLocations();
    auto createGameUI();
    game_cl_TeamDeathmatch();
    auto getTeamSection(int);
    auto net_import_state(NET_Packet&);
    auto shedule_Update(unsigned int);
    ~game_cl_TeamDeathmatch();
};
