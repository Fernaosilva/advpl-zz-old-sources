#INCLUDE "JURA195.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

Class Rest195 From JRestModel
	Method Total()
	Method Seek()
	Method Skip()
EndClass

Method Total() Class Rest195
Local nRecno := SX5->(Recno())
Local nTotal := 0

	If self:Seek()
		While !SX5->(Eof())
			If (self:cAlias)->X5_TABELA = "12"
				nTotal++
			EndIf
			self:Skip()
		End
	EndIf
	SX5->(dbGoTo(nRecno))

Return nTotal

Method Seek(cPk) Class Rest195
Local lRet := .T.
	If Empty(cPk)
		(self:cAlias)->(DbGotop())
		lRet := !(self:cAlias)->(Eof())
		If lRet .And. !((self:cAlias)->X5_TABELA = "12")
			self:Skip()
		EndIf
	Else
		lRet := _Super:Seek(cPk)
	EndIf
Return lRet

Method Skip() Class Rest195
Local lRet := .F.
	If self:HasAlias()
		(self:cAlias)->(DbSkip())
		If !((self:cAlias)->X5_TABELA = "12")
			(self:cAlias)->(DbSkip())
			While !SX5->(Eof())
				If (self:cAlias)->X5_TABELA = "12"
					Exit
				EndIf
				(self:cAlias)->(DbSkip())
			End
		EndIf
		lRet := !(self:cAlias)->(Eof())
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA195
Estados para integração com o LegalDesk.

@author Cristina Cintra
@since 25/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA195()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0001 ) //"Estados - Integração LegalDesk"
oBrowse:SetAlias( "SX5" )
oBrowse:SetLocate()
JurSetBSize( oBrowse )
oBrowse:SetFilterDefault("X5_TABELA == 12")
oBrowse:Activate()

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

@author Cristina Cintra
@since 25/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA195", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View dos países para integração com o LegalDesk.

@author Cristina Cintra
@since 25/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel  := FWLoadModel( "JURA195" )
Local oStructNYS
Local oView

oStructNYS := FWFormStruct( 2, "SX5" )

JurSetAgrp( 'SX5',, oStructSX5 )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "SX5MASTER", oStructSX5, "SX5MASTER"  )   
                                                   
oView:CreateHorizontalBox( "PRINCIPAL" , 100 )

oView:SetOwnerView( "SX5MASTER" , "PRINCIPAL" )

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados da Integração com o Equitrac.

@author Cristina Cintra
@since 02/05/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oStructSX5 := NIL
Local oModel     := NIL

//-----------------------------------------
//Monta a estrutura do formulário com base no dicionário de dados
//-----------------------------------------
oStructSX5 := FWFormStruct(1,"SX5")

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA195", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "SX5MASTER", /*cOwner*/, oStructSX5,/*Pre-Validacao*/,/*Pos-Validacao*/,/*bLoad*/) 
oModel:GetModel( "SX5MASTER" ):SetDescription( STR0001 ) //"Estados - Integração LegalDesk"
oModel:SetPrimaryKey( {"X5_FILIAL","X5_TABELA","X5_CHAVE"} ) 

JurSetRules( oModel, "SX5MASTER",, 'SX5' )

Return oModel