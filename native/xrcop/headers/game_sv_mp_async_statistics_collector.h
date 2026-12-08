// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace game_sv_mp {
class async_statistics_collector {
public:
    auto all_ready() const;
    auto operator()(IClient*);
    auto set_responded(ClientID);
};
} // namespace game_sv_mp
