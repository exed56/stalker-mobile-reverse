// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CDemoRecord {
public:
    CDemoRecord(char const*, float);
    auto FlyHold(int);
    auto FlyLook(float, float);
    auto FlyPress(int);
    auto IR_OnControllerAttitudeChange(_vector3<float>);
    auto IR_OnControllerHold(int, ControllerAxisState const&);
    auto IR_OnControllerPress(int, ControllerAxisState const&);
    auto IR_OnControllerRelease(int, ControllerAxisState const&);
    auto IR_OnKeyboardHold(int);
    auto IR_OnKeyboardPress(int);
    auto IR_OnKeyboardRelease(int);
    auto IR_OnMouseHold(int);
    auto IR_OnMouseMove(int, int);
    auto MakeCubeMapFace(_vector3<float>&, _vector3<float>&);
    auto MakeCubemap();
    auto MakeLevelMapProcess();
    auto MakeLevelMapScreenshot(bool);
    auto MakeScreenshot();
    auto MakeScreenshotFace();
    auto OnAxisMove(float, float, float, float, bool, bool);
    auto OnRender();
    auto ProcessCam(SCamEffectorInfo&);
    auto RecordKey();
    ~CDemoRecord();
};
