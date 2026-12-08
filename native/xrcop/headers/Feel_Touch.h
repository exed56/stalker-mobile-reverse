// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace Feel {
class Touch {
public:
    Touch();
    auto feel_touch_contact(IGameObject*);
    auto feel_touch_deny(IGameObject*, unsigned int);
    auto feel_touch_relcase(IGameObject*);
    auto feel_touch_update(_vector3<float>&, float);
    ~Touch();
};
} // namespace Feel
