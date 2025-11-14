#Include "Rwmake.ch"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYFINFUN  ºAutor  ³Carlos A. Gomes Jr. º Data ³  26/05/03   º±±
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

Template Function CYFINFUN()

Local _aArea    := GetArea()
Local _nPrxNum  := 0
Local _lEmpresa := .F.
Local _cPrefixo := ""
Local _cNumTit  := ""
Local _cParcela := ""
Local aCampos   := {}
Local _cQry     := ""
Local aParcela  := {}
Local aVetCus   := {}
Local nI        := 0
Local lCstOrc   := "SS" == AllTrim(SuperGetMV("MV_LOTORC"))
Local lResid    := .F.
Local nSal01    := 0
Local nSal02    := 0
Local nSal03    := 0
Local dDatCM    := dDataBase

Private lMsErroAuto := .F.

If Type("nBxParc2") != "N" .Or. nBxParc2 == 0
	Public nBxParc2     := Round( (Iif(Type("nValRec")  == "N", nValRec,  0)+;
							Iif(Type("nDescont") == "N", nDescont, 0)-;
							Iif(Type("nMulta")   == "N", nMulta,   0)-;
							Iif(Type("nJuros")   == "N", nJuros,   0)-;
							Iif(Type("nAcresc")  == "N", nAcresc,	0)+;
							Iif(Type("nDecresc") == "N", nDecresc, 0)) / SE1->E1_VALOR ,6)
EndIf

If Type("_nCYCMP") != "N"
	Public _nCYCMP   	:= SE1->E1_CYCMP
	Public _nCYCMJ   	:= SE1->E1_CYCMJ
	Public _nCYCMFP  	:= SE1->E1_CYCMFP
	Public _nCYCMFJ  	:= SE1->E1_CYCMFJ
EndIf	

RecLock("SE5",.F.)
SE5->E5_CYACRES	:= (SE5->E5_VLJUROS - SE1->E1_JUROS)
SE5->E5_CYCMP 	:= _nCYCMP
SE5->E5_CYCMJ 	:= _nCYCMJ
SE5->E5_CYCMFP 	:= _nCYCMFP
SE5->E5_CYCMFJ 	:= _nCYCMFJ
SE5->E5_CYCMATR	:= SE1->E1_CYCMATR
SE5->E5_CYPRINC	:= _nCYPRINC
SE5->E5_CYPRICE	:= _nCYPRICE
SE5->(MsUnLock())

_cPrefixo	:= 	SE1->E1_PREFIXO
_cNumTit	:=	SE1->E1_NUM
_cParcela   :=	SE1->E1_PARCELA

