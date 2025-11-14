#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

#Define CTMARCA			3
#Define CTFILDOC		7
#Define CTDOCTO			8
#Define CTSERIE			9

/*/{Protheus.doc} TMSXCPL2
Liberação de viagens
@author siegklenes.beulke
@since 29/10/2015
@version 1.0
@example
TMSXCPL2
/*/

Function TMSXCP2()
	Local oBrowse
	Private aCores		:= TMSXCP2Cor()
	Private aRotina := MenuDef(.T.)
	Public lRotaDigitada := .T. //Define se a deve limpar o campo de sequencia após um set value
	mBrowse(6,1,22,75,'DJZ',,,,,,aCores,,,,,,,,)
Return

Function TMSXCP2Cor()

Local aCores := {}

	AAdd( aCores ,{ "DJZ_CPLSIT == '0'" ,"BR_BRANCO"   } )
	AAdd( aCores ,{ "DJZ_CPLSIT == '1'" ,"BR_CINZA"    } )
	AAdd( aCores ,{ "DJZ_CPLSIT == '2'" ,"BR_VERDE"    } )
	AAdd( aCores ,{ "DJZ_CPLSIT == '3'" ,"BR_VERMELHO" } )
	AAdd( aCores ,{ "DJZ_CPLSIT == '4'" ,"BR_PINK"     } )
	AAdd( aCores ,{ "DJZ_CPLSIT == '5'" ,"BR_PRETO"    } )
	AAdd( aCores ,{ "DJZ_CPLSIT == '6'" ,"BR_AMARELO"  } )
	
Return aCores

Function TMSXCP2Leg()

Local cTitulo := ''
Local aCr :=    {{"BR_BRANCO"  , "Recebida"            },; 
				{ "BR_CINZA"   , "Aguardando liberação"},;
				{ "BR_VERDE"   , "Liberada"            },;
				{ "BR_VERMELHO", "Falha liberação"     },;
				{ "BR_PINK"    , "Reprogramada"        },;
				{ "BR_PRETO"   , "Cancelada"           },;
				{ "BR_AMARELO" , "Rejeitada"           }}
				
cTitulo := "Viagem CPL"
BrwLegenda( cTitulo, "Situação", aCr ) //'Status'

Return( Nil )

//Static _aMark := {}
Function TMSXCPL2()
	Local oBrowse
	Public lRotaDigitada := .T. //Define se a deve limpar o campo de sequencia após um set value

	If !OMSXCPL1AT()
		Return
	EndIf
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("DJZ")
	oBrowse:SetMenuDef("TMSXCPL2")
	oBrowse:AddLegend( "DJZ_CPLSIT=='0'", "BR_BRANCO", "Recebida" )
	oBrowse:AddLegend( "DJZ_CPLSIT=='1'", "BR_CINZA", "Aguardando liberação" )
	oBrowse:AddLegend( "DJZ_CPLSIT=='2'", "BR_VERDE", "Liberada"             )
	oBrowse:AddLegend( "DJZ_CPLSIT=='3'", "BR_VERMELHO", "Falha liberação"   )
	oBrowse:AddLegend( "DJZ_CPLSIT=='4'", "BR_PINK", "Reprogramada"          )
	oBrowse:AddLegend( "DJZ_CPLSIT=='5'", "BR_PRETO", "Cancelada"            )
	oBrowse:AddLegend( "DJZ_CPLSIT=='6'", "BR_AMARELO", "Rejeitada"          )
	oBrowse:SetDescription("Desbloqueio de viagens")
	
	oBrowse:Activate()                                       

Return(Nil)

Static Function Menudef(lLeg)
	Local aRot := {}
	Default lLeg := .F.
	ADD OPTION aRot TITLE "Pesquisar"		ACTION "AxPesqui"        	OPERATION 1 ACCESS 0 
	ADD OPTION aRot TITLE "Visualizar"		ACTION "VIEWDEF.TMSXCPL2"	OPERATION 2 ACCESS 0
	ADD OPTION aRot TITLE "Alterar"			ACTION "VIEWDEF.TMSXCPL2"	OPERATION 4 ACCESS 0
	ADD OPTION aRot TITLE "Gerar Viagem"		ACTION "TMSXCPL2G()"		OPERATION 4 ACCESS 0 DISABLE MENU
	ADD OPTION aRot TITLE "Liberar"			ACTION "TMSXCPLDBL()"		OPERATION 4 ACCESS 0 DISABLE MENU
	ADD OPTION aRot TITLE "Desat. Doctos"	ACTION "TMSXCPLDES()"		OPERATION 4 ACCESS 0 DISABLE MENU
	ADD OPTION aRot TITLE "Cons. Histórico"	ACTION "TMSXCPL2CH()"		OPERATION 2 ACCESS 0 DISABLE MENU
	ADD OPTION aRot TITLE "Cons. Reg. Falha"	ACTION "TMSXCPL2CF()"		OPERATION 2 ACCESS 0 DISABLE MENU
	If lLeg
		ADD OPTION aRot TITLE "Legenda"	ACTION "TMSXCP2Leg()"		OPERATION 2 ACCESS 0 DISABLE MENU
	EndIf
Return aRot


/*/{Protheus.doc} TMSXCPL2CH
	Consulta o histórico da viagem
@author siegklenes.beulke
@since 22/03/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2CH()
	TMSXCPL3(DJZ->DJZ_RGSRID,DJZ->DJZ_VIAGID)
Return

/*/{Protheus.doc} TMSXCPL2CF
	Consulta o registro de falha, se existir
@author siegklenes.beulke
@since 22/03/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2CF()
	Local lFound := .F.
	
	If DJZ->(DJZ_FILIAL+DJZ_RGSRID+DJZ_VIAGID) != Padr(DJW->DJW_CHAVE,Len(DJZ->(DJZ_FILIAL+DJZ_RGSRID+DJZ_VIAGID))) .Or. DJW->(DELETED())
		dbSelectArea('DJW')
		DJW->(dbSetOrder(2))
		lFound := DJW->(dbSeek("DJZ"+DJZ->(DJZ_FILIAL+DJZ_RGSRID+DJZ_VIAGID)))
	Else
		lFound := .T.
	EndIf
	
	If lFound
		FwExecView("Registro de falha","OMSXCPL4")
	Else
		MsgAlert("Registro de falha não encontrado")
	EndIf
	
Return

Static Function ModelDef()
Local aAux
Local oModel
Local oStructDJZ := FWFormStruct(1,"DJZ")
Local oStructDJY := FWFormStruct(1,"DJY")
Local oStructDJX := FWFormStruct(1,"DJX")

// cID     Identificador do modelo 
// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
// bPost   Code-Block de validação do formulário de edição
// bCommit Code-Block de persistência do formulário de edição
// bCancel Code-Block de cancelamento do formulário de edição

oModel := MPFormModel():New("TMSXCPL2", /*bPre*/, /* bPost*/, /*bCommit*/, /*bCancel*/)
// cId          Identificador do modelo
// cOwner       Identificador superior do modelo
// oModelStruct Objeto com  a estrutura de dados
// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
// bPost        Code-Block de validação do formulário de edição
// bLoad        Code-Block de carga dos dados do formulário de edição
oStructDJX:AddField('St. Rota.'    , "St. Rota.", 'STROTA'   , 'BT' , 1 , 0, {|| TMSXCPL2LG('STROTA')  } , NIL , NIL, NIL, NIL, NIL, .F., .T.)
aAux := FwStruTrigger(;
		'DJX_ROTA'    ,; // Campo de Dominio (tem que existir no Model)
		'DJX_INFROT'  ,; // Campo de ContraDominio (tem que existir no Model)
		'"2"' 	,; // Regra de Preenchimento
		,; // Se posicionara ou não antes da execução do gatilhos (Opcional)
		,; // Alias da tabela a ser posicionada (Obrigatorio se lSeek = .T.)
		,; // Ordem da tabela a ser posicionada (Obrigatorio se lSeek = .T.)
		,; // Chave de busca da tabela a ser posicionada (Obrigatorio se lSeek = .T)
		)  // Condição para execução do gatilho (Opcional)
oStructDJX:AddTrigger( aAux[01], aAux[02], aAux[03], aAux[04] )

