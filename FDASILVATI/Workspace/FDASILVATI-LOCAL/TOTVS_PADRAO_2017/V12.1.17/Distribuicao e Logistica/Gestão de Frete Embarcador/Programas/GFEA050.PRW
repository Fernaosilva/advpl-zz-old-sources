#INCLUDE "GFEA050.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
 
#DEFINE CPESO 1
#DEFINE CVAL  2
#DEFINE CVOL  3
#DEFINE CQTDE 4

// SONARQUBE - CA1003: Uso não permitido de chamada de API em LOOP

Static s_GFEI20_1 := SuperGetMV("MV_GFEI20",, '1')
Static s_GFEI20_2 := SuperGetMV('MV_GFEI20',,'2')
Static s_INTFRE   := SuperGetMV('MV_INTFRE',.F.,'1')
Static s_RENTNP   := SuperGetMV("MV_RENTNP",.F.,"1")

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
	Private dData
	Private cHora
	Private lExcluir := .F.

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
	Local aRotina2 := {} //Submenu

	Aadd(aRotina2, {"Incluir", "GFEA50REDP(1)", 0, 4 } )
	Aadd(aRotina2, {"Alterar", "GFEA50REDP(2)", 0, 4 } )
	//-------------------------------------------------------
	// Adiciona botões do browse
	//-------------------------------------------------------
	ADD OPTION aRotina TITLE	STR0002					ACTION "AxPesqui"					OPERATION  1 ACCESS 0 //"Pesquisar"
	ADD OPTION aRotina TITLE	STR0003					ACTION "VIEWDEF.GFEC050"			OPERATION  2 ACCESS 0 //"Visualizar"
	ADD OPTION aRotina TITLE	STR0004					ACTION "VIEWDEF.GFEA050"			OPERATION  3 ACCESS 0 //"Incluir"
	ADD OPTION aRotina TITLE	STR0005					ACTION "GFEA050ALT()"				OPERATION  4 ACCESS 0 //"Alterar"
	ADD OPTION aRotina TITLE	STR0006					ACTION "GFEA050EXC()"				OPERATION  5 ACCESS 0 //"Excluir"
	ADD OPTION aRotina TITLE	STR0014					ACTION "GFEDOCCAR()"				OPERATION 14 ACCESS 0 //"Doc. Carga"
	ADD OPTION aRotina TITLE	STR0010					ACTION "GFE050CALC()"				OPERATION 12 ACCESS 0 //"Calcular"
	ADD OPTION aRotina TITLE	STR0007					ACTION "GFEA050BLO()"				OPERATION  9 ACCESS 0 //"Bloq./Desbloq."
	ADD OPTION aRotina TITLE	STR0008					ACTION "GFEA050LIB()"				OPERATION 10 ACCESS 0 //"Liberar"
	ADD OPTION aRotina TITLE	"Inf. Rastr."			ACTION "GFEA050INF()"				OPERATION 10 ACCESS 0 //"Inf. Rastr."
	ADD OPTION aRotina TITLE	STR0009					ACTION "GFEA050REA()"				OPERATION 11 ACCESS 0 //"Reabrir"
	ADD OPTION aRotina TITLE	STR0011					ACTION "GFEA050ENT()"				OPERATION 13 ACCESS 0 //"Entrega"
	ADD OPTION aRotina TITLE	"Retorno"				ACTION "GFEA050RET()"				OPERATION 14 ACCESS 0 //"Retorno"
	ADD OPTION aRotina TITLE	STR0045					ACTION "GFE050AJUS()"				OPERATION 15 ACCESS 0 //"Ajuste"
	ADD OPTION aRotina TITLE	"Enviar xml nfe"		ACTION "GFE050PMAI()"				OPERATION 15 ACCESS 0
	ADD OPTION aRotina TITLE 	"Redespachantes"		ACTION aRotina2						OPERATION  4 ACCESS 0 //"Redespachantes"
	ADD OPTION aRotina TITLE 	"Partida Viagem"		ACTION "GFE050PVIA()"				OPERATION 16 ACCESS 0
	ADD OPTION aRotina TITLE	STR0012					ACTION "GFEA50COPY()"				OPERATION 6  ACCESS 0  	//"Copiar"
	ADD OPTION aRotina TITLE	STR0013					ACTION "VIEWDEF.GFEA050"			OPERATION 8  ACCESS 0 //"Imprimir"
	ADD OPTION aRotina TITLE	"Combinar"				ACTION "GFE050COMB()"				OPERATION 17 ACCESS 0 //"Combinar"
	ADD OPTION aRotina TITLE	"Roteiro"				ACTION "GFEA050E(GWN->GWN_NRROM)"	OPERATION 16 ACCESS 0
	ADD OPTION aRotina TITLE	"Desfazer Combinado"	ACTION "GFE050DESC()"				OPERATION 18 ACCESS 0 //"Desf. Comb."
		
	If ExistBlock("XGFEA050")
		aRotAdic := ExecBlock("XGFEA050 ",.F.,.F.)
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
	Local oStructGWN := FWFormStruct(1,"GWN")
	Local aAux

	aAux := FwStruTrigger(;
	'GWN_VIAGEM'                    							,; // Campo de Dominio (tem que existir no Model)
	'GWN_VIAGEM'                 								,; // Campo de ContraDominio (tem que existir no Model)
	'GFEA050PVG()' 	,; // Regra de Preenchimento
	,; // Se posicionara ou não antes da execução do gatilhos (Opcional)
	,; // Alias da tabela a ser posicionada (Obrigatorio se lSeek = .T.)
	,; // Ordem da tabela a ser posicionada (Obrigatorio se lSeek = .T.)
	,; // Chave de busca da tabela a ser posicionada (Obrigatorio se lSeek = .T)
	)  // Condição para execução do gatilho (Opcional)

	//  aAux tem o conteudo
	// [01] Id do campo de origem
	// [02] Id do campo de destino
	// [03] Bloco de codigo de validação da execução do gatilho
	// [04] Bloco de codigo de execução do gatilho
	oStructGWN:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4] )

	// cID     IdentIficador do modelo
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição
	oModel := MPFormModel():New("GFEA050", /*bPre*/, { |oX| GFEA050POS( oX ) } /*bPost*/, {|oX| GFEA50CMT(oX)}/*bCommit*/, /*bCancel*/)
	// cId          IdentIficador do modelo
	// cOwner       IdentIficador superior do modelo
	// oModelStruct Objeto com  a estrutura de dados
	// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
	// bPost        Code-Block de validação do formulário de edição
	// bLoad        Code-Block de carga dos dados do formulário de edição
	oModel:AddFields("GFEA050_GWN", Nil, oStructGWN,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetPrimaryKey({"GWN_FILIAL", "GWN_NRROM"})


	oModel:SetActivate({|oMod| GFEA50ACT(oMod)})

	oModel:SetVldActivate({|oModel| GFEA50VLD(oModel)})

Return oModel

Function GFEA050PVG()
	Local nVal 	:= 0
	Local oMdlAct := FwModelActive()
	Local oVwAct 	:= FwViewActive()
	Local aQtdes
	Local cViagem := oMdlAct:GetModel("GFEA050_GWN"):GetValue("GWN_VIAGEM")

	oMdlAct:lModify := .T.
	If !Empty(cViagem)

		If oMdlAct:GetOperation() == MODEL_OPERATION_INSERT
			aQtdes := GFE58OUTCARGA('','',cViagem)
		Else
			aQtdes := GFE58OUTCARGA(GWN->GWN_FILIAL,GWN->GWN_NRROM,cViagem)
		EndIf

		If oMdlAct:GetModel("GFEA050_GWN"):HasField("GWN_CPESO")
			oMdlAct:GetModel("GFEA050_GWN"):LoadValue("GWN_CPESO", aQtdes[CPESO])
		EndIf

		If oMdlAct:GetModel("GFEA050_GWN"):HasField("GWN_CVAL" )
			oMdlAct:GetModel("GFEA050_GWN"):LoadValue("GWN_CVAL" , aQtdes[CVAL ])
		EndIf

		If oMdlAct:GetModel("GFEA050_GWN"):HasField("GWN_CVOL" )
			oMdlAct:GetModel("GFEA050_GWN"):LoadValue("GWN_CVOL" , aQtdes[CVOL ])
		EndIf

		If oMdlAct:GetModel("GFEA050_GWN"):HasField("GWN_CQTDE")
			oMdlAct:GetModel("GFEA050_GWN"):LoadValue("GWN_CQTDE", aQtdes[CQTDE])
		EndIf

		nVal := aQtdes[CPESO]
	Else
		If oMdlAct:GetModel("GFEA050_GWN"):HasField("GWN_CPESO")
			oMdlAct:GetModel("GFEA050_GWN"):LoadValue("GWN_CPESO", 0)
		EndIf
		If oMdlAct:GetModel("GFEA050_GWN"):HasField("GWN_CVAL" )
			oMdlAct:GetModel("GFEA050_GWN"):LoadValue("GWN_CVAL" , 0)
		EndIf
		If oMdlAct:GetModel("GFEA050_GWN"):HasField("GWN_CVOL" )
			oMdlAct:GetModel("GFEA050_GWN"):LoadValue("GWN_CVOL" , 0)
		EndIf
		If oMdlAct:GetModel("GFEA050_GWN"):HasField("GWN_CQTDE")
			oMdlAct:GetModel("GFEA050_GWN"):LoadValue("GWN_CQTDE", 0)
		EndIf
	EndIf

	If oVwAct != Nil .AND. oVwAct:LACTIVATE
		oVwAct:lModify := .T.
		oVwAct:Refresh()
	EndIf

Return cViagem

//-------------------------------------------
//Função para validar a manipulação do model
//-------------------------------------------

Function GFEA50VLD(oModel)

	Local nOp := oModel:GetOperation()

	If (nOp == MODEL_OPERATION_UPDATE .OR. nOp == MODEL_OPERATION_DELETE)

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
	oStructGWN:AddGroup("GrpViag", "Consolidação de carga", "", 2)
	oStructGWN:AddGroup("GrpObs", "Observações"          , "", 2) // "Observações"
	oStructGWN:AddGroup("GrpRea", "Reabertura"           , "", 2) // "Reabertura"
	oStructGWN:AddGroup("GrpCtr", "Controle"             , "", 2) // "Controle"

	oStructGWN:SetProperty("GWN_NRROM", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGWN:SetProperty("GWN_CDTRP", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGWN:SetProperty("GWN_DSTRP", MVC_VIEW_GROUP_NUMBER, "GrpId")

	If oStructGWN:HasField("GWN_TOTALT")
		// Mostra os campos totalizadores somente se for configurado como browse
		If GetSx3Cache("GWN_TOTVOL","X3_BROWSE") == "N"
			oStructGWN:RemoveField("GWN_TOTVOL")
		EndIf
		If GetSx3Cache("GWN_TOTPER","X3_BROWSE") == "N"
			oStructGWN:RemoveField("GWN_TOTPER")
		EndIf
		If GetSx3Cache("GWN_TOTPEC","X3_BROWSE") == "N"
			oStructGWN:RemoveField("GWN_TOTPEC")
		EndIf
		If GetSx3Cache("GWN_TQTVOL","X3_BROWSE") == "N"
			oStructGWN:RemoveField("GWN_TQTVOL")
		EndIf
		If GetSx3Cache("GWN_TOTALT","X3_BROWSE") == "N"
			oStructGWN:RemoveField("GWN_TOTALT")
		EndIf
	EndIf

	If oStructGWN:HasField("GWN_VIAGEM")
		oStructGWN:SetProperty("GWN_VIAGEM", MVC_VIEW_GROUP_NUMBER, "GrpViag")
	EndIf

	If oStructGWN:HasField("GWN_CPESO")
		oStructGWN:SetProperty("GWN_CPESO", MVC_VIEW_GROUP_NUMBER, "GrpViag")
	EndIf

	If oStructGWN:HasField("GWN_CVOL")
		oStructGWN:SetProperty("GWN_CVOL", MVC_VIEW_GROUP_NUMBER, "GrpViag")
	EndIf

	If oStructGWN:HasField("GWN_CVAL")
		oStructGWN:SetProperty("GWN_CVAL", MVC_VIEW_GROUP_NUMBER, "GrpViag")
	EndIf

	If oStructGWN:HasField("GWN_CQTDE")
		oStructGWN:SetProperty("GWN_CQTDE", MVC_VIEW_GROUP_NUMBER, "GrpViag")
	EndIf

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
	If GWN->(FieldPos("GWN_LACRE"))> 0
		oStructGWN:SetProperty("GWN_LACRE",  MVC_VIEW_GROUP_NUMBER, "GrpMot")
	EndIf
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
	If GFXCP12117("GWN_ENVNFE") == .T.
		oStructGWN:SetProperty("GWN_ENVNFE", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	EndIf
	If GFXCP12117("GWN_MOTNFE") == .T.
		oStructGWN:SetProperty("GWN_MOTNFE", MVC_VIEW_GROUP_NUMBER, "GrpCtr")
	EndIf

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
	If AliasInDic('GWP')
		oView:AddUserButton( 'Viagem/Consolidação', 'MAGIC_BMP', {|oModel| GFE50NVG(oModel)} )
	EndIf

	If GFXCP12118("GWT_NRROM")
		If lExcluir = .T.
			oView:AddUserButton( 'Roteiro', 'MAGIC_BMP', {|oModel| GFEA050E(GWN_NRROM,,2)} )
		EndIf
	EndIf
	
	lExcluir := .F.
	
Return oView

/*
Integração Com OMS - Desabilita campos
X3_WHEN do campo GWN_CDTRP.
*/
Function GFEA050WCT()
Return Inclui .OR. GetMv("MV_GFEI12") $ "2N" .OR. GWN->GWN_ORI $ "14"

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
	Local lPedHD := .F.

	//Ponto de entrada validação Vicunha
	If ExistBlock("GFEA0506")
		If ExecBlock("GFEA0506",.F.,.F.,{"1"})
			Return
		EndIf
	EndIf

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

		If ExistBlock("XAliMKB2")
			lPedHD := ExecBlock("XAliMKB2",.F.,.F.,nil)
		EndIf

		If IIF(lPedHD,GFEA050B(cParamF12),GFEA050A(cParamF12))  // 1-Romaneio Calculado

			If GWN->GWN_CALC != "2"
				RecLock("GWN", .F.)
				GWN->GWN_CALC := "4" // Romaneio necessita recálculo
				GWN->GWN_MTCALC := "Foram adicionados ou retirados Documentos de Carga relacionados ao Romaneio."
				GWN->GWN_DTCALC := CToD("  /  /    ")
				GWN->GWN_HRCALC := ""
				MsUnLock("GWN")
			EndIf

			If FindFunction("GFE58ATVG") .AND. GWN->(FieldPos("GWN_VIAGEM")) > 0 .AND. !Empty(GWN->GWN_VIAGEM)
				GFE58ATVG(GWN->GWN_VIAGEM,'4',"Foram adicionados ou retirados Documentos de Carga relacionados ao Romaneio " + GWN->GWN_NRROM + ".",CToD("  /  /    "),'',GWN->GWN_FILIAL,GWN->GWN_NRROM,.T.)
			EndIf
			If GWN->GWN_CALC != "2"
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

	//Ponto de entrada validação Vicunha
	If ExistBlock("GFEA0506")
		If ExecBlock("GFEA0506",.F.,.F.,{"4"})
			Return .F.
		EndIf
	EndIf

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

	//Ponto de entrada validação Vicunha
	If ExistBlock("GFEA0506")
		If ExecBlock("GFEA0506",.F.,.F.,{"3"})
			Return .F.
		EndIf
	EndIf

	lExcluir := .T. // Variável para criar grid de roteiro se for exclusão
	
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
	EndIf

	If GFEVerCmpo({"GWN_FECHAM"}) .AND. GWN->GWN_FECHAM == "3"
		GFEMsgErro("Apuração do período de fechamento está efetuado, portanto não é possível reabrir o Romaneio")
		Return .F.
	EndIf

	If GWN->(FieldPos("GWN_VIAGEM")) > 0 .AND. !Empty(GWN->GWN_VIAGEM)
		If PosicionaGWP()
			If GWP->GWP_SIT == '2'
				GFEMsgErro("Já ocorreu a partida da viagem " + GWP->GWP_VIAGEM + " que está relacionada, portanto não é possível reabrir o Romaneio")
				Return .F.
			EndIf
		Else
			Return .F.
		EndIf
	EndIf

	//Ponto de entrada validação Vicunha
	If ExistBlock("GFEA0506")
		If ExecBlock("GFEA0506",.F.,.F.,{"2"})
			Return .F.
		EndIf
	EndIf

	// Validar se o romaneio possui cálculos vinculados a contrato com autônomo
	dbSelectArea("GWF")
	GWF->( dbSetOrder(4) )
	GWF->( dbSeek(xFilial("GWF") + GWN->GWN_NRROM) )
	While !GWF->( Eof() ) .AND. GWF->GWF_FILIAL == xFilial("GWF") .AND. GWF->GWF_NRROM == GWN->GWN_NRROM

		If !Empty(GWF->GWF_NRCONT)
			GFEMsgErro(STR0089) //"Romaneio possui cálculos vinculados a contrato e não pode ser reaberto."
			Return .F.
		EndIF

		dbSelectArea("GWJ")
		GWJ->( dbSetOrder(1) )
		If GWJ->( dbSeek(GWF->GWF_FILPRE + GWF->GWF_NRPREF) ).AND. GWJ->GWJ_SIT <> "4"
			GFEMsgErro(STR0103 + ". " + STR0020 + ".")
			Return .F.
		EndIf

		GWF->( dbSkip() )

	EndDo

	dbSelectArea("GW1")
	GW1->( dbSetOrder(9) )
	GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
	While !GW1->( Eof() ) .AND. GW1->GW1_FILIAL == xFilial("GW1") .AND. GW1->GW1_NRROM == GWN->GWN_NRROM

		dbSelectArea("GWU")
		GWU->( dbSetOrder(1) )
		GWU->( dbSeek(GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC) )
		While !GWU->( Eof() ) .AND.  xFilial("GWU") == GWU->GWU_FILIAL .AND. GW1->GW1_CDTPDC == GWU->GWU_CDTPDC ;
		.AND. GW1->GW1_EMISDC == GWU->GWU_EMISDC	.AND. 	GW1->GW1_SERDC == GWU->GWU_SERDC .AND. GW1->GW1_NRDC == GWU->GWU_NRDC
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
		If ValType(aRetPE) == 'A' .AND. !Empty(aRetPE)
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

	//Ponto de entrada Vicunha
	If lRet .AND. ExistBlock("GFEA0507")
		ExecBlock("GFEA0507",.F.,.F.)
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

		While !GW1->( Eof() ) .AND. GW1->GW1_FILIAL == GWN->GWN_FILIAL .AND. GW1->GW1_NRROM == GWN->GWN_NRROM

			RecLock('GW1', .F.)
			GW1->GW1_DTSAI := STOD("  /  /  ")
			GW1->GW1_HRSAI := ""
			If s_GFEI20_1 == '1'
				If GFEVerCmpo({"GW1_SITFT"})
					GW1->GW1_SITFT := "5"
				EndIf
			EndIf
			GW1->( MsUnLock() )

			//Limpa a data de previsão de entrega dos trechos
			GWU->(dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))

			While !GWU->( Eof() )	.AND. GW1->GW1_FILIAL == GWU->GWU_FILIAL;
			.AND. GW1->GW1_CDTPDC == GWU->GWU_CDTPDC;
			.AND. GW1->GW1_EMISDC == GWU->GWU_EMISDC;
			.AND. GW1->GW1_SERDC  == GWU->GWU_SERDC;
			.AND. GW1->GW1_NRDC   == GWU->GWU_NRDC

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

	//Ponto de entrada validação Vicunha
	If ExistBlock("GFEA0506")
		If ExecBlock("GFEA0506",.F.,.F.,{"5"})
			Return
		EndIf
	EndIf

	dbSelectArea("GW1")
	GW1->( dbSetOrder(9) )
	GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )

	While !GW1->( Eof() ) .AND. GW1->GW1_FILIAL == xFilial("GW1") .AND. GW1->GW1_NRROM == GWN->GWN_NRROM
		dbSelectArea("GWH")
		GWH->( dbSetOrder(2) )
		GWH->( dbSeek(xFilial("GWH") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )

		While !GWH->( Eof() ) .AND. GWH->GWH_FILIAL == xFilial("GWH") .AND. GWH->GWH_CDTPDC == GW1->GW1_CDTPDC .AND. GWH->GWH_EMISDC == GW1->GW1_EMISDC ;
		.AND. GWH->GWH_SERDC == GW1->GW1_SERDC .AND. GWH->GWH_NRDC == GW1->GW1_NRDC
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

Function GFEA050LIB(lAuto,cMsg,dData,cHora)//sempre passar o parametro cMsg por referencia
	Local oDlg
	Local oGet
	Local cNrRom 	:= GWN->GWN_NRROM
	Local cRastr 	:= GWN->GWN_RASTR
	Local lRet   	:= .T.
	Local lRetPto
	Local nHod
	Local lWhenHod:= .T.

	Default dData := DDATABASE
	Default cHora := SubStr(Time(), 1, 5)
	Default lAuto	:= .F.
	Default cMsg	:= ""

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
		lRet := GFE50VALVP(GWN->GWN_CDTPOP,GWN->GWN_VPVAL, GWN->GWN_CDTRP, @cMsg)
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
			If !IsBlind()
				Processa({|| lRet:= GFEABTOK(dData, cHora,GWN->GWN_RASTR,,@cMsg) })
			Else
				lRet:= GFEABTOK(dData, cHora,GWN->GWN_RASTR,,@cMsg)
			EndIf
		EndIf

	EndIf

	//Ponto de entrada validação Vicunha
	If lRet .AND. ExistBlock("GFEA0505")
		ExecBlock("GFEA0505",.F.,.F.)
	EndIf
	
	If lRet
		If !IsBlind()
			Processa({|| GFE050MAIL(.F.)},'Enviando e-mail aos destinatários do romaneio ' + GWN->GWN_NRROM)
		Else
			GFE050MAIL(.F.)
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
	Local cMsg 		:= ""
	Local dDtSai
	Local nTotRomanP 	:= 0
	Local nErroRoman 	:= 0
	Local nCalcRoman 	:= 0
	Local GFELog     	:= GFEViewProc():New()
	Local cFiltro		:= "@"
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

		If (Empty(dDtCriaDe ) .OR. DToS(GWN->GWN_DTIMPL) >= DToS(dDtCriaDe ));
		.AND. (Empty(dDtCriaAte) .OR. DToS(GWN->GWN_DTIMPL) <= DToS(dDtCriaAte))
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
	Local lRet 		:= .T.
	Local lCalcAuto 	:= .F.
	Local lSitFT 		:= .F.
	Local aAreaGW1 	:= GW1->(GetArea())
	Local aRetVld

	Default cMsg 		:= ""

	//Verifica se o Romaneio será liberado para um cálculo automático
	If  GFEVerCmpo( {"GV5_CALC","GW1_CALCAT"}) .AND. GW1->GW1_NRROM == GWN->GWN_NRROM  .AND. (GW1->GW1_CALCAT == "1" .OR. Empty(GW1->GW1_CALCAT)) .AND. Posicione("GV5",1,xFilial("GV5")+GW1->GW1_CDTPDC,"GV5_CALC") == "2"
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
	
	aRetVld := GFE50AVLIB(GWN->GWN_FILIAL, GWN->GWN_NRROM, dData, cHora)
	
	if aRetVld[1] = .F.
		GFEHelp("Romaneio não pode ser liberado: " + aRetVld[2], "Informe uma data superior a data de emissão do Documento de Carga","GFEA05001")
		Return .F.
	EndIf

	If lRet
		lSitFT := GfeVerCmpo({"GW1_SITFT"})

		GW1->( dbSetOrder(9) )
		GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
		While !GW1->( Eof() ) .AND. xFilial("GW1") == GW1->GW1_FILIAL .AND. GW1->GW1_NRROM == GWN->GWN_NRROM

			RecLock('GW1', .F.)
			GW1->GW1_DTSAI := dData
			GW1->GW1_HRSAI := cHora
			GW1->( MsUnLock() )

			If lSitFT

				GV5->( dbSetorder(1) )
				If (GV5->( dbSeek(xFilial("GV5")+GW1->GW1_CDTPDC) ) .AND. GV5->GV5_SENTID == '1') .OR. s_GFEI20_2 != '1'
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
			If GfeVerCmpo({"GWN_HODSAI"}) .AND. nHodo != Nil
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
				aPontEnt := ExecBlock("GFEA0501",.F.,.F.,{GWN->GWN_FILIAL, GWN->GWN_NRROM})
			EndIf
			// Fim Ponto de Entrada

		Else
			If !lCalcAuto  .AND. Type("_lSemHelp") == "U" // Definir varivel " Private _lSemHelp := .F.", varivel foi declarada nas funções GFEA050LIBL() e  GFEA081.CalculaRomaneios()
				Help( ,, 'HELP',,STR0042, 1, 0,) //"Romaneio não possui documento de carga relacionado"
			EndIf
			cMsg := STR0042
			lRet := .F.
		EndIf

	Else
		If !lCalcAuto .AND. Type("_lSemHelp") == "U"// Definir varivel " Private _lSemHelp := .F.", varivel foi declarada nas funções GFEA050LIBL() e  GFEA081.CalculaRomaneios()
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
	Local nOpc     	:= (oModel:GetOperation())
	Local cGWU_SEQ
	Local cChave   	:= ""
	Local aVinc    	:= {}
	Local lDif 		:= .F.
	Local cCdTrp		:= FwFldGet('GWN_CDTRP')
	Local cViagem 	:= ""
	Local oModelGWN	:= oModel:GetModel('GFEA050_GWN')

	If nOpc == MODEL_OPERATION_INSERT .OR. nOpc == MODEL_OPERATION_UPDATE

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
		If !GFE50VALVP(FwFldGet("GWN_CDTPOP"),FwFldGet("GWN_VPVAL"), FwFldGet("GWN_CDTRP"))
			Return .F.
		EndIF

		If GWN->(FieldPos("GWN_VIAGEM")) > 0 .AND. !Empty(FwFldGet("GWN_VIAGEM"))
			dbSelectarea('GWP')
			If Posicione('GWP',1,xFilial('GWP') + FwFldGet("GWN_VIAGEM"), "GWP_CDTRP") != FwFldGet("GWN_CDTRP")
				GFEMsgErro("Não é possível alterar o transportador quando o romaneio está relacionado a uma viagem.")
				dbSelectArea('GWN')
				Return .F.
			EndIf
			dbSelectArea('GWN')
		EndIf
		
		If GFXCP12117('GU8_CDTPOP')
			GU8->(dbSetOrder(2))
			If GU8->(dbSeek(xFilial('GU8')+FwFldGet('GWN_PLACAD')))
				If !Empty(GU8->GU8_CDTPOP) .And. Alltrim(GU8->GU8_CDTPOP) != Alltrim(FwFldGet('GWN_CDTPOP'))
					Help(,,'HELP',,'O tipo de operação do romaneio deve ser igual ao tipo de operação do veículo informado.',1,0,) 
					Return .F.
				EndIf
			EndIf
		EndIf

		If GFXCP12121('GWN_NRCT')
			// Valida contrato de transporte para o transportador
	    	If !Empty(FwFldGet("GWN_NRCT"))
				GXT->( dbSetOrder(01) )
				If !GXT->( dbSeek(xFilial("GXT")+FwFldGet("GWN_NRCT")) )
					GFEHelp("Contrato de transporte (" + FwFldGet("GWN_NRCT") + ") não existe ","Informe um contrato de transporte (GFEA079) válido. ","Contrato de Transporte")
					Return .F.
				else 
				  	If GXT->GXT_CDTRP !=FwFldGet("GWN_CDTRP")
			  			GFEHelp("Contrato de transporte (" + FwFldGet("GWN_NRCT") + ") pertence ao transportador (" + GXT->GXT_CDTRP + ").","Informe um contrato de transporte (GFEA079) válido para o transportador (" + FwFldGet("GWN_CDTRP") +").","Contrato de Transporte")
						Return .F.
			  		EndIf 
				EndIf
			EndIf			
		EndIf

	EndIf

	If nopc == MODEL_OPERATION_UPDATE

		If GWN->GWN_CDTRP <> cCdTrp .AND. SuperGetMv("MV_GFETRP",.F.,"1") == "2"
			dbSelectArea("GW1")
			GW1->(dbSetOrder(9))
			dbSelectArea("GWU")
			GWU->(dbSetOrder(1))
			If GW1->(dbSeek(GWN->GWN_FILIAL+GWN->GWN_NRROM))
				While !GW1->(Eof()) .AND. GW1->GW1_FILIAL == GWN->GWN_FILIAL .AND. GW1->GW1_NRROM == GWN->GWN_NRROM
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

		GWN->(dbSetOrder(1))

		If  (GWN->GWN_CDCLFR <> FwFldGet( 'GWN_CDCLFR' ) .OR. GWN->GWN_CDTRP  <> FwFldGet( 'GWN_CDTRP'  );
		.OR. GWN->GWN_CDTPVC <> FwFldGet( 'GWN_CDTPVC' ) .OR. GWN->GWN_CDTPOP <> FwFldGet( 'GWN_CDTPOP' );
		.OR. GWN->GWN_NRCIDD <> FwFldGet( 'GWN_NRCIDD' ) .OR. GWN->GWN_CEPD   <> FwFldGet( 'GWN_CEPD'   );
		.OR. GWN->GWN_DISTAN <> FwFldGet( 'GWN_DISTAN' ) .OR. TrocouCrgComp(oModelGWN) ;
		) .AND. FwFldGet( 'GWN_CALC' ) != "2" .AND. GWN->GWN_SIT <> "3"
			
			If IsInCallStack("GFEP001")
				MsgInfo(STR0029) //"Este romaneio precisa ser recalculado"
			EndIf

			RecLock('GWN', .F.)
				GWN->GWN_CALC := "4"
				GWN->GWN_MTCALC := "Foram alteradas informações do Romaneio utilizadas no Cálculo."
				GWN->GWN_DTCALC := CToD("  /  /    ")
				GWN->GWN_HRCALC := ""
			GWN->( MsUnlock() )

		EndIf

		If GWN->GWN_CDTPOP <> FwFldGet('GWN_CDTPOP')
			GW1->( dbSetOrder(9) )
			GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
			While !GW1->( Eof() ) .AND. GW1->GW1_FILIAL == xFilial("GW1") .AND. GW1->GW1_NRROM == GWN->GWN_NRROM
				GV4->( dbSetOrder(1) )
				If GV4->( dbSeek(xFilial("GV4") + FwFldGet('GWN_CDTPOP')) )
					If GV4->GV4_SENTID <> "0"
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

			GWU->( dbSetOrder(1) )
			If GWU->( dbSeek(xFilial('GWU') + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )

				RecLock('GWU', .F.)
					GWU->GWU_CDTRP  := FwFldGet('GWN_CDTRP')
					GWU->GWU_CDTPVC := FwFldGet('GWN_CDTPVC')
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
		If GFEVerCmpo({"GWN_VPVAL"}) .AND. oModel:IsFieldUpdated("GFEA050_GWN","GWN_VPVAL")
			If !Empty(oModel:GetValue("GFEA050_GWN","GWN_VPVAL")) .AND. oModel:GetValue("GFEA050_GWN","GWN_VPVAL") >0
				oModel:LoadValue("GFEA050_GWN", "GWN_VALEP", "2") // Não conferido
			Else
				oModel:LoadValue("GFEA050_GWN", "GWN_VALEP", "1") // Não se aplica
			EndIf
		EndIf

		If GFEVerCmpo({"GWN_VPVAL"}) .AND. Posicione("GV4",1,xFilial("GV4") + oModel:GetValue("GFEA050_GWN","GWN_CDTPOP"),"GV4_PEDAG") == "1"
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
			If GUU->( dbSeek(xFilial("GUU") + aVinc[nCount][1]) ) .AND. Empty(GUU->GUU_CDTRP)

				RecLock("GUU", .F.)
				GUU->GUU_CDTRP := cTransp
				GUU->( MsUnlock() )

			EndIf

		ElseIf aVinc[nCount][2] == "2" //não utilizado else, para ter ceteza que virá apenas 1 ou 2.

			dbSelectArea("GU8")
			GU8->( dbSetOrder(2) )
			If GU8->( dbSeek(xFilial("GU8") + aVinc[nCount][1]) ) // Removido para cadastrar o mesmo veículo para proprietarios diferentes.AND. Empty(GU8->GU8_CDPROP)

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
	Local aAreaGWT	:= {}
	Local aAreaGWR	:= {}
	Local aAreaGWS	:= {}
	Local aDocCarg  := {}
	Local nDC
	
	If GFXCP12117('GWT_NRROM')
		aAreaGWT  := GWT->( GetArea() )
		aAreaGWR  := GWS->( GetArea() )
		aAreaGWS  := GWS->( GetArea() )
	EndIf

	// Documentos de Carga vinculado ao romaneio
	dbSelectArea("GW1")
	GW1->( dbSetOrder(9) )
	GW1->( dbSeek(xFilial("GW1") + nNRROM) )
	While !GW1->( Eof() ) .AND. GW1->GW1_FILIAL == xFilial("GW1") .AND. GW1->GW1_NRROM == nNRROM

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
		
		If GFXCP12117("GW1_SITFRE") .And. s_INTFRE == '2'
			If GW1->GW1_ORIGEM == "2" .And. GW1->GW1_SITFRE != '6'
			 	RecLock("GW1", .F.)
					GW1->GW1_SITFRE := "2"
					GW1->GW1_MOTFRE := "GFEA050 - Exclusão do Romaneio"
					GW1->GW1_DTFRE  := Date()
				GW1->( MsUnLock() )
			EndIf
		EndIf

		// Busca os cálculos do Documento de Carga para a eliminação
		dbSelectArea("GWH")
		GWH->( dbSetOrder(02) )
		GWH->( dbSeek(xFilial("GWH") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
		While !GWH->( Eof() ) .AND. GWH->GWH_FILIAL == xFilial("GWH") .AND. GWH->GWH_EMISDC == GW1->GW1_EMISDC;
		.AND. GWH->GWH_SERDC == GW1->GW1_SERDC .AND. GWH->GWH_NRDC == GW1->GW1_NRDC

			// Elimina o calculo e seus relacionamentos, na função já verifica se o cálculo existe na base,
			// fazendo com que se houver o mesmo cálculo para DC's diferentes não haja problema
			GFEDelCalc(GWH->GWH_NRCALC)

			GWH->( dbSkip() )
		EndDo

	Next nDC
	
	If GFXCP12117('GWT_NRROM')
		GWT->( dbSetOrder(01) )
		GWT->( dbSeek(xFilial("GWT") + nNRROM) )
		While !GWT->( Eof() ) .and. GWT->GWT_NRROM == nNRROM
			RecLock("GWT",.F.)
				dbDelete()
			GWT->( MsUnlock() )
			GWT->( dbSkip() )
		EndDo
	
		GWR->( dbSetOrder(01) )
		GWR->( dbSeek(xFilial("GWR") + nNRROM) )
		While !GWR->( Eof() ) .and. GWR->GWR_NRROM == nNRROM
			RecLock("GWR",.F.)
				dbDelete()
			GWR->( MsUnlock() )
			GWR->( dbSkip() )
		EndDo
	
		GWS->( dbSetOrder(01) )
		GWS->( dbSeek(xFilial("GWS") + nNRROM) )
		While !GWS->( Eof() ) .and. GWS->GWS_NRROM == nNRROM
			RecLock("GWS",.F.)
				dbDelete()
			GWS->( MsUnlock() )
			GWS->( dbSkip() )
		EndDo
	EndIf
	
	RestArea(aAreaGW1)
	RestArea(aAreaGWH)
	RestArea(aAreaGWF)
	RestArea(aAreaGWM)
	RestArea(aAreaGWA)
	RestArea(aAreaGWN)
	
	If GFXCP12117('GWT_NRROM')
		RestArea(aAreaGWT)
		RestArea(aAreaGWR)
		RestArea(aAreaGWS)
	EndIf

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
	Local oSize
	Local aPos

	If ExistBlock("GFEA0504")
		If ExecBlock("GFEA0504",.F.,.F.,{GWN->GWN_FILIAL, GWN->GWN_NRROM})
			Return .F.
		EndIf
	EndIf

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
	@ 05,55  MSGET GWN->GWN_NRROM Picture "@!" Of oPanel1 When .F.   Pixel

	@ 22,10 Say STR0031            Of oPanel1 COLOR CLR_BLACK Pixel //"Transportadora: "
	@ 20,55 MSGET GWN->GWN_CDTRP  Picture "@!" Of oPanel1 When .F.   Pixel
	@ 20,145 MSGET cDSTRAN Picture "@!" SIZE 160,10 Of oPanel1 When .F.   Pixel

	@ 37,10  Say STR0032 Of oPanel1 COLOR CLR_BLACK Pixel //"Data Liberação: "
	@ 35,55  MSGET GWN->GWN_DTSAI Picture "  /  /  " Of oPanel1 When .F.   Pixel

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
		ElseIf dDataEnt == Date() .AND. SubStr(cHrEnt, 1, 2) > SubStr(Time(), 1, 2)
			Help(,, 'HELP',, "A hora informada não pode ser maior que a hora atual.", 1, 0)
			Return .F.
		ElseIf dDataEnt == Date() .AND. SubStr(cHrEnt, 1, 2) == SubStr(Time(), 1, 2) .AND. SubStr(cHrEnt, 4, 2) > SubStr(Time(), 4, 2)
			Help(,, 'HELP',, "A hora informada não pode ser maior que a hora atual.", 1, 0)
			Return .F.
		ElseIf dDataEnt < GWN->GWN_DTSAI
			Help(,, 'HELP',, "A data informada não pode ser menor que a Data de Liberação.", 1, 0)
			Return .F.
		ElseIf dDataEnt == GWN->GWN_DTSAI .AND. SubStr(cHrEnt, 1, 2) < SubStr(GWN->GWN_HRSAI, 1, 2)
			Help(,, 'HELP',, "A hora informada não pode ser menor que a Hora de Liberação.", 1, 0)
			Return .F.
		ElseIf dDataEnt == GWN->GWN_DTSAI .AND. SubStr(cHrEnt, 1, 2) == SubStr(GWN->GWN_HRSAI, 1, 2) .AND. SubStr(cHrEnt, 4, 2) < SubStr(GWN->GWN_HRSAI, 4, 2)
			Help(,, 'HELP',, "A hora informada não pode ser menor que a Hora de Liberação.", 1, 0)
			Return .F.
		EndIf

		If dDataEnt < GWN->GWN_DTSAI .AND. StrTran(cHrEnt,":","") < StrTran(GWN->GWN_HRSAI,":","")
			Help( ,, 'HELP',, STR0035, 1, 0,)
			Return .F.
		EndIf

		dbSelectArea("GW1")
		GW1->( dbSetOrder(9) )
		GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
		While !GW1->( Eof() ) .AND. GW1->GW1_FILIAL == xFilial("GW1") .AND. GW1->GW1_NRROM == GWN->GWN_NRROM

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
			While !GWU->( Eof() ) .AND. GWU->GWU_FILIAL == xFilial("GWU") .AND. GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .AND. GWU->GWU_EMISDC == GW1->GW1_EMISDC .AND. ;
			GWU->GWU_SERDC == GW1->GW1_SERDC .AND. GWU->GWU_NRDC == GW1->GW1_NRDC

				If GWU->GWU_PAGAR == "1" .OR. s_RENTNP == "2"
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

				If Empty(GWU->GWU_DTENT) .AND. Empty(GWU->GWU_HRENT)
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
			// Comentario SAMSUNG
			GFE51IENT() // Integra a data de entrega do último trecho pago com a nota de saída do protheus.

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

Function GFE050CALC(lDatabase,lHelp,cMsg,aRetCalc,lTstAuto,cArqLog)
	Local nQtdeUnit 	:= 0
	Local aAreaGWN
	Local lCalcAuto 	:= .F.
	Local aAreaGW1
	Local lLog 		:= IIF(SuperGetMv("MV_LOGCALC",,'1') == '2',.F., .T.)//Indica se será gerado ou não o log de cálculo, de acordo com os parametros do módulo
	Local aRetLib 	:= {}		// SAMSUNG
	Local cCdTipo := ''
	Local nQtPern := 0
	Local cGU5_TPIMP := ''
	Local cNrOcor := ''
	Local aUnitiliz := {}
	Local nPos := 0
	Local nX,nY,nL
	Local aDocsCarg
	Local aTrechos
	Local aNoCalc := {}
	Local aTcomps := {}
	Local nChave := -1
	Local cQuery
	Local cAlQuery
	Local lCalcrom := .F.
	Local aRetGXT
	
	Private lEdi := .f.
	Private aTblFrFUNB := {}
	Private aCompsAux := {}
	Private nTblFrFUNB := 1
	Private nAux2 := 1
	Private cCalAntigo := ''
	Default lDatabase	:= .T.
	Default lHelp := .T.
	Default cMsg := ""
	Default aRetCalc  	:= {}
	Default lTstAuto := .F.
	dbSelectArea("GV5")
	dbSelectArea("GW1")

	If lHelp .AND. GWN->(FieldPos('GWN_VIAGEM')) > 0 .AND. !Empty(GWN->GWN_VIAGEM) .AND. FindFunction("GFEA58CVIA") .AND. !IsInCallStack("GF58ExecPVIA") // Quando lhelp é falso, o cálculo deve ser em lote
		If PosicionaGWP(lHelp,@cMsg)
			Return GFEA58CVIA(GWN->GWN_NRROM) // Calcula todos romaneios da viagem
		Else
			Return .F.
		EndIf
	EndIf
	
	//Verifica se está sendo calculado para um docmento automático para suprimir mensagens
	If !lTstAuto
		If  GFEVerCmpo( {"GV5_CALC","GW1_CALCAT"}) .AND. (!IsInCallStack("GFEA050"))
			GW1->( dbSetOrder(09) )
			if 	GW1->( dbSeek(xFilial("GW1")+GWN->GWN_NRROM) ) .AND. ;
				(GW1->GW1_CALCAT == "1" .OR. Empty(GW1->GW1_CALCAT)) .AND. ;
				Posicione("GV5",1,xFilial("GV5")+GW1->GW1_CDTPDC,"GV5_CALC") == "2"
				
				lCalcAuto := .T.
			EndIf
		EndIf
	Else
		lCalcAuto := .T.
	EndIf

	aAgrFrt  := {}
	aDocCarg := {}
	aTrchDoc := {}
	aItDoc   := {}

	aAreaGWN := GWN->( GetArea() )
	// Validações em relação ao documento de carga
	dbSelectArea("GWN")
	GWN->( dbSetOrder(1) )
	aDocsCarg := {.F.,{}}
	If GWN->( dbSeek(xFilial("GWN") + GWN->GWN_NRROM) )

		aDocsCarg := GF50VLROM(GWN->GWN_NRROM,lCalcAuto,"ROMANEIO") // Valida e retorna os documentos recalculáveis

	EndIf
	
	If Len(aDocsCarg[2]) == 0
		cMsg := "Não há documentos relacionados ao romaneio."
		If lCalcAuto == .F. .AND. lHelp
			Help( ,, 'HELP',, cMsg, 1, 0)
		EndIf
		Return .F.
	ElseIf aDocsCarg[1] == 3
		cMsg := aDocsCarg[2,Len(aDocsCarg[2]),2]
		If lCalcAuto == .F. .AND. lHelp
			Help( ,, 'HELP',, cMsg, 1, 0)
		EndIf
		Return .F.
	ElseIf aDocsCarg[1] == 2
		cMsg := "Não foi possível recalcular nenhum frete para documentos relacionados ao romaneio. Motivos:" + CRLF
		For nX := 1 To Len(aDocsCarg[3])
			cMsg += aDocsCarg[3,nX] + CRLF
		Next nX 
		If lCalcAuto == .F. .AND. lHelp
			Help( ,, 'HELP',, cMsg, 1, 0)
		EndIf
		Return .F.
	ElseIf aDocsCarg[1] == 1
		cMsg := "As seguintes situações impedem o recálculo de alguns documentos relacionados:" + CRLF
		For nX := 1 To Len(aDocsCarg[3])
			cMsg += aDocsCarg[3,nX] + CRLF
		Next nX 
		If lCalcAuto == .F. .AND. lHelp .And. !IsBlind() .And. !MsgYesNo(cMsg +  "Deseja prosseguir?")
			cMsg := ""
			Return .F.
		EndIf
	EndIf
	// Início Ponto de Entrada Britania
	If ExistBlock("XGFECALI")
		aRotAdic := ExecBlock("XGFECALI",.F.,.F.,{GWN->GWN_NRROM})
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
		aDocCarg := {}
		aItDoc   := {}
		aTrchDoc := {}
		aNoCalc  := {}
		
		GF50ARCLC(aDocsCarg,aDocCarg,aItDoc,aTrchDoc,aNoCalc)

	EndIf
	
	If (Len(aTrchDoc) == 0 .OR. Len(aItDoc) == 0) .And. aDocsCarg[1] != 2
		cMsg := "Documento de Carga não possui item ou trecho."
		If lCalcAuto == .F. .AND. lHelp
			Help( ,, 'HELP',, cMsg, 1, 0)
		EndIf
		Return .F.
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
	
	aAgrFrt2 := aClone(aAgrFrt)
	aDocCarg2 := aClone(aDocCarg)
	aTrchDoc2 := aClone(aTrchDoc) 
	aItDoc2 := aClone(aItDoc)
	
	If aDocsCarg[1] != 2
		//Ponto de Entrada Negociação de Frete
		If ExistBlock("GFE05010")
			aItDoc := ExecBlock("GFE05010",.f.,.f.,{GWN->GWN_PLACAD,aItDoc})
		EndIf
		//Fim Ponto de Entrada
		
		aRetGXT := GFEA50GXT()
		
		aRetCalc := GFECLCFRT(aAgrFrt, aDocCarg, aTrchDoc, aItDoc, IIF(aRetGXT[1]== .T.,aRetGXT[2],Nil), .T.,If( lCalcAuto .OR. !lHelp ,0,1),,,,,lCalcAuto .OR. !lHelp,lLog, /* lServ */, /* pServTpImp */, lDatabase,aNoCalc)
		
		lCalcrom := aRetCalc[1]
		cArqLog := aRetCalc[2]
		If aRetCalc[1]
	
			dbSelectArea("GWN")
			GWN->( dbSetOrder(1) )
			If GWN->( dbSeek(xFilial("GWN") + aAgrFrt[1,1]) )
				RecLock('GWN', .F. )
				GWN->GWN_CALC   := "1"
				GWN->GWN_MTCALC := "Calculado com sucesso"
				If lDatabase
					GWN->GWN_DTCALC := DDATABASE
				Else
					GWN->GWN_DTCALC := Date()
				EndIf
	
				GWN->GWN_HRCALC := SubStr(TIME(), 1, 5)
				GWN->( MsUnlock() )
				If  !Empty(GWN->GWN_DTSAI) .AND. !Empty(GWN->GWN_HRSAI)
					PrevEntreg(GWN->GWN_FILIAL, GWN->GWN_NRROM, GWN->GWN_DTSAI, GWN->GWN_HRSAI)
				EndIf
			EndIf
	
		Else
	
			dbSelectArea("GWN")
			GWN->( dbSetOrder(1) )
			If GWN->( dbSeek(xFilial("GWN") + aAgrFrt[1,1]) )
				RecLock('GWN', .F. )
				GWN->GWN_CALC   := "3"
				GWN->GWN_MTCALC := GFERomErro(aRetCalc[3], aAgrFrt[1,1])
				If Empty(GWN->GWN_MTCALC)
					GWN->GWN_MTCALC := "Falha no cálculo"
				EndIf
				GWN->GWN_DTCALC := CToD("  /  /    ")
				GWN->GWN_HRCALC := ""
				GWN->( MsUnLock() )
				If  !Empty(GWN->GWN_DTSAI) .AND. !Empty(GWN->GWN_HRSAI)
					PrevEntreg(GWN->GWN_FILIAL, GWN->GWN_NRROM, GWN->GWN_DTSAI, GWN->GWN_HRSAI)
				EndIf
			EndIf
	
		EndIf
	Else
	
		lCalcrom := .T. //Significa que já foi recebido os documentos de frete do cálculo normal/redespacho
		
	EndIf
	
	If lCalcrom .And. GFXCP12117("GV9_TPIMP") == .T. .And. FindFunction("GFEXCOMP") == .T.
		
		cQuery := "SELECT GWG_CDEMIT, GWG_NRTAB, GWG_NRNEG, GWG_NRROTA, GWG_CDFXTV  FROM " + RetSqlName("GWG") + " GWG "
		cQuery += " INNER JOIN " + RetSqlName("GWF") +" GWF ON GWG_FILIAL = GWF_FILIAL AND GWG_NRCALC = GWF_NRCALC"
		cQuery += " WHERE GWF_FILIAL = '" + xFilial("GWF") + "' AND GWF_NRROM = '" + GWN->GWN_NRROM + "'"
		cQuery += " AND GWF.D_E_L_E_T_ = ' ' AND GWG.D_E_L_E_T_ = ' '"
		cQuery += " GROUP BY GWG_CDEMIT, GWG_NRTAB, GWG_NRNEG, GWG_NRROTA, GWG_CDFXTV"
		cAlQuery := MpSysOpenQuery(ChangeQuery(cQuery))
		aTblFrFUNB := {}
		
		While !(cAlQuery)->(Eof())
			aADD(aTblFrFUNB,{GWN->GWN_NRROM,(cAlQuery)->GWG_NRTAB,(cAlQuery)->GWG_NRNEG,(cAlQuery)->GWG_NRROTA,(cAlQuery)->GWG_CDFXTV,(cAlQuery)->GWG_CDEMIT})
			(cAlQuery)->(dbSkip())
		EndDo
		(cAlQuery)->(dbCloseArea())
		
		aTcomps := GFEXCOMP(aTblFrFUNB)
	    
		aDocsCarg := GF50VLROM(GWN->GWN_NRROM,lCalcAuto,"SERVICO")
		
		aDocCarg := {}
		aItDoc   := {}
		aTrchDoc := {}
		aNoCalc  := {}
		
		If aDocsCarg[1] == 2
			cMsg := "Não foi possível recalcular nenhum serviço para documentos relacionados ao romaneio. Motivos:" + CRLF
			For nX := 1 To Len(aDocsCarg[3])
				cMsg += aDocsCarg[3,nX] + CRLF
			Next nX 
			If lCalcAuto == .F. .AND. lHelp
				Help( ,, 'HELP',, cMsg, 1, 0)
			EndIf
			Return .F.
		EndIf
		
		GF50ARCLC(aDocsCarg,aDocCarg,aItDoc,aTrchDoc,aNoCalc)//Alimenta os arrays do cálculo
	
		aDocCarg2 := aClone(aDocCarg)
		aTrchDoc2 := aClone(aTrchDoc) 
		aItDoc2 := aClone(aItDoc)
	
		If !Empty(aTblFrFUNB)
			GV9->(dbSetOrder(1))
			If GV9->(dbSeek(xFilial("GV9")+aTblFrFUNB[1][6]+aTblFrFUNB[1][2]+aTblFrFUNB[1][3])) //GV9_FILIAL+GV9_CDEMIT+GV9_NRTAB+GV9_NRNEG
				If Empty(GV9->GV9_TPIMP)
					cGU5_TPIMP := '1'
				Else
					cGU5_TPIMP := GV9->GV9_TPIMP				
				EndIf
			EndIf
		    
			If Len(aTcomps) > 0 .And. aTcomps[1][5] == .T.
				GFEServFrete({}, aAgrFrt2, aDocCarg2, aTrchDoc2, aItDoc2, nQtPern, cNrOcor, IsInCallStack('GFEA117'), cGU5_TPIMP, ,.f.,.f.,lCalcAuto .OR. !lHelp,aNoCalc) //Função que realiza o cálculo de serviço
			EndIf	
		EndIf
		
	EndIf

	// Início Ponto de Entrada Britania
	If ExistBlock("XGFECALF")
		aRotAdic := ExecBlock("XGFECALF",.F.,.F.,{GWN->GWN_NRROM})
	EndIf
	// Fim Ponto de Entrada Britania

	//Ponto de entrada validação Vicunha
	If ExistBlock("GFEA0508")
		ExecBlock("GFEA0508",.F.,.F.)
	EndIf
Return lCalcRom

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE050AJUS

Função de ajuste de cálculo de frete chamada no programa de romaneio

@author Jorge Matos Valcanaia
@since 14/05/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFE050AJUS()
	Local oDlg      := Nil
	Local nAlt      := 550
	Local nLrg      := 850
	Local cDsTransp := ""
	Local oCombo    := Nil
	Local cCombo    := ""
	Local oGet      := Nil
	Local cQuery    := ""
	Local cAliasQry := GetNextAlias()
	Local aTpCalc   := RetSx3Box(Posicione('SX3',2,'GWF_TPCALC','X3CBox()'),,,1)
	Local nTpCalc   := 0
	Local aItems    := {}

	Private nVlFrete     := 0
	Private nVlTotAj     := 0
	Private nVlFinal     := 0
	Private nVlAjust     := 0
	Private lImpEmbutido := .F.
	Private nImpAliquota := 0
	Private nImpValor    := 0
	Private cJustIfi     := ""

	Private cCadastro := STR0055 //"Ajuste do Romaneio de Carga"
	Private cMarca    := GetMark()

	//Ponto de entrada validação Vicunha
	If ExistBlock("GFEA0506")
		If ExecBlock("GFEA0506",.F.,.F.,{"6"})
			Return .F.
		EndIf
	EndIf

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

	cQuery := "SELECT GWF_NRCALC,GWF_TPCALC,GWF_DTCRIA,GU3_NMEMIT"
	cQuery +=  " FROM "+RetSqlName('GWF')+" GWF"
	cQuery += " INNER JOIN "+RetSqlName('GU3')+" GU3"
	cQuery +=    " ON GU3.GU3_FILIAL = '"+xFilial('GU3')+"'"
	cQuery +=   " AND GU3.GU3_CDEMIT = GWF.GWF_TRANSP"
	cQuery +=   " AND GU3.D_E_L_E_T_ = ' '"
	cQuery += " WHERE GWF.GWF_FILIAL = '"+xFilial('GWF')+"'"
	cQuery +=   " AND GWF.GWF_NRROM  = '"+GWN->GWN_NRROM+"'"
	cQuery +=   " AND GWF.GWF_TPCALC <> '8'" // 8 - Estimativa
	cQuery +=   " AND GWF.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	TCSetField(cAliasQry,"GWF_DTCRIA","D",8,0)
	
	If !(cAliasQry)->(Eof())
		While !(cAliasQry)->(Eof())
			nTpCalc := Val(AllTrim((cAliasQry)->GWF_TPCALC))
			// Adiciona o cálculo no array
			Aadd(aItems,STR0070 + (cAliasQry)->GWF_NRCALC + " | " + PadR((cAliasQry)->GU3_NMEMIT,50) + " | " + PadR(aTpCalc[nTpCalc,3],20) + " | " + DtoC((cAliasQry)->GWF_DTCRIA)) //"Cálculo: "
		(cAliasQry)->(DbSkip())
		EndDo
		
		//Indica que o Combo sera carregado no primeiro item do array
		cCombo:= aItems[1]
		
		cDsTransp := posicione("GU3",1,xFilial("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT")

		@ 07,15  Say STR0071 Of oPnlA COLOR CLR_BLACK Pixel //"Número Romaneio: "
		@ 05,63  MSGET GWN->GWN_NRROM   Picture "@!" Of oPnlA When .F.   Pixel

		@ 22,25 Say STR0072              Of oPnlA COLOR CLR_BLACK Pixel //"Transportador: "
		@ 20,63 MSGET GWN->GWN_CDTRP  Picture "@!" Of oPnlA When .F.   Pixel

		@ 20,118 MSGET cDsTransp Picture "@!" Of oPnlA When .F.   Pixel

		@ 37,18 Say STR0073              Of oPnlA COLOR CLR_BLACK Pixel //"Cálculo a Ajustar: "
		oCombo:= tComboBox():New(36,63,{|u|If(PCount()>0,cCombo:=u,cCombo)},aItems,300,10,oPnlA,,{||GFEA050COB(cCombo)},,,,.T.,,,,,,,,,'cCombo')

		//Chamada da Função para carregar os valores do cálculo
		GFEA050COB(cCombo)

		@ 53,32 Say STR0074              Of oPnlA COLOR CLR_BLACK Pixel //"Valor Frete: "
		@ 51,63 MSGET nVlFrete Picture "@! 999,999,999.99" Of oPnlA When .F.   Pixel

		@ 68,132 Say STR0075              Of oPnlA COLOR CLR_BLACK Pixel            //"Valor Total Ajustes: "
		@ 66,180 MSGET nVlTotAj Picture "@! 999,999,999.99" Of oPnlA When .F.   Pixel

		@ 53,151 Say STR0076              Of oPnlA COLOR CLR_BLACK Pixel            //"Valor Final: "
		@ 51,180 MSGET nVlFinal Picture "@! 999,999,999.99" Of oPnlA When .F.   Pixel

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
		(cAliasQry)->(DbCloseArea())
		Return .F.
	EndIf
	(cAliasQry)->(DbCloseArea())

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
Function GFEA050COB(cCombo,lAtuLista)
	Local cNrCalc := Substring(cCombo,10,8) //Pega dentro da Variavel cCombo o Valor que representa o número daquele Cálculo
	Default lAtuLista := .T.
	nVlFrete 		:= 0
	nVlTotAj 		:= 0
	lImpEmbutido	:= .F.
	nImpValor		:= 0
	cJustIfi 		:= ""

	If lAtuLista
		//Limpa Tabela Temporaria
		dbSelectArea(cAliMKB)
		ZAP
	EndIf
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
		While !Eof() .AND. xFilial("GWI") == GWI->GWI_FILIAL .AND. GWI->GWI_NRCALC == GWF->GWF_NRCALC
			If GWI->GWI_TOTFRE == "1"
				nVlFrete += GWI->GWI_VLFRET
			EndIf
			dbSelectArea("GWI")
			dbSkip()
		EndDo
	EndIf

	dbSelectArea("GWO")
	dbSetOrder(1)
	dbSeek(xFilial("GWO")+cNrCalc)
	While !Eof() .AND. xFilial("GWO") == GWO->GWO_FILIAL .AND. GWO->GWO_NRCALC == cNrCalc
		//Soma o valor dos ajustes ja realizados
		If GWO->GWO_SITAJU <> "3"
			nVlTotAj += GWO->GWO_VLAJUS
		EndIf

		dbSelectArea("GWO")
		dbSkip()
	EndDo

	// Atualiza o Valor Final do Frete
	GFE050AJ()
	
	If lAtuLista
		Processa({|lEnd| GFE50ACGAJU(cCombo)},STR0080,STR0081) //"Processando informações"###"Aguarde"
	EndIf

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
	While !GWO->( Eof() ) .AND. xFilial("GWO") == GWO->GWO_FILIAL .AND. GWO->GWO_NRCALC == cNrCalc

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
		HRAJUS := Transform(StrTran(GWO->GWO_HRAJUS,":",""),"@R 99:99")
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

/*/{Protheus.doc} GF50VLDAJ
	Validação de ajuste do cálculo escolhido
@author siegklenes.beulke
@since 23/01/2017
@param cJustIfi, characters, justificativa
@param cCombo, characters, Combo do cálculo escolhido
@example
(examples)
@see (links_or_references)
/*/
Function GF50VLDAJ(cJustIfi, cCombo, lAjusteMenor, cMsg)
	Local nFreteFinal
	Local nFrtSemAj
	Default lAjusteMenor := .F.
//	Validações private
	If lImpEmbutido 
		nFreteFinal := (nVlFrete - nImpValor) + nVlTotAj + nVlAjust
		nFreteFinal := NoRound(nFreteFinal / ((100 - nImpAliquota) / 100), 2)
		nFrtSemAj := (nVlFrete - nImpValor) + nVlTotAj
	Else
		nFreteFinal := (nVlFrete + nVlTotAj + nVlAjust)
		nFrtSemAj := (nVlFrete - nImpValor) + nVlTotAj
	EndIf
	
	//Se o valor do ajuste estiver como Zero apresenta mensagem de Erro
	If nVlAjust == 0
		If cMsg == Nil
			Help( ,, 'HELP',, STR0086, 1, 0)   //"Não foi informado o valor do ajuste"
		EndIf
		cMsg := STR0086
		Return .F.
	EndIf

	If nFreteFinal <= 0 .And. !lAjusteMenor
		If lImpEmbutido
			If cMsg == Nil
				Help( ,, 'HELP',, "O valor final do frete deve ser maior que zero." + CHR(13) + CHR(10) + CHR(13) + CHR(10) + "Observação: Este cálculo de frete possui o valor do imposto embutido. O valor do ajuste será calculado juntamente com o imposto.", 1, 0)
			EndIf
			cMsg := "O valor final do frete deve ser maior que zero." + CHR(13) + CHR(10) + CHR(13) + CHR(10) + "Observação: Este cálculo de frete possui o valor do imposto embutido. O valor do ajuste será calculado juntamente com o imposto."
		Else
			If cMsg == Nil
				Help( ,, 'HELP',, "O valor final do frete deve ser maior que zero.", 1, 0)
			EndIf
			cMsg := "O valor final do frete deve ser maior que zero."
		EndIf

		Return .F.
	EndIf

	//Se o motivo da JustIficativa estiver em branco Apresenta mensagem de erro
	If Empty(cJustIfi)
		If cMsg == Nil
			Help( ,, 'HELP',, STR0088, 1, 0)   //"Motivo do Ajuste deve ser informada."
		EndIf
		cMsg := STR0088
		Return .F.
	EndIf
	
Return GF50VLDCLC(cCombo,@cMsg)

//Validaçõs para geração de um ajuste de cálculo
Function GF50VLDCLC(cCombo,cMsg)
	Local lCalCDoc := GFEA050CAL(SubStr(cCombo,10,8),,@cMsg)
	
	If lCalCDoc
		Return .F.
	EndIf

	dbSelectArea("GWF") // CALCULO DE FRETE
	GWF->( dbSetOrder(1) )
	If GWF->( dbSeek(xFilial("GWF") + SubStr(cCombo,10,8)) )
		dbSelectArea("GWJ") // PRÉ FATURA
		GWJ->(dbSetOrder(1))
		If GWJ->(dbSeek(GWF->GWF_FILPRE + GWF->GWF_NRPREF))
			If GWJ->GWJ_SIT == "3" //Confirmada
				If cMsg == Nil
					Help( ,, 'HELP',, 'Cálculo de frete vinculado a pré-fatura já confirmada.', 1, 0)
				EndIf
				cMsg := 'Cálculo de frete vinculado a pré-fatura já confirmada.'
				Return .F.
			EndIf
			If GWJ->GWJ_SITFIN == "4" //ATUALIZADO
				If cMsg == Nil
					Help( ,, 'HELP',, 'Cálculo de frete vinculado a pré-fatura atualizada no financeiro, não pode ser reajustado.', 1, 0)
				EndIf
				cMsg := 'Cálculo de frete vinculado a pré-fatura atualizada no financeiro, não pode ser reajustado.'
				Return .F.
			EndIf
		EndIf
	EndIf
	
Return .T.

Function GFEA050EAJ(cJustIfi, cCombo, cMsg, lAjusteMenor,cData,cTime)
	Local xAux
	Default cData := DDATABASE
	Default cTime := TIME()
	Default lAjusteMenor := .F.
	cTime := StrTran(cTime,":","")
	If !GF50VLDAJ(cJustIfi, cCombo,lAjusteMenor,@cMsg) //Validações
		Return .F.
	EndIf

	cTime := SubStr(cTime,1,5)

	dbSelectArea("GWO")
	GWO->( dbSetOrder(1) )
	GWO->( dbSeek(xFilial("GWO") + SubStr(cCombo,10,8) + DToS(cData) + PadR(cTime,Len(GWO->GWO_HRAJUS) ) ) )
	While !GWO->( Eof() ) .AND. GWO->GWO_NRCALC == SubStr(cCombo,10,8) .AND. GWO->GWO_DTAJUS == cData .AND. GWO->GWO_HRAJUS == PadR(cTime,Len(GWO->GWO_HRAJUS))

		xAux := SubStr(cTime,1,2)
		cTime := Val(SubStr(cTime,3,2)) + 1
		If cTime == 60
			xAux := Val(xAux) + 1
			If xAux == 24
				cData++
				cTime := "0000"
			Else
				cTime := AllTrim(PADL(xAux, 2, "0")) + "00"
			EndIf
		Else
			cTime := xAux + "" + AllTrim(PADL(cTime, 2, "0"))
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
	GWO->GWO_MOTAJU := SubStr(STRTRAN(cJustIfi,CRLF,""),1,254)// Utilizada para não gravar as quebras de linha
	GWO->GWO_SITAJU := "1"
	GWO->GWO_NRCALC := Substring(cCombo,10,8)
	MsUnLock("GWO")

	nVlAjust := 0   //Zera a Variavel do Valor do Ajuste
	If !lAjusteMenor
		//Chamada da Função para carregar os valores do cálculo
		GFEA050COB(cCombo)
	EndIf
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
		If !GFEExistC("GUU",, cValMtr,"GUU->GUU_CDTRP=='" + cCdTrp + "' .OR. Empty(GUU->GUU_CDTRP)")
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

					If !Empty(cCdTpVc) .AND. cCdTpVc <> GV3->GV3_CDTPVC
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

		If !IsInCallStack("GFEX010") .AND. AllTrim(FwFldGet('GWN_PLACAD')) != ""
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

Return .T. //(GU8->GU8_SIT == "1" .AND. (Empty(GU8->GU8_CDPROP) .OR. Empty(M->GWN_CDTRP) .OR. M->GWN_CDTRP == GU8->GU8_CDPROP))

/*{Protheus.doc} GFEA50TRMT

Função utilizada pela consulta padrão de motoristas (GUUMTR) para filtrá-los.

@author Octávio Augusto Felippe de Macedo
@since 05/03/2012
@version 1.0
*/

Function GFEA50TRMT()

Return (GUU->GUU_SIT=="1" .AND. (Empty(GUU->GUU_CDTRP) .OR. Empty(M->GWN_CDTRP) .OR. M->GWN_CDTRP==GUU->GUU_CDTRP))

//---------------------------------------------------------

Function GFEA50TPLP()

Return (GU8->GU8_SIT=="1" .AND. (Empty(GU8->GU8_CDPROP) .OR. Empty(Posicione("GWN", 1, xFilial("GWN")+MV_PAR02, "GWN_CDTRP")) .OR. Posicione("GWN", 1, xFilial("GWN")+MV_PAR02, "GWN_CDTRP")==GU8->GU8_CDPROP))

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

	If oModel:GetOperation() == MODEL_OPERATION_DELETE .AND. dbSeek(xFilial("GWN")+cNrRom)
		Return .T.
	EndIf

	If oModel:GetOperation() == MODEL_OPERATION_INSERT .AND. dbSeek(xFilial("GWN")+cNrRom)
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
	Local oSize
	Local aPos

	If GWN->GWN_SIT != "3"
		Help( ,, 'HELP',, STR0017, 1, 0,) //"Romaneio não está liberado"
		Return .F.
	EndIf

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
		If !GWN->( Eof() ) .AND. GWN->GWN_FILIAL == xFilial("GWN");
		.AND. GWN->GWN_NRROM == FwFldGet("GWN_NRROM")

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
	Local lRet 	 := .F.
	Local aAreaGWN := GWN->(GetArea())
	Local aAreaGW1 := GW1->(GetArea())
	Local cNrRom   := GWN->GWN_FILIAL + GWN->GWN_NRROM
	Local dDataMaior
	Local cHoraMaior
	
	_lSemHelp := .T.
	
	//Ao vincular romaneio, preencher dt e hr de saida do romaneio com maior data de seus documentos
	//chamando a rotina padrão de liberação

	dbSelectArea("GV4")
	dbSelectArea("GW1")
	GW1->( dbSetOrder(9) )
	GW1->( dbSeek(cNrRom) )
	If GFEVerCmpo({"GV4_LBRMAT"}) .AND. Posicione("GV4",1,xFilial("GV4") + GWN->GWN_CDTPOP,"GV4_LBRMAT") == "1"
		dDataMaior := GW1->GW1_DTEMIS
		cHoraMaior := GW1->GW1_HRIMPL
		While !GW1->(Eof()) .AND. GW1->GW1_FILIAL + GW1->GW1_NRROM == cNrRom
			If dDataMaior < GW1->GW1_DTIMPL .AND. cHoraMaior < GW1->GW1_HRIMPL
				dDataMaior := GW1->GW1_DTIMPL
				cHoraMaior := GW1->GW1_HRIMPL
			EndIF
			GW1->(dbSkip())
		EndDo
		RestArea(aAreaGW1)		
		lRet := GFEA050LIB(.T.,,dDataMaior,cHoraMaior)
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
		If !Empty(cGv4) .AND. cGv4 != "1";
		.AND. !Empty(M->GWN_CDTRP) .AND. Posicione("GU3",1,xFilial("GU3") + M->GWN_CDTRP,"GU3_VALEP") == "1"
			dbSelectArea("GU3")
			dbSetOrder(1)
			If Dbseek(xFilial("GU3") + SuperGetMV("MV_GFEOVP",.F.,"")) .AND. GU3->GU3_SIT == "1" .AND. GU3->GU3_FORN == "1"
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
	Local lRet 	:= .T.
	Local oModel 	:= FWModelActive()

	dbSelectArea("GU3")
	If !Empty(oModel:GetValue("GFEA050_GWN","GWN_CDTRP")) ;
	.AND. (Posicione("GU3",1,xFilial("GU3") + oModel:GetValue("GFEA050_GWN","GWN_CDTRP"),"GU3_VALEP" )	 $  " 2";
	.OR. Posicione("GV4",1,xFilial("GV4") + oModel:GetValue("GFEA050_GWN","GWN_CDTPOP"),"GV4_PEDAG") $ " 1")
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

Function GFE50VALVP(cTipoOp, nVpValor,cTransp,cMsg)
	Default cTipoOp 	:= Space(TamSx3("GWN_CDTPOP")[1])
	Default nVpValor 	:= 0
	Default cTransp 	:= Space(TamSx3("GWN_CDTRP")[1])

	dbSelectArea("GU3")
	dbSelectArea("GV4")
	If GfeVerCmpo({'GU3_VALEP'})
		If Posicione("GU3",1,xFilial("GU3") + cTransp,"GU3_VALEP") == "1" ;
		.AND. Posicione("GV4",1,xFilial("GV4") + cTipoOp,"GV4_PEDAG") == "3";
		.AND. (Empty(nVpValor) .OR. nVpValor <= 0)
			If Type("_lSemHelp") == "U" // Definir varivel " Private _lSemHelp := .F.", varivel foi declarada nas funções GFEA050LIBL() e  GFEA081.CalculaRomaneios()
				Help(,,'HELP',,"O Tipo de Operação determina que o Valor do pedágio é obrigatório",1,0,)
			EndIf
			cMsg := "O Tipo de Operação determina que o Valor do pedágio é obrigatório"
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
	Local nAlt 		:= (GetScreenRes()[2])
	Local nLrg 		:= (GetScreenRes()[1]-100)
	Local aMKB
	Local aCpMKB
	Local oMark

	Private cAliMKB
	Private cCadastro	:= "Negociações Vigentes"
	Private cMarca 	:= GetMark()
	Private _uRetorno	:= uRetorno
	Private aRetorno 	:= {}
	Private oMod 		:= oModel
	Private cTransp 	:= cCDTRP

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

	While !GV9->(Eof()) .AND. GV9->GV9_FILIAL == xFilial("GV9") .AND. GV9->GV9_CDEMIT ==  cCdTrp

		If  GV9->GV9_SIT == "2" .AND. DTOS(GV9->GV9_DTVALI) <= DTOS(Date()) .AND. (DTOS(GV9->GV9_DTVALF) >= DTOS(Date()) .OR. Empty(GV9->GV9_DTVALF))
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
			While !GV7->(Eof()) .AND. xFilial("GV7") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG == xFilial("GV7") + GV7->GV7_CDEMIT + GV7->GV7_NRTAB + GV7->GV7_NRNEG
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
	While !(cAliMKB)->(Eof()) .AND. nMark <= 1
		If IsMark('OK',cMarca)
			nMark++
		EndIf
		(cAliMKB)->(dbSkip())
	EndDo
	RestArea(aArea)
	If nMark == 1 .AND. !IsMark('OK',cMarca)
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
	Local lRet 	 := .T.
	Local nMark 	 := 0
	Local aAreaMKB := (cAliMKB)->(GetArea())

	dbSelectArea(cAliMKB)
	dbSetOrder(2)

	dbSeek(cMarca)
	While !(cAliMKB)->(Eof()) .AND. nMark <= 1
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

	If Empty(GWN->GWN_DTSAI) .OR. Empty(GWN->GWN_HRSAI)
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

	If !Empty(GWN->GWN_DTSAI) .AND. !Empty(cDataRet) .AND. DTOS(GWN->GWN_DTSAI)>= DTOS(cDataRet)
		If !Empty(GWN->GWN_HRSAI) .AND. !Empty(cHoraRet) .AND. StrTran(GWN->GWN_HRSAI,":") > cHoraRet
			HELP(,,"HELP",,"Data/Hora de Retorno não pode ser menor que a Data de Saída (" + DTOC(GWN->GWN_DTSAI) + " " + GWN->GWN_HRSAI +  ")",1,0)
			lRet:= .F.
		ElseIf DTOS(GWN->GWN_DTSAI)> DTOS(cDataRet)
			HELP(,,"HELP",,"Data de Retorno não pode ser menor que a Data de Saída (" + DTOC(GWN->GWN_DTSAI) + ")",1,0)
			lRet := .F.
		EndIf
	ElseIf !Empty(cDataRet) .AND. Empty(cHoraRet)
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
			If AllTrim( X1Pergunt() ) == AllTrim( cPergunta )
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

	If IsInCallStack("GFEA050") .AND. lCopy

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
//--------------------------------------------------------
/*/{Protheus.doc} GFEA050CPT
Função que calcula os totais de volume, peso real e peso cubado dos itens
dos documentos de carga (GW8) associados ao romaneio de carga (GWN).

@author felipe.m
@since 12/01/2016
@version 1.0
@param cNrRom, Caracter, Número do romaneio
/*/
//--------------------------------------------------------
Function GFEA050CPT(cNrRom)
	Local aAreaAnt := GetArea()
	Local cQuery := ""
	Local cAliasQry := ""
	Local cFilBkp := cFilAnt

	Static _aGWN_TOTVOL := {}
	Static _aGWN_TOTPER := {}
	Static _aGWN_TOTPEC := {}
	Static _aGWN_TOTALT := {}
	Static _nFieldCont := 0
	Static _aTotais := {0,0,0,0}

	// Apenas realiza o select uma vez por registro GWN
	// Caso os 4 campos totalizadores estejam ativados (BROWSE == 'S') esta função realizará o
	// select apenas a primeira vez, e para os demais campos é apenas retornado o valor do
	// parâmetro
	If !Empty(cNrRom) .AND. _nFieldCont == 0

		cFilAnt := GWN->GWN_FILIAL

		If Empty(_aGWN_TOTVOL)
			// Precisa carregar apenas uma vez
			_aGWN_TOTVOL := TamSx3("GWN_TOTVOL")
			_aGWN_TOTPER := TamSx3("GWN_TOTPER")
			_aGWN_TOTPEC := TamSx3("GWN_TOTPEC")
			_aGWN_TOTALT := TamSx3("GWN_TOTALT")
		EndIf

		// Conta quantos campos estão ativos para mostra no browse
		If GetSx3Cache("GWN_TOTVOL","X3_BROWSE") == "S"
			_nFieldCont++
		EndIf
		If GetSx3Cache("GWN_TOTPER","X3_BROWSE") == "S"
			_nFieldCont++
		EndIf
		If GetSx3Cache("GWN_TOTPEC","X3_BROWSE") == "S"
			_nFieldCont++
		EndIf
		If GetSx3Cache("GWN_TOTALT","X3_BROWSE") == "S"
			_nFieldCont++
		EndIf

		cQuery := " SELECT SUM(GW8.GW8_VOLUME) GWN_TOTVOL,"
		cQuery +=        " SUM(GW8.GW8_PESOR) GWN_TOTPER,"
		cQuery +=        " SUM(GW8.GW8_PESOC) GWN_TOTPEC,"
		cQuery +=        " SUM(GW8.GW8_QTDALT) GWN_TOTALT"
		cQuery +=   " FROM "+RetSqlName("GWN")+" GWN"
		cQuery +=  " INNER JOIN "+RetSqlName("GW1")+" GW1"
		cQuery +=     " ON GW1.GW1_FILIAL = '"+xFilial("GW1")+"'"
		cQuery +=    " AND GW1.GW1_NRROM  = GWN.GWN_NRROM"
		cQuery +=  " INNER JOIN "+RetSqlName("GW8")+" GW8"
		cQuery +=     " ON GW8.GW8_FILIAL = '"+xFilial("GW8")+"'"
		cQuery +=    " AND GW8.GW8_CDTPDC = GW1.GW1_CDTPDC"
		cQuery +=    " AND GW8.GW8_EMISDC = GW1.GW1_EMISDC"
		cQuery +=    " AND GW8.GW8_SERDC  = GW1.GW1_SERDC"
		cQuery +=    " AND GW8.GW8_NRDC   = GW1.GW1_NRDC"
		cQuery +=  " WHERE GWN.GWN_FILIAL = '"+xFilial("GWN")+"'"
		cQuery +=    " AND GWN.GWN_NRROM  = '"+cNrRom+"'"
		cQuery +=    " AND GWN.D_E_L_E_T_ = ' '"
		cQuery +=    " AND GW1.D_E_L_E_T_ = ' '"
		cQuery +=    " AND GW8.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
		TCSetField(cAliasQry,'GWN_TOTVOL','N',_aGWN_TOTVOL[1],_aGWN_TOTVOL[2])
		TCSetField(cAliasQry,'GWN_TOTPER','N',_aGWN_TOTPER[1],_aGWN_TOTPER[2])
		TCSetField(cAliasQry,'GWN_TOTPEC','N',_aGWN_TOTPEC[1],_aGWN_TOTPEC[2])
		TCSetField(cAliasQry,'GWN_TOTALT','N',_aGWN_TOTALT[1],_aGWN_TOTALT[2])
		If (cAliasQry)->(!Eof())
			_aTotais := (cAliasQry)->({GWN_TOTVOL,GWN_TOTPER,GWN_TOTPEC,GWN_TOTALT})
		EndIf
		(cAliasQry)->(dbCloseArea())
	EndIf

	_nFieldCont--

	RestArea(aAreaAnt)
	cFilAnt := cFilBkp
Return _aTotais
//--------------------------------------------------------
/*/{Protheus.doc} GFEA050CVT
Função que calcula o total da quantidade de volumes dos
documentos de carga (GW1) associados ao romaneio de carga (GWN).

@author felipe.m
@since 25/01/2016
@version 1.0
@param cNrRom, Caracter, Número do romaneio
/*/
//--------------------------------------------------------
Function GFEA050CVT(cNrRom)
	Local aAreaAnt 	:= GetArea()
	Local nTotQtVol 	:= 0
	Local cQuery 		:= ""
	Local cAliasQry 	:= ""
	Local aGWN_TQTVOL	:= TamSx3("GWN_TQTVOL")
	Local cFilBkp 	:= cFilAnt

	If !Empty(cNrRom)
		cFilAnt := GWN->GWN_FILIAL
		cQuery := " SELECT SUM(GW1.GW1_QTVOL) GWN_TQTVOL"
		cQuery +=   " FROM "+RetSqlName("GWN")+" GWN"
		cQuery +=  " INNER JOIN "+RetSqlName("GW1")+" GW1"
		cQuery +=     " ON GW1.GW1_FILIAL = '"+xFilial("GW1")+"'"
		cQuery +=    " AND GW1.GW1_NRROM  = GWN.GWN_NRROM"
		cQuery +=  " WHERE GWN.GWN_FILIAL = '"+xFilial("GW1")+"'"
		cQuery +=    " AND GWN.GWN_NRROM  = '"+cNrRom+"'"
		cQuery +=    " AND GWN.D_E_L_E_T_ = ' '"
		cQuery +=    " AND GW1.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
		TCSetField(cAliasQry,'GWN_TQTVOL','N',aGWN_TQTVOL[1],aGWN_TQTVOL[2])
		If (cAliasQry)->(!Eof())
			nTotQtVol := (cAliasQry)->GWN_TQTVOL
		EndIf
		(cAliasQry)->(dbCloseArea())
	EndIf

	RestArea(aAreaAnt)
	cFilAnt := cFilBkp
Return nTotQtVol
/* alterado para commit */
/*--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA50REDP
Rotina que executa a view de manutenção de transportadoras redespachantes.

@sample
GFEA50REDP()

@author Amanda Vieira
@since 12/01/2016
@version 1.0
--------------------------------------------------------------------------------------------------*/
Function GFEA50REDP(nOpc)
	Local aAreaGW1 := GW1->(GetArea())
	Local aAreaGWU := GWU->(GetArea())
	Local lRet     := .T.

	If !Empty(SuperGetMv("MV_INTTMS",.F.,.F.)) .And. SuperGetMv("MV_INTTMS",.F.,.F.)
		MsgAlert("Opção não disponível quando integração de Redespachos com SIGATMS está ativa")
		Return
	EndIf
	//Ponto de entrada validação Vicunha
	If ExistBlock("GFEA0506")
		If ExecBlock("GFEA0506",.F.,.F.,{"7"})
			Return
		EndIf
	EndIf

	//Realiza validações do romaneio e chama a view para executar inclusão ou alteração
	If nOpc == 1
		If GFE050VLRED(nOpc)
			FWExecView("Incluir","GFEA050C", MODEL_OPERATION_INSERT ,, { || .T. } ,, )
		EndIf
	ElseIf  nOpc == 2
		If GFE050VLRED(nOpc)
			FWExecView("Alterar","GFEA050D", MODEL_OPERATION_UPDATE ,, { || .T. } ,, )
		EndIf
	EndIf

	RestArea(aAreaGW1)
	RestArea(aAreaGWU)
Return
/*--------------------------------------------------------------------------------------------------
{Protheus.doc} GFE050VLRED
Realiza validações antes de abrir a tela de manutenção de redespachantes.

@sample
GFE050VLRED()

@author Amanda Vieira
@since 19/02/2015
@version 1.0
--------------------------------------------------------------------------------------------------*/

Static Function GFE050VLRED(nOpc)
	Local cQuery   := ""
	Local cAliasQry:= ""
	Local lRet     := .F.
	Local lEsp     := .T.
	dbSelectArea('GW1')
	GW1->(dbSetOrder(9)) //GW1_FILIAL+GW1_NRROM
	dbSelectArea('GWU')
	GWU->(dbSetOrder(1)) //GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC+GWU_SEQ
	dbSelectArea('GWH')
	GWH->(dbSetOrder(2)) //GWH_FILIAL+GWH_CDTPDC+GWH_EMISDC+GWH_SERDC+GWH_NRDC+GWH_NRCALC
	dbSelectArea('GXD')
	GXD->(dbSetOrder(2)) //GXD_FILCAL+GXD_NRCALC
	dbSelectArea('GXE')
	GXE->(dbSetOrder(1)) //GXE_FILIAL+GXE_CODLOT

	//Não permitir alterar romaneios encerrados
	If GWN->GWN_SIT == "4"
		Help( ,, 'HELP',, "O Romaneio está encerrado, portando não poderá ser alterado o Redespachante. ", 1, 0,)
		Return .F.
	EndIf

	If GWN->(FieldPos("GWN_VIAGEM")) > 0 .AND. !Empty(GWN->GWN_VIAGEM)
		If PosicionaGWP()
			If GWP->GWP_SIT == '2'
				GFEMsgErro("Já ocorreu a partida da viagem " + GWP->GWP_VIAGEM + " que está relacionada, portanto não é possível alterar o Redespachante do Romaneio.")
				Return .F.
			EndIf
		Else
			Return .F.
		EndIf
	EndIf

	//Verica se há Trechos do Itinerário(GWU) do romaneio selecionado.
	If GW1->(dbSeek(xFilial('GW1')+GWN->GWN_NRROM))
		If GWU->(!dbSeek(xFilial('GWU')+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC))
			Help( ,, 'HELP',, "Não há trechos para manutenção. ", 1, 0,)
			Return .F.
		EndIf
	Else
		Help( ,, 'HELP',, "Não há documentos relacionados ao romaneio. ", 1, 0,)
		Return .F.
	EndIf

	//Caso a opção escolhida foi "alterar", verifica se no romaneio possui documentos de carga com tipo de frete de redespacho
	If nOpc == 2
		cQuery := " SELECT GW1_NRDC"
		cQuery += "   FROM "+RetSqlName('GW1')
		cQuery += "  WHERE GW1_FILIAL = '"+GWN->GWN_FILIAL+"'"
		cQuery += "    AND GW1_NRROM  = '"+GWN->GWN_NRROM+"'"
		cQuery += "    AND GW1_TPFRET IN ('2','4','6')"
		cQuery += "    AND D_E_L_E_T_ = ''"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

		If (cAliasQry)->(EoF())
			Help( ,, 'HELP',, "No romaneio selecionado não existem documentos de carga que são do tipo CIF com Redespacho, FOB com Redespacho ou Consignado com Redespacho. ", 1, 0,)
			Return .F.
		EndIf
		(cAliasQry)->(dbCloseArea())
	EndIf

	cQuery := " SELECT GW1.GW1_NRDC,"
	cQuery += "        GW1.GW1_TPFRET,"
	cQuery += "        GW1.GW1_CDTPDC,"
	cQuery += "        GW1.GW1_EMISDC,"
	cQuery += "        GW1.GW1_SERDC,"
	cQuery += "        GXE.GXE_SIT,"
	cQuery += "        GWF.GWF_ORIGEM"
	cQuery += " FROM "+RetSqlName('GW1')+" GW1"
	cQuery += " LEFT JOIN "+RetSqlName('GWH')+" GWH ON GWH.GWH_FILIAL = GW1.GW1_FILIAL"
	cQuery += " AND GWH.GWH_CDTPDC = GW1.GW1_CDTPDC"
	cQuery += " AND GWH.GWH_EMISDC = GW1.GW1_EMISDC"
	cQuery += " AND GWH.GWH_SERDC  = GW1.GW1_SERDC"
	cQuery += " AND GWH.GWH_NRDC   = GW1.GW1_NRDC"
	cQuery += " AND GWH.D_E_L_E_T_ = ' '"
	cQuery += " LEFT JOIN "+RetSqlName('GWF')+" GWF ON GWF.GWF_FILIAL = GWH.GWH_FILIAL"
	cQuery += " AND GWF.GWF_NRCALC = GWH_NRCALC"
	cQuery += " AND GWF.D_E_L_E_T_ = ' '"
	cQuery += " LEFT JOIN "+RetSqlName('GXD')+" GXD ON GXD.GXD_FILCAL = GWH.GWH_FILIAL"
	cQuery += " AND GXD.GXD_NRCALC = GWH.GWH_NRCALC"
	cQuery += " AND GXD.D_E_L_E_T_ = ' '"
	cQuery += " LEFT JOIN "+RetSqlName('GXE')+" GXE ON GXE.GXE_FILIAL = GXD.GXD_FILIAL"
	cQuery += " AND GXE.GXE_CODLOT = GXD.GXD_CODLOT"
	cQuery += " AND GXE.D_E_L_E_T_ = ' '"
	cQuery += " WHERE GW1.GW1_FILIAL = '"+xFilial('GW1')+"'"
	cQuery += "   AND GW1.GW1_NRROM = '"+GWN->GWN_NRROM+"'"
	cQuery += "   AND GW1.D_E_L_E_T_ = ''"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

	//Verifica se a origem de cálculos é válida
	While (cAliasQry)->(!Eof())  .AND. !lRet
		If Empty((cAliasQry)->GWF_ORIGEM) .OR. (cAliasQry)->GWF_ORIGEM == "1"
			lRet := .T.
		EndIf
		(cAliasQry)->(dbSkip())
	EndDo

	If !lRet
		Help( ,, 'HELP',," O Romaneio possuí cálculos de origens 2=Informado,3=Apuracao Periodo,4=Simulacao,a alteração de Redespachantes somente é permitda para cálculos de origem 1=Calculados", 1, 0,)
		Return .F.
	EndIf

	lRet := .F.
	(cAliasQry)->(dbGoTop())
	//Verifica se há cálculo de provisão vinculado
	While (cAliasQry)->(!Eof())  .AND. !lRet
		If Empty((cAliasQry)->GXE_SIT) .OR. !((cAliasQry)->GXE_SIT $ '2|3|4|5')
			lRet := .T.
		EndIf
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())

	If !lRet
		Help( ,, 'HELP',, "Existem documentos do romaneio selecionado que possuem cálculo de provisão relacionado em um lote de provisão contábil já integrado. ", 1, 0,)
		Return .F.
	EndIf
	
		//Ponto de entrada validação Camil
	If ExistBlock("GFEA0509")
		lEsp := ExecBlock("GFEA0509",.F.,.F.,{nOpc})
	EndIf
	
	//Caso o romaneio encontra-se liberado é necessário reabrir o romaneio por meio da decisão do usuário
	If GWN->GWN_SIT == "3"  .and. lEsp == .T.
		If MsgYesNo("Deseja reabrir o romaneio para incluir o trecho de redespacho?","Resdespachante")
			//Grava a data para reliberar o romaneio
			dData := GWN->GWN_DTSAI
			cHora := GWN->GWN_HRSAI
			If !GFEA050REA(.T.)
				Return .F.
			EndIf
		Else
			Return .F.
		EndIf
	EndIf
Return lRet

Function GFE050PVIA()
	Local aArea 		:= GetArea()
	Local aAreaGWP 	:= GWP->(GetArea())
	Local lProssegue	:= .T.
	
	If GFXCP12116('GWP','GWP_VIAGEM')
		If Empty(GWN->GWN_VIAGEM)
			GfeMsgErro('Romaneio não está relacionado a uma viagem')
			lProssegue := .F.
		EndIf
	
		If lProssegue
	
			lProssegue := PosicionaGWP()
	
			If lProssegue
				GFEA58PVIA(,,,GWN->GWN_NRROM)
			EndIf
	
		EndIf
	
		RestArea(aAreaGWP)
		RestArea(aArea)
	Else
		Help(,,'HELP',,'Funcionalidade disponível a partir da versão 12.1.16.',1,0,)
	EndIf
Return

Static Function PosicionaGWP(lHelp,cMsg)
	Local lRet 	:= .T.
	Local aArea 	:= GetArea()
	Local cAlBkp 	:= Alias()
	Default lHelp := .T.
	Default cMsg 	:= ""

	dbSelectArea('GWP')
	GWP->(dbOrderNickName('VIAGEM'))
	If !GWP->(dbSeek(xFilial('GWP') + GWN->GWN_VIAGEM))
		cMsg := 'Viagem ' + GWN->GWN_VIAGEM + ' não localizada'
		If lHelp
			GfeMsgErro(cMsg)
		EndIf
		lRet := .F.
	EndIf

	RestArea(aArea)

	If cAlBkp != Nil .AND. !Empty(cAlBkp)
		dbSelectArea(cAlBkp)
	EndIf

Return lRet

Function GFE50NVG()
	Local oMdlAct := FwModelActive()
	Local oVwAct 	:= FwViewActive()
	Local cRet
	Local aQtdes 	:= {}
	Local cNrDc 	:= ""

	If Empty(FwFldGet("GWN_CDTRP"))
		GfeMsgErro("É necessário preencher o transportador antes de utilizar a ação")
		Return
	EndIf

	If oMdlAct:GetOperation() == MODEL_OPERATION_DELETE
		Return
	EndIf
	If oMdlAct:GetOperation() == MODEL_OPERATION_UPDATE
		If !GFEA058RVG(,@cNrDc)
			GfeMsgErro("Não é possível vincular romaneio que possui o documento " + AllTrim(cNrDc) + " com frete combinado/simulação com origem erp.")
			Return .F.
		EndIf
	EndIf

	cRet := GFEA058A(FwFldGet("GWN_NRROM"),FwFldGet("GWN_CDTRP"),FwFldGet("GWN_VIAGEM"))
	FwModelActive(oMdlAct)
	FwViewActive(oVwAct)

	If !Empty(cRet)
		oMdlAct:GetModel("GFEA050_GWN"):SetValue("GWN_VIAGEM",cRet)
		oMdlAct:lModify := .T.
	EndIf

Return

Function GFEA50CMT(oModel)
	Local lRet
	Local cViagem 	:= ''
	Local cViagAnt 	:= ''
	Local nop 			:= oModel:GetOperation()
	Local oModelGWN 	:= oModel:GetModel("GFEA050_GWN")
	Local aDados 		:= {}
	Local nX

	If oModelGWN:HasField("GWN_VIAGEM") .AND. FindFunction("GFE58ATVG")

		If nOp <> MODEL_OPERATION_INSERT
			cViagAnt := GWN->GWN_VIAGEM
		EndIf

		If nOp <> MODEL_OPERATION_DELETE
			cViagem := oModelGWN:GetValue('GWN_VIAGEM')
		EndIf

		lRet := FwFormCommit(oModel)

		If oModelGWN:HasField("GWN_CPESO")
			aAdd(aDados,{"GWN_CPESO",oModelGWN:GetValue("GWN_CPESO")})
		EndIf

		If oModelGWN:HasField("GWN_CVAL" )
			aAdd(aDados,{"GWN_CVAL",oModelGWN:GetValue("GWN_CVAL")})
		EndIf

		If oModelGWN:HasField("GWN_CVOL" )
			aAdd(aDados,{"GWN_CVOL",oModelGWN:GetValue("GWN_CVOL")})
		EndIf

		If oModelGWN:HasField("GWN_CQTDE")
			aAdd(aDados,{"GWN_CQTDE",oModelGWN:GetValue("GWN_CQTDE")})
		EndIf

		If !Empty(cViagem) .OR. !Empty(cViagAnt)
			GFE58ATVG(cViagem,GWN->GWN_CALC,GWN->GWN_MTCALC,GWN->GWN_DTCALC,GWN->GWN_HRCALC,GWN->GWN_FILIAL,GWN->GWN_NRROM,.T.,cViagAnt)
		EndIf

		If Len(aDados) > 0 .AND. nOp <> MODEL_OPERATION_DELETE
			dbSelectArea('GWN')
			RecLock('GWN',.F.)
			For nX := 1 to Len(aDados)
				&("GWN->" + aDados[nX][1]) := aDados[nX][2]
			Next nX
			MsUnlock('GWN')

		EndIf

	Else
		lRet := FwFormCommit(oModel)
	EndIf
Return lRet

/*--------------------------------------------------------------------------------------------------
{Protheus.doc} GFE050COMB
Informa os Documentos de Carga na tela de Frete Combinado

@sample
GFE050COMB()

@author Helder Fuckner dos Santos
@since 22/01/2015
@version 1.0
--------------------------------------------------------------------------------------------------*/
Function GFE050COMB()
	Local oFWMVCWindow, aCoors
	Local lRet 		:= .T.
	Local oView  		:= FWLoadView('GFEA084')
	Local oModel 		:= FWLoadModel('GFEA084')


//	Private lRateia	:= .F.

	dbSelectArea("GW1")
	GW1->( dbSetOrder(9) )
	If !GW1->( msSeek(xFilial("GW1") + GWN->GWN_NRROM) )
		MsgStop("Relacione documentos de carga antes de combinar um frete.","Atenção")
		Return .F.
	EndIf

	aTrecho := GetTrecho()
	lRet 	:= !Empty(aTrecho)

	If lRet
		aCoors := FWGetDialogSize(oMainWnd)
		oModel:SetOperation(MODEL_OPERATION_INSERT)
		oModel:Activate()
		If AbreCadastro(oModel,aTrecho)

			oView:SetModel(oModel)
			oView:EnableControlBar(.T.)
			oView:SetOperation(MODEL_OPERATION_INSERT)
			oView:SetUseCursor(.F.)
			oView:SetCloseOnOk({|| .T.})

			oFWMVCWindow := FWMVCWindow():New()
			oFWMVCWindow:SetUseControlBar(.T.)
			oFWMVCWindow:SetView(oView)
			oFWMVCWindow:SetCentered(.T.)
			oFWMVCWindow:SetPos(aCoors[1],aCoors[2])
			oFWMVCWindow:SetSize(aCoors[3],aCoors[4])
			oFWMVCWindow:SetTitle("Frete Combinado")
			oFWMVCWindow:Activate(,,Nil,.F.)
		EndIf
		oModel:Deactivate()
		FreeObJ(oModel)
	Else
		Help( ,, 'HELP',, 'Verifique se existem trechos pagos e se o transportador permite frete combinado.', 1, 0)
	EndIf

Return lRet

Static Function AbreCadastro(oModel, aTrecho)
	Local oModelGWH	:= oModel:GetModel('GFEA084_GWH')
	Local aEntregas	:= GWNEntregas(,,aTrecho[2], aTrecho[1])
	Local nI, nJ

	oModel:SetValue("GFEA084_GWF", "GWF_IDFRVI", "1")

	For nI := 1 To Len(aEntregas)
		For nJ := 1 To Len(aEntregas[nI])

			If !Empty(oModelGWH:GetValue('GWH_NRDC'))
				oModelGWH:AddLine(.T.)
			EndIf

			oModelGWH:SetValue('GWH_FILIAL',	aEntregas[nI][nJ][NPOSFILIAL])
			oModelGWH:SetValue('GWH_NRDC', 		aEntregas[nI][nJ][NPOSNRDC])
			oModelGWH:SetValue('GWH_CDTPDC', 	aEntregas[nI][nJ][NPOSTPDC])
			oModelGWH:SetValue('GWH_EMISDC', 	aEntregas[nI][nJ][NPOSEMIS])
			oModelGWH:SetValue('GWH_SERDC',		aEntregas[nI][nJ][NPOSSERDC])
			oModelGWH:SetValue('GWH_TRECHO',	aEntregas[nI][nJ][NPOSSEQ])
			If oModelGWH:VldLinedata() != .T.
				oModelGWH:DeleteLine()
			EndIf
		Next nJ
	Next nI

Return .T.

// Ref Ao retorno da função GWNEntregas
Static NPOSFILIAL	:= 1
Static NPOSTPDC	:= 2
Static NPOSEMIS	:= 3
Static NPOSSERDC	:= 4
Static NPOSNRDC	:= 5
Static NPOSCDTRP	:= 6
Static NPOSSEQ	:= 7
Static NPOSCDREM	:= 8
Static NPOSCDDEST	:= 9
Static NPOSENTNRC	:= 10
Static NPOSENTBAI	:= 11
Static NPOSENTEND	:= 12
Static NPOSORIGEM	:= 13
Static NPOSDESTIN	:= 14

/*/{Protheus.doc} AgrupaEntregas
(long_description)
@author alan.victor
@since 18/03/2015
@version 1.0
@param aDocCarga, array,
@param cCdTrp, character, Código do transportador, para filtrar as entregas. Em branco retorna de todos os tranportadores.
@param cTrecho, character, Sequência do trecho, para filtrar as entregas. Em branco retorna de todos os trechos.
@return ${return}, ${return_description}
/*/
Function GF50AGRENT(aDocCarga, cCdTrp, cTrecho)
	Local aEntregas := {}
	Local aArea
	Local nI, nJ, nCount
	Local nEntAgrup
	Local aInfoEnt
	Local nMaxDoc
	Local cOrigem
	Local cDestin
	Local areaGWN := GWN->(GetArea())
	
	GWN->(dbSetOrder(1))

	For nCount := 1 To Len(aDocCarga)
		dbSelectArea("GW1")
		GW1->(dbSetOrder(1))
		If GW1->(dbSeek( aDocCarga[nCount][NPOSFILIAL] + aDocCarga[nCount][NPOSTPDC] + aDocCarga[nCount][NPOSEMIS] + aDocCarga[nCount][NPOSSERDC] + aDocCarga[nCount][NPOSNRDC] ))
			dbSelectArea("GWU")
			GWU->(dbSetOrder(1))

			If GWU->(dbSeek( GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC ))

				While 	GWU->(!Eof()) .AND. ;
				GWU->GWU_FILIAL == GW1->GW1_FILIAL .AND.;
				GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .AND.;
				GWU->GWU_EMISDC == GW1->GW1_EMISDC .AND.;
				GWU->GWU_SERDC  == GW1->GW1_SERDC .AND.;
				GWU->GWU_NRDC   == GW1->GW1_NRDC

					If GWU->GWU_SEQ == '01'
						If GFXCP12117("GWU_NRCIDO") .And. !Empty(GWU->GWU_NRCIDO)
							cOrigem := GWU->GWU_NRCIDO
						Else
							GWN->(msSeek(xFilial("GWN") + GW1->GW1_NRROM))
							If !Empty(GWN->GWN_NRCIDO)
								cOrigem := GWN->GWN_NRCIDO
							Else
								cOrigem := Posicione("GU3",1,xFilial("GU3")+GW1->GW1_CDREM,"GU3_NRCID")
							EndIf
						EndIf
					Else
						If GFXCP12117("GWU_NRCIDO") .And. !Empty(GWU->GWU_NRCIDO)
							cOrigem := GWU->GWU_NRCIDO
						Else
							cOrigem := If(Empty(cDestin) , Posicione("GU3",1,xFilial("GU3")+GWU->GWU_CDTRP,"GU3_NRCID") , cDestin)
						EndIf
					EndIf
					
					cDestin := GWU->GWU_NRCIDD
					
					GWU->(dbSkip())
					
					If !GWU->(Eof()) .AND. ;
						GWU->GWU_FILIAL == GW1->GW1_FILIAL .AND.;
						GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .AND.;
						GWU->GWU_EMISDC == GW1->GW1_EMISDC .AND.;
						GWU->GWU_SERDC  == GW1->GW1_SERDC .AND.;
						GWU->GWU_NRDC   == GW1->GW1_NRDC
						
						//Se houver destino informado no trecho assume a cidade destino informado, caso contrario assume a cidade do
						//transportador do trecho seguinte, exceto o ultimo trecho, que tem outro tratamento
						if Empty(cDestin)
							cDestin := Posicione("GU3",1,xFilial("GU3")+GWU->GWU_CDTRP,"GU3_NRCID")
						EndIf
						GWU->(dbSkip(-1))
					Else
						GWU->(dbSkip(-1))
						GWN->(msSeek(xFilial("GWN") + GW1->GW1_NRROM))
						If !Empty(GWN->GWN_NRCIDD)
							cDestin := GWN->GWN_NRCIDD
						Else
							If !Empty(GW1->GW1_ENTNRC) .AND. GW1->GW1_ENTNRC != PADR("0",50)
								cDestin := GW1->GW1_ENTNRC
							Else
								cDestin := GWU->GWU_NRCIDD
							EndIf
						EndIf
					EndIf
					
					If GWU->GWU_PAGAR == "1" .AND. (Empty(cCdTrp) .OR. GWU->GWU_CDTRP == cCdTrp) .AND. (Empty(cTrecho) .OR. GWU->GWU_SEQ == cTrecho)
						
						aInfoEnt := {	GWU->GWU_FILIAL,;
						GWU->GWU_CDTPDC,;
						GWU->GWU_EMISDC,;
						GWU->GWU_SERDC,;
						GWU->GWU_NRDC,;
						GWU->GWU_CDTRP,;
						GWU->GWU_SEQ,;
						GW1->GW1_CDREM,;
						GW1->GW1_CDDEST,;
						GW1->GW1_ENTNRC,;
						GW1->GW1_ENTBAI,;
						GW1->GW1_ENTEND,;
						cOrigem,;
						cDestin;
						}

						nMaxDoc := Posicione("GU3", 1, xFilial("GU3")+GWU->GWU_CDTRP, "GU3_MAXDOC")

						If Len(aEntregas) == 0
							aAdd(aEntregas, {aInfoEnt})
						Else
							nEntAgrup := 0

							For nI := 1 To Len(aEntregas)
								For nJ := 1 To Len(aEntregas[nI])
									// Agrupar na mesma entrega
									If aEntregas[nI][nJ][NPOSCDTRP]  == GWU->GWU_CDTRP .AND. ;
									aEntregas[nI][nJ][NPOSCDREM]  == GW1->GW1_CDREM .AND. ;
									aEntregas[nI][nJ][NPOSCDDEST] == GW1->GW1_CDDEST .AND. ;
									aEntregas[nI][nJ][NPOSENTNRC] == GW1->GW1_ENTNRC .And. ;
									aEntregas[nI][nJ][NPOSENTBAI] == GW1->GW1_ENTBAI .And. ;
									aEntregas[nI][nJ][NPOSENTEND] == GW1->GW1_ENTEND .AND. ;
									aEntregas[nI][nJ][NPOSORIGEM] == cOrigem .And. ;
									aEntregas[nI][nJ][NPOSDESTIN] == cDestin .AND. ;
									nMaxDoc > 1 .AND. Len(aEntregas[nI]) < nMaxDoc

										nEntAgrup := nI

									EndIf
								Next nJ
							Next nI

							If nEntAgrup > 0
								aAdd(aEntregas[nEntAgrup], aInfoEnt)
							Else
								aAdd(aEntregas, {aInfoEnt})
							EndIf
						EndIf
					EndIf

					GWU->(dbSkip())
				EndDo
			EndIf
		EndIf
	Next nCount
	RestArea(areaGWN)
Return aEntregas

/*/{Protheus.doc} GWNEntregas
(long_description)
@author alan.victor
@since 17/03/2015
@version 1.0
@param cFilRom, character, Filial do Romaneio (em branco pega o registro posicionado)
@param cNrRom, character, Número do Romaneio (em branco pega o registro posicionado)
@param cCdTrp, character, Código do transportador, para filtrar as entregas. Em branco retorna de todos os tranportadores.
@param cTrecho, character, Sequência do trecho, para filtrar as entregas. Em branco retorna de todos os trechos.
@return aEntregas, array contendo todas as entregas e documentos de carga de cada uma.
/*/
Function GWNEntregas(cFilRom, cNrRom, cCdTrp, cTrecho)
	Local aEntregas		:= {}
	Local aDocCarga		:= {}
	Local aArea

	Default cFilRom		:= GWN->GWN_FILIAL
	Default cNrRom		:= GWN->GWN_NRROM
	Default cCdTrp 		:= ""
	Default cTrecho		:= ""

	dbSelectArea("GWN")
	aArea := GWN->(GetArea())

	GWN->(dbSetOrder(1))
	If GWN->(dbSeek(cFilRom + cNrRom))
		dbSelectArea("GW1")
		GW1->(dbSetOrder(9))
		If GW1->(dbSeek(GWN->GWN_FILIAL + GWN->GWN_NRROM))
			While GW1->(!Eof()) .AND. GW1->GW1_FILIAL == GWN->GWN_FILIAL .AND. GW1->GW1_NRROM == GWN->GWN_NRROM
				aAdd(aDocCarga, { GW1->GW1_FILIAL, GW1->GW1_CDTPDC, GW1->GW1_EMISDC, GW1->GW1_SERDC, GW1->GW1_NRDC })
				GW1->(dbSkip())
			EndDo
		EndIf
	EndIf

	RestArea(aArea)

	aEntregas := GF50AGRENT(aDocCarga, cCdTrp, cTrecho)
Return aEntregas

/*/{Protheus.doc} GFE050DESC
Função responsável por deletar todos os cálculos combinados de um romaneio.
@author Leandro Conradi Zmovirzynski
@since 26/03/2018
@version 1.0
/*/
Function GFE050DESC()
	Local aCalc := {}
	Local nX
	Local oRetValid := GFEXFBB():New()
	
	If msgyesno("Deseja excluir todos os cálculos do tipo combinado vinculado a este romaneio?")
		GWF->( dbSetOrder(4) )
		If !GWF->( dbSeek(xFilial("GWF") + GWN->GWN_NRROM) )
			MsgInfo('Não há calculo relacionado ao romaneio', 'Frete Combinado')
			Return
		EndIf
		
		While !GWF->( Eof() ) .AND. GWF->GWF_FILIAL == xFilial("GWF") .AND. GWF->GWF_NRROM == GWN->GWN_NRROM
			//Valida se o cálculo pode ser deletado.
			oRetValid:SetNrCalc(GWF->GWF_NRCALC)
			oRetValid:SetOrigem(GWF->GWF_ORIGEM)
			oRetValid:Validar()
			If(!oRetValid:getStatus())
				MsgInfo(oRetValid:getMensagem())
				oRetValid:Destroy()
				Return
			EndIf
		
			aAdd(aCalc,GWF->GWF_NRCALC)
			GWF->( dbSkip() )
		EndDo
	
		GFEDelCalc(,,.T.,aCalc)		
		
		GWN->( dbSetOrder(1) )
		If GWN->( dbSeek(xFilial("GWN") + GWN->GWN_NRROM) )
			RecLock("GWN", .F.)
				GWN->GWN_SIT    := "1"
				GWN->GWN_CALC   := "4"
				GWN->GWN_MTCALC := ""
        		GWN->GWN_DTCALC := CToD("  /  /    ")
        		GWN->GWN_HRCALC := ""
        		GWN->GWN_DTSAI  := CToD("  /  /    ")
        		GWN->GWN_HRSAI  := ""
        		If GWN->GWN_AGRUP == "1"
        			GWN->GWN_AGRUP := "2"
      	  		EndIf
			MsUnLock("GWN")
		EndIf
	EndIf
	oRetValid:Destroy()
Return

Static Function GetTrecho()
	Local cQuery
	Local aTrechos	:= {}
	Local aRet 		:= {}
	Local aRet2		:= {}
	Local cAliasTmp

	// GW1	Documentos de Carga
	// GWU	Trechos do Itinerario
	// GU3	Emitentes
	cQuery := "SELECT DISTINCT GWU.GWU_SEQ, GWU.GWU_CDTRP, GU3.GU3_NMEMIT"
	cQuery += "  FROM "+ RetSQLName("GW1") +" GW1"
	cQuery += " INNER JOIN "+ RetSQLName("GWU") +" GWU ON GWU.GWU_FILIAL = GW1.GW1_FILIAL"
	cQuery += "   AND GWU.GWU_EMISDC = GW1.GW1_EMISDC"
	cQuery += "   AND GWU.GWU_CDTPDC = GW1.GW1_CDTPDC"
	cQuery += "   AND GWU.GWU_SERDC  = GW1.GW1_SERDC"
	cQuery += "   AND GWU.GWU_NRDC   = GW1.GW1_NRDC"
	cQuery += "   AND GWU.GWU_PAGAR  = '1'"
	cQuery += " INNER JOIN " + RetSQLName("GU3") + " GU3 ON GU3.GU3_CDEMIT = GWU.GWU_CDTRP"
	cQuery += " WHERE GW1.GW1_NRROM  = '"+ GWN->GWN_NRROM +"'"
	cQuery += "   AND GW1.GW1_FILIAL = '"+ GWN->GWN_FILIAL +"'"
	cQuery += "   AND GU3.GU3_FRCOMB = '1'"
	cQuery += " ORDER BY GWU.GWU_SEQ, GWU.GWU_CDTRP"

	cAliasTmp := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTmp, .F., .T.)

	While !(cAliasTmp)->(Eof())
		aAdd(aRet, {((cAliasTmp)->GWU_SEQ == "01"), (cAliasTmp)->GWU_SEQ, (cAliasTmp)->GWU_CDTRP, (cAliasTmp)->GU3_NMEMIT})
		(cAliasTmp)->(dbSkip())
	EndDo

	(cAliasTmp)->(dbCloseArea())

	If Len(aRet) > 1
		aRet2 := TelaTrecho(aRet)
	Else 
		if Len(aRet) > 0
			aDel(aRet[1],1)
			aSize(aRet[1], Len(aRet[1])-1)
			aRet2 := aRet[1]
		EndIf
	EndIf

Return aRet2

Static Function TelaTrecho(aTrechos)
	Local oDlgTrc
	Local oBrowse
	Local nAlt    	:= 300
	Local nLrg    	:= 490
	Local aTrecho		:= {}
	Local oOK 			:= LoadBitmap(GetResources(),"LBOK")
	Local oNO 			:= LoadBitmap(GetResources(),"LBNO")
	Local aColsName	:= {"","Trecho","Transp","Nome Transportador"}
	Local aColsSize	:= {20,25,60,70}
	Local bConfirm
	Local bCancel

	Private aRetTrecho := aTrechos

	//--------------------------
	// Montagem da tela
	//--------------------------
	Define MsDialog oDlgTrc Title "Selecionar Trecho" From 00,00 To nAlt,nLrg Of oMainWnd Color CLR_BLACK,RGB(225,225,225) Pixel
	oDlgTrc:lEscClose := .F.

	oBrowse := TWBrowse():New(0,0,248,120,,aColsName,aColsSize,oDlgTrc,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
	oBrowse:SetArray( aTrechos )
	oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oBrowse:bLine := {|| { If(aRetTrecho[oBrowse:nAt,01],oOK,oNO),aRetTrecho[oBrowse:nAt,02], aRetTrecho[oBrowse:nAt,03],aRetTrecho[oBrowse:nAt,04] } }
	// Troca a imagem no duplo click do mouse
	oBrowse:bLDblClick := {|| DlgTrcDblClick(aRetTrecho, oBrowse) }

	bConfirm	:= {|| IIf( VerTlTre(aRetTrecho) , (aTrecho := aRetTrecho[oBrowse:nAt], aDel(aTrecho,1), aSize(aTrecho, Len(aTrecho)-1), oDlgTrc:End() ), .F. ) }
	bCancel	:= {|| oDlgTrc:End() }
	ACTIVATE MSDIALOG oDlgTrc ON INIT EnchoiceBar(oDlgTrc, bConfirm, bCancel,, ) CENTERED

Return aTrecho

Static Function DlgTrcDblClick(aRetTrecho, oBrowse)
	Local nX
	Local nPosMarcar := oBrowse:nAt

	For nX := 1 To Len(aRetTrecho)
		aRetTrecho[nX][1] := nX == nPosMarcar
		//		oBrowse:GoPosition(nI)
		//		oBrowse:DrawSelect()
	Next nX

	oBrowse:Refresh()

Return

Static Function VerTlTre(aRetTrecho)
	Local lRet	:= .T.
	Local nInd	:= 0
	Local nX

	For nX := 1 To Len(aRetTrecho)
		If aRetTrecho[nX][1] == .T.
			nInd += 1
		EndIf
	Next nX
	
	If nInd == 0
		MsgInfo('É necessário selecionar um Trecho!', 'Frete Combinado')
		lRet := .F.
	EndIf

	If nInd > 1
		MsgInfo('Selecione somente um Trecho!', 'Frete Combinado')
		lRet := .F.
	EndIf

Return lRet

Static Function TrocouCrgComp(oModelGwn)
	Local lRet1 := .F.
	Local lRet2 := .F.
	Local lRet3 := .F.
	Local lRet4 := .F.
	Local lRet5 := .F.

	If oModelGwn:HasField('GWN_VIAGEM')
		lRet1 := GWN->GWN_VIAGEM <> FwFldGet( 'GWN_VIAGEM')
	EndIf

	If oModelGwn:HasField('GWN_CPESO')
		lRet2 := GWN->GWN_CPESO <> FwFldGet( 'GWN_CPESO')
	EndIf

	If oModelGwn:HasField('GWN_CVAL')
		lRet3 := GWN->GWN_CVAL <> FwFldGet( 'GWN_CVAL')
	EndIf

	If oModelGwn:HasField('GWN_CVOL')
		lRet4 := GWN->GWN_CVOL <> FwFldGet( 'GWN_CVOL')
	EndIf

	If oModelGwn:HasField('GWN_CQTDE')
		lRet5 := GWN->GWN_CQTDE <> FwFldGet( 'GWN_CQTDE')
	EndIf

Return lRet1 .OR. lRet2 .OR. lRet3 .OR. lRet4 .OR. lRet5

/*/{Protheus.doc} GFE050PMAI
Barra de Processa envio do e-mail
@author Leonardo Ribas Jimenez Hernandez
@since 14/12/2016
@version 1.0
@param 
/*/
Function GFE050PMAI()
	
	If GFXCP12117("GU2_RECNFE") == .T.
		Processa({|| GFE050MAIL(.T.)},'Enviando e-mail aos destinatários do romaneio ' + GWN->GWN_NRROM)
	Else
		Help(,,'HELP',,'Funcionalidade disponível a partir da versão 12.1.17.',1,0,)
	EndIf
Return 

/*/{Protheus.doc} GFE050MAIL
(long_description)
@author marcos.wagner
@since 10/11/2016
@version 1.0
@param lMenu, Boolean, Indica se a função foi chamada via menu ou não
/*/
Function GFE050MAIL(lMenu)
Local aOldArea 	 := GetArea()
Local cTit 		 := "Envio de arquivo XML NFe"
Local aFileEmail := {}, aFiles := {}
Local nI, nJ, nScan, nScan2
Local cMV_NFEDIR := GetNewPar("MV_NFEDIR","")
Local cEnvXMLNFE := GetNewPar("MV_NFEENV","1")
Local cMailTxtOr := "Anexo os arquivos XML das notas fiscais referente ao Embarque [" + AllTrim(GWN->GWN_FILIAL) + " / " + GWN->GWN_NRROM + "]."
Local cMailTxtAu := ''
Local cMailNtFis := ''
Local cDocGW1 	 := ''
Local cBARRAS 	 := "", cNovoArq := "", cMsgErro := ""
Local lTemContat := .F.
Local lRet 		 := .T.
Local lExisDoc 	 := .F.
Local aContatos  := {}
Local nDocRom 	 := 0
Local lEnvEdi    := .T.
Local lIsBlind := IsBlind()

	If lIsBlind
		lMenu := .F.
	EndIf
	
	If lMenu
		If cEnvXMLNFE == '1'
			cMsgErro := "Para enviar os arquivos XML para os transportadores, verifique o parâmetro 'Envio XML NFe'."
			If !lIsBlind .And. lMenu
				GFEMsgErro(cMsgErro)
			EndIf
			lRet := .F.
		EndIf
	Else
		If cEnvXMLNFE <> '2' //Automática
	       Return .F.
		EndIf
	EndIf
	
	If lRet
		If Empty(cMV_NFEDIR)
			cMsgErro := "Não foi possível realizar o envio dos arquivos de NFe. 'Diretório XML NFe' deve ser informado nos Parâmetros do Módulo."
			If !lIsBlind .And. lMenu
				GFEMsgErro(cMsgErro)
			EndIf
			lRet := .F.
		Else
			If !ExistDir(cMV_NFEDIR)
				cMsgErro := "Não foi possível realizar o envio dos arquivos de NFe. Diretório XML NFe não encontrado."
				If !lIsBlind .And. lMenu
					GFEMsgErro(cMsgErro)
				EndIf
				lRet := .F.
			EndIf
	EndIf

	If lRet
		If Right(AllTrim(cMV_NFEDIR),1) != "\"
           cMV_NFEDIR := AllTrim(cMV_NFEDIR) + "\"
      	EndIf
		
		// Varre o diretório e procura pelas páginas gravadas.
		aFiles := Directory( cMV_NFEDIR + "*.xml" )

		GW1->(dbSetOrder(9))
		If GW1->(dbSeek(xFilial("GW1")+GWN->GWN_NRROM)) //GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC
			While GW1->(!Eof()) .AND. GW1->GW1_FILIAL == xFilial("GW1") .AND. GW1->GW1_NRROM == GWN->GWN_NRROM
			 nDocRom := nDocRom +1
				GV5->(dbSetOrder(1))
				If GV5->(dbSeek(xFilial("GV5")+GW1->GW1_CDTPDC)) .AND. GV5->GV5_EDI == '1'
					// Monta um Vetor com o path e nome do arquivo em cada linha para passar via email
					For nI:= 1 to Len(aFiles)
						lExisDoc := .F.
						cMailNtFis := ''
						If AllTrim(GW1->GW1_DANFE) $ aFiles[nI][1]
							lExisDoc := .T.
						Else
							GXP->(dbSetOrder(1))
							If GXP->(dbSeek(xFilial("GXP")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC))
								While GXP->(!Eof()) .AND. GXP->GXP_FILIAL == xFilial("GXP") .AND. GXP->GXP_CDTPDC == GW1->GW1_CDTPDC .AND.;
								 GXP->GXP_EMISDC == GW1->GW1_EMISDC .AND. GXP->GXP_SERDC == GW1->GW1_SERDC .AND. GXP->GXP_NRDC == GW1->GW1_NRDC
									If AllTrim(GXP->GXP_DANFE) $ aFiles[nI][1]
										lExisDoc := .T.
										nDocRom := nDocRom +1
										cMailNtFis := " [" + AllTrim(GXP->GXP_SERORI) +" / " + AllTrim(GXP->GXP_DOCORI) +"]"
										Exit
								 	EndIf
								 	GXP->(dbSkip())	
								EndDo
							EndIf
						EndIf
						aContatos := {} 

						//Buscando os contatos - Inicio
						aAdd(aContatos,{GW1->GW1_EMISDC})
						GWU->(dbSetOrder(4))
						If GWU->(dbSeek(xFilial("GWU")+GW1->GW1_NRDC))
							While GWU->(!Eof()) .AND.;
								GWU->GWU_FILIAL+GWU->GWU_NRDC == xFilial("GWU")+GW1->GW1_NRDC
						
								nScan := aScan(aContatos,{|x| x[1] == GWU->GWU_CDTRP})
								If nScan == 0
								    If GWU->GWU_PAGAR == '1'
								    	aAdd(aContatos,{GWU->GWU_CDTRP})
								    EndIf
								EndIf
						
								GWU->(dbSkip())
							EndDo
						EndIf
						//Buscando os contatos - Fim

						For nJ := 1 to Len(aContatos)
							GU2->(dbSetOrder(1))
							If GU2->(dbSeek(xFilial("GU2")+aContatos[nJ][1]))
								While GU2->(!Eof()) .AND. GU2->GU2_FILIAL == xFilial("GU2") .AND. GU2->GU2_CDEMIT == aContatos[nJ][1]
									If GU2->GU2_RECNFE == '1' .AND. GU2->GU2_SIT == '1'
										nScan := aScan(aFileEmail,{|x| x[1] == GU2->GU2_EMAIL})
										If nScan == 0
											If Empty(GW1->GW1_DANFE)
												cDocGW1 := ""
											Else
												cDocGW1	:= "[ " + AllTrim(GW1->GW1_SERDC) +" / " + AllTrim(GW1->GW1_NRDC) + "]"
											EndIf
											cMailTxtAu := cMailTxtOr + Char(13) + Chr(10) +;
											"Notas Fiscais: " + cDocGW1
											cMailTxtAu := cMailTxtAu + cMailNtFis 
											If lExisDoc
												AADD(aFileEmail,{GU2->GU2_EMAIL, {aFiles[nI][1]}, cMailTxtAu,{}})
											Else
												AADD(aFileEmail,{GU2->GU2_EMAIL, {}, cMailTxtAu,{}})
											EndIf
										Else
											If lExisDoc
											   nScan2 := aScan(aFileEmail[nScan][2], {|x| x == aFiles[nI][1] } )
                                               If nScan2 == 0
                                                  AADD(aFileEmail[nScan][2],aFiles[nI][1])
                                                  lTemContat := .T.
                                               EndIf   
											EndIf

											If At(AllTrim(GW1->GW1_SERDC) +" / " + AllTrim(GW1->GW1_NRDC),aFileEmail[nScan][3]) == 0 .And.;
												!Empty(GW1->GW1_DANFE)
												cMailTxtAu := aFileEmail[nScan][3] + " ; [" + AllTrim(GW1->GW1_SERDC) +" / " + AllTrim(GW1->GW1_NRDC) +"]"
												aFileEmail[nScan][3] := cMailTxtAu
											EndIf
											
											If !Empty(cMailNtFis) .And.;
												At(AllTrim(GXP->GXP_SERORI) +" / " + AllTrim(GXP->GXP_DOCORI),aFileEmail[nScan][3]) == 0 .And.;
												!Empty(GXP->GXP_DANFE) 
												cMailTxtAu := cMailTxtAu + cMailNtFis 
												aFileEmail[nScan][3] := cMailTxtAu
											EndIf
										EndIf
									EndIf
									GU2->(dbSkip())
								EndDo
							EndIf
						Next nJ
					Next nI
				EndIf
				If GV5->GV5_EDI == '2'
				   lEnvEdi := .F.
				   Exit 	  
				EndIf
				GW1->(dbSkip())
			EndDo
		EndIf

		If Len(aFileEmail) > 0
	
			cBARRAS := If(isSRVunix(),"/","\")
			cRootPath := Alltrim(GetSrvProfString("RootPath",cBARRAS))
			If Right(AllTrim(cRootPath),1) != cBARRAS
               cRootPath := AllTrim(cRootPath) + cBARRAS
			EndIf
			If !ExistDir(cRootPath+"XMLGFE")
				MakeDir(cRootPath+"XMLGFE")
			EndIf
		
			If !lIsBlind
				ProcRegua(Len(aFileEmail))
			Endif

			For nI := 1 to Len(aFileEmail) //Copia os arquvios a serem enviados por email para o Rootpath, pois a função GFEEnvMail está preparada para tal.
				If !lIsBlind
					IncProc("Enviando...")
				EndIf
				If !Empty(aFileEmail[nI][1])
					For nJ := 1 to Len(aFileEmail[nI][2])
						cNovoArq := cBARRAS+'XMLGFE'+cBARRAS+aFileEmail[nI][2][nJ]
						__copyfile(cMV_NFEDIR+aFileEmail[nI][2][nJ],cNovoArq)
						aFileEmail[nI][2][nJ] := cNovoArq
					Next nJ
                    
                    If Len(aFileEmail[nI][2]) <= nDocRom .AND. Len(aFileEmail[nI][2]) != 0
						//Zipando os XMLs
						tarCompress( aFileEmail[nI][2], "\xmlgfe\xml.tar" )
						GzCompress( "\xmlgfe\xml.tar", "\xmlgfe\xml.tar.gz" )
						AADD(aFileEmail[nI][4],"\xmlgfe\xml.tar.gz")
						If SubStr(aFileEmail[nI][3],Len(aFileEmail[nI][3]),1) == ";"
							aFileEmail[nI][3] := SubStr(aFileEmail[nI][3],1,Len(aFileEmail[nI][3])-1)
						Endif
						aRet := GFEMail(aFileEmail[nI][1], cTit, aFileEmail[nI][3], .F., aFileEmail[nI][4])
						If !aRet[1]
							cMsgErro := aRet[2]
							GFEMsgErro(cMsgErro)
							lRet := .F.
						EndIf
	
						//Deleta os arquivos do diretório temporário - Inicio
						For nJ := 1 to Len(aFileEmail[nI][2])
							FErase(aFileEmail[nI][2][nJ])
						Next nJ
						FErase("\xmlgfe\xml.tar")
						FErase("\xmlgfe\xml.tar.gz")
						//Deleta os arquivos do diretório temporário - Fim
					Else
				        cMsgErro := "Não foi possível realizar o envio dos arquivos de NFe. Um ou mais arquivos não foram localizados no diretório informado."
						If !lIsBlind .And. lMenu
				        	GFEMsgErro(cMsgErro)
						EndIf
				        lRet := .F.
					EndIf
				EndIf
			Next nI
		Else
		    If !lEnvEdi 
		       cMsgErro := "Não foi possível realizar o envio dos arquivos de NFe.Verifique se o tipo de documento de carga está marcado para Envia EDI/NFe."
				If !lIsBlind .And. lMenu
					GFEMsgErro(cMsgErro)
				EndIf
				lRet := .F.	
			Else   		
				If Len(aFiles) == 0 .OR. !lExisDoc
				   cMsgErro := "Não foi possível realizar o envio dos arquivos de NFe. Um ou mais arquivos não foram localizados no diretório informado."
					If !lIsBlind .And. lMenu
						GFEMsgErro(cMsgErro)
					EndIf
					lRet := .F.
				Else
					If !lTemContat
						cMsgErro := "Não foi possível realizar o envio dos arquivos de NFe. Não há contato cadastrado para recebimento dos arquivos XML NFe."
						If !lIsBlind .And. lMenu
							GFEMsgErro(cMsgErro)
						EndIf
						lRet := .F.	
		          	EndIf
		        EndIf
			EndIf
		EndIf
	EndIf
EndIf

If cEnvXMLNFE == "1"
	cGWNENVNFE := "3" //Enviado ? Não se aplica
Else
	If lRet
		cGWNENVNFE := "1" //Enviado ? Sim
	Else
		cGWNENVNFE := "2" //Enviado ? Não
	EndIf
EndIf

//Atualiza o status para "Enviado"
	Reclock("GWN",.F.)
	If GFXCP12117("GWN_ENVNFE") == .T.
		GWN->GWN_ENVNFE := cGWNENVNFE
	EndIf
	If GFXCP12117("GWN_MOTNFE") == .T.
		GWN->GWN_MOTNFE := cMsgErro
	EndIf
	GWN->(MsUnlock())

RestArea(aOldArea)

Return lRet

/*/{Protheus.doc} GFEA050CAL
	Função genérica que verifica se o Cálculo (recebido por parâmetro) possui Documento de Frete atrelado.
@author marcos.wagner
@since 20/09/2016
@version 1.0
@param cNrCalc, character, Número do Calculo
@param lEncontrou, logic, Indica se encontrou documento de frete para o cálculo
/*/
Function GFEA050CAL(cNrCalc,lEncontrou,cMsg,lBloqueio)

Local lCalCDoc := .F.  // Calculo com documento de frete
Local oModel65
Local cQuery := "", cAliasQry := ""
Default lEncontrou := .F.
Default lBloqueio := .F.

cAliasQry := GetNextAlias()
cQuery := "SELECT GW3.GW3_NRDF FROM " + RetSQLName( "GWF" ) + " GWF "
cQuery += "INNER JOIN " + RetSQLName( "GWH" ) + " GWH "
cQuery += "ON GWH.GWH_FILIAL = GWF.GWF_FILIAL "
cQuery += "AND GWH.GWH_NRCALC = GWF.GWF_NRCALC "
cQuery += "INNER JOIN " + RetSQLName( "GW4" ) + " GW4 "
cQuery += "ON GW4_FILIAL = GWH_FILIAL "
cQuery += "AND GW4_TPDC = GWH_CDTPDC "
cQuery += "AND GW4_SERDC = GWH_SERDC "
cQuery += "AND GW4_EMISDC = GWH_EMISDC "
cQuery += "AND GW4_NRDC = GWH_NRDC "
cQuery += "INNER JOIN " + RetSQLName( "GW3" ) + " GW3 " 
cQuery += "ON GW4_NRDF = GW3.GW3_NRDF "
cQuery += "AND GW4_FILIAL = GW3_FILIAL "
cQuery += "AND GW4_CDESP = GW3_CDESP "
cQuery += "AND GW4_EMISDF = GW3_EMISDF "
cQuery += "AND GW4_SERDF = GW3_SERDF "
cQuery += "AND GW4_DTEMIS = GW3_DTEMIS "
cQuery += "WHERE GW3.GW3_SITFIS = '4' "
cQuery += " AND GWF.GWF_NRCALC = '" + cNrCalc + "' "
cQuery += " AND GWF.GWF_FILIAL = '" + xFilial("GWF") + "' "
cQuery += " AND GWF.GWF_NRDF   <> '" + Space(TamSX3("GWF_NRDF")[1]) + "' "
cQuery += " AND GWF.D_E_L_E_T_ <> '*' "
cQuery += " AND GW3.D_E_L_E_T_ <> '*' "
cQuery += " AND GWH.D_E_L_E_T_ <> '*' "
cQuery += " AND GW4.D_E_L_E_T_ <> '*' "		
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

If !(cAliasQry)->( Eof() )
	lCalCDoc := .T.
EndIf

(cAliasQry)->(dbCloseArea())

If lCalCDoc
	If SuperGetMv("MV_GFEAJDF",,'1') == '1'
		If cMsg == Nil
			Help( ,, 'HELP',, 'Cálculo de frete que já possui um Documento de Frete com o mesmo tipo, não podem ser reajustados.', 1, 0)
		EndIf
		cMsg := 'Cálculo de frete que já possui um Documento de Frete com o mesmo tipo, não podem ser reajustados.'
		lBloqueio := .T.
	Else
		oModel65 := FwLoadModel("GFEA065")
		oModel65:SetOperation(MODEL_OPERATION_UPDATE)
		If oModel65:Activate()
			lCalCDoc := .F. //Utilizado no GFEA050 apenas
			lBloqueio := .F.
		Else
			lCalCDoc := .T. //Utilizado no GFEA050 apenas
			If cMsg == Nil
				Help( ,, 'HELP',, "Não foi possível efetivar/aprovar o ajuste: " +  oModel65:GetErrorMessage()[6], 1, 0)
			EndIf
			cMsg := oModel65:GetErrorMessage()[6]
			lBloqueio := .T.
		EndIf
		oModel65:DeActivate()
		oModel65:Destroy()
		FreeObj(oModel65)
		lEncontrou := .T. //Utilizado no GFEA085 apenas
	EndIf
Else
	lBloqueio := .F.
EndIf

Return lCalCDoc
/*/{Protheus.doc} GF50VLROM
	Função que valida e lista os trechos que poderão ser recalculados.
@author siegklenes.beulke
@since 20/09/2016
@version 1.0
@param cNrRom, character, Número do Romaneio
@param lCalcAuto, logico, Uso dde quando utilizar o cálculo automático
/*/
Function GF50VLROM(cNrRom,lCalcAuto,cCalculando)
	Local cAlQuery,cAlQryGWO, cQyGWF
	Local aRet := {0,{},{},{}} // 0=Todos poderão ser recalculados; 1=alguns poderão ser recalculados; 2= Nenhum poderá ser recalculado; 3= Romaneio calculado no ERP
	Local aAreaGW1
	Local aRetLib 
	Local nCount   := 0
	Local nCntErro := 0
	Local nX
	Local nY
	Local nZ
	Local nPos
	Local nGW1RecNo
	Local aData
	Local cTrecho
	Local cQuery := "" 
	Local lOk	:= .F.
	Local cGWF_TPCALC	:= ""
	Local cGWF_NROCO	:= ""
	Local cGWF_NRPREF	:= ""
	Local cMV_DPSERV := SuperGetMV("MV_DPSERV", .F., "1")

	cQuery := " SELECT DISTINCT GW1.R_E_C_N_O_ GW1_RECNO,"
	cQuery += "GW1_EMISDC,"
	cQuery += "GW1_SERDC ,"
	cQuery += "GW1_NRDC  ,"
	cQuery += "GW1_CDTPDC,"
	cQuery += "GW1_CDREM ,"
	cQuery += "GW1_CDDEST,"
	cQuery += "GW1_ENTEND,"
	cQuery += "GW1_ENTBAI,"
	cQuery += "GW1_ENTNRC,"
	cQuery += "GW1_ENTCEP,"
	cQuery += "GW1_NRREG ,"
	cQuery += "GW1_TPFRET,"
	cQuery += "GW1_ICMSDC,"
	cQuery += "GW1_USO   ,"
	cQuery += "GW1_CARREG,"
	cQuery += "GW1_NRROM ,"
	cQuery += "GW1_QTVOL ,GW4_EMISDF,GWF_NRCALC,GWU_SEQ" + IIf(GFXCP12116("GWF","GWF_EMISDF") == .F. .And. cMV_DPSERV == "2", ", GW4_NRDC, GW3_NRDF AS GW3_NRDF" , ",GW4_NRDC, GWF_NRDF AS GW3_NRDF ")
	cQuery += " FROM " + RetSqlName("GW1") + " GW1"
	cQuery += " INNER JOIN " + RetSqlName("GWU") + " GWU ON GWU_FILIAL = '" + xFilial("GWU") + "' AND GWU_CDTPDC = GW1_CDTPDC AND GWU_EMISDC = GW1_EMISDC AND GWU_SERDC = GW1_SERDC AND GWU_NRDC = GW1_NRDC "
	cQuery += " AND GWU.D_E_L_E_T_ = ' '"
	cQuery += " LEFT JOIN " + RetSqlName("GWH") + " GWH ON GWH_FILIAL = '" + xFilial("GWH") + "' AND GWH_CDTPDC = GW1_CDTPDC AND GWH_EMISDC = GW1_EMISDC AND GWH_SERDC = GW1_SERDC AND GWH_NRDC = GW1_NRDC "
	cQuery += " AND GWH.D_E_L_E_T_ = ' ' "
	cQuery += " LEFT JOIN " + RetSqlName("GWF") + " GWF ON GWF_FILIAL = '" + xFilial("GWF") + "' AND GWF_NRCALC = GWH_NRCALC"
	cQuery += " AND GWF.D_E_L_E_T_ = ' ' "
	cQuery += " LEFT JOIN " + RetSqlName("GW4") + " GW4 ON GW4_FILIAL = '" + xFilial("GW4") + "' "
	If GFXCP12116("GWF","GWF_EMISDF") == .T. .And. cMV_DPSERV == "1"
		cQuery += " AND GW4_EMISDF = GWF_EMISDF "
		cQuery += " AND GW4_CDESP = GWF_CDESP "
		cQuery += " AND GW4_SERDF = GWF_SERDF "
		cQuery += " AND GW4_NRDF = GWF_NRDF  "
		cQuery += " AND GW4_DTEMIS = GWF_DTEMDF "
	EndIf
	cQuery += " AND GW4_EMISDC = GW1_EMISDC "
	cQuery += " AND GW4_SERDC = GW1_SERDC "
	cQuery += " AND GW4_NRDC = GW1_NRDC "
	cQuery += " AND GW4_TPDC = GW1_CDTPDC "
	cQuery += " AND GW4.D_E_L_E_T_ = ' ' "
	If GFXCP12116("GWF","GWF_EMISDF") == .F. .And. cMV_DPSERV == "2"
		cQuery += " LEFT JOIN " + RetSqlName("GW3") + " GW3 ON GW3_FILIAL = '" + xFilial("GW3") + "' "
		cQuery += " AND GW4_EMISDF = GW3_EMISDF "
		cQuery += " AND GW4_CDESP = GW3_CDESP "
		cQuery += " AND GW4_SERDF = GW3_SERDF "
		cQuery += " AND GW4_NRDF  = GW3_NRDF  "
		cQuery += " AND GW4_DTEMIS = GW3_DTEMIS "
		cQuery += " AND GW3_TPDF = GWF_TPCALC "
		cQuery += " AND GW3.D_E_L_E_T_ = ' ' "
	EndIf
	cQuery += " WHERE GW1.D_E_L_E_T_ = ' ' AND GW1_FILIAL = '" + xFilial("GW1") + "' AND GW1_NRROM = '" + cNrRom + "'"
	cQuery += " AND GW1_SIT IN ('4','5') "
	cQuery += " ORDER BY GW1.R_E_C_N_O_,GWU_SEQ"
	
	cAlQuery := MpSysOpenQuery(ChangeQuery(cQuery))
	
	While !(cAlQuery)->(Eof())
		
		nCount++
		
		cQuery := "SELECT GWF.GWF_FILIAL, GWF.GWF_NRCALC, GW4.GW4_NRDF, gwh_nrcalc, GW4_NRDC "
		cQuery += "FROM " + RetSqlName("GWF") + " GWF "
		cQuery += "INNER JOIN " + RetSqlName("GWH") + " GWH ON (GWH.GWH_FILIAL = '" + xFilial("GWH") + "'  "
		cQuery += "  AND GWH.GWH_NRCALC = GWF.GWF_NRCALC AND GWH.D_E_L_E_T_ <> '*') "
		cQuery += "INNER JOIN " + RetSqlName("GW4") + " GW4 ON (GW4.GW4_FILIAL = '" + xFilial("GW4") + "'  "
		cQuery += "  AND GW4.GW4_TPDC = GWH.GWH_CDTPDC  "
		cQuery += "  AND GW4.GW4_EMISDC = GWH.GWH_EMISDC  "
		cQuery += "  AND GW4.GW4_SERDC = GWH.GWH_SERDC  "
		cQuery += "  AND GW4.GW4_NRDC = GWH.GWH_NRDC  "
		cQuery += "  AND GW4.D_E_L_E_T_ <> '*') "
		cQuery += " WHERE  "
		cQuery += "      GWF.D_E_L_E_T_ <> '*'  "
		cQuery += "  AND GW4_FILIAL ='" + xFilial("GW1") + "' "
		cQuery += "  AND GW4_EMISDC = '" + (cAlQuery)->GW1_EMISDC + "' "
		cQuery += "  AND GW4_SERDC = '" + (cAlQuery)->GW1_SERDC + "' "
		cQuery += "  AND GW4_NRDC = '" + (cAlQuery)->GW1_NRDC + "' "
		cQuery += "  AND GW4_TPDC = '" + (cAlQuery)->GW1_CDTPDC + "' "
		cQuery += "  AND GWF.GWF_TPCALC IN " + If(cCalculando == "ROMANEIO","('1','6')","('7') AND GWF.GWF_NROCO = ' ' ") 
		cQuery += "  AND GWF.GWF_NRCALC = '" + (cAlQuery)->GWF_NRCALC + "' "
		cQuery += "  AND GWF.GWF_SEQTRE = '" + (cAlQuery)->GWU_SEQ + "'"
		
		cQyGWF := MpSysOpenQuery(ChangeQuery(cQuery))
		
		IF !(cQyGWF)->(Eof()) .OR. Empty((cAlQuery)->GWF_NRCALC) 

			If !Empty((cAlQuery)->GW3_NRDF)
				nCntErro++
				aRet[1] := 1
				aAdd(aRet[2],{.F.,"Há documentos de carga vinculados a documento de frete.",(cAlQuery)->GW1_RECNO,;
											 (cAlQuery)->GW1_EMISDC,;
											 (cAlQuery)->GW1_SERDC ,;
											 (cAlQuery)->GW1_NRDC  ,;
											 (cAlQuery)->GW1_CDTPDC,;
											 (cAlQuery)->GW1_CDREM ,;
											 (cAlQuery)->GW1_CDDEST,;
											 (cAlQuery)->GW1_ENTEND,;
											 (cAlQuery)->GW1_ENTBAI,;
											 (cAlQuery)->GW1_ENTNRC,;
											 (cAlQuery)->GW1_ENTCEP,;
											 (cAlQuery)->GW1_NRREG ,;
											 (cAlQuery)->GW1_TPFRET,;
											 (cAlQuery)->GW1_ICMSDC,;
											 (cAlQuery)->GW1_USO   ,;
											 (cAlQuery)->GW1_CARREG,;
											 (cAlQuery)->GW1_NRROM ,;
											 (cAlQuery)->GW1_QTVOL ,;
											 (cAlQuery)->GWF_NRCALC,;
											 (cAlQuery)->GWU_SEQ,;
											 (cAlQuery)->GW4_NRDC,;
											 (cAlQuery)->GW4_EMISDF,;
											 (cAlQuery)->GW3_NRDF })
				aAdd(aRet[3],"Há documentos de carga vinculados a documento de frete.")
				aAdd(aRet[4],(cAlQuery)->GWF_NRCALC)
				(cAlQuery)->( dbSkip() )
				Loop
			EndIf
			(cAlQuery)->(aAdd(aRet[2],{.T.,"OK",GW1_RECNO,;
											 GW1_EMISDC,;
											 GW1_SERDC ,;
											 GW1_NRDC  ,;
											 GW1_CDTPDC,;
											 GW1_CDREM ,;
											 GW1_CDDEST,;
											 GW1_ENTEND,;
											 GW1_ENTBAI,;
											 GW1_ENTNRC,;
											 GW1_ENTCEP,;
											 GW1_NRREG ,;
											 GW1_TPFRET,;
											 GW1_ICMSDC,;
											 GW1_USO   ,;
											 GW1_CARREG,;
											 GW1_NRROM ,;
											 GW1_QTVOL ,;
											 GWF_NRCALC,;
											 GWU_SEQ,;
											 "",;
											 "",;
											 ""}))
		EndIf
		(cQyGWF)->(DbCloseArea())
		
		(cAlQuery)->( dbSkip() )
	EndDo
	
	(cAlQuery)->(DbCloseArea())
	
	cQuery := "SELECT DISTINCT GW1.R_E_C_N_O_ GW1_RECNO,"
	cQuery += "GW1_EMISDC,"
	cQuery += "GW1_SERDC ,"
	cQuery += "GW1_NRDC  ,"
	cQuery += "GW1_CDTPDC,"
	cQuery += "GW1_CDREM ,"
	cQuery += "GW1_CDDEST,"
	cQuery += "GW1_ENTEND,"
	cQuery += "GW1_ENTBAI,"
	cQuery += "GW1_ENTNRC,"
	cQuery += "GW1_ENTCEP,"
	cQuery += "GW1_NRREG ,"
	cQuery += "GW1_TPFRET,"
	cQuery += "GW1_ICMSDC,"
	cQuery += "GW1_USO   ,"
	cQuery += "GW1_CARREG,"
	cQuery += "GW1_NRROM ,"
	cQuery += "GXD_CODLOT ,"
	cQuery += "GW1_QTVOL,GWF_ORIGEM, GWF_TPCALC, GWF_NRCALC ,GWF_NRPREF,GWU_SEQ,GWF_TRANSP,GWF_NROCO, " + IIF(GFXCP12116("GWF","GWF_EMISDF") == .T. .And. cMV_DPSERV == "1", "GWF_NRDF AS GWF_NRDF","GW4_NRDF AS GWF_NRDF")
	cQuery += " FROM " + RetSqlName("GW1") + " GW1"
	cQuery += " INNER JOIN " + RetSqlName("GWU") + " GWU ON GWU_FILIAL = '" + xFilial("GWU") + "' AND GWU_CDTPDC = GW1_CDTPDC AND GWU_EMISDC = GW1_EMISDC AND GWU_SERDC = GW1_SERDC AND GWU_NRDC = GW1_NRDC "
	cQuery += " AND GWU.D_E_L_E_T_ = ' '"
	cQuery += " LEFT JOIN " + RetSqlName("GWH") + " GWH ON GWH_FILIAL = '" + xFilial("GWH") + "' AND GWH_CDTPDC = GW1_CDTPDC AND GWH_EMISDC = GW1_EMISDC AND GWH_SERDC = GW1_SERDC AND GWH_NRDC = GW1_NRDC "
	cQuery += " AND GWH.D_E_L_E_T_ = ' ' "
	
	cQuery += " LEFT JOIN " + RetSqlName("GWF") + " GWF ON GWF_FILIAL = '" + xFilial("GWF") + "' AND GWF_NRCALC = GWH_NRCALC"
	cQuery += " AND GWF.D_E_L_E_T_ = ' '  and GWF.GWF_SEQTRE = gwu.GWU_SEQ "

	cQuery += " LEFT JOIN " + RetSqlName("GW4") + " GW4 ON GW4_FILIAL = '" + xFilial("GW4") + "' "
	If GFXCP12116("GWF","GWF_EMISDF") == .T. .And. cMV_DPSERV == "1"
		cQuery += " AND GW4_EMISDF = GWF_EMISDF "
		cQuery += " AND GW4_CDESP = GWF_CDESP "
		cQuery += " AND GW4_SERDF = GWF_SERDF "
		cQuery += " AND GW4_NRDF = GWF_NRDF  "
		cQuery += " AND GW4_DTEMIS = GWF_DTEMDF "
	EndIf
	cQuery += " AND GW4_EMISDC = GW1_EMISDC "
	cQuery += " AND GW4_SERDC = GW1_SERDC "
	cQuery += " AND GW4_NRDC = GW1_NRDC "
	cQuery += " AND GW4_TPDC = GW1_CDTPDC "
	cQuery += " AND GW4.D_E_L_E_T_ = ' ' "

	cQuery += " LEFT JOIN " + RetSqlName("GXD") + " GXD ON GXD_FILCAL = GWH_FILIAL AND GXD_NRCALC = GWH_NRCALC "
	cQuery += " AND GXD.D_E_L_E_T_ = ' ' "
	
	cQuery += " WHERE GW1.D_E_L_E_T_ = ' ' AND GW1_FILIAL = '" + xFilial("GW1") + "' AND GW1_NRROM = '" + cNrRom + "'"
	cQuery += " AND GW1_SIT IN ('4','5') "
//	cQuery += " ORDER BY GW1.R_E_C_N_O_,GWU_SEQ"
	cQuery += " ORDER BY  GW1.R_E_C_N_O_,GWF_NRCALC DESC ,GWU_SEQ "

	MpSysOpenQuery(ChangeQuery(cQuery),cAlQuery)

	While !(cAlQuery)->( Eof() )
		
		cGWF_TPCALC	:= (cAlQuery)->GWF_TPCALC // 1=Normal;2=Compl Valor;3=Compl Imposto;4=Reentrega;5=Devolucao;6=Redespacho;7=Servico;8=Estimativa
		cGWF_NROCO	:= (cAlQuery)->GWF_NROCO
		cGWF_NRPREF	:= (cAlQuery)->GWF_NRPREF
		
		nCount++
		
		If cCalculando == "ROMANEIO"
			lOk := ((cGWF_TPCALC=="1") .OR. (cGWF_TPCALC=="6"))
		Else
			lOk := ((cGWF_TPCALC=="7") .AND. Empty(cGWF_NROCO))
		EndIf

		if lOk
			//If !Empty((cAlQuery)->GWF_NRPREF)
			If !Empty(cGWF_NRPREF)
				nCntErro++
				aRet[1] := 1
				aAdd(aRet[2],{.F.,"Há cálculos vinculados a Pré-Faturas.",(cAlQuery)->GW1_RECNO,;
											 (cAlQuery)->GW1_EMISDC,;
											 (cAlQuery)->GW1_SERDC ,;
											 (cAlQuery)->GW1_NRDC  ,;
											 (cAlQuery)->GW1_CDTPDC,;
											 (cAlQuery)->GW1_CDREM ,;
											 (cAlQuery)->GW1_CDDEST,;
											 (cAlQuery)->GW1_ENTEND,;
											 (cAlQuery)->GW1_ENTBAI,;
											 (cAlQuery)->GW1_ENTNRC,;
											 (cAlQuery)->GW1_ENTCEP,;
											 (cAlQuery)->GW1_NRREG ,;
											 (cAlQuery)->GW1_TPFRET,;
											 (cAlQuery)->GW1_ICMSDC,;
											 (cAlQuery)->GW1_USO   ,;
											 (cAlQuery)->GW1_CARREG,;
											 (cAlQuery)->GW1_NRROM ,;
											 (cAlQuery)->GW1_QTVOL ,;
											 (cAlQuery)->GWF_NRCALC,;
											 (cAlQuery)->GWU_SEQ,;
											 (cAlQuery)->GWF_NRDF,;
											 (cAlQuery)->GWF_TRANSP,;
											 (cAlQuery)->GWF_NRDF})
				aAdd(aRet[3],"Há cálculos vinculados a Pré-Faturas.")
				aAdd(aRet[4],(cAlQuery)->GWF_NRCALC)
				(cAlQuery)->( dbSkip() )
				Loop
			EndIf
			
			If GFXCP12116("GWF","GWF_EMISDF") == .T. .And. !Empty((cAlQuery)->GWF_NRDF) .And. cMV_DPSERV == "1"
				nCntErro++
				aRet[1] := 1
				aAdd(aRet[2],{.F.,"Há documentos de carga vinculados a documento de frete.",(cAlQuery)->GW1_RECNO,;
											 (cAlQuery)->GW1_EMISDC,;
											 (cAlQuery)->GW1_SERDC ,;
											 (cAlQuery)->GW1_NRDC  ,;
											 (cAlQuery)->GW1_CDTPDC,;
											 (cAlQuery)->GW1_CDREM ,;
											 (cAlQuery)->GW1_CDDEST,;
											 (cAlQuery)->GW1_ENTEND,;
											 (cAlQuery)->GW1_ENTBAI,;
											 (cAlQuery)->GW1_ENTNRC,;
											 (cAlQuery)->GW1_ENTCEP,;
											 (cAlQuery)->GW1_NRREG ,;
											 (cAlQuery)->GW1_TPFRET,;
											 (cAlQuery)->GW1_ICMSDC,;
											 (cAlQuery)->GW1_USO   ,;
											 (cAlQuery)->GW1_CARREG,;
											 (cAlQuery)->GW1_NRROM ,;
											 (cAlQuery)->GW1_QTVOL ,;
											 (cAlQuery)->GWF_NRCALC,;
											 (cAlQuery)->GWU_SEQ,;
											 (cAlQuery)->GWF_NRDF,;
											 (cAlQuery)->GWF_TRANSP,;
											 (cAlQuery)->GWF_NRDF})
				aAdd(aRet[3],"Há documentos de carga vinculados a documento de frete.")
				aAdd(aRet[4],(cAlQuery)->GWF_NRCALC)
				(cAlQuery)->( dbSkip() )
				Loop
			EndIf
			
			If !Empty((cAlQuery)->GXD_CODLOT)
				nCntErro++
				aRet[1] := 1
				aAdd(aRet[2],{.F.,"Há cálculos vinculados a Lotes de Provisão.",(cAlQuery)->GW1_RECNO,;
											 (cAlQuery)->GW1_EMISDC,;
											 (cAlQuery)->GW1_SERDC ,;
											 (cAlQuery)->GW1_NRDC  ,;
											 (cAlQuery)->GW1_CDTPDC,;
											 (cAlQuery)->GW1_CDREM ,;
											 (cAlQuery)->GW1_CDDEST,;
											 (cAlQuery)->GW1_ENTEND,;
											 (cAlQuery)->GW1_ENTBAI,;
											 (cAlQuery)->GW1_ENTNRC,;
											 (cAlQuery)->GW1_ENTCEP,;
											 (cAlQuery)->GW1_NRREG ,;
											 (cAlQuery)->GW1_TPFRET,;
											 (cAlQuery)->GW1_ICMSDC,;
											 (cAlQuery)->GW1_USO   ,;
											 (cAlQuery)->GW1_CARREG,;
											 (cAlQuery)->GW1_NRROM ,;
											 (cAlQuery)->GW1_QTVOL ,;
											 (cAlQuery)->GWF_NRCALC,;
											 (cAlQuery)->GWU_SEQ,;
											 (cAlQuery)->GWF_NRDF,;
											 (cAlQuery)->GWF_TRANSP,;
											 (cAlQuery)->GWF_NRDF})
				aAdd(aRet[3],"Há cálculos vinculados a Lotes de Provisão.")
				aAdd(aRet[4],(cAlQuery)->GWF_NRCALC)
				(cAlQuery)->( dbSkip() )
				Loop
			EndIf
	
			If (cAlQuery)->GWF_ORIGEM $ "2;4" .AND. cGWF_TPCALC $ "16"
				nCntErro++
				aRet[1] := 1
				If !lCalcAuto .And. (cAlQuery)->GWF_ORIGEM == "2"
					aAdd(aRet[2],{.F.,"Há frete combinado.",(cAlQuery)->GW1_RECNO,; //"Romaneio já possui Frete Combinado"
											 (cAlQuery)->GW1_EMISDC,;
											 (cAlQuery)->GW1_SERDC ,;
											 (cAlQuery)->GW1_NRDC  ,;
											 (cAlQuery)->GW1_CDTPDC,;
											 (cAlQuery)->GW1_CDREM ,;
											 (cAlQuery)->GW1_CDDEST,;
											 (cAlQuery)->GW1_ENTEND,;
											 (cAlQuery)->GW1_ENTBAI,;
											 (cAlQuery)->GW1_ENTNRC,;
											 (cAlQuery)->GW1_ENTCEP,;
											 (cAlQuery)->GW1_NRREG ,;
											 (cAlQuery)->GW1_TPFRET,;
											 (cAlQuery)->GW1_ICMSDC,;
											 (cAlQuery)->GW1_USO   ,;
											 (cAlQuery)->GW1_CARREG,;
											 (cAlQuery)->GW1_NRROM ,;
											 (cAlQuery)->GW1_QTVOL ,;
											 (cAlQuery)->GWF_NRCALC,;
											 (cAlQuery)->GWU_SEQ,;
											 (cAlQuery)->GWF_NRDF,;
											 (cAlQuery)->GWF_TRANSP,;
											 (cAlQuery)->GWF_NRDF})
					aAdd(aRet[3],"Há frete combinado.")
					aAdd(aRet[4],(cAlQuery)->GWF_NRCALC)
				ElseIf !lCalcAuto .And. (cAlQuery)->GWF_ORIGEM == "4"
					If FindFunction("GFEA050ALI")
						aAreaGW1:= GW1->(GetArea())
						aRetLib := GFEA050ALI(xFilial("GW1")+cNrRom) // Verifica se o cálculo do documento pode ser liberado
						If aRetLib[1] //Quando passa nessa verificação, já é olhado todos os documentos relacionados ao romaneio.
							aRet[1] := 3
							(cAlQuery)->(aAdd(aRet[2],{.T.,"Romaneio possui apenas Fretes Simulados e será somente relacionado ao(s) cálculo(s). A situação do cálculo passará a ser 'Calculado com sucesso'",GW1_RECNO, GW1_SERDC, GW1_NRDC}))
							(cAlQuery)->( dbCloseArea() )
							aAdd(aRet[3],"Romaneio possui apenas Fretes Simulados e será somente relacionado ao(s) cálculo(s). A situação do cálculo passará a ser 'Calculado com sucesso'")
							Return aRet
						Else
							aAdd(aRet[2],{.F.,aRetLib[2],(cAlQuery)->GW1_RECNO,;
											 (cAlQuery)->GW1_EMISDC,;
											 (cAlQuery)->GW1_SERDC ,;
											 (cAlQuery)->GW1_NRDC  ,;
											 (cAlQuery)->GW1_CDTPDC,;
											 (cAlQuery)->GW1_CDREM ,;
											 (cAlQuery)->GW1_CDDEST,;
											 (cAlQuery)->GW1_ENTEND,;
											 (cAlQuery)->GW1_ENTBAI,;
											 (cAlQuery)->GW1_ENTNRC,;
											 (cAlQuery)->GW1_ENTCEP,;
											 (cAlQuery)->GW1_NRREG ,;
											 (cAlQuery)->GW1_TPFRET,;
											 (cAlQuery)->GW1_ICMSDC,;
											 (cAlQuery)->GW1_USO   ,;
											 (cAlQuery)->GW1_CARREG,;
											 (cAlQuery)->GW1_NRROM ,;
											 (cAlQuery)->GW1_QTVOL ,;
											 (cAlQuery)->GWF_NRCALC,;
											 (cAlQuery)->GWU_SEQ,;
											 (cAlQuery)->GWF_NRDF,;
											 (cAlQuery)->GWF_TRANSP,;
											 (cAlQuery)->GWF_NRDF})
							aAdd(aRet[3],aRetLib[2])
						EndIf
						RestArea(aAreaGW1)
					EndIf
				EndIf
				(cAlQuery)->( dbSkip() )
				Loop
			EndIf
			If GFXCP12117("GWO_NROCO") == .T.
				// Ajustes não cancelados relacionados à ocorrência.
				cQuery := "SELECT GWO.R_E_C_N_O_ GWO_RECNO FROM " + RetSqlName("GWO") + " GWO"
				cQuery += " WHERE D_E_L_E_T_ = ' '"
				cQuery += " AND GWO_NROCO <> ' '"
				cQuery += " AND GWO_SITAJU IN ('1','2')"
				cQuery += " AND GWO_FILIAL = '" + xFilial("GWO") + "'"
				cQuery += " AND GWO_NRCALC = '" + (cAlQuery)->GWF_NRCALC + "'"
				If !Empty(cAlQryGWO)
					MpSysOpenQuery(ChangeQuery(cQuery),cAlQryGWO)//Executa um dbclosearea automática caso esteja aberto.
				Else
					cAlQryGWO := MpSysOpenQuery(ChangeQuery(cQuery))
				EndIf
				If !(cAlQryGWO)->(Eof())
					nCntErro++
					aRet[1] := 1
					aAdd(aRet[2],{.F.,"Há cálculos cancelados por ocorrência.",(cAlQuery)->GW1_RECNO,;
												 (cAlQuery)->GW1_EMISDC,;
												 (cAlQuery)->GW1_SERDC ,;
												 (cAlQuery)->GW1_NRDC  ,;
												 (cAlQuery)->GW1_CDTPDC,;
												 (cAlQuery)->GW1_CDREM ,;
												 (cAlQuery)->GW1_CDDEST,;
												 (cAlQuery)->GW1_ENTEND,;
												 (cAlQuery)->GW1_ENTBAI,;
												 (cAlQuery)->GW1_ENTNRC,;
												 (cAlQuery)->GW1_ENTCEP,;
												 (cAlQuery)->GW1_NRREG ,;
												 (cAlQuery)->GW1_TPFRET,;
												 (cAlQuery)->GW1_ICMSDC,;
												 (cAlQuery)->GW1_USO   ,;
												 (cAlQuery)->GW1_CARREG,;
												 (cAlQuery)->GW1_NRROM ,;
												 (cAlQuery)->GW1_QTVOL ,;
												 (cAlQuery)->GWF_NRCALC,;
												 (cAlQuery)->GWU_SEQ,;
												 (cAlQuery)->GWF_NRDF,;
												 (cAlQuery)->GWF_TRANSP,;
												 (cAlQuery)->GWF_NRDF})
					aAdd(aRet[3],"Há cálculos cancelados por ocorrência.")
					aAdd(aRet[4],(cAlQuery)->GWF_NRCALC)
					(cAlQuery)->( dbSkip() )
					Loop
				EndIf
			EndIf
		EndIf
		aAdd(aRet[2],{.T.,"OK" ,(cAlQuery)->GW1_RECNO,;
											(cAlQuery)->GW1_EMISDC,;
											(cAlQuery)->GW1_SERDC ,;
											(cAlQuery)->GW1_NRDC  ,;
											(cAlQuery)->GW1_CDTPDC,;
											(cAlQuery)->GW1_CDREM ,;
											(cAlQuery)->GW1_CDDEST,;
											(cAlQuery)->GW1_ENTEND,;
											(cAlQuery)->GW1_ENTBAI,;
											(cAlQuery)->GW1_ENTNRC,;
											(cAlQuery)->GW1_ENTCEP,;
											(cAlQuery)->GW1_NRREG ,;
											(cAlQuery)->GW1_TPFRET,;
											(cAlQuery)->GW1_ICMSDC,;
											(cAlQuery)->GW1_USO   ,;
											(cAlQuery)->GW1_CARREG,;
											(cAlQuery)->GW1_NRROM ,;
											(cAlQuery)->GW1_QTVOL ,;
											(cAlQuery)->GWF_NRCALC,;
											(cAlQuery)->GWU_SEQ,;
											"",;
											(cAlQuery)->GWF_TRANSP,;
											""})
		(cAlQuery)->( dbSkip() )
	EndDo
	(cAlQuery)->( dbCloseArea() )
	
	If !Empty(cAlQryGWO)
		(cAlQryGWO)->(dbCloseArea() )
	EndIf

	aSort(aRet[2],,,{|x,y| x[7]+x[4]+x[5]+x[6]+x[22]      < y[7]+y[4]+y[5]+y[6]+y[22]})
	
	nX := 1
	While nX <= Len(aRet[2])
		cTrecho := aRet[2,nX,7]+aRet[2,nX,4]+aRet[2,nX,5]+aRet[2,nX,6]+aRet[2,nX,22]
		nY := nX + 1
		While nY <= Len(aRet[2]) .And. cTrecho == aRet[2,nY,7]+aRet[2,nY,4]+aRet[2,nY,5]+aRet[2,nY,6]+aRet[2,nY,22]
			If aRet[2,nY,1] == .F.
				aRet[2,nX,1] := .F.
				aRet[2,nX,2] := aRet[2,nY,2]
			EndIf
			aDel(aRet[2],nY)
			aSize(aRet[2],Len(aRet[2])-1)
		EndDo
	nX++
	EndDo
	
	aSort(aRet[2],,,{|x,y| x[21]+x[7]+x[4]+x[5]+x[6]      < y[21]+y[7]+y[4]+y[5]+y[6]})
	// Remover todos os trechos que não puderem ser recalculados dentro de um cálculo. 
	// Caso o documento possua um trecho que se encaixe em outro cálculo e não houver impedimento, esse outro cálculo será recalculado.
	For nX := 1 To Len(aRet[2])
		If aRet[2,nX,1] == .F.
			If !Empty(aRet[2,nX,21])
				nPos := aScan(aRet[2],{|y|y[21] == aRet[2,nX,21]})
			Else
				nPos := Len(aRet[2]) + 1
			EndIf
			While nPos <= Len(aRet[2]) .And. aRet[2,nPos,21] == aRet[2,nX,21]
				If aRet[2,nPos,1]
					nCntErro++
				EndIf
				aRet[2,nPos,1] := .F.
				nPos++
			EndDo
		EndIf
	Next nX
	
	aSort(aRet[3])
	nX := 1
	While nX <= Len(aRet[3])
		cTrecho := aRet[3,nX]
		nY := nX + 1
		While nY <= Len(aRet[3]) .And. cTrecho == aRet[3,nY]
			aDel(aRet[3],nY)
			aSize(aRet[3],Len(aRet[3])-1)
		EndDo
	nX++
	EndDo
	
	nCount := Len(aRet[2])
	nCntErro := 0
	
	For nX := 1 To nCount
		If aRet[2,nX,1] == .F.
			nCntErro++
		EndIf
	Next nX
	
	If nCount == nCntErro
		aRet[1] := 2
	EndIf
	aSort(aRet[2],,,{|x,y| StrZero(x[3],10) + x[22] < StrZero(y[3],10) + y[22]})
Return aRet

Function GF50ARCLC(aDocsCarg,aDocCarg,aItDoc,aTrchDoc,aNoCalc)
	Local aTrechos
	Local nX,nY
	Local nChave
	Local aUnitiliz
	Local lGW8VALLIQ := GFXCP12118("GW8_VALLIQ")
	Local lXFBGWUDC := FindFunction("XFBGWUDC")
	
	For nX := 1 To Len(aDocsCarg[2])
			
		If aDocsCarg[2,nX,1]
			If nChave != aDocsCarg[2,nX,3]// É permitido recalcular e o documento não repetiu
				aUnitiliz := {}
				nChave := aDocsCarg[2,nX,3]
				// Obtem a quantidade de unitizadores (embalagens) do documento de carga
				nQtdeUnit := 0
	
				GWB->( dbSetOrder(2) )
				GWB->( dbSeek(xFilial("GWB") + aDocsCarg[2,nX,7] + aDocsCarg[2,nX,4] + aDocsCarg[2,nX,5] + aDocsCarg[2,nX,6]) )
				While !GWB->( Eof() ) .AND. GWB->GWB_FILIAL == xFilial("GWB") .AND. GWB->GWB_CDTPDC == aDocsCarg[2,nX,7] .AND. ;
				GWB->GWB_EMISDC == aDocsCarg[2,nX,4] .AND. GWB->GWB_SERDC  == aDocsCarg[2,nX,5] .AND. GWB->GWB_NRDC   == aDocsCarg[2,nX,6]
	
					nQtdeUnit += GWB->GWB_QTDE

		    	nPos := aScan(aUnitiliz,{|x|x[1] == GWB->GWB_CDUNIT })
		    	If nPos == 0
		    		aAdd(aUnitiliz,{GWB->GWB_CDUNIT,GWB->GWB_QTDE})
		    	Else
		    		aUnitiliz[nPos][2] += GWB->GWB_QTDE
		    	EndIf
	
					GWB->( dbSkip() )
				EndDo
	
				aAdd(aDocCarg, {;
								aDocsCarg[2,nX,4],; //Emitente do Documento
								aDocsCarg[2,nX,5],; //Serie do Documento
								aDocsCarg[2,nX,6],; //Numero do Documento
								aDocsCarg[2,nX,7],; //Tipo do Documento
								aDocsCarg[2,nX,8],; //Remetente do Documento
								aDocsCarg[2,nX,9],; //Destinatario do Documento
								aDocsCarg[2,nX,10],; //Endereco de Entrega
								aDocsCarg[2,nX,11],; //Bairro de entrega
								aDocsCarg[2,nX,12],; //Cidade de Entrega
								aDocsCarg[2,nX,13],; //CEP de Entrega
								aDocsCarg[2,nX,14],; //Região de destino
								aDocsCarg[2,nX,15],; //Tipo de Frete
								aDocsCarg[2,nX,16],; //ICMS?
								aDocsCarg[2,nX,17],; //Finalidade da mercadoria
								aDocsCarg[2,nX,18],; //Número do carregamento
								aDocsCarg[2,nX,19],; //Numero do Agrupador
								If(nQtdeUnit > 0, nQtdeUnit, aDocsCarg[2,nX,20]),; //Quantidade de Unitizadores ou qtde de volumes do documento de carga
								aUnitiliz; //Codigo do Unitilizador + Quantidade do Unitilizador
				})
				
				GW8->( dbSetOrder(1) )
				GW8->( dbSeek(xFilial("GW8") + aDocsCarg[2,nX,7] + aDocsCarg[2,nX,4] + aDocsCarg[2,nX,5] + aDocsCarg[2,nX,6]) )
				While !GW8->( Eof() ) .AND. GW8->GW8_FILIAL == xFilial("GW8") .AND. GW8->GW8_CDTPDC == aDocsCarg[2,nX,7] .AND. ;
				GW8->GW8_EMISDC == aDocsCarg[2,nX,4] .AND. GW8->GW8_SERDC == aDocsCarg[2,nX,5] .AND. GW8->GW8_NRDC == aDocsCarg[2,nX,6]
	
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
									GW8->GW8_TRIBP, ;   // Frete tributado PIS
									IIF(lGW8VALLIQ,GW8->GW8_VALLIQ,0) ;// Valor Liquido
									})
	
					GW8->( dbSkip() )
				EndDo
			EndIf
			If lXFBGWUDC
				aTrechos := XFBGWUDC(,xFilial("GWU"),aDocsCarg[2,nX,7],aDocsCarg[2,nX,4],aDocsCarg[2,nX,5],aDocsCarg[2,nX,6],aDocsCarg[2,nX,22])
				For nY := 1 To Len(aTrechos)
					aAdd(aTrchDoc,aClone(aTrechos[nY]))
				Next nY
			Else
				GWU->(dbSetOrder(01))
				GWU->(dbSeek(xFilial("GWU")+aDocsCarg[2,nX,7]+aDocsCarg[2,nX,4]+aDocsCarg[2,nX,5]+aDocsCarg[2,nX,6],.T.))
				While GWU->(!Eof()) .And. GWU->GWU_FILIAL == xFilial("GWU") .And. GWU->GWU_CDTPDC == aDocsCarg[2,nX,7] .And.;
					   GWU->GWU_EMISDC == aDocsCarg[2,nX,4] .And. GWU->GWU_SERDC == aDocsCarg[2,nX,5] .And. GWU->GWU_NRDC == aDocsCarg[2,nX,6]
			
					//ARRAY de Trechos do Documento
					aAdd(aTrchDoc,{	GWU->GWU_EMISDC,; //Emitente do Documento
									GWU->GWU_SERDC,;  //Serie do Documento
									GWU->GWU_NRDC,;   //Numero do Documento
									GWU->GWU_CDTPDC,; //Tipo do Documento
									GWU->GWU_SEQ,;    //Sequencia do Trecho
									GWU->GWU_CDTRP,;  //Transportador do Trecho 
									GWU->GWU_NRCIDD,;  //Cidade Destino 
									GWU->GWU_CDTPVC,; //Tipo de Veiculo do Trecho
									GWU->GWU_PAGAR}) 
					GWU->(dbSkip())   
						
				EndDo
			EndIf
		Else
			If lXFBGWUDC
				aTrechos := XFBGWUDC(,xFilial("GWU"),aDocsCarg[2,nX,7],aDocsCarg[2,nX,4],aDocsCarg[2,nX,5],aDocsCarg[2,nX,6],aDocsCarg[2,nX,22])
				For nY := 1 To Len(aTrechos)
					aTrechos[nY,9] := "2" // Considera não pago.
					aAdd(aTrchDoc,aClone(aTrechos[nY]))
					
				Next nY
			Else
				GWU->(dbSetOrder(01))
				GWU->(dbSeek(xFilial("GWU")+aDocsCarg[2,nX,7]+aDocsCarg[2,nX,4]+aDocsCarg[2,nX,5]+aDocsCarg[2,nX,6],.T.))
				While GWU->(!Eof()) .And. GWU->GWU_FILIAL == xFilial("GWU") .And. GWU->GWU_CDTPDC == aDocsCarg[2,nX,7] .And.;
					   GWU->GWU_EMISDC == aDocsCarg[2,nX,4] .And. GWU->GWU_SERDC == aDocsCarg[2,nX,5] .And. GWU->GWU_NRDC == aDocsCarg[2,nX,6]
			
					//ARRAY de Trechos do Documento
					aAdd(aTrchDoc,{	GWU->GWU_EMISDC,; //Emitente do Documento
									GWU->GWU_SERDC,;  //Serie do Documento
									GWU->GWU_NRDC,;   //Numero do Documento
									GWU->GWU_CDTPDC,; //Tipo do Documento
									GWU->GWU_SEQ,;    //Sequencia do Trecho
									GWU->GWU_CDTRP,;  //Transportador do Trecho 
									GWU->GWU_NRCIDD,;  //Cidade Destino 
									GWU->GWU_CDTPVC,; //Tipo de Veiculo do Trecho
									"2"}) 
					GWU->(dbSkip())   
						
				EndDo
			EndIf
			//aAdd(aNoCalc,aDocsCarg[2,nX,21])
		EndIf
		
	Next nX
	aNoCalc := aDocsCarg[4]
Return

/*/{Protheus.doc} GFE50NRROM
//TODO Gerar a numeração do romaneio. É utilizada no GFEA044 e pode ser utilizada na inicialização padrão do campo GWN_NRROM.
@author andre.wisnheski
@since 19/02/2018
@version 1.0
@return ${return}, ${Novo número do romaneio}

@type function
/*/
function GFE50NRROM()
	Local cNewCod := ''
	
	//Caso o cliente queira fazer uma numeração própria
	If ExistBlock("GFE05011")
		Return ExecBlock("GFE05011",.F.,.F.)
	EndIf
	
	If SuperGetMv("MV_ERPGFE",.F.,"1") == "2" .And. SuperGetMv("MV_GFEI12",.F.,"2") == "1" 
		cNewCod := GETSXENUM("DAK","DAK_COD") + '01'
		while (GFEA50GWN(xFilial("GWN"),cNewCod))
			ConfirmSX8()
			cNewCod := GETSXENUM("DAK","DAK_COD") + '01'
		EndDo
	Else
		cNewCod := GETSXENUM("GWN","GWN_NRROM")
		while (GFEA50GWN(xFilial("GWN"),cNewCod))
			ConfirmSX8()
			cNewCod := GETSXENUM("GWN","GWN_NRROM")
		EndDo
	EndIf
Return cNewCod

/*/{Protheus.doc} GFEA50GWN
//TODO Verifica se o numero do romaneio solicitado já existe na base de dados.
@author andre.wisnheski
@since 19/02/2018
@version 1.0
@return ${return}, ${return_description}
@param cFilGWN, characters, Filial
@param cNrGWN, characters, Romaneio
@type function
/*/
function GFEA50GWN(cFilGWN, cNrGWN)
	Local cAliGWN := GetNextAlias()
	Local cQuery := ""
	Local lRet
	
	cQuery := " SELECT GWN.GWN_FILIAL "
	cQuery += " FROM " + RetSQLName("GWN") + " GWN "
	cQuery += " WHERE GWN.GWN_FILIAL = '" + cFilGWN + "'"
	cQuery +=   " AND GWN.GWN_NRROM  = '" + cNrGWN  + "'"
	cQuery +=   " AND GWN.D_E_L_E_T_ <> '*' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliGWN, .F., .T.)
	
	lRet := (!(cAliGWN)->(Eof()))
	
	(cAliGWN)->(dbCloseArea())

Return lRet

function GFEA50GXT(cFilRom, cNrRom)
	Local aTblFrt	:= Array(21)
	Local lRet		:= .F.

	aTblFrt[21]:= ''

	If GFXCP12121('GWN_NRCT')
		// Valida contrato de transporte para o transportador
		if cFilRom != Nil
			//Localiza o Romaneio
			GWN->(dbSetOrder(01))
			GWN->(DbSeek(cFilRom + cNrRom))
		EndIf
    	If !Empty(GWN->GWN_NRCT)
			GXT->( dbSetOrder(01) )
			If GXT->( dbSeek(xFilial("GXT") + GWN->GWN_NRCT) )
				aTblFrt[1] := GXT->GXT_CDTRP
				aTblFrt[2] := GXT->GXT_NRTAB
				aTblFrt[20]:= GXT->GXT_NRNEG
				aTblFrt[21]:= GWN->GWN_NRCT
				lRet := .T.
			EndIf
		EndIf			
	EndIf
Return {lRet, aTblFrt}