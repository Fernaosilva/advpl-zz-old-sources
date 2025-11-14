#INCLUDE "JURA145.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

Static cDefFiltro := "NUE_SITUAC == '1'"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA145
Inclusão de WO - Time Sheets

@author David Gonçalves Fernandes
@since 29/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA145(cPreft)
Private oBrw145
Private lMarcar := .F. 
Private cFiltBkp := cDefFiltro

Default cPreft  := '' 

	If !Empty(cPreft) .And. IsInCallStack( 'JURA202' )   
	  cDefFiltro := cDefFiltro + " .AND. NUE_CPREFT == '" + cPreft + "' "
	EndIf 

	oBrw145 := FWMarkBrowse():New()
	If !IsInCallStack( 'JURA144' ) .And. !IsInCallStack( 'JURA202' )
		oBrw145:SetDescription( STR0007 )
	Else
		oBrw145:SetDescription( STR0012 )	   
	EndIf

	oBrw145:SetAlias( "NUE" )
	oBrw145:SetMenuDef( "JURA145" ) // Redefine o menu a ser utilizado                   
	oBrw145:SetLocate()
	oBrw145:SetFilterDefault( cDefFiltro )
	oBrw145:SetFieldMark( 'NUE_OK' )
	oBrw145:bAllMark := { ||  JurMarkALL(oBrw145, "NUE", 'NUE_OK', lMarcar := !lMarcar ), oBrw145:Refresh()  }
	JurSetLeg( oBrw145, "NUE" )
	JurSetBSize( oBrw145 )
	oBrw145:Activate()

	cDefFiltro	:= cFiltBkp
	oBrw145:SetFilterDefault( cFiltBkp )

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
aAdd( aRotina, { STR0002, "VIEWDEF.JURA145", 0, 2, 0, NIL } ) // "Visualizar"
If !IsInCallStack( 'JURA202' )
	aAdd( aRotina, { STR0013, "JA145SET()", 0, 6, 0, NIL } ) // "WO"
EndIf

If IsInCallStack( 'JURA144' ) 
	aAdd( aRotina, { STR0014, "JA145DLG()", 0, 6, 0, .T. } ) //  "Alterar lote"
	aAdd( aRotina, { STR0015, "JA145REV()", 0, 6, 0, NIL } ) // "Reval. lote"
EndIf

If IsInCallStack( 'JURA202' ) 
	aAdd( aRotina, { STR0014, "JA145DLG()", 0, 6, 0, .T. } ) //  "Alterar lote"
EndIf

/*
aAdd( aRotina, { STR0003, "VIEWDEF.JURA145", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA145", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA145", 0, 5, 0, NIL } ) // "Excluir"
*/


Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA145" )
Local oStructNUE := FWFormStruct( 2, "NUE" )


JurSetAgrp( 'NUE',, oStructNUE )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA145_NUE", oStructNUE, "NUEMASTER"  )
oView:CreateHorizontalBox( "NUEFIELDS", 100 )
oView:SetOwnerView( "JURA145_NUE", "NUEFIELDS" )

oView:SetDescription( oView:SetDescription( Iif(IsInCallStack('JURA144'),STR0012,STR0007)  ) ) // #"Operações em lote - Time-sheets" ##"Inclusão de WO - Time-Sheets"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0

