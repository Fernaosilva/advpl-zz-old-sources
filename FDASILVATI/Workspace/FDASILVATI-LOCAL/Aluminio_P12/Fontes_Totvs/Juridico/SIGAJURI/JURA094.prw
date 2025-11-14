#INCLUDE "JURA094.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"

Static lRegAlterado := .F. //Verifica se ocorreu alguma inclusao ou alteracao em algum registro, informacao para o fonte JURA100-Andamentos.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA094
Valores em Discussão
@param  lChgAll		Permissão para alterar registros de outras Filiais	

@author Raphael Zei Cartaxo Silva
@since 20/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA094( cProcesso, oModel095, lChgAll, cBrwFilial )
Local oBrowse
Local aArea    := GetArea()
Local aAreaNSZ := NSZ->( GetArea() )
Default cProcesso  := ''
Default cBrwFilial := ''

Default oModel095  := FWModelActive()
Default lChgAll	  := .T. 

lRegAlterado := .F. //Verifica se ocorreu alguma inclusao ou alteracao em algum registro.

oBrowse := FWMBrowse():New()
oBrowse:SetChgAll( lChgAll ) 
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NSY" )
oBrowse:SetLocate()

If !Empty( cProcesso )
	oBrowse:SetFilterDefault( " NSY_FILIAL == '"+cBrwFilial+"' .AND. NSY_CAJURI == '" +cProcesso+ "'" )
EndIf
oBrowse:SetMenuDef( 'JURA094' )

JurSetBSize( oBrowse, '50,50,50' )
JurSetLeg( oBrowse, "NSY" )
oBrowse:Activate()

RestArea( aAreaNSZ )
RestArea( aArea )

Return lRegAlterado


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

@author Raphael Zei Cartaxo Silva
@since 20/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local aSubCor := {}
Local cGrpRest:= JurGrpRest()
Local lAnoMes := (SuperGetMV('MV_JVLHIST',, '2') == '1')

aAdd( aRotina, { STR0001, "PesqBrw"          , 0, 1, 0, .T. } ) // "Pesquisar"
If JA162AcRst('06')
	aAdd( aRotina, { STR0002, "VIEWDEF.JURA094"  , 0, 2, 0, NIL } ) // "Visualizar"
EndIf
If JA162AcRst('06', 3)
	aAdd( aRotina, { STR0003, "VIEWDEF.JURA094"  , 0, 3, 0, NIL } ) // "Incluir"
EndIf
If JA162AcRst('06', 4)
	aAdd( aRotina, { STR0004, "VIEWDEF.JURA094"  , 0, 4, 0, NIL } ) // "Alterar"
EndIf
If JA162AcRst('06', 5)
	aAdd( aRotina, { STR0005, "VIEWDEF.JURA094"  , 0, 5, 0, NIL } ) // "Excluir"
EndIf

If Empty(cGrpRest)
	If lAnoMes .And. JurExTabH()
		aAdd( aRotina, { STR0017, aSubCor               , 0, 1, 0, .T. } ) //"Correção Valores"
		aAdd( aSubCor, { STR0017, "JURCORVLRS('NSY')", 0, 3, 0, NIL } ) // "Correção Valores"
		aAdd( aSubCor, { STR0035, "JURCORVLRS('NSY',,.T.)", 0, 3, 0, NIL } ) // "Recálculo"
		aAdd( aRotina, { STR0033, "JCall179(NSY->NSY_COD,NSY->NSY_FILIAL)"      , 0, 3, 0, NIL } ) //"Histórico Valores"
	Else
		aAdd( aRotina, { STR0017, "JURCORVLRS('NSY')", 0, 6, 0, NIL } )
	EndIf
EndIf

If !('CORRESPONDENTES' $ cGrpRest .Or. 'CLIENTES' $ cGrpRest)
	If ('MATRIZ' $ cGrpRest .And. JA162AcRst('16', 2)) .Or. Empty(cGrpRest)
		aAdd( aRotina, { STR0017, "JURCORVLRS('NSY')", 0, 3, 0, NIL } ) // "Correção Valores"
	Endif
EndIf

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Valores em Discussão

@author Raphael Zei Cartaxo Silva
@since 20/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA094" )
Local oStruct := FWFormStruct( 2, "NSY" )
Local aBotoes := {}

