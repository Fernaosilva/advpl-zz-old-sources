#INCLUDE "JURA144.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWMBROWSE.CH'
#INCLUDE 'FWMVCDEF.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144
Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA144()
private CUserLogado := JurUsuario(__CUSERID)
Private cPart1_old  := ''
Private nUt_old     := CriaVar("NUE","NUE_UTL", .F. )    
Private nHrFra_old  := CriaVar("NUE","NUE_TEMPOL", .F. )
Private cMrMin_old  := CriaVar("NUE", "NUE_HORAL", .F. )
Private oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NUE" )
oBrowse:SetLocate()
//JurSetLeg( oBrowse, "NUE" )
//JurSetBSize( oBrowse )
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

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local aAux    := {}
Local nI

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA144", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA144", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA144", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA144", 0, 5, 0, NIL } ) // "Excluir"

aAdd( aRotina, { STR0021, "JA144SET('1')", 0, 6, 0, NIL } ) // "Cobrar"
aAdd( aRotina, { STR0022, "JA144SET('2')", 0, 6, 0, NIL } ) // "Revisado"   
aAdd( aRotina, { STR0032, "JA144REVAL(NUE->NUE_COD)", 0, 6, 0, NIL } ) // "Revalorizar"
aAdd( aRotina, { STR0034, "JURA144TLt", 0, 5, 0, NIL } )  //"Transf. Lote"
aAdd( aRotina, { STR0074, "JA144DivTS", 0, 5, 0, NIL } )  //"Dividir TS"

If ExistBlock( 'JA144BTN' )
	aAux := Execblock('JA144BTN', .F., .F.)
	If Valtype( aAux ) == 'A'
		For nI := 1 to Len(aAux)
			aAdd(aRotina, aAux[nI])
		Next
	EndIf
EndIf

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
Local oModel     := FWLoadModel( "JURA144" )
Local oStructNUE := FWFormStruct( 2, "NUE" )
//Local oStructNW0 := FWFormStruct( 2, "NW0" ) //Dados do Faturamento
//Local oStructNW1 := FWFormStruct( 2, "NW1" ) //Envolvidos 

// Remove os campo da tela
oStructNUE:RemoveField("NUE_TKRET")
oStructNUE:RemoveField("NUE_COTAC1")
oStructNUE:RemoveField("NUE_COTAC2")
oStructNUE:RemoveField("NUE_CODPAI")
//oStructNW1:RemoveField("NW1_CTS")
//oStructNW0:RemoveField("NW0_CTS")

JurSetAgrp( 'NUE',, oStructNUE )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA144_NUE", oStructNUE, "NUEMASTER"  )
//oView:AddGrid(  "JURA144_NW1", oStructNW1, "NW1DETAIL"  )
//oView:AddGrid(  "JURA144_NW0", oStructNW0, "NW0DETAIL"  )

oView:CreateHorizontalBox( "FORMFIELD" , 60,,,, )
oView:CreateHorizontalBox( "FORMFOLDER", 40,,,, )

oView:CreateFolder('FOLDER_01',"FORMFOLDER")
//oView:AddSheet('FOLDER_01','ABA_NW1', STR0027) // Contratos Vinculados
//oView:AddSheet('FOLDER_01','ABA_NW0', STR0028) // Faturamento do Time Sheet

//oView:CreateHorizontalBox("FORMFOLDER_NW1",100,,,'FOLDER_01','ABA_NW1')
//oView:CreateHorizontalBox("FORMFOLDER_NW0",100,,,'FOLDER_01','ABA_NW0')

oView:SetOwnerView( "JURA144_NUE" , "FORMFIELD" )
//oView:SetOwnerView( "JURA144_NW1" , "FORMFOLDER_NW1" )
//oView:SetOwnerView( "JURA144_NW0" , "FORMFOLDER_NW0"	)

oView:AddUserButton( STR0016, "GCTIMG32_OCEAN",  { | oView | JURA144Bt1( oView ) } ) //Botão - Corrigir Texto do TS

oView:SetDescription( STR0007 ) // "Time Sheets dos Profissionais"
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
Local oStructNUE := FWFormStruct( 1, "NUE" )
//Local oStructNW0 := FWFormStruct( 1, "NW0" )
//Local oStructNW1 := FWFormStruct( 1, "NW1" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA144", /*Pre-Validacao*/, {|oM| JA144TUDOK(oM)}/*Pos-Validacao*/, {|oM| JA144CM(oM)} /*Commit*/,/*Cancel*/)
oModel:AddFields( "NUEMASTER", NIL, oStructNUE, /*Pre-Validacao*/, /*Pos-Validacao*/ )
//oModel:AddGrid( "NW1DETAIL" , "NUEMASTER" /*cOwner*/, oStructNW1 ,  /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
//oModel:AddGrid( "NW0DETAIL" , "NUEMASTER" /*cOwner*/, oStructNW0 ,  /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Time Sheets dos Profissionais"
oModel:GetModel( "NUEMASTER" ):SetDescription( STR0009 ) // "Dados de Time Sheets dos Profissionais"
//oModel:GetModel( "NW1DETAIL" ):SetDescription( STR0017 ) // "Dados de Envolvidos no litisconsórcio"
//oModel:GetModel( "NW0DETAIL" ):SetDescription( STR0028 ) // Faturamento do Time Sheet

//oModel:SetRelation( "NW1DETAIL" , { { "NW1_FILIAL", "xFilial('NW1')" } , { "NW1_CTS", "NUE_COD" } } , NW1->( IndexKey( 2 ) ) )
//oModel:GetModel( "NW1DETAIL" ):SetDelAllLine( .T. )
//oModel:GetModel( "NW1DETAIL" ):SetUniqueLine( { "NW1_CCONTR" } )

//oModel:SetRelation( "NW0DETAIL" , { { "NW0_FILIAL", "xFilial('NW0')" } , { "NW0_CTS", "NUE_COD" } } , NW0->( IndexKey( 2 ) ) )
//oModel:GetModel( "NW0DETAIL" ):SetDelAllLine( .T. )

