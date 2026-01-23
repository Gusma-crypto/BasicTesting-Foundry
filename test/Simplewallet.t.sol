// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {SimpleWallet} from "../src/Simplewallet.sol";

contract SimpleWalletTest is Test {
    SimpleWallet public wallet;
    address user1 = address(0x1); // Membuat dummy user

    // setUp() berjalan sebelum SETIAP fungsi test
    function setUp() public {
        wallet = new SimpleWallet();
        
        // Memberikan user1 modal awal 10 ether untuk testing
        vm.deal(user1, 10 ether); 
    }

    // 1. Test Unit Biasa: Deposit
    function test_Deposit() public {
        // Berpura-pura menjadi user1
        vm.prank(user1);
        
        // Melakukan deposit 1 ether
        wallet.deposit{value: 1 ether}();

        // Verifikasi saldo di mapping contract
        assertEq(wallet.balances(user1), 1 ether);
        // Verifikasi saldo contract sebenarnya
        assertEq(address(wallet).balance, 1 ether);
    }

    // 2. Test Unit: Withdraw
    function test_Withdraw() public {
        vm.startPrank(user1); // Mulai sesi sebagai user1
        
        wallet.deposit{value: 1 ether}();
        wallet.withdraw(0.5 ether);

        assertEq(wallet.balances(user1), 0.5 ether);
        assertEq(user1.balance, 9.5 ether); // 10 awal - 1 deposit + 0.5 withdraw
        
        vm.stopPrank(); // Akhiri sesi user1
    }

    // 3. Test Fail: Memastikan withdraw gagal jika saldo kurang
    // Kita berekspektasi transaksi ini Revert
    function test_RevertWhen_WithdrawTooMuch() public {
        vm.startPrank(user1);
        wallet.deposit{value: 1 ether}();
        
        // Kita berharap error: "Insufficient balance"
        vm.expectRevert("Insufficient balance"); 
        wallet.withdraw(5 ether); // Tarik lebih dari yang dimiliki
        
        vm.stopPrank();
    }

    // 4. FUZZ TESTING: Foundry otomatis memasukkan angka acak
    // Parameter (uint256 amount) akan diisi angka acak oleh Foundry
    function testFuzz_Deposit(uint256 amount) public {
        // Batasi angka acak agar masuk akal (misal: 1 wei s/d 10 ether)
        vm.assume(amount > 0 && amount <= 10 ether);
        
        vm.deal(user1, amount);
        
        vm.prank(user1);
        wallet.deposit{value: amount}();

        assertEq(wallet.balances(user1), amount);
    }
}