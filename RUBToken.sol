// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyToken is ERC20, Ownable {
    uint256 private constant TOTAL_SUPPLY = 100_000_000_000 * 10**18; // 100 млрд * 10^18

    constructor()
        ERC20("Russian CryptoRuble", "RUB")  // Имя и символ токена
        Ownable(msg.sender)                  // Устанавливаем владельца (деплоера)
    {
        _mint(msg.sender, TOTAL_SUPPLY);    // Минтим все токены владельцу
    }

    // Функция для минта дополнительных токенов (только для владельца)
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}