If !Empty(SE1->E1_CYPART)  // Verificar se sera esse campo para verificar se eh ou nao contrato de venda
	
	LEB->(DbSetOrder(2))	// CONTRATOS - CABECALHO
	LEB->(DbSeek(xFilial("LEB") + _cNumTit ))
	
	LEC->(dbSetOrder(1))	// CONTRATO - ITENS
	LEC->(DbSeek(xFilial("LEC") + LEB->LEB_PROPOS ))
	Do While LEB->LEB_PROPOS == LEC->LEC_PROPOS
		
		_cCod	:=	LEC->LEC_IMOVEL
		_nValor	:=	SE1->E1_VALLIQ  * ( LEC->LEC_PESO / 100 )
		
		LE8->(DbSetOrder(1))	// IMOVEIS
		LE8->(DbSeek(xFilial("LE8") + _cCod ))
		
		LE7->(dbSeek(xFilial("LE7") + LE8->LE8_PARTRE )) // Participantes.
		Do While LE8->LE8_PARTRE == LE7->LE7_GRUPO
			_nValRat	:=	_nValor * (LE7->LE7_PARTIC / 100 )
			_lEmpresa	:=	.F.

			SA2->(dbSetOrder(1))			// Cadastro de Fornecedores.
			SA2->(DbSeek(xFilial("SA2") + LE7->LE7_COD + LE7->LE7_LOJA ))
			aParcela	:=	Condicao(_nValRat,SA2->A2_COND,,dDataBase)
			
			// BUSCA A ULTIMA PARCELA
			_cQry := "SELECT MAX(E2_PARCELA) NPARC"
			_cQry += " FROM "+RetSqlName("SE2")+" E2"
			_cQry += " WHERE E2.E2_PREFIXO = '"+SE1->E1_PREFIXO+"'"
			_cQry += " AND E2.E2_NUM = 'PGTOGR'"
			_cQry += " AND E2.D_E_L_E_T_ <> '*' AND E2.E2_MSFIL = '"+xFilial("LEB")+"'"
			_cQry := ChangeQuery(_cQry)

			DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
			TRB2->(DbGoTop())
			_nNewParc := Strzero((Val(TRB2->NPARC)+1),3)
			TRB2->(DbCloseArea())
			
			lMsErroAuto := .F.
			
			// VERIFICA SE EXISTE O TIPO DE TITULO
			SX5->(DbSetOrder(1))	
			If !SX5->(DbSeek(xfilial("SX5")+"05"+SE1->E1_TIPO))		
				_cX5_DESCRI := "A DEFINIR"
		
				SX5->(DbSetOrder(1))	
				If SX5->(DbSeek(xfilial("SX5")+"24"+SE1->E1_TIPO))
			          _cX5_DESCRI := SX5->X5_DESCRI
				EndIf
		
			    Reclock("SX5",.T.)
			    SX5->X5_FILIAL := xfilial("SX5")
				SX5->X5_TABELA := "05"
				SX5->X5_CHAVE  := SE1->E1_TIPO
				SX5->X5_DESCRI := _cX5_DESCRI
				SX5->(MsUnlock())
			EndIf			
				
			aCampos := {{"E2_FILIAL" 	,xFilial("SE2")		,Nil},;
						{"E2_PREFIXO"	,SE1->E1_PREFIXO	,Nil},;
						{"E2_NUM"		,"PGTOGR"			,Nil},;
						{"E2_PARCELA"	,_nNewParc			,Nil},;
						{"E2_TIPO"		,SE1->E1_TIPO		,Nil},;
						{"E2_NATUREZ"	,SE1->E1_NATUREZ	,Nil},;
						{"E2_FORNECE"	,LE7->LE7_COD		,Nil},;
						{"E2_LOJA"		,LE7->LE7_LOJA		,Nil},;
						{"E2_NOMFOR"	,SA2->A2_NREDUZ		,Nil},;	
						{"E2_EMISSAO"	,dDataBase			,Nil},;
						{"E2_VENCTO"	,aParcela[1,1]		,Nil},;
						{"E2_VENCREA"	,DataValida(aParcela[1,1]),Nil},;
						{"E2_VALOR"		,aParcela[1,2]		,Nil},;
						{"E2_HIST"		,SE1->E1_PREFIXO+" "+ SE1->E1_NUM+" "+ SE1->E1_PARCELA,Nil},;
						{"E2_CYNUM"		,SE1->E1_NUM		,Nil},;
						{"E2_CYPARC"	,SE1->E1_PARCELA	,Nil},;
						{"E2_CYSEQUE"	,SE5->E5_SEQ		,Nil}}
			
			MsExecAuto({|x|FINA050(x)},aCampos)
		
			If lMsErroAuto 
				Alert("Erro ao Gerar parcela no Contas a Pagar! (Pref/Num/Parc: " + SE1->E1_PREFIXO + "/" + _cNumTit + "/" + _nNewParc + ")") 	
				MostraErro()
			EndIf

			LE7->(DbSkip())
		EndDo
		
		LEC->(DbSkip())
	EndDo
	RestArea(_aArea)

	RecLock("SE1",.F.)
	SE1->E1_CYSEQUE	:=	SE2->E2_CYSEQUE
	MsUnLock()

EndIf

// Verifica se n existem mais parcelas em aberto para encerrar o contrato
// ou gerar parcela de residuo
LF8->(DbSetOrder(1))
LE8->(DbSetOrder(1))

dbSelectArea("LEB")  // CONTRATOS - CABECALHO
dbSetOrder(2)
dbSeek(xFilial("LEB") + _cNumTit )

