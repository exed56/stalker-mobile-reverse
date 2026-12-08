// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace Feel {
class Vision {
public:
    Vision(IGameObject const*);
    auto feel_vision_clear();
    auto feel_vision_query(Fmatrix&, _vector3<float>&);
    auto feel_vision_relcase(IGameObject*);
    auto feel_vision_update(IGameObject*, _vector3<float>&, float, float);
    auto o_delete(IGameObject*);
    auto o_new(IGameObject*);
    auto o_trace(_vector3<float>&, float, float);
    ~Vision();
};
} // namespace Feel
