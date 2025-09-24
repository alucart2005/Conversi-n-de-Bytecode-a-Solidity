## Mis primero pasos en Solididy 😁

# Conversión de Bytecode a Solidity

Este proyecto demuestra la conversión de bytecode EVM a código Solidity equivalente, con soporte para entrada de bytecode personalizada. Incluye una interfaz web moderna para facilitar la conversión interactiva.

## Descripción

El bytecode `600a600a01` es una secuencia de opcodes EVM que realiza la operación de suma entre dos valores de 10:

- `60 0a`: PUSH1 0x0a (empuja 10 a la pila)
- `60 0a`: PUSH1 0x0a (empuja otro 10 a la pila)
- `01`: ADD (suma los dos valores superiores de la pila)

Resultado: 10 + 10 = 20 (0x14 en hexadecimal).

## Estructura del Proyecto

El proyecto está organizado de la siguiente manera:

- `src/`: Contiene el código fuente principal en Solidity.
- `tests/`: Archivos de pruebas.
- `docs/`: Documentación, incluyendo este README.
- `tools/`: Herramientas necesarias, como el compilador solc.
- `web/`: Interfaz web para conversión interactiva.

## Código Solidity

El contrato en [`src/bytecode_to_solidity.sol`](src/bytecode_to_solidity.sol) incluye funciones para calcular con valores fijos y con entrada personalizada:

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

La interfaz de usuario en [`web/index.html`](web/index.html) es una aplicación web moderna con una paleta de colores personalizada (--dark-slate-gray, --vanilla, --hunyadi-yellow, --auburn, --chocolate-cosmos) que permite ingresar bytecode hexadecimal y obtener el desensamblado completo.

- Abre `web/index.html` en un navegador.
- Ingresa el bytecode (ej: `600a600a01` o secuencias más largas como `600a620000046200000862000007805092`).
- Haz clic en "Convertir" para ver el resultado.

### Limitaciones de la Conversión

La conversión a Solidity sigue siendo básica y solo funciona para casos simples como PUSH1 PUSH1 ADD. Para secuencias más complejas, muestra el desensamblado completo sin generar código Solidity equivalente.

## Verificación

- Compilado con Solidity 0.8.30.
- El bytecode generado incluye operaciones equivalentes.
- Las funciones retornan correctamente los resultados esperados.

## Test

El archivo [`tests/test_bytecode.sol`](tests/test_bytecode.sol) contiene contratos de prueba que verifican las funciones `calculate()` y `calculateWithInput(a, b)` del contrato principal, incluyendo casos con valores personalizados.

## Uso

### En Remix o entorno de desarrollo:

1. Desplegar `BytecodeConversion`.
2. Llamar a `calculate()` o `calculateWithInput(a, b)`.
3. Verificar los resultados.

### Con la UI:

1. Abrir `web/index.html` en un navegador.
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