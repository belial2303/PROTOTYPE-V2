# PONTO DE COLETA — QR

Ferramenta local para importar códigos de rastreio, gerar um QR Code por código e exibir a fila em um celular enquanto outro celular faz a leitura.

Os dados ficam no navegador (IndexedDB e localStorage). O QR contém somente o texto original do código.

No Windows, dê dois cliques em `Abrir o app.cmd`: ele liga o servidor e abre o app no navegador. Deixe a janela que abre junto aberta enquanto usa; fechar essa janela desliga o app. O `index.html` sozinho não abre o app.

Pelo terminal:

```bash
npm install
npm run dev
```

Abra o endereço de rede mostrado pelo Vite no celular que vai exibir os QR Codes. O outro celular apenas lê a imagem.

```bash
npm test
npm run build
```

## Como usar

1. Cole os códigos, um por linha, ou abra uma planilha Excel ou CSV.
2. Escolha **Manual** (você toca em Próximo) ou **Automático** (troca sozinho no tempo escolhido).
3. Toque em **Começar bipagem**. A contagem mostra em qual código você está e quantos faltam.
4. No fim da fila toca um bip e aparece o total de códigos bipados.

**Pular sem contar** deixa o código como pendente. No fim, o app avisa quantos ficaram e permite mostrar só eles.

No teclado: seta direita, Espaço e Enter contam o código e passam para o próximo; seta esquerda volta. No automático, Espaço e Enter iniciam e pausam.
