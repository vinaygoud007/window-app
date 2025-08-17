#pragma once
#include <string>
#include "BillBoxDialog.h"

// Returns true if upload succeeded; responseOut will have the server's response.
bool UploadPdfToBillBox(const std::wstring& pdfPath, const CustomerInfo& info, const std::wstring& filename, std::wstring& responseOut, std::wstring& errorOut);
