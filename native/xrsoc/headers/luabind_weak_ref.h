// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace luabind {
class weak_ref {
public:
    auto get(lua_State*) const;
    auto id() const;
    auto operator=(luabind::weak_ref const&);
    auto state() const;
    auto swap(luabind::weak_ref&);
    weak_ref();
    weak_ref(lua_State*, lua_State*, int);
    weak_ref(luabind::weak_ref const&);
    ~weak_ref();
};
} // namespace luabind
