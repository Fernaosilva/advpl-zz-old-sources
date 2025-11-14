#INCLUDE "GFEA050.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA050 
Cadastro de Romaneios
Generico.

@sample
GFEA050()

@author Equipe Frete Embarcador
@since 29/10/09
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEA050()
	Local oBrowse
	Private cParamF12 := 2 // Inicializado para não mostrar filtro antes de abrir a tela de doc. de carga
	Private lCopy     := .F.

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GWN")			// Alias da tabela utilizada
	oBrowse:SetMenuDef("GFEA050")	// Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription(STR0001)	// Descrição do browse //"Romaneios de Carga"
	oBrowse:AddLegend("GWN_SIT=='1'", "WHITE" , STR0036) //"Digitado"
	oBrowse:AddLegend("GWN_SIT=='2'", "BLUE", "Emitido") //"Emitido"
	oBrowse:AddLegend("GWN_SIT=='3'", "GREEN" , STR0038) //"Liberado"
	oBrowse:AddLegend("GWN_SIT=='4'", "RED"   , STR0039) //"Encerrado"

	Pergunte("GFEA050F12",.F.)

	If !Empty(MV_PAR01)
		cParamF12 := MV_PAR01
		SetKey(VK_F12, {||ParamF12()})
	EndIf

	oBrowse:Activate()

Return Nil

//-------------------------------------------------------------------//
//-------------------------Funcao MenuDEF----------------------------//
//-------------------------------------------------------------------//

Static Function MenuDef()
	Local aRotina := {}
	
	//-------------------------------------------------------
	// Adiciona botões do browse
	//-------------------------------------------------------
	ADD OPTION aRotina TITLE		   STR0002 ACTION "AxPesqui"          OPERATION  1 ACCESS 0 //"Pesquisar"
	ADD OPTION aRotina TITLE 	   STR0003 ACTION "VIEWDEF.GFEC050"   OPERATION  2 ACCESS 0 //"Visualizar"
	ADD OPTION aRotina TITLE 	   STR0004 ACTION "VIEWDEF.GFEA050"   OPERATION  3 ACCESS 0 //"Incluir"
	ADD OPTION aRotina TITLE 	   STR0005 ACTION "GFEA050ALT()" 	   OPERATION  4 ACCESS 0 //"Alterar"
	ADD OPTION aRotina TITLE 	   STR0006 ACTION "GFEA050EXC()" 	   OPERATION  5 ACCESS 0 //"Excluir"
	ADD OPTION aRotina TITLE 	   STR0014 ACTION "GFEDOCCAR()"       OPERATION 14 ACCESS 0 //"Doc. Carga"
	ADD OPTION aRotina TITLE 	   STR0010 ACTION "GFE050CALC()"      OPERATION 12 ACCESS 0 //"Calcular"
	ADD OPTION aRotina TITLE 	   STR0007 ACTION "GFEA050BLO()"      OPERATION  9 ACCESS 0 //"Bloq./Desbloq."
	ADD OPTION aRotina TITLE 	   STR0008 ACTION "GFEA050LIB()" 	   OPERATION 10 ACCESS 0 //"Liberar"
	ADD OPTION aRotina TITLE "Inf. Rastr." ACTION "GFEA050INF()" 	   OPERATION 10 ACCESS 0 //"Inf. Rastr."
	ADD OPTION aRotina TITLE 	   STR0009 ACTION "GFEA050REA()" 	   OPERATION 11 ACCESS 0 //"Reabrir"
	ADD OPTION aRotina TITLE 	   STR0011 ACTION "GFEA050ENT()"      OPERATION 13 ACCESS 0 //"Entrega"
	ADD OPTION aRotina TITLE 	 "Retorno" ACTION "GFEA050RET()"      OPERATION 14 ACCESS 0 //"Retorno"
	ADD OPTION aRotina TITLE 	   STR0045 ACTION "GFE050AJUS()"      OPERATION 15 ACCESS 0 //"Ajuste"
	//ADD OPTION aRotina TITLE 	   STR0012 ACTION "VIEWDEF.GFEA050"   OPERATION  9 ACCESS 0 //"Copiar"
	ADD OPTION aRotina TITLE 	   STR0012 ACTION "GFEA50COPY()"  		OPERATION 6  ACCESS 0  	//"Copiar"
	ADD OPTION aRotina TITLE 	   STR0013 ACTION "VIEWDEF.GFEA050"   OPERATION  8 ACCESS 0 //"Imprimir"
	
	If ExistBlock("XGFEA050")
	     aRotAdic := ExecBlock("XGFEA050 ",.f.,.f.)
	     If ValType(aRotAdic) == "A"
	           AEval(aRotAdic, {|x| AAdd(aRotina ,x)})
	     EndIf
	EndIf

Return aRotina

//-------------------------------------------------------------------//
//-------------------------Funcao ModelDEF---------------------------//
//-------------------------------------------------------------------//

