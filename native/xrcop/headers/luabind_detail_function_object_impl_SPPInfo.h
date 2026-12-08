// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace luabind {
namespace detail {
class function_object_impl<SPPInfo {
public:
    auto SColor& (SPPInfo::SColor::*)(float, float, float), luabind::meta::type_list<SPPInfo::SColor&, SPPInfo::SColor&, float, float, float>, luabind::meta::type_list<> >::entry_point(lua_State*);
    auto SDuality& (SPPInfo::SDuality::*)(float, float), luabind::meta::type_list<SPPInfo::SDuality&, SPPInfo::SDuality&, float, float>, luabind::meta::type_list<> >::entry_point(lua_State*);
    auto SNoise& (SPPInfo::SNoise::*)(float, float, float), luabind::meta::type_list<SPPInfo::SNoise&, SPPInfo::SNoise&, float, float, float>, luabind::meta::type_list<> >::entry_point(lua_State*);
};
} // namespace detail
} // namespace luabind
