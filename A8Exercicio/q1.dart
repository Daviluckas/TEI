//a
class Pessoa {
  String? cpf;
  String? cnpj;
  String? email;
  String? nomeUsuario;
  String? telefone;
  String senha;

  Pessoa({
    this.cpf,
    this.cnpj,
    this.email,
    this.nomeUsuario,
    this.telefone,
    required this.senha,
  }) : assert(
          cpf != null ||
          cnpj != null ||
          email != null ||
          nomeUsuario != null ||
          telefone != null
        );

  Pessoa.fisica({
    required this.cpf,
    this.email,
    this.nomeUsuario,
    this.telefone,
    required this.senha,
  });

  Pessoa.juridica({
    required this.cnpj,
    this.email,
    this.nomeUsuario,
    this.telefone,
    required this.senha,
  });
  
  //b
  bool autenticar(String id, String senha) {
    return this.senha == senha &&
        (cpf == id ||
         cnpj == id ||
         email == id ||
         nomeUsuario == id ||
         telefone == id);
  }
}