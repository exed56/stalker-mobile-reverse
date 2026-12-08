// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSoundPlayer {
public:
    CSoundPlayer(IGameObject*);
    auto add(char const*, unsigned int, ESoundTypes, unsigned int, unsigned int, unsigned int, char const*, resptr_core<CSound_UserData, resptr_base<CSound_UserData> >);
    auto check_sound_legacy(unsigned int) const;
    auto clear();
    auto need_bone_data() const;
    auto play(unsigned int, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int);
    auto reinit();
    auto reload(char const*);
    auto remove(unsigned int);
    auto remove_inappropriate_sounds(unsigned int);
    auto unload();
    auto update(float);
    auto update_playing_sounds();
    ~CSoundPlayer();
};
