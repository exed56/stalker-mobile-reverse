// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class game_sv_TeamDeathmatch {
public:
    auto AutoBalanceTeams();
    auto AutoSwapTeams();
    auto AutoTeam();
    auto ConsoleCommands_Clear();
    auto ConsoleCommands_Create();
    auto Create(shared_str&);
    auto GetFriendlyFire();
    auto GetKillResult(game_PlayerState*, game_PlayerState*);
    auto GetPlayersCountInTeams(unsigned char);
    auto Get_AutoTeamBalance();
    auto Get_AutoTeamSwap();
    auto Get_FriendlyIndicators();
    auto Get_FriendlyNames();
    auto Get_TeamKillLimit();
    auto Get_TeamKillPunishment();
    auto HasChampion();
    auto LoadTeams();
    auto OnDetach(unsigned short, unsigned short);
    auto OnDetachItem(CSE_ActorMP*, CSE_Abstract*);
    auto OnEvent(NET_Packet&, unsigned short, unsigned int, ClientID);
    auto OnFraglimitExceed();
    auto OnKillResult(KILL_RES, game_PlayerState*, game_PlayerState*);
    auto OnObjectEnterTeamBase(unsigned short, unsigned short);
    auto OnObjectLeaveTeamBase(unsigned short, unsigned short);
    auto OnPlayerChangeTeam(ClientID, short);
    auto OnPlayerConnect(ClientID);
    auto OnPlayerConnectFinished(ClientID);
    auto OnPlayerHitPlayer(unsigned short, unsigned short, NET_Packet&);
    auto OnPlayerHitPlayer_Case(game_PlayerState*, game_PlayerState*, SHit*);
    auto OnPlayerKillPlayer(game_PlayerState*, game_PlayerState*, KILL_TYPE, SPECIAL_KILL_TYPE, CSE_Abstract*);
    auto OnPlayerSelectTeam(NET_Packet&, ClientID);
    auto OnRoundEnd();
    auto OnRoundStart();
    auto OnTimelimitExceed();
    auto OnTouch(unsigned short, unsigned short, int);
    auto OnTouchItem(CSE_ActorMP*, CSE_Abstract*);
    auto RP_2_Use(CSE_Abstract*);
    auto ReadOptions(shared_str&);
    auto RespawnPlayer(ClientID, bool);
    auto TeamSizeEqual();
    auto Update();
    auto UpdateTeamScore(game_PlayerState*, short);
    auto WriteGameState(CInifile&, char const*, bool);
    auto checkForFragLimit();
    auto isFriendlyFireEnabled();
    auto net_Export_State(NET_Packet&, ClientID);
};
