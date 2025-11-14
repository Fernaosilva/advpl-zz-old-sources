#include "protheus.ch"
#include "bpmshapeinc.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMSHAPEFLXºAutor  ³Marcello            ºFecha ³ 19/03/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para criacao dos shapes de um fluxo a partir do       º±±
±±º          ³id do shape dentro desse fluxo.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProc      - Codigo do processo (fluxo)                     º±±
±±º          ³ cVersao    - Versao                                         º±±
±±º          ³ cAtividade - ID atividade                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Instancia do shape correspondente a atividade               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM - Fluxo                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BPMShapeFlx(cProc,cVersao,cAtividade,cShape)
	Local oSh    := Nil
	Local aIP5   := {}
	
	If Empty(cShape)
		aIP5  := IP5->(GetArea())
		IP5->(DbSetOrder(1))
		IP5->(DbSeek(xFilial("IP5") + cProc + cVersao + cAtividade))
		cShape := IP5->IP5_SHAPE
		IP5->(RestArea(aIP5))
	Endif
	If !Empty(cShape)
	    Do Case
			Case cShape == "001"
				oSh := BPMShTarefaFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "002"
				oSh := BPMShSubProcFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "003"
				oSh := BPMShLoopingFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "005"
 				oSh := BPMShTimeOutFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "006"
				oSh := BPMShTemporFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "007"
 				oSh := BPMShMensagemFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "008"
 				oSh := BPMShXORFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "009"
				oSh := BPMShANDFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "010"
				oSh := BPMShInicioFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "011"
				oSh := BPMShFimFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "012"
				oSh := BPMShAnotacaoFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "013"
				oSh := BPMShDadoFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "014"
				oSh := BPMShRiscoFlx():New(cProc,cVersao,cAtividade)
			Case cShape == "015"
				oSh := BPMShMelhoriaFlx():New(cProc,cVersao,cAtividade)
			OtherWise
				oSh := BPMShapeFlx():New(cProc,cVersao,cAtividade)
		EndCase
	Endif
Return oSh

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMSHAPEFLXºAutor  ³Marcello            ºFecha ³ 19/03/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Classe padrao de shapes para uso nos fluxos dos processos.  º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM - Fluxo                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMShapeFlx
	Data aProps
	Data aCnxSai
	Data aCnxChg
	Data aMsgErro
	Data cTipo
	Data cSubTipo
	Data cTitTipo
	Data cProc
	Data cVersao
	Data cShape
	Data cAtividade
	Data cForm
	Data nID
	Data lErroExec
	Data lSequFlux
	Data oActivity

	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
	Method NewShFlx(cProc,cVersao,cAtividade)
	Method Free()
	Method AoEntrar()
	Method AoSair()
	Method Executar()
	Method ExecFunc(cTitulo,cFuncao)
	Method ErroExec(e)
	Method RetValProp(cProp)
	Method setActivity( oActivity )	
	Method getActivity()	
EndClass
        
Method New(cProc,cVersao,cAtividade) Class BPMShapeFlx
	::NewShFlx(cProc,cVersao,cAtividade)
Return(Self)

