#include 'totvs.ch'
#include 'protheus.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSDIOPSPL

Rotina criada para disparar as integrações do SIGAPLS com os Quadros da DIOPS da Central de Obrigações

@author Henrique Brugugnoli
@since 15/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSDIOPSPL()
	Local oBrw		:= ""
	Local aQuadros	:= RetornaQuadros()
	Local cTitulo	:= "Parâmetros Geração DIOPS"
	Local oDlg
	

	If ( Pergunte('PLSCEDIOPS',.T.,cTitulo) )
	
		oOk 	:= LoadBitmap(GetResources(), "LBOK")
		oCancel := LoadBitmap(GetResources(), "LBNO")

		DEFINE MSDIALOG oDlg FROM 0,0 TO 340,640 PIXEL TITLE "Selecionar Quadros DIOPS"
	
		oBrw := TCBrowse():New( 01,01,320,147 ,,{"","Descrição"},{2,50},oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
		oBrw:SetArray(aQuadros)
		oBrw:bLine := {|| {iIf(aQuadros[oBrw:nAt,1],oOk,oCancel),aQuadros[oBrw:nAt,3]}}
		oBrw:bLDblClick := {|| aQuadros[oBrw:nAt,1] := If(aQuadros[oBrw:nAt,1],.F.,.T.) }
	
		TButton():New(151,220, "Sair"		,,{|| oDlg:End() } , 040, 010 ,,,,.T.)
		TButton():New(151,270, "Exportar"	,,{|| impDIOPS( @aQuadros ) } , 040, 010 ,,,,.T.)
	
		ACTIVATE MSDIALOG oDlg CENTERED
	
	EndIf

Return


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetornaQuadros

Rotina criada para retornar a lista de quadros para o browse 

@author timoteo.bega
@since 15/12/2017
/*/
//--------------------------------------------------------------------------------------------------

Static Function RetornaQuadros()
	Local aQuadros	:= {}
	Local aAuxQua	:= getQuadrosDiops()
	Local nFor		:= 0

	For nFor := 1 TO Len(aAuxQua)
		If !Empty(aAuxQua[nFor,3])
			aAdd(aQuadros,{.F.,aAuxQua[nFor,1],aAuxQua[nFor,2],aAuxQua[nFor,3]})
		EndIf
	Next nFor

Return aQuadros

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} impDIOPS

Função criada para executar as funções quadro a quadro que importa a DIOPS para Central

@author Henrique Brugugnoli
@since 15/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function impDIOPS( aQuadros )
	Local oBrwProc
	Local oDlg2
	Local nx		:= 0
	Local nPos		:= 0
	Local aQdrProc	:= {}

	If ( Empty( MV_PAR01 ) )
		msgInfo("Por favor, informar o trimestre de referência para processamento.")
	Else

		If ( Empty( MV_PAR02 ) )
			msgInfo("Por favor, informar o ano de referência para processamento.")
		Else
		
			nPos := ascan( aQuadros, {|x| x[1] } )
		
			If ( nPos <= 0 )
				msgInfo( "Selecione algum quadro para processar a geração do DIOPS." )
			Else
		
				For nx := 1 to len(aQuadros)
				
					If ( aQuadros[nx,1] .And. !Empty(aQuadros[nx,4]))
						aAdd(aQdrProc,{'0',aQuadros[nx,3],aQuadros[nx,4],"Aguardando processamento...",aQuadros[nx,2]})
					EndIf
				
				Next nx
		
				oSim  	:= LoadBitmap(GetResources(), "BR_VERDE")
				oNao  	:= LoadBitmap(GetResources(), "BR_VERMELHO")
				oTalvez	:= LoadBitmap(GetResources(), "BR_AMARELO") 
			
				DEFINE MSDIALOG oDlg2 FROM 0,0 TO 340,640 PIXEL TITLE "Geração DIOPS"
			
				oBrwProc := TCBrowse():New( 01,01,320,147 ,,{"","Quadro","Observação"},{2,70,70},oDlg2,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
				oBrwProc:SetArray(aQdrProc)
				oBrwProc:bLine := {|| {IIf(aQdrProc[oBrwProc:nAt,1]=='0',oTalvez, IIf(aQdrProc[oBrwProc:nAt,1]=='1',oSim,oNao)), aQdrProc[oBrwProc:nAt,2], aQdrProc[oBrwProc:nAt,4]}}
			
				TButton():New(151,220, "Sair"		,,{|| oDlg2:End() } , 040, 010 ,,,,.T.)
				TButton():New(151,270, "Confirmar"	,,{|| plsProcDiops( @aQdrProc, MV_PAR01, MV_PAR02, oBrwProc ),	oDlg2:Refresh() } , 040, 010 ,,,,.T.)

				ACTIVATE MSDIALOG oDlg2 CENTERED
		
			EndIf
	
		EndIf
	
	EndIf
	
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} plsProcDiops

Função criada para executar a importação de todos os quadros marcados no browse

@author Henrique Brugugnoli
@since 15/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function plsProcDiops( aQdrProc, cTrimestre, cAno, oBrwProc )

	Local nX
	Local cMsg		:= ''
	Local aRotProc	:= {}
	Private aErroDIOPS := {}

	For nX := 1 to len(aQdrProc)
			
		If aQdrProc[nX][1] == '1'  
			aAdd( aRotProc, aQdrProc[nX][2] )	
			Loop
		EndIf
		
		MsgRun( "Processando " + aQdrProc[nX][2], "DIOPS", {|| controlProc( aQdrProc[nX][3], cTrimestre, cAno ) } )

		If ( nPos := aScan(aErroDIOPS, aQdrProc[nX][3]) ) > 0
			aQdrProc[nX][1] := '2' 		// Falhou
			aQdrProc[nX][4] := 'Erros encontrados na execução da rotina.'
		Else			
			aQdrProc[nX][1] := '1' 		// Funcionou
			aQdrProc[nX][4] := 'Rotina executada com sucesso.'  
		EndIf

		oBrwProc:Refresh()

		// Se processou o quadro Balancete ('1') e não passou
		If aQdrProc[nX][5] == '1' .and. aQdrProc[nX][1] == '2' 
			MsgAlert( "Balancete não foi processado corretamente, a importação dos demais quadros será abortada.", "DIOPS" )	
			Exit
		EndIf

	Next nX
	
	// Se rotinas já foram processadas e continuam solicitando execução, avisa na tela.
	If Len(aRotProc) > 0
		cMsg := "Rotina(s) : "  + CHR(13)	
		For nX := 1 to Len(aRotProc)
			cMsg += aQdrProc[nX][2] + CHR(13)	
		Next	
		cMsg += " já processada(s). "
		MsgAlert( cMsg, "DIOPS" )
	EndIf
	oBrwProc:Refresh()
	
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} controlProc

Função faz o controle de execução por semaforo para os quadros em execução

@author Henrique Brugugnoli
@since 15/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function controlProc( cProc, cTrimestre, cAno )
	Local nHdl	:= 0
	Local lRet	:= .F.
	Local cLock	:= cProc + ".lck"

	nHdl := semafControl( cLock, .F. )

	cProc := allTrim(cProc)+"('"+cTrimestre+"','"+cAno+"')"

	lRet	:= &cProc
	
	If !lRet
		aAdd( aErroDIOPS, cProc )
	EndIf

	semafControl( cLock, .T., nHdl )

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} semafControl

Faz controle de execucao do semaForo

@author henrique.souza
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function semafControl( cLock, lLibera, nHdl )
	Default cLock		:= ""
	Default lLibera		:= .F.
	Default nHdl		:= 0

	makeDir(GetPathSemaForo())

	If ( lLibera )
		fClose( nHdl )
	Else

		If file(cLock)
			nHdl := fOpen(cLock,16)
		Else
			nHdl := fCreate(cLock)
		EndIf

	EndIf

Return nHdl
