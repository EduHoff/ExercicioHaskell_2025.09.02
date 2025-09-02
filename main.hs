import System.Process (system)

somar_elementos_lista :: [Integer] -> Integer -> Integer
somar_elementos_lista n acc 
    | n == [] = acc + 0
    |otherwise = somar_elementos_lista (tail n) (acc + head n)

lista = [1,2,3,4,5]



main :: IO()
main = do
    clear
    putStrLn "Lista:"
    print lista

    putStrLn "Soma:"
    print(somar_elementos_lista lista 0)

clear :: IO ()
clear = system "cls || clear" >> return ()