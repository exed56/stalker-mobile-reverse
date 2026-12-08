// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class game_sv_mp_script {
public:
    auto Create(shared_str&);
    auto GetHitParamsImpulse(NET_Packet*);
    auto GetHitParamsPower(NET_Packet*);
    auto OnEvent(NET_Packet&, unsigned short, unsigned int, ClientID);
    auto OnPlayerConnect(ClientID);
    auto OnPlayerDisconnect(ClientID, char*, unsigned short);
    auto SetHitParams(NET_Packet*, float, float);
    auto SpawnPlayer(ClientID, char const*, char const*, RPoint);
    auto net_Export_State(NET_Packet&, ClientID);
    auto script_register(lua_State*);
    auto switch_Phase(unsigned int);
};
