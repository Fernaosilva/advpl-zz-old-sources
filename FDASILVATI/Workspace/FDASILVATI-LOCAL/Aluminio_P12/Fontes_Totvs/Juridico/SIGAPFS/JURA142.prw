#INCLUDE "JURA142.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA142
Inclusão de WO - Tabelado

@author David Gonçalves Fernandes
@since 29/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA142()
Private oBrw142
Private lMarcar := .F.

	oBrw142 := FWMarkBrowse():New()
	
	
	//If !IsInCallStack( 'JURA049' )
	If !IsInCallStack( 'JURA027' )
		oBrw142:SetDescription( STR0007 )
	Else
	    oBrw142:SetDescription( STR0012 )
	EndIf  
	
	oBrw142:SetAlias( "NV4" )
	oBrw142:SetMenuDef( "JURA142" ) // Redefine o menu a ser utilizado              
	oBrw142:SetLocate()
	oBrw142:SetFilterDefault( "NV4_SITUAC == '1'" )
	oBrw142:SetFieldMark( 'NV4_OK' )
	oBrw142:bAllMark := { ||  JurMarkALL(oBrw142, "NV4", 'NV4_OK', lMarcar := !lMarcar ), oBrw142:Refresh()  }
	JurSetLeg( oBrw142, "NV4" )
	JurSetBSize( oBrw142 )
	oBrw142:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA142", 0, 2, 0, NIL } ) // "Visualizar"
/*
aAdd( aRotina, { STR0003, "VIEWDEF.JURA142", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA142", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA142", 0, 5, 0, NIL } ) // "Excluir"
*/
aAdd( aRotina, { STR0013   , "JA142SET()", 0, 6, 0, NIL } ) // "WO"
If IsInCallStack( 'JURA027' )
	aAdd( aRotina, { STR0014, "JA142DLG()", 0, 6, 0, NIL } ) // "Alterar lote" 
EndIf 

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de lançamentos Tabelados dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA142" )
Local oStructNV4 := FWFormStruct( 2, "NV4" )


JurSetAgrp( 'NV4',, oStructNV4 )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA142_NV4", oStructNV4, "NV4MASTER"  )
oView:CreateHorizontalBox( "NV4FIELDS", 100 )
oView:SetOwnerView( "JURA142_NV4", "NV4FIELDS" )

If !IsInCallStack( 'JURA027' )
	oView:SetDescription( STR0007 ) // "Lançamentos Tabelados
Else
    oView:SetDescription( STR0012 ) // If( cPaisLoc $ "ANG|PTG", "Operações em lote - Lançamento tabelado", "Operações em lote - Lançamento Tabelado" )
EndIf

oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Lançamentos Tabelados

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0

