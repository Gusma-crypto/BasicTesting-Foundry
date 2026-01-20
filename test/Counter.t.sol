// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";

contract CounterTest is Test {
    Counter counter;
    address alice = makeAddr("alice");// address dummy bernama "alice"
    address bob = makeAddr("bob");

    // Dijalankan otomatis sebelum setiap test
    function setUp() public {
        counter = new Counter(); // deploy kontrak baru tiap test → fresh state
    }
    // ────────────────────────────────────────
    // Test dasar (positive case)
    // ────────────────────────────────────────

    function test_initialNumberIsZero() public view{
        assertEq(counter.number(), 0, "initial number should be zero");
    }

    //increment
    function test_incrementIncreasesNumberByOne() public{
        counter.increment();
        assertEq(counter.number(),1,"number should be 1 after increment");

        counter.increment();
        assertEq(counter.number(), 2, "counter should be 2 after another increment");
    }

    //test decrement
    function test_decrementDecreasesNumberByOne() public{
        counter.setNumber(2);
        counter.decrement();
        assertEq(counter.number(), 1,"number should be 1 after decrement");
    }

    //test add msg.value
    function test_add() public{
        uint256 amount = 5 ether;

        // Simulate a call from Alice with 5 ether
        // 1. Pastikan si pengirim punya uang dulu (Opsional kalau pakai address(this))
        // Kita pakai alice  sebagai pengirim
        vm.deal(alice, amount);
        //2.login sebagai alice
        vm.prank(alice);
        //simulai test tambah msg.value
        // 3. Panggil fungsi add() sambil BAWA UANG (msg.value)
        counter.add{value: amount}();

        assertEq(counter.number(), amount, "number should be equal to msg.value added");
    }
}
