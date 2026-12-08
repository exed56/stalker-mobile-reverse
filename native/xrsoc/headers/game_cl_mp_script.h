// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class game_cl_mp_script {
public:
    auto EventGen(NET_Packet*, unsigned short, unsigned short);
    auto EventSend(NET_Packet*);
    auto GameEventGen(NET_Packet*, unsigned short);
    auto GetLocalPlayer();
    auto GetObjectByGameID(unsigned short);
    auto GetRoundTime();
    game_cl_mp_script();
    auto script_register(lua_State*);
    auto shedule_Update(unsigned int);
};
