// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIOptionsItem {
public:
    auto AssignProps(shared_str const&, shared_str const&);
    CUIOptionsItem();
    auto GetOptBoolValue() const;
    auto GetOptFloatValue(float&, float&, float&) const;
    auto GetOptIntegerValue(int&, int&, int&) const;
    auto GetOptStringValue() const;
    auto GetOptToken() const;
    auto GetOptTokenValue() const;
    auto OnChangedOptValue();
    auto OnMessage(char const*);
    auto SaveOptBoolValue(bool) const;
    auto SaveOptFloatValue(float) const;
    auto SaveOptIntegerValue(int) const;
    auto SaveOptStringValue(char const*) const;
    auto SaveOptValue();
    auto SendMessage2Group(char const*, char const*);
    auto UndoOptValue();
    ~CUIOptionsItem();
};
