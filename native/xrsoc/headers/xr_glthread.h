// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class xr_glthread {
public:
    auto after_present();
    auto alloc_raw(unsigned long);
    auto commit_raw(xr_glthread::Cmd*);
    auto end_frame(int);
    auto finish();
    auto flush_queue();
    auto pause();
    auto resume();
    auto run_sync_impl(void (*)(void*), void*, char const*);
    auto start(void (*)(void*), void (*)(void*), void*, void (*)(char const*), bool);
    auto stop();
    auto take_pace(unsigned long&, unsigned long&);
    auto take_stats(unsigned long&, unsigned int&);
    auto take_sync_top(char*, unsigned long);
    auto thread_tid();
};
