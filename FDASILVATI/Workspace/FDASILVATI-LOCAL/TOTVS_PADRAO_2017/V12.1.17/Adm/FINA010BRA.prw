#Include 'Protheus.CH'
#Include 'FWMVCDef.CH'
#Include 'FINA010.CH'

#DEFINE SOURCEFATHER "FINA010"

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FINA010BRA
Cadastro de Natureza especifico para o Brasil

@author  jose.aribeiro
@since   17/05/2017
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Function FINA010BRA()
Local oBrowse As Object
Private lTree As Logical

	oBrowse 	:= NIL
	lTree 		:= .F.

	oBrowse := BrowseDef() 
	If(!lTree)
	
		oBrowse:Activate()

	EndIf

Return

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FINA010BRA
BrowseDef da rotina FINA010 Brasil

@author  jose.aribeiro
@since   17/05/2017
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Static Function BrowseDef() As Object
Local oBrowse As Object

	oBrowse := FwLoadBrw(SOURCEFATHER)

	SetKey ( VK_F12, { |a,b| AcessaPerg( "FIN010", .T. ) } )
	Pergunte( "FIN010", .F. )
	
	If(MV_PAR01 == 2)

		FINA010N()
		lTree := .T.

	EndIf

Return oBrowse

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
ModelDef da rotina FINA010 Brasil

@author  jose.aribeiro
@since   17/05/2017
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Static Function ModelDef() As Object
Local oModel  As Object 
Local oEvent  As Object 
Local oStruct As Object 
Local bWhen	  As Block

	oModel  := FwLoadModel(SOURCEFATHER)
	oEvent  := FINA010EVBRA():New(oModel)
	oStruct := FWFormStruct(1, "SED") 
	oModel:InstallEvent("BRASIL",,oEvent)

Return oModel

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FINA010BRA
ViewDef do FINA010 Brasil

@author  jose.aribeiro
@since   17/05/2017
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Static Function ViewDef() As Object
Local oView  As Object

	oView    := FwLoadView(SOURCEFATHER)

Return oView

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu do FINA010 Brasil

@author  jose.aribeiro
@since   17/05/2017
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Static Function MenuDef() As Array
Local aRotina As Array 
Local lHistFiscal As Logical

	aRotina		 := {}
	lHistFiscal	 := HistFiscal()

	aRotina := FWLoadMenuDef(SOURCEFATHER)
	aAdd(aRotina,{STR0011,'StaticCall(FINA010BRA, F010SldCTb)',0,2})
	aAdd(aRotina,{STR0060,"FA010Hist",0,2})

Return aRotina

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FA010Hist
Função responsavel pela

@author  jose.aribeiro
@since   17/05/2017
@version 12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Function FA010Hist() As Logical
Local lRet As Logical
	
	lRet:= .F.
	lRet := HistOperFis("SS7",SED->ED_CODIGO,SED->ED_DESCRIC,"S7_CODIGO")

Return lRet

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} F010SldCtb
Cadastro de Natureza localizado para MÉXICO.
Botoes especificos da consulta de naturezas

@type function
@author Mauricio Pequim Jr
@since 23.11.2009
@version P12.1.17
/*/
//-------------------------------------------------------------------------------------------------------------
Static Function F010SldCtb()
Local oDlg  As Object

	oDlg := NIL
	If !Empty (SED->ED_CONTA)
		
		//Saldo da conta contabil relacionada a Natureza
		//Saldo inicial ( ultimo dia do mes anterior )
		bSldCTBAnt	:= {||SaldoCT7(SED->ED_CONTA,FirstDay(dDatabase)-1,"01")}
		//Saldo atual ( database )
		bSldCTBAtu	:= {||SaldoCT7(SED->ED_CONTA,dDatabase,"01")}
		
		// Retorno SaldoCT7:              
		// [1] Saldo Atual (com sinal)    
		// [2] Debito na Data             
		// [3] Credito na Data            
		// [4] Saldo Atual Devedor        
		// [5] Saldo Atual Credor         
		// [6] Saldo Anterior (com sinal) 
		// [7] Saldo Anterior Devedor     
		// [8] Saldo Anterior Credor      
		
		// Adiciona botoes do usuario na EnchoiceBar   
		If ExistBlock( "F010BUT" )

			bSldCTBAnt := ExecBlock( "F010BUT", .F., .F.,{1} )
			bSldCTBAtu := ExecBlock( "F010BUT", .F., .F.,{2} )

		EndIf
		
		aSaldosAnt := Eval(bSldCTBAnt)
		aSaldosAtu := Eval(bSldCTBAtu)
			
		cSalAnt :=  ValorCtb(aSaldosAnt[1],0,0,17,2,.T.,,,SED->ED_CONTA,,,,,.T.,.F.)
		cMovPer :=  ValorCtb(aSaldosAtu[1] - aSaldosAnt[1],0,0,17,2,.T.,,,SED->ED_CONTA,,,,,.T.,.F.)
		cSalAtu := 	ValorCtb(aSaldosAtu[1],0,0,17,2,.T.,,,SED->ED_CONTA,,,,,.T.,.F.)
		
		DEFINE MSDIALOG oDlg FROM 00,00 TO 120, 300 TITLE STR0012 PIXEL //"Saldo Contábil"
		@	003,003 	Say STR0013  OF oDlg PIXEL //"Saldo Anterior: "
		@	003,095	Say cSalAnt OF oDlg PIXEL
		@	015,003 	Say STR0014  OF oDlg PIXEL //"Movimento no periodo: "
		@	015,095	Say cMovPer OF oDlg PIXEL
		@	029,003 	Say STR0015  OF oDlg PIXEL //"Saldo Atual: "
		@	029,095	Say cSalAtu OF oDlg PIXEL
		
		@	001,001 TO 40,150 OF oDlg PIXEL
		
		DEFINE SBUTTON FROM 045,100	TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
		
		ACTIVATE MSDIALOG oDlg CENTERED
		
	Else

	Help("  ",1,"EMPTYCC",,STR0016,1,1) //"Conta contábil não preenchida para esta natureza"

	Endif

Return 