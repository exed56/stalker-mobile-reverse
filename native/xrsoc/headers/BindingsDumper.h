// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class BindingsDumper {
public:
    BindingsDumper();
    auto Dump(lua_State*, IWriter*, BindingsDumper::Options const&);
    auto FormatMemberFunction(BindingsDumper::SignatureFormatterParams const&);
    auto FormatStaticFunction(BindingsDumper::SignatureFormatterParams const&);
    auto GetIdentSize() const;
    auto Print(char const*);
    auto Print(char const*, int);
    auto PrintClass();
    auto PrintFunction();
    auto PrintFunction(void (BindingsDumper::*)(BindingsDumper::SignatureFormatterParams const&), void const*);
    auto PrintIndented(char const*);
    auto PrintIntConstant(char const*, int);
    auto PrintMemberFunction(char const*);
    auto PrintNamespace(luabind::adl::object&);
    auto PrintStaticFunction();
    auto Printf(char const*, ...);
    auto PrintfIndented(char const*, ...);
};
