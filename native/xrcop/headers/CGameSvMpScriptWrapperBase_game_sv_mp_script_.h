// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameSvMpScriptWrapperBase<game_sv_mp_script> {
public:
    auto Create_static(game_sv_mp_script*, char const*);
    auto OnEvent_static(game_sv_mp_script*, NET_Packet*, unsigned short, unsigned int, ClientID);
    auto OnPlayerHitPlayer_static(game_sv_mp_script*, unsigned short, unsigned short, NET_Packet*);
    auto OnRoundEnd_static(game_sv_mp_script*);
    auto OnRoundStart_static(game_sv_mp_script*);
    auto Update_static(game_sv_mp_script*);
    auto createPlayerState_static(game_sv_mp_script*);
    auto net_Export_State_static(game_sv_mp_script*, NET_Packet*, ClientID);
    auto type_name_static(game_sv_mp_script const*);
};