// Bloqueia os campos para alteração
oStructNUE:SetProperty( 'NUE_VALORH' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_CMOEDA' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_CPREFT' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_VALOR' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_VALOR1' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_ANOMES' , MODEL_FIELD_NOUPD, .T. )

//oModel:SetOptional( "NW1DETAIL" , .T. )
//oModel:SetOptional( "NW0DETAIL" , .T. )

JurSetRules( oModel, "NUEMASTER",, "NUE",,  )
//JurSetRules( oModel, "NW1DETAIL",, "NW1",,  )
//JurSetRules( oModel, "NW0DETAIL",, "NW0",,  )

//oModel:SetActivate( {|x| JA144LOAD(oModel)} )    jiv
//oModel:SetOnlyQuery("NW0DETAIL", .T. )
//oStructNW0:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144TUDOK
Validações ao salvar ao salvar o Time-Sheet

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA144TUDOK(oModel)
Local lRet      := .T.
Local lRetEbill := .T.
Local aArea     := GetArea()
Local aAreaNUE  := NUE->( GetArea() )
Local cAtivTSF  := Posicione('NRC',1,xFilial('NRC')+FWFldGet('NUE_CATIVI'),'NRC_FUTURO')
//Local cCliFu    := GetMV('MV_JURTS5')
//Local cLojFu    := GetMV('MV_JURTS6')

//		Usuário ativo
//"	Corte do faturamento
//"	Caso encerrado
//"	Time-Sheet Futuro
if oModel:GetOperation() == MODEL_OPERATION_INSERT .OR. oModel:GetOperation() == MODEL_OPERATION_UPDATE
	
//	lRet := JA144VLDLT(oModel)	//Validação de Litisconsorcio
	
	If lRet .And. !IsInCallStack( 'JURA063' )
		lRet := J144VHisCa() // Valida se tem o Histórico no caso
	EndIf
	
	If lRet // Validação de TS com data futura
		If FWFldGet('NUE_DATATS') > Date()
			//If !(cAtivTSF == '1' .And. FwFldGet('NUE_CCLIEN') == cCliFu .And. FwFldGet('NUE_CLOJA') == cLojFu)
			If (cAtivTSF == '2')// .And. FwFldGet('NUE_CCLIEN') == cCliFu .And. FwFldGet('NUE_CLOJA') == cLojFu)
				lRet := .F.
			EndIf
		EndIf
		
		If !lRet
			JurMsgErro(STR0023) // Atividade não permite lançamento de Time Sheet com data futura
		EndIf
	EndIf

//	oStructPUW := oModel:GetModel('NW1DETAIL')    //	regra criada para atender o chamado 2787 em 06-12-10
	
//	If lRet .And.     ! (  Empty(oStructPUW:GetValue('NW1_CCONTR')) .OR. (oStructPUW:IsDeleted() ) )  //	regra criada para atender o chamado 2787 em 06-12-10
//		lRet := J144VldPer()
//	EndIf        
	
	/*If lRet .And. FWFldGet("NUE_SITUAC") == '1' 
		lRetEbill := JAUSAEBILL(FWFLDGET("NUE_CCLIEN"),FWFLDGET("NUE_CLOJA"))
		If lRetEbill .And. (Empty(FWFLDGET("NUE_CFASE")) .OR. Empty(FWFLDGET("NUE_CTAREF")))
			JurMsgErro(STR0056) // "É necessário preencher fase e tarefa de ebilling para este time sheet."
			lRet := .F.
		EndIf
	EndIf	*/
	
	If lRet
		lRet := .T.//oModel:LoadValue('NUEMASTER', 'NUE_ANOMES', JA144ATLAM())		
	EndIf
	
EndIf

If lRet .And. (oModel:GetOperation() == 4 .Or. oModel:GetOperation() == 5) // Alteração ou Exclusão
	lRet := .T.//JA144VERPRE(FWFldGet('NUE_CPREFT'))  //Valida se o Time Sheet tem pré-fatura e valida
EndIf

If lRet .And. oModel:GetOperation() == 5  //Exclusão
	lRet := JA144VE(oModel)
	If !lRet
		JurMsgErro(STR0054) // "O Time Sheet não pode ser excluído, pois existe faturamento/wo relacionados."
	EndIf
	
	//Se o TS estiver dividido
	If lRet .And. FwFldGet("NUE_TSDIV") == "1"
		If !(lRet := MsgYesNo(STR0083)) //"Este TS está dividido, confirma a exclusão?"
			JurMsgErro(STR0084)         //"O Time Sheet não foi excluido."
		EndIf
	EndIf

EndIf  

If lRet .And. (oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4) 
	nValorh:=Round((M->NUE_VALOR / M->NUE_TEMPOL),2)
	IF !(lRet := nValorh==M->NUE_VALORH)
		JurMsgErro("Valor total do Time Sheet está incorreto.")
	Endif	
EndIf

RestArea( aAreaNUE )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA144CM
Executa rotina ao comitar as alterações no Model

@author Jacques Alves Xavier
@since 17/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144CM(oModel) 
Local CCodTS := FWFldGet('NUE_COD')
		
	FWFormCommit(oModel)
  	If oModel:GetOperation() != 5 
  		JA144VALTS(CCodTS)  
	EndIf
		
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144TxtTS
Retorna o texto sugerido para a desrição do apontamento de horas
conforme o idioma do contrato

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0

/*/
//-------------------------------------------------------------------
function JA144TxtTS()

	Local oModel
	local cTexto    := ""
	local cIdioma   := ""
	local cFilial   := ""
	local cCliente  := ""
	local cCaso     := ""
	local cLoja     := ""
	local cAtiv     := ""
	
	Local cQueryFX  := ""
	Local cResQRY  := GetNextAlias()
	
	Local aArea    := GetArea()
	Local aAreaNUE := NUE->( GetArea() )
	
	oModel   := FWModelActive()
	cCliente := FwFldGet("NUE_CCLIEN")
	cLoja    := FwFldGet("NUE_CLOJA")
	cCaso    := FwFldGet("NUE_CCASO")
	cAtiv    := FwFldGet("NUE_CATIVI")


	//Retorna o idioma do caso do TS
	cQueryFX := ""
	cQueryFX += " SELECT NVE.NVE_CIDIO IDIOMA"  + CRLF
	cQueryFX += "   FROM " + RetSqlName("NVE") +" NVE " + CRLF
	cQueryFX += "  WHERE NVE.D_E_L_E_T_ = ''" + CRLF
	cQueryFX += "    AND NVE.NVE_FILIAL = '"+xFilial("NVE")+"'" + CRLF
	cQueryFX += "    AND NVE.NVE_CCLIEN = '"+cCliente+"'" + CRLF
	cQueryFX += "    AND NVE.NVE_LCLIEN = '"+cLoja+"'" + CRLF
	cQueryFX += "    AND NVE.NVE_NUMCAS = '"+cCaso+"'" + CRLF

	cQueryFX := ChangeQuery(cQueryFX)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryFX),cResQRY,.T.,.T.)
	
	cidioma := (cResQRY)->IDIOMA
	
	cQueryFX := ChangeQuery(cQueryFX)
	dbSelectArea(cResQRY)
	(cResQRY)->( dbCloseArea() )
	
	if !EMPTY(cIdioma)
		cQueryFX := ""
		cQueryFX += " SELECT R_E_C_N_O_ NR5RECNO" + CRLF
		cQueryFX += "   FROM " + RetSqlName("NR5") + " NR5 " + CRLF
		cQueryFX += "  WHERE NR5.NR5_FILIAL = '"+xFilial("NR5")+"'" + CRLF
		cQueryFX += "    AND NR5.NR5_CTATV =  '"+cAtiv+"'" + CRLF
		cQueryFX += "    AND NR5.NR5_CIDIOM = '"+cIdioma+"'" + CRLF
		cQueryFX += "    AND NR5.D_E_L_E_T_ = ' ' " + CRLF
		
		cQueryFX := ChangeQuery(cQueryFX)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryFX),cResQRY,.T.,.T.)
		
		If (cResQRY)->NR5RECNO > 0
			NR5->( dbGoTo( (cResQRY)->NR5RECNO ) )
			cTexto := NR5->NR5_TXTPAD
		EndIf
		
		dbSelectArea(cResQRY)
		(cResQRY)->( dbCloseArea() )
		
	endif
	
	//     cIdioma := idioma da query
	
	RestArea( aAreaNUE )
	RestArea( aArea )
	
return cTexto

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144W
Hablita o campo de tempo conforme o tipo de apontamento:
Utilizado na no WHEN do dicionário
Campo de UTs 					 MV_JURTS2 = '1'
Campo de Huras Frac 	 MV_JURTS2 = '2'
Campo de Huras Minutos MV_JURTS2 = '3'

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURA144W( nNomeCampo )
Local aArea     := GetArea()
Local nTipoApon := SuperGetMV( 'MV_JURTS2',, 1 )
Local lRet      := .F.
Local cQuery    := ""
Local cResQRY   := GetNextAlias()

nNomeCampo := AllTrim(PADR( nNomeCampo, 10 ))

If IsInCallStack('JURA144') .Or. IsInCallStack('JURA157')

	Do Case
		Case nTipoApon == 1 .and. nNomeCampo $ 'NUE_UTL / NUE_UTR'
			lRet := .T.
		Case nTipoApon == 2 .and. nNomeCampo $ 'NUE_TEMPOL / NUE_TEMPOR'
			lRet := .T.
		Case nTipoApon == 3 .and. nNomeCampo $ 'NUE_HORAL / NUE_HORAR'
			lRet := .T.     
	EndCase

	If nNomeCampo $ 'NUE_VALORH / NUE_VALOR / NUE_VALOR1'
		lRet := .F.
	Elseif "NUE" $ nNomeCampo

		lRet := .T.//FWFldGet("NUE_SITUAC") == '1'

		If nNomeCampo $ "NUE_CFASE" .And. lRet
			lRet := JAUSAEBILL(FWFLDGET("NUE_CCLIEN"),FWFLDGET("NUE_CLOJA")).And.FWFldGet("NUE_SITUAC") == '1'
		EndIF

	Elseif "NW1" $ nNomeCampo
		If !Empty( FWFLDGET("NUE_CCLIEN") ) .AND. !Empty( FWFLDGET("NUE_CLOJA") ) .AND. !Empty( FWFLDGET("NUE_CCASO") )

			cQuery := " SELECT NW2.NW2_COD                                                                                      "
			cQuery += "   FROM "+RetSqlName( 'NW2' )+" NW2                                                                      "
			cQuery += "  WHERE NW2.D_E_L_E_T_ = ''                                                                              "
			cQuery += "    AND NW2.NW2_FILIAL = '"+xFilial("NW2")+"'                                                            "
			cQuery += "    AND NW2.NW2_TIPO = '2'                                                                               "
			cQuery += "    AND NW2.NW2_COD IN (	SELECT NW3.NW3_CJCONT                                                           "
			cQuery += "                           FROM "+RetSqlName( 'NW3' )+" NW3                                              "
			cQuery += "                          WHERE NW3.D_E_L_E_T_ = ''                                                      "
			cQuery += "                       	   AND NW3.NW3_FILIAL = '"+xFilial("NW3")+"'                                    "
			cQuery += " 		                       AND NW3.NW3_CCONTR IN ( SELECT NUT_CCONTR                                    "
			cQuery += " 			                                               FROM "+RetSqlName( 'NUT' )+" NUT                   "
			cQuery += "                                                     WHERE NUT.D_E_L_E_T_ = ''                           "
			cQuery += "                                                       AND NUT.NUT_FILIAL = '"+xFilial("NUT")+"'         "
			cQuery += "                                                       AND NUT.NUT_CCLIEN = '"+FWFLDGET("NUE_CCLIEN")+"' "
			cQuery += "                                                       AND NUT.NUT_CLOJA = '"+FWFLDGET("NUE_CLOJA")+"'   "
			cQuery += "                                                       AND NUT.NUT_CCASO = '"+FWFLDGET("NUE_CCASO")+"'   "
			cQuery += "                                                   )                                                     "
			cQuery += "                       )                                                                                 "

			cQuery := ChangeQuery(cQuery)
				
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)
				
			lRet := !(cResQRY)->(EOF()) .AND.  !Empty( (cResQRY)->NW2_COD )

			(cResQRY)->( dbCloseArea() )
		EndIf
	EndIf
ElseIf IsInCallStack( 'JURA202' )

	If nNomeCampo $ 'NUE_VALORH / NUE_VALOR / NUE_VALOR1 / NUE_CATIVI / NUE_CPART2 / NUE_CRETIF / NUE_REVISA / NUE_COBRAR / NUE_CGRPCL / NUE_CCLIEN / NUE_CLOJA / NUE_CCASO'
		lRet := .T.
	EndIf

	Do Case
		Case nTipoApon == 1 .and. nNomeCampo $ 'NUE_UTR / NX2_UTR'
			lRet := .T.
		Case nTipoApon == 2 .and. nNomeCampo $ 'NUE_TEMPOR / NX2_TEMPOR'
			lRet := .T.
		Case nTipoApon == 3 .and. nNomeCampo $ 'NUE_HORAR / NX2_HORAR'
			lRet := .T.
	End Case
                              
Else

	If "NUE" $ nNomeCampo
 	  lRet := FWFldGet("NUE_SITUAC") == '1'
    EndIf

	Do Case
		Case nTipoApon == 1 .and. nNomeCampo $ 'NUE_UTL / NUE_UTR'
			lRet := .T.
		Case nTipoApon == 2 .and. nNomeCampo $ 'NUE_TEMPOL / NUE_TEMPOR'
			lRet := .T.
		Case nTipoApon == 3 .and. nNomeCampo $ 'NUE_HORAL / NUE_HORAR'
			lRet := .T.     
	End Case

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144V1
Realiza as conversões dos tempos lançados / revisados

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURA144V1( cNomeCampo )
Local lRet      := .T.
Local cMsg			:= ""
Local nMultiplo := SuperGetMV( 'MV_JURTS1',, 10  ) //Define a quantidade de minutos referentes a 1 UT
Local lPodeFrac := SuperGetMV( 'MV_JURTS3',, .F. ) //Indica se as uts ou o tempo pode ser possuir frações da unidade de tempo
Local lAtivNaoC := .F.//SuperGetMV( 'MV_JURTS4',, .F. ) //Zera o tempo revisado de atividades nao cobraveis
Local cAtivNaoC := Posicione('NRC',1,xFilial('NRC')+FWFldGet('NUE_CATIVI'),'NRC_TEMPOZ')
Local oModel    := FWModelActive()
Local cConteudo := ''
Local nInteiro  := 0
Local nDecimal  := 0
local nUts      := 0
local cHora     := ''
local cIdNUE    := IIf( IsInCallStack( 'JURA202' ), "NUEDETAIL",  "NUEMASTER" )
local nTipoCpo
Local nValorTS   := 0
Local nValorConv := 0

If !(valtype(oModel:GetValue( cIdNUE, "NUE_"+ cNomeCampo)) == 'C')
	cConteudo := Str( oModel:GetValue( cIdNUE, "NUE_"+ cNomeCampo))
Else
	cConteudo := oModel:GetValue( cIdNUE, "NUE_"+ cNomeCampo)
EndIf

If cNomeCampo $ 'NUE_UTL / NUE_UTR'
	nTipoCpo := 1
ElseIf cNomeCampo $ 'NUE_TEMPOL / NUE_TEMPOR'
	nTipoCpo := 2
Elseif cNomeCampo $  'NUE_HORAL / NUE_HORAR'
	nTipoCpo := 3
EndIf

nUts      := VAL( JURA144C1(nTipoCpo , 1, cConteudo) )
nHoraFrac := VAL( JURA144C1(nTipoCpo , 2, cConteudo) )
cHora     :=      JURA144C1(nTipoCpo , 3, cConteudo)

nInteiro  := Int( nUts )
nDecimal  := nUts - Int( nUts )

If nDecimal <> 0 .AND. !lPodeFrac
	nUts      := VAL( JURA144C1(1 , 1, str(round(nUts,0)) ) )
	nHoraFrac := VAL( JURA144C1(1 , 2, str(round(nUts,0)) ) )
	cHora     :=      JURA144C1(1 , 3, str(round(nUts,0)) )
	
	cMsg := STR0013 + Alltrim( Str( nMultiplo ) ) + STR0014//'Só é permitido apontar tempos múltipos de '+ Alltrim( Str( nMultiplo ) ) +' minutos '
	
	lRet := .F.
EndIf

If lRet
	If cNomeCampo $ 'NUE_UTL / NUE_TEMPOL / NUE_HORAL'
		
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTL", nUts ), )
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAL", cHora ), ) 
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOL", nHoraFrac ), )
	
			//SE O LANÇADO FOR IGUAL AO REVISADO, SUGERE O REVISADO
	   /*	If  ( oModel:GetOperation() == 3  .OR.  oModel:GetOperation() == 4 ) .AND. ( Empty(nUt_old) .OR. FWFLDGET("NUE_UTR") == nUt_old )
			If lAtivNaoC .And. cAtivNaoC == '2'
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTR", 0 ), ) // 0
			Else
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTR", nUts ), ) // 9
			EndIf
		EndIf
		If  ( oModel:GetOperation() == 3  .OR.  oModel:GetOperation() == 4 ) .AND. ( Empty(cMrMin_old) .OR. FWFLDGET("NUE_HORAR") == cMrMin_old )
			If lAtivNaoC .And. cAtivNaoC == '2'
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAR", '00:00' ), ) // 00:00
			Else
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAR", cHora ), ) //01:30
			EndIf
		EndIf
		If  ( oModel:GetOperation() == 3  .OR.  oModel:GetOperation() == 4 ) .AND. ( Empty(nHrFra_old).OR. FWFLDGET("NUE_TEMPOR") == nHrFra_old )
			If lAtivNaoC .And. cAtivNaoC == '2'
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOR", 0 ), ) // 0
			Else
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOR", nHoraFrac ), ) //1,5
			EndIf
		EndIf
		If oModel:GetOperation() == 4
			nUt_old    := nUts
			cMrMin_old := cHora
			nHrFra_old := nHoraFrac
		Else
			nUt_old    := CriaVar( "NUE_UTL", .F. )
			cMrMin_old := CriaVar( "NUE_HORAL", .F. )
			nHrFra_old := CriaVar( "NUE_TEMPOL", .F. )
		EndIf*/
	ElseIf (cNomeCampo $ 'NUE_UTR / NUE_TEMPOR / NUE_HORAR')
		If lAtivNaoC .And. cAtivNaoC == '2'
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTR", 0 ), ) // 0
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAR", '00:00' ), ) // 00:00
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOR", 0 ), ) // 0
		Else
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTR", nUts ), ) // 9
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAR", cHora ), ) //01:30
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOR", nHoraFrac ), ) //1,5
		EndIf
	EndIf
	
	If cIdNUE == "NUEDETAIL"
		nValorTS   := oModel:GetValue( cIdNUE, "NUE_TEMPOR") * oModel:GetValue( cIdNUE, "NUE_VALORH")
		nValorConv := nValorTS * oModel:GetValue( cIdNUE, "NUE_COTAC1") * oModel:GetValue( cIdNUE, "NUE_COTAC2")
		
		IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_VALOR",  nValorTS), )
		IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_VALOR1", nValorConv ), )
	EndIf
	
EndIF

if !lRet
	JurMsgErro(cMsg)
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144C1
Retorna o valor no tipo de apontamento origem convertido no tipo de apontamento de destino

@param 	nTipoOrig 	Tipo de apontamento origem ( 1- Uts, 2-Hora Fracionada, 3-Hora:minuto)
				nTipoDest 	Tipo de apontamento destino ( 1- Uts, 2-Hora Fracionada, 3-Hora:minuto)
				cValor 			Valor a ser convertido

@Return cRet	 			String com o valor convertido para o tempo do apontamento

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURA144C1(nTipoOrig, nTipoDest, cValor)
local cRet := ""

Local nUt     := 0
Local nHFrac  := 0
Local cTempo  :='0'
	
	Local nCfgUT := SuperGetMV( 'MV_JURTS1',, 10  )
	
	
	if nTipoOrig == nTipoDest
		cRet := cValor
	else
		If nTipoOrig == 1 .AND. nTipoDest == 3
			nHFrac  :=  val(cValor)  * nCfgUT / 60
			cTempo  := strzero( int(nHFrac) ,2) + ':' +  strzero( round(  ( nHFrac - int(nHFrac) ) * 60,0) ,2 )
			cRet    := cTempo
		elseif nTipoOrig == 1 .AND. nTipoDest == 2
			nHFrac  :=   val(cValor) * nCfgUT / 60
			cRet    :=  str( nHFrac )

		elseif nTipoOrig == 3 .AND. nTipoDest == 1
			nHoraFrac :=  VAL( SubStr( cValor, 0, 2 ) )  + ( VAL( SubStr( cValor, 4, 2 ) ) /60 )		
			nUt			  := ( nHoraFrac * 60 ) / nCfgUT
			cRet      := str( nUt )

		elseif nTipoOrig == 3 .AND. nTipoDest == 2
			nHoraFrac :=  VAL( Substr( cValor, 0, 2 ) )  + ( VAL( Substr( cValor, 4, 2 ) ) /60 )		
			cRet      := str( nHoraFrac )

		elseif nTipoOrig == 2 .AND.  nTipoDest == 1
			nHFrac  :=  val(cValor)  *  60 / nCfgUT
			cRet    :=  str( nHFrac )

		elseif nTipoOrig == 2 .AND. nTipoDest == 3
			cTempo := strzero( int(val(cValor)) ,2) + ':' +  strzero( round(  ( val(cValor) - int(val(cValor)) ) * 60,0) ,2 )		
			cRet := cTempo
		EndIf
	EndIf
	
	IF at("*", cTempo)  > 0
		cRet := "****"
	EndIf
	
return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLRTS
Validações ao salvar ao salvar o Time-Sheet

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0

/*/
//-------------------------------------------------------------------
function JA144VLRTS()
//****************************************************
//verifica se a atividade é cobrável, se não for,
//verifica a preferencia para salvar o tempo faturado
// como 0 (zero) no lançamento / alteração do time-sheet
//****************************************************/
	Local lRet := .T.

return lRet
	
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144CPART()
Função para sugerir os Tempos revisados do Lançamento
                                                                                                             
@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA144TEMPR()
	Local lRet := .T.
	Local oModel   := FWModelActive()
	Local nTipoApon := SuperGetMV( 'MV_JURTS2',,  1 ) //Indiqua qual o tipo do apontamente da hora (1 = UT, 2 = Hora Fracionada, 3 = Hora Minuto (HH:MM)	
	Local nOperation := oModel:GetOperation()	

	If nOperation == 3 .OR. nOperation == 4
		If nTipoApon == 1
			lRet :=	Empty( FWFLDGET("NUE_UTR") ).OR.(cPart1_old== FWFLDGET("NUE_UTR") )
			nUt_old := FWFLDGET("NUE_UTL")
		ElseIF nTipoApon == 2
			lRet :=	Empty( FWFLDGET("NUE_TEMPOR") ).OR.(cPart1_old== FWFLDGET("NUE_TEMPOR") )		
			nHrFra_old := FWFLDGET("NUE_TEMPOL")
		ElseIf nTipoApon == 3
			lRet :=	Empty( FWFLDGET("NUE_HORAR") ).OR.(cPart1_old== FWFLDGET("NUE_HORAR") )
			cMrMin_old := FWFLDGET("NUE_HORAL")
		EndIf

	EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144LOAD()
Função para sugerir os Tempos revisados do Lançamento
                                                                                                             
@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA144LOAD(oModel)
	Local lRet := .T.
	
	if oModel:GetOperation() == 3   //Se for inclusão, sugere o participante logado
		oModel:SetValue("NUEMASTER","NUE_CPART1", CUserLogado )
		oModel:SetValue("NUEMASTER","NUE_CPART2", CUserLogado )
	EndIf
	
	cPart1_old := FWFLDGET("NUE_CPART1")
	nUt_old 	 := FWFLDGET("NUE_UTL")
	nHrFra_old := FWFLDGET("NUE_TEMPOL")
	cMrMin_old := FWFLDGET("NUE_HORAL")  
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144SET
Função para marcas os time-sheets filtrados no browse como cobrável / não cobrável ou revisado / não revisado
                                                                                                             
@param 	cTipo  	Tipo da alteração a ser executada nos time-Sheets
								1 - Marca os Time-Sheets como cobráveis / não cobráveis
								2 - Marca os Time-Sheets como revisados / não revisados

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA144SET(cTipo)
	Local lRet      := .T.
	Local nCountNUE := 0
	
	Local aArea     :=  GetArea()
	Local aAreaNUE  :=  NVQ->( GetArea() )
	Local cFiltro   := ''       
	Local cMsg			:= ''

	cFiltro   := oBrowse:OFWFILTER:GetExprADVPL() 
	if !Empty(cFiltro)
		if cTipo == '1'
			cCampo := 'NUE_COBRAR' 
		ElseIf cTipo == '2'
			cCampo := 'NUE_REVISA' 
		EndIf
		
		cAltera := JASelOpcao(cCampo)
		if !Empty(cAltera)		
			cAux := &( '{|| ' + cFiltro + ' }')
			NUE->( dbSetFilter( cAux, cFiltro ) )
	
			NUE->( dbgotop() )
			While !(NUE->( EOF() ))
	    	If NUE->NUE_SITUAC == '1'
					RecLock( 'NUE', .F. )		
					NUE->&( cCampo )	:= cAltera
					MsUnlock()
					ncountNUE++
				EndIf
				NUE->( dbSkip() )                     
			End

			NUE->( dbClearFilter() )
			cMsg := str(ncountNUE) + STR0015 //" lançamentos alterados."
		EndIf
	Else
		cMsg := STR0018 //"É necessário fazer um filtro para alterar os lançamentos"
	EndIf

	if !Empty(cMsg)
		JurMsgErro( cMsg )
	EndIf
	
	RestArea( aAreaNUE )
	RestArea( aArea )
	
Return lRet
/**********************************************************
Static Function FuncTmp()
Local cRet := ''
Local nI 
Local cLit := ''

For nI := 1 to Len( oBrowse:OFWFILTER:AFILTER )
	
	If oBrowse:OFWFILTER:AFILTER[nI][6]
		cRet += cLit + oBrowse:OFWFILTER:AFILTER[nI][2]
		cLit := ' .AND. '
	EndIf
	
Next

Return cRet
**********************************************************/
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144NVE
Rotina para consulta padrão de caso , considerando o parâmetro dias de encerramento do caso e as permissões do participante logado.
Uso Geral.

@param 	cMaster  	Nome do master
@param  cGrupo		Nome do campo de cliente
@param  cCliente	Nome do campo de cliente
@param  cLoja	    Nome do campo de loja

@Return cRet	 		Comando para filtro  

@sample 
@#JA144NVE('NUEMASTER','NUE_CGRPCL','NUE_CCLIEN','NUE_CLOJA') //Não pode ter espaços

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144NVE(cMaster, cGrupo, cCliente, cLoja)
Local cRet      := "@#@#"

If IsInCallStack( 'JA144DIVTS' )
	cRet := JURNVE(cMaster, cCliente, cLoja)
Else
	cRet := JANVELANC(cMaster, cGrupo, cCliente, cLoja, "NVE_LANTS")
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144EXECP
função para exetucar rotinas para os campos:
- Preenche o Grupo, Cliente e Loja ao digitar o caso quando a numeração única
- Preenche o Grupo, ao digitar Cliente e Loja 

@param 	cCampo  	Nome do campo que executará o gatilho
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample 

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144EXECP(cCampo)
Local lRet     := .T.
Local oModel   := FWModelActive()

If oModel:GetOperation() == 3 .OR. oModel:GetOperation() == 4

	If cCampo == 'NUE_CCLIEN' .And. !Empty(FWFldGet('NUE_CLOJA'))

		oModel:LoadValue('NUEMASTER', 'NUE_CATIVI', '')
		oModel:LoadValue('NUEMASTER', 'NUE_CCASO', '')
		oModel:LoadValue('NUEMASTER', 'NUE_CLOJA', '')
		oModel:LoadValue('NUEMASTER', 'NUE_CTAREF', '')
		oModel:LoadValue('NUEMASTER', 'NUE_CFASE', '')      
		oModel:LoadValue('NUEMASTER', 'NUE_DATIVI','')
		oModel:LoadValue('NUEMASTER', 'NUE_DLTAB','')	    

	EndIf  
	
	If cCampo == 'NUE_CLOJA'

		oModel:LoadValue('NUEMASTER', 'NUE_CATIVI', '')
		oModel:LoadValue('NUEMASTER', 'NUE_CCASO', '')
	   //	oModel:LoadValue('NUEMASTER', 'NUE_CTAREF', '')
		//oModel:LoadValue('NUEMASTER', 'NUE_CFASE', '')   
		oModel:LoadValue('NUEMASTER', 'NUE_DATIVI','')
		oModel:LoadValue('NUEMASTER', 'NUE_DLTAB','')

	EndIf

EndIf
	
lRet := JAEXECPLAN("NUEMASTER", "NUE_CGRPCL", "NUE_CCLIEN", "NUE_CLOJA", "NUE_CCASO", cCampo)

//If lRet .And. !Empty( FWFldGet("NUE_CGRPCL") )
//	oModel:LoadValue('NUEMASTER', "NUE_DGRPCL", Posicione('ACY',1,xFilial('ACY')+FWFldGet("NUE_CGRPCL") ,'ACY_DESCRI') )
//Else
//	oModel:LoadValue('NUEMASTER', "NUE_DGRPCL", "" )	
//EndIf

If lRet .And. !Empty( FWFldGet("NUE_CCLIEN") )  .AND. !Empty( FWFldGet("NUE_CLOJA") )
	oModel:LoadValue('NUEMASTER', "NUE_DCLIEN", Posicione('SA1',1,xFilial('SA1')+FWFldGet("NUE_CCLIEN")+FWFldGet("NUE_CLOJA") ,'A1_NOME') )
Else
	oModel:LoadValue('NUEMASTER', "NUE_DCLIEN", "" )	
EndIf

If lRet .And. !Empty( FWFldGet("NUE_CCASO") ) 
	oModel:SetValue('NUEMASTER', "NUE_DCASO", Posicione('NVE',2,xFilial('NVE')+FWFldGet("NUE_CCLIEN")+FWFldGet("NUE_CLOJA")+FWFldGet("NUE_CCASO") ,'NVE_TITULO') )
Else
	oModel:LoadValue('NUEMASTER', "NUE_DCASO", "" )	
EndIf
	
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLCLI
função para validar os referências dos campos de cliente / loja / caso

@param 	cCampo  	Nome do campo que será validado
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample 

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLCLI(cCampo)
Local lRet := .T.

lRet := JAVLDCPLAN("NUEMASTER", "NUE_CCLIEN", "NUE_CLOJA", "NUE_CCASO", cCampo,"NVE_LANTS")

If !lRet
	JurMsgErro(STR0064 + Chr(13) + Chr(10) + STR0065 + Chr(13) + Chr(10) + STR0066)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLBI
função para validar os referências dos campos de cliente / loja / caso

@param 	cCampo  	Nome do campo que será validado (Fase / ou Tarefa)
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample 

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLDEB(cCampo)
	Local lRet     := .T.

	If cCampo =="NUE_CTAREF"
		lRet := JAEBILLCPO(FwFldGet("NUE_CCLIEN"), FwFldGet("NUE_CLOJA"), FwFldGet("NUE_CFASE"), FwFldGet("NUE_CTAREF"))	
	ElseIf cCampo == "NUE_CFASE"
		lRet := JAEBILLCPO(FwFldGet("NUE_CCLIEN"), FwFldGet("NUE_CLOJA"), FwFldGet("NUE_CFASE"),)	
	EndIF

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLCPO
função para validar os referências dos campos de cliente / loja / caso

@param 	cCampo  	Nome do campo que será validado
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample 

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLCPO(cCampo)
	Local lRet     := .T.                                                       
	Local oModel   := FWModelActive()
	Local nOperation := oModel:GetOperation()	
	local cIdNUE    := IIf( IsInCallStack( 'JURA202' ), "NUEDETAIL",  "NUEMASTER" )

                                        	
	if (nOperation == 3 .OR. nOperation == 4 )	
	  Do Case
	 	  Case cCampo == "NUE_CPART1"
		 /*		if (Empty( FWFLDGET("NUE_CPART2") ).OR.(cPart1_old == FWFLDGET("NUE_CPART2") ) )
					If !oModel:SetValue("NUEMASTER", "NUE_CPART2", FWFLDGET("NUE_CPART1"))
						lRet := .F.
					EndIf
				EndIf*/
				cPart1_old := FWFLDGET("NUE_CPART1")
	  	Case cCampo == "NUE_CRETIF"
	  		lRet := (ExistCpo("NSB",FWFLDGET("NUE_CRETIF"),1).OR.Vazio()).And.Posicione('NSB',1,xFilial('NSB')+FWFldGet('NUE_CRETIF'),'NSB_ATIVO') == '1'
	  	Case cCampo == "NUE_CATIVI"
		  	lRet := JURNRC(cIdNUE,"NUE_CCLIEN","NUE_CLOJA","NUE_CCASO","NUE_CATIVI").OR.VAZIO()
		End Case
	EndIf
		
	if!lRet
		JurMsgErro(STR0012)
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLCPO
Consulta padrão do tipo de atividade

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144F3NRC()
	local cIdNUE    := IIf( IsInCallStack( 'JURA202' ), "NUEDETAIL",  "NUEMASTER" )	
	lRet := JURF3NRC(cIdNUE,"NUE_CCLIEN","NUE_CLOJA","NUE_CCASO")
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA144NRC
Retorna a descrição da atividade no idioma do caso do time-Sheet
Uso Geral.
@param 	cMaster 	Nome da estrutura do modelo de dados
				cCpClien 	Nome do campo de cliente do cadastro utilizado
				cCpLoja 	Nome do campo de loja
				cCpCaso 	Nome do campo de caso
	
@Return lRet	 	.T./.F. As informações são válidas ou não       
@sample
Consulta padrão específica RD0ATV

@author David G. Fernandes
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144NRC()
	Local cRet     := ""
	Local cClien   := FWFldGet("NUE_CCLIEN")
	Local cLoja    := FWFldGet("NUE_CLOJA")
	Local cCaso    := FWFldGet("NUE_CCASO")
	Local cAtiv    := FWFldGet("NUE_CATIVI") 
	
	cRet := JURATIV(cClien, cLoja, cCaso, cAtiv)
	  
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144DESCS
Funções para etorna a descrição dos campos:
Título do caso
Descrição da atividade no idioma do caso
Uso Geral.
@param 	cCampo	"NUE_DATIVI" ou "NUE_DCASO"
	
@Return lRet	 	.T./.F. As informações são válidas ou não       

@author David G. Fernandes
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144DESCS(cCampo)
	Local cRet     := ""
	Local cIdio    := ""
	Local cClien   := ""
	Local cLoja    := ""   

	Do Case
		Case cCampo == 'NUE_DATIVI'
			cIdio := Posicione('NVE',2,xFilial('NVE')+NUE->NUE_CCLIEN+NUE->NUE_CLOJA+NUE->NUE_CCASO,'NVE_CIDIO')
			cRet  := Posicione('NR5',3,xFilial('NR5')+NUE->NUE_CATIVI+cIdio,'NR5_DESC')
		Case cCampo == 'NUE_DCASO'
			cRet := Posicione('NVE',2,xFilial('NVE')+NUE->NUE_CCLIEN+NUE->NUE_CLOJA+NUE->NUE_CCASO,'NVE_TITULO')	
		Case cCampo == 'NUE_DCLIEN'
			cRet := Posicione('SA1',1,	xFilial('SA1')+NUE->NUE_CCLIEN+NUE->NUE_CLOJA, 'A1_NOME' )
		Case cCampo == 'NW1_DCONTR'
			cRet := Posicione('NT0',1, xFilial('NT0')+NW1->NW1_CCONTR, 'NT0_NOME' )
		Case cCampo == 'NW1_CCLIEN'
			cRet := Posicione('NT0',1, xFilial('NT0')+NW1->NW1_CCONTR, 'NT0_CCLIEN' )
		Case cCampo == 'NW1_CLOJA'
			cRet := Posicione('NT0',1, xFilial('NT0')+NW1->NW1_CCONTR, 'NT0_CLOJA' )
		Case cCampo == 'NW1_DCLIEN'
			cClien := Posicione('NT0',1, xFilial('NT0')+NW1->NW1_CCONTR, 'NT0_CCLIEN' )
			cLoja  := Posicione('NT0',1, xFilial('NT0')+NW1->NW1_CCONTR, 'NT0_CLOJA' )
			cRet   := Posicione('SA1',1,xFilial('SA1')+cClien+cLoja,'A1_NOME')
		Case cCampo == 'NUE_DFASE'
			cRet := Posicione("NRY",5,XFILIAL("NRY")+NUE->NUE_CFASE,"NRY_DESC")
		Case cCampo == 'NUE_DTAREF'                           
			cRet := JA144DESFA('NUE_DTAREF',.F.)                                                                            
	Otherwise
		cRet := ""
	End Case         
	
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144Bt1
	Corrige o texto do Time-Sheet
Uso Geral.
@param 	oView		view de dados da tela
	
@author David G. Fernandes
@since 22/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA144Bt1( oView )
	local cIdNUE    := IIf( IsInCallStack( 'JURA202' ), "NUEDETAIL",  "NUEMASTER" )
	Local oStruct := oView:GetModel(cIdNUE)
	Local cMemo	 := ''


	if (INCLUI .OR. ALTERA )
		if !Empty( oStruct:GetValue("NUE_COD") ) .And. oStruct:CanSetValue("NUE_DESC")
			cMemo	:= oStruct:GetValue("NUE_DESC")
			JurSpell(,@cMemo)
			oStruct:SetValue("NUE_DESC",cMemo)
		EndIf
  EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144NT0NW1
função para validar os referências dos campos de contrato envolvido

@param 	cCampo  	Nome do campo que será validado (Fase / ou Tarefa)
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample 

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144NT0NW1()
	Local lRet     := .T.
	Local oModel := FWModelActive()
	Local cClien := oModel:GetValue("NUEMASTER", 'NUE_CCLIEN')
	Local cLoja  := oModel:GetValue("NUEMASTER",'NUE_CLOJA')
	Local cCaso  := oModel:GetValue("NUEMASTER",'NUE_CCASO')
	

	JAF3NT0(cClien, cLoja, cCaso)
	/*
	if !lRet
		JurMsgErro(STR0019)	 //"Problema na consulta de contratos"
	EndIf
	*/

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLDLT
retorna o nome do cliente envolvido para o lançamento

@author David Gonçalves Fernandes
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLDLT(oModel)
Local lRet       := .T.
Local cLitis     := '2'
Local oStructNUW := oModel:GetModel('NW1DETAIL')
Local nQtdLine   := oStructNUW:GetQtdLine()
Local nLine      := 1
Local nDelLine   := 0

	cLitis := Posicione('NVE',2, xFilial('NVE')+FwFldGet('NUE_CCLIEN')+FwFldGet('NUE_CLOJA')+FwFldGet('NUE_CCASO'), 'NVE_LITIS' )

	If cLitis == '1' 
		For nLine := 1 to nQtdLine
			If Empty(oStructNUW:GetValue('NW1_CCONTR')) .OR. (oStructNUW:IsDeleted() ) 
				nDelLine ++
			EndIf
		Next           
		/* Validacao descontinuada  para atender chamado 2787 em 06-12-10
		if nQtdLine - nDelLine <= 0
			cMsg := STR0020//"Para Casos de Litisconsórcio é necessário incluir pelo menos 1 envolvido"
			lRet := .F.
		EndIf   
		*/
		

	EndIf

	if !lRet
		JurMsgErro(cMsg) //"Problema na consulta de contratos"
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144ATLAM
função para validar os referências dos campos de contrato envolvido

@param 	cCampo  	Nome do campo que será validado (Fase / ou Tarefa)
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample 

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144ATLAM()
	Local oModel := FWModelActive()
	Local dData  := oModel:GetValue("NUEMASTER",'NUE_DATATS')
	Local cAM    := ' '
  
  cAM := AnoMes(dData)

Return cAM

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144DESFA
Atualiza a descrição da tarefa e-billing
Uso Geral.

@param 	cCampo	Nome do campo
@param 	lModel	Indica se o model está ativado ou não. Utilizado como .F. em inicializador padrão cujo model ainda não está ativo
	
@Return lRet	 	.T./.F. As informações são válidas ou não       

@author David G. Fernandes
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144DESFA(cCampo,lModel)
Local aArea    := GetArea()
Local aAreaNRY := NRY->( GetArea() )
Local cRet     := ""
Local cCodEbi  := ""
Local cDoc     := ""
Local oModel   := Nil     
Local cFase    := "" 
Local cEmp     := ""

Default lModel := .T. 

Do Case
	Case cCampo == 'NUE_DTAREF'
		If lModel
			oModel := FWModelActive()
			cDoc   := JAEMPEBILL(oModel:GetValue("NUEMASTER", 'NUE_CCLIEN'),oModel:GetValue("NUEMASTER", 'NUE_CLOJA'))    
			cFase  := AllTrim(oModel:GetValue("NUEMASTER", 'NUE_CFASE'))
		Else
			cEmp   := POSICIONE("NUH",1,xFilial("NUH")+NUE->NUE_CCLIEN+NUE->NUE_CLOJA,"NUH_CEMP") 
 			cDoc   := POSICIONE("NRX",1,xFilial("NRX")+cEmp,"NRX_CDOC")
			cFase  := NUE->NUE_CFASE		
		EndIf
		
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
		
		If lModel
			cRet    := Posicione("NRZ",2,XFILIAL("NRZ")+cDoc+cCodEbi+oModel:GetValue("NUEMASTER", 'NUE_CTAREF'),"NRZ_DESC")
		Else
			cRet    := Posicione("NRZ",2,XFILIAL("NRZ")+cDoc+cCodEbi+NUE->NUE_CTAREF,"NRZ_DESC")		
		EndIf
	Otherwise
		cRet := ""
	End Case
	
RestArea(aArea)
RestArea(aAreaNRY)
	
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144CLI
retorna o nome do cliente envolvido para o lançamento

@author David Gonçalves Fernandes
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144CLI()
	Local cRet := ''
	cRet := Posicione('SA1',1,	xFilial('SA1')+FwFldGet('NW1_CCLIEN')+FwFldGet('NW1_CLOJA'), 'A1_NOME' )
Return cRet


/*/{Protheus.doc} J144VldPer
Verifica se a soma do percentual de Rateio é igual a 100%

@author Jacques Alves Xavier
@since 04/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144VldPer()
	Local lRet       := .T.
	Local nTotPerc   := 0
	Local oModel     := FWModelActive()
	Local oModNW1Det := oModel:GetModel('NW1DETAIL')    
	Local nConLin    := 0
	Local nLinAnt    := oModNW1Det:GetLine()
	
  If Posicione('NVE',2, xFilial('NVE')+FwFldGet('NUE_CCLIEN')+FwFldGet('NUE_CLOJA')+FwFldGet('NUE_CCASO'), 'NVE_LITIS' ) == '1'
		For nConLin := 1 To oModNW1Det:GetQtdLine()
			oModNW1Det:GoLine(nConLin)
			If !oModNW1Det:IsDeleted()
			  nTotPerc += oModNW1Det:GetValue('NW1_PERC')
			EndIf  
		Next
	
		oModNW1Det:GoLine(nLinAnt)
	
	  If !(nTotPerc == 100)
	    lRet := .F.  
			JurMsgErro(STR0024) // A soma dos percentuais de rateio deve ser igual a 100%
	  EndIf
	EndIf
		
Return lRet   

//------------------------------------------------------------------- 
/*/{Protheus.doc} JA144VALTS
Retorna o valor da Moeda e Valor

@author Jacques Alves Xavier
@since 04/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VALTS(cCodTS)
	Local aResult  := {}
	Local lRet     := .T.
	Local oModel   := FWModelActive()
	Local aArea    := GetArea()
	Local aAreaNUE := NUE->(GetArea())

	/* Comentado para usar a implementação em ADVPL	  */
	
	//If ExistProc('JUR200')	
		dbSelectarea('NUE')
	  	If NUE->(dbSeek(xFilial('NUE') + cCodTS))// .AND. NUE->NUE_SITUAC == '1'
	    	
		/*  	aResult:= TCSPEXEC( xProcedures( 'JUR200' ),;                                           
				AllTrim( cCodTS ) ,; // [01]
				'',;
				0) // [03]
          */
		   
	    //aResult:= JURA200(cCodTS) 
		   
		   	//If Empty(aResult)
		    //lRet := .F.
		    //MsgStop( STR0025 ) // Erro na valorização do Time Sheet
			//else
			   //	IF NUE->NUE_CPREFT <> '' .And. !IsInCallStack("JURA202")
				//	JA144VERPRE(NUE->NUE_CPREFT)
			//	EndIf                       
				If (oModel == NIL) .OR. (oModel <>NIL .AND. (oModel:GetOperation() == 3  .OR.  oModel:GetOperation() == 4 ))
					RecLock("NUE",.F.)
				   //	NUE->NUE_CMOEDA := aResult[1]
					//NUE->NUE_VALORH := aResult[2]
					NUE->NUE_VALOR  := NUE_VALORH*NUE->NUE_TEMPOL
					MsUnlock()
			        //MsgInfo(STR0086) //"Time Sheet Revalorizado com sucesso!"
			  	EndIf	
		    //EndIf
		EndIf
   //	Else
	 //	JurMsgErro(STR0048) //"Stored Procedure JUR200 não está instalada. Instale-a via configurador para continuar."
//	Endif
	RestArea( aAreaNUE )
	RestArea( aArea )
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU056VLCON
Verifica se o valor do campo de contrato é válido quando o mesmo o 
digita no campo
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	  Campo de contrato a ser verificado
@Return lRet	 	  .T./.F. As informações são válidas ou não    

@sample
JU056VLCON('NW3DETAIL','NW3_CCONTR')

@author Jacques Alves Xavier
@since 04/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU056VLCON(cMaster, cCampo, cTipo)
Local lRet     := .F.
Local aArea    := GetArea()
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()
Local cQuery   := JAQRYNT0(FWFldGet('NUE_CCLIEN'), FWFldGet('NUE_CLOJA'), FWFldGet('NUE_CCASO'))

cQuery := ChangeQuery(cQuery)
                                
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NT0_COD == oModel:GetValue(cMaster,cCampo)
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0026) // Não é possível vincular este contrato
EndIf   

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet 

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA144VERPRE
Rotina para validar se exite pré-fatura para o Time Sheet

