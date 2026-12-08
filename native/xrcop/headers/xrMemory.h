// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class xrMemory {
public:
    auto _destroy();
    auto _initialize();
    auto mem_alloc(unsigned long);
    auto mem_alloc(unsigned long, std::nothrow_t const&);
    auto mem_alloc(unsigned long, unsigned long);
    auto mem_alloc(unsigned long, unsigned long, std::nothrow_t const&);
    auto mem_compact();
    auto mem_free(void*);
    auto mem_free(void*, unsigned long);
    auto mem_realloc(void*, unsigned long);
    auto mem_realloc(void*, unsigned long, unsigned long);
    auto mem_usage();
    auto small_alloc(unsigned long);
    auto small_free(void*);
};
