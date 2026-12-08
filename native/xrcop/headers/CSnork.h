// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSnork {
public:
    CSnork();
    auto CheckSpecParams(unsigned int);
    auto HitEntityInJump(CEntity const*);
    auto Load(char const*);
    auto UpdateCL();
    auto check_start_conditions(ControlCom::EControlType);
    auto find_geometry(_vector3<float>&);
    auto jump(_vector3<float> const&, float);
    auto on_activate_control(ControlCom::EControlType);
    auto reinit();
    auto script_register(lua_State*);
    auto trace(_vector3<float> const&);
    auto trace_geometry(_vector3<float> const&, float&);
    ~CSnork();
};
