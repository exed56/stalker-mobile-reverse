// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CObjectAnimator {
public:
    CObjectAnimator();
    auto Clear();
    auto GetLength() const;
    auto Load(char const*);
    auto LoadMotions(char const*);
    auto Play(bool, char const*);
    auto SetActiveMotion(COMotion*);
    auto Stop();
    auto Update(float);
    ~CObjectAnimator();
};
