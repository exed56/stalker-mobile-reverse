// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameClMpScriptWrapperBase<game_cl_mp_script> {
public:
    auto CanBeReady_static(game_cl_mp_script*);
    auto GetMapEntities_static(game_cl_mp_script*, std::__ndk1::vector<SZoneMapEntityData, xalloc<SZoneMapEntityData> >*);
    auto Init_static(game_cl_mp_script*);
    auto OnKeyboardPress_static(game_cl_mp_script*, int);
    auto OnKeyboardRelease_static(game_cl_mp_script*, int);
    auto TranslateGameMessage_static(game_cl_mp_script*, unsigned int, NET_Packet*);
    auto createGameUI_static(game_cl_mp_script*);
    auto createPlayerState_static(game_cl_mp_script*);
    auto net_import_state_static(game_cl_mp_script*, NET_Packet*);
    auto shedule_Update_static(game_cl_mp_script*, unsigned int);
};