@author Jacques Alves Xavier
@since 05/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
function JA144VERPRE(cPreFat)
Local	lRet      := .T.
Local cLCPRE    := Posicione ("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_LCPRE")
Local aArea     := GetArea()
Local aAreaNX0  := NX0->(GetArea())

If !Empty(cPreFat)
	If NX0->(dbSeek(xFilial('NX0') + cPreFat))
		
		If (NX0->NX0_SITUAC == '4' .OR. NX0->NX0_SITUAC $ '5|6') //Fatura - Minuta
			lRet := .F.
			If !lRet
				JurMsgErro(STR0055) // Não foi possível realizar as alterações, o lançamento possui minuta!
			EndIf
		End
		
		If lRet .AND. cLCPRE == '1'
			If NX0->NX0_SITUAC == '2'
				RecLock("NX0",.F.)
				NX0->NX0_SITUAC := '3'
				MsUnlock()
			EndIf
		Else
			lRet := .F.
			If !lRet
				JurMsgErro(STR0030) // Não foi possível realizar as alterações, o lançamento possui pré-fatura!
			EndIf
		EndIf
	EndIf
	
EndIf

RestArea( aArea )
RestArea( aAreaNX0 )
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA144F3NV4
Monta a consulta padrão de Serviços Tabelados
Uso Geral.
	
