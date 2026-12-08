// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class HUD_SOUND_ITEM {
public:
    auto DestroySound(HUD_SOUND_ITEM&);
    auto LoadSound(char const*, char const*, HUD_SOUND_ITEM&, int, CInifile const*);
    auto LoadSound(char const*, char const*, resptr_core<CSound, resptrcode_sound>&, int, float*, float*, CInifile const*);
    auto PlaySound(HUD_SOUND_ITEM&, _vector3<float> const&, IGameObject const*, bool, bool, unsigned char);
    auto StopSound(HUD_SOUND_ITEM&);
};
