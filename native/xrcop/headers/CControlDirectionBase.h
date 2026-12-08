// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControlDirectionBase {
public:
    auto face_target(IGameObject const*, unsigned int, float);
    auto face_target(_vector3<float> const&, unsigned int, float);
    auto reinit();
    auto set_heading(float, bool);
    auto set_heading_speed(float, bool);
    auto update_frame();
    auto use_path_direction(bool);
};
