#INCLUDE "RWMAKE.CH"   

Function KEXF660()

//Devolucao/Troca a menor sempre em dinheiro - Loc. El Salvador
//Setar a variavel lConfNCC = .F. para que o sistema naum mostre a msg de que gerou NCC ao cliente
If cPaisLoc == "SAL"
   lConfNCC    := .F.
   nQtdCanc    := 0
EndIf

Return .T.