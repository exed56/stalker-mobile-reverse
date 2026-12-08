// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CDamageManager {
public:
    CDamageManager();
    auto HitScale(int, float&, float&, bool);
    auto _construct();
    auto init_bones(char const*, CInifile const*);
    auto load_section(char const*, CInifile const*);
    auto reload(char const*, CInifile const*);
    auto reload(char const*, char const*, CInifile const*);
    ~CDamageManager();
};