aAux := FwStruTrigger(;
		'DJX_ROTA'    ,; // Campo de Dominio (tem que existir no Model)
		'DJX_SEQDJU'  ,; // Campo de ContraDominio (tem que existir no Model)
		'If(lRotaDigitada,"",M->DJX_SEQDJU)' 	,; // Regra de Preenchimento
		,; // Se posicionara ou não antes da execução do gatilhos (Opcional)
		,; // Alias da tabela a ser posicionada (Obrigatorio se lSeek = .T.)
		,; // Ordem da tabela a ser posicionada (Obrigatorio se lSeek = .T.)
		,; // Chave de busca da tabela a ser posicionada (Obrigatorio se lSeek = .T)
		)  // Condição para execução do gatilho (Opcional)
oStructDJX:AddTrigger( aAux[01], aAux[02], aAux[03], aAux[04] )      


oStructDJY:AddField('St. Rota.'    , "St. Rota.", 'STDCROTA' , 'BT' , 1 , 0, {|| TMSXCPL2LG('STDCROTA')} , NIL , NIL, NIL, NIL, NIL, .F., .T.)

oModel:AddFields("TMSXCPL2_DJZ", Nil, oStructDJZ,/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:AddGrid( "TMSXCPL2_DJX"	, "TMSXCPL2_DJZ"	, oStructDJX, /*bLinePre*/, /*bLinePos*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:AddGrid( "TMSXCPL2_DJY"	, "TMSXCPL2_DJX"	, oStructDJY, /*bLinePre*/, /*bLinePos*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

oModel:SetRelation( 'TMSXCPL2_DJX', ;
						{{ 'DJX_FILIAL', 'xFilial("DJX")'  },;
						{ 'DJX_RGSRID',  'DJZ_RGSRID'  },;
 						{ 'DJX_VIAGID',  'DJZ_VIAGID'	}},;
 						DJX->(IndexKey(1))  )
 						
oModel:SetRelation( 'TMSXCPL2_DJY', ;
						{{ 'DJY_FILIAL', 'xFilial("DJY")'  },;
						{ 'DJY_RGSRID',  'DJX_RGSRID'  },;
 						{ 'DJY_VIAGID',  'DJX_VIAGID'	},;
 						{ 'DJY_SEQDJX',  'DJX_SEQ'		}},;
 						DJY->(IndexKey(1))  )
 

oModel:GetModel('TMSXCPL2_DJY'):SetNoInsertLine( .T. )
oModel:GetModel('TMSXCPL2_DJY'):SetNoDeleteLine( .T. )
oModel:GetModel('TMSXCPL2_DJY'):SetOnlyQuery(.T.)
oModel:GetModel('TMSXCPL2_DJY'):SetOptional(.T.)

oModel:GetModel('TMSXCPL2_DJZ'):SetOnlyQuery(.T.)
oModel:GetModel('TMSXCPL2_DJZ'):SetOnlyView(.T.)

oModel:GetModel('TMSXCPL2_DJX'):SetOptional( .T. )

oModel:SetDescription( "Viagem CPL" )
oModel:GetModel( "TMSXCPL2_DJZ" ):SetDescription( "Viagem CPL" )
oModel:GetModel( "TMSXCPL2_DJY" ):SetDescription( "Pedido-item CPL" )
oModel:GetModel( "TMSXCPL2_DJX" ):SetDescription( "CPL X TMS" )

oModel:SetPrimaryKey({"DJZ_FILIAL","DJZ_RGSRID", "DJZ_VIAGID"})
oModel:Setvldactivate({|oModel|TMSXCPL2AC(oModel)})
oModel:SetActivate({|oModel|TMSXCPL2AT(oModel)})

Return oModel
/*/{Protheus.doc} TMSXCPL2AT
	Responsável por seta na ativação a legenda da View
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param oModel, object, oModel geral.
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2AT(oModel)
	Local oModelDJY := oModel:GetModel("TMSXCPL2_DJY")
	Local oModelDJX := oModel:GetModel("TMSXCPL2_DJX")
	Local nX
	Local nY
	Local cSt := oModelDJX:GetValue('DJX_STROTA')
	
	//Para não causar erro em modo de visualização
	Public M->STROTA := oModelDJX:GetValue('DJX_STROTA')
	Public M->STDCROTA := oModelDJX:GetValue('DJX_STROTA')
	
	oModelDJY:SetNoInsertLine( .F. )
	oModelDJY:SetNoDeleteLine( .F. )
	
	For nX := 1 To oModelDJX:Length()
		oModelDJX:GoLine(nX)
		oModelDJX:LoadValue('STROTA',TMSXCPL2CR('STROTA',cSt))
		For nY := 1 To oModelDJY:Length()
			oModelDJY:GoLine(nY)
			If cSt == '1'
				oModelDJY:LoadValue('STDCROTA',TMSXCPL2CR('STDCROTA','1'))
			Else
				oModelDJY:LoadValue('STDCROTA',TMSXCPL2CR('STDCROTA','0'))
			EndIf
		Next nY
	Next nX
	
	oModelDJY:SetNoInsertLine( .T. )
	oModelDJY:SetNoDeleteLine( .T. )
	oModel:LMODIFY := .F.
Return .T.
/*/{Protheus.doc} TMSXCPL2CR
	Retorna a cor do referido campo de legenda
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param cCampo, characters, Campo da legenda
@param xValor1, , valor de comparação
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2CR(cCampo,xValor1)
	Local cCor := ''
	If cCampo == 'STDCROTA'
		
		If xValor1 == '0'
			cCor := "BR_CINZA"
		ElseIf xValor1 == '1'
			cCor := "BR_VERDE"
		ElseIf xValor1 == '2'
			cCor := "BR_VERMELHO"
		Else
			cCor := "BR_AMARELO"
		EndIf
		
	ElseIf cCampo == 'STROTA'

		If xValor1 == '0'
			cCor := "BR_VERMELHO"
		ElseIf xValor1 == '1'
			cCor := "BR_VERDE"
		EndIf
			
	EndIf
	
Return cCor
/*/{Protheus.doc} TMSXCPL2LG
	Exibe a legenda do campo. Executada no valid ou via ação relacionada.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param cCampo, characters, Campo que o usuário clicou
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2LG(cCampo)
	Local aLegenda := {}		
	Local cTitulo  := ""
	
	If cCampo == 'STDCROTA'
		cTitulo  := "Situação Rota x Docto"
		Aadd(aLegenda,{"BR_CINZA"	, "Não avaliado"})
		Aadd(aLegenda,{"BR_VERDE"	, "Rota válida"})
		Aadd(aLegenda,{"BR_VERMELHO", "Rota inválida"})
		Aadd(aLegenda,{"BR_AMARELO" , "Documento pertence a outra rota"})
	ElseIf cCampo == 'STROTA'
		cTitulo  := "Situação Rota"
		Aadd(aLegenda,{"BR_VERMELHO", "Rota inválida"})
		Aadd(aLegenda,{"BR_VERDE"	, "Rota válida"})
	EndIf
	BrwLegenda(cTitulo, "Legenda", aLegenda)
Return .T.
/*/{Protheus.doc} TMSXCPL2VR
	Valida a rota informada em relação aos documentos da pré-viagem TMS.
	Atualiza a situação de validação da rota.
@author siegklenes.beulke
@since 30/08/2016
@version undefined
@param cRota, characters, Rota Informada
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2VR(cRota)
	Local oModel := FwModelActive()
	Local lRet := .T.
	Local aDoc := {}
	Local aLinhaDoc := {}
	Local nX
	Local nY
	Local cStat
	Local oView := FwViewActive()
	Local nLine
	Local cTmsSer
	Local oModelDJX
	Local oModelDJY
	
	If oModel != Nil
		oModelDJX := oModel:GetModel("TMSXCPL2_DJX")
		oModelDJY := oModel:GetModel("TMSXCPL2_DJY")
		nLine := oModelDJY:GetLine()
		cTmsSer := oModelDJX:GetValue("DJX_SERTMS")
		Default cRota := oModelDJX:GetValue("DJX_ROTA")
	Else
		lRet := .F.
	EndIf
	
	If lRet .And. !ExistCpo('DA8',cRota)
		lRet := .F.
	EndIf
	
	If lRet .And. !OMSXCPL1VR(cTmsSer,cRota)
		lRet := .F.
	EndIf
	
	If lRet
		For nX := 1 To oModelDJY:Length()
			If aScan(aDoc,{|x| x[1] == oModelDJY:GetValue("DJY_FILDOC",nX) .And.  x[2] == oModelDJY:GetValue("DJY_DOC",nX) .And.  x[3] == oModelDJY:GetValue("DJY_SERIE",nX)}) == 0
				aAdd(aDoc,{oModelDJY:GetValue("DJY_FILDOC",nX), oModelDJY:GetValue("DJY_DOC",nX), oModelDJY:GetValue("DJY_SERIE",nX)})
			EndIf
			aAdd(aLinhaDoc,{oModelDJY:GetValue("DJY_FILDOC",nX), oModelDJY:GetValue("DJY_DOC",nX), oModelDJY:GetValue("DJY_SERIE",nX),nX})
		Next nX
		
		For nX := 1 To Len(aDoc)
			
			cStat := TMSXCPL2VD(cRota,cTmsSer,aDoc[nX][1],aDoc[nX][2],aDoc[nX][3])
			If cStat == '2' // Não atende
				oModelDJX:LoadValue('DJX_STROTA','0')
				oModelDJX:LoadValue('STROTA',TMSXCPL2CR('STROTA','0'))
			Else
				oModelDJX:LoadValue('DJX_STROTA','1')
				oModelDJX:LoadValue('STROTA',TMSXCPL2CR('STROTA','1'))
			EndIf
			
			For nY := 1 To Len(aLinhaDoc)
				If aDoc[nX][1] == aLinhaDoc[nY][1] .And. aDoc[nX][2] == aLinhaDoc[nY][2] .And. aDoc[nX][3] == aLinhaDoc[nY][3]
					oModelDJY:GoLine(aLinhaDoc[nY][4])
					oModelDJY:LoadValue('STDCROTA',TMSXCPL2CR('STDCROTA',cStat))
				EndIf	
			Next nX
			
		Next nX
		oModelDJY:GoLine(nLine)
		oView:Refresh("TMSXCPL2_DJY")
		oView:Refresh("TMSXCPL2_DJX")
	EndIf
	
Return lRet

/*{Protheus.doc} TMSXCPL2VD
	Valida a roda contra um documento na DT6
@author siegklenes.beulke
@since 10/03/2016
@version 1.0
@param cRota
@param cSerTms
@param cFilDoc
@param cDoc   
@param cSerie
@example
(examples)
@see (links_or_references)
*/
Function TMSXCPL2VD(cRota,cSerTms,cFilDoc,cDoc,cSerie)
	Local cStatus := '2' //Não atende
	Local aRegiao
	Local aRegRot
	Local nElem
	Local lAchou
	Private lColeta := cSerTms == "1"
	
	dbSelectArea("DT6")
	DT6->(DbSetOrder(1))
	If cSerTms == '2'
		DT6->(MsSeek(xFilial("DT6")+cFilDoc+cDoc+cSerie))
		aRegiao := TMSNivSup(DT6->DT6_CDRCAL) // Obtem os niveis superiores da regiao de calculo (GILSON)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retorna as Regioes / Filiais de Destino da Rota                       ³
		//³ Elementos contidos por dimensao:                                      ³
		//³ 1. Regiao Origem da Rota                                              ³
		//³ 2. Regioes de Destino da Rota                                         ³
		//³ 3. Filiais de Destino da Rota                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRegRot := TMSRegDes(cRota)   // Obtem as regioes da rota.
		
		For nElem := 1 To Len(aRegiao)
			lAchou := Ascan(aRegRot, {|x| x[2] == aRegiao[nElem]}) > 0
			If lAchou
				Exit
			EndIf
		Next nElem
		
		If lAchou
			cStatus := '1'
		Else
			cStatus := '3'
		EndIf
	ElseIf !TmsA144DPC(cFilDoc,cDoc,cSerie,,,,.F.) .And. TmsA144DA7(cFilDoc,cDoc,cSerie,cRota,,,.F.,.F.,,cSerTms)
		cStatus := '1'
	EndIf
	
Return cStatus
/*/{Protheus.doc} TMSXCPL2AC
	Conjunto de validações da ativação do model
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param oModel, object, oModel geral.
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2AC(oModel)
	Local lRet := .T.
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		If DJZ->DJZ_CPLSIT != "0"
			Help(,,'HELP',,'Só é possível alterar quando a Situação Cockpit for "Recebida"',1,0)
			lRet := .F.
		EndIf
	EndIf
	
Return lRet

Static Function ViewDef()
Local oModel := FWLoadModel("TMSXCPL2")
Local oStructDJZ := FWFormStruct(2,"DJZ")
Local oStructDJY := FWFormStruct(2,"DJY")
Local oStructDJX := FWFormStruct(2,"DJX")
Local oView := FWFormView():New()
oStructDJZ:RemoveField("DJZ_FILIAL")

oStructDJY:RemoveField("DJY_FILIAL")
oStructDJY:RemoveField("DJY_VIAGID")
oStructDJY:RemoveField("DJY_RGSRID")
oStructDJY:RemoveField("DJY_SEQDJX")

oStructDJY:SetProperty("*",MVC_VIEW_CANCHANGE,.F.)

oStructDJY:AddField( "STDCROTA"  ,'01' , 'St. Rota.'          , "St. Rota."      , {} , 'BT' ,'@BMP', NIL, NIL, .T., NIL, NIL, NIL,	NIL, NIL, .T. )
oStructDJX:AddField( "STROTA"    ,Soma1(oStructDJX:GetProperty('DJX_ROTA',MVC_VIEW_ORDEM)) , 'St. Rota.'          , "St. Rota."      , {} , 'BT' ,'@BMP', NIL, NIL, .T., NIL, NIL, NIL,	NIL, NIL, .T. )

oStructDJX:RemoveField("DJX_FILIAL")
oStructDJX:RemoveField("DJX_RGSRID")
oStructDJX:RemoveField("DJX_VIAGID")
oStructDJX:RemoveField("DJX_STROTA")

oView:SetModel(oModel)

oView:AddField("TMSXCPL2_DJZ", oStructDJZ)
oView:AddGrid("TMSXCPL2_DJY", oStructDJY)
oView:AddGrid("TMSXCPL2_DJX", oStructDJX)

oView:CreateFolder("IDFOLDER")
oView:AddSheet("IDFOLDER","IDSHEET01","Viagem")
oView:AddSheet("IDFOLDER","IDSHEET02","Rotas x Documentos")

oView:CreateHorizontalBox( "MASTER", 100, /*cIDOwner*/, /*lFixPixel*/, "IDFOLDER", "IDSHEET01" )
oView:SetOwnerView("TMSXCPL2_DJZ", "MASTER")

oView:CreateHorizontalBox( "DETAIL_DJX", 40,/*cIDOwner*/,/*lFixPixel*/,"IDFOLDER","IDSHEET02" )
oView:CreateHorizontalBox( "DETAIL_DJY", 60,/*cIDOwner*/,/*lFixPixel*/,"IDFOLDER","IDSHEET02" )

oView:SetOwnerView("TMSXCPL2_DJX"   , "DETAIL_DJX" )
oView:SetOwnerView("TMSXCPL2_DJY"   , "DETAIL_DJY" )

If __FWLibVersion() >= "20151216.1"//Permite a grid com busca se a lib está correta
	
	oView:SetViewProperty("TMSXCPL2_DJX", "ENABLENEWGRID")
	oView:SetViewProperty("TMSXCPL2_DJX", "GRIDFILTER", {.T.}) 
	oView:SetViewProperty("TMSXCPL2_DJX", "GRIDSEEK", {.T.})
	oView:SetViewProperty("TMSXCPL2_DJY", "ENABLENEWGRID")
	oView:SetViewProperty("TMSXCPL2_DJY", "GRIDFILTER", {.T.}) 
	oView:SetViewProperty("TMSXCPL2_DJY", "GRIDSEEK", {.T.})

EndIf
oView:AddUserButton('Legenda Rotas','',     {||TMSXCPL2LG('STROTA')  })
oView:AddUserButton('Legenda Documentos','',{||TMSXCPL2LG('STDCROTA')})
oView:AddUserButton('Encontrar Rota','',{||TMSXCPL2RT('STDCROTA')})
Return oView 
/*/{Protheus.doc} TMSXCPLDBL
	Executa o desbloqueio da viagem posicionada no cockpit logístico.
@author siegklenes.beulke
@since 30/08/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPLDBL()
	If IsBlind()
		DesbloqViag()
	Else
		MsgRun("Desbloqueando viagem no Cockpit Logístico","Aguarde",{||DesbloqViag()})
	EndIf

Return
/*/{Protheus.doc} TMSXCPL2G
	Gera a viagem TMS do registro posicionado
@author siegklenes.beulke
@since 30/08/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2G()
	If IsBlind()
		TMSXCPL2GR()
	Else
		MsgRun("Gerando viagem TMS","Aguarde",{||TMSXCPL2GR()})
	EndIf
Return

Function TMSXCPL2GR()
	Local nOpcViag
	Local cAlItems
	Local cQuery
	Local lEntTr := SuperGetMv("MV_CPLENT",.F.,"2") == "1"
	Local cUltSeq := ""
	Local aDjxDjy := {}
	Local nPos := 0
	Local lCancela := .F.
	Local cViagPrim := Space(Len(DTQ->DTQ_VIAGEM))
	Local cFilPrim  := Space(Len(DTQ->DTQ_FILORI))
	Local cRota
	Local cSeek
	Local nX
	Local aDudId
	Local cMV_CPLVRT := SuperGetMv("MV_CPLVRT",.F.,"1")
	Local lPerguntou := .F.
	Local oAcao
	Local cMotivo := ""
	Local cFilBkp := cFilAnt
	Private aCompViag
	
	If DJZ->DJZ_CPLSIT != "0"
		If DJZ->DJZ_CPLSIT $ '1,3'
			If IsBlind() .Or. MsgYesNo("Viagem já gerada. Deseja liberar?")
				TMSXCPLDBL()// libera viagem
			EndIf
		ElseIf !IsBlind()
			MsgAlert("Somente viagens recebidas podem ser geradas.")
		EndIf
		Return
	EndIf
	
	oAcao := TMSXCPL2_EV():New()
	oAcao:Ini('2')
	
	dbSelectArea('DF8')
	SaveInter()

	cAlItems := GetNextAlias()
	
	cQuery := " SELECT DISTINCT DJX.DJX_SEQ, DJX.DJX_FILTMS , DJX.DJX_SERTMS, DJX.DJX_ROTA, DJX.DJX_STROTA, DJY.DJY_ORSRID, DJY.DJY_FILDOC, DJY.DJY_DOC, DJY.DJY_SERIE, DJX.R_E_C_N_O_ DJXRECNO FROM " + RetSqlName("DJX") + " DJX INNER JOIN " + RetSqlName("DJY") + " DJY "
	cQuery += " ON DJY.DJY_FILIAL = '" + xFilial("DJY") + "'"
	cQuery += " AND DJY.DJY_RGSRID = '" + DJZ->DJZ_RGSRID + "'"
	cQuery += " AND DJY.DJY_VIAGID = '" + DJZ->DJZ_VIAGID + "'"
	cQuery += " AND DJX.DJX_FILIAL = '" + xFilial("DJX") + "'"
	cQuery += " AND DJX.DJX_RGSRID = DJY.DJY_RGSRID "
	cQuery += " AND DJX.DJX_VIAGID = DJY.DJY_VIAGID "
	cQuery += " AND DJX.DJX_SEQ    = DJY.DJY_SEQDJX "
	cQuery += " AND DJX.D_E_L_E_T_ = '' AND DJY.D_E_L_E_T_ = '' "
	cQuery += " ORDER BY DJX.DJX_SEQ "
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAlItems, .F., .T.)
	
	dbselectarea("DUD")
	(cAlItems)->(dbGoTop())
	
	BeginTran()
	
	While !(cAlItems)->(Eof()) .And. !lCancela
		If (cAlItems)->DJX_STROTA != "1" .And. !lPerguntou
			If !IsBlind()
				If (cMV_CPLVRT == "1" .Or. cMV_CPLVRT == "3") 
					If !MsgYesNo("Algumas rotas são incompatíveis com os documentos.Deseja continuar?")
						cMotivo := "Geração cancelada pelo usuário"
						lCancela := .T.
						Exit
					Else
						lPerguntou := .T.
					EndIf
				Else
					MsgAlert("Não é permitida a geração de viagens com rotas inválidas")
					cMotivo := "A sequência " + (cAlItems)->DJX_SEQ + " possui rota inválida"
					lCancela := .T.
					Exit
				EndIf
			ElseIf cMV_CPLVRT != "1" // Se a geração for automática, não permite gerar a viagem se a rota estiver inválida, exceto '1'
				cMotivo := "A sequência " + (cAlItems)->DJX_SEQ + " possui rota inválida"
				lCancela := .T.
				Exit
			EndIf
		EndIf
		aDudId := StrToKarr((cAlItems)->DJY_ORSRID,'-')
		DUD->(dbGoTo(Val(aDudId[1])))
		RecLock("DUD",.F.)
		DUD->DUD_SITCPL := '5'
		DUD->DUD_DATCPL := DATE()
		DUD->DUD_HORCPL := StrTran(Substr(TIME(),1,5),':','')
		DUD->DUD_MSGCPL := ''
		If lEntTr == .T. .And. DUD->DUD_SERTMS != (cAlItems)->DJX_SERTMS
			DUD->DUD_SERTMS := (cAlItems)->DJX_SERTMS
		EndIf
		MsUnlock()
		If cUltSeq != (cAlItems)->DJX_SEQ
			aAdd(aDjxDjy,{(cAlItems)->DJX_SEQ,(cAlItems)->DJX_FILTMS,(cAlItems)->DJX_SERTMS,(cAlItems)->DJXRECNO,{},(cAlItems)->DJX_ROTA})
			nPos++
			cUltSeq := (cAlItems)->DJX_SEQ
		EndIf
		aAdd(aDjxDjy[nPos][5], {(cAlItems)->DJY_FILDOC, (cAlItems)->DJY_DOC, (cAlItems)->DJY_SERIE})
		MsUnlock("DUD")
		(cAlItems)->(dbSkip())
	EndDo
	(cAlItems)->(dbCloseArea())
	
	If lCancela
		DisarmTransaction()
		oAcao:Fim('2','Não foi possível gerar a viagem TMS: ' + cMotivo)
		Return
	EndIf
	
	M->DTQ_VIAGEM := Space(Len(DTQ->DTQ_VIAGEM))
	For nX := 1 To Len(aDjxDjy)
		cFilAnt := aDjxDjy[nX][2]
		RegToMemory("DTQ",.T.)
		nOpcViag := 3   //Inclusao
		aCompViag:= {}
		
		dbSelectArea('DA9')
		DA9->(dbSetOrder(1))
		DA9->(dbSeek(xFilial('DA9') + aDjxDjy[nX][6]))
		If aDjxDjy[nX][3] == "1" .Or. aDjxDjy[nX][3] == "3"
			cRota := DA9->DA9_ROTEIR + DA9->DA9_PERCUR + DA9->DA9_ROTA
		Else
			cRota :=  aDjxDjy[nX][6]
		EndIf
		
		dbSelectArea('DA8')
		DA8->(dbSetOrder(1))
		DA8->(dbSeek(xFilial('DA8') + aDjxDjy[nX][6]))
		
		If !GeraVigTms(aDjxDjy[nX][5],nOpcViag,cRota, aDjxDjy[nX][2],aDjxDjy[nX][3],@cMotivo)
			lCancela := .T.
		EndIf
		
		If lCancela
			Exit
		EndIf
		
		If Empty(cViagPrim)
			cViagPrim := DTQ->DTQ_VIAGEM
			cFilPrim  := DTQ->DTQ_FILORI
		EndIf
		
		DJX->(dbGoTo(aDjxDjy[nX][4]))
		Reclock("DJX",.F.)
		DJX->DJX_VIAGEM := DTQ->DTQ_VIAGEM
		MsUnLock()
		
		If nX > 1
			
			DTR->(dbSetOrder(1))
			If	DTR->(DbSeek( cSeek := xFilial('DTR')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
				While DTR->( ! Eof() .And. DTR->DTR_FILIAL + DTR->DTR_FILORI + DTR->DTR_VIAGEM == cSeek )
					RecLock('DTR',.F.)
					DTR->DTR_FILVGE := cFilPrim
					DTR->DTR_NUMVGE := cViagPrim
					MsUnlock()		
					DTR->(DbSkip())
				EndDo
			EndIf	
			
		EndIf
	Next nX
	cFilAnt := cFilBkp
			
	If lCancela
		DisarmTransaction()
		oAcao:Fim('2','Não foi possível gerar a viagem TMS: ' + cMotivo)
	Else
		RecLock("DJZ", .F.)
		DJZ->DJZ_CPLSIT := "1"
		Msunlock()
		
		EndTran()
		oAcao:Fim('1')
		TMSXCPLDBL()// libera viagem 
	EndIf
	MsUnlockAll()
	
	If ExistBlock("TMSXCPL201")
		ExecBlock("TMSXCPL201",.F.,.F.,{cFilGr13,cViagGr13,cFilGr2,cViagGr2})
	EndIf
	RestInter()
Return

Static Function GeraVigTms(aDocs, nOpcViag, cRota, cFilOri,cSerT,cMotivo)
	Local cSeqEnt := Space(Len(DUD->DUD_SEQENT))
	Local nX
	Local lRet := .T.
	Local cViagGer := Space(Len(DF8->DF8_VIAGEM))
	Local aVeiculos := {}
	Local cHora := DJZ->DJZ_CPLHR
		
	//-- Variaveis utilizadas na viagem de transporte
	Private aHeader   := {}
	Private aCols     := {}
	Private cStRota   := ""
	
	Private aDocto    := {}
	Private lColeta   := .F.
	
	Private aCompViag := {}
	Private aBkpDocto := {}
	Private lLocaliz  := .F.
	Private nCarreg   := 1 //-- Carregamento Manual
	Private lTmsCFec  := TmsCFec()
	
	//-- Variaveis dos itens do planejamento
	Private aItensPC   := {}
	Private aQtdVei    := {}
	Private aQtdDoc    := {}
	Private aValInf    := {}
	Private aHeaderDVU := {}  // aHeader de Tipos de Veiculo da Nota Fiscal
	Private aColsDVU   := {}  // aCols de Tipos de Veiculo da Nota Fiscal
	Private lListVei   := .t.
	Private cSerTms    := cSerT
	Private cTipTra    := DA8->DA8_TIPTRA
	
	Private aRotina   :=	{{ 'Pesquisar', "AxPesqui", 0, 1 },; //-- "Pesquisar"
							{ 'Visualizar', "AxVisual" , 0, 2 },; //-- "Visualizar"
					    	{ 'Incluir'   , "AxInclui" , 0, 3 },; //-- "Incluir"
					    	{ 'Alterar'   , "AxAltera" , 0, 4 },; //-- "Alterar"
							{ 'Excluir'   , "AxExclui" , 0, 5 } } //-- "Excluir"
	
	cSeqEnt := Soma1(cSeqEnt)
	For nX := 1 To Len(aDocs)
		lRet := TMSA146Com(@aCompViag,.F.,,nOpcViag,,cFilOri,DJZ->DJZ_CPLDT,cHora,;
							SubStr(cRota,1,LEN(DA9->DA9_ROTEIR)),cSerTms,cViagGer,aVeiculos)
		cMotivo := "Complemento de viagem não gerado"
		If !lRet
			Return lRet
		EndIf
		
		lRet := TM146DocDUD(PadR(aDocs[nX][1],Len(DUD->DUD_FILDOC)), PadR(aDocs[nX][2],Len(DUD->DUD_DOC)), PadR(aDocs[nX][3],Len(DUD->DUD_SERIE)), cSerTms, SubStr(cRota,1,LEN(DA9->DA9_ROTEIR)), nOpcViag,.F.,cSeqEnt)
		cMotivo := "Movimento de viagem não localizado"
		If !lRet
			Return lRet
		EndIf
		If cSerTms $ '13' .And. Len(aDocto) > 0 
			aDocto[Len(aDocto),30] := cRota
		EndIf
		cSeqEnt := Soma1(cSeqEnt)
	Next nX
	
	lRet := T146GrvVge(nOpcViag,SubStr(cRota,1,LEN(DA9->DA9_ROTEIR)),cFilOri,cViagGer,Space(TamSx3("DA3_COD")[1]),cSerTms,;
						DJZ->DJZ_CPLDT,cHora,,aVeiculos,"1"/*cSerAdi*/)
	cMotivo := "Viagem não gerada"					
	If !lRet
		Return lRet
	EndIf
	
	dbSelectarea("DTQ")
	DTQ->(dbSetOrder(1))
	DTQ->(dbSeek(xFilial("DTQ") + M->DTQ_VIAGEM))
	 
	RecLock("DTQ",.F.)
	DTQ->DTQ_SERTMS := cSerTms
	DTQ->DTQ_TIPTRA := cTipTra
	MsUnlock()
Return lRet

Static Function DesbloqViag()
	Local oAcao := TMSXCPL2_EV():New()
	oAcao:Ini('3')
	If !(DJZ->DJZ_CPLSIT $ '13')
		If !IsBlind()
			MsgAlert('Não é possível liberar viagens sem solicitação de liberação')
		EndIf
		oAcao:Fim('2','Não foi possível liberar a viagem: Não há pendências de liberação de viagem no CPL')
		Return
	EndIf
	If OMSXCPLENVIA('DJZ',MODEL_OPERATION_UPDATE)
		RecLock('DJZ',.F.)
		DJZ->DJZ_CPLSIT := "2"
		msUnlock()
		oAcao:Fim('1')
	Else
		If DJZ->(DJZ_FILIAL+DJZ_RGSRID+DJZ_VIAGID) != Padr(DJW->DJW_CHAVE,Len(DJZ->(DJZ_FILIAL+DJZ_RGSRID+DJZ_VIAGID)))
			dbSelectArea('DJW')
			DJW->(dbSetOrder(2))
			DJW->(dbSeek("DJZ"+DJZ->(DJZ_FILIAL+DJZ_RGSRID+DJZ_VIAGID)))
		EndIf
		
		If DJZ->(DJZ_FILIAL+DJZ_RGSRID+DJZ_VIAGID) == Padr(DJW->DJW_CHAVE,Len(DJZ->(DJZ_FILIAL+DJZ_RGSRID+DJZ_VIAGID)));
			.And. At("MessageIsDone",DJW->DJW_MSGREG) > 0 // A mensagem já foi processada, portanto ocorreu erro no retorno do webservice
			RecLock('DJZ',.F.)
			DJZ->DJZ_CPLSIT := "2"
			msUnlock()
			RecLock('DJW',.F.)
			dbDelete()
			msUnlock()
			oAcao:Fim('1')
		Else
			RecLock('DJZ',.F.)
			DJZ->DJZ_CPLSIT := "3"
			msUnlock()
			oAcao:Fim('2','Não foi possível liberar a viagem: A liberação foi recusada. Consulte o registro de falhas para mais detalhes.')
		EndIf
		dbSelectArea('DJZ')
	EndIf
Return
/*/{Protheus.doc} TMSXCPLDES
	Facilitador que desatualiza todos os movimentos de documentos relacionados á viagem intermediaria posicionada no Cockpit Logístico
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPLDES()
	Local cQry
	Local cAls
	Local cAlItems
	Local aDocs := {{"DJY_FILDOC",{}},{"DJY_DOC",{}},{"DJY_SERIE",{}}}
	Local aDocsDes := {}
	Local cDocsNOK := ""
	Local nX
	Local aOrdId
	
	If DJZ->DJZ_CPLSIT != "5"
		MsgAlert("Só é possível desatualizar os documentos de viagens canceladas.")
		Return
	EndIf
	
	cAlItems := StaticCall(OMSXCPL,GetDJY,{xFilial("DJY"),DJZ->DJZ_RGSRID,DJZ->DJZ_VIAGID})
								
	While !(cAlItems)->(Eof())
		
		If aScan(aDocs[1][2],{|x| x == (cAlItems)->DJY_FILDOC}) == 0
			aAdd(aDocs[1][2],(cAlItems)->DJY_FILDOC)
		EndIf
		
		If aScan(aDocs[2][2],{|x| x == (cAlItems)->DJY_DOC}) == 0
			aAdd(aDocs[2][2],(cAlItems)->DJY_DOC)
		EndIf
		
		If aScan(aDocs[3][2],{|x| x == (cAlItems)->DJY_SERIE}) == 0
			aAdd(aDocs[3][2],(cAlItems)->DJY_SERIE)
		EndIf
		
		(cAlItems)->(dbSkip())
	EndDo
	
	(cAlItems)->(dbCloseArea())
	
	cQry := " SELECT DISTINCT DJZ.DJZ_CPLSIT, DJY.DJY_ORITID, DJY.DJY_RGSRID, DJY.DJY_VIAGID, DT6.R_E_C_N_O_ DT6RECNO, DJY.DJY_FILDOC, DJY.DJY_DOC, DJY.DJY_SERIE, DJZ.DJZ_RGSRID, DJZ.DJZ_VIAGID"
	cQry += " FROM " + RetSqlName("DJY") + " DJY "
	cQry += " INNER JOIN " + RetSqlName("DT6") + " DT6 ON"
	cQry += " DJY.DJY_FILIAL = '" + xFilial("DJY") + "'"
	cQry += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
	cQry += " AND DJY.DJY_FILDOC = DT6.DT6_FILDOC"
	cQry += " AND DJY.DJY_DOC    = DT6.DT6_DOC"
	cQry += " AND DJY.DJY_SERIE  = DT6.DT6_SERIE"
	cQry += " AND DJY.DJY_FILDOC IN (" + MDArrSqlIn(aDocs,"DJY_FILDOC") + ")"
	cQry += " AND DJY.DJY_DOC IN (" + MDArrSqlIn(aDocs,"DJY_DOC") + ")"
	cQry += " AND DJY.DJY_SERIE IN (" + MDArrSqlIn(aDocs,"DJY_SERIE") + ")"
	cQry += " AND DT6.D_E_L_E_T_ = ''"
	cQry += " AND DJY.D_E_L_E_T_ = ''"
	
	cQry += " LEFT JOIN " + RetSqlName("DJZ") + " DJZ ON"
	cQry += " DJZ.DJZ_FILIAL = '" + xFilial("DJZ") + "'"
	cQry += " AND DJY.DJY_FILIAL = '" + xFilial("DJY") + "'"
	cQry += " AND DJZ.DJZ_RGSRID = DJY.DJY_RGSRID"
	cQry += " AND DJZ.DJZ_VIAGID = DJY.DJY_VIAGID"
	cQry += " AND (DJY.DJY_RGSRID <> '" + DJZ->DJZ_RGSRID + "'"
	cQry += " OR DJY.DJY_VIAGID <> '" + DJZ->DJZ_VIAGID + "')"
	cQry += " AND DJZ.D_E_L_E_T_ = ''"
	cQry += " AND DJY.D_E_L_E_T_ = ''"
	
	cAls := GetNextAlias()
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQry)), cAls, .F., .T.)
	
	(cAls)->(dbGoTop())
	While !(cAls)->(Eof())
		If !Empty((cAls)->DJZ_CPLSIT) .And. (cAls)->DJZ_CPLSIT != "5"
			MsgAlert("Documento " + AllTrim((cAls)->DJY_FILDOC) + '-' + AllTrim((cAls)->DJY_DOC) + '-' + AllTrim((cAls)->DJY_SERIE) + " está na viagem " + AllTrim((cAls)->DJZ_RGSRID) + '-' + AllTrim((cAls)->DJZ_VIAGID) + " que não está cancelada.")
			Return
		EndIf
		aOrdId := StrToKarr((cAls)->DJY_ORITID,"-")
		DUD->(dbGoTo(Val(aOrdId[1])))
		If DUD->DUD_SITCPL != '4' .And. aScan(aDocsDes,{|x| x[1] == (cAls)->DT6RECNO}) == 0
			aAdd(aDocsDes,{(cAls)->DT6RECNO, ,Val(aOrdId[1]),""})
		EndIf
		(cAls)->(dbSkip())
	EndDo
	
	If Empty(aDocsDes)
		MsgAlert("Não há documentos aguardando desatualização.")
		Return
	EndIf
	
	StaticCall(TMSXCPL1,EnviaDoc,5,aDocsDes)
	
	For nX := 1 To Len(aDocsDes)
		If aDocsDes[nX][4] != "4"
			DT6->(dbGoTo(aDocsDes[nX][1]))
			If !Empty(cDocsNOK)
				cDocsNOK += CRLF
			EndIf
			cDocsNOK += AllTrim(DT6->DT6_FILDOC) + '-' + AllTrim(DT6->DT6_DOC) + '-' + AllTrim(DT6->DT6_SERIE)
		EndIf
	Next nX
	
	If !Empty(cDocsNOK)
		MsgAlert("Os seguintes documentos não foram desatualizados. Verifique: " + CRLF + cDocsNOK)
		Return
	EndIf
	
Return
/*/{Protheus.doc} TMSXCPL2_EV
	Classe responsável por registrar os eventos ocorridos na viagem intermediárias
	 
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Class TMSXCPL2_EV
	Data FILIAL
	Data RGSRID
	Data VIAGID
	Data SEQ
	Data DTINI
	Data HRINI
	Data DTFIM
	Data HRFIM
	Data ACAO
	Data RESULT
	Data USUAR
	Data MSG
	Data nRecno
	Data nLimite
	Method New() CONSTRUCTOR
	Method Ini(cAcao) // Inicia o evento
	Method Fim(cResultado,cMsg,cAcao) // Finaliza o evento
	Method Load(nRecNo)// Carrega o evento já gravado na base para as variaveis
	Method GetSeq()// Procura a próxima sequencia do evento.
EndClass

//Se a DJZ estiver posicionada, não é necessário setar os atributos
METHOD New() Class TMSXCPL2_EV
	::FILIAL := xFilial("DJV")
	::RGSRID := DJZ->DJZ_RGSRID
	::VIAGID := DJZ->DJZ_VIAGID
	SX3->(DbSetOrder(2))
	SX3->(MsSeek("DJV_MSG"))
	If SX3->X3_TIPO == "C"
		::nLimite := SX3->X3_TAMANHO
	Else
		::nLimite := 1048576
	EndIf
Return Self

METHOD GetSeq() Class TMSXCPL2_EV
	Local cSeq := StrZero(1,Len(DJV->DJV_SEQ))
	Local cQuery
	Local cAl := GetNextAlias()
	
	cQuery := "SELECT MAX(DJV_SEQ) DJV_SEQ FROM " + RetSqlName("DJV") + " WHERE D_E_L_E_T_ = ''"
	cQuery += " AND DJV_FILIAL = '" + xFilial("DJV") + "'"
	cQuery += " AND DJV_RGSRID = '" + ::RGSRID + "'"
	cQuery += " AND DJV_VIAGID = '" + ::VIAGID + "'"
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAl, .F., .T.)
	
	If !(cAl)->(Eof()) .And. !Empty((cAl)->DJV_SEQ)
		cSeq := Soma1((cAl)->DJV_SEQ)
	EndIf
	
Return cSeq
//Inicializa um evento. já grava na base
METHOD Ini(cAcao) Class TMSXCPL2_EV
	Local cSavAlias := Alias()
	::DTINI  := Date()
	::HRINI  := StrTran(SubStr(Time(),1,5),':','')
	::ACAO   := cAcao
	::RESULT := '0'
	If Empty(::nRecno)
		::SEQ := ::GetSeq()
		RecLock("DJV",.T.)
		DJV->DJV_FILIAL :=  ::FILIAL
		DJV->DJV_RGSRID :=  ::RGSRID
		DJV->DJV_VIAGID :=  ::VIAGID
		DJV->DJV_SEQ    :=  ::SEQ
		DJV->DJV_DTINI  :=  ::DTINI
		DJV->DJV_HRINI  :=  ::HRINI
		DJV->DJV_ACAO   :=  ::ACAO
		DJV->DJV_RESULT :=  ::RESULT
		MsUnLock()
		::nRecno := DJV->(RecNo())
		ConfirmSx8()
	Else
		If DJV->(RecNo()) != ::nRecno
			DJV->(dbGoTo(::nRecno))
		EndIf
		RecLock("DJV",.F.)
		DJV->DJV_DTINI  :=  ::DTINI
		DJV->DJV_HRINI  :=  ::HRINI
		DJV->DJV_ACAO   :=  ::ACAO
		DJV->DJV_RESULT :=  ::RESULT
		MsUnLock()
	EndIf
	If !Empty(cSavAlias)
	    DbSelectArea(cSavAlias)
	EndIf
Return

METHOD Fim(cResultado, cMsg, cAcao) Class TMSXCPL2_EV
	Local cSavAlias := Alias()
	
	If Empty(::DTINI) 
		::DTINI := Date()
	EndIf
	
	If Empty(::HRINI) 
		::HRINI := StrTran(SubStr(Time(),1,5),':','')
	EndIf
	
	Default cAcao := ::ACAO
	
	::RESULT := cResultado
	::MSG    := cMsg
	::ACAO   := cAcao
	::DTFIM  := Date()
	::HRFIM  := StrTran(SubStr(Time(),1,5),':','')
	::USUAR  := If (IsBlind(),"SISTEMA",cUserName)
	
	If Empty(::nRecno)
		::SEQ := ::GetSeq()
		RecLock("DJV",.T.)
		DJV->DJV_FILIAL := ::FILIAL
		DJV->DJV_RGSRID := ::RGSRID
		DJV->DJV_VIAGID := ::VIAGID
		DJV->DJV_SEQ    := ::SEQ
		DJV->DJV_DTINI  := ::DTINI
		DJV->DJV_HRINI  := ::HRINI
		DJV->DJV_DTFIM  := ::DTFIM
		DJV->DJV_HRFIM  := ::HRFIM
		DJV->DJV_ACAO   := ::ACAO
		DJV->DJV_RESULT := ::RESULT
		DJV->DJV_MSG    := StrTrim(::MSG,::nLimite)
		DJV->DJV_USUAR  := StrTrim(::USUAR,Len(DJV->DJV_USUAR))
		MsUnLock()
		::nRecno := DJV->(RecNo())
		ConfirmSx8()
	Else
		If DJV->(RecNo()) != ::nRecno
			DJV->(dbGoTo(::nRecno))
		EndIf
		RecLock("DJV",.F.)
		DJV->DJV_DTFIM  := ::DTFIM
		DJV->DJV_HRFIM  := ::HRFIM
		DJV->DJV_ACAO   := ::ACAO
		DJV->DJV_RESULT := ::RESULT
		DJV->DJV_MSG    := StrTrim(::MSG,::nLimite)
		DJV->DJV_USUAR  := StrTrim(::USUAR,Len(DJV->DJV_USUAR))
		MsUnLock()
		::nRecno := 0
	EndIf
	If !Empty(cSavAlias)
	    DbSelectArea(cSavAlias)
	EndIf
Return

METHOD Load(nRecno) Class TMSXCPL2_EV
	::nRecno := nRecno
	If DJV->(RecNo()) != ::nRecno
		DJV->(dbGoTo(::nRecno))
	EndIf
	
	::FILIAL := DJV->DJV_FILIAL
	::RGSRID := DJV->DJV_RGSRID
	::VIAGID := DJV->DJV_VIAGID
	::SEQ    := DJV->DJV_SEQ   
	::DTINI  := DJV->DJV_DTINI 
	::HRINI  := DJV->DJV_HRINI 
	::DTFIM  := DJV->DJV_DTFIM 
	::HRFIM  := DJV->DJV_HRFIM 
	::ACAO   := DJV->DJV_ACAO  
	::RESULT := DJV->DJV_RESULT
	::USUAR  := DJV->DJV_USUAR 
	::MSG	 := DJV->DJV_MSG
		
Return

/*/{Protheus.doc} TMSXCPL2PA
	Verifica se existe permissão para alteração em viagens otimizados do CPL
@author siegklenes.beulke
@since 23/03/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2PA(cFilTms,cViagId,nOpc,cFilDoc,cDoc,cSerie)
	Local lLinha := .F.
	Local lPodeAlterar := .F.
	Local cQuery
	Local cAliasQry
	Local cContigencia := SuperGetMv("MV_CPLCTG",.F.,"1")
	
	If IsInCallStack("TMSXFUNWCAN") //Chamada de alteração/exclusão via WS
		Return .T.
	EndIf
	
	If nOpc == 3
		Return .T.
	EndIf
	
	If !Empty(cFilTms) .And. !Empty(cViagId) .And. !Empty(cFilDoc) .And. !Empty(cDoc) .And. !Empty(cSerie)
		lLinha := .T.
	EndIf
	
	If cContigencia == "3" .And. lLinha  // Alertar e a validação é oriunda de linhas
		//TODO Inserir mensagem?
		lPodeAlterar := .T.
	Else
		dbSelectArea("DJX")
		DJX->(dbSetOrder(2))
		cQuery := " SELECT DJX_VIAGEM FROM " + RetSqlName("DJX") + " DJX"
		cQuery += " WHERE DJX_FILIAL = '" + xFilial("DJX") + "'" 
		cQuery += " AND DJX_FILTMS = '" + cFilTms + "'"
		cQuery += " AND DJX_VIAGEM = '" + cViagId + "'"
		cQuery += " AND DJX.D_E_L_E_T_ = ''"
		
		If lLinha
			cQuery += " AND EXISTS ( SELECT 1 FROM " + RetSqlName("DJY")  + " DJY "
			cQuery += " 				DJY.D_E_L_E_T_ = '' "
			cQuery += " 				AND DJY.DJY_FILIAL = '" + xFilial("DJY") + "'" 
			cQuery += " 				AND DJY.DJY_RGSRID = DJX.DJX_RGSRID "
			cQuery += " 				AND DJY.DJY_VIAGID = DJX.DJX_VIAGID "
			cQuery += " 				AND DJY.DJY_SEQDJX = DJX.DJX_SEQ "
			cQuery += " 				AND DJY.D_E_L_E_T_ = '' "
			cQuery += " 				AND DJY.DJY_FILDOC = '" + cFilDoc + "'"
			cQuery += " 				AND DJY.DJY_DOC    = '" + cDoc    + "'"
			cQuery += " 				AND DJY.DJY_SERIE  = '" + cSerie  + "')" 
		EndIf	

		cAliasQry := GetNextAlias()
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAliasQry, .F., .T.)
		
		If (cAliasQry)->(Eof()) .Or. Empty((cAliasQry)->DJX_VIAGEM)
			
			lPodeAlterar := .T.
			
		ElseIf cContigencia == "2"
		
			If nOpc == 5
				MsgAlert("A exclusão da viagem deverá ser feita pelo Cockpit Logístico.")
			ElseIf UPPER(RetCodUsr()) $ UPPER(AllTrim(SuperGetMv("MV_CPLLUS",.F.,""))) .Or. UPPER(cUserName) $ UPPER( AllTrim(SuperGetMv("MV_CPLLUS",.F.,""))) 
				lPodeAlterar := .T.
			Else
				MsgAlert("Usuário não possui permissão para alterar viagens otimizadas pelo Cockpit Logístico.")
			EndIf
		
		ElseIf cContigencia == "3"
			
			If nOpc == 5
				MsgAlert("A exclusão da viagem deverá ser feita pelo Cockpit Logístico.")
			ElseIf MsgYesNo("A Viagem foi otimizada pelo Cockpit Logístico. Deseja alterar a viagem otimizada?")
				lPodeAlterar := .T.
			EndIf
			
		Else
			
			If nOpc == 5
				MsgAlert("A exclusão da viagem deverá ser feita pelo Cockpit Logístico.")
			Else
				MsgAlert("Não é permitido alterar viagens otimizadas pelo Cockpit Logístico.")
			EndIf
			
		EndIf
			
		(cAliasQry)->(dbCloseArea())
		
	EndIf
Return lPodeAlterar


/*/{Protheus.doc} TMSXCPL2PV
(long_description)
@author siegklenes.beulke
@since 28/03/2016
@version 1.0
@return Logico, Retorna se é permitido alterar o veículo/tipo de veículo para viagens otimizadas
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2PV(cFilTms,cViagId,cCdTpVeic)

	Local lPodeAlterar := .F.
	Local cQuery := ""
	Local cAliasQry
	Local cCtgTvo := SuperGetMv("MV_CPLTVO",.F.,"1")
	
	If IsInCallStack("TMSXFUNWCAN") //Chamada de alteração/exclusão via WS
		Return .T.
	EndIf

	dbSelectArea("DJX")
	DJX->(dbSetOrder(2))
	dbSelectArea("DJZ")
	DJZ->(dbSetOrder(1))

	cQuery := "	 SELECT DJZ_CDVEIC, DJZ_VIAGID FROM " + RetSqlName("DJZ")  + " DJZ "
	cQuery += " 	INNER JOIN " + RetSqlName("DJX") + " DJX"
	cQuery += "		ON  DJX.D_E_L_E_T_ = '' AND DJZ.D_E_L_E_T_ = '' "
	cQuery += "		AND DJX_FILIAL = '" + xFilial("DJX") + "'" 
	cQuery += "		AND DJX_FILTMS = '" + cFilTms + "'"
	cQuery += "		AND DJX_VIAGEM = '" + cViagId + "'"
	cQuery += " 	AND DJZ.DJZ_FILIAL = '" + xFilial("DJZ") + "'" 
	cQuery += " 	AND DJZ.DJZ_RGSRID = DJX.DJX_RGSRID "
	cQuery += " 	AND DJZ.DJZ_VIAGID = DJX.DJX_VIAGID "

	cAliasQry := GetNextAlias()
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAliasQry, .F., .T.)
	
	If (cAliasQry)->(Eof()) .Or. Empty((cAliasQry)->DJZ_CDVEIC) .Or. Empty((cAliasQry)->DJZ_VIAGID)	
		lPodeAlterar := .T.
	Else
		If UPPER((cAliasQry)->DJZ_CDVEIC) != UPPER(cCdTpVeic)
			If cCtgTvo == "2"
				MsgInfo("Foi selecionado um veículo e seu tipo é diferente da viagem otimizada " + (cAliasQry)->DJZ_CDVEIC + ".")
				lPodeAlterar := .T.
			Else
				MsgAlert("Não é possível alterar o típo de veículo pois a viagem foi otimizada pelo Cockpit Logístico. Utilize um véiculo com o tipo " + (cAliasQry)->DJZ_CDVEIC + ".")
			EndIf
		Else
			lPodeAlterar := .T.
		EndIf
	EndIf
	
	
	(cAliasQry)->(dbCloseArea())
	
