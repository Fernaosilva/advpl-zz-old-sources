#include "rwmake.ch"
/*
+----------+-----------+---------------------------+--------------------+
|Programa  | KEXF750   |Autor  TI1469  Paulo Felix | Data   12/09/2000  |
+----------+-----------+---------------------------+--------------------|
|Descricao | Ponto de entrada no final do processamento da nota         |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/
FUNCTION KEXF750(cRet , n)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			³
//³ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	³
//³ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local lKM460QRY := ExistBlock("KM460QRY")

Local _aArea    := GetArea()

If Alltrim(FunName()) <> "MATA460A"
   If lKM460QRY
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³o ponto de entrada de customizacoes de erp sera	³
      //³ executado. 												³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cRet := KM460QRY(cRet)
   EndIf
   Return(cRet)
Endif   

_nAgluti  := 2 //Padrão Não aglutinar
_nPedOrig := 0 //Padrão "Ambos" (Envelope / Pedidos )

IF mv_par03 ==1 .AND. mv_par04 == 1 .AND. mv_par13 == 1
   cKx42Ini 	:= mv_par14
   cKx42Fim 	:= mv_par15
   lKX42FtRot 	:= .T.
ELSE                                      
   cKx42Ini 	:= Nil
   cKx42Fim 	:= Nil
   lKX42FtRot 	:= .F.
ENDIF

// Gravar no SX1 (MT460A - Pergunt do Gera Nota - Ordem 11)
DbSelectArea("SX1")
If DbSeek("MT460A" + "11")
   If RecLock("SX1",.F.)
      Replace X1_PRESEL with _nAgluti
   Endif
   DbUnlock()
   DbCommit()
Endif

RestArea(_aArea)   

If lKM460QRY
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³o ponto de entrada de customizacoes de erp sera	³
   //³ executado. 												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cRet := KM460QRY(cRet)
EndIf

RETURN(cRet)