Method NewShFlx(cProc,cVersao,cAtividade) Class BPMShapeFlx
	Local aArea     := {}
	Local nPos      := 0
	Local cAliasIP  := ""
	Local cQuery    := ""
	
	Default cProc      := IP5->IP5_PROC
	Default cVersao    := IP5->IP5_VRPROC
	Default cAtividade := IP5->IP5_ATIVID

	If !Empty(cAtividade)
		::aProps     := {}
		::aCnxSai    := {}
		::aCnxChg    := {}
		::aMsgErro   := {}
		::cTipo      := ""
		::cSubTipo   := ""
		::cTitTipo   := ""
		::cForm      := ""
		::nID        := Val(cAtividade)
		::lErroExec  := .F.
		::lSequFlux  := .T.
		aArea        := GetArea()
	  	DbSelectArea("IP5")
		If DbSeek(xFilial("IP5") + cProc + cVersao + cAtividade)
			::cForm      := IP5->IP5_FORM
			::cShape     := IP5->IP5_SHAPE
			::cAtividade := cAtividade
			::cProc      := IP5->IP5_PROC
			::cVersao    := IP5->IP5_VRPROC
			cAliasIP := GetNextAlias()
			// Propriedades
			cQuery := "select IP7_PROPR,IP7_ITEM,IP7_TIPO,IP7_TAM,IP7_DEC"
			cQuery += " from " + RetSqlName("IP7") + " where"
			cQuery += " IP7_FILIAL = '" + xFilial("IP7") + "'"
			cQuery += " and IP7_SHAPE = '" + ::cShape + "'"
			cQuery += " and D_E_L_E_T_ = ''"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
			While (cAliasIP)->(!Eof())
				Aadd(::aProps,Array(APROP_NTAM))
				nPos := Len(::aProps)
				::aProps[nPos,APROP_ITEM] := (cAliasIP)->IP7_ITEM
				::aProps[nPos,APROP_PROP] := (cAliasIP)->IP7_PROPR
				::aProps[nPos,APROP_TIPO] := (cAliasIP)->IP7_TIPO
				::aProps[nPos,APROP_TAM]  := (cAliasIP)->IP7_TAM
				::aProps[nPos,APROP_DEC]  := (cAliasIP)->IP7_DEC
				::aProps[nPos,APROP_VAL]  := ""
				(cAliasIP)->(DbSkip())
			Enddo
			DbSelectArea(cAliasIP)
			DbCloseArea() 
			//Valores das propriedades
			cAliasIP := GetNextAlias()
			cQuery := "select IP8_ITEM,IP8_VALOR"
			cQuery += " from " + RetSqlName("IP8") + " where"
			cQuery += " IP8_FILIAL = '" + xFilial("IP8") + "'"
			cQuery += " and IP8_PROC = '" + cProc + "'"
			cQuery += " and IP8_VRPROC = '" + cVersao + "'"
			cQuery += " and IP8_ATIVID = '" + StrZero(::nID,TamSX3("IP8_ATIVID")[1]) + "'"
			cQuery += " and D_E_L_E_T_ = ''"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
			While (cAliasIP)->(!Eof())
				nPos := Ascan(::aProps,{|x| x[APROP_ITEM] == (cAliasIP)->IP8_ITEM})
				If nPos > 0			
					Do Case
						Case ::aProps[nPos,APROP_TIPO] == "2"		//Numerico
						::aProps[nPos,APROP_VAL] := Val(AllTrim((cAliasIP)->IP8_VALOR))
						Case ::aProps[nPos,APROP_TIPO] == "3"		//Logico
							::aProps[nPos,APROP_VAL] := (AllTrim((cAliasIP)->IP8_VALOR) == "1")
						Case ::aProps[nPos,APROP_TIPO] == "4"		//Data
							::aProps[nPos,APROP_VAL] := Ctod(AllTrim((cAliasIP)->IP8_VALOR))
						OtherWise
							::aProps[nPos,APROP_VAL] := Padr((cAliasIP)->IP8_VALOR,::aProps[nPos,APROP_TAM])
					EndCase
				Endif
				(cAliasIP)->(DbSkip())
			Enddo
			DbSelectArea(cAliasIP)
			DbCloseArea()
			//Conexoes
			cAliasIP := GetNextAlias()
			cQuery := "select IP9_ATIVID,IP9_PARA,IP9_COND,R_E_C_N_O_"
			cQuery += " from " + RetSqlName("IP9") + " where"
			cQuery += " IP9_FILIAL = '" + xFilial("IP9") + "'"
			cQuery += " and IP9_PROC = '" + cProc + "'"
			cQuery += " and IP9_VRPROC = '" + cVersao + "'"
			cQuery += " and (IP9_ATIVID = '" + cAtividade + "' or IP9_PARA = '" + cAtividade + "')"
			cQuery += " and D_E_L_E_T_ = ''"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
			While (cAliasIP)->(!Eof())
				If (cAliasIP)->IP9_ATIVID == cAtividade
					Aadd(::aCnxSai,{(cAliasIP)->IP9_PARA,(cAliasIP)->IP9_COND,(cAliasIP)->R_E_C_N_O_})
				Endif
				If (cAliasIP)->IP9_PARA == cAtividade
					Aadd(::aCnxChg,{(cAliasIP)->IP9_ATIVID,(cAliasIP)->IP9_COND,(cAliasIP)->R_E_C_N_O_})
				Endif
				(cAliasIP)->(DbSkip())
			Enddo
			DbSelectArea(cAliasIP)
			DbCloseArea()
		Endif
		RestArea(aArea)
		ProcessMessages()
	Endif
