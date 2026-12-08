// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class moving_objects {
public:
    auto already_wait(moving_object*) const;
    auto clear();
    auto collided_dynamic(moving_object*, _vector3<float> const&, moving_object*, _vector3<float> const&) const;
    auto collided_dynamic(moving_object*, _vector3<float> const&, moving_object*, _vector3<float> const&, boxes&) const;
    auto collided_dynamic(moving_object*, _vector3<float> const&, moving_object*, _vector3<float> const&, moving_objects::possible_actions&) const;
    auto collided_static(_vector3<float> const&, float const&);
    auto collided_static(moving_object*, _vector3<float> const&);
    auto exchange_all(moving_object*, moving_object*, unsigned int const&);
    auto fill_all_static(moving_object*, _vector3<float> const&);
    auto fill_collisions(moving_object*, _vector3<float> const&, float const&);
    auto fill_nearest_list(_vector3<float> const&, float const&, moving_object*);
    auto fill_nearest_moving(moving_object*);
    auto fill_static(obstacles_query&);
    auto fill_static(obstacles_query&, _vector3<float> const&, float const&);
    auto generate_collisions(moving_object*);
    auto generate_emitters();
    moving_objects();
    auto on_level_load();
    auto on_object_move(moving_object*);
    auto query_action_dynamic(moving_object*);
    auto query_action_static(moving_object*);
    auto query_action_static(moving_object*, _vector3<float> const&, _vector3<float> const&);
    auto register_object(moving_object*);
    auto remove_already_waited();
    auto resolve_collision(boxes&, moving_object*, _vector3<float> const&, moving_object*, _vector3<float> const&, moving_objects::possible_actions&) const;
    auto resolve_collision_first(boxes&, moving_object*, moving_object*, moving_objects::possible_actions&) const;
    auto resolve_collision_previous(boxes&, moving_object*, moving_object*, moving_objects::possible_actions&) const;
    auto resolve_collisions();
    auto unregister_object(moving_object*);
    ~moving_objects();
};
