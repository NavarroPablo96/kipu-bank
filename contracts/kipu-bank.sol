//SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

/*
 @title Contrato KipuBank
 @author NavarroPablo96
 @notice Este contrato es una recreación del contrato KipuBank,
 en este contrato los usuarios pueden depositar y retirar fondos de su boveda personal.
 */
contract KipuBank {
/*/////////////////////////////////// State variables ///////////////////////////////////*/

    /// @notice Almacena el saldo de Ether (en Wei) de cada usuario.
    /// @dev El mapeo asocia la dirección del usuario con su saldo.
    mapping(address usuario => uint256 saldo) public s_bovedas;

    /// @notice Límite máximo global de Ether (en Wei) que el contrato puede retener.
    /// @dev Variable inmutable establecida en el constructor.
    uint256 public immutable i_bankCap;

    /// @notice Límite máximo de Ether (en Wei) que un usuario puede retirar en una sola transacción.
    /// @dev Variable inmutable establecida en el constructor.
    uint256 public immutable i_umbral;

    /// @notice El número total de depósitos exitosos realizados en el contrato KipuBank.
    /// @dev Variable de estado que se incrementa en cada llamada exitosa a la función deposito().
    uint256 public s_CantDepositos;

    /// @notice El número total de retiros exitosos realizados en el contrato KipuBank.
    /// @dev Variable de estado que se incrementa en cada llamada exitosa a la función retiro().
    uint256 public s_CantRetiros;

/*/////////////////////////////////// Events ///////////////////////////////////*/
    event DepositoExitoso(address usuario, uint256 cantidad);
    event RetiroExitoso(address usuario, uint256 cantidad);
/*/////////////////////////////////// Errors ///////////////////////////////////*/
    error BankCapExcedido(uint256 TotalActual, uint256 Limite);
    error UmbralExcedido();
    error SaldoInsuficiente();
/*/////////////////////////////////// Modifiers ///////////////////////////////////*/

    /// @notice Verifica que el depósito propuesto no exceda el límite global de Ether (BANK_CAP) del contrato.
    modifier verificaBankCap() {
        // La verificación utiliza el saldo actual del contrato MÁS el Ether que se intenta enviar.
        // Si la suma supera el límite, se revierte.
        if (address(this).balance + msg.value > i_bankCap) {
            revert BankCapExcedido(address(this).balance, i_bankCap);
        }
        //Se ejecuta el modificador y luego la función
        _;
    }

    /// @notice Verifica que el monto de retiro solicitado no exceda el umbral máximo (UMBRAL) por transacción.
    /// @param _cantidad La cantidad de Ether (en Wei) que el usuario intenta retirar.
    modifier verificaUmbral(uint256 _cantidad) {
        if (_cantidad > i_umbral) {
            revert UmbralExcedido();
        }
        _;
    }

/*/////////////////////////////////// Functions ///////////////////////////////////*/

    /**
     * @notice Permite a los usuarios depositar tokens nativos (ETH) en su bóveda personal.
     */
    function deposito() external payable verificaBankCap {
        s_bovedas[msg.sender] += msg.value; // Añade a la bóveda personal.
        s_CantDepositos++; // Incrementa el contador global.

        emit DepositoExitoso(msg.sender, msg.value);
    }

    /**
     * @notice Permite a los usuarios retiran tokens nativos (ETH) en su bóveda personal.
     */
    function retiro(uint256 _cantidad) external verificaUmbral(_cantidad) {
        _verificarSaldo(msg.sender, _cantidad);

        s_bovedas[msg.sender] -= _cantidad; // resta de la bóveda personal.

        address payable receptor = payable(msg.sender);
        bool exito = receptor.send(_cantidad);

        if (!exito) {
            //En caso de fallo se revierte toda la transacción
            revert();
        }

        s_CantRetiros++; // Incrementa el contador global.
        emit RetiroExitoso(msg.sender, _cantidad);
    }

/*///////////////////////// constructor /////////////////////////*/
    /**
     * @notice Construye e inicializa el contrato KipuBank.
     * @dev Establece de forma permanente el límite global de depósitos (BANK_CAP)
     * y el umbral máximo de retiro por transacción (UMBRAL).
     * @param _bankCap El límite máximo de Ether (en Wei) que el contrato puede contener en total.
     * Se utiliza para el control de inundaciones y límites globales.
     * @param _umbral El monto máximo de Ether (en Wei) que un usuario puede retirar en una sola transacción.
     */
    constructor(uint256 _bankCap, uint256 _umbral) {
        i_bankCap = _bankCap;
        i_umbral = _umbral;
        s_CantDepositos = 0;
        s_CantRetiros = 0;
    }

/*///////////////////////// internal /////////////////////////*/
    /// @dev Función interna para verificar si el usuario tiene saldo suficiente antes de una interacción.
    /// @param _usuario La dirección del usuario.
    /// @param _cantidad El monto que se desea retirar.
    function _verificarSaldo(address _usuario, uint256 _cantidad) internal view {
        if (s_bovedas[_usuario] < _cantidad) {
            revert SaldoInsuficiente();
        }
    }

/*///////////////////////// View & Pure /////////////////////////*/
    /// @notice Devuelve el saldo actual de Ether (en Wei) que tiene un usuario en su bóveda personal.
    /// @param _usuario La dirección del usuario cuyo saldo se desea consultar.
    /// @return El saldo del usuario.
    function getSaldo(address _usuario) public view returns (uint256) {
        return s_bovedas[_usuario];
    }
}