Return(Self)

Method Free() Class BPMShapeFlx
	::aProps   := Nil
	::aCnxSai  := Nil
	::aCnxChg  := Nil
	::aMsgErro := Nil
	self:= Nil
Return

Method RetValProp(cProp) Class BPMShapeFlx
	Local xRet := Nil
	Local nPos := 0
	
	cProp := Upper(AllTrim(cProp))
	If !Empty(cProp)
		nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == cProp})
		If nPos > 0
			xRet := ::aProps[nPos,APROP_VAL]
		Endif
	Endif
Return(xRet)

Method ExecFunc(cTitulo,cFuncao) Class BPMShapeFlx
	Local bErro     := {}
	Local xRet      := Nil
	Local cAoEntrar := "", cParams := ""
	local nPos

	cFuncao := AllTrim(cFuncao)
	::aMsgErro  := {}
	::lErroExec := .F.
	If !Empty(cFuncao)
	
		if ( nPos := At( "(", cFuncao ) ) > 0
			cParams := SubStr( cFuncao, nPos +1 )
			cFuncao := Left( cFuncao, nPos -1 )
			
			if ( nPos := Rat( ")", cParams ) ) > 0
			
				if nPos > 1
					cParams := Left( cParams, nPos -1 )
				else
					cParams := ""
				endIf
				
			endIf
			
		endIf			

		cParams := "(" + if( empty( cParams ), "", cParams + "," ) + "o )"
		cFuncao := "{|o| " + cFuncao + cParams + "}"
		cFuncao := &cFuncao
		
		xRet := Nil
		bErro := ErrorBlock({|e| Self:ErroExec(e,cTitulo)})
		Begin Sequence
			xRet := Eval( cFuncao, ::oActivity )
		End Sequence
  		ErrorBlock(bErro)
	Else
		xRet := .T.
	Endif

Return(xRet)

Method ErroExec(e,cTitulo) Class BPMShapeFlx
	Local nErro := 0
	
	nErro := e:gencode
	If nErro > 0
		::lErroExec := .T.
		::aMsgErro := {::cShape,::cAtividade,AllTrim(cTitulo),"(" + AllTrim(ProcName(2)) + "   linha: " + AllTrim(Str(ProcLine(2))) + ")" + CRLF + AllTrim(Str(nErro)) + " - " + AllTrim(e:description)}
		Break
	Endif
Return

Method AoEntrar() Class BPMShapeFlx
	Local xRet      := Nil
	Local cAoEntrar := ""
	
	cAoEntrar := ::RetValProp("AOENTRAR")
	cAoEntrar := AllTrim(cAoEntrar)
	xRet      := ::ExecFunc("AOENTRAR",cAoEntrar)
Return(xRet)

Method AoSair() Class BPMShapeFlx
	Local xRet    := Nil
	Local cAoSair := ""
	
	cAoSair := ::RetValProp("AOSAIR")
	cAoSair := AllTrim(cAoSair)
	xRet    := ::ExecFunc("AOSAIR",cAoSair)
Return(xRet)

Method Executar() Class BPMShapeFlx
Return(.T.)  

Method setActivity( oActivity ) Class BPMShapeFlx
	::oActivity := oActivity
return 

Method getActivity() Class BPMShapeFlx
return ::oActivity
