> **Learn to Basic Testing Foundry**

Tinggal **copy–paste** ke file `README.md`.

---

````md
# 🧪 Learn to Basic Testing with Foundry

Repository ini berisi **panduan dasar instalasi Foundry dan contoh testing smart contract Solidity** menggunakan Foundry (Forge).  
Cocok untuk **pemula**, **auditor**, dan **Web3 developer**.

---

## 🚀 Apa itu Foundry?

**Foundry** adalah toolchain modern untuk Ethereum development yang ditulis dengan Rust dan terkenal karena:
- ⚡ Super cepat
- 🧠 Disukai auditor smart contract
- 🧪 Testing powerful & fleksibel

### Komponen Foundry
- **forge** → build, test, deploy contract
- **cast** → interact dengan smart contract
- **anvil** → local Ethereum node
- **chisel** → Solidity REPL

---

## 🖥️ Persyaratan Sistem
- Linux / macOS / WSL
- Git
- Curl

Cek versi:
```bash
git --version
curl --version
````

---

## 📦 Install Foundry

### 1️⃣ Install Foundryup

```bash
curl -L https://foundry.paradigm.xyz | bash
```

Restart terminal atau jalankan:

```bash
source ~/.bashrc
```

---

### 2️⃣ Install Foundry

```bash
foundryup
```

Cek instalasi:

```bash
forge --version
cast --version
anvil --version
```

---

## 🏗️ Membuat Project Foundry

```bash
forge init basic-testing-foundry
cd basic-testing-foundry
```

Struktur project:

```text
.
├── src/        # Smart contracts
├── test/       # Test files
├── script/     # Deployment scripts
├── lib/        # Dependencies
└── foundry.toml
```

---

## ✍️ Contoh Smart Contract

Buat file `src/Match.sol`:

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Match {
    function add(uint256 a, uint256 b) public pure returns (uint256) {
        return a + b;
    }

    function isMatch(string memory a, string memory b) public pure returns (bool) {
        return keccak256(abi.encodePacked(a)) == keccak256(abi.encodePacked(b));
    }
}
```

---

## 🧪 Contoh Basic Testing Foundry

Buat file `test/Match.t.sol`:

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "forge-std/Test.sol";
import "../src/Match.sol";

contract MatchTest is Test {
    Match matchContract;

    function setUp() public {
        matchContract = new Match();
    }

    function testAdd() public {
        uint256 result = matchContract.add(2, 3);
        assertEq(result, 5);
    }

    function testIsMatch() public {
        bool result = matchContract.isMatch("foundry", "foundry");
        assertTrue(result);
    }
}
```

---

## ▶️ Menjalankan Test

```bash
forge test
```

Verbose mode:

```bash
forge test -vv
```

Coverage:

```bash
forge coverage
```

---

## 🧠 Testing Mindset (Auditor Style)

Saat testing, biasakan:

* Test input normal
* Test edge case
* Test input aneh / invalid
* Test logic failure

Contoh:

```solidity
assertTrue(...)
assertFalse(...)
assertEq(...)
expectRevert(...)
```

---

## 🦈 GitHub Achievement: Pull Shark

Repo ini juga bisa digunakan untuk latihan:

* Buat branch
* Commit perubahan
* Buat Pull Request
* Merge PR

➡️ **2 PR merged = Pull Shark achievement**

---

## 📚 Referensi

* [https://book.getfoundry.sh/](https://book.getfoundry.sh/)
* [https://github.com/foundry-rs/foundry](https://github.com/foundry-rs/foundry)
* [https://github.com/foundry-rs/forge-std](https://github.com/foundry-rs/forge-std)

---

## 🤝 Kontribusi

Pull Request sangat terbuka.
Gunakan workflow:

```bash
git checkout -b feature/nama-fitur
git commit -m "feat: tambah fitur"
git push origin feature/nama-fitur
```

---

## 🧑‍💻 Author

**Gusma Crypto**
Web3 | Smart Contract | Foundry | Audit

```

---

Kalau mau, aku bisa:
- 🔧 Sesuaikan README dengan **repo kamu persis**
- 🧪 Tambahin **advanced testing (fuzz, invariant)**
- 🦈 Susun README sekalian biar **PR kamu ke-2 auto siap**

Tinggal bilang 😄
```
