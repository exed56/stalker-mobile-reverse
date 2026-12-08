// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ft {
public:
    auto alog(char const*, ...);
    auto dump_all_threads();
    auto dump_backtrace(char const*);
    auto emit_to_file(char const*);
    auto frame_time(float);
    auto frame_tracer();
    auto install();
    auto level_changed(IGame_Level*);
    auto log_proc(char const*, int);
    auto mainloop_mark(int, char const*);
    auto note(char const*);
    auto note_traced(int, int, bool);
    auto on_probe(int, siginfo*, void*);
    auto perf_tick(bool);
    auto progress();
    auto quitting();
    auto read_proc(char const*, char*, unsigned long);
    auto read_proc_all(char const*, char*, unsigned long);
    auto reset_mark(char const*);
    auto syscall_name(long);
    auto thread_state(int, char*, unsigned long);
    auto vlog(char const*, ...);
    auto watchdog_main(void*);
    auto write_status(char const*);
};
