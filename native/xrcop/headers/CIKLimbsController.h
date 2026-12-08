// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CIKLimbsController {
public:
    CIKLimbsController();
    auto Calculate();
    auto Create(CGameObject*);
    auto Destroy(CGameObject*);
    auto IKVisualCallback(IKinematics*);
    auto LegLengthShiftLimit(float, SCalculateData const*);
    auto LimbCalculate(SCalculateData&);
    auto LimbSetup();
    auto LimbUpdate(CIKLimb&);
    auto ObjectShift(float, SCalculateData const*);
    auto PlayLegs(CBlend*);
    auto PredictObjectShift(SCalculateData const*);
    auto ShiftObject(SCalculateData const*);
    auto StaticObjectShift(SCalculateData const*);
    auto Update();
};
