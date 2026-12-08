// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterSoundMemory {
public:
    CMonsterSoundMemory();
    auto GetFirstSound(tagSoundElement&, bool&);
    auto GetSound();
    auto GetSound(tagSoundElement&, bool&);
    auto HearSound(IGameObject const*, int, _vector3<float> const&, float, unsigned int);
    auto HearSound(tagSoundElement const&);
    auto UpdateHearing();
    auto check_help_sound(int, unsigned int);
    auto get_sound_from_object(IGameObject const*, tagSoundElement&);
    auto hear_help_sound();
    auto init_external(CBaseMonster*, unsigned int);
    auto is_loud_sound(float);
    auto remove_links(IGameObject*);
    ~CMonsterSoundMemory();
};