@obs NUEMASTER - Dados do Time Sheets dos Profissionais

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNUE    := FWFormStruct( 1, "NUE" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA145", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NUEMASTER", NIL, oStructNUE, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Time Sheets dos Profissionais"
oModel:GetModel( "NUEMASTER" ):SetDescription( STR0009 ) // "Dados de Time Sheets dos Profissionais"
JurSetRules( oModel, "NUEMASTER",, "NUE",,  )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA145SET
Envia os Lançamentos para WO: Cria um registro na Tabela de WO, 
vincula os lançamentos ao número do WO e 
atualiza o valor dos lançamentos na tabela WO Caso
                                                                                                             
@param 	cTipo  	Tipo da alteração a ser executada nos time-Sheets

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA145SET()
Local lRet       := .T.
Local aArea      := GetArea()
Local cMarca     := oBrw145:Mark()
Local lInvert    := oBrw145:IsInvert()
Local nCountNUE  := 0
Local cFiltro    := ''       
Local cMsg		   := ''
Local aOBS       := {}

cFiltro   := oBrw145:oBrowse:OFWFILTER:GetExprADVPL()

If Empty(cFiltro)
	cFiltro += "(NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')"
Else
	cFiltro += " .And. (NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')"
EndIf

cAux := &( '{|| ' + cFiltro + ' }')
NUE->( dbSetFilter( cAux, cFiltro ) )
NUE->( dbSetOrder(1) )
NUE->( dbgotop() )

If NUE->(EOF())
	JurMsgErro(STR0046) //"Não há dados marcados para execução em lote!"
	lRet := .F.
EndIF
	
If lRet .and. MsgYesNo( STR0053 )  //"Todos os registros marcados serão alterados. Deseja Continuar?"  
	aOBS := JurMotWO('NUF_OBSEMI', STR0007, STR0056 ) 
	if !Empty(aOBS)
		ncountNUE := JAWOLANCTO(1,/*aCampos,*/ aOBS, cFiltro, cDefFiltro)
		cMsg := Alltrim(str(ncountNUE)) + STR0011 //" lançamentos alterados."
	EndIf
	
EndIf

cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
NUE->( dbSetFilter( cAux, cDefFiltro ) )

If !Empty(cMsg)
	If JurGetLog()
		AutoGrLog( cMsg )
		JurLogLote() // Mostra o Log da operação
	Else
		JurLogLote() //Descarta o arquivo de log utlizado
		ApMsgInfo( cMsg )
	EndIf
EndIf

RestArea( aArea )	 
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA145DLG()
Monta a tela para Alteração de Time Sheets.
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------

Function JA145DLG()
Local cMarca      := oBrw145:Mark()
Local lInvert     := oBrw145:IsInvert()
Local cFilBkpNUE  := ""
Local cFiltro     := oBrw145:oBrowse:OFWFILTER:GetExprADVPL()
Local aArea       := GetArea()
Local lRet        := .T.
Local nCountNUE   := 0
Local cAlias      := "NUE"

Private oLkUpSA1  := __FWLookUp('SA1NUH')
Private oCliOr    := Nil
Private oDesCli   := Nil
Private oLojaOr   := Nil
Private oCasOr    := Nil
Private oAdv      := Nil
Private oDesAdv   := Nil
Private oAtiv     := Nil
Private oDesAtiv  := Nil
Private oUTR      := Nil
Private oHsR      := Nil
Private oTmpR     := Nil
Private oDataTs   := Nil
Private oRetif    := Nil
Private oDesRet   := Nil
Private oFase     := Nil
Private oDesFas   := Nil
Private oTaref    := Nil
Private oDesTar   := Nil

Private oChkCli   := Nil
Private oChkAdv   := Nil
Private oChkAtiv  := Nil
Private oChkUtr   := Nil
Private oChkDt    := Nil
Private oChkFas   := Nil
Private oChkRet   := Nil
Private oDAtEbi   := Nil

Private oDlg
Private cCliOr    := CriaVar('A1_COD', .F.)
Private cDesCli   := ""
Private cLojaOr   := CriaVar('A1_LOJA', .F.)
Private cCliGrp   := CriaVar('A1_GRPVEN', .F.)
Private cCasoOr   := CriaVar('NUE_CCASO', .F.)
Private cDesCas   := ""
Private cDesAdv   := ""
Private cAtiv     := CriaVar('NUE_CATIVI', .F.)
Private cDesAtiv  := ""
Private nUTR      := CriaVar('NUE_UTR', .F.)
Private cHsR      := Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
Private nTmpR     := CriaVar('NUE_TEMPOR', .F.)
Private dDataTs   := CToD( '  /  /  ' )
Private cRetif    := CriaVar('NUE_CRETIF', .F.)
Private cDesRet   := ""
Private cFase     := CriaVar('NUE_CFASE', .F.)
Private cDesFas   := ""
Private cTaref    := CriaVar('NUE_CTAREF', .F.)
Private cDesTar   := ""                   
Private cSigla    := CriaVar('NUE_SIGLA2', .F.)
Private cAtvEbi   := CriaVar('NUE_CTAREB', .F.)
Private cDAtEbi   := ""

Private lChkCli   := .F.
Private lChkAdv   := .F.
Private lChkAtiv  := .F.
Private lChkUtr   := .F.
Private lChkDt    := .F.
Private lChkFas   := .F.

Private lChkRet   := .F.


If Empty(cFiltro)
	cFiltro += "(NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
Else
	cFiltro += " .And. (NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
EndIf
cFilBkpNUE  := NUE->( dbFilter() )
cAux := &( '{|| ' + cFiltro + ' }')
NUE->( dbSetFilter( cAux, cFiltro ) )
NUE->( dbSetOrder(1) )
NUE->( dbgotop() )

If NUE->(EOF())
	JurMsgErro(STR0046) //"Não há dados marcados para execução em lote!"
	lRet := .F.
EndIF

If lRet
	
	DEFINE MSDIALOG oDlg TITLE STR0016 FROM 0,0 TO 580,500 PIXEL //"Alteração de Time Sheets em lote"
	
	oLkUpSA1:SetRetFunc( { |x,y| LRetSA1(x, y, @cCliOr, @cLojaOr   ) } )
	
	// y    x
	@ 015, 005 CheckBox oChkCli Var lChkCli Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change JurValCli(cAlias)
	@ 005, 015 Say AllTrim(RetTitle("NUE_CCLIEN")) Size 030,008 PIXEL OF oDlg	//"Cód Cliente"
	@ 015, 015 MsGet oCliOr Var cCliOr Size 060, 009 Pixel Of oDlg F3 'SA1NUH';
	Valid Iif(!Empty(cCliOr), JurDesCli(cAlias),.T.) When lChkCli HasButton
	oCliOr:bF3 := {|a,b,c| Iif(oLkUpSA1:Activate(cCliOr+cLojaOr),;
	(oLkUpSA1:ExecuteReturn(oCliOr),oCliOr:lModified := .T.,oLojaOr:lModified := .T.,oLojaOr:Refresh(),JurDesCli(cAlias) ),Nil), oLkUpSA1:DeActivate()}

	@ 005,085 Say AllTrim(RetTitle("NUE_CLOJA")) Size 030,008 PIXEL OF oDlg	//"Cód Loja"
	@ 015,085 MsGet oLojaOr Var cLojaOr Size 020,009 PIXEL OF oDlg;
	Valid Iif(!Empty(cLojaOr), JurDesCli(cAlias),.T.) When lChkCli HasButton
	oLojaOr:bChange := {||JurDesCli(cAlias)}

	@ 005,120 Say AllTrim(RetTitle("NUE_DCLIEN")) Size 120,008 PIXEL OF oDlg	//"Nome cliente"
	@ 015,120 MsGet oDesCli Var cDesCli When .F. Size 120,009 PIXEL OF oDlg HasButton
	//----------------

	@ 030,015 Say AllTrim(RetTitle("NUE_CCASO")) Size 030,008 PIXEL OF oDlg	//"Cód Caso"
	@ 040,015 MsGet oCasoOr Var cCasoOr F3 "NVEORI" Size 060,009 PIXEL OF oDlg Valid JurVlTra(cAlias).And.J145IsEbil(); 
	When lChkCli HasButton

	@ 030,085 Say AllTrim(RetTitle("NUE_DCASO")) Size 120,008 PIXEL OF oDlg	//"Título Caso"
	@ 040,085 MsGet oDesCas Var cDesCas When .F. Size 155,009 PIXEL OF oDlg HasButton
	//-----------------
	@ 065,005 CheckBox oChkAdv Var lChkAdv Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change JurValAdv(cAlias)
	@ 055,015 Say AllTrim(RetTitle("NUE_SIGLA2")) Size 030,008  PIXEL OF oDlg  //"Sigla Adv."
	@ 065,015 MsGet oAdv Var cSigla F3 'RD0ATV' Size 060,009 PIXEL OF oDlg Valid (Iif(!Empty(cSigla),JurDesAdv(),.T.)) ;
	When lChkAdv HasButton

	@ 055,085 Say AllTrim(RetTitle("NUE_DPART2")) Size 120,008 PIXEL OF oDlg	//"Nome Adv."
	@ 065,085 MsGet oDesAdv Var cDesAdv When .F. Size 130,009 PIXEL OF oDlg HasButton


	//-----------------
	@ 090,005 CheckBox oChkAtiv Var lChkAtiv Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValAtiv()
	@ 080,015 Say AllTrim(RetTitle("NUE_CATIVI")) Size 030,008  PIXEL OF oDlg //"Cód Ativi"
	@ 090,015 MsGet oAtiv Var cAtiv F3 'NRC' Size 060,009 PIXEL OF oDlg Valid (Iif(!Empty(cAtiv),DesAtiv(),.T.)) ;
	.and. lChkAtiv  When lChkAtiv HasButton

	@ 080,085 Say AllTrim(RetTitle("NUE_DATIVI")) Size 120,008 PIXEL OF oDlg	//"Desc Ativi"
	@ 090,085 MsGet oDesAtiv Var cDesAtiv When .F. Size 130,009 PIXEL OF oDlg HasButton

	//-----------------

	@ 115,005 CheckBox oChkUtr Var lChkUtr Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValUtr()
	@ 105, 015 Say AllTrim(RetTitle("NUE_UTR")) Size 030,008 PIXEL OF oDlg	//"UT Revis."
	@ 115, 015 MsGet oUTR Var nUTR Size 060, 009 Picture '@E 999.99999999' Pixel Of oDlg Valid (J145VlUT() .Or. Empty(nUTR)) ;
 	When J145WCPO('UTR') .and. lChkUtr HasButton

	@ 105, 085 Say AllTrim(RetTitle("NUE_HORAR")) Size 030,008 PIXEL OF oDlg	//"HH:MM Rev"
	@ 115, 085 MsGet oHsR Var cHsR Size 060, 009 Picture (PesqPict("NUE","NUE_HORAR")) Pixel Of oDlg Valid (J145VlHS() .Or. Empty(cHsR));
	When J145WCPO('HORAR') .and. lChkUtr HasButton

	@ 105, 155 Say AllTrim(RetTitle("NUE_TEMPOR")) Size 030,008 PIXEL OF oDlg	//"Hora F Rev"
	@ 115, 155 MsGet oTmpR Var nTmpR Size 060, 009 Picture '@E 999.99999999' Pixel Of oDlg Valid  (J145VlTP() .Or. Empty(nTmpR))  ;
	When J145WCPO('TEMPOR') .and. lChkUtr HasButton
	//-----------------

	@ 140,005 CheckBox oChkDt Var lChkDt Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValDt()
	@ 130,015 Say STR0029 Size 060,008 PIXEL OF oDlg	//"Nova Data"
	@ 140,015 MsGet oDataTs Var dDataTs Valid IIf(Empty( dDataTs ), ValDt(), .T.) When lChkDt Size 060,009 PIXEL OF oDlg HasButton

	//--------------------
	@ 165,005 CheckBox oChkRet Var lChkRet Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValRet()                                                         //
	@ 155,015 Say AllTrim(RetTitle("NUE_CRETIF")) Size 060,008 PIXEL OF oDlg	//"Cód Retifica"
	@ 165,015 MsGet oRetif  Var cRetif F3 'NSB' Valid (Iif(!Empty(cRetif) ,DesRet(),.T.)) ;
	When lChkRet  Size 060,009 PIXEL OF oDlg HasButton

	@ 155,085 Say AllTrim(RetTitle("NUE_DRETIF")) Size 120,008 PIXEL OF oDlg	//"Des Retifica"
	@ 165,085 MsGet oDesRet Var cDesRet When .F. Size 130,009 PIXEL OF oDlg HasButton

	//--------------------
	@ 190,005 CheckBox oChkFas Var lChkFas Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValFas()
	@ 180,015 Say AllTrim(RetTitle( "NUE_CFASE")) Size 060,008 PIXEL OF oDlg	//"Cód Fase"
	@ 190,015 MsGet oFase  Var cFase F3 'NRY' Valid ValFas();
	on Change DesFas(); 
	When (JAUSAEBILL(cCliOr,cLojaOr).and. lChkFas)  Size 060,009 PIXEL OF oDlg HasButton

	@ 180,085 Say AllTrim(RetTitle( "NUE_DFASE")) Size 120,008 PIXEL OF oDlg	//"Desc Fase"
	@ 190,085 MsGet oDesFas Var cDesFas When .F. Size 130,009 PIXEL OF oDlg HasButton

	//-------------------
	@ 205,015 Say AllTrim(RetTitle( "NUE_CTAREF")) Size 060,008 PIXEL OF oDlg	//"Cód Tarefa"
	@ 215,015 MsGet oTaref  Var cTaref F3 'NRZ' Valid ValTar();
	on Change DesTar();
	When (JAUSAEBILL(cCliOr,cLojaOr) .and. lChkFas .and. !Empty(cFase)) Size 060,009 PIXEL OF oDlg HasButton

	@ 205,085 Say AllTrim(RetTitle( "NUE_DTAREF")) Size 120,008 PIXEL OF oDlg	//"Desc Tarefa"
	@ 215,085 MsGet oDesTar Var cDesTar;
	When .F. Size 130,009 PIXEL OF oDlg HasButton


	//-------------------
	@ 230,015 Say AllTrim(RetTitle("NUE_CTAREB")) Size 060,008 PIXEL OF oDlg	//"Cod Ativ Ebi"
	@ 240,015 MsGet oAtvEbi  Var cAtvEbi F3 'NS0' Valid ValAtvEb();
	on Change DesFasEbi();
	When (JAUSAEBILL(cCliOr,cLojaOr)) .and. lChkFas Size 060,009 PIXEL OF oDlg HasButton

	@ 230,085 Say AllTrim(RetTitle("NUE_DTAREB")) Size 120,008 PIXEL OF oDlg	//"Des Ativ Ebi"
	@ 240,085 MsGet oDAtEbi Var cDAtEbi;
	When .F. Size 130,009 PIXEL OF oDlg HasButton
	//-------------------


	//y  x -------------
	@ 270,150 Button STR0037 Size 037,012 PIXEL OF oDlg;  //-- "Alterar"
	Action {|| IIf(JA145ALT(),oDlg:End(),Nil)}
	@ 270,200 Button STR0038 Size 037,012 PIXEL OF oDlg Action oDlg:End() //"Sair"
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
EndIf

If Empty(cFilBkpNUE)
	NUE->( dbClearFilter() )
Else
	cAux := &( "{|| "+cFilBkpNUE+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
	NUE->( dbSetFilter( cAux, cFilBkpNUE ) )
EndIF
	RestArea( aArea )
	
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} DesAtiv()
Função para carregar a descrição do Atividade.
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function DesAtiv()
Local lRet := .T.
Local aArea    := GetArea()
Local aAreaNRC := NRC->(GetArea())

	If !Empty(cAtiv)
		NRC->(DbSetOrder(1))
		If NRC->(Dbseek(xFilial('NRC') + cAtiv))
			cDesAtiv := JurGetDados('NRC',1,xFilial('NRC')+Alltrim(cAtiv),'NRC_DESC')
			oDesAtiv:Refresh()
		Else
			cAtiv := CriaVar('NRC_COD',.F.)
			oAtiv:Refresh()
			cDesAtiv := ""
			oDesAtiv:Disable()
			oDesAtiv:Refresh()
			ApMsgStop(STR0064) //"Atividade inválida."
		EndIf
	Else
		cDesAtiv := ""
		oDesAtiv:Disable()
		oDesAtiv:Refresh()
	EndIf
	RestArea(aAreaNRC)
	RestArea(aArea)
Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} DesRet()
Função para carregar a descrição da Retificação.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function DesRet()
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNSB := NSB->(GetArea())

