// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHCapture {
public:
    CPHCapture(CPHCharacter*, IPhysicsShellHolder*, NearestToPointCallback*);
    CPHCapture(CPHCharacter*, IPhysicsShellHolder*, unsigned short);
    auto CapturedUpdate();
    auto CreateBody();
    auto Deactivate();
    auto Init();
    auto Invalid();
    auto NetRelcase(CPhysicsShell*);
    auto PhDataUpdate(float);
    auto PhTune(float);
    auto PullingUpdate();
    auto Release();
    auto ReleaseInCallBack();
    auto ReleasedUpdate();
    auto RemoveConnection(IPhysicsShellHolder*);
    auto object_contactCallbackFun(bool&, bool, dContact&, SGameMtl*, SGameMtl*);
    ~CPHCapture();
};