@Return lRet	 	.T./.F. As informações são válidas ou não       
@sample

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144F3NV4()
	Local lRet     := .F.
	Local aAreaNW3 := NW3->( GetArea() )
	Local aArea    := GetArea()
	Local cQuery   := JA144QRY('NV4')
	
	cQuery := ChangeQuery(cQuery, .F.)                    
	
	uRetorno := ''

	RestArea( aAreaNW3 )  
	RestArea( aArea )  

	If JurF3Qry( cQuery, 'NV4NUE', 'NV4RECNO', @uRetorno, { 0, 0, 400, 600 }, {"NV4_COD"} )		
 		NV4->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144QRY
Monta a query de Serviços Tabelados que podem ser vinculados ao Time Sheet

@Param cAliasF3   Tabela de pesquisa

@Return cQuery	 	Query montada 

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144QRY(cAliasF3)
Local cQuery := ''

if cAliasF3 == 'NV4'
	cQuery := " SELECT NV4.NV4_COD, NV4.NV4_CCLIEN, NV4.NV4_CLOJA, NV4.NV4_CCASO, NV4.NV4_CTPSRV, NR3.NR3_DESCHO, NV4.NV4_VLHTAB, NV4.R_E_C_N_O_  NV4RECNO  "
	cQuery += "   FROM " +RetSqlName("NV4") + " NV4," +RetSqlName("NVE") + " NVE," +RetSqlName("NR3") + " NR3 "
	cQuery += "  WHERE NV4.NV4_CTPSRV = NR3.NR3_CITABE "   	 
	cQuery += "    AND NV4.NV4_CCLIEN = NVE.NVE_CCLIEN "
	cQuery += "    AND NV4.NV4_CLOJA  = NVE.NVE_LCLIEN "
	cQuery += "    AND NV4.NV4_CCASO  = NVE.NVE_NUMCAS "
	cQuery += "    AND NR3.NR3_CIDIOM = NVE.NVE_CIDIO  "
	cQuery += "    AND NR3.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NV4.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NVE.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NV4.NV4_SITUAC = '1' "
	cQuery += "    AND ((NV4.NV4_CONC = '1' AND NV4.NV4_DTCONC >= '" +DtoS(FWFldGet('NUE_DATATS'))+ "') OR NV4.NV4_CONC = '2') "
	cQuery += "    AND NR3.NR3_FILIAL = '" + xFilial( "NR3" ) +"'"
	cQuery += "    AND NV4.NV4_FILIAL = '" + xFilial( "NV4" ) +"'"
	cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial( "NVE" ) +"'"
	cQuery += "    AND NV4.NV4_CCLIEN = '" + FWFldGet('NUE_CCLIEN') + "'"
	cQuery += "    AND NV4.NV4_CLOJA  = '" + FWFldGet('NUE_CLOJA') + "'"
	cQuery += "    AND NV4.NV4_CCASO  = '" + FWFldGet('NUE_CCASO') + "'"	
EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLT
Verifica se o valor do campo de serviço tabelado é válido quando o mesmo o digita no campo
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	  Campo de tabelado a ser verificado
@Return lRet	 	  .T./.F. As informações são válidas ou não    

@sample
Vazio().Or.JA144VLT("NUEMASTER","NUE_CLTAB")

@author Jacques Alves Xavier
@since 09/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLT(cMaster, cCampo, cTipo)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := JA144QRY('NV4')
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()

	cQuery := ChangeQuery(cQuery)
	                                
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
	(cAlias)->( dbSelectArea( cAlias ) )
	(cAlias)->( dbGoTop() )
	
	While !(cAlias)->( EOF() )
		If AllTrim((cAlias)->NV4_COD) == AllTrim(oModel:GetValue(cMaster,cCampo))
			lRet := .T.
			Exit
		EndIf
		(cAlias)->( dbSkip() )
	End
	
	If !lRet
		JurMsgErro(STR0031) // Não é possível vincular este Lançamento Tabelado para o Cliente/Loja e Caso preenchido. Verifique!
	EndIf
	
	(cAlias)->( dbcloseArea() )
	RestArea(aArea)
	
Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144REVAL
Revaloriza o time-sheet relecionado

@Param cAliasF3   Tabela de pesquisa

@Return cQuery	 	Query montada 

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144REVAL(cCodTS)
	If MsgYesNo(STR0033) //"Deseja revalorizar o Time-Sheet selecionado?"
		JA144VALTS(cCodTS)
	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144REVAL
Verifica se o TS está Faturado/WO

@Param cCampo     Campo a ser validado

@Return lRet	 	  .T./.F. 

@author Jacques Alves Xavier
@since 12/03/2010
@version 1.0
/*/
//-------------------------------------------------------------------
/*
Function JA144VWHEN(cCampo)
Local lRet := .T.
  If IsInCallStack( 'JURA144' )	
		If cCampo == "NUE_CFASE"
			lRet := JAUSAEBILL(FWFLDGET("NUE_CCLIEN"),FWFLDGET("NUE_CLOJA")).And.FWFldGet("NUE_SITUAC") == '1'                                          
	  ElseIf cCampo $ 'NUE_VALORH / NUE_VALOR / NUE_VALOR1'    
	    lRet := .F.
	  Else
			lRet := FWFldGet("NUE_SITUAC") == '1'                                          
		EndIf   
  EndIf		
		         	
Return lRet
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144PrcTrf
Processa as transferencias da opcao transferencia por lote

@param  dDtIni		Data inicial do periodo
@param  dDtFin		Data final do periodo
@param  cPart1		Codigo do advogado  
@param  cCliOri	Cliente origem
@param  cLojaOri	Loja origem
@param  cCasoOri	Caso origem
@param  cCliDes 	Cliente destino
@param  cLojaDes 	Loja destino
@param  cPart1Des	Caso destino

@Return Nil

@author Claudio Donizete de Souza
@since 29/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA144PrcTrf(dDtIni, dDtFin, cPart1, cCliOri, cLojaOri, cCasoOri, cCliDes, cLojaDes, cCasoDes)
Local cAliasTrb := GetNextAlias()
Local cWhere    := If(!Empty(cPart1), "%NUE_CPART1 = '" + cPart1 + "' AND NUE_CCASO = '" + cCasoOri + "'%","%NUE_CCASO = '" + cCasoOri + "'%")
Local oModel    := FWLoadModel( "JURA144" )
Local lRet      := .T.
Local aAreaNUE  := NUE->(GetArea())
Local bTitulo   := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo)), X3Titulo() }
Local aErro
                                                                            
	BeginSql Alias cAliasTrb
		SELECT R_E_C_N_O_ RECNONUE
		  FROM %table:NUE%
	   WHERE NUE_FILIAL = %xFilial:NUE%
       AND NUE_DATATS >= %exp:DTOS(dDtIni)%
    	 AND NUE_DATATS <= %exp:DTOS(dDtFin)%
    	 AND NUE_CCLIEN = %exp:cCliOri%
    	 AND NUE_CLOJA  = %exp:cLojaOri%
    	 AND NUE_SITUAC = '1' 
    	 AND %exp:cWhere%
    	 AND %notDel%
	EndSql

	oModel:SetOperation(MODEL_OPERATION_UPDATE)

	Begin Transaction

		While (cAliasTrb)->(!Eof())
			NUE->(MsGoto((cAliasTrb)->RECNONUE))
			oModel:Activate()
			If oModel:SetValue("NUEMASTER","NUE_CCLIEN", cCliDes ) 				 .And. ;
				 oModel:SetValue("NUEMASTER","NUE_CLOJA", cLojaDes ) 				 .And. ;
				 oModel:SetValue("NUEMASTER","NUE_CCASO", cCasoDes ) 				 .And. ;
				 oModel:SetValue("NUEMASTER","NUE_CATIVI", NUE->NUE_CATIVI ) .And. ;
				 oModel:VldData()
		 		oModel:CommitData()
			Else
				aErro := oModel:GetErrorMessage()
				Alert( STR0050+CRLF + CRLF+; //"Não foi possível efetuar a transferência do TS abaixo:"
						   Eval(bTitulo, "NUE_COD") + ": " + NUE->NUE_COD + CRLF+ CRLF+;
           		 STR0052 + CRLF + ; //"Mensagem de erro: "
           		 aErro[MODEL_MSGERR_MESSAGE]+;
           		 If(!Empty(aErro[MODEL_MSGERR_SOLUCTION]), CRLF + STR0053 + CRLF + aErro[MODEL_MSGERR_SOLUCTION],"")) //"Solução: "
				lRet := .F.
			Endif	
			oModel:DeActivate()			
			(cAliasTrb)->(DbSkip())
		End

	End Transaction	

	(cAliasTrb)->(DbCloseArea())
	NUE->(RestArea(aAreaNUE))
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VE
Tudo OK do Model

@author Fabio Crespo Arruda
@since 29/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VE(oModel)
Local lRet     := .T.
Local aArea    := GetArea()
//Local aAreaNW0 := NW0->( GetArea() )

	/*If oModel:GetOperation() == MODEL_OPERATION_DELETE

		NW0->( dbSetOrder(2) )
		NW0->( dbSeek(xFilial("NW0")+NUE->NUE_COD) )

		While !NW0->( EOF() ) .And. xFilial("NW0")+NW0->NW0_CTS == xFilial("NUE")+NUE->NUE_COD

			If NW0->NW0_SITUAC == "2" .Or. NW0->NW0_SITUAC == "3"
				lRet := .F.
				Exit
			EndIF

			NW0->( dbSkip() )

		End

	EndIF*/

//	RestArea(aAreaNW0)
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VE
Função para validar se existe o histórico do caso para o período do TS.

@author Felipe Bonvicini Conti
@since 07/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144VHisCa()
Local lRet    := .T.
Local cSQL    := ""
Local aSqlRet := {}
Local cData   := JSToFormat(DToS(FwFldGet('NUE_DATATS')), 'YYYYMM')

  /*	cSQL := "	SELECT COUNT(*) QTD"
	cSQL += "	  FROM "+RetSqlname('NUU')+" NUU (NOLOCK) "
	cSQL += "	 WHERE NUU.NUU_FILIAL = '" + xFilial("NUU") +"' "
	cSQL += "    AND NUU.D_E_L_E_T_ = ' ' "
	cSQL += "	   AND NUU.NUU_CCLIEN = '"+FwFldGet('NUE_CCLIEN')+"'"
	cSQL += "	   AND NUU.NUU_CLOJA  = '"+FwFldGet('NUE_CLOJA') +"'"
	cSQL += "	   AND NUU.NUU_CCASO  = '"+FwFldGet('NUE_CCASO') +"'"
	cSQL += "	   AND NUU.NUU_AMINI <= '"+cData+"'"
	aSqlRet := JurSQL(cSQL, {"QTD"})

	lRet := aSqlRet[1][1] > 0

	If !lRet
		JurMsgErro(STR0057) //"Não existe histórico do caso para esta data do Time Sheet!"
	EndIF
   */
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144TLt
Tudo que estiver no cliente/loja/Caso de origem sera alterado para os dados de destino informados
                                                                  
@author Andre Godoi
@since 29/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA144TLt()
Local aArea       := GetArea()
Local lRet        := .F.
Local cAdv	      := CriaVar( 'NUE_CPART1'  )
Local dDataIn	    := Date()
Local dDataFn	    := Date()
Local oLkUpSA1O   := __FWLookUp('JURSA1')
Local oLkUpSA1D   := __FWLookUp('JURSA1')
Local oGet1, oGet2, oGet3, oGet4, oGet5, oGet6, oGet7, oGet8, oGet9, oGet
Private oDlg
Private cCliOr    := CriaVar('A1_COD')
Private cLojaOr   := CriaVar('A1_LOJA')
Private cCasoOr     := CriaVar('NUE_CCASO')
Private cCliDes   := CriaVar('A1_COD')
Private cLojaDes  := CriaVar('A1_LOJA')
Private cCasoDes    := CriaVar('NUE_CCASO')

