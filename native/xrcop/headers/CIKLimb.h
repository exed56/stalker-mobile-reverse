// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CIKLimb {
public:
    auto ApplyState(SCalculateData&);
    auto Blending(SCalculateData&);
    auto BonesCallback0(CBoneInstance*);
    auto BonesCallback1(CBoneInstance*);
    auto BonesCallback2(CBoneInstance*);
    CIKLimb();
    CIKLimb(CIKLimb const&);
    auto CalculateBones(SCalculateData&);
    auto Create(unsigned short, IKinematicsAnimated*, bool);
    auto Destroy();
    auto GetHipInvert(Fmatrix&, SCalculateData const&);
    auto GetKnee(_vector3<float>&, SCalculateData const&) const;
    auto Goal(float (&) [4][4], Fmatrix const&, SCalculateData const&);
    auto Invalidate();
    auto ObjShiftDown(float, SCalculateData const&) const;
    auto SetAnimGoal(SCalculateData&);
    auto SetGoal(SCalculateData&);
    auto SetGoalToLimb(SCalculateData const&);
    auto SetNewGoal(SIKCollideData const&, SCalculateData&);
    auto SetNewStepGoal(SIKCollideData const&, SCalculateData&);
    auto Solve(SCalculateData&);
    auto SolveBones(SCalculateData&);
    auto SwivelAngle(Fmatrix const&, SCalculateData const&);
    auto ToeTimeDiff(_vector3<float>&, SCalculateData const&) const;
    auto ToeTimeDiffPredict(_vector3<float>&) const;
    auto Update(CGameObject*, CBlend const*, extrapolation::points const&);
    auto blend_collide(ik_goal_matrix&, SCalculateData const&, ik_goal_matrix const&, ik_goal_matrix const&) const;
    auto foot_matrix_predict(Fmatrix&, Fmatrix&, float, IKinematicsAnimated*) const;
    auto get_time_to_step_begin(CBlend const&) const;
    auto operator=(CIKLimb const&);
    auto step_predict(CGameObject*, CBlend const*, ik_limb_state_predict&, extrapolation::points const&);
    auto transform(Fmatrix&, unsigned short, unsigned short) const;
};
