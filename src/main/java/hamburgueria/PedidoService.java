package hamburgueria;

import java.util.*;

public class PedidoService {
    private final CardapioService cardapio;
    Map<String, Integer> itens = new HashMap<>();

    public void adicionarItem(String item, int qtd) {
        if (!cardapio.existe(item)) throw new IllegalArgumentException("Item indisponível no cardápio");
        this.itens.put(item, qtd);
    }

    public PedidoService(CardapioService cardapio) {
        this.cardapio = cardapio;
    }

    public double calcularTotal() {
        if(this.itens.size() == 0) return 0;
        double valor = 0;
        for(Map.Entry<String, Integer> item : this.itens.entrySet()) {
            String produto = item.getKey();
            int quantidade = item.getValue();
            valor += this.cardapio.precoDe(produto) * quantidade;
        }
        return valor;
    }

    public int calcularTempoEstimado() {
        return 8 + 2 * this.itens.size();
    }
}
