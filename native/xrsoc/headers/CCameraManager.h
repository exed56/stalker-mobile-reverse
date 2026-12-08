// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCameraManager {
public:
    auto AddCamEffector(CEffectorCam*);
    auto AddPPEffector(CEffectorPP*);
    auto ApplyDevice();
    CCameraManager(bool);
    auto Dump();
    auto GetCamEffector(ECamEffectorType);
    auto GetPPEffector(EEffectorPPType);
    auto OnEffectorReleased(SBaseEffector*);
    auto ProcessCameraEffector(CEffectorCam*);
    auto RemoveCamEffector(ECamEffectorType);
    auto RemovePPEffector(EEffectorPPType);
    auto RequestCamEffectorId();
    auto RequestPPEffectorId();
    auto ResetPP();
    auto Update(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&, float, float, float, unsigned int);
    auto UpdateCamEffectors();
    auto UpdateDeffered();
    auto UpdateFromCamera(CCameraBase const*);
    auto UpdatePPEffectors();
    ~CCameraManager();
};
