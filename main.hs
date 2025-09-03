import System.Process (system)

somarElementosLista :: [Integer] -> Integer -> Integer
somarElementosLista n acc 
    | n == [] = acc + 0
    |otherwise = somarElementosLista (tail n) (acc + head n)

lista = [1,2,3,4,5]



main :: IO()
main = do
    clear
    putStrLn "Lista:"
    print lista

    putStrLn "Soma:"
    print(somarElementosLista lista 0)

clear :: IO ()
clear = system "cls || clear" >> return ()