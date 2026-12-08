// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControlJump {
public:
    auto activate();
    auto calculate_jump_time(_vector3<float> const&, bool);
    auto can_jump(IGameObject*);
    auto can_jump(_vector3<float> const&, bool);
    auto check_start_conditions();
    auto get_target(IGameObject*);
    auto grounding();
    auto hit_test();
    auto in_auto_aim();
    auto is_on_the_ground();
    auto jump_intersect_geometry(_vector3<float> const&, IGameObject*);
    auto load(char const*);
    auto on_event(ControlCom::EEventType, ControlCom::IEventData*);
    auto on_release();
    auto predict_position(IGameObject*, _vector3<float> const&);
    auto reinit();
    auto relative_time();
    auto remove_links(IGameObject*);
    auto select_next_anim_state();
    auto start_jump(_vector3<float> const&);
    auto stop();
    auto update_frame();
};
