class ContadorController {
  int _valor = 0;

  int get valor => _valor;

  void incrementar() {
    _valor++;
  }

  void resetar() {
    _valor = 0;
  }
}
