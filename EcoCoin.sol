// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract EcoCoin is ERC20, Ownable {
    
    // Construtor: Nome "EcoCoin" e Símbolo "ECO"
    constructor(address initialOwner) 
        ERC20("EcoCoin", "ECO") 
        Ownable(initialOwner) 
    {
        // Geramos 1.000.000 de tokens iniciais para o projeto GreenEnergy
        _mint(msg.sender, 1000000 * 10**decimals());
    }

    // Função para emitir créditos de carbono (tokens) para ações sustentáveis
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}