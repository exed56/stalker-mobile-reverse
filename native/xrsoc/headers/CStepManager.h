// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CStepManager {
public:
    CStepManager();
    auto _construct();
    auto get_blend_time();
    auto get_foot_position(ELegType);
    auto load_foot_bones(CInifile::Sect&);
    auto on_animation_start(MotionID, CBlend*);
    auto reload(char const*);
    auto reload_foot_bones();
    auto update(bool);
    ~CStepManager();
};
