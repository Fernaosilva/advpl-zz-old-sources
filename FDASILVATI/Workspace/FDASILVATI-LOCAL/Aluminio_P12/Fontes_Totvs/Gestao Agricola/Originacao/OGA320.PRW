#INCLUDE "OGA320.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"

/** {Protheus.doc} OGA320
Rotina para alteração dos status dos contratos de compra, venda e ou armazenagem

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA320( pcCodCtr )     
	Local oMBrowse := Nil
	Local cFiltroDef := iIf( !Empty( pcCodCtr ), "NJR_CODCTR='"+pcCodCtr+"'", "" )
	
	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "NJR" )
	oMBrowse:SetDescription( STR0001 ) //"Status dos Contratos"
	oMBrowse:SetFilterDefault( cFiltroDef )
	oMBrowse:DisableDetails()
	oMBrowse:SetMenuDef( "OGA320" )
	
	oMBrowse:AddLegend( "(NJR_MODELO=='1')"												, "WHITE"		, X3CboxDesc( "NJR_MODELO", "1" )	) //"Pré-Contrato"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='P'"	, "BLUE"		, X3CboxDesc( "NJR_STATUS", "P" )	) //"Previsto"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='A'"	, "GREEN"		, X3CboxDesc( "NJR_STATUS", "A" )	) //"Aberto"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='I'"	, "YELLOW"		, X3CboxDesc( "NJR_STATUS", "I" )	) //"Iniciado"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='E'"	, "BR_CANCEL"	, X3CboxDesc( "NJR_STATUS", "E" )	) //"Cancelado"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='F'"	, "RED"		, X3CboxDesc( "NJR_STATUS", "F" )	) //"Finalizado"
	
	oMBrowse:aColumns[1]:cTitle := STR0008 //"Sts.Geral"
	
	oMBrowse:AddStatusColumns( {|| IIf( NJR->( NJR_STSASS ) = "A", "BR_VERDE", "BR_VERMELHO" ) }, {|| Alert( "" ) } )
	oMBrowse:AddFilter( STR0009 , "NJR_STSASS=='A'" ) //"Assinatura Aberto"
	oMBrowse:AddFilter( STR0010, "NJR_STSASS=='F'" ) //"Assinatura Fechado"
	oMBrowse:aColumns[2]:cTitle := STR0011 //"Sts.Ass."
	
	oMBrowse:AddStatusColumns( {|| IIf( NJR->( NJR_STSFIS ) = "A", "BR_VERDE", "BR_VERMELHO" ) }, {|| Alert( "" ) } )
	oMBrowse:AddFilter( STR0012 , "NJR_STSFIS=='A'" ) //"Fiscal Aberto"
	oMBrowse:AddFilter( STR0013, "NJR_STSFIS=='F'" ) //"Fiscal Fechado"
	oMBrowse:aColumns[3]:cTitle := STR0014 //"Sts.Fis."
	
	oMBrowse:AddStatusColumns( {|| IIf( NJR->( NJR_STSFIN ) = "A", "BR_VERDE", "BR_VERMELHO" ) }, {|| Alert( "" ) } )
	oMBrowse:AddFilter( STR0015 , "NJR_STSFIN=='A'" ) //"Financeiro Aberto"
	oMBrowse:AddFilter( STR0016, "NJR_STSFIN=='F'" ) //"Financeiro Fechado"
	oMBrowse:aColumns[4]:cTitle := STR0017 //"Sts.Fin."
	
	oMBrowse:AddStatusColumns( {|| IIf( NJR->( NJR_STSEST ) = "A", "BR_VERDE", "BR_VERMELHO" ) }, {|| Alert( "" ) } )
	oMBrowse:AddFilter( STR0018 , "NJR_STSEST=='A'" ) //"Estoque Aberto"
	oMBrowse:AddFilter( STR0019, "NJR_STSEST=='F'" ) //"Estoque Fechado"
	oMBrowse:aColumns[5]:cTitle := "Sts.Est."
	
	oMBrowse:Activate()
	
Return( Nil )


/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA320 - Contratos
*/
Static Function MenuDef()    
	Local aRotina := {}
	
	aAdd( aRotina, { STR0020	, "PesqBrw"      	, 0, 1, 0, .t. } ) //"Pesquisar"
	aAdd( aRotina, { STR0021	, "OGA320A"		, 0, 4, 0, Nil } ) //"Assinatura"
	aAdd( aRotina, { STR0022	, "OGA320A"		, 0, 4, 0, Nil } ) //"Fiscal"
	aAdd( aRotina, { STR0023	, "OGA320A"		, 0, 4, 0, Nil } ) //"Financeiro"
	aAdd( aRotina, { STR0024	, "OGA320A"		, 0, 4, 0, Nil } ) //"Estoque"
	
Return( aRotina )


/** {Protheus.doc} OGA320A
Rotina para cadastro de contratos de compra, venda e ou armazenagem

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA320A( cAlias, nReg, nOpc )
	Local cTitulo 	:= ""
	Local cCampo 	:= ""
	Local cStatus 	:= ""
	
	Do Case
		Case nOpc = 2
			cTitulo := STR0021 //"Assinatura"
			cCampo  := "NJR->( NJR_STSASS )"
			cStatus := NJR->( NJR_STSASS )
		Case nOpc = 3
			cTitulo := STR0022 //"Fiscal"
			cCampo  := "NJR->( NJR_STSFIS )"
			cStatus := NJR->( NJR_STSFIS )
		Case nOpc = 4
			cTitulo := STR0023 //"Financeiro"
			cCampo  := "NJR->( NJR_STSFIN )"
			cStatus := NJR->( NJR_STSFIN )
		Case nOpc = 5
			cTitulo := STR0024 //"Estoque"
			cCampo  := "NJR->( NJR_STSEST )"
			cStatus := NJR->( NJR_STSEST )
	EndCase
	
	
	If .Not. MsgYesNo(STR0025 + IIf( cStatus = "F", "ABRIR", "FECHAR" ) + STR0026 + cTitulo + STR0027, STR0028) //"Tem certeza que deseja "###" o -Status- para [ "###" ] deste contrato?"###"Status do Contrato"
		
		Return( .f. )
		
	Else
		
		If RecLock( "NJR", .f. )
			&( cCampo ) := IIf( cStatus = "A", "F", "A" )
			NJR->( MsUnLock() )
		EndIf
		
	EndIf
	
Return( .t. )