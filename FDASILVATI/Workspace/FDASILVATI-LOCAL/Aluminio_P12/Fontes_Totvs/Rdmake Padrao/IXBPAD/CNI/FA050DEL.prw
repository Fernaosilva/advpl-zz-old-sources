#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA050DEL  ºAutor  ³Adriano Luis Brandaoº Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para validar e excluir titulo de imposto RPA         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP - CNI                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function FA050DEL()
Local _lRet 	:= .t.
Local _aArea 	:= GetArea()
Local _aAreaSE2 := SE2->(GetArea())
Local _aAreaSED := SED->(GetArea())
Local _aTitulo	:= {}
Local _nRecSE2	:= 0
Local _cIDRPA 	:= ""        
Local lPrjCni := FindFunction("ValidaCNI") .And. ValidaCNI()
Local cAliasNw := "SE6_TMP"              
Local cQuery
Private lMsErroAuto := .F.

// Verifica se o titulo esta amarrado em rateios
If !lF050Auto .and. !Empty(SE2->E2_XMUTUO)
	ApMsgStop("Este título está amarrado ao rateio "+SE2->E2_XMUTUO+" e não poderá ser excluído!","Verifique")
	Return .f.
EndIf

If !Empty(SE2->E2_XIDRPA)
	ApMsgStop("Para exclusão deste título é necessário excluir o documento principal. Verifique !","Verifique")
	_lRet := .f.
EndIf


If lPrjCni
	dbSelectArea('SE2')
                            
	cQuery := "Select E6_NUM  FROM " + RetSqlName("SE6")  + " WHERE E6_NUM = '" + SE2->E2_NUM + "' AND E6_PREFIXO = '" + SE2->E2_PREFIXO + "'  "
	cQuery :=  cQuery + " AND E6_FILIAL = '" + SE2->E2_FILIAL + "' AND D_E_L_E_T_ <> '*' "

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNw,.F.,.T.)                  
       

	if (cAliasNw)->( !eof() )
		Alert("O Título foi criado pelo processo de Transferência! Efetuar o estorno desta Transferência!")         
		_lRet := .F.
	End              

	(cAliasNw)->( dbCloseArea() )
EndIf

If _lRet
	If Alltrim(SE2->E2_TIPO) == "RPA"
		SE2->(DbOrderNickName("SISE201"))
		//
		// Busca titulo de impostos RPA customizado para exclui-lo.
		//
		_nRecno := SE2->(Recno())
		If SE2->(DbSeek(xFilial("SE2")+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA))
			// Limpa flag, senao nao consegue excluir.
			_nRecSE2	:= SE2->(Recno())
			_cIDRPA 	:= SE2->E2_XIDRPA
			RecLock("SE2",.F.)
			SE2->E2_XIDRPA	:= ""
			SE2->(MsUnLock())
			
			_aTitulo := { 	{"E2_PREFIXO"	, SE2->E2_PREFIXO	,	Nil},;
			{"E2_NUM"		, SE2->E2_NUM		, 	Nil},;
			{"E2_PARCELA"	, SE2->E2_PARCELA	,	Nil},;
			{"E2_TIPO"		, SE2->E2_TIPO		, 	Nil},;
			{"E2_NATUREZ"	, SE2->E2_NATUREZA	,	Nil},;
			{"E2_FORNECE"	, SE2->E2_FORNECE	,   Nil},;
			{"E2_LOJA"		, SE2->E2_LOJA		,	Nil},;
			{"E2_MOEDA"		, SE2->E2_MOEDA		,	NIL}}
			
			lMsErroAuto := .F.
			MSExecAuto({|x,y,z| FINA050(x,y,z)},_aTitulo,,5)
			
			If lMsErroAuto
				// se ocorre erro na exclusao do imposto, retorna campo do titulo original, que foi limpo.
				SE2->(DbGoTo(_nRecSE2))
				RecLock("SE2",.f.)
				SE2->E2_XIDRPA := _cIDRPA
				MostraErro()
				_lRet := .f.
			EndIf
			// volta posição atual
			SE2->(dbGoTo(_nRecno))
			
			cPrefixo  := SE2->E2_PREFIXO
			cNum	  := SE2->E2_NUM
			cParcela  := SE2->E2_PARCELA
			cNatureza := SE2->E2_NATUREZ
			cFornece  := SE2->E2_FORNECE
			cTipo 	  := SE2->E2_TIPO
			cParcIr	  := SE2->E2_PARCIR
			cParcIss  := SE2->E2_PARCISS
			cParcInss := SE2->E2_PARCINS
			cParcSEST := SE2->E2_PARCSES
			nIss	  := SE2->E2_ISS
			nInss	  := SE2->E2_INSS
			nSEST	  := SE2->E2_SEST			
			nPis	  := SE2->E2_PIS
			nCofins	  := SE2->E2_COFINS
			nCsll	  := SE2->E2_CSLL
			cParcPis  := SE2->E2_PARCPIS
			cParcCof  := SE2->E2_PARCCOF
			cParcCsll := SE2->E2_PARCSLL
			
		EndIf
	EndIf
EndIf            

RestArea(_aAreaSE2)
RestArea(_aAreaSED)
RestArea(_aArea)
Return(_lRet)
