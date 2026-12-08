// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class TiXmlElement {
public:
    auto Accept(TiXmlVisitor*) const;
    auto Attribute(char const*) const;
    auto Attribute(char const*, double*) const;
    auto Attribute(char const*, int*) const;
    auto ClearThis();
    auto GetText() const;
    auto Parse(TiXmlDocument*, char const*, TiXmlParsingData*, TiXmlEncoding);
    auto QueryDoubleAttribute(char const*, double*) const;
    auto QueryIntAttribute(char const*, int*) const;
    auto ReadValue(char const*, TiXmlParsingData*, TiXmlEncoding);
    TiXmlElement(char const*);
    ~TiXmlElement();
};
