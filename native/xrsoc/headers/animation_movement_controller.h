// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class animation_movement_controller {
public:
    auto BlendDestroy(CBlend&);
    auto DBG_verify_position_not_chaged() const;
    auto GetInitalPositionBlenSpeed();
    auto InitalPositionBlending(Fmatrix const&);
    auto IsActive() const;
    auto IsBlending() const;
    auto NewBlend(CBlend*, Fmatrix const&, bool);
    auto OnFrame();
    auto RootBoneCallback(CBoneInstance*);
    auto SetPosesBlending();
    animation_movement_controller(Fmatrix*, Fmatrix const&, IKinematics*, CBlend*);
    auto animation_root_position(Fmatrix&);
    auto deinitialize();
    auto stop();
    ~animation_movement_controller();
};
