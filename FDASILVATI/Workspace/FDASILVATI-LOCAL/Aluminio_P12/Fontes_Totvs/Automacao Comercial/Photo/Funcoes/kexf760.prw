#include "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXF760 บAutor  ณRonaldo				  บ Data ณ  16/01/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada para tratar a isencao de substituicao     บฑฑ
ฑฑบ          ณ tributaria para produtos vendidos dentro do Estado.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK 			                             		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXF760(nItem)

Local _aArea := GetArea()
Local _aICMSOL,_nICMSORI,_cEstICM,_nAliq,_nBICMSRET,_nVICMSRET

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCheca existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			ณ
//ณ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	ณ
//ณ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lKM460SOLI := ExistBlock("KM460SOLI")

IF SF4->F4_INCSOL == "S" .AND. SA1->A1_EST != GetMv("MV_ESTADO")// .AND. SC5->C5_FRETE > 0 
   _aICMSOL := {}   	
   _nICMSORI := AliqICMS(SC5->C5_TIPO, "S", SA1->A1_TIPO)
   _cEstICM   := GetMv("MV_ESTICM")
   _nAliq     := Val(SubStr(_cEstICM,AT(SA1->A1_EST,_cEstICM)+2,2))
   _nBICMSRET := SC6->C6_VALOR * (1 + (SB1->B1_PICMRET / 100)) 
   _nVICMSRET := (_nBICMSRET * _nAliq / 100) - (SC6->C6_VALOR * _nICMSORI / 100)
   AADD(_aICMSOL, _nBICMSRET)
   AADD(_aICMSOL, _nVICMSRET)
Else		//Se for substituicao tributaria e dentro do Estado adiciono 2 elementos com ZERO na matriz.
	_aICMSOL := {}
	AADD(_aICMSOL, 0)
	AADD(_aICMSOL, 0)
EndIf

RestArea(_aArea)

If lKM460SOLI
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณo ponto de entrada de customizacoes de erp sera	ณ
	//ณ executado. 												ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	_aICMSOL := KM460SOLI()
EndIf

Return(_aICMSOL)