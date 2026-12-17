# Blockchain Dev — Powered by AI Course

This repository contains the code I wrote while following the blockchain and smart contract development course by **Patrick Collins** from **[Cyfrin Updraft](https://updraft.cyfrin.io)**.

Everything here is material I learned in the course. I wrote the exercises myself while following along with the lessons.

- 🎥 **Course, Sections 0 to 6 (YouTube):** https://www.youtube.com/watch?v=umepbfKp5rI
- 🎥 **Course, Sections 7 to 11 (YouTube):** https://www.youtube.com/watch?v=sas02qSFZ74
- 📦 **Official course repository:** https://github.com/Cyfrin/foundry-full-course-cu
- 🎓 **Cyfrin Updraft:** https://updraft.cyfrin.io

The folder names match the sections in the [official repository](https://github.com/Cyfrin/foundry-full-course-cu).

---

## Structure

### `Solidity 101 - Section 1 and 2/` (Remix)
- **`SimpleStorage.sol`**: first contract, covering types, functions, structs, arrays and mappings.
- **`StorageFactory.sol`**: deploying contracts from another contract and interacting with them.
- **`AddFiveStorage.sol`**: inheritance and `override`.

### `Solidity 101 - Section 3/` (Remix)
- **`FundMe.sol`**: a crowdfunding contract with a minimum USD amount, `onlyOwner`, `withdraw` and custom errors (for gas efficiency).
- **`PriceConverter.sol`**: a library that reads the ETH/USD price from a Chainlink Price Feed on Sepolia.
- **`SafeMathTester.sol`**: overflow/underflow before and after Solidity 0.8 (`unchecked`).
- **`FallbackExample.sol`**: the difference between `receive` and `fallback`.

### `Foundry Fundamentals - Section 1, 2 and 3/` (Foundry)
- A Foundry project with `SimpleStorage` (`src/`) and a deploy script (`script/DeploySimpleStorage.s.sol`).
- Local deployment with **Anvil** and interaction through `cast send` / `cast call`.
- Key management with an **encrypted keystore** (`cast wallet import`) instead of plain-text private keys.
- Deployment to **Sepolia** and contract verification on Etherscan:
  [`0x594b5b54570ee06836cf6f0b35ee400a1e642971`](https://sepolia.etherscan.io/address/0x594b5b54570ee06836cf6f0b35ee400a1e642971)

### `skills/solidity-gas-optimization/`
Notes and references on gas optimization techniques in Solidity.

---

## Running the Foundry project

```bash
# clone with submodules (forge-std)
git clone --recurse-submodules <this-repo-url>
cd "Foundry Fundamentals - Section 1, 2 and 3"

forge build

# terminal 1
anvil

# terminal 2
cp .env.example .env   # fill in RPC_URL, etc.
source .env
forge script script/DeploySimpleStorage.s.sol --rpc-url $RPC_URL --account <account> --sender <address> --broadcast
```

---

## Credits

All credit for the content and teaching material goes to **Patrick Collins** and the **[Cyfrin](https://www.cyfrin.io)** team. This repository is just my personal learning log.
