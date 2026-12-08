// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace luabind {
class scope {
public:
    auto operator,(luabind::scope);
    auto operator=(luabind::scope const&);
    auto register_(lua_State*, bool) const;
    scope();
    scope(luabind::scope const&);
    scope(std::__ndk1::unique_ptr<luabind::detail::registration, luabind::luabind_deleter<luabind::detail::registration> >);
    ~scope();
};
} // namespace luabind
