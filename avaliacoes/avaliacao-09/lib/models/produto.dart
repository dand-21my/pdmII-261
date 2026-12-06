class Produto {
  final int id;
  final String titulo;
  final String descricao;
  final double preco;
  final String imagem;

  Produto({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.preco,
    required this.imagem,
  });

  factory Produto.fromJson(Map<String, dynamic> json) => Produto(
        id: json['id'],
        titulo: json['title'],
        descricao: json['description'],
        preco: (json['price'] as num).toDouble(),
        imagem: json['image'],
      );
}
