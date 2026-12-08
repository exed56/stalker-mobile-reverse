// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace text_editor {
class callback_base {
public:
    callback_base(fastdelegate::FastDelegate<void ()> const&, text_editor::key_state);
    auto on_key_press(text_editor::line_edit_control*);
    ~callback_base();
};
} // namespace text_editor
