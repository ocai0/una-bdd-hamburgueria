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
  ...

  @quantidade
  Cenário: Pedido com quantidade inválida
  ...

  @desconto
  Cenário: Pedido com desconto de 10 por cento
  ...
  
  @sla
  Cenário: Calcular tempo estimado de preparo
  ...