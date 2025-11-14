#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "WMSA332B.CH"
#define WMSA322B01 "WMSA322B01"

//-----------------------------------------------------
/*/{Protheus.doc} WMSA332B
Apontamento de movimentação
@author Amanda Rosa Vieira
@since 25/05/2015
@version 1.0
/*/
//-----------------------------------------------------
Function WMSA332B()
Local aAreaD12  := D12->(GetArea())
Local lRet      := .T.
Local cQuery    := ""
Local cAliasD12 := GetNextAlias()

Private cOpcao332 := "50"
Private oMovimento

	If Pergunte('WMSA332B',,,.T.)	
		// Verifica se existem atividades com o mapa de separação para serem executadas
		cQuery := " SELECT D12.R_E_C_N_O_ D12RECNO"
		cQuery += " FROM "+RetSqlName('D12')+" D12"
		cQuery += " WHERE D12.D12_FILIAL = '"+xFilial('D12')+"'"
		cQuery += " AND D12.D12_MAPSEP = '"+mv_par01+"'"
		cQuery += " AND D12.D12_STATUS IN ('2','3','4')"
		cQuery += " AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasD12, .T., .T. )
		
		If (cAliasD12)->(!EoF())
			D12->(dbGoTo((cAliasD12)->D12RECNO))
			oMovimento := WMSDTCMovimentosServicoArmazem():New()
			Processa( {|| ProcRegua(0), FWExecView(STR0001,"WMSA332A", MODEL_OPERATION_UPDATE ,, { || .T. } ,, ) } , STR0002, STR0003 + '...', .F.) //"Apontar Movimentação"##"Carregando tela de confirmação"
		Else
			WmsMessage(STR0004,WMSA322B01,1,,,STR0005) // "O mapa informado não existe ou não possuí atividades pendentes para finalização." //Informe um mapa de separação válido que possua atividades pendentes de execução.
		EndIf
	EndIf
	RestArea(aAreaD12)
Return