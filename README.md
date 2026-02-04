# 🔗 Smart Contract Repository - Decentralized Protocol

A collection of Solidity smart contracts for a decentralized blockchain application. This repository contains the core smart contract logic, deployment scripts, and testing infrastructure for interacting with Ethereum-compatible networks.

---

## 📖 Project Description

This repository contains the **smart contract layer** of a decentralized application (DApp). The contracts implement core blockchain functionality including token management, access control, and decentralized logic execution.

**Key Capabilities:**
- Decentralized state management
- Secure transaction handling
- Role-based access control
- Event emission for frontend integration
- Upgradeable contract patterns (if applicable)

**Note:** This is a **testnet-only** project built for **educational purposes** and **hackathon demonstrations**. Contracts are **not audited** and should not be used in production.

---

## 📜 Smart Contract Overview

### Contract List

| Contract Name | Purpose | Audited |
|--------------|---------|---------|
| `MainContract.sol` | Core business logic and state management | ❌ |
| `TokenContract.sol` | ERC-20/ERC-721/ERC-1155 token implementation | ❌ |
| `AccessControl.sol` | Role-based permissions and ownership | ❌ |
| `StorageContract.sol` | Data storage and retrieval | ❌ |
| `ProxyContract.sol` | Upgradeable proxy pattern (optional) | ❌ |

### Contract Descriptions

**MainContract.sol**
- Primary contract containing core application logic
- Manages state transitions and business rules
- Emits events for frontend synchronization
- Implements security modifiers and access control

**TokenContract.sol**
- Token standard implementation (ERC-20/721/1155)
- Minting, burning, and transfer functionality
- Metadata management
- Integration with main contract logic

**AccessControl.sol**
- Role-based access control (RBAC)
- Owner, admin, and user role management
- Permission verification for sensitive operations
- Modular and reusable across contracts

**StorageContract.sol**
- Persistent data storage
- Mapping-based data structures
- CRUD operations for on-chain data
- Gas-optimized storage patterns

**ProxyContract.sol** (if applicable)
- Upgradeable contract proxy
- Separation of logic and storage
- Transparent proxy pattern
- Admin-controlled upgrades

---

## 🛠️ Tech Stack

### Smart Contract Development
- **Solidity** `^0.8.20` - Smart contract programming language
- **Hardhat** `^2.19.0` - Ethereum development environment
- **Hardhat Ethers** - Contract interaction library
- **OpenZeppelin Contracts** `^5.0.0` - Secure contract libraries

### Testing & Deployment
- **Hardhat Network** - Local blockchain for testing
- **Chai** - Assertion library for tests
- **Hardhat Gas Reporter** - Gas usage analytics
- **Hardhat Contract Sizer** - Contract size verification
- **Solidity Coverage** - Code coverage reports

### Network & Verification
- **Etherscan API** - Contract verification
- **Infura / Alchemy** - RPC provider
- **Sepolia / Goerli** - Ethereum testnets

---

## 🏗️ Contract Architecture

### High-Level Architecture
```
┌─────────────────────────────────────────────┐
│           Smart Contract Layer              │
├─────────────────────────────────────────────┤
│                                             │
│  ┌──────────────┐      ┌─────────────────┐ │
│  │ MainContract │◄─────┤ AccessControl   │ │
│  └──────┬───────┘      └─────────────────┘ │
│         │                                   │
│         │ calls                             │
│         ▼                                   │
│  ┌──────────────┐      ┌─────────────────┐ │
│  │TokenContract │      │StorageContract  │ │
│  └──────────────┘      └─────────────────┘ │
│                                             │
└─────────────────────────────────────────────┘
                  │
                  │ Events & State Changes
                  ▼
┌─────────────────────────────────────────────┐
│         Blockchain Network (Testnet)        │
└─────────────────────────────────────────────┘
```

### Key Design Patterns

- **Separation of Concerns:** Logic, storage, and access control separated
- **Event-Driven:** Comprehensive event logging for off-chain monitoring
- **Modifier Guards:** Reentrancy protection and access control
- **Gas Optimization:** Efficient storage and computation patterns
- **Upgradeability:** Proxy pattern for contract upgrades (if applicable)

