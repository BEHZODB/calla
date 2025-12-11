class AntiCheat {
  bool validateProofText(String text) {
    if (text.trim().length < 3) return false;
    if (text.contains('http') && text.length < 10) return false;
    return true;
  }

  bool checkDuplicate(String newText, List<String> old) {
    return old.contains(newText);
  }
}