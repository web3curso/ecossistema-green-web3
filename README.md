# 🌱 Protocolo Ecossistema Green - Web3 MVP

Este repositório contém o MVP (Produto Mínimo Viável) de um protocolo descentralizado focado em sustentabilidade, créditos de carbono digitais e governança comunitária, desenvolvido como avaliação para a disciplina de Web 3.0.

**Estudante:** Ricardo  
**Orientador:** Prof. Bruno Portes  
**Rede de Implantação:** Ethereum Sepolia Testnet  

---

## 🏗️ Arquitetura do Protocolo e Escopo Técnico

O ecossistema foi totalmente arquitetado utilizando contratos inteligentes estruturados em linguagem Solidity (^0.8.20) integrando bibliotecas seguras da OpenZeppelin, com controle de acessos customizados (`Ownable`) e barreiras contra ataques de reentrância (`ReentrancyGuard`). 

O fluxo operacional do protocolo divide-se em quatro componentes principais integrados:

1. **Tokenômica Sustentável (ERC-20):** Emissão de créditos de carbono digitais através do token utilitário `EcoCoin (ECO)` para recompensar ações de impacto ecológico positivo.
2. **Certificação Ambiental (ERC-721):** Emissão de medalhas e selos imutáveis (`GreenNFT`) para comprovação e registro permanente de empresas parceiras de energia limpa.
3. **Mecanismo de Incentivo (Staking):** Contrato que permite o bloqueio de EcoCoins em troca de rendimentos ecológicos periódicos. Incorpora um **Oráculo Descentralizado da Chainlink** (Price Feed ETH/USD) para realizar checagens de mercado em tempo real e aplicar multiplicadores baseados na economia externa ou na posse de NFTs de prestígio.
4. **Governança Decentralizada (DAO):** Sistema de governança direta onde propostas de investimento ecológico são abertas pelo administrador e votadas de forma ponderada pelo saldo de EcoCoins detido pelos membros.

---

## 📍 Endereços Oficiais dos Contratos (Sepolia Testnet)

Todos os contratos foram compilados com sucesso e publicados em ambiente de testes. Abaixo encontram-se os endereços e os respectivos links de auditoria pública via Etherscan:

* **Token EcoCoin (ERC-20):** `0xB6318DBEDc39864bCEEA28b5d8BEc7d5d5ca3aa0`  
  [Visualizar no Etherscan](https://sepolia.etherscan.io/address/0xB6318DBEDc39864bCEEA28b5d8BEc7d5d5ca3aa0)

* **GreenNFT Certificate (ERC-721):** `0x0394429BD038670D98bBE4e0b60CC2641a435cB7`  
  [Visualizar no Etherscan](https://sepolia.etherscan.io/address/0x0394429BD038670D98bBE4e0b60CC2641a435cB7)

* **Contrato de Staking Recomendado:** `0xDA6db4b4d565471e987dfFCd3991d53deF5cBDE9`  
  [Visualizar no Etherscan](https://sepolia.etherscan.io/address/0xDA6db4b4d565471e987dfFCd3991d53deF5cBDE9)

* **GovernancaGreen (DAO Simplificada):** `0x19Cdb37CE49Bb7BA70c73aB1eb05cd09832f9d34`  
  [Visualizar no Etherscan](https://sepolia.etherscan.io/address/0x19Cdb37CE49Bb7BA70c73aB1eb05cd09832f9d34)

---

## 🛡️ Relatório de Auditoria de Segurança e Compilação

Para mitigar vulnerabilidades críticas do ecossistema, os artefatos técnicos passaram por baterias de checagem estática e testes de ambiente anexados à raiz deste repositório:

* **Hardhat Suite (`relatorio-hardhat.txt`):** Validação de integridade e compilação limpa de 25 arquivos de dependência lógica direcionados ao ambiente virtual EVM (Target: Cancun) sem quebras estruturais.
* **Slither Static Analysis (`relatorio-slither.txt`):** Mapeamento estático automatizado para auditoria de segurança de overflows, dependência de timestamps e consistência de ponteiros matemáticos como `mulDiv`.

---

## 🎬 Vídeo Demonstrativo
[Assista aqui à demonstração prática do protocolo](https://youtu.be/1NmbumDcsV0)

---

## 💻 Como Executar e Testar a Interface Web3 (Frontend)

A aplicação conta com um painel visual limpo e responsivo integrado nativamente com a biblioteca **Ethers.js (v6)** para comunicação assíncrona com carteiras de extensão do tipo browser (MetaMask).

### Pré-requisitos
1. Extensão do navegador **MetaMask** instalada.
2. Carteira conectada à rede de testes **Ethereum Sepolia**.
3. Frações mínimas de testnet ETH na carteira para pagamento de taxas de mineração (*gas*).

### Instruções de Execução
1. Realize o download ou clone este repositório em sua máquina local.
2. Localize o arquivo `index.html` na raiz do diretório.
3. Abra o arquivo diretamente em qualquer navegador web moderno de sua preferência (Chrome, Brave, Edge, Firefox).
4. Utilize o botão **"Conectar MetaMask"** para inicializar o provedor e carregar os módulos de emissão, stake e apuração de votos em tempo real.
