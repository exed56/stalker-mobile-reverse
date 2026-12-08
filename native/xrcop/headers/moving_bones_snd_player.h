// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class moving_bones_snd_player {
public:
    auto bone_matrix();
    auto load(IKinematics&, CInifile&, char const*, Fmatrix const&);
    moving_bones_snd_player(IKinematics*, CInifile*, char const*, Fmatrix const&);
    auto play(CGameObject&);
    auto stop();
    auto update(float, CGameObject&);
    ~moving_bones_snd_player();
};
