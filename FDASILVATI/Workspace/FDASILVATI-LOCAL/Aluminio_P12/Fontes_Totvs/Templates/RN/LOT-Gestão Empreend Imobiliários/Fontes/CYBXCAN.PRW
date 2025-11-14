#Include "Rwmake.ch"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYBXCAN   ºAutor  ³Carlos A. Gomes Jr. º Data ³  24/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rdmake para utilizado quando existem varios pontos de entraº±±
±±º          ³ da com a mesma funcao                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Pto Entrada - FINA110 da rotina FINA110                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Pto Entrada - F200FIM da rotina FINA200                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Pto Entrada - SACI008 da rotina FINA070                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYBXCAN(_cOrigem)

Local nI
Local _aArea		:=	GetArea()
Local _cMsFil		:=	SE1->E1_MSFIL
Local _cPrefixo		:=	SE1->E1_PREFIXO
Local _cNum	  		:=	SE1->E1_NUM
Local _cParcela		:=	SE1->E1_PARCELA
Local _cProposta	:=	""
Local _cResiduo		:=	SE1->E1_CYCCRES
Local _cRotQ		:= 	SE1->E1_CYROTQ
Local _lRet			:= .T.
Local aVetCus       := {}
Local lCstOrc       := "SS" == AllTrim(SuperGetMV("MV_LOTORC"))
Local nJurApro      := 0

Local nBxParc       := Round( (Iif(Type("nValRec")  == "N", nValRec,  0)+;
						Iif(_cOrigem != 'C', ;
						Iif(Type("nDescont") == "N", nDescont, 0)-;
						Iif(Type("nMulta")   == "N", nMulta,   0)-;
						Iif(Type("nJuros")   == "N", nJuros,   0),0) ) / ;
						(SE1->E1_SALDO+;//Iif(_cOrigem == 'C',SE1->E1_SDACRES,0) + ;
						Iif(Type("nAcresc")  == "N", nAcresc,	0)-;
						Iif(Type("nDecresc") == "N", nDecresc, 0)) ,6)

Public _nCYCMP   	:= SE1->E1_CYCMP * nBxParc
Public _nCYCMJ   	:= SE1->E1_CYCMJ * nBxParc
Public _nCYCMFP  	:= SE1->E1_CYCMFP * nBxParc
Public _nCYCMFJ  	:= SE1->E1_CYCMFJ * nBxParc

If _nCYCMP == 0 //.And. _nCYCMFP == 0
	If _nCYCMFP == 0                  
		Public nBxParc2     := Round( (Iif(Type("nValRec")  == "N", nValRec,  0)+;
								Iif(_cOrigem != 'C', ;
								Iif(Type("nDescont") == "N", nDescont, 0)-;
								Iif(Type("nMulta")   == "N", nMulta,   0)-;
								Iif(Type("nJuros")   == "N", nJuros,   0),0) ) / ;
								(SE1->E1_VALOR+;//Iif(_cOrigem == 'C',SE1->E1_SDACRES,0)+;
								Iif(Type("nAcresc")  == "N", nAcresc,	0)-;
								Iif(Type("nDecresc") == "N", nDecresc, 0)) ,6)
	Else
		If _cOrigem == 'C'
			Public nBxParc2 := Round(SE5->E5_CYCMFP / (SE1->E1_CYCMFP+SE1->E1_CYCCMFP),6)
		Else
			Public nBxParc2 := Round(_nCYCMFP / SE1->E1_CYCMFP ,6)
		EndIF
	EndIf
Else
	If _cOrigem == 'C'
		Public nBxParc2 := Round(SE5->E5_CYCMP / (SE1->E1_CYCMP+SE1->E1_CYCCMP),6)
	Else
		Public nBxParc2 := Round(_nCYCMP / (SE1->E1_CYCMP + SE1->E1_CYCCMP),6)
	EndIF
EndIf

Public _nCYPRICE := SE1->E1_CYPRICE * nBxParc
Public _nCYPRINC := (SE1->E1_VALOR - SE1->E1_CYPRICE - T_E5ValPag(_cPrefixo,_cNum,_cParcela)[2]) * nBxParc
//Public _nCYPRINC := (SE1->E1_VALOR - SE1->E1_CYPRICE) * nBxParc2

