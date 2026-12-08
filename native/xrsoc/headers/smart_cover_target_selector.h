// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
class target_selector {
public:
    auto add_actions();
    auto add_evaluators();
    auto callback(CScriptCallbackEx<void> const&);
    auto object_name() const;
    auto setup(smart_cover::animation_planner*, CPropertyStorage*);
    auto update();
};
} // namespace smart_cover
