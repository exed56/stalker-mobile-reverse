// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameSpy_ATLAS {
public:
    CGameSpy_ATLAS();
    auto CreateReport(unsigned int, unsigned int, unsigned int, void**);
    auto CreateSession(GSLoginCertificate const*, GSLoginCertificatePrivate const*, void (*)(void*, GHTTPResult, SCResult, void*), unsigned int, void*);
    auto GetConnectionId();
    auto Init();
    auto ReportAddIntValue(void*, unsigned short, int);
    auto ReportAddStringValue(void*, unsigned short, char const*);
    auto ReportBeginGlobalData(void*);
    auto ReportBeginNewPlayer(void*);
    auto ReportBeginPlayerData(void*);
    auto ReportEnd(void*, int, SCGameStatus);
    auto ReportSetPlayerData(void*, unsigned int, unsigned char const*, unsigned int, SCGameResult, unsigned int, GSLoginCertificate const*);
    auto SetReportIntention(unsigned char const*, int, GSLoginCertificate const*, GSLoginCertificatePrivate const*, void (*)(void*, GHTTPResult, SCResult, void*), unsigned int, void*);
    auto SubmitReport(void*, int, GSLoginCertificate const*, GSLoginCertificatePrivate const*, void (*)(void*, GHTTPResult, SCResult, void*), unsigned int, void*);
    auto Think();
    auto TryToTranslate(GHTTPResult);
    auto TryToTranslate(SCResult);
    auto TryToTranslate(WSLoginValue);
    auto WSLoginProfile(shared_str const&, shared_str const&, shared_str const&, void (*)(GHTTPResult, WSLoginResponse*, void*), void*);
    ~CGameSpy_ATLAS();
};
