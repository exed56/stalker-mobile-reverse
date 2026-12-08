// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPseudoGigant {
public:
    CPseudoGigant();
    auto HitEntityInJump(CEntity const*);
    auto Load(char const*);
    auto TranslateActionToPathParams();
    auto check_start_conditions(ControlCom::EControlType);
    auto event_on_step();
    auto on_activate_control(ControlCom::EControlType);
    auto on_threaten_execute();
    auto reinit();
    auto script_register(lua_State*);
    ~CPseudoGigant();
};
