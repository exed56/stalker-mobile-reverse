// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace steering_behaviour {
class manager {
public:
    auto add(steering_behaviour::base*);
    auto calc_acceleration();
    auto clear();
    auto deleter(steering_behaviour::base*);
    auto remove_scheduled();
    auto schedule_remove(steering_behaviour::base*);
};
} // namespace steering_behaviour
