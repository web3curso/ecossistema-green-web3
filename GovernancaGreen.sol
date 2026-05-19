// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract GovernancaGreen is Ownable {
    IERC20 public ecoToken;

    struct Proposta {
        string descricao;
        uint256 votosFavoraveis;
        uint256 votosContra;
        bool executada;
    }

    Proposta[] public propostas;
    
    // Mapeamento para evitar que votem duas vezes: PropostaID => Endereço => Já Votou?
    mapping(uint256 => mapping(address => bool)) public jaVotou;

    constructor(address _ecoToken, address initialOwner) Ownable(initialOwner) {
        ecoToken = IERC20(_ecoToken);
    }

    function criarProposta(string memory _descricao) public onlyOwner {
        propostas.push(Proposta(_descricao, 0, 0, false));
    }

    function votar(uint256 _propostaId, bool _apoiar) public {
        require(_propostaId < propostas.length, "Proposta inexistente");
        require(!jaVotou[_propostaId][msg.sender], "Voce ja votou nesta proposta");
        
        // Verifica o poder de voto (saldo de EcoCoin)
        uint256 poderDeVoto = ecoToken.balanceOf(msg.sender);
        require(poderDeVoto > 0, "Voce precisa de EcoCoins para votar");

        if (_apoiar) {
            propostas[_propostaId].votosFavoraveis += poderDeVoto;
        } else {
            propostas[_propostaId].votosContra += poderDeVoto;
        }

        jaVotou[_propostaId][msg.sender] = true;
    }

    // Função para ver o total de propostas
    function totalPropostas() public view returns (uint256) {
        return propostas.length;
    }
}