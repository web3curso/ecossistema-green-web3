// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC721/IERC721.sol"; // Importante para o NFT
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

interface AggregatorV3Interface {
    function latestRoundData()
        external
        view
        returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);
}

contract StakingGreen is Ownable, ReentrancyGuard {
    IERC20 public ecoToken;
    IERC721 public greenNFT; // Referência ao nosso NFT
    AggregatorV3Interface internal priceFeed;

    struct Stake {
        uint256 amount;
        uint256 timestamp;
    }

    mapping(address => Stake) public stakes;

    constructor(address _ecoToken, address _nftAddress, address _priceFeed, address initialOwner) 
        Ownable(initialOwner) 
    {
        ecoToken = IERC20(_ecoToken);
        greenNFT = IERC721(_nftAddress); // Inicializa o endereço do NFT
        priceFeed = AggregatorV3Interface(_priceFeed);
    }

    function getLatestPrice() public view returns (int256) {
        (, int256 price, , , ) = priceFeed.latestRoundData();
        return price;
    }

    function deposit(uint256 _amount) public nonReentrant {
        require(_amount > 0, "Quantidade deve ser maior que zero");
        ecoToken.transferFrom(msg.sender, address(this), _amount);
        stakes[msg.sender] = Stake(_amount, block.timestamp);
    }

    function withdraw() public nonReentrant {
        Stake storage userStake = stakes[msg.sender];
        require(userStake.amount > 0, "Sem stake ativo");
        
        int256 ethPrice = getLatestPrice();
        uint256 rewardPercentage = 10; // Base 10%

        // LÓGICA DE MULTIPLICADOR: 
        // Se o usuário possuir o NFT Protetor Ambiental OU o ETH estiver acima de $2500
        if (greenNFT.balanceOf(msg.sender) > 0 || ethPrice > 2500 * 10**8) {
            rewardPercentage = 15;
        }
        
        uint256 reward = (userStake.amount * rewardPercentage) / 100;
        uint256 total = userStake.amount + reward;

        delete stakes[msg.sender]; 
        ecoToken.transfer(msg.sender, total);
    }
}