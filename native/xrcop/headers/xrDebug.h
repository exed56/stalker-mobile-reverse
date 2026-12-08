// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class xrDebug {
public:
    auto DebuggerIsPresent();
    auto DoExit(std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, std::__ndk1::allocator<char> > const&);
    auto ErrorToString(long);
    auto Fail(bool&, ErrorLocation const&, char const*, char const*, char const*, char const*);
    auto Fail(bool&, ErrorLocation const&, char const*, long, char const*, char const*);
    auto Fail(bool&, ErrorLocation const&, char const*, std::__ndk1::basic_string<char, std::__ndk1::char_traits<char>, std::__ndk1::allocator<char> > const&, char const*, char const*);
    auto Fatal(ErrorLocation const&, char const*, ...);
    auto Finalize();
    auto FormatLastError(char*, unsigned long const&);
    auto GatherInfo(char*, unsigned long, ErrorLocation const&, char const*, char const*, char const*, char const*);
    auto Initialize(char const*);
    auto LogStackTrace(char const*);
    auto OnFilesystemInitialized();
    auto OnThreadExit();
    auto OnThreadSpawn();
    auto PreErrorHandler(long);
    auto SetBugReportFile(char const*);
    auto SetupExceptionHandler();
    auto ShowMessage(char const*, char const*, bool);
    auto SoftThrow(ErrorLocation const&, char const*, char const*, char const*);
    auto UnhandledFilter(_EXCEPTION_POINTERS*);
};
