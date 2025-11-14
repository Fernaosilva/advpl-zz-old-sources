#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "JURA143.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA143
Inclusão de WO - Despesas

@author David Gonçalves Fernandes
@since 29/12/2009
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURA143()
Private oBrw143
Private lMarcar := .F.

	oBrw143 := FWMarkBrowse():New()
	
	If !IsInCallStack( 'JURA049' )
		oBrw143:SetDescription( STR0007 )
	Else
	    oBrw143:SetDescription( STR0012 )
	EndIf    
	
	oBrw143:SetAlias( "NVY" )             
	oBrw143:SetMenuDef( "JURA143" ) // Redefine o menu a ser utilizado
	oBrw143:SetLocate()
	oBrw143:SetFilterDefault( "NVY_SITUAC == '1'" )
	oBrw143:SetFieldMark( 'NVY_OK' )
	oBrw143:bAllMark := { ||  JurMarkALL(oBrw143, "NVY", 'NVY_OK', lMarcar := !lMarcar ), oBrw143:Refresh()  }
	JurSetLeg( oBrw143, "NVY" )
	JurSetBSize( oBrw143 )
	oBrw143:Activate()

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
aAdd( aRotina, { STR0002, "VIEWDEF.JURA143", 0, 2, 0, NIL } ) // "Visualizar"
/*
aAdd( aRotina, { STR0003, "VIEWDEF.JURA143", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA143", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA143", 0, 5, 0, NIL } ) // "Excluir"
*/
aAdd( aRotina, { STR0013, "JA143SET()", 0, 6, 0, NIL } ) // "WO"
If IsInCallStack( 'JURA049' )
	aAdd( aRotina, { STR0014, "JA143DLG()", 0, 6, 0, NIL } ) // "Alterar lote" 
EndIf 

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de WO - Despesas

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA143" )
Local oStructNVY := FWFormStruct( 2, "NVY" )


JurSetAgrp( 'NVY',, oStructNVY )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA143_NVY", oStructNVY, "NVYMASTER"  )
oView:CreateHorizontalBox( "NVYFIELDS", 100 )
oView:SetOwnerView( "JURA143_NVY", "NVYFIELDS" )

If !IsInCallStack( 'JURA049' )
	oView:SetDescription( STR0007 ) // "WO - Despesas"
else
	oView:SetDescription( STR0012 ) // "Operações em lote - Despesas"
EndIf

oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de WO - Despesas

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0