// Atualiza Status do Z7
dbSelectArea("LF7")  // PARCELAS DO CONTRATO 
dbSetOrder(2)
If dbSeek(xFilial("LF7") + _cPrefixo + LEB->LEB_PROPOS + _cParcela)
	If LF7->LF7_STATUS <> "R" .AND. LF7->LF7_STATUS <> "FR" .AND. LF7->LF7_STATUS <> "D" .AND. LF7->LF7_STATUS <> "FD"
		RecLock("LF7",.F.)
		LF7->LF7_STATUS := "F"
		LF7->(MsUnLock())

		If LF7->LF7_ORIGEM != "R" .And. LF8->(DbSeek(xFilial("LF8")+LF7->LF7_PROPOS+Left(LF7->LF7_CNDPAG,2)))
			lResid := LF8->LF8_RESIDU == "S"
			aVetCus := T_GetCusPro(LEB->LEB_PROPOS)
			For nI := 1 To Len(aVetCus)
				LE8->(DbSeek(xFilial("LE8")+aVetCus[nI,1]))
				RecLock("LE8",.F.)
				If lCstOrc
					LE8->LE8_CSTORC -= LE8->LE8_CUSTO * ((LF8->LF8_PERCEN / LF8->LF8_QTDPAR) / 100) * nBxParc2
				Else
					LE8->LE8_SLDCST -= LE8->LE8_CUSTO * ((LF8->LF8_PERCEN / LF8->LF8_QTDPAR) / 100) * nBxParc2
				EndIf
				If !Empty(LF8->LF8_INDICE)
					LE8->LE8_CMSCST -= LE8->LE8_CMTCST * ((LF8->LF8_PERCEN / LF8->LF8_QTDPAR) / 100) * nBxParc2
				EndIf
				MsUnLock()
				RecLock("LFA",.T.)
				LFA->LFA_FILIAL := xFilial("LFA")
				LFA->LFA_DATA   := dDataBase
				LFA->LFA_IMOVEL := aVetCus[nI,1]
				LFA->LFA_BASE   := LE8->LE8_CUSTO
				LFA->LFA_CUSTO  := LE8->LE8_CUSTO * ((LF8->LF8_PERCEN / LF8->LF8_QTDPAR) / 100) * nBxParc2
				LFA->LFA_DTMOVM := dDataBase
				LFA->LFA_FORNEC := LEB->LEB_CONTRA
				LFA->LFA_LOJAFO := Left(LF7->LF7_CNDPAG,2)
				LFA->LFA_TIPO   := "BX"+_cParcela
				MsUnLock()
			Next
		EndIf

	EndIf
EndIf

// Gera movimentacao de residuo quando antecipação de parcela
If lResid .And. Left(DtoS(SE1->E1_VENCREA),6) > Left(DtoS(SE1->E1_BAIXA),6)
	nSal01 := LF8->LF8_RESACU
	nSal02 := LF8->LF8_RESACP
	nSal03 := LF8->LF8_RESACJ
	dDatCM := LF8->LF8_DTCORR
	
	T_MovResiduo(SE1->E1_CYCCMP+SE1->E1_CYCCMJ,SE1->E1_CYCCMP,SE1->E1_CYCCMJ,nSal01 + SE1->E1_CYCCMP+SE1->E1_CYCCMJ, nSal02 + SE1->E1_CYCCMP,;
	 nSal03 + SE1->E1_CYCCMJ,0,0,0,SE1->E1_NUM,SE1->E1_PARCELA,dDatCM,LF8->LF8_TIPO,LF8->LF8_INDICE,0,LF8->LF8_SEQ)
	
	RecLock("LF8",.F.)
	LF8->LF8_RESACU	+= SE1->E1_CYCCMP+SE1->E1_CYCCMJ
	LF8->LF8_RESACP	+= SE1->E1_CYCCMP
	LF8->LF8_RESACJ	+= SE1->E1_CYCCMJ
	LF8->LF8_RESTOT	+= SE1->E1_CYCCMP+SE1->E1_CYCCMJ
	LF8->LF8_RESTTP	+= SE1->E1_CYCCMP
	LF8->LF8_RESTTJ	+= SE1->E1_CYCCMJ
	MsUnLock()
EndIf

//Apropriação de juros
LFD->(DbSetOrder(1))
LFD->(DbSeek(xFilial("LFD")+LF8->LF8_TIPO))
If Empty(SE1->E1_CYDTJAA) .And. LF7->LF7_ORIGEM != "R"
	T_AproJurMes(StrZero(Month(dDataBase),2),StrZero(Year(dDataBase),4),SE1->(RecNo()),LF8->(RecNo()),LFD->LFD_INTERV,,.T.)
EndIf

If T_FlagFecha(LEB->LEB_PROPOS, LEB->LEB_CONTRA, .T.)
   T_StatusProposta(LEB->LEB_PROPOS,"5")
Endif   

Return()
