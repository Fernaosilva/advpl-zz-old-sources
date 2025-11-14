#include "protheus.ch"
#include "bpmprocinc.ch"
#include "bpmsubproc.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMSHSUBPROCบAutor  ณMarcello            บFecha ณ 10/04/2007  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                 บฑฑ
ฑฑบ          ณAtividade/Sub-Processo                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShSubProc From BPMShape	
	Method New(oDocument,cImagem,cShape)
	Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura)
	Method GrvShape()
	Method ExcShape()
	Method VerShape()
	Method Recursividade()
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShSubProc
:New(oDocument,cImagem,cShape)

	::cTipo    := "01"
	::cSubTipo := "01000"
	::cTitTipo := "SUBPROCESSO"
	::cShape   := cShape
Return

Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura) Class BPMShSubProc
Return(Nil)

Method GrvShape() Class BPMShSubProc
	Local aArea    := {}
	Local cFilIPJ  := ""
	Local cProc    := ""
	Local cVersao  := ""
	Local cProcAnt := ""
	Local cVerAnt  := ""
	Local cQuery   := ""
	Local cAliasIP4 := ""

	cFilIPJ  := xFilial("IPJ")
	cProc    := Padr(::RetValProp("PROC"),TamSX3("IPJ_PRCPAI")[1])
	cProcAnt := Padr(::RetVAntProp("PROC"),TamSX3("IPJ_PRCPAI")[1])
	If cProc <> cProcAnt
		aArea := GetArea()
		cQuery := "select IP4_VRPROC,IP4_SATUS from " + RetSQLName("IP4")
		cQuery += " where IP4_FILIAL = '" + xFilial("IP4") + "'"
		cQuery += " and IP4_PROC = '" + cProc + "'"
		cQuery += " and IP4_SATUS <> '" + BPM_PROC_STAT_INATIVO + "'"
		cQuery += " and D_E_L_E_T_= ''"
		cQuery += " order by IP4_SATUS desc"
		cQuery := ChangeQuery(cQuery)
		cAliasIP4 := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP4,.F.,.T.)
		DbSelectArea(cAliasIP4)
		cVersao := (cAliasIP4)->IP4_VRPROC
		DbCloseArea()
		If !(IPJ->(DbSeek(cFilIPJ + ::cProc + ::cVersao + cProcAnt + cVerAnt)))
			RecLock("IPJ",.T.)
			Replace IPJ->IPJ_FILIAL With cFilIPJ
			Replace IPJ->IPJ_PRCPAI With ::cProc
			Replace IPJ->IPJ_VERPAI With ::cVersao
		Else
			RecLock("IPJ",.F.)
		Endif
		If Empty(cProc)
			IPJ->(DbDelete())
		Else
			Replace IPJ->IPJ_PRCFIL With cProc
			Replace IPJ->IPJ_VERFIL With cVersao
		Endif
		IPJ->(MsUnLock())
		IPJ->(DbCommit())
		RestArea(aArea)
	Endif
Return(Nil)

Method ExcShape() Class BPMShSubProc
	Local aArea   := {}
	Local cFilIPJ := ""
	Local cProc   := ""

	cFilIPJ := xFilial("IPJ")
	cProc   := AllTrim(::RetValProp("PROC"))
	IPJ->(DbSetORder(1))
	If (IPJ->(DbSeek(cFilIPJ + ::cProc + ::cVersao + cProc)))
		aArea := GetArea()
		RecLock("IPJ",.F.)
		IPJ->(DbDelete())
		IPJ->(MsUnLock())
		RestArea(aArea)
	Endif
Return(Nil)

Method VerShape() Class BPMShSubProc
	Local aArea     := {}
	Local aMsg      := {}
	Local cMsg      := ""
	Local cTit      := ""
	Local cProc     := ""
	Local cQuery    := ""
	Local cAliasIP4 := ""
	Local nProcs    := 0
	
	cProc := ::RetValProp("PROC")
	cTit := AllTrim(::cText)
	If Empty(cTit)
		cTit := AllTrim(::cTitTipo)
	Endif
	If Empty(cProc)
		Aadd(aMsg,{::nID,cTit,STR0001,2}) //"Nใo foi informado o c๓digo do processo."
	Else
		If cProc == ::oDoc:cProc
			Aadd(aMsg,{::nID,cTit,STR0002 + cProc + ").",3}) //"O c๓digo do sub-processo ้ o mesmo do processo principal ("
		Else
			aArea  := GetArea()
			cQuery := "select count(*) as NPROCS from " + RetSQLName("IP4")
			cQuery += " where IP4_FILIAL = '" + xFilial("IP4") + "'"
			cQuery += " and IP4_PROC = '" + cProc + "'"
			cQuery += " and IP4_SATUS <> '" + BPM_PROC_STAT_INATIVO + "'"
			cQuery += " and D_E_L_E_T_ = ''"
			cQuery := ChangeQuery(cQuery)
			cAliasIP4 := GetNextAlias()
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP4,.F.,.T.)
			DbSelectArea(cAliasIP4)
			nProcs := (cAliasIP4)->NPROCS
			DbCloseArea()
			RestArea(aArea)
			If nProcs == 0
				Aadd(aMsg,{::nID,cTit,STR0003 + cProc + STR0004,2}) //"O processo "###" nใo existe ou estแ inativo."
			Else
				cSeq := ::Recursividade(cProc) 
				If !Empty(cSeq)
					cMsg := "A escolha do processo " + cProc + " provoca recursividade na chamada dos sub-processos:" + CRLF
					Aadd(aMsg,{::nID,cTit,STR0005 + "  " + cSeq,BPM_PROC_ERRO_CRITICO})		//'Processos  "em looping"'
				Endif
			Endif
		Endif
	Endif