If !Empty(cRetif)
	NSB->(DbSetOrder(1))
	If NSB->(Dbseek(xFilial('NSB') + cRetif))
		cDesRet := JurGetDados("NSB",1,xFilial("NSB")+cRetif,"NSB_DESC")
		oDesRet:Refresh()
	Else
		cRetif := CriaVar('NSB_COD',.F.)
		oRetif:Refresh()
		cDesRet := ""
		oDesRet:Disable()
		oDesRet:Refresh()
		ApMsgStop(STR0065) //"Retificação de Time Sheet inválida." 
	EndIf
Else
	cDesRet := ""
	oDesRet:Disable()
	oDesRet:Refresh()
EndIf

RestArea(aAreaNSB)
RestArea(aArea)

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} DesFas()
Função para carregar a descrição da Fase.
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function DesFas()
Local lRet := .T.  
If !Empty(cFase)	
	cDesFas := JurGetDados("NRY",5,XFILIAL("NRY")+cFase,"NRY_DESC")
	oDesFas:Refresh()
Else
	cDesFas := ""
	oDesFas:Disable()
	oDesFas:Refresh()
EndIf
Return (lRet) 


//-------------------------------------------------------------------
/*/{Protheus.doc} DesFas()
Função para carregar a descrição da Fase.
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function DesFasEbi()
Local lRet := .T.
Local cEmp := ""
Local cDoc := ""
  
If !Empty(cAtvEbi)	
	cEmp   	:= JurGetDados("NUH",1,xFilial("NUH") + cCliOr + clojaOr, "NUH_CEMP") 
	cDoc   	:= JurGetDados("NRX",1,xFilial("NRX") + cEmp, "NRX_CDOC")
	cDAtEbi := JurGetDados("NS0",2,xFilial("NS0") + cDoc + cAtvEbi, "NS0_DESC")
	oDAtEbi:Refresh()
Else
	cDAtEbi := ""
	oDAtEbi:Disable()
	oDAtEbi:Refresh()
EndIf
Return (lRet) 


//-------------------------------------------------------------------
/*/{Protheus.doc} DesTar()
Função para carregar a descrição da Tarefa.
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function DesTar()
Local lRet := .T.  
Local cEmp := ""
Local cDoc := ""

