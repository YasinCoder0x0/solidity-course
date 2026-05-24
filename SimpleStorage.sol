// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract SimpleStorage {
    // Basic Types: boolean, uint, int, address, bytes
    uint256 myFavoriteNumber;

    // uint256[] listOfFavoriteNumbers;

    struct Person{
        uint256 favoriteNumber;
        string name;
    }

    // Dynamic array
    Person[] public listOfPeople;

    mapping( string => uint256) public nameToFavoriteNumber;

    // Person public yasin = Person({ favoriteNumber: 23, name: "Yasin"});
    // Person public usman = Person({ favoriteNumber: 46, name: "Usman"});
    // Person public Khalil = Person({ favoriteNumber: 92, name: "Khalil"});

    function store(uint256 _favoriteNumber) public virtual  {
        myFavoriteNumber = _favoriteNumber;
    }

    function retrieve() public view returns (uint256) {
        return myFavoriteNumber;
    }

    // Call data, memory, storage
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        listOfPeople.push(Person(_favoriteNumber, _name));
        // mapping is storage by default
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}