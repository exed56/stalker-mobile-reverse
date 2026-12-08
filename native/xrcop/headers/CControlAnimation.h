// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CControlAnimation {
public:
    auto add_anim_event(MotionID, float, unsigned int);
    auto check_callbacks();
    auto check_events(SAnimationPart&);
    auto freeze();
    auto motion_time(MotionID, IRenderVisual*);
    auto play();
    auto play_part(SAnimationPart&, void (*)(CBlend*));
    auto reinit();
    auto reset_data();
    auto restart();
    auto restart(SAnimationPart&, void (*)(CBlend*));
    auto unfreeze();
    auto update_frame();
};
