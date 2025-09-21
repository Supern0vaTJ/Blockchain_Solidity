//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30; // stating our version

contract SimpleStorage {
    //basic types: uint. int, boolean, address, bytes
    bool hasFavouriteNumber = false;
    uint256 favouriteNumber = 0;
    string name;

    function store (uint256 _favouriteNumber) public{
        favouriteNumber = _favouriteNumber;
    }

    // view, pure keywords: View allows the variable to only view and do not modify.
    // Pure does not even allow to view the variable.
    // return keyword simply declares the output type of the function.

    function retrieve() public view returns (uint256){
        return favouriteNumber;
    }
    // function add() public pure returns (string memory){
    //     return "this is pure function"; // pure function
    // }

    // calldata, memory, storage

    struct People {uint favouriteNUmber; string name;}
    People [] public listOfPeople;
    // People public Pat = People({favouriteNUmber:1 , name:"Pat"});
    // People public person = People({favouriteNUmber: _favouriteNumber, name: _name});
    //dynamic array

    //Mapping
    mapping(string => uint256) public nameToFavouriteNumber;

    function addPerson(string memory _name, uint256 _favouriteNumber) public{
        // People memory person = People({favouriteNUmber: _favouriteNumber, name: _name});
        listOfPeople.push(People(_favouriteNumber, _name));
        nameToFavouriteNumber[_name]=_favouriteNumber;
    }
    
    

    



}