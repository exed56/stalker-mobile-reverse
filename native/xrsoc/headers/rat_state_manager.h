// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class rat_state_manager {
public:
    auto add_state(unsigned int const&, rat_state_base*);
    auto construct(CAI_Rat*);
    auto pop_state();
    auto push_state(unsigned int const&);
    rat_state_manager();
    auto state(unsigned int const&);
    auto update();
    ~rat_state_manager();
};
