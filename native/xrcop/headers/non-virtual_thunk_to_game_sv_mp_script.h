// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to game_sv_mp_script {
public:
    auto Create(shared_str&);
    auto OnPlayerConnect(ClientID);
    auto OnPlayerDisconnect(ClientID, char*, unsigned short);
    auto net_Export_State(NET_Packet&, ClientID);
};
