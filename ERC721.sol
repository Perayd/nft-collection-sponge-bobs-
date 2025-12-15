// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract SpongeBob1000QT is ERC721, Ownable {

    uint256 public constant MAX_SUPPLY = 1000;
    uint256 public totalMinted;

    enum Rarity { Common, Rare, Legendary }

    mapping(uint256 => Rarity) public tokenRarity;

    uint256 public commonMinted;
    uint256 public rareMinted;
    uint256 public legendaryMinted;

    uint256 public constant COMMON_MAX = 700;
    uint256 public constant RARE_MAX = 250;
    uint256 public constant LEGENDARY_MAX = 50;

    string private baseTokenURI;

    constructor(string memory _baseURI) ERC721("Sponge Bob 1000 qt", "SBQT") {
        baseTokenURI = _baseURI;
    }

    function mint(address to, Rarity rarity) external onlyOwner {
        require(totalMinted < MAX_SUPPLY, "Max supply reached");

        if (rarity == Rarity.Common) {
            require(commonMinted < COMMON_MAX, "Common sold out");
            commonMinted++;
        } else if (rarity == Rarity.Rare) {
            require(rareMinted < RARE_MAX, "Rare sold out");
            rareMinted++;
        } else {
            require(legendaryMinted < LEGENDARY_MAX, "Legendary sold out");
            legendaryMinted++;
        }

        totalMinted++;
        uint256 tokenId = totalMinted;

        tokenRarity[tokenId] = rarity;
        _safeMint(to, tokenId);
    }

    function _baseURI() internal view override returns (string memory) {
        return baseTokenURI;
    }

    function setBaseURI(string memory newBaseURI) external onlyOwner {
        baseTokenURI = newBaseURI;
    }
}
