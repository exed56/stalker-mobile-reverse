// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace smart_cover {
class detail {
public:
    auto parse_bool(luabind::adl::object const&, char const*);
    auto parse_float(float&, luabind::adl::object const&, char const*, float const&, float const&);
    auto parse_float(luabind::adl::object const&, char const*, float const&, float const&);
    auto parse_fvector(luabind::adl::object const&, char const*);
    auto parse_fvector(luabind::adl::object const&, char const*, _vector3<float>&);
    auto parse_int(luabind::adl::object const&, char const*);
    auto parse_string(luabind::adl::object const&, char const*);
    auto parse_table(luabind::adl::object const&, char const*, luabind::adl::object&);
};
} // namespace smart_cover
