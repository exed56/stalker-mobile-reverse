// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSpectator {
public:
    CSpectator();
    auto CinemaLook(CActor*, CSpectator::EActorCameras);
    auto FirstEye_ToPlayer(IGameObject*);
    auto GetSpectatorString(char (&) [1024]);
    auto IR_OnKeyboardHold(int);
    auto IR_OnKeyboardPress(int);
    auto IR_OnKeyboardRelease(int);
    auto IR_OnMouseMove(int, int);
    auto On_LostEntity();
    auto On_SetEntity();
    auto SelectNextPlayerToLook(bool);
    auto UpdateCL();
    auto cam_Set(CSpectator::EActorCameras);
    auto cam_Update(CActor*);
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    auto shedule_Update(unsigned int);
    ~CSpectator();
};
