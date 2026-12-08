// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class player_hud {
public:
    auto OnMovementChanged(ACTOR_DEFS::EMoveCommand) const;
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
    auto clear_hand_motions();
    auto create_hud_item(shared_str const&);
    auto cycle_length(shared_str const&, shared_str const&, unsigned char);
    auto detach_item(CHudItem*);
    auto detach_item_idx(unsigned short);
    auto hand_motions(char const*);
    auto hud_section_usable(shared_str const&);
    auto inertion_allowed() const;
    auto load(shared_str const&);
    auto load_ancors();
    auto motion_length(MotionID const&, CMotionDef const*&, float, IKinematicsAnimated*) const;
    auto motion_length(shared_str const&, shared_str const&, CMotionDef const*&);
    auto motion_length_script(char const*, char const*, float);
    auto ns_apply_script_hud_shader();
    auto ns_reset_hands_shader(int);
    auto ns_reset_item_hud_shader(CHudItem*, int);
    auto ns_reset_script_hud_shader(int);
    auto ns_set_hands_shader(int, char const*, char const*);
    auto ns_set_item_hud_shader(CHudItem*, int, char const*, char const*);
    auto ns_set_script_hud_shader(int, char const*, char const*, char const*);
    auto ns_sync_item_hud_shader(attachable_hud_item*);
    auto ns_update_move_layers();
    auto render_hud(unsigned int, IRenderable*);
    auto render_item_ui() const;
    auto render_item_ui_query() const;
    auto script_anim_play(unsigned char, char const*, char const*, bool, float);
    auto update(Fmatrix const&);
    auto update_additional(Fmatrix&) const;
    auto update_inertion(Fmatrix&) const;
    auto update_layers();
    auto update_script_item();
    ~player_hud();
};
