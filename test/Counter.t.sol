// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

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
    function test_decrementDecreasesNumberByOne() public{
        counter.setNumber(2);
        counter.decrement();
        assertEq(counter.number(), 1,"number should be 1 after decrement");
    }
}