If !Empty(cTaref)
	
	cEmp   := JurGetDados("NUH",1,xFilial("NUH")+cClior+cLojaOr,"NUH_CEMP")
	cDoc   := JurGetDados("NRX",1,xFilial("NRX")+cEmp,"NRX_CDOC")
	
	NRY->( dbSetOrder( 1 ) )
	If NRY->( dbSeek( xFilial('NRY') + cDoc ) )
		
		While !NRY->( EOF() ) .AND. NRY->NRY_CDOC == cDoc
			If AllTrim(NRY->NRY_CFASE) == AllTrim(cFase)
				cCodEbi := NRY->NRY_COD
				Exit
			Else
				cCodEbi := ''
			EndIf
			NRY->( dbSkip() )
		End
	EndIf
	
	cDesTar := JurGetDados("NRZ",2,XFILIAL("NRZ")+cDoc+cCodEbi+cTaref,"NRZ_DESC")
	oDesTar:Refresh()
	
Else
	cDesTar := ""
	oDesTar:Disable()
	oDesTar:Refresh()
EndIf

Return (lRet)
//-------------------------------------------------------------------
/*/{Protheus.doc} J145IsEbil()
Função habilitar/ Desabilitar o preenchimento ebilling conforme o cliente 

@Return lRet  - Sempre retornará .T.

@author Ricardo Ferreira Neves
@since 16/04/16
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function J145IsEbil()
Local lRet := .T.
If !Empty(cCliOr) .or. !Empty(cLojaOr) .or. !Empty(cCasoOr)
	If JAUSAEBILL(cCliOr,cLojaOr)
		lChkFas := .T.
		oChkFas:Refresh()
		oFase:Enable()
		oFase:Refresh()
	Else
		lChkFas := .F.
		oChkFas:Refresh()
		cFase   := CriaVar('NUE_CFASE',.F.)
		oFase:Enable()
		oFase:Refresh()
		DesFas()
		cTaref := CriaVar('NUE_CTAREF',.F.)
		oTaref:Disable()
		oTaref:Refresh()
		DesTar()
		cAtvEbi := CriaVar('NUE_CTAREB',.F.)
		oAtvEbi:Disable()
		oAtvEbi:Refresh()
		DesFasEbi()
	EndIf
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValFas()
Função habilitar/ Desabilitar o Fase da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function ValFas()
Local lRet := .T.
If !Empty(cCliOr) .or. !Empty(cLojaOr) .or. !Empty(cCasoOr)
	If JAUSAEBILL(cCliOr,cLojaOr)
		If lChkFas
			oFase:Enable()
			oFase:Refresh()
			If !Empty(cFase)
				If !(lRet := JAEBILLCPO(cCliOr, cLojaOr, cFase, ))
					cTaref  := CriaVar('NUE_CTAREF',.F.)
					oTaref:Disable()
					oTaref:Refresh()
				EndIf
			Else
				cTaref  := CriaVar('NUE_CTAREF',.F.)
				oTaref:Disable()
				oTaref:Refresh()
			EndIf
			DesFas()
			ValTar()
		Else
			cFase	  := CriaVar('NUE_CFASE',.F.)
			oFase:Disable()
			oFase:Refresh()
			ValTar()
			ValAtvEb()
		EndIf
	Else
		JurMsgErro(STR0052) //"O campo não pode ser alterado pois o Cliente não é EBilling!"
		cFase	  := CriaVar('NUE_CFASE',.F.)
		oFase:Disable()
		oFase:Refresh()
		lChkFas := .F.
		oChkFas:Refresh()
		ValTar()
	EndIf
Else
	JurMsgErro(STR0039) //"Para alterar esse campo é necessário informar cliente e loja e caso!"
	cFase	  := CriaVar('NUE_CFASE',.F.)
	oFase:Disable()
	oFase:Refresh()
	lChkFas := .F.
	oChkFas:Refresh()
	ValTar()
	ValAtvEb()
EndIf
DesFas()

Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValAtvEb()
Função habilitar/ Desabilitar o Fase Ebilling da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function ValAtvEb()
Local lRet := .T.
If !Empty(cCliOr) .or. !Empty(cLojaOr) .or. !Empty(cCasoOr)
	If JAUSAEBILL(cCliOr,cLojaOr)
		If lChkFas
			oAtvEbi:Enable()
			oAtvEbi:Refresh()
			If !Empty(cAtvEbi)
				lRet := JAEBILLCPO(cCliOr, cLojaOr, , ,cAtvEbi )
			EndIf
			DesFasEbi()
		Else
			cAtvEbi	  := CriaVar('NUE_CTAREB',.F.)
			DesFasEbi()
			oAtvEbi:Disable()
			oAtvEbi:Refresh()
		EndIf
	Else
	   	JurMsgErro(STR0052) //"O campo não pode ser alterado pois o Cliente não é EBilling!"
	    cAtvEbi	  := CriaVar('NUE_CTAREB',.F.)
	    DesFasEbi()
		oAtvEbi:Disable()
		oAtvEbi:Refresh()
	EndIf
Else
	JurMsgErro(STR0039) //"Para alterar esse campo é necessário informar cliente e loja e caso!"
	cAtvEbi	  := CriaVar('NUE_CTAREB',.F.)
	DesFasEbi()
	oAtvEbi:Disable()
	oAtvEbi:Refresh()
EndIf
Return (lret)


//-------------------------------------------------------------------
/*/{Protheus.doc} ValTar()
Função habilitar/ Desabilitar o Tarefa da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function ValTar()
Local lRet := .T.
If lChkFas
	If !Empty(cFase)
		oTaref:Enable()
		oTaref:Refresh()
		If !Empty(cFase) .And. !Empty(cTaref)
			lRet := JAEBILLCPO(cCliOr, cLojaOr, cFase, cTaref)
		EndIf
		DesTar()
	Else
		cTaref := CriaVar('NUE_CTAREF',.F.)
		oTaref:Disable()
		oTaref:Refresh()
		DesTar()
	EndIf
