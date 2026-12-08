// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
class default_behaviour_planner {
public:
    auto add_actions();
    auto add_evaluators();
    default_behaviour_planner(smart_cover::animation_planner*, char const*);
    auto finalize();
    auto initialize();
    auto object_name() const;
    auto setup(smart_cover::animation_planner*, CPropertyStorage*);
    auto update();
};
} // namespace smart_cover
