// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class TiXmlDocument {
public:
    auto Accept(TiXmlVisitor*) const;
    auto Parse(TiXmlDocument*, char const*, TiXmlParsingData*, TiXmlEncoding);
    auto SetError(int, char const*, TiXmlParsingData*, TiXmlEncoding);
    TiXmlDocument();
};