Else
	cTaref	  := CriaVar('NUE_CTAREF',.F.)
	oTaref:Disable()
	oTaref:Refresh()
	DesTar()
EndIf

Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValAtiv()
Função habilitar/ Desabilitar a Atividade da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function ValAtiv()
Local lRet := .T.

If lChkAtiv
	oAtiv:Enable()
	oAtiv:Refresh()
	oDesAtiv:Enable()
	oDesAtiv:Refresh()
Else
    cAtiv     := CriaVar('NUE_CATIVI',.F.)
    cDesAtiv  := ""
	oAtiv:Disable()
	oDesAtiv:Disable()
EndIf

Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValUtr()
Função habilitar/ Desabilitar a UTR da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function ValUtr()
Local lRet := .T.
If lChkUtr
	If J145WCPO('UTR')
		oUTR:Enable()
		oUTR:Refresh()
	EndIf
	
	If J145WCPO('HORAR')
		oHsR:Enable()
		oHsR:Refresh()
	EndIf
	
	If J145WCPO('TEMPOR')
		oTmpR:Enable()
		oTmpR:Refresh()
	EndIf
	
Else
	nUTR	:= 0.00
	cHsR	:= Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
	nTmpR	:= CriaVar('NUE_TEMPOR',.F.)
	oUTR:Disable()
	oHsR:Disable()
	oTmpR:Disable()
EndIf
Return (lret) 

//-------------------------------------------------------------------
/*/{Protheus.doc} ValDt()
Função habilitar/ Desabilitar a Data da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  
Static Function ValDt()
Local lRet := .T.
If lChkDt 
	oDataTs:Enable()
	oDataTs:Refresh()
Else
    dDataTs	  := CToD( '  /  /  ' )
	oDataTs:Disable()
	oDataTs:Refresh()
EndIf
Return (lret)  

//-------------------------------------------------------------------
/*/{Protheus.doc} ValRet()
Função habilitar/ Desabilitar a Retificação da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function ValRet()
Local lRet := .T.
If lChkRet   
	oRetif:Enable()
	oRetif:Refresh()
	oDesRet:Enable()
	oDesRet:Refresh()
Else
    cRetif	:=  CriaVar('NUE_CRETIF',.F.)
	oRetif:Disable()
	oRetif:Refresh()
	cDesRet := ""
	oDesRet:Disable()
	oDesRet:Refresh()
