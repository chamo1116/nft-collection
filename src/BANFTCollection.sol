// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract BANFTCollection is ERC721 {
    using Strings for uint256;

    uint256 public totalSupply;
    uint256 public currentTokenId;
    string public baseUri;

    // Events
    event MintNFT(address userAddress_, uint256 tokenId_);

    constructor(string memory name_, string memory symbol_, uint256 totalSupply_, string memory baseUri_)
        ERC721(name_, symbol_)
    {
        totalSupply = totalSupply_;
        baseUri = baseUri_;
    }

    function mint() external {
        require(currentTokenId < totalSupply, "Sold out");
        _safeMint(msg.sender, currentTokenId);
        uint256 id = currentTokenId;
        currentTokenId++;

        emit MintNFT(msg.sender, id);
    }

    function _baseURI() internal view virtual override returns (string memory) {
        return baseUri;
    }

    function tokenURI(uint256 tokenId) public view virtual override returns (string memory) {
        _requireOwned(tokenId);

        string memory baseURI = _baseURI();
        return bytes(baseURI).length > 0 ? string.concat(baseURI, tokenId.toString(), ".json") : "";
    }
}
