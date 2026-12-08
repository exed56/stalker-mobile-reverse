// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
class animation_planner {
public:
    auto add_actions();
    auto add_evaluators();
    animation_planner(CAI_Stalker*, char const*);
    auto finalize();
    auto hit_callback(SHit const*);
    auto initialize();
    auto object_name() const;
    auto setup(CAI_Stalker*, CPropertyStorage*);
    auto target(StalkerDecisionSpace::EWorldProperties const&);
    auto update();
    ~animation_planner();
};
} // namespace smart_cover
