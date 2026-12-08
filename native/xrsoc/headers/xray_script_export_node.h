// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace script_export {
class node {
public:
    auto export_all(lua_State*);
    node(void (*)(lua_State*), std::__ndk1::pair<xray::script_export::node const* const*, unsigned long> (*)());
    auto sort();
    ~node();
};
} // namespace script_export
} // namespace xray
