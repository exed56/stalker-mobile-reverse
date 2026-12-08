// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class attachable_hud_item {
public:
    auto anim_play(shared_str const&, int, CMotionDef const*&, unsigned char&);
    attachable_hud_item(player_hud*, shared_str const&, IKinematicsAnimated*);
    auto gs_scope_offsets(unsigned char);
    auto hands_attach_pos();
    auto hands_attach_rot();
    auto hands_offset_pos();
    auto hands_offset_rot();
    auto need_renderable() const;
    auto reload_measures();
    auto render(unsigned int, IRenderable*);
    auto render_item_ui() const;
    auto render_item_ui_query() const;
    auto set_bone_visible(shared_str const&, int, int);
    auto setup_firedeps(firedeps&);
    auto update(bool);
    auto update_hud_additional(Fmatrix&) const;
    ~attachable_hud_item();
};
