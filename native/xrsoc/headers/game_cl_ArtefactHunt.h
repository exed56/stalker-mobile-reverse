// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class game_cl_ArtefactHunt {
public:
    auto CanBeReady();
    auto CanCallBuyMenu();
    auto GetMapEntities(std::__ndk1::vector<SZoneMapEntityData, xalloc<SZoneMapEntityData> >&);
    auto Init();
    auto LoadSndMessages();
    auto NeedToSendReady_Spectator(int, game_PlayerState*);
    auto OnBuySpawnMenu_Ok();
    auto OnConnected();
    auto OnDestroy(IGameObject*);
    auto OnSellItemsFromRuck();
    auto OnSpawn(IGameObject*);
    auto PlayerCanSprint(CActor*);
    auto SendPickUpEvent(unsigned short, unsigned short);
    auto SetGameUI(CUIGameCustom*);
    auto SetScore();
    auto TranslateGameMessage(unsigned int, NET_Packet&);
    auto UpdateMapLocations();
    auto createGameUI();
    game_cl_ArtefactHunt();
    auto getTeamSection(int);
    auto net_import_state(NET_Packet&);
    auto shedule_Update(unsigned int);
    ~game_cl_ArtefactHunt();
};
