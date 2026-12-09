/// Начало файла — `%PDF`: это PDF (выписка банка), какое бы ни было имя.
bool looksLikePdf(List<int> bytes) =>
    bytes.length >= 4 &&
    bytes[0] == 0x25 &&
    bytes[1] == 0x50 &&
    bytes[2] == 0x44 &&
    bytes[3] == 0x46;
