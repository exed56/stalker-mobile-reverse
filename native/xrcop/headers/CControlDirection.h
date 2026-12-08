// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControlDirection {
public:
    auto angle_to_target(_vector3<float> const&);
    auto get_heading(float&, float&);
    auto get_heading_current();
    auto is_face_target(IGameObject const*, float);
    auto is_face_target(_vector3<float> const&, float);
    auto is_from_right(_vector3<float> const&);
    auto is_from_right(float);
    auto is_turning(float);
    auto pitch_correction();
    auto reinit();
    auto update_frame();
};
