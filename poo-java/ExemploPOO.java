/**
 * Exercício de Estudo: Fundamentos de POO e Pilha (LIFO) em Java
 * Disciplina: Programação Orientada a Objetos e Estrutura de Dados (ADS - UNINASSAU)
 * Autor: Elucenildo Lucas
 *
 * Conceitos praticados:
 * - Classe, atributos privados (encapsulamento), construtor e getters
 * - Estrutura de dados linear Pilha (LIFO - Last In, First Out): push, pop, peek, isEmpty
 */
public class ExemploPOO {

    // Classe representando um chamado técnico (Encapsulamento + Construtor)
    static class Chamado {
        private int id;
        private String equipamento;
        private String problema;

        public Chamado(int id, String equipamento, String problema) {
            this.id = id;
            this.equipamento = equipamento;
            this.problema = problema;
        }

        public int getId() {
            return id;
        }

        public String getResumo() {
            return "#" + id + " [" + equipamento + "] - " + problema;
        }
    }

    // Pilha simples de chamados (LIFO: o último que entra é o primeiro que sai)
    static class PilhaChamados {
        private Chamado[] itens;
        private int topo;

        public PilhaChamados(int capacidade) {
            this.itens = new Chamado[capacidade];
            this.topo = -1;
        }

        public boolean isEmpty() {
            return topo == -1;
        }

        public boolean isFull() {
            return topo == itens.length - 1;
        }

        public void push(Chamado chamado) {
            if (isFull()) {
                System.out.println("Pilha cheia! Não foi possível adicionar: " + chamado.getResumo());
                return;
            }
            itens[++topo] = chamado;
        }

        public Chamado peek() {
            if (isEmpty()) {
                return null;
            }
            return itens[topo];
        }

        public Chamado pop() {
            if (isEmpty()) {
                return null;
            }
            return itens[topo--];
        }
    }

    public static void main(String[] args) {
        PilhaChamados pilha = new PilhaChamados(3);

        pilha.push(new Chamado(1, "Notebook", "Troca de pasta térmica e limpeza"));
        pilha.push(new Chamado(2, "DVR Intelbras", "Configuração de acesso remoto"));
        pilha.push(new Chamado(3, "Servidor", "Verificação de rotina de backup"));

        System.out.println("Topo da pilha (peek): " + pilha.peek().getResumo());
        System.out.println("\nDesempilhando em ordem LIFO:");

        while (!pilha.isEmpty()) {
            Chamado atual = pilha.pop();
            System.out.println("Atendido -> " + atual.getResumo());
        }
    }
}
