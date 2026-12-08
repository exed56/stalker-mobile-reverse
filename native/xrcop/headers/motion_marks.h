// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class motion_marks {
public:
    auto Load(IReader*);
    auto Save(IWriter*);
    auto is_mark_between(float const&, float const&) const;
    auto pick_mark(float const&) const;
    auto time_to_next_mark(float) const;
};
