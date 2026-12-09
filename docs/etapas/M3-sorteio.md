# M3 — números que mudam a cada minuto

Leia docs/SPEC.md antes de começar.

1. source/Sorteio.mc: a cada troca de minuto, sorteie modelo (A, B ou C) e
   cor (as 7 de design/dados/paleta.json) para cada um dos 4 números da
   hora. Números vizinhos não repetem a cor. O resultado fica guardado até
   o próximo minuto, para a tela não mudar entre redesenhos.
2. Dois pontos sempre em rosa.
3. Números pequenos sempre no modelo A: data em verde-menta, passos em
   azul-bebê e batimento em vermelho.
4. Mantenha em memória só os glifos em uso.
5. Testes (:test): em 1.000 sorteios, vizinhos nunca têm a mesma cor e o
   modelo é sempre A, B ou C.

Aceite: no simulador, ao avançar o minuto a hora muda de modelo e de cor;
dentro do mesmo minuto ela fica estável.