Return(aMsg)
/**/
Method Recursividade(cProc) Class BPMShSubProc
	Local cQuery  := ""
	Local cAlias  := ""
	Local cFilIPJ := ""
	Local cSeq    := ""
	Local nPai    := 0
	Local nPos    := 0
	Local lRet    := .F.
	Local aArea   := {}
	Local aFila   := {}
	Local aSProc  := {}
	Local aSeq    := {}
	
	If !Empty(cProc)
		Aadd(aFila,{cProc,0})
	Endif
	aArea := GetArea()
	cFilIPJ := xFilial("IPJ")
	While (nPai < Len(aFila)) .And. !lRet
		nPai++
		cQuery := "select IPJ_PRCFIL from " + RetSQLName("IPJ")
		cQuery += " where IPJ_FILIAL = '" + cFilIPJ + "'"
		cQuery += " and IPJ_PRCPAI = '" + aFila[nPai,1] + "'"
		cQuery += " and D_E_L_E_T_=''"
		cAlias := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		DbSelectArea(cAlias)
		aSProc := {}
		While !((cAlias)->(Eof()))
			Aadd(aSProc,(cAlias)->IPJ_PRCFIL)
			(cAlias)->(DbSkip())
		Enddo
		DbSelectArea(cAlias)
		DbCloseArea()
		nPos := Ascan(aSProc,::oDoc:cProc)
		If nPos > 0
			lRet := .T.
			aSeq := {}
			Aadd(aSeq,"#" + cProc + "#")
			Aadd(aSeq,aSProc[nPos])
			While nPai <> 0
				Aadd(aSeq,aFila[nPai,1])
				nPai := aFila[nPai,2]
			Enddo
			For nPos := Len(aSeq) To 1 Step -1
				If aSeq[nPos] == cProc
					cSeq += "#" + aSeq[nPos] + "#"
				Else
					If aSeq[nPos] == ::oDoc:cProc
						cSeq += aSeq[nPos] + " (" + STR0006 + ")"		//processo atual
					Else
						cSeq += aSeq[nPos]
					Endif
				Endif
				cSeq += If(nPos > 1," - ","")
			Next
		Else
			For nPos := 1 To Len(aSProc)
				Aadd(aFila,{aSProc[nPos],nPai})
			Next
		Endif
	Enddo
	RestArea(aArea)
Return(cSeq)

//--Icone Atividade/Tarefa --
Class BPMIcSubProc From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcSubProc
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIcSubProc
	Local oShape
	
	oShape := BPMShSubProc():New(oDocument,::cImagem,::cShape)
	oShape:nID   := oDocument:GerIDSh()
	oShape:nIDObj:= oShape:nID
	oShape:cText := "ID " + Alltrim(Str(oShape:nID))
	oShape:AltValProp("TITULO",oShape:cText,.F.)
	oShape:Update()
Return oShape

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShSubProcFLXบAutor  ณMarcello            บFecha ณ 10/04/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                    บฑฑ
ฑฑบ          ณatividade/sub-processo                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Execucao do fluxo                                         บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShSubProcFlx From BPMShapeFlx
	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
	Method Executar(oAtiv)
EndClass

Method New(cProc,cVersao,cAtividade) Class BPMShSubProcFlx
	::NewShFlx(cProc,cVersao,cAtividade)
	::cTipo    := "01"
	::cSubTipo := "01000"
	::cTitTipo := "SUBPROCESSO"
Return

Method Executar() Class BPMShSubProcFlx
	Local aArea
	Local cFindKey, cProcModel, cQuery, cAliasIP4
	
	cFindKey := xFilial( "IPA" )
	cFindKey += ::getActivity():getProcModel():getID()
	cFindKey += ::getActivity():getProcModel():getVersion()
	cFindKey += ::getActivity():getId()
	cFindKey += ::getActivity():getProcess():getID()
	cFindKey += ::getActivity():getSequence()

	IPA->( dbSetOrder( 1 ) )
	
	if IPA->( dbSeek( cFindKey ) )
	
		if empty( IPA->IPA_SUBID )
		
			If !empty( cProcModel := ::RetValProp( "PROC" ) )
				//encontrando a versao atual
				aArea := GetArea()
				cQuery := "select IP4_VRPROC from " + RetSqlName("IP4")
				cQuery += " where IP4_FILIAL = '" + xFilial("IP4") + "'"
				cQuery += " and IP4_PROC = '" + cProcModel + "'"
				cQuery += " and IP4_SATUS = '" + BPM_PROC_STAT_DESENV + "'"		//versao em producao
				cQuery += " and D_E_L_E_T_=''"
				cAliasIP4 := GetNextAlias()
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TOPCONN", TCGenQry( ,, cQuery ), cAliasIP4, .F., .T. )
				dbSelectArea( cAliasIP4 )
				dbGoTop()
				
				if !eof()
					cVersion := ( cAliasIP4 )->IP4_VRPROC
				endIf
				
				dbCloseArea()
				RestArea( aArea )

				If !empty( cVersion )
		    		StartJob( ;
		    			"WFLauncher",;
		    			GetEnvServer(),;
		    			.f.,;
		    			{ "BPMJobProcess", { cEmpAnt, cFilAnt, cProcModel, cVersion, nil, cFindKey } } )
				endIf
				
			endIf
			
		else
			cFindKey := xFilial( "IPK" )
			cFindKey += IPA->IPA_SUBID
			
			IPK->( dbSetOrder( 3 ) )
			
			if IPK->( dbSeek( cFindKey ) )
			
				if IPK->IPK_STATUS == "F"
					return .T.
				endIf
				
			endIf
			
		endIf
		
		::getActivity():delSchedJob()		
		::getActivity():addSchedJob( 0, 0, 2 )
	endIf
	
Return NIL