@obs NVYMASTER - Dados do WO - Despesas

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNVY    := FWFormStruct( 1, "NVY" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA143", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NVYMASTER", NIL, oStructNVY, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de WO - Despesas"
oModel:GetModel( "NVYMASTER" ):SetDescription( STR0009 ) // "Dados de WO - Despesas"
JurSetRules( oModel, "NVYMASTER",, "NVY",,  )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA143SET
Envia os Lançamentos para WO: Cria um registro na Tabela de WO, 
vincula os lançamentos ao número do WO e 
atualiza o valor dos lançamentos na tabela WO Caso
                                                                                                             
@param 	cTipo  	Tipo da alteração a ser executada nas Despesas

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA143SET()
Local lRet			:= .T.
Local aArea		:= GetArea()
Local cMarca		:= oBrw143:Mark()
Local nCountNVY	:= 0
Local cFiltro		:= ''
Local cDefFiltro	:= "NVY_SITUAC == '1'"
Local cMsg			:= ''
Local aOBS			:= {}

cFiltro   := oBrw143:oBrowse:OFWFILTER:GetExprADVPL()

If Empty(cFiltro)
	cFiltro += "(NVY_OK == '" + cMarca + "')"
Else
	cFiltro += " .And. (NVY_OK == '" + cMarca + "')"
EndIf

cAux := &( '{|| ' + cFiltro + ' }')
NVY->( dbSetFilter( cAux, cFiltro ) )
NVY->( dbSetOrder(1) )

NVY->(DbEval({||nCountNVY++}))

If nCountNVY == 0
	JurMsgErro(STR0029) //"Não há dados marcados para execução em lote!"
	lRet := .F.
EndIF

If lRet .and. MsgYesNo( STR0034 ) //"Todos os registros marcados serão alterados. Deseja Continuar?" 
	aOBS := JurMotWO('NUF_OBSEMI', STR0007, STR0037 )  
		
	If !Empty(aOBS)
		nCountNVY := JAWOLANCTO(2, /*,aCampos,*/ aOBS, cFiltro, cDefFiltro)
		cMsg := Replicate('-',65) + CRLF + Alltrim(str(nCountNVY)) + STR0011 //" lançamentos alterados."
		AutoGrLog(cMsg)
		If ExistBlock('JA143ADD')
			ExecBlock('JA143ADD',.F.,.F.,{ cFiltro, cDefFiltro } )
		EndIf
	EndIf

EndIf

cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
NVY->( dbSetFilter( cAux, cDefFiltro ) )

If !Empty(cMsg)
	If JurGetLog()
		AutoGrLog( cMsg )
		JurLogLote()  // Mostra o Log da operação
	Else
		JurLogLote() //Descarta o arquivo de log utlizado
		ApMsgInfo( cMsg )
	EndIf
EndIf

RestArea( aArea )

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JA143DLG()
Monta a tela para Alteração de Despesas.
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------

Function JA143DLG()
Local aArea       := GetArea()
Local lRet        := .T.
Local cMarca      := oBrw143:Mark()
Local cDefFiltro  := "NVY_SITUAC == '1'"
Local cFiltro     := cDefFiltro
Local nCountNVY	  := 0
Local cAlias      := "NVY"

Private oLkUpSA1  := __FWLookUp('SA1NUH')
Private oCliOr    := Nil
Private oDesCli   := Nil 
Private oLojaOr   := Nil
Private oCasOr    := Nil
Private oAdv      := Nil 
Private oDesAdv   := Nil  
Private oDesCas   := Nil 
Private oDesp     := Nil
Private oDesDesp  := Nil
Private aCobra    := {" ",STR0026,STR0027} 
Private cCobra    := aCobra[1]
Private cSigla  	:= CriaVar('NVY_SIGLA', .F.)
Private oObsCob	  := Nil

Private oChkCli   := Nil
Private oChkDesp  := Nil
Private oChkCob   := Nil
Private oChkAdv   := Nil 

Private oDlg
Private cCliOr    := CriaVar('NVY_CCLIEN')
Private cDesCli   := ""
Private cLojaOr   := CriaVar('NVY_CLOJA')
Private cCliGrp   := CriaVar('NVY_DGRUPO')
Private cCasoOr   := CriaVar('NVY_CCASO')
Private cDesCas   := ""
Private cAdv	  := CriaVar('NVY_CPART')
Private cDesAdv   := ""
Private cDesp     := CriaVar('NVY_CTPDSP')
Private cDesDesp  := ""
Private cObsCob	  := CriaVar('NVY_OBSCOB')

Private lChkCli   := .F.
Private lChkDesp  := .F.
Private lChkCob   := .F. 
Private lChkAdv   := .F.

If Empty(cFiltro)
	cFiltro += "(NVY->NVY_OK == '" + cMarca + "')" + " .AND. (NVY->NVY_FILIAL = '" + xFilial( "NVY" ) + "')"
Else
	cFiltro += " .And. (NVY->NVY_OK == '" + cMarca + "')" + " .AND. (NVY->NVY_FILIAL = '" + xFilial( "NVY" ) + "')"
EndIf

cAux := &( '{|| ' + cFiltro + ' }')
NVY->( dbSetFilter( cAux, cFiltro ) )
NVY->( dbSetOrder(1) )

NVY->(DbEval({||nCountNVY++}))

If nCountNVY == 0
	JurMsgErro(STR0029) //"Não há dados marcados para execução em lote!"
	lRet := .F.
EndIF

If lRet
	
	DEFINE MSDIALOG oDlg TITLE STR0015 FROM 0,0 TO 340,520 PIXEL //"Alteração de Despesas em lote"
	
	oLkUpSA1:SetRetFunc( { |x,y| LRetSA1(x, y, @cCliOr, @cLojaOr   ) } )
	
	// y    x
	@ 015, 005 CheckBox oChkCli Var lChkCli Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change JurValCli(cAlias)
	@ 005, 015 Say AllTrim(JURX3INFO( "NVY_CCLIEN", "X3_TITULO" )) Size 030,008 PIXEL OF oDlg	//"Cód Cliente"
	@ 015, 015 MsGet oCliOr Var cCliOr Size 060, 009 Pixel Of oDlg F3 'SA1NUH';
	Valid Iif(!Empty(cCliOr),JurDesCli(cAlias),.F.) .Or. ExistCpo( 'SA1', cCliOr ) When lChkCli HasButton
	oCliOr:bF3 := {|a,b,c| Iif(oLkUpSA1:Activate(cCliOr+cLojaOr),;
	(oLkUpSA1:ExecuteReturn(oCliOr),oCliOr:lModified := .T.,oLojaOr:lModified := .T.,oLojaOr:Refresh(),JurDesCli(cAlias) ),Nil), oLkUpSA1:DeActivate()}

	@ 005,085 Say AllTrim(JURX3INFO( "NVY_CLOJA", "X3_TITULO" )) Size 030,008 PIXEL OF oDlg	//"Cód Loja"
	@ 015,085 MsGet oLojaOr Var cLojaOr Size 030,009 PIXEL OF oDlg;
	Valid Iif(!Empty(cLojaOr),JurDesCli(cAlias),.F.) .Or. ExistCpo( 'SA1', cCliOr+cLojaOr ) When lChkCli HasButton
		
	@ 005,130 Say AllTrim(JURX3INFO( "NVY_DCLIEN", "X3_TITULO" )) Size 120,008 PIXEL OF oDlg	//"Nome cliente"
	@ 015,130 MsGet oDesCli Var cDesCli When Iif(Empty(cDesCli).and.lChkCli,.T.,.F.) Size 120,009 PIXEL OF oDlg HasButton
	//----------------
	
	@ 030,015 Say AllTrim(JURX3INFO( "NVY_CCASO", "X3_TITULO" )) Size 030,008 PIXEL OF oDlg	//"Cód Caso"
	@ 040,015 MsGet oCasoOr Var cCasoOr F3 "NVEORI" Size 060,009 PIXEL OF oDlg Valid JurVlTra(cAlias) When lChkCli HasButton

	@ 030,085 Say AllTrim(JURX3INFO( "NVY_DCASO", "X3_TITULO" )) Size 120,008 PIXEL OF oDlg	//"Título Caso"
	@ 040,085 MsGet oDesCas Var cDesCas When Iif(Empty(cDesCas).and.lChkCli,.T.,.F.) Size 120,009 PIXEL OF oDlg HasButton
	//-----------------
	
	@ 065,005 CheckBox oChkAdv Var lChkAdv Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change JurValAdv(cAlias)
	@ 055,015 Say AllTrim(JURX3INFO( "NVY_SIGLA", "X3_TITULO" )) Size 030,008  PIXEL OF oDlg  //"Sig Solicita"
	@ 065,015 MsGet oAdv Var cSigla F3 'RD0ATV' Size 060,009 PIXEL OF oDlg Valid Iif(Empty(cSigla),JurDesAdv(),.F.) .Or.;
	Iif(ExistCpo('RD0', cSigla, 9), JurDesAdv(),.F.) When lChkAdv HasButton
	
	@ 055,085 Say AllTrim(JURX3INFO( "NVY_DPART", "X3_TITULO" )) Size 120,008 PIXEL OF oDlg	//"Nome Solicita"
	@ 065,085 MsGet oDesAdv Var cDesAdv When Iif(Empty(cDesAdv).and.lChkAdv,.T.,.F.) Size 120,009 PIXEL OF oDlg HasButton
	
	
	//-----------------
	@ 090,005 CheckBox oChkDesp Var lChkDesp Size 008, 008 Pixel Of oDlg; //"Ativar"
	On Change ValDesp()
	@ 080,015 Say AllTrim(JURX3INFO( "NVY_CTPDSP", "X3_TITULO" )) Size 030,008  PIXEL OF oDlg  //"Cód Tp Desp"
	@ 090,015 MsGet oDesp Var cDesp F3 'NRH' Size 060,009 PIXEL OF oDlg Valid Iif(Empty(cDesp),DesDesp(),.F.) .Or.;
	Iif(ExistCpo('NRH', cDesp), DesDesp(),.F.) When lChkDesp HasButton
	
	@ 080,085 Say AllTrim(JURX3INFO( "NVY_DTPDSP", "X3_TITULO" )) Size 120,008 PIXEL OF oDlg	//"Desc Tp Desp"
	@ 090,085 MsGet oDesDesp Var cDesDesp When Iif(Empty(cDesp).and.lChkDesp,.T.,.F.) Size 120,009 PIXEL OF oDlg HasButton

	//------------------
	@ 115,005 CheckBox oChkCob Var lChkCob Size 008, 008 Pixel Of oDlg  ; //"Ativar"
	On Change ValCob()
	@ 105,015 Say AllTrim(JURX3INFO( "NVY_COBRAR", "X3_TITULO" )) Size 030,008  PIXEL OF oDlg //"Cobrar?"
	oCobra:= TComboBox():New(115,015,{|u|if(PCount()>0,cCobra:=u,cCobra)},;
	aCobra,050,009,oDlg,,,,,,.T.,,,,{|| lChkCob},,,,,'cCobra')
	
	@ 105,085 Say AllTrim(JURX3INFO( "NVY_OBSCOB", "X3_TITULO" )) Size 120,008 PIXEL OF oDlg	//"Obs Não Cob"
	@ 115,085 MsGet oObsCob Var cObsCob When Iif((oCobra:nAt==3).and.lChkCob,.T.,.F.) Size 120,009 PIXEL OF oDlg HasButton
	
	
	//y  x -------------
	@ 145,160 Button STR0030 Size 037,012 PIXEL OF oDlg;  //-- "Alterar"
	Action {|| IIf(JA143ALT(),oDlg:End(),Nil)}
	@ 145,210 Button STR0031 Size 037,012 PIXEL OF oDlg Action oDlg:End() //"Sair"
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
EndIf

cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
NVY->( dbSetFilter( cAux, cDefFiltro ) )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ValDesp()
Função habilitar/ Desabilitar o Tipo de Despesa da alteração de DP em lote
                                                                                                             
@Param cCampo Campo a ser validado

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//------------------------------------------------------------------- 

Static Function ValDesp()
Local lRet := .T.
If lChkDesp   
	oDesp:Enable()
	oDesp:Refresh()
	oDesDesp:Enable()
	oDesDesp:Refresh()
Else
    cDesp:= CriaVar('NVY_CTPDSP')
	oDesp:Disable()
	oDesp:Refresh()
	cDesDesp   := ""
	oDesDesp:Disable()
	oDesDesp:Refresh()
EndIf
Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValCob()
Função habilitar/ Desabilitar o Cobrar? da alteração de Despesa em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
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
/*/{Protheus.doc} JA143ALT()
Alterar as Despesas em Lote

@author Luciano Pereira dos Santos
@since 10/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function JA143ALT()
Local lRet := .T.
	Processa( {|| lRet := JA143ALT2() } , STR0015, STR0038, .F. ) // "Alteração de Despesas em lote" "Aguarde..."
Return lRet


Static Function JA143ALT2()
Local aArea      := GetArea()
Local aAreaNX0   := NX0->(GetArea())
Local lRet       := .T.
Local cMarca     := oBrw143:Mark()
Local cDefFiltro := "NVY_SITUAC == '1'"
Local cFiltro    := cDefFiltro
Local oModel	 := Nil
Local nCountNVY  := 0
Local cCobOld	 := ""
Local cCobNew	 := AllTrim(Str((oCobra:nAt)-1))	
Local nPosicao	 := NVY->(RECNO())
Local nPosNVY	 := 0 	
Local lJA143LOT  := ExistBlock( 'JA143LOT' )
Local cPrefat	 := ""
Local cMemoLog	 := ""
Local aErro		 := {}
Local nQtdNVY    := 0
Local nCount	 := 0
Local cFileLog   := ""

If Empty(cCliOr) .and. Empty( cDesp) .and. Empty( cCobra);
  .and. Empty(cCasoOr) .and. Empty(cLojaOr) .and. Empty(cSigla) 
	JurMsgErro(STR0025) //"Informe um item para alterar!"
	lRet := .F.
EndIf

If !Empty(cClior) .Or. !Empty(cLojaOr) .and. lRet
	If Empty(cCasoOr)
		JurMsgErro(STR0024) //"Informe cliente, loja e caso!"
		lRet := .F.
	EndIf
EndIf

If !Empty(cCasoOr) .and. lRet
	If Empty(cClior) .Or. Empty(cLojaOr)
		JurMsgErro(STR0025) //"Informe cliente, loja e caso!"
		lRet := .F.
	EndIf
EndIf

If (cCobNew == "2") .and. Empty(cObsCob) .and. lRet
	JurMsgErro(STR0036) //"A observação de não cobrável é obrigatória!"
	lRet := .F.
EndIf


If lRet .AND. ExistBlock( 'JA143CAN' )
	/*
	PARAMIXB
	Variavel
	oBrw143 [01] O  Objeto de MarkBrowse
	lChkCli	[02] L	.T. Indica operação de Cliente/Loja/Caso
	cCliOr	[03] C	Cód. Cliente
	cLojaOr	[04] C 	Cód. Loja
	cCasoOr	[05] C 	Cód. Caso
	lChkAdv	[06] L	.T. Indica operação com Participante (Sigla)
	cSigla	[07] C 	Sigla Solicit.
	lChkDesp[08] L 	.T. Indica operação com Tipo de Despesa
	cDesp	[09] C 	Cód. Tipo Despesa
	lChkCob	[10] L 	.T. Indica operação de cobrar
	cCobra	[11] C  Cobrar Sim/Não
	cObsCob [12] C  Observação para Não Cobrar
	*/
	lRet := ExecBlock( 'JA143CAN', .F., .F. , {oBrw143,lChkCli,cCliOr,cLojaOr,cCasoOr,lChkAdv,cSigla,lChkDesp,cDesp,lChkCob,cCobra,cObsCob} )
EndIf

If lRet
	
	If Empty(cFiltro)
		cFiltro += "(NVY->NVY_OK == '" + cMarca + "')" + " .AND. (NVY->NVY_FILIAL = '" + xFilial( "NVY" ) + "')"
	Else
		cFiltro += " .And. (NVY->NVY_OK == '" + cMarca + "')" + " .AND. (NVY->NVY_FILIAL = '" + xFilial( "NVY" ) + "')"
	EndIf
	
	cAux := &( '{|| ' + cFiltro + ' }')
	NVY->( dbSetFilter( cAux, cFiltro ) )
	NVY->( dbSetOrder(1) )
	
	NVY->(DbEval({||nQtdNVY++}))
	
	If nQtdNVY == 0
		JurMsgErro(STR0029) //"Não há dados marcados para execução em lote!"
		lRet := .F.
	EndIF
	
	If lRet .and. MsgYesNo( STR0034 ) //"Todos os registros marcados serão alterados. Deseja Continuar?" 
		ProcRegua(nQtdNVY)
		NVY->( dbgotop() )
		
		AutoGrLog(STR0015) //"Alteração de Time-sheets em lote"
		AutoGrLog(Replicate('-',65) + CRLF) 
		
		While !(NVY->( EOF() ))
			nPosNVY	:= NVY->(RECNO())  // salva a posição do regitro antes ativar o model
			nCount++ //regua
			
			oModelFW  := FWLoadModel( "JURA049" )
			JurSetRules( oModelFW, "NVYMASTER",, "NVY",,  )
			oModelFW:SetOperation( 4 )
			oModelFW:Activate()
			
			NVY->(DbGoTO(nPosNVY))  //reposiciona o registro
			
			If !Empty(cCliOr)
				oModelFW:ClearField("NVYMASTER","NVY_CCASO")
				oModelFW:ClearField("NVYMASTER","NVY_CLOJA")
				oModelFW:ClearField("NVYMASTER","NVY_CCLIEN")
				oModelFW:ClearField("NVYMASTER","NVY_CGRUPO")				
				lRet := oModelFW:SetValue("NVYMASTER","NVY_CCLIEN", cClior)
				If lRet
					lRet := oModelFW:SetValue("NVYMASTER","NVY_CLOJA", cLojaOr)
					If lRet
						lRet := oModelFW:SetValue("NVYMASTER","NVY_CGRUPO", cCliGrp)
						If lRet
							lRet := oModelFW:SetValue("NVYMASTER","NVY_CCASO", cCasoOr)
						EndIf
					EndIf
				EndIf
				JA049VALC()
			EndIf
			
			If !Empty(cSigla)
				lRet := oModelFW:SetValue("NVYMASTER","NVY_SIGLA", cSigla)
			EndIf
			
			If !Empty(cDesp) .and. lRet
				lRet :=	oModelFW:SetValue("NVYMASTER","NVY_CTPDSP", cDesp)
				JA049VALC()
			EndIf
			
			If !Empty(cCobra) .and. lRet
				cCobOld :=	oModelFW:GetValue("NVYMASTER","NVY_COBRAR")
				
				If cCobOld != cCobNew
					lRet :=	oModelFW:SetValue("NVYMASTER","NVY_COBRAR", cCobNew)
					JA49VLDCB()
					If cCobNew == "2"
						lRet :=	oModelFW:SetValue("NVYMASTER","NVY_OBSCOB", cObsCob)
					EndIF
				EndIf
			EndIf
			
			If lRet := oModelFW:VldData()

				oModelFW:CommitData()
				ncountNVY++
				
				RecLock("NVY",.F.)
				NVY->NVY_OK		:= "" 
				NVY->(MsUnlock())
				NVY->(DbCommit())
							
			Else
				aErro := oModelFW:GetErrorMessage()
			 	
			 	cMemoLog +=( STR0039 + NVY->NVY_COD        ) + CRLF //"Despesa: "
				If !Empty(AllToChar(aErro[4]))
					cMemoLog +=( STR0040 + AllToChar(aErro[4]) ) + CRLF //"Campo: "
				EndIf
				cMemoLog +=( STR0041 + AllToChar(aErro[6]) ) + CRLF //"Erro: "
			 	AutoGrLog(cMemoLog) //Grava o Log
			 	cMemoLog := ""  // Limpa a critica para o proximo TimeSheet
		
			EndIf
			
			oModelFW:DeActivate()
			
			IncProc(STR0038 + " " + AllTrim(Str(nCount)) + " / " + AllTrim(Str(nQtdNVY))) //#"Aguarde..."
			
			If lJA143LOT
				/*
				PARAMIXB
				Variavel 
				lRet	[01] L	Operação realizada (.T.) ou não (.F.) para a despesa
				lChkCli	[02] L	.T. Indica operação de Cliente/Loja/Caso  
				cCliOr	[03] C	Cód. Cliente
				cLojaOr	[04] C 	Cód. Loja
				cCasoOr	[05] C 	Cód. Caso
				lChkAdv	[06] L	.T. Indica operação com Participante (Sigla) 
				cSigla	[07] C 	Sigla Solicit.
				lChkDesp[08] L 	.T. Indica operação com Tipo de Despesa
				cDesp	[09] C 	Cód. Tipo Despesa
				lChkCob	[10] L 	.T. Indica operação de cobrar
				cCobra	[11] C  Cobrar Sim/Não
				cObsCob [12] C  Observação para Não Cobrar
				*/
				ExecBlock( 'JA143LOT', .F., .F. , {lRet,lChkCli,cCliOr,cLojaOr,cCasoOr,lChkAdv,cSigla,lChkDesp,cDesp,lChkCob,cCobra,cObsCob} )
			EndIf	
			
			lRet := .T.  //Volta para .T. para validar a próxima DP
			NVY->( dbSkip())
		EndDo
		
		cMemoLog := CRLF + Replicate('-',65) + CRLF
		If (ncountNVY) != 0
			cMemoLog += AllTrim(str(ncountNVY)) + STR0028 + CRLF //" Despesa(s) alterada(s) com sucesso!"
			EndIf
		If (nQtdNVY - ncountNVY) != 0
			cMemoLog += AllTrim(Str(nQtdNVY - ncountNVY)) + STR0044 + CRLF //# " Time-sheet(s) não alterado(s)!"
		EndIf
		cMemoLog += Replicate('-',65) + CRLF 
		AutoGrLog(cMemoLog)
					
		cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
		NVY->( dbSetFilter( cAux, cDefFiltro ) )
		
		NVY->(DbGoTO(nPosicao))
		
		JurLogLote()  // Mostra o Log da operação
	
	Else	
		lRet := .F.
	EndIf
	
EndIf    
RestArea( aAreaNX0 )	
RestArea( aArea )	 

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} DesDesp()
Função para carregar a descrição de despesas
                                                                                                           

@author Luciano Pereira dos Santos
@since 10/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DesDesp()
Local lRet     := .T.
 
If !Empty(cDesp)	
    oDesDesp:Enable()
	oDesDesp:Refresh()
	cDesDesp := JurGetDados('NRH',1,xFilial('NRH')+Alltrim(cDesp),'NRH_DESC')
Else 
	cDesDesp := ""
	oDesDesp:Disable()
	oDesDesp:Refresh()
EndIf
Return (lRet) 
