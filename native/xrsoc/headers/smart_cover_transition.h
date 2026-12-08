// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
class transition {
public:
    auto finalize();
    auto initialize();
    auto on_animation_end();
    auto select_animation(shared_str&);
    transition(CAI_Stalker*, char const*, char const*, char const*, StalkerDecisionSpace::EWorldProperties, StalkerDecisionSpace::EWorldProperties, smart_cover::animation_planner*);
};
} // namespace smart_cover
