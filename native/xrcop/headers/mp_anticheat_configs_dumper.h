// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace mp_anticheat {
class configs_dumper {
public:
    auto compress_configs();
    configs_dumper();
    auto dump_config(fastdelegate::FastDelegate<void (unsigned char const*, unsigned int, unsigned int)>);
    auto realloc_compress_buffer(unsigned int);
    auto shedule_Update(unsigned int);
    auto sign_configs();
    auto switch_thread();
    auto write_configs();
    auto yield_cb(long);
    ~configs_dumper();
};
} // namespace mp_anticheat