JurSetAgrp( 'NSY',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA094_VIEW"   , oStruct   , "NSYMASTER"  )
oView:createHorizontalBox("FORMFIELD", 100)
oView:SetOwnerView( "JURA094_VIEW", "FORMFIELD" )
//oView:SetOwnerView( "JURA094_VIEW2", "CABEC" )
oView:SetDescription( STR0007 ) // "Valores em Discussão"
oView:EnableControlBar( .T. )

If Existblock( 'JA94RETBOT' )
	aBotoes := Execblock('JA94RETBOT', .F., .F.)
EndIf

If ( Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT01"} ) <= 0 ) ) .And. JA162AcRst('03')
	oView:AddUserButton( STR0010, "CLIPS", {| oView | JURANEXDOC("NSY","NSYMASTER","NSY_CAJURI","NSY_COD",,,,,,'1') } )
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Valores em Discussão

@author Raphael Zei Cartaxo Silva
@since 20/05/09
@version 1.0

@obs NSYMASTER - Dados do Valores em Discussão

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NSY" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------

oModel:= MPFormModel():New( "JURA094",/*Pre-Validacao*/,{|oModel| JURA094TOK(oModel)}/*Pos-Validacao*/,{|oModel| JURA094COM(oModel)}/*Commit*/,/*Cancel*/)
oModel:AddFields( "NSYMASTER", NIL, oStruct,/*Pre-Validacao*/,/*Pos-Validacao*/)

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Valores em Discussão"
oModel:GetModel( "NSYMASTER" ):SetDescription( STR0009 ) // "Dados de Valores em Discussão"

JurSetRules( oModel, 'NSYMASTER',, 'NSY' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA094COM
Função para verificar se ocorrou inclusão/alteração do registro para ser utilizado principalmente no fonte JURA100-Andamentos.  

@param  oModel	    Model a ser verificado

@author Antonio Carlos Ferreira
@since 25/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA094COM( oModel )

lRegAlterado := lRegAlterado .Or. oModel:lModify

FWFormCommit(oModel)  //Grava os dados

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA094TOK
Validação ao salvar

@param  oModel	    Model a ser verificado
@Return lTudoOk	   	Valor lógico de retorno

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA094TOK( oModel )
Local lTudoOk      := .T.
Local aArea        := GetArea()
Local nOpc         := oModel:GetOperation()
Local aCamposMulta := {}
Local lReg         := .F.
Local nI           := 0
Local aCmpsValDt   := J94CmpDt() 
Local lAnoMesHist  := (SuperGetMV('MV_JVLHIST',, '2') == '1')

//<-- Valida os campos de data da multa, se o campo de codigo estiver preenhcido --> 
for nI:= 1 TO LEN ( aCmpsValDt )
	// Verifica se o campo de codigo esta preenhcido e se a partir do codigo digitado será necessário preenhcer a data.
	IF !Empty( FwFldGet(aCmpsValDt[nI][1]) ).AND.JA094VlMult( FwFldGet(aCmpsValDt[nI][1]) )                         
		If Empty(FwFldGet(aCmpsValDt[nI][2])) 
			lTudoOk := .F.
			//JurMsgErro("Favor preenhcer o campo "+ Alltrim(RetTitle(aCmpsValDt[nI][2])) + " da aba " +aCmpsValDt[nI][3] )
			JurMsgErro(STR0030 + Alltrim(RetTitle(aCmpsValDt[nI][2])) + STR0031 +aCmpsValDt[nI][3] )						
			EXIT 
		EndIF
	EndIf
Next


If nOpc > 2 .And. lTudoOk

	lTudoOk := JURSITPROC(oModel:GetValue("NSYMASTER","NSY_CAJURI"), 'MV_JTVENPD')

	If lTudoOk  //Valida campos de Multa de acordo com a Forma de Correção

		If !Empty(FwFldGet('NSY_CCOMON'))
			If JA094VlMult(FwFldGet('NSY_CCOMON'))// Valida Forma de Correção se é necessário preencher os campos de Multa
				If Empty(FwFldGet('NSY_DTMULT')) .Or. Empty(FwFldGet('NSY_PERMUL'))
					lTudoOk:= .F.
					//JurMsgErro("Favor preencher o campo: (													
					JurMsgErro( STR0019 + " (" + Iif(Empty(FwFldGet('NSY_DTMULT')),RetTitle('NSY_DTMULT'),RetTitle('NSY_PERMUL'))  +")" 	)
					
				EndIf
			EndIf
		ElseIf !Empty(FwFldGet('NSY_CFCOR1'))
			If JA094VlMult(FwFldGet('NSY_CFCOR1'))
				If Empty(FwFldGet('NSY_DTMUL1')) .Or. Empty(FwFldGet('NSY_PERMU1'))
					lTudoOk:= .F.
					//JurMsgErro("Favor preencher o campo: (								
					JurMsgErro( STR0019 + " (" + Iif(Empty(FwFldGet('NSY_DTMUL1')), RetTitle('NSY_DTMUL1'),RetTitle('NSY_PERMU1'))  +")" )
				EndIf
			EndIf
		ElseIf !Empty(FwFldGet('NSY_CFCOR2'))
			If JA094VlMult(FwFldGet('NSY_CFCOR2'))
				If Empty(FwFldGet('NSY_DTMUL2')) .Or. Empty(FwFldGet('NSY_PERMU2'))
					lTudoOk:= .F.
					//JurMsgErro("Favor preencher o campo: (								
					JurMsgErro( STR0019 + " (" + Iif(Empty(FwFldGet('NSY_DTMUL2')), RetTitle('NSY_DTMUL2'),RetTitle('NSY_PERMU2'))  +")" )
				EndIf
			EndIf
		ElseIf !Empty(FwFldGet('NSY_CFCORT'))
			If JA094VlMult(FwFldGet('NSY_CFCORT'))
				If Empty(FwFldGet('NSY_DTMUTR')) .Or. Empty(FwFldGet('NSY_PERMUT'))
					lTudoOk:= .F.
					//JurMsgErro("Favor preencher o campo: (								
					JurMsgErro( STR0019 + " (" + Iif(Empty(FwFldGet('NSY_DTMUTR')), RetTitle('NSY_DTMUTR'),RetTitle('NSY_PERMUT'))  +")" )
				EndIf
			EndIf
		ElseIf !Empty(FwFldGet('NSY_CFCORC'))
			If JA094VlMult(FwFldGet('NSY_CFCORC'))
				If Empty(FwFldGet('NSY_DTMULC')) .Or. Empty(FwFldGet('NSY_PERMUC'))
					lTudoOk:= .F.					
					//JurMsgErro("Favor preencher o campo: (								
					JurMsgErro( STR0019 + " (" + Iif(Empty(FwFldGet('NSY_DTMULC')), RetTitle('NSY_DTMULC'),RetTitle('NSY_PERMUC'))  +")")
				EndIf
			EndIf
		EndIf

	EndIf

	If lTudoOk

		If nOpc == 3 .Or. nOpc == 4

			If (!Empty(FwFldGet('NSY_PEDATA')) .Or. !Empty(FwFldGet('NSY_CMOPED')) .Or. !Empty(FwFldGet('NSY_PEVLR'))) .And.;
				!(!Empty(FwFldGet('NSY_PEDATA')) .And. !Empty(FwFldGet('NSY_CMOPED')) .And. !Empty(FwFldGet('NSY_PEVLR')))
				JurMsgErro(STR0012)
				lTudoOk:= .F.

			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_V1DATA')) .Or. !Empty(FwFldGet('NSY_CMOIN1'))	 .Or. !Empty(FwFldGet('NSY_V1VLR'))) .And.;
					!(!Empty(FwFldGet('NSY_V1DATA')) .And. !Empty(FwFldGet('NSY_CMOIN1')) .And. !Empty(FwFldGet('NSY_V1VLR')))
					JurMsgErro(STR0014)
					lTudoOk:= .F.

				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTCONT')) .Or. !Empty(FwFldGet('NSY_CMOCON')) .Or. !Empty(FwFldGet('NSY_VLCONT'))) .And.;
					!(!Empty(FwFldGet('NSY_DTCONT')) .And. !Empty(FwFldGet('NSY_CMOCON')) .And. !Empty(FwFldGet('NSY_VLCONT')))
					JurMsgErro(STR0013)
					lTudoOk:= .F.

				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_V2DATA')) .Or. !Empty(FwFldGet('NSY_CMOIN2')) .Or. !Empty(FwFldGet('NSY_V2VLR'))) .And.;
					!(!Empty(FwFldGet('NSY_V2DATA')) .And. !Empty(FwFldGet('NSY_CMOIN2')) .And. !Empty(FwFldGet('NSY_V2VLR')))
					JurMsgErro(STR0015)
					lTudoOk:= .F.

				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_TRDATA')) .Or. !Empty(FwFldGet('NSY_CMOTRI')) .Or. !Empty(FwFldGet('NSY_TRVLR'))) .And.;
					!(!Empty(FwFldGet('NSY_TRDATA')) .And. !Empty(FwFldGet('NSY_CMOTRI')) .And. !Empty(FwFldGet('NSY_TRVLR')))
					JurMsgErro(STR0016)
					lTudoOk:= .F.

				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTAMUL')) .Or. !Empty(FwFldGet('NSY_CMOEMU')) .Or. !Empty(FwFldGet('NSY_VLRMUL'))) .And.;
					!(!Empty(FwFldGet('NSY_DTAMUL')) .And. !Empty(FwFldGet('NSY_CMOEMU')) .And. !Empty(FwFldGet('NSY_VLRMUL')))
					JurMsgErro(STR0020) //"Preencher os campos de valor de multa do pedido"
					lTudoOk:= .F.
				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTJURJ')) .Or. !Empty(FwFldGet('NSY_CMOEJU')) .Or. !Empty(FwFldGet('NSY_VLRJUR'))) .And.;
					!(!Empty(FwFldGet('NSY_DTJURJ')) .And. !Empty(FwFldGet('NSY_CMOEJU')) .And. !Empty(FwFldGet('NSY_VLRJUR')))
					JurMsgErro(STR0021) //"Preencher os campos de valor de juros do pedido"
					lTudoOk:= .F.
				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTMUT1')) .Or. !Empty(FwFldGet('NSY_CMOEM1')) .Or. !Empty(FwFldGet('NSY_VLRMU1'))) .And.;
					!(!Empty(FwFldGet('NSY_DTMUT1')) .And. !Empty(FwFldGet('NSY_CMOEM1')) .And. !Empty(FwFldGet('NSY_VLRMU1')))
					JurMsgErro(STR0022) //"Preencher os campos de valor de multa 1ª instância"
					lTudoOk:= .F.
				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTJU1')) .Or. !Empty(FwFldGet('NSY_CMOEJ1')) .Or. !Empty(FwFldGet('NSY_VLRJU1'))) .And.;
					!(!Empty(FwFldGet('NSY_DTJU1')) .And. !Empty(FwFldGet('NSY_CMOEJ1')) .And. !Empty(FwFldGet('NSY_VLRJU1')))
					JurMsgErro(STR0023) //"Preencher os campos de valor de juros 1ª instância"
					lTudoOk:= .F.
				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTMUT2')) .Or. !Empty(FwFldGet('NSY_CMOEM2')) .Or. !Empty(FwFldGet('NSY_VLRMU2'))) .And.;
					!(!Empty(FwFldGet('NSY_DTMUT2')) .And. !Empty(FwFldGet('NSY_CMOEM2')) .And. !Empty(FwFldGet('NSY_VLRMU2')))
					JurMsgErro(STR0024) //"Preencher os campos de valor de multa 2ª instância"
					lTudoOk:= .F.
				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTJU2')) .Or. !Empty(FwFldGet('NSY_CMOEJ2')) .Or. !Empty(FwFldGet('NSY_VLRJU2'))) .And.;
					!(!Empty(FwFldGet('NSY_DTJU2')) .And. !Empty(FwFldGet('NSY_CMOEJ2')) .And. !Empty(FwFldGet('NSY_VLRJU2')))
					JurMsgErro(STR0025) //"Preencher os campos de valor de juros 2ª instância"
					lTudoOk:= .F.
				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTMUTT')) .Or. !Empty(FwFldGet('NSY_CMOEMT')) .Or. !Empty(FwFldGet('NSY_VLRMT'))) .And.;
					!(!Empty(FwFldGet('NSY_DTMUTT')) .And. !Empty(FwFldGet('NSY_CMOEMT')) .And. !Empty(FwFldGet('NSY_VLRMT')))
					JurMsgErro(STR0026) //"Preencher os campos de valor de multa tribunal superior"
					lTudoOk:= .F.
				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTJUT')) .Or. !Empty(FwFldGet('NSY_CMOEJT')) .Or. !Empty(FwFldGet('NSY_VLRJUT'))) .And.;
					!(!Empty(FwFldGet('NSY_DTJUT')) .And. !Empty(FwFldGet('NSY_CMOEJT')) .And. !Empty(FwFldGet('NSY_VLRJUT')))
					JurMsgErro(STR0027) //"Preencher os campos de valor de juros tribunal superior"
					lTudoOk:= .F.
				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTMUTC')) .Or. !Empty(FwFldGet('NSY_CMOEMC')) .Or. !Empty(FwFldGet('NSY_VLRMUC'))) .And.;
					!(!Empty(FwFldGet('NSY_DTMUTC')) .And. !Empty(FwFldGet('NSY_CMOEMC')) .And. !Empty(FwFldGet('NSY_VLRMUC')))
					JurMsgErro(STR0028) //"Preencher os campos de valor de multa contingência"
					lTudoOk:= .F.
				EndIf
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTJUC')) .Or. !Empty(FwFldGet('NSY_CMOEJC')) .Or. !Empty(FwFldGet('NSY_CLRJUC'))) .And.;
					!(!Empty(FwFldGet('NSY_DTJUC')) .And. !Empty(FwFldGet('NSY_CMOEJC')) .And. !Empty(FwFldGet('NSY_CLRJUC')))
					JurMsgErro(STR0029) //"Preencher os campos de valor de juros contingência"
					lTudoOk:= .F.
				EndIf
			EndIf

			If lTudoOk
				If FwFldGet("NSY_DCOMON") == 'AutFederal' .And. DtoC(FwFldGet("NSY_DTMULT")) == "  /  /  "
					JurMsgErro(STR0018)	 //'O campo de data da multa de ser preenchido para este tipo de correção'
					lTudoOk := .F.
				Endif
			Endif

			If lTudoOk
				If (!Empty(FwFldGet('NSY_TRDATA')) .Or. !Empty(FwFldGet('NSY_CMOTRI')) .Or. !Empty(FwFldGet('NSY_TRVLR'))) .And.;
					!(!Empty(FwFldGet('NSY_TRDATA')) .And. !Empty(FwFldGet('NSY_CMOTRI')) .And. !Empty(FwFldGet('NSY_TRVLR')))
					JurMsgErro(STR0016)
					lTudoOk:= .F.
				EndIf
			EndIf

			/*<-- Verifca se o campo de multa esta vazio -->*/
			If lTudoOk
				aCamposMulta := { "NSY_PERMUC", "NSY_PERMU1", "NSY_PERMU2", "NSY_PERMUT", "NSY_PERMUC" }

				For nI= 1 to Len(aCamposMulta)
					lReg := .F.

						Do Case
							Case aCamposMulta[nI] == "NSY_PERMUC"
								lReg := JA094VlMult(FwFldGet('NSY_CFCORC'))

							Case aCamposMulta[nI] == "NSY_PERMU1"
								lReg := JA094VlMult(FwFldGet('NSY_CFCOR1'))

							Case aCamposMulta[nI] == "NSY_PERMU2"
								lReg := JA094VlMult(FwFldGet('NSY_CFCOR2'))

							Case aCamposMulta[nI] == "NSY_PERMUT"
								lReg := JA094VlMult(FwFldGet('NSY_CFCORT'))

							Case aCamposMulta[nI] == "NSY_PERMUC"
								lReg := JA094VlMult(FwFldGet('NSY_CFCORC'))
						EndCase

						If lReg
						    If Empty( FwFldGet(aCamposMulta[nI] ))
					         	lTudoOk:= .F.
								//JurMsgErro("Favor preencher o campo: " +  RetTitle(aCamposMulta[nI] )  )
								JurMsgErro( STR0019 + " (" +  RetTitle(aCamposMulta[nI] ) +") " )
								EXIT	   // Sai do For
						    EndIf
					  EndIf
				Next
			EndIF	
			
			//validação de alteração nos valores para atualização do histórico
			If lTudoOk .And. JurExTabH() .And. lAnoMesHist
				lTudoOk := J94AltValH(oModel:GetModel("NSYMASTER"), "NSY")
			Endif

		ElseIf nOpc == 5
			lTudoOk := JurExcAnex ('NSY',oModel:GetValue("NSYMASTER","NSY_COD"),oModel:GetValue("NSYMASTER","NSY_CAJURI"),'1')
		EndIf
	EndIf
EndIf

if lTudoOk .And. SuperGetMV('MV_JINTJUR',, '2') == '1'
	JurIntJuri(oModel:GetValue("NSYMASTER","NSY_COD"), oModel:GetValue("NSYMASTER","NSY_CAJURI"), "6", Str(nOpc))
Endif

RestArea( aArea )

Return lTudoOk

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR94G
Função utilizada para somar os valores no saldo referido ou para inestimar o valor do Assunto Jurídico corrente


@param 	cNomeCampo      	Nome do campo para ser somado
@param 	cAliasTabela 	    Alias da tabela
@param 	cAssuntoJuridico  	Código do Assunto Jurídico (CAJURI)
@param 	cRestricao       	Restrição para soma, notação em SQL
@param 	nValor           	Valor numérico do registro corrente
@param 	cTipo           	Tipo de opção para somar o valor
@param 	lInverte           	Inverte o tipo de opção para somar o valor

@Return nRet	         	Valor numérico de retorno

@sample
JUR94G('NSY_PEVLR','NSY',M->NSY_CAJURI,M->NSY_COD,"NSY_PESOMA='1'",M->NSY_PEVLR,M->NSY_PEINVL,.T.)

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR94G ( cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, nValor, cTipo, lInverte, cTipoPedido)
local nRet    := 0
Local aArea   := GetArea()
local cRestr  := ''
Local aCampos := {}

Default cTipoPedido := ""

ParamType 0 Var cNomeCampo       As Character
ParamType 1 Var cAliasTabela     As Character
ParamType 2 Var cAssuntoJuridico As Character
ParamType 3 Var cCodigo          As Character
ParamType 4 Var cRestricao       As Character Optional Default ''
ParamType 5 Var nValor           As Numeric
ParamType 6 Var cTipo            As Character
ParamType 7 Var lInverte         As Logical Default .F.
ParamType 8 var cTipoPedido      As Character

cRestr := "AND "+cRestricao

nRet := JURSOMA ( cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestr, 0, cTipoPedido)

if (!lInverte .and. ctipo = '1') .or. (lInverte .and. ctipo = '2')
	aCampos := JURGetCampos(cTipoPedido)
	nRet := nRet + nValor +FwFldGet(aCampos[1][1]) +FwFldGet(aCampos[1][2])
end if

RestArea( aArea )

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR94F3NSP
Customiza a consulta padrão de tipo para verificar o objeto do
assunto jurídico, a partir de parâmetro

@param 	cMaster  	NSYMASTER - Dados de Valores em Discussão
@Return cCampo	    NSY_CAJURI - Campo de código de Assunto Jurídico
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR94F3NSP(cMaster, cCampo)
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel
Local cQuery
Local aPesq    := {"NSP_COD","NSP_DESC"}

Default cMaster := ''
Default cCampo 	:= ''

	If IsPesquisa()
		cQuery   := JUR94NSP('')
	Else
		oModel   := FWModelActive()
		cQuery   := JUR94NSP(oModel:GetValue(cMaster,cCampo))
	EndIF

cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''

RestArea( aArea )

If JurF3Qry( cQuery, 'JUR94F3NSP', 'NSPRECNO', @uRetorno,,aPesq,,,,,'NSP')
	NSP->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR94NSP
Monta a query de tipo a partir de parâmetro para filtro de
assunto jurídico

@Return cAssJur	    Campo de código de Assunto Jurídico
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 27/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR94NSP(cAssJur)
Local cQuery   := ""

If GetMV('MV_JFLTPED',, '2') == '1' .And. !Empty(cAssJur)

	cQuery += "SELECT NSP_COD, NSP_DESC, NSP.R_E_C_N_O_ NSPRECNO "
	cQuery += " FROM "+RetSqlName("NSP")+" NSP,"+RetSqlName("NQJ")+" NQJ,"+RetSqlName("NSZ")+" NSZ"
	cQuery += " WHERE NSZ_FILIAL   = '"+xFilial("NSZ")+"'"
	cQuery += " AND NQJ_FILIAL     = '"+xFilial("NQJ")+"'"
	cQuery += " AND NSP_FILIAL     = '"+xFilial("NSP")+"'"
	cQuery += " AND NQJ_FILIAL     = NSP_FILIAL"
	cQuery += " AND NSP_FILIAL     = NSZ_FILIAL"
	cQuery += " AND NSZ_COD        = '"+cAssJur+"'"
	cQuery += " AND NSZ_COBJET     = NQJ_COBJET "
	cQuery += " AND NQJ_CPEDID     = NSP_COD "
	cQuery += " AND NSZ.D_E_L_E_T_ = ' '"
	cQuery += " AND NQJ.D_E_L_E_T_ = ' '"
	cQuery += " AND NSP.D_E_L_E_T_ = ' '"

Else

	cQuery += "SELECT NSP_COD, NSP_DESC, NSP.R_E_C_N_O_ NSPRECNO "
	cQuery += " FROM "+RetSqlName("NSP")+" NSP"
	cQuery += " WHERE NSP_FILIAL = '"+xFilial("NSP")+"'"
	cQuery += " AND NSP.D_E_L_E_T_ = ' '"

EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR94NSPV
Verifica se o valor do campo de tipo é valido

@param 	cMaster  	NSYMASTER - Dados de Valores em Discussão
@Return cCampo	    NSY_CAJURI - Campo de código de Assunto Jurídico
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR94NSPV(cMaster, cCampo)
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaNSP := NSP->( GetArea() )
Local oModel   := FWModelActive()
Local cAssJur  := oModel:GetValue(cMaster,cCampo)
Local cQuery   := JUR94NSP(cAssJur)
Local cAlias   := GetNextAlias()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NSP_COD == oModel:GetValue(cMaster,'NSY_CPEVLR')
		lRet := .T.
Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0011)
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aAreaNSP)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100F3NQH
Customiza a consulta padrão de juiz conforme a instância atual

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Clóvis Eduardo Teixeira
@since 27/01/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA094F3NSY()
Local lRet   := .F.
Local aArea  := GetArea()
Local cQuery := ''
Local oModel
Local aPesq  := {"NQH_COD","NQH_NOME"}

	If isPesquisa()
		cQuery := JA100QYNQH('')
	Else
		oModel := FWModelActive()
		cQuery := JA094QYNQH(oModel:GetValue('NSYMASTER','NSY_CAJURI'))
	EndIf

	cQuery := ChangeQuery(cQuery, .F.)
	uRetorno := ''
	RestArea( aArea )

	If JurF3Qry( cQuery, 'JA094F3NSY', 'NQHRECNO', @uRetorno,,aPesq,,,,,'NQH')
		NQH->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA094QYNQH
Monta a query de juizes para trazer conforme a instância atual do
processo

@param  cAssJur	 	Código do assunto jurídico
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 27/04/10
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function JA094QYNQH(cAssJur)
Local cQuery   := ""

If !Empty(cAssJur)

	cQuery += "SELECT DISTINCT NQH_COD, NQH_NOME, NQH.R_E_C_N_O_ NQHRECNO "
	cQuery += " FROM "+RetSqlName("NQH")+" NQH, "+RetSqlName("NTD")+" NTD, "+RetSqlName("NUQ")+" NUQ "
	cQuery += " WHERE NUQ.D_E_L_E_T_ = ' '"
	cQuery += "   AND NQH.D_E_L_E_T_ = ' '"
	cQuery += "   AND NTD.D_E_L_E_T_ = ' '"
	cQuery += "   AND NUQ_FILIAL = '"+xFilial("NUQ")+"'"
	cQuery += "   AND NQH_FILIAL = '"+xFilial("NQH")+"'"
	cQuery += "   AND NTD_FILIAL = '"+xFilial("NTD")+"'"
	cQuery += "   AND NUQ_INSATU = '1'"
	cQuery += "   AND NUQ_CAJURI = '"+cAssJur+"'"
	cQuery += "   AND NQH_COD    = NTD_CODJUI"
	cQuery += "   AND NQH_TIPO   = NUQ_INSTAN"
	cQuery += "   AND NTD_CCOMAR = NUQ_CCOMAR"
	cQuery += "   AND NTD_CFORO  = NUQ_CLOC2N"
	cQuery += "   AND NTD_CVARA  = NUQ_CLOC3N"

Else

	cQuery += "SELECT DISTINCT NQH_COD, NQH_NOME, NQH.R_E_C_N_O_ NQHRECNO "
	cQuery += " FROM "+RetSqlName("NQH")+" NQH "
	cQuery += " WHERE NQH.D_E_L_E_T_ = ' '"
	cQuery += "   AND NQH_FILIAL = '"+xFilial("NQH")+"'"

EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JA094VlMult(cCdFrmCorr)
Valida se deve habilitar os campos de multa(Data, Porcentagem e Valor)

@Param 	cCdFrmCorr	Código da Forma de Correção

@author Tiago Martins
@since 18/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA094VlMult(cCdFrmCorr)
Local cFormula  := ''
Local lRet      := .F.

If !Empty(cCdFrmCorr)
		
	If cCdFrmCorr == "30" .OR. cCdFrmCorr == "09"
		lRet := .T.
	Else
		cFormula := Posicione('NW7', 1 , xFilial('NW7') + cCdFrmCorr, 'NW7_FORMUL')
		lRet := '#VLRMULTA' $ cFormula
	EndIf
		
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA094SAtuNSZ(cCajuri)
Informa nos valores do assunto Jurídico o Saldo dos Pedidos Atualizados

@Param 	cCajuri		Código do Assunto Juridico

@author Jorge Luis Branco Martins Junior
@since 20/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA094SAtuNSZ(cCajuri)
Local aArea  := GetArea()
Local cQuery := ''
Local nValor := 0
Local aSQL   := {}

If !INCLUI
	cQuery += " SELECT SUM(ROUND(NSY_PEVLRA,2)) + SUM(ROUND(NSY_MUATUA,2)) + SUM(ROUND(NSY_JURATU,2)) VALOR "
	cQuery +=   " FROM " + RetSQLName('NSY')
	cQuery +=  " WHERE NSY_FILIAL = '" +xFilial('NSY')+"' "
	cQuery +=    " AND NSY_CAJURI = '"+cCajuri+"'"
	cQuery +=    " AND D_E_L_E_T_ = ' ' "
	aSQL := JurSQL(cQuery, {"VALOR"})

	If !Empty(aSQL)
		nValor :=	aSQL[1][1]
	EndIf
Else
	nValor :=	0
EndIf

RestArea(aArea)

Return nValor

///-------------------------------------------------------------------
/*/{Protheus.doc} JurCalcTotal
Soma dos campos de Valor Total Original e Valor Total Atualizado
@author Clóvis Eduardo Teixeira
@since 15/04/12
@version 1.0
/*/
//--------------------------------------------------------------------
Function JurCalcTotal(nValorPedido, nValorMulta, nValorJuros)
Local nValorTotal := 0

	If Empty(nValorPedido)
	  nValorPedido := 0
	Endif

	If Empty(nValorMulta)
	  nValorMulta := 0
	Endif

	If Empty(nValorJuros)
	  nValorJuros := 0
	Endif

	nValorTotal := (nValorPedido + nValorMulta + nValorJuros)

Return nValorTotal

//-------------------------------------------------------------------
/*/{Protheus.doc} JA094SAtuSAPE(aCodigos)
Atualização do campos de Saldo dos Pedidos Atualizados
@Param 	aCodigos		Códigos dos Assuntos Juridicos
@author Clóvis Eduardo Teixeira
@since 20/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA094SAtuSAPE(aCodigos)
Local aArea   := GetArea()
Local cTemp		:= GetNextAlias()
Local cQuery 	:= ''
Local nValor	:= 0
Local nI

	If !Empty ( aCodigos )

		For nI := 1 to Len(aCodigos)

   		cQuery := ''
			cQuery += "SELECT SUM(ROUND(NSY_PEVLRA,2)) + SUM(ROUND(NSY_MUATUA,2)) + SUM(ROUND(NSY_JURATU,2)) VALOR FROM " + RetSQLName( 'NSY' )
			cQuery += " WHERE NSY_FILIAL = '" +xFilial('NSY')+"' "
			cQuery += " 	AND NSY_CAJURI = '"+aCodigos[nI][1]+"'"
			cQuery += "   AND D_E_L_E_T_ = ' ' "
			cTemp := GetNextAlias()

			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTemp, .T., .T. )
			nValor := (cTemp)->VALOR
			(cTemp)->( dbCloseArea() )

			NSZ->(DBSetOrder(1))

			If NSZ->(dbSeek(xFilial('NSZ') + aCodigos[nI][1]))
			  RecLock('NSZ', .F.)
				  NSZ->NSZ_SAPE := nValor
	  		  NSZ->NSZ_DTUASP := sTod(AllTrim(J094DTUAP(aCodigos[nI][1])))
			  MsUnlock()
			Endif

		Next

	Endif

RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J094DTUAP
Campo para calculo do data da ultima atualização do saldo em juízo
Uso Geral
@Param cCajuri - Código do processo
@Return  cData - Data da ultima atualização
@author Clóvis Eduardo Teixeira
@since 20/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J094DTUAP(cCajuri)
Local cData     := ''
Local aArea 	  := GetArea()
Local cAlias    := GetNextAlias()
Local cQuery   := ""

cQuery += "SELECT MAX(NSY_DTULAT) DATA_ULTATU"+ CRLF
cQuery += "  FROM "+RetSqlName("NSY")+" NSY "+ CRLF
cQuery += " WHERE NSY_FILIAL     = '"+xFilial("NSY")+"'"+ CRLF
cQuery += "   AND NSY.D_E_L_E_T_ = ' ' AND NSY_CAJURI =  '"+cCajuri+"'"

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

If !(cAlias)->( EOF() )

	cData := (cAlias)->DATA_ULTATU

Endif

(cAlias)->( dbcloseArea() )

RestArea(aArea)

Return cData

//-------------------------------------------------------------------
/*/{Protheus.doc} J94CmpDt()
Função para carregar um array com os campos de códigos e campos do tipo de
data para serem validados no TudoOk  

@Return aCmps - Array dos campos para serem verificados.
@author Rafael Rezende Costa
@since 16/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J94CmpDt()
Local aCmps	 := {}
		
	// Pedido
	aAdd( aCmps,  {"NSY_CCOMON","NSY_DTMULT",JURX3XADesc("NSY_DTMULT") })
	aAdd( aCmps,  {"NSY_CFCMUL","NSY_DTAMUL",JURX3XADesc("NSY_DTAMUL") })
	aAdd( aCmps,  {"NSY_FCJURO","NSY_DTJURJ",JURX3XADesc("NSY_DTJURJ") })
	//1 Inst
	aAdd( aCmps,  {"NSY_CFCOR1","NSY_DTMUL1",JURX3XADesc("NSY_DTMUL1") })
	aAdd( aCmps,  {"NSY_CFJUR1","NSY_DTMUT1",JURX3XADesc("NSY_DTMUT1") })
	aAdd( aCmps,  {"NSY_FCJUR1","NSY_DTJU1" ,JURX3XADesc("NSY_DTJU1" ) })
	//2 Inst
	aAdd( aCmps,  {"NSY_CFCOR2","NSY_DTMUL2",JURX3XADesc("NSY_DTMUL2") })
	aAdd( aCmps,  {"NSY_CFMUL2","NSY_DTMUT2",JURX3XADesc("NSY_DTMUT2") })		
	aAdd( aCmps,  {"NSY_FCJUR2","NSY_DTJU2" ,JURX3XADesc("NSY_DTJU2")  })
	// Tribunal Superior
	aAdd( aCmps,  {"NSY_CFCORT","NSY_DTMUTR",JURX3XADesc("NSY_DTMUTR") })
	aAdd( aCmps,  {"NSY_CFMULT","NSY_DTMUTT",JURX3XADesc("NSY_DTMUTT") })
	aAdd( aCmps,  {"NSY_FCJURT","NSY_DTMUTT",JURX3XADesc("NSY_DTMUTT") })
	// Contigência
	aAdd( aCmps,  {"NSY_CFCORC","NSY_DTMULC",JURX3XADesc("NSY_DTMULC") })	
	aAdd( aCmps,  {"NSY_CFMULC","NSY_DTMUTC",JURX3XADesc("NSY_DTMUTC") })
	aAdd( aCmps,  {"NSY_FCJURC","NSY_DTJUC" ,JURX3XADesc("NSY_DTJUC") })
	
Return aCmps 

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall179
Função que chama a JURA179.

@param 	cProcesso 	Código do Assunto Jurídico \r\n
 
@author André Spirigoni Pinto
@since 17/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall179(cValor,cBrwFilial)
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA100 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA179' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA100

JURA179(cValor,cBrwFilial)

SetFunName( cFunName )
AcBrowse := cAceAnt

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J94AltValH
Valida alterações nos campos de valor e data dos valores
atualizáveis para ajustar o histórico conforme necessário.

@param 	oModel   Modelo de dados
@param 	cTabela   Tabela que está sendo alterada
 
@author André Spirigoni Pinto
@since 21/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J94AltValH(oModel, cTabela)
Local aArea     := GetArea()
Local aAreaNZ1  := NZ1->( GetArea() )
Local lData     := .F.
Local lForma    := .F.
Local lValor    := .F.
Local lAviso    := .F.
Local nI        := 0
Local aCampos   := J095NW8(cTabela) //1 - campo, 2 - data, 3 - historico, 4 forma

For nI := 1 to Len(aCampos)

	lData := .F.
	lValor := .F.
	lForma := .F.
	
	Do Case
		Case oModel:isFieldUpdated(aCampos[nI][4])
			lForma := .T.
		Case oModel:isFieldUpdated(aCampos[nI][1])
			lValor := .T.
		Case oModel:isFieldUpdated(aCampos[nI][2])
			lData  := .T.
	End Case
	
	//caso a forma de correção tenha sido alterada o sistema deve recalcular tudo.
	If lForma
		dbSelectArea("NZ1")
		NZ1->(DBSetOrder(1))
		
		If NZ1->( dbSeek( xFilial('NZ1') + oModel:GetValue('NSY_COD') ) )
			While !NZ1->(EOF()) .And. NZ1->NZ1_CVALOR ==  oModel:GetValue('NSY_COD')
				Reclock( 'NZ1', .F. )
				NZ1->&(aCampos[nI][3]) := 0
				NZ1->&(Replace(aCampos[nI][5],cTabela,"NZ1")) := 0
				NZ1->&(Replace(aCampos[nI][6],cTabela,"NZ1")) := 0
				NZ1->&(Replace(aCampos[nI][7],cTabela,"NZ1")) := 0
				NZ1->&(Replace(aCampos[nI][8],cTabela,"NZ1")) := 0
				NZ1->&(Replace(aCampos[nI][4],cTabela,"NZ1")) := oModel:GetValue(aCampos[nI][4])
				MsUnlock()
				NZ1->( dbSkip() )
				lAviso := .T.
			End
		Endif
	//Caso a data seja alterada, a correção deve mudar a partir da mesma. Caso o valor tenha sido alterado.
	ElseIf lValor
		dbSelectArea("NZ1")
		NZ1->(DBSetOrder(1))
		
		If NZ1->( dbSeek( xFilial('NZ1') + oModel:GetValue('NSY_COD') + AnoMes(oModel:GetValue(aCampos[nI][2])) ) )
			While !NZ1->(EOF()) .And. NZ1->NZ1_CVALOR ==  oModel:GetValue('NSY_COD')
				Reclock( 'NZ1', .F. )
				NZ1->&(aCampos[nI][3]) := 0
				NZ1->&(Replace(aCampos[nI][5],cTabela,"NZ1")) := 0
				NZ1->&(Replace(aCampos[nI][6],cTabela,"NZ1")) := 0
				NZ1->&(Replace(aCampos[nI][7],cTabela,"NZ1")) := 0
				NZ1->&(Replace(aCampos[nI][8],cTabela,"NZ1")) := 0
				MsUnlock()
				NZ1->( dbSkip() )
				lAviso := .T.
			End
		Endif
	EndIf
	
Next

If lAviso
	ApMsgInfo(STR0034) //"Para atualizar os valores, execute a correção de valores."
Endif

RestArea(aAreaNZ1)
RestArea(aArea)

Return .T.