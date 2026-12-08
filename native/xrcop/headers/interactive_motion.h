// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class interactive_motion {
public:
    auto anim_callback(CBlend*);
    auto destroy();
    auto init();
    interactive_motion();
    auto play();
    auto setup(MotionID const&, CPhysicsShell*, float);
    auto setup(char const*, CPhysicsShell*, float);
    auto shell_setup();
    auto state_end();
    auto state_start();
    auto switch_to_free();
    auto update();
    ~interactive_motion();
};
