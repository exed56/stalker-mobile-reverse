// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace anomaly {
class ScriptGlow {
public:
    auto Enable(bool);
    auto GetBrightness() const;
    auto GetColor() const;
    auto GetLanim() const;
    auto GetRange() const;
    auto GetTexture() const;
    auto IsEnabled() const;
    auto SetBrightness(float);
    auto SetColor(Fcolor);
    auto SetDirection(_vector3<float>);
    auto SetLanim(char const*);
    auto SetPosition(_vector3<float>);
    auto SetRange(float);
    auto SetTexture(char const*);
    auto Update();
};
} // namespace anomaly