DEFINE MSDIALOG oDlg TITLE STR0085 FROM 243,221 TO 633,551 PIXEL //"Informar"

oLkUpSA1O:SetRetFunc( { |x,y| LRetSA1(x, y, @cCliOr, @cLojaOr  ) } )
oLkUpSA1D:SetRetFunc( { |x,y| LRetSA1(x, y, @cCliDes, @cLojaDes  ) } )

//-- "Periodo"
@ 005,005 Say STR0035 Size 030,008 PIXEL OF oDlg	//"Periodo"
@ 015,005 Say STR0036 Size 030,008 PIXEL OF oDlg	//"Data Inicial"
@ 015,040 MsGet oGet1 Var dDataIn Valid IIf( Empty( dDataIn ), JurMsgErro(STR0058), .T.) Size 060,009 PIXEL OF oDlg HasButton
@ 030,005 Say STR0037 Size 030,008 PIXEL OF oDlg	//"Data Final"
@ 030,040 MsGet oGet2 Var dDataFn Valid IIf( Empty( dDataFn ), JurMsgErro(STR0058), .T.) Size 060,009 PIXEL OF oDlg HasButton
@ 045,005 Say STR0038 Size 030,008  PIXEL OF oDlg 
@ 045,040 MsGet oGet3 Var cAdv F3 'RD0ATV' Size 060,009 PIXEL OF oDlg HasButton
                                       


//-- "Origem"                              
@ 070,005 Say STR0039 Size 030,008 PIXEL OF oDlg	//"Origem"

@ 080,005 Say STR0040 Size 030,008 PIXEL OF oDlg	//"Cliente"
@ 080, 040 MsGet oGet4 Var cCliOr Size 060, 009 Pixel Of oDlg F3 'JURSA1';
			Valid Vazio() .Or. ExistCpo( 'SA1', cCliOr ) HasButton
oGet4:bF3 := {|a,b,c| Iif(oLkUpSA1O:Activate(cCliOr+cLojaOr),;
(oLkUpSA1O:ExecuteReturn(oGet4),oGet4:lModified := .T.,oGet5:lModified := .T.,oGet5:Refresh()),Nil), oLkUpSA1O:DeActivate()}

@ 095,005 Say STR0041 Size 030,008 PIXEL OF oDlg	//"Loja"
@ 095,040 MsGet oGet5 Var cLojaOr Size 060,009 PIXEL OF oDlg;
          Valid Vazio() .Or. ExistCpo('SA1', cCliOr + cLojaOr) HasButton

@ 110,005 Say STR0042 Size 030,008 PIXEL OF oDlg	//"Caso"
@ 110,040 MsGet oGet6 Var cCasoOr F3 "NVEORI" Size 060,009 PIXEL OF oDlg Valid Vazio() .Or. _VldField("cCasoOr",cCasoOr) HasButton

//-- "Destino"
@ 135,005 Say STR0043 Size 030,008 PIXEL OF oDlg	//"Origem"

@ 145,005 Say STR0040 Size 030,008 PIXEL OF oDlg	//"Cliente"
@ 145,040 MsGet oGet7 Var cCliDes Size 060,009 PIXEL OF oDlg F3 'JURSA1';
Valid  Vazio() .Or. ExistCpo( 'SA1', cCliDes ) HasButton
oGet7:bF3 := {|a,b,c| Iif(oLkUpSA1D:Activate(cCliDes+cLojaDes),;
      (oLkUpSA1D:ExecuteReturn(oGet7),oGet7:lModified := .T.,oGet8:lModified := .T.,oGet8:Refresh());
      ,Nil), oLkUpSA1D:DeActivate()}

@ 160,005 Say STR0041 Size 030,008 PIXEL OF oDlg	//"Loja"
@ 160,040 MsGet oGet8 Var cLojaDes Size 060,009 PIXEL OF oDlg;
Valid Vazio() .Or. ExistCpo('SA1', cCliDes + cLojaDes)  HasButton

@ 175,005 Say STR0042 Size 030,008 PIXEL OF oDlg	//"Caso"
@ 175,040 MsGet oGet9 Var cCasoDes F3 "NVEDES" Size 060,009 PIXEL OF oDlg  Valid Vazio() .Or. _VldField("cCasoDes",cCasoDes) HasButton


@ 160,115 Button STR0062 Size 037,012 PIXEL OF oDlg;  //-- "OK"
Action {|| IIf(JA144Tnas(dDataIn,dDataFn,cAdv,cCliOr,cLojaOr,cCasoOr,cCliDes,cLojaDes,cCasoDes),oDlg:End(),Nil)}
@ 175,115 Button STR0063 Size 037,012 PIXEL OF oDlg Action oDlg:End() //"Sair"

ACTIVATE MSDIALOG oDlg CENTERED

RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144Tnas
Revisao da Pré-Fatura
@author Ernani Forastieri
@since 15/12/09
@version 1.0
	Data inicial do periodo
	Data final do periodo
	Codigo do advogado  
	Cliente origem
	Loja origem   
	Caso origem   
	Cliente destino
	Loja destino
	Caso destino
/*/
//-------------------------------------------------------------------
Static Function JA144Tnas(dDataIn,dDataFn,cAdv,cCliOr,cLojaOr,cCasoOr,cCliDes,cLojaDes,cCasoDes)
Local lOk   := .T.
     
	Do Case
		Case Empty(dDataIn) .Or. Empty(dDataFn)
				Aviso("JURA144",STR0059,{STR0062})	//--"Dados de datas são obrigatórias" // "OK"
				lOk   := .F.
		Case Empty(cCliOr) .Or. Empty(cLojaOr) .Or. Empty(cCasoOr)
				Aviso("JURA144",STR0060,{STR0062})//-- "Dados do Cliente Origem são Obrigatórios." // "OK"
				lOk   := .F.
	   	Case Posicione("NVE",1,xFilial("NVE")+cCliOr+cLojaOr+cCasoOr,"NVE_NUMCAS") <> cCasoOr
	   			Aviso("JURA144",STR0068,{STR0062})//-- "O conjunto Cliente + Loja + Caso (Origem) não foi encontrado. Verifique! " // "OK"
	   			lOk   := .F.
	   	Case Empty(cCliDes) .Or. Empty(cLojaDes) .Or. Empty(cCasoDes)
				Aviso("JURA144",STR0061,{STR0062})   //-- "Dados do Cliente Destino são Obrigatórios." // "OK"
				lOk   := .F.                                                  
	   	Case Posicione("NVE",1,xFilial("NVE")+cCliDes+cLojaDes+cCasoDes,"NVE_NUMCAS") <> cCasoDes
	   			Aviso("JURA144",STR0069,{STR0062})//-- "O conjunto Cliente + Loja + Caso (Destino) não foi encontrado. Verifique! " // "OK"
	   			lOk   := .F.	   							
	   	Case Posicione('NUH', 1, xFilial('NUH')+cCliOr +cLojaOr , "NUH_UTEBIL") == "2" .And. ;
 			    Posicione('NUH', 1, xFilial('NUH')+cCliDes+cLojaDes, "NUH_UTEBIL") == "1"
				Aviso("JURA144",STR0067,{STR0062})   //-- "Não será possivel efetuar a transferência, pois o Cliente Destino utiliza E-Billing e o Origem não. Verifique!" // "OK"
				lOk   := .F.
	EndCase

	If lOk .And. MsgYesNo(STR0045) //"Confirma transferência conforme parâmetros anteriores?"
		lOk   := .F.
		CursorWait()
		MsgRun( STR0046,, { || lOk := JA144PrcTrf(dDataIn, dDataFn, Alltrim(cAdv), Alltrim(cCliOr), Alltrim(cLojaOr),;
				  Alltrim(cCasoOr), Alltrim(cCliDes), Alltrim(cLojaDes), Alltrim(cCasoDes)) } )  //"Aguarde! Processando as transferências..."
		CursorArrow()
		If lOk
			Aviso("JURA144",STR0047,{"Ok"}) //"Transferências realizadas"
		Else
			Aviso("JURA144",STR0049,{"Ok"}) // //"Não foi possível efetuar uma ou mais transferências"
		Endif
	Endif

Return lOk
//-------------------------------------------------------------------
/*/{Protheus.doc} LRetSA1
Revisao da Pré-Fatura
@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LRetSA1( oLookUp, oObj, cCli, CLoja )
Local oSXB     := oLookUp:GetCargo()
Local aReturns := oSXB:GetReturnFields()
Local cKey     := oLookUp:GetKey()
Local xValue   := ''
Local nI       := 0         

cCli := PadR(Eval(& ('{||' + aReturns[1] + '}')), Len(cCli))
cLoja := PadR(Eval(& ('{||' + aReturns[2] + '}')), Len(cLoja))

oObj:Refresh()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144Lote(cOption)
Verifica se a consulta padrão de caso deve ser filtrada por cliente
e loja
Uso Geral.
@param 	cOption 7
@Return cRet	 	Comando para filtro  
@sample @#JURNVE('NSZMASTER', 'NSZ_CCLIEN', 'NSZ_LCLIEN')
@author Clóvis Eduardo Teixeira
@since 19/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144Lote(cOption)
Local cRet := "@#@#"
Local oModel     
	                                                                                                                                   
oModel := FWModelActive()                                                                                                            

If cOption == '1'  

	If !(Empty(cCliOr) .And. Empty(cLojaOr))
		cRet := "@#NVE->NVE_CCLIEN == '"+cCliOr+"' .AND. NVE->NVE_SITUAC == '1' .AND. NVE->NVE_LCLIEN == '"+cLojaOr+"'@#"
	Else
		cRet := "@#NVE->NVE_SITUAC == '1'@#"
	EndIf

Else

	If !(Empty(cCliDes) .And. Empty(cLojaDes)) 
		cRet := "@#NVE->NVE_CCLIEN == '"+cCliDes+"' .AND. NVE->NVE_SITUAC == '1' .AND. NVE->NVE_LCLIEN == '"+cLojaDes+"'@#"
	Else
		cRet := "@#NVE->NVE_SITUAC == '1'@#"
	EndIf

Endif	

Return cRet



