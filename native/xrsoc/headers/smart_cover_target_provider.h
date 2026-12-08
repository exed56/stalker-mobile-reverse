// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
class target_provider {
public:
    auto finalize();
    auto initialize();
    auto setup(smart_cover::animation_planner*, CPropertyStorage*);
    target_provider(smart_cover::animation_planner*, char const*, StalkerDecisionSpace::EWorldProperties const&, unsigned int const&);
};
} // namespace smart_cover