Static Function ModelDef()
	Local oModel

	// cID     IdentIficador do modelo
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição
	oModel := MPFormModel():New("GFEA050", /*bPre*/, { |oX| GFEA050POS( oX ) } /*bPost*/, /*{|oX| GFEA50RLMT(FwFldGet('GWN_CDMTR'),"1").And.GFEA50RLMT(FwFldGet('GWN_CDMTR2'),"2")}/*bCommit*/, /*bCancel*/)
	// cId          IdentIficador do modelo
	// cOwner       IdentIficador superior do modelo
	// oModelStruct Objeto com  a estrutura de dados
	// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
	// bPost        Code-Block de validação do formulário de edição
	// bLoad        Code-Block de carga dos dados do formulário de edição
	oModel:AddFields("GFEA050_GWN", Nil, FWFormStruct(1,"GWN"),/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetPrimaryKey({"GWN_FILIAL", "GWN_NRROM"})

	oModel:SetActivate({|oMod| GFEA50ACT(oMod)})

	oModel:SetVldActivate({|oModel| GFEA50VLD(oModel)})

Return oModel

//-------------------------------------------
//Função para validar a manipulação do model
//-------------------------------------------

Function GFEA50VLD(oModel)

	Local nOp := oModel:GetOperation()

	If (nOp == MODEL_OPERATION_UPDATE .Or. nOp == MODEL_OPERATION_DELETE)

		If GWN->GWN_SIT == "3"
			Help( ,, 'HELP',, "O Romaneio está liberado, portanto, não poderá ser alterado nem excluído.", 1, 0,)
			Return .F.
		ElseIf GWN->GWN_SIT == "4"
			Help( ,, 'HELP',, "O Romaneio está encerrado, portando não poderá ser alterado nem excluído.", 1, 0,)
			Return .F.
		EndIf
	EndIf

Return .T.

//-------------------------------------------------------------------//
//-------------------------Funcao ViewDef----------------------------//
//-------------------------------------------------------------------//

Static Function ViewDef()

	Local oModel := FWLoadModel("GFEA050")
	Local oView  := Nil
	Local oStructGWN := FWFormStruct(2,"GWN")

	oStructGWN:AddGroup("GrpId" , "Identificação"        , "", 2) // "Identificação"
	oStructGWN:AddGroup("GrpClc", "Cálculo de Frete"     , "", 2) // "Cálculo de Frete"
	oStructGWN:AddGroup("GrpMot", "Motoristas e Veículos", "", 2) // "Motoristas e Veículos"
	oStructGWN:AddGroup("GrpVig", "Viagem"               , "", 2) // "Viagem"
	oStructGWN:AddGroup("GrpCtr", "Controle"             , "", 2) // "Controle"
	oStructGWN:AddGroup("GrpObs", "Observações"          , "", 2) // "Observações"
	oStructGWN:AddGroup("GrpRea", "Reabertura"           , "", 2) // "Reabertura"

	oStructGWN:SetProperty("GWN_NRROM", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGWN:SetProperty("GWN_CDTRP", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGWN:SetProperty("GWN_DSTRP", MVC_VIEW_GROUP_NUMBER, "GrpId")

	oStructGWN:SetProperty("GWN_CDTPOP", MVC_VIEW_GROUP_NUMBER, "GrpClc")
	oStructGWN:SetProperty("GWN_CDCLFR", MVC_VIEW_GROUP_NUMBER, "GrpClc")
	oStructGWN:SetProperty("GWN_DSCLFR", MVC_VIEW_GROUP_NUMBER, "GrpClc")
	oStructGWN:SetProperty("GWN_CDTPVC", MVC_VIEW_GROUP_NUMBER, "GrpClc")

	oStructGWN:SetProperty("GWN_CDMTR" , MVC_VIEW_GROUP_NUMBER, "GrpMot")
	oStructGWN:SetProperty("GWN_NMMTR" , MVC_VIEW_GROUP_NUMBER, "GrpMot")
	oStructGWN:SetProperty("GWN_CDMTR2", MVC_VIEW_GROUP_NUMBER, "GrpMot")
	oStructGWN:SetProperty("GWN_NMMTR2", MVC_VIEW_GROUP_NUMBER, "GrpMot")
	oStructGWN:SetProperty("GWN_PLACAD", MVC_VIEW_GROUP_NUMBER, "GrpMot")
	oStructGWN:SetProperty("GWN_PLACAM", MVC_VIEW_GROUP_NUMBER, "GrpMot")
	oStructGWN:SetProperty("GWN_PLACAT", MVC_VIEW_GROUP_NUMBER, "GrpMot")

	oStructGWN:SetProperty("GWN_NRCIDD", MVC_VIEW_GROUP_NUMBER, "GrpVig")
	oStructGWN:SetProperty("GWN_NMCIDD", MVC_VIEW_GROUP_NUMBER, "GrpVig")
	oStructGWN:SetProperty("GWN_CEPD"  , MVC_VIEW_GROUP_NUMBER, "GrpVig")
	If AScan(oStructGWN:aFields,{|x| x[1] == "GWN_NRCIDO"}) != 0
		oStructGWN:SetProperty("GWN_CEPO", MVC_VIEW_GROUP_NUMBER, "GrpVig")
		oStructGWN:SetProperty("GWN_NRCIDO", MVC_VIEW_GROUP_NUMBER, "GrpVig")
		oStructGWN:SetProperty("GWN_NMCIDO", MVC_VIEW_GROUP_NUMBER, "GrpVig")
	EndIf
	oStructGWN:SetProperty("GWN_RASTR" , MVC_VIEW_GROUP_NUMBER, "GrpVig")
	oStructGWN:SetProperty("GWN_PRIOR" , MVC_VIEW_GROUP_NUMBER, "GrpVig")
	oStructGWN:SetProperty("GWN_DISTAN", MVC_VIEW_GROUP_NUMBER, "GrpVig")

	oStructGWN:SetProperty("GWN_DTIMPL", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	oStructGWN:SetProperty("GWN_HRIMPL", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	oStructGWN:SetProperty("GWN_SIT"   , MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	oStructGWN:SetProperty("GWN_DTSAI" , MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	oStructGWN:SetProperty("GWN_HRSAI" , MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	oStructGWN:SetProperty("GWN_CALC"  , MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	oStructGWN:SetProperty("GWN_MTCALC", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	oStructGWN:SetProperty("GWN_DTCALC", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	oStructGWN:SetProperty("GWN_HRCALC", MVC_VIEW_GROUP_NUMBER, "GrpCtr")

	If AScan(oStructGWN:aFields,{|x| x[1] == "GWN_VPVAL"}) != 0
		oStructGWN:SetProperty("GWN_VPVAL", MVC_VIEW_GROUP_NUMBER, "GrpVig")
		oStructGWN:SetProperty("GWN_VPNUM", MVC_VIEW_GROUP_NUMBER, "GrpVig")
		oStructGWN:SetProperty("GWN_VPCDOP", MVC_VIEW_GROUP_NUMBER, "GrpVig")
		oStructGWN:SetProperty("GWN_VPNMOP", MVC_VIEW_GROUP_NUMBER, "GrpVig")
		oStructGWN:SetProperty("GWN_VALEP", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	EndIf

	If AScan(oStructGWN:aFields,{|x| x[1] == "GWN_AGRUP"}) != 0
		oStructGWN:SetProperty("GWN_AGRUP", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	EndIf

	If AScan(oStructGWN:aFields,{|x| x[1] == "GWN_DSREAL"}) != 0
		oStructGWN:SetProperty("GWN_HODRET", MVC_VIEW_GROUP_NUMBER, "GrpVig")
		oStructGWN:SetProperty("GWN_HODSAI", MVC_VIEW_GROUP_NUMBER, "GrpVig")
		oStructGWN:SetProperty("GWN_DSREAL", MVC_VIEW_GROUP_NUMBER, "GrpVig")
		oStructGWN:SetProperty("GWN_DTRET", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
		oStructGWN:SetProperty("GWN_HRRET", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
		oStructGWN:SetProperty("GWN_FECHAM", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
		oStructGWN:SetProperty("GWN_DTFECH", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	EndIf

	oStructGWN:SetProperty("GWN_BLOQPF", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	oStructGWN:SetProperty("GWN_ORI"   , MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	oStructGWN:SetProperty("GWN_USUIMP", MVC_VIEW_GROUP_NUMBER, "GrpCtr")

	oStructGWN:SetProperty("GWN_OBS", MVC_VIEW_GROUP_NUMBER, "GrpObs")

	If AScan(oStructGWN:aFields,{|x| x[1] == "GWN_MOTREA"}) != 0
		oStructGWN:SetProperty("GWN_MOTREA", MVC_VIEW_GROUP_NUMBER, "GrpRea")
		oStructGWN:SetProperty("GWN_DTREAB", MVC_VIEW_GROUP_NUMBER, "GrpRea")
		oStructGWN:SetProperty("GWN_HRREAB", MVC_VIEW_GROUP_NUMBER, "GrpRea")
		oStructGWN:SetProperty("GWN_USUREA", MVC_VIEW_GROUP_NUMBER, "GrpRea")
	EndIf

	oView := FWFormView():New()
	// Objeto do model a se associar a view.
	oView:SetModel(oModel)
	// cFormModelID - Representa o ID criado no Model que essa FormField irá representar
	// oStruct - Objeto do model a se associar a view.
	// cLinkID - Representa o ID criado no Model ,Só é necessári o caso estamos mundando o ID no View.
	oView:AddField( "GFEA050_GWN" , oStructGWN, /*cLinkID*/ )	//
	// cID		  	Id do Box a ser utilizado
	// nPercHeight  Valor da Altura do box( caso o lFixPixel seja .T. é a qtd de pixel exato)
	// cIdOwner 	Id do Box Vertical pai. Podemos fazer diversas criações uma dentro da outra.
	// lFixPixel	Determina que o valor passado no nPercHeight é na verdade a qtd de pixel a ser usada.
	// cIDFolder	Id da folder onde queremos criar o o box se passado esse valor, é necessário informar o cIDSheet
	// cIDSheet     Id da Sheet(Folha de dados) onde queremos criar o o box.

	oView:CreateHorizontalBox( "MASTER" , 100 )
	oView:SetOwnerView( "GFEA050_GWN" , "MASTER" )

	oView:AddUserButton( 'Pesquisar Negociações', 'MAGIC_BMP', {|oModel| GFE50VERNG(oModel)} )
Return oView

/*
Integração Com OMS - Desabilita campos
X3_WHEN do campo GWN_CDTRP.
*/
Function GFEA050WCT()
Return Inclui .Or. GetMv("MV_GFEI12") $ "2N" .Or. GWN->GWN_ORI $ "14"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEDOCCAR
Rotina para permitir ao usuário relacionar os documentos de carga ao romaneio
Uso Geral.

@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEDOCCAR()
	Local aAreaGW1 := GW1->(GetArea())

	// Integração com OMS e registro de origem ERP
	If GFEERPOMS()
		Help( ,, 'HELP',, "A integração com o SIGAOMS está ativada, esta operação deverá ser realizada naquele módulo", 1, 0,)
		Return
	EndIf

	//Integração com o SIGATMS e registro de origem TMS
	If GFEINTTMS()
		Help( ,, 'HELP',, "Não é permitido alterar a relação de Documentos de um Romaneio gerado pela integração com o SIGATMS.", 1, 0,)
		Return
	EndIf

	If GWN->GWN_SIT == "3"
		Help( ,, 'HELP',, STR0025, 1, 0,) // "Romaneio já foi liberado
	ElseIf GWN->GWN_SIT == "4"
		Help( ,, 'HELP',, "Romaneio já foi encerrado." , 1, 0,)
	Else
		If GFEA050A(cParamF12) .AND. GWN->GWN_CALC != "2" // 1-Romaneio Calculado

			RecLock("GWN", .F.)
				GWN->GWN_CALC := "4" // Romaneio necessita recálculo
				GWN->GWN_MTCALC := "Foram adicionados os retirados Documentos de Carga relacionados ao Romaneio."
				GWN->GWN_DTCALC := CToD("  /  /    ")
				GWN->GWN_HRCALC := ""
			MsUnLock("GWN")

			// Verifica se há algum documento de carga vinculado ao romaneio
			dbSelectArea("GW1")
			GW1->( dbSetOrder(09) )
			If GW1->( dbSeek(xFilial("GW1")+GWN->GWN_NRROM) )
				If MsgYesNo(STR0046,STR0014)	// "Deseja recalcular este romaneio?" // "Doc. Carga"
					GFE050CALC() // Recalcula o romaneio
				EndIf
			EndIf
		EndIf
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEUSAOMS
Verifica se há integração com OMS e se o registro tem origem ERP
Se ambos forem verdadeiro, retorna .T.
Esta função desabilita funcionalidades que deverão ser tratadas no módulo de OMS:
Vínculo de Documento de Carga, Eliminar o Romaneio ou Alterar a Transportadora

@author Israel Alcantara Possoli
@since 13/09/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFEERPOMS()

Return GetMv("MV_GFEI12") $ "1S" .AND. GWN->GWN_ORI == "2"
//-------------------------------------------------------------------
/*GFEINTTMS
Verifica se há integração com TMS e se o registro tem origem SIGATMS
Se ambos forem verdadeiro, retorna .T.
Esta função desabilita funcionalidades que deverão ser tratadas no módulo de SIGATMS:
Vínculo de Documento de Carga, Eliminar o Romaneio ou Alterar a Transportadora

@author Felipe mendes
@since 13/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFEINTTMS()

Return SuperGetMv("MV_TMSGFE",.F.,.F.) .AND. GWN->GWN_ORI == "3"
//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA050ALT
Rotina para chamar a alteração
Uso Geral.

@author Israel Alcantara Possoli
@since 13/09/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA050ALT()
	// Integração com OMS e registro de origem ERP
	/*If GFEERPOMS()
		Help( ,, 'HELP',, "A integração com o SIGAOMS está ativada, esta operação deverá ser realizada naquele módulo", 1, 0,)
		Return .F.
	EndIf */

	FWExecView("",'GFEA050',4,,{||.T.})

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA050EXC
Rotina para chamar a exclusão
Uso Geral.

@author Israel Alcantara Possoli
@since 13/09/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA050EXC()
	// Integração com OMS e registro de origem ERP
	If GFEERPOMS()
		Help( ,, 'HELP',, "A integração com o SIGAOMS está ativada, esta operação deverá ser realizada naquele módulo", 1, 0,)
		Return .F.
	EndIf

	FWExecView("", 'GFEA050', MODEL_OPERATION_DELETE,, {|| .T.})

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA050REA
Rotina para realizar a reabertura do romaneio
Uso Geral.

@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA050REA(lAuto)

	Local oDlg
	Local oGet
	Local aAreaGWF := GWF->( GetArea() )
	Local aAreaGW1 := GW1->( GetArea() )
	Local aAreaGWH := GWH->( GetArea() )
	Local aAreaGWJ := GWJ->( GetArea() )
	Local lRet     := .T.
	Local aRetPE   := {}

	Default lAuto  := .F.

	Private cTexto1
	dbSelectArea("GWN")
	If GWN->GWN_SIT != "3"	// Liberado
		GFEMsgErro(STR0017)	// Situacao do romaneio é dIferente de liberado
		Return .F.
	EndIf
	
	If GWN->GWN_AGRUP == "1"
		Help( ,, 'HELP',, "Romaneio possui um agrupamento de cálculos, para realizar a reabertura é necessário a exclusão deste cálculo no programa de Frete Combinado.", 1, 0) 
		Return .F.
	Endif
	
	If GFEVerCmpo({"GWN_FECHAM"}) .And. GWN->GWN_FECHAM == "3"
		GFEMsgErro("Apuração do período de fechamento está efetuado, portanto não é possível reabrir o Romaneio")
		Return .F.
	EndIf

	// Validar se o romaneio possui cálculos vinculados a contrato com autônomo
	dbSelectArea("GWF")
	GWF->( dbSetOrder(4) )
	GWF->( dbSeek(xFilial("GWF") + GWN->GWN_NRROM) )
	While !GWF->( Eof() ) .And. GWF->GWF_FILIAL == xFilial("GWF") .And. GWF->GWF_NRROM == GWN->GWN_NRROM

		If !Empty(GWF->GWF_NRCONT)
			GFEMsgErro(STR0089) //"Romaneio possui cálculos vinculados a contrato e não pode ser reaberto."
			Return .F.
		EndIF

		dbSelectArea("GWJ")
		GWJ->( dbSetOrder(1) )
		If GWJ->( dbSeek(GWF->GWF_FILPRE + GWF->GWF_NRPREF) ).And. GWJ->GWJ_SIT <> "4"
			GFEMsgErro(STR0103 + ". " + STR0020 + ".")
			Return .F.
		EndIf

		GWF->( dbSkip() )

	EndDo

	dbSelectArea("GW1")
	GW1->( dbSetOrder(9) )
	GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
	While !GW1->( Eof() ) .And. GW1->GW1_FILIAL == xFilial("GW1") .And. GW1->GW1_NRROM == GWN->GWN_NRROM

		dbSelectArea("GWU")
		GWU->( dbSetOrder(1) )
		GWU->( dbSeek(GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC) )
		While !GWU->( Eof() ) .And.  xFilial("GWU") == GWU->GWU_FILIAL .And. GW1->GW1_CDTPDC == GWU->GWU_CDTPDC ;
		.And. GW1->GW1_EMISDC == GWU->GWU_EMISDC	.And. 	GW1->GW1_SERDC == GWU->GWU_SERDC .And. GW1->GW1_NRDC == GWU->GWU_NRDC
			If !Empty(GWU->GWU_DTENT)
				GFEMsgErro("Não é possível reabrir Romaneios vinculados a Documentos de Carga entregues.")
				Return .F.
			EndIf

			GWU->( dbSkip() )
		EndDo

		dbSelectArea("GW4")
		GW4->( dbSetOrder(2) )
		If GW4->( dbSeek(xFilial("GW4") + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + GW1->GW1_CDTPDC) )
			GFEMsgErro(STR0102) //"O Romaneio possui documentos de frete relacionados aos seus documentos de carga, portanto, não poderá ser reaberto."
			Return .F.
		EndIf

		GW1->( dbSkip() )

	EndDo

	//Ponto de entrada para validação adicional da reabertura do romaneio,
	//sendo que o retorno deve ser um array no seguinte formato:
	//aRetPE[1] (Lógico)    Verdadeiro ou falso (.T. ou .F.), resultado da validação do romaneio
	//aRetPE[2] (Caracter)  Mensagem de erro, caso o retorno do primeiro elemento do array seja falso
	If ExistBlock('GFEA0502')
		aRetPE := ExecBlock('GFEA0502',.F.,.F.)
		//Verifica se o retorno do ponto de entrada é válido
		If ValType(aRetPE) == 'A' .And. !Empty(aRetPE)
			If !aRetPE[1]
				GFEMsgErro(aRetPE[2])
				Return .F.
			EndIf
		EndIf
	EndIf

	RestArea(aAreaGW1)
	RestArea(aAreaGWH)
	RestArea(aAreaGWF)
	RestArea(aAreaGWJ)

	If !lAuto
		DEFINE MSDIALOG oDlg TITLE STR0015 From 4,0 To 16,60 OF oMainWnd				 //"Reabrir Romaneio"
			@ 4, 006  SAY STR0016 SIZE 70,7 PIXEL OF oDlg //"Motivo da Reabertura:"
			// Usando o New
		    oTMultiget1 := TMultiget():New(13,06,{|u|If(Pcount()>0,cTexto1:=u,cTexto1)},;
		                           oDlg,225,60,,,,,,.T.)

			oButtonOK   := tButton():New(75,5,'OK',oDlg,{|| If(GFEABTREA(),oDlg:End(),NIL)},25,10,,,,.T.)
			oButtonCanc := tButton():New(75,35,STR0112,oDlg,{||(oDlg:End())},25,10,,,,.T.) //"Cancelar"

		ACTIVATE MSDIALOG oDlg
	Else
	    cTexto1:= 'Reabertura automatica realizado pelo Modulo SIGATMS'
		Processa({|| lRet:= GFEABTREA()})
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEABTREA
Rotina para fazer as validacoes da reabertura e gravar as informacoes na tabela

@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEABTREA()
	Local nOpc
	Local lRet     := .T.
	Local aAreaGW1 := GW1->( GetArea() )
	
	If !Empty(cTexto1)
		RecLock('GWN', nOpc == 4 )
			GWN->GWN_SIT := "1"
			GWN->GWN_DTSAI := STOD("  /  /  ")
			GWN->GWN_HRSAI := ""
			If GFEVerCmpo({"GWN_FECHAM"})
				GWN->GWN_DTRET := STOD("  /  /  ")
				GWN->GWN_HRRET := ""
				GWN->GWN_HODSAI := 0
				GWN->GWN_HODRET := 0
			EndIf
			If GFEVerCmpo({"GWN_MOTREA"})
				GWN->GWN_MOTREA := cTexto1
				GWN->GWN_DTREAB := dDatabase
				GWN->GWN_HRREAB := Time()
				GWN->GWN_USUREA := cUserName
			EndIf
		GWN->( MsUnLock() )
	
	
		dbSelectArea("GW1")
		GW1->( dbSetOrder(9) )
		GW1->( dbSeek(GWN->GWN_FILIAL+GWN->GWN_NRROM) )
	
		dbSelectArea("GWU")
		GWU->( dbSetOrder(1) )
	
		While !GW1->( Eof() ) .And. GW1->GW1_FILIAL == GWN->GWN_FILIAL .And. GW1->GW1_NRROM == GWN->GWN_NRROM
	
			RecLock('GW1', .F.)
				GW1->GW1_DTSAI := STOD("  /  /  ")
				GW1->GW1_HRSAI := ""
				If SuperGetMV("MV_GFEI20",, '1') == '1'
					If GFEVerCmpo({"GW1_SITFT"})
						GW1->GW1_SITFT := "5"
					EndIf
				EndIf
			GW1->( MsUnLock() )
	
			//Limpa a data de previsão de entrega dos trechos
			GWU->(dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))
	
			While !GWU->( Eof() )	.And. GW1->GW1_FILIAL == GWU->GWU_FILIAL;
										.And. GW1->GW1_CDTPDC == GWU->GWU_CDTPDC;
										.And. GW1->GW1_EMISDC == GWU->GWU_EMISDC;
										.And. GW1->GW1_SERDC  == GWU->GWU_SERDC;
										.And. GW1->GW1_NRDC   == GWU->GWU_NRDC
	
				RecLock('GWU', .F.)
					GWU->GWU_DTPENT	:= STOD("  /  /  ")
					GWU->GWU_HRPENT	:= ""
				GWU->( MsUnLock() )
	
				GWU->(dbSkip())
			EndDo
			GW1->( dbSkip() )
		EndDo
	
	Else
		GFEMsgErro(STR0018)
		lRet := .F.
	EndIf
	
	RestArea( aAreaGW1 )

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA050BLO
Rotina para realizar o bloqueio do romaneio, referente pre-fatura.

@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA050BLO()
	Local lRet := .T.
	Local nOpc

	If GWN->GWN_SIT == "4"
    	Help( ,, 'HELP',, "Romaneio já está encerrado, portanto não poderá ser bloqueado.", 1, 0,)
    	Return
	EndIf

	dbSelectArea("GW1")
	GW1->( dbSetOrder(9) )
	GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )

	While !GW1->( Eof() ) .And. GW1->GW1_FILIAL == xFilial("GW1") .And. GW1->GW1_NRROM == GWN->GWN_NRROM
		dbSelectArea("GWH")
		GWH->( dbSetOrder(2) )
		GWH->( dbSeek(xFilial("GWH") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )

		While !GWH->( Eof() ) .And. GWH->GWH_FILIAL == xFilial("GWH") .And. GWH->GWH_CDTPDC == GW1->GW1_CDTPDC .And. GWH->GWH_EMISDC == GW1->GW1_EMISDC ;
		      .And. GWH->GWH_SERDC == GW1->GW1_SERDC .And. GWH->GWH_NRDC == GW1->GW1_NRDC
			dbSelectArea("GWF")
			GWF->( dbSetOrder(1) )
			If GWF->( dbSeek(xFilial("GWF") + GWH->GWH_NRCALC) )
				dbSelectArea("GWJ")
				GWJ->( dbSetOrder(1) )
				If GWJ->( dbSeek(xFilial("GWJ") + GWF->GWF_NRPREF) )
					If GWJ->GWJ_SIT <> "4"
					   /*PutHelp("PFRM050C",{STR0019},{STR0019},{STR0019}) //"Não é possível bloquear romaneio"
						PutHelp("SFRM050C",{STR0020},{STR0020},{STR0020}) //"Romaneio possui pré-fatura"
						HELP(" ",1,"FRM050C","FRM050C" )*/
						GFEMsgErro(STR0019+". "+STR0020+".")
						lRet := .F.
						Exit
					EndIf
				EndIf
			EndIf


			GWH->( dbSkip() )
		EndDo

		If !lRet
			Exit
		EndIf


		GW1->( dbSkip() )
	EndDo

	If lRet == .T.
		If GWN->GWN_BLOQPF == "2"
			If msgyesno(STR0040) //"Deseja bloquear romaneio?" //"Deseja bloquear romaneio para emissão de pre-fatura?"
				RecLock('GWN', nOpc == 4 )
				GWN->GWN_BLOQPF := "1"
				GWN->( MsUnLock() )
			EndIf
		else
			If msgyesno(STR0041) //"Deseja desbloquear romaneio?" //"Deseja desbloquear romaneio para emissão de pre-fatura?"
				RecLock('GWN', nOpc == 4 )
				GWN->GWN_BLOQPF := "2"
				GWN->( MsUnLock() )
			EndIf
		EndIf
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA050LIB
Rotina para liberar o romaneio

@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA050LIB (lAuto,cMsg,dData,cHora)//sempre passar o parametro cMsg por referencia
	Local oDlg
	Local oGet
	Local cNrRom := GWN->GWN_NRROM
	Local cRastr := GWN->GWN_RASTR
	Local lRet   := .T.
	Local nHod
	Local lWhenHod := .T.
	Default dData  := DDATABASE
	Default cHora  := SubStr(Time(), 1, 5)

	Default lAuto:= .F.
	Default cMsg:= ""


	If GfeVerCmpo({"GWN_HODSAI"})
		nHod := GWN->GWN_HODSAI
	Else
		nHod := 0
		lWhenHod := .F.
	EndIf

    If GWN->GWN_SIT == "3"

    	If Type("_lSemHelp") == "U"  // Definir varivel " Private _lSemHelp := .F.", varivel foi declarada nas funções GFEA050LIBL() e  GFEA081.CalculaRomaneios()
    		Help( ,, 'HELP',, STR0025, 1, 0,)//"Romaneio já foi liberado"
    	EndIf
    	cMsg := STR0025
    	lRet := .F.
    ElseIf GWN->GWN_SIT == "4"

    	If Type("_lSemHelp") == "U" // Definir varivel " Private _lSemHelp := .F."varivel foi declarada nas funções GFEA050LIBL() e  GFEA081.CalculaRomaneios()
    		Help( ,, 'HELP',, "Romaneio já está encerrado.", 1, 0,) //"Romaneio já está encerrado."
    	EndIf
    	cMsg := "Romaneio já está encerrado."
    	lRet := .F.
    EndIf


	If lRet
    	lRet := GFE50VALVP(GWN->GWN_CDTPOP,GWN->GWN_VPVAL, GWN->GWN_CDTRP)
	EndIf

	If lRet
		If !lAuto
			DEFINE MSDIALOG oDlg TITLE STR0008 From 4,0 To 16,40 OF oMainWnd //"Liberar"

				@  4, 006  SAY "Romaneio :" SIZE 70,7 PIXEL OF oDlg //"Romaneio:"
				@ 19, 006  SAY STR0023 SIZE 70,7 PIXEL OF oDlg //"Data de Saída:"
				@ 34, 006  SAY STR0024 SIZE 70,7 PIXEL OF oDlg //"Hora de Saída:"
				@ 49, 006  SAY "Hodômetro de Saída" SIZE 70,7 PIXEL OF oDlg //"Hora de Saída:"
				@ 64, 006  SAY "Cod Rastream :" SIZE 70,7 PIXEL OF oDlg //"Código de Rastreamento"

				@  3, 060  MSGET cNrRom When .F. SIZE 40,7 PIXEL OF oDlg hasbutton
				@ 18, 060  MSGET dData  When .T. PICTURE "99/99/9999" SIZE 45,7 PIXEL OF oDlg hasbutton
				@ 33, 060  MSGET cHora  When .T. picture "99:99" 	SIZE 15,7 PIXEL OF oDlg Valid GFEVLDHR(cHora)
				@ 48, 060  MSGET nHod  When lWhenHod PICTURE "999999" SIZE 15,7 PIXEL OF oDlg
				@ 63, 060  MSGET cRastR When .T. SIZE 45,7 PIXEL OF oDlg

				oButtonOK   := tButton():New(80,5,'OK',oDlg,{||If(GFEABTOK(dData, cHora, cRastr,nHod),oDlg:End(),lRet:=.F.)},25,10,,,,.T.)
				oButtonCanc := tButton():New(80,35,"Cancelar",oDlg,{||lRet:=.F.,oDlg:End()},25,10,,,,.T.) //"Cancelar"

			ACTIVATE MSDIALOG oDlg
		Else
//			dData:= dDataBase
//			cHora:= StrTran(Left(Time(),5),":","")
			Processa({|| lRet:= GFEABTOK(dData, cHora,,,@cMsg)})
		EndIf

	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA50LIBL
Rotina para liberar uma faixa de romaneios


@author Alexandre José Cuchi
@since 26/03/14
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA50LIBL()
	Local lNotBlind := !IsBlind()
	Private lPergunte := Pergunte("GFEA050A",.T.)
	Private cFilialDe
	Private cFilialAte
	Private cRomanDe
	Private cRomanAte
	Private dDtCriaDe
	Private dDtCriaAte
	Private dDtSai
	Private cHrSai
	Private _lSemHelp := .F.// Variável para não exibir os Help's da função GFEA50LIB()

	If lPergunte
		Processa({||GFEA50LIExec(lNotBlind),"Liberando romaneios por lote... Aguarde"})
	EndIf
Return
Function GFEA50LIExec() // Faz a liberação por lote
	Local cMsg := ""
	Local dDtSai
	Local nTotRomanP := 0
	Local nErroRoman := 0
	Local nCalcRoman := 0
	Local GFELog     := GFEViewProc():New()
	Local cFiltro	:= "@"
	Local cFilAtu 	:= cFilAnt

	cFilialDe  := MV_PAR01
	cFilialAte := MV_PAR02
	cRomanDe   := MV_PAR03
	cRomanAte  := MV_PAR04
	dDtCriaDe  := MV_PAR05
	dDtCriaAte := MV_PAR06
	dDtSai     := MV_PAR07
	cHrSai     := MV_PAR08

	dbSelectArea("GWN")
	GWN->( dbSetOrder(1) )
	GWN->(dbClearFilter())
	cFiltro += "GWN_FILIAL >='" + cFilialDe + "'"
	cFiltro += " AND GWN_FILIAL <='" + cFilialAte + "'"
	cFiltro += " AND GWN_NRROM >='" + cRomanDe + "'"
	cFiltro += " AND GWN_NRROM <='" + cRomanAte + "'"

	GWN->(dbSetFilter({||},cFiltro))
	GWN->(dbGoTop())

	ProcRegua(0)

	While !GWN->( Eof() )

		If (Empty(dDtCriaDe ) .Or. DToS(GWN->GWN_DTIMPL) >= DToS(dDtCriaDe ));
			.And. (Empty(dDtCriaAte) .Or. DToS(GWN->GWN_DTIMPL) <= DToS(dDtCriaAte))
			nTotRomanP++
			cFilAnt := GWN->GWN_FILIAL
			IncProc("Liberando Romaneio... Filial: " + cFilAnt + " Nr.: " + GWN->GWN_NRROM)
			If GFEA050LIB(.T., @cMsg,dDtSai,cHrSai)

//				RecLock("GWN",.F.)
//					GWN->GWN_DTSAI := dDtSai
//					GWN->GWN_HRSAI := cHrSai
//				GWN->( MsUnlock() )
				GFELog:Add(Replicate('-',50))
				GFELog:Add(Space(4) + "Filial: " + GWN->GWN_FILIAL + ", Romaneio " + GWN->GWN_NRROM + ": ")
				GFELog:Add(Space(7) + "Foi Liberado com sucesso")
				GFELog:Add("")
				nCalcRoman++
			Else
				GFELog:AddErro(Replicate('-',50))
				GFELog:AddErro(Space(4) +"Filial: " + GWN->GWN_FILIAL + ",Romaneio " + GWN->GWN_NRROM + ": ")
				GFELog:AddErro(Space(7)+"Motivo: " + cMsg)
				GFELog:AddErro("")
				nErroRoman++
			EndIf
		EndIf
		GWN->( dbSkip() )
	EndDo

	cFilAnt := cFilAtu
	GWN->(dbClearFilter())

	GFELog:Add(Replicate('-',50))
	GFELog:Add("")
	GFELog:Add("Total de romaneios processados :" + cValToChar(nTotRomanP))
	GFELog:Add("Total de romaneios Liberados : "  + cValToChar(nCalcRoman))
	GFELog:Add("Total de romaneios com erros : "  + cValToChar(nErroRoman))
	GFELog:Show("Liberação de Romaneio", "Romaneios Liberados", "Erros", "Um ou mais Romaneios não foram liberados, clique no botão 'Erros' para mais detalhes.")
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEABTOK
Rotina para validar a opcao de liberar o romaneio e gravar na tabela


@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEABTOK(dData, cHora, cRastr,nHodo,cMsg) // Sempre passar o parametro cMsg por referencia

	Local lRet := .T.
	Local lCalcAuto := .F.
	Local lSitFT := .F.
	Local aAreaGW1 := GW1->(GetArea())
	Default cMsg := ""
	dbSelectArea("GV5")
	dbSelectArea("GW1")
	//Verifica se o Romaneio será liberado para um cálculo automático
	If  GFEVerCmpo( {"GV5_CALC","GW1_CALCAT"}) .And. GW1->GW1_NRROM == GWN->GWN_NRROM  .And. (GW1->GW1_CALCAT == "1" .Or. Empty(GW1->GW1_CALCAT)) .And. Posicione("GV5",1,xFilial("GV5")+GW1->GW1_CDTPDC,"GV5_CALC") == "2"
		lCalcAuto := .T.
	EndIf
	If DTOS(dData) == DTOS(GWN->GWN_DTIMPL)
    	If cHora < StrTran(GWN->GWN_HRIMPL,":","")
          //lRet := .F.
       	cHora := StrTran(GWN->GWN_HRIMPL,":","")
       	cHora := SubStr(cHora, 1, 5)
   		EndIf
   ElseIf DTOS(dData) < DTOS(GWN->GWN_DTIMPL) //
       //lRet := .F.
   		dData := GWN->GWN_DTIMPL
   EndIf


	If lRet
		lSitFT := GfeVerCmpo({"GW1_SITFT"})

  		GW1->( dbSetOrder(9) )
		GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
  		While !GW1->( Eof() ) .And. xFilial("GW1") == GW1->GW1_FILIAL .And. GW1->GW1_NRROM == GWN->GWN_NRROM

   			RecLock('GW1', .F.)
			    GW1->GW1_DTSAI := dData
			    GW1->GW1_HRSAI := cHora
		    GW1->( MsUnLock() )

		    If lSitFT

				GV5->( dbSetorder(1) )
				If (GV5->( dbSeek(xFilial("GV5")+GW1->GW1_CDTPDC) ) .AND. GV5->GV5_SENTID == '1') .OR. SuperGetMV('MV_GFEI20',,'2') != '1'
			   		RecLock('GW1', .F.)
				    	GW1->GW1_SITFT := "6"
			    	GW1->( MsUnLock() )
			    Else
			   		RecLock('GW1', .F.)
				    	GW1->GW1_SITFT := "2"
			    	GW1->( MsUnLock() )
				EndIf
			EndIf
		   	GW1->( dbSkip() )
  		EndDo

		If GW1->( dbSeek(GWN->GWN_FILIAL + GWN->GWN_NRROM) )
		   RecLock('GWN', .F.)
			   GWN->GWN_DTSAI := dData
			   GWN->GWN_HRSAI := cHora
			   GWN->GWN_SIT   := "3"
			   GWN->GWN_RASTR := cRastR
			   If GfeVerCmpo({"GWN_HODSAI"}) .And. nHodo != Nil
			  	 GWN->GWN_HODSAI := nHodo
			   EndIf
		   GWN->( MsUnlock() )

			If FindFunction("GFEA050ALI")
				aAreaGW1:= GW1->(GetArea())
				GFEA050ALI(xFilial("GW1")+GWN->GWN_NRROM) // Verifica se o cálculo do documento pode ser liberado
				RestArea(aAreaGW1)
			EndIf

            // Início Ponto de Entrada
                If ExistBlock("GFEA0501")
                    aPontEnt := ExecBlock("GFEA0501",.f.,.f.,{GWN->GWN_FILIAL, GWN->GWN_NRROM})
                EndIf
            // Fim Ponto de Entrada

		Else
		  	If !lCalcAuto  .And. !IsInCallStack("GFEA50LIBL")
		   		Help( ,, 'HELP',,STR0042, 1, 0,) //"Romaneio não possui documento de carga relacionado"
		    EndIf
		    cMsg := STR0042
	   	    lRet := .F.
		EndIf

	Else
		If !lCalcAuto .And. !IsInCallStack("GFEA50LIBL")
			Help( ,, 'HELP',, STR0043, 1, 0,) //"Data ou Hora de liberação menores que data ou hora de implantação"
		EndIf
		cMsg:= STR0043
		lRet := .F.
    EndIf

    PrevEntreg(GWN->GWN_FILIAL, GWN->GWN_NRROM, dData, cHora)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA050POS
Rotina para fazer validações antes da gravacao do registro


@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA050POS(oModel)
	Local nOpc     := (oModel:GetOperation())
	Local cGWU_SEQ
	Local cChave   := ""
	Local aVinc    := {}
	Local lDif 		:= .F.
	Local cCdTrp	:= FwFldGet('GWN_CDTRP')
	If nOpc == MODEL_OPERATION_INSERT .Or. nOpc == MODEL_OPERATION_UPDATE

		If !GFEA50RLMT(FwFldGet('GWN_CDMTR'), FwFldGet('GWN_CDMTR2'), "1", .F.)
			Return .F.
		EndIf

		If !GFEA50RLMT(FwFldGet('GWN_CDMTR'), FwFldGet('GWN_CDMTR2'), "2", .F.)
			Return .F.
		EndIf

		If nOpc == MODEL_OPERATION_INSERT
			If !GFEA050UNQ()
				Return .F.
			EndIf
		EndIf

		//Vale pedágio
		If ! GFE50VALVP(FwFldGet("GWN_CDTPOP"),FwFldGet("GWN_VPVAL"), FwFldGet("GWN_CDTRP"))
			Return .F.
		EndIF

	EndIf

	If nopc == MODEL_OPERATION_UPDATE

		If GWN->GWN_CDTRP <> cCdTrp .And. SuperGetMv("MV_GFETRP",.F.,"1") == "2"
			dbSelectArea("GW1")
			GW1->(dbSetOrder(9))
			dbSelectArea("GWU")
			GWU->(dbSetOrder(1))
			If GW1->(dbSeek(GWN->GWN_FILIAL+GWN->GWN_NRROM))
				While !GW1->(Eof()) .And. GW1->GW1_FILIAL == GWN->GWN_FILIAL .And. GW1->GW1_NRROM == GWN->GWN_NRROM
					GWU->(dbSeek(GW1->(GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC+"01")))
					If GWU->GWU_CDTRP <> cCdTrp
						lDif := .T.
						Exit
					EndIf
					GW1->(dbSkip())
				EndDo
			EndIf
			If lDif
				GFEMsgErro("Conforme definido pelos Parâmetros do Módulo, não é permitido redefinir o Transportador das Cargas pelo Romaneio. O Transportador do Romaneio deve ser o mesmo Transportador do primeiro trecho dos Documentos de Carga")
				Return .F.
			EndIf
		EndIf

		If FwFldGet( 'GWN_SIT' ) == "3"
			PutHelp("PFRM050A",{STR0027},{STR0027},{STR0027}) //"Região Demais Cidades ou Inativa"###"Região Demais Cidades ou Inativa"###"Região Demais Cidades ou Inativa" //"Romaneio Liberado"###"Romaneio Liberado"###"Romaneio Liberado"
			PutHelp("SFRM050A",{STR0028},{STR0028},{STR0028}) //"Não é possivel incluir Cidade ou CEP"###"Não é possivel incluir Cidade ou CEP"###"Não é possivel incluir Cidade ou Faixa de CEP" //"Não é possível alterar"###"Não é possível alterar"###"Não é possível alterar"
			HELP(" ",1,"FRM050A","FRM050A" )
			Return .F.
		EndIf

		dbSelectArea("GWN")
		dbSetOrder(1)

		If  (GWN->GWN_CDCLFR <> FwFldGet( 'GWN_CDCLFR' ) .OR. GWN->GWN_CDTRP  <> FwFldGet( 'GWN_CDTRP'  );
			.OR. GWN->GWN_CDTPVC <> FwFldGet( 'GWN_CDTPVC' ) .OR. GWN->GWN_CDTPOP <> FwFldGet( 'GWN_CDTPOP' );
			.OR. GWN->GWN_NRCIDD <> FwFldGet( 'GWN_NRCIDD' ) .OR. GWN->GWN_CEPD   <> FwFldGet( 'GWN_CEPD'   );
	   		.OR. GWN->GWN_DISTAN <> FwFldGet( 'GWN_DISTAN' )) .And. FwFldGet( 'GWN_CALC' ) != "2" .And. GWN->GWN_SIT <> "3"

			MsgInfo(STR0029) //"Este romaneio precisa ser recalculado"

			RecLock('GWN', .F.)
				GWN->GWN_CALC := "4"
				GWN->GWN_MTCALC := "Foram alteradas informações do Romaneio utilizadas no Cálculo."
				GWN->GWN_DTCALC := CToD("  /  /    ")
				GWN->GWN_HRCALC := ""
			GWN->( MsUnlock() )

		EndIf

		If GWN->GWN_CDTPOP <> FwFldGet('GWN_CDTPOP')
			dbSelectArea("GW1")
			GW1->( dbSetOrder(9) )
			GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
			While !GW1->( Eof() ) .And. GW1->GW1_FILIAL == xFilial("GW1") .And. GW1->GW1_NRROM == GWN->GWN_NRROM
				dbSelectArea("GV4")
				GV4->( dbSetOrder(1) )
				If GV4->( dbSeek(xFilial("GV4") + FwFldGet('GWN_CDTPOP')) )
					If GV4->GV4_SENTID <> "0"
						dbSelectArea("GV5")
						GV5->( dbSetOrder(1) )
						If GV5->( dbSeek(xFilial("GV5") + GW1->GW1_CDTPDC) )
						   If GV5->GV5_SENTID <> GV4->GV4_SENTID
						   		Help( ,, 'HELP',, STR0051 + GW1->GW1_NRDC + STR0052, 1, 0,) //"Não é possível alterar tipo de operação. Tipo do Documento de Carga, Nr. :  "###" dIfere do sentido do tipo de operação."
						   		Return .F.
						   EndIf
						EndIf
					EndIf
				EndIf


				GW1->( dbSkip() )
			EndDo
		EndIf

		//Altera o transportador dos trechos do Doc carga vinculados ao romaneio

		GW1->( dbSetOrder(9) )
		GW1->( dbSeek(xFilial('GW1')+GWN->GWN_NRROM) )
    	While !GW1->( Eof() ) .AND. GW1->GW1_FILIAL+GW1->GW1_NRROM == xFilial('GW1')+GWN->GWN_NRROM

			dbSelectArea("GWU")
			GWU->( dbSetOrder(1) )
			If GWU->( dbSeek(xFilial('GWU') + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )

				RecLock('GWU', .F.)
					GWU->GWU_CDTRP := FwFldGet('GWN_CDTRP')
				GWU->( MsUnLock() )

			EndIf


			GW1->( dbSkip() )
		EndDo
	EndIf

	If nOpc == MODEL_OPERATION_DELETE // Eliminar

	    If GWN->GWN_SIT == "3"
	    	Help( ,, 'HELP',, STR0025, 1, 0,) // "Romaneio já foi liberado"
			Return .F.
	    EndIf

    	GFEA050DES(GWN->GWN_NRROM)

	EndIf

	If nOpc != MODEL_OPERATION_DELETE

		AAdd(aVinc, {FwFldGet("GWN_CDMTR") , "1"})
		AAdd(aVinc, {FwFldGet("GWN_CDMTR2"), "1"})
		AAdd(aVinc, {FwFldGet("GWN_PLACAD"), "2"})
		AAdd(aVinc, {FwFldGet("GWN_PLACAM"), "2"})
		AAdd(aVinc, {FwFldGet("GWN_PLACAT"), "2"})

		GFEA050VIN(aVinc, FwFldGet("GWN_CDTRP"))

		//Vale pedágio
		If GFEVerCmpo({"GWN_VPVAL"}) .And. oModel:IsFieldUpdated("GFEA050_GWN","GWN_VPVAL")
			If !Empty(oModel:GetValue("GFEA050_GWN","GWN_VPVAL")) .And. oModel:GetValue("GFEA050_GWN","GWN_VPVAL") >0
				oModel:LoadValue("GFEA050_GWN", "GWN_VALEP", "2") // Não conferido
			Else
				oModel:LoadValue("GFEA050_GWN", "GWN_VALEP", "1") // Não se aplica
			EndIf
		EndIf

		If GFEVerCmpo({"GWN_VPVAL"}) .And. Posicione("GV4",1,xFilial("GV4") + oModel:GetValue("GFEA050_GWN","GWN_CDTPOP"),"GV4_PEDAG") == "1"
			oModel:LoadValue("GFEA050_GWN", "GWN_VALEP", "1") // Não se aplica
		EndIf

	EndIf

Return .T.

/*{Protheus.doc} GFEA050VIN

Função para vincular os motoristas e veículos com o transportador informado.

@param	aVinc[n][1] código do Motorista ou Veículo
		aVinc[n][2] tipo (Motorista ou Veículo)
		cTransp Transportador para informar no Motorista ou Veículo

@author Octávio Augusto Felippe de Macedo
@since 05/03/2012
@version 1.0
*/

Function GFEA050VIN(aVinc, cTransp)
	Local nCount

	For nCount := 1 To Len(aVinc)

		If aVinc[nCount][2] == "1"

			dbSelectArea("GUU")
			GUU->( dbSetOrder(1) )
			If GUU->( dbSeek(xFilial("GUU") + aVinc[nCount][1]) ) .And. Empty(GUU->GUU_CDTRP)

				RecLock("GUU", .F.)
					GUU->GUU_CDTRP := cTransp
				GUU->( MsUnlock() )

			EndIf

		ElseIf aVinc[nCount][2] == "2" //não utilizado else, para ter ceteza que virá apenas 1 ou 2.

			dbSelectArea("GU8")
			GU8->( dbSetOrder(2) )
			If GU8->( dbSeek(xFilial("GU8") + aVinc[nCount][1]) ) // Removido para cadastrar o mesmo veículo para proprietarios diferentes.And. Empty(GU8->GU8_CDPROP)

				RecLock("GU8", .F.)

					GU8->GU8_CDPROP := cTransp

					dbSelectArea("GU3")
					GU3->( dbSetOrder(1) )
					If GU3->( dbSeek(xFilial("GU3") + cTransp) )

						GU8->GU8_TPPROP := IIf(GU3->GU3_EMFIL == "1", "2", "1")

					EndIf

				GU8->( MsUnlock() )

			EndIf

		EndIf

	Next nCount

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA050DES
Desvincula/Exclúi todos relacionamentos de tabelas relacionados ao romaneio
- Documentos de Carga
- Cálculo
- Rateio

@param	nNRROM	Número do Romaneio

@author Israel Alcantara Possoli
@since 13/09/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA050DES(nNRROM)

	Local aAreaGWN  := GWN->( GetArea() )
	Local aAreaGW1  := GW1->( GetArea() )
	Local aAreaGWH  := GWH->( GetArea() )
	Local aAreaGWF  := GWF->( GetArea() )
	Local aAreaGWM  := GWM->( GetArea() )
	Local aAreaGWA  := GWA->( GetArea() )
	Local aDocCarg  := {}
	Local nDC

	// Documentos de Carga vinculado ao romaneio
	dbSelectArea("GW1")
	GW1->( dbSetOrder(9) )
	GW1->( dbSeek(xFilial("GW1") + nNRROM) )
	While !GW1->( Eof() ) .And. GW1->GW1_FILIAL == xFilial("GW1") .AND. GW1->GW1_NRROM == nNRROM

		AAdd(aDocCarg, GW1->( RecNo() ))

		GW1->( dbSkip() )
	EndDo

	For nDC := 1 To Len(aDocCarg)

		GW1->( dbGoTo(aDocCarg[nDC]) )

		// Desvincula o Documento de Carga do romaneio
		RecLock("GW1", .F.)
			GW1->GW1_NRROM  := ""
			If GW1->GW1_SIT == "4"
				GW1->GW1_SIT    := "3"
			EndIf
		GW1->( MsUnLock() )

		// Busca os cálculos do Documento de Carga para a eliminação
		dbSelectArea("GWH")
		GWH->( dbSetOrder(02) )
		GWH->( dbSeek(xFilial("GWH") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
		While !GWH->( Eof() ) .And. GWH->GWH_FILIAL == xFilial("GWH") .And. GWH->GWH_EMISDC == GW1->GW1_EMISDC;
			  .And. GWH->GWH_SERDC == GW1->GW1_SERDC .And. GWH->GWH_NRDC == GW1->GW1_NRDC

	 		// Elimina o calculo e seus relacionamentos, na função já verifica se o cálculo existe na base,
	 		// fazendo com que se houver o mesmo cálculo para DC's diferentes não haja problema
			GFEDelCalc(GWH->GWH_NRCALC)

			GWH->( dbSkip() )
		EndDo

	Next nDC

	RestArea(aAreaGW1)
	RestArea(aAreaGWH)
	RestArea(aAreaGWF)
	RestArea(aAreaGWM)
	RestArea(aAreaGWA)
	RestArea(aAreaGWN)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA050ENT
Grava a data de entrega do primeiro trecho do documento de carga

@author Luiz Fernando Soares
@since 30/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA050ENT()
	Local lRet
	Local oDlg
	Local cDSTRAN
	Local cCadastro := STR0011 //"Entrega"
	Local dDataEnt  := Ctod(Space(8))
	Local cHrEnt    := "  :  "
	Local 	oSize
	Local  aPos
	
	aNewButton := {}
	
	oSize := FWDefSize():New(.T.,,,oDlg)
		oSize:AddObject( "ENCHOICE", 100, 100, .T., .T. ) // Adiciona enchoice
		oSize:SetWindowSize({500, 200, 730, 820})
		oSize:lLateral     := .F.  // Calculo vertical
		oSize:Process() //executa os calculos
	
	
	//--------------------------
	// Montagem da tela
	//--------------------------
	Define MsDialog oDlg Title cCadastro ;
					  From oSize:aWindSize[1],oSize:aWindSize[2];
					  To oSize:aWindSize[3],oSize:aWindSize[4];
					  Of oMainWnd Color CLR_WHITE /*,RGB(225,225,225)*/ Pixel
	
	oDlg:lEscClose := .F.


	oPanel1:= tPanel():New(oSize:GetDimension("ENCHOICE","LININI"),;
	                       oSize:GetDimension("ENCHOICE","COLINI"),;
	                       "",oDlg,,,,,,;
	                       oSize:GetDimension("ENCHOICE","XSIZE"),;
	                       oSize:GetDimension("ENCHOICE","YSIZE"))

	//----- Painel superior da tela principal, com as informacoes do romaneio -----//
	//oPnlA := tPanel():New(00,00,,oDlg,,,,,,10,80,.F.,.F.)
	//oPnlA:Align := CONTROL_ALIGN_TOP

	// ----- Criacao dos fields referente ao romaneio no painel superior da tela principal -----//
	cDSTRAN := posicione("GU3",1,xFilial("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT")

	@ 07,10  Say STR0030 Of oPanel1 COLOR CLR_BLACK Pixel //"Romaneio: "
   	@ 05,55  MSGET GWN->GWN_NRROM Picture "@!" Of oPanel1 Valid ValidDic() When .F.   Pixel

	@ 22,10 Say STR0031            Of oPanel1 COLOR CLR_BLACK Pixel //"Transportadora: "
	@ 20,55 MSGET GWN->GWN_CDTRP  Picture "@!" Of oPanel1 Valid ValidDic() When .F.   Pixel
	@ 20,145 MSGET cDSTRAN Picture "@!" SIZE 160,10 Of oPanel1 Valid ValidDic() When .F.   Pixel

	@ 37,10  Say STR0032 Of oPanel1 COLOR CLR_BLACK Pixel //"Data Liberação: "
   	@ 35,55  MSGET GWN->GWN_DTSAI Picture "  /  /  " Of oPanel1 Valid ValidDic() When .F.   Pixel

   	@ 37,145  Say "Hr Liberação: " Of oPanel1 COLOR CLR_BLACK Pixel //"Hr Liberação: "
   	@ 35,185  MSGET GWN->GWN_HRSAI PICTURE "99:99" When .F. SIZE 30,10 PIXEL OF oPanel1 hasbutton

   	@ 52,10  Say STR0033 Of oPanel1 COLOR CLR_BLACK Pixel //"Data Entrega: "
   	@ 50,55  MSGET dDataEnt When .T. SIZE 40,7 Valid (!Empty(dDataEnt)) PIXEL OF oPanel1 hasbutton

   	@ 67,10  Say STR0105 Of oPanel1 COLOR CLR_BLACK Pixel //"Data Entrega: "
   	@ 65,55  MSGET cHrEnt Picture "99:99" When .T. SIZE 30,7 Valid GFEVLDHR(cHrEnt) PIXEL OF oPanel1
	//---------Fim da criacao dos fields ----------//

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(ODlg,{||If(GFEA050OK(dDataEnt, cHrEnt),ODlg:End(),NIL)},;
		{||If(APMSGYESNO(STR0034),ODlg:End(),)},,aNewButton) CENTERED //"Deseja cancelar esse processo?"

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA050OK
Rotina para fazer validações antes da gravacao do registro da data de entrega (GWU)


@author Luiz Fernando Soares
@since 30/11/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA050OK(dDataEnt, cHrEnt)
	Local cListDC := ""
	Local nTrcPag := 0
	Local cTrecho
	Local lEntregue := .T.

	If GWN->GWN_SIT == "5"
		Help( ,, 'HELP',, "O Romaneio já está encerrado.", 1, 0,) //"O Romaneio já está encerrado."
		Return .F.
	ElseIf GWN->GWN_SIT == "3"

	    If dDataEnt > Date()
	    	Help(,, 'HELP',, "A data informada não pode ser maior que hoje.", 1, 0)
	    	Return .F.
	    ElseIf dDataEnt == Date() .And. SubStr(cHrEnt, 1, 2) > SubStr(Time(), 1, 2)
	    	Help(,, 'HELP',, "A hora informada não pode ser maior que a hora atual.", 1, 0)
			Return .F.
		ElseIf dDataEnt == Date() .And. SubStr(cHrEnt, 1, 2) == SubStr(Time(), 1, 2) .And. SubStr(cHrEnt, 4, 2) > SubStr(Time(), 4, 2)
			Help(,, 'HELP',, "A hora informada não pode ser maior que a hora atual.", 1, 0)
			Return .F.
		ElseIf dDataEnt < GWN->GWN_DTSAI
			Help(,, 'HELP',, "A data informada não pode ser menor que a Data de Liberação.", 1, 0)
			Return .F.
		ElseIf dDataEnt == GWN->GWN_DTSAI .And. SubStr(cHrEnt, 1, 2) < SubStr(GWN->GWN_HRSAI, 1, 2)
	    	Help(,, 'HELP',, "A hora informada não pode ser menor que a Hora de Liberação.", 1, 0)
			Return .F.
		ElseIf dDataEnt == GWN->GWN_DTSAI .And. SubStr(cHrEnt, 1, 2) == SubStr(GWN->GWN_HRSAI, 1, 2) .And. SubStr(cHrEnt, 4, 2) < SubStr(GWN->GWN_HRSAI, 4, 2)
			Help(,, 'HELP',, "A hora informada não pode ser menor que a Hora de Liberação.", 1, 0)
			Return .F.
	    EndIf

		If dDataEnt < GWN->GWN_DTSAI .And. StrTran(cHrEnt,":","") < StrTran(GWN->GWN_HRSAI,":","")
			Help( ,, 'HELP',, STR0035, 1, 0,)
			Return .F.
		EndIf

		dbSelectArea("GW1")
	   	GW1->( dbSetOrder(9) )
	   	GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
	   	While !GW1->( Eof() ) .And. GW1->GW1_FILIAL == xFilial("GW1") .And. GW1->GW1_NRROM == GWN->GWN_NRROM

	    	If GW1->GW1_SIT == "5"
	    		cListDC += AllTrim(GW1->GW1_NRDC) + " -> [delivered]" + CRLF

				GW1->( dbSkip() )
				Loop
			ElseIf !(Posicione("GV5",1,xFilial("GV5") + GW1->GW1_CDTPDC,"GV5_SENTID") $ "2;3;0")
				cListDC += AllTrim(GW1->GW1_NRDC) + " -> [notExt_Outflow]" + CRLF

				GW1->( dbSkip() )
				Loop
	    	EndIf

	    	dbSelectArea("GWU")
			GWU->( dbSetOrder(1) )
			GWU->(dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
			While !GWU->( Eof() ) .And. GWU->GWU_FILIAL == xFilial("GWU") .And. GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And. GWU->GWU_EMISDC == GW1->GW1_EMISDC .And. ;
				  GWU->GWU_SERDC == GW1->GW1_SERDC .And. GWU->GWU_NRDC == GW1->GW1_NRDC

				If GWU->GWU_PAGAR == "1" .Or. SuperGetMV("MV_RENTNP",.F.,"1") == "2"
					nTrcPag++
					cTrecho := GWU->GWU_SEQ
				EndIf


				GWU->( dbSkip() )
			EndDo

			If nTrcPag != 1
				cListDC += AllTrim(GW1->GW1_NRDC) + If(nTrcPag == 0, " -> [emptystretch]", " -> [morethanonestretch]") + CRLF

				GW1->( dbSkip() )
				nTrcPag := 0
				lEntregue := .F.
				Loop
			EndIf

			dbSelectArea("GWU")
			dbSetOrder(1)
			If dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + cTrecho)

				If Empty(GWU->GWU_DTENT) .And. Empty(GWU->GWU_HRENT)
					RecLock("GWU", .F.)
						GWU->GWU_DTENT := dDataEnt
						GWU->GWU_HRENT := cHrEnt
					MsUnlock("GWU")
				EndIf

			EndIf
			
			If GW1->GW1_SIT != "6"
				RecLock ("GW1", .F.)
		  			GW1->GW1_SIT := "5"
		   		MsUnlock("GW1")
		   	EndIf
		   	
		   	If GW1->GW1_SIT == "5"
		   		cListDC += AllTrim(GW1->GW1_NRDC) + " -> [delivered]" + CRLF
		   	ElseIf GW1->GW1_SIT == "6"
		   		cListDC += AllTrim(GW1->GW1_NRDC) + " -> [returned]" + CRLF
		   	EndIf

			dbSelectArea("GW1")
			GW1->( dbSkip() )
			nTrcPag := 0
		EndDo

		If lEntregue
			RecLock ("GWN", .F.)
		 		GWN->GWN_SIT := "4"
			MsUnlock("GWN")
		EndIf

		cListDC := StrTran(cListDC, "[delivered]"         , STR0107)
		cListDC := StrTran(cListDC, "[emptystretch]"      , STR0108)
		cListDC := StrTran(cListDC, "[morethanonestretch]", STR0109)
		cListDC := StrTran(cListDC, "[notExt_Outflow]"    , STR0110)
		cListDC := StrTran(cListDC, "[returned]"    	  , "Retornado.")

		MsgInfo(STR0111 + GWN->GWN_NRROM + ": " + CRLF + cListDC, "")
	Else
		Help( ,, 'HELP',, STR0017, 1, 0,) //"Romaneio não está liberado"
		Return .F.
	EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE050CALC
Calcula o frete de um romaneio

@param
	lDatabase	Verifica se usa a data base na data da criação do cálculo (GWN_DTCALC)

@author Luiz Fernando Soares
@since 30/11/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFE050CALC(lDatabase)
	Local aRetCalc  := {}
	Local nQtdeUnit := 0
	Local aAreaGWN
	Local lCalcAuto := .F.
	Local aAreaGW1
	Local lLog := IIF(SuperGetMv("MV_LOGCALC",,'1') == '2',.F., .T.)//Indica se será gerado ou não o log de cálculo, de acordo com os parametros do módulo
	Local aRetLib := {}
	Default lDatabase := .T.
	
	dbSelectArea("GV5")
	dbSelectArea("GW1")
	//Verifica se está sendo calculado para um docmento automático para suprimir mensagens
	If  GFEVerCmpo( {"GV5_CALC","GW1_CALCAT"}) .And. GWN->GWN_NRROM == GW1->GW1_NRROM .And. (GW1->GW1_CALCAT == "1" .Or. Empty(GW1->GW1_CALCAT)) .And. Posicione("GV5",1,xFilial("GV5")+GW1->GW1_CDTPDC,"GV5_CALC") == "2"
		lCalcAuto := .T.
	EndIf
	aAgrFrt  := {}
	aDocCarg := {}
	aTrchDoc := {}
	aItDoc   := {}

	aAreaGWN := GWN->( GetArea() )

	dbSelectArea("GWN")
	GWN->( dbSetOrder(1) )
	If GWN->( dbSeek(xFilial("GWN") + GWN->GWN_NRROM) )

		dbSelectArea("GW1")
		GW1->( dbSetOrder(9) )
		GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
		While !GW1->( Eof() ) .And. xFilial("GW1") == GW1->GW1_FILIAL .And. GW1->GW1_NRROM == GWN->GWN_NRROM

			If GW1->GW1_SIT $ "45"
				dbSelectArea("GW4")
				GW4->( dbSetOrder(2) )
				If GW4->(dbSeek(xFilial("GW4")+ GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))
					If lCalcAuto == .F.
						Help( ,, 'HELP',, "Romaneio possui documento de carga vinculado a documento de frete.", 1, 0) //"Romaneio possui documento de carga vinculado a documento de frete"
					EndIf
					Return .F.
				EndIf
				dbSelectArea("GWH")
				GWH->( dbSetOrder(2) )
				GWH->( dbSeek(xFilial("GWH") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
				While !GWH->( Eof() ) .And. xFilial("GWH") == GWH->GWH_FILIAL .And. GWH->GWH_CDTPDC == GW1->GW1_CDTPDC .And. ;
					  GWH->GWH_EMISDC == GW1->GW1_EMISDC .And. GWH->GWH_SERDC == GW1->GW1_SERDC .And. GWH->GWH_NRDC==GW1->GW1_NRDC

					dbSelectArea("GWF")
					GWF->( dbSetOrder(1) )
					If GWF->( dbSeek(xFilial("GWF") + GWH->GWH_NRCALC) )
						If GWF->GWF_ORIGEM $ "2;4" .And. GWF->GWF_TPCALC $ "16"
							If lCalcAuto == .F.
								If GWF->GWF_ORIGEM == "2"
									Help( ,, 'HELP',, STR0090, 1, 0) //"Romaneio já possui Frete Combinado"
								ElseIf GWF->GWF_ORIGEM == "4"
									If FindFunction("GFEA050ALI")
										aAreaGW1:= GW1->(GetArea())
										aRetLib := GFEA050ALI(xFilial("GW1")+GWN->GWN_NRROM) // Verifica se o cálculo do documento pode ser liberado
										// Verifica o retorno da função
										If aRetLib[1]
											// Caso seja .T. apenas avisa que o romaneio possui simulação e será repassado a calculado com sucesso
											Help( ,, 'HELP',, "Romaneio possui apenas Fretes Simulados e será somente relacionado ao(s) cálculo(s). A situação do cálculo passará a ser 'Calculado com sucesso'", 1, 0)
										Else
											// Senão é exibida a mensagem de erro retornada pela função
											Help( ,, 'HELP',, aRetLib[2], 1, 0)
										EndIf
										RestArea(aAreaGW1)
									EndIf
								EndIf
							EndIf
							Return .F.
						EndIf
					EndIf
					If !Empty(GWF->GWF_NRPREF)
						If lCalcAuto == .F.
							Help( ,, 'HELP',, "Não é possível recalcular Romaneios de Carga vinculados a Pré-Faturas.", 1, 0)
						EndIf
						Return .F.
					EndIf

					GWH->( dbSkip() )
				EndDo

			EndIf

			GW1->( dbSkip() )
		EndDo

	EndIf

    // Início Ponto de Entrada Britania
 	If ExistBlock("XGFECALI")
 	     aRotAdic := ExecBlock("XGFECALI",.f.,.f.,{GWN->GWN_NRROM})
 	EndIf
    // Fim Ponto de Entrada Britania


	RestArea(aAreaGWN)

	dbSelectArea("GWN")
	GWN->( dbSetOrder(1) )
	If GWN->( dbSeek(xFilial("GWN") + GWN->GWN_NRROM) )

		aAdd(aAgrFrt, {;
			GWN->GWN_NRROM ,; //Numero do Agrupador
			GWN->GWN_CDTRP ,; //Transportador
			GWN->GWN_CDTPVC,; //Tipo de Veiculo
			GWN->GWN_CDCLFR,; //ClassIficacao de Frete
			GWN->GWN_CDTPOP,; //Tipo de Operacao
			GWN->GWN_DISTAN,; //Distancia Percorrida
			GWN->GWN_NRCIDD,; //Cidade Destino
			GWN->GWN_CEPD,;   //CEP Destino
			'0';			  //ERRO
		})

		dbSelectArea("GW1")
		GW1->( dbSetOrder(9) )
		GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
		While !GW1->( Eof() ) .And. GW1->GW1_FILIAL == xFilial("GW1") .And. GW1->GW1_NRROM == GWN->GWN_NRROM

			If GW1->GW1_SIT $ '45'

				// Obtem a quantidade de unitizadores (embalagens) do documento de carga
				nQtdeUnit := 0

				dbSelectArea("GWB")
				GWB->( dbSetOrder(2) )
				GWB->( dbSeek(xFilial("GWB") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
				While !GWB->( Eof() ) .And. GWB->GWB_FILIAL == xFilial("GWB") .And. GWB->GWB_CDTPDC == GW1->GW1_CDTPDC .And. ;
					  GWB->GWB_EMISDC == GW1->GW1_EMISDC .And. GWB->GWB_SERDC  == GW1->GW1_SERDC .And. GWB->GWB_NRDC   == GW1->GW1_NRDC

					nQtdeUnit += GWB->GWB_QTDE

					GWB->( dbSkip() )
				EndDo

				aAdd(aDocCarg, {;
					GW1->GW1_EMISDC,; //Emitente do Documento
					GW1->GW1_SERDC ,; //Serie do Documento
					GW1->GW1_NRDC  ,; //Numero do Documento
					GW1->GW1_CDTPDC,; //Tipo do Documento
					GW1->GW1_CDREM ,; //Remetente do Documento
					GW1->GW1_CDDEST,; //Destinatario do Documento
					GW1->GW1_ENTEND,; //Endereco de Entrega
					GW1->GW1_ENTBAI,; //Bairro de entrega
					GW1->GW1_ENTNRC,; //Cidade de Entrega
					GW1->GW1_ENTCEP,; //CEP de Entrega
					GW1->GW1_NRREG ,; //Região de destino
					GW1->GW1_TPFRET,; //Tipo de Frete
					GW1->GW1_ICMSDC,; //ICMS?
					GW1->GW1_USO   ,; //Finalidade da mercadoria
					GW1->GW1_CARREG,; //Número do carregamento
					GW1->GW1_NRROM ,; //Numero do Agrupador
					If(nQtdeUnit > 0, nQtdeUnit, GW1->GW1_QTVOL); //Quantidade de Unitizadores ou qtde de volumes do documento de carga
				})

			  	dbSelectArea("GWU")
				GWU->( dbSetOrder(1) )
				GWU->( dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
				While !GWU->( Eof() ) .And. GWU->GWU_FILIAL == xFilial("GWU") .And. GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And. ;
					  GWU->GWU_EMISDC == GW1->GW1_EMISDC .And. GWU->GWU_SERDC == GW1->GW1_SERDC .And. GWU->GWU_NRDC == GW1->GW1_NRDC

					aAdd(aTrchDoc, {;
						GWU->GWU_EMISDC,; // Emitente do Documento
						GWU->GWU_SERDC ,; // Serie do Documento
						GWU->GWU_NRDC  ,; // Numero do Documento
						GWU->GWU_CDTPDC,; // Tipo do Documento
						GWU->GWU_SEQ   ,; // Sequencia do Trecho
						GWU->GWU_CDTRP ,; // Transportador do Trecho
						GWU->GWU_NRCIDD,; // Cidade Destino
						GWU->GWU_CDTPVC,; // Tipo de Veiculo do Trecho
						GWU->GWU_PAGAR;   // Trecho pago ou não?
					})

					GWU->( dbSkip() )
				EndDo

				dbSelectArea("GW8")
				GW8->( dbSetOrder(1) )
				GW8->( dbSeek(xFilial("GW8") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
				While !GW8->( Eof() ) .And. GW8->GW8_FILIAL == xFilial("GW8") .And. GW8->GW8_CDTPDC == GW1->GW1_CDTPDC .And. ;
					  GW8->GW8_EMISDC == GW1->GW1_EMISDC .And. GW8->GW8_SERDC == GW1->GW1_SERDC .And. GW8->GW8_NRDC == GW1->GW1_NRDC

					aAdd(aItDoc, {;
						GW8->GW8_EMISDC,; // Emitente do Documento
						GW8->GW8_SERDC ,; // Serie do Documento
						GW8->GW8_NRDC  ,; // Numero do Documento
						GW8->GW8_CDTPDC,; // Tipo do Documento
						GW8->GW8_ITEM  ,; // Item
						GW8->GW8_CDCLFR,; // ClassIficacao de Frete
						GW8->GW8_TPITEM,; // ClassIficacao de Frete
						GW8->GW8_QTDE  ,; // Quantidade do Item
						GW8->GW8_PESOR ,; // Peso do Item
						GW8->GW8_PESOC ,; // Peso Cubado
						GW8->GW8_QTDALT,; // Quantidade/Peso Alternativo
						GW8->GW8_VALOR ,; // Valor do Item
						GW8->GW8_VOLUME,; // Volume ocupado (m3)
						GW8->GW8_TRIBP ;   // Frete tributado PIS
					})

					GW8->( dbSkip() )
				EndDo

			EndIf

		  	GW1->( dbSkip() )
		EndDo

	EndIf

	// Executa o cálculo e armazena o retorno em um vetor
	// [1] Sucesso (True/Não)
	// [2] Arquivo de log
	// [3] Array de Erros
	/*@param  aAgrFrt        Agrupadores de Frete -> Romaneios
	@param  aDocCarg       Documentos de Carga -> NF, etc.
	@param  aTrchDoc       Trechos do Documento de Carga
	@param  aItDoc         Itens do Documento de Carga
	@param  [aTblFrt]      Tabela de Frete
	@param  [lReal]        Calculo Real? (ou simulacao) default = .T.
	@param  [iLogProc]     Apresenta log ao final do processo? 0: Não apresentar, 1: Somente erros, 2: Sempre
	@param  [lTabProv]     Cálculo de Provisão? default = .F.
	@param  [lParCons]     Considerar Tabelas de frete com a situação 'Em negociação'? default = .F.
	@param  [iTpSimul]     Tipo de simulação: 0=simulação geral, 1=simulação específica
	@param  lCalcLote       Recebe ".T." se rotina que chamou a função é GFEA081.
	@param	lHideProgress	Esconde a barra de progresso

	@sample GFECLCFRT(aAgrFrt, aDocCarg, aTrchDoc, aItDoc, aTblFrt, lReal, iLogProc, nTabProv, lParCons, iTpSimul, lCalcLote, lHideProgress, lLog, lServ, pServTpImp, pCalcDataBase) */

	aRetCalc := GFECLCFRT(aAgrFrt, aDocCarg, aTrchDoc, aItDoc, /* aTblFrt */, .T.,If( lCalcAuto,0,1),,,,,lCalcAuto,lLog, /* lServ */, /* pServTpImp */, lDatabase)

	If aRetCalc[1]

		dbSelectArea("GWN")
		GWN->( dbSetOrder(1) )
		If GWN->( dbSeek(xFilial("GWN") + aAgrFrt[1,1]) )
			RecLock('GWN', .F. )
				GWN->GWN_CALC   := "1"
				GWN->GWN_MTCALC := ""
				If lDatabase
					GWN->GWN_DTCALC := DDATABASE
				Else
					GWN->GWN_DTCALC := Date()
				EndIf
				
				GWN->GWN_HRCALC := SubStr(TIME(), 1, 5)
				If  !Empty(GWN->GWN_DTSAI) .and. !Empty(GWN->GWN_HRSAI)
					PrevEntreg(GWN->GWN_FILIAL, GWN->GWN_NRROM, GWN->GWN_DTSAI, GWN->GWN_HRSAI)
				EndIf
			GWN->( MsUnlock() )
		EndIf

	Else

		dbSelectArea("GWN")
		GWN->( dbSetOrder(1) )
		If GWN->( dbSeek(xFilial("GWN") + aAgrFrt[1,1]) )
			RecLock('GWN', .F. )
			GWN->GWN_CALC   := "3"
			GWN->GWN_MTCALC := GFERomErro(aRetCalc[3], aAgrFrt[1,1])
			GWN->GWN_DTCALC := CToD("  /  /    ")
			GWN->GWN_HRCALC := ""
			If  !Empty(GWN->GWN_DTSAI) .and. !Empty(GWN->GWN_HRSAI)
				PrevEntreg(GWN->GWN_FILIAL, GWN->GWN_NRROM, GWN->GWN_DTSAI, GWN->GWN_HRSAI)
			EndIf
			GWN->( MsUnLock() )
	    EndIf

	EndIf

	// Início Ponto de Entrada Britania
    If ExistBlock("XGFECALF")
        aRotAdic := ExecBlock("XGFECALF",.f.,.f.,{GWN->GWN_NRROM})
	EndIf
	// Fim Ponto de Entrada Britania
Return aRetCalc[1]

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE050AJUS

Função de ajuste de cálculo de frete chamada no programa de romaneio

@author Jorge Matos Valcanaia
@since 14/05/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFE050AJUS()
	Local oDlg
	Local nAlt := 550
	Local nLrg := 850
	Local cDsTransp
	Local oCombo
	Local cCombo

	Local oGet
	Local cNrcalc
	Local cNmTransp
	Local cTpFrete
	Local aItems := {}

	Private nVlFrete  := 0
	Private nVlTotAj  := 0
	Private nVlFinal  := 0
	Private nVlAjust  := 0
	Private lImpEmbutido
	Private nImpAliquota
	Private nImpValor
	Private cJustIfi  := ""

	Private cCadastro := STR0055 //"Ajuste do Romaneio de Carga"
	Private cMarca := GetMark()

	If GWN->GWN_CALC != "1"
		Help( ,, 'HELP',, STR0056, 1, 0)	 //"Romaneio de Carga não pode ser Ajustado pois ainda não foi Cálculado."
		Return .T.
	EndIf
	//----------------------------------------------
	// Criacao da tabela temporaria p/ Markbrowse
	//----------------------------------------------
	aMKB :=    {{"DTAJUS" ,"D",08 ,0},;
			 	{"HRAJUS" ,"C",05 ,0},;
				{"VLAJUS" ,"N",12 ,2},;
				{"SIT"    ,"C",20 ,0},;
				{"DTAPRO" ,"D",08 ,0},;
				{"HRAPRO" ,"C",05 ,0}}

	aCpMKB  := {{"DTAJUS"  ,NIL,STR0057,""  },; //"Data Ajuste"
			 	{"HRAJUS"  ,NIL,STR0058,"@!"},; //"Hora Ajuste"
				{"SIT"     ,NIL,STR0059,"@!"},; //"Situação"
				{"VLAJUS"  ,NIL,STR0060,"@E 999,999,999.99"},; //"Valor Ajuste"
				{"DTAPRO"  ,NIL,STR0061,""  },; //"Data Aprovação/Reprovação"
			  	{"HRAPRO"  ,NIL,STR0062,"@!"}} //"Hora Aprovação/Reprovação"

	cAliMKB := GFECriaTab({aMKB,{"DTAJUS"}})

	CursorWait()

	//--------------------------
	// Montagem da tela
	//--------------------------
	Define MsDialog oDlg Title cCadastro From 00,00 To nAlt,nLrg Of oMainWnd Color CLR_BLACK,RGB(225,225,225) Pixel
	oDlg:lEscClose := .F.

	oPnlA := tPanel():New(00,00,,oDlg,,,,,,30,135,.F.,.F.)
	oPnlA:Align := CONTROL_ALIGN_TOP

	oPnlB := tPanel():New(00,00,,oDlg,,,,,,30,40,.F.,.F.)
	oPnlB:Align := CONTROL_ALIGN_ALLCLIENT

	//Acessa a Tabela de Cálculo para adicionar no Array aItems os cálculos vinculados ao romaneio corrente
	dbSelectArea("GWF")
	dbSetOrder(4)
	If dbSeek(xFilial("GWF")+GWN->GWN_NRROM)
		While !Eof() .And. xFilial("GWF") == GWF->GWF_FILIAL .And. GWF->GWF_NRROM == GWN->GWN_NRROM
			If GWF->GWF_TPCALC <> "8"
				cNrcalc   := Alltrim(GWF->GWF_NRCALC)
				cNmTransp := posicione("GU3",1,xFilial("GU3")+GWF->GWF_TRANSP,"GU3_NMEMIT")
				//Carrega para Variavel cTpFrete a Descrição para o Tipo de Frete
				If GWF->GWF_TPFRET == "1"
					cTpFrete := STR0064 //"CIf"
				ElseIf GWF->GWF_TPFRET == "2"
					cTpFrete := STR0065 //"CIf Redesp."
				ElseIf GWF->GWF_TPFRET == "3"
					cTpFrete := STR0066 //"FOB"
				ElseIf GWF->GWF_TPFRET == "4"
					cTpFrete := STR0067 //"FOB Redesp."
				ElseIf GWF->GWF_TPFRET == "5"
					cTpFrete := STR0068 //"Consignado"
				ElseIf GWF->GWF_TPFRET == "6"
					cTpFrete := STR0069 //"Consig. Redesp."
				EndIf

				//Adiciona o Cálculo, Transportador, Tipo Frete, e a Data de Criação no array
				AaDD(aItems,STR0070 + GWF->GWF_NRCALC + " | " + PadR(cNmTransp,50) + " | " + PadR(cTpFrete,20) + " | " + DTOC(GWF->GWF_DTCRIA)) //"Cálculo: "
			EndIf
			dbSelectArea("GWF")
			dbSkip()
		EndDo

		//Indica que o Combo sera carregado no primeiro item do array
	cCombo:= aItems[1]

	cDsTransp := posicione("GU3",1,xFilial("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT")

	@ 07,15  Say STR0071 Of oPnlA COLOR CLR_BLACK Pixel //"Número Romaneio: "
	@ 05,63  MSGET GWN->GWN_NRROM   Picture "@!" Of oPnlA Valid ValidDic() When .F.   Pixel

	@ 22,25 Say STR0072              Of oPnlA COLOR CLR_BLACK Pixel //"Transportador: "
	@ 20,63 MSGET GWN->GWN_CDTRP  Picture "@!" Of oPnlA Valid ValidDic() When .F.   Pixel

	@ 20,118 MSGET cDsTransp Picture "@!" Of oPnlA Valid ValidDic() When .F.   Pixel

	@ 37,18 Say STR0073              Of oPnlA COLOR CLR_BLACK Pixel //"Cálculo a Ajustar: "
	oCombo:= tComboBox():New(36,63,{|u|If(PCount()>0,cCombo:=u,cCombo)},aItems,300,10,oPnlA,,{||GFEA050COB(cCombo)},,,,.T.,,,,,,,,,'cCombo')

	//Chamada da Função para carregar os valores do cálculo
	GFEA050COB(cCombo)

	@ 53,32 Say STR0074              Of oPnlA COLOR CLR_BLACK Pixel //"Valor Frete: "
	@ 51,63 MSGET nVlFrete Picture "@! 999,999,999.99" Of oPnlA Valid ValidDic() When .F.   Pixel

	@ 68,132 Say STR0075              Of oPnlA COLOR CLR_BLACK Pixel            //"Valor Total Ajustes: "
	@ 66,180 MSGET nVlTotAj Picture "@! 999,999,999.99" Of oPnlA Valid ValidDic() When .F.   Pixel

	@ 53,151 Say STR0076              Of oPnlA COLOR CLR_BLACK Pixel            //"Valor Final: "
	@ 51,180 MSGET nVlFinal Picture "@! 999,999,999.99" Of oPnlA Valid ValidDic() When .F.   Pixel

	@ 68,29 Say STR0077              Of oPnlA COLOR CLR_BLACK Pixel   //"Valor Ajuste: "
	@ 66,63 Get oGet Var nVlAjust Picture '@E 999,999,999.99' Pixel OF oPnlA
	   	oGet:bChange := {||/* GFE050AJ()*/ }

	@ 83,26 Say STR0078              Of oPnlA COLOR CLR_BLACK Pixel     	 //"Motivo Ajuste: "
	oTMultiget1 := TMultiget():New(83,63,{|u|If(Pcount()>0,cJustIfi:=u,cJustIfi)},oPnlA,300,45,,,,,,.T.,,,,,,.F.,{|u| If(len(cJustIfi) > 254, GFEMsgErro("O tamanho máximo de caracteres para a descrição do motivo é de 254."+CRLF+CRLF+"- A descrição informada possui "+Alltrim(Str(Len(cJustIfi)))+ " caracteres."),.T. )})
	oTMultiget1:EnableVScroll( .T. )
	oTMultiget1:GoEnd()
	oTMultiget1:Refresh()

	oTButton3 := TButton():Create( oPnlA,65,250,STR0079,{||GFEA050EAJ(cJustIfi, cCombo)},50,11,,,,.T.,,,,,,)         //"Efetivar Ajuste"

	Processa({|lEnd| GFE50ACGAJU(cCombo)},STR0080,STR0081) //"Processando informações"###"Aguarde"

	CursorArrow()

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(ODlg,{||,ODlg:End()},{||,ODlg:End(),},,/*oMark:oBrowse:Gotop()*/) CENTERED

	GFEDelTab(cAliMKB)



	Else
		Help( ,, 'HELP',, "Romaneio não possui cálculo a ser ajustado", 1, 0)
		Return .F.
	EndIf

	Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA050COB(cCombo)

Função que carrega o valor dos ajustes já realizados para aquele cálculo

@param cCombo -> Recebe o conteudo do Combo que está sendo exibido na tela

@author Jorge Matos Valcanaia
@since 14/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA050COB(cCombo)
	Local cNrCalc := Substring(cCombo,10,8) //Pega dentro da Variavel cCombo o Valor que representa o número daquele Cálculo

	nVlFrete 		:= 0
	nVlTotAj 		:= 0
	lImpEmbutido	:= .F.
	nImpValor		:= 0
	cJustIfi := ""

	//Limpa Tabela Temporaria
	dbSelectArea(cAliMKB)
	ZAP

    //Recebe o retorno da função VLTOTFRET que retorna o valor do cálculo do frete
    dbSelectArea("GWF")
    GWF->( dbSetOrder(1) )
    If GWF->( dbSeek(xFilial("GWF") + cNrCalc) )

    	IF GWF->GWF_ADICIS == "1"
    		lImpEmbutido := .T.

    		If GWF->GWF_IMPOST == "1"	// ICMS
    			nImpValor 	 := GWF->GWF_VLICMS
    			nImpAliquota := GWF->GWF_PCICMS
    		Else						// ISS
    			nImpValor 	 := GWF->GWF_VLISS
    			nImpAliquota := GWF->GWF_PCISS
    		EndIf
    	EndIf

    	dbSelectArea("GWI")
		dbSetOrder(1)
		dbSeek(xFilial("GWI") + GWF->GWF_NRCALC)
		While !Eof() .And. xFilial("GWI") == GWI->GWI_FILIAL .And. GWI->GWI_NRCALC == GWF->GWF_NRCALC
			If GWI->GWI_TOTFRE == "1"
				nVlFrete += GWI->GWI_VLFRET
			Endif
			dbSelectArea("GWI")
			dbSkip()
		EndDo
    EndIf

	dbSelectArea("GWO")
	dbSetOrder(1)
	dbSeek(xFilial("GWO")+cNrCalc)
	While !Eof() .And. xFilial("GWO") == GWO->GWO_FILIAL .And. GWO->GWO_NRCALC == cNrCalc
		//Soma o valor dos ajustes ja realizados
		If GWO->GWO_SITAJU <> "3"
			nVlTotAj += GWO->GWO_VLAJUS
		EndIf

		dbSelectArea("GWO")
		dbSkip()
	EndDo

	// Atualiza o Valor Final do Frete
	GFE050AJ()

	Processa({|lEnd| GFE50ACGAJU(cCombo)},STR0080,STR0081) //"Processando informações"###"Aguarde"

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE050AJ(cCombo)

Função que atualiza o valor final do frete

Obs: Todas as variaveis definidas na função GFE050AJUS

@author Jorge Matos Valcanaia
@since 14/05/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFE050AJ()
	//nVlFinal - Valor Final  - Private
	//nVlFrete - Valor Frete  - Private
	//nVlAjust - Valor Ajuste - Private
	If lImpEmbutido
		nVlFinal := (nVlFrete - nImpValor) + nVlTotAj
		nVlFinal := NoRound(nVlFinal / ((100 - nImpAliquota) / 100), 2)
	Else
		nVlFinal := nVlFrete + nVlTotAj
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE50ACGAJU(cCombo)

Função de Carregamento da tela principal aonde é exibida a tabela temporaria com os valores em tela

@param cCombo -> Recebe o conteudo do Combo que está sendo exibido na tela

@author Jorge Matos Valcanaia
@since 14/05/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFE50ACGAJU(cCombo)
Local cNrCalc := Substring(cCombo,10,8)
Local cDesSit

	//Limpa Tabela Temporaria
	dbSelectArea(cAliMKB)
	ZAP

	dbSelectArea("GWO")
	GWO->( dbSetOrder(1) )
	GWO->( dbSeek(xFilial("GWO") + cNrCalc) )
	While !GWO->( Eof() ) .And. xFilial("GWO") == GWO->GWO_FILIAL .And. GWO->GWO_NRCALC == cNrCalc

		//Carrega a Variavel cDesSit com a descrição da situação
		If GWO->GWO_SITAJU == "1"
			cDesSit	:= STR0082 //"Solicitado"
		ElseIf GWO->GWO_SITAJU == "2"
			cDesSit := STR0083 //"Aprovado"
		ElseIf GWO->GWO_SITAJU == "3"
			cDesSit := STR0084 //"Reprovado"
		EndIf

		//Grava o registro encontrado na Tabela Temporaria
		RecLock(cAliMKB,.T.)
		DTAJUS := GWO->GWO_DTAJUS
		HRAJUS := GWO->GWO_HRAJUS
		VLAJUS := GWO->GWO_VLAJUS
		SIT    := cDesSit
		DTAPRO := GWO->GWO_DTAPRP
		HRAPRO := GWo->GWO_HRAPRP
		MsUnLock(cAliMKB)

		dbSelectArea("GWO")
		GWO->( dbSkip() )
	EndDo

	dbSelectArea(cAliMKB)
	dbSetOrder(01)
	dbGoTop()

	oMark := MsSelect():New(cAliMKB,,,aCpMKB,,,{0,0,0,0},,,oPnlB)
	oMark:oBrowse:cToolTip := STR0085 //"Visualização"
	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oMark:OBrowse:Refresh()

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE50ACGAJU(cCombo)

Função de Carregamento da tela principal aonde é exibida a tabela temporaria com os valores em tela

@param cCombo -> Recebe o conteudo do Combo que está sendo exibido na tela

@author Jorge Matos Valcanaia
@since 14/05/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA050EAJ(cJustIfi, cCombo)
	Local cData := DDATABASE
	Local cTime := TIME()
	Local xAux
	Local lCalCDoc  // Calculo com documento de frete
	Local nFreteFinal

	If lImpEmbutido
		nFreteFinal := (nVlFrete - nImpValor) + nVlTotAj + nVlAjust
		nFreteFinal := NoRound(nFreteFinal / ((100 - nImpAliquota) / 100), 2)
	Else
		nFreteFinal := (nVlFrete + nVlTotAj + nVlAjust)
	EndIf

	//Se o valor do ajuste estiver como Zero apresenta mensagem de Erro
	If nVlAjust == 0
		Help( ,, 'HELP',, STR0086, 1, 0)   //"Não foi informado o valor do ajuste"
		Return .F.
	EndIf

	If nFreteFinal <= 0
		If lImpEmbutido
			Help( ,, 'HELP',, "O valor final do frete deve ser maior que zero." + CHR(13) + CHR(10) + CHR(13) + CHR(10) + "Observação: Este cálculo de frete possui o valor do imposto embutido. O valor do ajuste será calculado juntamente com o imposto.", 1, 0)
		Else
			Help( ,, 'HELP',, "O valor final do frete deve ser maior que zero.", 1, 0)
		EndIf

		Return .F.
	EndIf

	//Se o motivo da JustIficativa estiver em branco Apresenta mensagem de erro
	If Empty(cJustIfi)
		Help( ,, 'HELP',, STR0088, 1, 0)   //"Motivo do Ajuste deve ser informada."
		Return .F.
	EndIf

    lCalCDoc := .F.

    dbSelectArea("GWF") // CALCULO DE FRETE
    GWF->( dbSetOrder(1) )
    If GWF->( dbSeek(xFilial("GWF") + SubStr(cCombo,10,8)) )
            dbSelectArea("GWH") // DOCUMENTO DE CARGA x CALCULO DE FRETE
            GWH->( dbSetOrder(1) )
            GWH->(dbSeek(GWF->GWF_FILIAL + GWF->GWF_NRCALC))
            While !GWH->( Eof() ) .And. GWH->GWH_FILIAL == GWF->GWF_FILIAL .And. GWH->GWH_NRCALC == GWF->GWF_NRCALC
                  dbSelectArea("GW1") // DOCUMENTO DE CARGA
                  GW1->( dbSetOrder(1) )
                  If GW1-> (dbSeek(GWF->GWF_FILIAL+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC))
                        dbSelectArea("GW4") // DOCUMENTO DE CARGA x DOCUMENTO DE FRETE
                        GW4->( dbSetOrder(2) )
                        If GW4->(dbSeek(GWF->GWF_FILIAL + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC + GWH->GWH_CDTPDC))
                             dbSelectArea("GW3") // DOCUMENTO DE FRETE
                             GW3->( dbSetOrder(1) )
                             If GW3->(dbSeek(GWF->GWF_FILIAL + GW4->GW4_CDESP + GW4->GW4_EMISDF + GW4->GW4_SERDF + GW4->GW4_NRDF + DTOS(GW4->GW4_DTEMIS)))
                                   // SE O TIPO DO DOCUMENTO DE FRETE FOR IGUAL AO TIPO DO CALCULO, VERIFICA SE JÁ ESTA ATUALIZADO NO FINANCEIRO
                                   If GW3->GW3_TPDF == GWF->GWF_TPCALC
                                      lCalCDoc := .T.
                                   Endif
                             EndIf
                        EndIf
                  EndIf
                  GWH->( dbSkip() )
            EndDo

    EndIf

	If lCalCDoc
		Help( ,, 'HELP',, 'Cálculo de frete que já possui um Documento de Frete com o mesmo tipo, não podem ser reajustados.', 1, 0)
		Return .F.
	EndIf

	dbSelectArea("GWF") // CALCULO DE FRETE
	GWF->( dbSetOrder(1) )
	If GWF->( dbSeek(xFilial("GWF") + SubStr(cCombo,10,8)) )
		dbSelectArea("GWJ") // PRÉ FATURA
		GWJ->(dbSetOrder(1))
		If GWJ->(dbSeek(GWF->GWF_FILPRE + GWF->GWF_NRPREF))
			If GWJ->GWJ_SITFIN == "4" //ATUALIZADO
				Help( ,, 'HELP',, 'Cálculo de frete vinculado a pré-fatura atualizada no financeiro, não pode ser reajustado.', 1, 0)
				Return .F.
			EndIf
		EndIf
	EndIf

      cTime := SubStr(cTime,1,5)

      dbSelectArea("GWO")
      GWO->( dbSetOrder(1) )
      GWO->( dbSeek(xFilial("GWO") + SubStr(cCombo,10,8) + DToS(cData) + cTime ) )
      While !GWO->( Eof() ) .And. GWO->GWO_NRCALC == SubStr(cCombo,10,8) .And. GWO->GWO_DTAJUS == cData .And. GWO->GWO_HRAJUS == cTime

            xAux := SubStr(cTime,1,2)
            cTime := Val(SubStr(cTime,4,2)) + 1
            If cTime == 60
                  xAux := Val(xAux) + 1
                  If xAux == 24
                        cData++
                        cTime := "00:00"
                  Else
                        cTime := AllTrim(PADL(xAux, 2, "0")) + ":00"
                  EndIf
            Else
                  cTime := xAux + ":" + AllTrim(PADL(cTime, 2, "0"))
            EndIf

            dbSelectArea("GWO")
            GWO->( dbSkip() )
      EndDo

      //Grava o Ajuste na GWO
      RecLock("GWO",.T.)
            GWO->GWO_FILIAL := GWN->GWN_FILIAL
            GWO->GWO_NRROM  := GWN->GWN_NRROM
            GWO->GWO_DTAJUS := cData
            GWO->GWO_HRAJUS := cTime
            GWO->GWO_USRAJU := cUserName
            GWO->GWO_VLFRET := nVlFrete + nVlTotAj
            GWO->GWO_VLAJUS := nVlAjust
            GWO->GWO_MOTAJU := STRTRAN(cJustIfi,CRLF,"")// Utilizada para não gravar as quebras de linha
            GWO->GWO_SITAJU := "1"
            GWO->GWO_NRCALC := Substring(cCombo,10,8)
      MsUnLock("GWO")

      nVlAjust := 0   //Zera a Variavel do Valor do Ajuste

      //Chamada da Função para carregar os valores do cálculo
      GFEA050COB(cCombo)

Return .T.

//-----------------------------------------------------
/*
{Protheus.doc}
GFEA50RLMT(cCdMtr,cNumMt)

Função para validação dos campos de motorista do romaneio

@param cCdMtr -> Recebe qual motorista está referenciando (motorista 1, motorista 2)
       cNumMt -> Recebe o valor de qual motorista está sendo verIficado.

@author Octávio Augusto Felippe de Macedo
@since 28/12/2010
@version 1.0
*/

Function GFEA50RLMT(cCdMtr, cCdMtr2, cNumMt, lPerg)

	Local cValMtr := IIf(cNumMt == "1", cCdMtr, cCdMtr2)
	Local cCdTrp

	If !Empty(cValMtr)

    	If !(GFEExistC("GUU",, cValMtr,"GUU->GUU_SIT=='1'"))
      		Help( ,, 'HELP',, StrTran(STR0091,"[n]",cNumMt), 1, 0)
			Return .F.
 		EndIf

		If cCdMtr == cCdMtr2
			Help( ,, 'HELP',, STR0093, 1, 0)
			Return .F.
		EndIf

		/*If IIf(lPerg, !Empty(cCdTrp:=Posicione("GWN", 1, xFilial("GWN") + MV_PAR01, "GWN_CDTRP")), !Empty(cCdTrp:=M->GWN_CDTRP))
			If !GFEExistC("GUU",, cValMtr,"GUU->GUU_CDTRP=='" + cCdTrp + "' .Or. Empty(GUU->GUU_CDTRP)")
	        	Help( ,, 'HELP',, StrTran(STR0092,"[n]",cNumMt), 1, 0)
		        Return .F.
			EndIf
		EndIf*/
	EndIf

Return .T.

//----------------------------------------------------------
/*
{Protheus.doc}
GFEA50PLC(cPlaca,cTpPlc)

Função para verIficar a integridade das placas dianteira, traseira e meio.

@param cPlaca -> Recebe o valor da placa digitada
       cTpPlc -> Recebe qual é a placa que está sendo verIficada.

@author Octávio Augusto Felippe de Macedo
@since 28/12/2010
@version 1.0
*/

Function GFEA50PLC(cPlacaD, cPlacaT, cPlacaM, cTpPlc, lPerg)

	Local lValPlc
	Local cCdTpVc

	If cTpPlc == "D"
	   lValPlc := cPlacaD
	ElseIf cTpPlc == "T"
	   lValPlc := cPlacaT
	ElseIf cTpPlc == "M"
	   lValPlc := cPlacaM
	EndIf

	IIf(lPerg, cCdTpVc := Posicione("GWN", 1, xFilial("GWN") + MV_PAR01, "GWN_CDTPVC"), cCdTpVc := FwFldGet('GWN_CDTPVC'))

	If !Empty(lValPlc)

		If !GFEExistC("GU8", 2, lValPlc, "GU8->GU8_SIT=='1'")
			Help(,, 'HELP',, STR0094, 1, 0) //A placa do veículo deve existir e estar ativa.
			Return .F.
		EndIf

		If cTpPlc == "D"

			If cPlacaD == cPlacaT
				Help(,, 'HELP',, STR0095, 1, 0,) //A placa dianteira não pode ser igual a placa traseira.
				Return .F.
			EndIf

			If cPlacaD == cPlacaM
				Help(,, 'HELP',, STR0096, 1, 0,) //A placa dianteira não pode ser igual a placa do meio.
				Return .F.
			EndIf

		ElseIf cTpPlc == "T"

			If cPlacaT == cPlacaM
				Help(,, 'HELP',, STR0097, 1, 0,) //A placa traseira não pode ser igual a placa do meio.
				Return .F.
			EndIf

			If cPlacaT == cPlacaD
				Help(,, 'HELP',, STR0098, 1, 0,) //A placa traseira não pode ser igual a placa dianteira.
				Return .F.
			EndIf

		ElseIf cTpPlc == "M"

			If cPlacaM == cPlacaT
				Help(,, 'HELP',, STR0099, 1, 0,) //A placa do meio não pode ser igual a placa traseira.
				Return .F.
			EndIf

			If cPlacaM == cPlacaD
				Help(,, 'HELP',, STR0100, 1, 0,) //A placa do meio não pode ser igual a placa dianteira.
				Return .F.
			EndIf

		EndIf

		dbSelectArea("GU8")
		GU8->( dbSetOrder(2) )

		If cTpPlc == "D"
			If GU8->( dbSeek(xFilial('GU8') + cPlacaD) )

				dbSelectArea("GV3")
				GV3->( dbSetOrder(1) )
				If GV3->( dbSeek(xFilial('GV3') + GU8->GU8_CDTPVC) )

					If GV3->GV3_POSCOM <> "1"
						Help( ,, 'HELP',, STR0047, 1, 0,) //"Placa dianteira deve ser de veículo principal"
						Return .F.
					EndIf

					If !Empty(cCdTpVc) .And. cCdTpVc <> GV3->GV3_CDTPVC
						Help( ,, 'HELP',, STR0048, 1, 0,) //"Tipo de veículo do romaneio dIferente do veículo principal"
						Return .F.
					EndIf

				EndIf

			EndIf
		Else
			If GU8->( dbSeek(xFilial('GU8') + lValPlc) )

				dbSelectArea("GV3")
				GV3->( dbSetOrder(1) )
				If GV3->( dbSeek(xFilial('GV3')+GU8->GU8_CDTPVC) )

					If GV3->GV3_POSCOM <> "2"
						Help( ,, 'HELP',, If(cTpPlc=="T",STR0049,STR0050), 1, 0,) //"Placa traseira deve ser do tipo reboque"
						Return .F.
					EndIf

				EndIf

			EndIf
		EndIf

	EndIf

Return .T.

/*
{Protheus.doc}
GFEA50TPVC(cTpVc)

Função para verificar a integridade do campo do tipo do veículo.

@param cTpVc -> Recebe o valor do tipo de veículo

@author Octávio Augusto Felippe de Macedo
@since 28/12/2010
@version 1.0
*/

Function GFEA50TPVC(cTpVc)

If AllTrim(cTpVc) != ""

	If !GFEExistC("GV3",, M->GWN_CDTPVC, "GV3->GV3_SIT=='1'")
		Help(,, 'HELP',, STR0101, 1, 0,) //O tipo de veículo deve existir e estar ativo.
		Return .F.
	EndIf

	If !IsInCallStack("GFEX010") .And. AllTrim(FwFldGet('GWN_PLACAD')) != ""
		dbSelectArea("GU8")
		GU8->( dbSetOrder(2) )
		If GU8->( dbSeek(xFilial('GU8') + FwFldGet('GWN_PLACAD')) )
			dbSelectArea("GV3")
			GV3->( dbSetOrder(1) )
			If GV3->( dbSeek(xFilial('GV3') + GU8->GU8_CDTPVC) )
				If cTpVc <> GV3->GV3_CDTPVC
					Help(,, 'HELP',, STR0048, 1, 0,) //"Tipo de veículo do romaneio dIferente do veículo principal"
					Return .F.
				EndIf
			EndIf
		EndIf
	EndIf

EndIf

Return .T.

/*
{Protheus.doc}
GFEA50TRPL()

Função para filtrar os registros na consulta de placas

@author Octávio Augusto Felippe de Macedo
@since 19/01/2011
@version 1.0
*/

Function GFEA50TRPL()

Return .T. //(GU8->GU8_SIT == "1" .And. (Empty(GU8->GU8_CDPROP) .Or. Empty(M->GWN_CDTRP) .Or. M->GWN_CDTRP == GU8->GU8_CDPROP))



/*{Protheus.doc} GFEA50TRMT

Função utilizada pela consulta padrão de motoristas (GUUMTR) para filtrá-los.

@author Octávio Augusto Felippe de Macedo
@since 05/03/2012
@version 1.0
*/

Function GFEA50TRMT()

Return (GUU->GUU_SIT=="1" .And. (Empty(GUU->GUU_CDTRP) .Or. Empty(M->GWN_CDTRP) .Or. M->GWN_CDTRP==GUU->GUU_CDTRP))

//---------------------------------------------------------

Function GFEA50TPLP()

Return (GU8->GU8_SIT=="1" .And. (Empty(GU8->GU8_CDPROP) .Or. Empty(Posicione("GWN", 1, xFilial("GWN")+MV_PAR02, "GWN_CDTRP")) .Or. Posicione("GWN", 1, xFilial("GWN")+MV_PAR02, "GWN_CDTRP")==GU8->GU8_CDPROP))

//----------------------------------------------------------
/*
{Protheus.doc}
GFEA050EAI()

Função de recebimento do XML do EAI
Trata os campos a3ntes de validar no Model

@author Israel A Possoli
@since 30/06/2011
@version 1.0
*/
//----------------------------------------------------------
Function GFEA050EAI(oModel, cXML)
	Local cError   := ''
	Local cWarning := ''
	Local oXML     := XmlParser(cXML, '_', @cError, @cWarning)
	Local aAreaGWN := GWN->( GetArea() )

	If !Empty( cError )
		Return NIL
	EndIf

	cNrRom := PadR( oXML:_GFEA050:_GFEA050_GWN:_GWN_NRROM:_VALUE:TEXT, TamSX3("GWN_NRROM")[1] )
	dbSelectArea("GWN")
	dbSetOrder(1)

	If oModel:GetOperation() == MODEL_OPERATION_DELETE .And. dbSeek(xFilial("GWN")+cNrRom)
		Return .T.
	EndIf

	If oModel:GetOperation() == MODEL_OPERATION_INSERT .And. dbSeek(xFilial("GWN")+cNrRom)
		oModel:SetErrorMessage(,,,,,"Já existe um Embarque cadastrado com a chave informada")
		Return .F.
	EndIf

	If Empty(GetNewPar('MV_TPOPEMB'))
		oModel:SetErrorMessage(,,,,,"Parâmetro MV_TPOPEMB não possui valor")
		Return .F.
	EndIf

	oModel:GetModel("GFEA050_GWN"):LoadValue("GWN_CDTPOP",GetNewPar('MV_TPOPEMB'))

	RestArea(aAreaGWN)

Return .T.

/*
{Protheus.doc}
GFEA050INF()

Função para mostrar informações de romaneio e gravação de código de rastreamento.

@author Lidiomar Fernando dos Santos Machado
@since 10/10/2012
@version 1.0
*/

Function GFEA050INF()
	Local cFil    := xFilial("GWN")
	Local cNrRom  := GWN->GWN_NRROM
	Local cCdTrp  := GWN->GWN_CDTRP
	Local cDsTrp  := Posicione("GU3", 1, xFilial("GU3") + GWN->GWN_CDTRP, "GU3_NMEMIT")
	Local aFields := {"GWN_NRROM", "GWN_CDTRP", "GWN_DSTRP", "GWN_RASTR", "NOUSER"}
	Local 	oSize
	Local  aPos

	If GWN->GWN_SIT != "3"
		Help( ,, 'HELP',, STR0017, 1, 0,) //"Romaneio não está liberado"
		Return .F.
	Endif

	oSize := FWDefSize():New(.T.)
	oSize:AddObject( "ENCHOICE", 100, 20, .T., .T. ) // Adiciona enchoice
	oSize:SetWindowSize({000, 000, 300, 600})
	oSize:lLateral     := .F.  // Calculo vertical
	oSize:Process() //executa os calculos

	DEFINE MSDIALOG oDlg TITLE "Informação de rastreamento";
							FROM oSize:aWindSize[1],oSize:aWindSize[2] ;
							TO oSize:aWindSize[3],oSize:aWindSize[4] ;
							PIXEL OF oMainWnd

		RegToMemory("GWN", .F.)

		oComp := MsmGet():New("GWN",, MODEL_OPERATION_UPDATE,,,, aFields,{100, 20,,},{"GWN_RASTR"},;
		,,,, oDlg,,.T.,.T.,,.T.,,,,,,)

		oComp:oBox:Align := CONTROL_ALIGN_ALLCLIENT

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| IIf(GFEA050RAS(), oDlg:End(), Nil)}, ;
			{|| oDlg:End()},, {}) CENTERED

Return .T.

/*
{Protheus.doc}
GFEA050RAS()

Função para de update de código de rastreamento do romaneio de carga.

@author Lidiomar Fernando dos Santos Machado
@since 10/10/2012
@version 1.0
*/
Function GFEA050RAS()
	RecLock("GWN", .F.)
		GWN->GWN_RASTR := M->GWN_RASTR
	MsUnlock()
Return .T.
/*
{Protheus.doc}
GFEA050CID()

Função do gatilho do campo GWN_CEPD
Retorna a primeira cidade encontrada, que tenha o CEP informado dentro de sua faixa.

@author Lidiomar Fernando dos Santos Machado
@since 25/02/2013
@version 1.0
*/

Function GFEA050CID()
	Local cRet := ""

	If Empty(M->GWN_CEPD)
		Return ("")
	EndIf

	dbSelectArea("GU7")

	GU7->(dbSetFilter({|| VAL(GU7->GU7_CEPINI) <= VAL(M->GWN_CEPD) .AND. VAL(GU7->GU7_CEPFIM) >= VAL(M->GWN_CEPD) .AND. !Empty(GU7->GU7_CEPINI) .AND. !Empty(GU7->GU7_CEPFIM) }, ""))
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("GU7"))
		cRet := GU7->GU7_NRCID
	EndIf

	GU7->(dbClearFilter())

Return (cRet)
/*
{Protheus.doc}
GFEA050UNQ()

Função de validacao da chave do romaneio quando tentativo de inclusão pelo ERP

@author Felipe Machado de Oliveira
@since 21/06/2013
@version 1.0
*/
Function GFEA050UNQ()
	Local lRet := .T.
	Local aAreaGWN := GWN->( GetArea() )

	If FwFldGet("GWN_ORI") == "2" //Origem ERP
		dbSelectArea("GWN")
		GWN->( dbSetOrder(1) )
		GWN->( dbSeek( xFilial("GWN")+FwFldGet("GWN_NRROM") ) )
		If !GWN->( Eof() ) .And. GWN->GWN_FILIAL == xFilial("GWN");
							 .And. GWN->GWN_NRROM == FwFldGet("GWN_NRROM")

			Help( ,, 'HELP',, "Já existe um Romaneio com a chave informada.", 1, 0,)
			lRet := .F.

		EndIf
	EndIf

	RestArea( aAreaGWN )

Return lRet

/*
	Função que libera um romaneio, se estiver parametrizado em seu tipo de operação
*/
Function GFE50LbRom()
	Local lRet := .F.
	Local aAreaGWN := GWN->(GetArea())
	Local aAreaGW1 := GW1->(GetArea())
	Local cNrRom  := GWN->GWN_FILIAL + GWN->GWN_NRROM
	Local dDataMaior
	Local cHoraMaior
	//Ao vincular romaneio, preencher dt e hr de saida do romaneio com maior data de seus documentos
	//chamando a rotina padrão de liberação

	dbSelectArea("GV4")
	dbSelectArea("GW1")
	GW1->( dbSetOrder(9) )
	GW1->( dbSeek(cNrRom) )
	If GFEVerCmpo({"GV4_LBRMAT"}) .And. Posicione("GV4",1,xFilial("GV4") + GWN->GWN_CDTPOP,"GV4_LBRMAT") == "1"
		dDataMaior := GW1->GW1_DTEMIS
		cHoraMaior := GW1->GW1_HRIMPL
		While !GW1->(Eof()) .And. GW1->GW1_FILIAL + GW1->GW1_NRROM == cNrRom
			If dDataMaior < GW1->GW1_DTIMPL .And. cHoraMaior < GW1->GW1_HRIMPL
				dDataMaior := GW1->GW1_DTIMPL
				cHoraMaior := GW1->GW1_HRIMPL
			EndIF
			GW1->(dbSkip())
		EndDo
		RestArea(aAreaGW1)
		lRet := GFEABTOK(dDataMaior,cHoraMaior,GWN->GWN_RASTR)
	EndIf
	RestArea(aAreaGWN)
	RestArea(aAreaGW1)
Return lRet


/*/{Protheus.doc} GFE50CDOP

@author siegklenes.beulke
@since 10/09/2013
@version 1.0

@description
Uso do dicionário
Verifica o valor padrão GWN_VPCDOP

@example

GFE50CDOP()

/*/

Function GFE50CDOP()
	Local cRet := ""
	Local cGv4

	If !Empty(M->GWN_CDTPOP)
		cGv4:= Posicione("GV4",1,xFilial("GV4") + M->GWN_CDTPOP,"GV4_PEDAG")
		If !Empty(cGv4) .And. cGv4 != "1";
			.And. !Empty(M->GWN_CDTRP) .And. Posicione("GU3",1,xFilial("GU3") + M->GWN_CDTRP,"GU3_VALEP") == "1"
			dbSelectArea("GU3")
			dbSetOrder(1)
			If Dbseek(xFilial("GU3") + SuperGetMV("MV_GFEOVP",.F.,"")) .And. GU3->GU3_SIT == "1" .And. GU3->GU3_FORN == "1"
				cRet := GU3->GU3_CDEMIT
			EndIF
		EndIf
	EndIf

Return cRet


/*/{Protheus.doc} GFE50VERVP

@author siegklenes.beulke
@since 10/09/2013
@version 1.0

@description
Uso do dicionário
Bloqueia a edição dos campos vale pedágio se o transportador não receber o vale pedágio


@example

lRet := GFE50VERVP()

/*/

Function GFE50VERVP()
	Local lRet := .T.
	Local oModel := FWModelActive()
	dbSelectArea("GU3")
	If !Empty(oModel:GetValue("GFEA050_GWN","GWN_CDTRP")) ;
		.And. (Posicione("GU3",1,xFilial("GU3") + oModel:GetValue("GFEA050_GWN","GWN_CDTRP"),"GU3_VALEP" )	 $  " 2";
		.Or. Posicione("GV4",1,xFilial("GV4") + oModel:GetValue("GFEA050_GWN","GWN_CDTPOP"),"GV4_PEDAG") $ " 1")
		lRet := .F.
	EndIf

Return lRet


/*/{Protheus.doc} GFE50VALVP()

@author siegklenes.beulke
@since 10/09/2013
@version 1.0

@description

Função que verifica se o vale pedagio impede a gravação dos dados

@example

lRet := GFE50VALVP(cTipoOp, nVpValor)

/*/

Function GFE50VALVP(cTipoOp, nVpValor,cTransp)
	Default cTipoOp := Space(TamSx3("GWN_CDTPOP")[1])
	Default nVpValor := 0
	Default cTransp := Space(TamSx3("GWN_CDTRP")[1])
	dbSelectArea("GU3")
	dbSelectArea("GV4")
	If GfeVerCmpo({'GU3_VALEP'})
		If Posicione("GU3",1,xFilial("GU3") + cTransp,"GU3_VALEP") == "1" ;
			.And. Posicione("GV4",1,xFilial("GV4") + cTipoOp,"GV4_PEDAG") == "3";
			.And. (Empty(nVpValor) .Or. nVpValor <= 0)
			Help(,,'HELP',,"O Tipo de Operação determina que o Valor do pedágio é obrigatório",1,0,)
			Return .F.
		EndIf
	EndIf
Return .T.

//Valida o carregamento da tela de negociação

Function GFE50VERNG(oModel)

	If cValToChar(oModel:GetOperation()) $ '25'
		Help(,,'HELP',,"Esta ação não está disponível durante a visualização ou exclusão de um registro",1,0)
		Return
	EndIf
	GFEA50NEG(oModel:GetValue("GFEA050_GWN","GWN_CDTRP"),"GFE50GRNEG",oModel)
Return

/*/{Protheus.doc} GFEA50NEG

Lista Tipos de Operação, classificação de frete e tipo de veículo com negociações vigentes
através de um MsSelect
@author siegklenes.beulke
@param cCDTRP, código transportadora
@param 	uRetorno, string ou bloco de código com a função que irá gravar os dados,;
		recebe como parametro um array [1]:= tipo de operação ,[2]:= Classificação de frete ,[3]código tipo de veículo;
		[GV9_CDTPOP,GV9_CDCLFR,GV7_CDTPVC]
@param 	oModel , uso restrito GFE50GRNEG que trabalha com o Model GFEA50
@since 13/09/2013
@version 1.0

/*/

Function GFEA50NEG(cCDTRP, uRetorno, oModel)

	Local oDlg
	Local nAlt := (GetScreenRes()[2])
	Local nLrg := (GetScreenRes()[1]-100)
	Local aMKB
	Local aCpMKB
	Local oMark
	Private cAliMKB
	Private cCadastro := "Negociações Vigentes"
	Private cMarca := GetMark()
	Private _uRetorno := uRetorno
	Private aRetorno := {}
	Private oMod := oModel
	Private cTransp := cCDTRP
	//Trata a altura da janela de acordo com a resolução
	If nAlt > 1000
		nAlt -= (nAlt - 900) * 80/100
	ElseIf nAlt < 900
		nAlt += (900 - nAlt) * 90/100
	EndIf



	//----------------------------------------------
	// Criacao da tabela temporaria p/ Markbrowse
	//----------------------------------------------

	aMKB :=    {{"OK"       	,"C",02,0},;
				{"GV9_CDTPOP" ,"C",TamSx3("GV9_CDTPOP")[1],0},;
				{"GV4_DSTPOP"	,"C",TamSx3("GV4_DSTPOP")[1],0},;
				{"GV9_CDCLFR" ,"C",TamSx3("GV9_CDCLFR")[1],0},;
				{"GUB_DSCLFR" 	,"C",TamSx3("GUB_DSCLFR")[1],0},;
				{"GV7_CDTPVC" ,"C",TamSx3("GV7_CDTPVC")[1],0},;
				{"GV3_DSTPVC" ,"C",TamSx3("GV3_DSTPVC")[1],0},;
				{"GV9_NRTAB"  ,"C",TamSx3("GV9_NRTAB")[1],0},;
				{"GV9_NRNEG" 	,"C",TamSx3("GV9_NRNEG")[1],0}}

	aCpMKB  := {{"OK"        	,NIL,"",""},;
				{"GV9_CDTPOP" ,NIL,"Código do Tipo de Operação","@!"},;
				{"GV4_DSTPOP" ,NIL,"Descrição do Tipo de Operação","@!"},;
				{"GV9_CDCLFR" ,NIL,"Código da Classificação de Frete","@!"},;
				{"GUB_DSCLFR" ,NIL,"Descrição da Classificação de Frete","@!"},;
				{"GV7_CDTPVC" ,NIL,"Código do Tipo de Veículo","@!"},;
				{"GV3_DSTPVC" ,NIL,"Descrição do Tipo de Veículo","@!"},;
				{"GV9_NRTAB"  ,NIL,"Número da Tabela de Frete","@!"},;
				{"GV9_NRNEG"	,NIL,"Número da Negociação","@!"}}


	// o segundo indice facilita a busca por registro marcados
	cAliMKB := GFECriaTab({aMKB,{"GV9_NRTAB+GV9_NRNEG+GV7_CDTPVC","OK"}})

	CursorWait()

	//--------------------------
	// Montagem da tela
	//--------------------------
	Define MsDialog oDlg Title cCadastro From 500,120 To nAlt,nLrg Of oMainWnd Color CLR_BLACK,RGB(225,225,225) Pixel
	oDlg:lEscClose := .F.

	oPnlB := tPanel():New(00,00,,oDlg,,,,,,30,40,.F.,.F.)
	oPnlB:Align := CONTROL_ALIGN_ALLCLIENT

	dbSelectArea(cAliMKB)
	dbSetOrder(1)
	dbGoTop()

	oMark := MsSelect():New(cAliMKB,"OK",,aCpMKB,,@cMarca,{0,0,0,0},,,oPnlB)
	oMark:oBrowse:bLDblClick := { || GFE50CHK() }
	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	Processa({|lEnd| GFE50NGCRG(cTransp)},"Processando informações","Aguarde")

	CursorArrow()

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(ODlg,{||If(Len(aRetorno:=GFE50NEGOK())>0,GFE50NGEND(oDlg),NIL)},;
		{||ODlg:End()},,) CENTERED

	GFEDelTab(cAliMKB)

Return

/*/{Protheus.doc} GFE50NGCRG

@author siegklenes.beulke
@since 13/09/2013
@version 1.0

@description

Carrega a tabela temporaria cAliMKB usada no MarkBrowse
Uso GFEA50NEG

@example

GFE50NGCRG()

/*/
Static Function GFE50NGCRG(cCdTrp)
	Local aAreaGV9 := GV9->(GetArea())
	Local aAreaGV7 := GV7->(GetArea())

	dbSelectArea("GV4")
	GV4->(dbSetOrder(1))

	dbSelectArea("GUB")
	GUB->(dbSetOrder(1))

	dbSelectArea("GV7")
	GV7->(dbSetOrder(2))

	dbSelectArea("GV9")
	GV9->(dbSetOrder(1))

	If !Empty(cCdTrp)
		GV9->(dbSeek(xFilial("GV9")  + cCdTrp))
	EndIf

	While !GV9->(Eof()) .And. GV9->GV9_FILIAL == xFilial("GV9") .And. GV9->GV9_CDEMIT ==  cCdTrp

		If  GV9->GV9_SIT == "2" .And. DTOS(GV9->GV9_DTVALI) <= DTOS(Date()) .And. (DTOS(GV9->GV9_DTVALF) >= DTOS(Date()) .Or. Empty(GV9->GV9_DTVALF))
			RecLock(cAliMKB,.T.)

			(cAliMKB)->GV9_CDTPOP := GV9->GV9_CDTPOP
			If !Empty(GV9->GV9_CDTPOP)
				(cAliMKB)->GV4_DSTPOP := Posicione("GV4",1,xFilial("GV4") + GV9->GV9_CDTPOP, "GV4_DSTPOP")
			EndIf
			(cAliMKB)->GV9_CDCLFR := GV9->GV9_CDCLFR
			If !Empty(GV9->GV9_CDCLFR)
				(cAliMKB)->GUB_DSCLFR := Posicione("GUB",1,xFilial("GUB") + GV9->GV9_CDCLFR, "GUB_DSCLFR")
			EndIf
			(cAliMKB)->GV9_NRTAB  := GV9->GV9_NRTAB
			(cAliMKB)->GV9_NRNEG  := GV9->GV9_NRNEG
			If GV7->( dbSeek( xFilial("GV7") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG ) )
				(cAliMKB)->GV7_CDTPVC := GV7->GV7_CDTPVC
				If !Empty(GV7->GV7_CDTPVC)
					(cAliMKB)->GV3_DSTPVC := Posicione("GV3",1,xFilial("GV7") + GV7->GV7_CDTPVC, "GV3_DSTPVC")
				EndIf
			EndIF

			MsUnlock(cAliMKB)
			GV7->(dbSkip())
			While !GV7->(Eof()) .And. xFilial("GV7") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG == xFilial("GV7") + GV7->GV7_CDEMIT + GV7->GV7_NRTAB + GV7->GV7_NRNEG
				RecLock(cAliMKB,.T.)

				(cAliMKB)->GV9_CDTPOP := GV9->GV9_CDTPOP
				If !Empty(GV9->GV9_CDTPOP)
					(cAliMKB)->GV4_DSTPOP := Posicione("GV4",1,xFilial("GV4") + GV9->GV9_CDTPOP, "GV4_DSTPOP")
				EndIf
				(cAliMKB)->GV9_CDCLFR := GV9->GV9_CDCLFR
				If !Empty(GV9->GV9_CDCLFR)
					(cAliMKB)->GUB_DSCLFR := Posicione("GUB",1,xFilial("GUB") + GV9->GV9_CDCLFR, "GUB_DSCLFR")
				EndIf
				(cAliMKB)->GV9_NRTAB  := GV9->GV9_NRTAB
				(cAliMKB)->GV9_NRNEG  := GV9->GV9_NRNEG
				(cAliMKB)->GV7_CDTPVC := GV7->GV7_CDTPVC
				If !Empty(GV7->GV7_CDTPVC)
					(cAliMKB)->GV3_DSTPVC := Posicione("GV3",1,xFilial("GV7") + GV7->GV7_CDTPVC, "GV3_DSTPVC")
				EndIf
				MsUnlock(cAliMKB)
				GV7->(dbSkip())
			Enddo
		EndIF
		GV9->(dbSkip())
	EndDo
	(cAliMKB)->(dbGoTop())
	RestArea(aAreaGV7)
	RestArea(aAreaGV9)
Return
/*/{Protheus.doc} GFE50CHK

@author siegklenes.beulke
@since 13/09/2013
@version 1.0

@description

Realiza a marcação de um registro na tabela temporária
Uso em GFEA50NEG

@example

GFE50CHK()

/*/
Static Function GFE50CHK()
	Local nMark := 0
	Local aArea := (cAliMKB)->(GetArea())
	dbSelectArea(cAliMKB)
	(cAliMKB)->(dbSetOrder(2))
	(cAliMKB)->(dbSeek(cMarca))
	While !(cAliMKB)->(Eof()) .And. nMark <= 1
		If IsMark('OK',cMarca)
			nMark++
		EndIf
		(cAliMKB)->(dbSkip())
	EndDo
	RestArea(aArea)
	If nMark == 1 .And. !IsMark('OK',cMarca)
		Help(,,'HELP',, "Somente um registro pode estar selecionado", 1, 0)
		lRet := .F.
	Else
		RecLock(cAliMKB,.F.)
		(cAliMKB)->OK := If(IsMark('OK',cMarca),"  ",cMarca)
		MsUnLock(cAliMKB)
	EndIf
Return

/*/{Protheus.doc} GFE50NEGOK

@author siegklenes.beulke
@since 13/09/2013
@version 1.0

@description

Retorna um array com as informações de tipo de operação, classificação de frete e código do tipo de veiculo

@example

aRet := GFE50NEGOK() // [GV9_CDTPOP,GV9_CDTPOP,GV7_CDTPVC]

/*/

Static Function GFE50NEGOK()
	Local lRet := .T.
	Local nMark := 0
	Local aAreaMKB := (cAliMKB)->(GetArea())

	dbSelectArea(cAliMKB)
	dbSetOrder(2)

	dbSeek(cMarca)
	While !(cAliMKB)->(Eof()) .And. nMark <= 1
		If IsMark('OK',cMarca)
			nMark++
			Exit
		EndIf
		(cAliMKB)->(dbSkip())
	EndDo

	If nMark == 0
		Help(,,'HELP',, "É necessário selecionar ao menos um registro", 1, 0)
		lRet := .F.
	EndIF

	If lRet
		dbSeek(cMarca)
		If !(cAliMKB)->(Eof())

				aAdd(aRetorno,(cAliMKB)->GV9_CDTPOP)
				aAdd(aRetorno,(cAliMKB)->GV9_CDCLFR)
				aAdd(aRetorno,(cAliMKB)->GV7_CDTPVC)

		EndIf
	EndIf
	RestArea(aAreaMKB)
Return aRetorno

// Função que avalia um bloco de código ou uma string com nome de função e executa

Static Function GFE50NGEND(oDlg)
	If Type("_uRetorno") == "C"
		&(_uRetorno+"(aRetorno)")
	ElseIf Type("_uRetorno") == "B"
		Eval(_uRetorno,aRetorno)
	EndIf
	GfeDelTab(cAliMKB)
	oDlg:End()
Return

// Função que grava no model ativo as alterações

Function GFE50GRNEG(aRet)
	Local oModel := FWModelActive()
	Local oView := FWViewActive()

	oModel:LoadValue("GFEA050_GWN","GWN_CDTPOP",aRet[1])
	oModel:LoadValue("GFEA050_GWN","GWN_CDCLFR",aRet[2])
	oModel:LoadValue("GFEA050_GWN","GWN_CDTPVC",aRet[3])

	oMod:LMODIFY:=.T.
	oView:Refresh()

Return


// Efetua o retorno de um romaneio de frota dedica
Function GFEA050RET()
	Local dDataRet
	Local cHoraRet
	Local cHod
	//gfexFunB
	If !GFEVerComp("U_GFE11I22","Para utilizar o processo de retorno é necessário executar o compatibilizador U_GFE11I22")
		Return .F.
	EndIf

	If Empty(GWN->GWN_DTSAI) .Or. Empty(GWN->GWN_HRSAI)
		HELP(,,'HELP',, "Necessário preencher a data e hora de saída do Romaneio.",1,0)
		Return .F.
	EndIf

	dDataRet 	:= GWN->GWN_DTRET
	cHoraRet 	:= GWN->GWN_HRRET
	nHod		:= GWN->GWN_HODRET

	If Empty(dDataRet)
		dDataRet:= Date()
	EndIf

	If Empty(cHoraRet)
		cHoraRet:= SubStr(Time(),1,5)
	EndIf

	DEFINE MSDIALOG oDlgRet TITLE "Informar o Retorno" From 4,0 To 13,34 OF oMainWnd //"Liberar"

	@  4, 006  SAY "Data do Retorno" SIZE 70,7 PIXEL OF oDlgRet //"Romaneio:"
	@ 19, 006  SAY "Hora do Retorno" SIZE 70,7 PIXEL OF oDlgRet //"Data de Saída:"
	@ 34, 006  SAY "Hodômetro Retorno" SIZE 70,7 PIXEL OF oDlgRet //"Hora de Saída:"

	@  3, 060  MSGET dDataRet  When .T. PICTURE "99/99/9999" SIZE 45,7 PIXEL OF oDlgRet hasbutton
	@ 18, 060  MSGET cHoraRet  When .T. PICTURE "@R 99:99" SIZE 15,7 PIXEL OF oDlgRet Valid GFEVLDHR(cHoraRet)
	@ 33, 060  MSGET nHod		  When .T. picture "999999" 	SIZE 15,7 PIXEL OF oDlgRet


	TButton():New( 50, 5, "OK", oDlgRet,{||If (GFE50GRAVR(dDataRet,cHoraRet,nHod),oDlgRet:End(),Nil)},;
	25, 10,,,.F.,.T.,.F.,,.F.,,,.F. )

	TButton():New( 50, 35, "Cancelar", oDlgRet,{||oDlgRet:End()},25, 10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Cancelar"



	ACTIVATE MSDIALOG oDlgRet CENTERED
Return

Function GFE50GRAVR(cDataRet,cHoraRet,nHod)
	Local lRet := .T.

	If !Empty(GWN->GWN_DTSAI) .And. !Empty(cDataRet) .And. DTOS(GWN->GWN_DTSAI)>= DTOS(cDataRet)
		If !Empty(GWN->GWN_HRSAI) .And. !Empty(cHoraRet) .And. StrTran(GWN->GWN_HRSAI,":") > cHoraRet
			HELP(,,"HELP",,"Data/Hora de Retorno não pode ser menor que a Data de Saída (" + DTOC(GWN->GWN_DTSAI) + " " + GWN->GWN_HRSAI +  ")",1,0)
			lRet:= .F.
		ElseIf DTOS(GWN->GWN_DTSAI)> DTOS(cDataRet)
			HELP(,,"HELP",,"Data de Retorno não pode ser menor que a Data de Saída (" + DTOC(GWN->GWN_DTSAI) + ")",1,0)
			lRet := .F.
		EndIf
	ElseIf !Empty(cDataRet) .And. Empty(cHoraRet)
		HELP(,,"HELP",,"Hora de Retorno deve estar preenchido caso a Data de Retorno esteja.",1,0)
		lRet:= .F.
	EndIf

	If GWN->GWN_HODSAI > nHod
		HELP(,,"HELP",,"Valor do hodômetro de retorno deve ser maior do que hodômetro de saída.",1,0)
		lRet:= .F.
	EndIf

	If lRet
		dbSelectarea("GWN")
		Reclock("GWN",.F.)
			GWN->GWN_DTRET :=cDataRet
			GWN->GWN_HRRET :=cHoraRet
			GWN->GWN_HODRET:=nHod
		MsUnlock("GWN")
		MSGINFO("Informações gravadas com sucesso!")
	EndIf
Return lRet

/*/{Protheus.doc} GFEA050EXPer

@author Alexandre José Cuchi
@since 28/03/2014
@version 1.0

@description

Função para verificar a existencia de grupo de perguntas ou existencia de pergunta, retorna .T. caso encontre o grupo, se não retorna .F.

@Param

cGrupo := Nome do grupo de perguntas, Tipo Caracter

cOrdem := Ordem do pergunte pesquisado

cPergunta := nome do campo do pergunte para ser comparado

lRet := retorna .T. caso encontre o registro procurado.

@example

If GFEA050EXPer("GFEA000",'01',"Filial ?")
EndIf
/*/

Function GFEA050ExPer(cGrupo,cOrdem,cPergunta) // Função verifica a existencia do pergunte
	Local   AreaSX1   := SX1->(GetArea())
	Local   lRet 	    := .F.
	Default cPergunta := ""
	Default cOrdem    := ""

	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )

	If SX1->( dbSeek( PadR(cGrupo,10) + cOrdem ) )
		If Empty(cPergunta)
			lRet := .T.
		Else
			If AllTrim( SX1->X1_PERGUNT ) == AllTrim( cPergunta )
				lRet := .T.
			EndIf
		EndIf
	EndIf

	RestArea(AreaSX1)

Return lRet

Static Function ParamF12()
	If Pergunte("GFEA050F12", .T.)
		cParamF12 := MV_PAR01
	EndIf
Return

/*--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA50ACT
Função chamada após a ativação do Model

@sample
GFEA50ACT(oModel)

@author Lucas Manolli de Oliveira Cristo
@since 14/08/2014
@version 1.0
--------------------------------------------------------------------------------------------------*/

Function GFEA50ACT(oModel)
Local oModelGWN := oModel:GetModel("GFEA050_GWN")
Local aFieldGWN := oModelGWN:GetStruct():aFields
Local nI
lOCAL CNRCIDD := ALLTRIM(GWN->GWN_NRCIDD)
//Neste array contem os campos que será copiado do romaneio pai - caso necessite que um campo seja limpado é so retira-lo deste array
Local aCmpGWN := {"GWN_FILIAL",;
					"GWN_NRROM",; 
					"GWN_CDTPOP",; 
					"GWN_CDCLFR",; 
					"GWN_CDTRP",; 
					"GWN_CDMTR",; 
					"GWN_CDMTR2",; 
					"GWN_CDTPVC",; 
					"GWN_PLACAD",; 
					"GWN_PLACAT",; 
					"GWN_PLACAM",; 
					"GWN_SIT",; 
					"GWN_DTIMPL",; 
					"GWN_HRIMPL",; 
					"GWN_CALC",; 
					"GWN_USUIMP",; 
					"GWN_ORI",; 
					"GWN_PRIOR",; 
					"GWN_DISTAN",; 
					"GWN_NRCIDD",;
					"GWN_NMCIDD",; 
					"GWN_CEPD", ;
					"GWN_BLOQPF",; 
					"GWN_OBS",  ;
					"GWN_MTCALC",; 
					"GWN_RASTR",  ;
					"GWN_DTRET", ;
					"GWN_HRRET", ;
					"GWN_HODSAI", ;
					"GWN_HODRET", ;
					"GWN_FECHAM", ;
					"GWN_DTFECH", ;
					"GWN_NRCIDO", ;
					"GWN_NMCIDO", ;
					"GWN_CEPO", ;
					"GWN_MOTREA",; 
					"GWN_DTREAB", ;
					"GWN_HRREAB", ;
					"GWN_DSREAL",;
					"GWN_VPNMOP",;
					"GWN_DSCLFR",;
					"GWN_USUREA"} 


If IsInCallStack("GFEA050") .And. lCopy

	For nI := 1 To Len(aFieldGWN)

		If aFieldGWN[nI][3] == "GWN_SIT"
			oModelGWN:SetValue(aFieldGWN[nI][3], "1")
		ElseIf aFieldGWN[nI][3] == "GWN_FILIAL"
			oModelGWN:SetValue(aFieldGWN[nI][3], xFilial())
		ElseIf aFieldGWN[nI][3] == "GWN_NRROM"
			// necesario deixar assim somente para startar o getxnum do dicionario
		ElseIf aFieldGWN[nI][3] == "GWN_CALC"
			oModelGWN:SetValue(aFieldGWN[nI][3], "2")
		ElseIf aFieldGWN[nI][3] == "GWN_USUIMP"
			oModelGWN:SetValue(aFieldGWN[nI][3], cUserName)
		ElseIf aFieldGWN[nI][3] == "GWN_AGRUP"
			oModelGWN:SetValue(aFieldGWN[nI][3], "2")
		ElseIf aFieldGWN[nI][3] == "GWN_DTIMPL"
			oModelGWN:SetValue(aFieldGWN[nI][3], Date())
		ElseIf aFieldGWN[nI][3] == "GWN_ORI"
			oModelGWN:SetValue(aFieldGWN[nI][3], "1")
		ElseIf aFieldGWN[nI][3] == "GWN_HRIMPL"
			oModelGWN:SetValue(aFieldGWN[nI][3], SUBSTR(TIME(), 1, 2)+":"+SUBSTR(TIME(), 4, 2))
		ElseIf aFieldGWN[nI][14] 
			Loop
		ElseIf aScan( aCmpGWN, {|x| x == aFieldGWN[nI][3] } ) > 0 
			oModelGWN:SetValue(aFieldGWN[nI][3], &("GWN->"+aFieldGWN[nI][3]))
		Else
			oModel:ClearField("GFEA050_GWN", aFieldGWN[nI][3])
		EndIf

	Next nI

	lCopy := .F.

EndIf

Return Nil

/*--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA44COPY
Rotina que executa a view quando for cópia do Romaneio

@sample
GFEA50COPY()

@author Lucas Manolli de Oliveira Cristo
@since 06/08/2014
@version 1.0
--------------------------------------------------------------------------------------------------*/

Function GFEA50COPY()

	lCopy := .T.

	FWExecView("Cópia","GFEA050",3,,{|| .T.}) //"Cópia"

Return

