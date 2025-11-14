#Include 'Protheus.ch'
#Include 'GTPA140A.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} GTPA140A
Planilha de Custos, acionada na Proposta Comercial
Carrega todos os custos com formula igual a SIM para
a planilha de cálculo.

@author Gestão de Transporte de Passageiros
@since 02/10/2014
@version 12
/*/
//-------------------------------------------------------------------
Function GTPA140A(oView)

Local oModel 			:= NIl  
Local oGridCusto 		:= Nil
Local cPlanilha		:= ""
Local oFWLayer		:= Nil
Local oDlg           := Nil                     
Local oWinPlanilha	:= Nil
Local oFWUIWorkSheet	:= Nil
Local cFile 			:= ''
Local aCelulasBlock	:= {'A1', 'B1', 'C1','D1', 'E1', 'F1'}
Local aCampos 		:= { "GIO_ITEM", "GIO_CUSTO", "GIO_DCUSTO", "GIO_QUANT", "GIO_CUSUNI", "GIO_VALTOT" }
Local nLen	 			:= Len(aCampos)
Local aTitCpos 		:= {} 							
Local bSalvar 		:= {|| oFWUIWorkSheet:Save(cGetFile( , STR0006 )) } //"Salvar Como..."
Local bAbrir 			:= {|| cFile := cGetFile(STR0007,STR0008,,,.T.,) , IF(!Empty(cFile), oFWUIWorkSheet:Load(cFile),nil )  } //"Todos os arquivos|*.*" # "Escolha o arquivo"
Local cRef				:= ""
Local cCellName		:= ""
Local nLinPlani		:= 0
Local nLen2			:= 0
Local nQtdCusto		:= 0
Local nX				:= 0
Local lRet				:= .T.

Private cCadastro		:= STR0001

//-------------------------------------------------+
// Recupera Modelo Ativa - Aba Custos da Prosposta |
//-------------------------------------------------+
oModel 	:= FwModelActive() 
oGridCusto	:= oModel:GetModel('GIOCUSTOS')
cPlanilha	:= oModel:GetModel('ADYMASTER'):GetValue("ADY_PCALC") 

//--------------------------------------------------------+
// Recupera Quantidade de Custos definidos na grid Custos |
//--------------------------------------------------------+
If oGridCusto <> Nil 
	For nX := 1 To oGridCusto:Length()
		oGridCusto:GoLine(nX)	
		If oGridCusto:GetValue("GIO_FORMUL",nX) == "1"
			nQtdCusto++
		EndIf 
	Next
	//-- Verifica se os custos serão calculados via planilha de custos (Campo Formula)
	If nQtdCusto < 1
		Help( ,, "GTPA140A",, STR0002, 1, 0 ) // "Apenas custos com Formula igual a SIM estão disponiveis para cálculo."
		lRet := .F.
	EndIf
Else
	lRet := .F.	
EndIf

If lRet

	For nX := 1 To nLen
		Aadd(aTitCpos, RetTitle(aCampos[nX]) )
	Next 
	
	//-----------------------------------------------------+
	// Carrega as celulas que serão Bloqueadas na planilha |
	//-----------------------------------------------------+
	For nX := 1 To nQtdCusto
		cRef := Alltrim(Str(nX+1))
		Aadd(aCelulasBlock, 'A'+cRef)
		Aadd(aCelulasBlock, 'B'+cRef)
		Aadd(aCelulasBlock, 'C'+cRef)
		Aadd(aCelulasBlock, 'D'+cRef)
		Aadd(aCelulasBlock, 'E'+cRef)
	    //-- Carrega Celula (Vlr. Total) apenas na visualização
		If oModel:GetOperation() <> 3 .And. oModel:GetOperation() <> 4
			Aadd(aCelulasBlock, 'F'+cRef)
		Endif
	Next	
							
	DEFINE DIALOG oDlg FROM 0,0 TO 800,1000 PIXEL STYLE nOr(WS_VISIBLE,WS_POPUP) TITLE STR0001 // "Planilha de Cálculo"
	
	//---------------------------------------
	// AUXILIARES , containers, botoes, etc
	//---------------------------------------
	oFWLayer := FWLayer():New()
	oFWLayer:init( oDlg, .F., .T.)
	oFWLayer:addCollumn( "Col01", 100, .T. )
	oFWLayer:addWindow( "Col01", "Win02", "Planilha", 100,.T., .T., {|| Nil } )
	
	oWinPlanilha := oFWLayer:getWinPanel( "Col01", "Win02" )
	
	oFWUIWorkSheet := FWUIWorkSheet():New(oWinPlanilha,, nQtdCusto + 1 /*20*/ ,10)
	
	//-- Bloqueia celulas	
	oFWUIWorkSheet:SetCellsBlock(aCelulasBlock, .F.)
	
	// Carrega a planilha salva na tabela ADY
	If !Empty(cPlanilha) .And. .F.
		
	Else
		cPlanilha := ""
		
		// ------------------------------------------------------------------------------+
		// CARREGA CABEÇALHO NA PLANILHA DE CALCULO                                      |
		// Item    , Código   , Descrição , Qtde     , Custo Unit, Custo Total = Formula |
		// GIO_ITEM, GIO_CUSTO, GIO_DCUSTO, GIO_QUANT, GIO_CUSUNI, GIO_VALTOT            |
		// ------------------------------------------------------------------------------+
		For nX := 1 To Len(aCampos)
			oFWUIWorkSheet:SetCellValue(aCelulasBlock[nX], aTitCpos[nX])
		Next

		// ----------------------------------+
		// CARREGA AS LINHAS PARA PLANILHA   |
		// ----------------------------------+		
		//nLen2 := oFWUIWorkSheet:GetModel():GetValue("MODEL_SHEET","TOTLINES")
		nLinPlani   := 1
		
		For nY := 1 To oGridCusto:Length()		
			//-- Carrega na planilha apenas os custos com o campo Formula igual a SIM |
			If oGridCusto:GetValue("GIO_FORMUL",nY) == "1"
								
				nLinPlani++ 								

				For nX := 1 To 6
					If nX <> 6 
						oFWUIWorkSheet:SetCellValue(Left(aCelulasBlock[nX+6],1)+Alltrim(Str(nLinPlani)), oGridCusto:GetValue(aCampos[nX],nY))
					Else
						oFWUIWorkSheet:SetCellValue('F'+Alltrim(Str(nLinPlani)), oModel:getModel('GIOCUSTOS'):GetValue(aCampos[nX],nY),"@E 999,999,999,999,999,999.99" )	
					Endif	
				Next
				
			EndIf					
		Next			
		
	Endif
	 
	//adiciona menus

	oFWUIWorkSheet:AddItemMenu(STR0009, bSalvar ) // "Salvar"
	oFWUIWorkSheet:AddItemMenu(STR0010, bAbrir ) // "Abrir"
	oFWUIWorkSheet:SetMenuVisible(.T.,STR0011,50) // "Ações"

	ACTIVATE DIALOG oDlg ON INIT (oDlg:lEscClose := .F., EnchoiceBar(oDlg, ; 
	{|| Processa({|| ProcFormula(oModel, oFWUIWorkSheet)}, STR0003, STR0004 ,.F.), oDlg:End() }, ; //"Aguarde ..." # "Efetuando Alterações na Base."
	{|| If((oModel:GetOperation() <> 3 .And. oModel:GetOperation() <> 4) .Or. ;
	MsgNoYes(STR0005), oDlg:End(), Nil)},,/*aButton*/)) CENTERED // "Todas as alterações serão perdidas. Deseja realmente abandonar a edição das fomulas?"
	
	// Restauro o modelo ativo
	FWModelActive(oModel)

