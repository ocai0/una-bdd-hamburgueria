# language: pt
@hamburgueria
Funcionalidade: Pedidos na hamburgueria Peppa Lanches
  Para realizar pedidos corretos
  Como cliente
  Eu quero saber se o item pode ser pedido, o valor total e o tempo estimado

  Contexto:
    Dado que o cardápio contenha os seguintes itens:
      | item         | preco |
      | x-bacon      | 25.00 |
      | x-salada     | 22.00 |
      | batata frita | 12.00 |

  @feliz
  Cenário: Pedido simples de item existente
    Quando o usuário fizer o pedido com os seguintes itens: 2 x-bacon, 2 x-salada e 1 batata frita
    Então o sistema deve calcular o preço total dos produtos

  @inexistente
  Cenário: Pedido de item inexistente
    Quando o usuário fizer o pedido de algum item que não exista no cardápio
    Então o sistema deve informar que o item não existe

  @quantidade
  Cenário: Pedido com quantidade inválida
    Quando o usuário fizer o pedido com a quantidade inválida
    Então o sistema deve informar que o item não pôde ser adicionado

  @desconto
  Cenário: Pedido com desconto de 10 por cento
    Quando o usuário fizer o pedido de dois X-burgers e aplicar o cupom de desconto DESC10
    Então o sistema deve calcular o valor com 10% de desconto
  
  @sla
  Cenário: Calcular tempo estimado de preparo
    Quando o usuário fizer o pedido de um X-burger e uma batata frita
    Então o sistema deve informar o tempo médio para o preparo do seu pedido