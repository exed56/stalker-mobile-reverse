// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to game_sv_ArtefactHunt {
public:
    auto Create(shared_str&);
    auto OnCreate(unsigned short);
    auto OnDetach(unsigned short, unsigned short);
    auto OnPlayerHitPlayer(unsigned short, unsigned short, NET_Packet&);
    auto OnPlayerReady(ClientID);
    auto OnRoundStart();
    auto OnTouch(unsigned short, unsigned short, int);
    auto Update();
    auto assign_RP(CSE_Abstract*, game_PlayerState*);
    auto net_Export_State(NET_Packet&, ClientID);
};
