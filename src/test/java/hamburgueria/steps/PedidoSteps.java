package hamburgueria.steps;

import java.util.*;

import org.junit.jupiter.api.Assertions;

import hamburgueria.CardapioService;
import hamburgueria.PedidoService;
import io.cucumber.java.pt.*;

public class PedidoSteps {
    private CardapioService cardapio = new CardapioService();
    private PedidoService pedido;

    @Dado("Dado que o cardápio contenha os seguintes itens:")
    public void queOCardapioContenhaOsSeguintesItens(List<Map<String, String>> dados) {
        for(Map<String, String> item : dados)
            this.cardapio.cadastrarItem(item.get("item"), Double.parseDouble(item.get("preco")));
        
        this.pedido = new PedidoService(this.cardapio);
    }

    @Quando("o usuário fizer o pedido com os seguintes itens: {int} x-bacon, {int} x-salada e {int} batata frita")
    public void oUsuarioFizerOPedido(int qtdXBacon, int qtdXSalada, int qtdBatataFrita) {
        this.pedido.adicionarItem("x-bacon", qtdXBacon);
        this.pedido.adicionarItem("x-salada", qtdXSalada);
        this.pedido.adicionarItem("batata frita", qtdBatataFrita);
    }

    @Então("o sistema deve calcular o preço total dos produtos")
    public void oSistemaDeveCalcularOPrecoTotal() {
        double esperado = 106.0f;
        Assertions.assertEquals(this.pedido.calcularTotal(), esperado, "O valor calculado não está correto");
    }
}