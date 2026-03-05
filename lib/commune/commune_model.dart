enum CommuneId {
  douala2e,
  douala5e,
}

class CommuneInfo {
  final CommuneId id;
  final String key;
  final String displayName;

  const CommuneInfo({
    required this.id,
    required this.key,
    required this.displayName,
  });
}

const List<CommuneInfo> kAvailableCommunes = [
  CommuneInfo(
    id: CommuneId.douala2e,
    key: 'douala_2e',
    displayName: 'Douala 2e',
  ),
  CommuneInfo(
    id: CommuneId.douala5e,
    key: 'douala_5e',
    displayName: 'Douala 5e',
  ),
];

CommuneInfo getCommuneInfo(CommuneId id) {
  return kAvailableCommunes.firstWhere((commune) => commune.id == id);
}

CommuneId? communeIdFromKey(String? key) {
  if (key == null) {
    return null;
  }

  for (final commune in kAvailableCommunes) {
    if (commune.key == key) {
      return commune.id;
    }
  }

  return null;
}
