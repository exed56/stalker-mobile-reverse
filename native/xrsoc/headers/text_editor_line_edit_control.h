// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace text_editor {
class line_edit_control {
public:
    auto SwitchKL();
    auto add_inserted_text();
    auto assign_callback(int, text_editor::key_state, fastdelegate::FastDelegate<void ()> const&);
    auto char_is_allowed(char);
    auto clamp_cur_pos();
    auto clear_inserted();
    auto clear_states();
    auto compute_positions();
    auto copy_to_clipboard();
    auto create_key_state(int, text_editor::key_state);
    auto cut_to_clipboard();
    auto delete_selected(bool);
    auto delete_selected_back();
    auto delete_selected_forward();
    auto delete_word_back();
    auto delete_word_forward();
    auto empty_inserted() const;
    auto flip_insert_mode();
    auto init(unsigned long, text_editor::init_mode);
    auto insert_character(char);
    line_edit_control(unsigned long);
    auto move_pos_end();
    auto move_pos_home();
    auto move_pos_left();
    auto move_pos_left_word();
    auto move_pos_right();
    auto move_pos_right_word();
    auto on_frame();
    auto on_ir_capture();
    auto on_ir_release();
    auto on_key_hold(int);
    auto on_key_press(int);
    auto on_key_release(int);
    auto on_text_input(char const*);
    auto paste_from_clipboard();
    auto remove_callback(int);
    auto select_all_buf();
    auto set_edit(char const*);
    auto undo_buf();
    auto update_bufs();
    auto update_key_states();
    ~line_edit_control();
};
} // namespace text_editor
