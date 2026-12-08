// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to game_sv_TeamDeathmatch {
public:
    auto Create(shared_str&);
    auto OnDetach(unsigned short, unsigned short);
    auto OnPlayerConnect(ClientID);
    auto OnPlayerConnectFinished(ClientID);
    auto OnPlayerHitPlayer(unsigned short, unsigned short, NET_Packet&);
    auto OnRoundEnd();
    auto OnRoundStart();
    auto OnTouch(unsigned short, unsigned short, int);
    auto Update();
    auto isFriendlyFireEnabled();
    auto net_Export_State(NET_Packet&, ClientID);
};
