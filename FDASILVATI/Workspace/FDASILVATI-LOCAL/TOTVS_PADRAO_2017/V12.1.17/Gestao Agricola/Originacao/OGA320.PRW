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
	
	oMBrowse:AddLegend( "(NJR_MODELO=='1')"											, "WHITE"		, X3CboxDesc( "NJR_MODELO", "1" )	) //"Pré-Contrato"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='P'"	, "BLUE"		, X3CboxDesc( "NJR_STATUS", "P" )	) //"Previsto"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='A'"	, "GREEN"		, X3CboxDesc( "NJR_STATUS", "A" )	) //"Aberto"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='I'"	, "YELLOW"		, X3CboxDesc( "NJR_STATUS", "I" )	) //"Iniciado"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='E'"	, "BR_CANCEL"	, X3CboxDesc( "NJR_STATUS", "E" )	) //"Cancelado"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='F'"	, "RED"			, X3CboxDesc( "NJR_STATUS", "F" )	) //"Finalizado"
	
	oMBrowse:aColumns[1]:cTitle := STR0008 //"Sts.Geral"
	
	oMBrowse:AddStatusColumns( {||OGA320Est(NJR->( NJR_STSASS ))}, {||OGA320Leg(NJR->( '1' ))})
	oMBrowse:aColumns[2]:cTitle := STR0011 //"Sts.Ass."
	
	oMBrowse:AddStatusColumns( {||OGA320Est(NJR->( NJR_STSFIS ))}, {||OGA320Leg(NJR->( '2' ))})
	oMBrowse:aColumns[3]:cTitle := STR0014 //"Sts.Fis."
	
	oMBrowse:AddStatusColumns( {||OGA320Est(NJR->( NJR_STSFIN ))}, {||OGA320Leg(NJR->( '3' ))})
	oMBrowse:aColumns[4]:cTitle := STR0017 //"Sts.Fin."
	
	oMBrowse:AddStatusColumns( {||OGA320Est(NJR->( NJR_STSEST ))}, {||OGA320Leg(NJR->( '4' ))})
	oMBrowse:aColumns[5]:cTitle := STR0029 //"Sts.Est."
	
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
	
	aAdd( aRotina, { STR0020	, "PesqBrw"     , 0, 1, 0, .t. } ) //"Pesquisar"
	aAdd( aRotina, { STR0021	, "OGA320A"		, 0, 4, 0, Nil } ) //"Assinatura"
	aAdd( aRotina, { STR0022	, "OGA320A"		, 0, 4, 0, Nil } ) //"Fiscal"
	aAdd( aRotina, { STR0023	, "OGA320A"		, 0, 4, 0, Nil } ) //"Financeiro"
	aAdd( aRotina, { STR0024	, "OGA320A"		, 0, 4, 0, Nil } ) //"Estoque"
	
Return( aRotina )

/*/{Protheus.doc} OGA320Leg
//TODO Descrição auto-gerada.
@author elienai.lima
@since 21/07/2017
@version undefined
@param cCampo, characters, descricao
@type function
/*/
Static Function OGA320Leg(cCampo)
Local oLegend  :=  FWLegend():New()

	If cCampo == "1"
        oLegend:Add("","BR_VERDE",    STR0009 ) // "Assinatura Aberto"
        oLegend:Add("","BR_VERMELHO", STR0010 ) // "Assinatura Fechado"
	ElseIf cCampo == "2"
	    oLegend:Add("","BR_VERDE",    STR0012 ) // "Fiscal Aberto"
        oLegend:Add("","BR_VERMELHO", STR0013 ) // "Fiscal Fechado"
	ElseIf cCampo == "3"
	    oLegend:Add("","BR_VERDE",    STR0015 ) // "Financeiro Aberto"
        oLegend:Add("","BR_VERMELHO", STR0016 ) // "Financeiro Fechado"
	Else 
        oLegend:Add("","BR_VERDE",    STR0018 ) // "Estoque Aberto"
        oLegend:Add("","BR_VERMELHO", STR0019 ) // "Estoque Fechado"
    EndIf
    
    oLegend:Activate()
    oLegend:View()
    oLegend:DeActivate()
	
Return

/*/{Protheus.doc} OGA320Est
//TODO Descrição auto-gerada.
@author elienai.lima
@since 21/07/2017
@version undefined
@param cStatus, characters, descricao
@type function
/*/
Static Function OGA320Est(cStatus)

	If (cStatus=="A")
		cStatus := 'BR_VERDE'
	ElseIf (cStatus=="F")
		cStatus := 'BR_VERMELHO' 
	EndIf
    
Return cStatus 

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