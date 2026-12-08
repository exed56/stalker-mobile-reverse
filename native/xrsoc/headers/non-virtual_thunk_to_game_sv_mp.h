// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to game_sv_mp {
public:
    auto Create(shared_str&);
    auto DumpOnlineStatistic();
    auto OnDestroyObject(unsigned short);
    auto OnNextMap();
    auto OnPlayerConnect(ClientID);
    auto OnPlayerDisconnect(ClientID, char*, unsigned short);
    auto OnPlayerEnteredGame(ClientID);
    auto OnPrevMap();
    auto OnRoundEnd();
    auto OnRoundStart();
    auto OnVoteStart(char const*, ClientID);
    auto OnVoteStop();
    auto Update();
    auto net_Export_State(NET_Packet&, ClientID);
    ~game_sv_mp();
};
