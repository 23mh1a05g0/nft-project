// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract NftCollection is ERC721, Ownable {
    uint256 public constant MAX_SUPPLY = 100; // Cap the collection
    uint256 private _nextTokenId;
    string private _baseTokenURI;

    // Events (ERC721 defines Transfer, Approval, etc. automatically)
    // We can add custom events if needed, but standard ones cover requirements.

    constructor(
        string memory name, 
        string memory symbol, 
        string memory baseURI
    ) ERC721(name, symbol) Ownable(msg.sender) {
        _baseTokenURI = baseURI;
        _nextTokenId = 1; // Start IDs at 1
    }

    // Function to mint new tokens. Restricted to Owner.
    function safeMint(address to) public onlyOwner {
        uint256 tokenId = _nextTokenId;
        require(tokenId <= MAX_SUPPLY, "Max supply exceeded");
        
        _nextTokenId++;
        _safeMint(to, tokenId);
    }

    // View current total minted (simple counter for this implementation)
    function totalMinted() public view returns (uint256) {
        return _nextTokenId - 1;
    }

    // Base URI override
    function _baseURI() internal view override returns (string memory) {
        return _baseTokenURI;
    }
    
    // Ability to update Base URI if metadata moves (Optional but recommended)
    function setBaseURI(string memory baseURI) public onlyOwner {
        _baseTokenURI = baseURI;
    }
}