// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSightAction {
public:
    auto body_speed() const;
    auto change_body_speed() const;
    auto change_head_speed() const;
    auto execute();
    auto execute_animation_direction();
    auto execute_cover();
    auto execute_cover_look_over();
    auto execute_current_direction();
    auto execute_direction();
    auto execute_fire_object();
    auto execute_object();
    auto execute_path_direction();
    auto execute_position(_vector3<float> const&);
    auto execute_search();
    auto finalize();
    auto head_speed() const;
    auto initialize();
    auto initialize_cover_look_over();
    auto initialize_fire_object();
    auto on_frame();
    auto predict_object_position(bool);
    auto remove_links(IGameObject*);
    auto target_reached();
};