### Contract Interaction Flow

1. **User/Frontend** initiates transaction
2. **AccessControl** validates permissions
3. **MainContract** executes business logic
4. **StorageContract** persists state changes
5. **Events** emitted for frontend/indexer
6. **Transaction** confirmed on blockchain

---

## 📋 Prerequisites

### Required Software

- **Node.js** v16.x or higher - [Download](https://nodejs.org/)
- **npm** or **yarn** - Package manager
- **Git** - Version control

### Blockchain Requirements

- **MetaMask** or similar wallet with testnet configuration
- **Testnet ETH** for deployment and testing
  - Sepolia: [Sepolia Faucet](https://sepoliafaucet.com/)
  - Goerli: [Goerli Faucet](https://goerlifaucet.com/)
  - Mumbai: [Mumbai Faucet](https://mumbaifaucet.com/)

### API Keys (Optional but Recommended)

- **Infura** or **Alchemy** account - RPC provider
- **Etherscan** API key - Contract verification

---

## 📦 Installation & Setup

### Step 1: Clone the Repository
```bash
git clone https://github.com/yourusername/smart-contract-repo.git
cd smart-contract-repo
```

### Step 2: Install Dependencies
```bash
npm install
# or
yarn install
```

### Step 3: Configure Environment Variables
```bash
# Copy environment template
cp .env.example .env

# Edit .env with your credentials
nano .env  # or use your preferred editor
```

### Step 4: Verify Installation
```bash
npx hardhat --version
# Should output Hardhat version
```

---

## 🔐 Environment Variables

Create a `.env` file in the root directory:
```bash
# Network Configuration
SEPOLIA_RPC_URL=https://sepolia.infura.io/v3/YOUR_INFURA_KEY
GOERLI_RPC_URL=https://goerli.infura.io/v3/YOUR_INFURA_KEY
MUMBAI_RPC_URL=https://rpc-mumbai.maticvigil.com

# Wallet Configuration
PRIVATE_KEY=your_wallet_private_key_here_without_0x

# Etherscan Verification
ETHERSCAN_API_KEY=your_etherscan_api_key_here
POLYGONSCAN_API_KEY=your_polygonscan_api_key_here

# Gas Reporter (Optional)
COINMARKETCAP_API_KEY=your_coinmarketcap_api_key

# Deployment Configuration
DEPLOYER_ADDRESS=0xYourDeployerAddressHere
```

**Security Warning:**
- ⚠️ **NEVER** commit `.env` files to version control
- ⚠️ Use testnet private keys only
- ⚠️ Keep API keys confidential
- ⚠️ Add `.env` to `.gitignore`

---

## 🔨 Compile Contracts

Compile all Solidity contracts:
```bash
npx hardhat compile
```

**Output:**
- Compiled artifacts in `/artifacts` directory
- ABI files generated for frontend integration
- Build info in `/cache` directory

**Clean compilation:**
```bash
npx hardhat clean
npx hardhat compile
```

---

## 🌐 Run Local Blockchain (Hardhat Network)

Start a local Ethereum node for development:
```bash
npx hardhat node
```

**Features:**
- 20 pre-funded test accounts
- Instant mining or interval mining
- Forking mainnet/testnet capability
- Console logging and debugging

**Deploy to local network (separate terminal):**
```bash
npx hardhat run scripts/deploy.js --network localhost
```

---

## 🚀 Deploy Contracts to Testnet

### Deployment Commands

**Deploy to Sepolia:**
```bash
npx hardhat run scripts/deploy.js --network sepolia
```

**Deploy to Goerli:**
```bash
npx hardhat run scripts/deploy.js --network goerli
```

**Deploy to Mumbai (Polygon):**
```bash
npx hardhat run scripts/deploy.js --network mumbai
```

### Network Configuration

Ensure `hardhat.config.js` contains network settings:
```javascript
require("@nomicfoundation/hardhat-toolbox");
require("dotenv").config();

module.exports = {
  solidity: {
    version: "0.8.20",
    settings: {
      optimizer: {
        enabled: true,
        runs: 200
      }
    }
  },
  networks: {
    sepolia: {
      url: process.env.SEPOLIA_RPC_URL,
      accounts: [process.env.PRIVATE_KEY],
      chainId: 11155111
    },
    goerli: {
      url: process.env.GOERLI_RPC_URL,
      accounts: [process.env.PRIVATE_KEY],
      chainId: 5
    },
    mumbai: {
      url: process.env.MUMBAI_RPC_URL,
      accounts: [process.env.PRIVATE_KEY],
      chainId: 80001
    }
  },
  etherscan: {
    apiKey: {
      sepolia: process.env.ETHERSCAN_API_KEY,
      goerli: process.env.ETHERSCAN_API_KEY,
      polygonMumbai: process.env.POLYGONSCAN_API_KEY
    }
  }
};
```

### Post-Deployment

After successful deployment:
1. Note contract addresses from console output
2. Update `CONTRACT_ADDRESSES.md`
3. Save transaction hashes
4. Verify contracts on Etherscan (see below)

---

## ✅ Verify Contracts

Verify your deployed contracts on block explorers:

### Automatic Verification (Recommended)
```bash
npx hardhat verify --network sepolia DEPLOYED_CONTRACT_ADDRESS "Constructor Args"
```

### Example:
```bash
npx hardhat verify --network sepolia 0x1234567890123456789012345678901234567890 "Token Name" "TKN"
```

### Manual Verification

If automatic verification fails:

1. Go to [Etherscan](https://sepolia.etherscan.io/)
2. Search for your contract address
3. Click "Contract" → "Verify and Publish"
4. Select compiler version and optimization settings
5. Paste flattened contract source
6. Submit for verification

### Flatten Contracts
```bash
npx hardhat flatten contracts/MainContract.sol > flattened.sol
```

---

## 📍 Contract Addresses (Testnet)

### Sepolia Testnet

| Contract | Address | Verified |
|----------|---------|----------|
| MainContract | `0x1234...5678` | ✅ |
| TokenContract | `0xabcd...efgh` | ✅ |
| AccessControl | `0x9876...5432` | ✅ |
| StorageContract | `0xfedc...ba98` | ✅ |

**Deployment Date:** 2025-02-04  
**Deployer:** `0xYourDeployerAddress`  
**Network:** Sepolia (Chain ID: 11155111)

### Goerli Testnet

| Contract | Address | Verified |
|----------|---------|----------|
| MainContract | `0x0000...0000` | ⏳ |
| TokenContract | `0x0000...0000` | ⏳ |

**Note:** Replace with actual deployed addresses after deployment.

---

## 🔒 Security Considerations

### Implemented Security Measures

✅ **Reentrancy Protection**
- `ReentrancyGuard` from OpenZeppelin
- Checks-Effects-Interactions pattern
- State changes before external calls

✅ **Access Control**
- Role-based permissions (RBAC)
- Ownable pattern for admin functions
- Function modifiers for authorization

✅ **Integer Overflow/Underflow**
- Solidity 0.8.x built-in overflow checks
- SafeMath not required (but available)

✅ **Input Validation**
- `require` statements for parameter validation
- Address zero checks
- Range validations

✅ **Event Logging**
- Comprehensive event emissions
- Indexed parameters for filtering
- State change tracking

### Known Limitations

⚠️ **Not Audited:** Contracts have not undergone professional security audit  
⚠️ **Testnet Only:** Not designed for mainnet production use  
⚠️ **Educational Purpose:** May contain unoptimized patterns  
⚠️ **No Formal Verification:** Mathematical proofs not conducted

### Recommended Before Mainnet

- [ ] Professional security audit (CertiK, OpenZeppelin, etc.)
- [ ] Formal verification of critical functions
- [ ] Bug bounty program
- [ ] Extensive testnet testing (100+ transactions)
- [ ] Gas optimization review
- [ ] Emergency pause mechanisms
- [ ] Multi-signature admin controls
- [ ] Time-locked upgrades

---

## ⚡ Gas Optimization Notes

### Optimization Strategies Implemented

**Storage Optimization:**
- Use `uint256` instead of smaller uints when possible
- Pack variables into 32-byte slots
- Use `mapping` instead of arrays for lookups
- Minimize storage writes

**Computation Optimization:**
- Cache array lengths in loops
- Use `calldata` instead of `memory` for read-only parameters
- Short-circuit boolean operations
- Use `unchecked` for safe arithmetic (Solidity 0.8.x)

**Code Optimization:**
- Enable Solidity optimizer (200 runs)
- Remove dead code and unused variables
- Use custom errors instead of string reverts (0.8.4+)
- Batch operations when possible

### Gas Report

Run gas report during testing:
```bash
REPORT_GAS=true npx hardhat test
```

**Sample Output:**
```
·----------------------------------------|---------------------------|-------------|----------------------------·
|  Solc version: 0.8.20                  ·  Optimizer enabled: true  ·  Runs: 200  ·  Block limit: 30000000 gas │
·········································|···························|·············|·····························
|  Methods                                                                                                      │
·················|·······················|·············|·············|·············|··············|··············
|  Contract      ·  Method               ·  Min        ·  Max        ·  Avg        ·  # calls     ·  usd (avg)  │
·················|·······················|·············|·············|·············|··············|··············
|  MainContract  ·  executeFunction      ·      45123  ·      62189  ·      51234  ·          10  ·          -  │
·················|·······················|·············|·············|·············|··············|··············
```

---

## 🧪 Testing

### Run All Tests
```bash
npx hardhat test
```

### Run Specific Test File
```bash
npx hardhat test test/MainContract.test.js
```

### Run Tests with Gas Reporting
```bash
REPORT_GAS=true npx hardhat test
```

### Coverage Report
```bash
npx hardhat coverage
```

**Output:** Coverage report in `/coverage` directory

### Test Structure
```javascript
// test/MainContract.test.js
const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("MainContract", function () {
  let mainContract;
  let owner, addr1, addr2;

  beforeEach(async function () {
    [owner, addr1, addr2] = await ethers.getSigners();
    
    const MainContract = await ethers.getContractFactory("MainContract");
    mainContract = await MainContract.deploy();
    await mainContract.waitForDeployment();
  });

  describe("Deployment", function () {
    it("Should set the right owner", async function () {
      expect(await mainContract.owner()).to.equal(owner.address);
    });
  });

  describe("Functionality", function () {
    it("Should execute core function", async function () {
      await expect(mainContract.executeFunction())
        .to.emit(mainContract, "FunctionExecuted")
        .withArgs(owner.address);
    });
  });
});
```

### Testing Best Practices

- Test all public/external functions
- Cover edge cases and error conditions
- Test access control and permissions
- Verify event emissions
- Test state changes
- Check gas consumption
- Test upgrade mechanisms (if applicable)

---

## 📁 Folder Structure
```
smart-contract-repo/
├── contracts/                    # Solidity smart contracts
│   ├── MainContract.sol
│   ├── TokenContract.sol
│   ├── AccessControl.sol
│   ├── StorageContract.sol
│   ├── ProxyContract.sol
│   ├── interfaces/               # Contract interfaces
│   │   ├── IMainContract.sol
│   │   └── ITokenContract.sol
│   ├── libraries/                # Reusable libraries
│   │   └── Utils.sol
│   └── mocks/                    # Mock contracts for testing
│       └── MockToken.sol
├── scripts/                      # Deployment and utility scripts
│   ├── deploy.js                 # Main deployment script
│   ├── upgrade.js                # Upgrade script (if applicable)
│   ├── verify.js                 # Verification script
│   └── interact.js               # Contract interaction examples
├── test/                         # Test files
│   ├── MainContract.test.js
│   ├── TokenContract.test.js
│   ├── AccessControl.test.js
│   └── integration/              # Integration tests
│       └── fullFlow.test.js
├── artifacts/                    # Compiled contract artifacts (gitignored)
├── cache/                        # Hardhat cache (gitignored)
├── coverage/                     # Coverage reports (gitignored)
├── node_modules/                 # Dependencies (gitignored)
├── .env                          # Environment variables (gitignored)
├── .env.example                  # Environment template
├── .gitignore                    # Git ignore rules
├── hardhat.config.js             # Hardhat configuration
├── package.json                  # Project dependencies
├── CONTRACT_ADDRESSES.md         # Deployed contract addresses
└── README.md                     # This file
```

---

## ⚠️ Common Errors & Fixes

### Compilation Errors

**Error:** `Solidity version mismatch`
```bash
Solution:
1. Check pragma solidity version in contracts
2. Update hardhat.config.js to match
3. Run: npx hardhat clean
4. Run: npx hardhat compile
```

**Error:** `Stack too deep`
```bash
Solution:
1. Reduce number of local variables
2. Use structs to group related data
3. Break function into smaller functions
4. Enable optimizer with higher runs
```

### Deployment Errors

**Error:** `Insufficient funds for gas`
```bash
Solution:
1. Get testnet ETH from faucet
2. Check wallet balance: npx hardhat run scripts/checkBalance.js
3. Reduce gas limit in hardhat.config.js
4. Ensure correct network selected
```

**Error:** `Nonce too low`
```bash
Solution:
1. Reset MetaMask account (Settings → Advanced → Reset Account)
2. Wait for pending transactions to confirm
3. Manually set nonce in deployment script
```

**Error:** `Contract creation code storage out of gas`
```bash
Solution:
1. Enable optimizer in hardhat.config.js
2. Increase optimizer runs to 1000+
3. Split contract into smaller contracts
4. Remove unnecessary code/comments
```

### Network Errors

**Error:** `Network not found`
```bash
Solution:
1. Check network name matches hardhat.config.js
2. Verify RPC URL is correct in .env
3. Test RPC connection: curl -X POST [RPC_URL]
4. Try alternative RPC provider
```

**Error:** `Invalid API key`
```bash
Solution:
1. Verify ETHERSCAN_API_KEY in .env
2. Check key matches network (Etherscan vs Polygonscan)
3. Regenerate API key from provider
4. Ensure no extra spaces in .env file
```

### Testing Errors

**Error:** `Error: VM Exception while processing transaction: revert`
```bash
Solution:
1. Add descriptive revert messages
2. Check require/assert conditions
3. Use console.log for debugging
4. Run tests with --verbose flag
```

**Error:** `Timeout exceeded`
```bash
Solution:
1. Increase mocha timeout in hardhat.config.js:
   mocha: { timeout: 100000 }
2. Optimize test setup
3. Run fewer tests in parallel
```

---

## 🔮 Future Enhancements

### Planned Features

- [ ] **Multi-signature wallet integration** for admin operations
- [ ] **Upgradeable proxy pattern** implementation (UUPS/Transparent)
- [ ] **Gasless transactions** using meta-transactions (EIP-2771)
- [ ] **Layer 2 deployment** (Arbitrum, Optimism, zkSync)
- [ ] **Cross-chain bridge** integration
- [ ] **Oracle integration** (Chainlink) for external data
- [ ] **DAO governance** mechanisms
- [ ] **NFT functionality** expansion (ERC-721A, ERC-1155)
- [ ] **Batch operations** for gas efficiency
- [ ] **Emergency pause** mechanism

### Technical Improvements

- [ ] Comprehensive security audit
- [ ] Formal verification with tools like Certora
- [ ] Advanced testing scenarios (fuzzing, invariant testing)
- [ ] Gas optimization pass (target <5M gas deployment)
- [ ] Documentation generation with NatSpec
- [ ] Continuous integration/deployment pipeline
- [ ] Slither static analysis integration
- [ ] Mythril security scanning
- [ ] Contract size optimization

### Developer Experience

- [ ] Hardhat tasks for common operations
- [ ] Interactive deployment script with prompts
- [ ] Contract interaction CLI tool
- [ ] Automated ABI export for frontend
- [ ] Subgraph for event indexing
- [ ] Development documentation
- [ ] Video tutorials for deployment

---

## ⚖️ Disclaimer

**IMPORTANT - READ CAREFULLY**

### Testnet Only

- ✋ This project is deployed **EXCLUSIVELY on testnets**
- ✋ **DO NOT** deploy to mainnet without comprehensive audits
- ✋ Testnet ETH has **NO MONETARY VALUE**
- ✋ These contracts are **NOT PRODUCTION-READY**

### Security Notice

- ⚠️ Contracts are **NOT AUDITED** by professional security firms
- ⚠️ May contain **SECURITY VULNERABILITIES**
- ⚠️ Use at your **OWN RISK**
- ⚠️ Developers assume **NO LIABILITY** for losses or damages

### Educational Purpose

- 📚 Created for **LEARNING** and **DEMONSTRATION**
- 📚 Suitable for **HACKATHONS** and **PROTOTYPES**
- 📚 **NOT** financial, legal, or investment advice
- 📚 Always **DO YOUR OWN RESEARCH (DYOR)**

### Before Mainnet Deployment

If you plan to deploy to mainnet, you **MUST**:

1. ✅ Conduct professional security audit (minimum 2 firms)
2. ✅ Perform extensive testing (>1000 test transactions)
3. ✅ Implement emergency pause/upgrade mechanisms
4. ✅ Set up multi-signature controls for admin functions
5. ✅ Obtain legal review and compliance verification
6. ✅ Establish bug bounty program
7. ✅ Create incident response plan
8. ✅ Ensure adequate insurance coverage

### License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## 📚 Resources & Documentation

### Official Documentation

- [Solidity Documentation](https://docs.soliditylang.org/)
- [Hardhat Documentation](https://hardhat.org/docs)
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/)
- [Ethereum Development](https://ethereum.org/developers)

### Security Resources

- [Consensys Smart Contract Best Practices](https://consensys.github.io/smart-contract-best-practices/)
- [SWC Registry](https://swcregistry.io/) - Smart Contract Weakness Classification
- [Solidity Security Considerations](https://docs.soliditylang.org/en/latest/security-considerations.html)

### Tools & Utilities

- [Remix IDE](https://remix.ethereum.org/) - Browser-based Solidity IDE
- [Tenderly](https://tenderly.co/) - Smart contract monitoring
- [OpenZeppelin Wizard](https://wizard.openzeppelin.com/) - Contract generator

---

## 🤝 Contributing

Contributions are welcome! Please follow these guidelines:

### How to Contribute

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/AmazingFeature`)
3. **Commit** your changes (`git commit -m 'Add some AmazingFeature'`)
4. **Push** to the branch (`git push origin feature/AmazingFeature`)
5. **Open** a Pull Request

### Contribution Guidelines

- Write comprehensive tests for new features
- Follow existing code style and conventions
- Update documentation as needed
- Add NatSpec comments to new functions
- Run tests and linter before submitting
- Keep commits atomic and well-described

### Code Review Process

All contributions will be reviewed for:
- Security vulnerabilities
- Gas efficiency
- Code quality and readability
- Test coverage
- Documentation completeness

---

## 📧 Contact & Support

### Get in Touch

- **GitHub Issues:** [Report bugs or request features](https://github.com/yourusername/smart-contract-repo/issues)
- **Discussions:** [Join community discussions](https://github.com/yourusername/smart-contract-repo/discussions)
- **Email:** dev@example.com
- **Discord:** [Join our server](https://discord.gg/yourserver)
- **Twitter:** [@yourhandle](https://twitter.com/yourhandle)

### Support

For questions or issues:
1. Check existing GitHub issues
2. Review documentation and FAQs
3. Ask in community Discord
4. Create detailed GitHub issue if needed

---

## 🙏 Acknowledgments

Special thanks to:

- **OpenZeppelin** - Secure smart contract libraries
- **Hardhat Team** - Excellent development framework
- **Ethereum Foundation** - Blockchain innovation
- **Solidity Community** - Language development and support
- **Security Researchers** - Identifying and reporting vulnerabilities
- **Contributors** - Everyone who has contributed to this project

---

## 📊 Project Stats

![Solidity](https://img.shields.io/badge/Solidity-0.8.20-blue)
![Hardhat](https://img.shields.io/badge/Hardhat-2.19.0-yellow)
![License](https://img.shields.io/badge/License-MIT-green)
![Tests](https://img.shields.io/badge/Tests-Passing-brightgreen)
![Coverage](https://img.shields.io/badge/Coverage-85%25-orange)

---

**Built with 🔐 for the decentralized future**

*Last Updated: February 2026*