@obs NV4MASTER - Dados do Lançamentos Tabelados

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNV4    := FWFormStruct( 1, "NV4" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA142", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NV4MASTER", NIL, oStructNV4, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Lançamentos Tabelados"
oModel:GetModel( "NV4MASTER" ):SetDescription( STR0009 ) // "Dados de Lançamentos Tabelados"
JurSetRules( oModel, "NV4MASTER",, "NV4",,  )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA142SET
Envia os Lançamentos para WO: Cria um registro na Tabela de WO, 
vincula os lançamentos ao número do WO e 
atualiza o valor dos lançamentos na tabela WO Caso
                                                                                                             
@param 	cTipo  	Tipo da alteração a ser executada nos Lançamentos Tabelados

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA142SET()
Local lRet       := .T.
Local cMarca     := oBrw142:Mark()
Local nCountNV4  := 0
Local cFiltro    := ''
Local cDefFiltro := "NV4_SITUAC == '1'"
Local cMsg		 := ''
Local aOBS       := {}

cFiltro   := oBrw142:oBrowse:OFWFILTER:GetExprADVPL() 

If Empty(cFiltro)
	cFiltro += "(NV4_OK == '" + cMarca + "')"
Else
	cFiltro += " .And. (NV4_OK == '" + cMarca + "')"
EndIf

cAux := &( '{|| ' + cFiltro + ' }')
NV4->( dbSetFilter( cAux, cFiltro ) )
NV4->( dbSetOrder(1) )

NV4->(DbEval({||nCountNV4++}))

If nCountNV4 == 0
	JurMsgErro(STR0018) //"Não há dados marcados para execução em lote!"
	lRet := .F.
EndIF

If lRet .and. MsgYesNo( STR0034 )  //"Todos os registros marcados serão alterados. Deseja Continuar?"  
	aOBS := JurMotWO('NUF_OBSEMI', STR0007, STR0035 )
	if !Empty(aOBS)
		ncountNV4 := JAWOLANCTO(3,/*aCampos,*/ aOBS, cFiltro, cDefFiltro)
		
		cMsg := Replicate('-',65) + CRLF + Alltrim(str(ncountNV4)) + STR0011 //" lançamento(s) alterado(s)."
		AutoGrLog(cMsg)		
		
	EndIf
EndIf

cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
NV4->( dbSetFilter( cAux, cDefFiltro ) )

If !Empty(cMsg)
	If JurGetLog()
		AutoGrLog( cMsg )
		JurLogLote()  // Mostra o Log da operação
	Else
		JurLogLote() //Descarta o arquivo de log utlizado
		ApMsgInfo( cMsg )
	EndIf
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA142DLG()
Monta a tela para Alteração de Lançamentos Tabelados.
                                                                                                             

@author Luciano Pereira dos Santos
@since 11/08/11
@version 1.0

/*/
//-------------------------------------------------------------------

Function JA142DLG()
Local aArea       := GetArea()
Local lRet        := .T.
Local cMarca      := oBrw142:Mark()
Local cDefFiltro  := "NV4_SITUAC == '1'"
Local cFiltro     := oBrw142:oBrowse:OFWFILTER:GetExprADVPL()
Local nCountNV4	  := 0
Local cAlias      := "NV4"

Private oAdv      := Nil
Private oDesAdv   := Nil
Private oQtSrv 	  := Nil
Private oHonFt    := Nil
Private oHonTx    := Nil
Private oConcl    := Nil
Private oDataLT   := Nil
Private oCobra    := Nil

Private oChkServ  := Nil
Private oChkQtSrv := Nil
Private oChkConcl := Nil
Private oChkHonFt := Nil
Private oChkHonTx := Nil
Private oChkCob   := Nil
Private oChkAdv   := Nil

Private oLkUpSA1  := __FWLookUp('SA1NUH')
Private oCliOr    := Nil
Private oDesCli   := Nil
Private oLojaOr   := Nil
Private oCasOr    := Nil

Private oDlg

Private nQtSrv 	  := 0
Private nHonFt 	  := 0
Private nHonTx    := 0
Private dDataLT	  := CToD( '  /  /  ' )
Private aConcl    := {" ",STR0027,STR0028}
Private cConcl    := aConcl[1]
Private aCobra    := {" ",STR0027,STR0028}
Private cCobra    := aCobra[1]
Private cCliOr    := CriaVar('A1_COD', .F.)
Private cDesCli   := ""
Private cLojaOr   := CriaVar('A1_LOJA', .F.)
Private cCliGrp   := CriaVar('A1_GRPVEN', .F.)
Private cCasoOr   := CriaVar('NUE_CCASO', .F.)
Private cDesCas   := ""
Private cSigla    := CriaVar('NV4_SIGLA', .F.)
Private cDesAdv   := ""

Private lChkCli   := .F.
Private lChkQtSrv := .F.
Private lChkHonFt := .F.
Private lChkHonTx := .F.
Private lChkConcl := .F.
Private lChkCob   := .F.
Private lChkAdv   := .F.


If Empty(cFiltro)
	cFiltro += "(NV4->NV4_OK == '" + cMarca + "')" + " .AND. (NV4->NV4_FILIAL = '" + xFilial( "NV4" ) + "')"
Else
	cFiltro += " .And. (NV4->NV4_OK == '" + cMarca + "')" + " .AND. (NV4->NV4_FILIAL = '" + xFilial( "NV4" ) + "')"
EndIf


cAux := &( '{|| ' + cFiltro + ' }')
NV4->( dbSetFilter( cAux, cFiltro ) )
NV4->( dbSetOrder(1) )

NV4->(DbEval({||nCountNV4++}))

If nCountNV4 == 0
	JurMsgErro(STR0018) //"Não há dados marcados para execução em lote!"
	lRet := .F.
EndIF

If lRet
	
	DEFINE MSDIALOG oDlg TITLE STR0015 FROM 0,0 TO 500,500 PIXEL //"Alteração de Lançamentos Tabelados em lote"

	oLkUpSA1:SetRetFunc( { |x,y| LRetSA1(x, y, @cCliOr, @cLojaOr   ) } )
	
	// y    x
	@ 015, 005 CheckBox oChkCli Var lChkCli Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change JurValCli(cAlias)
	@ 005, 015 Say AllTrim(JURX3INFO( "NV4_CCLIEN", "X3_TITULO" )) Size 030,008 PIXEL OF oDlg	//"Cód Cliente"
	@ 015, 015 MsGet oCliOr Var cCliOr Size 060, 009 Pixel Of oDlg F3 'SA1NUH';
	Valid Iif(Empty(cCliOr),JurDesCli(cAlias),.F.) .Or. ExistCpo( 'SA1', cCliOr ) When lChkCli HasButton
	oCliOr:bF3 := {|a,b,c| Iif(oLkUpSA1:Activate(cCliOr+cLojaOr),;
	(oLkUpSA1:ExecuteReturn(oCliOr),oCliOr:lModified := .T.,oLojaOr:lModified := .T.,oLojaOr:Refresh(),JurDesCli(cAlias) ),Nil), oLkUpSA1:DeActivate()}
	
	@ 005,085 Say AllTrim(JURX3INFO( "NV4_CLOJA", "X3_TITULO" )) Size 030,008 PIXEL OF oDlg	//"Cód Loja"
	@ 015,085 MsGet oLojaOr Var cLojaOr Size 020,009 PIXEL OF oDlg;
	Valid Iif(Empty(cLojaOr),JurDesCli(cAlias),.F.) .Or. ExistCpo( 'SA1', cCliOr+cLojaOr ) When lChkCli HasButton
	
	@ 005,120 Say AllTrim(JURX3INFO( "NV4_DCLIEN", "X3_TITULO" )) Size 120,008 PIXEL OF oDlg	//"Nome cliente"
	@ 015,120 MsGet oDesCli Var cDesCli When Iif(Empty(cDesCli).and.lChkCli,.T.,.F.) Size 120,009 PIXEL OF oDlg HasButton
	//----------------
	
	@ 030,015 Say AllTrim(JURX3INFO( "NV4_CCASO", "X3_TITULO" )) Size 030,008 PIXEL OF oDlg	//"Cód Caso"
	@ 040,015 MsGet oCasoOr Var cCasoOr F3 "NVEORI" Size 060,009 PIXEL OF oDlg Valid JurVlTra(cAlias) When lChkCli HasButton
	
	@ 030,085 Say AllTrim(JURX3INFO( "NV4_DCASO", "X3_TITULO" )) Size 120,008 PIXEL OF oDlg	//"Título Caso"
	@ 040,085 MsGet oDesCas Var cDesCas When Iif(Empty(cDesCas).and.lChkCli,.T.,.F.) Size 155,009 PIXEL OF oDlg HasButton
	//-----------------

	@ 065,005 CheckBox oChkAdv Var lChkAdv Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change JurValAdv(cAlias)
	@ 055,015 Say AllTrim(JURX3INFO( "NV4_SIGLA", "X3_TITULO" )) Size 030,008  PIXEL OF oDlg  //"Sigla Part"
	@ 065,015 MsGet oAdv Var cSigla F3 'RD0ATV' Size 060,009 PIXEL OF oDlg Valid Iif(Empty(cSigla),JurDesAdv(),.F.) .Or.;
	Iif(ExistCpo('RD0', cSigla, 9), JurDesAdv(),.F.) When lChkAdv HasButton
	
	@ 055,085 Say AllTrim(JURX3INFO( "NV4_DPART", "X3_TITULO" )) Size 120,008 PIXEL OF oDlg	//"Nome Partic"
	@ 065,085 MsGet oDesAdv Var cDesAdv When Iif(Empty(cDesAdv).and.lChkAdv,.T.,.F.) Size 120,009 PIXEL OF oDlg HasButton
	//----------------
	
	@ 090,005 CheckBox oChkQtSrv Var lChkQtSrv Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValQtSrv()
	@ 080,015 Say AllTrim(JURX3INFO( "NV4_QUANT", "X3_TITULO" )) Size 050,008 PIXEL OF oDlg	//"Qtd Serviços"
	@ 090,015 MsGet oQtSrv Var nQtSrv Size 050, 009 Picture '@E 9999' Pixel Of oDlg Valid Iif(ValQtSrv(),.T.,.F.);
	When lChkQtSrv HasButton
	
	//-----------------
	@ 115,005 CheckBox oChkHonFt Var lChkHonFt Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValHonFt()
	@ 105,015 Say AllTrim(JURX3INFO( "NV4_VLHFAT", "X3_TITULO" )) Size 030,008 PIXEL OF oDlg	//"Vlr Hon Fat"
	@ 115,015 MsGet oHonFt Var nHonFt Size 060, 009 Picture '@E 999,999.99' Pixel Of oDlg Valid Iif(ValHonFt(),.T.,.F.);
	When lChkHonFt HasButton
	
	//-----------------
	@ 140,005 CheckBox oChkHonTx Var lChkHonTx Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValHonTx()
	@ 130,015 Say AllTrim(JURX3INFO( "NV4_VLDFAT", "X3_TITULO" )) Size 030,008 PIXEL OF oDlg	//"Vlr Taxa Fat"
	@ 140,015 MsGet oHonTx Var nHonTx Size 060, 009 Picture '@E 999,999.99' Pixel Of oDlg Valid Iif(ValHonTx(),.T.,.F.);
	When lChkHonTx HasButton
	
	//------------------
	@ 165,005 CheckBox oChkConcl Var lChkConcl Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValConcl()
	@ 155,015 Say AllTrim(JURX3INFO( "NV4_CONC", "X3_TITULO" )) Size 030,008  PIXEL OF oDlg //"Concluído?"
	oConcl:= TComboBox():New(165,015,{|u|if(PCount()>0,cConcl:=u,cConcl)},;
	aConcl,050,009,oDlg,,,,,,.T.,,,,{|| lChkConcl},,,,,'cConcl')
	oConcl:bChange := {||ConclChg()}
	
	@ 155,085 Say AllTrim(JURX3INFO( "NV4_DTCONC", "X3_TITULO" )) Size 060,008 PIXEL OF oDlg	//"Dt Conclusão"
	@ 165,085 MsGet oDataLT Var dDataLT Valid ValDt() When (lChkConcl .and. oConcl:nAt == 2) Size 060,009 PIXEL OF oDlg HasButton
	
	//------------------
	@ 190,005 CheckBox oChkCob Var lChkCob Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValCob()
	@ 180,015 Say AllTrim(JURX3INFO( "NV4_COBRAR", "X3_TITULO" )) Size 030,008  PIXEL OF oDlg //"Cobrar?"
	oCobra:= TComboBox():New(190,015,{|u|if(PCount()>0,cCobra:=u,cCobra)},;
	aCobra,050,009,oDlg,,,,,,.T.,,,,{|| lChkCob},,,,,'cCobra')
	
	//y  x -------------
	@ 215,150 Button STR0031 Size 037,012 PIXEL OF oDlg;  //-- "Alterar"
	Action {|| IIf(JA142ALT(),oDlg:End(),Nil)}
	@ 215,200 Button STR0032 Size 037,012 PIXEL OF oDlg Action oDlg:End() //"Sair"
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
EndIf

cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
NV4->( dbSetFilter( cAux, cDefFiltro ) )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ValQtSrv()
Função habilitar/ Desabilitar o quantidade de serviços da alteração de 
lançamentos tabelados em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  
Static Function ValQtSrv()
Local lRet := .T.
If lChkQtSrv   
	oQtSrv:Enable()
	oQtSrv:Refresh()
Else
    cQtSrv:= 0
	oQtSrv:Disable()
	oQtSrv:Refresh()
EndIf
If nQtSrv < 0
	JurMsgErro(STR0019) //"Informe uma quantidade válida!"
	nQtSrv := 0
	oQtSrv:Refresh()
	lRet := .F.
EndIF
Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValConcl()
Função habilitar/ Desabilitar o concluido da alteração de 
lançamentos tabelados em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 13/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  
Static Function ValConcl() 
Local lRet := .T.
If lChkConcl 
	ConclChg()
	oConcl:Enable()
	oConcl:Refresh()
Else
    dDataLT	  := CToD( '  /  /  ' )
	oDataLT:Disable()
	oDataLT:Refresh()
	cConcl:=aConcl[1]
	oConcl:Disable()
	oConcl:Refresh()
EndIf

Return (lret) 

//-------------------------------------------------------------------
/*/{Protheus.doc} ValDt()
Função habilitar/ Desabilitar a Data da alteração de 
lançamentos tabelados em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 13/08/11
@version 1.0

/*/
//------------------------------------------------------------------- 
Static Function ValDt()
Local lRet := .T.
If (oConcl:nAt == 2) .and. Empty(dDataLT)
	lRet := .F.
	JurMsgErro(STR0022) //""Informe a data!""
EndIf
Return (lret) 


//-------------------------------------------------------------------
/*/{Protheus.doc} ConclChg()
Função de regra de negócio para o campo data em relação ao combo concluido de 
lançamentos tabelados em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 13/08/11
@version 1.0

/*/
//------------------------------------------------------------------- 
Static Function ConclChg()
Local lRet := .T.
Do Case
	Case (oConcl:nAt == 2) //sim   
 		dDataLT	  := Date()
 		oDataLT:Enable()
		oDataLT:Refresh()
	Case (oConcl:nAt == 3) .or. (oConcl:nAt == 1) //não ou nulo
		dDataLT	  := CToD( '  /  /  ' )
		oDataLT:Disable()
		oDataLT:Refresh()
EndCase
Return (lRet)		

//-------------------------------------------------------------------
/*/{Protheus.doc} ValHonFt()
Função habilitar/ Desabilitar a Honorarios faturados da alteração de 
lançamentos tabelados em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 13/08/11
@version 1.0

/*/
//------------------------------------------------------------------- 
Static Function ValHonFt()
Local lRet := .T.
If lChkHonFt   
	oHonFt:Enable()
	oHonFt:Refresh()
Else
    nHonFt:= 0
	oHonFt:Disable()
	oHonFt:Refresh()
EndIf

If nHonFt < 0
	JurMsgErro(STR0033) //"Informe um valor de honorário válido!"
	nHonFt := 0
	oHonFt:Refresh()
	lRet := .F.
EndIF

Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValHonTx()
Função habilitar/ Desabilitar a Honorarios Tabelados da alteração de 
lançamentos tabelados em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 13/08/11
@version 1.0

/*/
//------------------------------------------------------------------- 
Static Function ValHonTx()
Local lRet := .T.
If lChkHonTx   
	oHonTx:Enable()
	oHonTx:Refresh()
Else
    nHonTx:= 0
	oHonTx:Disable()
	oHonTx:Refresh()
EndIf

If nHonTx < 0
	JurMsgErro(STR0033) //"Informe um valor de honorário válido!"
	nHonTx := 0
	oHonTx:Refresh()
	lRet := .F.
EndIF

Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValCob()
Função habilitar/ Desabilitar Cobrar da alteração de 
lançamentos tabelados em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 13/08/11
@version 1.0

/*/
//------------------------------------------------------------------- 
Static Function ValCob()
Local lRet := .T.
If lChkCob   
	oCobra:Enable()
	oCobra:Refresh()
Else
	cCobra :=aCobra[1]
    oCobra:Disable()
	oCobra:Refresh()
EndIf
Return (lret)   


//-------------------------------------------------------------------
/*/{Protheus.doc} JA142ALT()
Alterar as Lançamentos Tabelados em Lote

@author Luciano Pereira dos Santos
@since 12/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function JA142ALT()
Local lRet := .T.
	Processa( {|| lRet := JA142ALT2() } , STR0015,  STR0036, .F. ) // #"Alteração de Lançamentos Tabelados em lote"   ##"Aguarde..." 
Return lRet

Static Function JA142ALT2()
Local aArea      := GetArea()
Local lRet       := .T.
Local cMarca     := oBrw142:Mark()
Local cDefFiltro := "NV4_SITUAC == '1'"
Local cFiltro    := cDefFiltro
Local oModel	 := Nil
Local nCountNV4  := 0
Local cCobNew	 := AllTrim(Str((oCobra:nAt)-1))	
Local cConNew	 := AllTrim(Str((oConcl:nAt)-1))
Local nPosicao	 := NV4->(RECNO())
Local nPosNV4	 := 0
Local nQtdNV4    := 0
Local cMemoLog	 := ""
Local aErro		 := {}
Local nCount	 := 0	 	
Local cFileLog   := ""	 	

If Empty(cCasoOr) .And. Empty(nQtSrv) .and. Empty(nHonFt) .and. Empty(nHonTx); 
	.and. Empty(cConcl) .and. Empty(cCobra) .and. Empty(cSigla)
	JurMsgErro(STR0021) //"Informe um item para alterar!"
	lRet := .F.
EndIf


If lRet
	
	If Empty(cFiltro)
		cFiltro += "(NV4->NV4_OK == '" + cMarca + "')" + " .AND. (NV4->NV4_FILIAL = '" + xFilial( "NV4" ) + "')"
	Else
		cFiltro += " .And. (NV4->NV4_OK == '" + cMarca + "')" + " .AND. (NV4->NV4_FILIAL = '" + xFilial( "NV4" ) + "')"
	EndIf
	
	cAux := &( '{|| ' + cFiltro + ' }')
	NV4->( dbSetFilter( cAux, cFiltro ) )
	NV4->( dbSetOrder(1) )
	
	NV4->(DbEval({||nQtdNV4++}))
	
	If nQtdNV4 == 0
		JurMsgErro(STR0018) //"Não há dados marcados para execução em lote!"
		lRet := .F.
	EndIF

	
	If lRet .and. MsgYesNo( STR0034 )  //"Todos os registros marcados serão alterados. Deseja Continuar?"  
		ProcRegua(nQtdNV4) 
		NV4->( dbgotop() )
		
		AutoGrLog(STR0015)  //#"Alteração de Lançamentos Tabelados em lote"
		AutoGrLog(Replicate('-',65) + CRLF) 
		
		While !(NV4->( EOF() ))
			nPosNV4	:= NV4->(RECNO())  // salva a posição do regitro antes ativar o model
			nCount++ //regua
			
			oModelFW  := FWLoadModel( "JURA027" )
			JurSetRules( oModelFW, "NV4MASTER",, "NV4",,  )
			oModelFW:SetOperation( 4 )
			oModelFW:Activate()
			
			NV4->(DbGoTO(nPosNV4))  //reposiciona o registro

		    If !Empty(cCliOr)
	        	lRet := oModelFW:SetValue("NV4MASTER","NV4_CCLIEN", cCliOr) 		   		
			EndIf
			
			If !Empty(cLojaOr) .And. lRet
	        	lRet := oModelFW:SetValue("NV4MASTER","NV4_CLOJA", cLojaOr) 		   		
			EndIf
	
		    If !Empty(cCasoOr) .And. lRet
	        	lRet := oModelFW:SetValue("NV4MASTER","NV4_CCASO", cCasoOr) 		   		
			EndIf
	
			If !Empty(cSigla) .And. lRet
				lRet := oModelFW:SetValue("NV4MASTER","NV4_SIGLA", cSigla)
			EndIf
			
			If !Empty(nQtSrv) .and. lRet
				lRet :=	oModelFW:SetValue("NV4MASTER","NV4_QUANT", nQtSrv)
				lRet := J027ValCpo()
			EndIf
			
			If !Empty(nHonFt) .and. lRet
				lRet :=	oModelFW:SetValue("NV4MASTER","NV4_VLHFAT", nHonFt)
			EndIf
			
			If !Empty(nHonTx) .and. lRet
				lRet :=	oModelFW:SetValue("NV4MASTER","NV4_VLDFAT", nHonTx)
			EndIf
			
			If !Empty(cConcl) .and. lRet
				lRet :=	oModelFW:SetValue("NV4MASTER","NV4_CONC", cConNew )
				If lRet
					if cConNew == "1" //concluido sim 
						if ( dDataLT >= (oModelFW:GetValue("NV4MASTER","NV4_DTLANC")) ) 
							lRet :=	oModelFW:SetValue("NV4MASTER","NV4_DTCONC", dDataLT)
						EndIf
					EndIf
				EndIf
			EndIf
			
			If !Empty(cCobra) .and. lRet
				lRet :=	oModelFW:SetValue("NV4MASTER","NV4_COBRAR", cCobNew)
			EndIf
			
			If lRet := oModelFW:VldData()
				oModelFW:CommitData()
				ncountNV4 ++
				
				RecLock("NV4",.F.)
				NV4->NV4_OK	:= "" 
				NV4->(MsUnlock())
				NV4->(DbCommit())
				
			Else
			 	aErro := oModelFW:GetErrorMessage()
			 	
			 	cMemoLog +=( STR0037 + NV4->NV4_COD        ) + CRLF //"Tabelado: "
				If !Empty(AllToChar(aErro[4]))
					cMemoLog +=( STR0038 + AllToChar(aErro[4]) ) + CRLF //"Campo: "
				EndIf
				cMemoLog +=( STR0039 + AllToChar(aErro[6]) ) + CRLF //"Erro: "
			 	AutoGrLog(cMemoLog) //Grava o Log
			 	cMemoLog := ""  // Limpa a critica para o proximo TimeSheet
			EndIf
			
			oModelFW:DeActivate()
			
			IncProc(STR0036 + " " + AllTrim(Str(nCount)) + " / " + AllTrim(Str(nQtdNV4))) //#"Aguarde..." 
			
			lRet := .T.  //Volta para .T. para validar o próximo TB
			NV4->( dbSkip())
		EndDo
		
		cMemoLog := CRLF + Replicate('-',65) + CRLF
		If (nCountNV4) != 0
			cMemoLog += AllTrim(str(nCountNV4)) + STR0020 + CRLF //" Lançamento(s) Tabelado(s) alterado(s) com sucesso!" 
			EndIf
		If (nQtdNV4 - nCountNV4) != 0
			cMemoLog += AllTrim(Str(nQtdNV4 - nCountNV4)) + STR0041 + CRLF //# " Lançamento(s) Tabelado(s) não alterado(s)!"
		EndIf
		cMemoLog += Replicate('-',65) + CRLF 
		AutoGrLog(cMemoLog)
		
		cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
		NV4->( dbSetFilter( cAux, cDefFiltro ) )
		
		NV4->(DbGoTO(nPosicao))
		
		JurLogLote()  // Mostra o Log da operação
		
	Else	
		lRet := .F.
	EndIf

EndIf

RestArea( aArea )

Return (lRet)
