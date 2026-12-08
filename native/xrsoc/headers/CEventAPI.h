// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEventAPI {
public:
    auto Create(char const*);
    auto Defer(CEvent*, unsigned long, unsigned long);
    auto Defer(char const*, unsigned long, unsigned long);
    auto Destroy(CEvent*&);
    auto Dump();
    auto Handler_Attach(char const*, IEventReceiver*);
    auto Handler_Detach(CEvent*&, IEventReceiver*);
    auto OnFrame();
    auto Peek(char const*);
    auto Signal(CEvent*, unsigned long, unsigned long);
    auto Signal(char const*, unsigned long, unsigned long);
    auto _destroy();
};
