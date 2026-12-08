// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControlPathBuilderBase {
public:
    CControlPathBuilderBase();
    auto detour_graph_points(unsigned int);
    auto find_node();
    auto find_target_point_failed();
    auto find_target_point_set();
    auto global_failed();
    auto on_event(ControlCom::EEventType, ControlCom::IEventData*);
    auto on_path_built();
    auto on_path_end();
    auto on_path_updated();
    auto on_start_control(ControlCom::EControlType);
    auto on_stop_control(ControlCom::EControlType);
    auto prepare_builder();
    auto reinit();
    auto reset();
    auto set_dest_direction(_vector3<float> const&);
    auto set_path_builder_params();
    auto set_retreat_from_point(_vector3<float> const&);
    auto set_target_accessible(CControlPathBuilderBase::STarget&, _vector3<float> const&);
    auto set_target_point(_vector3<float> const&, unsigned int);
    auto set_target_point(unsigned int);
    auto target_point_need_update();
    auto travel_point_changed();
    auto update_frame();
    auto update_path_builder_state();
    auto update_target_point();
    ~CControlPathBuilderBase();
};