EndIf
Return (lret) 


//-------------------------------------------------------------------
/*/{Protheus.doc} J145VlUT()
Função para validar o calculo de UT
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function J145VlUT()
Local lRet      := .T.
Local lPodeFrac := SuperGetMV( 'MV_JURTS3',, .F. ) //Indica se as uts ou o tempo pode ser possuir frações da unidade de tempo
//Local nUTRNum   := Val(nUTR)

If !Empty(nUTR)

	If nUTR < 0
	  JurMsgErro(STR0047) //"Informe um valor válido!
		nUTR := '0'
		oUTR:Refresh() 
		lRet := .F.
	EndIf
	                 
	If !lPodeFrac
		If ((nUTR - Round(nUTR,0)) != 0 )
			JurMsgErro(STR0040) //"O valor de UT não pode ser fracionado!"
			lRet := .F.
		EndIf
	EndIf
	
	If lRet
		nTmpR :=  Val(JURA144C1(1, 2, str(nUTR) ) ) //hora fracionada Revisada
		cHsR  :=  Transform(PADL(JURA144C1(1, 3, str(nUTR)), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR")) //HH:MM Revisada
	Else
		nTmpR := 0
		oTmpR:Refresh()
		cHsR  := Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
		oHsR:Refresh()
	EndIf
	
Else  
	nTmpR := 0
	oTmpR:Refresh()
	cHsR  := Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
	oHsR:Refresh()
Endif

Return (lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} J145VlTP()
Função para validar o calculo de Tempo Revisado
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------		
Static Function J145VlTP()		
Local lRet := .T.
Local lPodeFrac := SuperGetMV( 'MV_JURTS3',, .F. ) //Indica se as uts ou o tempo pode ser possuir frações da unidade de tempo
Local nMultiplo := SuperGetMV( 'MV_JURTS1',, 10  ) //Define a quantidade de minutos referentes a 1 UT
Local cMsg	   	:= ""  
//Local nUTR      := Val(nUTR)

If !Empty(nTmpR)
	If nTmpR < 0
		JurMsgErro(STR0047) //"Informe um valor válido!
		nTmpR := 0
		oTmpR:Refresh()
		lRet := .F.
	EndIf
	
	If !lPodeFrac .and. lRet
	    nUTR  :=  val(JURA144C1(2, 1, str(nTmpR))) //UT Revisada
		If ((nUTR - Round(nUTR,0)) != 0 )
			nUTR  := VAL( JURA144C1(1 , 1, str(round(nUTR,0)) ) )
			nTmpR := VAL( JURA144C1(1 , 2, str(round(nUTR,0)) ) )
			cHsR  := Transform(PADL(JURA144C1(1 , 3, str(round(nUTR,0)) ), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
			
			cMsg := STR0048 + Alltrim( Str( nMultiplo ) ) + STR0049 //##"Só é permitido apontar tempos múltipos de " ### " minutos!"
			cMsg := cMsg + (CRLF) + STR0050  //"O tempo foi reajustado para um valor válido."
			JurMsgErro(cMsg)
		Else
			nUTR  :=  val(JURA144C1(2, 1, str(nTmpR))) //UT Revisada
			cHsR  :=  Transform(PADL(JURA144C1(2, 3, str(nTmpR)), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR")) //HH:MM Revisada 
		EndIf
	Else
		nUTR  :=  val(JURA144C1(2, 1, str(nTmpR))) //UT Revisada
		cHsR  := Transform(PADL( JURA144C1(2, 3, str(nTmpR)), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR")) //HH:MM Revisada
	EndIf
Else
	nUTR  :=  0
	oUTR:Refresh()
	cHsR  :=  Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
	oHsR:Refresh()
EndIf
	

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} J145VlHS()
Função para validar o calculo de Hora Revisada
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function J145VlHS()		
Local lRet := .T.		
Local lPodeFrac := SuperGetMV( 'MV_JURTS3',, .F. ) //Indica se as uts ou o tempo pode ser possuir frações da unidade de tempo
Local nMultiplo := SuperGetMV( 'MV_JURTS1',, 10  ) //Define a quantidade de minutos referentes a 1 UT
Local cMsg		:= ""                                   
//Local nUTRNum := Val(nUTR)

If !Empty(cHsR)
 	If !lPodeFrac
	   	nUTR  :=  val(JURA144C1(3, 1, cHsR)) //UT Revisada
 		If ((nUTR - Round(nUTR,0)) != 0 )
			nUTR  := VAL( JURA144C1(1 , 1, str(round(nUTR,0)) ) )
			nTmpR := VAL( JURA144C1(1 , 2, str(round(nUTR,0)) ) )
			cHsR  := Transform(PADL(JURA144C1(1 , 3, str(round(nUTR,0)) ), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))     
			
			cMsg := STR0048 + Alltrim( Str( nMultiplo ) ) + STR0049 //##"Só é permitido apontar tempos múltipos de " ### " minutos!"
			cMsg := cMsg + (CRLF) + STR0050  //"O tempo foi reajustado para um valor válido."
			JurMsgErro(cMsg)
		Else
			nUTR  := val(JURA144C1(3, 1, cHsR)) //UT Revisada
			cHsR  := Transform(PADL(JURA144C1(3, 3, cHsR ), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))  //HH:MM Revisada
		EndIf
    Else
 		nUTR  :=  val(JURA144C1(3, 1, cHsR)) //UT Revisada
		nTmpR :=  val(JURA144C1(3, 2, cHsR)) //hora fracionada Revisada
	EndIf
Else
	nUTR  :=  0
	oUTR:Refresh()
	nTmpR :=  0
	oTmpR:Refresh()
EndIf	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J145WCPO(cCampo)
Função para When dos campos da tela de alteração de TS em lote
                                                                                                             
@Param cCampo Campo a ser validado

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function J145WCPO(cCampo)
Local lRet := .F.
Local nTipoApon := SuperGetMV( 'MV_JURTS2',, 1 )

	Do Case
		Case nTipoApon == 1 .and. cCampo == 'UTR'
			lRet := .T.
		Case nTipoApon == 2 .and. cCampo == 'TEMPOR'
			lRet := .T.
		Case nTipoApon == 3 .and. cCampo == 'HORAR'
			lRet := .T.
	EndCase

Return lRet
    
//-------------------------------------------------------------------
/*/{Protheus.doc} JA145ALT()
Alterar os Time Sheets em Lote

