// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class HUD_SOUND_COLLECTION_LAYERED {
public:
    auto FindSoundItem(char const*, bool);
    auto LoadSound(CInifile const*, char const*, char const*, char const*, bool, int);
    auto LoadSound(char const*, char const*, char const*, bool, int);
    auto PlaySound(char const*, _vector3<float> const&, IGameObject const*, bool, bool, unsigned char);
    auto SetPosition(char const*, _vector3<float> const&);
    auto StopAllSounds();
    auto StopSound(char const*);
};
