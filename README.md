# 71A - Way Too Long Words

## 📋 Información del Problema
- **Plataforma:** Codeforces
- **ID:** 71A
- **Nombre:** Way Too Long Words
- **Lenguaje:** Ruby
- **Dificultad:** 800 (Principiante)
- **Link al problema:** [Codeforces 71A](https://codeforces.com/problemset/problem/71/A)

## 📝 Descripción
Algunas palabras en inglés (como "internationalization") son demasiado largas para escribirlas repetidamente. El objetivo es crear un programa que abrevie automáticamente cualquier palabra que tenga **más de 10 caracteres**.

**Formato de la abreviatura:**
`Primera Letra` + `Cantidad de letras en medio` + `Última Letra`

*Ejemplo:* `localization` (12 letras) $\rightarrow$ `l10n`.

## 💡 Lógica de la Solución
El algoritmo se basa en manipulación de cadenas (Strings) y aritmética básica:

1.  **Iteración:** Leemos $n$ casos de prueba para procesar múltiples palabras.
2.  **Limpieza de Datos:** En Ruby, `gets` incluye el salto de línea (`\n`). Es fundamental usar `.chomp` para eliminarlo, de lo contrario, el conteo de caracteres será incorrecto (sobrará 1).
3.  **Cálculo:**
    * Si la longitud $L$ es $\le 10$: Se imprime la palabra tal cual.
    * Si la longitud $L$ es $> 10$: Calculamos el número central como $L - 2$ (restando la primera y la última letra).
4.  **Construcción:** Usamos interpolación de strings para unir `palabra[0]`, el número calculado, y `palabra[-1]`.

## 💻 Código (Ruby)

```ruby
n = gets.to_i

n.times do
  palabra = gets.chomp
  if palabra.length > 10
    # Interpolación: Primera letra + (Largo total - 2) + Última letra
    puts "#{palabra[0]}#{palabra.length - 2}#{palabra[-1]}"
  else
    puts palabra
  end
end