EndIf

	
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} ProcFormula
Retornando as formulas da planilha, para aba Custos da Proposta Comercial

@author Gestão de Transporte de Passageiros
@since 02/10/2014
@version 12
/*/
//-------------------------------------------------------------------
Static Function ProcFormula(oModel, oFWUIWorkSheet)

Local oGridCusto 	:= oModel:getModel('GIOCUSTOS')
Local nLinAt 		:= oGridCusto:GetLine()
Local nLen			:= oGridCusto:Length()
Local nY			:= 1
Local nLin			:= 1
Local cCellName	:= ""


If oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4
	// Grava no modelo
	ProcRegua(nLen)
	For nY := 1 To nLen
		If oGridCusto:GetValue("GIO_FORMUL",nY) == "1"		
			nLin++
			IncProc()
			cCellName := 'F'+Alltrim(Str(nLin))
			oGridCusto:GoLine(nY)
			//-- Custo Unitario
			oGridCusto:LoadValue("GIO_CUSUNI", oFWUIWorkSheet:GetCellValue(cCellName))
			//-- Custo Total
			oGridCusto:SetValue("GIO_VALTOT", oFWUIWorkSheet:GetCellValue(cCellName))	
		EndIf
	Next
	
	oGridCusto:GoLine(nLinAt)
	// Salva a planilha na tabela ADY
	oModel:GetModel('ADYMASTER'):SetValue("ADY_PCALC",oFWUIWorkSheet:GetModel():GetXmlData())
EndIf	
	
Return Nil


