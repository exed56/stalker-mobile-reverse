// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCoverEvaluator {
public:
    CCoverEvaluator(CRestrictedObject*);
    auto evaluate_cover(CCoverPoint const*, float);
    auto evaluate_smart_cover(smart_cover::cover const*, float const&);
    auto initialize(_vector3<float> const&);
    auto setup(CBaseMonster*, _vector3<float> const&, float, float, float);
};