Return lPodeAlterar

/*/{Protheus.doc} TMSXCPL2VX
	Verifica e registra alterações de rota e otimização original
@author siegklenes.beulke
@since 29/03/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/

Function TMSXCPL2VX(cFilTms,cViagId,nOpc,cRota,aDocto)
	Local cQuery := ""
	Local cAliasQry
	Local nX
	Local lInserido
	
	Default aDocto := {}
	
	If Empty(cFilTms) .Or. Empty(cViagId)
		Return
	EndIf
	
	If nOpc != 4
		Return
	EndIf
	
	cAliasQry := GetNextAlias()
	
	cQuery := " SELECT DISTINCT DJX.DJX_SEQ, DJX.DJX_FILTMS , DJX.DJX_SERTMS, DJX.DJX_ROTA, DJX.DJX_STROTA, DJY.DJY_ORSRID, DJY.DJY_FILDOC, DJY.DJY_DOC, DJY.DJY_SERIE, DJX.R_E_C_N_O_ DJXRECNO FROM " + RetSqlName("DJX") + " DJX INNER JOIN " + RetSqlName("DJY") + " DJY "
	cQuery += " ON DJY.DJY_FILIAL = '" + xFilial("DJY") + "'"
	cQuery += " AND DJX.DJX_FILIAL = '" + xFilial("DJX") + "'"
	cQuery += " AND DJX.DJX_RGSRID = DJY.DJY_RGSRID "
	cQuery += " AND DJX.DJX_VIAGID = DJY.DJY_VIAGID "
	cQuery += " AND DJX.DJX_SEQ    = DJY.DJY_SEQDJX "
	cQuery += " AND DJX.DJX_FILTMS  = '" + cFilTms + "' "
	cQuery += " AND DJX.DJX_VIAGEM  = '" + cViagId + "' "
	cQuery += " AND DJX.D_E_L_E_T_ = '' AND DJY.D_E_L_E_T_ = '' "
	cQuery += " ORDER BY DJX.DJX_SEQ "
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAliasQry, .F., .T.)
	
	If !(cAliasQry)->(Eof()) .And. !Empty((cAliasQry)->DJX_SEQ)
		If (cAliasQry)->DJX_ROTA != cRota
			If DJX->(RecNo()) != (cAliasQry)->DJXRECNO
				DJX->(dbGoto((cAliasQry)->DJXRECNO))
			EndIf
			dbSelectArea("DJX")
			RecLock("DJX",.F.)
			DJX->DJX_INFROT := "2"
			DJX->DJX_ROTA   := cRota
			MsUnlock()  
		EndIf
		
		If DJX->(RecNo()) != (cAliasQry)->DJXRECNO
			DJX->(dbGoto((cAliasQry)->DJXRECNO))
		EndIf
		
		If DJX->DJX_ALTER != "2"
			While !(cAliasQry)->(Eof())
			
				nX := aScan(aDocto,{|x| x[CTFILDOC] == (cAliasQry)->DJY_FILDOC .And.  x[CTDOCTO] == (cAliasQry)->DJY_DOC .And.  x[CTSERIE] == (cAliasQry)->DJY_SERIE})
				
				If nX <> 0
				
					If !aDocto[nX, CTMARCA] // Documento da viagem otimizada foi removido
						dbSelectArea("DJX")
						RecLock("DJX",.F.)
						DJX->DJX_ALTER := "2"
						MsUnlock()
						Exit // Quando adicionar logs, não pode dar exit
					EndIf
					
				EndIf
				(cAliasQry)->(DbSkip())
			EndDo
			
			If DJX->DJX_ALTER != "2"
				For nX := 1 To Len(aDocto)	
					x := aDocto[nX]
					If x[CTMARCA]
						(cAliasQry)->(dbGoTop())
						lInserido := .T.
						While !(cAliasQry)->(Eof())
							If x[CTFILDOC] == (cAliasQry)->DJY_FILDOC .And.  x[CTDOCTO] == (cAliasQry)->DJY_DOC .And.  x[CTSERIE] == (cAliasQry)->DJY_SERIE
								lInserido := .F.
							EndIf
							(cAliasQry)->(DbSkip())
						EndDo
						If lInserido // Documento que não perterncia a viagem otimizada foi inserido.
							If DJX->(RecNo()) != (cAliasQry)->DJXRECNO
								DJX->(dbGoto((cAliasQry)->DJXRECNO))
							EndIf
							dbSelectArea("DJX")
							RecLock("DJX",.F.)
							DJX->DJX_ALTER := "2"
							MsUnlock()
							Exit // Quando adicionar logs, não pode dar exit 
						EndIf
					EndIf
				Next nX
			EndIf
			
		EndIf
	EndIf
	
Return
/*/{Protheus.doc} TMSXCPL2RT
	Localiza uma rota com os dados informados da viagem intermediária.
	O usuário consegue criar um localizador de rota com os dados da viagem.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL2RT()
	Local oModel := FwModelActive()
	Local oModelDJZ := oModel:GetModel("TMSXCPL2_DJZ")
	Local oModelDJX := oModel:GetModel("TMSXCPL2_DJX") 
	Local oModelDJY := oModel:GetModel("TMSXCPL2_DJY")
	Local nX
	Local nY
	Local oRota := TMSXCPL4_ROTAS():New()
	Local cFilBkp := cFilAnt
	Local aRota
	
	If oModel:GetOperation() != MODEL_OPERATION_UPDATE
		Help(,,'HELP',,'Só é possível utilizar a opção em modo de alteração do formulário',1,0)
		Return
	EndIf
	
	lRotaDigitada := .F.
	oRota:CPLREG := oModelDJZ:GetValue("DJZ_RGSRID")
	oRota:CPLTS  := oModelDJZ:GetValue("DJZ_SRTPID")
	oRota:CPLTP  := oModelDJY:GetValue("DJY_ORTPID") 
	oRota:CPLZT  := oModelDJZ:GetValue("DJZ_TRZNID") 
	oRota:CPLCLA := oModelDJZ:GetValue("DJZ_CLASSI")
	oRota:CPLORI := oModelDJY:GetValue("DJY_ORIGEM")//Fonte de dados do primeiro pedido-item
	oRota:TMSTPS := oModelDJX:GetValue("DJX_SERTMS")
	oRota:TMSFO  := oModelDJX:GetValue("DJX_FILTMS")
	
	dbselectarea("DT6")
	DT6->(dbSetOrder(1))
	cFilAnt := oModelDJX:GetValue("DJX_FILTMS")
	DT6->(msSeek(xFilial("DT6") + oModelDJY:GetValue("DJY_FILDOC") + oModelDJY:GetValue("DJY_DOC") + oModelDJY:GetValue("DJY_SERIE") )) //Filial de destino do pimeiro doc
	cFilAnt := cFilBkp
	
	oRota:TMSFD  := DT6->DT6_FILDES  
	aRota := oRota:GetRota()
	If Empty(aRota[1])
		If MsgYesNo("Não foi encontrada uma rota para a viagem posicionada. Deseja incluir uma nova?")
			If Tmsxcpl4Inc(oRota)
				oModelDJX:LoadValue("DJX_SEQDJU",DJU->DJU_SEQ)
				oModelDJX:SetValue("DJX_ROTA",DJU->DJU_ROTA)
			EndIf
			Return
		EndIf
	Else
		oModelDJX:LoadValue("DJX_SEQDJU",aRota[1])
		oModelDJX:SetValue("DJX_ROTA",aRota[2])
	EndIf
	lRotaDigitada := .T.
Return