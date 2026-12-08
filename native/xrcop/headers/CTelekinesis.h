// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CTelekinesis {
public:
    CTelekinesis();
    auto PhDataUpdate(float);
    auto PhTune(float);
    auto activate(CPhysicsShellHolder*, float, float, unsigned int, bool);
    auto clear();
    auto clear_deactivate();
    auto clear_notrelevant();
    auto deactivate();
    auto deactivate(CPhysicsShellHolder*);
    auto fire(CPhysicsShellHolder*, _vector3<float> const&, float);
    auto fire_all(_vector3<float> const&);
    auto fire_t(CPhysicsShellHolder*, _vector3<float> const&, float);
    auto get_objects_count();
    auto is_active_object(CPhysicsShellHolder*);
    auto remove_links(IGameObject*);
    auto remove_object(CPhysicsShellHolder*);
    auto remove_object(std::__ndk1::__wrap_iter<CTelekineticObject**>);
    auto schedule_update();
    ~CTelekinesis();
};