@author Luciano Pereira dos Santos
@since 10/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA145ALT()
Local lRet := .T.
	Processa( {|| lRet := JA145ALT2() } , STR0016, STR0057, .F. ) // "Alteração de Time Sheets em lote" "Aguarde..."
Return lRet

Static Function JA145ALT2()
Local aArea      := GetArea()   
Local aAreaNX0   := NX0->(GetArea())
Local lRet       := .T.
Local cMarca     := oBrw145:Mark()
Local lInvert    := oBrw145:IsInvert()
Local cFiltro    := cDefFiltro
Local oModel	 := Nil
Local nCountNue  := 0
Local nPosicao	 := NUE->(RECNO())
Local nQtdNUE    := 0
Local cMemoLog	 := ""
Local aErro		 := {}
Local nCount     := 0		
Local cFileLog   := ""		
Local cCodTS := '' 
Local lLiberaTudo, lLibAlteracao, aRetBlqTS 

If	!lChkCli .AND. !lChkAdv .AND. !lChkAdv .AND. !lChkUtr .AND. !lChkDt .AND. !lChkRet .AND. !lChkFas .AND. !lChkAtiv 
	JurMsgErro(STR0045) //"Informe um item para alterar!"
	lRet := .F.
EndIf

If 	lRet .AND. (;
	lChkCli 	.AND. (Empty(cCliOr) .OR. Empty(cLojaOr) .OR. Empty(cCasoOr)) .OR. ;
	lChkAdv 	.AND. Empty(cSigla)   .OR. ;
	lChkAtiv 	.AND. Empty(cAtiv) .OR. ;
	lChkDt 		.AND. Empty(dDataTs) .OR. ;
	lChkRet 	.AND. Empty(cRetif) .OR. ;
	lChkFas 	.AND. (Empty(cFase) .OR. Empty(cTaref) .OR. Empty(cAtvEbi)) )
  	
  	JurMsgErro(STR0044) //"Todos os itens marcados devem ser preenchidos!"
	lRet := .F.

EndIf

If !Empty(cClior) .and. lRet
	If (JAUSAEBILL(cCliOr,cLojaOr)) .and. (Empty(cFase) .Or. Empty(cTaref) .Or. Empty(cAtvEbi))
		JurMsgErro(STR0041) //"Cliente EBilling, informe a fase, a tarefa e atividade ebilling!"
		lChkFas := .T.
		ValFas()
		lRet := .F.
	EndIf
EndIf

If lREt
	
	If Empty(cFiltro)
		cFiltro += "(NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
	Else
		cFiltro += " .And. (NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
	EndIf
	
	cAux := &( '{|| ' + cFiltro + ' }')
	NUE->( dbSetFilter( cAux, cFiltro ) )
	NUE->( dbSetOrder(1) )
	
	NUE->(dbgotop())
 	NUE->(dbEVal({||nQtdNUE++},, {||!EOF()} ))
	If nQtdNUE == 0
		JurMsgErro(STR0046) //"Não há dados marcados para execução em lote!"
		lRet := .F.
	EndIF
	
	If lRet .and. MsgYesNo( STR0053 ) //"Todos os registros marcados serão alterados. Deseja Continuar?" 
		ProcRegua(nQtdNUE)
		oModelFW := FWLoadModel("JURA144")
		JurSetRules(oModelFW, "NUEMASTER",, "NUE",, )
		NUE->(dbgotop())
		
		AutoGrLog(STR0016) //"Alteração de Time-sheets em lote"
		AutoGrLog(Replicate('-',65) + CRLF) 
		
		While !(NUE->( EOF() ))
          aRetBlqTS :=  JBlqTSheet(NUE->NUE_DATATS)
          lLiberaTudo   := aRetBlqTS[1]
          lLibAlteracao := aRetBlqTS[3]
		   If !lLiberaTudo .And. !lLibAlteracao 
		      cCodTS += AllTrim(NUE->NUE_COD)+"; "
		      NUE->( dbSkip() )
		      Loop
		   EndIf 
		
			oModelFW:SetOperation( 4 )
			oModelFW:Activate()
			nCount++
			
			If !Empty(cCliOr)
				lRet := oModelFW:SetValue("NUEMASTER","NUE_CGRPCL", cCliGrp)
				If lRet
					lRet := oModelFW:SetValue("NUEMASTER","NUE_CCLIEN", cClior)
					If lRet
						lRet := oModelFW:SetValue("NUEMASTER","NUE_CLOJA", cLojaOr)
					    If lRet
					    	lRet := oModelFW:SetValue("NUEMASTER","NUE_CCASO", cCasoOr)
					    EndIf
					EndIf
				EndIf
			EndIf
			
			If !Empty(cSigla) .and. lRet
				lRet := oModelFW:SetValue("NUEMASTER","NUE_SIGLA2", cSigla)
			EndIf
			
			If !Empty(cAtiv) .and. lRet
				lRet :=	oModelFW:SetValue("NUEMASTER","NUE_CATIVI", allTrim(cAtiv))
				If Empty(FwFldGet("NUE_DESC"))
					lRet :=	oModelFW:SetValue("NUEMASTER","NUE_DESC", JurGetDados('NRC',1,xFilial('NRC')+Alltrim(cAtiv),'NRC_DESC') )
				EndIf 
				
			EndIf
			
			If lChkUtr .and. lRet
				lRet := oModelFW:SetValue("NUEMASTER","NUE_UTR", nUTR)
			EndIf
			
			If !Empty(dDataTs) .and. lRet
				lRet :=	oModelFW:SetValue("NUEMASTER","NUE_DATATS", dDataTs)
			EndIf
			
			If !Empty(cRetif) .and. lRet
				lRet :=	oModelFW:SetValue("NUEMASTER","NUE_CRETIF",allTrim(cRetif))
			EndIf
			
			If !Empty(cFase) .and. lRet
				lRet :=	oModelFW:SetValue("NUEMASTER","NUE_CFASE", allTrim(cFase))
			EndIf
			
			If !Empty(cTaref) .and. lRet
				lRet :=	oModelFW:SetValue("NUEMASTER","NUE_CTAREF",allTrim(cTaref))
			EndIf
			
			If !Empty(cAtvEbi) .and. lRet
				lRet :=	oModelFW:SetValue("NUEMASTER","NUE_CTAREB", allTrim(cAtvEbi))
			EndIf
			
			If lRet := oModelFW:VldData()
				oModelFW:CommitData()
				ncountNUE++

				RecLock("NUE",.F.)
				NUE->NUE_OK		:= "" 
				NUE->(MsUnlock())
				NUE->(DbCommit())
				
			Else
			 	aErro := oModelFW:GetErrorMessage()
			 	
				cMemoLog := ( STR0061 + NUE->NUE_COD        ) + CRLF //"Time Sheet: "
				If !Empty(AllToChar(aErro[4]))
					cMemoLog +=( STR0062 + AllToChar(aErro[4]) ) + CRLF //"Campo: "
				EndIf
				cMemoLog +=( STR0059 + AllToChar(aErro[6]) ) + CRLF //"Erro: "
			 	AutoGrLog(cMemoLog) //Grava o Log
			 	cMemoLog := ""  // Limpa a critica para o proximo TimeSheet
			EndIf
		
			oModelFW:DeActivate()

			IncProc(STR0057 + " " + AllTrim(Str(nCount)) + " / " + AllTrim(Str(nQtdNUE))) //#"Aguarde..." 

			lRet := .T.  //Volta para .T. para validar o próximo TS
			NUE->( dbSkip())
			
		EndDo                             
		
		cMemoLog := CRLF + Replicate('-',65) + CRLF
		If (nCountNUE) != 0
			cMemoLog += AllTrim(str(nCountNUE)) + STR0042+ CRLF //" Time-sheet(s) alterado(s) com sucesso!"
			EndIf
		If (nQtdNUE - nCountNUE) != 0
			cMemoLog += AllTrim(Str(nQtdNUE - nCountNUE)) + STR0060 + CRLF //# " Time-sheet(s) não alterado(s)!"
		EndIf	
		
		If ! Empty(cCodTS)  
		   cMemoLog += Replicate('-',65) + CRLF 
          cMemoLog += STR0063 + cCodTS  // "Você não tem permissão para alterar os seguintes Time Sheets: "
          If nCountNUE == 0
             lRet := .F.
          EndIf
		EndIf	
		
		cMemoLog += Replicate('-',65) + CRLF 
		AutoGrLog(cMemoLog)
				
		cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
		NUE->( dbSetFilter( cAux, cDefFiltro ) )
		
		NUE->(DbGoTO(nPosicao))
		
		JurLogLote()  // Mostra o Log da operação

	Else	
		lRet := .F.
	EndIf
	
