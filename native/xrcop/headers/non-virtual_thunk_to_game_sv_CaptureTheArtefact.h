// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to game_sv_CaptureTheArtefact {
public:
    auto Create(shared_str&);
    auto OnActivate(unsigned short, unsigned short);
    auto OnCreate(unsigned short);
    auto OnDestroyObject(unsigned short);
    auto OnDetach(unsigned short, unsigned short);
    auto OnPlayerConnect(ClientID);
    auto OnPlayerConnectFinished(ClientID);
    auto OnPlayerDisconnect(ClientID, char*, unsigned short);
    auto OnPlayerHitPlayer(unsigned short, unsigned short, NET_Packet&);
    auto OnPlayerReady(ClientID);
    auto OnPostCreate(unsigned short);
    auto OnPreCreate(CSE_Abstract*);
    auto OnRoundEnd();
    auto OnRoundStart();
    auto OnTouch(unsigned short, unsigned short, int);
    auto Update();
    auto isFriendlyFireEnabled();
    auto net_Export_State(NET_Packet&, ClientID);
    auto net_Export_Update(NET_Packet&, ClientID, ClientID);
    ~game_sv_CaptureTheArtefact();
};