//-------------------------------------------------------------------
/*/{Protheus.doc} _VldField(cOption)
Valida campos da rotina JURA144TLt
@param 	cCampo,cConteudo
@Return lRet	 	

@author Jorge Heitor Toledo de Oliveira
@since 29/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function _VldField(cCampo,cConteudo)
            
Local lRet := .T.            
Local aArea := GetArea()
Local cNumeraCaso := GetMV('MV_JCASO1') //Parametro que define o modo de numeração dos casos no sistema : 1=Por cliente+loja / 2=Por caso
   
If cCampo == "cCasoOr"               
	If cNumeraCaso == "1" //Numera por Cliente + Loja
		If Empty(cCliOr) .Or. Empty(cLojaOr)
			MsgStop(STR0070)//"Cliente / Loja de Origem não preenchido(s) | Parametro MV_JCASO1 = 1 (Numera por cliente)"
			lRet := .F.
		Else
			DbSelectArea("NVE")
			DbSetOrder(2)   
			If !DbSeek(xFilial("NVE")+cCliOr+cLojaOr+cConteudo)
				MsgStop(STR0072)//"Cliente + Loja + Caso não encontrado!"
				lRet := .F.
			EndIf	
		EndIf	
	ElseIf cNumeraCaso == "2" //Numera por caso
		DbSelectArea("NVE")
		DbSetOrder(4)   
		DbSeek(xFilial("NVE")+cConteudo)
		If !Found()
			lRet := .F.
			MsgStop(STR0073)//"Caso não encontrado!"
		Else
			cCliOr 	:= NVE->NVE_CCLIEN
			cLojaOr 	:=	NVE->NVE_LCLIEN
		EndIf	
	EndIf
ElseIf cCampo == "cCasoDes"
	If cNumeraCaso == "1" //Numera por Cliente + Loja
		If Empty(cCliOr) .Or. Empty(cLojaOr)
			MsgStop(STR0071)//"Cliente / Loja de Destino não preenchido(s) | Parametro MV_JCASO1 = 1 (Numera por cliente)"
			lRet := .F.
		Else
			DbSelectArea("NVE")
			DbSetOrder(2)   
			If !DbSeek(xFilial("NVE")+cCliDes+cLojaDes+cConteudo)
				MsgStop(STR0072)//"Cliente + Loja + Caso não encontrado!"
				lRet := .F.
			EndIf	
		EndIf	
	ElseIf cNumeraCaso == "2" //Numera por caso
		DbSelectArea("NVE")
		DbSetOrder(4)   
		DbSeek(xFilial("NVE")+cConteudo)
		If !Found()
			lRet := .F.
			MsgStop(STR0073)//"Caso não encontrado!"
		Else
			cCliDes 		:= NVE->NVE_CCLIEN
			cLojaDes		:=	NVE->NVE_LCLIEN
		EndIf	
	EndIf
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144DivTS
Tela para informar o Cliente/Loja/Caso/UTs que receberao a divisao do valor da TS

@author Daniel Magalhaes
@since 27/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144DivTS()
Local oModel   := FWModelActive()
Local aArea    := GetArea()
Local aAreaNUE := NUE->( GetArea() )
Local cCaso    := GETMV('MV_JCASO1') 
Local bTitulo  := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo)), AllTrim(X3Titulo()) }
Local nMVJurTS2:= GetMV("MV_JURTS2 ",,1)
Local cNUERecno:= NUE->(Recno())
Local xValAtu1
Local xValAtu2
Local cCpoVal1
Local cCpoVal2
Local oGetGrup
Local oGetClie
Local oGetLoja
Local oGetCaso
Local oGetPart
Local oGetVal1
Local oGetVal2
Local oDlg

If Select("NUEDIV") = 0
	ChkFile("NUE",.F.,"NUEDIV")
EndIf

NUEDIV->(DbGoTo(cNUERecno))

If NUEDIV->NUE_SITUAC == '1' //Time-sheet Pendente

	Do Case
		Case nMVJurTS2 == 1
			cCpoVal1 := "NUE_UTR"
			xValAtu1 := Transform(NUEDIV->&(cCpoVal1),"@E 999.99999999")
			
			cCpoVal2 := "NUE_UTL"
			xValAtu2 := Transform(NUEDIV->&(cCpoVal2),"@E 999.99999999")
		Case nMVJurTS2 == 2
			cCpoVal1 := "NUE_TEMPOR"
			xValAtu1 := Transform(NUEDIV->&(cCpoVal1),"@E 999.99999999")
			
			cCpoVal2 := "NUE_TEMPOL"
			xValAtu2 := Transform(NUEDIV->&(cCpoVal2),"@E 999.99999999")
		Case nMVJurTS2 == 3
			cCpoVal1 := "NUE_HORAR"
			xValAtu1 := Transform(NUEDIV->&(cCpoVal1),"99:99")
			
			cCpoVal2 := "NUE_HORAL"
			xValAtu2 := Transform(NUEDIV->&(cCpoVal2),"99:99")
		Otherwise
			cCpoVal1 := "NUE_UTR"
			xValAtu1 := Transform(NUEDIV->&(cCpoVal1),"@E 999.99999999")
			
			cCpoVal2 := "NUE_UTL"
			xValAtu2 := Transform(NUEDIV->&(cCpoVal2),"@E 999.99999999")
	EndCase

	Private cGetGrup := Criavar( 'NUE_CGRPCL' ) 
	Private cGetClie := Criavar( 'NUE_CCLIEN' ) 
	Private cGetLoja := Criavar( 'NUE_CLOJA' ) 
	Private cGetCaso := Criavar( 'NUE_CCASO' )  
	Private cGetPart := Criavar( 'NUE_CPART1' )
	Private cGetVal1 := Criavar( cCpoVal1 )
	Private cGetVal2 := Criavar( cCpoVal2 )

	M->NUE_CGRPCL := cGetGrup
	M->NUE_CCLIEN := cGetClie
	M->NUE_CLOJA  := cGetLoja

	DEFINE MSDIALOG oDlg TITLE STR0076 FROM 000,000 TO 200,550 PIXEL // "Transferir o(s) Lançamentos marcados para:"


	oGetGrup := TJurPnlCampo():New(002,006,050,022,oDlg,Eval(bTitulo, "NUE_CGRPCL"),'NUE_CGRPCL', {|| },{|| cGetGrup := oGetGrup:Valor, M->NUE_CGRPCL := oGetGrup:Valor},Nil,Nil,Nil,'ACY'   ) //"Grupo"
	oGetGrup:oCampo:bValid := {|| JA144VLTRA('1', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetVal1, oGetVal2) }

	oGetClie := TJurPnlCampo():New(002,066,050,022,oDlg,Eval(bTitulo, "NUE_CCLIEN"),'NUE_CCLIEN', {|| },{|| cGetClie := oGetClie:Valor, M->NUE_CCLIEN := oGetClie:Valor},Nil,Nil,Nil,'SA1NUE') //"Cliente"

	oGetLoja := TJurPnlCampo():New(002,126,025,022,oDlg,Eval(bTitulo, "NUE_CLOJA"),'NUE_CLOJA',  {|| },{|| cGetLoja := oGetLoja:Valor, M->NUE_CLOJA  := oGetLoja:Valor},Nil,Nil,Nil,Nil     ) //"Loja"
	oGetLoja:oCampo:bValid := {|| JA144VLTRA('2', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetVal1, oGetVal2) }

	oGetCaso := TJurPnlCampo():New(002,161,050,022,oDlg,Eval(bTitulo, "NUE_CCASO"),'NUE_CCASO',  {|| },{|| cGetCaso := oGetCaso:Valor},Nil,Nil,Nil,'NVENUE') //"Caso"
	oGetCaso:oCampo:bValid := {|| JA144VLTRA('3', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetVal1, oGetVal2) }

	oGetPart := TJurPnlCampo():New(002,221,050,022,oDlg,Eval(bTitulo, "NUE_CPART1"),'NUE_CPART1',{|| },{|| cGetPart := oGetPart:Valor},Nil,Nil,Nil,'RD0ATV') //"Participante"
	oGetPart:oCampo:bValid := {|| JA144VLTRA('4', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetVal1, oGetVal2) }

	oGetVal1 := TJurPnlCampo():New(032,006,095,022,oDlg,STR0077 + Eval(bTitulo, cCpoVal1),cCpoVal1,{|| },{|| cGetVal1 := oGetVal1:Valor},Nil,Nil,Nil,Nil) //"Valor da nova TS Rev"
	oGetVal1:oCampo:bValid := {|| JA144VLTRA('5', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetVal1, oGetVal2) }
	
	oGetVal2 := TJurPnlCampo():New(032,131,095,022,oDlg,STR0077 + Eval(bTitulo, cCpoVal2),cCpoVal2,{|| },{|| cGetVal2 := oGetVal2:Valor},Nil,Nil,Nil,Nil) //"Valor da nova TS Lan"
	oGetVal2:oCampo:bValid := {|| JA144VLTRA('6', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetVal1, oGetVal2) }

	@ 062,006 Say STR0079 + Eval(bTitulo, cCpoVal1) + ":" Size 085,008 PIXEL OF oDlg //"Valor da TS Atual - "
	@ 062,085 Say xValAtu1 Size 040,008 PIXEL OF oDlg
	
	@ 062,131 Say STR0079 + Eval(bTitulo, cCpoVal2) + ":" Size 085,008 PIXEL OF oDlg //"Valor da TS Atual - "
	@ 062,210 Say xValAtu2 Size 040,008 PIXEL OF oDlg

	@ 080,085 Button STR0062 Size 050,012 PIXEL OF oDlg  Action ( IIf(JA144ETL(oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetVal1, oGetVal2, cNUERecno), oDlg:End(), Nil) ) //"Ok"
	@ 080,141 Button STR0075 Size 050,012 PIXEL OF oDlg  Action oDlg:End() //"Cancelar"

	ACTIVATE MSDIALOG oDlg CENTERED

Else

	JurMsgErro(STR0081) // "Esta operação só está disponível para Time Sheets em situação Pendente."

EndIf

NUEDIV->(DbCloseArea())

NUE->( RestArea(aAreaNUE) )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA144ETL
Executa a divisao da TS para o Cliente/Loja/Caso/UTs definido

@Param   cGetGrup   Código do grupo para a transferencia
@Param   cGetClie   Código do cliente para a transferencia
@Param   cGetLoja   Código da loja para a transferencia
@Param   cGetCaso   Código do Caso para a transferencia

@author Daniel Magalhaes
@since 28/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144ETL(oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetVal1, oGetVal2, cNUERecno)
Local nMVJurTS2 := GetMV("MV_JURTS2",Nil, 1 )
Local lMVJurTS3 := GetMV("MV_JURTS3",Nil, .F. )
Local lRet      := .T.
Local lDiv      := .T.
Local lGrpVen   := .F.
Local cCodGrp   := oGetGrup:Valor
Local cCodCli   := oGetClie:Valor
Local cCodLoj   := oGetLoja:Valor
Local cCodCas   := oGetCaso:Valor
Local cCodPar   := oGetPart:Valor
Local xNewVal1  := oGetVal1:Valor
Local xNewVal2  := oGetVal2:Valor
Local aAreaNUE  := NUE->(GetArea())
Local cCodTS    := NUEDIV->NUE_COD
Local cNumPreF  := NUEDIV->NUE_CPREFT
Local cNewCodTS := ""
Local aStrcNUE  := NUEDIV->(DbStruct())
Local aDataNUE  := {}
Local aNewData  := {}
Local aOldData  := {}
Local aCpoAlt   := {}
Local nIdx      := 1
Local nPosCp    := 0
Local cCampo    := ""
Local cNewVal1  := Str(xNewVal1)
Local cNewVal2  := Str(xNewVal2)
Local xValNUE1     //Valor do residuo a ser gravado na NUE original
Local xValNUE2     //Valor do residuo a ser gravado na NUE original

Local nPosValH  := 0
Local nPosQtdH  := 0
Local nPosCot1  := 0
Local nPosCot2  := 0
Local nPosValT  := 0
Local nPosVal1  := 0
Local nValH     := 0
Local nQtdH     := 0
Local nCot1     := 0
Local nCot2     := 0

//Campos que sofrerao alteracao na Time Sheet Original
AAdd(aCpoAlt,"NUE_FILIAL")
AAdd(aCpoAlt,"NUE_COD"   )
AAdd(aCpoAlt,"NUE_CGRPCL")
AAdd(aCpoAlt,"NUE_CCLIEN")
AAdd(aCpoAlt,"NUE_CLOJA" )
AAdd(aCpoAlt,"NUE_CCASO" )
AAdd(aCpoAlt,"NUE_CPART1")
AAdd(aCpoAlt,"NUE_CPART2")
AAdd(aCpoAlt,"NUE_DATAIN")
AAdd(aCpoAlt,"NUE_HORAIN")
AAdd(aCpoAlt,"NUE_TSDIV" )
AAdd(aCpoAlt,"NUE_CODPAI")
AAdd(aCpoAlt,"NUE_TEMPOR")
AAdd(aCpoAlt,"NUE_HORAR" )
AAdd(aCpoAlt,"NUE_UTR"   )
AAdd(aCpoAlt,"NUE_VALOR" )
AAdd(aCpoAlt,"NUE_VALOR1")
AAdd(aCpoAlt,"NUE_TEMPOL")
AAdd(aCpoAlt,"NUE_HORAR" )
AAdd(aCpoAlt,"NUE_UTL"   )

DbSelectArea("NUEDIV")
DbGoTo(cNUERecno)

lGrpVen := !Empty( Posicione('SA1',1,xFilial('SA1')+cCodCli+cCodLoj,'A1_GRPVEN') )

If ( lGrpVen .And. Empty(cCodGrp) ) .Or. Empty(cCodCli) .Or. Empty(cCodLoj) .Or. Empty(cCodCas) .Or. Empty(cCodPar) .Or. Empty(xNewVal1) .Or. Empty(xNewVal2)
	lRet := .F.
	JurMsgErro(STR0078) //"Preencher corretamente as informações"
EndIf

If lRet
	If !Empty(cNumPreF) .And. JA144VERPRE(cNumPreF)
		If lDiv := MsgYesNo(STR0029) // Existe pré-fatura para este Contrato. Deseja apagar a pré-fatura para efetuar a alteração?.
			JA202CANPF(cNumPreF)
		Else
			JurMsgErro(STR0030) // Não foi possível realizar as alterações, o lançamento possui pré-fatura!
		EndIf
	EndIf


	If lDiv
		//Engine de divisao
		
		//Le os dados do registro da NUE atual
		For nIdx := 1 To Len(aStrcNUE)
			cCampo := aStrcNUE[nIdx][1]
			aAdd(aDataNUE, NUEDIV->&(cCampo))
		Next nIdx
		
		//Gera novos arrays para trabalho
		aNewData := aClone(aDataNUE)
		aOldData := aClone(aDataNUE)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³HORA REVISADA                                           ³
		//³Calcula o valor do residuo da divisao em Hora Fracionada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nNewVal1 := VAL ( JURA144C1(nMVJurTS2 , 2, cNewVal1 ) )
		
		xValNUE1 := nNewVal1
		
		If lMVJurTS3
			xValNUE1 := Round( xValNUE1 , 0 )
		EndIf
			
		xValNUE1 := NUEDIV->NUE_TEMPOR - xValNUE1
		xValNUE1 := Str(xValNUE1)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³HORA LANCADA                                            ³
		//³Calcula o valor do residuo da divisao em Hora Fracionada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nNewVal2 := VAL ( JURA144C1(nMVJurTS2 , 2, cNewVal2 ) )
		
		xValNUE2 := nNewVal2
		
		If lMVJurTS3
			xValNUE2 := Round( xValNUE2 , 0 )
		EndIf
			
		xValNUE2 := NUEDIV->NUE_TEMPOL - xValNUE2
		xValNUE2 := Str(xValNUE2)

		
		//Altera os arrays para gravacao -> aNewData (TS Resultado da Divisao) e aDataNUE (TS Atual Alterada)
		For nIdx := 1 To Len(aStrcNUE)
			cCampo := aStrcNUE[nIdx][1]
			nPosCp := aScan(aCpoAlt, AllTrim( cCampo ) )

			If nPosCp > 0
				Do Case
					Case cCampo == "NUE_FILIAL"
						aNewData[nIdx] := xFilial("NUE")

					Case cCampo == "NUE_COD"
						aNewData[nIdx] := GetSXENum("NUE","NUE_COD")
						cNewCodTS := aNewData[nIdx]

					Case cCampo == "NUE_CGRPCL"
						aNewData[nIdx] := cCodGrp
						
					Case cCampo == "NUE_CCLIEN"
						aNewData[nIdx] := cCodCli
					
					Case cCampo == "NUE_CLOJA"
						aNewData[nIdx] := cCodLoj
						
					Case cCampo == "NUE_CCASO"
						aNewData[nIdx] := cCodCas
						
					Case cCampo == "NUE_CPART1"
						aNewData[nIdx] := cCodPar
						
					Case cCampo == "NUE_CPART2"
						aNewData[nIdx] := cCodPar
						
					Case cCampo == "NUE_DATAIN"
						aNewData[nIdx] := Date()
						
					Case cCampo == "NUE_HORAIN"
						aNewData[nIdx] := Time()
						
					Case cCampo == "NUE_CPREFT"
						aNewData[nIdx] := ''						
						
					Case cCampo == "NUE_TSDIV"
						aNewData[nIdx] := "1"
						aDataNUE[nIdx] := "1"
						
					Case cCampo == "NUE_CODPAI"
						aNewData[nIdx] := cCodTS

					Case cCampo == "NUE_UTR"
						aNewData[nIdx] := VAL ( JURA144C1(nMVJurTS2 , 1, cNewVal1 ) )
						aDataNUE[nIdx] := VAL ( JURA144C1(2         , 1, xValNUE1 ) )
						
					Case cCampo == "NUE_TEMPOR"
						aNewData[nIdx] := VAL ( JURA144C1(nMVJurTS2 , 2, cNewVal1 ) )
						aDataNUE[nIdx] := Val ( xValNUE1 )
						
					Case cCampo == "NUE_HORAR"
						aNewData[nIdx] := PADL( JURA144C1(nMVJurTS2 , 3, cNewVal1 ), TamSX3('NUE_HORAR')[1], '0' )
						aDataNUE[nIdx] := PADL( JURA144C1(2         , 3, xValNUE1 ), TamSX3('NUE_HORAR')[1], '0' )
						
					Case cCampo == "NUE_UTL"
						aNewData[nIdx] := VAL ( JURA144C1(nMVJurTS2 , 1, cNewVal2 ) )
						aDataNUE[nIdx] := VAL ( JURA144C1(2         , 1, xValNUE2 ) )
						
					Case cCampo == "NUE_TEMPOL"
						aNewData[nIdx] := VAL ( JURA144C1(nMVJurTS2 , 2, cNewVal2 ) )
						aDataNUE[nIdx] := Val ( xValNUE2 )
						
					Case cCampo == "NUE_HORAL"
						aNewData[nIdx] := PADL( JURA144C1(nMVJurTS2 , 3, cNewVal2 ), TamSX3('NUE_HORAL')[1], '0' )
						aDataNUE[nIdx] := PADL( JURA144C1(2         , 3, xValNUE2 ), TamSX3('NUE_HORAL')[1], '0' )
					
				EndCase
				
			EndIf
			
		Next nIdx
		
		//Faz os calculos dos novos valores da TS
		nPosValH := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_VALORH"})
		nPosQtdH := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_TEMPOR"})
		
		nPosCot1 := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_COTAC1"})
		nPosCot2 := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_COTAC2"})
		
		nPosValT := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_VALOR" })
		nPosVal1 := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_VALOR1"})

		//Calculo da Nova Time Sheet		
		nValH := IIf(nPosValH > 0, aNewData[nPosValH], 0)
		nQtdH := IIf(nPosQtdH > 0, aNewData[nPosQtdH], 0)
		
		nCot1 := IIf(nPosCot1 > 0, aNewData[nPosCot1], 0)
		nCot2 := IIf(nPosCot2 > 0, aNewData[nPosCot2], 0)
		
		If nPosValT > 0 .And. nPosVal1 > 0
			aNewData[nPosValT] := Round(nValH * nQtdH , 2)
			aNewData[nPosVal1] := Round(nValH * nQtdH * nCot1 * nCot2 , 2)
		EndIf
		
		//Calculo do Residuo
		nValH := IIf(nPosValH > 0, aDataNUE[nPosValH], 0)
		nQtdH := IIf(nPosQtdH > 0, aDataNUE[nPosQtdH], 0)
		
		nCot1 := IIf(nPosCot1 > 0, aDataNUE[nPosCot1], 0)
		nCot2 := IIf(nPosCot2 > 0, aDataNUE[nPosCot2], 0)
		
		If nPosValT > 0 .And. nPosVal1 > 0
			aDataNUE[nPosValT] := Round(nValH * nQtdH , 2)
			aDataNUE[nPosVal1] := Round(nValH * nQtdH * nCot1 * nCot2 , 2)
		EndIf
		
		//Inicia a transacao para alterar a TS Atual e gerar a TS Dividida
		Begin Transaction
		
		RecLock("NUEDIV",.F.)
		
		For nIdx := 1 To Len(aStrcNUE)
			cCampo := aStrcNUE[nIdx][1]
			nPosCp := aScan(aCpoAlt, AllTrim( cCampo ) )

			If nPosCp > 0
				NUEDIV->&(cCampo) := aDataNUE[nIdx]
			EndIf
		
		Next nIdx
		
		NUEDIV->(MsUnlock())
		
		RecLock("NUEDIV",.T.)
		
		For nIdx := 1 To Len(aStrcNUE)
			cCampo := aStrcNUE[nIdx][1]
			NUEDIV->&(cCampo) := aNewData[nIdx]
		Next nIdx
		
		NUEDIV->(MsUnlock())
		
		ConfirmSX8()
		
		End Transaction

		NUEDIV->(DbSetOrder(1))
		If NUEDIV->( DbSeek( xFilial("NUE") + cNewCodTS ) )
			ApMsgInfo(STR0082 + cNewCodTS + ".") //"Time Sheet dividida com sucesso! Número da Time Sheet gerada: "
		EndIf

	EndIf
EndIf

NUE->( RestArea(aAreaNUE) )

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA144VLTRA()
Rotina de validação e preenchimento dos campos Grupo,Cliente,Loja e Caso na tela de divisao de TS

@Param    cTipo   Tipo da Ação: 1 = Grupo / 2 = Cliente/Loja / 3 = Caso / 4 = Participante / 5 = Valor

@author Daniel Magalhaes
@since 28/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA144VLTRA(cTipo, oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetVal1, oGetVal2)
Local lRet      := .T.
Local cCaso     := GETMV('MV_JCASO1')
Local nMVJurTS2 := GetMV("MV_JURTS2 ",,1)
Local cCodGrp   := oGetGrup:Valor
Local cCodCli   := oGetClie:Valor
Local cCodLoj   := oGetLoja:Valor
Local cCodCas   := oGetCaso:Valor
Local cCodPar   := oGetPart:Valor
Local xNewVal1  := oGetVal1:Valor
Local xNewVal2  := oGetVal2:Valor
Local xNUETempoL

Do Case
	//Validacao do campo Grupo
	Case cTipo == '1'
		If !Empty(cCodGrp)
			If lRet := ExistCPO( 'ACY', cCodGrp )
				oGetClie:Limpar() // := Criavar( 'NX0_CCLIEN' )
				oGetLoja:Limpar() // := Criavar( 'NX0_CLOJA' )
				oGetCaso:Limpar() // := Criavar( 'NX2_CCASO' )
			EndIf
		EndIf

	//Validacao do campo Cliente e Loja
	Case cTipo == '2'
		If !Empty(cCodCli) .And. !Empty(cCodLoj)
			If lRet := ExistCPO( 'SA1', cCodCli + cCodLoj)
				oGetGrup:Valor := Posicione('SA1',1,xFilial('SA1')+cCodCli+cCodLoj,'A1_GRPVEN')
			EndIf
		EndIf

	//Validacao do campo Caso
	Case cTipo == '3'
		If !Empty(cCodCas)
			If cCaso == '1' .And. !Empty(cCodCli) .And. !Empty(cCodLoj)
				lRet := ExistCPO( 'NVE', cCodCli + cCodLoj + cCodCas)
			ElseIf cCaso == '2'
				lRet := ExistCPO( 'NVE', cCodCas,3)
				If lRet
					oGetGrup:Valor := Posicione('NVE',4,xFilial('NVE')+cCodCas,'NVE_CGRPCL')
					oGetClie:Valor := Posicione('NVE',4,xFilial('NVE')+cCodCas,'NVE_CCLIEN')
					oGetLoja:Valor := Posicione('NVE',4,xFilial('NVE')+cCodCas,'NVE_LCLIEN')
				EndIf
			Else
				lRet := .F.
				oGetCaso:Limpar()
				JurMsgErro(STR0078) // "Preencher corretamente as informações"
			EndIf
		EndIf

	//Validacao do campo Participante		
	Case cTipo == '4'
		If !Empty(cCodPar)
			If lRet := ExistCPO( 'RD0', cCodPar)
				oGetPart:Valor := Posicione('RD0',1,xFilial('RD0')+cCodPar,'RD0_CODIGO')
			EndIf
		EndIf

	//Validacao do campo 'Novo Valor'	
	Case cTipo == '5'
		If nMVJurTS2 == 2
			lRet := (xNewVal1 <= NUE->NUE_TEMPOR)
		ElseIf nMVJurTS2 == 3
			lRet := (xNewVal1 <= NUE->NUE_HORAR)
		Else
			lRet := (xNewVal1 <= NUE->NUE_UTR)
		EndIf
		
		If lRet
			//Calcula o valor Lancado da nova TS em Hora Fracionada
			xNUETempoL := VAL ( JURA144C1(nMVJurTS2 , 2, Str(xNewVal1) ) )
			xNUETempoL := (NUEDIV->NUE_TEMPOL * xNUETempoL) / NUEDIV->NUE_TEMPOR

			xNUETempoL := JURA144C1(2, nMVJurTS2, Str(xNUETempoL) )

			If nMVJurTS2 == 3
				oGetVal2:Valor := xNUETempoL
			Else
				oGetVal2:Valor := Val(xNUETempoL)
			EndIf
		Else
			oGetVal1:Limpar()
			JurMsgErro(STR0080) // "Informe um valor menor que o da TS Atual"
		EndIf
		
	//Validacao do campo 'Novo Valor'	
	Case cTipo == '6'
		If nMVJurTS2 == 2
			lRet := (xNewVal2 <= NUE->NUE_TEMPOL)
		ElseIf nMVJurTS2 == 3
			lRet := (xNewVal2 <= NUE->NUE_HORAL)
		Else
			lRet := (xNewVal2 <= NUE->NUE_UTL)
		EndIf
		
		If !lRet
			oGetVal2:Limpar()
			JurMsgErro(STR0080) // "Informe um valor menor que o da TS Atual"
		EndIf
	
EndCase

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA144VTAEB()
Filtro de tarefa de e-billing

@Param    cDoc   	Número do documento
@Param    cFaseTaf  Código da fase relacionada a tarefa

@author Juliana Iwayama Velho
@since 25/05/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VTAEB(cDoc,cFaseTaf,cCliente,cLoja)
Local lRet  := .T.
Local cFase := FwFldGet('NUE_CFASE')

lRet := cDoc == JAEMPEBILL(cCliente,cLoja)

If lRet                                                        
	NRY->( dbSetOrder( 1 ) )
	NRY->( dbSeek( xFilial('NRY') + cDoc ) )
	
	While !NRY->( EOF() ) .AND. NRY->NRY_CDOC == cDoc
		If AllTrim(NRY->NRY_CFASE) == AllTrim(cFase) .And. AllTrim(NRY->NRY_COD) == cFaseTaf
			lRet := .T.
			Exit
		Else
			lRet := .F.
		EndIf
		NRY->( dbSkip() )
	End
EndIf
                                                                                                                                     
Return lRet    

//------------------------------------------------------------------- 
/*/{Protheus.doc} JA144VALOR
Função executada via gatilho para preencher o Valor do TS

@author Sandro Ferreira
@since 25/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VALOR(cCampo)

Local oModel   := FWModelActive()
Local aArea    := GetArea()
Local aAreaNUE := NUE->(GetArea())
Local nMultiplo := SuperGetMV( 'MV_JURTS1',, 10  ) //Define a quantidade de minutos referentes a 1 UT

If cCampo == 'NUE_UTL'
	nValor:=((M->NUE_UTL * nMultiplo)/60)*M->NUE_VALORH    
Else 
	nValor:=HoraToInt(M->NUE_HORAL)*M->NUE_VALORH 
Endif

RestArea( aAreaNUE )
RestArea( aArea )
	
Return nValor

                     