// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract GreenNFT is ERC721, Ownable {
    uint256 private _nextTokenId;

    constructor(address initialOwner) 
        ERC721("GreenCertificate", "GCRT") 
        Ownable(initialOwner) 
    {}

    // Função para emitir o selo ambiental para quem realizou a ação
    function safeMint(address to) public onlyOwner {
        uint256 tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
    }
}