// Origem = C-Cancelamento
// Origem = B-Baixa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se e Oriundo de Contrato e se Gera ou Nao Residuo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("LEB")
LEB->(DbSetOrder(2))
If LEB->(DbSeek(_cMsFil+_cNum))
	
	_cProposta := LEB->LEB_PROPOSA
	
	LF7->(DbSetOrder(2))
	If LF7->(DbSeek(_cMsFil+_cPrefixo+_cProposta+_cParcela))
		
		If _cOrigem = "B"			// Baixa
		
			If _cRotQ = "S" .OR. _cRotQ = "Q"
				RecLock("SE1",.F.)
				SE1->E1_CYROTQ	:=	"Q"
				SE1->(MsunLock())
			EndIf
			
			If _cResiduo = "N"		// Sem Residuo
				RecLock("SE1",.F.)
				SE1->E1_CYCCMP 	+= SE1->E1_CYCMP * nBxParc
				SE1->E1_CYCMP 	-= SE1->E1_CYCMP * nBxParc
				SE1->E1_CYCCMJ 	+= SE1->E1_CYCMJ * nBxParc
				SE1->E1_CYCMJ 	-= SE1->E1_CYCMJ * nBxParc
				SE1->E1_CYCCMFP	+= SE1->E1_CYCMFP * nBxParc
				SE1->E1_CYCMFP 	-= SE1->E1_CYCMFP * nBxParc
				SE1->E1_CYCCMFJ	+= SE1->E1_CYCMFJ * nBxParc
				SE1->E1_CYCMFJ 	-= SE1->E1_CYCMFJ * nBxParc
				SE1->(MsUnLock())
			Else                	// Com Residuo
				// Verifica se a Baixa foi feita pela rotina de Quitacao
				
				If _cRotQ = "S" .OR. _cRotQ = "Q"			// Por Quitacao
					RecLock("SE1",.F.)
					SE1->E1_CYCCMP 	+= SE1->E1_CYCMP * nBxParc
					SE1->E1_CYCMP 	-= SE1->E1_CYCMP * nBxParc
					SE1->E1_CYCCMJ 	+= SE1->E1_CYCMJ * nBxParc
					SE1->E1_CYCMJ 	-= SE1->E1_CYCMJ * nBxParc
					SE1->E1_CYCCMFP	+= SE1->E1_CYCMFP * nBxParc
					SE1->E1_CYCMFP 	-= SE1->E1_CYCMFP * nBxParc
					SE1->E1_CYCCMFJ	+= SE1->E1_CYCMFJ * nBxParc
					SE1->E1_CYCMFJ 	-= SE1->E1_CYCMFJ * nBxParc
					SE1->(MsUnLock())
				Else					// Por Baixa Manual
					If (SE1->E1_CYCMP+SE1->E1_CYCMJ) != 0
						
						If LF7->LF7_ORIGEM = "R"		// PARCELA DE RESIDUO
							LF8->(DbSetOrder(2))
							If LF8->(DbSeek(xFilial("LF8")+_cProposta+SE1->E1_CYTIPO))
								
								RecLock("LF8",.F.)
								LF8->LF8_RESTOT += (SE1->E1_CYCMP+SE1->E1_CYCMJ)
								LF8->LF8_RESTTP += SE1->E1_CYCMP
								LF8->LF8_RESTTJ += SE1->E1_CYCMJ
								LF8->(MsUnLock())
								
								T_MovResiduo((SE1->E1_CYCMP+SE1->E1_CYCMJ),SE1->E1_CYCMP,SE1->E1_CYCMJ,LF8->LF8_RESTOT,LF8->LF8_RESTTP,LF8->LF8_RESTTJ,0,0,0, _cNum, _cParcela, dDataBase, LF8->LF8_TIPO, "RESID", 0,LF8->LF8_SEQ)
								
								RecLock("SE1",.F.)
								SE1->E1_CYCMP 	:= 0
								SE1->E1_CYCCMP 	:= 0
								
								SE1->E1_CYCMJ 	:= 0
								SE1->E1_CYCCMJ 	:= 0
								
								SE1->E1_CYCCMFP	+= SE1->E1_CYCMFP
								SE1->E1_CYCMFP 	:= 0
								
								SE1->E1_CYCCMFJ	+= SE1->E1_CYCMFJ
								SE1->E1_CYCMFJ 	:= 0
								SE1->(MsUnLock())
							Else
								Aviso("Atencao", "Nao foi possivel atualizar Saldo do Residuo (LF8_RESTOT) do Contrato " + alltrim(_cNum) + ", Chame o CPD!", {"Ok"} )
								_lRet := .F.
							EndIf
						Else						// PARCELA NORMAL
							RecLock("SE1",.F.)
							SE1->E1_CYCCMP 	+= SE1->E1_CYCMP * nBxParc
							SE1->E1_CYCMP 	-= SE1->E1_CYCMP * nBxParc
							SE1->E1_CYCCMJ 	+= SE1->E1_CYCMJ * nBxParc
							SE1->E1_CYCMJ 	-= SE1->E1_CYCMJ * nBxParc
							SE1->E1_CYCCMFP	+= SE1->E1_CYCMFP * nBxParc
							SE1->E1_CYCMFP 	-= SE1->E1_CYCMFP * nBxParc
							SE1->E1_CYCCMFJ	+= SE1->E1_CYCMFJ * nBxParc
							SE1->E1_CYCMFJ 	-= SE1->E1_CYCMFJ * nBxParc
							SE1->(MsUnLock())
						EndIf
					Else
						RecLock("SE1",.F.)
						SE1->E1_CYCCMFP	+= SE1->E1_CYCMFP * nBxParc
						SE1->E1_CYCMFP 	-= SE1->E1_CYCMFP * nBxParc
						SE1->E1_CYCCMFJ	+= SE1->E1_CYCMFJ * nBxParc
						SE1->E1_CYCMFJ 	-= SE1->E1_CYCMFJ * nBxParc
						SE1->(MsUnLock())
					EndIf
					
				EndIf
				
			EndIf
			
		ElseIf _cOrigem == "C"		// Cancelamento
			
			If SE5->E5_TIPODOC == "VL"
				
				If _cRotQ = "S" .OR. _cRotQ = "Q"
					RecLock("SE1",.F.)
					SE1->E1_CYROTQ	:=	" "
					SE1->(MsunLock())
				EndIf
				
				_nCYCMP		:= SE5->E5_CYCMP
				_nCYCMJ		:= SE5->E5_CYCMJ
				_nCYCMFP 	:= SE5->E5_CYCMFP
				_nCYCMFJ 	:= SE5->E5_CYCMFJ

				LF8->(DbSetOrder(1))
				If LF8->(DbSeek(xFilial("LF8")+LF7->LF7_PROPOS+Left(LF7->LF7_CNDPAG,2)))
					aVetCus := T_GetCusPro(LEB->LEB_PROPOS)
					For nI := 1 To Len(aVetCus)
						LE8->(DbSeek(xFilial("LE8")+aVetCus[nI,1]))
						RecLock("LE8",.F.)
						If lCstOrc
							LE8->LE8_CSTORC += LE8->LE8_CUSTO * ((LF8->LF8_PERCEN / LF8->LF8_QTDPAR) / 100) * nBxParc2
						Else
							LE8->LE8_SLDCST += LE8->LE8_CUSTO * ((LF8->LF8_PERCEN / LF8->LF8_QTDPAR) / 100) * nBxParc2
						EndIf
						If !Empty(LF8->LF8_INDICE)
							LE8->LE8_CMSCST += LE8->LE8_CMTCST * ((LF8->LF8_PERCEN / LF8->LF8_QTDPAR) / 100) * nBxParc2
						EndIf
						MsUnLock()
						RecLock("LFA",.T.)
						LFA->LFA_FILIAL := xFilial("LFA")
						LFA->LFA_DATA   := dDataBase
						LFA->LFA_IMOVEL := aVetCus[nI,1]
						LFA->LFA_BASE   := -1 * LE8->LE8_CUSTO
						LFA->LFA_CUSTO  := LFA->LFA_BASE * ((LF8->LF8_PERCEN / LF8->LF8_QTDPAR) / 100) * nBxParc2
						LFA->LFA_DTMOVM := dDataBase
						LFA->LFA_FORNEC := LEB->LEB_CONTRA
						LFA->LFA_LOJAFO := Left(LF7->LF7_CNDPAG,2)
						LFA->LFA_TIPO   := "BX"+_cParcela
						MsUnLock()
					Next
				EndIf
				
				If _cResiduo == "N"    	// Sem Residuo
					RecLock("SE1",.F.)
					SE1->E1_CYCMP 		+=	_nCYCMP
					SE1->E1_CYCCMP		-=	_nCYCMP
					SE1->E1_CYCMJ 		+=	_nCYCMJ
					SE1->E1_CYCCMJ		-=	_nCYCMJ
					SE1->E1_CYCMFP		+=	_nCYCMFP
					SE1->E1_CYCCMFP		-=	_nCYCMFP
					SE1->E1_CYCMFJ		+=	_nCYCMFJ
					SE1->E1_CYCCMFJ		-=	_nCYCMFJ
					SE1->E1_SDACRES		:= 	(SE1->E1_CYCMP+SE1->E1_CYCMJ + SE1->E1_CYCMFP+SE1->E1_CYCMFJ)
					SE1->(MsUnLock())
				Else					// Com Residuo
					
					// Cancela movimentacao de residuo quando antecipação de parcela
					If Left(DtoS(SE1->E1_VENCREA),6) > Left(DtoS(SE1->E1_BAIXA),6)
						LF8->(DbSetOrder(1))
						LF8->(DbSeek(xFilial("LF8")+LF7->LF7_PROPOS+Left(LF7->LF7_CNDPAG,2)))
						
						RecLock("LF8",.F.)
						LF8->LF8_RESACU	-= SE1->E1_CYCCMP+SE1->E1_CYCCMJ
						LF8->LF8_RESACP	-= SE1->E1_CYCCMP
						LF8->LF8_RESACJ	-= SE1->E1_CYCCMJ
						LF8->LF8_RESTOT	-= SE1->E1_CYCCMP+SE1->E1_CYCCMJ
						LF8->LF8_RESTTP	-= SE1->E1_CYCCMP
						LF8->LF8_RESTTJ	-= SE1->E1_CYCCMJ
						MsUnLock()
						
						T_MovResiduo(	-1 * (SE1->E1_CYCCMP+SE1->E1_CYCCMJ),;
						-1 * (SE1->E1_CYCCMP),;
						-1 * (SE1->E1_CYCCMJ),;
						LF8->LF8_RESACU,;
						LF8->LF8_RESACP,;
						LF8->LF8_RESACJ,;
						0,0,0,SE1->E1_NUM,SE1->E1_PARCELA,LF8->LF8_DTCORR,LF8->LF8_TIPO,LF8->LF8_INDICE,0,LF8->LF8_SEQ)
					EndIf
					
					// Qaundo a baixa foi efetuada por quitacao deve voltar o valor da CM que esta no
					// E1_ACRESC para o E1_CYCMP saldo da CM.
					If _cRotQ = "S" .OR. _cRotQ = "Q"
						RecLock("SE1",.F.)
						SE1->E1_CYCMP 		+=	_nCYCMP
						SE1->E1_CYCCMP		-=	_nCYCMP
						SE1->E1_CYCMJ 		+=	_nCYCMJ
						SE1->E1_CYCCMJ		-=	_nCYCMJ
						SE1->E1_CYCMFP 		+= 	_nCYCMFP
						SE1->E1_CYCCMFP 	-=	_nCYCMFP
						SE1->E1_CYCMFJ 		+= 	_nCYCMFJ
						SE1->E1_CYCCMFJ 	-=	_nCYCMFJ
						SE1->E1_ACRESC		:= 	SE1->E1_CYCMP+SE1->E1_CYCMJ + SE1->E1_CYCMFP+SE1->E1_CYCMFJ
						SE1->E1_SDACRESC	:= 	SE1->E1_CYCMP+SE1->E1_CYCMJ + SE1->E1_CYCMFP+SE1->E1_CYCMFJ
						SE1->(MsUnLock())
					Else
						RecLock("SE1",.F.)
						SE1->E1_CYCMP    += _nCYCMP
						SE1->E1_CYCCMP   -= _nCYCMP
						SE1->E1_CYCMJ    += _nCYCMJ
						SE1->E1_CYCCMJ   -= _nCYCMJ
						SE1->E1_CYCMFP   += _nCYCMFP
						SE1->E1_CYCCMFP  -= _nCYCMFP
						SE1->E1_CYCMFJ   += _nCYCMFJ
						SE1->E1_CYCCMFJ  -= _nCYCMFJ
						SE1->E1_SDACRESC := SE5->E5_VLJUROS
						SE1->E1_ACRESC   -= SE5->E5_VLJUROS
						SE1->(MsUnLock())
					EndIf
					
				EndIf
				
				// Atualiza o status da parcela do LF7
				If SE1->E1_VALOR == SE1->E1_SALDO
					LF7->(DbSetOrder(2))
					If LF7->(DbSeek(xFilial("LF7")+_cPrefixo+_cNum+_cParcela))
						RecLock("LF7",.F.)
						LF7->LF7_STATUS 	:= "A"
						LF7->(MsunLock())
					EndIf
				EndIf
			
				//Cancela apropriação de juros quando necessario
				If StrZero(Year(SE1->E1_VENCREA),4)+StrZero(Month(SE1->E1_VENCREA),2) > StrZero(Year(dDataBase),4)+StrZero(Month(dDataBase),2)
					LFA->(DbSetOrder(3))
					If LFA->(DbSeek(xFilial("LFA")+CriaVar("LE8_COD",.F.)+"AP"+SE1->E1_PARCELA+" "+SE1->E1_NUM))
						nJurApro := LFA->LFA_CUSTO
						RecLock("LFA",.F.)
						LFA->(DbDelete())
						LFA->(MsUnLock())
						
						RecLock("SE1",.F.)
						SE1->E1_CYJAA -= nJurApro
						MsUnLock()
					EndIF
				EndIf
			
			EndIf
		EndIf
	EndIf
EndIf

RestArea(_aArea)

Return(_lRet)
