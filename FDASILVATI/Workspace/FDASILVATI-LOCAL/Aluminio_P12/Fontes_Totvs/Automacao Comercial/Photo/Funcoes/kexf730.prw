#include "rwmake.ch"
/*
+----------+-----------+---------------------------+--------------------+
|Programa  | KEXF730   |Autor  TI1469  Paulo Felix | Data   12/09/2000  |
+----------+-----------+---------------------------+--------------------|
|Descricao | Ponto de entrada no final do processamento da nota         |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
|Atualizacoes deste programa                                            |
|                                                                       |
|Autor     : TI1469 - PAULO FELIX                    Data:  16/10/2000  |
|Alteracoes: Adaptado para o programa MATA461 (MATA460A).               |
|                                                                       |
|Autor     : TI1156 - RONALDO RICARDO                Data: 07/10/2003   |
|Alteracoes: Qdo for TOP retornar somente C9_CLIENTE e C9_LOJA sem o    |
|            Alias do arquivo SC9									    |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXF730()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			³
//³ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	³
//³ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lKM460MKB := ExistBlock("KM460MKB")
Local _cRet

If Alltrim(FunName()) <> "MATA460A"
   If lKM460MKB
   	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³o ponto de entrada de customizacoes de erp sera ³
      //³ executado. 									 ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      KM460MKB()
   EndIf
   Return()
Endif   

PUBLIC lKx42FtRot
PUBLIC cKx42Ini, cKx42Fim   
Public _nAgluti  := 0
Public _nPedOrig := 0

If lKM460MKB
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³o ponto de entrada de customizacoes de erp sera	³
   //³ executado. 												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   KM460MKB()
EndIf

#IFDEF TOP
	_cRet := "KEXA420(C9_CLIENTE,C9_LOJA)"
#ELSE
	_cRet := "KEXA420(SC9->C9_CLIENTE,SC9->C9_LOJA)"
#ENDIF

RETURN(_cRet)