// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class BasicPostProcessAnimator {
public:
    BasicPostProcessAnimator();
    BasicPostProcessAnimator(int, bool);
    auto Clear();
    auto Create();
    auto GetLength();
    auto GetParam(_pp_params);
    auto Load(char const*, bool);
    auto Process(float, SPPInfo&);
    auto ResetParam(_pp_params);
    auto Save(char const*);
    auto SetCurrentFactor(float);
    auto SetDesiredFactor(float, float);
    auto Stop(float);
    auto Update(float);
    ~BasicPostProcessAnimator();
};
