// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace anomaly {
class ScriptLight {
public:
    auto Enable(bool);
    auto GetBrightness() const;
    auto GetColor() const;
    auto GetHudMode() const;
    auto GetLanim() const;
    auto GetRange() const;
    auto GetShadow() const;
    auto GetTexture() const;
    auto GetType() const;
    auto GetVolumetric() const;
    auto GetVolumetricDistance() const;
    auto GetVolumetricIntensity() const;
    auto GetVolumetricQuality() const;
    auto IsEnabled() const;
    auto SetBrightness(float);
    auto SetColor(Fcolor);
    auto SetCone(float);
    auto SetDirection(_vector3<float>);
    auto SetDirectionRight(_vector3<float>, _vector3<float>);
    auto SetHudMode(bool);
    auto SetLanim(char const*);
    auto SetPosition(_vector3<float>);
    auto SetRange(float);
    auto SetShadow(bool);
    auto SetTexture(char const*);
    auto SetType(int);
    auto SetVolumetric(bool);
    auto SetVolumetricDistance(float);
    auto SetVolumetricIntensity(float);
    auto SetVolumetricQuality(float);
    auto Update();
};
} // namespace anomaly
