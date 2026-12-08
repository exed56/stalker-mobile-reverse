// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class player_hud {
public:
    auto OnMovementChanged(ACTOR_DEFS::EMoveCommand);
    auto PlayBlendAnm(char const*, unsigned char, float, float, bool, bool);
    auto SetBlendAnmTime(char const*, float);
    auto StopAllBlendAnms(bool);
    auto StopBlendAnm(char const*, bool);
    auto StopScriptAnim();
    auto allow_activation(CHudItem*) const;
    auto allow_script_anim() const;
    auto anim_play(unsigned short, MotionID const&, int, CMotionDef const*&, float, IKinematicsAnimated*);
    auto attach_item(CHudItem*);
    auto calc_transform(unsigned short, Fmatrix const&, Fmatrix&) const;
    auto create_hud_item(shared_str const&);
    auto detach_item(CHudItem*);
    auto detach_item_idx(unsigned short);
    auto freelook_shift(_vector3<float>&, attachable_hud_item const*, bool) const;
    auto hand_motions(char const*);
    auto inertion_allowed() const;
    auto load(shared_str const&);
    auto load_ancors();
    auto load_movement_layers();
    auto motion_length(MotionID const&, CMotionDef const*&, float, IKinematicsAnimated*) const;
    auto motion_length(shared_str const&, shared_str const&, CMotionDef const*&);
    auto motion_length_script(char const*, char const*, float);
    auto play_part(IKinematicsAnimated*, unsigned short, MotionID const&, int, float);
    auto re_sync_anim(bool);
    auto render_hud(unsigned int, IRenderable*);
    auto render_item_ui() const;
    auto render_item_ui_query() const;
    auto script_anim_play(unsigned char, char const*, char const*, bool, float);
    auto set_part_cycle_time(unsigned char, float);
    auto update(Fmatrix const&);
    auto updateMovementLayerState();
    auto update_additional(Fmatrix&) const;
    auto update_dual(Fmatrix&, Fmatrix const&);
    auto update_inertion(Fmatrix&) const;
    auto update_layers();
    auto update_script_item();
    ~player_hud();
};
