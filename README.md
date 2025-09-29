\# KipyBank - Contrato Inteligente



Este es un contrato inteligente llamado \*\*KipuBank\*\*, desarrollado como parte del Módulo 2 del curso de desarrollo Web3. Este contrato permite a los usuario depositar ETH en el contrato y retirar ETH desde el contrato. Fue deployado en en la testnet sepolia. Para depositar y retirar ETH Sepolia es necesario tener una billetera virtual.





---



\##Instrucciones de despliegue

Este contrato fue desplegado en la testnet Sepolia usando Remix y MetaMask.

Fue desplegado con los siguientes parámetros:

&nbsp;	i\_bankCap	= 5000000000000000000000 uint256	Equivalente a 5000ETH

&nbsp;	i\_umbral	= 100000000000000000000 uint256		Equivalente a 100ETH





Dirección del contrato:

0x414C7B2515b8973375d5aFA916d422E1CC531Cd0



Puede visualizarse desde Etherscan:

https://sepolia.etherscan.io/address/0x414C7B2515b8973375d5aFA916d422E1CC531Cd0





---





\##Como Interactuar con el contrato

Para interactuar con el contrato se puede ingresar al link de etherscan de más arriba, se debe ir a pestaña de contract azul con un tilde verde. Para las funciones de Lectura en Read Contract no es necesario ingresar a una

billetera virtual. Pero para utilizar las funciones de Escritura en Write Contract será necesario. En mi caso

utilice MetaMask, y configuré para usar ETH Sepolia que es una red de prueba(testnet) no es dinero real. Pero

es suficiente para utilizar las funciones de escritura del contrato.



\#Read Contract:

En la pestaña Read Contract de Etherscan vas a encontrar funciones que permiten consultar:



getSaldo(address): Devuelve el saldo actual de una dirección.

i\_bankCap(): Límite total de depósitos.

i\_umbral(): Límite por retiro.

s\_cantDepositos(): Total de depósitos realizados.

s\_cantRetiros(): Total de retiros realizados.

s\_bovedas(address): Saldo interno de una dirección.



Algunas funciones necesitan un dirección, pueden ingresar la siguiente corresponde a mi billetera virtual:
0x031E970bdFC93D500c2F82fDF3C09bB5C77284AC
La misma debe tener un saldo de 17 wei



\#Write Contract:

En la pestaña de Write Contract, encontrarán las funciones deposito() y retiro(). Para interactuar se necesita la billetera virtual.

deposito () envía ETH a la bóveda personal. Se debe ingresar una cantidad que está en unidades de ETH Sepolia. 

Ejemplo 0.0017 ETH = 1700000000000000 wei.	Luego se preciona write, y la billetera solicitará una confirmación.





retiro(uint256 \_cantidad) retira la cantidad especificada (en Wei).

Ejemplo para retirar 0.0017 ETH es necesario ingresar:1700000000000000 







