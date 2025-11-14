#include "RWMAKE.CH"
#include "KEXF740.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXF740 บAutor  ณMarcelo L. Hruschka บ Data ณ  24/07/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada antes do inicio da gravacao do SF2/SD2    บฑฑ
ฑฑบ          ณ Calcula o numero da CARGA/LOTE, e grava no D2_CARGA, atra- บฑฑ
ฑฑบ          ณ vez do ponto de entrada MSD2460I().                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK 			                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function KEXF740(nIndex)

   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
   //ณCheca existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)		ณ
   //ณ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	ณ
   //ณ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			ณ
   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

   Local lKM460PROC := ExistBlock("KM460PROC")
   Local aArea := GetArea()
   Public _cProxLot := "00000000"

   If FunName() <> "MATA460A"
      If lKM460PROC
     	 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	     //ณo ponto de entrada de customizacoes de erp sera ณ
         //ณ executado. 									   ณ
	     //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
         KM460PROC()  
      EndIf
      Return(.T.)
   Endif   


   _cProxLot := ProxNumLot()
   
   If GetNewPar("MV_ROMAMSG"," ") == "S"
      MsgInfo(OemToAnsi(STR003) + ": " + _cProxLot)
   Endif

   RestArea(aArea)

   If lKM460PROC
   	  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  //ณo ponto de entrada de customizacoes de erp sera ณ
      //ณ executado. 									   ณ
	  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
      KM460PROC()  
   EndIf
Return(.T.)  



Static Function ProxNumLot()

   Local _nNum
   
   DbSelectArea("SX6")
   If !DbSeek(xFilial("SX6") + "MV_ROMANUM")
      MsgAlert(OemToAnsi(STR001) + Chr(13) + OemToAnsi(STR002))
      Return("00000000")
   Endif   
  
   _nNum := Val(GetMv("MV_ROMANUM"))
   
   If _nNum == 0              
      PutMv("MV_ROMANUM","00000002")
      _cNumero := "00000001"
   ElseIf _nNum == 99999999
      PutMv("MV_ROMANUM","00000001")
      _cNumero := "99999999"
   Else
      PutMv("MV_ROMANUM",Padl(_nNum+1,8,"0"))
      _cNumero := Padl(_nNum,8,"0")
   Endif         

Return(_cNumero)