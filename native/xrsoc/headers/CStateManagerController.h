// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CStateManagerController {
public:
    CStateManagerController(CController*);
    auto check_control_start_conditions(ControlCom::EControlType);
    auto execute();
    auto reinit();
    ~CStateManagerController();
};
