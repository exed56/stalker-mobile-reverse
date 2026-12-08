// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to game_sv_Deathmatch {
public:
    auto Create(shared_str&);
    auto OnCreate(unsigned short);
    auto OnDestroyObject(unsigned short);
    auto OnDetach(unsigned short, unsigned short);
    auto OnPlayerConnect(ClientID);
    auto OnPlayerConnectFinished(ClientID);
    auto OnPlayerDisconnect(ClientID, char*, unsigned short);
    auto OnPlayerFire(ClientID, NET_Packet&);
    auto OnPlayerHitPlayer(unsigned short, unsigned short, NET_Packet&);
    auto OnPlayerReady(ClientID);
    auto OnPlayer_Sell_Item(ClientID, NET_Packet&);
    auto OnPostCreate(unsigned short);
    auto OnPreCreate(CSE_Abstract*);
    auto OnRoundEnd();
    auto OnRoundStart();
    auto OnTouch(unsigned short, unsigned short, int);
    auto Update();
    auto assign_RP(CSE_Abstract*, game_PlayerState*);
    auto net_Export_State(NET_Packet&, ClientID);
    auto on_death(CSE_Abstract*, CSE_Abstract*);
    ~game_sv_Deathmatch();
};
