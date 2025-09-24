## Mis primero pasos en Solididy 😁

# Conversión de Bytecode a Solidity

Este proyecto demuestra la conversión de bytecode EVM a código Solidity equivalente, con soporte para entrada de bytecode personalizada.

## Descripción

El bytecode `600a600a01` es una secuencia de opcodes EVM que realiza la operación de suma entre dos valores de 10:

- `60 0a`: PUSH1 0x0a (empuja 10 a la pila)
- `60 0a`: PUSH1 0x0a (empuja otro 10 a la pila)
- `01`: ADD (suma los dos valores superiores de la pila)

Resultado: 10 + 10 = 20 (0x14 en hexadecimal).

## Código Solidity

El contrato en [`bytecode_to_solidity.sol`](bytecode_to_solidity.sol) incluye funciones para calcular con valores fijos y con entrada personalizada:

```solidity
pragma solidity ^0.8.0;

contract BytecodeConversion {
    function calculate() public pure returns (uint256 result) {
        assembly {
            result := add(0x0a, 0x0a)
        }
    }

    function calculateWithInput(uint8 a, uint8 b) public pure returns (uint256 result) {
        assembly {
            result := add(a, b)
        }
    }
}
```

## UI/UX

La interfaz de usuario en [`index.html`](index.html) permite ingresar bytecode hexadecimal y obtener el desensamblado y conversión a Solidity para secuencias simples.

- Abre `index.html` en un navegador.
- Ingresa el bytecode (ej: `600a600a01`).
- Haz clic en "Convertir" para ver el resultado.

## Verificación

- Compilado con Solidity 0.8.30.
- El bytecode generado incluye operaciones equivalentes.
- Las funciones retornan correctamente los resultados esperados.

## Test

El archivo [`test_bytecode.sol`](test_bytecode.sol) contiene contratos de prueba que verifican las funciones `calculate()` y `calculateWithInput(a, b)` del contrato principal, incluyendo casos con valores personalizados.

## Uso

### En Remix o entorno de desarrollo:

1. Desplegar `BytecodeConversion`.
2. Llamar a `calculate()` o `calculateWithInput(a, b)`.
3. Verificar los resultados.

### Con la UI:

1. Abrir `index.html` en un navegador.
2. Ingresar bytecode y convertir.

## Ejemplos

### Uso del contrato en Solidity:

```solidity
BytecodeConversion bc = new BytecodeConversion();
uint256 result1 = bc.calculate(); // Retorna 20
uint256 result2 = bc.calculateWithInput(5, 3); // Retorna 8
```

### Uso de la UI:

- Entrada: `600a600a01`
- Salida:
  ```
  Desensamblado:
  PUSH1 0x0a (10)
  PUSH1 0x0a (10)
  ADD

  Código Solidity equivalente:
  pragma solidity ^0.8.0;

  contract Conversion {
      function calculate() public pure returns (uint256) {
          return 10 + 10;
      }
  }
  ```