# Landscapes NFT Collection

A limited edition NFT collection featuring beautiful landscape artwork, built on Ethereum using Solidity and Foundry. This collection consists of only **2 unique NFTs**, making each piece extremely rare and valuable.

## 📖 Overview

The Landscapes NFT Collection is an ERC-721 compliant smart contract that allows users to mint unique landscape-themed digital artwork. Each NFT has its own metadata and rarity attributes stored on IPFS, ensuring permanent and decentralized storage.

### Key Features

- **Limited Supply**: Only 2 NFTs in total supply
- **ERC-721 Standard**: Fully compliant with the ERC-721 token standard
- **IPFS Storage**: Metadata and images stored on IPFS for decentralization
- **Rarity System**: Each NFT has unique rarity attributes
- **Gas Optimized**: Built with Solidity 0.8.24 for optimal gas efficiency
- **OpenZeppelin Integration**: Uses battle-tested OpenZeppelin contracts

## 📋 Collection Details

| Property             | Value          |
| -------------------- | -------------- |
| **Collection Name**  | Landscapes NFT |
| **Symbol**           | LANDNFT        |
| **Total Supply**     | 2              |
| **Standard**         | ERC-721        |
| **Solidity Version** | 0.8.24         |
| **License**          | MIT            |

## 🖼️ NFT Metadata

Each NFT in the collection has the following structure:

- **Landscapes #0**
  - Name: "Landscapes 0"
  - Rarity: 0
  - Image: Stored on IPFS
- **Landscapes #1**
  - Name: "Landscapes 1"
  - Rarity: 1
  - Image: Stored on IPFS

All metadata follows the OpenSea metadata standard and includes:

- Name
- Description
- Image (IPFS hash)
- Attributes (Rarity trait)

## 🛠️ Technology Stack

- **Foundry**: Development framework for Ethereum
- **Solidity**: Smart contract programming language
- **OpenZeppelin**: Secure smart contract library
- **IPFS**: Decentralized storage for metadata and images

## 📁 Project Structure

```
nft-collection/
├── src/
│   └── BANFTCollection.sol      # Main NFT contract
├── script/
│   └── DeployNFTCollection.sol  # Deployment script
├── test/                         # Test files
├── uris/
│   ├── 0.json                    # Metadata for NFT #0
│   └── 1.json                    # Metadata for NFT #1
├── lib/                          # Dependencies
├── foundry.toml                  # Foundry configuration
└── README.md                     # This file
```

## 🚀 Getting Started

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation) installed
- A wallet with private key for deployment
- RPC URL for your target network (Ethereum, Sepolia, etc.)

### Installation

1. Clone the repository:

```bash
git clone <repository-url>
cd nft-collection
```

2. Install dependencies:

```bash
forge install
```

3. Build the project:

```bash
forge build
```

## 🧪 Testing

Run the test suite to ensure everything works correctly:

```bash
forge test
```

For verbose output:

```bash
forge test -vvv
```

For gas reports:

```bash
forge test --gas-report
```

## 📝 Smart Contract

### BANFTCollection Contract

The main contract includes the following functions:

#### Public Functions

- **`mint()`**: Mint a new NFT from the collection

  - Requires: `currentTokenId < totalSupply`
  - Emits: `MintNFT(address userAddress_, uint256 tokenId_)`
  - Gas efficient: Uses `_safeMint` for secure minting

- **`tokenURI(uint256 tokenId)`**: Get the metadata URI for a specific token
  - Returns: Full IPFS URI with token ID and `.json` extension
  - Requires: Token must exist

#### State Variables

- `totalSupply`: Maximum number of NFTs (2)
- `currentTokenId`: Current token ID counter
- `baseUri`: Base URI for metadata (IPFS)

## 🚢 Deployment

### Environment Setup

Create a `.env` file in the root directory:

```bash
PRIVATE_KEY=your_private_key_here
RPC_URL=your_rpc_url_here
ETHERSCAN_API_KEY=your_etherscan_api_key_here
```

⚠️ **Security Warning**: Never commit your `.env` file or expose your private key!

### Deploy to Testnet (Sepolia)

```bash
forge script script/DeployNFTCollection.sol:DeployNFTCollection \
    --rpc-url $RPC_URL \
    --broadcast \
    --verify
```

### Deploy to Mainnet

```bash
forge script script/DeployNFTCollection.sol:DeployNFTCollection \
    --rpc-url $RPC_URL \
    --broadcast \
    --verify \
    --slow
```

## 🔧 Foundry Commands

### Build

Compile the smart contracts:

```bash
forge build
```

### Format

Format Solidity code:

```bash
forge fmt
```

### Gas Snapshots

Generate gas usage snapshots:

```bash
forge snapshot
```

### Clean

Remove build artifacts:

```bash
forge clean
```

## 💡 Usage Examples

### Interacting with Cast

After deployment, you can interact with the contract using Cast:

#### Check total supply:

```bash
cast call <CONTRACT_ADDRESS> "totalSupply()" --rpc-url $RPC_URL
```

#### Check current token ID:

```bash
cast call <CONTRACT_ADDRESS> "currentTokenId()" --rpc-url $RPC_URL
```

#### Mint an NFT:

```bash
cast send <CONTRACT_ADDRESS> "mint()" \
    --private-key $PRIVATE_KEY \
    --rpc-url $RPC_URL
```

#### Get token URI:

```bash
cast call <CONTRACT_ADDRESS> "tokenURI(uint256)" 0 --rpc-url $RPC_URL
```

#### Check owner of token:

```bash
cast call <CONTRACT_ADDRESS> "ownerOf(uint256)" 0 --rpc-url $RPC_URL
```

## 🔐 Security Considerations

- The contract uses OpenZeppelin's audited ERC721 implementation
- `_safeMint` is used to ensure safe transfers
- Supply is capped at 2 NFTs to maintain scarcity
- Metadata is stored on IPFS for permanence and decentralization
- No owner privileges or admin functions (fully decentralized)

## 📊 IPFS Metadata Structure

Metadata is stored on IPFS with the following structure:

```json
{
  "name": "Landscapes [TOKEN_ID]",
  "description": "Landscapes NFT collection - Joan",
  "image": "ipfs://[IPFS_HASH]",
  "attributes": [
    {
      "trait_type": "Rarity",
      "value": "[RARITY_VALUE]"
    }
  ]
}
```

**Base URI**: `ipfs://bafybeiavoi4gqvtj6ixu55mh25gewtfbzxz4fuv45reuwklscg3nfzbwia/`

## 📜 License

This project is licensed under the MIT License.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📚 Resources

- [Foundry Book](https://book.getfoundry.sh/)
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/)
- [ERC-721 Standard](https://eips.ethereum.org/EIPS/eip-721)
- [IPFS Documentation](https://docs.ipfs.tech/)

## 👤 Author

Joan Chamorro

## 🙏 Acknowledgments

- OpenZeppelin for secure smart contract libraries
- Foundry team for the excellent development framework
- IPFS for decentralized storage solution

---

**Note**: This is a limited edition collection with only 2 NFTs. Once both are minted, no more NFTs can be created from this contract.
