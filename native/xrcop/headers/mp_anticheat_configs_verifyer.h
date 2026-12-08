// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace mp_anticheat {
class configs_verifyer {
public:
    configs_verifyer();
    auto get_diff(CInifile&, CInifile&, char (&) [256]);
    auto get_section_diff(CInifile::Sect*, CInifile&, char (&) [256]);
    auto verify(unsigned char*, unsigned int, char (&) [256]);
    auto verify_dsign(unsigned char*, unsigned int, std::__ndk1::array<unsigned char, 20ul>&);
    ~configs_verifyer();
};
} // namespace mp_anticheat
