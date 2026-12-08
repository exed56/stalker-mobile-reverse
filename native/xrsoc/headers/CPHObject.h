// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHObject {
public:
    CPHObject();
    auto Collide();
    auto CollideDynamics();
    auto DoCollideObj();
    auto EnableObject(CPHObject*);
    auto Freeze();
    auto FreezeContent();
    auto UnFreeze();
    auto UnFreezeContent();
    auto activate();
    auto check_recently_deactivated();
    auto collision_disable();
    auto collision_enable();
    auto deactivate();
    auto put_in_recently_deactivated();
    auto reinit_single();
    auto remove_from_recently_deactivated();
    auto spatial_move();
    auto spatial_register();
    auto step(float);
    auto step_prediction(float);
    auto step_single(float);
};