EndIf

RestArea( aAreaNX0 )	
RestArea( aArea )


Return (lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} JA145REV()
Revalorisar os Time Sheets em Lote

@author Luciano Pereira dos Santos
@since 10/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA145REV()
Local lRet := .T.
	Processa( {|| lRet := JA145REV2() } , STR0016, STR0057, .F. ) // "Alteração de Time Sheets em lote" "Aguarde..."
Return lRet

Static Function JA145REV2()
Local aArea      := GetArea()
Local lRet       := .T.
Local cMarca     := oBrw145:Mark()
Local lInvert    := oBrw145:IsInvert()
Local cFiltro    := cDefFiltro
Local cMsg		   := ''
Local cOBS       := ''
Local oModel	   := Nil
Local oStruct	   := Nil
Local nCountNue  := 0
Local nPosicao	 := NUE->(RECNO())
Local nQtdNUE    := 0
Local cCodTS := '' 
Local lLiberaTudo, lLibAlteracao, aRetBlqTS 

If Empty(cFiltro)
	cFiltro += "(NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
Else
	cFiltro += " .And. (NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
EndIf    

cAux := &( '{|| ' + cFiltro + ' }')
NUE->(dbSetFilter( cAux, cFiltro ))
NUE->(dbSetOrder(1))

NUE->(dbgotop())
NUE->(dbEVal({||nQtdNUE++},, {||!EOF()} ))
If nQtdNUE == 0
	JurMsgErro(STR0046) //"Não há dados marcados para execução em lote!"
	lRet := .F.
EndIF

If lRet .and. MsgYesNo( STR0053 + " ("+AllTrim(Str(nQtdNUE))+" TSs)" ) //"Todos os registros marcados serão alterados. Deseja Continuar?"
	ProcRegua(nQtdNUE)
	nCountNUE := 0
	NUE->(dbgotop())
	While !(NUE->(EOF()))
       aRetBlqTS :=  JBlqTSheet(NUE->NUE_DATATS)
       lLiberaTudo   := aRetBlqTS[1]
       lLibAlteracao := aRetBlqTS[3]
		If !lLiberaTudo .And. !lLibAlteracao 
		   cCodTS += AllTrim(NUE->NUE_COD)+"; "
		   NUE->( dbSkip() )
		   Loop
		EndIf 
	
		If JA144VALTS(NUE->NUE_COD, .T.)
			RecLock("NUE",.F.)
			NUE->NUE_OK := " "
			MsUnlock()
			ncountNUE++
		EndIf

		IncProc(STR0057 + " " + AllTrim(Str(nCountNUE)) + " / " + AllTrim(Str(nQtdNUE)))//"Remanejando TS: " e " de " 

		NUE->( dbSkip())                            
	EndDo
	
	cMsg := str(ncountNUE) + STR0043 //" lançamentos revalorizados!"
	
	If ! Empty(cCodTS)  
	   cMsg := cMsg + Chr(13) + Chr(10) + STR0063 + cCodTS  // "Você não tem permissão para alterar os seguintes Time Sheets: "
	EndIf
	
	ApMsgInfo( cMsg )
	
EndIf

cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
NUE->( dbSetFilter( cAux, cDefFiltro ) )

RestArea( aArea )	 
NUE->(DbGoTO(nPosicao))

Return
