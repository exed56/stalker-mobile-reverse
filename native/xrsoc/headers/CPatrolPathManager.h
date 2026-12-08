// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPatrolPathManager {
public:
    auto extrapolate_path();
    auto get_next_point(unsigned int);
    auto path_name() const;
    auto reinit();
    auto reset();
    auto select_point(_vector3<float> const&, unsigned int&);
    auto set_previous_point(int);
    auto set_start_point(int);
    ~CPatrolPathManager();
};
