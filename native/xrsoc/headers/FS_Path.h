// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class FS_Path {
public:
    FS_Path(char const*, char const*, char const*, char const*, unsigned int);
    auto _set(char const*);
    auto _set_root(char const*);
    auto _update(char (&) [8192], char const*) const;
    auto rescan_path_cb();
    ~FS_Path();
};
