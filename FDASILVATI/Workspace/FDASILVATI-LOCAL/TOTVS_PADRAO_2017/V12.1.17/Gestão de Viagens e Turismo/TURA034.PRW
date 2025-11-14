#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "TURA034.CH"

#DEFINE SEG_CORPORATIVO	1
#DEFINE SEG_EVENTO		2
#DEFINE SEG_LAZER		3

Static nSegmento    := 0
Static aDadosUsr    := {"","","",""}
Static __cPassag    := ""
Static nTotTaxas    := 0
Static oTotTaxas    := Nil
Static nTotExtras   := 0
Static oTotExtras   := Nil
Static aModelsIV    := {}
Static nValCliente  := 0
Static nValFornec   := 0
Static nValReceita  := 0
Static oValCliente  := Nil
Static oValFornec   := Nil
Static oValReceita  := Nil
Static nValAltAcor  := 0
Static lWhenUnid    := .T.
Static aDocumento   := {}
Static lHierarquia	:= .F.
Static aCmpAtuIf		:= T34CmpAtIf()
Static aCmpNotVld		:= {}
Static aEntAcd		:= T34aEntAcd()

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA034

Registro de Vendas
@author Serviços-2
@since 10/06/15
@version P12

@return	Nil
/*/
//--------------------------------------------------------------------------------------------------------------------

Function TURA034()
Local oBrowse    := Nil
Local cExpFiltro := ""

Private aRotina  := {}

//Carrega a hierarquia de acesso do usuario logado
TURA34HierAces(__cUserId,@aDadosUsr)

aCmpNotVld := T34CmpNVld()

If Empty(aDadosUsr[1])
	Help(,,"Tura34SemAcesso",,STR0009,1,0) //'Seu codigo de usuario nao esta relacionado com um vendedor ou agente. Nao sera possivel acessar essa rotina.'
	Return(Nil)
EndIf

SetKey (VK_F12,{|a,b| AcessaPerg("TURA034",.T.)})

oBrowse := FwMBrowse():New()
oBrowse:SetAlias("G3P")
oBrowse:SetMenudef('TURA034')
oBrowse:SetDescription( OEmToAnsi( STR0001 ) ) //'Registro de Venda'

oBrowse:AddLegend('G3P_STATUS == "1"',"GREEN"	,STR0007) //'Em Aberto'
oBrowse:AddLegend('G3P_STATUS <> "1"',"RED"		,STR0008) //'Finalizado'

If aDadosUsr[3] == "1" //Todos RVs do segmento
	oBrowse:SetFilterDefault('G3P_SEGNEG == "' + AllTrim(Str(nSegmento)) + '"')
ElseIf aDadosUsr[3] == "3" //Nenhum RV do segmento
	oBrowse:SetFilterDefault('.F.')
ElseIf aDadosUsr[3] == "2" //Listados
	oBrowse:SetFilterDefault('G3P_SEGNEG == "' + AllTrim(Str(nSegmento)) + '" .And.  AllTrim(G3P_POSTO) $ "' + TURA34Postos(nSegmento,"C",aDadosUsr[2]) + '"' )
EndIf

oBrowse:Activate()

//Zera variaveis STATICs
nSegmento := 0
aDadosUsr := {"","","",""}

Set Key VK_F12 To

Return(Nil)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA034A

Acesso ao browse com o segmento CORPORATIVO
@author Serviços
@since 10/06/15
@version P12

@return	Nil
/*/
//--------------------------------------------------------------------------------------------------------------------

Function TURA034A()
nSegmento := SEG_CORPORATIVO
TURA034()
Return(Nil)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA034B

Acesso ao browse com o segmento EVENTO
@author Serviços
@since 10/06/15
@version P12

@return	Nil
/*/
//--------------------------------------------------------------------------------------------------------------------

Function TURA034B()
nSegmento := SEG_EVENTO
TURA034()
Return(Nil)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA034C

Acesso ao browse com o segmento LAZER
@author Serviços
@since 10/06/15
@version P12

@return	Nil
/*/
//--------------------------------------------------------------------------------------------------------------------

Function TURA034C()
nSegmento := SEG_LAZER
TURA034()
Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
	Criacao do MenuDef

@sample 	Menudef()
@param		Nenhum
@return	 	aMenu, Array, Opção para seleção no Menu
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Menudef()
aRotina := {}

AAdd(aRotina,{ STR0002 , 'PesqBrw'       	 , 0 , 1, 0, .T. } ) // "Pesquisar"
AAdd(aRotina,{ STR0003 , 'VIEWDEF.TURA034'   , 0 , 2, 0, .T. } ) // "Visualizar"
AAdd(aRotina,{ STR0004 , 'VIEWDEF.TURA034'   , 0 , 3, 0, .T. } ) // "Incluir"
AAdd(aRotina,{ STR0071 , 'VIEWDEF.TURA034'   , 0 , 4, 0, .T. } ) // 'Alterar'
AAdd(aRotina,{ STR0006 , 'VIEWDEF.TURA034'   , 0 , 5, 0, .T. } ) // "Excluir"
AAdd(aRotina,{ STR0230 , 'TURA067()'   		 , 0 , 6, 0, .T. } ) //"Pesquisa Avançada" 
AAdd(aRotina,{ STR0095 , "MsDocument('G3P',G3P->(RecNo()), 4)",0,7,0,.T.} ) // "Banco de Conhecimento"

Return (aRotina)

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
	Criacao do ModelDef

@sample 	Modeldef()
@param		Nenhum
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()
Local oModel  := Nil
Local oStrG3P := FWFormStruct(1,'G3P')
Local oStrG3Q := FWFormStruct(1,'G3Q',/*bAvalCampo*/,.F. )
Local oStrG3R := FWFormStruct(1,'G3R',/*bAvalCampo*/,.F. )
Local oStrG3S := FWFormStruct(1,'G3S',/*bAvalCampo*/,.F. )
Local oStrG3T := FWFormStruct(1,'G3T',/*bAvalCampo*/,.F. )
Local oStrG3U := FWFormStruct(1,'G3U',/*bAvalCampo*/,.F. )
Local oStrG3V := FWFormStruct(1,'G3V',/*bAvalCampo*/,.F. )
Local oStrG3W := FWFormStruct(1,'G3W',/*bAvalCampo*/,.F. )
Local oStrG3X := FWFormStruct(1,'G3X',/*bAvalCampo*/,.F. )
Local oStrG3Y := FWFormStruct(1,'G3Y',/*bAvalCampo*/,.F. )
Local oStrG3Z := FWFormStruct(1,'G3Z',/*bAvalCampo*/,.F. )
Local oStrG40 := FWFormStruct(1,'G40',/*bAvalCampo*/,.F. )
Local oStrG41 := FWFormStruct(1,'G41',/*bAvalCampo*/,.F. )
Local oStrG42 := FWFormStruct(1,'G42',/*bAvalCampo*/,.F. )
Local oStrG43 := FWFormStruct(1,'G43',/*bAvalCampo*/,.F. )
Local oStrG44 := FWFormStruct(1,'G44',/*bAvalCampo*/,.F. )
Local oStrG45 := FWFormStruct(1,'G45',/*bAvalCampo*/,.F. )
Local oStrG46 := FWFormStruct(1,'G46',/*bAvalCampo*/,.F. )
Local oStrG47 := FWFormStruct(1,'G47',/*bAvalCampo*/,.F. )
Local oStrG4A := FWFormStruct(1,'G4A',/*bAvalCampo*/,.F. )
Local oStrG4B := FWFormStruct(1,'G4B',/*bAvalCampo*/,.F. )
Local oStrG48A:= FWFormStruct(1,'G48',/*bAvalCampo*/,.F. )
Local oStrG48B:= FWFormStruct(1,'G48',/*bAvalCampo*/,.F. )
Local oStrG49 := FWFormStruct(1,'G49',/*bAvalCampo*/,.F. )
Local oStrG4E := FWFormStruct(1,'G4E',/*bAvalCampo*/,.F. )
Local oStrG4CA:= FWFormStruct(1,'G4C',/*bAvalCampo*/,.F. )
Local oStrG4CB:= FWFormStruct(1,'G4C',/*bAvalCampo*/,.F. )
Local oStrG4D := FWFormStruct(1,'G4D',/*bAvalCampo*/,.F. )
Local oStrG9KA:= FWFormStruct(1,'G9K',/*bAvalCampo*/,.F. )
Local oStrG9KB:= FWFormStruct(1,'G9K',/*bAvalCampo*/,.F. )
Local oStrEntid := FWFormModelStruct():New()

Local bLoad := {|oFieldModel, lCopy| Tur34Ent(oFieldModel, lCopy)}

//Realiza alterações no Metadados que não constam no dicionário
TA034StruM( oStrG3P ,oStrG3Q ,oStrG3R ,oStrG3S ,oStrG3T ,oStrG3U ,oStrG3V ,oStrG3W ,oStrG3X ,oStrG3Y ,oStrG3Z ,oStrG40 ,oStrG41 ,oStrG42 ,oStrG43 ,oStrG44 ,oStrG45 ,oStrG46 ,oStrG47 ,oStrG4A ,oStrG4B ,oStrG48A,oStrG48B,oStrG49 ,oStrG4E ,oStrG4CA, oStrG4CB, oStrEntid, oStrG4D, oStrG9KA, oStrG9KB )


//Zera a variavel de controle dos MODELs das tabelas filhas de um item de venda
aModelsIV := {}

//Inicializa o modelo
oModel := MPFormModel():New('TURA034',,{|oModel| Tur34TdOk(oModel,.T.,.T.) },{ |oModel| T034GRAVA( oModel )})
oModel:SetDescription( STR0001 ) //'Registro de Venda'
oModel:AddFields('G3P_FIELDS',,oStrG3P)

oModel:AddGrid("G3Q_ITENS","G3P_FIELDS",oStrG3Q,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },{|| T34VldG3Q()},IIF(IsInCallStack('TURA040'), , {|oModelGrid,nLinhaAtual,cAcao,cCampo,uValNovo,uValAtual| Tura34ChgFld()}),/*bPosVal*/,{|oGrid| T034BLoad(oGrid) })
oModel:SetRelation("G3Q_ITENS",{{"G3Q_FILIAL","xFilial('G3Q')"},{"G3Q_NUMID" ,"G3P_NUMID"},{"G3Q_CONINU","''"}},G3Q->(IndexKey(1)))
oModel:GetModel('G3Q_ITENS'):SetOptional(.T.)

oModel:AddGrid("G3R_ITENS","G3Q_ITENS",oStrG3R,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)

oModel:SetRelation("G3R_ITENS",{{"G3R_FILIAL","xFilial('G3R')"},{"G3R_NUMID" ,"G3P_NUMID"},{"G3R_IDITEM","G3Q_IDITEM"},{"G3R_NUMSEQ","G3Q_NUMSEQ"},{"G3R_CONINU","''"}},G3R->(IndexKey(1)))
oModel:GetModel('G3R_ITENS'):SetNoDeleteLine(oModel:GetOperation() # MODEL_OPERATION_INSERT )

oModel:AddGrid("G3S_ITENS","G3Q_ITENS",oStrG3S,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G3S_ITENS",{{"G3S_FILIAL","xFilial('G3S')"},{"G3S_NUMID" ,"G3P_NUMID"},{"G3S_IDITEM","G3Q_IDITEM"},{"G3S_NUMSEQ","G3Q_NUMSEQ"},{"G3S_CONINU","''"}},G3S->(IndexKey(1)))

oModel:AddGrid("G3T_ITENS","G3Q_ITENS",oStrG3T,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G3T_ITENS",{{"G3T_FILIAL","xFilial('G3T')"},{"G3T_NUMID" ,"G3P_NUMID"},{"G3T_IDITEM","G3Q_IDITEM"},{"G3T_NUMSEQ","G3Q_NUMSEQ"},{"G3T_CONINU","''"}},G3T->(IndexKey(1)))

oModel:AddGrid("G3U_ITENS","G3Q_ITENS",oStrG3U,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G3U_ITENS",{{"G3U_FILIAL","xFilial('G3U')"},{"G3U_NUMID" ,"G3P_NUMID"},{"G3U_IDITEM","G3Q_IDITEM"},{"G3U_NUMSEQ","G3Q_NUMSEQ"},{"G3U_CONINU","''"}},G3U->(IndexKey(1)))

oModel:AddGrid("G3V_ITENS","G3Q_ITENS",oStrG3V,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G3V_ITENS",{{"G3V_FILIAL","xFilial('G3V')"},{"G3V_NUMID" ,"G3P_NUMID"},{"G3V_IDITEM","G3Q_IDITEM"},{"G3V_NUMSEQ","G3Q_NUMSEQ"},{"G3V_CONINU","''"}},G3V->(IndexKey(1)))

oModel:AddGrid("G3W_ITENS","G3Q_ITENS",oStrG3W,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G3W_ITENS",{{"G3W_FILIAL","xFilial('G3W')"},{"G3W_NUMID" ,"G3P_NUMID"},{"G3W_IDITEM","G3Q_IDITEM"},{"G3W_NUMSEQ","G3Q_NUMSEQ"},{"G3W_CONINU","''"}},G3W->(IndexKey(1)))

oModel:AddGrid("G3X_ITENS","G3Q_ITENS",oStrG3X,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G3X_ITENS",{{"G3X_FILIAL","xFilial('G3X')"},{"G3X_NUMID" ,"G3P_NUMID"},{"G3X_IDITEM","G3Q_IDITEM"},{"G3X_NUMSEQ","G3Q_NUMSEQ"},{"G3X_CONINU","''"}},G3X->(IndexKey(1)))

oModel:AddGrid("G3Y_ITENS","G3Q_ITENS",oStrG3Y,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G3Y_ITENS",{{"G3Y_FILIAL","xFilial('G3Y')"},{"G3Y_NUMID" ,"G3P_NUMID"},{"G3Y_IDITEM","G3Q_IDITEM"},{"G3Y_NUMSEQ","G3Q_NUMSEQ"},{"G3Y_CONINU","''"}},G3Y->(IndexKey(1)))

oModel:AddGrid("G3Z_ITENS","G3Q_ITENS",oStrG3Z,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G3Z_ITENS",{{"G3Z_FILIAL","xFilial('G3Z')"},{"G3Z_NUMID" ,"G3P_NUMID"},{"G3Z_IDITEM","G3Q_IDITEM"},{"G3Z_NUMSEQ","G3Q_NUMSEQ"},{"G3Z_CONINU","''"}},G3Z->(IndexKey(1)))

oModel:AddGrid("G40_ITENS","G3Q_ITENS",oStrG40,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G40_ITENS",{{"G40_FILIAL","xFilial('G40')"},{"G40_NUMID" ,"G3P_NUMID"},{"G40_IDITEM","G3Q_IDITEM"},{"G40_NUMSEQ","G3Q_NUMSEQ"},{"G40_CONINU","''"}},G40->(IndexKey(1)))

oModel:AddGrid("G41_ITENS","G3Q_ITENS",oStrG41,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G41_ITENS",{{"G41_FILIAL","xFilial('G41')"},{"G41_NUMID" ,"G3P_NUMID"},{"G41_IDITEM","G3Q_IDITEM"},{"G41_NUMSEQ","G3Q_NUMSEQ"},{"G41_CONINU","''"}},G41->(IndexKey(1)))

oModel:AddGrid("G42_ITENS","G3Q_ITENS",oStrG42,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G42_ITENS",{{"G42_FILIAL","xFilial('G42')"},{"G42_NUMID" ,"G3P_NUMID"},{"G42_IDITEM","G3Q_IDITEM"},{"G42_NUMSEQ","G3Q_NUMSEQ"},{"G42_CONINU","''"}},G42->(IndexKey(1)))

oModel:AddGrid("G43_ITENS","G3Q_ITENS",oStrG43,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G43_ITENS",{{"G43_FILIAL","xFilial('G43')"},{"G43_NUMID" ,"G3P_NUMID"},{"G43_IDITEM","G3Q_IDITEM"},{"G43_NUMSEQ","G3Q_NUMSEQ"},{"G43_CONINU","''"}},G43->(IndexKey(1)))

oModel:AddGrid('G44_ITENS','G3Q_ITENS',oStrG44,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,IIF(IsInCallStack('TURA040'), ,))
oModel:GetModel('G44_ITENS'):SetNoInsertLine(.T.)
oModel:GetModel('G44_ITENS'):SetNoDeleteLine(.T.)
oModel:SetRelation("G44_ITENS",{{"G44_FILIAL","xFilial('G44')"},{"G44_NUMID" ,"G3P_NUMID"},{"G44_IDITEM","G3Q_IDITEM"},{"G44_NUMSEQ","G3Q_NUMSEQ"},{"G44_CONINU","''"}},G44->(IndexKey(1)))

oModel:AddGrid("G45_ITENS","G3Q_ITENS",oStrG45,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,,/*bPosVal*/,)
oModel:SetRelation("G45_ITENS",{{"G45_FILIAL","xFilial('G45')"},{"G45_NUMID" ,"G3P_NUMID"},{"G45_IDITEM","G3Q_IDITEM"},{"G45_NUMSEQ","G3Q_NUMSEQ"}},G45->(IndexKey(1)))
oModel:GetModel("G45_ITENS"):SetUniqueLine({"G45_SEQ"})

oModel:AddGrid("G46_ITENS","G3Q_ITENS",oStrG46,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) .And. T34TotTaxa(oMdl,nLine,cAcao,cCampo) },,IIF(IsInCallStack('TURA040'),,))
oModel:SetRelation("G46_ITENS",{{"G46_FILIAL","xFilial('G46')"},{"G46_NUMID" ,"G3P_NUMID"},{"G46_IDITEM","G3Q_IDITEM"},{"G46_NUMSEQ","G3Q_NUMSEQ"},{"G46_CONINU","''"}},G46->(IndexKey(1)))

oModel:AddGrid("G47_ITENS","G3Q_ITENS",oStrG47,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) .And. T34TotExtr(oMdl,nLine,cAcao,cCampo) },,IIF(IsInCallStack('TURA040'), ,))
oModel:SetRelation("G47_ITENS",{{"G47_FILIAL","xFilial('G47')"},{"G47_NUMID" ,"G3P_NUMID"},{"G47_IDITEM","G3Q_IDITEM"},{"G47_NUMSEQ","G3Q_NUMSEQ"},{"G47_CONINU","''"}},G47->(IndexKey(1)))

oModel:AddGrid("G49_ITENS","G3Q_ITENS",oStrG49,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) .And. T34TotImp(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G49_ITENS",{{"G49_FILIAL","xFilial('G49')"},{"G49_NUMID" ,"G3P_NUMID"},{"G49_IDITEM","G3Q_IDITEM"},{"G49_NUMSEQ","G3Q_NUMSEQ"},{"G49_CONINU","''"}},G49->(IndexKey(1)))

oModel:AddGrid("G4B_ITENS","G3S_ITENS",oStrG4B,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G4B_ITENS",{{"G4B_FILIAL","xFilial('G4B')"},{"G4B_NUMID" ,"G3P_NUMID"},{"G4B_IDITEM","G3Q_IDITEM"},{"G4B_NUMSEQ","G3Q_NUMSEQ"},{"G4B_CLIENT","G3Q_CLIENT"},{"G4B_CODPAX","G3S_CODPAX"},{"G4B_CONINU","''"}},G4B->(IndexKey(1))) 
oModel:GetModel("G4B_ITENS"):SetNoInsertLine(.T.)
oModel:GetModel("G4B_ITENS"):SetNoDeleteLine(.T.)

oModel:AddGrid("G4A_ITENS","G3Q_ITENS",oStrG4A,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) },,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G4A_ITENS",{{"G4A_FILIAL","xFilial('G4A')"},{"G4A_NUMID" ,"G3P_NUMID"},{"G4A_IDITEM","G3Q_IDITEM"},{"G4A_NUMSEQ","G3Q_NUMSEQ"},{"G4A_CLIENT","G3Q_CLIENT"},{"G4A_CONINU","''"}},G4A->(IndexKey(1)))
oModel:GetModel("G4A_ITENS"):SetUniqueLine({"G4A_LOJA","G4A_TPENT","G4A_ITEM"})

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields('ENTIDADE',"G3Q_ITENS", oStrEntid,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo) }, /*bPosValidacao*/, bLoad /*bCarga*/ )
oModel:GetModel('ENTIDADE'):SetDescription( STR0034 )
oModel:SetRelation('ENTIDADE',{{"G3Q_FILIAL","G3Q_FILIAL"},{"G3Q_NUMID","G3Q_NUMID"},{"G3Q_IDITEM","G3Q_IDITEM"},{"G3Q_NUMSEQ","G3Q_NUMSEQ"}},G3Q->(IndexKey(1)))
oModel:GetModel('ENTIDADE'):SetOptional(.T.)
oModel:GetModel('ENTIDADE'):SetOnlyQuery(.T.)

oModel:AddGrid("G48A_ITENS","G3Q_ITENS",oStrG48A,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo)}, , IIF(IsInCallStack('TURA040'), ,),/*bPosVal*/,)
oModel:SetRelation("G48A_ITENS",{{"G48_FILIAL","xFilial('G48')"},{"G48_NUMID" ,"G3P_NUMID"},{"G48_IDITEM","G3Q_IDITEM"},{"G48_NUMSEQ","G3Q_NUMSEQ"},{"G48_CLIFOR","'1'"},{"G48_CONINU","''"}},G48->(IndexKey(1)))
oModel:GetModel('G48A_ITENS'):SetNoDeleteLine(.T.)

oModel:AddGrid("G48B_ITENS","G3Q_ITENS",oStrG48B,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo)}, , IIF(IsInCallStack('TURA040'), ,),/*bPosVal*/,)
oModel:SetRelation("G48B_ITENS",{{"G48_FILIAL","xFilial('G48')"},{"G48_NUMID" ,"G3P_NUMID"},{"G48_IDITEM","G3Q_IDITEM"},{"G48_NUMSEQ","G3Q_NUMSEQ"},{"G48_CLIFOR","'2'"},{"G48_CONINU","''"}},G48->(IndexKey(1)))
oModel:GetModel('G48B_ITENS'):SetNoDeleteLine(.T.)

oModel:AddGrid("G4E_ITENS","G3Q_ITENS",oStrG4E,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo)},,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G4E_ITENS",{{"G4E_FILIAL","xFilial('G4E')"},{"G4E_NUMID" ,"G3P_NUMID"},{"G4E_IDITEM","G3Q_IDITEM"},{"G4E_NUMSEQ","G3Q_NUMSEQ"},{"G4E_CONINU","''"}},G4E->(IndexKey(1)))
oModel:GetModel("G4E_ITENS"):SetNoInsertLine(.T.)

oModel:AddGrid("G4CA_ITENS","G3Q_ITENS",oStrG4CA,,,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G4CA_ITENS",{{"G4C_FILIAL","xFilial('G4C')"},{"G4C_NUMID" ,"G3P_NUMID"},{"G4C_IDITEM","G3Q_IDITEM"},{"G4C_NUMSEQ","G3Q_NUMSEQ"},{"G4C_CLIFOR","'1'"},{"G4C_CONINU","''"}},G4C->(IndexKey(1)))
oModel:GetModel('G4CA_ITENS'):SetNoInsertLine(.T.)
oModel:GetModel('G4CA_ITENS'):SetNoDeleteLine(.T.)

oModel:AddGrid("G4CB_ITENS","G3Q_ITENS",oStrG4CB,,,/*bPreVal*/,/*bPosVal*/,)
oModel:SetRelation("G4CB_ITENS",{{"G4C_FILIAL","xFilial('G4C')"},{"G4C_NUMID" ,"G3P_NUMID"},{"G4C_IDITEM","G3Q_IDITEM"},{"G4C_NUMSEQ","G3Q_NUMSEQ"},{"G4C_CLIFOR","'2'"},{"G4C_CONINU","''"}},G4C->(IndexKey(1)))
oModel:GetModel('G4CB_ITENS'):SetNoInsertLine(.T.)
oModel:GetModel('G4CB_ITENS'):SetNoDeleteLine(.T.)

oModel:AddGrid("G4D_ITENS","G3Q_ITENS",oStrG4D,,{ | oModel, nLinha | T34VldCart( oModel, nLinha ) },{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo)},/*bPosVal*/,)
oModel:SetRelation("G4D_ITENS",{{"G4D_FILIAL","xFilial('G4D')"},{"G4D_NUMID" ,"G3P_NUMID"},{"G4D_IDITEM","G3Q_IDITEM"},{"G4D_NUMSEQ","G3Q_NUMSEQ"},{"G4D_CONINU","''"}},G4D->(IndexKey(1)))

oModel:AddGrid("G9KA_ITENS","G3Q_ITENS",oStrG9KA,,,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo)},/*bPosVal*/,)
oModel:SetRelation("G9KA_ITENS",{{"G9K_FILIAL","xFilial('G9K')"},{"G9K_NUMID" ,"G3P_NUMID"},{"G9K_IDITEM","G3Q_IDITEM"},{"G9K_NUMSEQ","G3Q_NUMSEQ"},{"G9K_CLIFOR","'1'"},{"G9K_CONINU","''"}},G9K->(IndexKey(1)))
oModel:GetModel('G9KA_ITENS'):SetNoInsertLine(.T.)
oModel:GetModel('G9KA_ITENS'):SetNoDeleteLine(.T.)

oModel:AddGrid("G9KB_ITENS","G3Q_ITENS",oStrG9KB,,,{|oMdl,nLine,cAcao,cCampo| Tur034EdtVld(oMdl,nLine,cAcao,cCampo)},/*bPosVal*/,)
oModel:SetRelation("G9KB_ITENS",{{"G9K_FILIAL","xFilial('G9K')"},{"G9K_NUMID" ,"G3P_NUMID"},{"G9K_IDITEM","G3Q_IDITEM"},{"G9K_NUMSEQ","G3Q_NUMSEQ"},{"G9K_CLIFOR","'2'"},{"G9K_CONINU","''"}},G9K->(IndexKey(1)))
oModel:GetModel('G9KB_ITENS'):SetNoInsertLine(.T.)
oModel:GetModel('G9KB_ITENS'):SetNoDeleteLine(.T.)

//Define todos os GRIDs como opcionais, para inclusao apenas do RV
oModel:GetModel('G3Q_ITENS'):SetOptional(.T.)
oModel:GetModel('G3R_ITENS'):SetOptional(.T.)
oModel:GetModel('G3S_ITENS'):SetOptional(.T.)
oModel:GetModel('G3T_ITENS'):SetOptional(.T.)
oModel:GetModel('G3U_ITENS'):SetOptional(.T.)
oModel:GetModel('G3V_ITENS'):SetOptional(.T.)
oModel:GetModel('G3W_ITENS'):SetOptional(.T.)
oModel:GetModel('G3X_ITENS'):SetOptional(.T.)
oModel:GetModel('G3Y_ITENS'):SetOptional(.T.)
oModel:GetModel('G3Z_ITENS'):SetOptional(.T.)
oModel:GetModel('G40_ITENS'):SetOptional(.T.)
oModel:GetModel('G41_ITENS'):SetOptional(.T.)
oModel:GetModel('G42_ITENS'):SetOptional(.T.)
oModel:GetModel('G43_ITENS'):SetOptional(.T.)
oModel:GetModel('G44_ITENS'):SetOptional(.T.)
oModel:GetModel('G45_ITENS'):SetOptional(.T.)
oModel:GetModel('G46_ITENS'):SetOptional(.T.)
oModel:GetModel('G47_ITENS'):SetOptional(.T.)
oModel:GetModel('G49_ITENS'):SetOptional(.T.)
oModel:GetModel('G4B_ITENS'):SetOptional(.T.)
oModel:GetModel('G4A_ITENS'):SetOptional(.T.)
oModel:GetModel('G48A_ITENS'):SetOptional(.T.)
oModel:GetModel('G48B_ITENS'):SetOptional(.T.)
oModel:GetModel('G4E_ITENS'):SetOptional(.T.)
oModel:GetModel('G4CA_ITENS'):SetOptional(.T.)
oModel:GetModel('G4CB_ITENS'):SetOptional(.T.)
oModel:GetModel('G4D_ITENS'):SetOptional(.T.)
oModel:GetModel('G9KA_ITENS'):SetOptional(.T.)
oModel:GetModel('G9KB_ITENS'):SetOptional(.T.)

oModel:SetVldActivate( {|oModel| A034VLMod(oModel) } )
oModel:SetOnDemand(.T.)
oModel:SetActivate({|oModel| InitDados ( oModel ) })

Return(oModel)

//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
	Criacao da ViewDef

@sample 	Viewdef()
@param		Nenhum
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function ViewDef()
Local oView   := Nil
Local oModel  := ModelDef()
Local oStrG3P := FWFormStruct(2,'G3P')
Local oStrG3Q := FWFormStruct(2,'G3Q')
Local oStrG3R := FWFormStruct(2,'G3R')
Local oStrG3S := FWFormStruct(2,'G3S')
Local oStrG3T := FWFormStruct(2,'G3T')
Local oStrG3U := FWFormStruct(2,'G3U')
Local oStrG3V := FWFormStruct(2,'G3V')
Local oStrG3W := FWFormStruct(2,'G3W')
Local oStrG3X := FWFormStruct(2,'G3X')
Local oStrG3Y := FWFormStruct(2,'G3Y')
Local oStrG3Z := FWFormStruct(2,'G3Z')
Local oStrG40 := FWFormStruct(2,'G40')
Local oStrG41 := FWFormStruct(2,'G41')
Local oStrG42 := FWFormStruct(2,'G42')
Local oStrG43 := FWFormStruct(2,'G43')
Local oStrG44 := FWFormStruct(2,'G44')
Local oStrG45 := FWFormStruct(2,'G45')
Local oStrG46 := FWFormStruct(2,'G46')
Local oStrG47 := FWFormStruct(2,'G47')
Local oStrG49 := FWFormStruct(2,'G49')
Local oStrG4A := FWFormStruct(2,'G4A')
Local oStrG4B := FWFormStruct(2,'G4B')
Local oStrG48A:= FWFormStruct(2,'G48')
Local oStrG48B:= FWFormStruct(2,'G48')
Local oStrG4E := FWFormStruct(2,'G4E')
Local oStrG4CA:= FWFormStruct(2,'G4C')
Local oStrG4CB:= FWFormStruct(2,'G4C')
Local oStrG4D := FWFormStruct(2,'G4D')
Local oStrG9KA:= FWFormStruct(2,'G9K')
Local oStrG9KB:= FWFormStruct(2,'G9K')
Local oStrEntid := FWFormViewStruct():New()
Local nPos    := 0

TA034StruV( oStrG3Q, oStrG4CA, oStrG4CB, oStrG3T, oStrG3U, oStrG3V, oStrG3W, oStrG3Y, oStrG3Z, oStrG40, oStrG41, oStrG42, oStrG43, oStrG48A, oStrG48B, oStrG4B, oStrG3X, oStrG3P, oStrG3R, oStrG9KA, oStrG9KB, oStrG4E, oStrG4D  )

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField('G3P_FIELDS',oStrG3P,'G3P_FIELDS')

oView:CreateHorizontalBox('GERAL',100)

oView:CreateFolder('PASTAS','GERAL')
oView:AddSheet('PASTAS','PASTA1',STR0010)  //'Registro de Venda' 01
oView:CreateHorizontalBox('ID_PASTA_G3P_FIELDS',100,,,'PASTAS', 'PASTA1' )
oView:SetOwnerView('G3P_FIELDS','ID_PASTA_G3P_FIELDS')

oView:AddSheet('PASTAS','PASTA2',STR0018)  //'Itens Venda'02
oView:CreateHorizontalBox('ID_PASTA_IV',40,,,'PASTAS', 'PASTA2' )
oView:CreateHorizontalBox('ID_PASTA_DR',60,,,'PASTAS', 'PASTA2' )

oView:AddGrid("G3Q_ITENS" 	,oStrG3Q,"G3Q_ITENS")
oView:AddIncrementField("G3Q_ITENS","G3Q_IDITEM")
oView:SetOwnerView('G3Q_ITENS','ID_PASTA_IV')

//Subpastas de DOCUMENTO DE RESERVA
oView:CreateFolder('PASTAS_DOCRES','ID_PASTA_DR')
oView:AddSheet('PASTAS_DOCRES','PASTA_PASSAGEIRO',STR0033) //'Passageiros' 03
oView:CreateHorizontalBox('PASSAGEIRO_CONTENT',50,,,'PASTAS_DOCRES','PASTA_PASSAGEIRO')
oView:AddGrid("G3S_ITENS",oStrG3S,"G3S_ITENS")
oView:AddIncrementField("G3S_ITENS","G3S_CODPAX")
oView:SetOwnerView('G3S_ITENS','PASSAGEIRO_CONTENT')

oView:AddSheet('PASTAS_DOCRES','PASTA_DOCRESERVA',STR0032) //'Doc. Reserva' 04
oView:CreateHorizontalBox('DOCRESERVA_CONTENT',30,,,'PASTAS_DOCRES','PASTA_DOCRESERVA')
oView:AddGrid("G3R_ITENS",oStrG3R,"G3R_ITENS")
oView:SetOwnerView('G3R_ITENS','DOCRESERVA_CONTENT')

//Subpastas do segmento escolhido (AEREO, TERRESTRE, etc)
oView:CreateHorizontalBox('VALORES_CONTENT',70,,,'PASTAS_DOCRES','PASTA_DOCRESERVA')
oView:CreateFolder('PASTAS_VALORES','VALORES_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_AEREO',STR0037) //'Aereo' 05
oView:CreateHorizontalBox('AEREO_CONTENT',100,,,'PASTAS_VALORES','PAS_AEREO')
oView:AddGrid("G3T_ITENS",oStrG3T,"G3T_ITENS")
oView:AddIncrementField("G3T_ITENS","G3T_ID")
oView:SetOwnerView('G3T_ITENS','AEREO_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_HOTEL',STR0038) //'Hotel'06
oView:CreateHorizontalBox('HOTEL_CONTENT',100,,,'PASTAS_VALORES','PAS_HOTEL')
oView:AddGrid("G3U_ITENS",oStrG3U,"G3U_ITENS")
oView:AddIncrementField("G3U_ITENS","G3U_ID")
oView:SetOwnerView('G3U_ITENS','HOTEL_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_VEICULO',STR0039) //'Veiculo'07
oView:CreateHorizontalBox('VEICULO_CONTENT',100,,,'PASTAS_VALORES','PAS_VEICULO')
oView:AddGrid("G3V_ITENS",oStrG3V,"G3V_ITENS")
oView:AddIncrementField("G3V_ITENS","G3V_ID")
oView:SetOwnerView('G3V_ITENS','VEICULO_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_RODOVIARIO',STR0040) //'Rodoviario'08
oView:CreateHorizontalBox('RODOVIARIO_CONTENT',100,,,'PASTAS_VALORES','PAS_RODOVIARIO')
oView:AddGrid("G3W_ITENS",oStrG3W,"G3W_ITENS")
oView:AddIncrementField("G3W_ITENS","G3W_ID")
oView:SetOwnerView('G3W_ITENS','RODOVIARIO_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_CRUZEIRO',STR0042) //'Cruzeiro'09
oView:CreateHorizontalBox('CRUZEIRO_CONTENT',100,,,'PASTAS_VALORES','PAS_CRUZEIRO')
oView:AddGrid("G3Y_ITENS",oStrG3Y,"G3Y_ITENS")
oView:AddIncrementField("G3Y_ITENS","G3Y_ID")
oView:SetOwnerView('G3Y_ITENS','CRUZEIRO_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_TREM',STR0041) //'Trem'10
oView:CreateHorizontalBox('TREM_CONTENT',100,,,'PASTAS_VALORES','PAS_TREM')
oView:AddGrid("G3X_ITENS",oStrG3X,"G3X_ITENS")
oView:AddIncrementField("G3X_ITENS","G3X_ID")
oView:SetOwnerView('G3X_ITENS','TREM_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_VISTO',STR0046) //'Visto'11
oView:CreateHorizontalBox('VISTO_CONTENT',100,,,'PASTAS_VALORES','PAS_VISTO')
oView:AddGrid("G42_ITENS",oStrG42,"G42_ITENS")
oView:AddIncrementField("G42_ITENS","G42_ID")
oView:SetOwnerView('G42_ITENS','VISTO_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_SEGURO',STR0045) //'Seguro'12
oView:CreateHorizontalBox('SEGURO_CONTENT',100,,,'PASTAS_VALORES','PAS_SEGURO')
oView:AddGrid("G41_ITENS",oStrG41,"G41_ITENS")
oView:AddIncrementField("G41_ITENS","G41_ID")
oView:SetOwnerView('G41_ITENS','SEGURO_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_TOUR',STR0044) //'Tour'13
oView:CreateHorizontalBox('TOUR_CONTENT',100,,,'PASTAS_VALORES','PAS_TOUR')
oView:AddGrid("G40_ITENS",oStrG40,"G40_ITENS")
oView:AddIncrementField("G40_ITENS","G40_ID")
oView:SetOwnerView('G40_ITENS','TOUR_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_PACOTE',STR0043) //'Pacote'14
oView:CreateHorizontalBox('PACOTE_CONTENT',100,,,'PASTAS_VALORES','PAS_PACOTE')
oView:AddGrid("G3Z_ITENS",oStrG3Z,"G3Z_ITENS")
oView:AddIncrementField("G3Z_ITENS","G3Z_ID")
oView:SetOwnerView('G3Z_ITENS','PACOTE_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_OUTROS',STR0047) //'Outros'15
oView:CreateHorizontalBox('OUTROS_CONTENT',100,,,'PASTAS_VALORES','PAS_OUTROS')
oView:AddGrid("G43_ITENS",oStrG43,"G43_ITENS")
oView:AddIncrementField("G43_ITENS","G43_ID")
oView:SetOwnerView('G43_ITENS','OUTROS_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_REEMB',STR0078) //"Reembolso"16
oView:CreateHorizontalBox('REEMB_CONTENT',100,,,'PASTAS_VALORES','PAS_REEMB')
oView:AddGrid("G4E_ITENS",oStrG4E,"G4E_ITENS")
oView:SetOwnerView('G4E_ITENS','REEMB_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_TARIFAS',STR0048) //'Tarifas'17
oView:CreateHorizontalBox('TARIFAS_HOR',100,,,'PASTAS_VALORES','PAS_TARIFAS')
oView:CreateVerticalBox('TARIFAS_CONTENT',60,'TARIFAS_HOR',.F.,'PASTAS_VALORES','PAS_TARIFAS')
oView:CreateVerticalBox('COTADAS_CONTENT',40,'TARIFAS_HOR',.F.,'PASTAS_VALORES','PAS_TARIFAS')

oView:AddGrid("G44_ITENS",oStrG44,"G44_ITENS")
oView:EnableTitleView("G44_ITENS",STR0072) //'Tarifas do Item de Venda'
oView:SetOwnerView('G44_ITENS','TARIFAS_CONTENT')

oView:AddGrid("G45_ITENS",oStrG45,"G45_ITENS")
oView:EnableTitleView("G45_ITENS",STR0073) //'Tarifas Cotadas'
oView:AddIncrementField("G45_ITENS","G45_SEQ")
oView:SetOwnerView('G45_ITENS','COTADAS_CONTENT')

oView:AddSheet('PASTAS_VALORES','PAS_TAXAS',STR0054) //'Taxas'18
oView:CreateVerticalBox('TAXAS_CONTENT',80,,,'PASTAS_VALORES','PAS_TAXAS')
oView:AddGrid("G46_ITENS",oStrG46,"G46_ITENS")
oView:AddIncrementField("G46_ITENS","G46_SEQTAX")
oView:SetOwnerView('G46_ITENS','TAXAS_CONTENT')

oView:CreateVerticalBox('TAXAS_TOTAL_CONTENT',20,,,'PASTAS_VALORES','PAS_TAXAS')
oView:AddOtherObject("TOTALTAXAS", {|oPanel| Tur034Taxas(oPanel) })
oView:SetOwnerView("TOTALTAXAS"	,"TAXAS_TOTAL_CONTENT")

oView:AddSheet('PASTAS_VALORES','PAS_EXTRAS',STR0049) //'Extras'19
oView:CreateVerticalBox('EXTRAS_CONTENT',80,,,'PASTAS_VALORES','PAS_EXTRAS')
oView:AddGrid("G47_ITENS",oStrG47,"G47_ITENS")
oView:AddIncrementField("G47_ITENS","G47_SEQ")
oView:SetOwnerView('G47_ITENS','EXTRAS_CONTENT')

oView:CreateVerticalBox('EXTRAS_TOTAL_CONTENT',20,,,'PASTAS_VALORES','PAS_EXTRAS')
oView:AddOtherObject("TOTALEXTRAS", {|oPanel| Tur034Extras(oPanel) })
oView:SetOwnerView("TOTALEXTRAS"	,"EXTRAS_TOTAL_CONTENT")

oView:AddSheet('PASTAS_VALORES','PAS_IMPOSTOS',STR0050) //'Impostos'20
oView:CreateHorizontalBox('IMPOSTOS_CONTENT',100,,,'PASTAS_VALORES','PAS_IMPOSTOS')
oView:AddGrid("G49_ITENS",oStrG49,"G49_ITENS")
oView:AddIncrementField("G49_ITENS","G49_SEQ")
oView:SetOwnerView('G49_ITENS','IMPOSTOS_CONTENT')

oView:AddSheet('PASTAS_VALORES','PASTAS_ACORDFOR',STR0052) //'Acord. Fornec.'21
oView:CreateHorizontalBox('ACORDFOR_CONTENT',100,,,'PASTAS_VALORES','PASTAS_ACORDFOR')
oView:AddGrid("G48B_ITENS",oStrG48B,"G48B_ITENS")
oView:SetOwnerView('G48B_ITENS','ACORDFOR_CONTENT')

oView:CreateHorizontalBox('INFADICPASS_CONTENT',50,,,'PASTAS_DOCRES','PASTA_PASSAGEIRO')
oView:CreateFolder('PASTA_INFADIC','INFADICPASS_CONTENT')
oView:AddSheet('PASTA_INFADIC','PAS_INFADIC',STR0065) //'Informacoes Adicionais'22

oView:CreateHorizontalBox('FORMINFADIC_CONTENT',100,,,'PASTA_INFADIC','PAS_INFADIC')
oView:AddGrid("G4B_ITENS",oStrG4B,"G4B_ITENS")
oView:SetOwnerView("G4B_ITENS"	,"FORMINFADIC_CONTENT")

oView:AddSheet('PASTAS_DOCRES','PASTA_RATEIO',STR0034) //'Rateio'23
oView:CreateHorizontalBox('RATEIO_CONTENT',25,,,'PASTAS_DOCRES','PASTA_RATEIO')

//-- Adiciona campos da entidade adicional
oStrEntid:AddField("G3E_CODIGO"     ,;	// [01]  C   Nome do Campo
		           "01"             ,;	// [02]  C   Ordem
		           STR0066          ,;	// [03]  C   Titulo do campo		// "Ent. Adicional"
		           STR0066          ,;	// [04]  C   Descricao do campo		// "Ent. Adicional"
		           {STR0241, "", ""},;	// [05]  A   Array com Help			// "Informe o Código de Entidade Adicional do Cliente."
		           "C"              ,;	// [06]  C   Tipo do campo
		           "@!"             ,;	// [07]  C   Picture
		           NIL              ,;	// [08]  B   Bloco de Picture Var
		           "G3FCLI"         ,;	// [09]  C   Consulta F3
		           .T.              ,;	// [10]  L   Indica se o campo é alteravel
		           NIL              ,;	// [11]  C   Pasta do campo
		           NIL              ,;	// [12]  C   Agrupamento do campo
		           NIL              ,;	// [13]  A   Lista de valores permitido do campo (Combo)
		           NIL              ,;	// [14]  N   Tamanho maximo da maior opção do combo
		           NIL              ,;	// [15]  C   Inicializador de Browse
		           .T.              ,;	// [16]  L   Indica se o campo é virtual
		           NIL              ,;	// [17]  C   Picture Variavel
		           .F.)	                // [18]  L   Indica pulo de linha após o campo

oStrEntid:AddField("G3E_DESCR",;	// [01]  C   Nome do Campo
		           "02"       ,;	// [02]  C   Ordem
		           STR0067    ,;	// [03]  C   Titulo do campo		// "Descrição"
		           STR0067    ,;	// [04]  C   Descricao do campo		// "Descrição"
		           {}         ,;	// [05]  A   Array com Help
		           "C"        ,;	// [06]  C   Tipo do campo
		           "@!"       ,;	// [07]  C   Picture
		           NIL        ,;	// [08]  B   Bloco de Picture Var
		           NIL        ,;	// [09]  C   Consulta F3
		           .F.        ,;	// [10]  L   Indica se o campo é alteravel
		           NIL        ,;	// [11]  C   Pasta do campo
		           NIL        ,;	// [12]  C   Agrupamento do campo
		           NIL        ,;	// [13]  A   Lista de valores permitido do campo (Combo)
		           NIL        ,;	// [14]  N   Tamanho maximo da maior opção do combo
		           NIL        ,;	// [15]  C   Inicializador de Browse
		           .T.        ,;	// [16]  L   Indica se o campo é virtual
		           NIL        ,;	// [17]  C   Picture Variavel
		           .F.)	            // [18]  L   Indica pulo de linha após o campo
 
oView:AddField('CPOSRATEIO',oStrEntid,'ENTIDADE')
oView:SetOwnerView("CPOSRATEIO"	,"RATEIO_CONTENT")

oView:CreateHorizontalBox('RATEIO_GRID',75,,,'PASTAS_DOCRES','PASTA_RATEIO')
oView:AddGrid("G4A_ITENS",oStrG4A,"G4A_ITENS")
oView:SetOwnerView('G4A_ITENS','RATEIO_GRID')

oView:AddSheet('PASTAS_DOCRES','PASTA_ACORDOCLI',STR0035) //'Acordo de Clientes'24
oView:CreateHorizontalBox('ACORDOCLI_CONTENT',100,,,'PASTAS_DOCRES','PASTA_ACORDOCLI')
oView:AddGrid("G48A_ITENS",oStrG48A,"G48A_ITENS")
oView:SetOwnerView('G48A_ITENS','ACORDOCLI_CONTENT')

oView:AddSheet('PASTAS_DOCRES','PASTA_FINANCEIRO',STR0093) //"Financeiro"25
oView:CreateHorizontalBox('FINANCEIRO_CONTENT_HOR',100,,,'PASTAS_DOCRES','PASTA_FINANCEIRO')
oView:CreateVerticalBox('FINANCEIRO_CONTENT',80,'FINANCEIRO_CONTENT_HOR',.F.,'PASTAS_DOCRES','PASTA_FINANCEIRO')
oView:CreateVerticalBox('FINANCEIRO_TOTAIS',20,'FINANCEIRO_CONTENT_HOR',.F.,'PASTAS_DOCRES','PASTA_FINANCEIRO')
oView:AddOtherObject("TOTAL_IF", {|oPanel| Tur034IFTot(oPanel) })
oView:SetOwnerView("TOTAL_IF"	,"FINANCEIRO_TOTAIS")

oView:CreateFolder('SUBPASTA_FINANCEIRO','FINANCEIRO_CONTENT')

oView:AddSheet('SUBPASTA_FINANCEIRO','SUBPASTA_G9K',STR0149) //"28 "Demonstrativo"
oView:CreateHorizontalBox('SUBPASTA_G9K_HOR',100,,,'SUBPASTA_FINANCEIRO','SUBPASTA_G9K')

oView:CreateVerticalBox('CONDPAG_CLI_CONTENT',50,'SUBPASTA_G9K_HOR',.F.,'SUBPASTA_FINANCEIRO','SUBPASTA_G9K')
oView:AddGrid("G9KA_ITENS",oStrG9KA,"G9KA_ITENS")
oView:SetOwnerView('G9KA_ITENS','CONDPAG_CLI_CONTENT')
oView:EnableTitleView("G9KA_ITENS",STR0150) //"Resumo Cliente"

oView:CreateVerticalBox('CONDPAG_FOR_CONTENT',50,'SUBPASTA_G9K_HOR',.F.,'SUBPASTA_FINANCEIRO','SUBPASTA_G9K')
oView:AddGrid("G9KB_ITENS",oStrG9KB,"G9KB_ITENS")
oView:SetOwnerView('G9KB_ITENS','CONDPAG_FOR_CONTENT')
oView:EnableTitleView("G9KB_ITENS",STR0151) //"Resumo Fornecedor"

oView:AddSheet('SUBPASTA_FINANCEIRO','SUBPASTA_G4CA',STR0097) //"Itens de Cliente" 26
oView:CreateHorizontalBox('SUBPASTA_G4CA_CONTENT',100,,,'SUBPASTA_FINANCEIRO','SUBPASTA_G4CA')
oView:AddGrid("G4CA_ITENS",oStrG4CA,"G4CA_ITENS")
oView:SetOwnerView('G4CA_ITENS','SUBPASTA_G4CA_CONTENT')

oView:AddSheet('SUBPASTA_FINANCEIRO','SUBPASTA_G4CB',STR0096) //"Itens de Fornecedor" 27
oView:CreateHorizontalBox('SUBPASTA_G4CB_CONTENT',100,,,'SUBPASTA_FINANCEIRO','SUBPASTA_G4CB')
oView:AddGrid("G4CB_ITENS",oStrG4CB,"G4CB_ITENS")
oView:SetOwnerView('G4CB_ITENS','SUBPASTA_G4CB_CONTENT')

oView:AddSheet('SUBPASTA_FINANCEIRO','SUBPASTA_G4D',"Dados do Cartão") //"Itens de Cliente" 26
oView:CreateHorizontalBox('SUBPASTA_G4D_CONTENT',100,,,'SUBPASTA_FINANCEIRO','SUBPASTA_G4D')
oView:AddGrid("G4D_ITENS",oStrG4D,"G4D_ITENS")
oView:AddIncrementField("G4D_ITENS","G4D_SEQ")
oView:SetOwnerView('G4D_ITENS','SUBPASTA_G4D_CONTENT')


oView:bVldFolder := {|cPasta,nOrigem,nDestino| TURA34VldPastas(cPasta,nOrigem,nDestino) }

If !( FwIsInCallStack( 'TA39CAlFOP' ) )
	oView:AddUserButton( STR0031, 'CLIPS', {|| TURA34Next( !FwIsInCallStack( 'TA39AltFOP' )  )  },,VK_F10,{MODEL_OPERATION_INSERT ,MODEL_OPERATION_UPDATE} ) //'Aplicar Acordos'
EndIf

If !( FwIsInCallStack( 'TA39AltFOP' ) .Or. FwIsInCallStack( 'TA39CAlFOP' ) ) 

oView:AddUserButton( STR0108, 'CLIPS', {|| Tur034Adic()     },,,{MODEL_OPERATION_INSERT ,MODEL_OPERATION_UPDATE} ) //"Documento Adicional"
oView:AddUserButton( STR0112, 'CLIPS', {|| Tur034Canc()     },,,{MODEL_OPERATION_INSERT ,MODEL_OPERATION_UPDATE} ) //"Cancelar Item"
oView:AddUserButton( STR0119, 'CLIPS', {|| Tur034Canc(.T.)  },,,{MODEL_OPERATION_INSERT ,MODEL_OPERATION_UPDATE} ) //"Estornar Cancelamento"
oView:AddUserButton( STR0169, 'CLIPS', {|| TURR004(oModel, oView)  },,,{MODEL_OPERATION_VIEW} ) //"Impressão"
oView:AddUserButton( STR0188, 'CLIPS', {|| TURXACMN(oModel)  },,,{MODEL_OPERATION_UPDATE} ) //"Geração de Acerto"

EndIf
oView:SetViewProperty("G3Q_ITENS","CHANGELINE",{{|oVw,cId| Tura34ChgFld()}})
oView:SetProgressBar(.T.)

Return(oView)


//------------------------------------------------------------------------------
/*/{Protheus.doc} TURA34HierAces
	Retorna a hierarquia de acesso do
	usuario logado

@param		Nenhum
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function TURA34HierAces(cCodUsr,aDadosUsr)
Local aAreaBkp := GetArea()
Local cAliasUsr:= GetNextAlias()

aDadosUsr := {"","","",""}

BeginSql Alias cAliasUsr
	SELECT
		SA3.A3_COD, G3H.G3H_CODAGE, G3H.G3H_NOMEAG, G3H.G3H_TPATCO, G3H.G3H_TPATEV, G3H.G3H_TPATLZ
	FROM
		%table:SA3% SA3, %table:G3H% G3H
	WHERE
		SA3.A3_FILIAL = %xFilial:SA3% AND SA3.%NotDel% AND
		SA3.A3_CODUSR = %Exp:cCodUsr% AND
		G3H.G3H_FILIAL = %xFilial:G3H% AND G3H.%NotDel% AND
		G3H.G3H_CODVEN = SA3.A3_COD
EndSql

If (cAliasUsr)->(!Eof())
	aDadosUsr[1] := (cAliasUsr)->A3_COD
	aDadosUsr[2] := (cAliasUsr)->G3H_CODAGE
	If nSegmento == SEG_CORPORATIVO
		aDadosUsr[3] := (cAliasUsr)->G3H_TPATCO
	ElseIf nSegmento == SEG_EVENTO
		aDadosUsr[3] := (cAliasUsr)->G3H_TPATEV
	ElseIf nSegmento == SEG_LAZER
		aDadosUsr[3] := (cAliasUsr)->G3H_TPATLZ
	EndIf
	aDadosUsr[4] := (cAliasUsr)->G3H_NOMEAG
EndIf

(cAliasUsr)->(dbCloseArea())

RestArea(aAreaBkp)

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} TURA34Seq
	Retorna a sequencia do RV pela base ANO e SEGMENTO

@param		Nenhum
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function TURA34Seq()
Local cSequencia	:= ""
Local cAno 		:= AllTrim(Str(Year(dDataBase)))
Local cSegmento	:= AllTrim(Str(nSegmento))

cSequencia := GetSXENum("G3P","G3P_SEQUEN", RetSqlName("G3P")+cAno+cSegmento)

Return(cSequencia)

//------------------------------------------------------------------------------
/*/{Protheus.doc} InitDados
	Inicializa os dados na inclusao

@param		Nenhum
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function InitDados(oModel)

Local cSequencia	:= ""
Local nIV       	:= 0
Local oModelG3Q	:= oModel:GetModel('G3Q_ITENS')
Local nX			:= 0
Local nLinAtu		:= 0

//ZERA VARIAVEIS STATICAS DE CADA RV
aModelsIV := {}
lWhenUnid := .T.
aDocumento:= {}

If oModel:GetOperation() == MODEL_OPERATION_INSERT

	oModelG3Q:DelAllLine()

	cSequencia := TURA34Seq()

	oModel:GetModel('G3P_FIELDS'):SetValue('G3P_EMISS'		,dDataBase)
	oModel:GetModel('G3P_FIELDS'):SetValue('G3P_SEGNEG'		,AllTrim(Str(nSegmento)))
	oModel:GetModel('G3P_FIELDS'):SetValue('G3P_ANO'		,AllTrim(Str(Year(dDataBase))))
	oModel:GetModel('G3P_FIELDS'):SetValue('G3P_SEQUEN'		,cSequencia)
	oModel:GetModel('G3P_FIELDS'):SetValue('G3P_NUMID'		,SubStr(AllTrim(Str(Year(dDataBase))),3,2)+SubStr(cSequencia,1,3)+SubStr(cSequencia,4,4)+AllTrim(Str(nSegmento)))

EndIf

If !IsBlind()
	If oModelG3Q:Length() > 0
		oModelG3Q:GoLine(1)
	EndIf
	Tura34ChgFld()
EndIf

oModel:GetModel('G3R_ITENS'):SetNoInsertLine(.T.)
oModel:GetModel('G3R_ITENS'):SetNoDeleteLine(.T.)

oModelG3Q:SetNoDeleteLine(oModel:GetOperation() <> MODEL_OPERATION_INSERT)

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34Trig
	Funcao de gatilhos para as diversas regras do sistema

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura34Trig(cDominio,cContDom)
Local xRetorno      := Nil
Local oModel        := FwModelActive()
Local oView         := Nil
Local aAreaBkp      := GetArea()
Local nIV           := 0
Local nPX			:= 0
Local nItens        := 0
Local nValor        := 0
Local nItemAtual    := 0
Local nPos          := 0
Local cDocOrig      := ""
Local cBasTar		:= ""
Local lReemissao    := .F.
Local lDocAdic		:= .F.
Local nX			:= 0
Local aSaveLines	:= {}
Local cAux			:= {}
Local nQtdeDias		:= 0
Local nQtdeProd		:= 0
Local nTxCambCli	:= 0	
Local nTxCambFor	:= 0


Local aCopied		:= {}

Local cTpNoTrig		:= ""

Local oModelG3Q		:= oModel:GetModel( 'G3Q_ITENS' )
Local oModelG3R		:= oModel:GetModel( 'G3R_ITENS' )
Local oModelG4CA    := oModel:GetModel( 'G4CA_ITENS' )

Local lCanUpdG3Q	:= !( oModelG3Q:CanUpdateLine() )
Local lCanUpdG3R	:= !( oModelG3R:CanUpdateLine() )

If !IsBlind()
	oView := FwViewActive()
	
	If ValType( oView ) <> 'O' .Or. oView:GetModel():GetId() <> 'TURA034'
		oView := Nil
	EndIf

EndIf		

oModelG3Q:SetNoUpdateLine( .F. )
oModelG3R:SetNoUpdateLine( .F. )

If cDominio == "G3Q_OPERAC"
	If Empty(FwFldGet("G3Q_CLIENT"))
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_CLIENT"	,FwFldGet("G3P_CLIENT"))
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_LOJA"	,FwFldGet("G3P_LOJA"))
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_POSTO"	,FwFldGet("G3P_POSTO"))
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_FILPST"	,FwFldGet("G3P_FILPST"))
	EndIf
	oModel:GetModel("G3Q_ITENS"):LoadValue("G3Q_TPDOC"	,' ')
	
	//O destino financeiro padrão para reembolso é 2-Agencia
	If oModelG3Q:GetValue("G3Q_OPERAC") == "2" .And. Empty(oModel:GetModel("G4E_ITENS"):GetValue("G4E_DESTFN"))
		oModel:GetModel("G4E_ITENS"):LoadValue("G4E_DESTFN", "2")
	EndIf

ElseIf cDominio == "G4E_TREEMB"
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_TARIFA",FwFldGet("G4E_TREEMB"))
	xRetorno := &(ReadVar())

ElseIf cDominio == "G4E_TXREEM"
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_TAXA",FwFldGet("G4E_TXREEM"))
	xRetorno := &(ReadVar())

ElseIf cDominio == "G4E_EXREEM"
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_EXTRAS",FwFldGet("G4E_EXREEM"))
	xRetorno := &(ReadVar())

ElseIf cDominio == "G4E_ESTDU"
	xRetorno := &(ReadVar())
	
	oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_VLRSER",T34VlrSer(,1))
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_VLRSER",T34VlrSer(,2))

ElseIf cDominio == "G3Q_SOLIC" .And. cContDom  == "G4C_SOLIC" .And. oModel:GetOperation() == MODEL_OPERATION_UPDATE .And. !oModel:GetModel('G3Q_ITENS'):IsInserted() .And. !oModel:GetModel('G3Q_ITENS'):IsDeleted()

	If !oModelG4CA:IsEmpty()
		// atualizar o solicitante dos itens financeiros do cliente
		For nX := 1 To oModelG4CA:Length()
			oModelG4CA:GoLine(nX)
			oModelG4CA:SetValue("G4C_SOLIC", oModelG3Q:GetValue('G3Q_SOLIC'))
		Next nX
		oModelG4CA:GoLine(1)
		oView:GetViewObj("G4CA_ITENS")[3]:Refresh(.T.,.F.)
	EndIf

ElseIf cDominio == "G3Q_DOCORI" .And. !IsInCallStack('TURA048') .And. !IsInCallStack('TURI034') 

	cTpNoTrig := "1|2"
	//Não dispara os gatilhos do documento original, quando a operação for Emissão e os tipos de doc. forem "1" - Voucher e "2" - Bilhete
	If !( oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_OPERAC") == "1" .And. oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPDOC") $ cTpNoTrig )  
	
		lDocAdic	:= 	( FwFldGet("G3Q_OPERAC") $ '1|3' .And. FwFldGet("G3Q_TPDOC") $ '7|8'  ) .Or. ; //7 - EMD / 8 - MCO
						( FwFldGet("G3Q_OPERAC") == '1' .And. FwFldGet("G3Q_TPDOC") == '5'  ) /*.Or. ; // 5 - ADM
						( FwFldGet("G3Q_OPERAC") == '2' .And. FwFldGet("G3Q_TPDOC") == '6'  )  // 6 - ACM */

		If lDocAdic
			T34CpDocAd( oModel, FwFldGet("G3Q_OPERAC") )
		Else	
			//1o. Preeche os campos do IV de reembolso
			dbSelectArea("G3Q")
			G3Q->(dbSetOrder(2))
			If G3Q->(dbSeek(xFilial("G3Q")+FwFldGet("G3Q_DOCORI")+FwFldGet("G3P_NUMID")))
				While G3Q->(!Eof()) .And. G3Q->G3Q_STATUS $ '3|4' .And. G3Q->G3Q_DOC == FwFldGet("G3Q_DOCORI")
					G3Q->(dbSkip())
				EndDo
			
				lReemissao := FwFldGet("G3Q_OPERAC") == "3" .And. Posicione("SBM",1,xFilial("SBM")+G3Q->G3Q_GRPPRD,"BM_TPSEGP") == "1"

				If lReemissao .Or. (FwFldGet("G3Q_OPERAC") <> "3" .And. G3Q->G3Q_NUMID == FwFldGet("G3P_NUMID")) .OR. (FwFldGet("G3Q_OPERAC")=='1' .AND. FwFldGet("G3Q_TPDOC") <> '5')
					
					If (!FwFldGet("G3Q_OPERAC")=='1' .AND. FwFldGet("G3Q_TPDOC") <> '5' .AND. FwFldGet("G3Q_TPDOC") <> '6')
						oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TPDOC"	,G3Q->G3Q_TPDOC)
					EndIf	
				
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_EMISS"	,dDataBase)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_CONJUG"	,G3Q->G3Q_CONJUG)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_CLIENT"	,G3Q->G3Q_CLIENT)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_LOJA"	,G3Q->G3Q_LOJA)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_EXIGCO"	,G3Q->G3Q_EXIGCO)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_DESTIN"	,G3Q->G3Q_DESTIN)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_POSTO"	,G3Q->G3Q_POSTO)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_FILPST"	,G3Q->G3Q_FILPST)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_INFFAT"	,G3Q->G3Q_INFFAT)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_OBSFAT", G3Q->G3Q_OBSFAT)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_PROD"	,G3Q->G3Q_PROD)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_FORMPG"	,G3Q->G3Q_FORMPG)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_EXIGCO"	,G3Q->G3Q_EXIGCO)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_MOEDCL"	,G3Q->G3Q_MOEDCL)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TPEMIS"	,G3Q->G3Q_TPEMIS)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_CONTAC", G3Q->G3Q_CONTAC)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_CCUSTO", G3Q->G3Q_CCUSTO)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_ITEMCO", G3Q->G3Q_ITEMCO)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_SOLIC" , G3Q->G3Q_SOLIC )
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_NOMESO", G3Q->G3Q_NOMESO)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_DTSOLI", G3Q->G3Q_DTSOLI)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_IDREF",  G3Q->G3Q_NUMID)					
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_ITEREF", G3Q->G3Q_IDITEM)
					oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_SEQREF", G3Q->G3Q_NUMSEQ)
			
					//2o. Documento de Reserva original
					dbSelectArea("G3R")
				
					G3R->(dbSetOrder(1))
				
					If G3R->(dbSeek(xFilial("G3R")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ) ))
				
						If(FwFldGet("G3Q_OPERAC")=='1' .AND. FwFldGet("G3Q_TPDOC") == '5')
							oModel:GetModel("G3R_ITENS"):SetValue("G3R_TPDOC"	,'5')
						Else
							oModel:GetModel("G3R_ITENS"):SetValue("G3R_TPDOC"	,G3R->G3R_TPDOC)
						EndIf
				
						oModel:GetModel("G3R_ITENS"):SetValue("G3R_FORNEC"	,G3R->G3R_FORNEC)
						oModel:GetModel("G3R_ITENS"):SetValue("G3R_LOJA"		,G3R->G3R_LOJA)
						oModel:GetModel("G3R_ITENS"):SetValue("G3R_PCC"		,FwFldGet("G3P_PCC"))
						oModel:GetModel("G3R_ITENS"):SetValue("G3R_AGEMIS"	,FwFldGet("G3P_AGENT"))
						oModel:GetModel("G3R_ITENS"):SetValue("G3R_NOMAE"	,FwFldGet("G3P_NOMEAG"))
						oModel:GetModel("G3R_ITENS"):SetValue("G3R_AGRESE"	,G3R->G3R_AGRESE)
						oModel:GetModel("G3R_ITENS"):SetValue("G3R_FORREP"	,G3R->G3R_FORREP)
						oModel:GetModel("G3R_ITENS"):SetValue("G3R_LOJREP"	,G3R->G3R_LOJREP)
						oModel:GetModel("G3R_ITENS"):SetValue("G3R_MOEDA"	,G3R->G3R_MOEDA)
						oModel:GetModel("G3R_ITENS"):SetValue("G3R_DETPAX"	,G3R->G3R_DETPAX)
						If G3R_DETPAX == "2"
							oModel:GetModel("G3R_ITENS"):SetValue("G3R_QTDPAX"	,G3R->G3R_QTDPAX)
						EndIf
						oModel:GetModel("G3R_ITENS"):LoadValue("G3R_MOEDA"	,G3R->G3R_MOEDA)
					EndIf
			
					If !lReemissao
					
						//Busca as tarifas de origem								
						dbSelectArea("G44")
						G44->(dbSetOrder(1))
						If G44->(dbSeek(xFilial("G44")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ) ))
							oModel:GetModel("G4E_ITENS"):LoadValue("G4E_TPTAR"	,G44->G44_TPTAR)
							oModel:GetModel("G4E_ITENS"):LoadValue("G4E_MOEDFO"	,G44->G44_MOEDFO)
							oModel:GetModel("G4E_ITENS"):LoadValue("G4E_TXCAMB"	,G44->G44_TXCAMB)
							oModel:GetModel("G4E_ITENS"):LoadValue("G4E_TARPAG"	,G44->G44_TARBAS)
							oModel:GetModel("G4E_ITENS"):LoadValue("G4E_MOEDA"	,G3R->G3R_MOEDA)
							oModel:GetModel("G4E_ITENS"):LoadValue("G4E_TPGINT"	,G44->G44_APLICA)
						EndIf
				
				
						//Busca as taxas de origem
						nValor := 0
						
						dbSelectArea("G46")
						
						G46->(dbSetOrder(1))
						
						G46->(dbSeek(xFilial("G46")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ) ))
						
						While G46->(!Eof()) .And. G46->(G46_FILIAL+G46_NUMID+G46_IDITEM+G46_NUMSEQ) == xFilial("G46")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ)
							nValor += G46->G46_VLTAXA
							G46->(dbSkip())
						EndDo
						
						oModel:GetModel("G4E_ITENS"):LoadValue("G4E_TXPG"	,nValor)
				
						//Busca os Extras de origem
						nValor := 0
						
						dbSelectArea("G47")
						
						G47->(dbSetOrder(1))
						
						G47->(dbSeek(xFilial("G47")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ) ))
						
						While G47->(!Eof()) .And. G47->(G47_FILIAL+G47_NUMID+G47_IDITEM+G47_NUMSEQ) == xFilial("G47")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ)
							nValor += G47->G47_TOTAL
							G47->(dbSkip())
						EndDo
						
						oModel:GetModel("G4E_ITENS"):LoadValue("G4E_EXTPG"	,nValor)
					
					EndIf
					
					//Busca os passageiros
					For nItens := 1 To oModel:GetModel("G3S_ITENS"):Length()
						oModel:GetModel("G3S_ITENS"):GoLine(nItens)
						
						If !oModel:GetModel("G3S_ITENS"):IsDeleted()
							oModel:GetModel("G3S_ITENS"):DeleteLine()
						EndIf
					
					Next nItens
			
					oModel:GetModel("G3S_ITENS")
					
					dbSelectArea("G3S")
					
					G3S->(dbSetOrder(1))
					G3S->(dbSeek(xFilial("G3S")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ) ))
					
					While G3S->(!Eof()) .And. G3S->(G3S_FILIAL+G3S_NUMID+G3S_IDITEM+G3S_NUMSEQ) == xFilial("G3S")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ)
					
						If ( Empty(G3S->G3S_CONINU) ) 
						
							nIV := oModel:GetModel("G3S_ITENS"):AddLine()
								
							oModel:GetModel("G3S_ITENS"):GoLine(nIV)
							oModel:GetModel("G3S_ITENS"):SetValue("G3S_CODPAX"	,G3S->G3S_CODPAX)
							
							If !Empty(G3S->G3S_CONTAT)
								oModel:GetModel("G3S_ITENS"):SetValue("G3S_CONTAT"	,G3S->G3S_CONTAT)
							Endif
		
							If oModel:GetModel("G3R_ITENS"):GetValue("G3R_DETPAX") == "2"
							
								oModel:GetModel("G3S_ITENS"):LoadValue("G3S_TPPAX"	,"1")
								oModel:GetModel("G3S_ITENS"):LoadValue("G3S_TRATAM"	,"1")
								oModel:GetModel("G3S_ITENS"):LoadValue("G3S_PRINOM"	,AllTrim(FwFldGet("G3P_DESCRI")))
								oModel:GetModel("G3S_ITENS"):LoadValue("G3S_NOMINV"	,AllTrim(FwFldGet("G3P_DESCRI")))
								oModel:GetModel("G3S_ITENS"):LoadValue("G3S_NOME"	,AllTrim(FwFldGet("G3P_DESCRI")))
							
								Tur034InfA()
							
							Else
		
								oModel:GetModel("G3S_ITENS"):SetValue("G3S_TPPAX"	,G3S->G3S_TPPAX)
								oModel:GetModel("G3S_ITENS"):SetValue("G3S_TRATAM"	,G3S->G3S_TRATAM)
								oModel:GetModel("G3S_ITENS"):SetValue("G3S_PRINOM"	,G3S->G3S_PRINOM)
								oModel:GetModel("G3S_ITENS"):SetValue("G3S_ULTNOM"	,G3S->G3S_ULTNOM)
								oModel:GetModel("G3S_ITENS"):SetValue("G3S_NOME"	,G3S->G3S_NOME)
							
							EndIf
							
							oModel:GetModel("G3S_ITENS"):SetValue("G3S_NOMINV"	,G3S->G3S_NOMINV)
							oModel:GetModel("G3S_ITENS"):SetValue("G3S_MATRIC"	,G3S->G3S_MATRIC)
							oModel:GetModel("G3S_ITENS"):SetValue("G3S_SEXO"	,G3S->G3S_SEXO)
							oModel:GetModel("G3S_ITENS"):SetValue("G3S_NACION"	,G3S->G3S_NACION)
							oModel:GetModel("G3S_ITENS"):SetValue("G3S_DTNASC"	,G3S->G3S_DTNASC)
							oModel:GetModel("G3S_ITENS"):SetValue("G3S_EMAIL"	,G3S->G3S_EMAIL)
							oModel:GetModel("G3S_ITENS"):SetValue("G3S_CPF"		,G3S->G3S_CPF)
							oModel:GetModel("G3S_ITENS"):SetValue("G3S_RG"		,G3S->G3S_RG)
							oModel:GetModel("G3S_ITENS"):SetValue("G3S_VIP"		,G3S->G3S_VIP)
				
							
							oModel:GetModel("G4B_ITENS"):SetNoDeleteLine(.F.)
							oModel:GetModel("G4B_ITENS"):SetNoInsertLine(.F.)
							
							//Busca entidade adicional
							 
							For nItens := 1 To oModel:GetModel("G4B_ITENS"):Length()
						
								oModel:GetModel("G4B_ITENS"):GoLine(nItens)
						
								If !oModel:GetModel("G4B_ITENS"):IsDeleted()
									oModel:GetModel("G4B_ITENS"):DeleteLine()
								EndIf
						
							Next nItens
				
							G4B->(dbSetOrder(1))
						
							G4B->(dbSeek(xFilial("G4B")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ)+G3S->G3S_CODPAX))
				
							While G4B->(!Eof()) .And. G4B->(G4B_FILIAL+G4B_NUMID+G4B_IDITEM+G4B_NUMSEQ+G4B_CODPAX) == xFilial("G4B")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ)+G3S->G3S_CODPAX
								If Empty(G4B->G4B_CONINU)
									nPX := oModel:GetModel("G4B_ITENS"):AddLine()
									oModel:GetModel("G4B_ITENS"):GoLine(nPX)
									oModel:GetModel("G4B_ITENS"):SetValue("G4B_CLIENT"	,G4B->G4B_CLIENT)
									oModel:GetModel("G4B_ITENS"):SetValue("G4B_TPENT"	,G4B->G4B_TPENT )
									oModel:GetModel("G4B_ITENS"):SetValue("G4B_DESENT"	,G4B->G4B_DESENT)
									oModel:GetModel("G4B_ITENS"):SetValue("G4B_LOJA"	,G4B->G4B_LOJA  )
									oModel:GetModel("G4B_ITENS"):SetValue("G4B_ITEM"	,G4B->G4B_ITEM  )
									oModel:GetModel("G4B_ITENS"):SetValue("G4B_TITUL"	,G4B->G4B_TITUL )
								EndIf
								G4B->(dbSkip())
								
							EndDo
							
							oModel:GetModel("G4B_ITENS"):SetNoDeleteLine(.T.)
							oModel:GetModel("G4B_ITENS"):SetNoInsertLine(.T.)
							
									
						Endif
			
						G3S->(dbSkip())
						
					EndDo
			
					//Busca os rateios de origem				
					For nItens := 1 To oModel:GetModel("G4A_ITENS"):Length()
						oModel:GetModel("G4A_ITENS"):GoLine(nItens)
						
						If !oModel:GetModel("G4A_ITENS"):IsDeleted()
							oModel:GetModel("G4A_ITENS"):DeleteLine()
						EndIf
					
					Next nItens
									
					oModel:GetModel("G4A_ITENS")
					
					dbSelectArea("G4A")
					
					G4A->(dbSetOrder(1))
					If G4A->(dbSeek(xFilial("G4A")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ) ))
						oModel:GetModel("ENTIDADE"):SetValue("G3E_CODIGO", G4A->G4A_TPENT)
					
						While G4A->(!Eof()) .And. G4A->(G4A_FILIAL+G4A_NUMID+G4A_IDITEM+G4A_NUMSEQ) == xFilial("G4A")+G3Q->(G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ)
							
							If ( Empty(G4A->G4A_CONINU) )
								
							nIV := oModel:GetModel("G4A_ITENS"):AddLine()
							
							oModel:GetModel("G4A_ITENS"):GoLine(nIV)
							oModel:GetModel("G4A_ITENS"):SetValue("G4A_CLIENT"	,G4A->G4A_CLIENT)
							oModel:GetModel("G4A_ITENS"):SetValue("G4A_TPENT"	,G4A->G4A_TPENT)
							oModel:GetModel("G4A_ITENS"):SetValue("G4A_DESENT"	,G4A->G4A_DESENT)
							oModel:GetModel("G4A_ITENS"):SetValue("G4A_LOJA"	,G4A->G4A_LOJA)
							oModel:GetModel("G4A_ITENS"):SetValue("G4A_ITEM"	,G4A->G4A_ITEM)
							oModel:GetModel("G4A_ITENS"):SetValue("G4A_DESCIT"	,G4A->G4A_DESCIT)
							oModel:GetModel("G4A_ITENS"):SetValue("G4A_PERRAT"	,G4A->G4A_PERRAT)
				
							EndIf
							
							G4A->(dbSkip())
							
						EndDo
					EndIf
			
					//No Reembolso cópia dos DADOS DE CARTÃO - início
					If ( oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_OPERAC") == "2" )
						
						aCopied := TA034CpyData("G4D_ITENS",oModel)
						
						If ( Len(aCopied) > 0 )					
							TA034PstData(aCopied,"G4D_ITENS",oModel)
						Endif	
						
					Endif					
					//No Reembolso cópia dos DADOS DE CARTÃO - fim
		
					// se reemissão de AEREO copiar o dados do segmento				
					If lReemissao .And. Len(aCopied := TA034CpyData("G3T_ITENS", oModel)) > 0					
						TA034PstData(aCopied, "G3T_ITENS", oModel, .T.)
					Endif					
				EndIf
			EndIf
		EndIf
	EndIf

ElseIf AllTrim(cDominio) == "G3Q_ITENS"
	xRetorno := &(ReadVar())

	If FwFldGet("G3Q_OPERAC") != "4"
		//Atualiza os campos que nao sao preenchidos diretamente (gatilho de gatilho)
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_ACERTO"	,FwFldGet("G3Q_ACERTO"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_DESPOP"	,FwFldGet("G3Q_DESPOP"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_DTINC"	,FwFldGet("G3Q_DTINC"))
	
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_DESPRD"	,FwFldGet("G3Q_DESPRD"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_GRPPRD"	,FwFldGet("G3Q_GRPPRD"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_TPSEG"	,FwFldGet("G3Q_TPSEG"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_DESGRP"	,FwFldGet("G3Q_DESGRP"))
		If FwFldGet("G3P_FILPST") == xFilial('G3M')
			oModel:GetModel("G3R_ITENS"):SetValue("G3R_POSTOR"	,FwFldGet("G3P_POSTO"))
			oModel:GetModel("G3R_ITENS"):SetValue("G3R_PCC"		,FwFldGet("G3P_PCC"))
		Endif
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_DOC"		,FwFldGet("G3Q_DOC"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_AGEMIS"	,FwFldGet("G3P_AGENT"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_NOMAE"	,FwFldGet("G3P_NOMEAG"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_EMISS"	,FwFldGet("G3Q_EMISS"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_TPEMIS"	,FwFldGet("G3Q_TPEMIS"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_TPDOC"	,FwFldGet("G3Q_TPDOC"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_PROD"	,FwFldGet("G3Q_PROD"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_DESTIN"	,FwFldGet("G3Q_DESTIN"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_OPERAC" 	,FwFldGet("G3Q_OPERAC"))
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_CONJUG" 	,FwFldGet("G3Q_CONJUG"))
		
		If oModel:GetOperation() == MODEL_OPERATION_INSERT
			oModel:GetModel("G3R_ITENS"):SetValue("G3R_STATUS"	,"1")
		EndIf
	
		If Empty(oModel:GetModel("G3R_ITENS"):GetValue("G3R_DETPAX"))
			oModel:GetModel("G3R_ITENS"):SetValue("G3R_DETPAX","1")
		EndIf
	
		If Empty( FwFldGet("G3R_STATUS") )
			oModel:GetModel("G3R_ITENS"):SetValue("G3R_STATUS", CriaVar("G3R_STATUS") )
	 	EndIf
	
		If Empty( FwFldGet("G3R_NOSHOW") )
			oModel:GetModel("G3R_ITENS"):SetValue("G3R_NOSHOW", CriaVar("G3R_NOSHOW") )
	 	EndIf
	EndIf

ElseIf AllTrim(cDominio) == "G3S_CONTAT"
	dbSelectArea("SU5")
	SU5->(dbSetOrder(1))
	If SU5->(dbSeek(xFilial("SU5")+M->G3S_CONTAT ))
		If cContDom == "G3S_PRINOM"
			xRetorno := AllTrim(SubStr(SU5->U5_CONTAT,1,At(" ",SU5->U5_CONTAT)))
		ElseIf cContDom == "G3S_ULTNOM"
			xRetorno := AllTrim(SubStr(SU5->U5_CONTAT,At(" ",SU5->U5_CONTAT)))
		ElseIf cContDom == "G3S_NOME"
			xRetorno := AllTrim(SU5->U5_CONTAT)
		ElseIf cContDom == "G3S_SEXO"
			xRetorno := SU5->U5_SEXO
		ElseIf cContDom == "G3S_DTNASC"
			xRetorno := SU5->U5_NIVER
		ElseIf cContDom == "G3S_CPF"
			xRetorno := SU5->U5_CPF
		ElseIf cContDom == "G3S_RG"
			xRetorno := SU5->U5_RG
		ElseIf cContDom == "G3S_EMAIL"
			xRetorno := Lower(AllTrim(SU5->U5_EMAIL))
		EndIf
	EndIf
ElseIf AllTrim(cDominio) == "G3S_NOMINV"
	aSaveLines  := FWSaveRows()
	If oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "1"		//G3T-Aereo
		cAux := "G3T" 
	ElseIf	oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "2"		//G3U-Hotel		
		cAux := "G3U"
	ElseIf	oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "3"		//G3V-Carro		
		cAux := "G3V"	
	ElseIf	oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "4"		//G3W-Rodoviario	
		cAux := "G3W"	
	ElseIf	oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "5"		//G3Y-Cruzeiro 		
		cAux := "G3Y"	
	ElseIf	oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "6"		//G3X-Trem			
		cAux := "G3X"	
	ElseIf	oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "7"		//G42-Visto			
		cAux := "G42"	
	ElseIf	oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "8"		//G41-Seguro		
		cAux := "G41"	
	ElseIf	oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "9"		//G40-Tour			
		cAux := "G40"	
	ElseIf	oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "A"		//G3Z-Pacote		
		cAux := "G3Z"	
	ElseIf	oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG") == "B"		//G43-Outros		
		cAux := "G43"	
	Endif
	
	If !Empty(cAux)
		For nX := 1 to oModel:GetModel(cAux+"_ITENS"):Length()
			oModel:GetModel(cAux+"_ITENS"):GoLine(nX)
			If oModel:GetModel(cAux+"_ITENS"):GetValue(cAux+"_CODPAX") == FwFldGet("G3S_CODPAX") ///*!oModel:GetModel(cAux+"_ITENS"):IsDeleted() .and. */ 
				oModel:GetModel(cAux+"_ITENS"):SetValue(cAux+"_NOMPAX",M->G3S_NOMINV)
			Endif
		Next						
		FWRestRows(aSaveLines)
		
		If !IsBLind() .And. !IsInCallStack("TURA048")
			oView:GetViewObj(cAux+"_ITENS")[3]:Refresh(.T.,.F.)
		Endif
	Endif
	
	xRetorno := &(ReadVar())
	
	If Empty(oModel:GetValue("G3S_ITENS","G3S_PRINOM")) .AND. Empty(oModel:GetValue("G3S_ITENS","G3S_ULTNOM")) .AND. cContDom == 'G3S_NOMINV' 	
		
		M->G3S_NOMINV := STRTRAN(M->G3S_NOMINV,"/","|")
		If At( "|" , M->G3S_NOMINV) > 0 
			aAuxNome := StrToKarr(AllTrim(M->G3S_NOMINV) , '|')
		
			If Len(aAuxNome) > 1
				oModel:GetModel("G3S_ITENS"):LoadValue("G3S_ULTNOM"	,aAuxNome[1])
				oModel:GetModel("G3S_ITENS"):LoadValue("G3S_PRINOM"	,aAuxNome[2])
				oModel:GetModel("G3S_ITENS"):LoadValue("G3S_NOME"	,aAuxNome[2]+' '+aAuxNome[1])
				
			EndIf
		EndIf
	EndIf

ElseIf AllTrim(cDominio) == "G3Q_DOC"
	If !Empty(FwFldGet("G3Q_OPERAC")) .And. !Empty(FwFldGet("G3Q_TPDOC"))
		If FwFldGet("G3Q_OPERAC") $ "1|2|4" .And. FwFldGet("G3Q_TPDOC") $ "1"
			nPos := Ascan(aDocumento,{|x| x[1] == xFilial("G3P")+FwFldGet("G3P_NUMID")+FwFldGet("G3Q_IDITEM")+FwFldGet("G3Q_NUMSEQ")})
			If nPos > 0
				xRetorno := aDocumento[nPos][2]
			Else
				xRetorno := GetSXENum("G3Q","G3Q_DOC")
				aAdd(aDocumento,{xFilial("G3P")+FwFldGet("G3P_NUMID")+FwFldGet("G3Q_IDITEM")+FwFldGet("G3Q_NUMSEQ"), xRetorno})
			EndIf
		ElseIf FwFldGet("G3Q_TPDOC") $ "2|3"
			xRetorno := Space(TamSX3("G3Q_DOC")[1])
		ElseIf FwFldGet("G3Q_TPDOC") $ "1|4"
			xRetorno := GetSXENum("G3Q","G3Q_DOC")
		EndIf
	EndIf

ElseIf AllTrim(cDominio) == "G3R_MOEDA"

	xRetorno := FwFldGet("G3R_MOEDA")

	oModel:GetModel("G3R_ITENS"):SetValue("G3R_TXCAMB",Iif(FwFldGet("G3R_MOEDA") == "01",1,TURRecMoeda(FwFldGet("G3Q_EMISS"),FwFldGet("G3R_MOEDA"))))
	Ta034AMoed(oModel)

ElseIf AllTrim(cDominio) == "G3R_TXCAMB"

	xRetorno := FwFldGet("G3R_TXCAMB")

	Ta034AMoed(oModel)

ElseIf AllTrim(cDominio) == "G3Q_PROD"
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial("SB1")+M->G3Q_PROD ))
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TES",SB1->B1_TS)
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_TES",SB1->B1_TE)
	EndIf

	oModel:GetModel("G3R_ITENS"):SetValue("G3R_FORNEC",Space(TamSX3("G3R_FORNEC")[1]))
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_LOJA",Space(TamSX3("G3R_LOJA")[1]))
	If !IsBlind() .And. !IsInCallStack('TURA048')
		//oView:Refresh("G3R_ITENS") //Defeito da mudança para a primeira folder ao aplicar o Refresh()
		oView:GetViewObj("G3R_ITENS")[3]:Refresh(.T.,.F.)
	Endif
	xRetorno := &(ReadVar())

ElseIf AllTrim(cDominio) $ "G3R_FORNEC|G3R_LOJA"

		dbSelectArea("SA2")
		SA2->(dbSetOrder(1))
		If SA2->(dbSeek(xFilial("SA2")+FwFldGet("G3R_FORNEC")+FwFldGet("G3R_LOJA")) )
			
		oModel:GetModel('G3R_ITENS'):SetValue('G3R_NOME', SA2->A2_NOME)
		
		If FwFldGet("G3Q_OPERAC") <> "2"
			
			DbSelectArea("G4S")
			G4S->(DbSetOrder(1))
			If G4S->(DbSeek(xFilial("G4S")+FwFldGet("G3R_FORNEC")+FwFldGet("G3R_LOJA")))
			
			//Para cada segmento atualiza os campos especificos
			If FwFldGet("G3Q_TPSEG") $ "1" //Aereo
				For nItens := 1 To oModel:GetModel("G3T_ITENS"):Length()
					oModel:GetModel("G3T_ITENS"):GoLine(nItens)
					oModel:GetModel("G3T_ITENS"):SetValue("G3T_CODFOR"	,SA2->A2_COD)
					oModel:GetModel("G3T_ITENS"):SetValue("G3T_LOJAF"	,SA2->A2_LOJA)
					oModel:GetModel("G3T_ITENS"):SetValue("G3T_ABCIA"	,G4S->G4S_ABIATA)
					oModel:GetModel("G3T_ITENS"):SetValue("G3T_NOMFOR"	,SA2->A2_NOME)
				Next nItens

			ElseIf FwFldGet("G3Q_TPSEG") $ "2" //Hotel
				For nItens := 1 To oModel:GetModel("G3U_ITENS"):Length()
					oModel:GetModel("G3U_ITENS"):GoLine(nItens)
					oModel:GetModel("G3U_ITENS"):SetValue("G3U_PAIS"	,AllTrim(Posicione("SYA",1,xFilial("SYA")+SA2->A2_PAIS,"SYA->YA_DESCR")))
					oModel:GetModel("G3U_ITENS"):SetValue("G3U_CIDHOT"	,AllTrim(SA2->A2_MUN))
				Next nItens
			EndIf
			
				//Regra para preenchimento do Forncedor de Reporte
				If G4S->G4S_REPORT == "1" //Se o proprio forncedor for reporte
					If VldFornTur(FwFldGet("G3R_FORNEC"),FwFldGet("G3R_LOJA"),.T.)    
						If oModel:GetModel("G3R_ITENS"):SetValue("G3R_FORREP"	,FwFldGet("G3R_FORNEC"))
							oModel:GetModel("G3R_ITENS"):SetValue("G3R_LOJREP"	,FwFldGet("G3R_LOJA"))
						EndIf
					Else
	 					If oModel:GetModel("G3R_ITENS"):SetValue("G3R_FORREP"	,"")
							oModel:GetModel("G3R_ITENS"):SetValue("G3R_LOJREP"	,"")
						EndIf 
					EndIf
				ElseIf !Empty(G4S->G4S_REPCOD) .And. !Empty(G4S->G4S_REPLOJ) //Se o forncedor tiver um Reporte vinculado ao complemento
					If VldFornTur(G4S->G4S_REPCOD,G4S->G4S_REPLOJ,.T.)
						If oModel:GetModel("G3R_ITENS"):SetValue("G3R_FORREP"	,G4S->G4S_REPCOD)
							oModel:GetModel("G3R_ITENS"):SetValue("G3R_LOJREP"	,G4S->G4S_REPLOJ)
						EndIf
					Else
	 					If oModel:GetModel("G3R_ITENS"):SetValue("G3R_FORREP"	,"")
							oModel:GetModel("G3R_ITENS"):SetValue("G3R_LOJREP"	,"")
						EndIf
					EndIf
				ElseIf G4S->G4S_BSP == "1" //Se o fornecedor for BSP, pega o código dos parametros
					If VldFornTur(PadR(SuperGetMv('MV_RPTFORN', .T., ''),Len(G4S->G4S_REPCOD)),PadR(SuperGetMv('MV_RPTLOJA', .T., ''),Len(G4S->G4S_REPLOJ)),.T.)
						If oModel:GetModel('G3R_ITENS'):SetValue('G3R_FORREP', SuperGetMv('MV_RPTFORN', .T., ''))
							oModel:GetModel('G3R_ITENS'):SetValue('G3R_LOJREP', SuperGetMv('MV_RPTLOJA', .T., ''))
						EndIf
					Else
	 					If oModel:GetModel("G3R_ITENS"):SetValue("G3R_FORREP"	,"")
							oModel:GetModel("G3R_ITENS"):SetValue("G3R_LOJREP"	,"")
						EndIf
					EndIf
				EndIf	
			EndIf
			
		EndIf
	EndIf

	xRetorno := &(ReadVar())

ElseIf cDominio == "G44_BASTAR"

	nIV      := oModel:GetModel("G3Q_ITENS"):GetLine()
	cDocOrig := oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_DOC")
	cBasTar  := oModel:GetModel("G44_ITENS"):GetValue("G44_BASTAR")

	For nItens := 1 To oModel:GetModel("G3Q_ITENS"):Length()
		oModel:GetModel("G3Q_ITENS"):GoLine(nItens)
		//Alterar a base tarifaria somente quando o IV for do tipo de Reembolso 
		If oModel:GetModel("G3Q_ITENS"):GetValue('G3Q_OPERAC') == "2" .AND. oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_DOCORI") == cDocOrig
			oModel:GetModel("G4E_ITENS"):SetValue("G4E_BASTAR",cBasTar)
		EndIf
	Next nItens

	oModel:GetModel("G3Q_ITENS"):GoLine(nIV)

	xRetorno := M->G44_BASTAR

ElseIf cDominio == "G44_APLICA"
	nDiaria := If(oModel:GetModel("G3R_ITENS"):GetValue("G3R_DIARIA") < 0, 0 ,oModel:GetModel("G3R_ITENS"):GetValue("G3R_DIARIA"))
	xRetorno :=  M->G44_APLICA + oModel:GetModel("G44_ITENS"):GetValue("G44_EARLY") + oModel:GetModel("G44_ITENS"):GetValue("G44_LATE");
				 + oModel:GetModel("G44_ITENS"):GetValue("G44_PLALIM") * nDiaria 
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_TARIFA",xRetorno)
	xRetorno := M->G44_APLICA

ElseIf cDominio == "G44_EARLY"
	nDiaria := If(oModel:GetModel("G3R_ITENS"):GetValue("G3R_DIARIA") < 0, 0 ,oModel:GetModel("G3R_ITENS"):GetValue("G3R_DIARIA"))
	xRetorno :=  M->G44_EARLY + oModel:GetModel("G44_ITENS"):GetValue("G44_APLICA") + oModel:GetModel("G44_ITENS"):GetValue("G44_LATE");
				 + oModel:GetModel("G44_ITENS"):GetValue("G44_PLALIM") * nDiaria
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_TARIFA",xRetorno)
	xRetorno := M->G44_EARLY

ElseIf cDominio == "G44_LATE"
	nDiaria := If(oModel:GetModel("G3R_ITENS"):GetValue("G3R_DIARIA") < 0, 0 ,oModel:GetModel("G3R_ITENS"):GetValue("G3R_DIARIA"))
	xRetorno :=  M->G44_LATE + oModel:GetModel("G44_ITENS"):GetValue("G44_APLICA") + oModel:GetModel("G44_ITENS"):GetValue("G44_EARLY");
				 + oModel:GetModel("G44_ITENS"):GetValue("G44_PLALIM") * nDiaria
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_TARIFA",xRetorno)
	xRetorno := M->G44_LATE

ElseIf cDominio == "G44_PLALIM"
	nDiaria := If(oModel:GetModel("G3R_ITENS"):GetValue("G3R_DIARIA") < 0, 0 ,oModel:GetModel("G3R_ITENS"):GetValue("G3R_DIARIA"))
	xRetorno :=  oModel:GetModel("G44_ITENS"):GetValue("G44_APLICA") + oModel:GetModel("G44_ITENS"):GetValue("G44_EARLY");
				 + oModel:GetModel("G44_ITENS"):GetValue("G44_LATE") + M->G44_PLALIM * nDiaria
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_TARIFA",xRetorno)
	xRetorno := M->G44_PLALIM

ElseIf cDominio == "G46_VLTAXA"
	nValor   := 0

	xRetorno := M->G46_VLTAXA
	nIV      := oModel:GetModel("G46_ITENS"):GetLine()
	For nItens := 1 To oModel:GetModel("G46_ITENS"):Length()
		oModel:GetModel("G46_ITENS"):GoLine(nItens)
		If !oModel:GetModel("G46_ITENS"):IsDeleted()
			nValor += oModel:GetModel("G46_ITENS"):GetValue("G46_VLTAXA")
		EndIf
	Next nItens

	oModel:GetModel("G46_ITENS"):GoLine(nIV)
	If FwFldGet("G3Q_OPERAC") == "2" //Reembolso
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_TXREE",nValor)
	Else  
		oModel:GetModel("G3R_ITENS"):SetValue("G3R_TAXA",nValor)	
	EndIf

	//Atualiza os totalizadores
	nTotTaxas := nValor
	If !IsBlind() .And. ValType( oTotTaxas ) == "O"
		oTotTaxas:Refresh()
	Endif
ElseIf cDominio == "G3R_TARIFA"
	xRetorno := FwFldGet("G3R_TARIFA")

	If FwFldGet("G3Q_TXCAMB") > 0
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TARIFA",TUR34ROUND(FwFldGet("G3R_TARIFA")*FwFldGet("G3R_TXCAMB")/FwFldGet("G3Q_TXCAMB"),"G3Q_TARIFA"))
	EndIf


ElseIf cDominio == "G3R_TAXA"
	xRetorno := FwFldGet("G3R_TAXA")

	If FwFldGet("G3Q_TXCAMB") > 0
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TAXA",TUR34ROUND((FwFldGet("G3R_TAXA")-FwFldGet("G3R_TXREE"))*FwFldGet("G3R_TXCAMB")/FwFldGet("G3Q_TXCAMB"),"G3Q_TAXA"))
	EndIf



ElseIf cDominio == "G47_TOTAL"
	nValor   := 0

	xRetorno := M->G47_TOTAL
	nIV      := oModel:GetModel("G47_ITENS"):GetLine()
	For nItens := 1 To oModel:GetModel("G47_ITENS"):Length()
		oModel:GetModel("G47_ITENS"):GoLine(nItens)
		If !oModel:GetModel("G47_ITENS"):IsDeleted()
			nValor += oModel:GetModel("G47_ITENS"):GetValue("G47_TOTAL")
		EndIf
	Next nItens
	oModel:GetModel("G47_ITENS"):GoLine(nIV)
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_EXTRAS",nValor)

	nTotExtras := FwFldGet("G3R_EXTRAS")
	If !IsBlind() .And. ValType( oTotExtras ) == "O"
		oTotExtras:Refresh()
	Endif
ElseIf cDominio == "G3R_EXTRAS"
	xRetorno := FwFldGet("G3R_EXTRAS")

	If FwFldGet("G3Q_TXCAMB") > 0
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_EXTRA", TUR34ROUND(FwFldGet("G3R_EXTRAS")*FwFldGet("G3R_TXCAMB")/FwFldGet("G3Q_TXCAMB"),"G3Q_EXTRA") )
	EndIf


ElseIf cDominio == "G3R_TXREE"
	xRetorno := FwFldGet("G3R_TXREE")

	If FwFldGet("G3Q_TXCAMB") > 0
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TAXA",TUR34ROUND((FwFldGet("G3R_TAXA")-FwFldGet("G3R_TXREE"))*FwFldGet("G3R_TXCAMB")/FwFldGet("G3Q_TXCAMB"),"G3Q_TAXA"))
	EndIf
	


ElseIf cDominio == "G49_VALOR"
	nValor   := 0

	xRetorno := M->G49_VALOR
	nIV      := oModel:GetModel("G49_ITENS"):GetLine()
	For nItens := 1 To oModel:GetModel("G49_ITENS"):Length()
		oModel:GetModel("G49_ITENS"):GoLine(nItens)
		If !oModel:GetModel("G49_ITENS"):IsDeleted()
			nValor += oModel:GetModel("G49_ITENS"):GetValue("G49_VALOR")
		EndIf
	Next nItens
	oModel:GetModel("G49_ITENS"):GoLine(nIV)
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_VLRIMP",nValor)
	nTotTaxas := nValor

ElseIf cDominio == "G3R_VLRIMP"
	xRetorno := oModel:GetModel("G3R_ITENS"):GetValue("G3R_VLRIMP")

	If FwFldGet("G3Q_TXCAMB") > 0
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_VLRIMP",TUR34ROUND(FwFldGet("G3R_VLRIMP")*FwFldGet("G3R_TXCAMB")/FwFldGet("G3Q_TXCAMB"),"G3Q_VLRIMP"))
	EndIf

ElseIf cDominio == "G48_CODACDCLI"
	
	xRetorno := M->G48_CODACD

	//Atualiza os demais campos
	T34AtuAco(M->G48_CODACD,"1",.T.,oView)
	T34AtuDmFi(oModel)
ElseIf cDominio == "G48_CODACDFOR"
	
	xRetorno := M->G48_CODACD
	
	//Atualiza os demais campos
	T34AtuAco(M->G48_CODACD,"2",.T.,oView)
	T34AtuDmFi(oModel)
ElseIf cDominio $ "G3U_QTDDIA/G3U_QTDPRD"
	Ta34VlrDia("G3U",cDominio)
ElseIf cDominio $ "G3V_QTDDIA/G3V_QTDPRD"
	Ta34VlrDia("G3V",cDominio)
ElseIf cDominio $ "G43_QTDDIA/G43_QTDPRD"
	Ta34VlrDia("G43",cDominio)
ElseIf cDominio == "G44_VLRDIA" .Or. cDominio == "G44_TARBAS" 
	Ta34VlrDia("",cDominio)

ElseIf cDominio == "G48_VLACDB"
	
	xRetorno := T34AtuIF(oModel:GetModel("G48B_ITENS"):GetValue("G48_COMSER"),'2')

	If !IsInCallStack("T34AtuAco") .And. !IsInCallStack("T34Acordos")
		aSaveLines  := FWSaveRows()
		T34CalcAco(oModel:GetModel("G48B_ITENS"):GetValue("G48_CODACD"), oModel:GetModel("G48B_ITENS"):GetValue("G48_APLICA"), oModel:GetModel("G48B_ITENS"):GetValue("G48_CLIFOR"), oModel:GetModel("G48B_ITENS"):GetValue("G48_NIVEL"), .T.)
		T34AtuDmFi(oModel)
		If !IsBlind() .And. ValType( oView ) == 'O' .And. !IsInCallStack( "Ta039VerAc" ) .And. !IsInCallStack('TURA048') .And. !IsInCallStack('TURA040')
			oView:GetViewObj("G48B_ITENS")[3]:Refresh(.T.,.F.)
			oView:GetViewObj("G9KB_ITENS")[3]:Refresh(.T.,.F.)
			oView:GetViewObj("G9KA_ITENS")[3]:Refresh(.T.,.F.)
			oView:SelectFolder("PASTAS_VALORES",17,2)
		Endif
		FwRestRows( aSaveLines )
	EndIf
	
ElseIf cDominio == "G48_VLACDA"
	
	If oModel:GetValue("G48A_ITENS","G48_CLASS") == 'C11'
		xRetorno := T34AtuIF(oModel:GetModel("G48A_ITENS"):GetValue("G48_COMSER"),'3')	
	Else	
		xRetorno := T34AtuIF(oModel:GetModel("G48A_ITENS"):GetValue("G48_COMSER"),'1')
	EndIf
	
	If !IsInCallStack("T34AtuAco") .And. !IsInCallStack("T34Acordos")
		aSaveLines  := FWSaveRows()
		T34CalcAco(oModel:GetModel("G48A_ITENS"):GetValue("G48_CODACD"), oModel:GetModel("G48A_ITENS"):GetValue("G48_APLICA"),oModel:GetModel("G48A_ITENS"):GetValue("G48_CLIFOR"), oModel:GetModel("G48A_ITENS"):GetValue("G48_NIVEL"), .T.)
		T34AtuDmFi(oModel)
		If !IsBlind() .And. ValType( oView ) == 'O' .And. !IsInCallStack('TURA048') .And. !IsInCallStack('TURA040') .And. !IsInCallStack('T39GERACER')
			oView:GetViewObj("G48A_ITENS")[3]:Refresh(.T.,.F.)
			oView:GetViewObj("G9KB_ITENS")[3]:Refresh(.T.,.F.)
			oView:GetViewObj("G9KA_ITENS")[3]:Refresh(.T.,.F.)
			oView:SelectFolder("PASTAS_DOCRES",4,2)
		Endif
		FwRestRows( aSaveLines )
	EndIf
	
ElseIf cDominio == "G48_PERACDB"
	
	xRetorno := T34AtuIF(oModel:GetModel("G48B_ITENS"):GetValue("G48_COMSER"),'2')
	
	oModel:GetModel("G48B_ITENS"):SetValue("G48_VLACD", oModel:GetModel("G48B_ITENS"):GetValue("G48_VLBASE") * ( oModel:GetModel("G48B_ITENS"):GetValue("G48_PERACD") / 100))

ElseIf cDominio == "G48_PERACDA"
	
	If oModel:GetValue("G48A_ITENS","G48_CLASS") == 'C11'
		xRetorno := T34AtuIF(oModel:GetModel("G48A_ITENS"):GetValue("G48_COMSER"),'3')
	Else	
		xRetorno := T34AtuIF(oModel:GetModel("G48A_ITENS"):GetValue("G48_COMSER"),'1')
	EndIf
	
	oModel:GetModel("G48A_ITENS"):SetValue("G48_VLACD", oModel:GetModel("G48A_ITENS"):GetValue("G48_VLBASE") * ( oModel:GetModel("G48A_ITENS"):GetValue("G48_PERACD") / 100))

ElseIf cDominio == "G48_STATUSB"
	
	xRetorno := T34AtuIF(oModel:GetModel("G48B_ITENS"):GetValue("G48_COMSER"),'2')
	
	If !IsInCallStack("T34AtuAco") .And. !IsInCallStack("T34Acordos") .And. !IsInCallStack("Tur039Alt")
		aSaveLines  := FWSaveRows()
		T34CalcAco(oModel:GetModel("G48B_ITENS"):GetValue("G48_CODACD"), oModel:GetModel("G48B_ITENS"):GetValue("G48_APLICA"), oModel:GetModel("G48B_ITENS"):GetValue("G48_CLIFOR"), oModel:GetModel("G48B_ITENS"):GetValue("G48_NIVEL"), .T.)
		T34AtuDmFi(oModel)
		If !IsBlind() .And. ValType( oView ) == 'O' .And. !IsInCallStack('TURA048') .And. !IsInCallStack('TURA040') .And. !IsInCallStack('TURA040') .And. !IsInCallStack('TURAEFETIV')
			oView:GetViewObj("G48B_ITENS")[3]:Refresh(.T.,.F.)
			oView:GetViewObj("G9KB_ITENS")[3]:Refresh(.T.,.F.)
			oView:GetViewObj("G9KA_ITENS")[3]:Refresh(.T.,.F.)
			oView:SelectFolder("PASTAS_VALORES",17,2)
		Endif
		FwRestRows( aSaveLines )
	EndIf

ElseIf cDominio == "G48_STATUSA"
	
	If oModel:GetValue("G48A_ITENS","G48_CLASS") == 'C11'
		xRetorno := T34AtuIF(oModel:GetModel("G48A_ITENS"):GetValue("G48_COMSER"),'3')
	Else
		xRetorno := T34AtuIF(oModel:GetModel("G48A_ITENS"):GetValue("G48_COMSER"),'1')
	EndIf
	If !IsInCallStack("T34AtuAco") .And. !IsInCallStack("T34Acordos")
		aSaveLines  := FWSaveRows()
		T34CalcAco(oModel:GetModel("G48A_ITENS"):GetValue("G48_CODACD"), oModel:GetModel("G48A_ITENS"):GetValue("G48_APLICA"), oModel:GetModel("G48A_ITENS"):GetValue("G48_CLIFOR"), oModel:GetModel("G48A_ITENS"):GetValue("G48_NIVEL"), .T.)
		T34AtuDmFi(oModel)
		If !IsBlind() .And. ValType( oView ) == 'O' .And. !IsInCallStack('TURA048') .And. !IsInCallStack('TURA040')
			oView:GetViewObj("G48A_ITENS")[3]:Refresh(.T.,.F.)
			oView:GetViewObj("G9KB_ITENS")[3]:Refresh(.T.,.F.)
			oView:GetViewObj("G9KA_ITENS")[3]:Refresh(.T.,.F.)
			oView:SelectFolder("PASTAS_DOCRES",4,2)
		Endif
		FwRestRows( aSaveLines )
	EndIf
	
ElseIf cDominio == "G48_NATUREB"
	
	xRetorno := T34AtuIF(oModel:GetModel("G48B_ITENS"):GetValue("G48_COMSER"),'2')
	
ElseIf cDominio == "G48_NATUREA"
	
	xRetorno := T34AtuIF(oModel:GetModel("G48A_ITENS"):GetValue("G48_COMSER"),'1')
	
ElseIf cDominio == "G3Q_TAXADU"
	xRetorno := oModelG3Q:GetValue("G3Q_TAXADU")

	nTxCambCli	:= IIF( oModelG3Q:GetValue("G3Q_TXCAMB") > 0, oModelG3Q:GetValue("G3Q_TXCAMB"), 1 )	
	nTxCambFor	:= IIF( oModelG3R:GetValue("G3R_TXCAMB") > 0, oModelG3R:GetValue("G3R_TXCAMB"), 1 )

	oModelG3R:SetValue("G3R_TAXADU",TUR34ROUND(xRetorno * nTxCambCli / nTxCambFor ,"G3R_TAXADU"))

ElseIf cDominio == "G3Q_TPSEG"
	oModel:GetModel("G3R_ITENS"):LoadValue("G3R_FORNEC",Space(TamSX3("A2_COD")[1]))
	oModel:GetModel("G3R_ITENS"):LoadValue("G3R_LOJA",Space(TamSX3("A2_LOJA")[1]))
	oModel:GetModel("G3R_ITENS"):LoadValue("G3R_NOME",Space(TamSX3("A2_NOME")[1]))
	xRetorno := M->G3Q_TPSEG

	If xRetorno <> "2" // se o segmento não é Hotel, zera os campos específicos de tarifas deste segmento
		oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_EARLY"	,MODEL_FIELD_WHEN,{||.T.})
		oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_LATE"		,MODEL_FIELD_WHEN,{||.T.})
		oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_PLALIM"	,MODEL_FIELD_WHEN,{||.T.})
		oModel:GetModel("G44_ITENS"):SetValue("G44_EARLY",0)
		oModel:GetModel("G44_ITENS"):SetValue("G44_LATE",0)
		oModel:GetModel("G44_ITENS"):SetValue("G44_PLALIM",0)
		oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_EARLY"	,MODEL_FIELD_WHEN,{ || oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG")=="2" })
		oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_LATE"		,MODEL_FIELD_WHEN,{ || oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG")=="2" })
		oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_PLALIM"	,MODEL_FIELD_WHEN,{ || oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG")=="2" })
	EndIf

ElseIf cDominio == "G3Q_MOEDCL"
	xRetorno := FwFldGet("G3Q_MOEDCL")
	oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TXCAMB",Iif(FwFldGet("G3Q_MOEDCL") == "01",1,TURRecMoeda(FwFldGet("G3Q_EMISS"),FwFldGet("G3Q_MOEDCL"))))

ElseIf cDominio == "G44_TPTAR"
	xRetorno := M->G44_TPTAR

ElseIf cDominio == "G46_EMISS"
	xRetorno := M->G46_EMISS
	oModel:GetModel("G46_ITENS"):SetValue("G46_MOEDA",FwFldGet("G3R_MOEDA"))
	oModel:GetModel("G46_ITENS"):SetValue("G46_MOEDFO",FwFldGet("G3R_MOEDA"))

ElseIf cDominio == "G47_EMISS"
	xRetorno := M->G47_EMISS
	oModel:GetModel("G47_ITENS"):SetValue("G47_MOEDA",FwFldGet("G3R_MOEDA"))
	oModel:GetModel("G47_ITENS"):SetValue("G47_MOEDFO",FwFldGet("G3R_MOEDA"))

ElseIf cDominio == "G49_CODIMP"
	xRetorno := M->G49_CODIMP
	oModel:GetModel("G49_ITENS"):SetValue("G49_MOEDA",FwFldGet("G3R_MOEDA"))

ElseIf cDominio == "G3E_CODIGO"
	xRetorno := oModel:GetModel("ENTIDADE"):GetValue("G3E_CODIGO")
	If !Empty(xRetorno)
		xRetorno := Posicione("G3E",1,xFilial("G3E")+oModel:GetModel("ENTIDADE"):GetValue("G3E_CODIGO"),"G3E_DESCR")
	Else
		xRetorno := Space(TamSX3("G3E_DESCR")[1])
	Endif
	oModel:GetModel("ENTIDADE"):GetStruct():SetProperty("G3E_DESCR",MODEL_FIELD_WHEN,{||.T.})
	oModel:GetModel("ENTIDADE"):LoadValue("G3E_DESCR",xRetorno)
	oModel:GetModel("ENTIDADE"):GetStruct():SetProperty("G3E_DESCR",MODEL_FIELD_WHEN,{||.F.})

ElseIf cDominio == "G3Q_TXCAMB"
	xRetorno := FwFldGet("G3Q_TXCAMB")

	If xRetorno > 0
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TARIFA",TUR34ROUND(FwFldGet("G3R_TARIFA")*FwFldGet("G3R_TXCAMB")/xRetorno,"G3Q_TARIFA"))
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TAXA"  ,TUR34ROUND(FwFldGet("G3R_TAXA"  )*FwFldGet("G3R_TXCAMB")/xRetorno,"G3Q_TAXA"  ))
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_EXTRA" ,TUR34ROUND(FwFldGet("G3R_EXTRAS")*FwFldGet("G3R_TXCAMB")/xRetorno,"G3Q_EXTRA" ))
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_VLRIMP",TUR34ROUND(FwFldGet("G3R_VLRIMP")*FwFldGet("G3R_TXCAMB")/xRetorno,"G3Q_VLRIMP"))
	Else
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TARIFA",0)
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TAXA"  ,0)
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_EXTRA" ,0)
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_VLRIMP",0)
	EndIf

ElseIf cDominio == "G3Q_EMISS"
	xRetorno := FwFldGet("G3Q_EMISS")

	oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_TXCAMB",Iif(FwFldGet("G3Q_MOEDCL") == "01",1,TURRecMoeda(xRetorno,FwFldGet("G3Q_MOEDCL"))))
	//Força disparar o Gatilho para recalcular outras grids
	oModel:GetModel("G3R_ITENS"):LoadValue("G3R_TXCAMB",0)
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_TXCAMB",Iif(FwFldGet("G3R_MOEDA") == "01",1,TURRecMoeda(xRetorno,FwFldGet("G3R_MOEDA"))))

ElseIf cDominio == "G3Q_FORMPG"
	xRetorno := FwFldGet("G3Q_FORMPG")
	T034DmFin(oModel)

ElseIf cDominio == "G4D_PROPRI"
	xRetorno := FwFldGet("G4D_PROPRI")
	oModel:GetModel("G4D_ITENS"):LoadValue("G4D_CODCAR"	,"")
	oModel:GetModel("G4D_ITENS"):LoadValue('G4D_NUMCAR'	,"")
	oModel:GetModel("G4D_ITENS"):LoadValue('G4D_CODBAN'	,"")
	oModel:GetModel("G4D_ITENS"):LoadValue('G4D_DESBAN'	,"")
	oModel:GetModel("G4D_ITENS"):LoadValue('G4D_TITULA'	,"")
	oModel:GetModel("G4D_ITENS"):LoadValue('G4D_MESVAL'	,"")
	oModel:GetModel("G4D_ITENS"):LoadValue('G4D_ANOVAL'	,"")

ElseIf cDominio == "G4D_CODCAR"
	xRetorno := FwFldGet("G4D_CODCAR")

	If FwFldGet("G4D_PROPRI") == "2"
	
		dbSelectArea("G3D")
		G3D->(dbSetOrder(1))
		If !Empty(FwFldGet("G4D_CODCAR")) .And. G3D->(dbSeek(xFilial("G3D")+FwFldGet("G4D_CODCAR")))
			oModel:GetModel("G4D_ITENS"):SetValue('G4D_NUMCAR'	,rc4crypt( TurHex2Crypt(G3D->G3D_NCARD ) , G3D->G3D_CODIGO, .f. ))		
			oModel:GetModel("G4D_ITENS"):SetValue('G4D_CODBAN'	,G3D->G3D_CODBAN)
			oModel:GetModel("G4D_ITENS"):SetValue('G4D_TITULA'	,G3D->G3D_TITULA)
			oModel:GetModel("G4D_ITENS"):SetValue('G4D_MESVAL'	,G3D->G3D_MVALID)
			oModel:GetModel("G4D_ITENS"):SetValue('G4D_ANOVAL'	,G3D->G3D_AVALID)
		Else
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_NUMCAR'	,"")
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_CODBAN'	,"")
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_DESBAN'	,"")
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_TITULA'	,"")
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_MESVAL'	,"")
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_ANOVAL'	,"")
		EndIf
	
	ElseIf FwFldGet("G4D_PROPRI") == "1"

		dbSelectArea("G3J")
		G3J->(dbSetOrder(1))
		If !Empty(FwFldGet("G4D_CODCAR")) .And. G3J->(dbSeek(xFilial("G3J")+FwFldGet("G4D_CODCAR")))
			oModel:GetModel("G4D_ITENS"):SetValue('G4D_NUMCAR'	,rc4crypt( TurHex2Crypt(G3J->G3J_NCARD ) , G3J->G3J_CODIGO, .f. ))		
			oModel:GetModel("G4D_ITENS"):SetValue('G4D_CODBAN'	,G3J->G3J_CODBAN)
			oModel:GetModel("G4D_ITENS"):SetValue('G4D_TITULA'	,G3J->G3J_TITULA)
			oModel:GetModel("G4D_ITENS"):SetValue('G4D_MESVAL'	,G3J->G3J_MVALID)
			oModel:GetModel("G4D_ITENS"):SetValue('G4D_ANOVAL'	,G3J->G3J_AVALID)
		Else
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_NUMCAR'	,"")
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_CODBAN'	,"")
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_TITULA'	,"")
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_MESVAL'	,"")
			oModel:GetModel("G4D_ITENS"):LoadValue('G4D_ANOVAL'	,"")
		EndIf
	
	EndIf	
	
ElseIf cDominio == "G4E_DESTFN"

	xRetorno := FwFldGet("G4E_MOTREE")
	
	dbSelectArea("G3Q")
	G3Q->(dbSetOrder(2))
	
	If G3Q->(dbSeek(xFilial("G3Q")+FwFldGet("G3Q_DOCORI") )) 
		
		dbSelectArea("G4T")
		G4T->(dbSetOrder(1))
		
		If G4T->(dbSeek(xFilial("G4T")+FwFldGet("G3R_FORNEC")+FwFldGet("G3R_LOJA")+FwFldGet("G3R_GRPPRD") )) 
			
			Do Case
				Case G4T->G4T_TIPO == '1'	//DIÁRIO
					oModel:GetModel("G4E_ITENS"):SetValue('G4E_LIMREE',DaySum(G3Q->G3Q_EMISS,G4T->G4T_PRAZO))			
				Case G4T->G4T_TIPO == '2'	//MENSAL
					oModel:GetModel("G4E_ITENS"):SetValue('G4E_LIMREE',MonthSum(G3Q->G3Q_EMISS,G4T->G4T_PRAZO))			
				Case G4T->G4T_TIPO == '3'	//ANUAL
					oModel:GetModel("G4E_ITENS"):SetValue('G4E_LIMREE',YearSum(G3Q->G3Q_EMISS,G4T->G4T_PRAZO))				
			EndCase
			
		EndIf
		
	EndIf
	
	//Atualiza Destino Financeiro
	TA34DestFn(oModel)
	
ElseIf ( Alltrim(cDominio) $ "G3T_CODFOR" )
	
	SA2->(dbSetOrder(1))
	
	If SA2->(dbSeek(xFilial("SA2")+oModel:GetModel("G3T_ITENS"):GetValue("G3T_CODFOR")+oModel:GetModel("G3T_ITENS"):GetValue("G3T_LOJAF")) )
	
		oModel:GetModel("G3T_ITENS"):SetValue("G3T_LOJAF",SA2->A2_LOJA)
		oModel:GetModel("G3T_ITENS"):SetValue("G3T_ABCIA", Posicione("G4S",1,xFilial("G4S")+SA2->(A2_COD+A2_LOJA),"G4S_ABIATA"))
		oModel:GetModel("G3T_ITENS"):SetValue("G3T_NOMFOR",SA2->A2_NOME)
		
	Endif
	
	xRetorno := &(ReadVar())
		
ElseIf ( Alltrim(cDominio) $ "G3T_LOJAF" )

	SA2->(dbSetOrder(1))
	
	If SA2->(dbSeek(xFilial("SA2")+oModel:GetModel("G3T_ITENS"):GetValue("G3T_CODFOR")+oModel:GetModel("G3T_ITENS"):GetValue("G3T_LOJAF")) )
		
		oModel:GetModel("G3T_ITENS"):SetValue("G3T_ABCIA", Posicione("G4S",1,xFilial("G4S")+SA2->(A2_COD+A2_LOJA),"G4S_ABIATA"))
		oModel:GetModel("G3T_ITENS"):SetValue("G3T_NOMFOR",SA2->A2_NOME)
		
	Endif
	
	xRetorno := &(ReadVar())

Else
	If cContDom == "G3Q_PRCBAS"
		If FwFldGet("G3Q_OPERAC") == "2" //Reembolso
			xRetorno := FwFldGet("G3Q_TARIFA") - FwFldGet("G3Q_MARKUP")
		Else
			xRetorno := FwFldGet("G3Q_TARIFA") + FwFldGet("G3Q_MARKUP")
		EndIf

	ElseIf cContDom == "G3Q_PRECAG"
		If FwFldGet("G3Q_OPERAC") == "2" //Reembolso
			xRetorno := FwFldGet("G3Q_VLRSER") + FwFldGet("G3Q_DESC")
		Else
			xRetorno := FwFldGet("G3Q_VLRSER") - FwFldGet("G3Q_DESC")
		EndIf

	ElseIf cContDom == "G3Q_VLFIM"
		xRetorno := T34VlrFim( oModel, 1 )

	ElseIf cContDom == "G3Q_TOTREC"
		xRetorno := FwFldGet("G3Q_TAXADU") + FwFldGet("G3Q_MARKUP") - FwFldGet("G3Q_DESC") + FwFldGet("G3Q_TAXAAG") + FwFldGet("G3Q_FEE") - FwFldGet("G3Q_REPASS")
	
	ElseIf cContDom == "G3R_VLFIM"
		If FwFldGet("G3Q_OPERAC") == "2" //Reembolso
			xRetorno := IIf(FwFldGet("G3R_STATUS") $ "2|4" , 0 ,FwFldGet("G3R_VLRSER") + FwFldGet("G3R_TAXADU")) + FwFldGet("G3R_TOTREC")
		Else
			xRetorno := IIf(FwFldGet("G3R_STATUS") $ "2|4" , 0 ,FwFldGet("G3R_VLRSER") - FwFldGet("G3R_TAXADU")) - FwFldGet("G3R_TOTREC")
		EndIf
	
	ElseIf cContDom == "G3R_TOTREC"
		xRetorno := FwFldGet("G3R_VLCOMI") + FwFldGet("G3R_VLINCE") - FwFldGet("G3R_TXFORN")

	EndIf

EndIf

If (FwIsInCallStack( "TURA042A" ) .Or. FwIsInCallStack( "TURA042R" )) .And. !(FwIsInCallStack("TA042AEfet") .Or. ;
									     FwIsInCallStack("TA042NShow") .Or. ;
									     FwIsInCallStack("TA042Parc")  .Or. ;
									     FwIsInCallStack("TA042Desfz") .Or. ;
									     FwIsInCallStack("TA042Acert"))
	If cDominio $ "G44_APLICA|G46_VLTAXA|G47_TOTAL|G4E_TREEMB|G4E_TXREEM|G4E_EXREEM"
		CALCVLG8C(oModel:GetModel("G3R_ITENS"), .T./*lRecalc*/, .F./*lAllLines*/, /*cChaveTDR*/, "UPDLIN"/*cMomento*/)
	EndIf
Endif

oModelG3Q:SetNoUpdateLine( lCanUpdG3Q )
oModelG3R:SetNoUpdateLine( lCanUpdG3R )



RestArea(aAreaBkp)

Return(xRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34VlCli
	Validacao do cliente escolhido com todas as demais tabelas relacionadas
	com o segmento do registro de vendas

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tura34VlCli(cTable)

Local oModel   	   := FwModelActive()
Local aAreaBKP 	   := GetArea()
Local aTiposRV 	   := {"C","E","L"} //De-Para entre NUMERO e SIGLA do tipo na tabela de postos x atendente
Local aComplemento := { "" , .F.}
Local cCodComple   := ""
Local cCodCli      := ""
Local cLojCli      := ""
Local n1           := 0
Local lRetorno 	   := .T.

If cTable == "G3P"
	cCodCli		:= oModel:GetModel("G3P_FIELDS"):GetValue('G3P_CLIENT')
	cLojCli		:= oModel:GetModel("G3P_FIELDS"):GetValue('G3P_LOJA')
ElseIf cTable == "G3Q"
	cCodCli		:= oModel:GetModel("G3Q_ITENS"):GetValue('G3Q_CLIENT')
	cLojCli		:= oModel:GetModel("G3Q_ITENS"):GetValue('G3Q_LOJA')
EndIf

If Empty(cCodCli) // Se cliente está em branco não valida
	lRetorno 	:= .T.
ElseIf Empty(cLojCli) //Se cliente preenchido e loja em branco, só valida o codigo
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))	// A1_FILIAL+A1_COD+A1_LOJA
	If SA1->(dbSeek(xFilial("SA1") + cCodCli))
		lRetorno := .T.
	Else
		lRetorno := .F.
	EndIf

Else
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))	// A1_FILIAL+A1_COD+A1_LOJA
	If SA1->(dbSeek(xFilial("SA1") + cCodCli + cLojCli))
		If FieldPos("A1_MSBLQL") > 0
			If SA1->A1_MSBLQL == "1"
				oModel:SetErrorMessage(If(cTable == "G3P","G3P_FIELDS","G3Q_ITENS"),,,,"Tura34CliBloq",STR0011)
				lRetorno := .F.
			EndIf
		EndIf

		//Valida o complemento do cliente
		If lRetorno
			aComplemento := Tur18RtCmp(cCodCli, cLojCli, nSegmento)

			If Empty(aComplemento[1])
				oModel:SetErrorMessage(If(cTable == "G3P","G3P_FIELDS","G3Q_ITENS"),,,,"Tura34SemCompl",STR0022)
				lRetorno := .F.
			Else
				cCodComple := aComplemento[1]

				If aComplemento[2]
					oModel:SetErrorMessage(If(cTable == "G3P","G3P_FIELDS","G3Q_ITENS"),,,,"Tura34ComplBloq",STR0021)
					lRetorno := .F.
				EndIf
			EndIf
		EndIf

		//Valida o POSTO do cliente x os POSTOS do usuario logado
		//apenas agentes que tenham restricao quanto aos postos de atendimento
		If lRetorno .And. aDadosUsr[3] <> "1" .And. !IsInCallStack('TURA048') //Efetua a validação se o agente não estiver habilitados para todos os postos
			lRetorno := .F. // Bloqueia este cliente para o agente, considerando que não esta habilitado, mas a seguir testa se está listado
			If aDadosUsr[3] <> "3"   //Valida se o posto do cliente está habilitado, caso o tipo seja postos listdos
				dbSelectArea("G4M")
				G4M->(dbSetOrder(1))	// G4M_FILIAL+G4M_CODIGO
				If G4M->(dbSeek(xFilial("G4M") + cCodComple))
					dbSelectArea("G3I")
					G3I->(dbSetOrder(1))	// G3I_FILIAL+G3I_CODAGE+G3I_SEGMEN+G3I_POSTO
					G3I->(dbSeek(xFilial("G3I") + aDadosUsr[2] + AllTrim(Str(nSegmento))))
					While G3I->(!Eof()) .And. G3I->(G3I_FILIAL + G3I_CODAGE + G3I_SEGMEN) == xFilial("G3I") + aDadosUsr[2] + AllTrim(Str(nSegmento))
						If G3I->G3I_POSTO == G4M->G4M_CODPOS .AND. G3I->G3I_FILPST == G4M->G4M_FILPOS
							lRetorno := .T.
							Exit
						EndIf
						G3I->(dbSkip())
					EndDo
					
					If !lRetorno
						oModel:SetErrorMessage(If(cTable == "G3P","G3P_FIELDS","G3Q_ITENS"),,,,"Tura34PostoCliente",STR0075)
					EndIf
				EndIf
				G4M->(dbCloseArea())
			EndIf
		EndIf
	Else
		lRetorno := .F.
	EndIf
EndIf

If lRetorno
	If cTable == "G3P"
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_CLICMP",cCodComple)
	ElseIf cTable == "G3Q"
		// alteração realizada referente defeito MSERV-13989
		If oModel:GetOperation() == MODEL_OPERATION_UPDATE
			If (oModel:GetValue('G3Q_ITENS', 'G3Q_CLIENT') <> M->G3Q_CLIENT .Or. oModel:GetValue('G3Q_ITENS', 'G3Q_LOJA') <> M->G3Q_LOJA) .And. TA034TemRat(oModel)
				If FwAlertYesNo(STR0233, STR0234)	// "Ao alterar os dados do Cliente o rateio desse Item de Venda será apagado e, se necessário, deverá ser refeito. Deseja prosseguir?"   "Item de Venda com Rateio"
					For n1 := 1 to oModel:GetModel("G4A_ITENS"):Length()
						oModel:GetModel("G4A_ITENS"):GoLine(n1)
						If !oModel:GetModel("G4A_ITENS"):IsDeleted()
							oModel:GetModel("G4A_ITENS"):DeleteLine()
						EndIf
					Next n1
				Else
					lRetorno := .F.
				EndIf  
			EndIf
		EndIf
	
		If lRetorno .And. !Empty(cCodComple)	
			oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_CLICMP",cCodComple)
			For n1 := 1 to oModel:GetModel("G3S_ITENS"):Length()
				oModel:GetModel("G3S_ITENS"):GoLine(n1)
				Tur034InfA()
			Next
		EndIf
	EndIf	
EndIf

RestArea(aAreaBKP)

Return(lRetorno)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldFornTur

Função valida Fornecedor e Loja 
Pode validar também se é Reporte

@version 	P12.1.14
/*/
//------------------------------------------------------------------------------------------
Function VldFornTur(cCod,cLoja,lReport,lHelp)

Local lRet    		:= .T.
Local aArea			:= GetArea()
Local aAreaSA2		:= SA2->(GetArea())
Local aAreaG4S		:= G4S->(GetArea())

Default lReport	:= .F.
Default lHelp		:= .F.   

If !Empty(cCod) .And. !Empty(cLoja)

	dbSelectArea("SA2")
	SA2->(dbSetOrder(1))
	If SA2->(dbSeek(xFilial("SA2")+cCod+cLoja)) 
	 
		If lReport
		 
		 	DbSelectArea("G4S")
			G4S->(dbSetOrder(1))
			If G4S->(dbSeek(xFilial("G4S")+cCod+cLoja))
				If G4S->G4S_REPORT <> "1"
					lRet := .F.
					If lHelp
						Help( , , "VldFornTur", , STR0210, 1, 0)
					EndIf
				EndIf
			Else
				lRet := .F.
				If lHelp
					Help( , , "VldFornTur", , STR0209, 1, 0)
				EndIf
			EndIf
			
		EndIf
	Else
		lRet := .F.
		If lHelp
			Help( , , "VldFornTur", , STR0211, 1, 0) 
		EndIf   
	EndIf
	
EndIf

RestArea(aAreaG4S)
RestArea(aAreaSA2)
RestArea(aArea)

Return lRet




//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34VldFor
	Validacao do fornecedor escolhido conforme regras do registro de venda

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura34VldFor(lReporte)
Local oModel := FwModelActive()
Local lRetorno := .T.
Default lReporte := .T.

If lReporte
	dbSelectArea("G4S")
	G4S->(dbSetOrder(1))
	If G4S->(dbSeek(xFilial("G4S")+oModel:GetValue("G3R_ITENS","G3R_FORREP") ))
		If G4S->G4S_REPORT <> "1"
			lRetorno := .F.
		EndIf
	Else
		lRetorno := .F.
	EndIf

EndIf

Return(lRetorno)





//------------------------------------------------------------------------------
/*/{Protheus.doc} TURA34Postos
	Retorna em formato de ARRAY ou STRING para uso em filtro SQL os postos
	de atendimento relacionados ao tipo de Registro de Venda

@param		Nenhum
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function TURA34Postos(nTipoRV,cTipoRet,cCodAgente)
Local aAreaBkp   := GetArea()
Local cAliasPos  := GetNextAlias()
Local aTiposRV   := {"C","E","L"} //De-Para entre NUMERO e SIGLA do tipo na tabela de postos x atendente
Local xRet       := Nil

If cTipoRet == "A"
	xRet := {}
Else
	xRet := ""
EndIf

BeginSql Alias cAliasPos
	SELECT DISTINCT G3I_FILPST, G3I_POSTO
	FROM %table:G3I% G3I
	WHERE G3I.G3I_FILIAL = %xFilial:G3I% AND G3I.%NotDel% AND G3I.G3I_CODAGE = %Exp:cCodAgente% AND G3I_SEGMEN = %Exp:AllTrim(Str(nTipoRV))%
EndSql

While (cAliasPos)->(!Eof())
	If cTipoRet == "A"
		AAdd(xRet,(cAliasPos)->G3I_POSTO)
	Else
		xRet += (cAliasPos)->G3I_POSTO + "#"
	EndIf

	(cAliasPos)->(dbSkip())
EndDo

(cAliasPos)->(dbCloseArea())

RestArea(aAreaBkp)

Return(xRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34ChgFld
	Exibir ou inibir as pastas de SEGMENTO conforme o segmento do item de venda

@param		Nenhum
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura34ChgFld()
Local nSegmen  := 0
Local oView    := If(!IsBlind(),FwViewActive(),Nil)
Local oModel   := FwModelActive()
Local aSegm    := {"1"        ,"2"        ,"3"        ,"4"        ,"5"        ,"6"        ,"7"        ,"8"        ,"9"        ,"A"        ,"B"}
Local aGridSeg := {"G3T_ITENS","G3U_ITENS","G3V_ITENS","G3W_ITENS","G3Y_ITENS","G3X_ITENS","G42_ITENS","G41_ITENS","G40_ITENS","G3Z_ITENS","G43_ITENS"}
Local aGrids   := {{"G44_ITENS",13},{"G46_ITENS",14},{"G47_ITENS",15},{"G49_ITENS",16}}
Local nMinFld  := 1
Local cPasAtual:= ""
Local nItem    := 0
Local nLinAux  := 0
Local oModelG3Q	:= oModel:GetModel("G3Q_ITENS")
Local nOperation	:= oModel:GetOperation()
Local lPodeAlt	:= oModelG3Q:GetValue("G3Q_PODALT") <> '2'
Local aSubModels	:= {'G3S_ITENS', 'G3T_ITENS', 'G3U_ITENS', 'G3V_ITENS', 'G3W_ITENS', 'G3X_ITENS', 'G3Y_ITENS', 'G3Z_ITENS', 'G40_ITENS', 'G41_ITENS', 'G42_ITENS', 'G43_ITENS', 'G46_ITENS', 'G47_ITENS', 'G48A_ITENS', 'G48B_ITENS', 'G49_ITENS', 'G4B_ITENS', 'G4D_ITENS'}
Local nX			:= 0

If nOperation == MODEL_OPERATION_UPDATE
	For nX := 1 To Len(aSubModels)
		If !lPodeAlt
			oModel:GetModel(aSubModels[nX]):SetNoInsertLine(.T.)
		Else
			oModel:GetModel(aSubModels[nX]):SetNoInsertLine(.F.)
		EndIf		
	Next nX
EndIf		 

If ValType(oModel) <> "U" .And. ValType(oView) <> "U" //Somente quando a folder estiver ativa.
	If !IsBlind() .And. !IsInCallStack('TURA040') .And. !IsInCallStack('TURA048')  
		cPasAtual := oView:aCurrentSelect[1]		
	
		For nSegmen := 1 To 12
			oView:HideFolder("PASTAS_VALORES",nSegmen,2)
		Next nSegmen

		oView:SelectFolder("PASTAS_DOCRES",2,2)
		oView:SelectFolder('SUBPASTA_FINANCEIRO',3,2)

		oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_TPDOC' , MODEL_FIELD_OBRIGAT, .T.)
		oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_DOC'   , MODEL_FIELD_OBRIGAT, .T.)
		oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_EMISS' , MODEL_FIELD_OBRIGAT, .T.)
		oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_FORNEC', MODEL_FIELD_OBRIGAT, .T.)
		oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_LOJA'  , MODEL_FIELD_OBRIGAT, .T.)
		oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_PROD'  , MODEL_FIELD_OBRIGAT, .T.)
		oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_DESTIN', MODEL_FIELD_OBRIGAT, .T.)
		oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_AGEMIS', MODEL_FIELD_OBRIGAT, .T.)
		
		If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE
			If oModel:GetModel("G3R_ITENS"):IsDeleted()
				oModel:GetModel('G3R_ITENS'):SetNoDeleteLine(.F.)
				oModel:GetModel("G3R_ITENS"):UnDeleteLine()
				oModel:GetModel('G3R_ITENS'):SetNoDeleteLine(.T.)
			EndIf
		EndIf

		//Exibe as pastas de valores
		oView:SelectFolder("PASTAS_VALORES",13,2)
		oView:SelectFolder("PASTAS_VALORES",14,2)
		oView:SelectFolder("PASTAS_VALORES",15,2)
		oView:SelectFolder("PASTAS_VALORES",16,2)
		oView:SelectFolder("PASTAS_VALORES",17,2)
		oView:SelectFolder("PASTAS_VALORES",18,2)

		// Para SERVICO PROPRIO não permitir que seja inserido acordos 
		oModel:GetModel("G48A_ITENS"):SetNoInsertLine(IIF(oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_OPERAC") == '4', .T., .F.))

		If oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_OPERAC") == "2"
			nMinFld := 12
			oView:SelectFolder("PASTAS_VALORES",12,2)

			//Inibe as pastas de Tarifas, Extras e Impostos quando for reembolso
			oView:HideFolder("PASTAS_VALORES",13,2)
			oView:HideFolder("PASTAS_VALORES",15,2)
			oView:HideFolder("PASTAS_VALORES",16,2)

		Else

			If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE
				oModel:GetModel('G4E_ITENS'):SetNoDeleteLine(.F.)
				oModel:GetModel("G4E_ITENS"):DelAllLine()
				oModel:GetModel('G4E_ITENS'):SetNoDeleteLine(.T.)
			EndIf
			If oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_OPERAC") == "4"
				// oculta as pastas de valores
				oView:HideFolder("PASTAS_VALORES",13,2)
				oView:HideFolder("PASTAS_VALORES",14,2)
				oView:HideFolder("PASTAS_VALORES",15,2)
				oView:HideFolder("PASTAS_VALORES",16,2)
				oView:HideFolder("PASTAS_VALORES",17,2)
				oView:HideFolder("PASTAS_VALORES",18,2)
				// oculta as itens financeiros do fornecedor
				oView:HideFolder('SUBPASTA_FINANCEIRO',3,2)

				// tirando obrigatoriedade dos campos da grid G3R
				oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_TPDOC' , MODEL_FIELD_OBRIGAT, .F.)
				oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_DOC'   , MODEL_FIELD_OBRIGAT, .F.)
				oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_EMISS' , MODEL_FIELD_OBRIGAT, .F.)
				oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_FORNEC', MODEL_FIELD_OBRIGAT, .F.)
				oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_LOJA'  , MODEL_FIELD_OBRIGAT, .F.)
				oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_PROD'  , MODEL_FIELD_OBRIGAT, .F.)
				oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_DESTIN', MODEL_FIELD_OBRIGAT, .F.)
				oModel:GetModel('G3R_ITENS'):GetStruct():SetProperty('G3R_AGEMIS', MODEL_FIELD_OBRIGAT, .F.)
				
				// liberando o preenchimento da aba passageiros
				If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE
					If oModel:GetModel('G3R_ITENS'):GetValue('G3R_DETPAX') <> "1"
						oModel:GetModel('G3R_ITENS'):SetValue('G3R_DETPAX', "1")
					EndIf
				EndIf
			EndIf
			If !Empty(oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG"))
				oView:SelectFolder("PASTAS_VALORES",AScan(aSegm,{|x| AllTrim(x) == AllTrim(oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG")) })  ,2)
				nMinFld := AScan(aSegm,{|x| AllTrim(x) == AllTrim(oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG")) })
			EndIf
		EndIf

	Endif

	//Limpa os GRIDs dos outros segmentos na mudanca (MVC faz a consistencia)
	If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE

		For nItem := 1 To Len(aGridSeg)
			If nItem <> AScan(aSegm,{|x| AllTrim(x) == AllTrim(oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG")) })
				oModel:GetModel(aGridSeg[nItem]):DelAllLine()
			EndIf
		Next nItem

	EndIf
	
	If ValType( oModel:GetModel("G45_ITENS") ) == "O"
		oModel:GetModel("G45_ITENS"):SetNoInsertLine(FwFldGet("G3Q_TPSEG") <> "1")
		oModel:GetModel("G45_ITENS"):SetNoUpdateLine(FwFldGet("G3Q_TPSEG") <> "1")
		oModel:GetModel("G45_ITENS"):SetNoDeleteLine(FwFldGet("G3Q_TPSEG") <> "1")
	EndIf

	If ValType( oView ) == "O"
		If AScan(aGrids,{|x| x[1] == cPasAtual }) > 0
			oView:SelectFolder("PASTAS_VALORES",aGrids[AScan(aGrids,{|x| x[1] == cPasAtual }),2],2)
		Else
			oView:SelectFolder("PASTAS_VALORES",nMinFld,2)
		EndIf
	Endif
	//Atualiza os totalizadores
	If oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_OPERAC") == "2" 
		nTotTaxas := FwFldGet("G3R_TXREE")
	Else
		nTotTaxas := FwFldGet("G3R_TAXA")
	EndIf
	nTotExtras := FwFldGet("G3R_EXTRAS")

	If !IsBlind() .AND. ValType(oTotTaxas) == "O" .AND. ValType(oTotExtras) == "O"  .And. !IsInCallStack('TURA040')
		oTotTaxas:Refresh()
		oTotExtras:Refresh()
	Endif
	T34TOTDM(oModel)	
EndIf

Return(.T.)

//------------------------------------------------------------------------------
/*/{Protheus.doc} TURA34VldPastas
	Valida a troca de pastas da tela para nao permitir edicao de pastas
	relacionadas com conteudo pendente

@param		Nenhum
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function TURA34VldPastas(cPasta,nOrigem,nDestino)
Local oModel   := FwModelActive()
Local lRetorno := .T.
Local oView    := FwViewActive()

//Validacao do Registro de Venda para os Itens de Venda e Visao Financeira
	If cPasta == "PASTAS"
		If nOrigem == 1
			If Empty(oModel:GetModel("G3P_FIELDS"):GetValue("G3P_EMISS")) .Or. Empty(oModel:GetModel("G3P_FIELDS"):GetValue("G3P_CLIENT")) .Or. ;
			   Empty(oModel:GetModel("G3P_FIELDS"):GetValue("G3P_LOJA")) .Or. Empty(oModel:GetModel("G3P_FIELDS"):GetValue("G3P_POSTO")) .Or. ;
			   Empty(oModel:GetModel("G3P_FIELDS"):GetValue("G3P_DESCRI")) .Or. ;
			   ( Empty(oModel:GetModel("G3P_FIELDS"):GetValue("G3P_DESTIN")) .And. nSegmento == SEG_EVENTO )

			   Help(,,"Tura34VldPasta1",,STR0019,1,0) //'Verifique todos os campos obrigatorios da pasta REGISTRO DE VENDA antes de avançar para as outras pastas.'
			   	lRetorno := .F.
			EndIf
		EndIf
		
	EndIf

Return(lRetorno)
//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34VTime
	Valida os campos do Item de Venda
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura34VTime(cCpoValid)
Local lRetorno := .T.
Local oModel   := FwModelActive()
Local oView    := FwViewActive()

If cCpoValid == "G3T_HRINI"
	If	SubStr(FwFldGet("G3T_HRINI"),1,2) < "00" .Or. SubStr(FwFldGet("G3T_HRINI"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3T_HRINI"),4,2) < "00" .Or. SubStr(FwFldGet("G3T_HRINI"),4,2) > "59"
		lRetorno := .F.
	EndIf

ElseIf cCpoValid == "G3T_HRFIM"
	If	SubStr(FwFldGet("G3T_HRFIM"),1,2) < "00" .Or. SubStr(FwFldGet("G3T_HRFIM"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3T_HRFIM"),4,2) < "00" .Or. SubStr(FwFldGet("G3T_HRFIM"),4,2) > "59"
		lRetorno := .F.
	Else
		If FwFldGet("G3T_DTSAID") == FwFldGet("G3T_DTCHEG")
			lRetorno :=  FwFldGet("G3T_HRINI") <= FwFldGet("G3T_HRFIM")
		ElseIf FwFldGet("G3T_DTCHEG") < FwFldGet("G3T_DTSAID")
			lRetorno := .F.
		Endif
	EndIf

ElseIf cCpoValid == "G3U_HRINI"
	If	SubStr(FwFldGet("G3U_HRINI"),1,2) < "00" .Or. SubStr(FwFldGet("G3U_HRINI"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3U_HRINI"),4,2) < "00" .Or. SubStr(FwFldGet("G3U_HRINI"),4,2) > "59"
		lRetorno := .F.
	EndIf

ElseIf cCpoValid == "G3U_HRFIM"
	If	SubStr(FwFldGet("G3U_HRFIM"),1,2) < "00" .Or. SubStr(FwFldGet("G3U_HRFIM"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3U_HRFIM"),4,2) < "00" .Or. SubStr(FwFldGet("G3U_HRFIM"),4,2) > "59"
		lRetorno := .F.
	Else
		If FwFldGet("G3U_DTINI") == FwFldGet("G3U_DTFIM")
			lRetorno :=  FwFldGet("G3U_HRINI") <= FwFldGet("G3U_HRFIM")
		ElseIf FwFldGet("G3U_DTFIM") < FwFldGet("G3U_DTINI")
			lRetorno := .F.
		Endif
	EndIf

ElseIf cCpoValid == "G3V_HRINI"
	If	SubStr(FwFldGet("G3V_HRINI"),1,2) < "00" .Or. SubStr(FwFldGet("G3V_HRINI"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3V_HRINI"),4,2) < "00" .Or. SubStr(FwFldGet("G3V_HRINI"),4,2) > "59"
		lRetorno := .F.
	EndIf

ElseIf cCpoValid == "G3V_HRFIM"
	If	SubStr(FwFldGet("G3V_HRFIM"),1,2) < "00" .Or. SubStr(FwFldGet("G3V_HRFIM"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3V_HRFIM"),4,2) < "00" .Or. SubStr(FwFldGet("G3V_HRFIM"),4,2) > "59"
		lRetorno := .F.
	Else
		If FwFldGet("G3V_DTINI") == FwFldGet("G3V_DTFIM")
			lRetorno :=  FwFldGet("G3V_HRINI") <= FwFldGet("G3V_HRFIM")
		ElseIf FwFldGet("G3V_DTFIM") < FwFldGet("G3V_DTINI")
			lRetorno := .F.
		Endif
	EndIf

ElseIf cCpoValid == "G3W_HRINI"
	If	SubStr(FwFldGet("G3W_HRINI"),1,2) < "00" .Or. SubStr(FwFldGet("G3W_HRINI"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3W_HRINI"),4,2) < "00" .Or. SubStr(FwFldGet("G3W_HRINI"),4,2) > "59"
		lRetorno := .F.
	EndIf

ElseIf cCpoValid == "G3W_HRFIM"
	If	SubStr(FwFldGet("G3W_HRFIM"),1,2) < "00" .Or. SubStr(FwFldGet("G3W_HRFIM"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3W_HRFIM"),4,2) < "00" .Or. SubStr(FwFldGet("G3W_HRFIM"),4,2) > "59"
		lRetorno := .F.
	Else
		If FwFldGet("G3W_DTINI") == FwFldGet("G3W_DTFIM")
			lRetorno :=  FwFldGet("G3W_HRINI") <= FwFldGet("G3W_HRFIM")
		ElseIf FwFldGet("G3W_DTFIM") < FwFldGet("G3W_DTINI")
			lRetorno := .F.
		Endif
	EndIf

ElseIf cCpoValid == "G3X_HRINI"
	If	SubStr(FwFldGet("G3X_HRINI"),1,2) < "00" .Or. SubStr(FwFldGet("G3X_HRINI"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3X_HRINI"),4,2) < "00" .Or. SubStr(FwFldGet("G3X_HRINI"),4,2) > "59"
		lRetorno := .F.
	EndIf

ElseIf cCpoValid == "G3X_HRFIM"
	If	SubStr(FwFldGet("G3X_HRFIM"),1,2) < "00" .Or. SubStr(FwFldGet("G3X_HRFIM"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3X_HRFIM"),4,2) < "00" .Or. SubStr(FwFldGet("G3X_HRFIM"),4,2) > "59"
		lRetorno := .F.
	Else
		If FwFldGet("G3X_DTINI") == FwFldGet("G3X_DTFIM")
			lRetorno :=  FwFldGet("G3X_HRINI") <= FwFldGet("G3X_HRFIM")
		ElseIf FwFldGet("G3X_DTFIM") < FwFldGet("G3X_DTINI")
			lRetorno := .F.
		Endif
	EndIf

ElseIf cCpoValid == "G3Y_HRINI"
	If	SubStr(FwFldGet("G3Y_HRINI"),1,2) < "00" .Or. SubStr(FwFldGet("G3Y_HRINI"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3Y_HRINI"),4,2) < "00" .Or. SubStr(FwFldGet("G3Y_HRINI"),4,2) > "59"
		lRetorno := .F.
	EndIf

ElseIf cCpoValid == "G3Y_HRFIM"
	If	SubStr(FwFldGet("G3Y_HRFIM"),1,2) < "00" .Or. SubStr(FwFldGet("G3Y_HRFIM"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3Y_HRFIM"),4,2) < "00" .Or. SubStr(FwFldGet("G3Y_HRFIM"),4,2) > "59"
		lRetorno := .F.
	Else
		If FwFldGet("G3Y_DTINI") == FwFldGet("G3Y_DTFIM")
			lRetorno :=  FwFldGet("G3Y_HRINI") <= FwFldGet("G3Y_HRFIM")
		ElseIf FwFldGet("G3Y_DTFIM") < FwFldGet("G3Y_DTINI")
			lRetorno := .F.
		Endif
	EndIf

ElseIf cCpoValid == "G3Z_HRINI"
	If	SubStr(FwFldGet("G3Z_HRINI"),1,2) < "00" .Or. SubStr(FwFldGet("G3Z_HRINI"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3Z_HRINI"),4,2) < "00" .Or. SubStr(FwFldGet("G3Z_HRINI"),4,2) > "59"
		lRetorno := .F.
	EndIf

ElseIf cCpoValid == "G3Z_HRFIM"
	If	SubStr(FwFldGet("G3Z_HRFIM"),1,2) < "00" .Or. SubStr(FwFldGet("G3Z_HRFIM"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G3Z_HRFIM"),4,2) < "00" .Or. SubStr(FwFldGet("G3Z_HRFIM"),4,2) > "59"
		lRetorno := .F.
	Else
		If FwFldGet("G3Z_DTINI") == FwFldGet("G3Z_DTFIM")
			lRetorno :=  FwFldGet("G3Z_HRINI") <= FwFldGet("G3Z_HRFIM")
		ElseIf FwFldGet("G3Z_DTFIM") < FwFldGet("G3Z_DTINI")
			lRetorno := .F.
		Endif
	EndIf

ElseIf cCpoValid == "G40_HRINI"
	If	SubStr(FwFldGet("G40_HRINI"),1,2) < "00" .Or. SubStr(FwFldGet("G40_HRINI"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G40_HRINI"),4,2) < "00" .Or. SubStr(FwFldGet("G40_HRINI"),4,2) > "59"
		lRetorno := .F.
	EndIf

ElseIf cCpoValid == "G40_HRFIM"
	If	SubStr(FwFldGet("G40_HRFIM"),1,2) < "00" .Or. SubStr(FwFldGet("G40_HRFIM"),1,2) > "23" .Or. ;
		SubStr(FwFldGet("G40_HRFIM"),4,2) < "00" .Or. SubStr(FwFldGet("G40_HRFIM"),4,2) > "59"
		lRetorno := .F.
	Else
		If FwFldGet("G40_DTINI") == FwFldGet("G40_DTFIM")
			lRetorno :=  FwFldGet("G40_HRINI") <= FwFldGet("G40_HRFIM")
		ElseIf FwFldGet("G40_DTFIM") < FwFldGet("G40_DTINI")
			lRetorno := .F.
		Endif
	EndIf

EndIf

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34VldIV
	Valida os campos do Item de Venda
@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura34VldIV(cCpoValid)

Local aArea      := GetArea()
Local lRetorno   := .T.
Local lErase     := .T.
Local oModel     := FwModelActive()
Local oMdlG3Q    := oModel:GetModel('G3Q_ITENS')
Local oMdlEntid  := oModel:GetModel('ENTIDADE')
Local oView      := FwViewActive()
Local nIV        := 0
Local nIIV       := 0
Local nItem      := 0
Local nValor     := 0
Local cDocto     := ""
Local cAliasQry  := ""
Local cBasTar    := ""
Local nG4A		 := 0
Local cModelo    := ''
Local cHelp	     := ''
Local cCpoForn   := ''
Local cCpoForn2  := ''
Local cCpoForlj  := ''
Local cCpoForlj2 := ''
Local cEntAd   	:= ''

Local lBtnDocAdt	:= FwIsInCallStac("Tur034Adic") .And. oMdlG3Q:GetValue("G3Q_TPDOC") == "4"  

If cCpoValid == "G3Q_OPERAC"
	cModelo := "G3Q_ITENS"

	//Valida se esta em uma alteracao e o item ja existe gravado
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		dbSelectArea("G3Q")
		G3Q->(dbSetOrder(1))	// G3Q_FILIAL+G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ+G3Q_CONINU
		If G3Q->(dbSeek(xFilial("G3Q") + FwFldGet("G3P_NUMID") + FwFldGet("G3Q_IDITEM") + FwFldGet("G3Q_NUMSEQ"))) .AND. !Empty(G3Q->G3Q_OPERAC) .And. G3Q->G3Q_OPERAC <> FwFldGet("G3Q_OPERAC")
			cHelp    := STR0103		// "Não é possível alterar esse campo para Item de Venda já gravado."
			lRetorno := .F.
		EndIf
	Endif

	If lRetorno .and. !(oMdlG3Q:GetValue("G3Q_OPERAC") $ "3") .And. !Empty(oMdlG3Q:GetValue('G3Q_DOCORI')) // "2|3" -> PCDEF-97309
		cHelp    := STR0132		// "Não é possível alterar esse campo quando o Documento de Origem está preenchido."
		lRetorno := .F.

	ElseIf lRetorno .and. oMdlG3Q:GetValue("G3Q_OPERAC") $ "2|4" .And. oMdlG3Q:GetValue('G3Q_DESPOP') == "1"
		cHelp    := STR0154		// "Não é possivel utilizar esta Operação para Despesas Operacionais."
		lRetorno := .F.
	EndIf

	If lRetorno
		Tura34ChgFld()
	EndIf

ElseIf cCpoValid == "G3Q_PRECAG" .And. !IsInCallStack("Tura038") .And. !IsInCallStack("Tura039") 
	cModelo := "G3Q_ITENS"

	If FwFldGet("G3Q_OPERAC") == "3"
		lRetorno := .T.
	ElseIf FwFldGet("G3Q_PRECAG") > 0 .Or. ( FwFldGet("G3Q_TPDOC") $ '1|2|3|5|6|7|8' .And. FwFldGet("G3Q_PRECAG") >= 0) 
		lRetorno := .T.
	ElseIf FwFldGet("G3Q_PRECAG") == 0 .And. IsInCallStack("TURXACMN")
		lRetorno := .T.
	ElseIf FwFldGet("G3Q_PRECAG") <= 0 .And. (FwFldGet("G3Q_OPERAC") == '2' .Or. FwFldGet("G3Q_ACERTO") == '1') 
		lRetorno := .T. 	
	EndIf

ElseIf cCpoValid $ "G44_TARBAS|G46_VLBASE|G47_VLUNIT|G49_BASE"

	Do Case 
		Case cCpoValid == "G44_TARBAS"
			cModelo := "G44_ITENS"
			nValor  := oModel:GetValue('G44_ITENS', 'G44_TARBAS')
			 
		Case cCpoValid == "G46_VLBASE"
			cModelo := "G46_ITENS"
			nValor  := oModel:GetValue('G46_ITENS', 'G46_VLBASE')
			
		Case cCpoValid == "G47_VLUNIT"
			cModelo := "G47_ITENS"
			nValor  := oModel:GetValue('G47_ITENS', 'G47_VLUNIT')
		
		Case cCpoValid == "G49_BASE"
			cModelo := "G49_ITENS"
			nValor  := oModel:GetValue('G49_ITENS', 'G49_BASE')
	EndCase

	If nValor >= 0 .Or. (nValor < 0 .And. (FwFldGet("G3Q_OPERAC") $ '2|3' .Or. FwFldGet("G3Q_ACERTO") == '1')) 
		lRetorno := .T. 	
	Else
		lRetorno := .F.
	EndIf
	
ElseIf cCpoValid == "G3Q_TPDOC"
	cModelo := "G3Q_ITENS"

	// Valida se esta em uma alteracao e o item ja existe gravado
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		dbSelectArea("G3Q")
		G3Q->(dbSetOrder(1))	// G3Q_FILIAL+G3Q_NUMID+G3Q_IDITEM+G3Q_NUMSEQ+G3Q_CONINU
		If G3Q->(dbSeek(xFilial("G3Q") + FwFldGet("G3P_NUMID") + FwFldGet("G3Q_IDITEM") + FwFldGet("G3Q_NUMSEQ"))) .AND. !Empty(G3Q->G3Q_OPERAC) .And. G3Q->G3Q_OPERAC <> FwFldGet("G3Q_OPERAC")
			cHelp    := STR0103		// "Não é possível alterar esse campo para Item de Venda já gravado."
			lRetorno := .F.
		EndIf
	EndIf

	If ( lRetorno .And. oMdlG3Q:GetValue('G3Q_TPDOC') $ "1|2|3" )	//== '1'
		oMdlG3Q:LoadValue('G3Q_DOCORI', Space(TamSX3('G3Q_DOCORI')[1]))
		lRetorno := .T.
	EndIf

	If ( lRetorno .And. !(oMdlG3Q:GetValue('G3Q_TPDOC') $ '2|3') .And. oMdlG3Q:GetValue('G3Q_OPERAC') == '1' )
		oMdlG3Q:LoadValue('G3Q_CONJUG', 0)
		lRetorno := .T.
	EndIf

	If ( lRetorno .and. (!lBtnDocAdt .And. FwFldGet("G3Q_TPDOC") $ "4") )
		cHelp    := STR0027		// "Tipo de Documento inválido, opção disponível apenas para atualização automática pelo sistema."
		lRetorno := .F.
	EndIf

	If ( lRetorno .And. !(oMdlG3Q:GetValue("G3Q_TPDOC") $ "2|3|5|7|8") )	//trocar por oModel:GetValue("G3Q_TPDOC") $ "1|2|3|5|7|8"
	
		If oMdlG3Q:GetValue("G3Q_OPERAC") == "3"
			cHelp    := STR0028		// "Tipo de Documento inválido para essa Operação."
			lRetorno := .F.
		EndIf
		
	EndIf
	
	If lRetorno .And. (FwFldGet('G3Q_OPERAC') $ '1|3') .And. ( !(FwFldGet("G3Q_TPDOC") $ "1|2|3|5|7|8") .And. !lBtnDocAdt )  
		cHelp    := STR0028		// "Tipo de Documento inválido para essa Operação."
		lRetorno := .F.
	EndIf
	
	If lRetorno .And. (FwFldGet('G3Q_OPERAC') == '2') .And. !(FwFldGet("G3Q_TPDOC") $ "1|2|3|6|7|8")  
		cHelp    := STR0028		// "Tipo de Documento inválido para essa Operação."
		lRetorno := .F.
	EndIf
	

ElseIf cCpoValid == "G3Q_DOCORI"
	cModelo := "G3Q_ITENS"

	If !Empty(FwFldGet("G3Q_DOCORI"))
		If FwFldGet("G3Q_NUMSEQ") <> "01"
			cHelp := STR0029	// "Permitido informar apenas para a sequência 01"
			lRetorno := .F.
		EndIf
	EndIf

	If lRetorno 
		If (!FwFldGet("G3Q_OPERAC") == '1' .AND. FwFldGet("G3Q_TPDOC") <> '5')
			If !FwFldGet("G3Q_OPERAC") $ "2|3"  // 2|3 -> PCDEF-97309 
				cHelp    := STR0079		// "Informe o Documento Original apenas para a operação de REEMBOLSO ou REEMISSÃO"
				lRetorno := .F.
			EndIf
		EndIf	
	EndIf

	//Valida se o documento original pertence ao mesmo RV
	If lRetorno .And. FwFldGet("G3Q_OPERAC") == "2"
		dbSelectArea("G3Q")
		G3Q->(dbSetOrder(2))	// G3Q_FILIAL+G3Q_DOC
		If G3Q->(dbSeek(xFilial("G3Q") + FwFldGet("G3Q_DOCORI")))

			//Achou? então só pode se for da mesma venda e de um documento com origem nesta venda
			lRetorno := .F.
	
			//Se é da mesma venda, ok
			While G3Q->(!Eof()) .And. G3Q->(G3Q_FILIAL+G3Q_DOC) == xFilial("G3Q")+FwFldGet("G3Q_DOCORI")
				If FwFldGet("G3P_NUMID") == G3Q->G3Q_NUMID
					lRetorno := .T.
					Exit
				EndIf
	
				G3Q->(dbSkip())
			EndDo
			G3Q->(dbCloseArea())
			
			If lRetorno
				nIV      := oModel:GetModel("G3Q_ITENS"):GetLine()
				cDocto   := FwFldGet("G3Q_DOCORI")
				lRetorno := .F.
	
				For nItem := 1 To oModel:GetModel("G3Q_ITENS"):Length()
					If nItem <> nIV
						oModel:GetModel("G3Q_ITENS"):GoLine(nItem)
						//Se localiza o documento com a origem na venda, ok
						If AllTrim(oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_DOC")) == AllTrim(cDocto)
							lRetorno := .T.
							cBasTar:=oModel:GetModel("G44_ITENS"):GetValue("G44_BASTAR")
							Exit
						EndIf
					EndIf
				Next nItem
	
				oModel:GetModel("G3Q_ITENS"):GoLine(nIV)

				If !lRetorno
					cHelp := STR0080	// "Número de Documento de Origem não é válido."
				Else
					//Gatilha a base tarifaria
					If FwFldGet("G3Q_OPERAC") == "2" // -> PCDEF-97309
						oModel:GetModel("G4E_ITENS"):LoadValue("G4E_BASTAR"	,cBasTar)
					EndIf
				EndIf
			Else
				cHelp := STR0133	//	"Documento de Origem pertence a outro Registro de Venda."
			EndIf
		Else
			cDocto   := FwFldGet("G3Q_DOCORI")
			If AllTrim(oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_DOC")) == AllTrim(cDocto)
				cHelp    := STR0080		// "Número de Documento de Origem não é válido."
				lRetorno := .F.
			EndIf
		EndIf
	EndIf
	If lRetorno .And. FwFldGet("G3Q_OPERAC") $ "2|3"
		
		If !Empty(FwFldGet("G3Q_DOCORI"))
			If FwFldGet("G3Q_TPDOC") == "2"
				If Len(AllTrim(FwFldGet("G3Q_DOCORI"))) <> 10 //TPDOC 2 -> Bilhete
					lRetorno := .F.
					cHelp    := STR0181		// "Tamanho do código do bilhete: 10 caracteres"
				ElseIf UPPER(FwFldGet("G3Q_DOCORI")) <> LOWER(FwFldGet("G3Q_DOCORI"))
					lRetorno := .F.
					cHelp    := STR0184		// "Permitido apenas valores numéricos"
				EndIf
			
			ElseIf FwFldGet("G3Q_TPDOC") == "3" 
				If Len(ALlTrim(FwFldGet("G3Q_DOCORI"))) <> 6 .And. Len(ALlTrim(FwFldGet("G3Q_DOCORI"))) <> 8 //TPDOC 3 -> Localizador
					lRetorno := .F.
					cHelp    := STR0182		// "Tamanho do código do localizador: 6 ou 8 caracteres."
				ElseIf FwFldGet("G3Q_DOCORI") <> UPPER(FwFldGet("G3Q_DOCORI"))
					lRetorno := .F.
					cHelp    := STR0183		// "Informe somente letras maiúsculas para o localizador."
				EndIf
			ElseIf FwFldGet("G3Q_TPDOC") $ "5|6|7|8" 
				If Len(AllTrim(FwFldGet("G3Q_DOCORI"))) <> 10 .AND. Len(AllTrim(FwFldGet("G3Q_DOCORI"))) <> 8 .AND. Len(AllTrim(FwFldGet("G3Q_DOCORI"))) <> 6
					lRetorno := .F.
					cHelp    := STR0190		// "Valor não permitido. Tamanho do código do Bilhete: 10 caracteres - Localizador: 6 ou 8 caracteres."
				ElseIf Len(AllTrim(FwFldGet("G3Q_DOCORI"))) == 10 .AND. UPPER(FwFldGet("G3Q_DOCORI")) <> LOWER(FwFldGet("G3Q_DOCORI"))	// Bilhete
					lRetorno := .F.
					cHelp    := STR0184		// "Permitido somente valores numéricos."
				ElseIf	(Len(ALlTrim(FwFldGet("G3Q_DOCORI"))) == 6 .OR. Len(ALlTrim(FwFldGet("G3Q_DOCORI"))) == 8) .AND. FwFldGet("G3Q_DOCORI") <> UPPER(FwFldGet("G3Q_DOCORI"))
					lRetorno := .F.
					cHelp    := STR0183		// "Informe somente letras maiúsculas para o localizador."
				EndIf
			EndIf
		EndIf
	EndIf

ElseIf cCpoValid == "G3Q_PROD"
	cModelo := "G3Q_ITENS"

	If Empty(FwFldGet("G3Q_TPDOC"))
		lRetorno := .F.
	EndIf

	If lRetorno
		dbSelectArea("SB1")
		SB1->(dbSetOrder(1))	// B1_FILIAL+B1_COD
		If SB1->(dbSeek(xFilial("SB1") + FwFldGet("G3Q_PROD")))
			dbSelectArea("SBM")
			SBM->(dbSetOrder(1))	// BM_FILIAL+BM_GRUPO
			If SBM->(dbSeek(xFilial("SBM")+SB1->B1_GRUPO ))
				If Empty(SBM->BM_TPSEGP)
					lRetorno := .F.
				EndIf

				If lRetorno .And.	( (FwFldGet("G3Q_TPDOC") == "1" .And. SBM->BM_TPSEGP == "1") .Or. (FwFldGet("G3Q_TPDOC") $ "2|3|5|6|7|8" .And. SBM->BM_TPSEGP <> "1"))//lRetorno .And.	( (FwFldGet("G3Q_TPDOC") == "1" .And. SBM->BM_TPSEGP == "1") .Or. (FwFldGet("G3Q_TPDOC") == "4" .And. SBM->BM_TPSEGP <> "B" ) .Or. (FwFldGet("G3Q_TPDOC") $ "2|3|5|6|7|8" .And. SBM->BM_TPSEGP <> "1"))
					lRetorno := .F.
				EndIf
			Else
				lRetorno := .F.
			EndIf
		Else
			lRetorno := .F.
		EndIf
	EndIf

	If !lRetorno
		cHelp := STR0069	// "O Grupo desse Produto não é compatível com o Tipo de Documento do Item de Venda."
	EndIf

ElseIf cCpoValid == "G3Q_DOC"
	cModelo := "G3Q_ITENS"

	If FwFldGet("G3Q_OPERAC") $ "1|2|3"
		If !Empty(FwFldGet("G3Q_DOC"))
			If FwFldGet("G3Q_TPDOC") == "2"
				If Len(AllTrim(FwFldGet("G3Q_DOC"))) <> 10 //TPDOC 2 -> Bilhete
					lRetorno := .F.
					cHelp    := STR0181		// "Tamanho do código do bilhete: 10 caracteres."
				ElseIf UPPER(FwFldGet("G3Q_DOC")) <> LOWER(FwFldGet("G3Q_DOC"))
					lRetorno := .F.
					cHelp    := STR0184 	// "Permitido somente valores numéricos."
				EndIf
			
			ElseIf FwFldGet("G3Q_TPDOC") == "3" 
				If Len(ALlTrim(FwFldGet("G3Q_DOC"))) <> 6 .And. Len(ALlTrim(FwFldGet("G3Q_DOC"))) <> 8 //TPDOC 3 -> Localizador
					lRetorno := .F.
					cHelp    := STR0182		// "Tamanho do código do localizador: 6 ou 8 caracteres."
				ElseIf FwFldGet("G3Q_DOC") <> UPPER(FwFldGet("G3Q_DOC"))
					lRetorno := .F.
					cHelp    := STR0183		// "Informe somente letras maiúsculas para o localizador."
				EndIf
			ElseIf FwFldGet("G3Q_TPDOC") $ "5|6|7|8" 
				If Len(AllTrim(FwFldGet("G3Q_DOC"))) <> 10 .AND. Len(AllTrim(FwFldGet("G3Q_DOC"))) <> 8 .AND. Len(AllTrim(FwFldGet("G3Q_DOC"))) <> 6
					lRetorno := .F.
					cHelp    := STR0190		// "Valor não permitido. Tamanho do código do Bilhete: 10 caracteres - Localizador: 6 ou 8 caracteres."
				ElseIf Len(AllTrim(FwFldGet("G3Q_DOC"))) == 10 .AND. UPPER(FwFldGet("G3Q_DOC")) <> LOWER(FwFldGet("G3Q_DOC"))// Bilhete
					lRetorno := .F.
					cHelp    := STR0184		// "Permitido somente valores numéricos."
				ElseIf (Len(ALlTrim(FwFldGet("G3Q_DOC"))) == 6 .OR. Len(ALlTrim(FwFldGet("G3Q_DOC"))) == 8) .AND. FwFldGet("G3Q_DOC") <> UPPER(FwFldGet("G3Q_DOC"))
					lRetorno := .F.
					cHelp    := STR0183		// "Informe somente letras maiúsculas para o localizador."
				EndIf	
			EndIf
		EndIf
	EndIf
	
ElseIf cCpoValid $ "G3R_FORNEC/G3R_LOJA/G3R_FORREP/G3R_LOJREP" .And. !IsInCallStack('TURA048')
	cModelo := "G3R_ITENS"

	If cCpoValid $ "G3R_FORNEC/G3R_LOJA"
		cCpoForn	:= TurRemChEsp(oModel:GetValue("G3R_ITENS","G3R_FORNEC"))
		cCpoForlj	:= TurRemChEsp(oModel:GetValue("G3R_ITENS","G3R_LOJA"))

		cCpoForn2	:= oModel:GetValue("G3R_ITENS","G3R_FORNEC")
		cCpoForlj2	:= oModel:GetValue("G3R_ITENS","G3R_LOJA")
	Else
		cCpoForn	:= TurRemChEsp(oModel:GetValue("G3R_ITENS","G3R_FORREP"))
		cCpoForlj	:= TurRemChEsp(oModel:GetValue("G3R_ITENS","G3R_LOJREP"))

		cCpoForn2	:= oModel:GetValue("G3R_ITENS","G3R_FORREP")
		cCpoForlj2	:= oModel:GetValue("G3R_ITENS","G3R_LOJREP")
	Endif
	
	If !Empty(cCpoForn) .And. !Empty(cCpoForlj)
	
		cAliasQry := GetNextAlias()
		BeginSql Alias cAliasQry
			SELECT A2_COD,A2_LOJA,G4T_GRUPO, G4S_REPORT, G4R.R_E_C_N_O_ AS G4R_RECNO
			FROM %Table:SA2% SA2
				LEFT JOIN %Table:G4R% G4R ON
					G4R.G4R_FILIAL	= %xFilial:G4R% AND
					G4R.G4R_FORNEC	= SA2.A2_COD	AND 
					G4R.G4R_LOJA		= SA2.A2_LOJA	AND 
					G4R.%NotDel%
				LEFT JOIN %Table:G4T% G4T ON
					G4T.G4T_FILIAL	= %xFilial:G4T% AND 
					G4T.G4T_FORNEC	= G4R.G4R_FORNEC AND 
					G4T.G4T_LOJA		= G4R.G4R_LOJA AND 
					G4T.G4T_GRUPO		= %Exp:TurRemChEsp( oModel:GetValue("G3Q_ITENS","G3Q_GRPPRD") )% AND 
					G4T.%NotDel%
				LEFT JOIN %Table:G4S% G4S ON 
					G4S.G4S_FILIAL	= %xFilial:G4S% AND 
					G4S.G4S_FORNEC	= G4R.G4R_FORNEC AND 
					G4S.G4S_LOJA		= G4R.G4R_LOJA AND 
					G4S.%NotDel%
				
			WHERE 
				SA2.A2_FILIAL		= %xFilial:SA2% AND
				SA2.A2_COD			= %Exp:cCpoForn% AND 
				SA2.A2_LOJA		= %Exp:cCpoForlj% AND
				SA2.%NotDel%
		EndSql
		dbSelectArea("G4R")
		If (cAliasQry)->(!Eof())
			If Empty((cAliasQry)->G4S_REPORT)
				lRetorno := .F.
				cHelp    := STR0209 	// "Fornecedor não possui Complemento cadastrado."
			ElseIf cCpoValid $ "G3R_FORNEC/G3R_LOJA" .and. Empty((cAliasQry)->G4T_GRUPO) 
				lRetorno := .F.
				cHelp    := STR0076 	// "Fornecedor não pertence ao Grupo de Produtos do Item de Venda."
			ElseIf cCpoValid $ "G3R_FORREP/G3R_LOJREP" .and. (cAliasQry)->G4S_REPORT <> '1'
				lRetorno := .F.
				cHelp    := STR0210		// "Fornecedor não é de Reporte."
			ElseIf FieldPos("G4R_MSBLQL") > 0 
				G4R->(DbGoTo((cAliasQry)->G4R_RECNO))
				If G4R->G4R_MSBLQL == "1"
					cHelp    := STR0229		// "Esse Fornecedor está bloqueado para uso."
					lRetorno := .F. 
				Endif
			Endif 
		Else
			lRetorno := .F.
			cHelp    := STR0211		// "Fornecedor não existe." 
		EndIf
		G4R->(DbCloseArea())	
		(cAliasQry)->(dbCloseArea())
		
	Endif
	
ElseIf cCpoValid $ "G3R_POSTOR" .And. !IsInCallStack('TURA048')
	cModelo := "G3R_ITENS"

	dbSelectArea("G3M")
	G3M->(dbSetOrder(1))	// G3M_FILIAL+G3M_CODIGO
	If !G3M->(dbSeek(xFilial("G3M") + oModel:GetValue("G3R_ITENS", "G3R_POSTOR")))
		lRetorno := .F.
	EndIf

ElseIf cCpoValid $ "G3Q_ITENS"
	cModelo := "G3Q_ITENS"

	If !oModel:GetModel("G3Q_ITENS"):VldLineData(.F.)
		lRetorno := .F.
		cHelp    := STR0077		// "Verifique os campos obrigatórios do Item de Venda antes de prosseguir."
	EndIf

//Fornecedor e loja do segmento AEREO
ElseIf cCpoValid $ "G3T_CODFOR|G3T_LOJAF" .And. !IsInCallStack('TURA048')
	lRetorno := ExistCpo("SA2",oModel:GetModel("G3T_ITENS"):GetValue("G3T_CODFOR")+IIf(cCpoValid=="G3T_LOJAF",oModel:GetModel("G3T_ITENS"):GetValue("G3T_LOJAF"),""))

	If lRetorno .AND. !Empty(oModel:GetModel("G3T_ITENS"):GetValue("G3T_LOJAF"))
		lRetorno := .F.

		dbSelectArea("SA2")
		SA2->(dbSetOrder(1))	// A2_FILIAL+A2_COD+A2_LOJA
		If cCpoValid == "G3T_LOJAF" .AND. SA2->(dbSeek(xFilial("SA2") + oModel:GetModel("G3T_ITENS"):GetValue("G3T_CODFOR") + AllTrim(oModel:GetModel("G3T_ITENS"):GetValue("G3T_LOJAF"))))
			dbSelectArea("G4S")
			G4S->(dbSetOrder(1))
			If G4S->(dbSeek(xFilial("G4S")+SA2->A2_COD+SA2->A2_LOJA )) .And. G4S->G4S_TIPO == "1"
				lRetorno := .T.
			EndIf
			G4S->(DbCloseArea())
		Else
			lRetorno := .T.
		EndIf
	EndIf

ElseIf cCpoValid == "G3P_DTFIM" //Não está chamando de lugar nenhum
	cModelo  := "G3P_FIELDS"
	lRetorno := Empty(FwFldGet("G3P_DTINI") + FwFldGet("G3P_DTFIM")) .Or. FwFldGet("G3P_DTINI") <= FwFldGet("G3P_DTFIM")

ElseIf cCpoValid $ "G3T_CLASRV"
	cModelo := "G3T_ITENS"

	cAliasQry := GetNextAlias()
	BeginSql Alias cAliasQry
		SELECT COUNT(*) AS TOTREG
		FROM %Table:G3C% G3C
		WHERE G3C.G3C_FILIAL = %xFilial:G3C% AND G3C.%NotDel% AND
		      G3C.G3C_CODFOR = %Exp:Iif(cCpoValid == "G3T_CLASRV",FwFldGet("G3T_CODFOR"),FwFldGet("G3R_FORNEC"))% AND G3C.G3C_LJFOR = %Exp:Iif(cCpoValid == "G3T_CLASRV",FwFldGet("G3T_LOJAF"),FwFldGet("G3R_LOJA"))% AND
		      G3C.G3C_CODIGO = %Exp:&(ReadVar())%
	EndSql

	If (cAliasQry)->(Eof()) .Or. (cAliasQry)->TOTREG <= 0
		lRetorno := .F.
		cHelp    := STR0085	// "Classe de Serviço não está associada ao Fornecedor e Loja informado."
	EndIf

	(cAliasQry)->(dbCloseArea())

ElseIf cCpoValid == "G3T_IDINTE" .And. !IsInCallStack('TURA048')
	cModelo := "G3T_ITENS"

	cAliasQry := GetNextAlias()
	BeginSql Alias cAliasQry
		SELECT COUNT(*) AS TOTREG
		FROM %Table:G3T% G3T
		WHERE	G3T.G3T_FILIAL = %xFilial:G3T% AND
				G3T.%NotDel% AND
		  		G3T.G3T_IDINTE = %Exp: oModel:GetModel("G3T_ITENS"):GetValue("G3T_IDINTE") %

	EndSql

	(cAliasQry)->(dbGoTop())
	If !(cAliasQry)->(Eof()) .And. (cAliasQry)->TOTREG > 0
		lRetorno := .F.
	EndIf
	(cAliasQry)->(dbCloseArea())

	If lRetorno

		nValor := oModel:GetModel("G3Q_ITENS"):GetLine()
		nItem  := oModel:GetModel("G3T_ITENS"):GetLine()
		cDocto := oModel:GetModel("G3T_ITENS"):GetValue("G3T_IDINTE")

		For nIIV := 1 To oModel:GetModel("G3Q_ITENS"):Length()
			oModel:GetModel("G3Q_ITENS"):GoLine(nIIV)

			For nIV := 1 To oModel:GetModel("G3T_ITENS"):Length()
				oModel:GetModel("G3T_ITENS"):GoLine(nIV)
				If !oModel:GetModel("G3T_ITENS"):IsDeleted() .And. ;
					oModel:GetModel("G3T_ITENS"):GetValue("G3T_IDINTE") == cDocto
					If nIIV <> nValor .Or. ;
						nIV <> nItem
						lRetorno := .F.
					EndIf
				EndIf
			Next nIV

		Next nIIV

		oModel:GetModel("G3Q_ITENS"):GoLine(nValor)
		oModel:GetModel("G3T_ITENS"):GoLine(nItem)

	EndIf

	If !lRetorno
		cHelp := STR0136	// "Código de Segmento Interno já utilizado."
	EndIf

ElseIf cCpoValid == "G3E_CODIGO"
	cModelo := "ENTIDADE"

	cEntAd := oMdlEntid:GetValue("G3E_CODIGO")
	If !Empty(cEntAd)
		// Verifica se existe entidade adicional para o cliente loja e se não está bloqueada
		If lRetorno := Tura34VlEnt( , , cEntAd, , , cModelo, "G3E_CODIGO")
			
			//Valida que a entidade de rateio não pode ser diferente da entidade de quebra do complemento
			//Se não existir entidade de quebra, permite o rateio para qualquer entidade 
			DbSelectarea("G67")
			G67->(DbsetOrder(2))	// G67_FILIAL+G67_CODIGO+G67_TIPO+G67_TPAGRU+G67_BASE
			If G67->(DbSeek(xFilial("G67") + oMdlG3Q:GetValue("G3Q_CLICMP") + "1" + "1" + "1")) .And. G67->G67_CODEAD <> cEntAd
				lRetorno := .F.
				cHelp    := STR0244 	// "Entidade diferente da configurada como Quebra de Fatura no cadastro de Complemento do Cliente."
			Else
				If oModel:GetModel("G4A_ITENS"):GetValue("G4A_TPENT") <> cEntAd
					If Empty(oModel:GetModel("G4A_ITENS"):GetValue("G4A_TPENT"))
						If oModel:GetModel("G4A_ITENS"):IsDeleted()
							nItem := oModel:GetModel("G4A_ITENS"):AddLine()
						Else
							nItem := 1
						EndIf	
					Else
						If IsBlind() .OR. FwAlertYesNo("",STR0122) //"Confirma a alteracao da entidade adicional ?"
					  		//Apaga todas as linhas
					  		For nG4A := 1 To oModel:GetModel("G4A_ITENS"):Length()
						  		oModel:GetModel("G4A_ITENS"):GoLine(nG4A)
						  		oModel:GetModel("G4A_ITENS"):DeleteLine()
						  	Next nItem
					   		nItem := oModel:GetModel("G4A_ITENS"):AddLine()
				   		Endif
					EndIf
	
					If nItem > 0
				   		oModel:GetModel("G4A_ITENS"):GoLine(nItem)
						oModel:GetModel("G4A_ITENS"):SetValue("G4A_TPENT"	,cEntAd)
						oModel:GetModel("G4A_ITENS"):SetValue("G4A_LOJA"	,oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_LOJA"))
					Else
						lRetorno := .F.
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

ElseIf cCpoValid == "G4A_ITEM"
	cModelo := "G4A_ITENS"

	cCliente := oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_CLIENT")
	cLoja    := oModel:GetModel("G4A_ITENS"):GetValue("G4A_LOJA")
	cEntAd   := oModel:GetModel("G4A_ITENS"):GetValue("G4A_TPENT")
	lValida  := .F.
	If lRetorno := Tura34VlEnt(cCliente, cLoja, cEntAd, NIL, @lValida, cModelo, cCpoValid)
		If lValida
			lRetorno := Empty(oModel:GetModel("G4A_ITENS"):GetValue("G4A_ITEM")) .or. ExistCpo('G3G',cCliente+cLoja+cEntAd+oModel:GetModel("G4A_ITENS"):GetValue("G4A_ITEM")) 
		EndIf
	EndIf

ElseIf cCpoValid == "G4B_ITEM"
	cModelo := "G4B_ITENS"

	cCliente := oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_CLIENT")
	cLoja	  := oModel:GetModel("G4B_ITENS"):GetValue("G4B_LOJA")
	cEntAd   := oModel:GetModel("G4B_ITENS"):GetValue("G4B_TPENT")
	lValida  := .F.
	If lRetorno := Tura34VlEnt(cCliente, cLoja, cEntAd, NIL, @lValida, cModelo, cCpoValid)
		If lValida
			lRetorno := Empty(oModel:GetModel("G4B_ITENS"):GetValue("G4B_ITEM")) .or. ExistCpo('G3G',cCliente+cLoja+cEntAd+oModel:GetModel("G4B_ITENS"):GetValue("G4B_ITEM")) 
		EndIf
	EndIf

//Campos conferidos conforme dados do documento original
ElseIf cCpoValid == "G4E_TPTAR"
	cModelo := "G4E_ITENS"

	If Empty(FwFldGet("G3Q_DOCORI"))
		lRetorno := .T.
	Else

		dbSelectArea("G3Q")
		G3Q->(dbSetOrder(2))	// G3Q_FILIAL+G3Q_DOC
		If G3Q->(dbSeek(xFilial("G3Q") + AllTrim(FwFldGet("G3Q_DOCORI"))))
			dbSelectArea("G44")
			G44->(dbSetOrder(1))	// G44_FILIAL+G44_NUMID+G44_IDITEM+G44_NUMSEQ
			If G44->(dbSeek(xFilial("G44") + G3Q->G3Q_NUMID + G3Q->G3Q_IDITEM + G3Q->G3Q_NUMSEQ))
				If cCpoValid == "G4E_TPTAR" .And. G44->G44_TPTAR <> FwFldGet("G4E_TPTAR")
					lRetorno := .F.
				EndIf
			EndIf
		EndIf
	EndIf

ElseIf cCpoValid == "G4A_LOJA"
	cModelo := "G4A_ITENS"

	cCliente := FwFldGet("G3Q_CLIENT")
	cLoja	  := oModel:GetModel("G4A_ITENS"):GetValue("G4A_LOJA")
	cEntAd   := oModel:GetModel("G4A_ITENS"):GetValue("G4A_TPENT")

	dbSelectArea("G3F")
	G3F->(dbSetOrder(1))	// G3F_FILIAL+G3F_CODCLI+G3F_LOJA+G3F_TIPO
	If lRetorno := Tura34VlEnt(cCliente, cLoja, cEntAd, , , cModelo, cCpoValid)
		If G3F->G3F_COMPAR <> "1" .And. oModel:GetModel("G4A_ITENS"):GetValue("G4A_LOJA") <> FwFldGet("G3Q_LOJA")
			lRetorno := .F.
			cHelp    := STR0165 	// "Loja do Cliente não compartilha informações."
		EndIf
	EndIf
	
	If lRetorno
		oModel:GetModel("G4A_ITENS"):LoadValue("G4A_ITEM",Criavar("G4A_ITEM"))
		oModel:GetModel("G4A_ITENS"):LoadValue("G4A_DESCIT",Criavar("G4A_DESCIT"))
	EndIf

ElseIf cCpoValid == "G4B_LOJA"
	cModelo := "G4B_ITENS"

	cCliente := FwFldGet("G3Q_CLIENT")
	cLoja	  := oModel:GetModel("G4B_ITENS"):GetValue("G4B_LOJA")
	cEntAd   := oModel:GetModel("G4B_ITENS"):GetValue("G4B_TPENT")
	dbSelectArea("G3F")
	G3F->(dbSetOrder(1))	// G3F_FILIAL+G3F_CODCLI+G3F_LOJA+G3F_TIPO
	If lRetorno := Tura34VlEnt(cCliente, cLoja, cEntAd, , , cModelo, cCpoValid)
		If G3F->G3F_COMPAR <> "1" .And. oModel:GetModel("G4B_ITENS"):GetValue("G4B_LOJA") <> FwFldGet("G3Q_LOJA")
			lRetorno := .F.
			cHelp    := STR0165		// "Loja do Cliente não compartilha informações."
		EndIf
	EndIf

	If lRetorno
		oModel:GetModel("G4B_ITENS"):LoadValue("G4B_ITEM",Criavar("G4B_ITEM"))
		oModel:GetModel("G4B_ITENS"):LoadValue("G4B_DESENT",Criavar("G4B_DESENT"))
	EndIf
ElseIf cCpoValid == "G3R_DETPAX"
	cModelo := "G3R_ITENS"

	If M->G3R_DETPAX == "2"

		If oModel:GetModel("G3S_ITENS"):isEmpty()
			oModel:GetModel("G3S_ITENS"):GoLine(1)
			oModel:GetModel("G3S_ITENS"):LoadValue("G3S_TPPAX"	,"1")
			oModel:GetModel("G3S_ITENS"):LoadValue("G3S_TRATAM"	,"1")
			oModel:GetModel("G3S_ITENS"):LoadValue("G3S_PRINOM"	,AllTrim(FwFldGet("G3P_DESCRI")))
			oModel:GetModel("G3S_ITENS"):LoadValue("G3S_NOMINV"	,AllTrim(FwFldGet("G3P_DESCRI")))
			oModel:GetModel("G3S_ITENS"):LoadValue("G3S_NOME"	,AllTrim(FwFldGet("G3P_DESCRI")))
			Tur034InfA()
		Else

			If lErase := IsBlind() .or. FwAlertYesNo("",STR0129)//"Esta alteração apagará os registros da pasta passageiros. Confirma alteração? "
				For nIV := 1 To oModel:GetModel("G3S_ITENS"):Length()
					oModel:GetModel("G3S_ITENS"):GoLine(nIV)
					If !oModel:GetModel("G3S_ITENS"):isDeleted()
						oModel:GetModel("G3S_ITENS"):DeleteLine()
					EndIf
				Next

				nIV := oModel:GetModel("G3S_ITENS"):AddLine()
				oModel:GetModel("G3S_ITENS"):GoLine(nIV)
				oModel:GetModel("G3S_ITENS"):LoadValue("G3S_TPPAX"	,"1")
				oModel:GetModel("G3S_ITENS"):LoadValue("G3S_TRATAM"	,"1")
				oModel:GetModel("G3S_ITENS"):LoadValue("G3S_PRINOM"	,AllTrim(FwFldGet("G3P_DESCRI")))
				oModel:GetModel("G3S_ITENS"):LoadValue("G3S_NOMINV"	,AllTrim(FwFldGet("G3P_DESCRI")))
				oModel:GetModel("G3S_ITENS"):LoadValue("G3S_NOME"	,AllTrim(FwFldGet("G3P_DESCRI")))
				Tur034InfA()
			Else
				lRetorno := .F.
			EndIf

		EndIf

	Else
		oModel:GetModel("G3R_ITENS"):LoadValue("G3R_QTDPAX"	,0)
		
	EndIf

ElseIf cCpoValid == "G3Q_DESPOP"
	cModelo := "G3Q_ITENS"

		//Valida as alterações do campo G3Q_OPERAC.
	If 	oMdlG3Q:GetValue("G3Q_OPERAC") $ "2|4" .And. oMdlG3Q:GetValue('G3Q_DESPOP') == "1"
		cHelp    := STR0154		// "Não é possivel utilizar esta Operação para Despesas Operacionais."
		lRetorno := .F.
	ElseIf oMdlG3Q:GetValue('G3Q_DESPOP') == "1"
		If IsBlind() .Or. FwAlertYesNo( STR0227, STR0130 ) //"Todos acordos de clientes serão cancelados e excluídos, deseja prosseguir?"
			T34CaAcCli( oModel )		
		Else
			lRetorno := .F.
		EndIf
		
	EndIf
ElseIf cCpoValid == "G4D_CODCAR"
	cModelo := "G4D_ITENS"

	If !Empty(oModel:GetModel("G4D_ITENS"):GetValue("G4D_CODCAR"))
		If oModel:GetModel("G4D_ITENS"):GetValue("G4D_PROPRI") == "1"
			If lRetorno := ExistCpo("G3J",oModel:GetModel("G4D_ITENS"):GetValue("G4D_CODCAR"),1)
				G3J->(DbSetOrder(3))
				If !(lRetorno := G3J->(DbSeek(xFilial("G3J")+oMdlG3Q:GetValue('G3Q_CLIENT')+oMdlG3Q:GetValue('G3Q_LOJA')+oModel:GetModel("G4D_ITENS"):GetValue("G4D_CODCAR")))) 
					Help(,,"Tura34VldIV_"+cCpoValid,,STR0208,1,0)//"Cartão Informado não vinculado ao Cliente do Item de Venda"
				Endif
			Endif
		Else 
			lRetorno := ExistCpo("G3D",oModel:GetModel("G4D_ITENS"):GetValue("G4D_CODCAR"))
		Endif
	Endif
EndIf

If !lRetorno
	oModel:SetErrorMessage(cModelo, cCpoValid, NIL, cCpoValid, "Tura34VldIV_" + cCpoValid, cHelp)
EndIf

RestArea(aArea)

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34VlForma
	Valida a forma de pagamento selecionada

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34VlForma()
Local lRetorno 		:= .F.
Local oModel   		:= FwModelActive()
Local lOrigG3K 		:= .F.
Local cQueryFOP		:= ""
Local cCodFop		:= oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_FORMPG")
Local cCodComple	:= oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_CLICMP")
Local cPessoaCli	:= ""
Local cDestino		:= oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_DESTIN")
Local cCodGrp		:= oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_GRPPRD")

dbSelectArea("SA1")
SA1->(dbSetOrder(1))
If SA1->(dbSeek(xFilial("SA1")+FwFldGet("G3Q_CLIENT")+FwFldGet("G3Q_LOJA") ))
	cPessoaCli := Iif(SA1->A1_PESSOA=="F","1","2")
EndIf

If Empty(cCodComple) .Or. Empty(cPessoaCli) .Or. Empty(cDestino) .Or. Empty(cCodGrp)
	Help(,,"Tura34FormaVazio",,STR0128,1,0) //"Primeiramente preencha o Cliente, Destino e Produto para assim preencher a FOP"
Else

	dbSelectArea("G3N")
	G3N->(dbSetOrder(1))
	If G3N->(dbSeek(xFilial("G3N")+oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_FORMPG") ))
		If FieldPos("G3N_MSBLQL") > 0 .And. G3N->G3N_MSBLQL == "1"
			Help(,,"Tura34FormaBloq",,STR0127,1,0) //"Forma de Pagamento bloqueada."
		Else

			If (nSegmento == 1 .And. !G3N->G3N_CORP) .Or. ;
			   (nSegmento == 2 .And. !G3N->G3N_EVENTO) .Or. ;
			   (nSegmento == 3 .And. !G3N->G3N_LAZER)

				Help(,,"Tura34VlForma",,STR0030,1,0) //'Forma de pagamento nao habilitada para o segmento desse registro de venda'
			Else

				//Fop Restringida
				dbSelectArea("G4O")
				G4O->(dbSetOrder(1))
				If G4O->(dbSeek(xFilial("G4O")+cCodComple+cCodGrp+cCodFop+"1"))
					Help(,,"Tura34VlFormaG3K",,STR0070,1,0) //'Essa forma de pagamento nao esta habilitada para o grupo de produto desse item de venda'
				Else

					//Fop Liberadas
					//???Expressão G3K_DEST <> %Exp:cDestino% esta ao contrario, pois o destino nacional equivale a Internacional entre as tabelas, por isso o sinal de <>...
					cQueryFOP := GetNextAlias()
					BeginSql Alias cQueryFOP
					SELECT CODFOP FROM (
					SELECT G3K_CODFOP CODFOP
					FROM %table:G3K% G3K
					WHERE	G3K_FILIAL = %xFilial:G3K% AND
							G3K_CODGRP = %Exp:cCodGrp% AND
							G3K_CODFOP = %Exp:cCodFop% AND
							(G3K_DEST = '3' OR G3K_DEST <> %Exp:cDestino%) AND
							(G3K_PESSOA = '3' OR G3K_PESSOA = %Exp:cPessoaCli%) AND
				      		G3K.%NotDel%
				   UNION
				   SELECT G4O_FOP CODFOP
					FROM %table:G4O% G4O
					WHERE	G4O_FILIAL = %xFilial:G4O% AND
							G4O_CODGRP = %Exp:cCodGrp% AND
							G4O_FOP = %Exp:cCodFop% AND
							G4O_TIPEXC = '2' AND
				      		G4O.%NotDel%
				    ) TMP
				    EndSql

					If (cQueryFOP)->(!Eof())
						lRetorno := .T.
					Else
						Help(,,"Tura34VlFormaG3K",,STR0070,1,0) //'Essa forma de pagamento nao esta habilitada para o grupo de produto desse item de venda'
					EndIf
					(cQueryFOP)->(dbCloseArea())
				EndIf
			EndIf
		EndIf

		// se for Serviço Próprio, modalidade da FOP deverá ser DIRETO AGENCIA
		If lRetorno .And. oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_OPERAC") == '4'
			dbSelectArea("G3O")
			G3O->(dbSetOrder(1))		// G3O_FILIAL+G3O_CODIGO+G3O_ITEM
			If G3O->(dbSeek(xFilial("G3O") + oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_FORMPG")))
				While G3O->(!EOF()) .And. G3O->(G3O_FILIAL+G3O_CODIGO) == xFilial("G3O")+oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_FORMPG")
					If G3O->G3O_TIPO <> '2'
						lRetorno := .F.
						Help( , , "Tura34VlForDirAge", , STR0152, 1, 0) //"Para Serviço Próprio não pode ser utilizada Forma de Pagamento com tipo diferente de Direto Agência"
						Exit
					EndIf
					G3O->(DbSkip())
				EndDo
			EndIf
			G3O->(dbCloseArea())
		EndIf

		// Se Despesa Operacional não pode usar FOP com Direto Agencia
		If lRetorno .And. oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_DESPOP") == '1'
			dbSelectArea("G3O")
			G3O->(dbSetOrder(1))		// G3O_FILIAL+G3O_CODIGO+G3O_ITEM
			If G3O->(dbSeek(xFilial("G3O") + oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_FORMPG")))
				While G3O->(!EOF()) .And.  G3O->(G3O_FILIAL+G3O_CODIGO) == xFilial("G3O")+oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_FORMPG")
					If G3O->G3O_TIPO $ '2|3|4'
						lRetorno := .F.
						Help( , , "Tura34VlForDespOp", , STR0153, 1, 0) //"Para Despesas Operacionais não pode ser utilizada Forma de Pagamento com tipo Direto Agência"
						Exit
					EndIf
					G3O->(DbSkip())
				EndDo
			EndIf
			G3O->(dbCloseArea())
		EndIf

	Else
		Help(,,"Tura34FormaBloq",,STR0126,1,0) //"Forma de Pagamento não existe"
	EndIf
	G3N->(dbCloseArea())
EndIf

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur34TdOk
	Validacao geral do registro de vendas e suas tabelas associadas

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur34TdOk(oModel,lGravacao,lAvalTpAcd)
Local aInvTpAcd	:= {}
Local lRet      := .T.
Local lExtrang  := .F.
Local lCodPax	:= .T.
Local lIVPax	:= .T.
Local lExistPax := .T.
Local oModelG3Q := oModel:GetModel("G3Q_ITENS")
Local oModelG3R := oModel:GetModel("G3R_ITENS")
Local oModelG3S := oModel:GetModel("G3S_ITENS")
Local oModelG48A 	:= oModel:GetModel("G48A_ITENS")
Local oModelG48B 	:= oModel:GetModel("G48B_ITENS")
Local oModelG4A := Nil
Local nItem     := 0
Local nItemDR	:= 0
Local nSubItem  := 0
Local nLinhas	:= 0
Local nPerc     := 0
Local nDias     := 0
Local nDiasReemb:= 0
Local cDestino  := ""
Local aObrig    := {}
Local aAreaBKP  := GetArea()
Local nItemG3S  := 0
Local lForRep	:= .F.
Local lFopCli 	:= .F.
Local lFopAge 	:= .F.
Local lG4DCli:= .F.
Local lG4DAge:= .F.
Local lG9KCli:= .F.
Local lG9KAge:= .F.
Local lAgrese := .T.
Local lExecTurNat 	:= Findfunction('U_TURNAT')
Local nLinG3U		:= 0
Local cErro		:= ""
Local cSolucao	:= ""
Local nLinAtu		:= 0
Local nX			:= 0
Local nItens		:= 0

Default lGravacao := .T.
DEFAULT lAvalTpAcd	:= .F.

nLinAtu := oModelG3Q:GetLine()

// Valida exclusão do RV
If oModel:GetOperation() == MODEL_OPERATION_DELETE

	For nItem := 1 To oModelG3Q:Length()
		
		oModelG3Q:GoLine(nItem)
		
		If !oModelG3Q:IsDeleted() 
		
			If !T34VldAlt(oModelG3Q:GetValue("G3Q_NUMID"),oModelG3Q:GetValue("G3Q_IDITEM"),oModelG3Q:GetValue("G3Q_NUMSEQ"))
				Help( , , "Tur34TdOk", , STR0170 +". "+ STR0147, 1, 0)
				lRet := .F.
			EndIf
			
			If lRet
				//Valida se tem acordo de Cliente em Apuração
				For nX := 1 To oModelG48A:Length()
					oModelG48A:GoLine(nX)
					If !oModelG48A:IsDeleted()
						If !Empty(oModelG48A:GetValue('G48_CODAPU'))
							lRet := .F.
							Help( , , "Tur34TdOk", , STR0170 +". "+ STR0171, 1, 0)		
							Exit
						EndIf
					EndIf
				Next
			EndIf
		
			If lRet
				//Valida se tem acordo de Cliente em Apuração
				For nX := 1 To oModelG48B:Length()
					oModelG48B:GoLine(nX)
					If !oModelG48B:IsDeleted()
						If !Empty(oModelG48B:GetValue('G48_CODAPU'))
							lRet := .F.
							Help( , , "Tur34TdOk", , STR0170 +". "+ STR0171, 1, 0)		
							Exit
						EndIf
					EndIf
				Next
			EndIf
		
			If lRet .And. !CtbValiDt(,oModelG3Q:GetValue("G3Q_EMISS"),,,,{"TUR001"},)
				lRet := .F.
			EndIf

			If !lRet
				Exit
			EndIf

		EndIf
		
	Next nItem

Else
	
	For nItem := 1 To oModelG3Q:Length()
		oModelG3Q:GoLine(nItem)

		If (oModelG3Q:isUpdated() .Or. oModelG3Q:isInserted()) .And. !oModelG3Q:isDeleted()

			// validando o preenchimento do agente de reserva quando operação for diferente de Venda de Serviço Próprio
			If oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_OPERAC") != '4' .And. Empty(oModel:GetModel("G3R_ITENS"):GetValue("G3R_AGRESE"))
				lAgrese := .F.
				Exit
			Endif

			// Para cada IV, deve conter pelo menos 1 passageiro, Reembolso permitia passageiro vazio (PCDEF-94641)
			lIVPax		:= .F.
			For nItemG3S := 1 to oModelG3S:Length()
				oModelG3S:GoLine(nItemG3S)
				If !oModelG3S:IsDeleted() .And. !Empty( oModelG3S:GetValue("G3S_TPPAX") ) .And. !Empty( oModelG3Q:GetValue( "G3Q_OPERAC" ) )
					lIVPax := .T.
				EndIf
			Next

			If !lIVPax .And. !Empty( oModelG3Q:GetValue( "G3Q_OPERAC" ) )
				lExistPax := .F.
			EndIf

			cDestino := oModelG3Q:GetValue("G3Q_DESTIN") //1 - Nacional
			lExtrang := .F.

			If oModelG3Q:GetValue("G3Q_OPERAC") == "2"
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G4E_ITENS"):Length()
					oModel:GetModel("G4E_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G4E_ITENS"):isDeleted()
						nLinhas++
					EndIf
				Next nSubItem
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") == "1" //Aereo
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G3T_ITENS"):Length()
					oModel:GetModel("G3T_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G3T_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G3T_ITENS"):GetValue("G3T_CODPAX"))
							lCodPax := .F.
						EndIf
						dbSelectArea("G3B")
						G3B->(dbSetOrder(2))
						If (G3B->(dbSeek(xFilial("G3B")+AllTrim(oModel:GetModel("G3T_ITENS"):GetValue("G3T_TERDST")))) .And. G3B->G3B_PAIS <> "105" ) .Or. ;
						   (G3B->(dbSeek(xFilial("G3B")+AllTrim(oModel:GetModel("G3T_ITENS"):GetValue("G3T_TERORI")))) .And. G3B->G3B_PAIS <> "105" )
							lExtrang := .T.
							Exit
						EndIf
					EndIf
				Next nSubItem
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") $ "2" //Hotel ok
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G3U_ITENS"):Length()
					oModel:GetModel("G3U_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G3U_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G3U_ITENS"):GetValue("G3U_CODPAX"))
							lCodPax := .F.
						EndIf
					EndIf
				Next nSubItem
				dbSelectArea("SA2")
				SA2->(dbSetOrder(1))
				If SA2->(dbSeek(xFilial("SA2")+oModel:GetModel("G3R_ITENS"):GetValue("G3R_FORNEC")+oModel:GetModel("G3R_ITENS"):GetValue("G3R_LOJA") ))
					If SA2->A2_PAIS <> "105"
						lExtrang := .T.
					EndIf
				EndIf
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") $ "3" //Carro ok
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G3V_ITENS"):Length()
					oModel:GetModel("G3V_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G3V_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G3V_ITENS"):GetValue("G3V_CODPAX"))
							lCodPax := .F.
						EndIf
						dbSelectArea("G5S")
						G5S->(dbSetOrder(1))
						If (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G3V_ITENS"):GetValue("G3V_CIDRET")))).And. G5S->G5S_PAIS <> "105") .Or. ;
						   (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G3V_ITENS"):GetValue("G3V_CIDDEV")))).And. G5S->G5S_PAIS <> "105")
							lExtrang := .T.
							Exit
						EndIf
					EndIf
				Next nSubItem
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") $ "4" //Rodoviario ok
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G3W_ITENS"):Length()
					oModel:GetModel("G3W_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G3W_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G3W_ITENS"):GetValue("G3W_CODPAX"))
							lCodPax := .F.
						EndIf
						dbSelectArea("G5S")
						G5S->(dbSetOrder(1))
						If (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G3W_ITENS"):GetValue("G3W_CIDEMB")))).And. G5S->G5S_PAIS <> "105") .Or. ;
						   (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G3W_ITENS"):GetValue("G3W_CIDDES")))).And. G5S->G5S_PAIS <> "105")
							lExtrang := .T.
							Exit
						EndIf
					EndIf
				Next nSubItem
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") $ "5" //Cruzeiro ok
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G3Y_ITENS"):Length()
					oModel:GetModel("G3Y_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G3Y_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G3Y_ITENS"):GetValue("G3Y_CODPAX"))
							lCodPax := .F.
						EndIf
						dbSelectArea("G5S")
						G5S->(dbSetOrder(1))
						If (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G3Y_ITENS"):GetValue("G3Y_CIDEMB")))).And. G5S->G5S_PAIS <> "105") .Or. ;
						   (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G3Y_ITENS"):GetValue("G3Y_CIDPRI")))).And. G5S->G5S_PAIS <> "105")
							lExtrang := .T.
							Exit
						EndIf
					EndIf
				Next nSubItem
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") $ "6" //Trem ok
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G3X_ITENS"):Length()
					oModel:GetModel("G3X_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G3X_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G3X_ITENS"):GetValue("G3X_CODPAX"))
							lCodPax := .F.
						EndIf
						dbSelectArea("G5S")
						G5S->(dbSetOrder(1))
						If (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G3X_ITENS"):GetValue("G3X_CIDEMB")))).And. G5S->G5S_PAIS <> "105") .Or. ;
						   (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G3X_ITENS"):GetValue("G3X_CIDDES")))).And. G5S->G5S_PAIS <> "105")
							lExtrang := .T.
							Exit
						EndIf
					EndIf
				Next nSubItem
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") $ "7" //Visto ok
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G42_ITENS"):Length()
					oModel:GetModel("G42_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G42_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G42_ITENS"):GetValue("G42_CODPAX"))
							lCodPax := .F.
						EndIf
					EndIf
				Next nSubItem
				dbSelectArea("SA2")
				SA2->(dbSetOrder(1))
				If SA2->(dbSeek(xFilial("SA2")+oModel:GetModel("G3R_ITENS"):GetValue("G3R_FORNEC")+oModel:GetModel("G3R_ITENS"):GetValue("G3R_LOJA") ))
					If SA2->A2_PAIS <> "105"
						lExtrang := .T.
					EndIf
				EndIf
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") $ "8" //Seguro ok
				nLinhas	:= 0
				lCodPax := .T.
				lExtrang := .T.
				For nSubItem := 1 To oModel:GetModel("G41_ITENS"):Length()
					oModel:GetModel("G41_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G41_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G41_ITENS"):GetValue("G41_CODPAX"))
							lCodPax := .F.
						EndIf
					EndIf
				Next nSubItem
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") $ "9" //Tour ok
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G40_ITENS"):Length()
					oModel:GetModel("G40_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G40_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G40_ITENS"):GetValue("G40_CODPAX"))
							lCodPax := .F.
						EndIf
						dbSelectArea("G5S")
						G5S->(dbSetOrder(1))
						If (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G40_ITENS"):GetValue("G40_CIDEMB")))).And. G5S->G5S_PAIS <> "105") .Or. ;
						   (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G40_ITENS"):GetValue("G40_CIDPRI")))).And. G5S->G5S_PAIS <> "105")
							lExtrang := .T.
							Exit
						EndIf
					EndIf
				Next nSubItem
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") $ "A" //Pacote ok
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G3Z_ITENS"):Length()
					oModel:GetModel("G3Z_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G3Z_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G3Z_ITENS"):GetValue("G3Z_CODPAX"))
							lCodPax := .F.
						EndIf
						dbSelectArea("G5S")
						G5S->(dbSetOrder(1))
						If (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G3Z_ITENS"):GetValue("G3Z_CIDEMB")))).And. G5S->G5S_PAIS <> "105") .Or. ;
						   (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G3Z_ITENS"):GetValue("G3Z_CIDPRI")))).And. G5S->G5S_PAIS <> "105")
							lExtrang := .T.
							Exit
						EndIf
					EndIf
				Next nSubItem
			ElseIf oModelG3Q:GetValue("G3Q_TPSEG") $ "B" //Outros ok
				nLinhas	:= 0
				lCodPax := .T.
				For nSubItem := 1 To oModel:GetModel("G43_ITENS"):Length()
					oModel:GetModel("G43_ITENS"):GoLine(nSubItem)
					If !oModel:GetModel("G43_ITENS"):isDeleted()
						nLinhas++
						If Empty(oModel:GetModel("G43_ITENS"):GetValue("G43_CODPAX"))
							lCodPax := .F.
						EndIf
						dbSelectArea("G5S")
						G5S->(dbSetOrder(1))
						If !Empty(oModel:GetModel("G43_ITENS"):GetValue("G43_CIDEMB"))
							If (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G43_ITENS"):GetValue("G43_CIDEMB")))).And. G5S->G5S_PAIS <> "105")
								lExtrang := .T.
								Exit
							EndIf
						EndIf
						If !Empty(oModel:GetModel("G43_ITENS"):GetValue("G43_CIDDES"))
							If (G5S->(dbSeek(xFilial("G5S")+AllTrim(oModel:GetModel("G43_ITENS"):GetValue("G43_CIDDES")))).And. G5S->G5S_PAIS <> "105")
								lExtrang := .T.
								Exit
							EndIf
						EndIf
					EndIf
				Next nSubItem
			EndIf
			
			If !IsInCallStack("Tura038") .And. !IsInCallStack("Tura039") .And. !IsInCallStack('TURA040') .And. !IsInCallStack('TURA048')
			
				If oModelG3Q:Length(.T.) > 0 .and. !Empty(oModelG3Q:GetValue("G3Q_OPERAC"))
					If nLinhas <= 0 
						lRet := .F.
						Help(,,"Tur34TdOk_Segmento",,STR0142,1,0) //"Informe os dados do segmento."
						Exit
					ElseIf !lCodPax 
						lRet := .F.
						Help(,,"Tur34TdOk_Segmento",,STR0142,1,0) //"Informe os dados do segmento."
						Exit
					ElseIf oModelG3Q:GetValue("G3Q_OPERAC") <> "2"   
						If !(oModelG3Q:GetValue("G3Q_TPSEG") $ "8") //não validar o seguimento Seguro
							If lExtrang 
								If cDestino == "1"
									lRet := .F.
									Help(,,"Tur34TdOk_Destino",,STR0139,1,0) //"Registro de venda sem caracteristica de destino nacional."
									Exit			
								EndIf
							Else
								If cDestino == "2" 
									lRet := .F.
									Help(,,"Tur34TdOk_Destino",,STR0140,1,0) //"Registro de venda sem caracteristica de destino internacional."
									Exit
								EndIf
							EndIf
						Endif
					EndIf
					// Não pode existir IV sem passageiro( PCDEF-94641 )
					If !lExistPax 
						lRet := .F.
						Help(,,"Tur34TdOk_Pax",,STR0161,1,0) //"Existe IV sem passageiro relacionado."
						Exit
					EndIf
					If oModelG3Q:GetValue("G3Q_PRECAG") == 0 .And. oModelG3Q:GetValue("G3Q_OPERAC") == "4"
						lRet := .F.
						Help(,,"Tur34TdOk_PrecAg",,STR0180,1,0) //"Informe o Preço de Agencia."
						Exit
					EndIf
				Endif
			EndIf	
		
		EndIf
		
		If !FwIsInCallStack("TURA039") .And. !FwIsInCallStack("TURA038") .And. !FwIsInCallStack("TURA038A") .And. !FwIsInCallStack("TURA048")
			If oModelG3R:GetValue('G3R_ACRAUT') != '1' .And.  oModelG3Q:GetValue('G3Q_OPERAC') <> '2' .And. oModelG3Q:GetValue("G3Q_DESC") > (oModelG3Q:GetValue("G3Q_MARKUP") + oModelG3Q:GetValue("G3Q_TAXAAG") + oModelG3Q:GetValue("G3Q_FEE") + oModelG3Q:GetValue("G3Q_TAXADU")) .AND. oModelG3Q:GetValue("G3Q_STATUS") <> '2'
				Help(,,"Tur34TdOk_1",,STR0086,1,0) //"O total do desconto do(s) item(ns) ultrapassa o valor de Mark-up + Taxa Agência + FEE + Taxa DU"
				lRet := .F.
				Exit
			EndIf
		EndIf
		
		aObrig := Tur034Obg()
		If !aObrig[1]
			Help(,,"Tur34TdOk_OBG",,STR0162 + aObrig[2],1,0) //"Existem campos obrigatorios não preenchidos: "
			lRet := .F.
			Exit
		EndIf

		//Valida o rateio do item de venda
		If lRet .AND. !IsInCallStack('TURA040') .And. !IsInCallStack('TURA048') 
			
			oModelG4A := oModel:GetModel("G4A_ITENS")
			nPerc     := 0
			
			For nSubItem := 1 To oModelG4A:Length()
				
				oModelG4A:GoLine(nSubItem)

				If !oModelG4A:IsDeleted() //.And. oModelG4A:IsUpdated() // IsUpdated não valida as linhas que já estão gravadas. Está errado
					
					If oModelG4A:GetValue("G4A_PERRAT") > 0
						
						If !Empty(oModelG4A:GetValue("G4A_ITEM"))
							
							nPerc += oModelG4A:GetValue("G4A_PERRAT")
	
							//Valida o codigo da entidade relacionada
								
								G3F->(DbSetOrder(1))	//G3F_FILIAL+G3F_CODCLI+G3F_LOJA+G3F_TIPO
								
								If ( G3F->(DbSeek(xFilial("G3F") + oModelG3Q:GetValue("G3Q_CLIENT")+oModelG4A:GetValue("G4A_LOJA")+oModelG4A:GetValue("G4A_TPENT"))) )
									
									//Valida, somente se o cadastro da entidade o permite
									If ( G3F->G3F_VALIDA == "1" )
									
										dbSelectArea("G3G")
										G3G->(dbSetOrder(1))
									
										If !G3G->(dbSeek(xFilial("G3G")+oModelG3Q:GetValue("G3Q_CLIENT")+oModelG4A:GetValue("G4A_LOJA")+oModelG4A:GetValue("G4A_TPENT")+oModelG4A:GetValue("G4A_ITEM")))
											lRet := .F.
											Exit
										EndIf
									
								Endif
								
							EndIf
								
						Else
							lRet := .F.
							Exit
						EndIf
					
					EndIf
					
				EndIf
				
			Next nSubItem
			
		EndIf
		
		If !lRet .And. !IsInCallStack('TURA048') .And. !IsInCallStack('TURA040')			
			Help(,,"Tur34TdOk_3",,STR0088,1,0) // "Na ABA rateios um ou mais registro esta com conteudo invalido relacionado ao cliente dos itens de venda."
			Exit
		ElseIf !IsInCallStack('TURA048') .And. !IsInCallStack('TURA040')

			If nPerc <> 0 .And. nPerc <> 100 .And. oModel:GetOperation() != MODEL_OPERATION_DELETE
				Help(,,"Tur34TdOk_2",,STR0087,1,0) // "O percentual de rateio nao totaliza 100%"

				lRet := .F.
				Exit
			EndIf

		EndIf

		//Validar REEMBOLSOS  x regras para reembolso do fornecedor
		If lRet .And. !oModelG3Q:isDeleted()
			If oModelG3Q:GetValue("G3Q_OPERAC") == "2"
				oModelG3R := oModel:GetModel("G3R_ITENS")
				dbSelectArea("G4T")
				G4T->(dbSetOrder(1))
				If G4T->(dbSeek(xFilial("G4T")+oModelG3R:GetValue("G3R_FORNEC")+oModelG3R:GetValue("G3R_LOJA")+oModelG3Q:GetValue("G3Q_GRPPRD") ))
					If G4T->G4T_REEMB == "2"
						lRet := .F.
					EndIf

					If lRet .And. G4T->G4T_PRAZO > 0
						//Valida o periodo da solicitacao do reembolso com base no original
						dbSelectArea("G3Q")
						G3Q->(dbSetOrder(2))
						If G3Q->(dbSeek(xFilial("G3Q")+AllTrim(oModelG3Q:GetValue("G3Q_DOCORI")) )) .And. G3Q->G3Q_NUMID == FwFldGet("G3P_NUMID")
							nDias := dDataBase - G3Q->G3Q_EMISS

							If G4T->G4T_TIPO == "1" //DIAS
								nDiasReemb := G4T->G4T_PRAZO
							ElseIf G4T->G4T_TIPO == "2" //MESES
								nDiasReemb := G4T->G4T_PRAZO * 30
							ElseIf G4T->G4T_TIPO == "3" //ANOS
								nDiasReemb := G4T->G4T_PRAZO * 365
							EndIf

							If nDiasReemb < nDias
								lRet := .F.
							EndIf

						EndIf
					EndIf
				EndIf

				If !lRet
					If !IsBlind()
						Help(,,"Tur34TdOk_Reembolso",,STR0105,1,0)  // "O reembolso indicado nao podera ser confirmado, pois o fornecedor de origem nao permite reembolso ou o prazo maximo para solicitacao foi ultrapassado."
					Else
						oModel:GetModel():SetErrorMessage("G3Q_ITENS","G3Q_DOCORI","G3Q_ITENS","G3Q_DOCORI","Tur34TdOk_Reembolso",STR0105)
					Endif
				EndIf
				
				If lRet
					If Empty(oModel:GetModel("G4E_ITENS"):GetValue("G4E_TXCAMB"))
						lRet := .F.
						If !IsBlind()
							Help(,,"Tur34TdOk_Reembolso",,STR0251,1,0)  // "Taxa de cambio do reembolso não pode ser zerada."
						Else
							oModel:GetModel():SetErrorMessage("G4E_ITENS","G4E_DOCORI","G4E_ITENS","G4E_TXCAMB","Tur34TdOk_Reembolso",STR0251)
						Endif
					EndIf
				EndIf
			
			ElseIf oModelG3Q:GetValue("G3Q_OPERAC") == "3"
			
				If Empty(oModelG3Q:GetValue("G3Q_DOCORI"))
					lRet := .F.
					If !IsBlind()
						Help(,,"Tur34TdOk_Reemissão",,STR0079,1,0)  //Informe o documento original da reemissão
					Else
						oModel:GetModel():SetErrorMessage("G3Q_ITENS","G3Q_DOCORI","G3Q_ITENS","G3Q_DOCORI","Tur34TdOk_Reemissão",STR0079)
					Endif
				EndIf
			
			EndIf
		EndIf

		//Fornecedor nao indicado em caso de itens que nao sejam venda de servico proprio
		// Validação deve ser desconsiderada caso seja integração de PNR onde o fornecedor é informado apenas no AEREO
		If lRet .And. oModelG3Q:isUpdated() .And. !oModelG3Q:isDeleted() .And. !(oModelG3Q:GetValue("G3Q_OPERAC") == "4") .And. !IsInCallStack('TURA048')  
			If	Empty(oModel:GetModel("G3R_ITENS"):GetValue("G3R_FORNEC")) .Or.;
				Empty(oModel:GetModel("G3R_ITENS"):GetValue("G3R_LOJA")) .Or. ;				
				Empty(oModel:GetModel("G3R_ITENS"):GetValue("G3R_MOEDA"))

				If oModelG3Q:GetValue("G3Q_OPERAC") == "2"
					IF	Empty(oModel:GetModel("G4E_ITENS"):GetValue("G4E_MOEDFO")) .Or. ;
			   			Empty(oModel:GetModel("G4E_ITENS"):GetValue("G4E_TPTAR"))
			   			lRet := .F.
			   		EndIf
				Else
					IF	Empty(oModel:GetModel("G44_ITENS"):GetValue("G44_MOEDFO")) .Or. ;
			   			Empty(oModel:GetModel("G44_ITENS"):GetValue("G44_TPTAR"))
			   			lRet := .F.
			   		EndIf
			   	EndIf
				
				If lRet .AND. Empty(oModel:GetModel("G3R_ITENS"):GetValue("G3R_MOEDA"))
					lRet := .F.
				EndIf
				
				If !lRet
					Help(,,"Tur34TdOk_Fornec",,STR0106,1,0) //"Para operacoes que nao seja Venda de Servicos Proprios, e obrigatorio informar o fornecedor e os demais dados no segmento do grupo de produtos (valores, etc)."
					Exit
				EndIF

			EndIf
		EndIf

		//valida base tarifaria
		If lRet .And. oModelG3Q:isUpdated() .And. !oModelG3Q:isDeleted() .And. oModelG3Q:GetValue("G3Q_TPSEG") == "1" /*Aereo*/ .And. oModelG3Q:GetValue("G3Q_OPERAC") <> "4"
			If oModelG3Q:GetValue("G3Q_OPERAC") == "2"
				If Empty(oModel:GetModel("G4E_ITENS"):GetValue("G4E_BASTAR"))
					lRet := .F.
				EndIf
			EndIf
			
			// para integração PNR quando for EMD ou MCO não tem tarifa e sim taxa, por isso essa validação esta sendo desconsiderada
			If !FwIsInCallStack("TURA039") .And. !FwIsInCallStack("TURA038") .And. !FwIsInCallStack("TURA038A") .And. !FwIsInCallStack("TURA048") .And. !FwIsInCallStack("TURA040")
				If !lRet
					Help(,,"Tur34TdOk_Aereo",,STR0137,1,0) //"Informe a base tarifaria para itens do tipo aéreo."
					Exit
				EndIf
			EndIf

		EndIf
		If lRet .And. oModelG3Q:isUpdated() .And. !oModelG3Q:isDeleted() .And. oModelG3Q:GetValue("G3Q_TPSEG") == "2" //Hotel
			If FwFldGet('G44_PLALIM') <> 0
				lRet:= .F.
				For nLinG3U := 1 to oModel:GetModel('G3U_ITENS'):Length()
					If !Empty(oModel:GetModel('G3U_ITENS'):GetValue('G3U_PLALIM',nLinG3U))
						lRet:= .T.
						Exit
					Endif
				Next
				If !lRet
					Help(,,"Tur34TdOk_PlAlim",,STR0202,1,0)//"Quando informado uma Tarifa de Plano Alimentar, deve-se informar pelo menos um Tipo de Plano"
					Exit
				Endif
			Endif
		Endif
		
		If (	!(FwIsInCallStack("TURA039") .And. !FwIsInCallStack("T039ALTRV") .And. !FwIsInCallStack("TA39IAlFOP")) .And. !FwIsInCallStack("TURA038") .And.; 
				!FwIsInCallStack("TURA038A") .And. !FwIsInCallStack("TURA068") .And.; 
				!FwIsInCallStack("TURA048") .And. !FwIsInCallStack("TURA040") .And. !FwIsInCallStack("TURA050") ) 
				
			If lGravacao .And. oModelG3Q:isUpdated() .And. !oModelG3Q:isDeleted() .And. oModelG3Q:GetValue("G3Q_ACORDO") <> "2"
				Help(,,"Tur34TdOk_Acordo",,STR0107,1,0) //"Aplique os acordos, pois existem itens de venda com valores atualizados que nao tiveram acordos aplicados."
				lRet := .F.
				Exit
			EndIf
		EndIf	
		
		If !(oModelG3Q:GetValue("G3Q_STATUS") $ "3|4") .And. oModelG3Q:GetValue("G3Q_ACERTO") == "2" .And. T34VldDupl(oModel)
			lRet := .F.
			Exit					
		EndIf			
		
		If lAvalTpAcd .And. !T34VldAcd( oModel, aInvTpAcd )
			TurHelp( i18n( STR0235, { oModelG3Q:GetValue("G3Q_IDITEM"), T34AcdToStr( aInvTpAcd ) } ), STR0236, 'T39ACDINV' ) //"Item #1[Item]# não permite acordos do tipo: #2[Tipos acordos]#."###"Cancele os acordos informados para prosseguir."
			lRet := .F.
			Exit
		EndIf
	
		If lRet				
			If 	Empty(oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TXCAMB"))
				lRet := .F.
				If !IsBlind()
					Help(,,"Tur34TdOk",,"("+STR0018+") "+STR0252,1,0)  // "Taxa de cambio não pode ser zerada."
				Else
					oModel:GetModel():SetErrorMessage("G3Q_ITENS","G3Q_TXCAMB","G3Q_ITENS","G3Q_TXCAMB","Tur34TdOk",STR0252)
				Endif
			EndIf
		EndIf
			
		If lRet				
			If 	oModelG3Q:GetValue("G3Q_OPERAC") <> "4" .And. Empty(oModel:GetModel("G3R_ITENS"):GetValue("G3R_TXCAMB"))				
				lRet := .F.
				If !IsBlind()
					Help(,,"Tur34TdOk",,"("+STR0032+") "+STR0252,1,0)  // "Taxa de cambio não pode ser zerada."
				Else
					oModel:GetModel():SetErrorMessage("G3R_ITENS","G3R_TXCAMB","G3R_ITENS","G3R_TXCAMB","Tur34TdOk",STR0252)
				Endif
			EndIf
		EndIf
			
		If lRet  .And. oModelG3Q:GetValue("G3Q_OPERAC") <> "2"	 
			If !oModel:GetModel("G44_ITENS"):IsEmpty()				
				If 	Empty(oModel:GetModel("G44_ITENS"):GetValue("G44_TXCAMB"))					
					lRet := .F.
					If !IsBlind()
						Help(,,"Tur34TdOk",,"("+STR0048+") "+STR0252,1,0)  // "Taxa de cambio não pode ser zerada."
					Else
						oModel:GetModel():SetErrorMessage("G44_ITENS","G44_TXCAMB","G44_ITENS","G44_TXCAMB","Tur34TdOk",STR0252)
					Endif
				EndIf   
			EndIf
		EndIf
		

		If lRet .And. oModelG3Q:GetValue("G3Q_OPERAC") <> "2"			
			If !oModel:GetModel("G47_ITENS"):IsEmpty()
				For nItens := 1 To oModel:GetModel("G47_ITENS"):Length()
					oModel:GetModel("G47_ITENS"):GoLine(nItens)
					If 	!oModel:GetModel("G47_ITENS"):IsDeleted() .And. Empty(oModel:GetModel("G47_ITENS"):GetValue("G47_TXCAMB"))
						lRet := .F.
						If !IsBlind()
							Help(,,"Tur34TdOk",,"("+STR0049+") "+STR0252,1,0)  // "Taxa de cambio não pode ser zerada."
						Else
							oModel:GetModel():SetErrorMessage("G47_ITENS","G47_TXCAMB","G47_ITENS","G47_TXCAMB","Tur34TdOk",STR0252)
						Endif
						Exit
					EndIf					
				Next nItens
			EndIf
		EndIf	

			
		If lRet	
			If !oModel:GetModel("G46_ITENS"):IsEmpty()
				For nItens := 1 To oModel:GetModel("G46_ITENS"):Length()
					oModel:GetModel("G46_ITENS"):GoLine(nItens)
					If !oModel:GetModel("G46_ITENS"):IsDeleted() .And. 	Empty(oModel:GetModel("G46_ITENS"):GetValue("G46_TXCAMB"))
						lRet := .F.
						If !IsBlind()
							Help(,,"Tur34TdOk",,"("+STR0054+") "+STR0252,1,0)  // "Taxa de cambio não pode ser zerada."
						Else
							oModel:GetModel():SetErrorMessage("G46_ITENS","G46_TXCAMB","G46_ITENS","G46_TXCAMB","Tur34TdOk",STR0252)
						Endif
						Exit
					EndIf					
				Next nItens	
			EndIf			
		EndIf
			
	Next nItem
	
	If !lAgrese
		Help( , , "Tur34TdOk_AgenteReserva",, STR0237, 1, 0)//"No Documento de Reserva, o preenchimento do campo Agente Reserva é obrigatório."
		lRet := .F. 
	EndIf	
	
EndIf

//Atendendo ao defeito PCDEF-101830
If lRet .And. !FwIsInCallStack('TURA048') .And. !FwIsInCallStack('TURA040') .And. (oModel:GetOperation() == MODEL_OPERATION_UPDATE .Or. oModel:GetOperation() == MODEL_OPERATION_INSERT) .and. !oModel:GetModel("G3Q_ITENS"):IsEmpty()

	For nItem := 1 To oModel:GetModel("G3Q_ITENS"):Length()
		oModel:GetModel("G3Q_ITENS"):GoLine(nItem)

		If !oModel:GetModel("G3Q_ITENS"):IsDeleted()
			If oModel:GetModel("G9KB_ITENS"):GetValue("G9K_CLIFOR") == "2" .And. oModel:GetModel("G9KB_ITENS"):GetValue("G9K_TPFOP") == "1";
				.And. Empty(oModel:GetModel("G3R_ITENS"):GetValue("G3R_FORREP"))
				lForRep := .T.
				Exit
			EndIf
			lG4DCli := oModel:GetModel('G4D_ITENS'):SeekLine({{"G4D_PROPRI","1"}})
			lG4DAge := oModel:GetModel('G4D_ITENS'):SeekLine({{"G4D_PROPRI","2"}})
			lG9KCli := oModel:GetModel('G9KB_ITENS'):SeekLine({{'G9K_TPFOP',"3"},{'G9K_MODO',"5"}})
			lG9KAge := oModel:GetModel('G9KB_ITENS'):SeekLine({{'G9K_TPFOP',"1"},{'G9K_MODO',"4"}})
			If (!lG9KCli .and. !lG9KAge) .and. (lG4DAge .or. lG4DCli) 
				cErro		:= STR0201//"FOP informada é diferente de Cartão Cliente ou Agência"
				cSolucao	:= STR0206 //"Verifique a FOP informada"
				lRet		:= .F.
				Exit
			ElseIf (lG9KCli .or. lG9KAge) .and. (!lG4DAge .And. !lG4DCli) 
				cErro	:= STR0200 //"Não foram informados dados de cartão para a FOP informada"
				lRet	:= .F.
				Exit
			ElseIf  lG4DAge .and. !lG9KAge
				cErro		:= STR0198 //"Dados de Cartão inválidos para FOP informada"
				cSolucao	:= STR0199 //"Favor verificar o cadastro da FOP (Seção: Tipos da Forma de Pagamento). Para Cartão cliente utilizar Tipo Fop: Cartão Cliente"
				lRet		:= .F.
				Exit
			ElseIf lG4DCli .and. !lG9KCli
				cErro		:= STR0198 //"Dados de Cartão inválidos para FOP informada"
				cSolucao	:= STR0207 //"Favor verificar o cadastro da FOP (Seção: Tipos da Forma de Pagamento). Para Cartão Agencia utilizar Tipo Fop: Intermediação e Origem Pagamento: Cartão Próprio" 
				lRet := .F.
				Exit
			ElseIf lG4DAge .And. Empty(oModel:GetValue('G4D_ITENS', "G4D_CODCAR"))
				cErro		:= STR0238 // "Código do Cartão da agência não informado."
				cSolucao	:= STR0239 // "Preencher o código do cartão da agência em Financeiro -> Dados do Cartão." 
				lRet := .F.
				Exit
			Endif
		Endif		
	Next nItem
	If !lRet
		If !IsBlind()
			Help(,,"Tur34TdOk_FOPxCartao",,cErro ,1,0)
		Else
			oModel:GetModel():SetErrorMessage(oModel:GetId(),,oModel:GetId(),,"Tur34TdOk_FOPxCartao",cErro,cSolucao)
		Endif
	Endif
	
	If lForRep
		lRet := .F.
		If !IsBlind()
			Help(,,"Tur34TdOk_FornecReport",,STR0191 + cValToChar(nItem) ,1,0)	//"Informe o fornecedor de reporte do item de venda número "
		Else
			oModel:GetModel():SetErrorMessage(oModel:GetId(),,oModel:GetId(),,"Tur34TdOk_FornecReport",STR0191 + cValToChar(nItem) )//"Informe o fornecedor de reporte do item de venda número "
		Endif
	EndIf
	
EndIf

//Gera os itens financeiros para cada item de venda conforme acordos aplicados e possiveis rateios
//Esta parte tem que ficar em ultimo na validação
If lGravacao .And. lRet .And. (oModel:GetOperation() == MODEL_OPERATION_UPDATE .Or. oModel:GetOperation() == MODEL_OPERATION_INSERT)

	For nItem := 1 To oModelG3Q:Length()
		oModelG3Q:Goline(nItem)
		
		//Atualiza a natureza do item de venda, documento de reserva e acordos utilizando a customização U_TURNAT 
		If lExecTurNat 
			T34AtuNat( oModel )
		EndIf	
		
		If !Empty(oModelG3Q:GetValue("G3Q_ATUIF")) .Or. !Empty(oModelG3Q:GetValue("G3Q_ATUIFA"))
			If !Tur34ItFin(oModel,oModelG3Q:GetValue("G3Q_ATUIF"),.F.,oModelG3Q:GetValue("G3Q_ATUIFA"),/*lAjustaAP*/,/*lAvalModF*/,.T.)
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nItem

EndIf

oModelG3Q:GoLine(nLinAtu)

RestArea(aAreaBKP)

Return(lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} TURA34Passag
	Consulta e retorno dos dados dos passageiros

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function TURA34Passag(nTpRet)
Local oDlg   := Nil
Local oCmb   := Nil
Local aCmb   := {}
Local lOk    := .F.
Local lRet   := .F.
Local oModel := FwModelActive()
Local nItens := 0
Local nOpc   := 0
Local cEnt   := ""

Default nTpRet := 0

oModel := oModel:GetModel("G3S_ITENS")

//Codigo
If nTpRet == 1
	Return(__cPassag)

//Nome
ElseIf nTpRet == 2
	For nItens := 1 To oModel:Length()
		oModel:GoLine(nItens)
		If !oModel:IsDeleted() .And. oModel:GetValue("G3S_CODPAX") == __cPassag
			__cPassag := ""
			Return(AllTrim(oModel:GetValue("G3S_NOMINV")))
		EndIf
	Next nItens

//Valida
ElseIf nTpRet == 3
	For nItens := 1 To oModel:Length()
		oModel:GoLine(nItens)
		If !oModel:IsDeleted() .And. ((!Empty(__cPassag) .And. oModel:GetValue("G3S_CODPAX") == __cPassag) .Or. (Empty(__cPassag) .And. oModel:GetValue("G3S_CODPAX") == &(ReadVar()) ))
			lRet := .T.
			Exit
		EndIf
	Next nItens

	If !lRet .And. !IsInCallStack('TURA048')
		If !IsBlind()
			Help(,,"TURA34Passag",,STR0062,1,0) //'Passageiro invalido'
		Else
			oModel:SetErrorMessage("G3S_ITENS", "G3S_CODPAX", "G3S_ITENS", "G3S_CODPAX", "TURA34Passag", STR0062)	// "Passageiro inválido."				
		EndIf
	Else
		If Empty(__cPassag)
			__cPassag := &(ReadVar())
		EndIf
	EndIf

	Return(lRet)

//Consulta SXB
Else
	If !IsInCallStack('TURA048')
		For nItens := 1 To oModel:Length()
			oModel:GoLine(nItens)
			If !oModel:IsDeleted() .And. !Empty(oModel:GetValue("G3S_NOME"))
				AAdd(aCmb,oModel:GetValue("G3S_CODPAX")+"="+oModel:GetValue("G3S_NOME"))
			EndIf
		Next nItens
	
		Define MsDialog oDlg TITLE STR0058 FROM 000, 000 To 90, 400 Pixel //'Passageiros'
	
		@ 003,003 SAY STR0059 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-5,10 //'Selecione o passageiro'
		@ 014,003 COMBOBOX oCmb VAR cEnt ITEMS aCmb OF oDlg SIZE oDlg:nClientWidth/2-5,11 PIXEL
	
		@ 028,003 Button oBtn1 Prompt STR0060  Of oDlg Size 035, 010 Pixel //"Ok"
			oBtn1:bAction := { || lOk := .T., nOpc := oCmb:nAt, oDlg:End() }
		@ 028,040 Button oBtn2 Prompt STR0061  Of oDlg Size 035, 010 Pixel //"Cancelar"
			oBtn2:bAction := { || lOk := .F., oDlg:End() }
	
		Activate MsDialog oDlg Centered
	
		If lOk .And. nOpc > 0
			__cPassag := SubStr(aCmb[nOpc],1,At("=",aCmb[nOpc])-1)
		Else
			__cPassag := Space(5)
		EndIf
	EndIf
EndIf

Return(.T.)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034Taxas
	Desenha o total das TAXAS

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tur034Taxas(oDlg)

@ 010,003 SAY STR0063 OF oDlg PIXEL SIZE 120,9 //'Total'
@ 022,003 MSGET oTotTaxas Var nTotTaxas OF oDlg PICTURE "@E 999,999,999.99" WHEN .F. PIXEL SIZE oDlg:nClientWidth/2-5,010

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034Extras
	Desenha o total das EXTRAS

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tur034Extras(oDlg)

@ 010,003 SAY STR0063 OF oDlg PIXEL SIZE 120,9 //'Total'
@ 022,003 MSGET oTotExtras Var nTotExtras OF oDlg PICTURE "@E 999,999,999.99" WHEN .F. PIXEL SIZE oDlg:nClientWidth/2-5,010

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034InfA
	Gera as linhas de informacoes adicionais conforme o cliente selecionado

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur034InfA()
Local oModel    := FwModelActive()
Local oMdlG4B   := oModel:GetModel("G4B_ITENS")
Local oView     := FwViewActive()
Local aAreaBKP  := GetArea()
Local nLinha    := 0
Local aLinhas   := {}
Local cRetorno  := &(ReadVar())
Local cCliPass  := FwFldGet("G3Q_CLIENT")
Local cLojPass  := FwFldGet("G3Q_LOJA")
Local nX        := 0


If !Empty(cCliPass) .And. !Empty(cLojPass)
	
	oMdlG4B:SetNoInsertLine(.F.)
	oMdlG4B:SetNoDeleteLine(.F.)
	
	dbSelectArea("G3F")
	G3F->(dbSetOrder(1))	// G3F_FILIAL+G3F_CODCLI+G3F_LOJA+G3F_TIPO
	G3F->(dbSeek(xFilial("G3F")+cCliPass+cLojPass ))
	
	While G3F->(!Eof()) .And. G3F->(G3F_FILIAL+G3F_CODCLI+G3F_LOJA) == xFilial("G3F")+cCliPass+cLojPass
	
		If !(FieldPos("G3F_MSBLQL") > 0 .And. G3F->G3F_MSBLQL == "1")
			If (nSegmento == 2 .And. G3F->G3F_EVENTO) .Or. ;
		   	   (nSegmento == 3 .And. G3F->G3F_LAZER ) .Or. ;
		   	   (nSegmento == 1 .And. G3F->G3F_CORP  )
				
				If !oMdlG4B:SeekLine({{"G4B_TPENT",G3F->G3F_TIPO}},.T.)
					If !oMdlG4B:IsDeleted() .And. oMdlG4B:Length() == 1 .And. Empty(oMdlG4B:GetValue("G4B_TPENT"))
						nLinha := 1
						oMdlG4B:GoLine(nLinha)
					Else
						nLinha := oMdlG4B:AddLine()
					Endif
				Else
					
					nLinha := oMdlG4B:GetLine()
					
					If oMdlG4B:IsDeleted()
						oMdlG4B:UnDeleteLine()
					EndIf
				EndIf				
				
				oMdlG4B:SetValue("G4B_TPENT", G3F->G3F_TIPO)
				oMdlG4B:SetValue("G4B_TITUL", Posicione("G3E", 1, xFilial("G3E") + G3F->G3F_TIPO, "G3E_DESCR"))
				oMdlG4B:SetValue("G4B_LOJA"	, FwFldGet("G3Q_LOJA"))
				
				Aadd(aLinhas,nLinha)
				
			EndIf
		EndIf
		G3F->(dbSkip())
	EndDo
	G3F->(dbCloseArea())
	
	For nX := 1 To oMdlG4B:Length()
		If !(Ascan(aLinhas,nX) > 0) //Se não achou a linha no vetor, precisa deletar do Model	
			oMdlG4B:GoLine(nX)
			If !oMdlG4B:IsDeleted()
				oMdlG4B:DeleteLine()
			EndIf
		EndIf
	Next
	
	oMdlG4B:GoLine(1)
	oMdlG4B:SetNoInsertLine(.T.)
	oMdlG4B:SetNoDeleteLine(.T.)
	
	RestArea(aAreaBKP)
	
	If !IsBLind() .And. !IsInCallStack("TURA048")
		oView:GetViewObj("G4B_ITENS")[3]:Refresh(.T.,.F.)
	Endif
EndIf

Return(cRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura034For
	Retorna a expressao de filtro da consulta SXB do campo FORMA DE PAGAMENTO

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura034For()
Local lRetorno := .F.
Local oModel   := FwModelActive()

lRetorno := G3K->G3K_CODGRP == oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_GRPPRD")

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura034Des
	Validacao para alterar o destino do item de venda conforme aeroporto (PAIS)

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura034Des(cSegmento)
Local aAreaBKP := GetArea()
Local uRetorno := &(ReadVar())
Local oModel   := FwModelActive()

//Segmento AEREO
If cSegmento == "G3T"
	dbSelectArea("G3B")
	G3B->(dbSetOrder(2))
	If (G3B->(dbSeek(xFilial("G3B")+FwFldGet("G3T_TERDST") )) .And. G3B->G3B_EST == "EX") .Or. ;
	   (G3B->(dbSeek(xFilial("G3B")+FwFldGet("G3T_TERORI") )) .And. G3B->G3B_EST == "EX")
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_DESTIN","2")
	Else
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_DESTIN","1")
	EndIf
EndIf

RestArea(aAreaBKP)

Return(uRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} TURA34Next
	Avanca para o preenchimento dos acordos de clientes e fornecedores que se
	aplicam ao IV posicionado

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function TURA34Next(lMessage)

Local oModel		:= FwModelActive()
Local aBkpEdt		:= {}
Local nI			:= 0
Local nLinAtu		:= 0
Local lPendentes	:= .T.
Local nOpc			:= 0

Default lMessage	:= .T.

If oModel:GetOperation() <> MODEL_OPERATION_UPDATE .And. oModel:GetOperation() <> MODEL_OPERATION_INSERT
	Return(Nil)
EndIf

If !IsBlind() .And. lMessage
	
	nOpc := AVISO(STR0175, STR0176 + STR0179+ Chr(13) + Chr(10) + STR0081, { STR0177 , STR0178, STR0061 }, 2) //"Aplicação de Acordo"#"Para quais Itens de Venda os "#"acordos devem ser aplicados?"#Pendentes#Todos
	
	If nOpc == 3
		Return(Nil)
	ElseIf nOpc == 2 
		lPendentes := .F.
	EndIf				

EndIf

nLinAtu := oModel:GetModel("G3Q_ITENS"):GetLine()

For nI := 1 To oModel:GetModel("G3Q_ITENS"):Length()
	
	oModel:GetModel("G3Q_ITENS"):GoLine(nI)

	AAdd(aBkpEdt,{oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_PODALT",nI) , oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_ACORDO",nI) })
	
Next nI

//Valida se todos os requisitos de obrigatoriedade foram feitos
If !Tur34TdOk(oModel,.F.)
	Return(Nil)
EndIf

If Len(aBkpEdt) > 0 .And. ( (!lPendentes .And. Ascan(aBkpEdt,{|x| AllTrim(x[1]) == "1" }) > 0 ) .Or. Ascan(aBkpEdt,{|x| AllTrim(x[2]) == "1" }) > 0 )
	//Busca os possiveis acordos elegiveis ao item de venda posicionado
	Processa({|| T34Acordos(aBkpEdt,lPendentes,lMessage) })
Else
	Help(,,"T34_SemAcordo",,STR0134,1,0)//"Não há itens pendente de aplicação de acordo."
EndIf

oModel:GetModel("G3Q_ITENS"):GoLine(nLinAtu)

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34Acordos
	Avalia os acordos para o item de venda e retorna no GRID

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function T34Acordos(aBkpEdt,lPendentes,lMessage)

Local oModel       := FwModelActive()
Local oView        := FwViewActive()
Local oModelG3Q    := oModel:GetModel("G3Q_ITENS")
Local oModelG3R    := oModel:GetModel("G3R_ITENS")
Local nItemVenda   := 0
Local aReembolso   := {}
Local nLinha	   := 0

Default lPendentes := .T.
Default lMessage		:= .T.
ProcRegua(oModelG3Q:Length()+3)

IncProc() //1ª Etapa

//Aplica para todos os itens de venda
For nItemVenda := 1 To oModelG3Q:Length()
	
	oModelG3Q:GoLine(nItemVenda)
	
	If aBkpEdt[nItemVenda,1] <> "1" //So reaplica os acordos dos Itens de Venda que podem ser alterados
		Loop
	EndIf
	
	If lPendentes
		If aBkpEdt[nItemVenda,2] <> "1" //So reaplica os acordos dos Itens de Venda que estiver pendente de aplicação
			Loop
		EndIf
	EndIf

	//Valida se o IV ja existia na base de dados e foi alterado
	dbSelectArea("G3Q")
	G3Q->(dbSetOrder(1))
	If G3Q->(dbSeek(xFilial("G3Q")+oModel:GetModel("G3P_FIELDS"):GetValue("G3P_NUMID")+oModelG3Q:GetValue("G3Q_IDITEM")+oModelG3Q:GetValue("G3Q_NUMSEQ") ))
		If oModelG3Q:GetValue("G3Q_OPERAC") != "4" .And. oModelG3Q:GetValue("G3Q_ACORDO") == "1" .And. oModelG3Q:GetValue("G3Q_DESPOP") == '2' .And. !IsInCallStack('TURA048')
			If IsBlind() .OR. !lMessage .OR. FwAlertYesNo(STR0123+"?", STR0167+oModelG3Q:GetValue("G3Q_IDITEM")+" ?") //"Fee de Remarcação/Alteração para o Item "
				oModelG3Q:LoadValue("G3Q_QTDALT",oModelG3Q:GetValue("G3Q_QTDALT")+1)
			EndIf
		EndIf
	
	EndIf

	If oModelG3Q:GetValue("G3Q_OPERAC") == "2"
		aAdd(aReembolso,{nItemVenda})
	Else
		If oModelG3Q:GetValue("G3Q_ACORDO") == "1" .Or. !lPendentes .And. !(oModelG3Q:GetValue("G3Q_STATUS") $ "3|4")

			T34ApliAcd()
			T34AtuDmFi(oModel)
			oModelG3Q:GoLine(nItemVenda)
			
			If ( oModelG3Q:GetValue("G3Q_ACORDO") <> "2" )
				oModelG3Q:SetValue("G3Q_ACORDO", "2")
			EndIf
				
		EndIf

	EndIf

	IncProc() //2ª Etapa

Next nItemVenda

For nItemVenda := 1 To Len(aReembolso)

	oModelG3Q:GoLine(aReembolso[nItemVenda,1])
	
	If oModelG3Q:GetValue("G3Q_ACORDO") == "1" .Or. !lPendentes
	
		T34ApliAcd()
		T34AtuDmFi(oModel)
		
		oModelG3Q:GoLine(aReembolso[nItemVenda,1])
		
		If ( oModelG3Q:GetValue("G3Q_ACORDO") <> "2" )
			oModelG3Q:SetValue("G3Q_ACORDO","2")
		Endif
			
	EndIf

Next nItemVenda

IncProc() //3ª Etapa

If !IsBlind() .And. ValType( oView ) == "O" .And. !IsInCallStack('TURA048')
	oView:Refresh() 
Endif

IncProc() //4ª Etapa

Return


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34AcorFor
	Avalia os acordos para o item de venda e retorna no GRID

@since		10/06/2015
@version	P12
@param      lAplicaDU, Logical, Quando True, aplica apenas acordos baseados na taxa DU. Se False, aplica os acordos normalmente, exceto os de DU.
/*/
//------------------------------------------------------------------------------
Static Function T34AcorFor(lAplicaDU)
Local cAliasAcordo := ""
Local cAliasSubs   := ""
Local cAliasOrigem := ""
Local cDocOrig     := ""
Local cG48V01      := ""
Local cG48V02      := ""
Local cG48V03      := ""
Local cG48V04      := ""
Local cAco         := ""
Local cRev         := ""
Local oModel       := FwModelActive()
Local oView        := FwViewActive()
Local nLinhaGrid   := 0
Local nLinAtu      := 0
Local oModelG3Q    := oModel:GetModel("G3Q_ITENS")
Local oModelG3R    := oModel:GetModel("G3R_ITENS")
Local oModelAcFor  := oModel:GetModel('G48B_ITENS')
Local oModelG4C    := oModel:GetModel('G4CB_ITENS')
Local nItemAcordo  := 0
Local nTamAcordo   := 0
Local nLinhaPai	 := 0
Local lAcorSub     := .F.
Local lAtualiz     := .F.
Local lRet         := .T.
Local nX           := 0
Local cQryDU       := ""

Default lAplicaDU := .F.

//Se for pra aplicar apenas acordos baseados na Taxa DU, não podemos apagar os acordos aqui.
If !lAplicaDU
	//Se o item está cancelado por alteração de FOP, não aplica acordos
	If oModelG3Q:GetValue( 'G3Q_CANFOP' ) == '1'
		Return
	EndIf	
	
	oModelAcFor:SetNoDeleteLine(.F.)
	oModelG4C:SetNoDeleteLine(.F.)
	
	For nItemAcordo := 1 To oModelAcFor:Length()
		oModelAcFor:GoLine(nItemAcordo)
		  If !oModelAcFor:IsDeleted() .And. oModelAcFor:GetValue("G48_STATUS") <> "3" 
		  	If oModelAcFor:GetValue("G48_INTERV") == "3"
					
				If T34VAltAco('2', oModelAcFor:GetValue("G48_CODACD"), oModelAcFor:GetValue("G48_APLICA"))
					
					oModelAcFor:SetValue("G48_STATUS","3")
					
					For nX := 1 To oModelG4C:Length()
						oModelG4C:GoLine(nX)
						If !oModelG4C:IsDeleted() .And. oModelG4C:GetValue('G4C_NUMACD') == oModelAcFor:GetValue("G48_CODACD") .And. oModelG4C:GetValue('G4C_APLICA') == oModelAcFor:GetValue("G48_APLICA")
							oModelG4C:DeleteLine()	
						EndIf
					Next nX
					
					oModelAcFor:DeleteLine()
					
					
				EndIf	
				
			EndIf
			
			lAtualiz := .T.
			
		EndIf
	Next nItemAcordo
	
	If lAtualiz //Atualiza uma unica vez aops deletar
		T34CalcAco( , , "2", "0", .T.)
	EndIf
EndIf

If oModelG3Q:GetValue("G3Q_OPERAC") <> "4" //Serviço proprio

	If lAplicaDU
		cQryDU := "% G4W.G4W_BASCAL = '06' %"
	Else
		cQryDU := "% G4W.G4W_BASCAL <> '06' %"
	EndIf

	G4W->(dbSetOrder(1))

	cAliasAcordo := GetNextAlias()

	//Seleciona os acordos aplicáveis, conforme a regra
	BeginSql Alias cAliasAcordo
		SELECT
			G4W.G4W_CODACO ACORDO, G4W.G4W_CODREV REVISAO, G4W.G4W_CLASSI TPFEE, G4W.G4W_DESCRI DESCRI,
			G4W.G4W_NIVEL NIVEL, G4W.G4W_TPENT TPACOR, ' ' ACOORI, G4W.G4W_ESTREE ESTORNA,
			G4W.G4W_TPVAL TPVAL, G4W.G4W_BASCAL BASCAL, G4W.G4W_DESCFT FTSERV, G4W.G4W_VALOR VALOR,
			'2' CLIFOR
		FROM
			%table:G4W% G4W, %table:G8B% G8B 
		WHERE
			G4W.G4W_FILIAL = %xFilial:G4W% AND G4W.%NotDel% AND
			G4W.G4W_VIGINI <= %Exp:DToS(dDataBase)% AND G4W.G4W_VIGFIM >= %Exp:DToS(dDataBase)% AND
			G4W.G4W_FORAPL = '2' AND
			G4W.G4W_MSBLQL <> '1' AND
			G8B.G8B_CODIGO = G4W_CLASSI AND
			G8B.G8B_APLCRV = '1' AND
			G8B.G8B_CLIFOR = '2' AND
			%Exp:cQryDU%
		ORDER BY G4W.G4W_NIVEL
	EndSql

	//Avalia todos os demais criterios de um acordo de fornecedores
	//Carrega a matriz para verificar as substituições
	While (cAliasAcordo)->(!Eof())

		If Tura34RegApl((cAliasAcordo)->ACORDO,(cAliasAcordo)->REVISAO,"2",,,,oModel)

			lAcorSub     := .F.
			cAliasSubs := GetNextAlias()

                  BeginSql Alias cAliasSubs
                        SELECT
                             G62.G62_CODACO ACORDO,
                             G4W.G4W_CODREV REVISAO
                        FROM
                             %table:G62% G62
                             JOIN %table:G4W% G4W ON
                                   G4W.G4W_FILIAL = %xFilial:G4W% AND G4W.%NotDel% AND
                                   G62.G62_CODACO = G4W.G4W_CODACO AND
                                   G4W.G4W_VIGINI <= %Exp:DToS(dDataBase)% AND G4W.G4W_VIGFIM >= %Exp:DToS(dDataBase)% AND
                                   G4W.G4W_FORAPL = '2' AND
                                   G4W.G4W_MSBLQL <> '1'
                             JOIN %table:G8B% G8B ON
                                   G8B.G8B_CODIGO = G4W_CLASSI AND
                                   G8B.G8B_APLCRV = '1' AND
                                   G8B.G8B_CLIFOR = '2'
                       WHERE
                             G62.G62_FILIAL = %xFilial:G62% AND G62.%NotDel% AND
                             G62.G62_ACOSUB = %Exp: (cAliasAcordo)->ACORDO % AND
                             G62.G62_CODREV = %Exp: (cAliasAcordo)->REVISAO %
                        ORDER BY G62.G62_CODACO,G4W.G4W_CODREV
                  EndSql


			While (cAliasSubs)->(!Eof()) //Avalia aplicação de acordo substituto

				If Tura34RegApl((cAliasSubs)->ACORDO,(cAliasSubs)->REVISAO,"2",,,,oModel)
					lAcorSub   := .T.
				EndIf

				(cAliasSubs)->(dbSkip())

			EndDo

			(cAliasSubs)->(dbCloseArea())

			If !lAcorSub
				
				lRet := .T.
				//Só aplica acordo na fatura se não tiver item financeiro de intermediação finalizado
				If (cAliasAcordo)->FTSERV == '1'
					lRet := T34VIncAco('2')
				EndIf
				
				If lRet .And. !oModelAcFor:SeekLine({{"G48_CODACD",(cAliasAcordo)->ACORDO},{"G48_OPERA","1"},{"G48_ESTORN","2"}})
	
					If !oModelAcFor:IsDeleted() .And. oModelAcFor:Length() == 1 .And. Empty(oModelAcFor:GetValue("G48_CODACD"))// vazio, gatilha o primeiro acordo
						nLinhaGrid := 1
					Else
						oModelAcFor:SetNoInsertLine(.f.)
						nLinhaGrid := oModelAcFor:AddLine()
					Endif
					
					If ( nLinhaGrid > 0 )
					
						oModelAcFor:GoLine(nLinhaGrid)
						oModelAcFor:SetValue("G48_CODACD",(cAliasAcordo)->ACORDO)
						oModelAcFor:SetValue("G48_CODREC",(cAliasAcordo)->REVISAO) //nao gatilhava a versão da revisão.
						oModelAcFor:SetValue("G48_ESTORN","2")
					
					EndIf	
				
				EndIf
			EndIf

		EndIf

		(cAliasAcordo)->(dbSkip())
	EndDo

	(cAliasAcordo)->(dbCloseArea())
	//Em caso de REEMBOLSO, ira verificar para cada acordo aplicado ao item de origem se o tipo de acordo (cliente e fornecedor) esta parametrizado para
	//estornar no reembolso, se estiver, ira lancar na respectiva GRID com o "sinal" invertido (pagar = receber, e receber = pagar)
	If oModelG3Q:GetValue("G3Q_OPERAC") == "2"

		nLinAtu  := oModelG3Q:GetLine()
		cDocOrig := oModelG3Q:GetValue("G3Q_DOCORI")

		If !Empty(cDocOrig) .And. IIF( Empty(oModelG3Q:GetValue("G3Q_IDREF")), oModelG3Q:SeekLine({{"G3Q_DOC",cDocOrig}}), oModelG3Q:SeekLine( { {"G3Q_DOC",cDocOrig},{"G3Q_NUMID",oModelG3Q:GetValue("G3Q_IDREF")},{"G3Q_IDITEM",oModelG3Q:GetValue("G3Q_ITEREF")},{"G3Q_NUMSEQ",oModelG3Q:GetValue("G3Q_SEQREF")} } ) )

			nLinhaPai  := oModelG3Q:GetLine()
			nTamAcordo := oModelAcFor:Length()
			
			For nItemAcordo:=1 To nTamAcordo

				oModelAcFor:GoLine(nItemAcordo)
				
				If !oModelAcFor:IsDeleted()
				
					cAco := oModelAcFor:GetValue("G48_CODACD")
					cRev := Ta34ACFREV(cAco)
	
					If !Empty(cRev) .And. G4W->(dbSeek(xFilial("G4W")+cAco+cRev))
	
						//-- Acordo-Reembolso - SIM
						If G4W->G4W_ESTREE == "1"
							
								cG48V01 := oModelAcFor:GetValue("G48_SEGNEG")
								cG48V02 := oModelAcFor:GetValue("G48_CODACD")
								cG48V03 := oModelAcFor:GetValue("G48_CODREC")
								cG48V04 := oModelAcFor:GetValue("G48_TPACD" )
		
								oModelG3Q:GoLine(nLinAtu)
		
							lRet := .T.
							If G4W->G4W_DESCFT == '1'
								lRet := T34VIncAco('2')
							EndIf
						
							If lRet
			
								If !oModelAcFor:SeekLine({{"G48_CODACD",cAco},{"G48_CODREC",cRev},{"G48_OPERA","1"},{"G48_ESTORN","1"}})
									If !oModelAcFor:IsDeleted() .And. oModelAcFor:Length() == 1 .And. Empty(oModelAcFor:GetValue("G48_CODACD"))// vazio, gatilha o primeiro acordo
										nLinhaGrid := 1
									Else
										nLinhaGrid := oModelAcFor:AddLine()
									EndIf
			
									oModelAcFor:GoLine(nLinhaGrid)
			
									If cG48V04 == "1" //Original = RECEITA, estorno = ABATIMENTO DE RECEITA
										oModelAcFor:SetValue("G48_TPACD","2" )
									ElseIf cG48V04 == "2" //Original = ABATIMENTO DE RECEITA, estorno = RECEITA
										oModelAcFor:SetValue("G48_TPACD","1" )
									EndIf
			
									oModelAcFor:SetValue("G48_SEGNEG",cG48V01)
									oModelAcFor:SetValue("G48_ESTORN","1")
									oModelAcFor:SetValue("G48_CODACD",cG48V02)
									oModelAcFor:SetValue("G48_CODREC",cRev) //nao gatilhava a versão da revisão.
								EndIf
							EndIf
							oModelG3Q:GoLine( nLinhaPai )
	
						EndIf
	
					EndIf

				EndIf

			Next nItemAcordo

		EndIf

		oModelG3Q:GoLine(nLinAtu)
	EndIf

EndIf

oModelAcFor:SetNoDeleteLine(.T.)
oModelG4C:SetNoDeleteLine(.T.)

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34AcorCli
	Avalia os acordos para o item de venda e retorna no GRID

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function T34AcorCli(lCancela)
Local cAliasAcordo := GetNextAlias()
Local cExpFiltro   := "%"
Local cAliasOrigem := ""
Local oModel       := FwModelActive()
Local oView        := FwViewActive()
Local nLinhaGrid   := 0
Local oModelG3Q    := oModel:GetModel("G3Q_ITENS")
Local oModelG3R    := oModel:GetModel("G3R_ITENS")
Local oModelAcCli  := oModel:GetModel('G48A_ITENS')
Local oModelG4C    := oModel:GetModel('G4CA_ITENS')
Local nItemDocRes  := 0
Local nItemAcordo  := 0
Local lRegraApl    := .T.
Local nFees        := 0
Local lAplica	     := .T.
Local cOpera       := "1"
Local lGeraFeeCanc := .F.
Local aParAcordo   := {"MV_FEEPDC","MV_FEEPDE","MV_FEEPDL"}
Local cRev		     := ""
Local lAtualiz     := .F.
Local nLinhaPai	 := 0
Local cG48V01      := ""
Local cG48V02      := ""
Local cG48V03      := ""
Local cG48V04      := ""
Local cG48V05      := ""
Local lRet	         := .T.
Local nX			  := 0

Default lCancela   := .F.

//Se o item está cancelado por alteração de FOP, não aplica acordos
If oModelG3Q:GetValue( 'G3Q_CANFOP' ) == '1'
	Return
EndIf	

oModelAcCli:SetNoDeleteLine(.F.)
oModelG4C:SetNoDeleteLine(.F.)

If lCancela .And. oModelG3Q:GetValue("G3Q_DESPOP") <> "1" //Despesa Operacional//Se for cancelamento, avalia Motivo

	//Avalia os do tipo FEE que nao serao excluidos conforme motivo de cancelamento
	dbSelectArea("G5U")
	G5U->(dbSetOrder(1))
	If G5U->(dbSeek(xFilial("G5U")+FwFldGet("G3Q_MOTCAN") ))
		lGeraFeeCanc	:= G5U->G5U_ACOFEE == "1"
		For nItemAcordo := 1 To oModelAcCli:Length()
			oModelAcCli:GoLine(nItemAcordo)
			If !oModelAcCli:IsDeleted() .and. !Empty(oModelAcCli:GetValue("G48_CLASS"))
				If G5U->G5U_CANFEE == "1" .Or. !(oModelAcCli:GetValue("G48_CLASS") $ "C01|C05")
					If T34VAltAco('1', oModelAcCli:GetValue("G48_CODACD"), oModelAcCli:GetValue("G48_APLICA"))
						oModelAcCli:SetValue("G48_STATUS"	,"3")
						lAtualiz := .T.
					EndIf
				EndIf
			EndIf
		Next nItemAcordo
	Else // Se não achou cancela todos
		For nItemAcordo := 1 To oModelAcCli:Length()
			oModelAcCli:GoLine(nItemAcordo)
			If !oModelAcCli:IsDeleted() .and. !Empty(oModelAcCli:GetValue("G48_CLASS"))
				If T34VAltAco('1', oModelAcCli:GetValue("G48_CODACD"), oModelAcCli:GetValue("G48_APLICA"))
					oModelAcCli:SetValue("G48_STATUS"	,"3")
					lAtualiz := .T.
				EndIf
			Endif
		Next nItemAcordo
	EndIf

Else // Se for reaplicação de acordos, apaga todos os Incluidos Automaticamente possiveis
	For nItemAcordo := 1 To oModelAcCli:Length()
		oModelAcCli:GoLine(nItemAcordo)
		If !oModelAcCli:IsDeleted() 
			If oModelAcCli:GetValue("G48_INTERV") == "3"
				If T34VAltAco('1', oModelAcCli:GetValue("G48_CODACD"), oModelAcCli:GetValue("G48_APLICA"))
	
					oModelAcCli:LoadValue("G48_STATUS","3") // Dá LoadValue porque deleta em seguida, e em seguida ira recalcular tudo
					
					For nX := 1 To oModelG4C:Length()
						oModelG4C:GoLine(nX)
						If !oModelG4C:IsDeleted() .And. oModelG4C:GetValue('G4C_NUMACD') == oModelAcCli:GetValue("G48_CODACD") .And. oModelG4C:GetValue('G4C_APLICA') == oModelAcCli:GetValue("G48_APLICA")
							oModelG4C:DeleteLine()	
						EndIf
					Next nX
					
					oModelAcCli:DeleteLine()
					
				EndIf
			EndIf
			
			lAtualiz := .T.
		EndIf
	Next nItemAcordo
EndIf

If lAtualiz //Atualiza uma unica vez aops deletar
	T34CalcAco( , , "1", "0", .T.)
EndIf

// diferente de Despesa Operacional e operação diferente de VSP
If oModelG3Q:GetValue("G3Q_DESPOP") <> "1" .And. oModelG3Q:GetValue('G3Q_OPERAC') != "4"  

	nFees := oModelG3Q:GetValue("G3Q_QTDALT")
		//Acordo de Clientes

	cExpFiltro := "%"

	If nSegmento == SEG_CORPORATIVO
		cExpFiltro += " G5V.G5V_CORP = 'T' "
	ElseIf nSegmento == SEG_EVENTO
		cExpFiltro += " G5V.G5V_EVENTO = 'T' "
	ElseIf SEG_LAZER
		cExpFiltro += " G5V.G5V_LAZER = 'T' "
	EndIf

	If !Empty(FwFldGet("G3Q_MOTCAN"))
		cExpFiltro += " AND G5V.G5V_TPFEE IN ('C01') "
	EndIf

	cExpFiltro += "%"


	BeginSql Alias cAliasAcordo
		SELECT
			G69.G69_CODACO ACORDO, G5V.G5V_CODREV REVISAO, G5V.G5V_TPFEE TPFEE, G5V.G5V_DESCRI DESCRI,
			G5V.G5V_NIVEL NIVEL, G5V.G5V_TPACO TPACOR, G5V.G5V_ACOORI ACOORI,
			G5V.G5V_TPVAL TPVAL, G5V.G5V_BASCAL BASCAL, G5V.G5V_FTSERV FTSERV, G5V.G5V_VALOR VALOR
		FROM
			%table:G69% G69, %table:G4L% G4L, %table:G5V% G5V, %table:G8B% G8B
		WHERE
			G4L.G4L_FILIAL = %xFilial:G4L% AND G4L.%NotDel% AND
			G4L.G4L_CODIGO = %Exp:oModelG3Q:GetValue("G3Q_CLICMP")% AND
			G69.G69_FILIAL = %xFilial:G69% AND G69.%NotDel% AND
			G69.G69_CODIGO = G4L.G4L_CODIGO AND
			G8B.G8B_CODIGO = G69.G69_TPFEE AND
			G8B.G8B_APLCRV = '1' AND
			G8B.G8B_CLIFOR = '1' AND
			G5V.G5V_FILIAL = %xFilial:G5V% AND G5V.%NotDel% AND
			G5V.G5V_CODACO = G69.G69_CODACO AND
			G5V.G5V_FORAPL = '2' AND
			G5V.G5V_VIGINI <= %Exp:DToS(dDataBase)% AND G5V.G5V_VIGFIM >= %Exp:DToS(dDataBase)% AND
			G5V.G5V_MSBLQL <> '1' AND
			%Exp:cExpFiltro%
		ORDER BY G5V.G5V_NIVEL
	EndSql

	//Avalia todos os demais criterios de um acordo de clientes
	While (cAliasAcordo)->(!Eof())

		lRegraApl:= .T.
		lAplica	 := .T.

		lRet := .T.
		//Só aplica acordo na fatura se não tiver item financeiro de intermediação finalizado
		If (cAliasAcordo)->FTSERV == '1'
			lRet := T34VIncAco('1')  
		EndIf
		
		If lRet
			//Se for acorde de clientes, e tipo C01, busca as regras do transaction FEE na tabela G5X
			If (cAliasAcordo)->TPFEE == "C01"
				lRegraApl := T34FeeC01((cAliasAcordo)->ACORDO,(cAliasAcordo)->REVISAO,oModelG3Q:GetValue("G3Q_GRPPRD"),oModelG3Q:GetValue("G3Q_TPEMIS"),oModelG3Q:GetValue("G3Q_DESTIN"),.T.,,)[1]
			ElseIf (cAliasAcordo)->TPFEE == "C07"
				lRegraApl := T34FeeC07((cAliasAcordo)->ACOORI,.T.)[1]
			EndIf
	
			If lRegraApl .And. Tura34RegApl((cAliasAcordo)->ACORDO,(cAliasAcordo)->REVISAO,"1",,,,oModel)
				
				If !oModelAcCli:CanInsertLine()
					oModelAcCli:SetNoInsertLine(.F.)
				EndIf

				If lCancela
					If lGeraFeeCanc
						If !oModelAcCli:IsDeleted() .And. oModelAcCli:Length() == 1 .And. Empty(oModelAcCli:GetValue("G48_CODACD"))
							nLinhaGrid := 1
						Else
							nLinhaGrid := oModelAcCli:AddLine()
						EndIf
	
						oModelAcCli:GoLine(nLinhaGrid)
						oModelAcCli:LoadValue("G48_OPERA" ,"3")
						oModelAcCli:SetValue("G48_CODACD" ,(cAliasAcordo)->ACORDO )
	
					EndIf
		
				Else
	
					cOpera := "1"
	
					While lAplica
	
						lAplica := .F.
						
						//Não aplica acordo repetido para operação de Inclusão
						If cOpera == "2" .Or. (cOpera == '1' .And. !oModelAcCli:SeekLine({{"G48_CODACD",(cAliasAcordo)->ACORDO},{"G48_OPERA",cOpera},{"G48_ESTORN","2"}}))
							If !oModelAcCli:IsDeleted() .And. oModelAcCli:Length() == 1 .And. Empty(oModelAcCli:GetValue("G48_CODACD"))
								nLinhaGrid := 1
							Else
								nLinhaGrid := oModelAcCli:AddLine()
							EndIf
		
							oModelAcCli:GoLine(nLinhaGrid)
							oModelAcCli:LoadValue("G48_OPERA" ,cOpera)
							oModelAcCli:SetValue("G48_CODACD" ,(cAliasAcordo)->ACORDO )
		
							//Caso de FEE, aplica N vezes conforme numero de alteracoes
							If (cAliasAcordo)->TPFEE == "C01" .And. nFees > 0
								nFees    := nFees - 1
								lAplica  := .T.
								cOpera	  := "2"
							EndIf
							
						EndIf
	
					EndDo
	
				EndIf
	
			EndIf
		EndIf
		(cAliasAcordo)->(dbSkip())
	EndDo
	(cAliasAcordo)->(dbCloseArea())

	//Em caso de REEMBOLSO, ira verificar para cada acordo aplicado ao item de origem se o tipo de acordo (cliente e fornecedor) esta parametrizado para
	//estornar no reembolso, se estiver, ira lancar na respectiva GRID com o "sinal" invertido (pagar = receber, e receber = pagar)
	If oModelG3Q:GetValue("G3Q_OPERAC") == "2"

		nLinAtu  := oModelG3Q:GetLine()
		cDocOrig := oModelG3Q:GetValue("G3Q_DOCORI")

		If !Empty(cDocOrig) .And. IIF( Empty(oModelG3Q:GetValue("G3Q_IDREF")), oModelG3Q:SeekLine({{"G3Q_DOC",cDocOrig}}), oModelG3Q:SeekLine( { {"G3Q_DOC",cDocOrig},{"G3Q_NUMID",oModelG3Q:GetValue("G3Q_IDREF")},{"G3Q_IDITEM",oModelG3Q:GetValue("G3Q_ITEREF")},{"G3Q_NUMSEQ",oModelG3Q:GetValue("G3Q_SEQREF")} } ) )

			nLinhaPai := oModelG3Q:GetLine()
			
			For nItemAcordo:=1 To oModelAcCli:Length()

				oModelAcCli:GoLine(nItemAcordo)

				If !oModelAcCli:IsDeleted()

				cAco := oModelAcCli:GetValue("G48_CODACD")
				cRev := Ta034TemAcordo(cAco)

				If !Empty(cRev) .And. G5V->(dbSeek(xFilial("G5V")+cAco+cRev))

						//-- Acordo-Reembolso - SIM
					If G5V->G5V_ESTREE == "1"

						cG48V01 := oModelAcCli:GetValue("G48_SEGNEG")
						cG48V02 := oModelAcCli:GetValue("G48_CODACD")
						cG48V03 := oModelAcCli:GetValue("G48_CODREC")
						cG48V04 := oModelAcCli:GetValue("G48_TPACD" )
						cG48V05 := oModelAcCli:GetValue("G48_OPERA" )
						
							//-- Reposiciona no reembolso (PAI)
						oModelG3Q:GoLine(nLinAtu)
						
						lRet := .T.
						
						//Só aplica acordo na fatura se não tiver item financeiro de intermediação finalizado
						If G5V->G5V_FTSERV == '1'
							lRet := T34VIncAco('1')  
						EndIf
						
						If lRet .And. cG48V05 == '1' .And. !oModelAcCli:SeekLine({{"G48_CODACD",cAco},{"G48_CODREC",cRev},{"G48_OPERA",cG48V05},{"G48_ESTORN","1"}})
						
							If !oModelAcCli:IsDeleted() .And. oModelAcCli:Length() == 1 .And. Empty(oModelAcCli:GetValue("G48_CODACD"))// vazio, gatilha o primeiro acordo
								nLinhaGrid := 1
							Else
								nLinhaGrid := oModelAcCli:AddLine()
							EndIf
	
								//-- Reposiciona nos acordos reembolso (Filhos)
							oModelAcCli:GoLine(nLinhaGrid)
	
							If cG48V04 == "1" //Original = RECEITA, estorno = ABATIMENTO DE RECEITA
								oModelAcCli:SetValue("G48_TPACD","2" )
							ElseIf cG48V04 == "2" //Original = ABATIMENTO DE RECEITA, estorno = RECEITA
								oModelAcCli:SetValue("G48_TPACD","1" )
							EndIf
	
							oModelAcCli:SetValue("G48_SEGNEG",cG48V01)
							oModelAcCli:LoadValue("G48_OPERA"	, "1")
							oModelAcCli:SetValue("G48_ESTORN","1")
							oModelAcCli:SetValue("G48_CODACD",cG48V02)
							oModelAcCli:SetValue("G48_CODREC",cRev) //nao gatilhava a versão da revisão.
						
						EndIf
							
						oModelG3Q:GoLine(nLinhaPai)
						
					EndIf

				EndIf

			EndIf

			Next nItemAcordo

		EndIf
		oModelG3Q:GoLine(nLinAtu)
	EndIf

	//Avalia aplicação de acordo Padrão
	If !lCancela .AND. (oModelG3R:GetValue("G3R_TOTREC") + oModelG3Q:GetValue("G3Q_TOTREC")) <= 0 .And. (oModelG3Q:GetValue("G3Q_TPDOC") $ "|1|2|3|4") 

		cRev := Ta034TemAcordo(SuperGetMv(aParAcordo[nSegmento],.T.,""))
		
		// Aplica apenas se existir uma revisão válida.
		If Alltrim(cRev) != "" .AND. !oModelAcCli:SeekLine({ {"G48_CODACD",SuperGetMv(aParAcordo[nSegmento],.T.,"")},{"G48_CODREC",cRev} })
			If !oModelAcCli:IsDeleted() .And. oModelAcCli:Length() == 1 .And. Empty(oModelAcCli:GetValue("G48_CODACD"))
				nLinhaGrid := 1
			Else
				nLinhaGrid := oModelAcCli:AddLine()
			EndIf
			oModelAcCli:GoLine(nLinhaGrid)
			oModelAcCli:LoadValue("G48_OPERA" , "1")
			oModelAcCli:SetValue("G48_CODACD" , SuperGetMv(aParAcordo[nSegmento],.T.,""))
			oModelAcCli:SetValue("G48_CODREC" , cRev)
			oModelAcCli:SetValue("G48_TPACD"  , "1" )
		EndIf

	EndIf

ElseIf oModelG3Q:GetValue('G3Q_OPERAC') == "4" .And. T34VIncAco('1')

	oModelAcCli:SetNoInsertLine(.F.)
	If !oModelAcCli:IsDeleted() .And. oModelAcCli:Length() == 1 .And. Empty(oModelAcCli:GetValue("G48_CODACD"))
		nLinhaGrid := 1
	Else
		nLinhaGrid := oModelAcCli:AddLine()
	EndIf
	oModelAcCli:GoLine(nLinhaGrid)
	oModelAcCli:SetValue ("G48_DESCR" , Posicione("SB1", 1 , xFilial("SB1") + oModelG3Q:GetValue('G3Q_PROD'), "B1_DESC"))
	oModelAcCli:SetValue ("G48_APLICA", IIF(Empty(oModelAcCli:GetValue('G48_APLICA')), "001", Soma1(oModelAcCli:GetValue('G48_APLICA'))))
	oModelAcCli:SetValue ("G48_CLIFOR", "1")
	oModelAcCli:SetValue ("G48_NIVEL" , Posicione("G8B", 1 , xFilial("G8B") + "V01", "G8B_NIVEL"))
	oModelAcCli:SetValue ("G48_TPVLR" , "2")
	oModelAcCli:SetValue ("G48_TPACD" , "1")
	oModelAcCli:SetValue ("G48_CLASS" , "V01")
	oModelAcCli:SetValue ("G48_CODPRD", oModelG3Q:GetValue('G3Q_PROD'))
	oModelAcCli:LoadValue("G48_VLACD" , oModelG3Q:GetValue('G3Q_PRCBAS'))
	oModelAcCli:SetValue ("G48_MOEDA" , oModelG3Q:GetValue('G3Q_MOEDCL'))
	oModelAcCli:LoadValue("G48_STATUS", "1")
	oModelAcCli:SetValue ("G48_COMSER", "1")
	oModelAcCli:SetValue ("G48_INTERV", "3")
	oModelAcCli:SetValue ("G48_ESTORN", "2")
	oModelAcCli:LoadValue("G48_OPERA" , "1")
	oModelAcCli:SetValue ("G48_SEGNEG", oModel:GetValue('G3P_FIELDS', 'G3P_SEGNEG'))
	oModelAcCli:SetValue ("G48_DTINCL", dDataBase)
	oModelAcCli:SetValue ("G48_FILREF", cFilAnt)
	
	oModelAcCli:SetNoInsertLine(.T.)
EndIf

oModelAcCli:SetNoDeleteLine(.T.)
oModelG4C:SetNoDeleteLine(.T.)

Return(Nil)


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34VldSts
	Validacao dos status dos acordos

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34VldSts(cTipoAco)

Local lRetorno 		:= .T.
Local oModel       	:= FwModelActive()
Local oModelGrid   	:= oModel:GetModel(Iif(cTipoAco == "1","G48A_ITENS","G48B_ITENS"))
Local cCodAcd			:= oModelGrid:GetValue("G48_CODACD")
Local cAplica			:= oModelGrid:GetValue("G48_APLICA")

If oModelGrid:GetValue("G48_STATUS") == "1"
	
	//Só aplica acordo na fatura se não tiver item financeiro de intermediação finalizado
	If oModelGrid:GetValue("G48_COMSER") == '1'
		
		lRetorno := T34VIncAco(cTipoAco)
		
	EndIf 

	If lRetorno
		//Para ativar o acordo
		oModelGrid:LoadValue("G48_MOTINT"	," "				)
		oModelGrid:LoadValue("G48_DTINT"	,cToD("  /  /  ")	)
		oModelGrid:LoadValue("G48_USUINT"	," "				)
		oModelGrid:LoadValue("G48_NOMUSU"	," "				)
	EndIf

ElseIf oModelGrid:GetValue("G48_STATUS") == "3"

	If !IsInCallStack("T34Acordos") .And. !IsInCallStack("Tur034Canc") .And. !IsInCallStack("TA042Parc") .And. !IsInCallStack("TA042Acert") .And. !IsInCallStack("TA042NShow") .And. !IsInCallStack("T34CaAcCli")
		//Para cancelar um acordo o item financeiro dele deve estar em aberto
		
		lRetorno := T34VAltAco(cTipoAco, cCodAcd, cAplica)
		
		If lRetorno
			lRetorno := Tura34Inte(oModelGrid)
		EndIf
	
	Else
		//Cancelamento automático
		oModelGrid:LoadValue("G48_DTINT"	,dDataBase)
		oModelGrid:LoadValue("G48_USUINT"	,__cUserId)
		oModelGrid:LoadValue("G48_NOMUSU"	,cUserName)
	EndIf

Else
	lRetorno := .F.
	
EndIf

Return lRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34XBAco
	Monta a consulta padrao de acordos conforme o tipo de acordo (cliente ou
	fornecedor)

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura34XBAco(nAcao)
Local oView    := FwViewActive()
Local uRetorno := Nil

If nAcao <> 1
	If oView:aCurrentSelect[1] == "G48A_ITENS"
		Conpad1(,,,"G5VACO")
	Else
		Conpad1(,,,"G4WACO")
	EndIf
Else
	If oView:aCurrentSelect[1] == "G48A_ITENS"
		uRetorno := G5V->G5V_CODACO
	Else
		uRetorno := G5W->G5W_CODACO
	EndIf
EndIf

Return(uRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34AtuAco
	Atualiza dados do acordo

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34AtuAco(cCodAcordo,cTipoAcordo,lOrigRV,oView)
Local aAreaBkp     := GetArea()
Local cGrid        := Iif(cTipoAcordo == "1","G48A_ITENS","G48B_ITENS")
Local oModel       := FwModelActive()
Local oModelGrid   := oModel:GetModel(cGrid)
Local oModelG3Q    := oModel:GetModel("G3Q_ITENS")
Local oModelG3R    := oModel:GetModel("G3R_ITENS")
Local cAliasAcordo := GetNextAlias()
Local nValor       := 0
Local cBasCalc     := ""
Local aValores     := {.F.,0,0,""}
Local cTpVal       := ""
Local cTpAcordo    := ""
Local nAcdFor	     := 0
Local oModelAcFor  := Nil
Local nBkpLine		:= 0
Local nSeq			:= 0

Default lOrigRV    := .T.

If cTipoAcordo == "1"
	BeginSql Alias cAliasAcordo
		SELECT
			G5V.G5V_CODACO ACORDO, G5V.G5V_CODREV REVISAO, G5V.G5V_TPFEE TPFEE, G5V.G5V_DESCRI DESCRI,
			G5V.G5V_NIVEL NIVEL, G5V.G5V_TPACO TPACOR, G5V.G5V_ACOORI ACOORI,
			G5V.G5V_TPVAL TPVAL, G5V.G5V_BASCAL BASCAL, G5V.G5V_FTSERV FTSERV, G5V.G5V_VALOR VALOR,
			'1' CLIFOR, G5V_ESTREE EST_REEMB
		FROM
			%table:G5V% G5V
		WHERE
			G5V.G5V_FILIAL = %xFilial:G5V% AND G5V.%NotDel% AND
			G5V.G5V_CODACO = %Exp:cCodAcordo% AND G5V.G5V_MSBLQL <> '1'
	EndSql
Else
	BeginSql Alias cAliasAcordo
		SELECT
			G4W.G4W_CODACO ACORDO, G4W.G4W_CODREV REVISAO, G4W.G4W_CLASSI TPFEE, G4W.G4W_DESCRI DESCRI,
			G4W.G4W_NIVEL NIVEL, G4W.G4W_TPACO TPACOR, ' ' ACOORI,
			G4W.G4W_TPVAL TPVAL, G4W.G4W_BASCAL BASCAL, G4W.G4W_DESCFT FTSERV, G4W.G4W_VALOR VALOR,
			'2' CLIFOR, G4W_ESTREE EST_REEMB
		FROM
			%table:G4W% G4W, %table:G8B% G8B
 		WHERE
			G4W.G4W_FILIAL = %xFilial:G4W% AND G4W.%NotDel% AND
			G4W.G4W_CODACO = %Exp:cCodAcordo% AND G4W.G4W_MSBLQL <> '1' AND
			G8B.G8B_FILIAL = %xFilial:G8B% AND G8B.%NotDel% AND
			G8B.G8B_CODIGO = G4W.G4W_CLASSI AND
			G8B.G8B_APLCRV = '1' AND
			G8B.G8B_CLIFOR = '2'
		ORDER BY G4W.G4W_NIVEL

	EndSql
EndIf

dbSelectArea(cAliasAcordo)
If (cAliasAcordo)->(!Eof())

	//Se for acordo de clientes, e tipo C01, busca as regras do transaction FEE na tabela G5X
	If (cAliasAcordo)->CLIFOR == "1"
		If (cAliasAcordo)->TPFEE == "C01"
			aValores := T34FeeC01((cAliasAcordo)->ACORDO,(cAliasAcordo)->REVISAO,oModelG3Q:GetValue("G3Q_GRPPRD"),oModelG3Q:GetValue("G3Q_TPEMIS"),oModelG3Q:GetValue("G3Q_DESTIN"),.F.,oModelGrid:GetValue("G48_OPERA"),oModelG3Q:GetValue("G3Q_OPERAC"))
			nValor 	:= aValores[2]
			cBasCalc 	:= aValores[3]
			cTpVal		:= aValores[4]
		Else
			nValor 	:= (cAliasAcordo)->VALOR
			cBasCalc 	:= (cAliasAcordo)->BASCAL
			cTpVal		:= (cAliasAcordo)->TPVAL
		EndIf
	Else
	
		cBasCalc	:= (cAliasAcordo)->BASCAL
		cTpVal		:= (cAliasAcordo)->TPVAL
		nValor  	:= (cAliasAcordo)->VALOR

	EndIf

	nSeq := Val(oModelGrid:GetValue('G48_APLICA',If(oModelGrid:GetLine() == 1,oModelGrid:GetLine(),oModelGrid:GetLine()-1)))+1
	
	oModelGrid:LoadValue("G48_FILREF"	,cFilAnt)
	oModelGrid:LoadValue("G48_APLICA"	,StrZero(nSeq,TamSx3("G48_APLICA")[1])	 )
	oModelGrid:LoadValue("G48_SEGNEG"	,oModel:GetValue('G3P_FIELDS','G3P_SEGNEG')	 )
	oModelGrid:SetValue("G48_CODREC"	,(cAliasAcordo)->REVISAO )
	oModelGrid:SetValue("G48_CLIFOR"	,(cAliasAcordo)->CLIFOR)
	oModelGrid:SetValue("G48_DESCR"		,(cAliasAcordo)->DESCRI )
	oModelGrid:SetValue("G48_NIVEL"		,(cAliasAcordo)->NIVEL )

	If (cAliasAcordo)->TPFEE == "C07" //Grava Tipo correto nos Acordos de repasse

		oModelAcFor  := oModel:GetModel("G48B_ITENS")
		
		If ( oModelGrid:GetValue("G48_ESTORN") <> "1" ) //Aplicação de acordo que não é estorno (reembolso)
		
			For nAcdFor := 1 To oModelAcFor:Length()
						
				oModelAcFor:GoLine(nAcdFor)
						
				If (cAliasAcordo)->ACOORI == oModelAcFor:GetValue("G48_CODACD")
							
					If oModelAcFor:GetValue("G48_TPACD") $ "1|2"
						//Acordos de Repasse são operações opostas aos acordos originais de fornecedores aos quais estão atrelados					
						cTpAcordo := Iif(oModelAcFor:GetValue("G48_TPACD") == "1","2","1")
					Else
						cTpAcordo := oModelAcFor:GetValue("G48_TPACD")
					EndIf
								
					If ( !Empty(cTpAcordo) )
						Exit
					EndIf
							
				EndIf
						
			Next nAcdFor

		Else //Estorno do Acordo de Repasse
				
			nBkpLine := oModelGrid:GetLine()
			//No estorno, não é feito a operção inversa sobre o acordo original do fornecedor
			//é realizada a operação inversa sobre a aplicação do acordo de repasse 	
			If ((cAliasAcordo)->EST_REEMB == "1" )
				
				For nAcdFor := 1 to oModelGrid:Length()
					
					If ( !oModelGrid:IsDeleted(nAcdFor) )
						
						If ( oModelGrid:GetValue("G48_TPACD",nAcdFor) $ "1|2" .And. oModelGrid:GetValue("G48_ESTORN",nAcdFor) <> "1" )
							cTpAcordo := Iif(oModelGrid:GetValue("G48_TPACD",nAcdFor) == "1","2","1")
							Exit
						Endif
						
					Endif
					
				Next nAcdFor   
			
			Endif						
					
			oModelGrid:GoLine(nBkpLine)
			
		EndIf
		
		oModelGrid:SetValue("G48_TPACD"		,cTpAcordo )

	Else
		
		If ( oModelG3Q:GetValue("G3Q_OPERAC") <> "2" .or.; //Não reembolso
			(oModelG3Q:GetValue("G3Q_OPERAC") == "2" .And.  oModelGrid:GetValue("G48_ESTORN") <> "1" /*Empty(oModelGrid:GetValue("G48_TPACD"))*/) )  //Reembolso
			
			oModelGrid:SetValue("G48_TPACD"		,(cAliasAcordo)->TPACOR )
			
		Endif	
	
	EndIf

	oModelGrid:SetValue("G48_CLASS"		,(cAliasAcordo)->TPFEE )
	oModelGrid:SetValue("G48_CODPRD"	,FwFldGet("G3Q_PROD") )
	oModelGrid:SetValue("G48_ACDBAS"	,(cAliasAcordo)->ACOORI )
	oModelGrid:SetValue("G48_TPVLR"		,cTpVal )
	oModelGrid:SetValue("G48_COMSER"	,(cAliasAcordo)->FTSERV )
	oModelGrid:SetValue("G48_STATUS"	,"1")

	If (cAliasAcordo)->CLIFOR == "1"
		oModelGrid:SetValue("G48_MOEDA "	,FwFldGet("G3Q_MOEDCL") )
		oModelGrid:SetValue("G48_CONTAC"	,FwFldGet("G3Q_CONTAC") )
		oModelGrid:SetValue("G48_CCUSTO"	,FwFldGet("G3Q_CCUSTO") )
		oModelGrid:SetValue("G48_ITEMCO"	,FwFldGet("G3Q_ITEMCO") )
		oModelGrid:SetValue("G48_CLASVL"	,FwFldGet("G3Q_CLASVL") )
	Else
		oModelGrid:SetValue("G48_MOEDA "	,FwFldGet("G3R_MOEDA") )
		oModelGrid:SetValue("G48_CONTAC"	,FwFldGet("G3R_CONTAC") )
		oModelGrid:SetValue("G48_CCUSTO"	,FwFldGet("G3R_CCUSTO") )
		oModelGrid:SetValue("G48_ITEMCO"	,FwFldGet("G3R_ITEMCO") )
		oModelGrid:SetValue("G48_CLASVL"	,FwFldGet("G3R_CLASVL") )
		oModelGrid:SetValue("G48_NATURE"	,T34NatAco(oModel) )
	EndIf

	If !IsInCallStack("T34Acordos") .And. !IsInCallStack("Tur034Canc") .And. !IsInCallStack("TURA040")
		oModelGrid:SetValue("G48_INTERV"	,"1")
	Else
		oModelGrid:SetValue("G48_INTERV"	,"3")
	EndIf

	oModelGrid:SetValue("G48_BASECL"	,cBasCalc )

	If cTpVal == '2'
		oModelGrid:SetValue("G48_VLBASE"	,0 )
		oModelGrid:SetValue("G48_PERACD"	,0 )
		oModelGrid:SetValue("G48_VLACD"		,nValor )
	Else
		oModelGrid:SetValue("G48_VLBASE"	,0 )
		oModelGrid:SetValue("G48_PERACD"	,nValor )
		oModelGrid:SetValue("G48_VLACD"		,0 )
	EndIf

	T34CalcAco(cCodAcordo,oModelGrid:GetValue("G48_APLICA"),(cAliasAcordo)->CLIFOR, (cAliasAcordo)->NIVEL, lOrigRV) //Calcula valor do acordo e recalcula os demais

EndIf

(cAliasAcordo)->(dbCloseArea())

RestArea(aAreaBkp)
If !IsBlind()
	If !IsInCallStack("TURA040") .And. !IsInCallStack("TURA048") .And. !IsInCallStack("T34Acordos") .And. !IsInCallStack("Tur034Canc") .And. !IsInCallStack("Tur039Alt") .And. !FwIsInCallStack('T39GerAcer') .And. ValType(oView) == "O" .And. oView:GetModel():GetId() == "TURA034"
		If oView:aCurrentSelect[1] == "G48B_ITENS"
			oView:Refresh()
			oView:SelectFolder("PASTAS_VALORES",17,2)
		Else
			oView:Refresh()
			oView:SelectFolder("PASTAS_DOCRES",4,2)
		EndIf
	EndIf
Endif
Return(Nil)


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34CalcAco
	Recalcula valores dos acordos

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function T34CalcAco(cAcordoAtual, cAplicaAtu, cTipoAco, cNivel, lOrigRV, lRecursive)

Local aArea		  := GetArea()
Local oModel       := FwModelActive()
Local oModelG3Q    := oModel:GetModel("G3Q_ITENS")
Local oModelG3R    := oModel:GetModel("G3R_ITENS")
Local oModelAcor   := oModel:GetModel(IIf(cTipoAco == "1","G48A_ITENS","G48B_ITENS"))
Local lReembolso   := oModelG3Q:GetValue("G3Q_OPERAC") == "2"  
Local nLineAtu     := 0
Local aGrid        := {}
Local nX           := 0
Local nItemAcordo  := 0
Local nSinal		:= 0

Local aValores     := {0,0}
Local nAcdCli	     := 0
Local oModelAcCli  := Nil
Local nAcdFor	     := 0
Local oModelAcFor  := Nil

Local lUpdG3Q		:= !( oModelG3Q:CanUpdateLine() )
Local lUpdG3R		:= !( oModelG3R:CanUpdateLine() )
Local lUpdAcordo	:= !( oModelAcor:CanUpdateLine() )


Default cAcordoAtual := ""
Default cAplicaAtu	:= ""
Default cNivel		:= "0"
Default lRecursive  := .F.

oModelG3Q:SetNoUpdateLine( .F. )
oModelG3R:SetNoUpdateLine( .F. )
oModelAcor:SetNoUpdateLine( .F. )


//Zera os totais dos acordos
dbSelectArea("G8B")
G8B->(dbSetOrder(2)) //G8B_FILIAL+G8B_CLIFOR
G8B->(dbSeek(xFilial("G8B")+cTipoAco))
While G8B->(!Eof()) .And. G8B->(G8B_FILIAL+G8B_CLIFOR) == xFilial("G8B")+cTipoAco
	If G8B->G8B_MSBLQL <> '1'
		If !Empty(G8B->G8B_DESTIN)
			If G8B->G8B_CLIFOR == "1"
				oModelG3Q:SetValue(AllTrim(G8B->G8B_DESTIN)	,0)
			Else
				oModelG3R:SetValue(AllTrim(G8B->G8B_DESTIN)	,0)
			EndIf
		EndIf
	EndIf	
	G8B->(dbSkip())
EndDo

//Recalcula valores dos acordos
nLineAtu := oModelAcor:GetLine()

For nItemAcordo := 1 To oModelAcor:Length()
	oModelAcor:GoLine(nItemAcordo)
	aAdd(aGrid,{oModelAcor:GetValue("G48_NIVEL")+oModelAcor:GetValue("G48_APLICA"),nItemAcordo})
Next nItemAcordo

aGrid := aSort(aGrid,,,{|x,y| x[1] < y[1] })

For nX := 1 To Len(aGrid)
	
	oModelAcor:GoLine( aGrid[nX][2] )
	
	If !oModelAcor:IsDeleted() .And. oModelAcor:GetValue("G48_STATUS") $ "1|4" .And.;
		!(oModelAcor:GetValue("G48_CLIFOR") == "2" .And. oModelAcor:GetValue("G48_CLASS") == "C11")
	
		//Só realcula acordos em aberto //Não recalcula C11 de fornecedor
		If T34VAltAco(cTipoAco, oModelAcor:GetValue("G48_CODACD"), oModelAcor:GetValue("G48_APLICA"))
		
			If oModelAcor:GetValue("G48_CLASS") == "C07" .And.  oModelAcor:GetValue("G48_CODACD") == cAcordoAtual .And.  oModelAcor:GetValue("G48_APLICA") == cAplicaAtu  //Repasse
		
				aValores[1] 	:= T34FeeC07(oModelAcor:GetValue("G48_ACDBAS"),.F.)[2]
				aValores[2]  	:= aValores[1] * (oModelAcor:GetValue("G48_PERACD")/100)
				
				oModelAcor:LoadValue("G48_VLBASE"	,aValores[1] )
				oModelAcor:LoadValue("G48_VLACD"	,aValores[2] )
				
				
				oModelAcor:LoadValue("G48_ATUIF",T34AtuIF(oModelAcor:GetValue("G48_COMSER"),cTipoAco))
				
			ElseIf oModelAcor:GetValue("G48_CLIFOR") == "2" .And. oModelAcor:GetValue("G48_BASECL") == "16" .And.; //Calcula pernoite apenas na sua inclusão ou alteração de Status 
					oModelAcor:GetValue("G48_CODACD") == cAcordoAtual .And.  oModelAcor:GetValue("G48_APLICA") == cAplicaAtu
			
					If !("G48_VLACD" $ Readvar())
						
						aValores[1] 	:= 0
						aValores[2]  	:= Ta34VlrPer(oModelG3Q:GetValue("G3Q_TPSEG"),oModelAcor:GetValue("G48_CODACD"),oModelAcor:GetValue("G48_CODREC"))
						
						oModelAcor:LoadValue("G48_VLBASE"	, aValores[1] )
						oModelAcor:LoadValue("G48_VLACD"	, aValores[2] )
					
						oModelAcor:LoadValue("G48_ATUIF",T34AtuIF(oModelAcor:GetValue("G48_COMSER"),cTipoAco))
					
					EndIf
					
			
			ElseIf oModelAcor:GetValue("G48_CLASS") <> "C07" .And.; 
					oModelAcor:GetValue("G48_TPVLR") == "1" .And.; 
					(Val(oModelAcor:GetValue("G48_NIVEL")) > Val(cNivel) .Or. (oModelAcor:GetValue("G48_CODACD") == cAcordoAtual .And.  oModelAcor:GetValue("G48_APLICA") == cAplicaAtu ))//Calcula o proprio acordo e os de nivel superior
		
					aValores := T34ValBase(oModelAcor:GetValue("G48_CLIFOR"),oModelAcor:GetValue("G48_PERACD"),oModelAcor:GetValue("G48_BASECL"),lOrigRV)
						
					oModelAcor:LoadValue("G48_VLBASE"	,aValores[1] )
					oModelAcor:LoadValue("G48_VLACD"	,aValores[2] )

					oModelAcor:LoadValue("G48_ATUIF",T34AtuIF(oModelAcor:GetValue("G48_COMSER"),cTipoAco))
			
			Else
		
				aValores[2]:= oModelAcor:GetValue("G48_VLACD")
				
				If oModelAcor:GetValue("G48_COMSER") == '1'
					oModelAcor:LoadValue("G48_ATUIF",T34AtuIF(oModelAcor:GetValue("G48_COMSER"),cTipoAco))
				EndIF
		
			EndIf
			
		Else
		
			aValores[2]:= oModelAcor:GetValue("G48_VLACD")
		
		EndIf

		 	
		dbSelectArea("G8B")
		G8B->(dbSetOrder(1))
	
		If G8B->(dbSeek(xFilial("G8B")+oModelAcor:GetValue("G48_CLASS"))) .And. !Empty(G8B->G8B_DESTIN)
			
			If ( G8B->G8B_TIPO <> oModelAcor:GetValue("G48_TPACD") )	//Se ha diferenca entre os tipos, entao sera valor a ser abatido
				nSinal := -1
			Else
				nSinal := 1	
			Endif
		
			If G8B->G8B_CLIFOR == "1"
				oModelG3Q:SetValue(AllTrim(G8B->G8B_DESTIN),oModelG3Q:GetValue(AllTrim(G8B->G8B_DESTIN))+(aValores[2] * nSinal))
			Else
				oModelG3R:SetValue(AllTrim(G8B->G8B_DESTIN),oModelG3R:GetValue(AllTrim(G8B->G8B_DESTIN))+(aValores[2] * nSinal))
			EndIf

		EndIf

	EndIf

	//Atualiza acordos de fornecedor com base em DU
	If oModelAcor:GetValue("G48_CLIFOR") == "1" .And. oModelAcor:GetValue("G48_CLASS") == "C11" .And. !lRecursive

		oModelAcFor := oModel:GetModel("G48B_ITENS")

		For nAcdFor := 1 To oModelAcFor:Length()
			oModelAcFor:GoLine(nAcdFor)
			If oModelAcFor:GetValue("G48_BASECL") == "06"
				T34CalcAco(oModelAcFor:GetValue("G48_CODACD"),oModelAcFor:GetValue("G48_APLICA"), "2", oModelAcFor:GetValue("G48_NIVEL"), .T.)
			EndIf
		Next nAcdFor

	EndIf
	
	//Atualiza Repasse
	If oModelAcor:GetValue("G48_CLIFOR") == "2" .And. oModelAcor:GetValue("G48_CLASS") <> "C11" 

		oModelAcCli := oModel:GetModel("G48A_ITENS")

		For nAcdCli := 1 To oModelAcCli:Length()
			oModelAcCli:GoLine(nAcdCli)
			If oModelAcor:GetValue("G48_CODACD") == oModelAcCli:GetValue("G48_ACDBAS")
				T34CalcAco(oModelAcCli:GetValue("G48_CODACD"),oModelAcCli:GetValue("G48_APLICA"), "1", oModelAcCli:GetValue("G48_NIVEL"), .T., .T.)
			EndIf
		Next nAcdCli

	EndIf
Next


oModelG3Q:SetNoUpdateLine( lUpdG3Q )
oModelG3R:SetNoUpdateLine( lUpdG3R )
oModelAcor3R:SetNoUpdateLine( lUpdAcordo )


oModelAcor:GoLine(nLineAtu)

RestArea(aArea)

Return .T.


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34ValBase
	Retorna vetor com os valores do acordo + revisao informado conforme regras

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34ValBase(cTipoAcordo,nValor,cBaseCalculo,lOrigRV)
Local aRetorno   := {0,0}
Local oModel       := FwModelActive()
Local oModelG3Q    := oModel:GetModel("G3Q_ITENS")
Local oModelG3R    := oModel:GetModel("G3R_ITENS")

//Regra dos valores
//1o. CLIENTES
If cTipoAcordo == "1"

		If cBaseCalculo == "01" //Tarifa
			aRetorno[1] := Iif(lOrigRV,oModelG3Q:GetValue("G3Q_TARIFA"),G3Q->G3Q_TARIFA)

		ElseIf cBaseCalculo == "02" //Taxa
			aRetorno[1] := IIf(lOrigRV,oModelG3Q:GetValue("G3Q_TAXA"),G3Q->G3Q_TAXA)

		ElseIf cBaseCalculo == "03" //Extras
			aRetorno[1] := IIf(lOrigRV,oModelG3Q:GetValue("G3Q_EXTRA"),G3Q->G3Q_EXTRA)

		ElseIf cBaseCalculo == "04" //Taxas Agencia
			aRetorno[1] := IIf(lOrigRV,oModelG3Q:GetValue("G3Q_TAXAAG"),G3Q->G3Q_TAXAAG)

		ElseIf cBaseCalculo == "05" //Desconto
			aRetorno[1] := IIf(lOrigRV,oModelG3Q:GetValue("G3Q_DESC"),G3Q->G3Q_DESC)

		ElseIf cBaseCalculo == "06" //Repasse
			aRetorno[1] := IIf(lOrigRV,oModelG3Q:GetValue("G3Q_REPASS"),G3Q->G3Q_REPASS)

		ElseIf cBaseCalculo == "07" //Mark Up
			aRetorno[1] := IIf(lOrigRV,oModelG3Q:GetValue("G3Q_MARKUP"),G3Q->G3Q_MARKUP)

		ElseIf cBaseCalculo == "08" //Taxa DU
			aRetorno[1] := Iif(lOrigRV,oModelG3Q:GetValue("G3Q_TAXADU"),G3Q->G3Q_TAXADU)

		ElseIf cBaseCalculo == "09" //Receita Cliente
			aRetorno[1] := Iif(lOrigRV,oModelG3Q:GetValue("G3Q_TOTREC"),G3Q->G3Q_TOTREC)

		ElseIf cBaseCalculo == "10" //Valor Servico
			aRetorno[1] := Iif(lOrigRV,oModelG3Q:GetValue("G3Q_VLRSER"),G3Q->G3Q_VLRSER)

		ElseIf cBaseCalculo == "11" //Preco Base
			aRetorno[1] := Iif(lOrigRV,oModelG3Q:GetValue("G3Q_PRCBAS"),G3Q->G3Q_PRCBAS)

		ElseIf cBaseCalculo == "12" //Preco Agencia
			aRetorno[1] := Iif(lOrigRV,oModelG3Q:GetValue("G3Q_PRECAG"),G3Q->G3Q_PRECAG)

		ElseIf cBaseCalculo == "13" //Valor do Cliente
			aRetorno[1] := Iif(lOrigRV,oModelG3Q:GetValue("G3Q_VLFIM"),G3Q->G3Q_VLFIM)

		ElseIf cBaseCalculo == "14" //Tarifa + Taxas
			aRetorno[1] := IIf(lOrigRV,oModelG3Q:GetValue("G3Q_TARIFA")+oModelG3Q:GetValue("G3Q_TAXA"),G3Q->G3Q_TARIFA+G3Q->G3Q_TAXA)

		ElseIf cBaseCalculo == "15" //Tarifa - Desconto
			aRetorno[1] := IIf(lOrigRV,oModelG3Q:GetValue("G3Q_TARIFA")-oModelG3Q:GetValue("G3Q_DESC"),G3Q->G3Q_TARIFA-G3Q->G3Q_DESC)

		ElseIf cBaseCalculo == "16" //Pernoite
			aRetorno[1] := IIf(lOrigRV,oModelG3Q:GetValue("G3Q_REPASS")+oModelG3Q:GetValue("G3Q_DESC"),G3Q->G3Q_REPASS+G3Q->G3Q_DESC)

		ElseIf cBaseCalculo == "17" //Tarifa + Taxas - Desconto
			aRetorno[1] := IIf(lOrigRV,oModelG3Q:GetValue("G3Q_TARIFA")+oModelG3Q:GetValue("G3Q_TAXA")-oModelG3Q:GetValue("G3Q_DESC"),G3Q->G3Q_TARIFA+G3Q->G3Q_TAXA-G3Q->G3Q_DESC)

		EndIf

Else

		If cBaseCalculo == "01" //Tarifa
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_TARIFA"),G3R->G3R_TARIFA)

		ElseIf cBaseCalculo == "02" //Taxas
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_TAXA"),G3R->G3R_TAXA)

		ElseIf cBaseCalculo == "03" //Extras
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_EXTRAS"),G3R->G3R_EXTRAS)

		ElseIf cBaseCalculo == "04"  //Comissao
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_VLCOMI"),G3R->G3R_VLCOMI)

		ElseIf cBaseCalculo == "05" //Incentivo Fixo
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_VLINCE"),G3R->G3R_VLINCE)

		ElseIf cBaseCalculo == "06"  //Taxa DU
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_TAXADU"),G3R->G3R_TAXADU)

		ElseIf cBaseCalculo == "07"  //Taxa Fornecedor
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_TXFORN"),G3R->G3R_TXFORN)

		ElseIf cBaseCalculo == "08" //Receita Fornecedor
			aRetorno[1] := IIf(lOrigRV,oModelG3R:GetValue("G3R_TOTREC"),G3R->G3R_TOTREC)

		ElseIf cBaseCalculo == "09" //Valor Servico
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_VLRSER"),G3R->G3R_VLRSER)

		ElseIf cBaseCalculo == "10" //Valor Fornecedor
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_VLFIM"),G3R->G3R_VLFIM)

		ElseIf cBaseCalculo == "11" //Tarifa + Taxa
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_TARIFA") + oModelG3R:GetValue("G3R_TAXA"),G3R->G3R_TARIFA + G3R->G3R_TAXA)

		ElseIf cBaseCalculo == "12" //Tarifa - Comissao
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_TARIFA") - oModelG3R:GetValue("G3R_VLCOMI"),G3R->G3R_TARIFA - G3R->G3R_VLCOMI)

		ElseIf cBaseCalculo == "13" //Tarifa - Incentivo
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_TARIFA") - oModelG3R:GetValue("G3R_VLINCE"),G3R->G3R_TARIFA - G3R->G3R_VLINCE)

		ElseIf cBaseCalculo == "14" //Comissao + Incentivo
			aRetorno[1] := IIf(lOrigRV,oModelG3R:GetValue("G3R_VLCOMI") + oModelG3R:GetValue("G3R_VLINCE"),G3R->G3R_VLCOMI + G3R->G3R_VLINCE)

		ElseIf cBaseCalculo == "15" //Tarifa - (Comissao + Incentivo)
			aRetorno[1] := Iif(lOrigRV,oModelG3R:GetValue("G3R_TARIFA") - (oModelG3R:GetValue("G3R_VLCOMI") + oModelG3R:GetValue("G3R_VLINCE")), G3R->G3R_TARIFA - (G3R->G3R_VLCOMI + G3R->G3R_VLINCE) )

		EndIf

EndIf

If oModelG3Q:GetValue("G3Q_OPERAC") == '2' .And. aRetorno[1] < 0
	aRetorno[1] := aRetorno[1] * -1
EndIf

aRetorno[2] := aRetorno[1]*(nValor/100)

Return(aRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34FeeC01
	Retorna o valor a ser considerado como base ou valor fixo quando se tratar
	de acordo FEE tipo C01 (regras de acordo)

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Static Function T34FeeC01(cAcordo,cRevisao,cGrpPrd,cTpEmiss,cDestino,lValidacao,cOperSis,cOperDoc)

Local nValor   := 0
Local aAreaBkp := GetArea()
Local cBasCalc := ""
Local lAchou 	 := .F.
Local cTpVal	 := ""
Local oModel       := FwModelActive()
Local oModelG3Q    := oModel:GetModel("G3Q_ITENS")
Local cAliasAcordo := GetNextAlias()
Local cExpFiltro   := "%"

If lValidacao

	cExpFiltro := "%"

	If nSegmento == SEG_CORPORATIVO
		cExpFiltro += " G5V.G5V_CORP = 'T' "
	ElseIf nSegmento == SEG_EVENTO
		cExpFiltro += " G5V.G5V_EVENTO = 'T' "
	ElseIf SEG_LAZER
		cExpFiltro += " G5V.G5V_LAZER = 'T' "
	EndIf

	cExpFiltro += "%"

	BeginSql Alias cAliasAcordo
		SELECT
			G69.G69_CODACO ACORDO, G5V.G5V_CODREV REVISAO, G5V.G5V_TPFEE TPFEE, G5V.G5V_DESCRI DESCRI
		FROM
			%table:G69% G69, %table:G4L% G4L, %table:G5V% G5V
		WHERE
			G4L.G4L_FILIAL = %xFilial:G4L% AND G4L.%NotDel% AND
			G4L.G4L_CODIGO = %Exp:oModelG3Q:GetValue("G3Q_CLICMP")% AND 
			G69.G69_FILIAL = %xFilial:G69% AND G69.%NotDel% AND
			G69.G69_CODIGO = G4L.G4L_CODIGO AND
			G69.G69_TPFEE IN ('C05') AND
			G5V.G5V_FILIAL = %xFilial:G5V% AND G5V.%NotDel% AND
			G5V.G5V_CODACO = G69.G69_CODACO AND
			G5V.G5V_VIGINI <= %Exp:DToS(dDataBase)% AND G5V.G5V_VIGFIM >= %Exp:DToS(dDataBase)% AND
			G5V.G5V_MSBLQL <> '1' AND
			%Exp:cExpFiltro%
	EndSql

	If(cAliasAcordo)->(!Eof()) //Só aplica Transaction se não possuir Combo ativo
		(cAliasAcordo)->(dbCloseArea())
		Return({.F.,0,"",""})
	Else
		(cAliasAcordo)->(dbCloseArea())
	EndIf

EndIf

dbSelectArea("G5X")
G5X->(dbSetOrder(1))
G5X->(dbSeek(xFilial("G5X")+cAcordo+cRevisao ))
While !lAchou .And. G5X->(!Eof()) .And. G5X->(G5X_FILIAL+G5X_CODACO+G5X_CODREV) == xFilial("G5X")+cAcordo+cRevisao
	If 	G5X->G5X_GRPROD == cGrpPrd .And.;
		(AllTrim(G5X->G5X_ASSIST) == "99" .Or. AllTrim(G5X->G5X_ASSIST) == AllTrim(cTpEmiss)) .And.;
		(AllTrim(G5X->G5X_DESTIN) == "3" .Or. AllTrim(G5X->G5X_DESTIN) == AllTrim(cDestino))

		lAchou := .T.

		If !lValidacao

			If cOperSis == "1" .And. cOperDoc <> "2" //Inclusão diferente de reembolso
				nValor := G5X->G5X_VALOR
			ElseIf cOperSis == "1" .And. cOperDoc == "2" //Inclusão de Reembolso
				nValor := G5X->G5X_REEMBO
			ElseIf cOperSis == "2"
				nValor := G5X->G5X_REMARC
			ElseIf cOperSis == "3"
				nValor := G5X->G5X_CANCEL
			EndIf

			cTpVal   := G5X->G5X_TPVAL
			cBasCalc := G5X->G5X_BASCAL
		EndIf

		Exit
	EndIf

	G5X->(dbSkip())
EndDo

RestArea(aAreaBkp)

Return({lAchou,nValor,cBasCalc,cTpVal})

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34RegApl
	Aplica toda as regras de aplicacao do acordo que esta sendo analisado


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura34RegApl(cAcordo,cRevisao,cTipoAcordo,cRegVenda,cItemVenda,cNumSeq,oModel)
Local lRegraAplica := .T.
Local cAliasRegra  := ""
Local cWhereReg    := ""
Local cQueryReg    := ""
Local cEntidade    := ""
Local cAliasEnt    := ""
Local aEntidades   := {"SA1","SA2","G5M","G3P","G3Q","G3R","G3S","SB1","G3T","G3U","G3V","G3W","G3X","G3Y","G3Z","G40","G41","G42","G43","G44"}
Local aSeeks       := {}
Local aAreaBkp     := GetArea()
Local cRegra       := ""
Local oModelAux    := Nil
Local nX           := 0
Local bError		  := ErrorBlock( {|| TurErrForm( @lRegraAplica )  } )
Local bBlock       := ErrorBlock()
Local aFilEnt      := {"A1_FILIAL" , "A2_FILIAL" , "G5M_FILIAL", "G3P_FILIAL", ;
                       "G3Q_FILIAL", "G3R_FILIAL", "G3S_FILIAL", "B1_FILIAL" , ;
                       "G3T_FILIAL", "G3U_FILIAL", "G3V_FILIAL", "G3W_FILIAL", ;
                       "G3X_FILIAL", "G3Y_FILIAL", "G3Z_FILIAL", "G40_FILIAL", ;
                       "G41_FILIAL", "G42_FILIAL", "G43_FILIAL", "G44_FILIAL"}
Local aNomeEnt     := {RetSQLName('SA1'), RetSQLName('SA2'), RetSQLName('G5M'), RetSQLName('G3P'), ;
                       RetSQLName('G3Q'), RetSQLName('G3R'), RetSQLName('G3S'), RetSQLName('SB1'), ;
                       RetSQLName('G3T'), RetSQLName('G3U'), RetSQLName('G3V'), RetSQLName('G3W'), ;
                       RetSQLName('G3X'), RetSQLName('G3Y'), RetSQLName('G3Z'), RetSQLName('G40'), ;
                       RetSQLName('G41'), RetSQLName('G42'), RetSQLName('G43'), RetSQLName('G44')}
Default cRegVenda  := ""
Default cItemVenda := ""
Default oModel     := Nil

//Prepara as chaves de cada tabela possiveis de relacionamento
If Empty(cRegVenda) .And. oModel <> Nil
	AAdd(aSeeks,{"SA1","A1_COD = '" + oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_CLIENT") + "' AND A1_LOJA = '" + oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_LOJA") + "' " })
	AAdd(aSeeks,{"SA2","A2_COD = '" + oModel:GetModel("G3R_ITENS"):GetValue("G3R_FORNEC") + "' AND A2_LOJA = '" + oModel:GetModel("G3R_ITENS"):GetValue("G3R_LOJA") + "' " })
	AAdd(aSeeks,{"G5M", '' })
	AAdd(aSeeks,{"G3P",'oModel:GetModel("G3P_FIELDS")'})
	AAdd(aSeeks,{"G3Q",'oModel:GetModel("G3Q_ITENS")'})
	AAdd(aSeeks,{"G3R",'oModel:GetModel("G3R_ITENS")'})
	AAdd(aSeeks,{"G3S",'oModel:GetModel("G3S_ITENS")'})
	AAdd(aSeeks,{"SB1","B1_COD = '" + oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_PROD") + "' " })
	AAdd(aSeeks,{"G3T",'oModel:GetModel("G3T_ITENS")'})
	AAdd(aSeeks,{"G3U",'oModel:GetModel("G3U_ITENS")'})
	AAdd(aSeeks,{"G3V",'oModel:GetModel("G3V_ITENS")'})
	AAdd(aSeeks,{"G3W",'oModel:GetModel("G3W_ITENS")'})
	AAdd(aSeeks,{"G3X",'oModel:GetModel("G3X_ITENS")'})
	AAdd(aSeeks,{"G3Y",'oModel:GetModel("G3Y_ITENS")'})
	AAdd(aSeeks,{"G3Z",'oModel:GetModel("G3Z_ITENS")'})
	AAdd(aSeeks,{"G40",'oModel:GetModel("G40_ITENS")'})
	AAdd(aSeeks,{"G41",'oModel:GetModel("G41_ITENS")'})
	AAdd(aSeeks,{"G42",'oModel:GetModel("G42_ITENS")'})
	AAdd(aSeeks,{"G43",'oModel:GetModel("G43_ITENS")'})
	AAdd(aSeeks,{"G44",'oModel:GetModel("G44_ITENS")'})

ElseIf !Empty(cRegVenda)
	dbSelectArea("G3P")
	G3P->(dbSetOrder(1))
	G3P->(dbSeek(xFilial("G3P")+cRegVenda ))

	dbSelectArea("G3Q")
	G3Q->(dbSetOrder(1))
	G3Q->(dbSeek(xFilial("G3Q")+cRegVenda+cItemVenda+cNumSeq ))

	dbSelectArea("G3R")
	G3R->(dbSetOrder(1))
	G3R->(dbSeek(xFilial("G3R")+cRegVenda+cItemVenda+cNumSeq ))

	AAdd(aSeeks,{"SA1","A1_COD = '" + G3Q->G3Q_CLIENT + "' AND A1_LOJA = '" + G3Q->G3Q_LOJA + "' " })
	AAdd(aSeeks,{"SA2","A2_COD = '" + G3R->G3R_FORNEC + "' AND A2_LOJA = '" + G3R->G3R_LOJA + "' " })
	AAdd(aSeeks,{"G5M",'' })
	AAdd(aSeeks,{"G3P","G3P_NUMID = '" + G3P->G3P_NUMID + "' " })
	AAdd(aSeeks,{"G3Q","G3Q_NUMID = '" + G3P->G3P_NUMID + "' AND G3Q_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3Q_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G3R","G3R_NUMID = '" + G3P->G3P_NUMID + "' AND G3R_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3R_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G3S","G3S_NUMID = '" + G3P->G3P_NUMID + "' AND G3S_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3S_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"SB1","B1_COD = '" + G3Q->G3Q_PROD + "' " })
	AAdd(aSeeks,{"G3T","G3T_NUMID = '" + G3P->G3P_NUMID + "' AND G3T_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3T_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G3U","G3U_NUMID = '" + G3P->G3P_NUMID + "' AND G3U_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3U_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G3V","G3V_NUMID = '" + G3P->G3P_NUMID + "' AND G3V_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3V_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G3W","G3W_NUMID = '" + G3P->G3P_NUMID + "' AND G3W_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3W_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G3X","G3X_NUMID = '" + G3P->G3P_NUMID + "' AND G3X_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3X_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G3Y","G3Y_NUMID = '" + G3P->G3P_NUMID + "' AND G3Y_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3Y_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G3Z","G3Z_NUMID = '" + G3P->G3P_NUMID + "' AND G3Z_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3Z_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G3Z","G3Z_NUMID = '" + G3P->G3P_NUMID + "' AND G3Z_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G3Z_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G40","G40_NUMID = '" + G3P->G3P_NUMID + "' AND G40_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G40_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G41","G41_NUMID = '" + G3P->G3P_NUMID + "' AND G41_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G41_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G42","G42_NUMID = '" + G3P->G3P_NUMID + "' AND G42_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G42_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G43","G43_NUMID = '" + G3P->G3P_NUMID + "' AND G43_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G43_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })
	AAdd(aSeeks,{"G44","G44_NUMID = '" + G3P->G3P_NUMID + "' AND G44_IDITEM = '" + G3Q->G3Q_IDITEM + "' AND G44_NUMSEQ = '" + G3Q->G3Q_NUMSEQ + "' " })

EndIf

//Avalia se o acordo possui REGRAS DE APLICACAO
/*
cAliasRegra := GetNextAlias()
BeginSql Alias cAliasRegra
	SELECT G4X_IDTREE, G4X_TPENT, G4X.R_E_C_N_O_
	FROM %table:G4X% G4X
	WHERE G4X_FILIAL = %xFilial:G4X% AND G4X.%NotDel% AND
	      G4X_CODACO = %Exp:cAcordo% AND G4X_CODREV = %Exp:cRevisao% AND G4X_TPACOR = %Exp:cTipoAcordo%
	ORDER BY G4X_IDTREE, G4X_TPENT
EndSql
*/

dbSelectArea("G4X")
G4X->(dbSetOrder(4))
G4X->(dbSeek(xFilial("G4X")+cTipoAcordo+cAcordo+cRevisao))

//Aplica cada regra de aplicacao para avaliar se satisfaz aos criterios definidos no acordo
While G4X->(!Eof()) .And. xFilial("G4X")+cTipoAcordo+cAcordo+cRevisao == G4X->(G4X_FILIAL+G4X_TPACOR+G4X_CODACO+G4X_CODREV)
	cRegra 		:= G4X->G4X_IDTREE
	lRegraAplica	:= .T.

	While G4X->(!Eof()) .And. cRegra == G4X->G4X_IDTREE

		If lRegraAplica

			cEntidade := G4X->G4X_TPENT

			If !Empty(cRegVenda) .Or. AllTrim(cEntidade) $ "01|02|03|08" //Entidades atraves de Query - 1=Cliente;2=Fornecedor;3=Grp. Forn.;4=Reg. Venda;5=It. Venda;6=Reserva;7=Segmentos;8=Passageiros;9=Produtos
				cWhereReg := "%"
				cQueryReg := "%" + aNomeEnt[Val(cEntidade)] + "%"

				While G4X->(!Eof()) .And. xFilial("G4X")+cTipoAcordo+cAcordo+cRevisao+cEntidade == G4X->(G4X_FILIAL+G4X_TPACOR+G4X_CODACO+G4X_CODREV+G4X_TPENT)
					cWhereReg += AllTrim(G4X->G4X_SQL) + " AND "
					G4X->(dbSkip())
				EndDo

				cWhereReg += aFilEnt[Val(cEntidade)] + " = '" + xFilial(aEntidades[Val(cEntidade)]) + "'" //Busca sempre a ordem 1 = XXX_FILIAL
				If AllTrim(cEntidade) == "03"
					cWhereReg += TA034Apl5M( cAcordo,cRevisao,oModel:GetModel("G3R_ITENS"):GetValue("G3R_FORNEC"),oModel:GetModel("G3R_ITENS"):GetValue("G3R_LOJA"),oModel:GetModel("G3R_ITENS"):GetValue("G3R_FORREP"),oModel:GetModel("G3R_ITENS"):GetValue("G3R_LOJREP") )+ "%"
				Else
					cWhereReg += " AND " + aSeeks[Ascan(aSeeks,{|x| x[1] == aEntidades[Val(cEntidade)] })][2] + "%" 
				EndIf

				//Query que avalia as regras da tabela x regras de aplicacao para essa entidade
				cAliasEnt := GetNextAlias()
				BeginSql Alias cAliasEnt
					SELECT R_E_C_N_O_
					FROM %Exp:cQueryReg% TAB
					WHERE TAB.%NotDel% AND
					      %Exp:cWhereReg%
				EndSql

				If (cAliasEnt)->(Eof()) .Or. (cAliasEnt)->R_E_C_N_O_ <= 0
					lRegraAplica := .F.
				EndIf

				(cAliasEnt)->(dbCloseArea())

			Else //Entidades relacionadas atraves do Model
				oModelAux := &(aSeeks[Ascan(aSeeks,{|x| x[1] == aEntidades[Val(cEntidade)] })][2])
				cWhereReg := ""

				While G4X->(!Eof()) .And. xFilial("G4X")+cTipoAcordo+cAcordo+cRevisao+cEntidade == G4X->(G4X_FILIAL+G4X_TPACOR+G4X_CODACO+G4X_CODREV+G4X_TPENT)
					cWhereReg += AllTrim(G4X->G4X_APLCRV) + " .And. "
					G4X->(dbSkip())
				EndDo
				cWhereReg := STRTRAN(cWhereReg,"'|'","|")
				cWhereReg := SubStr(cWhereReg,1,Len(cWhereReg)-7)

				If !Empty(cWhereReg)
					If AllTrim(cEntidade) $ "04|05|06|20" //Entidades que só possui uma linha
						Begin Sequence
							lRegraAplica := &(cWhereReg)
						End Sequence
						ErrorBlock(bBlock)
					Else //Entidades que possuem mais de uma linha
						aSaveLines  := FWSaveRows()
						For nX := 1 To oModelAux:Length()
							oModelAux:GoLine( nX )
							If !oModelAux:IsDeleted()
								Begin Sequence
									lRegraAplica := &(cWhereReg)
								End Sequence
								ErrorBlock(bBlock)
								If lRegraAplica //Se achar em alguma já aplica o acordo
									Exit
								EndIf
		   					Endif
		   				Next
		   				FWRestRows(aSaveLines)
					EndIf
				Else
					G4X->(dbSkip())	
				EndIf
			EndIf
		Else
			G4X->(dbSkip())
		EndIf
	EndDo

	If lRegraAplica
		Exit
	EndIf

EndDo

RestArea(aAreaBkp)

Return(lRegraAplica)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34Inte
	Motivo de intervencao


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura34Inte(oGrid,lManual) 
Local cMotivo    := Space(TamSx3("G48_MOTINT")[1])
Local cDescricao := ""
Local oBtn1      := Nil
Local oBtn2      := Nil
Local oDlg       := Nil
Local lOk        := .F.
Local oModel     := FwModelActive()
Default lManual	:= .F.

If !IsInCallStack('TURA040') .And. !IsInCallStack('TURA048') 

	Define MsDialog oDlg TITLE STR0089 FROM 000, 000 To 090, 500 Pixel //"Motivo de Intervencao"

	@ 003,003 SAY STR0090 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-5,10 //"Codigo Motivo"
	@ 015,003 MSGET cMotivo OF oDlg VALID (Empty(cMotivo) .Or. Iif(ExistCpo("G5Q",cMotivo),(cDescricao := Posicione("G5Q",1,xFilial("G5Q")+cMotivo,"G5Q->G5Q_DESCR" ),.T.),.F.)) F3 "G5Q" PICTURE "@!" PIXEL SIZE 70,010

	@ 003,080 SAY STR0091 OF oDlg PIXEL SIZE oDlg:nClientWidth/2-85,10 //"Descricao Motivo"
	@ 015,080 MSGET cDescricao OF oDlg PICTURE "@!" WHEN .F. PIXEL SIZE oDlg:nClientWidth/2-95,010

	@ 030,003 Button oBtn1 Prompt STR0060  Of oDlg Size 035, 010 Pixel //"Ok"
		oBtn1:bAction := { || Iif(!Empty(cMotivo),(lOk := .T., oDlg:End()),Nil) }
	//@ 030,040 Button oBtn2 Prompt STR0061  Of oDlg Size 035, 010 Pixel //"Cancelar"
	//	oBtn2:bAction := { || lOk := .F., oDlg:End() }

	Activate MsDialog oDlg Centered

	If lOk
		oGrid:LoadValue("G48_MOTINT",cMotivo)
		oGrid:LoadValue("G48_DTINT"	,dDataBase)
		oGrid:LoadValue("G48_USUINT",__cUserId)
		oGrid:LoadValue("G48_NOMUSU",cUserName)
		oGrid:SetValue("G48_STATUS"	,Iif(lManual,"4","3"))
	EndIf
Else
	lOk := .T.
EndIf

Return(lOk)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur34ItFin
	Gera os itens financeiros de cada item de venda, acordo aplicado e rateio


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur34ItFin(oModel, cAtuFin, lForce, cAtuFinAco, lAjustaAP, lAvalModF, lVldG4C )

Local aArea       := GetArea()
Local lRet		    := .T.
Local nItemAcordo := 0
Local nItemRateio := 0
Local nItemFin    := 0
Local nCliFor     := 0
Local nFormas     := 0
Local nPos        := 0
Local nValG4C     := 0
Local cPagRec     := ""
Local oModelG3Q   := Nil
Local oModelG48A  := Nil
Local oModelG48B  := Nil
Local oModelG4CA  := Nil
Local oModelG4CB  := Nil
Local oMdlG4CAF := Nil
Local oModelG4A   := Nil
Local oModelG3R   := Nil
Local oModelIF    := Nil
Local oModelG9KA  := Nil
Local oModelG9KB  := Nil
Local oModelG4D   := Nil
Local oModelG4E   := Nil
Local oMdlEntid   := Nil
Local oModelG3S   := Nil
Local oModelG4B   := Nil
Local aRateio     := {}
Local aFOPFor	    := {}
Local aFOPCli     := {}
Local aAcdSemFop  := {}
Local aIfPrinIV   := {}
Local aIfPrinDR   := {}
Local aAcdCliOrd  := {}
Local cCPagFor    := ""
Local cCPagCli    := ""
Local nQtdPax     := 0
Local nPax        := 0
Local nItemRat    := 0
Local nValPer     := 0
Local nValPri     := 0
Local nPosRat	    := 0
Local lPri		    := .T.
Local nX		    := 0
Local nY		    := 0
Local lTemAberto  := .F.
Local cConinu	    := Space(TamSx3("G4C_CONINU")[1])

Local cClassAcd		:= ''
Local aAcdCross		:= {'C11'}

Local nTarifa		:= 0
Local nTaxa		:= 0
Local nExtra		:= 0
Local nTxReemb	:= 0
Local nTaxaOrig	:= 0

Default cAtuFin		:= "3" //Por padrão refaz para Cliente e Fornecedor //Sempre que gerar pra fornecedor tem que refazer pra cliente.
Default lForce		:= .F.
Default cAtuFinAco	:= "3"
Default lAjustaAP		:= .F.
Default lAvalModF		:= .F. //Verifica itens financeiros no modelo de itens finalizados ( Conciliação Terrestre )
Default lVldG4C		:= .F. //Valida alteração da G4C durante a edição

oModelG3Q  := oModel:GetModel("G3Q_ITENS")
oModelG48A := oModel:GetModel("G48A_ITENS")
oModelG48B := oModel:GetModel("G48B_ITENS")
oModelG4CA := oModel:GetModel("G4CA_ITENS")
oModelG4CB := oModel:GetModel("G4CB_ITENS")
oModelG4A  := oModel:GetModel("G4A_ITENS")
oModelG3R  := oModel:GetModel("G3R_ITENS")
oModelG9KA := oModel:GetModel("G9KA_ITENS")
oModelG9KB := oModel:GetModel("G9KB_ITENS")
oModelG4D  := oModel:GetModel("G4D_ITENS")
oModelG4E  := oModel:GetModel("G4E_ITENS")
oMdlEntid  := oModel:GetModel('ENTIDADE')
oModelG3S  := oModel:GetModel("G3S_ITENS")
oModelG4B  := oModel:GetModel("G4B_ITENS")


If oModelG3Q:isDeleted() .And. !lAjustaAP
	Return .T.
EndIf

oModelG4CA:SetNoInsertLine(.F.)
oModelG4CA:SetNoDeleteLine(.F.)

oModelG4CB:SetNoInsertLine(.F.)
oModelG4CB:SetNoDeleteLine(.F.)
	
oModelG48B:SetNoDeleteLine(.F.)
	
If oModelG3Q:GetValue("G3Q_OPERAC") == '4'
	cAtuFinAco := "1"	
EndIf

//Verifica os rateios e gera os rateios automáticos
aRateio := T34GerRat( oModel )
				

//Inclui pelo menos uma linha de rateio
If Len(aRateio) <= 0
	AAdd(aRateio,{" ",100,oModelG3Q:GetValue("G3Q_LOJA"),""})
EndIf

DbSelectArea("G4C")
G4C->(DbsetOrder(4))
	
If lRet .And. cAtuFin $ "1|3" 
	
	//Monta array das FOP de cliente
	For nFormas := 1 To oModelG9KA:Length()
		oModelG9KA:GoLine(nFormas)
		If !oModelG9KA:isDeleted() .And. oModelG9KA:GetValue("G9K_VLPERC") > 0 
			AAdd(aFOPCli,{"C",oModelG9KA:GetValue("G9K_VLPERC"),oModelG9KA:GetValue("G9K_CONDPG"),/*oModelG9KA:GetValue("G9K_NATURE")*/,0,oModelG9KA:GetValue("G9K_TPFOP"),oModelG9KA:GetValue("G9K_MODO")})
		EndIf
	Next nFormas
	
	//Apaga apenas as G4C em aberto
	For nX := 1 To oModelG4CA:Length()
		oModelG4CA:GoLine(nX)
		If !oModelG4CA:IsDeleted() .And. !oModelG4CA:IsEmpty()
			If !lVldG4C
				If !oModelG4CA:GetValue('G4C_STATUS') == '4' .And. Empty(oModelG4CA:GetValue('G4C_CODAPU'))
					If oModelG4CA:GetValue('G4C_TIPO') $ '1|2|5' .Or. cAtuFinAco $ '1|3'
						oModelG4CA:DeleteLine()
					EndIf
				EndIf
			Else
				//Valida se houve alteração no Status ou Apuração da G4C (banco de dados x Model)
				If G4C->(DbSeek(oModelG4CA:GetValue('G4C_FILIAL')+oModelG4CA:GetValue('G4C_NUMID')+oModelG4CA:GetValue('G4C_IDITEM')+oModelG4CA:GetValue('G4C_NUMSEQ')+oModelG4CA:GetValue('G4C_IDIF')+cConinu))
					//Tentativa de reservar o regiso para atualização
					If SoftLock("G4C")
						If oModelG4CA:GetValue('G4C_STATUS') <> G4C->G4C_STATUS .Or. oModelG4CA:GetValue('G4C_CODAPU') <> G4C->G4C_CODAPU
							G4C->(MsUnLock()) 		
							TurHelp(STR0245,STR0246,STR0247) //"Houve alteração dos Itens Financeiros por outro usuário durante a sua edição do RV","Você precisará cancelar a alteração e reabrir o RV","Item Financeiro modificado"
							lRet := .F.
							Exit
						Else	
							If !oModelG4CA:GetValue('G4C_STATUS') == '4' .And. Empty(oModelG4CA:GetValue('G4C_CODAPU'))
								If oModelG4CA:GetValue('G4C_TIPO') $ '1|2|5' .Or. cAtuFinAco $ '1|3'
									oModelG4CA:DeleteLine()
								EndIf
							EndIf
						EndIf
					Else
						TurHelp(STR0248,STR0249,STR0250) //"Não foi possível reservar os Item Financeiro para atualização","Tente novamente mais tarde","Item Financeiro em uso"
						lRet := .F.
						Exit
					EndIf
				EndIf
			EndIf
		EndIf
	Next nX
	
	//Zera os valores dos acordos CROSS
	If !( oModelG48B:IsEmpty() )
		For nX := 1 to oModelG48B:Length()
			oModelG48B:GoLine(nX)
			cClassAcd	:= oModelG48B:GetValue( 'G48_CLASS' )
			If aScan( aAcdCross, {|x| x == cClassAcd } ) > 0 .And.  oModelG48B:GetValue( 'G48_STATUS' ) < '3'
				oModelG48B:LoadValue( 'G48_VLBASE'	, 0 )
				oModelG48B:LoadValue( 'G48_PERACD'	, 0 )
				oModelG48B:LoadValue( 'G48_VLACD'	, 0 )
			EndIf
		Next
	EndIf
	
EndIf

If lRet .And. cAtuFin $ "2|3"
		
	//Monta array com a FOP de fornecedor
	For nFormas := 1 To oModelG9KB:Length()
		oModelG9KB:GoLine(nFormas)
		If !oModelG9KB:isDeleted() .And. oModelG9KB:GetValue("G9K_VLPERC") > 0 
			AAdd(aFOPFor,{"F",oModelG9KB:GetValue("G9K_VLPERC"),oModelG9KB:GetValue("G9K_CONDPG"),/*oModelG9KB:GetValue("G9K_NATURE")*/,0,oModelG9KB:GetValue("G9K_TPFOP"),oModelG9KB:GetValue("G9K_MODO")})
		EndIf
	Next nFormas
	
	//Apaga apenas as G4C em aberto
	For nX := 1 To oModelG4CB:Length()
		oModelG4CB:GoLine(nX)
		If !oModelG4CB:IsDeleted() .And. !oModelG4CB:IsEmpty()
			If !lVldG4C
				If !oModelG4CB:GetValue('G4C_STATUS') == '4' .And. Empty(oModelG4CB:GetValue('G4C_CODAPU'))
					If oModelG4CB:GetValue('G4C_TIPO') $ '1|2|5' .Or. cAtuFinAco $ '2|3'
						oModelG4CB:DeleteLine()
					EndIf
				EndIf
			Else
				//Valida se houve alteração no Status ou Apuração da G4C (banco de dados x Model)
				If G4C->(DbSeek(oModelG4CB:GetValue('G4C_FILIAL')+oModelG4CB:GetValue('G4C_NUMID')+oModelG4CB:GetValue('G4C_IDITEM')+oModelG4CB:GetValue('G4C_NUMSEQ')+oModelG4CB:GetValue('G4C_IDIF')+cConinu))
					//Tentativa de reservar o regiso para atualização
					If SoftLock("G4C")
						If oModelG4CB:GetValue('G4C_STATUS') <> G4C->G4C_STATUS .Or. oModelG4CB:GetValue('G4C_CODAPU') <> G4C->G4C_CODAPU .Or. oModelG4CB:GetValue('G4C_FATCAR') <> G4C->G4C_FATCAR
							G4C->(MsUnLock())
							TurHelp(STR0245,STR0246,STR0247) //"Houve alteração dos Itens Financeiros por outro usuário durante a sua edição do RV","Você precisará cancelar a alteração e reabrir o RV","Item Financeiro modificado"
							lRet := .F.
							Exit
						Else
							If !oModelG4CB:GetValue('G4C_STATUS') == '4' .And. Empty(oModelG4CB:GetValue('G4C_CODAPU'))
								If oModelG4CB:GetValue('G4C_TIPO') $ '1|2|5' .Or. cAtuFinAco $ '2|3'
									oModelG4CB:DeleteLine()
								EndIf
							EndIf
						EndIf
					Else
						TurHelp(STR0248,STR0249,STR0250) //"Não foi possível reservar os Item Financeiro para atualização","Tente novamente mais tarde","Item Financeiro em uso"
						lRet := .F.
						Exit
					EndIf
				EndIf
			EndIf
		EndIf
	Next nX


EndIf

If lRet
	
	//Gera novos itens financeiros somente para o IV não cancelados no acerto da FOP
	If  oModelG3Q:GetValue('G3Q_CANFOP') <> '1'
	
		//Gera o item financeiro do proprio item de venda - G3Q - com o total dos servicos
		// não gera para Serviço Próprio ("G3Q_OPERAC") == '4' porque está sendo gerado via acordo V01
		If cAtuFin $ "1|3" 
			If !(oModelG3Q:GetValue("G3Q_STATUS") $ "3|4") .And. oModelG3Q:GetValue("G3Q_OPERAC") <> '4' .And. oModelG3Q:GetValue("G3Q_DESPOP") <> '1'
				For nFormas := 1 To Len(aFOPCli)
			
					oModelAcordo := oModel:GetModel("G48A_ITENS")
					oModelIF     := oModel:GetModel("G4CA_ITENS")
			
					If aFOPCli[nFormas,6] $ "1|2" .Or. oModelG3Q:GetValue("G3Q_VLAFOP") <> 0 //Intermediacao ou Direto Agencia //Para gerar Demonstrativo precisa tratar o Status
						
						If aFOPCli[nFormas,6] $ "1|2"
							If oModelG3Q:GetValue("G3Q_OPERAC") == "2"  
							
								//Aqui deve verificar o valor do item financeiro do serviço
								//a TAXA DU irá compor o valor do serviço somente se é faturado cliente
								If T34IsFatur( oModel, 2 )
									aFOPCli[nFormas,5] := (oModelG3Q:GetValue("G3Q_VLRSER") + oModelG3Q:GetValue("G3Q_MARKUP") + oModelG3Q:GetValue( 'G3Q_TAXADU' ) - oModelG3Q:GetValue("G3Q_VLAFOP")) * (aFOPCli[nFormas,2]/100)
								Else
									aFOPCli[nFormas,5] := (oModelG3Q:GetValue("G3Q_VLRSER") + oModelG3Q:GetValue("G3Q_MARKUP") - oModelG3Q:GetValue("G3Q_VLAFOP")) * (aFOPCli[nFormas,2]/100)
								EndIf
							
							Else
								
								//Aqui deve verificar o valor do item financeiro do serviço
								//a TAXA DU irá compor o valor do serviço somente se é faturado cliente
								If T34IsFatur( oModel, 2 )
									aFOPCli[nFormas,5] := (oModelG3Q:GetValue("G3Q_VLRSER") - oModelG3Q:GetValue("G3Q_MARKUP") - oModelG3Q:GetValue( 'G3Q_TAXADU' ) + oModelG3Q:GetValue("G3Q_VLAFOP")) * (aFOPCli[nFormas,2]/100)
								Else
									aFOPCli[nFormas,5] := (oModelG3Q:GetValue("G3Q_VLRSER") - oModelG3Q:GetValue("G3Q_MARKUP") + oModelG3Q:GetValue("G3Q_VLAFOP")) * (aFOPCli[nFormas,2]/100)
								EndIf
								
							EndIf
						
						Else
							aFOPCli[nFormas,5] := oModelG3Q:GetValue("G3Q_VLAFOP")
								
						EndIf
						
						For nItemRateio := 1 To Len(aRateio)
						
							//Se já existe o item financeiro para este item do rateio, não gera um novo
							If oModelG4CA:SeekLine( { { 'G4C_APLICA', ' '}, { 'G4C_NUMACD', ' ' }, { 'G4C_ITRAT', aRateio[nItemRateio,1] } } ) .And. !Empty( oModelG4CA:GetValue( 'G4C_IDIF' ) )
								Loop
							EndIf
						
							If lAvalModF
								oMdlG4CAF := oModel:GetModel("G4CAF_ITENS")
										
								//Valida se já existe a G4C finalizada com o rateio ou caso no RV não existia quebra por entidade no momento do faturamento, se este item já está finalizado.		
								If ( oMdlG4CAF:SeekLine( { { 'G4C_APLICA', ' '}, { 'G4C_NUMACD', ' ' }, { 'G4C_ITRAT', aRateio[nItemRateio,1] } } ) .And. !Empty( oMdlG4CAF:GetValue( 'G4C_IDIF' ) ) ) ;
									.Or. ( oMdlG4CAF:SeekLine( { { 'G4C_APLICA', ' '}, { 'G4C_NUMACD', ' ' }, { 'G4C_ITRAT', Space( Len(aRateio[nItemRateio,1]) ) } } ) .And. !Empty( oMdlG4CAF:GetValue( 'G4C_IDIF' ) ) ) 
									Loop
								EndIf
								
							EndIf
													
							If oModelIF:Length() == 1 .And. !oModelIF:IsDeleted() .And. Empty(oModelIF:GetValue("G4C_IDIF"))
								nItemFin := 1
							Else
								nItemFin := oModelIF:AddLine()
							EndIf
			
							oModelIF:SetValue("G4C_APLICA"	," "													)
							oModelIF:SetValue("G4C_NUMACD"	," " 													)
							oModelIF:SetValue("G4C_CLIFOR"	,"1"													)
							oModelIF:SetValue("G4C_IDIF"	,TurGetNum("G4C","G4C_IDIF")							)
							oModelIF:SetValue("G4C_FILREF"	,cFilAnt													)
							oModelIF:SetValue("G4C_DTINC"	,dDataBase													)
							oModelIF:SetValue("G4C_CODIGO"	,oModelG3Q:GetValue("G3Q_CLIENT")						)
							oModelIF:SetValue("G4C_LOJA"	,aRateio[nItemRateio,3]									)
							oModelIF:SetValue("G4C_SEGNEG"	,oModel:GetModel("G3P_FIELDS"):GetValue("G3P_SEGNEG")	)
							oModelIF:SetValue("G4C_EMISS"	,oModelG3Q:GetValue("G3Q_EMISS")						)
							oModelIF:SetValue("G4C_CONORI"	,oModelG3Q:GetValue("G3Q_CONORI")						)
			
							If oModelG3Q:GetValue("G3Q_OPERAC") == "2"  
								If !isInCallStack("TURA039")
									//Avalia se foi um BREAKAGE
									If oModelG4E:GetValue("G4E_DESTFN") == "2" //Agencia
										oModelIF:SetValue("G4C_TIPO" ,"5" )
									Else //Cliente
										oModelIF:SetValue("G4C_TIPO" ,"2" )
									EndIf
								Else
									oModelIF:SetValue("G4C_TIPO" ,"2" )
								EndIf
								oModelIF:SetValue("G4C_VENCIM"	,oModelG4E:GetValue("G4E_LIMREE")	)//Data de Vencimento do Reembolso
								oModelIF:SetValue("G4C_STATUS"	,"1"	) //Reembolso sempre aguarda liberação da conciliação
							Else
								oModelIF:SetValue("G4C_VENCIM"	,dDataBase	)
								oModelIF:SetValue("G4C_TIPO" ,"1" )
								
								//Se acerto automático, sempre gera como 1-Aguardando Liberação
								If oModelG3R:GetValue( 'G3R_ACRAUT' ) == '1'
									oModelIF:SetValue("G4C_STATUS"	,'1')
								Else
									oModelIF:SetValue("G4C_STATUS"	,Iif(oModelG3Q:GetValue("G3Q_EXIGCO") == "1","1","3"))
								EndIf
							EndIf
			
							If aFOPCli[nFormas,6] $ "1|2" .Or. oModelG3Q:GetValue("G3Q_VLAFOP") <> 0  //Intermediacao ou Direto Agencia
								If (oModelG3Q:GetValue("G3Q_OPERAC") == "2" .And. aFOPCli[nFormas,5] >= 0 ) .Or.;
								   (oModelG3Q:GetValue("G3Q_OPERAC") <> "2" .And. aFOPCli[nFormas,5] < 0 ) 
	
									cPagRec := "1"	//Pagar
								Else
									cPagRec := "2"	//Receber
								EndIf	
							Else
								cPagRec := "3" 
							EndIf
							
							nValG4C := aFOPCli[nFormas,5] * (aRateio[nItemRateio,2]/100)
							
							oModelIF:SetValue("G4C_PAGREC"	,cPagRec							)
							//Se for acerto de FOP, gera sempre como intermediação
							If oModelG3Q:GetValue("G3Q_VLAFOP") <> 0 .And. !( aFOPCli[nFormas,6] $ "1|2" ) 
								oModelIF:SetValue("G4C_TPFOP"	, '1' )
							Else
								oModelIF:SetValue("G4C_TPFOP"	,aFOPCli[nFormas,6]					)
							EndIf
							oModelIF:SetValue("G4C_GRPPRD"	,oModelG3Q:GetValue("G3Q_GRPPRD")	)
							oModelIF:SetValue("G4C_DESTIN"	,oModelG3Q:GetValue("G3Q_DESTIN")	)
							oModelIF:SetValue("G4C_CONDPG"	,aFOPCli[nFormas,3]					)
							oModelIF:SetValue("G4C_NATUR"	,oModelG3Q:GetValue("G3Q_NATURE")	)
							oModelIF:SetValue("G4C_MOEDA"	,oModelG3Q:GetValue("G3Q_MOEDCL")	)
							
							//Obtem os valores de Tarifa, Taxa e Extra avaliando também a alteração de FOP
							T34VlrG3Q( oModel, @nTarifa, @nTaxa, @nExtra )
							
							nTaxaOrig := oModelG3R:GetValue("G3R_TAXA") * oModelG3R:GetValue("G3R_TXCAMB")/oModelG3Q:GetValue("G3Q_TXCAMB")
							nTxReemb  := oModelG3R:GetValue("G3R_TXREE") * oModelG3R:GetValue("G3R_TXCAMB")/oModelG3Q:GetValue("G3Q_TXCAMB")
							
							If nValG4C < 0 //Inverte pelo valor total, pode ocorrer quando o item vem da conciliação
								nVAlG4C *= -1						
												
								oModelIF:SetValue("G4C_VALOR"	,nValG4C							)
								oModelIF:SetValue("G4C_TARIFA"	,( nTarifa * (aFOPCli[nFormas,2]/100) * (aRateio[nItemRateio,2]/100)) * -1 )	
								oModelIF:SetValue("G4C_TAXA"	,( nTaxa   * (aFOPCli[nFormas,2]/100) * (aRateio[nItemRateio,2]/100)) * -1 )
								oModelIF:SetValue("G4C_EXTRA"	,( nExtra  * (aFOPCli[nFormas,2]/100) * (aRateio[nItemRateio,2]/100)) * -1 )	
								oModelIF:SetValue("G4C_TXORIG"	,( nTaxaOrig	* (aFOPCli[nFormas,2]/100) * (aRateio[nItemRateio,2]/100) ) * -1 )
								oModelIF:SetValue("G4C_TXRORI"	,( nTxReemb	* (aFOPCli[nFormas,2]/100) * (aRateio[nItemRateio,2]/100) ) * -1 )						
							Else
								oModelIF:SetValue("G4C_VALOR"	,nValG4C							)
								oModelIF:SetValue("G4C_TARIFA"	,( nTarifa * (aFOPCli[nFormas,2]/100) * (aRateio[nItemRateio,2]/100)) )
								oModelIF:SetValue("G4C_TAXA"	,( nTaxa   * (aFOPCli[nFormas,2]/100) * (aRateio[nItemRateio,2]/100)) )
								oModelIF:SetValue("G4C_EXTRA"	,( nExtra  * (aFOPCli[nFormas,2]/100) * (aRateio[nItemRateio,2]/100)) )
								oModelIF:SetValue("G4C_TXORIG"	,( nTaxaOrig	* (aFOPCli[nFormas,2]/100) * (aRateio[nItemRateio,2]/100) ))
								oModelIF:SetValue("G4C_TXRORI"	,( nTxReemb	* (aFOPCli[nFormas,2]/100) * (aRateio[nItemRateio,2]/100) ))
							EndIf
							
							oModelIF:SetValue("G4C_ENTAD"	,aRateio[nItemRateio,4]				)
							oModelIF:SetValue("G4C_ITRAT"	,aRateio[nItemRateio,1]				)
							oModelIF:SetValue("G4C_CODPRO"	,oModelG3Q:GetValue("G3Q_PROD" )	)
							oModelIF:SetValue("G4C_OPERAC"	,oModelG3Q:GetValue("G3Q_OPERAC")	)
							oModelIF:SetValue("G4C_DOC"		,oModelG3Q:GetValue("G3Q_DOC")		)
							If !T34IsFatur( oModel, 2 )
								oModelIF:SetValue("G4C_TAXADU"	,(oModelG3Q:GetValue("G3Q_TAXADU") ))	
							EndIf
							oModelIF:SetValue("G4C_TXCAMB"	,oModelG3Q:GetValue("G3Q_TXCAMB")	)
							oModelIF:SetValue("G4C_ACERTO"	,oModelG3Q:GetValue("G3Q_ACERTO")	)
							oModelIF:SetValue("G4C_SOLIC"	,oModelG3Q:GetValue("G3Q_SOLIC")	)
							
							If oModelIF:GetValue("G4C_STATUS") == "3" 
								oModelIF:SetValue("G4C_DTLIB"	,dDataBase			)
							EndIf
		
							aAdd(aIfPrinIV,{nFormas,nItemRateio,oModelIF:GetValue("G4C_IDIF"),oModelIF:GetValue("G4C_STATUS"),oModelIF:GetValue("G4C_VENCIM")})
			
						Next nItemRateio
					EndIf
				Next nFormas
			EndIf
		EndIf
		
		//Gera o item financeiro do proprio documento de reserva - G3R - com o total dos servicos
		If cAtuFin $ "2|3" 
			If !(oModelG3R:GetValue("G3R_STATUS") $ "2|4") //Particionado //Cancelado
				For nFormas := 1 To Len(aFOPFor)
		
					oModelAcordo := oModel:GetModel("G48B_ITENS")
					oModelIF     := oModel:GetModel("G4CB_ITENS")
					If aFOPFor[nFormas,6] $ "1" //Intermediacao //Para gerar Demonstrativo precisa tratar o Status
						
						If !T34IsFatur( oModel, 2 )
							aFOPFor[nFormas,5] := (oModelG3R:GetValue("G3R_VLRSER") * (aFOPFor[nFormas,2]/100))
						Else
							If oModelG3R:GetValue("G3R_OPERAC") == "2"
								aFOPFor[nFormas,5] := ((oModelG3R:GetValue("G3R_VLRSER") + oModelG3R:GetValue("G3R_TAXADU")) * (aFOPFor[nFormas,2]/100))
							Else
								aFOPFor[nFormas,5] := ((oModelG3R:GetValue("G3R_VLRSER") - oModelG3R:GetValue("G3R_TAXADU")) * (aFOPFor[nFormas,2]/100))
							EndIf
						EndIf
												
						If oModelIF:Length() == 1 .And. !oModelIF:IsDeleted() .And. Empty(oModelIF:GetValue("G4C_IDIF"))
							nItemFin := 1
						Else
							nItemFin := oModelIF:AddLine()
						EndIf
		
						oModelIF:GoLine(nItemFin)
		
						oModelIF:SetValue("G4C_APLICA"	," "						)
						oModelIF:SetValue("G4C_NUMACD"	," " 						)
						oModelIF:SetValue("G4C_CLIFOR"	,"2"						)
						oModelIF:SetValue("G4C_IDIF"	,TurGetNum("G4C","G4C_IDIF"))
						oModelIF:SetValue("G4C_FILREF"	,cFilAnt					)
						oModelIF:SetValue("G4C_DTINC"	,dDataBase					)
						If aFOPFor[nFormas,7] == "4"
							If oModelG4D:SeekLine({{"G4D_PROPRI","2"}})
								dbSelectArea("G3D")
								G3D->(dbSetOrder(1))
								If G3D->(dbSeek(xFilial("G3D")+oModelG4D:GetValue("G4D_CODCAR")))
									oModelIF:SetValue("G4C_CODIGO"	,G3D->G3D_CODFOR			)
									oModelIF:SetValue("G4C_LOJA"	,G3D->G3D_LJFOR			)
									oModelIF:SetValue("G4C_CARTUR"	,G3D->G3D_CODIGO			)
								EndIf
							EndIf
						EndIf
						If Empty(oModelIF:GetValue("G4C_CODIGO"))
							oModelIF:SetValue("G4C_CODIGO"	,oModelG3R:GetValue("G3R_FORREP")	)
							oModelIF:SetValue("G4C_LOJA"	,oModelG3R:GetValue("G3R_LOJREP")	)
						EndIf
						oModelIF:SetValue("G4C_SEGNEG"	,oModel:GetModel("G3P_FIELDS"):GetValue("G3P_SEGNEG")	)
						oModelIF:SetValue("G4C_EMISS"	,oModelG3R:GetValue("G3R_EMISS")						)
						If oModelG3R:GetValue("G3R_OPERAC") == "2"
							oModelIF:SetValue("G4C_TIPO" ,"2" )
						Else
							oModelIF:SetValue("G4C_TIPO" ,"1" )
						EndIf
		
						If aFOPFor[nFormas,6] $ "1|2" //Intermediacao ou Direto Agencia
							If (oModelG3R:GetValue("G3R_OPERAC") == "2" .And. aFOPFor[nFormas,5] >= 0 ) .Or.;
							   (oModelG3R:GetValue("G3R_OPERAC") <> "2" .And. aFOPFor[nFormas,5] < 0 ) 
								cPagRec := "2"	//Receber
							Else
								cPagRec := "1"	//Pagar
							EndIf	
						Else
							cPagRec := "3" 
						EndIf
						
						nValG4C := aFOPFor[nFormas,5]
							
						oModelIF:SetValue("G4C_PAGREC"	,cPagRec							)
						oModelIF:SetValue("G4C_TPFOP"	,aFOPFor[nFormas,6]					)
						oModelIF:SetValue("G4C_GRPPRD"	,oModelG3R:GetValue("G3R_GRPPRD")	)
						oModelIF:SetValue("G4C_DESTIN"	,oModelG3R:GetValue("G3R_DESTIN")	)
						oModelIF:SetValue("G4C_CONDPG"	,aFOPFor[nFormas,3]					)
						oModelIF:SetValue("G4C_NATUR"	,oModelG3R:GetValue("G3R_NATURE")	)
						oModelIF:SetValue("G4C_MOEDA"	,oModelG3R:GetValue("G3R_MOEDA")	)
						
						If nValG4C < 0 //Inverte pelo valor total, pode ocorrer quando o item vem da conciliação
							nVAlG4C *= -1
							oModelIF:SetValue("G4C_VALOR"	,nValG4C							)
							oModelIF:SetValue("G4C_TARIFA"	,(oModelG3R:GetValue("G3R_TARIFA") * (aFOPFor[nFormas,2]/100) * -1 ))
							oModelIF:SetValue("G4C_TAXA"	,(oModelG3R:GetValue("G3R_TAXA")	* (aFOPFor[nFormas,2]/100) * -1 ))
							oModelIF:SetValue("G4C_EXTRA"	,(oModelG3R:GetValue("G3R_EXTRAS") * (aFOPFor[nFormas,2]/100) * -1 ))
							oModelIF:SetValue("G4C_TXORIG"	,(oModelG3R:GetValue("G3R_TAXA")	* (aFOPFor[nFormas,2]/100) * -1 ))
							oModelIF:SetValue("G4C_TXRORI"	,(oModelG3R:GetValue("G3R_TXREE")	* (aFOPFor[nFormas,2]/100) * -1 ))
						Else
							oModelIF:SetValue("G4C_VALOR"	,nValG4C							)
							oModelIF:SetValue("G4C_TARIFA"	,(oModelG3R:GetValue("G3R_TARIFA") * (aFOPFor[nFormas,2]/100)))
							oModelIF:SetValue("G4C_TAXA"	,(oModelG3R:GetValue("G3R_TAXA")	* (aFOPFor[nFormas,2]/100)))
							oModelIF:SetValue("G4C_EXTRA"	,(oModelG3R:GetValue("G3R_EXTRAS") * (aFOPFor[nFormas,2]/100)))	
							oModelIF:SetValue("G4C_TXORIG"	,(oModelG3R:GetValue("G3R_TAXA")	* (aFOPFor[nFormas,2]/100)))
							oModelIF:SetValue("G4C_TXRORI"	,(oModelG3R:GetValue("G3R_TXREE")	* (aFOPFor[nFormas,2]/100)))				
						EndIf	
						
						oModelIF:SetValue("G4C_VENCIM"	,dDataBase							)
						oModelIF:SetValue("G4C_ENTAD"	,""									)
						oModelIF:SetValue("G4C_ITRAT"	,""									)
						oModelIF:SetValue("G4C_STATUS"	,"1"								)
						oModelIF:SetValue("G4C_CODPRO"	,oModelG3R:GetValue("G3R_PROD"  )	)
						oModelIF:SetValue("G4C_OPERAC"	,oModelG3R:GetValue("G3R_OPERAC")	)
						oModelIF:SetValue("G4C_DOC"		,oModelG3R:GetValue("G3R_DOC")		)
						oModelIF:SetValue("G4C_TXCAMB"	,oModelG3R:GetValue("G3R_TXCAMB")	)
						oModelIF:SetValue("G4C_ACERTO"	,oModelG3R:GetValue("G3R_ACERTO")	)
						oModelIF:SetValue("G4C_CONORI"	,oModelG3R:GetValue("G3R_CONORI")	)
		
						aAdd(aIfPrinDR,{nFormas,oModelIF:GetValue("G4C_IDIF"),oModelIF:GetValue("G4C_STATUS")})
					EndIf
				Next nFormas
		
			EndIf
		EndIf
		
		//Calculo os itens financeiros conforme acordos aplicados e possiveis rateios
		//para acordos de clientes e fornecedores
		
		//Acordo de Cliente
		If cAtuFin $ "1|3" .And. cAtuFinAco $ "1|3" 
			oModelAcordo := oModel:GetModel("G48A_ITENS")
			oModelIF     := oModel:GetModel("G4CA_ITENS")
			
			For nItemAcordo := 1 To oModelAcordo:Length()
				oModelAcordo:GoLine(nItemAcordo)
				If !oModelAcordo:isDeleted() .And. oModelAcordo:GetValue("G48_STATUS") == "1" .And. oModelAcordo:GetValue("G48_VLACD") <> 0
					AAdd(aAcdCliOrd,{nItemAcordo,oModelAcordo:GetValue("G48_CLASS")})
				EndIf
			Next nItemAcordo
			
			aAcdCliOrd := aSort(aAcdCliOrd,,,{|x,y| x[2] > y[2] })
			
			For nItemAcordo := 1 To Len(aAcdCliOrd)
			
				oModelAcordo:GoLine(aAcdCliOrd[nItemAcordo,1])
			
				//Apenas gera o item financeiro de TAXA DU caso a FOP cliente seja INTERMEDIAÇÃO 
				//Por cartão agência não ser considerado intermediação pelo Fornecedor, então utiliza a visão do fornecedor para o cálculo
				//Se não for INTEMEDIAÇÃO, o item financeiro será gerado para o FORNECEDOR
				If oModelAcordo:GetValue("G48_CLASS") == 'C11'
					oMdlAcorFor := oModel:GetModel( 'G48B_ITENS' )
					
					//Se cartão, o fornecedor irá cobrar a TAXA DU do cliente e repassar a agência independente se cartão cliente ou agência
					If T34IsFatur( oModel, 2 )
						//Se tiver o acordo de TAXA DU no fornecedor, deve procurar e deletar o item
						If !oMdlAcorFor:IsEmpty() .And. oMdlAcorFor:SeekLine( { {'G48_CLASS', 'C11'} } )
							oMdlAcorFor:DeleteLine()
						EndIf
						
					Else
						
						//Adiciona o acordo de TAXA DU no fornecedor ou atualiza o que já existe
						If oMdlAcorFor:IsEmpty() .Or. !oMdlAcorFor:SeekLine( { 	{'G48_CLASS', 'C11'},;
						 														{'G48_TPACD' , oModelAcordo:GetValue( 'G48_TPACD' ) 	},;
						 														{'G48_ACDBAS', oModelAcordo:GetValue( 'G48_CODACD' ) } } )
						 														
							aAcordo := TURxGetVls( 'G48A_ITENS', .T., , , oModel ) 
							aAcordo[1] := "G48B_ITENS"
							
							TURxSetVs( aAcordo, ,oModel )
							
							nSeq := Val(oMdlAcorFor:GetValue('G48_APLICA',If(oMdlAcorFor:GetLine() == 1,oMdlAcorFor:GetLine(),oMdlAcorFor:GetLine()-1)))+1
					
							oMdlAcorFor:LoadValue( 'G48_ACDBAS', oModelAcordo:GetValue( 'G48_CODACD' ) )
							oMdlAcorFor:LoadValue( 'G48_APLICA', StrZero(nSeq,TamSx3("G48_APLICA")[1]) )
							oMdlAcorFor:LoadValue( 'G48_CODACD', '000000' )
							oMdlAcorFor:LoadValue( 'G48_CODREC', '00' )	
							oMdlAcorFor:LoadValue( 'G48_CLIFOR', '2' )
							oMdlAcorFor:LoadValue( 'G48_TPACD' , oModelAcordo:GetValue( 'G48_TPACD' )	 )
							oMdlAcorFor:LoadValue( 'G48_BASECL', '' )
					
						EndIf
	
						oMdlAcorFor:LoadValue( 'G48_STATUS', '1' )	
						oMdlAcorFor:LoadValue( 'G48_COMSER', '1' )
	
						nTxCambCli	:= IIF( oModelG3Q:GetValue("G3Q_TXCAMB") > 0, oModelG3Q:GetValue("G3Q_TXCAMB"), 1 )	
						nTxCambFor	:= IIF( oModelG3R:GetValue("G3R_TXCAMB") > 0, oModelG3R:GetValue("G3R_TXCAMB"), 1 )
													oMdlAcorFor:LoadValue( 'G48_MOEDA'	, oModelG3R:GetValue("G3R_MOEDA") )
						oMdlAcorFor:LoadValue( 'G48_VLACD'	, TUR34ROUND(oModelAcordo:GetValue( 'G48_VLACD' ) * nTxCambCli / nTxCambFor,"G48_VLACD") )
							
						Loop
					EndIf
				EndIf
			
			
				//acordos que sao controlados como pagamento de servico, nao serao parcelados pela forma de pagamento
				nFormas := aScan(aFOPCli, {|x| x[6] == '1' .Or. x[6] == '2'  })
				If (	Len(aIfPrinIV) == 0 .And. oModelAcordo:GetValue("G48_CLASS") <> "V01"  ) .Or.;
				   oModelG3Q:GetValue("G3Q_STATUS") == "3" .Or.;
				   oModelAcordo:GetValue("G48_COMSER") == "2" .Or.;
				   (oModelAcordo:GetValue("G48_COMSER") == "1" .And. nFormas <= 0)
					
					AAdd(aAcdSemFop,{aAcdCliOrd[nItemAcordo,1],"G48A_ITENS",oModelAcordo:GetValue("G48_CLASS")})
					
					If oModelAcordo:GetValue("G48_COMSER") == "1"
						oModelAcordo:SetValue("G48_COMSER", "2")
					EndIf
					
					Loop
				
				EndIf
				
				aFOPCli[nFormas,5] := oModelAcordo:GetValue("G48_VLACD") 
	
				For nItemRateio := 1 To Len(aRateio) //Avalia rateio por entidade adicional
			
					nPos :=  AScan(aIfPrinIV,{|x| x[1] == nFormas .And. x[2] == nItemRateio })
		
					If oModelIF:Length() == 1 .And. !oModelIF:IsDeleted() .And. Empty(oModelIF:GetValue("G4C_IDIF"))
						nItemFin := 1
					Else
						nItemFin := oModelIF:AddLine()
					EndIf
					oModelIF:GoLine(nItemFin)
			
					nValG4C := aFOPCli[nFormas,5] * (aRateio[nItemRateio,2]/100)
					cPagRec := IIf(oModelAcordo:GetValue("G48_TPACD")=="1","2","1")		
							
					If nValG4C < 0 //Inverte pelo valor total, pode ocorrer quando o item vem da conciliação
						If cPagRec == "1"
							cPagRec := "2"
						ElseIf cPagRec == "2"
							cPagRec := "1"
						EndIf
						nVAlG4C := -1 * nValG4C
					EndIf
		
			
					oModelIF:SetValue("G4C_APLICA"		,oModelAcordo:GetValue("G48_APLICA")					)
					oModelIF:SetValue("G4C_NUMACD"		,oModelAcordo:GetValue("G48_CODACD")					)
					oModelIF:SetValue("G4C_CLASS"		,oModelAcordo:GetValue("G48_CLASS")						)
					oModelIF:SetValue("G4C_CLIFOR"		,"1"													)
					oModelIF:SetValue("G4C_IDIF"		,TurGetNum("G4C","G4C_IDIF")							)
					oModelIF:SetValue("G4C_FILREF"		,cFilAnt													)
					oModelIF:SetValue("G4C_DTINC"		,dDataBase													)
					oModelIF:SetValue("G4C_CODIGO"		,oModelG3Q:GetValue("G3Q_CLIENT")						)
					oModelIF:SetValue("G4C_LOJA"		,aRateio[nItemRateio,3]									)
					oModelIF:SetValue("G4C_SEGNEG"		,oModel:GetModel("G3P_FIELDS"):GetValue("G3P_SEGNEG")	)
					oModelIF:SetValue("G4C_EMISS"		,oModelG3Q:GetValue("G3Q_EMISS")						)
					oModelIF:SetValue("G4C_TIPO"		,IIf(oModelAcordo:GetValue("G48_TPACD")=="1","3","4")	)
					oModelIF:SetValue("G4C_PAGREC"		,cPagRec												)
					oModelIF:SetValue("G4C_GRPPRD"		,oModelG3Q:GetValue("G3Q_GRPPRD")						)
					oModelIF:SetValue("G4C_DESTIN"		,oModelG3Q:GetValue("G3Q_DESTIN")						)
					oModelIF:SetValue("G4C_CONDPG"		,aFOPCli[nFormas,3]										)
					oModelIF:SetValue("G4C_NATUR"		,oModelAcordo:GetValue("G48_NATURE")					)
					oModelIF:SetValue("G4C_MOEDA"		,oModelG3Q:GetValue("G3Q_MOEDCL")						)
					oModelIF:SetValue("G4C_TXCAMB"		,oModelG3Q:GetValue("G3Q_TXCAMB")						)
					oModelIF:SetValue("G4C_VALOR"		,nValG4C													)
					oModelIF:SetValue("G4C_ENTAD"		,aRateio[nItemRateio,4]									)
					oModelIF:SetValue("G4C_ITRAT"		,aRateio[nItemRateio,1]									)
					oModelIF:SetValue("G4C_TPFOP"		,aFOPCli[nFormas,6]										)
					oModelIF:SetValue("G4C_CODPRO"		,oModelG3Q:GetValue("G3Q_PROD"  )						)
					oModelIF:SetValue("G4C_OPERAC"		,oModelG3Q:GetValue("G3Q_OPERAC")						)
					oModelIF:SetValue("G4C_DOC"			,oModelG3Q:GetValue("G3Q_DOC")							)
					oModelIF:SetValue("G4C_ESTORN"		,oModelAcordo:GetValue("G48_ESTORN")					)
					oModelIF:SetValue("G4C_CONORI"		,oModelAcordo:GetValue("G48_CONORI")					)
			
					If oModelAcordo:GetValue("G48_CLASS") == "V01"
						oModelIF:SetValue("G4C_VENCIM"		,dDataBase										)
						oModelIF:SetValue("G4C_IFPRIN"		,""												)
						oModelIF:SetValue("G4C_STATUS"		,IIf(aFOPCli[nFormas,7] == "2","2","3")	)
						
						aAdd(aIfPrinIV,{nFormas,nItemRateio,oModelIF:GetValue("G4C_IDIF"),oModelIF:GetValue("G4C_STATUS"),oModelIF:GetValue("G4C_VENCIM")})
					Else
						oModelIF:SetValue("G4C_VENCIM"		,aIfPrinIV[nPos,5]	)
						oModelIF:SetValue("G4C_IFPRIN"		,aIfPrinIV[nPos,3]	)
						If oModelAcordo:GetValue("G48_CLASS") == "C07" .And. cPagRec == '1' //Repasses a pagar ficam Aguardando Liberação pela conciliação
							oModelIF:SetValue("G4C_STATUS"		,"1"	)	
						Else
							oModelIF:SetValue("G4C_STATUS"		,aIfPrinIV[nPos,4]	)	
						EndIf
					EndIf
					oModelIF:SetValue("G4C_ACERTO"	,oModelG3Q:GetValue("G3Q_ACERTO")	)
					oModelIF:SetValue("G4C_SOLIC"	,oModelG3Q:GetValue("G3Q_SOLIC")	)
					oModelIF:SetValue("G4C_CODAPU"	,oModelAcordo:GetValue("G48_CODAPU")	)
					If oModelIF:GetValue("G4C_STATUS") == "3" 
						oModelIF:SetValue("G4C_DTLIB"	,dDataBase			)
					EndIf
		
				Next nItemRateio
			Next nItemAcordo
		EndIf
	
		//Acordos de Fornecedor
		If cAtuFin $ "2|3" .And. cAtuFinAco $ "2|3" 
			oModelAcordo := oModel:GetModel("G48B_ITENS")
			oModelIF     := oModel:GetModel("G4CB_ITENS")
			
			For nItemAcordo := 1 To oModelAcordo:Length()
			
				oModelAcordo:GoLine(nItemAcordo)
			
				If oModelAcordo:isDeleted() .Or. oModelAcordo:GetValue("G48_STATUS") == "3"
					Loop
				EndIf
			
				If TUR34ROUND(oModelAcordo:GetValue("G48_VLACD"),'G4C_VALOR') == 0
					Loop
				EndIf
						
				//acordos que sao controlados como pagamento de servico, nao serao parcelados pela forma de pagamento
				If oModelAcordo:GetValue("G48_VLACD") <> 0  
					nFormas := aScan(aFOPFor, {|x|  x[6]+x[7] == '1'+'1' }) //Testa se acha o Intermediação Faturado 
	
					If Len(aIfPrinDR) == 0 .Or. oModelAcordo:GetValue("G48_COMSER") == "2" .Or.;
					(oModelAcordo:GetValue("G48_COMSER") == "1" .And. nFormas <= 0 ) 
					 //Para aéreo, acordo sempre vem na fatura
						
						AAdd(aAcdSemFop,{nItemAcordo,"G48B_ITENS",oModelAcordo:GetValue("G48_CLASS")})
						
						If oModelAcordo:GetValue("G48_COMSER") == "1" .And. oModelG3R:GetValue("G3R_TPSEG") <> '1' //Atualiza COMSER conforme FOP, exceto para aéreo.
							oModelAcordo:SetValue("G48_COMSER", "2")
						EndIf
						
						Loop
					EndIf
		
					aFOPFor[nFormas,5] := oModelAcordo:GetValue("G48_VLACD")
		
					nPos :=  AScan(aIfPrinDR,{|x| x[1] == nFormas })
			
					If oModelIF:Length() == 1 .And. !oModelIF:IsDeleted() .And. Empty(oModelIF:GetValue("G4C_IDIF"))
						nItemFin := 1
					Else
						nItemFin := oModelIF:AddLine()
					EndIf
					oModelIF:GoLine(nItemFin)
			
					oModelIF:SetValue("G4C_APLICA"		,oModelAcordo:GetValue("G48_APLICA"))
					oModelIF:SetValue("G4C_NUMACD"		,oModelAcordo:GetValue("G48_CODACD"))
					oModelIF:SetValue("G4C_CLASS"		,oModelAcordo:GetValue("G48_CLASS")	)
					oModelIF:SetValue("G4C_CLIFOR"		,"2"								)
					oModelIF:SetValue("G4C_IDIF"		,TurGetNum("G4C","G4C_IDIF")		)
					oModelIF:SetValue("G4C_FILREF"		,cFilAnt								)
					oModelIF:SetValue("G4C_DTINC"		,dDataBase								)
					If aFOPFor[nFormas,7] == "4" .And. oModelG3R:GetValue("G3R_TPSEG") <> '1'
						If oModelG4D:SeekLine({{"G4D_PROPRI","2"}})
							dbSelectArea("G3D")
							G3D->(dbSetOrder(1))
							If G3D->(dbSeek(xFilial("G3D")+oModelG4D:GetValue("G4D_CODCAR")))
								oModelIF:SetValue("G4C_CODIGO"	,G3D->G3D_CODFOR			)
								oModelIF:SetValue("G4C_LOJA"	,G3D->G3D_LJFOR				)
								oModelIF:SetValue("G4C_CARTUR"	,G3D->G3D_CODIGO			)
			
							EndIf
						EndIf
					EndIf
					If Empty(oModelIF:GetValue("G4C_CODIGO"))
						dbSelectArea("G4W")
						G4W->(dbSetOrder(1))
						G4W->(dbSeek(xFilial("G4W")+oModelAcordo:GetValue("G48_CODACD")+oModelAcordo:GetValue("G48_CODREC")))
						If G4W->G4W_TPENT == "2" //Fornecedor de Reporte
							oModelIF:SetValue("G4C_CODIGO"	,oModelG3R:GetValue("G3R_FORREP"))
							oModelIF:SetValue("G4C_LOJA"	,oModelG3R:GetValue("G3R_LOJREP"))
						Else //Fornecedor de Produto
							oModelIF:SetValue("G4C_CODIGO"	,oModelG3R:GetValue("G3R_FORNEC"))
							oModelIF:SetValue("G4C_LOJA"	,oModelG3R:GetValue("G3R_LOJA"  ))
						EndIf
					EndIf
			
					nValG4C := aFOPFor[nFormas,5]
					cPagRec := IIf(oModelAcordo:GetValue("G48_TPACD")=="1","2","1")	
							
					If nValG4C < 0 //Inverte pelo valor total, pode ocorrer quando o item vem da conciliação
						If cPagRec == "1"
							cPagRec := "2"
						ElseIf cPagRec == "2"
							cPagRec := "1"
						EndIf
						nVAlG4C := -1 * nValG4C
					EndIf
		
					oModelIF:SetValue("G4C_SEGNEG"		,oModel:GetModel("G3P_FIELDS"):GetValue("G3P_SEGNEG")	)
					oModelIF:SetValue("G4C_EMISS"		,oModelG3R:GetValue("G3R_EMISS")						)
					oModelIF:SetValue("G4C_TIPO"		,IIf(oModelAcordo:GetValue("G48_TPACD")=="1","3","4")	)
					oModelIF:SetValue("G4C_PAGREC"		,cPagRec												)
					oModelIF:SetValue("G4C_GRPPRD"		,oModelG3R:GetValue("G3R_GRPPRD")						)
					oModelIF:SetValue("G4C_DESTIN"		,oModelG3R:GetValue("G3R_DESTIN")						)
					oModelIF:SetValue("G4C_CONDPG"		,aFOPFor[nFormas,3]										)
					oModelIF:SetValue("G4C_NATUR"		,oModelAcordo:GetValue("G48_NATURE")					)
					oModelIF:SetValue("G4C_MOEDA"		,oModelG3R:GetValue("G3R_MOEDA")						)
					oModelIF:SetValue("G4C_TXCAMB"		,oModelG3R:GetValue("G3R_TXCAMB")					)
					oModelIF:SetValue("G4C_VALOR"		,nValG4C 												)
					oModelIF:SetValue("G4C_VENCIM"		,dDataBase												)
					oModelIF:SetValue("G4C_ENTAD"		,""														)
					oModelIF:SetValue("G4C_ITRAT"		,""														)
					oModelIF:SetValue("G4C_ESTORN"		,oModelAcordo:GetValue("G48_ESTORN"))
					oModelIF:SetValue("G4C_CONORI"		,oModelAcordo:GetValue("G48_CONORI"))

					If oModelG3R:GetValue("G3R_TPSEG") == '1' //Se for aéreo e com serviço, o acordo é cobrado na fatura
						oModelIF:SetValue("G4C_STATUS"		, '1'										)
						oModelIF:SetValue("G4C_TPFOP"		, '1' 										)
					Else
						oModelIF:SetValue("G4C_STATUS"		,aIfPrinDR[nPos,3]										)
						oModelIF:SetValue("G4C_TPFOP"		,aFOPFor[nFormas,6] 									)
					EndIf
					oModelIF:SetValue("G4C_CODPRO"		,oModelG3R:GetValue("G3R_PROD"  )						)
					oModelIF:SetValue("G4C_OPERAC"		,oModelG3R:GetValue("G3R_OPERAC")						)
					oModelIF:SetValue("G4C_DOC"			,oModelG3R:GetValue("G3R_DOC")							)
					oModelIF:SetValue("G4C_IFPRIN"		,aIfPrinDR[nPos,2]										)
					oModelIF:SetValue("G4C_ACERTO"		,oModelG3R:GetValue("G3R_ACERTO")		)
					oModelIF:SetValue("G4C_CODAPU"		,oModelAcordo:GetValue("G48_CODAPU")	)
					If oModelIF:GetValue("G4C_STATUS") == "3" 
						oModelIF:SetValue("G4C_DTLIB"	,dDataBase			)
					EndIf
			
				EndIf
			Next nItemAcordo
		EndIf
	
		If !(cAtuFin $ "1|3") .And. cAtuFinAco $ "1|3"	
			//Apura os acordos pendentes de geração de Item Financeiro
			//Cliente
			oModelAcordo := oModel:GetModel("G48A_ITENS")
			For nItemAcordo := 1 To oModelAcordo:Length()
				oModelAcordo:GoLine(nItemAcordo)
				If !oModelAcordo:isDeleted() .And. oModelAcordo:GetValue("G48_VLACD") <> 0 .And.;
				 	oModelAcordo:GetValue("G48_ATUIF") == '1'
					
					AAdd(aAcdSemFop,{nItemAcordo,"G48A_ITENS",oModelAcordo:GetValue("G48_CLASS")})
					
					For nX := 1 To oModelG4CA:Length()
						oModelG4CA:GoLine(nX)
						If !oModelG4CA:IsDeleted() .And. oModelG4CA:GetValue('G4C_NUMACD') == oModelAcordo:GetValue("G48_CODACD") .And. oModelG4CA:GetValue('G4C_APLICA') == oModelAcordo:GetValue("G48_APLICA") 
							oModelG4CA:DeleteLine()
						EndIf
					Next
				
				EndIf
			Next nItemAcordo
		
		EndIf	
		
		If !(cAtuFin $ "2|3") .And. cAtuFinAco $ "2|3"	
			//Fornecedor
			oModelAcordo := oModel:GetModel("G48B_ITENS")
			For nItemAcordo := 1 To oModelAcordo:Length()
				oModelAcordo:GoLine(nItemAcordo)
				If !oModelAcordo:isDeleted() .And. oModelAcordo:GetValue("G48_VLACD") <> 0 .And.;
					oModelAcordo:GetValue("G48_ATUIF") == '1'
					
					AAdd(aAcdSemFop,{nItemAcordo,"G48B_ITENS",oModelAcordo:GetValue("G48_CLASS")})
				
					For nX := 1 To oModelG4CB:Length()
						oModelG4CB:GoLine(nX)
						If !oModelG4CB:IsDeleted() .And. oModelG4CB:GetValue('G4C_NUMACD') == oModelAcordo:GetValue("G48_CODACD") .And. oModelG4CB:GetValue('G4C_APLICA') == oModelAcordo:GetValue("G48_APLICA") 
							oModelG4CB:DeleteLine()
						EndIf
					Next
				
				EndIf
			Next nItemAcordo
		EndIf
	
	
		//Gera os itens financeiros para os acordos que nao sao computados com a forma de pagamento (possivel parcelamento)
		If Len(aAcdSemFop) > 0
		
			aAcdSemFop := aSort(aAcdSemFop,,,{|x,y| x[3] > y[3] })
		
			If oModelG9KA:SeekLine({ {"G9K_TPFOP","2"}})
				cCPagCli	:= oModelG9KA:GetValue("G9K_CONDPG")
			EndIf
		
			If oModelG9KB:SeekLine({ {"G9K_TPFOP","2"}})
				cCPagFor	:= oModelG9KB:GetValue("G9K_CONDPG")
			EndIf
		
			For nItemAcordo := 1 To Len(aAcdSemFop)
		
				nCliFor := IIf(aAcdSemFop[nItemAcordo,2] == "G48A_ITENS",1,2)
				oModelAcordo := oModel:GetModel(aAcdSemFop[nItemAcordo,2])
				oModelAcordo:GoLine(aAcdSemFop[nItemAcordo,1])
				oModelIF     := oModel:GetModel(IIf(nCliFor == 1,"G4CA_ITENS","G4CB_ITENS"))
		
				If nCliFor == 1 .And. cAtuFinAco $ "1|3" //Acordo de Clientes
					For nItemRateio := 1 To Len(aRateio)
						
						nValG4C := oModelAcordo:GetValue("G48_VLACD")*(aRateio[nItemRateio,2]/100)
						
						If TUR34ROUND(nValG4C,'G4C_VALOR') == 0
							Loop
						EndIf
						
						If oModelIF:Length() == 1 .And. !oModelIF:IsDeleted() .And. Empty(oModelIF:GetValue("G4C_IDIF"))
							nItemFin := 1
						Else
							nItemFin := oModelIF:AddLine()
						EndIf
						oModelIF:GoLine(nItemFin)
						
						cPagRec := IIf(oModelAcordo:GetValue("G48_TPACD")=="1","2","1")	
								
						If nValG4C < 0 //Inverte pelo valor total, pode ocorrer quando o item vem da conciliação
							If cPagRec == "1"
								cPagRec := "2"
							ElseIf cPagRec == "2"
								cPagRec := "1"
							EndIf
							nVAlG4C := -1 * nValG4C
						EndIf
		
						oModelIF:SetValue("G4C_APLICA"		,oModelAcordo:GetValue("G48_APLICA")					)
						oModelIF:SetValue("G4C_NUMACD"		,oModelAcordo:GetValue("G48_CODACD")					)
						oModelIF:SetValue("G4C_CLASS"		,oModelAcordo:GetValue("G48_CLASS")						)
						oModelIF:SetValue("G4C_CLIFOR"		,AllTrim(Str(nCliFor))									)
						oModelIF:SetValue("G4C_IDIF"		,TurGetNum("G4C","G4C_IDIF")							)
						oModelIF:SetValue("G4C_FILREF"		,cFilAnt													)
						oModelIF:SetValue("G4C_DTINC"		,dDataBase													)
						oModelIF:SetValue("G4C_CODIGO"		,oModelG3Q:GetValue("G3Q_CLIENT")						)
						oModelIF:SetValue("G4C_LOJA"		,aRateio[nItemRateio,3]									)
						oModelIF:SetValue("G4C_PAGREC"		,cPagRec												)
						oModelIF:SetValue("G4C_SEGNEG"		,oModel:GetModel("G3P_FIELDS"):GetValue("G3P_SEGNEG")	)
						oModelIF:SetValue("G4C_EMISS"		,oModelG3Q:GetValue("G3Q_EMISS")						)
						oModelIF:SetValue("G4C_TIPO"		,IIf(oModelAcordo:GetValue("G48_TPACD")=="1","3","4")	)
						oModelIF:SetValue("G4C_GRPPRD"		,oModelG3Q:GetValue("G3Q_GRPPRD")						)
						oModelIF:SetValue("G4C_DESTIN"		,oModelG3Q:GetValue("G3Q_DESTIN")						)
						oModelIF:SetValue("G4C_CONDPG"		,cCPagCli												)
						oModelIF:SetValue("G4C_NATUR"		,oModelAcordo:GetValue("G48_NATURE")				)
						oModelIF:SetValue("G4C_MOEDA"		,oModelG3Q:GetValue("G3Q_MOEDCL")					)
						oModelIF:SetValue("G4C_TXCAMB"		,oModelG3Q:GetValue("G3Q_TXCAMB")					)
						oModelIF:SetValue("G4C_VALOR"		,nValG4C												)
						oModelIF:SetValue("G4C_VENCIM"		,dDataBase												)
						oModelIF:SetValue("G4C_ENTAD"		,aRateio[nItemRateio,4]								)
						oModelIF:SetValue("G4C_ITRAT"		,aRateio[nItemRateio,1]								)
						oModelIF:SetValue("G4C_ESTORN"		,oModelAcordo:GetValue("G48_ESTORN"))
						oModelIF:SetValue("G4C_CONORI"		,oModelAcordo:GetValue("G48_CONORI"))

						If oModelAcordo:GetValue("G48_CLASS") == 'C11'
							oModelIF:SetValue("G4C_STATUS"		, '1'										)
							oModelIF:SetValue("G4C_TPFOP"		, '1' 										)
						Else
							oModelIF:SetValue("G4C_STATUS"		,IIF(!IsInCallStack("TUR040Lib"), "2", "3")		)
							oModelIF:SetValue("G4C_TPFOP"		,"2"													)//Direto Agencia
						EndIf
	
						oModelIF:SetValue("G4C_CODPRO"		,oModelG3Q:GetValue("G3Q_PROD"  )						)
						oModelIF:SetValue("G4C_OPERAC"		,oModelG3Q:GetValue("G3Q_OPERAC")						)
						oModelIF:SetValue("G4C_DOC"			,oModelG3Q:GetValue("G3Q_DOC")							)
						oModelIF:SetValue("G4C_ACERTO"		,oModelG3Q:GetValue("G3Q_ACERTO")						)
						oModelIF:SetValue("G4C_SOLIC"		,oModelG3Q:GetValue("G3Q_SOLIC")						)
						oModelIF:SetValue("G4C_CODAPU"		,oModelAcordo:GetValue("G48_CODAPU")						)
						If oModelIF:GetValue("G4C_STATUS") == "3" 
							oModelIF:SetValue("G4C_DTLIB"	,dDataBase			)
						EndIf
		
					Next nItemRateio
				EndIf
				
				If nCliFor == 2 .And. cAtuFinAco $ "2|3"  //Acordo de Fornecedor
					If oModelIF:Length() == 1 .And. !oModelIF:IsDeleted() .And. Empty(oModelIF:GetValue("G4C_IDIF"))
						nItemFin := 1
					Else
						nItemFin := oModelIF:AddLine()
					EndIf
					oModelIF:GoLine(nItemFin)
		
					oModelIF:SetValue("G4C_APLICA"		,oModelAcordo:GetValue("G48_APLICA")					)
					oModelIF:SetValue("G4C_NUMACD"		,oModelAcordo:GetValue("G48_CODACD")					)
					oModelIF:SetValue("G4C_CLASS"		,oModelAcordo:GetValue("G48_CLASS")					)
					oModelIF:SetValue("G4C_CLIFOR"		,AllTrim(Str(nCliFor))									)
					oModelIF:SetValue("G4C_IDIF"		,TurGetNum("G4C","G4C_IDIF")							)
					oModelIF:SetValue("G4C_FILREF"		,cFilAnt													)
					oModelIF:SetValue("G4C_DTINC"		,dDataBase													)
					
					G4W->(dbSeek(xFilial("G4W")+oModelAcordo:GetValue("G48_CODACD")+oModelAcordo:GetValue("G48_CODREC")))
					If oModelAcordo:GetValue("G48_CLASS") <> 'C11' .And. G4W->G4W_TPENT == "2" //Fornecedor de Reporte
						oModelIF:SetValue("G4C_CODIGO"	,oModelG3R:GetValue("G3R_FORREP"))
						oModelIF:SetValue("G4C_LOJA"	,oModelG3R:GetValue("G3R_LOJREP"))
					Else //Fornecedor de produto
						oModelIF:SetValue("G4C_CODIGO"	,oModelG3R:GetValue("G3R_FORNEC"))
						oModelIF:SetValue("G4C_LOJA"	,oModelG3R:GetValue("G3R_LOJA"  ))
					EndIf
					
					nValG4C := oModelAcordo:GetValue("G48_VLACD")
					cPagRec := IIf(oModelAcordo:GetValue("G48_TPACD")=="1","2","1")
								
					If nValG4C < 0 //Inverte pelo valor total, pode ocorrer quando o item vem da conciliação
						If cPagRec == "1"
							cPagRec := "2"
						ElseIf cPagRec == "2"
							cPagRec := "1"
						EndIf
						nVAlG4C := -1 * nValG4C
					EndIf
					
					oModelIF:SetValue("G4C_PAGREC"		,cPagRec												)
					oModelIF:SetValue("G4C_SEGNEG"		,oModel:GetModel("G3P_FIELDS"):GetValue("G3P_SEGNEG")	)
					oModelIF:SetValue("G4C_EMISS"		,oModelG3R:GetValue("G3R_EMISS")						)
					oModelIF:SetValue("G4C_TIPO"		,IIf(oModelAcordo:GetValue("G48_TPACD")=="1","3","4")	)
					oModelIF:SetValue("G4C_GRPPRD"		,oModelG3R:GetValue("G3R_GRPPRD")						)
					oModelIF:SetValue("G4C_DESTIN"		,oModelG3R:GetValue("G3R_DESTIN")						)
					oModelIF:SetValue("G4C_CONDPG"		,cCPagFor												)
					oModelIF:SetValue("G4C_NATUR"		,oModelAcordo:GetValue("G48_NATURE")				)
					oModelIF:SetValue("G4C_MOEDA"		,oModelG3R:GetValue("G3R_MOEDA")					)
					oModelIF:SetValue("G4C_TXCAMB"		,oModelG3R:GetValue("G3R_TXCAMB")	)
					oModelIF:SetValue("G4C_VALOR"		,nValG4C												)
					oModelIF:SetValue("G4C_VENCIM"		,dDataBase												)
					oModelIF:SetValue("G4C_ENTAD"		,""														)
					oModelIF:SetValue("G4C_ITRAT"		,""														)
					If oModelG3R:GetValue("G3R_TPSEG") == '1' .And. oModelAcordo:GetValue("G48_COMSER") == '1' 
						oModelIF:SetValue("G4C_STATUS"		, '1'										)
						oModelIF:SetValue("G4C_TPFOP"		, '1' 										)
					Else
						oModelIF:SetValue("G4C_STATUS"		,IIF(!IsInCallStack("TUR040Lib"), "2", "3")				)
						oModelIF:SetValue("G4C_TPFOP"		,"2"													)//Direto Agencia
					EndIf
					
					oModelIF:SetValue("G4C_CODPRO"		,oModelG3R:GetValue("G3R_PROD"  )						)
					oModelIF:SetValue("G4C_OPERAC"		,oModelG3R:GetValue("G3R_OPERAC")						)
					oModelIF:SetValue("G4C_DOC"			,oModelG3R:GetValue("G3R_DOC")							)
					oModelIF:SetValue("G4C_ACERTO"		,oModelG3R:GetValue("G3R_ACERTO")						)
					oModelIF:SetValue("G4C_CODAPU"		,oModelAcordo:GetValue("G48_CODAPU")					)
					oModelIF:SetValue("G4C_ESTORN"		,oModelAcordo:GetValue("G48_ESTORN"))
					oModelIF:SetValue("G4C_CONORI"		,oModelAcordo:GetValue("G48_CONORI"))

					If oModelIF:GetValue("G4C_STATUS") == "3" 
						oModelIF:SetValue("G4C_DTLIB"	,dDataBase			)
					EndIf
				EndIf
			Next nItemAcordo
			
		EndIf
	
	EndIf
	
	//Cliente - Limpa flag ATUIF e Cancela os acordos zerados
	oModelAcordo := oModel:GetModel("G48A_ITENS")
	If !oModelAcordo:IsEmpty()
		For nItemAcordo := 1 To oModelAcordo:Length()
			oModelAcordo:GoLine(nItemAcordo)
			If !oModelAcordo:isDeleted() 
				
				//Cancela acordos zerados Na fatura, para não ficarem abertos depois da finalização do IV
				If oModelAcordo:GetValue("G48_VLACD") == 0 .And. ; 
				   oModelAcordo:GetValue("G48_STATUS") == '1' .And.;
				   oModelAcordo:GetValue("G48_COMSER") == '1' 
					
					oModelAcordo:LoadValue("G48_STATUS"	,'3')
					oModelAcordo:LoadValue("G48_DTINT"		,dDataBase)
					oModelAcordo:LoadValue("G48_USUINT"	,__cUserId)
					oModelAcordo:LoadValue("G48_NOMUSU"	,cUserName)
				
				EndIf					
				If !Empty(oModelAcordo:GetValue("G48_ATUIF"))
					oModelAcordo:LoadValue("G48_ATUIF","")
				EndIf
				
				If oModelAcordo:GetValue("G48_COMSER") == '1'
					oModelAcordo:SetValue("G48_RECCON", .T.)
				Else
					oModelAcordo:SetValue("G48_RECCON", .F.)
				EndIf
				
			EndIf
		Next nItemAcordo
	EndIf
		
	//Fornecedor - Limpa flag ATUIF e Cancela os acordos zerados
	oModelAcordo := oModel:GetModel("G48B_ITENS")
	If !oModelAcordo:IsEmpty()
		For nItemAcordo := 1 To oModelAcordo:Length()
			oModelAcordo:GoLine(nItemAcordo)
			If !oModelAcordo:isDeleted()
				
				//Cancela acordos zerados Na fatura, para não ficarem abertos depois da finalização do IV
				If oModelAcordo:GetValue("G48_VLACD") == 0 .And. ; 
				   oModelAcordo:GetValue("G48_STATUS") == '1' .And.;
				   oModelAcordo:GetValue("G48_COMSER") == '1' 
				    
					oModelAcordo:LoadValue("G48_STATUS"	,'3')
					oModelAcordo:LoadValue("G48_DTINT"		,dDataBase)
					oModelAcordo:LoadValue("G48_USUINT"	,__cUserId)
					oModelAcordo:LoadValue("G48_NOMUSU"	,cUserName)
				
				EndIf	
				If !Empty(oModelAcordo:GetValue("G48_ATUIF"))
					oModelAcordo:LoadValue("G48_ATUIF","")
				EndIf
				
				If oModelAcordo:GetValue("G48_COMSER") == '1'
					oModelAcordo:SetValue("G48_RECCON", .T.)
				Else
					oModelAcordo:SetValue("G48_RECCON", .F.)
				EndIf
				
			EndIf
		Next nItemAcordo
	EndIf
	
	If !(oModelG3Q:GetValue("G3Q_STATUS") $ "3|4")
		//Atualiza o status do RV, no caso de inclusão de novo item de acordo.
		If !oModelG4CA:IsEmpty()
			For nX := 1 To oModelG4CA:Length()
				oModelG4CA:GoLine(nX)
				If !oModelG4CA:isDeleted()	
					If oModelG4CA:GetValue("G4C_STATUS") <> '4'
						lTemAberto := .T.
						Exit
					EndIf
				EndIf
			Next nX
		EndIf
		
		oModelG3Q:LoadValue("G3Q_STATUS",IIf(lTemAberto,'1','2'))
	EndIf
	
	//Se precisar fazer alterações nos STATUS,verificar se é preciso mudança na função TurAtuStRV
	If !(oModelG3R:GetValue("G3R_STATUS") $ "2|4")
		//Atualiza o status do DV, no caso de inclusão de novo item de acordo.
		lTemAberto := .F.
		If !oModelG4CB:IsEmpty()
			For nX := 1 To oModelG4CB:Length()
				oModelG4CB:GoLine(nX)
				If !oModelG4CB:isDeleted()	
					If oModelG4CB:GetValue("G4C_STATUS") <> '4'
						lTemAberto := .T.
						Exit
					EndIf
				EndIf
			Next nX
		EndIf
		oModelG3R:LoadValue("G3R_STATUS",IIf(lTemAberto,'1','3'))
	EndIf
	
	If oModelIF <> Nil
		lRet := oModelIF:VldData()
	EndIf

	If lRet
		oModelG3Q:LoadValue("G3Q_ATUIF","")
		oModelG3Q:LoadValue("G3Q_ATUIFA","")
	EndIf

EndIf

oModelG4CA:SetNoInsertLine(.T.)
oModelG4CA:SetNoDeleteLine(.T.)

oModelG4CB:SetNoInsertLine(.T.)
oModelG4CB:SetNoDeleteLine(.T.)

oModelG48B:SetNoDeleteLine(.T.)

RestArea(aArea)

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34LinOk
	Validacao de LINHAOK dos grids


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura34LinOk(oModelGrid)
Local lRetorno := .T.

If oModelGrid:GetValue("G3Q_ACORDO") == "1" 
	lRetorno := .F.
	Help(,,"Tura34LinOk_1",,STR0094,1,0) // "Item de venda nao teve acordos aplicados. Verifique antes de gravar."
EndIf

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034IFTot
	Exibe os totais dos itens financeiros de FORNCEDORES, CLIENTES e RECEITA


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tur034IFTot(oDlg)

@ 005,003 SAY STR0098+" "+AllTrim(SuperGetMv("MV_SIMB1")) OF oDlg PIXEL SIZE 120,9 //"TOTAIS EM"
@ 020,003 SAY STR0099 OF oDlg PIXEL SIZE 120,9 //"Valor Cliente"
@ 020,070 MSGET oValCliente VAR nValCliente OF oDlg PICTURE "@E 999,999,999.99" WHEN .F. PIXEL SIZE oDlg:nClientWidth/2-080,010

@ 035,003 SAY STR0100 OF oDlg PIXEL SIZE 120,9 //"Valor Fornecedor"
@ 035,070 MSGET oValFornec VAR nValFornec OF oDlg PICTURE "@E 999,999,999.99" WHEN .F. PIXEL SIZE oDlg:nClientWidth/2-080,010

@ 050,003 SAY STR0101 OF oDlg PIXEL SIZE 120,9 //"Total Receita"
@ 050,070 MSGET oValReceita VAR nValReceita OF oDlg PICTURE "@E 999,999,999.99" WHEN .F. PIXEL SIZE oDlg:nClientWidth/2-080,010

Return(Nil)


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034Conv
	Retorna a taxa da moeda em relacao a outra (ambas informadas como parametro)
	com base no cadastro de Taxa de Cambio G9L

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur034Conv(cMoedaOrig,cMoedaDest,dData,nTxCamb)
Local nRetorno := 0
Local aAreaBkp := GetArea()

Local nMoedaOrig	:= 0
Local nMoedaDest	:= 0

Default dData := FwFldGet("G3Q_EMISS")
Default nTxCamb := FwFldGet("G3R_TXCAMB")

nMoedaOrig	:= Posicione('G5T',1, xFilial('G5T') + cMoedaOrig, 'G5T_MOEDAF') 
nMoedaDest	:= Posicione('G5T',1, xFilial('G5T') + cMoedaDest, 'G5T_MOEDAF')

If Empty(cMoedaOrig) .Or. Empty(cMoedaDest)
	nRetorno := 0
ElseIf cMoedaOrig == cMoedaDest
	nRetorno := 1
Else

	If nMoedaDest == 1
		nRetorno := TURRECMOEDA(dData, cMoedaOrig)
	ElseIf nMoedaOrig == 1
		If nTxCamb <> 0
			nRetorno := 1 / nTxCamb
		EndIf
	Else
		nRetorno :=  TURRecMoeda(dData, cMoedaOrig) / nTxCamb
	EndIf
EndIf

RestArea(aAreaBkp)

Return(nRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034SeqIv
	Retorna a sequencia de item de venda

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tur034SeqIv(cNumId,cIdItem)
Local cSequencia := ""
Local cQuery     := GetNextAlias()

//Busca a maior sequencia do item de venda no RV para incrementar
BeginSql Alias cQuery
	SELECT
		MAX(G3Q_NUMSEQ) G3Q_NUMSEQ
	FROM
		%table:G3Q% G3Q
	WHERE
		G3Q.G3Q_FILIAL = %xFilial:G3Q% AND G3Q.%NotDel% AND
		G3Q.G3Q_NUMID = %Exp:cNumId% AND G3Q.G3Q_IDITEM = %Exp:cIdItem%
EndSql

cSequencia := StrZero(Val((cQuery)->G3Q_NUMSEQ)+1,2)
(cQuery)->(dbCloseArea())

Return(cSequencia)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034Adic
	Cria o item de DOCUMENTO ADICIONAL de um item original

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur034Adic()
Local oModel := FwModelActive()
Local oModelG3Q := oModel:GetModel('G3Q_ITENS')
Local oModelG3R := oModel:GetModel('G3R_ITENS')
Local oModelG3S := oModel:GetModel('G3S_ITENS')
Local oModelG4A := oModel:GetModel('G4A_ITENS')
Local oModelG4B := oModel:GetModel('G4B_ITENS')
Local nIV			:= 0
Local nIV1			:= 0
Local nIV2			:= 0
Local nIV3			:= 0
Local cSeq    	:= ""
Local aTrigG3Q	:= {}
Local aTrigG3R	:= {}
Local aTrigG3E	:= {}
Local aDadosG3S	:= {}
Local aTrigG3S	:= {}
Local aTrigG4B	:= {}
Local aDadosG4B	:= {}
Local aTrigG4A	:= {}
Local lAddEntDif	:= .f.
If oModelG3Q:isDeleted()
	Help(,,"Tur034Adic_Delete",,STR0109,1,0) //"Item de venda marcado como excluido. Nao sera possivel gerar um adicional."
	Return(Nil)
EndIf

If !(oModelG3Q:GetValue("G3Q_OPERAC") == "1" .And. oModelG3Q:GetValue("G3Q_TPDOC") == "1")
	Help(,,"Tur034Adic_Operac",,STR0110,1,0) //"Operaco e tipo documento nao permite adicao de documentos adicionais."
	Return(Nil)
EndIf

If !(oModelG3Q:GetValue("G3Q_TPSEG")) $ "2|3"
	Help(,,"Tur034Adic_Operac",,STR0228,1,0) //"Tipo de Segmento não permite adição de Documentos Adicionais."
	Return(Nil)
EndIf

dbSelectArea("G3Q")
G3Q->(dbSetOrder(1))
If !G3Q->(dbSeek(xFilial("G3Q")+FwFldGet("G3P_NUMID")+FwFldGet("G3Q_IDITEM")+FwFldGet("G3Q_NUMSEQ") ))
	Help(,,"Tur034Adic_NaoGrav",,STR0111,1,0) //"Esse item de venda nao foi gravado, altere ou grave para registrar documentos adicionais"
	Return(Nil)
EndIf


//Gatilha campos da G3Q
aAdd(aTrigG3Q,{"G3Q_IDITEM",oModelG3Q:GetValue("G3Q_IDITEM")} )
aAdd(aTrigG3Q,{"G3Q_TPEMIS",oModelG3Q:GetValue("G3Q_TPEMIS")} )
aAdd(aTrigG3Q,{"G3Q_CLIENT",oModelG3Q:GetValue("G3Q_CLIENT")} )
aAdd(aTrigG3Q,{"G3Q_LOJA"  ,oModelG3Q:GetValue("G3Q_LOJA"  )} )
aAdd(aTrigG3Q,{"G3Q_DESTIN",oModelG3Q:GetValue("G3Q_DESTIN")} )
aAdd(aTrigG3Q,{"G3Q_INFFAT",oModelG3Q:GetValue("G3Q_INFFAT")} )
aAdd(aTrigG3Q,{"G3Q_MOEDCL",oModelG3Q:GetValue("G3Q_MOEDCL")} )
aAdd(aTrigG3Q,{"G3Q_PROD",oModelG3Q:GetValue("G3Q_PROD")} )
aAdd(aTrigG3Q,{"G3Q_GRPPRD",oModelG3Q:GetValue("G3Q_GRPPRD")} )
aAdd(aTrigG3Q,{"G3Q_FORMPG",oModelG3Q:GetValue("G3Q_FORMPG")} )
aAdd(aTrigG3Q,{"G3Q_CONTAC",oModelG3Q:GetValue("G3Q_CONTAC")} )
aAdd(aTrigG3Q,{"G3Q_CCUSTO",oModelG3Q:GetValue("G3Q_CCUSTO")} )
aAdd(aTrigG3Q,{"G3Q_ITEMCO",oModelG3Q:GetValue("G3Q_ITEMCO")} )
aAdd(aTrigG3Q,{"G3Q_SOLIC",oModelG3Q:GetValue("G3Q_SOLIC")} )
aAdd(aTrigG3Q,{"G3Q_CLASVL",oModelG3Q:GetValue("G3Q_CLASVL")} )


aAdd(aTrigG3R,{"G3R_FORNEC",oModelG3R:GetValue("G3R_FORNEC")} )
aAdd(aTrigG3R,{"G3R_LOJA",oModelG3R:GetValue("G3R_LOJA")} )
aAdd(aTrigG3R,{"G3R_FORREP",oModelG3R:GetValue("G3R_FORREP")} )
aAdd(aTrigG3R,{"G3R_LOJREP",oModelG3R:GetValue("G3R_LOJREP")} )
aAdd(aTrigG3R,{"G3R_MOEDA",oModelG3R:GetValue("G3R_MOEDA")} )

aAdd(aTrigG3E,{"G3E_CODIGO",FwFldGet("G3E_CODIGO")} )

For nIV := 1 To oModelG3S:Length()
	oModelG3S:GoLine(nIV) 
	If !oModelG3S:IsDeleted()
		aDadosG3S := {}
		aTrigG4B	:= {}
		aAdd(aDadosG3S,{"G3S_CONTAT",oModelG3S:GetValue("G3S_CONTAT") } )
		aAdd(aDadosG3S,{"G3S_TPPAX" ,oModelG3S:GetValue("G3S_TPPAX" ) } )
		aAdd(aDadosG3S,{"G3S_TRATAM",oModelG3S:GetValue("G3S_TRATAM") } )
		aAdd(aDadosG3S,{"G3S_PRINOM",oModelG3S:GetValue("G3S_PRINOM") } )
		aAdd(aDadosG3S,{"G3S_ULTNOM",oModelG3S:GetValue("G3S_ULTNOM") } )
		aAdd(aDadosG3S,{"G3S_MATRIC",oModelG3S:GetValue("G3S_MATRIC") } )
		aAdd(aDadosG3S,{"G3S_SEXO"  ,oModelG3S:GetValue("G3S_SEXO"  ) } )
		aAdd(aDadosG3S,{"G3S_NACION",oModelG3S:GetValue("G3S_NACION") } )
		aAdd(aDadosG3S,{"G3S_DTNASC",oModelG3S:GetValue("G3S_DTNASC") } )
		aAdd(aDadosG3S,{"G3S_EMAIL" ,oModelG3S:GetValue("G3S_EMAIL" ) } )
		aAdd(aDadosG3S,{"G3S_CPF"   ,oModelG3S:GetValue("G3S_CPF"   ) } )
		aAdd(aDadosG3S,{"G3S_RG"    ,oModelG3S:GetValue("G3S_RG"    ) } )
		aAdd(aDadosG3S,{"G3S_VIP"   ,oModelG3S:GetValue("G3S_VIP"   ) } )
		aAdd(aDadosG3S,{"G3S_TERCEI",oModelG3S:GetValue("G3S_TERCEI") } )
		For nIV1 := 1 To oModelG4B:Length()
			oModelG4B:GoLine(nIV1)
			If !oModelG4B:IsDeleted()
				aDadosG4B:={}
				aAdd(aDadosG4B,{"G4B_TPENT" ,oModelG4B:GetValue("G4B_TPENT") } )//Sempre manter esse campo em primeiro
				aAdd(aDadosG4B,{"G4B_LOJA"  ,oModelG4B:GetValue("G4B_LOJA") } )
				aAdd(aDadosG4B,{"G4B_ITEM"  ,oModelG4B:GetValue("G4B_ITEM") } )
				aAdd(aTrigG4B,aDadosG4B)
			Endif
		Next
		If Len(aTrigG4B) > 0 
			aAdd(aDadosG3S,{"G4B_ITENS",aTrigG4B})
		Endif
		aAdd(aTrigG3S,aDadosG3S)
	Endif
Next

If ( !Empty(FwFldGet("G4A_TPENT")) )

	For nIV := 1 To oModelG4A:Length()
		oModelG4A:GoLine(nIV)
		If !oModelG4A:IsDeleted()
			aAdd(aTrigG4A,{"G4A_TPENT" ,FwFldGet("G4A_TPENT") ,nIV} )
			aAdd(aTrigG4A,{"G4A_LOJA"  ,FwFldGet("G4A_LOJA")  ,nIV} )
			aAdd(aTrigG4A,{"G4A_ITEM"  ,FwFldGet("G4A_ITEM" ) ,nIV} )
			aAdd(aTrigG4A,{"G4A_PERRAT",FwFldGet("G4A_PERRAT"),nIV} )
		Endif
	Next

Endif

cSeq:= Tur034SeqIv(FwFldGet("G3P_NUMID"),FwFldGet("G3Q_IDITEM"))
IV := oModelG3Q:AddLine()

oModelG3Q:LoadValue("G3Q_LEGENDA","BR_VERDE")
oModelG3Q:LoadValue("G3Q_NUMSEQ"	,cSeq)
oModelG3Q:SetValue ("G3Q_OPERAC"	,"1")
oModelG3Q:SetValue ("G3Q_TPDOC"	,"4")

For nIV:=1 To Len(aTrigG3Q)
	oModelG3Q:SetValue(aTrigG3Q[nIV,1],aTrigG3Q[nIV,2])
Next

For nIV:=1 To Len(aTrigG3R)
	If oModelG3R:Length() <= 0
		oModelG3R:AddLine()
	EndIf
	oModelG3R:SetValue(aTrigG3R[nIV,1],aTrigG3R[nIV,2])
Next

For nIV:=1 To Len(aTrigG3E)
	oModel:GetModel("ENTIDADE"):SetValue(aTrigG3E[nIV,1],aTrigG3E[nIV,2])
Next

IV := 1
For nIV:=1 To Len(aTrigG4A)

	If oModelG4A:Length() <= 0
		oModelG4A:AddLine()
	EndIf

	If IV <> aTrigG4A[nIV,3]
		oModelG4A:AddLine()
		IV++
	EndIF

	oModelG4A:SetValue(aTrigG4A[nIV,1],aTrigG4A[nIV,2])
Next
oModelG4A:GoLine(1)


For nIV:=1 To Len(aTrigG3S)
	If !oModelG3S:IsEmpty()
		oModelG3S:GoLine(oModelG3S:AddLine())
	EndIf

	For nIV1 := 1 To Len(aTrigG3S[nIV])  
		
		If aTrigG3S[nIV][nIV1][1] <> "G4B_ITENS"
			oModelG3S:SetValue(aTrigG3S[nIV][nIV1][1] ,aTrigG3S[nIV][nIV1][2] )
		Else
			For nIV2 := 1 To Len(aTrigG3S[nIV][nIV1][2])  
				If oModelG4B:SeekLine({ {aTrigG3S[nIV][nIV1][2][nIV2][1][1],aTrigG3S[nIV][nIV1][2][nIV2][1][2]} }) 
					For nIV3 := 1 To Len(aTrigG3S[nIV][nIV1][2][nIV2])
						oModelG4B:SetValue(aTrigG3S[nIV][nIV1][2][nIV2][nIV3][1],aTrigG3S[nIV][nIV1][2][nIV2][nIV3][2])
					Next
				Else
					lAddEntDif := .T.
				Endif
			Next
			oModelG4B:GoLine(1)
		EndIf
	Next
Next
oModelG3S:GoLine(1)

If lAddEntDif
	FwAlertInfo(STR0213,STR0130) // 'Há divergência entre Entidades Adicionais do item original'##"Atenção"
Endif

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034Canc
	Cancelando um item de venda, sera feita a marcacao como cancelado, e os acordos
	serao excluidos conforme regra. Porém, ficará pendente de aplicação apenas os
	acordos de cancelamento (FEE)

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function Tur034Canc(lEstorno)

Local oModel	:= FwModelActive()	
Local cQuery   	:= ""
Local nIV      	:= 0
Local aCposG3Q 	:= {}
Local nCpos    	:= 0
Local cSeq     	:= ""
Local cConinu  	:= Space(TamSx3("G4C_CONINU")[1])

Default lEstorno := .F.

If !CtbValiDt(,FwFldGet("G3Q_EMISS"),,,,{"TUR001"},)//VERIFICAR SE SERÁ G3Q_EMISS, G3Q_DTINC
	Return .F.
EndIf

If !lEstorno // Se for cancelamento normal
	
	//Só permite cancelar se Pode alterar, inclusive os já Finalizados
	If FwFldGet("G3Q_PODALT") == '2' .Or. !(FwFldGet("G3Q_STATUS") $ "1|2")
		If !IsInCallStack('TURA048')
			Help(,,"Tur034Canc_Status",,STR0113,1,0) //"Esse item de venda nao esta com status possivel de cancelamento."
		EndIf
		Return(.F.)
	EndIf

	//Valida se há apuração de receita de fornecedor criada ou liberada
	cQuery := GetNextAlias()
	
	BeginSql Alias cQuery
		
		SELECT 
			COUNT(G48_NUMID) AS TOTFIN
		FROM 
			%Table:G48% G48
		WHERE 
			G48.G48_FILIAL = %xFilial:G48% 
			AND G48_NUMID = %Exp:FwFldGet("G3P_NUMID")%
		    AND G48.G48_IDITEM = %Exp:FwFldGet("G3Q_IDITEM")% 
		    AND G48.G48_NUMSEQ = %Exp:FwFldGet("G3Q_NUMSEQ")%
		    AND ( G48.G48_STATUS = '4' OR (G48.G48_STATUS <> '4' AND G48.G48_MARK = 'T') )
		    AND G48.%NotDel%
		    
	EndSql

	If (cQuery)->(!Eof()) .And. (cQuery)->TOTFIN > 0
		If !IsInCallStack('TURA048')             
        	If !IsBlind()
            	FwAlertHelp(STR0172,STR0173) //"Cancelamento não permitido"#"Item de Venda possui apuração de receita de fornecedor" 
            Else 
            	Help(,,"Tur034Canc_ApuForn",,STR0172+"#"+STR0173,1,0) 
            Endif             
        EndIf 
        (cQuery)->(dbCloseArea()) //fechar a area
		Return(.F.)
	Else
		(cQuery)->(dbCloseArea()) //fechar a area
	EndIf
		
	If !IsInCallStack('TURA048')
		If !IsBlind() .and. !FwAlertYesNo("",STR0116) //"Confirma o cancelamento desse item de venda ?"
			Return(Nil)
		Else
			If !IsBlind() 
				If !ConPad1(,,,"G5U")
					Return(Nil)
				EndIf
			Else
				G5U->(DBSeek(xFilial("G5U") + AllTrim(GetMV("MV_TURCNSB"))))
			EndIf
		Endif
	Else
		G5U->(DBSeek(xFilial("G5U") + AllTrim(GetMV("MV_TURCNSB"))))
	EndIf
	
	Processa({|| T034CancIv()})

Else // Se for estorno do cancelamento
	If FwFldGet("G3Q_STATUS") <> "3"
		Help(,,"Tur034Canc_Status",,STR0120,1,0) //"Esse item nao esta cancelado."
		Return(Nil)
	EndIf
	If TURXIVCOMA(oModel,2)
		Help(,,"Tur034Canc_Status",,STR0189,1,0) //'Este item não pode ser estornado, pois o item original esta cancelado.'
		Return(.F.)
	EndIf
	//Caso o item tenha conciliação financeira, não podemos deixar que o cancelamento seja estornado
	If !Empty(FwFldGet("G3R_CONCIL")) .And. (Empty(FwFldGet("G3R_SEQPRC")) .And. Empty(FwFldGet("G3R_SEQNSH")))
		Help(,,"Tur034Canc_Status",,STR0240,1,0) //"O cancelamento deste item não pode ser estornado pois já existe conciliação financeira."
		Return(.F.)
	EndIf
	
	If !IsBlind() .and. !FwAlertYesNo("",STR0121) //"Confirma o estorno do cancelamento?"
		Return .F. 
	EndIf

	Processa({|| T034EstIv()})
EndIf

Return .T.

//------------------------------------------------------------------------------
/*/{Protheus.doc} T034CancIV
	Cancelando de Acordos

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T034CancIV()

Local aArea		  := GetArea()
Local cConcil	  := ''
Local oModel   	  := FwModelActive()
Local oModelAcFor := oModel:GetModel('G48B_ITENS')
Local oModelG3Q	  := oModel:GetModel("G3Q_ITENS")
Local oModelG3R	  := oModel:GetModel('G3R_ITENS')
Local nItemAcordo := 0

ProcRegua(3) //3 Etapas

If !Empty(oModelG3R:GetValue('G3R_SEQPRC')) .Or. !Empty(oModelG3R:GetValue('G3R_SEQNSH'))
	cConcil := T34GetPrc(oModelG3R:GetValue('G3R_NUMID'), oModelG3R:GetValue('G3R_IDITEM'), IIF(!Empty(oModelG3R:GetValue('G3R_SEQPRC')), oModelG3R:GetValue('G3R_SEQPRC'), oModelG3R:GetValue('G3R_SEQNSH')))
EndIf 

//Muda status do item
oModelG3Q:SetValue ("G3Q_LEGENDA", "BR_CINZA"			 )
oModelG3Q:SetValue ("G3Q_ACORDO" , "1"					 )
oModelG3Q:SetValue ("G3Q_MOTCAN" , G5U->G5U_CODIGO		 )
oModelG3Q:LoadValue("G3Q_DESCAN" , AllTrim(G5U->G5U_DESCR))
oModelG3Q:SetValue ("G3Q_STATUS" , "3"					 ) //CANCELADO
oModelG3Q:SetValue ("G3Q_CONORI" , cConcil				 )
oModelG3R:SetValue ("G3R_STATUS" , "4"					 ) //CANCELADO

//Cancela acordos de Fornecedor possiveis 
For nItemAcordo := 1 To oModelAcFor:Length()
	oModelAcFor:GoLine(nItemAcordo)
	If !oModelAcFor:IsDeleted() .And. !Empty(oModelAcFor:GetValue("G48_CLASS"))
		If T34VAltAco('2', oModelAcFor:GetValue("G48_CODACD"), oModelAcFor:GetValue("G48_APLICA")) 
			oModelAcFor:LoadValue("G48_DTINT" , dDataBase)
			oModelAcFor:LoadValue("G48_USUINT", __cUserId)
			oModelAcFor:LoadValue("G48_NOMUSU", cUserName)
			oModelAcFor:SetValue ("G48_STATUS", "3"		 )	
			oModelAcFor:SetValue ("G48_CONORI", cConcil  )
		EndIf
	EndIf
Next nItemAcordo

IncProc() //1ª Etapa

//Avalia acordo de Clientes
T34AcorCli(.T.)

//deve ser a ultima atualização
oModelG3R:SetValue("G3R_CONCIL"	, cConcil)
oModelG3R:SetValue("G3R_CONORI"	, cConcil)
oModelG3Q:SetValue("G3Q_ACORDO"	,"2"	 ) 

IncProc() //2ª Etapa

// recuperando _CONORI dos submodelos 
TA034RecSubs(oModel, "G3P_FIELDS", cConcil, oModelG3Q:GetValue('G3Q_FILIAL'), oModelG3Q:GetValue('G3Q_NUMID'), oModelG3Q:GetValue('G3Q_IDITEM'), oModelG3Q:GetValue('G3Q_NUMSEQ'), oModelG3Q:GetLine())

//Avalia se tem acertos vinculados, e cancela os acertos 
If TurXIVComA(oModel,1)
	T034CancIV()

	// recuperando _CONORI dos submodelos 
	TA034RecSubs(oModel, "G3P_FIELDS", cConcil, oModelG3Q:GetValue('G3Q_FILIAL'), oModelG3Q:GetValue('G3Q_NUMID'), oModelG3Q:GetValue('G3Q_IDITEM'), oModelG3Q:GetValue('G3Q_NUMSEQ'), oModelG3Q:GetLine())
EndIf

IncProc() //3ª Etapa

RestArea(aArea)

Return .T.


//------------------------------------------------------------------------------
/*/{Protheus.doc} T034EstIV
	Cancelando de Acordos

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function T034EstIV()

Local aArea			:= GetArea()
Local aBkpValues	:= {}
Local oModel   		:= FwModelActive()
Local oModelG3Q		:= oModel:GetModel("G3Q_ITENS")
Local oModelG3R		:= oModel:GetModel('G3R_ITENS')
Local nIV 			:= 0
Local aReembolso	:= {}
Local oModelAcCli	:= oModel:GetModel("G48A_ITENS")
Local oModelAcFor	:= oModel:GetModel("G48B_ITENS")

oModelAcFor:SetNoDeleteLine(.F.)
oModelAcCli:SetNoDeleteLine(.F.)

ProcRegua(5)

aBkpValues := {oModelG3Q:GetValue("G3Q_LEGENDA"),;
			   oModelG3Q:GetValue("G3Q_ACORDO" ),;
			   oModelG3Q:GetValue("G3Q_MOTCAN" ),;
			   oModelG3Q:GetValue("G3Q_DESCAN" ),;
			   oModelG3Q:GetValue("G3Q_STATUS" ),;
			   oModelG3R:GetValue("G3R_STATUS" ),;
			   oModelG3R:GetValue("G3R_CONCIL" ),;
			   oModelG3R:GetValue("G3R_CONORI" ),;
			   oModelG3R:GetValue("G3R_CONINU" )}

oModelG3Q:SetValue ("G3Q_LEGENDA", "BR_VERDE")
oModelG3Q:SetValue ("G3Q_ACORDO" , "1")
oModelG3Q:SetValue ("G3Q_MOTCAN" , Space(TamSx3("G3Q_MOTCAN")[1]))
oModelG3Q:LoadValue("G3Q_DESCAN" , Space(TamSx3("G3Q_DESCAN")[1]))
oModelG3Q:SetValue ("G3Q_STATUS" , "1")
oModelG3R:SetValue ("G3R_STATUS" , "1")
oModelG3R:SetValue ("G3R_CONCIL" , Space(TamSx3("G3R_CONCIL")[1]))
oModelG3R:SetValue ("G3R_CONORI" , Space(TamSx3("G3R_CONORI")[1]))
oModelG3R:SetValue ("G3R_CONINU" , Space(TamSx3("G3R_CONINU")[1]))

//Apaga todos os acordos possiveis de clientes
For nIV := 1 To oModelAcCli:Length()
	oModelAcCli:GoLine(nIV)
	If !oModelAcCli:IsDeleted() .And. T34VAltAco('1', oModelAcCli:GetValue("G48_CODACD"), oModelAcCli:GetValue("G48_APLICA"))
		oModelAcCli:LoadValue("G48_STATUS","3")
		oModelAcCli:DeleteLine()
	EndIf
Next nIV

IncProc() //1ª Etapa

//Apaga todos os acordos possiveis de fornecedor
For nIV := 1 To oModelAcFor:Length()
	oModelAcFor:GoLine(nIV)
	If !oModelAcFor:IsDeleted() .And. T34VAltAco('2', oModelAcFor:GetValue("G48_CODACD"), oModelAcFor:GetValue("G48_APLICA"))
		oModelAcFor:LoadValue("G48_STATUS","3")
		oModelAcFor:DeleteLine()
	EndIf
Next nIV

IncProc() //2ª Etapa

//Zera os totais dos acordos
dbSelectArea("G8B")
G8B->(dbSetOrder(2))
G8B->(dbSeek(xFilial("G8B")))
While G8B->(!Eof()) .And. G8B->G8B_FILIAL == xFilial("G8B")
	If !Empty(G8B->G8B_DESTIN)
		If G8B->G8B_CLIFOR == "1"
			oModelG3Q:SetValue(AllTrim(G8B->G8B_DESTIN)	,0)
		Else
			oModelG3R:SetValue(AllTrim(G8B->G8B_DESTIN)	,0)
		EndIf
	EndIf
	G8B->(dbSkip())
EndDo

IncProc() //3ª Etapa

//Valida se todos os requisitos de obrigatoriedade foram feitos
If Tur34TdOk(oModel,.F.)

	If oModelG3Q:GetValue("G3Q_OPERAC") == "2"
		aAdd(aReembolso,{oModelG3Q:GetValue("G3Q_IDITEM"),oModelG3Q:GetValue("G3Q_NUMSEQ")})
	Else
		T34ApliAcd()
		oModelG3Q:SetValue("G3Q_ACORDO","2")
	EndIf

	IncProc() //4ª Etapa
	
	For nIV := 1 To Len(aReembolso)
		oModelG3Q:SeekLine({ {"G3Q_IDITEM",aReembolso[nIV,1]},{"G3Q_NUMSEQ",aReembolso[nIV,2]} })
		T34ApliAcd()
		oModelG3Q:SetValue("G3Q_ACORDO","2")
	Next nIV

	// liberando _CONORI dos submodelos 
	TA034RecSubs(FwModelActive(), "G3P_FIELDS", Space(TamSx3("G3R_CONCIL")[1]), oModelG3Q:GetValue('G3Q_FILIAL'), oModelG3Q:GetValue("G3Q_NUMID"), oModelG3Q:GetValue("G3Q_IDITEM"), oModelG3Q:GetValue("G3Q_NUMSEQ"), oModelG3Q:GetLine())
Else
	oModelG3Q:SetValue ("G3Q_LEGENDA", aBkpValues[1])
	oModelG3Q:SetValue ("G3Q_ACORDO" , aBkpValues[2])
	oModelG3Q:SetValue ("G3Q_MOTCAN" , aBkpValues[3])
	oModelG3Q:LoadValue("G3Q_DESCAN" , aBkpValues[4])
	oModelG3Q:SetValue ("G3Q_STATUS" , aBkpValues[5])
	oModelG3R:SetValue ("G3R_STATUS" , aBkpValues[6])
	oModelG3R:SetValue ("G3R_CONCIL" , aBkpValues[7])
	oModelG3R:SetValue ("G3R_CONORI" , aBkpValues[8])
	oModelG3R:SetValue ("G3R_CONINU" , aBkpValues[9])
EndIf

IncProc() //5ª Etapa

RestArea(aArea)

oModelAcFor:SetNoDeleteLine(.T.)
oModelAcCli:SetNoDeleteLine(.T.)

Return .T.


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034EdtVld
	Controla edicao dos GRIDs conforme status do item de venda

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur034EdtVld(oMdl,nLine,cAcao,cCampo)

Local lRetorno 	:= .T.
Local oModel		:= FwModelActive()
Local oModelG3Q	:= oModel:GetModel("G3Q_ITENS")
Local nOperation	:= oModel:GetOperation()
Local lPodeAlt	:= oModelG3Q:GetValue("G3Q_PODALT") <> '2'
Local cOpcao		:= ""
Local cMsgErro      := ""
Local aCamposEdt	:= {}
Local cBlind  	:= __cInternet
Local nX            := 0

__cInternet := If(FwIsInCallStack("TURM034"),"AUTOMATICO",cBlind)

//No momento em que se inclui uma nova linha no grid e, logo em seguida, volta para 
//a linha anterior, o sistema trata a linha que fora incluída e excluída em seguida,
//como a acao de "DELETE"
If ( !TA34MoveDel(cAcao) )

	//Não bloqueia edição nenhuma quando vem da atualização de acordos
	If !FwIsInCallStack("TURA040") .And. !IsInCallStack("T34AtuAco") .And. Ascan(aCmpNotVld,{|x| x[1] == cCampo }) == 0	//If (cAcao <> "DELETE" .Or. (cAcao == "DELETE" .And. FwIsInCallStack("Delline"))) .And. !IsInCallStack("T34AtuAco") .And. Ascan(aCmpNotVld,{|x| x[1] == cCampo }) == 0 

		//Bloqueio da grid RATEIO
		If (oMdl:cId == 'ENTIDADE' .Or. SubStr(oMdl:cId, 1, 3) == 'G4A') .And. cAcao == "SETVALUE" .And. nOperation == MODEL_OPERATION_UPDATE .And. !lPodeAlt .And. !Empty(cCampo)
			lRetorno := .F.
			If !IsBlind()
				FwAlertHelp(STR0174, STR0221) 	// "Edição não permitida."	"Não é possível realizar alterações no Rateio do Item de Venda que esteja em conciliação ou que tenha sido faturado." 
			Else 
				oModel:SetErrorMessage(oMdl:GetId(), cCampo, oMdl:GetId(), cCampo, 'Tur034EdtVld', STR0174, STR0221) 		// "Edição não permitida." "Não é possível realizar alterações no Rateio do Item de Venda que esteja em conciliação ou que tenha sido faturado."
			Endif
		Endif
		
		//Bloqueio do campo G3Q_DOCORI para todos os tipos, quando a operação for "4" - Venda de Serviço Próprio 
		If ( cCampo == "G3Q_DOCORI" ) 
			If ( cAcao == "CANSETVALUE" )
				If ( oModelG3Q:GetValue("G3Q_OPERAC",nLine) == "4" )		// Operação de Venda de Serviço Prório
					lRetorno := .F.
					If !IsBlind()
						FwAlertHelp(STR0174, STR0222) 	// "Edição não permitida."		"Não é possível preencher o campo Doc. Original quando a operação for igual a Venda de Serviço Prórpio." 
					Else 
						oModel:SetErrorMessage(oMdl:GetId(), cCampo, oMdl:GetId(), cCampo, 'Tur034EdtVld', STR0174, STR0222) 		// "Edição não permitida."		"Não é possível preencher o campo Doc. Original quando a operação for igual a Venda de Serviço Prórpio." 
					Endif
				EndIf
			EndIf
		Endif
		
		//Destino Financeiro de Reembolsos
		If ( lRetorno .And. cCampo == "G4E_DESTFN" .And. cAcao == "CANSETVALUE" )
			
			//Para Destino Financeiro somente bloqueia a edição quando o item 
			//financeiro respectivo (pelo menos um), estiver finalizado e 
			//também for de reembolso ou breakage  
			If ( oMdl:GetModel():GetModel('G4CA_ITENS'):SeekLine({{'G4C_STATUS', '4'},{"G4C_TIPO","2"}}) .Or.;
				 oMdl:GetModel():GetModel('G4CA_ITENS'):SeekLine({{'G4C_STATUS', '4'},{"G4C_TIPO","5"}}) )

				If !IsBlind() 
					FwAlertHelp(STR0174, STR0148) 	// "Edição não permitida." #"Item de Venda possui Item Financeiro finalizado (faturado)."
				Else
					oModel:SetErrorMessage(oMdl:GetId(), cCampo, oMdl:GetId(), cCampo, 'Tur034EdtVld', STR0174, STR0148) 		// "Edição não permitida." #"Item de Venda possui Item Financeiro finalizado (faturado)."
				Endif
				lRetorno := .F.
			Endif
		
		//Acordos 
		ElseIf SubStr(oMdl:cId,1,3) <> "G48" 
		   
			If !FwIsInCallStack("Tura038Ace") .And. cAcao == "CANSETVALUE" .AND. cCampo == 'G3Q_DOC' .AND. (oMdl:GetValue("G3Q_TPDOC") $ '1|4') .AND. (!Empty(oMdl:GetValue("G3Q_DOC")))
				lRetorno := .F.
				If !IsBlind() 
					Help(,,STR0130,,STR0131, 1, 0) //"Atenção"#"O Documento não pode ser editado
				Else
					oModel:SetErrorMessage(oMdl:GetId(), cCampo, oMdl:GetId(), cCampo, 'Tur034EdtVld', STR0174, STR0223) 		// "Edição não permitida."		"Não é possível alterar o Número do Documento quando o Tipo de Documento for igual a Voucher ou Doc. Adicional." 
				Endif
			EndIf
		    
		    //Não deixa estornar Informações Adicionais excluidas
			If lRetorno .And. cAcao == "UNDELETE" .And. "G4A" $ oMdl:cId .And. FwFldGet("G4A_TPENT") <> oModel:GetValue("ENTIDADE","G3E_CODIGO")
				lRetorno := .F.
				If !IsBlind()
					FwAlertHelp(STR0174, STR0224) 	// "Edição não permitida."		"Não é possível estornar Informações Adicionais excluídas." 
				Else 
					oModel:SetErrorMessage(oMdl:GetId(), cCampo, oMdl:GetId(), cCampo, 'Tur034EdtVld', STR0174, STR0224) 		// "Edição não permitida."   "Não é possível estornar Informações Adicionais excluídas." 
				Endif
			EndIf
		
			If lRetorno .And. "DELETE" $ cAcao  .And. SubStr(oMdl:cId,1,3) $ "G3U/G3V/G43"
				Ta34VlrDia(SubStr(oMdl:cId,1,3),"",cAcao == "DELETE")
			Endif

			// Não é permitido alterar Fornecedor de Produto ou Reporte caso tenha acordo em Apuração
			If nOperation == MODEL_OPERATION_UPDATE .And. cAcao $ "CANSETVALUE|SETVALUE" .And. cCampo $ "G3R_FORNEC|G3R_LOJA|G3R_FORREP|G3R_LOJREP"
				If TA034IfApu(oModel, cAcao, cCampo)
					lRetorno := .F.
					
					If cAcao == "CANSETVALUE"					
						cMsgErro := I18N(STR0253, {IIF(cCampo $ "G3R_FORREP|G3R_LOJREP", STR0254, STR0255)})	// "Não é possível alterar o Fornecedor de #1 do Documento de Reserva pois ele possui acordo(s) em apuração."	// "Produto"	// "Reporte"
					ElseIf cAcao == "SETVALUE" .And. cCampo $ "G3R_FORREP" .And. FwIsInCallStack('Tura34Trig')
						cMsgErro := STR0256 		// "O Fornecedor de Produto selecionado altera o Fornecedor de Reporte o qual possui acordo(s) em apuração e, por isso, não será alterado."	
					EndIf
					
					If !IsBlind()
						FwAlertHelp(STR0174, cMsgErro) 	// "Edição não permitida."   "Não é possível alterar o Fornecedor de #1 do Documento de Reserva pois ele possui acordo(s) em apuração."
					Else 
						oModel:SetErrorMessage(oMdl:GetId(), cCampo, oMdl:GetId(), cCampo, 'Tur034EdtVld', STR0174, cMsgErro) 		// "Edição não permitida."		 "Não é possível alterar o Fornecedor de #1 do Documento de Reserva pois ele possui acordo(s) em apuração."
					Endif
				EndIf
			EndIf
			
		ElseIf cAcao == 'CANSETVALUE' .And. oMdl:cId == 'G48A_ITENS' .And. oModelG3Q:GetValue( 'G3Q_DESPOP' ) == '1'
			lRetorno := .F.
			
		ElseIf cAcao == 'CANSETVALUE' .And.  oMdl:cId == "G48B_ITENS" .And. oMdl:GetValue( 'G48_CLASS' ) == "C11"	
			lRetorno := .F.
			
		ElseIf cAcao == 'CANSETVALUE' .And.  ( oMdl:cId == "G48A_ITENS" .Or. oMdl:cId == "G48B_ITENS" ) .And. oMdl:GetValue( 'G48_STATUS' ) == "4"
			lRetorno := .F.
			
		EndIf
					
		
		//-------------------------------------------------------------------------------------
		//
		//   Valida se pode alterar as informações que impactam na reaplicação de acordos
		//
		//-------------------------------------------------------------------------------------
		If lRetorno 
			If !IsInCallStack("T34CalcAco") .And. !IsInCallStack("Tur34TdOk") .And. !IsInCallStack("Tura34ChgFld") .And. !FwIsInCallStack( 'T034EstIV' )
				//Entidades possiveis na regra de aplicação de acordos
				
				If Ascan(aEntAcd,{|x| x[1] == SubStr(oMdl:GetId(),1,3)}) > 0 
				
					If T34CPOEDT(@lPodeAlt,cCampo,cAcao,oModel)
						If lPodeAlt .And. !FwIsInCallStack("TURA068")
							oModel:GetModel("G3Q_ITENS"):LoadValue("G3Q_ACORDO","1")
						Endif
					Else
						lRetorno := .F.
						If !IsBlind()
							FwAlertHelp(STR0174, STR0226) 	// "Edição não permitida."   "Não é possível realizar alterações no Item de Venda que esteja em conciliação ou que tenha algum Item Financeiro faturado." 
						Else 
							oModel:SetErrorMessage(oMdl:GetId(), cCampo, oMdl:GetId(), cCampo, 'Tur034EdtVld', STR0174, STR0226) 		// "Edição não permitida."		"Não é possível realizar alterações no Item de Venda que esteja em conciliação ou que tenha algum Item Financeiro faturado." 
						Endif
					EndIf
				EndIf
			
			EndIf	
		EndIf
		
		//-------------------------------------------------------------------------------------
		//
		//   Valida se pode alterar as informações que impactam nos Itens Financeiros
		//
		//-------------------------------------------------------------------------------------
		If lRetorno
			If cAcao $ "DELETE|UNDELETE" .And. SubStr(oMdl:GetId(),1,3)  $ "G4D|G4A"
				If SubStr(oMdl:GetId(),1,3) == "G4D"
				    cCampo := "G4D_CODCAR"
				Else
					cCampo := "G4A_TPENT"
			    EndIf
			EndIf
				
			If cAcao $ "SETVALUE|DELETE|UNDELETE|LOADVALUE" .And. Ascan(aCmpAtuIf,{|x| x[1] == cCampo}) > 0 
				 	
				If lPodeAlt .Or. FwIsInCallStack( 'T034EstIV' )
					
					//Condição para atualizar fornecedor
					If	( SubStr(cCampo,1,3) $ "G3R|G4D" .Or. cCampo == "G3Q_FORMPG" .Or.;
						( SubStr(cCampo,1,3) == 'G9K' .And. oMdl:GetId() == "G9KB_ITENS" ))
						
						cOpcao := "2"
					
					//Condição para atualizar cliente	
					Else
						
						cOpcao := "1"
					
					EndIf
					
					If !FwIsInCallStack("TURA068") //O controle de atualização de Item Financeiro é feita no proprio TURA068
						
						If Empty(oModelG3Q:GetValue("G3Q_ATUIF"))
							oModelG3Q:LoadValue("G3Q_ATUIF",cOpcao)	
						ElseIf cOpcao <> oModelG3Q:GetValue("G3Q_ATUIF")
							oModelG3Q:LoadValue("G3Q_ATUIF",'3')
						EndIf
					
						If SubStr(cCampo,1,3) == 'G4A' // Tabela que não exige aplicação de acordo, mas exige recriar IF de acordos (Cliente)
							If Empty(oModelG3Q:GetValue("G3Q_ATUIFA"))
								oModelG3Q:LoadValue("G3Q_ATUIFA","1")	
							ElseIf oModelG3Q:GetValue("G3Q_ATUIFA") == '2'
								oModelG3Q:LoadValue("G3Q_ATUIFA",'3')
							EndIf
						EndIf
				
					EndIf
				
					oMdl:GoLine(nLine)
				
				Else
					aCamposEdt := CamposEdit(cAcao, @lPodeAlt, oModel, .F.)
					If aScan(aCamposEdt, {|x| AllTrim(x) == AllTrim(cCampo)} ) == 0
				
						lRetorno := .F.		
					
						If !IsBlind() 
							Help(,,"Tura34NoAlt",,STR0212,1,0) //"Alteração não permita, este campo atualiza item financeiro e este registro se encontra em conciliação."
						Else
							oModel:SetErrorMessage(oMdl:GetId(), cCampo, oMdl:GetId(), cCampo, 'Tur034EdtVld', STR0174, STR0225) 		// "Edição não permitida."		"Este campo atualiza Item Financeiro e este Item de Venda se encontra em Conciliação." 
						Endif
						
					EndIf	
					
				EndIf
			EndIf
		EndIf
		
		If lRetorno .AND. oMdl:cId == "G48B_ITENS" .AND. cAcao $ "CANSETVALUE|SETVALUE" .AND. cCampo $ "G48_VLACD|G48_PERACD"
			
			If cAcao == "CANSETVALUE"
				
				If ( T34WhenAco("2",cCampo) )
				
					If ( Tur50IFFin(oMdl)[1] .OR. !Tur50VdEdt(oMdl, Iif(cCampo=='G48_VLACD','2','1'),cCampo ) )
						lRetorno := .F.
					EndIf	
				
				EndIf
				
			ElseIf cAcao == "SETVALUE"				
				lRetorno := .T. 
			EndIf
		
		EndIf	
				
	EndIf
Endif
__cInternet := cBlind
Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34TotTaxa
	Atualiza totais de Taxas

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34TotTaxa(oMdl,nLine,cAcao,cCampo)
Local lRetorno 	:= .T.
Local nValor 		:= 0
Local nValorAtu 	:= 0
Local oModel		:= FwModelActive()

If (cAcao == "DELETE" .And. !TA34MoveDel(cAcao)) .Or. cAcao == "UNDELETE"

	nValor := oModel:GetModel("G46_ITENS"):GetValue("G46_VLTAXA")
	
	If cAcao == "DELETE"
		If FwFldGet("G3Q_OPERAC") <> "2"
			nValorAtu := oModel:GetModel("G3R_ITENS"):GetValue("G3R_TAXA") - nValor
		Else  //Reembolso
			nValorAtu := oModel:GetModel("G3R_ITENS"):GetValue("G3R_TXREE") - nValor
		EndIf
	ElseIf cAcao == "UNDELETE"
		If FwFldGet("G3Q_OPERAC") <> "2"
			nValorAtu := oModel:GetModel("G3R_ITENS"):GetValue("G3R_TAXA") + nValor
		Else  //Reembolso
			nValorAtu := oModel:GetModel("G3R_ITENS"):GetValue("G3R_TXREE") + nValor
		EndIf
	
	Endif
	
	nTotTaxas := nValorAtu
	
	If !IsBlind() .And. nTotTaxas < 0 .And. cAcao == "DELETE"
		lRetorno := FwAlertYesNo(STR0220, STR0130)		// "O valor total das taxas ficará negativo. Confirma a exclusão ?"	"Atenção"
	Endif

	If lRetorno .And. !IsBlind() .And. oTotTaxas # Nil
		If FwFldGet("G3Q_OPERAC") <> "2"
			oModel:GetModel("G3R_ITENS"):SetValue("G3R_TAXA",nValorAtu)
		Else  //Reembolso
			oModel:GetModel("G3R_ITENS"):SetValue("G3R_TXREE",nValorAtu)
		EndIf

		oTotTaxas:Refresh()
	Endif

EndIf

Return lRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34TotExtr
	Atualiza totais de Extras

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34TotExtr(oMdl,nLine,cAcao,cCampo)
Local lRetorno 	:= .T.
Local nValor 		:= 0
Local nValorAtu 	:= 0
Local oModel		:= FwModelActive()

If (cAcao == "DELETE" .And. !TA34MoveDel(cAcao)) .Or. cAcao == "UNDELETE"

	nValor   := oModel:GetModel("G47_ITENS"):GetValue("G47_TOTAL")
	
	If cAcao == "DELETE"
		nValorAtu := oModel:GetModel("G3R_ITENS"):GetValue("G3R_EXTRAS") - nValor
	ElseIf cAcao == "UNDELETE"
		nValorAtu := oModel:GetModel("G3R_ITENS"):GetValue("G3R_EXTRAS") + nValor
	Endif
	
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_EXTRAS",nValorAtu)
	nTotExtras := FwFldGet("G3R_EXTRAS")
	
	If !IsBlind()
		oTotExtras:Refresh()
	Endif

EndIf

Return lRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34TotImp
	Atualiza totais de Impostos

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34TotImp(oMdl,nLine,cAcao,cCampo)
Local lRetorno 	:= .T.
Local nValor 		:= 0
Local nValorAtu 	:= 0
Local oModel		:= FwModelActive()

If (cAcao == "DELETE" .And. !TA34MoveDel(cAcao)) .Or. cAcao == "UNDELETE"
	nValor   := oModel:GetModel("G49_ITENS"):GetValue("G49_VALOR")
	
	If cAcao == "DELETE"
		nValorAtu := oModel:GetModel("G3R_ITENS"):GetValue("G3R_VLRIMP") - nValor
	ElseIf cAcao == "UNDELETE"
		nValorAtu := oModel:GetModel("G3R_ITENS"):GetValue("G3R_VLRIMP") + nValor
	Endif
	
	oModel:GetModel("G3R_ITENS"):SetValue("G3R_VLRIMP",nValorAtu)

EndIf

Return lRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34UnidVld
	Validacao do da Unidade de Negócio habilitadas ao Agente (Validação por segmento de negócio)

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34UnidVld()
Local lRetorno 	:= .F.
Local oModel   	:= FwModelActive()
Local aAreaBKP 	:= GetArea()
Local cCodUnid	:= oModel:GetModel("G3P_FIELDS"):GetValue("G3P_UNINEG")

If IsInCallStack('TURA048')
	lRetorno := .T.
Else
	dbSelectArea("ADK")
	ADK->(dbSetOrder(1))
	If ADK->(dbSeek(xFilial("ADK")+cCodUnid ))
		If FieldPos("ADK_MSBLQL") > 0 .And. ADK->ADK_MSBLQL == "1"
			Help(,,"Tura34UnVenBloq",,STR0016,1,0) //'Unidade de venda do cliente esta BLOQUEADA para uso'
		Else
			If (nSegmento == 2 .And. !ADK->ADK_EVENTO) .Or. ;
			   (nSegmento == 3 .And. !ADK->ADK_LAZER) .Or. ;
			   (nSegmento == 1 .And. !ADK->ADK_CORP)
	
				Help(,,"Tura34UnVenSeg",,STR0017,1,0) //'Unidade de venda nao habilitada para o tipo de registro'
			Else
				If IsInCallStack("RunTrigger") // Se foi chamado do gatilho do cliente, permite todas as unidades
					lRetorno := .T.
				Else //Se foi preenchido manualmente, valida o agente
					dbSelectArea("G3L")
					G3L->(dbSetOrder(1))
					G3L->(dbSeek(xFilial("G3L")+oModel:GetModel("G3P_FIELDS"):GetValue("G3P_AGENT")+AllTrim(Str(nSegmento))))
					While G3L->(!Eof()) .And. G3L->(G3L_FILIAL+G3L_CODAGE+G3L_SEGMEN) == xFilial("G3L")+oModel:GetModel("G3P_FIELDS"):GetValue("G3P_AGENT")+AllTrim(Str(nSegmento))
						If G3L_UNIDAD == cCodUnid
							lRetorno := .T.
							Exit
						EndIf
						G3L->(dbSkip())
					EndDo
					If !lRetorno
						Help(,,"Tura34UnVenAge",,STR0125,1,0) //'Unidade de venda nao habilitada para o Agente'
					EndIf
				EndIf
			EndIf
		EndIf
	Else
		Help(,,"Tura34UnVenNExit",,STR0124,1,0) //'Unidade de venda nao existe'
	EndIf
EndIf

RestArea(aAreaBKP)

Return(lRetorno)



//------------------------------------------------------------------------------
/*/{Protheus.doc} T034CriaSXE
	Cria Numeração para o RV conforme Ano e Segmento

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T034CriaSXE(cAlias,cCpoSx8,cAliasSx8,nOrdSX8)
Local cSequencia	:= ""
Local cAliasSeq 	:= GetNextAlias()
Local aArea		:= GetArea()
Local cAno 		:= AllTrim(Str(Year(dDataBase)))
Local cSegmento	:= AllTrim(Str(nSegmento))
Local cTpVoucher	:= "1"

If cCpoSx8 == "G3P_SEQUEN"
	BeginSql Alias cAliasSeq
		SELECT
			MAX(G3P_SEQUEN) G3P_SEQUEN
		FROM
			%table:G3P% G3P
		WHERE
			G3P.%NotDel% AND
			G3P.G3P_ANO = %Exp:cAno% AND
			G3P.G3P_SEGNEG = %Exp:cSegmento%
	EndSql

	cSequencia := Soma1((cAliasSeq)->G3P_SEQUEN)

ElseIf cCpoSx8 == "G3Q_DOC"
	BeginSql Alias cAliasSeq
		SELECT
			MAX(G3Q_DOC) G3Q_DOC
		FROM
			%table:G3Q% G3Q
		WHERE
			G3Q.%NotDel% AND
			G3Q.G3Q_TPDOC = %Exp:cTpVoucher%
	EndSql

	cSequencia := Soma1((cAliasSeq)->G3Q_DOC)

EndIf

(cAliasSeq)->(dbCloseArea())

RestArea(aArea)

Return cSequencia

//------------------------------------------------------------------------------
/*/{Protheus.doc} T034AtuCab
	Atualiza cabeçalho conforme atualização do Cliente e Loja

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function T034AtuCab()
Local xRetorno      := Nil
Local oModel        := FwModelActive()
Local aAreaBkp      := GetArea()
Local cQueryG4M     := ""
Local cCodComple    := ""

dbSelectArea("SA1")
SA1->(dbSetOrder(1))
SA1->(dbSeek(xFilial("SA1")+oModel:GetModel("G3P_FIELDS"):GetValue("G3P_CLIENT")+oModel:GetModel("G3P_FIELDS"):GetValue("G3P_LOJA")) )
xRetorno := SA1->A1_NOME
cCodComple := oModel:GetModel("G3P_FIELDS"):GetValue("G3P_CLICMP")
lWhenUnid := .T.

If !Empty(cCodComple)
	cQueryG4M := GetNextAlias()
	BeginSql Alias cQueryG4M
		SELECT G4M_CODPRO, G4M_CODPOS, G4M_UNINEG, G3M_PCC, G3M_DESCR, G4M_FILPOS
		FROM %table:G4M% G4M, %table:G3M% G3M
		WHERE G4M_FILIAL = %xFilial:G4M% AND G4M_CODIGO = %Exp:cCodComple% AND
		      G4M.%NotDel% AND
		      G3M_FILIAL = G4M_FILPOS AND G3M_CODIGO = G4M_CODPOS AND G3M.%NotDel%
	EndSql

	If (cQueryG4M)->(!Eof())
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_PROMOT"	, Posicione("G3H",1,xFilial("G3H")+(cQueryG4M)->G4M_CODPRO,"G3H->G3H_NOMEAG") )
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_FILPST"	,(cQueryG4M)->G4M_FILPOS)
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_POSTO"	,(cQueryG4M)->G4M_CODPOS)
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_DESPST"	,(cQueryG4M)->G3M_DESCR)
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_PCC"	,(cQueryG4M)->G3M_PCC)
		If !Empty((cQueryG4M)->G4M_UNINEG)
			If oModel:GetModel("G3P_FIELDS"):SetValue("G3P_UNINEG"	,(cQueryG4M)->G4M_UNINEG)
				lWhenUnid := .F.
			EndIf
		Else
			dbSelectArea("G3L")
			G3L->(dbSetOrder(1))
			G3L->(dbSeek(xFilial("G3L")+oModel:GetModel("G3P_FIELDS"):GetValue("G3P_AGENT")+AllTrim(Str(nSegmento))))
			While G3L->(!Eof()) .And. G3L->(G3L_FILIAL+G3L_CODAGE+G3L_SEGMEN) == xFilial("G3L")+oModel:GetModel("G3P_FIELDS"):GetValue("G3P_AGENT")+AllTrim(Str(nSegmento))
				If G3L_PADRAO
					oModel:GetModel("G3P_FIELDS"):SetValue("G3P_UNINEG",G3L->G3L_UNIDAD)
					Exit
				EndIf
				G3L->(dbSkip())
			EndDo
		EndIf
	EndIf

	(cQueryG4M)->(dbCloseArea())
Else
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_PROMOT"	,"")
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_POSTO"	,"")
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_DESPST"	,"")
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_PCC"		,"")
		oModel:GetModel("G3P_FIELDS"):SetValue("G3P_UNINEG"	,"")
EndIf

RestArea(aAreaBkp)

Return(xRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} T034CliIV
	Atualiza dados do Cliente do Item de Venda

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function T034CliIV()
Local xRetorno      := Nil
Local oModel        := FwModelActive()
Local aAreaBkp      := GetArea()
Local cQueryG4M     := ""
Local cCodComple    := ""

dbSelectArea("SA1")
SA1->(dbSetOrder(1))
SA1->(dbSeek(xFilial("SA1")+oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_CLIENT")+oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_LOJA")) )
xRetorno := SA1->A1_NOME
cCodComple := oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_CLICMP")

If !Empty(cCodComple)
	cQueryG4M := GetNextAlias()
	BeginSql Alias cQueryG4M
		SELECT G4M_CODPRO, G4M_CODPOS, G4M_UNINEG, G3M_PCC, G3M_DESCR, G4M_FILPOS
		FROM %table:G4M% G4M, %table:G3M% G3M
		WHERE G4M_FILIAL = %xFilial:G4M% AND G4M_CODIGO = %Exp:cCodComple% AND
		      G4M.%NotDel% AND
		      G3M_FILIAL = G4M.G4M_FILPOS AND G3M_CODIGO = G4M_CODPOS AND G3M.%NotDel%
	EndSql

	If (cQueryG4M)->(!Eof())
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_POSTO"	,(cQueryG4M)->G4M_CODPOS)
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_FILPST"	,(cQueryG4M)->G4M_FILPOS)
	EndIf

	(cQueryG4M)->(dbCloseArea())
Else
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_POSTO"	,"")
		oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_FILPST"	,"")
EndIf

oModel:GetModel("G3Q_ITENS"):SetValue("G3Q_FORMPG"	,"")

RestArea(aAreaBkp)

Return(xRetorno)



Function TurErrForm( uRet )
uRet := .F.
Break

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34WhenAco
	When dos campos do acordo

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function T34WhenAco(cTipoAco, cCampo)
Local lRetorno 		:= .F.
Local cGrid        	:= Iif(cTipoAco == "1","G48A_ITENS","G48B_ITENS")
Local oModel       	:= FwModelActive()
Local oModelG3R   	:= oModel:GetModel("G3R_ITENS")
Local oModelGrid   	:= oModel:GetModel(cGrid)

If IsInCallStack("T39GerAcer")
	Return .T.
EndIf

If (IsInCallStack("TURA034") .And. oModelGrid:GetValue("G48_STATUS") <> '4') .Or. !IsInCallStack("TURA034") 
	If cCampo == 'G48_VLACD'
		If IsInCallStack("T34AtuAco") .Or. IsInCallStack("RunTrigger") .Or.; 
			(( oModelGrid:GetValue("G48_TPVLR") == "2" ) .And.;
			(Empty(oModelGrid:GetValue('G48_CODAPU')) .Or. IsInCallStack('TURA040')) .And.;
			(oModelGrid:GetValue('G48_COMSER') <> '1' .Or. (oModelGrid:GetValue('G48_COMSER') == '1' .And. Empty(oModelG3R:GetValue('G3R_CONCIL')) .Or. IsInCallStack('TURA038') .Or. IsInCallStack('TURA039') .Or. IsInCallStack('TURA042') .Or. IsInCallStack('TURA042A'))))
			
			lRetorno := .T.
							
		EndIf
	
	ElseIf cCampo == 'G48_PERACD'
		If IsInCallStack("T34AtuAco") .Or.; 
			(( oModelGrid:GetValue("G48_TPVLR") == "1" ) .And.;
			(Empty(oModelGrid:GetValue('G48_CODAPU')) .Or. IsInCallStack('TURA040')) .And.;
			(oModelGrid:GetValue('G48_COMSER') <> '1' .Or. (oModelGrid:GetValue('G48_COMSER') == '1' .And. Empty(oModelG3R:GetValue('G3R_CONCIL')) .Or. IsInCallStack('TURA038') .Or. IsInCallStack('TURA039') .Or. IsInCallStack('TURA042') .Or. IsInCallStack('TURA042A'))))
			
			lRetorno := .T.	
			
		EndIf
	
	ElseIf cCampo == 'G48_CODACD'
		If (Empty(oModelGrid:GetValue('G48_CODAPU')) .Or. IsInCallStack('TURA040')) .And.;
			(oModelGrid:GetValue('G48_COMSER') <> '1' .Or. (oModelGrid:GetValue('G48_COMSER') == '1' .And. Empty(oModelG3R:GetValue('G3R_CONCIL')) .Or. IsInCallStack('TURA038') .Or. IsInCallStack('TURA039') .Or. IsInCallStack('TURA042') .Or. IsInCallStack('TURA042A'))) .And.;
			(Empty(oModelGrid:GetValue("G48_INTERV")) .Or. oModelGrid:GetValue("G48_INTERV") == "1") .And.;
		 	(Empty(oModelGrid:GetValue("G48_STATUS")) .Or. oModelGrid:GetValue("G48_STATUS") == "1")
			
			lRetorno := .T.
		
		ElseIf FwIsInCallStack("TURA038CON")
			lRetorno := .T.
		EndIf
	
	ElseIf cCampo == 'G48_STATUS'
		If ((oModelGrid:GetValue("G48_CLASS") != 'V01' .Or. FwIsInCallStack("Tur034Canc")) .And. ;
			(Empty(oModelGrid:GetValue('G48_CODAPU')) .Or. IsInCallStack('TURA040')) .And. ;
			(oModelGrid:GetValue('G48_COMSER') <> '1' .Or. (oModelGrid:GetValue('G48_COMSER') == '1' .And. Empty(oModelG3R:GetValue('G3R_CONCIL')) .Or. IsInCallStack('TURA038') .Or. IsInCallStack('TURA039') .Or. IsInCallStack('TURA042') .Or. IsInCallStack('TURA042A'))))
			
			lRetorno := .T.
		
		EndIf
	
	ElseIf cCampo == 'G48_NATURE'
		If 	((Empty(oModelGrid:GetValue("G48_STATUS")) .Or. oModelGrid:GetValue("G48_STATUS") == "1") .And.;
			(Empty(oModelGrid:GetValue('G48_CODAPU')) .Or. IsInCallStack('TURA040')) .And.;
					(oModelGrid:GetValue('G48_COMSER') <> '1' .Or. (oModelGrid:GetValue('G48_COMSER') == '1' .And. Empty(oModelG3R:GetValue('G3R_CONCIL')) .Or. IsInCallStack('TURA038') .Or. IsInCallStack('TURA039') .Or. IsInCallStack('TURA042') .Or. IsInCallStack('TURA042A') .Or. IsInCallStack('TURA042R') )))
			
			lRetorno := .T.
		
		EndIf
	
	EndIf
EndIf


Return lRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} TA034TMPVO
	Gatilho do Tempo de Voo

@since		05/01/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Function TA034TMPVO()
//IntToHora(SubtHoras(M->G3T_DTSAID,M->G3T_HRINI,M->G3T_DTCHEG,M->G3T_HRFIM,.T.),2,.T.)
cTempo := "00:00"
If !Empty(FwFldGet("G3T_DTSAID")) .AND. !Empty(FwFldGet("G3T_HRINI")) .AND. !Empty(FwFldGet("G3T_DTCHEG")) .AND. !Empty(FwFldGet("G3T_HRFIM"))
	If FwFldGet("G3T_DTCHEG") > FwFldGet("G3T_DTSAID") .Or. (FwFldGet("G3T_DTSAID") = FwFldGet("G3T_DTCHEG") .And. FwFldGet("G3T_HRFIM") > FwFldGet("G3T_HRINI")) 
		cTempo := IntToHora(SubtHoras(FwFldGet("G3T_DTSAID"),FwFldGet("G3T_HRINI"),FwFldGet("G3T_DTCHEG"),FwFldGet("G3T_HRFIM"),.T.),2,.T.)
	EndIf
EndIf
Return cTempo

//------------------------------------------------------------------------------
/*/{Protheus.doc} T034SetStc
	Função utilizada em Background para preencher as variaveies Staticas
@param		aVariavel[n1][1] = Variavel Static a ser preenchida
			aVariavel[n1][2] = Conteudo a ser Gravado
@since		11/11/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function T034SetStc(aVariavel)
Local n1 := 0
Default aVariavel := {}
For n1 := 1 to Len(aVariavel)
	If IsInCallStack('TURA048') .And. aVariavel[n1][1] == '__CPASSAG' .And. !Empty(__cPassag)
		Loop
	EndIf
	&(aVariavel[n1][1]) := aVariavel[n1][2]
Next

If !lHierarquia
	TURA34HierAces(__cUserId,@aDadosUsr)
	lHierarquia := .T.
Endif
Return
//------------------------------------------------------------------------------
/*/{Protheus.doc} Ta034DadosCart
	Chamada para Dados do Cartão

@since		11/11/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Ta034DadosCart()
	Local oModel := FwModelActive()
	TURA059(oModel:GetValue("G3P_FIELDS","G3P_NUMID"),oModel:GetValue("G3Q_ITENS","G3Q_IDITEM"),oModel:GetValue("G3Q_ITENS","G3Q_NUMSEQ"))
Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntegDef

Funcao para chamar o Adapter para integracao via Mensagem Unica

@sample 	IntegDef( cXML, nTypeTrans, cTypeMessage )

@param		cXml - O XML recebido pelo EAI Protheus
			cType - Tipo de transacao
				'0'- para mensagem sendo recebida (DEFINE TRANS_RECEIVE)
				'1'- para mensagem sendo enviada (DEFINE TRANS_SEND)
			cTypeMessage - Tipo da mensagem do EAI
				'20' - Business Message (DEFINE EAI_MESSAGE_BUSINESS)
				'21' - Response Message (DEFINE EAI_MESSAGE_RESPONSE)
				'22' - Receipt Message (DEFINE EAI_MESSAGE_RECEIPT)
				'23' - WhoIs Message (DEFINE EAI_MESSAGE_WHOIS)

@return  	aRet[1] - Variavel logica, indicando se o processamento foi executado com sucesso (.T.) ou nao (.F.)
			aRet[2] - String contendo informacoes sobre o processamento
			aRet[3] - String com o nome da mensagem Unica deste cadastro

@author  	Jacomo Lisa
@since   	01/10/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )

Local aRet := {}
aRet:= TURI034( cXml, nTypeTrans, cTypeMessage )

Return aRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34VldAco
	Validacao dos status dos acordos

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34VldAco(cTipoAco)

Local aAreaBkp     	:= GetArea()
Local lRetorno 		:= .T.
Local oModel       	:= FwModelActive()
Local oModelG3Q 		:= oModel:GetModel("G3Q_ITENS")
Local oModelGrid   	:= oModel:GetModel(Iif(cTipoAco == "1","G48A_ITENS","G48B_ITENS"))
Local cCodAcordo		:= oModelGrid:GetValue("G48_CODACD")
Local cAliasAcordo   := GetNextAlias()
Local cExpFiltro     := ""
Local lRegraApl		:= .T.

If cTipoAco == "1"

	cExpFiltro := "%"

	If nSegmento == SEG_CORPORATIVO
		cExpFiltro += " G5V.G5V_CORP = 'T' "
	ElseIf nSegmento == SEG_EVENTO
		cExpFiltro += " G5V.G5V_EVENTO = 'T' "
	ElseIf nSegmento == SEG_LAZER
		cExpFiltro += " G5V.G5V_LAZER = 'T' "
	EndIf

	cExpFiltro += "%"

	BeginSql Alias cAliasAcordo
		SELECT
			G5V.G5V_CODACO ACORDO, G5V.G5V_CODREV REVISAO, G5V.G5V_TPFEE TPFEE, G5V.G5V_ACOORI ACOORI, G5V.G5V_FTSERV NAFAT
		FROM
			%table:G5V% G5V, %table:G8B% G8B
		WHERE
			G5V.G5V_FILIAL = %xFilial:G5V% AND
			G5V.%NotDel% AND
			G5V.G5V_CODACO = %Exp:cCodAcordo% AND
			G5V.G5V_MSBLQL <> '1' AND
			G5V.G5V_FORAPL = '1' AND
			G5V.G5V_VIGINI <= %Exp:DToS(dDataBase)% AND G5V.G5V_VIGFIM >= %Exp:DToS(dDataBase)% AND
			G8B.G8B_CODIGO = G5V.G5V_TPFEE AND
			G8B.G8B_APLCRV = '1' AND
			G8B.G8B_CLIFOR = '1' AND		
			%Exp:cExpFiltro%
	EndSql

Else
	BeginSql Alias cAliasAcordo
		SELECT
			G4W.G4W_CODACO ACORDO, G4W.G4W_CODREV REVISAO, G4W.G4W_CLASSI TPFEE, G4W.G4W_DESCFT NAFAT
		FROM
			%table:G4W% G4W, %table:G8B% G8B
 		WHERE
			G4W.G4W_FILIAL = %xFilial:G4W% AND G4W.%NotDel% AND
			G4W.G4W_CODACO = %Exp:cCodAcordo% AND
			G4W.G4W_MSBLQL <> '1' AND
			G4W.G4W_VIGINI <= %Exp:DToS(dDataBase)% AND G4W.G4W_VIGFIM >= %Exp:DToS(dDataBase)% AND
			G4W.G4W_FORAPL = '1' AND
			G8B.G8B_CODIGO = G4W.G4W_CLASSI AND
			G8B.G8B_APLCRV = '1' AND
			G8B.G8B_CLIFOR = '2'
	EndSql

EndIf

dbSelectArea(cAliasAcordo)
If (cAliasAcordo)->(!Eof())
	
	If (cAliasAcordo)->NAFAT == '1'
		lRetorno := T34VIncAco(cTipoAco)		
	EndIf
	
	If lRetorno
		If (cAliasAcordo)->TPFEE == "C01"
			lRegraApl := T34FeeC01((cAliasAcordo)->ACORDO,(cAliasAcordo)->REVISAO,oModelG3Q:GetValue("G3Q_GRPPRD"),oModelG3Q:GetValue("G3Q_TPEMIS"),oModelG3Q:GetValue("G3Q_DESTIN"),.T.,,)[1]
		ElseIf (cAliasAcordo)->TPFEE == "C07"
			lRegraApl := T34FeeC07((cAliasAcordo)->ACOORI,.T.)[1]
		ElseIf (cAliasAcordo)->TPFEE == "C09" .And. oModelG3Q:GetValue('G3Q_OPERAC') == "4"
			lRegraApl := .F.
		EndIf
	
		If !lRegraApl .Or. !Tura34RegApl((cAliasAcordo)->ACORDO,(cAliasAcordo)->REVISAO,cTipoAco,,,,oModel)
			lRetorno 		:= .F.
			If !IsBlind()
				Help(,,"T34RegraInválida",,STR0141,1,0) //"Regra de Aplicação do Acordo não atende as condições necessárias."
			Else
				oModel:SetErrorMessage(oModelGrid:GetId(), "G48_CODACD", NIL, "G48_CODACD", "T34RegraInválida", STR0141)	//"Regra de Aplicação do Acordo não atende as condições necessárias."				
			EndIf
		EndIf
	EndIf
	
Else
	If !FwIsInCallStack("Tura038Con") .And. !FwIsInCallStack("TA038ACommit")
		lRetorno := .F.
		If !IsBlind()
			Help(,,"T34AcordoInválido",,STR0135,1,0) //"Acordo Inválido. Avaliar se o acordo existe, se a forma de aplicação é manual e se está ativo."
		Else
			oModel:SetErrorMessage(oModelGrid:GetId(), "G48_CODACD", NIL, "G48_CODACD", "T34AcordoInválido", STR0135)	//"Acordo Inválido. Avaliar se o acordo existe, se a forma de aplicação é manual e se está ativo."				
		EndIf
	EndIf
EndIf

(cAliasAcordo)->(dbCloseArea())

RestArea(aAreaBkp)

Return lRetorno


//------------------------------------------------------------------------------
/*/{Protheus.doc} Ta034AMoed
	Atualiza Moeda

@since		21/01/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Ta034AMoed(oModel)

Local nItens 		:= 1
Local nTxCambDR	:= 0
Local cMoedaDR	:= oModel:GetModel("G3R_ITENS"):GetValue("G3R_MOEDA")
Local dDtEmiss	:= oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_EMISS")
Local nTxCambFin	:= 0

If oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_OPERAC") == "2"

	//Reembolso
	oModel:GetModel("G4E_ITENS"):SetValue("G4E_MOEDA",cMoedaDR)
	nTxCambFin := Tur034Conv(oModel:GetModel("G4E_ITENS"):GetValue("G4E_MOEDFO"),cMoedaDR)
	oModel:GetModel("G4E_ITENS"):SetValue("G4E_TXCAMB",nTxCambFin)

Else

	//Tarifa
	oModel:GetModel("G44_ITENS"):SetValue("G44_MOEDA",	cMoedaDR)
	oModel:GetModel("G44_ITENS"):SetValue("G44_MOEDFO",	cMoedaDR)
	nTxCambFin := Tur034Conv(oModel:GetModel("G44_ITENS"):GetValue("G44_MOEDFO"),cMoedaDR)
	oModel:GetModel("G44_ITENS"):SetValue("G44_TXCAMB",nTxCambFin)

	//Extras
	If !oModel:GetModel("G47_ITENS"):IsEmpty()
		For nItens := 1 To oModel:GetModel("G47_ITENS"):Length()
			oModel:GetModel("G47_ITENS"):GoLine(nItens)
			oModel:GetModel("G47_ITENS"):SetValue("G47_MOEDA",cMoedaDR)
			nTxCambFin := Tur034Conv(oModel:GetModel("G47_ITENS"):GetValue("G47_MOEDFO"),cMoedaDR)
			oModel:GetModel("G47_ITENS"):SetValue("G47_TXCAMB",nTxCambFin)
	
		Next nItens
	EndIf

	//Imposto
	For nItens := 1 To oModel:GetModel("G49_ITENS"):Length()
		oModel:GetModel("G49_ITENS"):GoLine(nItens)
		oModel:GetModel("G49_ITENS"):SetValue("G49_MOEDA",cMoedaDR)
	Next nItens

EndIf

//Taxas
If !oModel:GetModel("G46_ITENS"):IsEmpty()
	For nItens := 1 To oModel:GetModel("G46_ITENS"):Length()
		oModel:GetModel("G46_ITENS"):GoLine(nItens)
		oModel:GetModel("G46_ITENS"):SetValue("G46_MOEDA",cMoedaDR)
		nTxCambFin := Tur034Conv(oModel:GetModel("G46_ITENS"):GetValue("G46_MOEDFO"),cMoedaDR)
		oModel:GetModel("G46_ITENS"):SetValue("G46_TXCAMB",nTxCambFin)
	Next nItens
EndIf

Return


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34FeeC07
	Valida se existe Acordo de Origem para o repasse

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Static Function T34FeeC07(cAcordOrig,lValidacao)

Local lReturn      := .F.
Local oModel       := FwModelActive()
Local oModelAcFor  := oModel:GetModel('G48B_ITENS')
Local nItemAcordo  := 0
Local nValor       := 0

For nItemAcordo := 1 To 	oModelAcFor:Length()
	oModelAcFor:GoLine(nItemAcordo)
	If oModelAcFor:GetValue("G48_CODACD") == cAcordOrig .And. !oModelAcFor:IsDeleted() .And. oModelAcFor:GetValue("G48_STATUS") <> "3"
		nValor += oModelAcFor:GetValue("G48_VLACD")
		lReturn := .T.
		If lValidacao
			Exit
		EndIf
	EndIf
Next nItemAcordo

Return {lReturn,nValor}

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034WhLj
	Controla edicao da loja da entidade de adicional se compartilhada

@since		21/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur034WhLj(cAlModel)

Local lRetorno 	:= .T.
Local aArea    	:= GetArea()
Local oModel  	:= FwModelActive()
Local cCliente 	:= FwFldGet('G3Q_CLIENT')
Local cLoja    	:= FwFldGet('G3Q_LOJA')
Local cEntidade	:= oModel:GetModel(cAlModel+'_ITENS'):GetValue(cAlModel+"_TPENT")

// Validação da Loja: Verificar se a Entidade permite compartilhamento

If !IsInCallStack("Tur034InfA")
	dbSelectArea("G3F")
	G3F->(dbSetOrder(1))
	If G3F->(dbSeek(xFilial("G3F")+cCliente+cLoja+cEntidade))

		If G3F->G3F_COMPAR == "2"
			lRetorno:= .F.
		Endif

	RestArea(aArea)
	EndIf
EndIf

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} T034PosIni
	Preenche campo altomaticamente quando inclui uma linha

@since		21/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T034PosIni(cCampo)
Local xRet		:= ""
Local oModel	:= FwModelActive()
Default cCampo	:= ReadVar()
If FwFldGet("G3Q_OPERAC") <> "2"
	dbSelectArea("SA2")
	SA2->(dbSetOrder(1))
	If SA2->(dbSeek(xFilial("SA2")+FwFldGet("G3R_FORNEC")+AllTrim(FwFldGet("G3R_LOJA")) ))
		If FwFldGet("G3Q_TPSEG") $ "2" //Hotel
			If cCampo == "G3U_PAIS"
				xRet := AllTrim(Posicione("SYA",1,xFilial("SYA")+SA2->A2_PAIS,"SYA->YA_DESCR"))
			ElseIf cCampo == "G3U_CIDHOT"
				xRet := AllTrim(SA2->A2_MUN)
			Endif
		EndIf
	EndIf
Else
	xRet := &(ReadVar())
EndIf

Return xRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Tur34Ent
Carga dos campos virtuais da entidade adicional
@author rogerio.melonio
@since 01/02/2016
@version
/*/
//-------------------------------------------------------------------
Function Tur34Ent(oFieldModel,lCopy)
Local aLoad 	:= {}
Local aCampos 	:= {}
Local aArea		:= GetArea()
Local aAreaG4A	:= G4A->(GetArea())
Local cChaveG4A 	:= xFilial("G4A") + G3P->G3P_NUMID + G3Q->G3Q_IDITEM + G3Q->G3Q_NUMSEQ + G3Q->G3Q_CLIENT
Local nRecnG4A  	:= 0
Local cEntAdic	:= ""
Local cDescAdic	:= ""

dbSelectArea("G4A")
G4A->(dbSetOrder(1))
If G4A->(dbSeek(cChaveG4A))
	cEntAdic  := G4A->G4A_TPENT
	cDescAdic := Posicione("G3E",1,xFilial("G3E")+cEntAdic,"G3E->G3E_DESCR")
	nRecnG4A  := G4A->(Recno())
Endif

aAdd(aCampos,G3Q->G3Q_FILIAL )
aAdd(aCampos,G3Q->G3Q_NUMID	 )
aAdd(aCampos,G3Q->G3Q_IDITEM )
aAdd(aCampos,G3Q->G3Q_NUMSEQ )
aAdd(aCampos,cEntAdic		 )
aAdd(aCampos,cDescAdic		 )

Aadd(aLoad,aCampos)
Aadd(aLoad,nRecnG4A)

RestArea(aAreaG4A)
RestArea(aArea)

Return aLoad

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034Obg
	Controla a validação de campos obrigatorios
	conforme o cadastro de complemeto de cliente

@since		21/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tur034Obg()

Local lRetorno 	:= .T.
Local lCampo	:= .T.
Local aArea    	:= GetArea()
Local aAux		:= {}
Local oModel  	:= FwModelActive()
Local oMdlAux	:= Nil
Local ostruct	:= Nil
Local cCmpCli	:= FwFldGet('G3Q_CLICMP')
Local cCpsObrig := ""
Local ny		:= 0
Local nz		:= 0
Local cAliasObg := GetNextAlias()
Local nLinG3Q	:= oModel:GetModel("G3Q_ITENS"):GetLine()
Local nLinG3R	:= oModel:GetModel("G3R_ITENS"):GetLine()
Local nLinG3S	:= oModel:GetModel("G3S_ITENS"):GetLine()

BeginSql Alias cAliasObg

	SELECT
		G4Q_CAMPO, G4Q_ENTID
	FROM
		%table:G4Q% G4Q, %table:G4L% G4L
	WHERE
		G4Q.G4Q_FILIAL = %xFilial:G4Q%  AND G4Q.%NotDel% AND
		G4L.G4L_FILIAL = %xFilial:G4L%  AND G4L.%NotDel% AND
		G4L.G4L_CODIGO = %Exp:cCmpCli% AND
		G4Q.G4Q_CODIGO = G4L.G4L_CODIGO	 
EndSql

While (cAliasObg)->(!Eof())

	If (cAliasObg)->G4Q_ENTID == "1" //Item de Venda - G3Q
		oMdlAux := oModel:GetModel("G3Q_ITENS")
	ElseIf (cAliasObg)->G4Q_ENTID == "2" //Documento de Reserva - G3R
		oMdlAux := oModel:GetModel("G3R_ITENS")
	ElseIf (cAliasObg)->G4Q_ENTID == "3" //Passageiro - G3S
		oMdlAux := oModel:GetModel("G3S_ITENS")
	EndIf

	lCampo  := .T.
	oStruct := oMdlAux:GetStruct()
	aAux    := oStruct:GetFields()

	If aScan(aAux,{|x| AllTrim(x[3])== AllTrim((cAliasObg)->G4Q_CAMPO)}) > 0

		// alteração DE == "1" PARA != "2" referente PCDEF-93500
		// Para Servico Proprio (G3Q_OPERAC == 4) a ABA Passageiros deve ser preenchida
		// ficando de fora da obrigotoriedade apenas a entidade G3R
		If (cAliasObg)->G4Q_ENTID != "2"
			For nY:=1 To oMdlAux:Length()
				oMdlAux:Goline(nY)
				If !oMdlAux:IsDeleted()
					cCampo := oMdlAux:GetValue((cAliasObg)->G4Q_CAMPO)
					If Valtype(cCampo) == "N"
						If cCampo <= 0
							lCampo   := .F.
						EndIf
					ElseIf Valtype(cCampo) == "L"
						lCampo := .T.
					Else
						If Empty(cCampo)
							lCampo   := .F.
						EndIf
					EndIf
					If !lCampo
						cCpsObrig += (cAliasObg)->G4Q_CAMPO+", "
						lRetorno  := .F.
						Exit
					EndIf
				EndIf
			Next
		Else
			If oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_OPERAC") <> "4"
				For nz:=1 To oModel:GetModel("G3Q_ITENS"):Length()
					oModel:GetModel("G3Q_ITENS"):Goline(nZ)
					If !oModel:GetModel("G3Q_ITENS"):IsDeleted()
						For nY:=1 To oMdlAux:Length()
							oMdlAux:Goline(nY)
							If !oMdlAux:IsDeleted()
								cCampo := oMdlAux:GetValue((cAliasObg)->G4Q_CAMPO)
								If Valtype(cCampo) == "N"
									If cCampo <= 0
										lCampo   := .F.
									EndIf
								ElseIf Valtype(cCampo) == "L"
									lCampo := .T.
								Else
									If Empty(cCampo)
										lCampo   := .F.
									EndIf
								EndIf
								If !lCampo
									cCpsObrig += (cAliasObg)->G4Q_CAMPO+", "
									lRetorno  := .F.
									Exit
								EndIf
							EndIf
						Next
					EndIf
					If !lCampo
						Exit
					EndIf
				Next
			EndIf
		EndIf
	EndIf

	(cAliasObg)->(dbSkip())

EndDo

(cAliasObg)->(dbCloseArea())

If !lRetorno
	cCpsObrig := SubStr(cCpsObrig,1,Len(cCpsObrig)-2)
EndIf

RestArea(aArea)

oModel:GetModel("G3Q_ITENS"):GoLine(nLinG3Q)
oModel:GetModel("G3R_ITENS"):GoLine(nLinG3R)
oModel:GetModel("G3S_ITENS"):GoLine(nLinG3S)

Return({lRetorno,cCpsObrig})

//------------------------------------------------------------------------------
/*/{Protheus.doc} TA034StruM
	Monta a estrutura do model

@since		21/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function TA034StruM( oStrG3P ,oStrG3Q ,oStrG3R ,oStrG3S ,oStrG3T ,oStrG3U ,oStrG3V ,oStrG3W ,oStrG3X ,oStrG3Y ,oStrG3Z ,oStrG40 ,oStrG41 ,oStrG42 ,oStrG43 ,oStrG44 ,oStrG45 ,oStrG46 ,oStrG47 ,oStrG4A ,oStrG4B ,oStrG48A,oStrG48B,oStrG49 ,oStrG4E ,oStrG4CA,oStrG4CB,oStrEntid, oStrG4D, oStrG9KA, oStrG9KB  )

Local xAux    := Nil

// G3P - CABECALHO
If ValType( oStrG3P ) == "O"
	// Propriedades 
	oStrG3P:SetProperty('G3P_DTINI'	, MODEL_FIELD_OBRIGAT, nSegmento == SEG_EVENTO .And. !IsInCallStack('TURA048'))
	oStrG3P:SetProperty('G3P_DTFIM'	, MODEL_FIELD_OBRIGAT, nSegmento == SEG_EVENTO .And. !IsInCallStack('TURA048'))
	oStrG3P:SetProperty('G3P_DESTIN', MODEL_FIELD_OBRIGAT, nSegmento == SEG_EVENTO )
	oStrG3P:SetProperty('G3P_CLIENT', MODEL_FIELD_VALID	 , {|| Tura34VlCli("G3P")})
	oStrG3P:SetProperty('G3P_LOJA'	, MODEL_FIELD_VALID	 , {|| Tura34VlCli("G3P")})
	oStrG3P:SetProperty('G3P_AGENT'	, MODEL_FIELD_INIT	 , {|| aDadosUsr[2]})
	oStrG3P:SetProperty('G3P_NOMEAG', MODEL_FIELD_INIT	 , {|| aDadosUsr[4]})
	oStrG3P:SetProperty('G3P_CLIENT', MODEL_FIELD_WHEN	 , {|| Tura34When()})
	oStrG3P:SetProperty('G3P_LOJA'	, MODEL_FIELD_WHEN	 , {|| Tura34When()})
	oStrG3P:SetProperty('G3P_UNINEG', MODEL_FIELD_WHEN	 , {|| lWhenUnid})

	// Gatilhos
	xAux := FwStruTrigger( 'G3P_CLIENT', 'G3P_RAZAO', 'T034AtuCab()', .F. )
	oStrG3P:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3P_LOJA', 'G3P_RAZAO', 'T034AtuCab()', .F. )
	oStrG3P:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3P_UNINEG', 'G3P_NOMEUN', 'AllTrim(Posicione("ADK",1,xFilial("ADK")+FwFldGet("G3P_UNINEG"), "ADK->ADK_NOME"))', .F. )
	oStrG3P:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G3Q - ITEM DE VENDA
If ValType( oStrG3Q ) == "O"
	//Adiciona campo de legenda no item de venda
	oStrG3Q:AddField("",STR0117,"G3Q_LEGENDA","C",15,0,Nil,Nil,Nil,Nil,{|oModel| T034Legend(oModel) },Nil,Nil,.T.) //"Legenda"

	// Propriedades
	oStrG3Q:SetProperty('G3Q_PRECAG', MODEL_FIELD_OBRIGAT, .F.) 
	oStrG3Q:SetProperty('G3Q_PRCBAS', MODEL_FIELD_OBRIGAT, .F.)  //91712
	oStrG3Q:SetProperty('G3Q_PRECAG', MODEL_FIELD_VALID	 , {|| Tura34VldIV('G3Q_PRECAG')})
	oStrG3Q:SetProperty('G3Q_OPERAC', MODEL_FIELD_VALID	 , {|| Tura34VldIV('G3Q_OPERAC')})
	oStrG3Q:SetProperty('G3Q_TPDOC'	, MODEL_FIELD_VALID	 , {|| Tura34VldIV('G3Q_TPDOC')})
	oStrG3Q:SetProperty('G3Q_DOCORI', MODEL_FIELD_VALID	 , {|| Tura34VldIV('G3Q_DOCORI')})
	oStrG3Q:SetProperty('G3Q_TPSEG'	, MODEL_FIELD_VALID	 , {|| Tura34ChgFld()})
	oStrG3Q:SetProperty('G3Q_DOC'	, MODEL_FIELD_VALID	 , {|| Tura34VldIV('G3Q_DOC')})
	oStrG3Q:SetProperty('G3Q_CLIENT', MODEL_FIELD_VALID	 , {|| Tura34VlCli("G3Q")})
	oStrG3Q:SetProperty('G3Q_LOJA'	, MODEL_FIELD_VALID	 , {|| Tura34VlCli("G3Q")})
	oStrG3Q:SetProperty('G3Q_DESPOP', MODEL_FIELD_VALID	 , {|| Tura34VldIV('G3Q_DESPOP')})
	oStrG3Q:SetProperty('G3Q_NUMSEQ', MODEL_FIELD_INIT	 , {|| "01"})
	oStrG3Q:SetProperty('G3Q_DESCAN', MODEL_FIELD_INIT	 , {|| Posicione("G5U", 1, xFilial("G5U")+G3Q->G3Q_MOTCAN, "G5U->G5U_DESCR")})
	oStrG3Q:SetProperty('G3Q_CONJUG', MODEL_FIELD_WHEN	 , {|| IsInCallStack("RunTrigger") .Or. FwFldGet("G3Q_OPERAC") $ "1|3" .And. FwFldGet("G3Q_TPDOC") $ "2|3|7|8"})
	oStrG3Q:SetProperty('G3Q_PRCBAS', MODEL_FIELD_WHEN	 , {|| IsInCallStack("RunTrigger") .Or. FwFldGet("G3Q_OPERAC") == "4"})

	// Gatilhos
	xAux := FwStruTrigger( 'G3Q_OPERAC', 'G3Q_OPERAC', 'Tura34Trig("G3Q_OPERAC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_OPERAC', 'G3Q_DESTIN', 'FwFldGet("G3P_DESTIN")', .F.,''/*<cAlias>*/,0/*[nOrdem]*/,''/*[cChave]*/,'FwFldGet("G3P_DESTIN")$"1/2"'/*[ cCondic ]*/ ) 
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_OPERAC', 'G3Q_DESTIN', '', .F.,''/*<cAlias>*/,0/*[nOrdem]*/,''/*[cChave]*/,'!FwFldGet("G3P_DESTIN")$"1/2"'/*[ cCondic ]*/ ) 
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_OPERAC', 'G3Q_DOC', 'Tura34Trig("G3Q_DOC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_OPERAC', 'G3Q_PROD', 'Space(TamSx3("G3Q_PROD")[1])', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_OPERAC', 'G3Q_DESPRD', ' ', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_OPERAC', 'G3Q_GRPPRD', ' ', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_OPERAC', 'G3Q_DESGRP', ' ', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_OPERAC', 'G3Q_TPSEG', ' ', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_OPERAC', 'G3Q_DESSEG', ' ', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPDOC', 'G3Q_DOC', 'Tura34Trig("G3Q_DOC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPDOC', 'G3Q_DESPRD', ' ', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPDOC', 'G3Q_PROD', 'Space(TamSx3("G3Q_PROD")[1])', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPDOC', 'G3Q_GRPPRD', ' ', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPDOC', 'G3Q_DESGRP', ' ', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPDOC', 'G3Q_TPSEG', ' ', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPDOC', 'G3Q_DESSEG', ' ', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPDOC', 'G3Q_TPDOC', 'Tura34Zero()' , .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPDOC', 'G3Q_TPDOC', 'Tura34Trig("G3Q_ITENS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_DOCORI', 'G3Q_DOCORI', 'Tura34Trig("G3Q_DOCORI")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_DOC', 'G3Q_DOC', 'Tura34Trig("G3Q_ITENS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_CONJUG', 'G3Q_CONJUG', 'Tura34Trig("G3Q_ITENS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_DESPOP', 'G3Q_DESPOP', 'Tura34Trig("G3Q_ITENS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_DESPOP', 'G3Q_FORMPG', 'Space(TamSX3("G3Q_FORMPG")[1])', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_DESPOP', 'G3Q_DESCFP', 'Space(TamSX3("G3Q_DESCFP")[1])', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_EMISS', 'G3Q_EMISS', 'Tura34Trig("G3Q_ITENS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_EMISS', 'G3Q_EMISS', 'Tura34Trig("G3Q_EMISS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPEMIS', 'G3Q_TPEMIS', 'Tura34Trig("G3Q_ITENS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_CLIENT', 'G3Q_NOME', 'T034CliIV()', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_LOJA', 'G3Q_NOME', 'T034CliIV()', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_PROD', 'G3Q_DESPRD', 'Posicione("SB1",1,xFilial("SB1")+M->G3Q_PROD,"SB1->B1_DESC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_PROD', 'G3Q_GRPPRD', 'Posicione("SB1",1,xFilial("SB1")+M->G3Q_PROD,"SB1->B1_GRUPO")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_PROD', 'G3Q_FORMPG', 'Space(TamSX3("G3Q_FORMPG")[1])', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_PROD', 'G3Q_DESCFP', 'Space(TamSX3("G3Q_DESCFP")[1])', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_PROD', 'G3Q_PROD', 'Tura34Trig("G3Q_PROD")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_PROD', 'G3Q_PROD', 'Tura34Trig("G3Q_ITENS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_GRPPRD', 'G3Q_DESGRP', 'Posicione("SBM",1,xFilial("SBM")+M->G3Q_GRPPRD,"SBM->BM_DESC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_GRPPRD', 'G3Q_TPSEG', 'Posicione("SBM",1,xFilial("SBM")+M->G3Q_GRPPRD,"SBM->BM_TPSEGP")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_GRPPRD', 'G3Q_DESSEG', 'Posicione("SX5",1,xFilial("SX5")+"GL"+Posicione("SBM",1,xFilial("SBM")+M->G3Q_GRPPRD,"SBM->BM_TPSEGP"),"SX5->X5_DESCRI")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_GRPPRD', 'G3Q_EXIGCO', 'Posicione("SBM",1,xFilial("SBM")+M->G3Q_GRPPRD,"SBM->BM_CONC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TPSEG', 'G3Q_TPSEG', 'Tura34Trig("G3Q_TPSEG")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_DESTIN', 'G3Q_FORMPG', 'Space(TamSX3("G3Q_FORMPG")[1])', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_DESTIN', 'G3Q_DESCFP', 'Space(TamSX3("G3Q_DESCFP")[1])', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_DESTIN', 'G3Q_DESTIN', 'Tura34Trig("G3Q_ITENS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_FORMPG', 'G3Q_DESCFP', 'Posicione("G3N",1,xFilial("G3N")+FwFldGet("G3Q_FORMPG"),"G3N->G3N_DESCR")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_MOEDCL', 'G3Q_MOEDCL', 'Tura34Trig("G3Q_MOEDCL")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TXCAMB', 'G3Q_TXCAMB', 'Tura34Trig("G3Q_TXCAMB")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_SOLIC', 'G3Q_SOLIC', 'Tura34Trig("G3Q_SOLIC", "G4C_SOLIC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_SOLIC', 'G3Q_NOMESO', 'Posicione("SU5",1,xFilial("SU5")+FwFldGet("G3Q_SOLIC"),"SU5->U5_CONTAT" )', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TARIFA', 'G3Q_PRCBAS', 'Tura34Trig("","G3Q_PRCBAS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_MARKUP', 'G3Q_PRCBAS', 'Tura34Trig("","G3Q_PRCBAS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_MARKUP', 'G3Q_TOTREC', 'Tura34Trig("","G3Q_TOTREC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_PRCBAS', 'G3Q_VLRSER', 'T34VlrSer(,1)', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TAXA', 'G3Q_VLRSER', 'T34VlrSer(,1)', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_EXTRA', 'G3Q_VLRSER', 'T34VlrSer(,1)', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TAXADU', 'G3Q_TOTREC', 'Tura34Trig("","G3Q_TOTREC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TAXADU', 'G3Q_TAXADU', 'Tura34Trig("G3Q_TAXADU")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TAXADU', 'G3Q_VLRSER', 'T34VlrSer(,1)', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_VLRSER', 'G3Q_PRECAG', 'Tura34Trig("","G3Q_PRECAG")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_DESC', 'G3Q_PRECAG', 'Tura34Trig("","G3Q_PRECAG")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_DESC', 'G3Q_TOTREC', 'Tura34Trig("","G3Q_TOTREC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TAXAAG', 'G3Q_TOTREC', 'Tura34Trig("","G3Q_TOTREC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_FEE', 'G3Q_TOTREC', 'Tura34Trig("","G3Q_TOTREC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_REPASS', 'G3Q_TOTREC', 'Tura34Trig("","G3Q_TOTREC")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_PRECAG', 'G3Q_VLFIM', 'T34VlrFim(,1)', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_TAXAAG', 'G3Q_VLFIM', 'T34VlrFim(,1)', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_FEE', 'G3Q_VLFIM', 'T34VlrFim(,1)', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_REPASS', 'G3Q_VLFIM', 'T34VlrFim(,1)', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_FORMPG', 'G3Q_FORMPG', 'Tura34Trig("G3Q_FORMPG")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Q_CONJUG', 'G3R_CONJUG', 'Tura34Trig("G3Q_ITENS")', .F. )
	oStrG3Q:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G3R - DOCUMENTO DE RESERVA
If ValType( oStrG3R ) == "O"
	// Propriedades
	If IsInCallStack('TURA040') .Or. (IsBlind() .And. (FwIsInCallStack('FwMyTestRunner') .Or. FwIsInCallStack('CAUNITTEST')))
		oStrG3R:SetProperty('*'         , MODEL_FIELD_OBRIGAT, .F.)
	Else
		oStrG3R:SetProperty('G3R_FORNEC', MODEL_FIELD_OBRIGAT, .F.)
		oStrG3R:SetProperty('G3R_LOJA'	, MODEL_FIELD_OBRIGAT, .F.)
		oStrG3R:SetProperty('G3R_AGRESE', MODEL_FIELD_OBRIGAT, .F.)
		oStrG3R:SetProperty('G3R_POSTOR', MODEL_FIELD_OBRIGAT, .T.)
	EndIf
	oStrG3R:SetProperty('G3R_FORNEC', MODEL_FIELD_VALID  , {|| Tura34VldIV('G3R_FORNEC')})
	oStrG3R:SetProperty('G3R_LOJA'	, MODEL_FIELD_VALID  , {|| Tura34VldIV('G3R_LOJA')})
	oStrG3R:SetProperty('G3R_FORREP', MODEL_FIELD_VALID  , {|| Tura34VldIV('G3R_FORREP')})
	oStrG3R:SetProperty('G3R_LOJREP', MODEL_FIELD_VALID  , {|| Tura34VldIV('G3R_LOJREP')})
	oStrG3R:SetProperty('G3R_POSTOR', MODEL_FIELD_VALID  , {|| Tura34VldIV('G3R_POSTOR')})
	oStrG3R:SetProperty('G3R_DETPAX', MODEL_FIELD_VALID  , {|| Tura34VldIV('G3R_DETPAX')})
	oStrG3R:SetProperty("G3R_TAXA"	, MODEL_FIELD_VALID  , {|| .T.})
	oStrG3R:SetProperty('G3R_ACERTO', MODEL_FIELD_INIT   , {|| "2"})
	oStrG3R:SetProperty('G3R_DTINC'	, MODEL_FIELD_INIT   , {|| dDataBase})
	oStrG3R:SetProperty('G3R_DETPAX', MODEL_FIELD_INIT   , {|| "1"})
	oStrG3R:SetProperty('G3R_STATUS', MODEL_FIELD_INIT   , {|| "1"})
	oStrG3R:SetProperty('G3R_NOMAE' , MODEL_FIELD_INIT   , {|| T034DESCRI("G3R_NOMAE")})
	oStrG3R:SetProperty('G3R_NOMAR' , MODEL_FIELD_INIT   , {|| T034DESCRI("G3R_NOMAR")})
	oStrG3R:SetProperty('G3R_QTDPAX', MODEL_FIELD_WHEN   , {|| FwFldGet("G3R_DETPAX") == "2"})

	// Gatilhos
	xAux := FwStruTrigger( 'G3R_FORNEC', 'G3R_FORNEC', 'Tura34Trig("G3R_FORNEC")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_LOJA', 'G3R_LOJA', 'Tura34Trig("G3R_LOJA")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_FORREP' , 'G3R_NOMREP', 'Posicione("SA2",1,xFilial("SA2")+FwFldGet("G3R_FORREP")+FwFldGet("G3R_LOJREP"),"SA2->A2_NOME")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G3R_LOJREP' , 'G3R_NOMREP', 'Posicione("SA2",1,xFilial("SA2")+FwFldGet("G3R_FORREP")+FwFldGet("G3R_LOJREP"),"SA2->A2_NOME")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G3R_LOJREP' , 'G3R_NOMREP', 'T34AjustAc("G3R_LOJREP")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G3R_FORREP' , 'G3R_NOMREP', 'T34AjustAc("G3R_FORREP")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_MOEDA'  , 'G3R_MOEDA', 'Tura34Trig("G3R_MOEDA")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_TXCAMB'  , 'G3R_TXCAMB', 'Tura34Trig("G3R_TXCAMB")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_TARIFA', 'G3R_TARIFA', 'Tura34Trig("G3R_TARIFA")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_TAXA', 'G3R_TAXA', 'Tura34Trig("G3R_TAXA")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_EXTRAS', 'G3R_EXTRAS', 'Tura34Trig("G3R_EXTRAS")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_VLRIMP', 'G3R_VLRIMP', 'Tura34Trig("G3R_VLRIMP")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_TXREE', 'G3R_TXREE', 'Tura34Trig("G3R_TXREE")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_TXFORN', 'G3R_TOTREC', 'Tura34Trig("","G3R_TOTREC")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_VLCOMI', 'G3R_TOTREC', 'Tura34Trig("","G3R_TOTREC")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_VLINCE', 'G3R_TOTREC', 'Tura34Trig("","G3R_TOTREC")', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_TARIFA', 'G3R_VLRSER', 'T34VlrSer(,2)', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G3R_TAXA', 'G3R_VLRSER', 'T34VlrSer(,2)', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G3R_TXREE', 'G3R_VLRSER', 'T34VlrSer(,2)', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G3R_EXTRAS', 'G3R_VLRSER', 'T34VlrSer(,2)', .F. ) 
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G3R_TAXADU', 'G3R_VLRSER', 'T34VlrSer(,2)', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_VLRSER', 'G3R_VLFIM', 'T34VlrFim(,2)', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_TAXADU', 'G3R_VLFIM', 'T34VlrFim(,2)', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_TOTREC', 'G3R_VLFIM', 'T34VlrFim(,2)', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3R_AGRESE', 'G3R_NOMAR', 'AllTrim(Posicione("G3H",1,xFilial("G3H")+FwFldGet("G3R_AGRESE"),"G3H->G3H_NOMEAG"))', .F. )
	oStrG3R:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G3S - PASSAGEIRO
If ValType( oStrG3S ) == "O"
	// Propriedades
	oStrG3S:SetProperty('G3S_PRINOM', MODEL_FIELD_VALID, {|| Tura34ChNo('G3S_PRINOM')})
	oStrG3S:SetProperty('G3S_ULTNOM', MODEL_FIELD_VALID, {|| Tura34ChNo('G3S_ULTNOM')})
	oStrG3S:SetProperty('G3S_NOME'	, MODEL_FIELD_VALID, {|| Tura34ChNo('G3S_NOME')})
	oStrG3S:SetProperty('G3S_NOMINV', MODEL_FIELD_VALID, {|| Tura34ChNo('G3S_NOMINV')})

	// Gatilhos
	xAux := FwStruTrigger( 'G3S_CONTAT', 'G3S_PRINOM', 'Tura34Trig("G3S_CONTAT","G3S_PRINOM")', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_CONTAT', 'G3S_ULTNOM', 'Tura34Trig("G3S_CONTAT","G3S_ULTNOM")', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_CONTAT', 'G3S_NOME', 'Tura34Trig("G3S_CONTAT","G3S_NOME")', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_CONTAT', 'G3S_NOMINV', 'AllTrim(FwFldGet("G3S_ULTNOM"))+" | "+AllTrim(FwFldGet("G3S_PRINOM"))', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_CONTAT', 'G3S_SEXO', 'Tura34Trig("G3S_CONTAT","G3S_SEXO")', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_CONTAT', 'G3S_DTNASC', 'Tura34Trig("G3S_CONTAT","G3S_DTNASC")', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_CONTAT', 'G3S_CPF', 'Tura34Trig("G3S_CONTAT","G3S_CPF")', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_CONTAT', 'G3S_RG', 'Tura34Trig("G3S_CONTAT","G3S_RG")', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_CONTAT', 'G3S_EMAIL', 'Tura34Trig("G3S_CONTAT","G3S_EMAIL")', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_PRINOM', 'G3S_NOME', 'AllTrim(FwFldGet("G3S_PRINOM"))+" "+AllTrim(FwFldGet("G3S_ULTNOM"))', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_PRINOM', 'G3S_NOMINV', 'AllTrim(FwFldGet("G3S_ULTNOM"))+" | "+AllTrim(FwFldGet("G3S_PRINOM"))', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_PRINOM', 'G3S_PRINOM', 'Tur034InfA()', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_ULTNOM', 'G3S_NOME', 'AllTrim(FwFldGet("G3S_PRINOM"))+" "+AllTrim(FwFldGet("G3S_ULTNOM"))', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3S_ULTNOM', 'G3S_NOMINV', 'AllTrim(FwFldGet("G3S_ULTNOM"))+" | "+AllTrim(FwFldGet("G3S_PRINOM"))', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G3S_NOMINV', 'G3S_NOMINV', 'Tura34Trig("G3S_NOMINV","G3S_NOMINV")', .F. )
	oStrG3S:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G3T - AEREO
If ValType( oStrG3T ) == "O"
	// Propriedades
	oStrG3T:SetProperty('G3T_IDINTE', MODEL_FIELD_OBRIGAT, .F.)	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG3T:SetProperty('G3T_CODPAX', MODEL_FIELD_VALID  , {|| TURA34Passag(3)})	// Valida Passageiro
	oStrG3T:SetProperty('G3T_IDINTE', MODEL_FIELD_VALID  , {|| Tura34VldIV('G3T_IDINTE')})
	oStrG3T:SetProperty('G3T_CODFOR', MODEL_FIELD_VALID  , {|| Tura34VldIV('G3T_CODFOR')})
	oStrG3T:SetProperty('G3T_LOJAF'	, MODEL_FIELD_VALID  , {|| Tura34VldIV('G3T_LOJAF')})
	oStrG3T:SetProperty('G3T_DTSAID', MODEL_FIELD_VALID  , {|| Empty(FwFldGet("G3T_DTCHEG")) .Or. FwFldGet("G3T_DTSAID") <= FwFldGet("G3T_DTCHEG")})	//Valida Data Inicio e Data Fim
	oStrG3T:SetProperty('G3T_DTCHEG', MODEL_FIELD_VALID  , {|| Empty(FwFldGet("G3T_DTSAID")) .Or. FwFldGet("G3T_DTSAID") <= FwFldGet("G3T_DTCHEG")})	//Valida Data Inicio e Data Fim
	oStrG3T:SetProperty('G3T_HRINI'	, MODEL_FIELD_VALID  , {|| Tura34VTime('G3T_HRINI')})	//Valida Hora Inicio e Hora Fim
	oStrG3T:SetProperty('G3T_HRFIM'	, MODEL_FIELD_VALID  , {|| Tura34VTime('G3T_HRFIM')})	//Valida Hora Inicio e Hora Fim

	// Gatilhos
	xAux := FwStruTrigger( 'G3T_CODPAX', 'G3T_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG3T:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G3T_CODFOR', 'G3T_CODFOR', 'Tura34Trig("G3T_CODFOR")', .F. ) //Validação ja posiciona na loja
	oStrG3T:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3T_LOJAF', 'G3T_LOJAF', 'Tura34Trig("G3T_LOJAF")', .F. )
	oStrG3T:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3T_LOJAF', 'G3T_CLASRV', ' ', .F. )
	oStrG3T:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3T_LOJAF', 'G3T_TPCABI', ' ', .F. )
	oStrG3T:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3T_CLASRV', 'G3T_TPCABI', 'Posicione("G3C",2,xFilial("G3C")+FwFldGet("G3T_CODFOR")+FwFldGet("G3T_LOJAF")+FwFldGet("G3T_CLASRV"),"G3C->G3C_DESCR" )', .F. )
	oStrG3T:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	If !IsBlind() .And. IsInCallStack('TURA034') 	
		xAux := FwStruTrigger( 'G3T_CODPAX', 'G3T_CODPAX', 'T34TrSeg1()', .F. )
		oStrG3T:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])	
	EndIf
EndIF

//G3U - HOTEL
If ValType( oStrG3U ) == "O"
	// Propriedades
	oStrG3U:SetProperty('G3U_IDINTE', MODEL_FIELD_OBRIGAT, .F.)	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG3U:SetProperty('G3U_CODPAX', MODEL_FIELD_VALID  , {|| TURA34Passag(3)})	// Valida Passageiro
	oStrG3U:SetProperty('G3U_DTINI'	, MODEL_FIELD_VALID  , {|| Empty(FwFldGet("G3U_DTFIM")) .Or. FwFldGet("G3U_DTINI") <= FwFldGet("G3U_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3U:SetProperty('G3U_DTFIM'	, MODEL_FIELD_VALID  , {|| Empty(FwFldGet("G3U_DTINI")) .Or. FwFldGet("G3U_DTINI") <= FwFldGet("G3U_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3U:SetProperty('G3U_HRINI'	, MODEL_FIELD_VALID  , {|| Tura34VTime('G3U_HRINI')})	// Valida Hora Inicio e Hora Fim
	oStrG3U:SetProperty('G3U_HRFIM'	, MODEL_FIELD_VALID  , {|| Tura34VTime('G3U_HRFIM')})	// Valida Hora Inicio e Hora Fim
	oStrG3U:SetProperty('G3U_QTDDIA', MODEL_FIELD_VALID  , {|| Empty(FwFldGet("G3U_DTFIM")) .Or. ;
															   Empty(FwFldGet("G3U_DTINI")) .Or. ;
															   (FwFldGet("G3U_QTDDIA") > 0  .And.;
															    (FwFldGet("G3U_QTDDIA") >= (FwFldGet("G3U_DTFIM") - FwFldGet("G3U_DTINI") - 1) .And. ;
																 FwFldGet("G3U_QTDDIA") <= (FwFldGet("G3U_DTFIM") - FwFldGet("G3U_DTINI") + 1)))})	// Valida numero de diarias
	oStrG3U:SetProperty('G3U_PAIS'	, MODEL_FIELD_INIT   , {|| If(Type(FwFldGet("G3Q_TPSEG")) <> "U" .And. Type(FwFldGet("G3Q_OPERAC")) <> "U", If(FwFldGet("G3Q_TPSEG") $ "2" .AND. FwFldGet("G3Q_OPERAC") <> "2", T034PosIni('G3U_PAIS')  , ''), "")})
	oStrG3U:SetProperty('G3U_CIDHOT', MODEL_FIELD_INIT   , {|| If(Type(FwFldGet("G3Q_TPSEG")) <> "U" .And. Type(FwFldGet("G3Q_OPERAC")) <> "U", If(FwFldGet("G3Q_TPSEG") $ "2" .AND. FwFldGet("G3Q_OPERAC") <> "2", T034PosIni('G3U_CIDHOT'), ''), "")})

	// Gatilhos
	xAux := FwStruTrigger( 'G3U_CODPAX', 'G3U_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG3U:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3U_CODPAX', 'G3U_CODPAX', 'Tura34Trig("G3U_CODPAX")', .F. )
	oStrG3U:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3U_DTINI', 'G3U_QTDDIA', 'Iif(FwFldGet("G3U_DTFIM") == FwFldGet("G3U_DTINI"),1,FwFldGet("G3U_DTFIM") - FwFldGet("G3U_DTINI"))', .F. )
	oStrG3U:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3U_DTFIM', 'G3U_QTDDIA', 'Iif(FwFldGet("G3U_DTFIM") == FwFldGet("G3U_DTINI"),1,FwFldGet("G3U_DTFIM") - FwFldGet("G3U_DTINI"))', .F. )
	oStrG3U:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3U_QTDDIA', 'G3U_QTDDIA', 'Tura34Trig("G3U_QTDDIA")', .F. )
	oStrG3U:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3U_QTDPRD', 'G3U_QTDPRD', 'Tura34Trig("G3U_QTDPRD")', .F. )
	oStrG3U:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G3V - CARRO
If ValType( oStrG3V ) == "O"
	// Propriedades
	oStrG3V:SetProperty('G3V_IDINTE', MODEL_FIELD_OBRIGAT, .F.)	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG3V:SetProperty('G3V_CODPAX', MODEL_FIELD_VALID	 ,{|| TURA34Passag(3)})	// Valida Passageiro
	oStrG3V:SetProperty('G3V_QTDDIA', MODEL_FIELD_VALID	 ,{|| Empty(FwFldGet("G3V_DTFIM")) .Or. ;
															  Empty(FwFldGet("G3V_DTINI")) .Or. ;
															  (FwFldGet("G3V_QTDDIA") > 0  .And.;
															   (FwFldGet("G3V_QTDDIA") >= (FwFldGet("G3V_DTFIM") - FwFldGet("G3V_DTINI") - 1) .And. ;
															    FwFldGet("G3V_QTDDIA") <= (FwFldGet("G3V_DTFIM") - FwFldGet("G3V_DTINI") + 1)))})	// Valida numero de diarias
	oStrG3V:SetProperty('G3V_DTINI' , MODEL_FIELD_VALID  , {|| Empty(FwFldGet("G3V_DTFIM")) .Or. FwFldGet("G3V_DTINI") <= FwFldGet("G3V_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3V:SetProperty('G3V_DTFIM' , MODEL_FIELD_VALID  , {|| Empty(FwFldGet("G3V_DTINI")) .Or. FwFldGet("G3V_DTINI") <= FwFldGet("G3V_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3V:SetProperty('G3V_HRINI' , MODEL_FIELD_VALID  , {|| Tura34VTime('G3V_HRINI')})	// Valida Hora Inicio e Hora Fim
	oStrG3V:SetProperty('G3V_HRFIM' , MODEL_FIELD_VALID  , {|| Tura34VTime('G3V_HRFIM')})	// Valida Hora Inicio e Hora Fim

	// Gatilhos
	xAux := FwStruTrigger( 'G3V_CODPAX', 'G3V_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG3V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3V_CATAUT', 'G3V_GRPAUT', 'AllTrim(FwFldGet("G3V_CATAUT"))+AllTrim(FwFldGet("G3V_TPAUT"))+AllTrim(FwFldGet("G3V_TRADIR"))+AllTrim(FwFldGet("G3V_COMBAR"))', .F. )
	oStrG3V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3V_TPAUT', 'G3V_GRPAUT', 'AllTrim(FwFldGet("G3V_CATAUT"))+AllTrim(FwFldGet("G3V_TPAUT"))+AllTrim(FwFldGet("G3V_TRADIR"))+AllTrim(FwFldGet("G3V_COMBAR"))', .F. )
	oStrG3V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3V_TRADIR', 'G3V_GRPAUT', 'AllTrim(FwFldGet("G3V_CATAUT"))+AllTrim(FwFldGet("G3V_TPAUT"))+AllTrim(FwFldGet("G3V_TRADIR"))+AllTrim(FwFldGet("G3V_COMBAR"))', .F. )
	oStrG3V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3V_COMBAR', 'G3V_GRPAUT', 'AllTrim(FwFldGet("G3V_CATAUT"))+AllTrim(FwFldGet("G3V_TPAUT"))+AllTrim(FwFldGet("G3V_TRADIR"))+AllTrim(FwFldGet("G3V_COMBAR"))', .F. )
	oStrG3V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3V_DTINI', 'G3V_QTDDIA', 'IIf(FwFldGet("G3V_DTFIM") == FwFldGet("G3V_DTINI"),1,FwFldGet("G3V_DTFIM") - FwFldGet("G3V_DTINI"))', .F. )
	oStrG3V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3V_DTFIM', 'G3V_QTDDIA', 'IIf(FwFldGet("G3V_DTFIM") == FwFldGet("G3V_DTINI"),1,FwFldGet("G3V_DTFIM") - FwFldGet("G3V_DTINI"))', .F. )
	oStrG3V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3V_QTDDIA', 'G3V_QTDDIA', 'Tura34Trig("G3V_QTDDIA")', .F. )
	oStrG3V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3V_QTDPRD', 'G3V_QTDPRD', 'Tura34Trig("G3V_QTDPRD")', .F. )
	oStrG3V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G3W - RODOVIARIO
If ValType( oStrG3W ) == "O"
	// Propriedades 
	oStrG3W:SetProperty('G3W_IDINTE', MODEL_FIELD_OBRIGAT, .F.)	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG3W:SetProperty('G3W_CODPAX', MODEL_FIELD_VALID	 , {|| TURA34Passag(3)})	// Valida Passageiro
	oStrG3W:SetProperty('G3W_DTINI'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G3W_DTFIM")) .Or. FwFldGet("G3W_DTINI") <= FwFldGet("G3W_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3W:SetProperty('G3W_DTFIM'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G3W_DTINI")) .Or. FwFldGet("G3W_DTINI") <= FwFldGet("G3W_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3W:SetProperty('G3W_HRINI'	, MODEL_FIELD_VALID	 , {|| Tura34VTime('G3W_HRINI')})	// Valida Hora Inicio e Hora Fim
	oStrG3W:SetProperty('G3W_HRFIM'	, MODEL_FIELD_VALID	 , {|| Tura34VTime('G3W_HRFIM')})	// Valida Hora Inicio e Hora Fim
	oStrG3W:SetProperty('G3W_CIDTRC', MODEL_FIELD_INIT   , {|| AllTrim(Posicione("G5S", 1, xFilial("G5S") + Posicione("G8N", 1, xFilial("G8N") + G3W->G3W_TRECHO, "G8N_CIDTRC"), "G5S_CIDADE"))})	// alteração referente defeito PCDEF-104784

	// Gatilhos
	xAux := FwStruTrigger( 'G3W_CODPAX', 'G3W_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG3W:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger('G3W_TRECHO', 'G3W_CIDTRC', 'AllTrim(Posicione("G5S", 1, xFilial("G5S") + Posicione("G8N", 1, xFilial("G8N") + M->G3W_TRECHO, "G8N_CIDTRC"), "G5S_CIDADE"))', .F.)
	oStrG3W:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G3X - TREM
If ValType( oStrG3X ) == "O"
	// Propriedades 
	oStrG3X:SetProperty('G3X_IDINTE', MODEL_FIELD_OBRIGAT, .F.)	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG3X:SetProperty('G3X_CODPAX', MODEL_FIELD_VALID	 , {|| TURA34Passag(3)})	// Valida Passageiro
	oStrG3X:SetProperty('G3X_DTINI'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G3X_DTFIM")) .Or. FwFldGet("G3X_DTINI") <= FwFldGet("G3X_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3X:SetProperty('G3X_DTFIM'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G3X_DTINI")) .Or. FwFldGet("G3X_DTINI") <= FwFldGet("G3X_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3X:SetProperty('G3X_HRINI'	, MODEL_FIELD_VALID	 , {|| Tura34VTime('G3X_HRINI')})	// Valida Hora Inicio e Hora Fim
	oStrG3X:SetProperty('G3X_HRFIM'	, MODEL_FIELD_VALID	 , {|| Tura34VTime('G3X_HRFIM')})	// Valida Hora Inicio e Hora Fim

	// Gatilhos
	xAux := FwStruTrigger( 'G3X_CODPAX', 'G3X_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG3X:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G3Y - CRUZEIRO
If ValType( oStrG3Y ) == "O"
	// Propriedades	
	oStrG3Y:SetProperty('G3Y_IDINTE', MODEL_FIELD_OBRIGAT, .F.)	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG3Y:SetProperty('G3Y_CODPAX', MODEL_FIELD_VALID  , {|| TURA34Passag(3)})	// Valida Passageiro
	oStrG3Y:SetProperty('G3Y_DTINI'	, MODEL_FIELD_VALID  , {|| Empty(FwFldGet("G3Y_DTFIM")) .Or. FwFldGet("G3Y_DTINI") <= FwFldGet("G3Y_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3Y:SetProperty('G3Y_DTFIM'	, MODEL_FIELD_VALID  , {|| Empty(FwFldGet("G3Y_DTINI")) .Or. FwFldGet("G3Y_DTINI") <= FwFldGet("G3Y_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3Y:SetProperty('G3Y_HRINI'	, MODEL_FIELD_VALID  , {|| Tura34VTime('G3Y_HRINI')})	// Valida Hora Inicio e Hora Fim
	oStrG3Y:SetProperty('G3Y_HRFIM'	, MODEL_FIELD_VALID  , {|| Tura34VTime('G3Y_HRFIM')})	// Valida Hora Inicio e Hora Fim

	// Gatilhos
	xAux := FwStruTrigger( 'G3Y_CODPAX', 'G3Y_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG3Y:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G3Y_CODNAV', 'G3Y_NOMNAV', 'Posicione("G4H",1,xFilial("G4H")+FwFldGet("G3Y_CODNAV"),"G4H->G4H_NOME")', .F. )
	oStrG3Y:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G3Z - PACOTE
If ValType( oStrG3Z ) == "O"
	// Propriedades
	oStrG3Z:SetProperty('G3Z_IDINTE', MODEL_FIELD_OBRIGAT, .F.)	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG3Z:SetProperty('G3Z_CODPAX', MODEL_FIELD_VALID	 , {|| TURA34Passag(3)})	// Valida Passageiro
	oStrG3Z:SetProperty('G3Z_DTINI'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G3Z_DTFIM")) .Or. FwFldGet("G3Z_DTINI") <= FwFldGet("G3Z_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3Z:SetProperty('G3Z_DTFIM'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G3Z_DTINI")) .Or. FwFldGet("G3Z_DTINI") <= FwFldGet("G3Z_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG3Z:SetProperty('G3Z_HRINI'	, MODEL_FIELD_VALID	 , {|| Tura34VTime('G3Z_HRINI')})	// Valida Hora Inicio e Hora Fim
	oStrG3Z:SetProperty('G3Z_HRFIM'	, MODEL_FIELD_VALID	 , {|| Tura34VTime('G3Z_HRFIM')})	// Valida Hora Inicio e Hora Fim

	// Gatilhos
	xAux := FwStruTrigger( 'G3Z_CODPAX', 'G3Z_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG3Z:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G40 - TOUR
If ValType( oStrG40 ) == "O"
	// Propriedades
	oStrG40:SetProperty('G40_IDINTE', MODEL_FIELD_OBRIGAT, .F.)	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG40:SetProperty('G40_CODPAX', MODEL_FIELD_VALID	 , {|| TURA34Passag(3)})	// Valida Passageiro
	oStrG40:SetProperty('G40_DTINI'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G40_DTFIM")) .Or. FwFldGet("G40_DTINI") <= FwFldGet("G40_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG40:SetProperty('G40_DTFIM'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G40_DTINI")) .Or. FwFldGet("G40_DTINI") <= FwFldGet("G40_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG40:SetProperty('G40_HRINI'	, MODEL_FIELD_VALID	 , {|| Tura34VTime('G40_HRINI')})	// Valida Hora Inicio e Hora Fim
	oStrG40:SetProperty('G40_HRFIM'	, MODEL_FIELD_VALID	 , {|| Tura34VTime('G40_HRFIM')})	// Valida Hora Inicio e Hora Fim

	// Gatilhos
	xAux := FwStruTrigger( 'G40_CODPAX', 'G40_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG40:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G41 - SEGURO
If ValType( oStrG41 ) == "O"
	// Propriedades
	oStrG41:SetProperty('G41_IDINTE', MODEL_FIELD_OBRIGAT, .F.)	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG41:SetProperty('G41_CODPAX', MODEL_FIELD_VALID	 , {|| TURA34Passag(3)})	// Valida Passageiro
	oStrG41:SetProperty('G41_DTINI'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G41_DTFIM")) .Or. FwFldGet("G41_DTINI") <= FwFldGet("G41_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG41:SetProperty('G41_DTFIM'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G41_DTINI")) .Or. FwFldGet("G41_DTINI") <= FwFldGet("G41_DTFIM")})	// Valida Data Inicio e Data Fim

	// Gatilhos
	xAux := FwStruTrigger( 'G41_CODPAX', 'G41_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG41:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G41_PLSEGU', 'G41_DESPLA', 'Posicione("G4G",1,xFilial("G4G")+FwFldGet("G41_PLSEGU"),"G4G->G4G_NOME")', .F. )
	oStrG41:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G42 - VISTO
If ValType( oStrG42 ) == "O"
	// Propriedades
	oStrG42:SetProperty('G42_IDINTE'	,MODEL_FIELD_OBRIGAT	,.F. )	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG42:SetProperty('G42_CODPAX'	,MODEL_FIELD_VALID	,{|| TURA34Passag(3) })	// Valida Passageiro

	// Gatilhos 
	xAux := FwStruTrigger( 'G42_CODPAX', 'G42_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG42:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G43 - OUTROS
If ValType( oStrG43 ) == "O"
	// Propriedades
	oStrG43:SetProperty('*'			, MODEL_FIELD_OBRIGAT, .F.)
	oStrG43:SetProperty('G43_IDINTE', MODEL_FIELD_OBRIGAT, .F.)	// Desliga Obrigatoriedade dos campos IDINTE nos segmentos - Já está no ATUSX
	oStrG43:SetProperty('G43_CODPAX', MODEL_FIELD_VALID	 , {|| TURA34Passag(3)})	// Valida Passageiro
	oStrG43:SetProperty('G43_DTINI'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G43_DTFIM")) .Or. FwFldGet("G43_DTINI") <= FwFldGet("G43_DTFIM")})	// Valida Data Inicio e Data Fim
	oStrG43:SetProperty('G43_DTFIM'	, MODEL_FIELD_VALID	 , {|| Empty(FwFldGet("G43_DTINI")) .Or. FwFldGet("G43_DTINI") <= FwFldGet("G43_DTFIM")})	// Valida Data Inicio e Data Fim

	// Gatilhos
	xAux := FwStruTrigger( 'G43_CODPAX', 'G43_NOMPAX', 'TURA34Passag(2)', .F. )
	oStrG43:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G43_DTINI', 'G43_QTDDIA', 'Iif(FwFldGet("G43_DTFIM") == FwFldGet("G43_DTINI"),1,FwFldGet("G43_DTFIM") - FwFldGet("G43_DTINI"))', .F. )
	oStrG43:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G43_DTFIM', 'G43_QTDDIA', 'Iif(FwFldGet("G43_DTFIM") == FwFldGet("G43_DTINI"),1,FwFldGet("G43_DTFIM") - FwFldGet("G43_DTINI"))', .F. )
	oStrG43:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G43_QTDDIA', 'G43_QTDDIA', 'Tura34Trig("G43_QTDDIA")', .F. )
	oStrG43:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G43_QTDPRD', 'G43_QTDPRD', 'Tura34Trig("G43_QTDPRD")', .F. )
	oStrG43:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G44 - TARIFAS
If ValType(oStrG44) == "O"
	// Propriedades
	oStrG44:SetProperty('*'			, MODEL_FIELD_OBRIGAT, .F.)
	oStrG44:SetProperty('G44_MOEDFO', MODEL_FIELD_OBRIGAT, .F.)
	oStrG44:SetProperty('G44_TPTAR'	, MODEL_FIELD_OBRIGAT, .F.)
	oStrG44:SetProperty('G44_TARBAS', MODEL_FIELD_OBRIGAT, .F.)
	oStrG44:SetProperty('G44_TXCAMB', MODEL_FIELD_OBRIGAT, .F.)
	oStrG44:SetProperty('G44_CHEIA'	, MODEL_FIELD_OBRIGAT, .F.)
	oStrG44:SetProperty('G44_APLICA', MODEL_FIELD_OBRIGAT, .F.)
	oStrG44:SetProperty('G44_TARBAS', MODEL_FIELD_VALID  , {|| Tura34VldIV("G44_TARBAS")})
	oStrG44:SetProperty('G44_MENOR'	, MODEL_FIELD_VALID  , {|| FwFldGet("G44_MENOR")  <= FwFldGet("G44_APLICA")})
	oStrG44:SetProperty('G44_CHEIA'	, MODEL_FIELD_VALID  , {|| FwFldGet("G44_CHEIA")  >= FwFldGet("G44_APLICA")})
	oStrG44:SetProperty('G44_MAIOR'	, MODEL_FIELD_VALID  , {|| FwFldGet("G44_MAIOR")  >= FwFldGet("G44_APLICA")})
	oStrG44:SetProperty('G44_PUBLIC', MODEL_FIELD_VALID  , {|| FwFldGet("G44_PUBLIC") >= FwFldGet("G44_APLICA")})
	oStrG44:SetProperty('G44_TXCAMB', MODEL_FIELD_INIT   , {|| 1})
	oStrG44:SetProperty('G44_MOEDA'	, MODEL_FIELD_INIT   , {|| FwFldGet("G3R_MOEDA")})	// Valida Moeda
	oStrG44:SetProperty('G44_VLRDIA', MODEL_FIELD_WHEN   , {|| IsInCallStack('TURA048') .Or. IsInCallStack('TURA042A') .Or. FwFldGet('G3Q_TPSEG') $ '2|3|B'})
	oStrG44:SetProperty('G44_TARBAS', MODEL_FIELD_WHEN   , {|| IsBlind() .Or. IsInCallStack('TURA048') .Or. IsInCallStack('TURA042A') .Or. IsInCallStack('TURI034') .Or. IsInCallStack('Ta34VlrDia') .Or. (!IsBlind() .And. !(FwFldGet('G3Q_TPSEG') $ '2|3|B'))})
	oStrG44:SetProperty('G44_EARLY'	, MODEL_FIELD_WHEN   , {|| FwFldGet("G3Q_TPSEG") == "2"})
	oStrG44:SetProperty('G44_LATE'	, MODEL_FIELD_WHEN   , {|| FwFldGet("G3Q_TPSEG") == "2"})
	oStrG44:SetProperty('G44_PLALIM', MODEL_FIELD_WHEN   , {|| FwFldGet("G3Q_TPSEG") == "2"})

	// Gatilhos
	xAux := FwStruTrigger( 'G44_MOEDFO', 'G44_TXCAMB', 'Tur034Conv(FwFldGet("G44_MOEDFO"),FwFldGet("G3R_MOEDA"))', .F. )
	oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G44_TXCAMB', 'G44_APLICA', 'TUR34ROUND(FwFldGet("G44_TARBAS") * FwFldGet("G44_TXCAMB"),"G44_APLICA")', .F. )
	oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G44_TARBAS', 'G44_APLICA', 'TUR34ROUND(FwFldGet("G44_TARBAS") * FwFldGet("G44_TXCAMB"),"G44_APLICA")', .F. )
	oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G44_VLRDIA', 'G44_VLRDIA', 'Tura34Trig("G44_VLRDIA")', .F. )
	oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	// gatilho apenas para integração
	If IsBlind()
		xAux := FwStruTrigger( 'G44_TARBAS', 'G44_TARBAS', 'Tura34Trig("G44_TARBAS")', .F. )
		oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	EndIf

	xAux := FwStruTrigger( 'G44_APLICA', 'G44_APLICA', 'Tura34Trig("G44_APLICA")', .F. )
	oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G44_EARLY', 'G44_EARLY', 'Tura34Trig("G44_EARLY")', .F. )
	oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G44_LATE', 'G44_LATE', 'Tura34Trig("G44_LATE")', .F. )
	oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G44_PLALIM', 'G44_PLALIM', 'Tura34Trig("G44_PLALIM")', .F. )
	oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G44_TPTAR', 'G44_TPTAR', 'Tura34Trig("G44_TPTAR")', .F. )
	oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G44_BASTAR', 'G44_BASTAR', 'Tura34Trig("G44_BASTAR")', .F. )
	oStrG44:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G45 - TARIFAS COTADAS
If ValType( oStrG45 ) == "O"
	// Propriedades
	oStrG45:SetProperty('*'			, MODEL_FIELD_OBRIGAT, .F.)
	oStrG45:SetProperty('G45_NOMORI', MODEL_FIELD_INIT   , {|| Posicione("G3B",1,xFilial("G3B")+G45->G45_AERORI,"G3B_DESCR")})
	oStrG45:SetProperty('G45_NOMDES', MODEL_FIELD_INIT   , {|| Posicione("G3B",1,xFilial("G3B")+G45->G45_AERDES,"G3B_DESCR")})
	oStrG45:SetProperty('G45_NOMCIA', MODEL_FIELD_INIT   , {|| AllTrim(Posicione("SA2", 1, xFilial("SA2") + Posicione("G4S", 4, xFilial("G4S") + G45->G45_CODCIA, "G4S_FORNEC") + Posicione("G4S", 4, xFilial("G4S") + G45->G45_CODCIA, "G4S_LOJA"), "A2_NOME "))})	// alteração referente defeito PCDEF-104784

	// Gatilhos
	xAux := FwStruTrigger( 'G45_AERORI', 'G45_NOMORI', 'Posicione("G3B",1,xFilial("G3B")+FwFldGet("G45_AERORI"),"G3B->G3B_DESCR")', .F. )
	oStrG45:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G45_AERDES', 'G45_NOMDES', 'Posicione("G3B",1,xFilial("G3B")+FwFldGet("G45_AERDES"),"G3B->G3B_DESCR")', .F. )
	oStrG45:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger('G45_CODCIA', 'G45_NOMCIA', 'AllTrim(Posicione("SA2", 1, xFilial("SA2") + Posicione("G4S", 4, xFilial("G4S") + M->G45_CODCIA, "G4S_FORNEC") + Posicione("G4S", 4, xFilial("G4S") + M->G45_CODCIA, "G4S_LOJA"), "A2_NOME "))', .F.)
	oStrG45:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G46 - TAXAS
If ValType( oStrG46 ) == "O"
	// Propriedades
	oStrG46:SetProperty('*'			, MODEL_FIELD_OBRIGAT, .F.)
	oStrG46:SetProperty('G46_VLBASE', MODEL_FIELD_VALID  , {|| Tura34VldIV("G46_VLBASE")})
	oStrG46:SetProperty('G46_MOEDA'	, MODEL_FIELD_INIT   , {|| FwFldGet("G3R_MOEDA")})	// Valida Moeda

	// Gatilhos
	xAux := FwStruTrigger( 'G46_EMISS', 'G46_EMISS', 'Tura34Trig("G46_EMISS")', .F. )
	oStrG46:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G46_MOEDFO', 'G46_TXCAMB', 'Tur034Conv(FwFldGet("G46_MOEDFO"),FwFldGet("G3R_MOEDA"))', .F. )
	oStrG46:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G46_TXCAMB', 'G46_VLTAXA', 'TUR34ROUND(FwFldGet("G46_VLBASE") * FwFldGet("G46_TXCAMB"),"G46_VLTAXA")', .F. )
	oStrG46:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G46_VLBASE', 'G46_VLTAXA', 'TUR34ROUND(FwFldGet("G46_VLBASE") * FwFldGet("G46_TXCAMB"),"G46_VLTAXA")', .F. )
	oStrG46:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G46_VLTAXA', 'G46_VLTAXA', 'Tura34Trig("G46_VLTAXA")', .F. )
	oStrG46:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G46_CODTX', 'G46_DESCTX', 'Posicione("G3A",1,xFilial("G3A")+FwFldGet("G46_CODTX"),"G3A->G3A_DESCR")', .F. )
	oStrG46:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G47 - EXTRAS
If ValType( oStrG47 ) == "O"
	// Propriedades
	oStrG47:SetProperty('*'			, MODEL_FIELD_OBRIGAT, .F.)
	oStrG47:SetProperty('G47_VLUNIT', MODEL_FIELD_VALID	 , {|| Tura34VldIV("G47_VLUNIT")})
	oStrG47:SetProperty('G47_MOEDA'	, MODEL_FIELD_INIT   , {|| FwFldGet("G3R_MOEDA")})	// Valida Moeda

	// Gatilhos
	xAux := FwStruTrigger( 'G47_EMISS', 'G47_EMISS', 'Tura34Trig("G47_EMISS")', .F. )
	oStrG47:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G47_MOEDFO', 'G47_TXCAMB', 'Tur034Conv(FwFldGet("G47_MOEDFO"),FwFldGet("G3R_MOEDA"))', .F. )
	oStrG47:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G47_QUANT', 'G47_TOTFOR', 'FwFldGet("G47_QUANT") * FwFldGet("G47_VLUNIT")', .F. )
	oStrG47:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G47_QUANT', 'G47_TOTAL', 'TUR34ROUND(FwFldGet("G47_QUANT") * FwFldGet("G47_VLUNIT") * FwFldGet("G47_TXCAMB"),"G47_TOTAL")', .F. )
	oStrG47:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G47_VLUNIT', 'G47_TOTFOR', 'FwFldGet("G47_QUANT") * FwFldGet("G47_VLUNIT")', .F. )
	oStrG47:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G47_VLUNIT', 'G47_TOTAL', 'TUR34ROUND(FwFldGet("G47_QUANT") * FwFldGet("G47_VLUNIT") * FwFldGet("G47_TXCAMB"),"G47_TOTAL")', .F. )
	oStrG47:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G47_TXCAMB', 'G47_TOTAL', 'TUR34ROUND(FwFldGet("G47_QUANT") * FwFldGet("G47_VLUNIT") * FwFldGet("G47_TXCAMB"),"G47_TOTAL")', .F. )
	oStrG47:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G47_TOTAL', 'G47_TOTAL', 'Tura34Trig("G47_TOTAL")', .F. )
	oStrG47:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G48A - ACORDOS CLIENTE
If ValType( oStrG48A ) == "O"
	// Propriedades 
	oStrG48A:SetProperty('G48_CODACD', MODEL_FIELD_OBRIGAT, .F.)
	oStrG48A:SetProperty('G48_CODREC', MODEL_FIELD_OBRIGAT, .F.)
	oStrG48A:SetProperty('G48_CODACD', MODEL_FIELD_VALID  , {|| IIF(IsInCallStack("T34AcorCli") .Or. IsInCallStack("T34AcorFor") .Or. IsInCallStack("TURA040"), .T., T34VldAco("1"))})
	oStrG48A:SetProperty('G48_STATUS', MODEL_FIELD_VALID  , {|| IIF(IsInCallStack("TURA040"), .T., T34VldSts("1"))})
	oStrG48A:SetProperty('G48_OPERA' , MODEL_FIELD_INIT   , {|| "1"})
	oStrG48A:SetProperty('G48_CODACD', MODEL_FIELD_WHEN   , {|| IIF(IsInCallStack("TURA040"), .T., T34WhenAco("1", 'G48_CODACD'))})
	oStrG48A:SetProperty('G48_VLACD' , MODEL_FIELD_WHEN   , {|| IIF(IsInCallStack("TURA040"), .T., T34WhenAco("1", 'G48_VLACD' ))})
	oStrG48A:SetProperty('G48_PERACD', MODEL_FIELD_WHEN   , {|| IIF(IsInCallStack("TURA040"), .T., T34WhenAco("1", 'G48_PERACD'))})
	oStrG48A:SetProperty('G48_STATUS', MODEL_FIELD_WHEN   , {|| IIF(IsInCallStack("TURA040"), .T., T34WhenAco("1", 'G48_STATUS'))})
	oStrG48A:SetProperty('G48_NATURE', MODEL_FIELD_WHEN   , {|| IIF(IsInCallStack("TURA040"), .T., T34WhenAco("1", 'G48_NATURE'))})

	// Gatilhos
	xAux := FwStruTrigger( 'G48_PERACD', 'G48_ATUIF', 'Tura34Trig("G48_PERACDA")', .F.,,,,,'01' )
	oStrG48A:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G48_VLACD', 'G48_ATUIF', 'Tura34Trig("G48_VLACDA")', .F.,,,,,'02' )
	oStrG48A:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G48_CODACD', 'G48_CODACD', 'Tura34Trig("G48_CODACDCLI")', .F.,,,,,'03' )
	oStrG48A:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G48_STATUS', 'G48_ATUIF', 'Tura34Trig("G48_STATUSA")', .F.,,,,,'04' )
	oStrG48A:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G48_NATURE', 'G48_ATUIF', 'Tura34Trig("G48_NATUREA")', .F.,,,,,'05' )
	oStrG48A:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G48B - ACORDOS FORNECEDOR
If ValType( oStrG48B ) == "O"
	// Propriedades
	oStrG48B:SetProperty('G48_CODACD', MODEL_FIELD_VALID, {|| IIF(IsInCallStack("T34AcorCli") .Or. IsInCallStack("T34AcorFor"), .T., T34VldAco("2"))})
	oStrG48B:SetProperty('G48_STATUS', MODEL_FIELD_VALID, {|| T34VldSts("2")})
	oStrG48B:SetProperty('G48_OPERA' , MODEL_FIELD_INIT	, {|| "1"})
	oStrG48B:SetProperty('G48_CODACD', MODEL_FIELD_WHEN	, {|| T34WhenAco("2", 'G48_CODACD')})
	oStrG48B:SetProperty('G48_VLACD' , MODEL_FIELD_WHEN	, {|| T34WhenAco("2", 'G48_VLACD' )})
	oStrG48B:SetProperty('G48_PERACD', MODEL_FIELD_WHEN	, {|| T34WhenAco("2", 'G48_PERACD')})
	oStrG48B:SetProperty('G48_STATUS', MODEL_FIELD_WHEN	, {|| T34WhenAco("2", 'G48_STATUS')})
	oStrG48B:SetProperty('G48_NATURE', MODEL_FIELD_WHEN	, {|| T34WhenAco("2", 'G48_NATURE')})
	
	// Gatilhos
	xAux := FwStruTrigger( 'G48_PERACD', 'G48_ATUIF', 'Tura34Trig("G48_PERACDB")', .F.,,,,, '01' )
	oStrG48B:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G48_VLACD', 'G48_ATUIF', 'Tura34Trig("G48_VLACDB")', .F.,,,,, '02'  )
	oStrG48B:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G48_CODACD', 'G48_CODACD', 'Tura34Trig("G48_CODACDFOR")', .F.,,,,, '03'  )
	oStrG48B:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G48_STATUS', 'G48_ATUIF', 'Tura34Trig("G48_STATUSB")', .F.  )
	oStrG48B:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G48_NATURE', 'G48_ATUIF', 'Tura34Trig("G48_NATUREB")', .F. )
	oStrG48B:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G49 - IMPOSTOS
If ValType( oStrG49 ) == "O"
	// Propriedades
	oStrG49:SetProperty('*'        , MODEL_FIELD_OBRIGAT, .F.)
	oStrG49:SetProperty('G49_BASE' , MODEL_FIELD_VALID  , {|| Tura34VldIV("G49_BASE")})
	oStrG49:SetProperty('G49_MOEDA', MODEL_FIELD_INIT   , {|| FwFldGet("G3R_MOEDA")})	// Valida Moeda

	// Gatilhos
	xAux := FwStruTrigger( 'G49_CODIMP', 'G49_DESIMP', 'Posicione("G5R",1,xFilial("G5R")+FwFldGet("G49_CODIMP"),"G5R->G5R_DESCR")', .F. )
	oStrG49:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G49_CODIMP', 'G49_ALIQ', 'Posicione("G5R",1,xFilial("G5R")+FwFldGet("G49_CODIMP"),"G5R->G5R_ALIQT")', .F. )
	oStrG49:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G49_CODIMP', 'G49_BASE', '0', .F. )
	oStrG49:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G49_CODIMP', 'G49_CODIMP', 'Tura34Trig("G49_CODIMP")', .F. )
	oStrG49:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G49_BASE', 'G49_VALOR', 'FwFldGet("G49_ALIQ") / 100 * FwFldGet("G49_BASE")', .F. )
	oStrG49:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G49_ALIQ', 'G49_VALOR', 'FwFldGet("G49_ALIQ") / 100 * FwFldGet("G49_BASE")', .F. )
	oStrG49:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G49_VALOR', 'G49_VALOR', 'Tura34Trig("G49_VALOR")', .F. )
	oStrG49:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G4A - RATEIO
If ValType( oStrG4A ) == "O"
	// Propriedades
	oStrG4A:SetProperty('G4A_LOJA' , MODEL_FIELD_VALID, {|| Tura34VldIV("G4A_LOJA")})
	oStrG4A:SetProperty('G4A_TPENT', MODEL_FIELD_INIT , {|oMdl| T34IniEnt(oMdl,"G4A_TPENT")})
	oStrG4A:SetProperty('G4A_LOJA' , MODEL_FIELD_INIT , {|oMdl| T34IniEnt(oMdl,"G4A_LOJA")})

	// Gatilhos
	xAux := FwStruTrigger( 'G4A_ITEM', 'G4A_DESCIT', 'AllTrim(Posicione("G3G",1,xFilial("G3G")+FwFldGet("G3Q_CLIENT")+FwFldGet("G4A_LOJA")+FwFldGet("G4A_TPENT")+AllTrim(M->G4A_ITEM),"G3G->G3G_DESCR"))', .F. )
	oStrG4A:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G4B - ENTIDADES ADICIONAIS
If ValType( oStrG4B ) == "O"
	// Propriedades
	oStrG4B:SetProperty('G4B_TPENT', MODEL_FIELD_VALID, {|| Tura34VlEnt()})
	oStrG4B:SetProperty('G4B_LOJA' , MODEL_FIELD_VALID, {|| Tura34VldIV("G4B_LOJA")})
	oStrG4B:SetProperty('G4B_ITEM' , MODEL_FIELD_VALID, {|| Tura34VldIV("G4B_ITEM")})

	// Gatilhos
	xAux := FwStruTrigger( 'G4B_ITEM', 'G4B_DESENT', 'IIf(Empty(M->G4B_ITEM),"",AllTrim(Posicione("G3G",1,xFilial("G3G")+FwFldGet("G3Q_CLIENT")+FwFldGet("G4B_LOJA")+FwFldGet("G4B_TPENT")+AllTrim(M->G4B_ITEM),"G3G->G3G_DESCR")))', .F. )
	oStrG4B:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G4B_LOJA', 'G4B_ITEM', ' ', .F. )
	oStrG4B:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G4CA - ITENS FINANCEIROS CLIENTE
If ValType( oStrG4CA ) == "O"
	// Propriedades
	oStrG4CA:SetProperty('G4C_DSCACD', MODEL_FIELD_INIT, {|| AllTrim(IIF(G4C->G4C_CLIFOR == "1", Posicione("G5V", 1, xFilial("G5V") + G4C->G4C_NUMACD, "G5V_DESCRI"), Posicione("G4W", 1, xFilial("G4W") + G4C->G4C_NUMACD, "G4W_DESCRI")))})	// alteração referente defeito PCDEF-104784
	oStrG4CA:SetProperty('G4C_NREDUZ', MODEL_FIELD_INIT, {|| AllTrim(IIF(G4C->G4C_CLIFOR == "1", Posicione("SA1", 1, xFilial("SA1") + G4C->(G4C_CODIGO + G4C_LOJA), "A1_NREDUZ"), Posicione("SA2", 1, xFilial("SA2") + G4C->(G4C_CODIGO + G4C_LOJA), "A2_NREDUZ")))})	// alteração referente defeito PCDEF-104784
	
	// Gatilhos
	xAux := FwStruTrigger('G4C_NUMACD', 'G4C_DSCACD', 'AllTrim(IIF(M->G4C_CLIFOR == "1", Posicione("G5V", 1, xFilial("G5V") + M->G4C_NUMACD, "G5V_DESCRI"), Posicione("G4W", 1, xFilial("G4W") + M->G4C_NUMACD, "G4W_DESCRI")))', .F.)
	oStrG4CA:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger('G4C_LOJA', 'G4C_NREDUZ', 'AllTrim(IIF(M->G4C_CLIFOR == "1", Posicione("SA1", 1, xFilial("SA1") + M->(G4C_CODIGO + G4C_LOJA), "A1_NREDUZ"), Posicione("SA2", 1, xFilial("SA2") + M->(G4C_CODIGO + G4C_LOJA), "A2_NREDUZ")))', .F.)
	oStrG4CA:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G4CB - ITENS FINANCEIROS FORNECEDOR 
If ValType( oStrG4CB ) == "O"
	// Propriedades
	oStrG4CB:SetProperty('G4C_DSCACD', MODEL_FIELD_INIT, {|| AllTrim(IIF(G4C->G4C_CLIFOR == "1", Posicione("G5V", 1, xFilial("G5V") + G4C->G4C_NUMACD, "G5V_DESCRI"), Posicione("G4W", 1, xFilial("G4W") + G4C->G4C_NUMACD, "G4W_DESCRI")))})	// alteração referente defeito PCDEF-104784
	oStrG4CB:SetProperty('G4C_NREDUZ', MODEL_FIELD_INIT, {|| AllTrim(IIF(G4C->G4C_CLIFOR == "1", Posicione("SA1", 1, xFilial("SA1") + G4C->(G4C_CODIGO + G4C_LOJA), "A1_NREDUZ"), Posicione("SA2", 1, xFilial("SA2") + G4C->(G4C_CODIGO + G4C_LOJA), "A2_NREDUZ")))})	// alteração referente defeito PCDEF-104784
	
	// Gatilhos
	xAux := FwStruTrigger('G4C_NUMACD', 'G4C_DSCACD', 'AllTrim(IIF(M->G4C_CLIFOR == "1", Posicione("G5V", 1, xFilial("G5V") + M->G4C_NUMACD, "G5V_DESCRI"), Posicione("G4W", 1, xFilial("G4W") + M->G4C_NUMACD, "G4W_DESCRI")))', .F.)
	oStrG4CB:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger('G4C_LOJA', 'G4C_NREDUZ', 'AllTrim(IIF(M->G4C_CLIFOR == "1", Posicione("SA1", 1, xFilial("SA1") + M->(G4C_CODIGO + G4C_LOJA), "A1_NREDUZ"), Posicione("SA2", 1, xFilial("SA2") + M->(G4C_CODIGO + G4C_LOJA), "A2_NREDUZ")))', .F.)
	oStrG4CB:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G4D - DADOS DO CARTAO
If ValType( oStrG4D ) == "O"
	// Propriedades
	oStrG4D:SetProperty('G4D_DSCCRT', MODEL_FIELD_INIT, {|| AllTrim(IIF(G4D->G4D_PROPRI == "1", Posicione("G3J", 1, xFilial("G3J") + G4D->G4D_CODCAR, "G3J_DESCR"), Posicione("G3D", 1, xFilial("G3D") + G4D->G4D_CODCAR, "G3D_DESCR")))})	// alteração referente defeito PCDEF-104784
	oStrG4D:SetProperty('G4D_CODCAR', MODEL_FIELD_WHEN,	{|| IIf(Empty(FwFldGet("G4D_PROPRI")), .F., .T.)})
	oStrG4D:SetProperty('G4D_NUMCAR', MODEL_FIELD_WHEN, {|| IsInCallStack("RunTrigger") .Or. Empty(FwFldGet("G4D_CODCAR"))})
	oStrG4D:SetProperty('G4D_CODBAN', MODEL_FIELD_WHEN, {|| IsInCallStack("RunTrigger") .Or. Empty(FwFldGet("G4D_CODCAR"))})
	oStrG4D:SetProperty('G4D_TITULA', MODEL_FIELD_WHEN, {|| IsInCallStack("RunTrigger") .Or. Empty(FwFldGet("G4D_CODCAR"))})
	oStrG4D:SetProperty('G4D_MESVAL', MODEL_FIELD_WHEN, {|| IsInCallStack("RunTrigger") .Or. Empty(FwFldGet("G4D_CODCAR"))})
	oStrG4D:SetProperty('G4D_ANOVAL', MODEL_FIELD_WHEN, {|| IsInCallStack("RunTrigger") .Or. Empty(FwFldGet("G4D_CODCAR"))})

	// Gatilhos
	xAux := FwStruTrigger( 'G4D_PROPRI', 'G4D_PROPRI', 'Tura34Trig("G4D_PROPRI")', .F. )
	oStrG4D:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G4D_CODCAR', 'G4D_CODCAR', 'Tura34Trig("G4D_CODCAR")', .F. )
	oStrG4D:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger('G4D_CODCAR', 'G4D_DSCCRT', 'AllTrim(IIF(M->G4D_PROPRI == "1", Posicione("G3J", 1, xFilial("G3J") + M->G4D_CODCAR, "G3J_DESCR"), Posicione("G3D", 1, xFilial("G3D") + M->G4D_CODCAR, "G3D_DESCR")))', .F.)
	oStrG4D:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

//G4E - REEMBOLSO
If ValType( oStrG4E ) == "O"
	// Propriedades
	oStrG4E:SetProperty('G4E_DTCRED', MODEL_FIELD_VALID, {|| FwFldGet("G4E_DTCRED") >= FwFldGet("G4E_DTPREV")})
	oStrG4E:SetProperty('G4E_TPTAR'	, MODEL_FIELD_VALID, {|| Tura34VldIV("G4E_TPTAR")})
	oStrG4E:SetProperty('G4E_DESMOT', MODEL_FIELD_INIT , {|| AllTrim(Posicione("G8P", 1, xFilial("G8P") + G4E->G4E_MOTREE, "G8P->G8P_DESCR"))})
	oStrG4E:SetProperty('G4E_MOEDA'	, MODEL_FIELD_INIT , {|| FwFldGet("G3R_MOEDA")})	// Valida Moeda

	// Gatilhos
	xAux := FwStruTrigger( 'G4E_MOTREE', 'G4E_DESMOT', 'AllTrim(Posicione("G8P",1,xFilial("G8P")+FwFldGet("G4E_MOTREE"),"G8P->G8P_DESCR"))', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G4E_TREEMB', 'G4E_TREEMB', 'Tura34Trig("G4E_TREEMB")', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G4E_TXREEM', 'G4E_TXREEM', 'Tura34Trig("G4E_TXREEM")', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G4E_EXREEM', 'G4E_EXREEM', 'Tura34Trig("G4E_EXREEM")', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G4E_TARPAG', 'G4E_TPGINT', 'TUR34ROUND(FwFldGet("G4E_TARPAG") * FwFldGet("G4E_TXCAMB"),"G4E_TPGINT")', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G4E_MOEDFO', 'G4E_TXCAMB', 'Tur034Conv(FwFldGet("G4E_MOEDFO"),FwFldGet("G3R_MOEDA"))', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G4E_TXCAMB', 'G4E_TPGINT', 'TUR34ROUND(FwFldGet("G4E_TARPAG") * FwFldGet("G4E_TXCAMB"),"G4E_TPGINT")', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G4E_TPGINT', 'G4E_TREEMB', 'FwFldGet("G4E_TPGINT") - FwFldGet("G4E_TARUTI")', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'G4E_TARUTI', 'G4E_TREEMB', 'FwFldGet("G4E_TPGINT") - FwFldGet("G4E_TARUTI")', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G4E_MOTREE', 'G4E_MOTREE', 'Tura34Trig("G4E_MOTREE")', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G4E_DESTFN', 'G4E_DESTFN', 'Tura34Trig("G4E_DESTFN")', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'G4E_ESTDU', 'G4E_ESTDU', 'Tura34Trig("G4E_ESTDU")', .F. )
	oStrG4E:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

EndIf

// ENTIDADE ADICIONAL
If ValType( oStrEntid ) == "O"
	// Cria campos virtuais para digitação do tipo de entidade
	oStrEntid:AddTable("   ", {" "}, " ")
	oStrEntid:AddField(STR0242	               ,;	// 	[01]  C   Titulo do campo	// "Filial"
		 	           STR0242			       ,;	// 	[02]  C   ToolTip do campo	// "Filial"
		 	           "G3Q_FILIAL"		       ,;	// 	[03]  C   Id do Field
		 	           "C"					   ,;	// 	[04]  C   Tipo do campo
		 	           TamSx3("G3Q_FILIAL")[1] ,;	// 	[05]  N   Tamanho do campo
		 	           0					   ,;	// 	[06]  N   Decimal do campo
		 	           NIL					   ,;	// 	[07]  B   Code-block de validação do campo
		 	           NIL 				       ,;	// 	[08]  B   Code-block de validação When do campo
		 	           NIL					   ,;	//	[09]  A   Lista de valores permitido do campo
		 	           .F.					   ,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
		 	           Nil						,;	//	[11]  B   Code-block de inicializacao do campo
		 	           .F.				       ,;	//	[12]  L   Indica se trata-se de um campo chave
		 	           .T.				       ,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
		 	           .T.)	                        // 	[14]  L   Indica se o campo é virtual

	oStrEntid:AddField("Id"	                  ,;	// 	[01]  C   Titulo do campo
		 	           "Id"			          ,;	// 	[02]  C   ToolTip do campo
		 	           "G3Q_NUMID"		      ,;	// 	[03]  C   Id do Field
		 	           "C"					  ,;	// 	[04]  C   Tipo do campo
		 	           TamSx3("G3Q_NUMID")[1] ,;	// 	[05]  N   Tamanho do campo
		 	           0					  ,;	// 	[06]  N   Decimal do campo
		 	           NIL					  ,;	// 	[07]  B   Code-block de validação do campo
		 	           NIL 				      ,;	// 	[08]  B   Code-block de validação When do campo
		 	           NIL					  ,;	//	[09]  A   Lista de valores permitido do campo
		 	           .F.					  ,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
		 	           Nil					  ,;	//	[11]  B   Code-block de inicializacao do campo
		 	           .F.				      ,;	//	[12]  L   Indica se trata-se de um campo chave
		 	           .T.				      ,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
		 	           .T.)							// 	[14]  L   Indica se o campo é virtual

	oStrEntid:AddField("Item"	               ,;	// 	[01]  C   Titulo do campo
		 	           "Item"				   ,;	// 	[02]  C   ToolTip do campo
		 	           "G3Q_IDITEM"		       ,;	// 	[03]  C   Id do Field
		 	           "C"					   ,;	// 	[04]  C   Tipo do campo
		 	           TamSx3("G3Q_IDITEM")[1] ,;	// 	[05]  N   Tamanho do campo
		 	           0					   ,;	// 	[06]  N   Decimal do campo
		 	           NIL					   ,;	// 	[07]  B   Code-block de validação do campo
		 	           NIL 				       ,;	// 	[08]  B   Code-block de validação When do campo
		 	           NIL					   ,;	//	[09]  A   Lista de valores permitido do campo
		 	           .F.					   ,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
		 	           Nil 						,;	//	[11]  B   Code-block de inicializacao do campo
		 	           .F.				       ,;	//	[12]  L   Indica se trata-se de um campo chave
		 	           .T.				       ,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
		 	           .T.)	                        // 	[14]  L   Indica se o campo é virtual

	oStrEntid:AddField("Seq"	               ,;	// 	[01]  C   Titulo do campo
		 	           "Seq"				   ,;	// 	[02]  C   ToolTip do campo
		 	           "G3Q_NUMSEQ"		       ,;	// 	[03]  C   Id do Field
		 	           "C"					   ,;	// 	[04]  C   Tipo do campo
		 	           TamSx3("G3Q_NUMSEQ")[1] ,;	// 	[05]  N   Tamanho do campo
		 	           0					   ,;	// 	[06]  N   Decimal do campo
		 	           NIL					   ,;	// 	[07]  B   Code-block de validação do campo
		 	           NIL 				       ,;	// 	[08]  B   Code-block de validação When do campo
		 	           NIL					   ,;	//	[09]  A   Lista de valores permitido do campo
		 	           .F.					   ,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
		 	           Nil						,;	//	[11]  B   Code-block de inicializacao do campo
		 	           .F.				       ,;	//	[12]  L   Indica se trata-se de um campo chave
		 	           .T.				       ,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
		 	           .T.)	                        // 	[14]  L   Indica se o campo é virtual

	oStrEntid:AddField(STR0066	                     ,;	// 	[01]  C   Titulo do campo
		 	           STR0066			             ,;	// 	[02]  C   ToolTip do campo
		 	           "G3E_CODIGO"	                 ,;	// 	[03]  C   Id do Field
		 	           "C"				             ,;	// 	[04]  C   Tipo do campo
		 	           TamSx3("G3E_CODIGO")[1]	     ,;	// 	[05]  N   Tamanho do campo
		 	           0				             ,;	// 	[06]  N   Decimal do campo
		 	           {|| Tura34VldIV("G3E_CODIGO")},;	// 	[07]  B   Code-block de validação do campo
		 	           {|| .T.} 		             ,;	// 	[08]  B   Code-block de validação When do campo
		 	           NIL				             ,;	//	[09]  A   Lista de valores permitido do campo
		 	           .F.				             ,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
		 	           {|| T034DESCRI("G3E_CODIGO")} ,;	//	[11]  B   Code-block de inicializacao do campo      //TUR034ICD('CODIGO')
		 	           .F.				             ,;	//	[12]  L   Indica se trata-se de um campo chave
		 	           .T.				             ,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
		 	           .T.)	                            // 	[14]  L   Indica se o campo é virtual

	oStrEntid:AddField(STR0067		               ,;	// 	[01]  C   Titulo do campo
		 	           STR0067					   ,;	// 	[02]  C   ToolTip do campo
		 	           "G3E_DESCR"				   ,;	// 	[03]  C   Id do Field
		 	           "C"						   ,;	// 	[04]  C   Tipo do campo
		 	           TamSX3("G3E_DESCR")[1]	   ,;	// 	[05]  N   Tamanho do campo
		 	           0				           ,;	// 	[06]  N   Decimal do campo
		 	           NIL				           ,;	// 	[07]  B   Code-block de validação do campo
		 	           {|| .F.}		               ,;	// 	[08]  B   Code-block de validação When do campo
		 	           NIL				           ,;	//	[09]  A   Lista de valores permitido do campo
		 	           .F.				           ,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
		 	           {|| T034DESCRI("G3E_DESCR")},;	//	[11]  B   Code-block de inicializacao do campo        //TUR034ICD('DESCRICAO')
		 	           .F.				           ,;	//	[12]  L   Indica se trata-se de um campo chave
		 	           .T.				           ,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
		 	           .T.)	                            // 	[14]  L   Indica se o campo é virtual

	// Propriedades
	oStrEntid:SetProperty("*", MODEL_FIELD_WHEN , {|| .T.})
	oStrEntid:SetProperty("*", MODEL_FIELD_NOUPD, .F.)

	//Gatilhos
	xAux := FwStruTrigger( 'G3E_CODIGO', 'G3E_CODIGO', 'Tura34Trig("G3E_CODIGO","G3E_DESCR")' , .F. )
	oStrEntid:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
EndIf

// G9KA - DEMONSTRATIVO FINANCEIRO CLIENTE
If ValType( oStrG9KA ) == "O"
	// Propriedades
	oStrG9KA:SetProperty('G9K_MODO', MODEL_FIELD_VALID, {|| (FwFldGet("G9K_TPFOP") == "2" .And. FwFldGet("G9K_MODO") $ "1|2|3") .Or. (FwFldGet("G9K_TPFOP") <> "2")})
	oStrG9KA:SetProperty('G9K_MODO', MODEL_FIELD_WHEN , {|oModel| T34When9k(oModel)})
EndIf

// G9KA - DEMONSTRATIVO FINANCEIRO FORNECEDOR
If ValType( oStrG9KB ) == "O"
	// Propriedades
	oStrG9KB:SetProperty('G9K_MODO'	,MODEL_FIELD_WHEN		,{|| IIf(IsInCallStack("T34AtuDmFi") .Or. IsInCallStack("T034DmFin"),.T.,.F.) })
EndIf

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} TA034StruV
	Estrutura da view

@since		24/02/2016
@version	P12
/*/
//------------------------------------------------------------------------------

Function TA034StruV( oStrG3Q, oStrG4CA, oStrG4CB, oStrG3T, oStrG3U, oStrG3V, oStrG3W, oStrG3Y, oStrG3Z, oStrG40, oStrG41, oStrG42, oStrG43, oStrG48A, oStrG48B, oStrG4B, oStrG3X, oStrG3P, oStrG3R, oStrG9KA, oStrG9KB, oStrG4E, oStrG4D  )

If ValType( oStrG3P ) == "O" .And. ValType(nSegmento) == "N" .And. nSegmento <> SEG_EVENTO
	oStrG3P:RemoveField('G3P_FECHAM')
EndIf

If ValType( oStrG3Q ) == "O"
	oStrG3Q:AddField("G3Q_LEGENDA","01","",STR0117,{STR0117},"C","@BMP",Nil,"",.F.,Nil,Nil,Nil,Nil,Nil,.T.,Nil) //"Legenda" ### "Legenda"
	oStrG3Q:RemoveField("G3Q_TES")
EndIf

If ValType( oStrG4CA ) == "O"
	oStrG4CA:RemoveField("G4C_CLIFOR")
	oStrG4CA:RemoveField("G4C_SEGNEG")
	oStrG4CA:SetProperty('G4C_CLASS', MVC_VIEW_CANCHANGE, .F.)
	oStrG4CA:SetProperty('G4C_TPFOP', MVC_VIEW_CANCHANGE, .F.)
EndIf

If ValType( oStrG4CB ) == "O"
	oStrG4CB:RemoveField("G4C_CLIFOR")
	oStrG4CB:RemoveField("G4C_SEGNEG")
	oStrG4CB:SetProperty('G4C_CLASS', MVC_VIEW_CANCHANGE, .F.)
	oStrG4CB:SetProperty('G4C_TPFOP', MVC_VIEW_CANCHANGE, .F.)
EndIf

If ValType( oStrG4B ) == "O"
	oStrG4B:RemoveField("G4B_CLIENT")
EndIf

//Edita a consulta F3 dos campos PASSAGEIROS
If ValType( oStrG3T ) == "O"
	oStrG3T:SetProperty("G3T_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG3U ) == "O"
	oStrG3U:SetProperty("G3U_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG3V ) == "O"
	oStrG3V:SetProperty("G3V_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG3W ) == "O"
	oStrG3W:SetProperty("G3W_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG3X ) == "O"
	oStrG3X:SetProperty("G3X_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG3Y ) == "O"
	oStrG3Y:SetProperty("G3Y_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG3Z ) == "O"
	oStrG3Z:SetProperty("G3Z_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG40 ) == "O"
	oStrG40:SetProperty("G40_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG41 ) == "O"
	oStrG41:SetProperty("G41_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG42 ) == "O"
	oStrG42:SetProperty("G42_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG43 ) == "O"
	oStrG43:SetProperty("G43_CODPAX"	,MVC_VIEW_LOOKUP,"G3SPAS")
EndIf

If ValType( oStrG48A ) == "O"
	oStrG48A:SetProperty('G48_CODACD'	,MVC_VIEW_LOOKUP,"G5VACO")
	oStrG48A:RemoveField('G48_OK')
	oStrG48A:RemoveField('G48_RECCON')
	oStrG48A:RemoveField('G48_NUMID')
	oStrG48A:RemoveField('G48_IDITEM')
	oStrG48A:RemoveField('G48_NUMSEQ')

	If ( oStrG48A:HasField("G48_FILREF") )
		oStrG48A:RemoveField("G48_FILREF")
	Endif 
	
	//Ordena os Campos
	aOrdem := {	{"G48_APUGER","G48_FILAPU"},;
				{"G48_FILAPU","G48_DSFAPU"},;
				{"G48_DSFAPU","G48_CODAPU"}}

	TurOrdViewStruct("G48",oStrG48A,aOrdem)	
	
EndIf

If ValType( oStrG48B ) == "O"
	
	oStrG48B:SetProperty('G48_CODACD'	,MVC_VIEW_LOOKUP,"G4WACO")
	oStrG48B:RemoveField('G48_OK')
	oStrG48B:RemoveField('G48_MARK')
	oStrG48B:RemoveField('G48_NUMID')
	oStrG48B:RemoveField('G48_IDITEM')
	oStrG48B:RemoveField('G48_NUMSEQ')
	
	If ( oStrG48B:HasField("G48_FILREF") )
		oStrG48B:RemoveField("G48_FILREF")
	Endif 
	
	If !(FwIsInCallStack( "TURA042A" ) .Or. FwIsInCallStack( "TURA042R" ))
		If !( FwIsInCallStack("TURA039") .Or. FwIsInCallStack("TURA041") ) //Ajustado para o cadastro de Layouts - 15/06/2016 - Fernando Radu Muscalu
			oStrG48B:RemoveField('G48_RECCON')
		EndIf
	EndIf
	
	//Ordena os Campos
	aOrdem := {	{"G48_APUGER","G48_FILAPU"},;
				{"G48_FILAPU","G48_DSFAPU"},;
				{"G48_DSFAPU","G48_CODAPU"}}

	TurOrdViewStruct("G48",oStrG48B,aOrdem)	
		
EndIf

If ValType( oStrG3R ) == "O"
	If !(FwIsInCallStack( "TURA042A" ))
		oStrG3R:RemoveField("G3R_NUMID")
	EndIf
	
	If !(FwIsInCallStack( "TURA042A" ) .Or. FwIsInCallStack( "TURA042R" ))
		If !( FwIsInCallStack("TURA039") .Or. FwIsInCallStack("TURA041") )
			oStrG3R:RemoveField('G3R_TPDOC')
			oStrG3R:RemoveField('G3R_DOC')
			oStrG3R:RemoveField('G3R_CONJUG')
			oStrG3R:RemoveField('G3R_ACERTO')
			oStrG3R:RemoveField('G3R_DESPOP')
			oStrG3R:RemoveField('G3R_EMISS')
			oStrG3R:RemoveField('G3R_DTINC')
			oStrG3R:RemoveField('G3R_TPEMIS')
			oStrG3R:RemoveField('G3R_TPSEG')
			oStrG3R:RemoveField('G3R_PROD')
			oStrG3R:RemoveField('G3R_DESPRD')
			oStrG3R:RemoveField('G3R_GRPPRD')
			oStrG3R:RemoveField('G3R_DESGRP')
			oStrG3R:RemoveField('G3R_DESTIN')
			oStrG3R:RemoveField('G3R_TES')
			oStrG3R:RemoveField('G3R_OPERAC')
		EndIf
	EndIf
	
EndIf

If ValType( oStrG9KA ) == "O"
	oStrG9KA:RemoveField("G9K_NUMID")
	oStrG9KA:RemoveField("G9K_IDITEM")
	oStrG9KA:RemoveField("G9K_NUMSEQ")
	oStrG9KA:RemoveField("G9K_VLPERC")
	oStrG9KA:RemoveField("G9K_CLIFOR")
EndIf

If ValType( oStrG9KB ) == "O"
	oStrG9KB:RemoveField("G9K_NUMID")
	oStrG9KB:RemoveField("G9K_IDITEM")
	oStrG9KB:RemoveField("G9K_NUMSEQ")
	oStrG9KB:RemoveField("G9K_VLPERC")
	oStrG9KB:RemoveField("G9K_CLIFOR")
EndIf

If Valtype(oStrG4D) == "O"
	oStrG4D:SetProperty('G4D_CODCAR',MVC_VIEW_LOOKUP,"TUR34F")
EndIf

Return


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34VlEnt
Função que valida a entidade adicional do cliente
@since		03/03/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tura34VlEnt(cCliente, cLoja, cTipo, lObrigat, lValida, cModelo, cCampo)

Local oModel   	 := FwModelActive()
Local lRet		 := .T.

Default cCliente := oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_CLIENT")
Default cLoja	 := oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_LOJA")
Default cTipo	 := oModel:GetModel("G4B_ITENS"):GetValue("G4B_TPENT")
Default lObrigat := .F.
Default lValida	 := .F.
Default cModelo  := ""
Default cCampo   := ""

If (!Empty(cTipo))
	G3F->(DBSETORDER(1))	// G3F_FILIAL+G3F_CODCLI+G3F_LOJA+G3F_TIPO
	If G3F->(DbSeek(xFilial('G3F') + cCliente + cLoja + cTipo)) 
		//Valida se a entidade está habilitada para o segmento denegócio
		If	(nSegmento == 1 .And. !G3F->G3F_CORP)		.Or. ;
			(nSegmento == 2 .And. !G3F->G3F_EVENTO)	.Or. ; 
	   		(nSegmento == 3 .And. !G3F->G3F_LAZER)
			If !IsBlind()
				Help( , , "Tura34VlEnt", , STR0145, 1, 0) // "Código de Entidade não permitido para o Segmento do Registro de Venda."
			Else
				oModel:SetErrorMessage(cModelo, cCampo, NIL, cCampo, "Tura34VlEnt", STR0145)	// "Código de Entidade não permitido para o Segmento do Registro de Venda."				
			EndIf
			
	   		lRet := .F.
		EndIf
		If G3F->(FieldPos('G3F_MSBLQL')) > 0 .AND. G3F->G3F_MSBLQL == '1'
			lRet := .F.
			If !IsInCallStack("TURA068") //não mostrar a mensagem 
				If !IsBlind()
					Help( , , "Tura34VlEnt", , STR0012, 1, 0) // "Entidade Adicional BLOQUEADA para uso."
				Else
					oModel:SetErrorMessage(cModelo, cCampo, NIL, cCampo, "Tura34VlEnt", STR0012)	// "Entidade Adicional BLOQUEADA para uso."				
				EndIf
			Endif
		Endif
		lObrigat	:= G3F->G3F_OBRIGA == "1"
		lValida	:= G3F->G3F_VALIDA == "1"
	Else
		lRet := .F.
		If !IsInCallStack("TURA068")
			If !IsBlind()
				Help( , , "Tura34VlEnt", , STR0243, 1, 0) // "Entidade Adicional não encontrada."
			Else
				oModel:SetErrorMessage(cModelo, cCampo, NIL, cCampo, "Tura34VlEnt", STR0243)	// "Entidade Adicional não encontrada."				
			EndIf
		EndIf
	Endif

Endif

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} Ta034TemAcordo
	Valida Existência do acordo retornando a última revisão válida.

@since		04/03/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Ta034TemAcordo(cAcordo)

Local cAlias := GetNextAlias()
Local cRevis := ""

If !Empty(cAcordo)

	BeginSql Alias cAlias
		SELECT
			G5V.G5V_CODACO,
			MAX(G5V.G5V_CODREV) REVIS
		FROM
			%table:G5V% G5V
		WHERE
			G5V.G5V_FILIAL = %xFilial:G5V% AND G5V.%NotDel% AND
			G5V.G5V_CODACO = %exp:AllTrim(cAcordo)% AND
			G5V.G5V_MSBLQL = '2'
		GROUP BY G5V_CODACO
	EndSql

	If (cAlias)->(!Eof())
		cRevis := (cAlias)->REVIS
	EndIf

	(cAlias)->( dbCloseArea() )

EndIf

Return cRevis

//------------------------------------------------------------------
/*/{Protheus.doc} Tura34Zero
Rotina que zera os campos das tarifas Early, Late e Plano Alimentar quando disparado o gatilho do campo Tipo de Segmento do Produto
Os campos serão zerados se o tipo de segmento do produto não é 2 (hotel)
@author Rogerio Melonio
@since 17/03/2016
/*/
//-------------------------------------------------------------------
Function Tura34Zero()
Local oModel    := FwModelActive()
Local cSegProd  := oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG")
Local xRetorno  := &(ReadVar())

If cSegProd <> "2"
	oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_EARLY"	,MODEL_FIELD_WHEN,{||.T.})
	oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_LATE"		,MODEL_FIELD_WHEN,{||.T.})
	oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_PLALIM"	,MODEL_FIELD_WHEN,{||.T.})
	oModel:GetModel("G44_ITENS"):SetValue("G44_EARLY",0)
	oModel:GetModel("G44_ITENS"):SetValue("G44_LATE",0)
	oModel:GetModel("G44_ITENS"):SetValue("G44_PLALIM",0)
	oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_EARLY"	,MODEL_FIELD_WHEN,{ || oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG")=="2" })
	oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_LATE"		,MODEL_FIELD_WHEN,{ || oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG")=="2" })
	oModel:GetModel("G44_ITENS"):GetStruct():SetProperty("G44_PLALIM"	,MODEL_FIELD_WHEN,{ || oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_TPSEG")=="2" })
Endif

Return xRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} T034DmFin
	Gera o demonstrativo financeiro


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T034DmFin(oModel)
Local aArea			:= GetArea()
Local nItemG9K   	:= 0
Local nFormas    	:= 0
Local oModelG3Q 	:= oModel:GetModel("G3Q_ITENS")
Local oModelG3R 	:= oModel:GetModel("G3R_ITENS")
Local oModelG48A	:= oModel:GetModel("G48A_ITENS")
Local oModelG48B	:= oModel:GetModel("G48B_ITENS")
Local oModelG9KA	:= oModel:GetModel("G9KA_ITENS")
Local oModelG9KB	:= oModel:GetModel("G9KB_ITENS")
Local aFOPFor		:= {}
Local aFOPCli		:= {}
Local cCondPg		:= ""
Local cNaturPg		:= ""
Local cCondRc		:= ""
Local cNaturRc		:= ""
Local nSeq			:= 0

oModelG9KA:SetNoInsertLine(.F.)
oModelG9KA:SetNoDeleteLine(.F.)

oModelG9KB:SetNoInsertLine(.F.)
oModelG9KB:SetNoDeleteLine(.F.)

oModelG9KA:DelAllLine()
oModelG9KB:DelAllLine()

//Busca a condicao de pagamento conforme IV
dbSelectArea("G3N")
G3N->(dbSetOrder(1))
If G3N->(dbSeek(xFilial("G3N")+oModelG3Q:GetValue("G3Q_FORMPG") ))
	dbSelectArea("G3O")
	G3O->(dbSetOrder(1))
	G3O->(dbSeek(xFilial("G3O")+G3N->G3N_CODIGO ))
	While G3O->(!Eof()) .And. G3O->(G3O_FILIAL+G3O_CODIGO) == xFilial("G3O")+G3N->G3N_CODIGO
		cCondPg	:= ""
		cNaturPg	:= ""
		cCondRc	:= ""
		cNaturRc	:= ""

		If G3O->G3O_TIPO <> "2" .And. oModelG3Q:GetValue("G3Q_OPERAC") != "4"
			If G3O->G3O_ORICP == "1" //Fornecedor
				dbSelectArea("SA2")
				SA2->(dbSetOrder(1))
				If SA2->(dbSeek(xFilial("SA2")+oModelG3R:GetValue("G3R_FORNEC")+oModelG3R:GetValue("G3R_LOJA") ))
					cCondPg 	:= SA2->A2_COND
					cNaturPg	:= SA2->A2_NATUREZ
				EndIf
			ElseIf G3O->G3O_ORICP == "2" //Fixa
				cCondPg 	:= G3O->G3O_CONDCP
				cNaturPg	:= G3O->G3O_NATCP
			EndIf

			AAdd(aFOPFor,{G3O->G3O_ITEM,G3O->G3O_PERC,cCondPg,cNaturPg,G3O->G3O_TIPO,G3O->G3O_ORICP})
		EndIf

		If oModelG3Q:GetValue("G3Q_DESPOP") != "1" //Despesa Operacional
			If G3O->G3O_ORICR == "1" //Cliente
				dbSelectArea("SA1")
				SA1->(dbSetOrder(1))
				If SA1->(dbSeek(xFilial("SA1")+oModelG3Q:GetValue("G3Q_CLIENT")+oModelG3Q:GetValue("G3Q_LOJA") ))
					cCondRc 	:= SA1->A1_COND
					cNaturRc	:= SA1->A1_NATUREZ
				EndIf
			ElseIf G3O->G3O_ORICR == "2" //Fixa
				cCondRc 	:= G3O->G3O_CONDCR
				cNaturRc	:= G3O->G3O_NATCR
			EndIf

			AAdd(aFOPCli,{G3O->G3O_ITEM,G3O->G3O_PERC,cCondRc,cNaturRc,G3O->G3O_TIPO,G3O->G3O_ORICR})
		EndIf

		G3O->(dbSkip())
	EndDo
EndIf

For nFormas := 1 To Len(aFOPCli)

	If oModelG9KA:Length() == 1 .And. Empty(oModelG9KA:GetValue("G9K_ITEM"))
		nItemG9K := 1
		nSeq := 1
	Else
		nSeq 		:= Val(oModelG9KA:GetValue("G9K_SEQ",oModelG9KA:Length())) + 1
		nItemG9K 	:= oModelG9KA:AddLine()
	EndIf

	oModelG9KA:GoLine(nItemG9K)

	oModelG9KA:SetValue("G9K_SEQ"		,StrZero(nSeq,TamSx3("G9K_SEQ")[1])		)
	oModelG9KA:SetValue("G9K_CLIFOR"	,"1"					)
	oModelG9KA:SetValue("G9K_ITEM"		,aFOPCli[nFormas][1]	)
	oModelG9KA:SetValue("G9K_TPFOP"		,IIf(aFOPCli[nFormas][5]=="4","3",aFOPCli[nFormas][5]))
	oModelG9KA:SetValue("G9K_CONDPG"	,aFOPCli[nFormas][3]	)
	oModelG9KA:SetValue("G9K_VLPERC"	,aFOPCli[nFormas][2] )
	If aFOPCli[nFormas][5] == "1" .And. aFOPCli[nFormas][6] $ "1|2|3"  //Intermediação //Faturado
		oModelG9KA:SetValue("G9K_MODO"		,"1") //Faturamento
	ElseIf aFOPCli[nFormas][5] == "1" .And. aFOPCli[nFormas][6] == "4"  //Intermediação //POS
		oModelG9KA:SetValue("G9K_MODO"		,"3") //POS
	ElseIf aFOPCli[nFormas][5] == "2" .And. aFOPCli[nFormas][6] $ "1|2|3" //Direto Agencia //Faturado
		oModelG9KA:SetValue("G9K_MODO"		,"1") //Faturamento
	ElseIf aFOPCli[nFormas][5] == "2" .And. aFOPCli[nFormas][6] == "4" //Direto Agencia //POS
		oModelG9KA:SetValue("G9K_MODO"		,"3") //POS
	ElseIf aFOPCli[nFormas][5] == "3" //Pagto. Direto
		oModelG9KA:SetValue("G9K_MODO"		,"0") //Outros
	ElseIf aFOPCli[nFormas][5] == "4" //Cartão Cliente
		oModelG9KA:SetValue("G9K_MODO"		,"5") //Cartão Cliente
	EndIf

Next nFormas


For nFormas := 1 To Len(aFOPFor)

	If oModelG9KB:Length() == 1 .And. Empty(oModelG9KB:GetValue("G9K_ITEM"))
		nSeq := 1
		nItemG9K := 1
	Else
		nSeq 		:= Val(oModelG9KB:GetValue("G9K_SEQ",oModelG9KB:Length())) + 1
		nItemG9K 	:= oModelG9KB:AddLine()
	EndIf

	oModelG9KB:GoLine(nItemG9K)

	oModelG9KB:SetValue("G9K_SEQ"  		,StrZero(nSeq,TamSx3("G9K_SEQ")[1]) )
	oModelG9KB:SetValue("G9K_CLIFOR"	,"2"					)
	oModelG9KB:SetValue("G9K_ITEM"		,aFOPFor[nFormas][1]	)
	oModelG9KB:SetValue("G9K_TPFOP"		,IIf(aFOPFor[nFormas][5]=="4","3",aFOPFor[nFormas][5]))
	oModelG9KB:SetValue("G9K_CONDPG"	,aFOPFor[nFormas][3]	)
	oModelG9KB:SetValue("G9K_VLPERC"	,aFOPFor[nFormas][2] )
	If aFOPFor[nFormas][5] == "1" .And. aFOPFor[nFormas][6] $ "1|2|3" //Intermediação //Fatura Fornecedor
		oModelG9KB:SetValue("G9K_MODO"		,"1") //Faturamento
	ElseIf aFOPFor[nFormas][5] == "1" .And. aFOPFor[nFormas][6] == "4" //Intermediação //Cartão Agencia
		oModelG9KB:SetValue("G9K_MODO"		,"4") //Cartão Agencia
	ElseIf aFOPFor[nFormas][5] == "3" //Pagto. Direto
		oModelG9KB:SetValue("G9K_MODO"		,"0") //Outros
	ElseIf aFOPFor[nFormas][5] == "4" //Cartão Cliente
		oModelG9KB:SetValue("G9K_MODO"		,"5") //Cartão Cliente
	EndIf

Next nFormas

oModelG9KA:SetNoInsertLine(.T.)
oModelG9KA:SetNoDeleteLine(.T.)

oModelG9KB:SetNoInsertLine(.T.)
oModelG9KB:SetNoDeleteLine(.T.)

RestArea(aArea)

Return


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34AtuDmFi
	Atualiza valores do Demostrativo Financeiro


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34AtuDmFi(oModel)
Local aIFCrossFor	:= {}	//Acordos de clientes que podem gerar Itens Financeiros no Fornecedor
Local aIFCli		:= {}
Local nItemAcordo	:= 0
Local nFormas    	:= 0
Local oModelG3Q 	:= oModel:GetModel("G3Q_ITENS")
Local oModelG3R 	:= oModel:GetModel("G3R_ITENS")
Local oModelG9KA	:= oModel:GetModel("G9KA_ITENS")
Local oModelG9KB	:= oModel:GetModel("G9KB_ITENS")
Local oModelAcdCli := oModel:GetModel("G48A_ITENS")
Local oModelAcdFor := oModel:GetModel("G48B_ITENS")
Local nSinal       := 0
Local nItemCli     := "00"
Local nItemFor     := "00"
Local nSeq         := 0
Local nItDmFin     := 0
Local aDm          := {}
Local nLinAtu	  	:= 0
Local lComServ	 	:= .F.
Local lAtuG3Q		:= !( oModel:GetModel( 'G3Q_ITENS' ):CanUpdateLine() )
Local lAtuG3R		:= !( oModel:GetModel( 'G3R_ITENS' ):CanUpdateLine() )
Local nX			:= 0
Local nTxCambCli	:= 0	
Local nTxCambFor	:= 0


//Cria G9K se não tiver
If oModelG9KA:Length() == 1 .And. Empty(oModelG9KA:GetValue("G9K_ITEM")) .And. oModelG9KB:Length() == 1 .And. Empty(oModelG9KB:GetValue("G9K_ITEM"))
	T034DmFin(oModel)
EndIf

oModel:GetModel( 'G3Q_ITENS' ):SetNoUpdateLine( .F. )
oModel:GetModel( 'G3R_ITENS' ):SetNoUpdateLine( .F. )


oModelG9KA:SetNoInsertLine(.F.)
oModelG9KA:SetNoDeleteLine(.F.)

oModelG9KB:SetNoInsertLine(.F.)
oModelG9KB:SetNoDeleteLine(.F.)

For nFormas := 1 To oModelG9KA:Length()
	oModelG9KA:GoLine(nFormas)
	If !oModelG9KA:isDeleted()
		oModelG9KA:SetValue("G9K_VALOR",0)
		If oModelG9KA:GetValue("G9K_VLPERC") > 0
			nSinal := Iif(oModelG3Q:GetValue("G3Q_OPERAC") == "2",-1,1)
			//Se faturado na visão do fornecedor, a TAXA DU deve ir para a parte faturada
			If T34IsFatur( oModel, 2 )
				oModelG9KA:SetValue("G9K_VALOR",TUR34ROUND(((oModelG3Q:GetValue("G3Q_PRECAG") * oModelG3Q:GetValue("G3Q_TXCAMB") * nSinal) - oModelG3Q:GetValue("G3Q_TAXADU")) * (oModelG9KA:GetValue("G9K_VLPERC")/100),"G9K_VALOR"))
			Else
				oModelG9KA:SetValue("G9K_VALOR",TUR34ROUND((oModelG3Q:GetValue("G3Q_PRECAG") * oModelG3Q:GetValue("G3Q_TXCAMB")) * (oModelG9KA:GetValue("G9K_VLPERC")/100) * nSinal,"G9K_VALOR"))
			EndIf
		EndIf
		If nItemCli < oModelG9KA:GetValue("G9K_ITEM")
			nItemCli := oModelG9KA:GetValue("G9K_ITEM")
		EndIf
	EndIf
Next nFormas

For nFormas := 1 To oModelG9KB:Length()
	oModelG9KB:GoLine(nFormas)
	If !oModelG9KB:isDeleted()
		oModelG9KB:SetValue("G9K_VALOR",0)
		If oModelG9KB:GetValue("G9K_VLPERC") > 0
			nSinal := Iif(oModelG3R:GetValue("G3R_OPERAC") == "2",1,-1)
			//Se faturado na visão do fornecedor, a TAXA DU deve ir para a parte faturada
			If T34IsFatur( oModel, 2 )
				oModelG9KB:SetValue("G9K_VALOR",TUR34ROUND(((oModelG3R:GetValue("G3R_VLRSER") * oModelG3R:GetValue("G3R_TXCAMB") * nSinal) + oModelG3R:GetValue("G3R_TAXADU")) * (oModelG9KB:GetValue("G9K_VLPERC")/100),"G9K_VALOR"))
			Else
				oModelG9KB:SetValue("G9K_VALOR",TUR34ROUND(((oModelG3R:GetValue("G3R_VLRSER") * oModelG3R:GetValue("G3R_TXCAMB") * nSinal)) * (oModelG9KB:GetValue("G9K_VLPERC")/100),"G9K_VALOR"))
			EndIf
		EndIf
		If nItemFor < oModelG9KB:GetValue("G9K_ITEM")
			nItemFor := oModelG9KB:GetValue("G9K_ITEM")
		EndIf
	EndIf
Next nFormas

nLinAtu := oModelAcdCli:GetLine()

For nItemAcordo := 1 To oModelAcdCli:Length()

	aDm := {}
	oModelAcdCli:GoLine(nItemAcordo)

	If !oModelAcdCli:isDeleted() .And. oModelAcdCli:GetValue("G48_STATUS") <> "3" .And. !oModelAcdCli:GetValue("G48_CLASS") $ "V01|C09|C08|C11|"
		If oModelAcdCli:GetValue("G48_VLACD") <> 0 .And. oModelAcdCli:GetValue("G48_TPACD") <> "3"
			nSinal := Iif(oModelAcdCli:GetValue("G48_TPACD") == "1",1,-1)
			If oModelAcdCli:GetValue("G48_COMSER") == "1" 
				For nItDmFin := 1 To oModelG9KA:Length()
					oModelG9KA:GoLine(nItDmFin)
					If !oModelG9KA:isDeleted()	
						//Sistema tenta alocar os acordos com serviço no caso de rateio da FOP
						If oModelG9KA:GetValue("G9K_TPFOP") == "1" 
							If oModelG9KA:GetValue("G9K_MODO") == "2"
								aAdd(aDm,{"01",nItDmFin}) //1º Na Intermedicao Faturada
							Else
								aAdd(aDm,{"02",nItDmFin}) //2º Na intermediacao POS
							EndIf
						ElseIf oModelG9KA:GetValue("G9K_TPFOP") == "2" .And. oModelG9KA:GetValue("G9K_VLPERC") > 0
							If oModelG9KA:GetValue("G9K_MODO") == "2"
								aAdd(aDm,{"03",nItDmFin}) //3º No Direto Agencia Faturado
							ElseIf oModelG9KA:GetValue("G9K_MODO") == "1"
								aAdd(aDm,{"04",nItDmFin}) //4º No Direto Agencia POS
							Else
								aAdd(aDm,{"05",nItDmFin}) //5º No Direto Agencia Apuração (escolhido)
							EndIf
						ElseIf oModelG9KA:GetValue("G9K_TPFOP") == "2" .And. oModelG9KA:GetValue("G9K_VLPERC") <= 0
							aAdd(aDm,{"06",nItDmFin}) //6º No Direto Agencia Apuração (de Receita) 
						EndIf
					EndIf
				Next nItDmFin
			Else // Receita que não é com serviço
				For nItDmFin := 1 To oModelG9KA:Length()
					oModelG9KA:GoLine(nItDmFin)
					If !oModelG9KA:isDeleted()	
						//Sistema tenta alocar os acordos na apuração no caso de rateio da FOP
						If oModelG9KA:GetValue("G9K_TPFOP") == "2" .And. oModelG9KA:GetValue("G9K_VLPERC") <= 0
							aAdd(aDm,{"01",nItDmFin}) //6º No Direto Agencia Apuração (de Receita) 
						EndIf
					EndIf
				Next nItDmFin	
			EndIf
						
			If Len(aDm) > 0 //Tenta colcar a receita em alguma parcela do Demonstrativo
				aDm := ASort(aDm,,,{|x,y| x[1] < y[1] })
			  	oModelG9KA:GoLine(aDm[1,2])				
				oModelG9KA:SetValue("G9K_VALOR",TUR34ROUND((oModelAcdCli:GetValue("G48_VLACD") * oModelG3Q:GetValue("G3Q_TXCAMB") * nSinal) + oModelG9KA:GetValue("G9K_VALOR"),"G9K_VALOR"))
			Else //Senão conseguir cria um Direto Agencia via Apuração
				nSeq 		:= Val(oModelG9KA:GetValue("G9K_SEQ",oModelG9KA:Length())) + 1
				oModelG9KA:AddLine()
				oModelG9KA:SetValue("G9K_SEQ"		,StrZero(nSeq,2)		)
				oModelG9KA:SetValue("G9K_CLIFOR"	,"1"					)
				oModelG9KA:SetValue("G9K_ITEM"		,Soma1(nItemCli)		)
				oModelG9KA:SetValue("G9K_TPFOP"		,"2"					) //Direto Agencia
				oModelG9KA:SetValue("G9K_CONDPG"	,Space(TamSX3("G9K_CONDPG")[1])	)
				oModelG9KA:SetValue("G9K_VALOR"		,TUR34ROUND(oModelAcdCli:GetValue("G48_VLACD") * oModelG3Q:GetValue("G3Q_TXCAMB") * nSinal,"G9K_VALOR"))
				oModelG9KA:SetValue("G9K_MODO"		,"2"					) //Apuração
			EndIf
		EndIf
		
	//Se a classificação for TAXA DU, pode ser necessário criar o valor para o forncedor se a FOP diferente de intermediação	
	ElseIf !oModelAcdCli:isDeleted() .And. oModelAcdCli:GetValue("G48_STATUS") <> "3" .And. oModelAcdCli:GetValue("G48_CLASS") == "C11" 
		If !T34IsFatur( oModel, 2)	
			nTxCambCli	:= IIF( oModelG3Q:GetValue("G3Q_TXCAMB") > 0, oModelG3Q:GetValue("G3Q_TXCAMB"), 1 )	
			nTxCambFor	:= IIF( oModelG3R:GetValue("G3R_TXCAMB") > 0, oModelG3R:GetValue("G3R_TXCAMB"), 1 )

			aAdd(aIFCrossFor,{ 	'1',;
			 					'1',;
			 					IIf(oModelAcdCli:GetValue("G48_TPACD") == "1",1,-1),;
			 					oModelAcdCli:GetValue("G48_VLACD") * nTxCambCli / nTxCambFor  })
		Else
			//Se faturado, adiciona a TAXA DU na parte faturada
			aAdd(aIFCli		,{ 	'1',;
			 					'1',;
			 					IIF(oModelAcdCli:GetValue("G48_TPACD") == "1",1,-1),;
			 					oModelAcdCli:GetValue("G48_VLACD")  })
	
			
		EndIf 
	
	EndIf
	
Next nItemAcordo

oModelAcdCli:GoLine(nLinAtu)



//Adiciona a TAXA DU ao demonstrativo FATURADO do cliente
For nX := 1 to len( aIFCli )
	If oModelG9KA:SeekLine({ {"G9K_TPFOP",aIFCli[nX][1]},{"G9K_MODO",aIFCli[nX][2]} })
		oModelG9KA:SetValue("G9K_VALOR",TUR34ROUND(( aIFCli[nX][3] * aIFCli[nX][4] ) + oModelG9KA:GetValue("G9K_VALOR"),"G9K_VALOR"))
	Else
		If oModelG9KA:Length() == 1 .And. Empty(oModelG9KA:GetValue("G9K_ITEM"))
			nSeq := 1
		Else
			nSeq := Val(oModelG9KA:GetValue("G9K_SEQ",oModelG9KA:Length())) + 1
			oModelG9KA:AddLine()
		EndIf					
					
		oModelG9KA:SetValue("G9K_SEQ"		,StrZero(nSeq,TamSx3("G9K_SEQ")[1])	)
		oModelG9KA:SetValue("G9K_CLIFOR"	,"1"					)
		oModelG9KA:SetValue("G9K_ITEM"		,Soma1(nItemCli)		)
		oModelG9KA:SetValue("G9K_TPFOP"		,aIFCli[nX][1]		) 
		oModelG9KA:SetValue("G9K_CONDPG"	,Space(TamSX3("G9K_CONDPG")[1])	)
		oModelG9KA:SetValue("G9K_VALOR"		,TUR34ROUND( aIFCli[nX][3] * aIFCli[nX][4],"G9K_VALOR"))
		oModelG9KA:SetValue("G9K_MODO"		,aIFCli[nX][2]		) 
	EndIf
Next

//Adiciona a TAXA DU ao demonstrativo FATURADO do fornecedor
For nX := 1 to len( aIFCrossFor )
	If oModelG9KB:SeekLine({ {"G9K_TPFOP",aIFCrossFor[nX][1]},{"G9K_MODO",aIFCrossFor[nX][2]} })
		oModelG9KB:SetValue("G9K_VALOR",TUR34ROUND(( aIFCrossFor[nX][3] * aIFCrossFor[nX][4] ) + oModelG9KB:GetValue("G9K_VALOR"),"G9K_VALOR"))
	Else
		If oModelG9KB:Length() == 1 .And. Empty(oModelG9KB:GetValue("G9K_ITEM"))
			nSeq := 1
		Else
			nSeq := Val(oModelG9KB:GetValue("G9K_SEQ",oModelG9KB:Length())) + 1
			oModelG9KB:AddLine()
		EndIf					
					
		oModelG9KB:SetValue("G9K_SEQ"		,StrZero(nSeq,TamSx3("G9K_SEQ")[1])	)
		oModelG9KB:SetValue("G9K_CLIFOR"	,"2"					)
		oModelG9KB:SetValue("G9K_ITEM"		,Soma1(nItemFor)		)
		oModelG9KB:SetValue("G9K_TPFOP"		,aIFCrossFor[nX][1]		) 
		oModelG9KB:SetValue("G9K_CONDPG"	,Space(TamSX3("G9K_CONDPG")[1])	)
		oModelG9KB:SetValue("G9K_VALOR"		,TUR34ROUND( aIFCrossFor[nX][3] * aIFCrossFor[nX][4],"G9K_VALOR"))
		oModelG9KB:SetValue("G9K_MODO"		,aIFCrossFor[nX][2]		) 
	EndIf

Next

nLinAtu := oModelAcdFor:GetLine()

For nItemAcordo := 1 To oModelAcdFor:Length()

	oModelAcdFor:GoLine(nItemAcordo)

	If !oModelAcdFor:isDeleted() .And. oModelAcdFor:GetValue("G48_STATUS") <> "3" .And. oModelAcdFor:GetValue("G48_CLASS") <> 'C11'
		If oModelAcdFor:GetValue("G48_VLACD") <> 0 .And. oModelAcdFor:GetValue("G48_TPACD") <> "3"
			nSinal := Iif(oModelAcdFor:GetValue("G48_TPACD") == "1",1,-1)
			
			lComServ := .F.
			If oModelAcdFor:GetValue("G48_COMSER") == "1" 
				
				If oModelG9KB:SeekLine({ {"G9K_TPFOP","1"},{"G9K_MODO","1"} }) .Or. oModelG9KB:SeekLine({ {"G9K_TPFOP","1"},{"G9K_MODO","4"} })
					lComServ := .T.
				EndIf
				
			EndIf	
			
			If  lComServ
				oModelG9KB:SetValue("G9K_VALOR",TUR34ROUND((oModelAcdFor:GetValue("G48_VLACD") * oModelG3R:GetValue("G3R_TXCAMB") * nSinal) + oModelG9KB:GetValue("G9K_VALOR"),"G9K_VALOR"))
			Else
				If oModelG9KB:SeekLine({ {"G9K_TPFOP","2"},{"G9K_MODO","2"} })
					oModelG9KB:SetValue("G9K_VALOR",TUR34ROUND((oModelAcdFor:GetValue("G48_VLACD") * oModelG3R:GetValue("G3R_TXCAMB") * nSinal) + oModelG9KB:GetValue("G9K_VALOR"),"G9K_VALOR"))
				Else
					
					If oModelG9KB:Length() == 1 .And. Empty(oModelG9KB:GetValue("G9K_ITEM"))
						nSeq := 1
					Else
						nSeq 		:= Val(oModelG9KB:GetValue("G9K_SEQ",oModelG9KB:Length())) + 1
						oModelG9KB:AddLine()
					EndIf					
					
					oModelG9KB:SetValue("G9K_SEQ"		,StrZero(nSeq,TamSx3("G9K_SEQ")[1])	)
					oModelG9KB:SetValue("G9K_CLIFOR"	,"2"					)
					oModelG9KB:SetValue("G9K_ITEM"		,Soma1(nItemFor)		)
					oModelG9KB:SetValue("G9K_TPFOP"		,"2"					) //Direto Agencia
					oModelG9KB:SetValue("G9K_CONDPG"	,Space(TamSX3("G9K_CONDPG")[1])	)
					oModelG9KB:SetValue("G9K_VALOR"		,TUR34ROUND(oModelAcdFor:GetValue("G48_VLACD") * oModelG3R:GetValue("G3R_TXCAMB") * nSinal,"G9K_VALOR"))
					oModelG9KB:SetValue("G9K_MODO"		,"2"					) //Apuração
				EndIf
			EndIf
		EndIf
	EndIf
Next nItemAcordo

oModelAcdFor:GoLine(nLinAtu)

//Atualiza o valor líquido do fornecedor
oModelG3R:LoadValue( 'G3R_VLFIM', T34VlrFim( oModel, 2 ) )
oModelG3Q:LoadValue( 'G3Q_VLFIM', T34VlrFim( oModel, 1 ) )
T34TOTDM(oModel)

oModel:GetModel( 'G3Q_ITENS' ):SetNoUpdateLine( lAtuG3Q )
oModel:GetModel( 'G3R_ITENS' ):SetNoUpdateLine( lAtuG3R )

oModelG9KA:GoLine(1)
oModelG9KB:GoLine(1)

oModelG9KA:SetNoInsertLine(.T.)
oModelG9KA:SetNoDeleteLine(.T.)

oModelG9KB:SetNoInsertLine(.T.)
oModelG9KB:SetNoDeleteLine(.T.)

Return(Nil)


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34VldCart
	Validação da linha no grid de dados de cartões


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Static Function T34VldCart( oModelG4D, nLinha )
Local lRet 		:= .T.
Local nX			:=	0
Local nPropAtu	:= oModelG4D:GetValue("G4D_PROPRI")

If nPropAtu == "2" //Valida para ter apenas um Cartão da Agência
	For nX := 1 To oModelG4D:Length()
		If !oModelG4D:IsDeleted(nX)
			If nLinha <> nX .And. nPropAtu == oModelG4D:GetValue( 'G4D_PROPRI', nX)
				Help( ,, 'Help',, STR0155, 1, 0 ) //"É permitido o lançamento de apenas UM cartão da Agência."
				Return .F.
			EndIf
		Endif
	Next nX
EndIf

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34VldG3Q
	Validação das entidades adicionais preenchidas por integrações


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function T34VldG3Q()

Local lRetorna := .T.
Local lTemObg  := .F.
Local oModAct  := FwModelActive()
Local nx       := 0
Local ny       := 0
Local aObrig   := {}
Local lObrigat := .F.
Local cCliEAD  := ""
Local clojEAD  := ""
Local cSegEAD  := ""
Local cTipEAD  := ""
Local aSaveLines	:= FWSaveRows()

If !IsInCallStack('TURA040') .And. !IsInCallStack('TURA048')

	G3F->(dbSetOrder())

	If ValType(oModAct) == "O"
		For nx := 1 To oModAct:GetModel("G3S_ITENS"):Length() //passageiros
			
			oModAct:GetModel("G3S_ITENS"):GoLine(nx)
			
			If !oModAct:GetModel("G3S_ITENS"):IsDeleted()
			
				lObrigat := .F.
				For ny := 1 To oModAct:GetModel("G4B_ITENS"):Length() //entidades adicionais do passageiro
					oModAct:GetModel("G4B_ITENS"):GoLine(ny)
					If !oModAct:GetModel("G4B_ITENS"):IsDeleted()
						If Tura34VlEnt(oModAct:GetModel("G3Q_ITENS" ):GetValue("G3Q_CLIENT"),;
										oModAct:GetModel("G4B_ITENS"):GetValue("G4B_LOJA"),;
										oModAct:GetModel("G4B_ITENS"):GetValue("G4B_TPENT"),;
										@lObrigat)
							If lObrigat .and. Empty(oModAct:GetModel("G4B_ITENS"):GetValue("G4B_ITEM")) .And. IIF(FWIsInCallStack("T039ALTRV") .OR. FWIsInCallStack("TA39ALTFOP") .Or. FWIsInCallStack("TA39CAlFOP"), T34vldEAd(oModAct), .T.)
								lRetorna := .F.
								Help(,,"Tura34EntAdic",,STR0164+": "+ Alltrim(oModAct:GetModel("G3S_ITENS"):GetValue("G3S_CODPAX"))+;
									Chr(13)+ Chr(10)+;
									Alltrim(TRX3TitDsc('G4B_TITUL'))+": "+ Alltrim(oModAct:GetModel("G4B_ITENS"):GetValue("G4B_TITUL")),1,0)//"Preencha a Entidade Obrigatória para o passageiro"
								Exit 
							EndIf
						EndIf
					EndIf
				Next
			EndIf
		Next
	
	EndIf
EndIf
FWRestRows( aSaveLines )
Return(lRetorna)


//------------------------------------------------------------------------------
/*/{Protheus.doc} TUR34ROUND
	Atualiza valores do Demostrativo Financeiro


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function TUR34ROUND(nValor,cCampo)

Local nValRet := nValor

If TamSX3(cCampo)[2] > 0
	nValRet := Round(nValor,TamSX3(cCampo)[2])
EndIf

Return(nValRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura034G4E
	
Inicializador Padrão (DICIONARIO) do campo G4E_DESMOT


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura034G4E()

Local oModel  := FwModelActive()
Local cRetult := ""
Local cMotRet := ""

If oModel:GetOperation() <> MODEL_OPERATION_INSERT
	cMotRet := AllTrim(Posicione("G8P",1,xFilial("G8P")+G4E->G4E_MOTREE,"G8P->G8P_DESCR"))
EndIf

Return(cMotRet)

//------------------------------------------------------------------------
/*{Protheus.doc} T034GRAVA()

 Gravação do model.
 

@sample 	T034GRAVA() 
@return  	  
@author  	Simone Mie Sato Kakinoana
@since   	23/03/2016
@version  	12.1.8
*/
//------------------------------------------------------------------------------------------
Function T034GRAVA( oModel )
		
Local lRet			:= .T.

Local lOnLine		:= .T.
Local lMostrLanc	:= .T.
Local lAglutLanc	:= .F.

Pergunte("TURA034",.F.)

lOnLine 	:= Iif(mv_par01 == 1,.T.,.F.)
lMostrLanc	:= Iif(mv_par02 == 1,.T.,.F.)
lAglutLanc	:= Iif(mv_par03 == 1,.T.,.F.)

BEGIN TRANSACTION

If oModel:GetOperation() == MODEL_OPERATION_DELETE
	T034CtbExc(oModel,lOnLine,lMostrLanc,lAglutLanc)
	If FWHasEAI("TURA034") .and. !FWHasEAI("TURA034", .T.) 
		T034DelXXF(.T.)
	EndIf
	lRet := FWFormCommit( oModel )
ElseIf oModel:GetOperation() == MODEL_OPERATION_INSERT	 
	lRet := FWFormCommit( oModel)
	If lRet .and. lOnLine
		T034CtbInc(oModel,lOnLine,lMostrLanc,lAglutLanc)
	EndIf
ElseIf  oModel:GetOperation() == MODEL_OPERATION_UPDATE
	If FWHasEAI("TURA034") .and. !FWHasEAI("TURA034", .T.) 
		T034DelXXF(.F.)
	EndIf
	lRet := T034CtbAlt(oModel,lOnLine,lMostrLanc,lAglutLanc)
EndIf

END TRANSACTION 

Return(lRet)

//------------------------------------------------------------------------
/*{Protheus.doc} T034CtbInc(oModel,lOnLine,lMostrLanc,lAglutLanc)

 Contabilização da rotina de inclusão.
 

@sample 	T034CtbInc(oModel)
@return  	  
@author  	Simone Mie Sato Kakinoana
@since   	24/03/2016
@version  	12.1.8
*/
//------------------------------------------------------------------------------------------
Function T034CtbInc(oModel,lOnLine,lMostrLanc,lAglutLanc)
		
Local aFlagCTB 	:= {}

Local nPosReg			:= 0

Local cPadT00	 	:= "T00"
Local cPadT02    	:= "T02"
Local cPadT04    	:= "T04"
Local cPadT06   	:= "T06"             
Local cPadT08    	:= "T08"
Local cPadT10    	:= "T10"
Local cPadT12   	:= "T12"
Local cPadT14   	:= "T14"
Local cLoteTur	 	:= LoteCont("TUR")
Local cAliasG3Q  	:= ""
Local cAliasG3R 	:= ""
Local cAliasG48 	:= ""
Local cAliasG4C  	:= ""
Local cNumId		:= ""
Local cIdItem		:= ""
Local cNumSeq		:= ""
Local cOpera		:= ""

Local lPadT00		:= VerPadrao(cPadT00)
Local lPadT02		:= VerPadrao(cPadT02)
Local lPadT04		:= VerPadrao(cPadT04) 	
Local lPadT06		:= VerPadrao(cPadT06)
Local lPadT08		:= VerPadrao(cPadT08)
Local lPadT10		:= VerPadrao(cPadT10)
Local lPadT12		:= VerPadrao(cPadT12)
Local lPadT14		:= VerPadrao(cPadT14)
Local lUsaFlag		:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)

Local oModelG3P		:= Nil
Local oModelG3Q		:= Nil
Local oModelG4CA  	:= Nil
Local oModelG4CB  	:= Nil

Private cArquivo  	:= ""
Private nHdlPrv		:= 0
Private nTotal	 		:= 0

Private LanceiCtb		:= .F.

oModelG3P	:= oModel:GetModel("G3P_FIELDS")
cNumId		:= oModelG3P:GetValue("G3P_NUMID")

oModelG3Q	:= oModel:GetModel("G3Q_ITENS")

oModelG4CA := oModel:GetModel("G4CA_ITENS")
oModelG4CB := oModel:GetModel("G4CB_ITENS")

nHdlPrv := HeadProva(cLoteTur,"TURA034",Substr(cUsuario,7,6),@cArquivo)

cAliasG4C 	:= GetNextAlias()

If Select(cAliasG4C) > 0  
	dbSelectArea(cAliasG4C)
	dbCloseArea()
EndIf
		
BeginSql Alias cAliasG4C 
		
SELECT *		
FROM %Table:G4C% G4C
WHERE G4C_FILIAL = %xFilial:G4C%
		AND G4C.%notDel%
		AND G4C_NUMID =%Exp:cNumID%		
		AND G4C_CONORI = ''		
		AND G4C_STATUS <> '4'
		AND G4C_LA <> 'S'
ORDER BY G4C_CLIFOR 
		
EndSql			
		
While (cAliasG4C)->( !EOF() )

	DbSelectArea("G4C")
	G4C->(dbSetOrder(2))
	If G4C->(DbSeek(xFilial("G4C")+ (cAliasG4C)->G4C_IDIF))
	
		G3Q->(DbSetOrder(1))
		If G3Q->(DbSeek(xFilial("G3Q")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ))
		
			//Verifica se existe bloqueio por processo.  
			If !CtbValiDt(,G3Q->G3Q_EMISS,.F.,,,{"TUR001"},)//VERIFICAR SE SERÁ G3Q_EMISS, G3Q_DTINC
				(cAliasG4C)->( DbSkip() )
				Loop	
			EndIf
			
		EndIf

		If (cAliasG4C)->G4C_TIPO == "1"	 //1=Venda                                                                        
			
			If (cAliasG4C)->G4C_CLIFOR == "1"	//Cliente
				G3Q->(DbSetOrder(1))
				If G3Q->(DbSeek(xFilial("G3Q")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ))
					If lPadT00
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif
					
						nTotal += DetProva(nHdlPrv,cPadT00,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf		
				EndIf				
			Else					//Fornecedor
				G3R->(DbSetOrder(1))
				If G3R->(DbSeek(xFilial("G3R")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ))
					If lPadT02
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif
							
						nTotal += DetProva(nHdlPrv,cPadT02,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf
				EndIf
			EndIf
			
		ElseIf (cAliasG4C)->G4C_TIPO $ "2/5" //2=Reembolso;5=Breakage
		
			If (cAliasG4C)->G4C_CLIFOR == "1" //Cliente
				G3Q->(DbSetOrder(1))
				If G3Q->(DbSeek(xFilial("G3Q")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ))
					If lPadT08
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif
																
						nTotal += DetProva(nHdlPrv,cPadT08,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf
				EndIf
			Else
				G3R->(DbSetOrder(1))
				If G3R->(DbSeek(xFilial("G3R")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ))
					If lPadT10
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif
									
						nTotal += DetProva(nHdlPrv,cPadT10,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf
				EndIf				
			EndIf
						
		ElseIf (cAliasG4C)->G4C_TIPO $ "3" //3=Receita 
		
			G48->(DbSetOrder(1))
			If G48->(DbSeek(xFilial("G48")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ+(cAliasG4C)->G4C_APLICA+(cAliasG4C)->G4C_NUMACD))
				If (cAliasG4C)->G4C_CLIFOR == "1"	//Cliente
					If lPadT04
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif
							
						nTotal += DetProva(nHdlPrv,cPadT04,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf
				Else
					If lPadT06
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif
					
						nTotal += DetProva(nHdlPrv,cPadT06,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf						
				EndIf
			EndIf
			
		ElseIf (cAliasG4C)->G4C_TIPO $ "4" //4=Abat. Receita
		
			G48->(DbSetOrder(1))
			If G48->(DbSeek(xFilial("G48")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ+(cAliasG4C)->G4C_APLICA+(cAliasG4C)->G4C_NUMACD))
				If (cAliasG4C)->G4C_CLIFOR == "1"
					If lPadT12
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif
						
						nTotal += DetProva(nHdlPrv,cPadT12,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf
				Else	
					If lPadT14
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif
						
						nTotal += DetProva(nHdlPrv,cPadT14,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf
				EndIf
			EndIf
								
		EndIf
	
		If LanceiCtb // Vem do DetProva
			If !lUsaFlag
				RecLock("G4C")
				G4C->G4C_LA    := "S"
				MsUnlock( )
			EndIf
		ElseIf lUsaFlag
			If (nPosReg  := aScan(aFlagCTB,{ |x| x[4] == G4C->(Recno()) }))>0
				aFlagCTB := Adel(aFlagCTB,nPosReg)
				aFlagCTB := aSize(aFlagCTB,Len(aFlagCTB)-1)
			Endif
		EndIf
											
	EndIf
 
	(cAliasG4C)->( DbSkip() )
End
	
(cAliasG4C)->(dbCloseArea()) //fechar a area
	
If nHdlPrv > 0 .And. nTotal > 0
	RodaProva(nHdlPrv,nTotal)
	cA100Incl(cArquivo, nHdlPrv, 3, cLoteTur, lMostrLanc, lAglutLanc,,,,@aFlagCTB,,)
	cArquivo	:= ""
	nHdlPrv	:= 0
	nTotal		:= 0
Endif

aFlagCTB := {}
		
Return
//------------------------------------------------------------------------
/*{Protheus.doc} T034CtbExc(oModel,lOnLine,lMostrLanc,lAglutLanc)

 Contabilização da rotina de exclusão.

@sample 	T034CtbExc(oModel)
@return  	  
@author  	Simone Mie Sato Kakinoana
@since   	28/03/2016
@version  	12.1.8
*/
//------------------------------------------------------------------------------------------
Function T034CtbExc(oModel,lOnLine,lMostrLanc,lAglutLanc)
		
Local aFlagCTB 	:= {}

Local nPosReg			:= 0		
		
Local cPadT01	 	:= "T01"
Local cPadT03    	:= "T03"
Local cPadT05    	:= "T05"
Local cPadT07    	:= "T07"             
Local cPadT09	 	:= "T09"
Local cPadT11    	:= "T11"
Local cPadT13    	:= "T13"
Local cPadT15    	:= "T15"             
Local cLoteTur	   	:= LoteCont("TUR")
Local cAliasG4C 	:= ""
Local cAliasG3Q 	:= ""
Local cAliasG3R 	:= ""
Local cAliasG48 	:= ""
Local cNumId		:= ""
Local cOperacao	:= ""

Local lPadT01    := VerPadrao(cPadT01)
Local lPadT03    := VerPadrao(cPadT03)
Local lPadT05    := VerPadrao(cPadT05) 	
Local lPadT07    := VerPadrao(cPadT07)
Local lPadT09    := VerPadrao(cPadT09)
Local lPadT11    := VerPadrao(cPadT11)
Local lPadT13    := VerPadrao(cPadT13) 	
Local lPadT15    := VerPadrao(cPadT15)
Local lUsaFlag		:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)

Local oModelG3P	:= Nil
Local oModelG3Q	:= Nil

Private cArquivo  := ""
Private nHdlPrv	:= 0
Private nTotal	 	:= 0
Private LanceiCtb		:= .F.

oModelG3P	:= oModel:GetModel("G3P_FIELDS")
cNumId		:= oModelG3P:GetValue("G3P_NUMID")

oModelG3Q	:= oModel:GetModel("G3Q_ITENS")
cOperacao	:= oModelG3Q:GetValue("G3Q_OPERAC")

nHdlPrv := HeadProva(cLoteTur,"TURA034",Substr(cUsuario,7,6),@cArquivo)

cAliasG4C 	:= GetNextAlias()

If Select(cAliasG4C) > 0  
	dbSelectArea(cAliasG4C)
	dbCloseArea()
EndIf
		
BeginSql Alias cAliasG4C 
		
SELECT *		
FROM %Table:G4C% G4C
WHERE G4C_FILIAL = %xFilial:G4C%
		AND G4C.%notDel%
		AND G4C_NUMID =%Exp:cNumID%		
		AND G4C_CONORI = ''		
		AND G4C_STATUS <> '4'		
		AND G4C_LA = 'S'
ORDER BY G4C_CLIFOR		
EndSql			
		
While (cAliasG4C)->( !EOF() )

	DbSelectArea("G4C")
	G4C->(dbSetOrder(2))
	If G4C->(DbSeek(xFilial("G4C")+ (cAliasG4C)->G4C_IDIF))

		G3Q->(DbSetOrder(1))
		If G3Q->(DbSeek(xFilial("G3Q")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ))		
			//Verifica se existe bloqueio por processo.  
			If !CtbValiDt(,G3Q->G3Q_EMISS,,,,{"TUR001"},)//VERIFICAR SE SERÁ G3Q_EMISS, G3Q_DTINC
				(cAliasG4C)->( DbSkip() )
				Loop	
			EndIf			
		EndIf
	
		If (cAliasG4C)->G4C_TIPO == "1"	 //1=Venda                                                                        
			
			If (cAliasG4C)->G4C_CLIFOR == "1"	//Cliente
				G3Q->(DbSetOrder(1))
				If G3Q->(DbSeek(xFilial("G3Q")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ))
					If lPadT01
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif
											
						nTotal += DetProva(nHdlPrv,cPadT01,"TURA034",cLoteTur,,,,,,,,@aFlagCTB) 
					EndIf		
				EndIf				
			Else					//Fornecedor
				G3R->(DbSetOrder(1))
				If G3R->(DbSeek(xFilial("G3R")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ))
					If lPadT03
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif					
					
						nTotal += DetProva(nHdlPrv,cPadT03,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf
				EndIf
			EndIf
			
		
		ElseIf (cAliasG4C)->G4C_TIPO $ "2/5" //2=Reembolso;5=Breakage
			If (cAliasG4C)->G4C_CLIFOR == "1"
				G3Q->(DbSetOrder(1))
				If G3Q->(DbSeek(xFilial("G3Q")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ))
					If lPadT09
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif					
					
						nTotal += DetProva(nHdlPrv,cPadT09,"TURA034",cLoteTur,,,,,,,,@aFlagCTB) 
					EndIf
				EndIf			
			Else
				G3R->(DbSetOrder(1))
				If G3R->(DbSeek(xFilial("G3R")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ))
					If lPadT11
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif					
									
						nTotal += DetProva(nHdlPrv,cPadT11,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf
				EndIf								
			EndIf
						
		ElseIf (cAliasG4C)->G4C_TIPO $ "3" //3=Receita 
		
			G48->(DbSetOrder(1))
			If G48->(DbSeek(xFilial("G48")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ+(cAliasG4C)->G4C_APLICA+(cAliasG4C)->G4C_NUMACD))
				If (cAliasG4C)->G4C_CLIFOR == "1"
					If lPadT05
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif					
								
						nTotal += DetProva(nHdlPrv,cPadT05,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					Endif
				Else	
					If lPadT07
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif					
								
						nTotal += DetProva(nHdlPrv,cPadT07,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf						
				EndIf				
			EndIf
			
		ElseIf (cAliasG4C)->G4C_TIPO $ "4" //4=Abat. Receita
		
			G48->(DbSetOrder(1))
			If G48->(DbSeek(xFilial("G48")+ (cAliasG4C)->G4C_NUMID+(cAliasG4C)->G4C_IDITEM+(cAliasG4C)->G4C_NUMSEQ+(cAliasG4C)->G4C_APLICA+(cAliasG4C)->G4C_NUMACD))
				If (cAliasG4C)->G4C_CLIFOR == "1"
					If lPadT13
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif					
						
						nTotal += DetProva(nHdlPrv,cPadT13,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					Endif
				Else
					If lPadT15
						If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
							aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
						Endif					
					
						nTotal += DetProva(nHdlPrv,cPadT15,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
					EndIf					
				EndIf
			EndIf
								
		EndIf
		
		If LanceiCtb // Vem do DetProva
			If !lUsaFlag
				RecLock("G4C")
				G4C->G4C_LA    := " "
				MsUnlock( )
			EndIf
		ElseIf lUsaFlag
			If (nPosReg  := aScan(aFlagCTB,{ |x| x[4] == G4C->(Recno()) }))>0
				aFlagCTB := Adel(aFlagCTB,nPosReg)
				aFlagCTB := aSize(aFlagCTB,Len(aFlagCTB)-1)
			Endif
		EndIf
	
	EndIf
 
	(cAliasG4C)->( DbSkip() )
End
	
(cAliasG4C)->(dbCloseArea()) //fechar a area
	
If nHdlPrv > 0 .And. nTotal > 0
	RodaProva(nHdlPrv,nTotal)	
	cA100Incl(cArquivo, nHdlPrv, 3, cLoteTur, lMostrLanc, lAglutLanc,,,,@aFlagCTB,,)
	cArquivo	:= ""
	nHdlPrv	:= 0
	nTotal		:= 0
Endif

aFlagCTB	:= {}		
Return

//------------------------------------------------------------------------
/*{Protheus.doc} T034CtbAlt(oModel,lOnLine,lMostrLanc,lAglutLanc)

 Contabilização da rotina de Alteração
 

@sample 	T034CtbAlt(oModel)
@return  	  
@author  	Simone Mie Sato Kakinoana
@since   	30/03/2016
@version  	12.1.8
*/
//------------------------------------------------------------------------------------------
Function T034CtbAlt(oModel,lOnLine,lMostrLanc,lAglutLanc)

Local aFlagCTB 	:= {}

Local nPosReg		:= 0
		
Local cPadT00	 	:= "T00"
Local cPadT01	 	:= "T01"
Local cPadT02    	:= "T02"
Local cPadT03    	:= "T03"
Local cPadT04    	:= "T04"
Local cPadT05    	:= "T05"
Local cPadT06   	:= "T06"
Local cPadT07    	:= "T07"             
Local cPadT08    	:= "T08"
Local cPadT09	 	:= "T09"
Local cPadT10    	:= "T10"
Local cPadT11    	:= "T11"
Local cPadT12   	:= "T12"
Local cPadT13    	:= "T13"
Local cPadT14   	:= "T14"
Local cPadT15    	:= "T15"             

Local cLoteTur	 		:= LoteCont("TUR")
Local cAliasG3Q  		:= ""
Local cAliasG3R 		:= ""
Local cAliasG48 		:= ""
Local cAliasG4C  		:= ""
Local cNumId			:= ""
Local cIdItem			:= ""
Local cNumSeq			:= ""
Local cOpera			:= ""

Local lPadT00    		:= VerPadrao(cPadT00)
Local lPadT01			:= VerPadrao(cPadT01)
Local lPadT02    		:= VerPadrao(cPadT02)
Local lPadT03			:= VerPadrao(cPadT03)
Local lPadT04    		:= VerPadrao(cPadT04)
Local lPadT05			:= VerPadrao(cPadT05) 	
Local lPadT06			:= VerPadrao(cPadT06)
Local lPadT07			:= VerPadrao(cPadT07)
Local lPadT08			:= VerPadrao(cPadT08)
Local lPadT09			:= VerPadrao(cPadT09)
Local lPadT10			:= VerPadrao(cPadT10)
Local lPadT11			:= VerPadrao(cPadT11)
Local lPadT12			:= VerPadrao(cPadT12)
Local lPadT13    		:= VerPadrao(cPadT13)
Local lPadT14			:= VerPadrao(cPadT14)
Local lPadT15  	  	:= VerPadrao(cPadT15)
Local lUsaFlag			:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)

Local oModelG3P		:= Nil
Local oModelG3Q		:= Nil
Local oModelG4CA  	:= Nil
Local oModelG4CB  	:= Nil

Local nA				:= 0 
Local nI				:= 0 
Local lRet				:= .T.
Private cArquivo  	:= ""
Private nHdlPrv		:= 0
Private nTotal	 		:= 0
Private LanceiCtb		:= .F.

oModelG3P	:= oModel:GetModel("G3P_FIELDS")
cNumId		:= oModelG3P:GetValue("G3P_NUMID")

oModelG3Q	:= oModel:GetModel("G3Q_ITENS")

oModelG4CA := oModel:GetModel("G4CA_ITENS")
oModelG4CB := oModel:GetModel("G4CB_ITENS")

nHdlPrv := HeadProva(cLoteTur,"TURA034",Substr(cUsuario,7,6),@cArquivo)

For nA	:= 1 to oModelG3Q:Length()
	oModelG3Q:GoLine( nA )

	//Itens de Cliente
	For nI := 1 To  oModelG4CA:Length()
			
		oModelG4CA:GoLine( nI )
			
		If oModelG4CA:IsDeleted()	//Gera os lançamentos de estorno
			//Procurar no G4C, só gera lançamento contábil de estorno, se existir no G4C e se foi contabilizado
			
		    DbSelectArea("G4C")		    
			G4C->(dbSetOrder(2))
			If G4C->(DbSeek(xFilial("G4C")+	oModelG4CA:GetValue("G4C_IDIF")	))
			
				//Só estorna os que foram contabilizados	
				If G4C->G4C_LA <> 'S'
					Loop
				EndIf
				
				If oModelG4CA:GetValue("G4C_TIPO") == "1"	//Venda
				
					G3Q->(DbSetOrder(1))
					If G3Q->(DbSeek(xFilial("G3Q")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ))
						If lPadT01
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
								aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
							Endif
							
							nTotal += DetProva(nHdlPrv,cPadT01,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
						EndIf		
					EndIf
				
				ElseIf oModelG4CA:GetValue("G4C_TIPO") $ "2/5"//2=Reembolso;5=Breakage
				
					G3Q->(DbSetOrder(1))
					If G3Q->(DbSeek(xFilial("G3Q")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ))
						If lPadT03
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
								aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
							Endif
						
							nTotal += DetProva(nHdlPrv,cPadT03,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
						EndIf		
					EndIf
								
				ElseIf oModelG4CA:GetValue("G4C_TIPO") $ "3"//Receita
						
					G48->(DbSetOrder(1))
					If G48->(DbSeek(xFilial("G48")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ+G4C->G4C_APLICA+G4C->G4C_NUMACD))
						If lPadT05
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
								aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
							Endif
										 
							nTotal += DetProva(nHdlPrv,cPadT05,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
						EndiF
					EndIf	
					
				ElseIf oModelG4CA:GetValue("G4C_TIPO") $ "4"//Abat. Receita
					G48->(DbSetOrder(1))
					If G48->(DbSeek(xFilial("G48")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ+G4C->G4C_APLICA+G4C->G4C_NUMACD))
						If lPadT13
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
								aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
							Endif
										 
							nTotal += DetProva(nHdlPrv,cPadT13,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
						EndIf
					EndIf
				EndIf							
				If LanceiCtb // Vem do DetProva
					If !lUsaFlag
						RecLock("G4C")
						G4C->G4C_LA    := " "
						MsUnlock( )
					EndIf
				ElseIf lUsaFlag
					If (nPosReg  := aScan(aFlagCTB,{ |x| x[4] == G4C->(Recno()) }))>0
						aFlagCTB := Adel(aFlagCTB,nPosReg)
						aFlagCTB := aSize(aFlagCTB,Len(aFlagCTB)-1)
					Endif
				EndIf		    
			Endif	
		EndIf
	Next
	
	//Itens de Fornecedor
	For nI := 1 To  oModelG4CB:Length()
			
		oModelG4CB:GoLine( nI )
			
		If oModelG4CB:IsDeleted()	//Gera os lançamentos de estorno
		
		    //Procurar no G4C, só gera lançamento contábil de estorno, se existir no G4C e se foi contabilizado
		    DbSelectArea("G4C")		    
			G4C->(dbSetOrder(2))
			If G4C->(DbSeek(xFilial("G4C")+	oModelG4CB:GetValue("G4C_IDIF")	))
			
				//Só estorna os que foram contabilizados	
				If G4C->G4C_LA <> 'S'
					Loop
				EndIf
				
				
				If oModelG4CB:GetValue("G4C_TIPO") == "1"	//Venda
				
					G3R->(DbSetOrder(1))
					If G3R->(DbSeek(xFilial("G3R")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ))
						If lPadT03
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
								aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
							Endif
											
							nTotal += DetProva(nHdlPrv,cPadT03,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
						EndIf
					EndIf
				
				
				ElseIf oModelG4CB:GetValue("G4C_TIPO") $ "2/5"//2=Reembolso;5=Breakage
			
					G3R->(DbSetOrder(1))
					If G3R->(DbSeek(xFilial("G3R")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ))
						If lPadT09
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
								aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
							Endif
						
							nTotal += DetProva(nHdlPrv,cPadT09,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
						EndIf
					EndIf
				
								
				ElseIf oModelG4CB:GetValue("G4C_TIPO") $ "3"//Receita
						
					G48->(DbSetOrder(1))
					If G48->(DbSeek(xFilial("G48")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ+G4C->G4C_APLICA+G4C->G4C_NUMACD))
						If lPadT07
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
								aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
							Endif
										 
							nTotal += DetProva(nHdlPrv,cPadT07,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
						EndIf
					EndIf	
					
				ElseIf oModelG4CB:GetValue("G4C_TIPO") $ "4"//Abat. Receita
					G48->(DbSetOrder(1))
					If G48->(DbSeek(xFilial("G48")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ+G4C->G4C_APLICA+G4C->G4C_NUMACD))
						If lPadT15
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
								aAdd( aFlagCTB, {"G4C_LA", " ", "G4C", G4C->( Recno() ), 0, 0, 0} )
							Endif
										 
							nTotal += DetProva(nHdlPrv,cPadT15,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
						EndIf
					EndIf
				EndIf		
				If LanceiCtb // Vem do DetProva
					If !lUsaFlag
						RecLock("G4C")
						G4C->G4C_LA    := " "
						MsUnlock( )
					EndIf
				ElseIf lUsaFlag
					If (nPosReg  := aScan(aFlagCTB,{ |x| x[4] == G4C->(Recno()) }))>0
						aFlagCTB := Adel(aFlagCTB,nPosReg)
						aFlagCTB := aSize(aFlagCTB,Len(aFlagCTB)-1)
					Endif
				EndIf
			EndIf		    
		EndIf
	Next
Next	

//Grava o formulario
lRet := FWFormCommit( oModel )

If lRet .and. lOnLine
	For nA	:= 1 to oModelG3Q:Length()
		oModelG3Q:GoLine( nA )
	
		//Itens de Cliente
		For nI := 1 To  oModelG4CA:Length()
				
			oModelG4CA:GoLine( nI )
				
			If !oModelG4CA:IsDeleted()	//Gera os lançamentos de inclusão
			
			    //Procurar no G4C, só gera lançamento contábil de estorno, se existir no G4C e se foi contabilizado
			    DbSelectArea("G4C")		    
				G4C->(dbSetOrder(2))
				If G4C->(DbSeek(xFilial("G4C")+	oModelG4CA:GetValue("G4C_IDIF")	))
				
					//Só gera os lançamentos dos que ainda não foram contabilizados	
					If G4C->G4C_LA == 'S'
						Loop
					EndIf
			
					If oModelG4CA:GetValue("G4C_TIPO") == "1"	//Venda
					
						G3Q->(DbSetOrder(1))
						If G3Q->(DbSeek(xFilial("G3Q")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ))
							If G3Q->G3Q_OPERAC $ "1/3/4"
								If lPadT00
									If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
										aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
									Endif
								
									nTotal += DetProva(nHdlPrv,cPadT00,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
								EndIf		
							Else	
								If lPadT08
									If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
										aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
									Endif
								
									nTotal += DetProva(nHdlPrv,cPadT08,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
								Endif
							EndIf
						EndIf
					
					ElseIf oModelG4CA:GetValue("G4C_TIPO") $ "2/5"//2=Reembolso;5=Breakage
					
						G3R->(DbSetOrder(1))
						If G3R->(DbSeek(xFilial("G3R")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ))
							If G3R->G3R_OPERAC $ "1/3/4"		//1=Emissao;3=Reemissao;4=Venda Servicos Proprios
								If lPadT02
									If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
										aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
									Endif
								
									nTotal += DetProva(nHdlPrv,cPadT02,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
								EndIf
							Else								//2=Reembolso
								If lPadT10
									If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
										aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
									Endif

									nTotal += DetProva(nHdlPrv,cPadT10,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
								Endif
							EndIf
						EndIf
									
					ElseIf oModelG4CA:GetValue("G4C_TIPO") $ "3"//Receita
							
						G48->(DbSetOrder(1))
						If G48->(DbSeek(xFilial("G48")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ+G4C->G4C_APLICA+G4C->G4C_NUMACD))
							If lPadT04
								If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
									aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
								Endif

								nTotal += DetProva(nHdlPrv,cPadT04,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
							Endif
						EndIf	
						
					ElseIf oModelG4CA:GetValue("G4C_TIPO") $ "4"//Abat. Receita
						G48->(DbSetOrder(1))
						If G48->(DbSeek(xFilial("G48")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ+G4C->G4C_APLICA+G4C->G4C_NUMACD))
							If lPadT12				 
								If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
									aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
								Endif

								nTotal += DetProva(nHdlPrv,cPadT12,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
							Endif
						EndIf
					EndIf							
		    
					If LanceiCtb // Vem do DetProva
						If !lUsaFlag
							RecLock("G4C")
							G4C->G4C_LA    := "S"
							MsUnlock( )
						EndIf
					ElseIf lUsaFlag
						If (nPosReg  := aScan(aFlagCTB,{ |x| x[4] == G4C->(Recno()) }))>0
							aFlagCTB := Adel(aFlagCTB,nPosReg)
							aFlagCTB := aSize(aFlagCTB,Len(aFlagCTB)-1)
						Endif
					EndIf

				Endif	
			EndIf
		Next
	
		lContab		:= .F.
	//Itens de Fornecedor
		For nI := 1 To  oModelG4CB:Length()
				
			oModelG4CB:GoLine( nI )
				
			If !oModelG4CB:IsDeleted()	//Gera os lançamentos de inclusão
			
			    //Procurar no G4C, só gera lançamento contábil de estorno, se existir no G4C e se foi contabilizado
			    DbSelectArea("G4C")		    
				G4C->(dbSetOrder(2))
				If G4C->(DbSeek(xFilial("G4C")+	oModelG4CB:GetValue("G4C_IDIF")	))
				
					//Só gera os lançamentos dos que ainda não foram contabilizados	
					If G4C->G4C_LA == 'S'
						Loop
					EndIf
			
					If oModelG4CB:GetValue("G4C_TIPO") == "1"	//Venda
		
						G3R->(DbSetOrder(1))
						If G3R->(DbSeek(xFilial("G3R")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ))
							If G3R->G3R_OPERAC $ "1/3/4"		//1=Emissao;3=Reemissao;4=Venda Servicos Proprios
								If lPadT02
									If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
										aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
									Endif
								
									nTotal += DetProva(nHdlPrv,cPadT02,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
								EndIf
							Else								//2=Reembolso
								If lPadT10
									If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
										aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
									Endif
								
									nTotal += DetProva(nHdlPrv,cPadT10,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
								EndIf
							EndIf
						EndIf
					
					
					ElseIf oModelG4CB:GetValue("G4C_TIPO") $ "2/5"//2=Reembolso;5=Breakage
					
						G3Q->(DbSetOrder(1))
						If G3Q->(DbSeek(xFilial("G3Q")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ))
							If G3Q->G3Q_OPERAC $ "1/3/4"
								If lPadT00
									If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
										aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
									Endif
									
									nTotal += DetProva(nHdlPrv,cPadT00,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
								EndIf		
							Else	
								If lPadT08
									If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
										aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
									Endif
														
									nTotal += DetProva(nHdlPrv,cPadT08,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
								EndIf
							EndIf
						EndIf
					
									
					ElseIf oModelG4CB:GetValue("G4C_TIPO") $ "3"//Receita
							
						G48->(DbSetOrder(1))
						If G48->(DbSeek(xFilial("G48")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ+G4C->G4C_APLICA+G4C->G4C_NUMACD))
							If lPadT06
								If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
									aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
								Endif
											 
								nTotal += DetProva(nHdlPrv,cPadT06,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
							EndIf
						EndIf	
						
					ElseIf oModelG4CB:GetValue("G4C_TIPO") $ "4"//Abat. Receita
						G48->(DbSetOrder(1))
						If G48->(DbSeek(xFilial("G48")+ G4C->G4C_NUMID+G4C->G4C_IDITEM+G4C->G4C_NUMSEQ+G4C->G4C_APLICA+G4C->G4C_NUMACD))
							If lPadT14
								If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
									aAdd( aFlagCTB, {"G4C_LA", "S", "G4C", G4C->( Recno() ), 0, 0, 0} )
								Endif
											 
								nTotal += DetProva(nHdlPrv,cPadT14,"TURA034",cLoteTur,,,,,,,,@aFlagCTB)
							EndIf
						EndIf
					EndIf							
		   
					If LanceiCtb // Vem do DetProva
						If !lUsaFlag
							RecLock("G4C")
							G4C->G4C_LA    := "S"
							MsUnlock( )
						EndIf
					ElseIf lUsaFlag
						If (nPosReg  := aScan(aFlagCTB,{ |x| x[4] == G4C->(Recno()) }))>0
							aFlagCTB := Adel(aFlagCTB,nPosReg)
							aFlagCTB := aSize(aFlagCTB,Len(aFlagCTB)-1)
						Endif
					EndIf
				Endif	
			EndIf
		Next
	Next	
EndIf
	
If nHdlPrv > 0 .And. nTotal > 0
	RodaProva(nHdlPrv,nTotal)	
	cA100Incl(cArquivo, nHdlPrv, 3, cLoteTur, lMostrLanc, lAglutLanc,,,,@aFlagCTB,,)
	cArquivo	:= ""
	nHdlPrv	:= 0
	nTotal		:= 0
Endif
		
aFlagCTB	:= {}
		
Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} A034VLMod
Valida o formulario.

@author Simone Mie Sato Kakinoana
@since 11/04/2016
@version 1.0
@param oModel, objeto, (Descrição do par?etro)
@return ${return}, ${return_description}
/*/
//------------------------------------------------------------------------------------------
Static Function A034VLMod(oModel)
Local   nOperation  := oModel:GetOperation()
Local   lRet        := .T.

If (nOperation == MODEL_OPERATION_INSERT ) .Or. (nOperation == MODEL_OPERATION_DELETE ) .Or. ;
	(nOperation == MODEL_OPERATION_UPDATE )
	If !CtbValiDt(,dDataBASE,,,,{"TUR001"},)	
		lRet	:= .F.
	EndIf   
Endif

Return(lRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34When9k
	Função de tratamento do when da G9K_MODO


@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function T34When9k(oModelG9K)

Local oModel    	:= FwModelActive()
Local oModelG3Q	:= oModel:GetModel("G3Q_ITENS")
Local lRet 		:= .F.

If IsInCallStack("T34AtuDmFi") .Or. IsInCallStack("T034DmFin") .Or. ;
	(oModelG3Q:GetValue("G3Q_OPERAC") == "4" .And. oModelG9K:GetValue("G9K_TPFOP") == "2" .And. oModelG9K:GetValue("G9K_VLPERC") > 0)
	
	lRet 		:= .T.
	
EndIf
	
Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34CmpNVld
	Alimenta array aCmpNotVld

@since		13/04/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34CmpNVld()

Local aCampos := {}
Local aArea	:= GetArea()

dbSelectArea("G8B")
G8B->(dbSetOrder(1))
G8B->(dbGoTop())
While G8B->(!Eof()) 
	aAdd(aCampos,{AllTrim(G8B->G8B_DESTIN)})
	G8B->(dbSkip())
EndDo

aAdd(aCampos,{"G3Q_ATUIF"})
aAdd(aCampos,{"G3Q_ATUIFA"})
aAdd(aCampos,{"G3Q_TAXADU"})
aAdd(aCampos,{"G3Q_TOTREC"})
aAdd(aCampos,{"G3Q_STATUS"})
aAdd(aCampos,{"G3R_TOTREC"})
aAdd(aCampos,{"G3R_VLFIM"})

RestArea(aArea)

Return aCampos

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34aEntAcd
	Alimenta array aEntAcd

@since		13/04/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34aEntAcd()

Local aCampos := {}

AAdd(aCampos,{"G3Q"})
AAdd(aCampos,{"G3R"})
AAdd(aCampos,{"G3S"})
AAdd(aCampos,{"G3T"})
AAdd(aCampos,{"G3U"})
AAdd(aCampos,{"G3V"})
AAdd(aCampos,{"G3W"})
AAdd(aCampos,{"G3X"})
AAdd(aCampos,{"G3Y"})
AAdd(aCampos,{"G3Z"})
AAdd(aCampos,{"G40"})
AAdd(aCampos,{"G41"})
AAdd(aCampos,{"G42"})
AAdd(aCampos,{"G43"})
AAdd(aCampos,{"G44"})
AAdd(aCampos,{"G46"})
AAdd(aCampos,{"G47"})
AAdd(aCampos,{"G49"})
			
Return aCampos

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34CmpAtIF
	Alimenta array aCmpAtuIf

@since		13/04/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34CmpAtIF()

Local aCampos := {}

//Campos que ao ser atualizado refazem Item Financeiro
//G3Q - Item de Venda
aAdd(aCampos,{"G3Q_OPERAC"})
aAdd(aCampos,{"G3Q_DESPOP"})
aAdd(aCampos,{"G3Q_TPDOC"})
aAdd(aCampos,{"G3Q_DOC"})
aAdd(aCampos,{"G3Q_DTINC"})
aAdd(aCampos,{"G3Q_EMISS"})
aAdd(aCampos,{"G3Q_CLIENT"})
aAdd(aCampos,{"G3Q_LOJA"})
aAdd(aCampos,{"G3Q_PROD"})
aAdd(aCampos,{"G3Q_FORMPG"})
aAdd(aCampos,{"G3Q_MOEDCL"})
aAdd(aCampos,{"G3Q_TXCAMB"})
aAdd(aCampos,{"G3Q_TARIFA"})
aAdd(aCampos,{"G3Q_TAXA"})
aAdd(aCampos,{"G3Q_EXTRA"})
aAdd(aCampos,{"G3Q_DESTIN"})
aAdd(aCampos,{"G3Q_STATUS"})
aAdd(aCampos,{"G3Q_ACORDO"})
aAdd(aCampos,{"G3Q_SOLIC"})
aAdd(aCampos,{"G3Q_NATURE"})

//G3R - Doc. Reserva
aAdd(aCampos,{"G3R_OPERAC"})
aAdd(aCampos,{"G3R_TPDOC"})
aAdd(aCampos,{"G3R_DOC"})
aAdd(aCampos,{"G3R_DTINC"})
aAdd(aCampos,{"G3R_EMISS"})
aAdd(aCampos,{"G3R_PROD"})
aAdd(aCampos,{"G3R_FORNEC"})
aAdd(aCampos,{"G3R_LOJA"})
aAdd(aCampos,{"G3R_FORREP"})
aAdd(aCampos,{"G3R_LOJREP"})
aAdd(aCampos,{"G3R_MOEDA"})
aAdd(aCampos,{"G3R_TXCAMB"})
aAdd(aCampos,{"G3R_TARIFA"})
aAdd(aCampos,{"G3R_TAXA"})
aAdd(aCampos,{"G3R_EXTRAS"})
aAdd(aCampos,{"G3R_TXREE"})
aAdd(aCampos,{"G3R_STATUS"})
aAdd(aCampos,{"G3R_DESPOP"})
aAdd(aCampos,{"G3R_NATURE"})

//G4A - Rateio
aAdd(aCampos,{"G4A_TPENT"})
aAdd(aCampos,{"G4A_LOJA"})
aAdd(aCampos,{"G4A_ITEM"})
aAdd(aCampos,{"G4A_PERRAT"})

//G9K - Demonstrativo
aAdd(aCampos,{"G9K_MODO"})
aAdd(aCampos,{"G9K_CONDPG"}) 

//G4D - Cartão de Turismo
aAdd(aCampos,{"G4D_CODCAR"})
aAdd(aCampos,{"G4D_PROPRI"})

//G4E - Reembolso
aAdd(aCampos,{"G4E_LIMREE"})
aAdd(aCampos,{"G4E_TARUTI"})
aAdd(aCampos,{"G4E_TREEMB"})
aAdd(aCampos,{"G4E_EXREEM"})
aAdd(aCampos,{"G4E_TXREEM"})


Return aCampos


//------------------------------------------------------------------------------
/*/{Protheus.doc} T034Legend
	Controla Legenda

@since		13/04/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function T034Legend(oModel)

Local cColor := "BR_VERDE"

If oModel:GetOperation() <> MODEL_OPERATION_INSERT

	If G3Q->G3Q_STATUS == "1"
		cColor := "BR_VERDE"
	ElseIf G3Q->G3Q_STATUS == "2"
		cColor := "BR_VERMELHO"
	Else
		cColor := "BR_CINZA"
	EndIf

EndIf

REturn(cColor)

//------------------------------------------------------------------------------
/*/{Protheus.doc} T034DESCRI
	Descrição

@since		13/04/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function T034DESCRI(cCampo)	

Local cNumId  := ""
Local cIdItem := ""
Local cNumSeq := ""
Local cReturn := ""
Local oModel  := FwModelActive()
Local oView   := FwViewActive()
Local cEntAdic
Local cDescAdic

If ValType(oModel) == "O" .and. oModel:IsActive()
	If oModel:GetModel( "G3Q_ITENS" ):IsActive() 
		cNumId  := oModel:GetValue( "G3Q_ITENS","G3Q_NUMID")
		cIdItem := oModel:GetValue( "G3Q_ITENS","G3Q_IDITEM")
		cNumSeq := oModel:GetValue( "G3Q_ITENS","G3Q_NUMSEQ")
	Else 
		Return cReturn
	EndIf
Else
	Return cReturn
EndIf

 
G4A->(dbSetORder(1))
If G4A->(dbSeek(xFilial("G4A")+cNumId+cIdItem+cNumSeq))
	cEntAdic  := G4A->G4A_TPENT
	cDescAdic := Posicione("G3E",1,xFilial("G3E")+cEntAdic,"G3E->G3E_DESCR")
Else
	cEntAdic  := Space(2)
	cDescAdic := ""
EndIf

If oModel:GetOperation() <> MODEL_OPERATION_INSERT
	If cCampo == "G3E_CODIGO"
		cReturn := cEntAdic
	ElseIf cCampo == "G3E_DESCR"
		cReturn := cDescAdic
	ElseIf cCampo == "G3R_NOMAE"
		cReturn := Posicione("G3H",1,xFilial("G3H")+G3R->G3R_AGEMIS,"G3H->G3H_NOMEAG")
	ElseIf cCampo == "G3R_NOMAR"
		cReturn := Posicione("G3H",1,xFilial("G3H")+G3R->G3R_AGRESE,"G3H->G3H_NOMEAG")
	EndIf
EndIf

Return(cReturn)
				

//------------------------------------------------------------------------------
/*/{Protheus.doc} TA34FilAcoXb
Aplica filtro para a consulta padrão "Acordo de Clientes" para não exibir acordos "Markup"
quando "IV" for do tipo "Venda Serviço Proprio".

@since		11/07/2016
@author	Lucas.Brustolin
@version	P12
/*/
//------------------------------------------------------------------------------
Function TA34FilAcoXb()

Local oMdl := FwModelActive()
Local oSubMdlG3Q	:= oMdl:GetModel('G3Q_ITENS')
Local oSubMdlG48	:= oMdl:GetModel('G48A_ITENS')
Local lRet	:= .T.

	//-- IV "Venda Serviços Proprio" / Acordo "Markup" 	
	If oSubMdlG3Q:GetValue('G3Q_OPERAC') == '4' .And. G5V->G5V_TPFEE == 'C09'
		lRet := .F.
	EndIf
		

Return(lRet)

/*/{Protheus.doc} T34VldNatur
Função para validação da natureza informada no demonstrativo financeiro
@type function
@author Anderson Toledo
@since 19/07/2016
@version 1.0
@return Lógico, Indica se a natureza é válida ou não
/*/
Function T34VldNatur() //??? Não utilizada, pois o campo G9K_NATURE foi desabilitado
	Local oModel		:= FwModelActive() 	
	Local cBkpFilAnt	:= cFilAnt
	Local lRet 		:= .F.
	
	//As conciliações Terrestre e Aérea são multi-filiais e podem alterar a natureza do demonstrativo financeiro.
	//Por este motivo, verificamos se o campo G3R_MSFIL está preenchido e utilizamos esta filial para 
	//verificar se a natureza existe
	cFilAnt	:= IIF( Empty( oModel:GetValue( "G3R_ITENS", "G3R_MSFIL" ) ),cFilAnt, oModel:GetValue( "G3R_ITENS", "G3R_MSFIL" ) )
	
	lRet := Vazio() .Or. ExistCpo( "SED", M->G9K_NATURE, 1 )

	cFilAnt	:=	cBkpFilAnt
	
Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} TUR34F
Consulta padrao especifica.

@autor		Enaldo Cardoso Junior
@since		12/08/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Function TUR34F()

Return .T.

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur34F3CAR
Monta a consulta padrao de cartão

@autor		Enaldo Cardoso Junior
@since		12/08/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur34F3CAR()

Local cRet	:= ""
Local aArea	:= GetArea()
Local cTipo := FwFldGet("G4D_PROPRI")

SaveInter()

Do Case
	Case cTipo == "1"
		If Conpad1( NIL,NIL,NIL,"G3J")
			cRet := G3J->G3J_CODIGO
		EndIf
		
	Case cTipo == "2"
		If ConPad1(Nil,Nil,Nil,"G3D")
			cRet := G3D->G3D_CODIGO
		EndIf
EndCase

RestInter()
RestArea(aArea)
Return (cRet)

/*/{Protheus.doc} T34VldDupl
Valida duplicidade no Banco
@type function
@author osmar.junior
@since 15/08/2016
@version 1.0
@param oModel, objeto, (Model completo do RV)
@return ${Logico}, ${Indica que ja existe um registro no banco}
@example
(examples)
@see (links_or_references)
/*/
Function T34VldDupl(oModel)
Local lRet			:=	.F.
Local cSegNeg		:= oModel:GetValue( "G3P_FIELDS", "G3P_SEGNEG"	)	//1-CORP|2-EVEN|3-LAZER
Local cTipoSeg	:= oModel:GetValue( "G3Q_ITENS" , "G3Q_TPSEG"		)
Local cTipoOper	:= oModel:GetValue( "G3Q_ITENS" , "G3Q_OPERAC"	)
Local cTipoDoc	:= oModel:GetValue( "G3Q_ITENS" , "G3Q_TPDOC"	) 
Local cFornec		:= oModel:GetValue( "G3R_ITENS" , "G3R_FORNEC"	)
Local cLojaForn	:= oModel:GetValue( "G3R_ITENS" , "G3R_LOJA"		)
Local nTarBase	:= oModel:GetValue( "G44_ITENS" , "G44_TARBAS"	)
Local cNumId		:= oModel:GetValue( "G3P_FIELDS", "G3P_NUMID"		)
Local cIdItem		:= oModel:GetValue( "G3Q_ITENS" , "G3Q_IDITEM"	)
Local cNumSeq		:= oModel:GetValue( "G3Q_ITENS" , "G3Q_NUMSEQ"	)
Local cDocto		:= oModel:GetValue( "G3R_ITENS" , "G3R_DOC"	)
Local cAliasAux 	:= GetNextAlias()
Local cExprJoin	:= "%%"
Local cExprWhere	:= "%%"
Local cNomeAux	:= ""
Local cLocali		:= ""
Local dDataIni	:= Nil
Local dDataFim	:= Nil
Local cMensagem	:= ''
Local lQryDup		:= .F.
Local cConcilInu	:= SPACE(TAMSX3('G3Q_CONINU')[1])

If !IsInCallStack('TURA040') .And. cSegNeg $ '1|2' .AND. cTipoOper == '1' .AND. !oModel:GetModel("G3R_ITENS"):IsEmpty()	.AND. cTipoSeg $ '1|2|3|4' 	//CORPORATIVO E EVENTOS - EMISSÃO - SEGM(AEREO|HOTEL|CARRO|RODOV)

	If  cTipoSeg == '1'		//AEREO - EMISSÃO
	
		cExprJoin := "%"
		cExprJoin += " INNER JOIN "+RetSqlName("G3T")+" G3T "	
		cExprJoin += " ON G3Q.G3Q_NUMID = G3T.G3T_NUMID "
		cExprJoin += " AND G3Q.G3Q_IDITEM = G3T.G3T_IDITEM "
		cExprJoin += " AND G3Q.G3Q_NUMSEQ = G3T.G3T_NUMSEQ "
		cExprJoin += " AND G3Q_FILIAL = G3T_FILIAL "
		cExprJoin += " AND G3T.D_E_L_E_T_= ' ' "
		cExprJoin += "%"
		
		cNomeAux	:= oModel:GetValue( "G3T_ITENS" , "G3T_NOMPAX"	)		
		cDocumento	:= oModel:GetValue( "G3R_ITENS" , "G3R_DOC"		)
		
		cExprWhere	:= "%"
		If cTipoDoc == '3'  //Localizador
			cExprWhere	+= " AND G3T.G3T_NOMPAX = '" + cNomeAux + "'" 
		EndIf		
		cExprWhere	+= " AND G3T.G3T_CONINU = '"+ cConcilInu +"'"
		cExprWhere	+= " AND G3R.G3R_DOC = '" + cDocumento + "'"
		cExprWhere	+= " AND NOT (G3R.G3R_NUMID = '"+ cNumId +"'"
		cExprWhere	+= " AND G3R.G3R_IDITEM = '"+ cIdItem +"'"
		cExprWhere	+= " AND G3R.G3R_NUMSEQ = '"+ cNumSeq +"')"
		cExprWhere	+= "%" 
		
		
		If cTipoDoc == '3'  //Localizador
			cMensagem	:= STR0192 +CRLF					//"Localizador e passageiro já utilizado."
		Else
			cMensagem	:= STR0193 +CRLF					//"Bilhete já utilizado."
		EndIF
		cMensagem	+= STR0205 + CRLF
		cMensagem	+= STR0203 + xFilial('G3P') + STR0204 +cNumId + ' ITEM : '+cIdItem+' SEQ : '+cNumSeq +CRLF //'FILIAL: '##' REGISTRO DE VENDA: '
		
		lQryDup := .T.
		
	ElseIf cTipoSeg == '2' .And. cSegNeg == '1'	//HOTEL
	
		cExprJoin := "%"
		cExprJoin += " INNER JOIN "+RetSqlName("G3U")+" G3U "	
		cExprJoin += " ON G3Q.G3Q_NUMID = G3U.G3U_NUMID "
		cExprJoin += " AND G3Q.G3Q_IDITEM = G3U.G3U_IDITEM "
		cExprJoin += " AND G3Q.G3Q_NUMSEQ = G3U.G3U_NUMSEQ "
		cExprJoin += " AND G3Q_FILIAL = G3U_FILIAL "
		cExprJoin += " AND G3U.D_E_L_E_T_= ' ' "
		cExprJoin += "%"
		
		dDataIni := oModel:GetValue( "G3U_ITENS" , "G3U_DTINI"	)
		dDataFim := oModel:GetValue( "G3U_ITENS" , "G3U_DTFIM"	)
		
		cNomeAux	:= oModel:GetValue( "G3U_ITENS" , "G3U_NOMPAX"	)
		
		cExprWhere	:= "%"
		cExprWhere	+= " AND G3U.G3U_CONINU = '"+ cConcilInu +"'"
		cExprWhere	+= " AND G3U.G3U_NOMPAX = '" + cNomeAux + "'"
		cExprWhere	+= " AND G3U.G3U_DTINI = '" + DTOS(dDataIni) + "'"
		cExprWhere	+= " AND G3U.G3U_DTFIM = '" + DTOS(dDataFim) + "'"
		cExprWhere	+= " AND G44.G44_TARBAS = " + STR(nTarBase) + ""
		cExprWhere	+= " AND NOT (G3R.G3R_NUMID = '"+ cNumId +"'"
		cExprWhere	+= " AND G3R.G3R_IDITEM = '"+ cIdItem +"'"
		cExprWhere	+= " AND G3R.G3R_NUMSEQ = '"+ cNumSeq +"')"
		cExprWhere	+= "%"
		
		cMensagem	:= STR0194 + CRLF						//'Hotel - Datas de Inicio/Fim/Tarifa já utilizado para o mesmo passageiro.'
		cMensagem	+= STR0205 + CRLF //'Registro: '
		cMensagem	+= STR0203 + xFilial('G3P') + STR0204 +cNumId + ' ITEM : '+cIdItem+' SEQ : '+cNumSeq +CRLF //'FILIAL: '##' REGISTRO DE VENDA: '
		
		lQryDup := .T.
		
	ElseIf cTipoSeg == '3' .And. cSegNeg == '1'	//CARRO
	
		cExprJoin := "%"
		cExprJoin += " INNER JOIN "+RetSqlName("G3V")+" G3V "	
		cExprJoin += " ON G3Q.G3Q_NUMID = G3V.G3V_NUMID "
		cExprJoin += " AND G3Q.G3Q_IDITEM = G3V.G3V_IDITEM "
		cExprJoin += " AND G3Q.G3Q_NUMSEQ = G3V.G3V_NUMSEQ "
		cExprJoin += " AND G3Q_FILIAL = G3V_FILIAL "
		cExprJoin += " AND G3V.D_E_L_E_T_= ' ' "
		cExprJoin += "%"
		
		dDataIni := oModel:GetValue( "G3V_ITENS" , "G3V_DTINI"	)
		dDataFim := oModel:GetValue( "G3V_ITENS" , "G3V_DTFIM"	)
		
		cNomeAux	:= oModel:GetValue( "G3V_ITENS" , "G3V_NOMPAX"	)
		
		cExprWhere	:= "%"
		cExprWhere	+= " AND G3V.G3V_CONINU = '"+ cConcilInu +"'"
		cExprWhere	+= " AND G3V.G3V_NOMPAX = '" + cNomeAux + "'"
		cExprWhere	+= " AND G3V.G3V_DTINI = '" + DTOS(dDataIni) + "'"
		cExprWhere	+= " AND G3V.G3V_DTFIM = '" + DTOS(dDataFim) + "'"
		cExprWhere	+= " AND G44.G44_TARBAS = " + STR(nTarBase) + ""
		cExprWhere	+= " AND G3R.G3R_DOC = '"+ cDocto +"'"
		cExprWhere	+= " AND NOT (G3R.G3R_NUMID = '"+ cNumId +"'"
		cExprWhere	+= " AND G3R.G3R_IDITEM = '"+ cIdItem +"'"
		cExprWhere	+= " AND G3R.G3R_NUMSEQ = '"+ cNumSeq +"')"
		cExprWhere	+= "%"
		
		cMensagem	:= STR0195 + CRLF						//Carro - Datas de Inicio/Fim/Tarifa já utilizado para o mesmo passageiro.
		cMensagem	+= STR0205 + CRLF //'Registro: '
		cMensagem	+= STR0203 + xFilial('G3P') + STR0204 +cNumId + ' ITEM : '+cIdItem+' SEQ : '+cNumSeq +CRLF //'FILIAL: '##' REGISTRO DE VENDA: '
		
		lQryDup := .T.
		
	ELSEIf cTipoSeg == '4' .And. cSegNeg == '1'	//RODOVIARIO
	
		cExprJoin := "%"
		cExprJoin += " INNER JOIN "+RetSqlName("G3W")+" G3W "	
		cExprJoin += " ON G3Q.G3Q_NUMID = G3W.G3W_NUMID "
		cExprJoin += " AND G3Q.G3Q_IDITEM = G3W.G3W_IDITEM "
		cExprJoin += " AND G3Q.G3Q_NUMSEQ = G3W.G3W_NUMSEQ "
		cExprJoin += " AND G3Q_FILIAL = G3W_FILIAL "
		cExprJoin += " AND G3W.D_E_L_E_T_= ' ' "
		cExprJoin += "%"
		
		dDataIni := oModel:GetValue( "G3W_ITENS" , "G3W_DTINI"	)
		dDataFim := oModel:GetValue( "G3W_ITENS" , "G3W_DTFIM"	)
		
		cNomeAux	:= oModel:GetValue( "G3W_ITENS" , "G3W_NOMPAX"	)
		
		cExprWhere	:= "%"
		cExprWhere	+= " AND G3W.G3W_CONINU = '"+ cConcilInu +"'"
		cExprWhere	+= " AND G3W.G3W_NOMPAX = '" + cNomeAux + "'"
		cExprWhere	+= " AND G3W.G3W_DTINI = '" + DTOS(dDataIni) + "'"
		cExprWhere	+= " AND G3W.G3W_DTFIM = '" + DTOS(dDataFim) + "'"
		cExprWhere	+= " AND G44.G44_TARBAS = " + STR(nTarBase) + ""
		cExprWhere	+= " AND G3R.G3R_DOC = '"+ cDocto +"'"
		cExprWhere	+= " AND NOT (G3R.G3R_NUMID = '"+ cNumId +"'"
		cExprWhere	+= " AND G3R.G3R_IDITEM = '"+ cIdItem +"'"
		cExprWhere	+= " AND G3R.G3R_NUMSEQ = '"+ cNumSeq +"')"
		cExprWhere	+= "%"
		
		cMensagem	:= STR0196 + CRLF						//Rodoviario - Datas de Inicio/Fim/Tarifa já utilizado para o mesmo passageiro.
		cMensagem	+= STR0205 + CRLF //'Registro: '
		cMensagem	+= STR0203 + xFilial('G3P') + STR0204 +cNumId + ' ITEM : '+cIdItem+' SEQ : '+cNumSeq +CRLF //'FILIAL: '##' REGISTRO DE VENDA: '
		
		lQryDup := .T.
		
	EndIf		

	
	If	lQryDup
		BeginSQL Alias cAliasAux
			SELECT 
				G3P_FILIAL,
				G3R_NUMID,
				G3R_IDITEM,
				G3R_NUMSEQ,
				G3P_SEGNEG,
				G3R_TPSEG,
				G3R_DOC,				
				G3R_EMISS,
				G3R_TARIFA,
				G44_TARBAS,
				G3R_FORNEC,
				G3R_LOJA
			FROM %table:G3P% G3P
				INNER JOIN %table:G3Q% G3Q
				ON G3Q.G3Q_NUMID = G3P.G3P_NUMID
					AND G3Q_FILIAL = G3P_FILIAL
					AND G3Q.%notDel% 
				INNER JOIN %table:G3R% G3R	
				ON G3Q.G3Q_NUMID = G3R.G3R_NUMID
					AND G3Q.G3Q_IDITEM = G3R.G3R_IDITEM
					AND G3Q.G3Q_NUMSEQ = G3R.G3R_NUMSEQ
					AND G3Q_FILIAL = G3R_FILIAL
					AND G3R.%notDel% 			
				INNER JOIN %table:G44% G44	
				ON G3Q.G3Q_NUMID = G44.G44_NUMID
					AND G3Q.G3Q_IDITEM = G44.G44_IDITEM
					AND G3Q.G3Q_NUMSEQ = G44.G44_NUMSEQ
					AND G3Q_FILIAL = G44_FILIAL
					AND G44.%notDel% 	
					%Exp:cExprJoin%	
			WHERE 
			G3Q.G3Q_CONINU =	%Exp:cConcilInu% AND
			G3R.G3R_CONINU =	%Exp:cConcilInu% AND
			G3Q.G3Q_TPSEG =	%Exp:cTipoSeg% AND		
			G3R.G3R_TPSEG =	%Exp:cTipoSeg% AND
			G3R.G3R_FORNEC =	%Exp:cFornec% AND
			G3R.G3R_LOJA =	%Exp:cLojaForn% AND
			G3P.G3P_SEGNEG = %Exp:cSegNeg% AND
			G3R.G3R_SEQPRC = ' ' AND
			G3Q.G3Q_STATUS NOT IN ('3','4') AND
			G3Q.G3Q_ACERTO = "2" AND
			G3Q.G3Q_TPDOC	NOT IN ('4','5','6','7','8') AND
			G3Q.G3Q_OPERAC = '1' AND
			G3P.%notDel% 
			%Exp:cExprWhere%	
			
		EndSQL
				
																																		 
		If !( (cAliasAux)->(Eof()) )
			lRet := .T.
			cMensagem	+= STR0197 + CRLF					//"Encontrado duplicidade em :"
			cMensagem	+= STR0203 +(cAliasAux)->G3P_FILIAL   + STR0204 +(cAliasAux)->G3R_NUMID  + ' ITEM : '+(cAliasAux)->G3R_IDITEM+' SEQ : '+(cAliasAux)->G3R_NUMSEQ +CRLF +CRLF //'FILIAL: '##' REGISTRO DE VENDA: '
			If !IsBlind() 
				FwAlertHelp(cMensagem,'','T34VldDupl')
			Else
				oModel:SetErrorMessage(oModel:GetId(),,oModel:GetId(),,'T34VldDupl',cMensagem)
			Endif
		Endif	
		
		(cAliasAux)->(DbCloseArea())	
	EndIf
ElseIf !lRet .And. cTipoOper $ "13" .And. cTipoDoc == "2" //Verificação de duplicidade de número de bilhete para o mesmo fornecedor em emissão/reemissão

	BeginSQL Alias cAliasAux
	
		SELECT G3Q_FILIAL, G3R_NUMID, G3R_IDITEM, G3R_NUMSEQ
		FROM %table:G3Q% G3Q
			INNER JOIN %table:G3R% G3R
			ON G3Q.G3Q_NUMID = G3R.G3R_NUMID
			AND G3Q.G3Q_IDITEM = G3R.G3R_IDITEM
			AND G3Q.G3Q_NUMSEQ = G3R.G3R_NUMSEQ
			AND G3Q_FILIAL = G3R_FILIAL
		WHERE
		G3Q.G3Q_DOC = %Exp:cDocto% AND
		(G3Q.G3Q_NUMID <> %Exp:cNumId% AND
		G3Q.G3Q_IDITEM <> %Exp:cIdItem%) AND
		G3R.G3R_FORNEC = %Exp:cFornec% AND
		G3Q.%notDel%
		
	EndSQL

	If !( (cAliasAux)->(Eof()) )
		lRet := .T.
		cMensagem	:= STR0193 + CRLF //"Bilhete já utilizado."
		cMensagem	+= STR0205 + CRLF //"Registro: "
		cMensagem	+= STR0203 + xFilial('G3Q') + STR0204 +cNumId + ' ITEM : '+cIdItem+' SEQ : '+cNumSeq +CRLF //'FILIAL: '##' REGISTRO DE VENDA: '
		
		cMensagem	+= STR0197 + CRLF					//"Encontrado duplicidade em :"
		cMensagem	+= STR0203 +(cAliasAux)->G3Q_FILIAL   + STR0204 +(cAliasAux)->G3R_NUMID  + ' ITEM : '+(cAliasAux)->G3R_IDITEM+' SEQ : '+(cAliasAux)->G3R_NUMSEQ +CRLF +CRLF //'FILIAL: '##' REGISTRO DE VENDA: '
		If !IsBlind() 
			FwAlertHelp(cMensagem,'','T34VldDupl')
		Else
			oModel:SetErrorMessage(oModel:GetId(),,oModel:GetId(),,'T34VldDupl',cMensagem)
		Endif
	Endif	

	(cAliasAux)->(DbCloseArea())

EndIf
	
Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} TA34DestFn
Efetua a inversão do tipo de item financeiro, de acordo com o destino financeiro
dos tipos reembolso breakage 

@autor		José Domingos Caldana
@since		12/08/2016
@version	P12
/*/
//------------------------------------------------------------------------------

Function TA34DestFn(oModel)

Local nItemIf  := 0 
Local oModelG4CA := oModel:GetModel("G4CA_ITENS")
Local cDestFin := oModel:GetValue("G4E_ITENS","G4E_DESTFN")  //1 - Cliente, 2 - Agencia

For nItemIf := 1 To oModelG4CA:Length()
	
	oModelG4CA:GoLine(nItemIf)
	
	If !oModelG4CA:IsDeleted()
  		
  		If ( cDestFin == "1" .And. oModelG4CA:GetValue("G4C_TIPO") == "5" ) 
   			oModelG4CA:SetValue("G4C_TIPO" ,"2") //2 - Reembolso
   			oModelG4CA:LoadValue("G4C_VENCIM" ,oModel:GetValue("G4E_ITENS","G4E_LIMREE")) 
   		ElseIf ( cDestFin == "2" .And. oModelG4CA:GetValue("G4C_TIPO") == "2" )
   			oModelG4CA:SetValue("G4C_TIPO" ,"5") //5 - Breakage
   			oModelG4CA:LoadValue("G4C_VENCIM" ,oModel:GetValue("G4E_ITENS","G4E_LIMREE")) 
  		EndIf
 		
 	EndIf
 	
Next nItemIf

Return()


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34VAltAco
Valida se o acordo pode ser alterado em relação aos itens financeiros

@autor		José Domingos Caldana
@since		12/08/2016
@version	P12
/*/
//------------------------------------------------------------------------------

Function T34VAltAco(cTipoAco, cCodAcd, cAplica )

Local lRetorno		:= .T.
Local oModel       	:= FwModelActive()
Local oModelG3R		:= oModel:GetModel("G3R_ITENS")
Local oModelG4C		:= oModel:GetModel(Iif(cTipoAco == "1","G4CA_ITENS","G4CB_ITENS"))
Local oModelG48		:= oModel:GetModel(Iif(cTipoAco == "1","G48A_ITENS","G48B_ITENS"))
Local nX				:= 0

If Empty(oModelG48:GetValue('G48_CODAPU'))

	If oModelG48:GetValue('G48_COMSER') <> '1' .Or. (oModelG48:GetValue('G48_COMSER') == '1' .And. Empty(oModelG3R:GetValue('G3R_CONCIL')));
		.Or. IsInCallStack('TURA038') .Or. IsInCallStack('TURA039') .Or. IsInCallStack('TURA042') .Or. IsInCallStack('TURA042A') .Or. IsInCallStack('T39GERACER') 
	
		For nX := 1 To oModelG4C:Length()
			oModelG4C:GoLine(nX)
			If !oModelG4C:IsDeleted() .And. oModelG4C:GetValue('G4C_NUMACD') == cCodAcd .And. oModelG4C:GetValue('G4C_APLICA') == cAplica 
				If oModelG4C:GetValue('G4C_STATUS') == '4'
					lRetorno := .F.
					If !IsInCallStack('T34AcorFor') .And. !IsInCallStack('T34AcorCli') .And. !IsInCallStack('T34CalcAco')
						If !IsBlind()
							Help(,,"T34VldStsAcordo",,STR0218,1,0)		// "Não é possível alterar acordos com itens financeiros já finalizados."
						Else
							oModel:SetErrorMessage("G4C_ITENS", "G4C_STATUS", NIL, "G4C_STATUS", "T34VldStsAcordo", STR0218)	// "Não é possível alterar acordos com itens financeiros já finalizados."				
						EndIf
					EndIf
					Exit
				EndIf
			EndIf
		Next
	Else
		lRetorno := .F.
		If !IsInCallStack('T34AcorFor') .And. !IsInCallStack('T34AcorCli') .And. !IsInCallStack('T34CalcAco') .And. !FwIsInCallStack('T034CancIV') 
			If !IsBlind()
				Help(,,"T34VldIncAcordo",,STR0217,1,0)			// "Não é possível incluir este acordo, pois exitem itens financeiros em conciliação."	
			Else
				oModel:SetErrorMessage("G4C_ITENS", "G4C_CLASS", NIL, "G4C_CLASS", "T34VldStsAcordo", STR0217)	// "Não é possível incluir este acordo, pois exitem itens financeiros em conciliação."				
			EndIf
		EndIf
	EndIf
Else

	lRetorno := .F.
	If !IsInCallStack('T34AcorFor') .And. !IsInCallStack('T34AcorCli') .And. !IsInCallStack('T34CalcAco')
		If !IsBlind()
			Help(,,"T34VldApura",,STR0219,1,0)			// "Não é possível alterar acordos em apuração."
		Else
			oModel:SetErrorMessage("G4C_ITENS", "G4C_CODAPU", NIL, "G4C_CODAPU", "T34VldApura", STR0219)	// "Não é possível alterar acordos em apuração."				
		EndIf
	EndIf

EndIf


Return lRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34VIncAco
Valida se o acordo pode ser incluido em relação aos itens financeiros

@autor		José Domingos Caldana
@since		12/08/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34VIncAco(cTipoAco) 

Local lRetorno		:= .T.
Local oModel       	:= FwModelActive()
Local oModelG3R		:= oModel:GetModel("G3R_ITENS")
Local oModelG4C		:= oModel:GetModel(Iif(cTipoAco == "1","G4CA_ITENS","G4CB_ITENS"))
Local nX				:= 0

//Valida se existe algum item financeiro de intermediação finalizado
For nX := 1 To oModelG4C:Length()
	oModelG4C:GoLine(nX)
	If !oModelG4C:IsDeleted() .And. (oModelG4C:GetValue('G4C_TIPO') $ '1|2|5' .Or. oModelG4C:GetValue('G4C_CLASS') == 'V01')
		If oModelG4C:GetValue('G4C_STATUS') == '4'
			lRetorno := .F.
			If !IsInCallStack('T34AcorFor') .And. !IsInCallStack('T34AcorCli') .And. !IsInCallStack('T34CalcAco') .And. !IsInCallStack('CamposEdit') .And. !FwIsInCallStack('T034CancIV')
				If !IsBlind()
					Help(,,"T34VldIncAcordo",,STR0216,1,0)			// "Não é possível incluir este acordo, pois exitem itens financeiros de intermediação já finalizados."
				Else
					oModel:SetErrorMessage("G4C_ITENS", "G4C_CLASS", NIL, "G4C_CLASS", "T34VldIncAcordo", STR0216)	// "Não é possível incluir este acordo, pois exitem itens financeiros de intermediação já finalizados."				
				EndIf
			EndIf
			Exit
		EndIf
	EndIf
Next

//Valida se o item está em conciliação	
If lRetorno .And. (!IsInCallStack('TURA038') .And. !IsInCallStack('TURA039') .And. !IsInCallStack('T39GERACER') .And. !IsInCallStack('TURA042') .And. !IsInCallStack('TURA042A') .And. !Empty(oModelG3R:GetValue('G3R_CONCIL')))
	lRetorno := .F.
	If !IsInCallStack('T34AcorFor') .And. !IsInCallStack('T34AcorCli') .And. !IsInCallStack('T34CalcAco') .And. !IsInCallStack('CamposEdit') .And. !FwIsInCallStack('T034CancIV')
		If !IsBlind()
			Help(,,"T34VldIncAcordo",,STR0217,1,0)			// "Não é possível incluir este acordo, pois exitem itens financeiros em conciliação."
		Else
			oModel:SetErrorMessage("G4C_ITENS", "G4C_CLASS", NIL, "G4C_CLASS", "T34VldIncAcordo", STR0217)	// "Não é possível incluir este acordo, pois exitem itens financeiros em conciliação."				
		EndIf
	EndIf
EndIf
		
Return lRetorno


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34VldAlt
Valida se pode alterar o Item

@autor		José Domingos Caldana
@since		12/08/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Function T34VldAlt(cRV,cIV,cSeq) 

Local lPodeAlt		:= .T.
Local cAliasQry := GetNextAlias()
Local cConinu		:= Space(TamSx3("G4C_CONINU")[1])
Local cConcil		:= Space(TamSx3("G3R_CONCIL")[1])
Local cFatCar		:= Space(TamSx3("G4C_FATCAR")[1])

//Se rotina de alteração de FOP, o controle de alteração será pelo TURA039I
If FwIsInCallStack( 'TA39IALFOP' ) .Or. FwIsInCallStack( 'TA39JCALFO' )
	Return .T.
EndIf

BeginSql Alias cAliasQry
	SELECT  count(*) as TotRec
	FROM %Table:G3R% G3R
		INNER JOIN %Table:G4C% G4C ON
			G4C.G4C_FILIAL	= G3R.G3R_FILIAL AND
			G4C.G4C_NUMID = G3R.G3R_NUMID AND
			G4C.G4C_IDITEM = G3R.G3R_IDITEM AND
			G4C.G4C_NUMSEQ = G3R.G3R_NUMSEQ AND 
			G4C.G4C_CONINU = %Exp:cConinu% AND 
			G4C.%NotDel% 
	WHERE 
		G3R.G3R_FILIAL	= %xFilial:G3R% AND
		G3R.G3R_NUMID	= %Exp:cRV% and
		G3R.G3R_IDITEM	= %Exp:cIV% and
		G3R.G3R_NUMSEQ	= %Exp:cSeq% AND 
		G3R.G3R_CONINU	= %Exp:cConinu% AND
		G3R.%NotDel%  AND
		((G4C.G4C_CLIFOR = '1' AND (G4C_TIPO IN ('1','2','5')  OR G4C_CLASS = 'V01')   AND G4C_STATUS = '4') OR 
		(G4C.G4C_CLIFOR = '2' AND ((G4C_TIPO IN ('1','2','5') AND G4C_STATUS = '4') OR G4C_FATCAR <> %Exp:cFatCar%  )) OR 
		G3R.G3R_CONCIL <> %Exp:cConcil% )
EndSql
	
lPodeAlt := (cAliasQry)->TotRec == 0
(cAliasQry)->(dbCloseArea())
Return lPodeAlt


//------------------------------------------------------------------------------
/*/{Protheus.doc} T34AtuIF
Atualiza G3Q_ATUIF e G3Q_ATUIFA

@autor		José Domingos Caldana
@since		12/08/2016
@version	P12
/*/
//------------------------------------------------------------------------------
	
Function T34AtuIF(cComServ,cTipoAco)	

Local cRetorno		:= "2"
Local oModel       	:= FwModelActive()
Local oModelG3Q		:= oModel:GetModel("G3Q_ITENS")
	
Local lCanUpdLine	:= !( oModelG3Q:CanUpdateLine() )	

oModelG3Q:SetNoUpdateLine( .F. )

If cComServ == '1'
	
	If Empty(oModelG3Q:GetValue("G3Q_ATUIF"))
		oModelG3Q:LoadValue("G3Q_ATUIF",cTipoAco)	
	ElseIf oModelG3Q:GetValue("G3Q_ATUIF") <> '3' .And. cTipoAco <> oModelG3Q:GetValue("G3Q_ATUIF")
		oModelG3Q:LoadValue("G3Q_ATUIF",'3')
	EndIf
		
ElseIf cComServ == '2'
	
	cRetorno := '1'

EndIf

If Empty(oModelG3Q:GetValue("G3Q_ATUIFA"))
	oModelG3Q:LoadValue("G3Q_ATUIFA",cTipoAco)	
ElseIf oModelG3Q:GetValue("G3Q_ATUIFA") <> '3' .And. cTipoAco <> oModelG3Q:GetValue("G3Q_ATUIFA")
	oModelG3Q:LoadValue("G3Q_ATUIFA",'3')
EndIf

oModelG3Q:SetNoUpdateLine( lCanUpdLine )

Return cRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} TA34MoveDel
Função responsável por verificar se a ação de deleção é proveniente da movimentação
do grid, no momento em que o usuário faz ação da seta para baixo (teclado), 
onde se inclui uma nova linha. Em seguida, antes de qualquer atualização na nova linha,
o usuário efetua a ação da seta para cima (teclado) para excluir a linha do grid.
Neste momento, as funções do MVC disparam a ação de "DELETE".

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function TA34MoveDel(cAcao)

Local lRet := ( FwIsInCallStack("ONMOVE") .And. FwIsInCallStack("DELETELINE") .And. !FwIsInCallStack("DELLINE") ); 
				.And. cAcao == "DELETE"

Return(lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura34When
Função responsável por tratar o When dos campos G3P_CLIENT e G3P_LOJA

@since		21/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tura34When()

Local oModel := FwModelActive()
Local lRet	 := .T.

	If (oModel:GetOperation() == MODEL_OPERATION_INSERT)
		lRet := .T.
	Else
		lRet := .F.
	EndIf

Return lRet


/*/{Protheus.doc} T34CpDocAd
Função de configuração para cópia de dados ao incluir um documento extra de cobrança: ADM, ACM, EMD ou MCO
@type function
@author Anderson Toledo
@since 19/09/2016
@version 1.0
@param oModel, objeto, Modelo do registro de venda
/*/
Static Function T34CpDocAd( oModel, cOperac )
	Local aValues	:= { }
	//Posição do vetor:	[1] - Id do sub-modelo para cópia
	//						[2] - Id dos campos que serão copiados, caso nenhum campo seja informado todos os campos serão copiados
	Local aCpyFlds	:= {}
	Local aNoAddLines	:= {'G3Q_ITENS','G3R_ITENS','G3S_ITENS','G3T_ITENS','G4B_ITENS','G4D_ITENS'}

	If cOperac == '2' //Se reembolso, não copia os itens da G3T
		aCpyFlds	:= { 	{ 'G3Q_ITENS', { 'G3Q_CONJUG','G3Q_CLIENT','G3Q_LOJA','G3Q_EXIGCO','G3Q_DESTIN','G3Q_POSTO','G3Q_FILPST','G3Q_INFFAT','G3Q_PROD','G3Q_DESPRD','G3Q_GRPPRD','G3Q_DESGRP','G3Q_FORMPG','G3Q_DESCFP','G3Q_EXIGCO','G3Q_MOEDCL','G3Q_TPEMIS','G3Q_SOLIC','G3Q_NOMESO', 'G3Q_ORDER', 'G3Q_ITOS','G3Q_TES','G3Q_TPSEG' } 	},;
								{ 'G3R_ITENS', { 'G3R_FORNEC','G3R_LOJA','G3R_NOME','G3R_PCC','G3R_TPEMIS','G3R_AGEMIS','G3R_NOMAE','G3R_AGRESE','G3R_NOMAR','G3R_FORREP','G3R_LOJREP','G3R_NOMREP','G3R_PROD','G3R_DESPRD','G3R_GRPPRD','G3R_DESGRP','G3R_TPSEG','G3R_MOEDA','G3R_DETPAX'	}	},;
								{ 'G3S_ITENS', {} 																																				},;
								{ 'G4B_ITENS', {} 																																				},;
								{ 'G4D_ITENS', {} 																																				} }
	Else
		aCpyFlds	:= { 	{ 'G3Q_ITENS', { 'G3Q_CONJUG','G3Q_CLIENT','G3Q_LOJA','G3Q_EXIGCO','G3Q_DESTIN','G3Q_POSTO','G3Q_FILPST','G3Q_INFFAT','G3Q_PROD','G3Q_DESPRD','G3Q_GRPPRD','G3Q_DESGRP','G3Q_FORMPG','G3Q_DESCFP','G3Q_EXIGCO','G3Q_MOEDCL','G3Q_TPEMIS','G3Q_SOLIC','G3Q_NOMESO', 'G3Q_ORDER', 'G3Q_ITOS','G3Q_TES','G3Q_TPSEG' } 	},;
								{ 'G3R_ITENS', { 'G3R_FORNEC','G3R_LOJA','G3R_NOME','G3R_PCC','G3R_TPEMIS','G3R_AGEMIS','G3R_NOMAE','G3R_AGRESE','G3R_NOMAR','G3R_FORREP','G3R_LOJREP','G3R_NOMREP','G3R_PROD','G3R_DESPRD','G3R_GRPPRD','G3R_DESGRP','G3R_TPSEG','G3R_MOEDA','G3R_DETPAX'	}	},;
								{ 'G3S_ITENS', {} 																																				},;
								{ 'G4B_ITENS', {} 																																				},;
								{ 'G3T_ITENS', {'G3T_CODPAX','G3T_NOMPAX','G3T_IDINTE','G3T_LOC','G3T_CODFOR','G3T_LOJAF','G3T_ABCIA','G3T_NOMFOR','G3T_GDS','G3T_AERONA','G3T_TPCABI','G3T_TERORI','G3T_TERDST','G3T_CLASRV','G3T_NRVOO','G3T_DTSAID','G3T_HRINI','G3T_DTCHEG','G3T_HRFIM','G3T_TPPARA','G3T_TMPVOO','G3T_QTDESC'}},;
								{ 'G4D_ITENS', {} 																																				} }

	EndIF

	oModel:GetModel( 'G4B_ITENS' ):SetNoInsertLine( .F. )
	oModel:GetModel( 'G4B_ITENS' ):SetNoDeleteLine( .F. )

	//oModel:GetModel( 'G3T_ITENS' ):SetNoDeleteLine( .F. )

	oModel:GetModel( 'G4D_ITENS' ):SetNoDeleteLine( .F. )	
	oModel:GetModel( 'G4D_ITENS' ):SetNoInsertLine( .F. )


	lRet := T34VlDocAd( oModel, oModel:GetValue( 'G3Q_ITENS', 'G3Q_DOCORI' ), aCpyFlds, aNoAddLines, cOperac )

	oModel:GetModel( 'G4B_ITENS' ):SetNoInsertLine( .T. )
	oModel:GetModel( 'G4B_ITENS' ):SetNoDeleteLine( .T. )

//	oModel:GetModel( 'G4D_ITENS' ):SetNoInsertLine( .T. )
//	oModel:GetModel( 'G4D_ITENS' ):SetNoDeleteLine( .T. )

Return lRet


/*/{Protheus.doc} T34VlDocAd
Função para cópia de dados ao incluir um documento extra de cobrança: ADM, ACM, EMD ou MCO
@type function
@author Anderson Toledo
@since 19/09/2016
@version 1.0
@param oModel, objeto, modelo do registro de venda
@param cDocOrig, character, Id do modelo de origem
@param aCpyFlds, array, Vetor com campos que serão copiados
@param aNoAddLines, array, Vetor com Ids de modelos que não deverão ser criadas novas linhas
/*/
Static Function T34VlDocAd( oModel, cDocOrig, aCpyFlds, aNoAddLines, cOperac )
	Local aLines 		:= FWSaveRows( oModel )
	Local aNoCopy		:= {}
	Local aNoFields	:= {}
	Local aValues 	:= {}
	Local cFormPgto	:= ""
	Local lRet			:= .T.
	Local nLine		:= 1

	//Não utiliza SeekLine pois a linha original pode não ser válida!
	For nLine := 1 to oModel:GetModel('G3Q_ITENS'):Length()
		oModel:GetModel('G3Q_ITENS'):GoLine( nLine )

		If oModel:GetValue('G3Q_ITENS','G3Q_DOC') == cDocOrig .And. oModel:GetValue('G3Q_ITENS','G3Q_OPERAC') = cOperac 
			T34IdNoCpy( oModel, 'G3P_FIELDS', aCpyFlds, aNoCopy )
			T34NoFields( oModel, aCpyFlds, aNoFields )

			aValues := TURxGetVls( 'G3Q_ITENS', .T., aNoCopy, , oModel, aNoAddLines )
			Exit
		EndIf
	Next

	FwRestRows( aLines )

	If len( aValues ) > 0
		oModel:GetModel( 'G3S_ITENS' ):DelAllLines()	
		oModel:GetModel( 'G4B_ITENS' ):DelAllLines()
		oModel:GetModel( 'G4D_ITENS' ):DelAllLines()	
	
		If !TURxSetVs( aValues, aNoFields, oModel, .F. )
			lRet := .F.
		Else
			//é necessário setvalue no tipo da FOP para atualizar o demonstrativo
			cFormPgto := oModel:GetValue( 'G3Q_ITENS', 'G3Q_FORMPG' )
			oModel:GetModel( 'G3Q_ITENS' ):ClearField( 'G3Q_FORMPG' )
			oModel:SetValue( 'G3Q_ITENS', 'G3Q_FORMPG', cFormPgto )
		EndIf
	EndIf

Return lRet


/*/{Protheus.doc} T34IdNoCpy
Verifica os Ids de modelos que não serão copiados
@type function
@author Anderson Toledo
@since 19/09/2016
@version 1.0
@param oModel, objeto, Modelo do registro de venda
@param cIdModel, character, Id do modelo de origem
@param aCpyFlds, array, Vetor com os modelos que serão copiados
@param aNoIdCopy, array, Vetor com retorno de modelos que não serão copiados
/*/
Static Function T34IdNoCpy( oModel, cIdModel, aCpyFlds, aNoIdCopy )
	Local aDependency	:= oModel:GetDependency( cIdModel )
	Local nX 			:= 0

	For nX := 1 to len( aDependency )
		If aScan( aCpyFlds, {|x| x[1] == aDependency[nX][2] } ) == 0
			aAdd( aNoIdCopy, aDependency[nX][2] )
		EndIf

		T34IdNoCpy( oModel, aDependency[nX][2], aCpyFlds, aNoIdCopy )

	Next

Return


/*/{Protheus.doc} T34NoFields
Função que retorna os campos que não serão copiados
@type function
@author anderson.toledo
@since 19/09/2016
@version 1.0
@param oModel, objeto, Modelo do registro de venda
@param aCpyFlds, array, Vetor de configuração
@param aNoFields, array, Vetor de retorno com campos que não serão copiados
/*/
Static Function T34NoFields( oModel, aCpyFlds, aNoFields )
	Local nX 			:= 0
	Local nY 			:= 0
	Local oModelAux	:= nil

	For nX := 1 to len( aCpyFlds )

		If len(aCpyFlds[nX][2]) > 0
			oModelAux := oModel:GetModel( aCpyFlds[nX][1] )
			aStruct := oModelAux:GetStruct():GetFields()

			For nY := 1 to len( aStruct )
				If aScan( aCpyFlds[nX][2], {|x| x == aStruct[nY][3] } ) == 0
					aAdd( aNoFields, aStruct[nY][3] )
				EndIf
			Next
		EndIf
	Next
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} TA034CpyData

Função responsável por efetuar cópia de dados no reembolso. A princípio está 
implementada somente para a cópia dos dados de cartão.

Esta função precisa ter um item de venda com o nro do documento original. 

@sample	TA034CpyData(cIdSubMdl,oModel,aFldCpy)
@param
	cIdSubMdl 	->	Caractere. Nome do Submodelo que terá os Dados Copiados
	oModel		-> 	Objeto de MpFormModel. Modelo do MVC
	aFldCopy	->	Array. Este array de uma dimensão (mas n elementos) informa 		
					quais campos serão copiados. Se omitido, ou passado em branco
					serão copiados todos os campos da estrutura do Model.
@author    Fernando Radu Muscalu
@since     26/09/2016
@version 	12.1.13
/*/
//------------------------------------------------------------------------------
Function TA034CpyData(cIdSubMdl,oModel,aFldCpy)

Local nLnIVAtual 	:= 0
Local nItens		:= 0
Local nX			:= 0

Local aStruct		:= {}
Local aCposValues	:= {}
Local aCopied		:= {}

Default oModel 	:= FwModelActive()
Default aFldCpy	:= {}

nLnIVAtual := oModel:GetModel("G3Q_ITENS"):GetLine()

oModel:GetModel("G3Q_ITENS"):GoLine(1)//SeekLine funciona somente quando se envia para a primeira linha, neste ponto aqui (talvez pq é um gatilho)				

If ( oModel:GetModel("G3Q_ITENS"):SeekLine({{"G3Q_DOC",oModel:GetModel("G3Q_ITENS"):GetValue("G3Q_DOCORI",nLnIVAtual)}}) )
				
	If ( !oModel:GetModel(cIdSubMdl):IsEmpty() )
					
		aStruct := oModel:GetModel(cIdSubMdl):GetStruct():GetFields()
					
		For nItens := 1 to oModel:GetModel(cIdSubMdl):Length()
			
			If ( !oModel:GetModel(cIdSubMdl):IsDeleted() ) 
								
				For nX := 1 to Len(aStruct)
					
					If ( Len(aFldCpy)== 0 .Or. aScan(aFldCpy,aStruct[nX,3]) > 0 ) .And. !("_FILIAL" $ aStruct[nX,3])
						aAdd(aCposValues,{aStruct[nX,3],oModel:GetModel(cIdSubMdl):GetValue(aStruct[nX,3],nItens)})
					Endif
						
				Next nX 
						
				aAdd(aCopied,aClone(aCposValues))
				
				aCposValues := {}
			
			EndIf
					
		Next nItens
	
	EndIf
				
EndIf

oModel:GetModel("G3Q_ITENS"):GoLine(nLnIVAtual)

Return(aCopied)

//------------------------------------------------------------------------------
/*/{Protheus.doc} TA034PstData

Função responsável por efetuar a colagem da cópia de dados no reembolso. A 
princípio está implementada somente para a colagem da cópia dos dados de cartão.

@sample	TA034PstData(aData,cIdSubMdl,oModel,lNoVldData,lForceData)
@param
	aData		-> Array. Array Multidimensional com os dados que serão colados
		aData[n] - Array. Representa a linha que está sendo colada
			aData[n][x,1] - Caractere. Nome do Campo 
			aData[n][x,2] - Qualquer tipo. Conteúdo que será copiado
	cIdSubMdl 	->	Caractere. Nome do Submodelo que terá os Dados Copiados
	oModel		-> 	Objeto de MpFormModel. Modelo do MVC
	lNoVldData	->	Lógico. Não efetuará as validações? (.t. Sim, .f. Não)
	lForceData	->	Lógico. Forçará a cópia dos dados? (.t. Sim, .f. Não)
@author    Fernando Radu Muscalu
@since     26/09/2016
@version 	12.1.13
/*/
//------------------------------------------------------------------------------
Function TA034PstData(aData,cIdSubMdl,oModel,lNoVldData,lForceData)

Local nI	:= 0
Local nX	:= 0

Local cMsgErro	:= ""

Local lRet	:= .T.

Default oModel 		:= FwModelActive()
Default lNoVldData	:= .F.
Default lForceData	:= .F.

For nI := 1 to Len(aData)
	
	If ( nI > 1 )
		
		nLen := oModel:GetModel(cIdSubMdl):Length() 
		
		oModel:GetModel(cIdSubMdl):AddLine()
		
		If ( nLen == oModel:GetModel(cIdSubMdl):Length() )
			lRet := .f.
			Exit
		Endif
		
	Endif
	
	For nX := 1 to Len(aData[nI])
		
		If ( lForceData )
			lRet := oModel:GetModel(cIdSubMdl):ForceValue(aData[nI][nX,1],aData[nI][nX,2])
		ElseIf ( lNoVldData )	
			lRet := oModel:GetModel(cIdSubMdl):LoadValue(aData[nI][nX,1],aData[nI][nX,2])
		ElseIf ( !lNoVldData )
			lRet := oModel:GetModel(cIdSubMdl):SetValue(aData[nI][nX,1],aData[nI][nX,2])			
		EndIf 
				
		If ( !lRet )
			Exit
		Endif	
		
	Next nX
	
Next nI

If ( !lRet .And. !IsBlind())

	cMsgErro := STR0214 + Alltrim(cIdSubMdl) + STR0215 + chr(13) //"Problema para efetuar a cópia de Dados do SubModel "#". Veja os detalhes: "
	cMsgErro += TurGetErrorMsg(oModel)

	FwAlertInfo(cMsgErro,STR0130) // 'Há divergência entre Entidades Adicionais do item original'##"Atenção"
	
EndIf	

Return(lRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} Ta34VlrDia

Função responsável pelo Calculo da tarifa base.

@sample	Ta34VlrDia(cAlias,cDominio)
@param
	cAlias		-> Alias do modelo a ser calculado
	cDominio 	-> Campo de onde originou-se o gatilho
@author    Jacomo A F Lisa
@since     29/09/2016
@version 	12.1.13
/*/
//------------------------------------------------------------------------------
Function Ta34VlrDia(cAlias,cDominio,lDel)
Local oModel		:= FwModelActive()
Local oModelG3Q	:= oModel:GetModel('G3Q_ITENS')
Local oModelG44	:= oModel:GetModel('G44_ITENS')
Local nTarBas		:= oModelG44:GetValue('G44_TARBAS')
Local nValDia		:= oModelG44:GetValue('G44_VLRDIA')
Local cTpSeg		:= oModelG3Q:GetValue('G3Q_TPSEG')
Local oMdlAux		:= nil
Local cModel		:= ""
Local nX			:= 0
Local nMult		:= 0 
Local aSaveLines	:= {}
Local lIsInCall	:= FwIsInCallStac("Tur034EdtVld")
Default cDominio	:= ""
Default lDel		:= .F.
If ValType(cAlias) == "U" .or. Empty(cAlias)
	IF cTpSeg == '2'
		cAlias := "G3U"
	ElseIf cTpSeg == '3'
		cAlias := "G3V"
	ElseIf cTpSeg == 'B'
		cAlias := "G43"
	Endif
Else
	IF (cTpSeg == '2' .and. cAlias <> "G3U" ) .or. ;
		(cTpSeg == '3' .and. cAlias <> "G3V") .or. ;
		(cTpSeg == 'B' .and. cAlias <> "G43") 
		Return .t.
	Endif
Endif 
	If cTpSeg $ '2|3|B' .Or. ( cTpSeg $ '2|3|B' .And. FwIsInCallStack( 'TA042ACERT' ) )
	cModel		:= cAlias+"_ITENS"
	oMdlAux	:= oModel:GetModel(cModel)
	nLine		:= oMdlAux:GetLine() 
	For nX := 1 To oMdlAux:Length()
		oMdlAux:GoLine(nX)
		If	(lIsInCall .and. !lDel .and. nX == nLine .and. oMdlAux:IsDeleted()) .or. ;
			(lIsInCall .and. nX <> nLine .and. !oMdlAux:IsDeleted()) .or. ;
			(!lIsInCall .and. !oMdlAux:IsDeleted())
			nQtdeDias	:= IIF(oMdlAux:GetValue(cAlias+'_QTDDIA') < 0, 1, oMdlAux:GetValue(cAlias+'_QTDDIA'))
			nQtdeProd	:= oMdlAux:GetValue(cAlias+'_QTDPRD')
			nMult		+= nQtdeDias * nQtdeProd
		Endif
	Next nX
	If cDominio <> "G44_TARBAS"
		oModelG44:SetValue('G44_TARBAS', nValDia * nMult)
	Else
		oModelG44:SetValue('G44_VLRDIA', nTarBas / nMult )
	EndIf 
	oMdlAux:GoLine(nLine)
EndIf  
FWRestRows( aSaveLines )
Return .T.


//------------------------------------------------------------------------------
/*/{Protheus.doc} T034BLoad

Função responsável pela carga do campo PODALT

@sample	T034BLoad(oMdlG3Q)
@author    Jacomo A F Lisa
@since     29/09/2016
@version 	12.1.13
/*/
//------------------------------------------------------------------------------	

Static Function T034BLoad(oMdlG3Q)

Local aRet			:= FormLoadGrid(oMdlG3Q)
Local aCampos		:= oMdlG3Q:GetStruct():GetFields()
Local nPos_Pod	:= aScan(aCampos, {|x| AllTrim(x[3]) == "G3Q_PODALT" })
Local nPos_RV		:= aScan(aCampos, {|x| AllTrim(x[3]) == "G3Q_NUMID" })
Local nPos_IV		:= aScan(aCampos, {|x| AllTrim(x[3]) == "G3Q_IDITEM" })
Local nPos_Seq	:= aScan(aCampos, {|x| AllTrim(x[3]) == "G3Q_NUMSEQ" })
Local cRV		:= ""
Local cIV		:= ""
Local cSeq		:= ""
Local n1		:= 0

If oMdlG3Q:GetOperation() == MODEL_OPERATION_UPDATE .and. nPos_Pod > 0
	For n1 := 1 to Len(aRet)
		cRV	:= aRet[n1][2][nPos_RV]
		cIV	:= aRet[n1][2][nPos_IV]
		cSeq:= aRet[n1][2][nPos_Seq]

		aRet[n1][2][nPos_Pod] := IIf(T34VldAlt(cRV,cIV,cSeq),'1','2')
	Next
Endif

Return aRet


/*/{Protheus.doc} T34Segmento
Função para alterar os valores da variável static nSegmento
@type Function
@author Anderson Toledo
@since 24/10/2016
@version 12.1.13
/*/
Function T34Segmento( nSeg )
	nSegmento := nSeg
Return

/*/{Protheus.doc} T34DadosUsr
Função para alterar os valores da variável static aDadosUsr
@type Function
@author Anderson Toledo
@since 24/10/2016
@version 12.1.13
/*/
Function T34DadosUsr( aDados )
	aDadosUsr := aDados
Return

/*/{Protheus.doc} T34CaAcCli
Função para apagar os acordos e itens financeiros do cliente
@type Function
@author Anderson Toledo
@since 24/10/2016
@version 12.1.13
/*/
Static Function T34CaAcCli( oModel )
	Local nLinha	 	:= 0
	Local oMdlG48A := oModel:GetModel( 'G48A_ITENS' )
	Local oMdlG4CA := oModel:GetModel( 'G4CA_ITENS' )
	Local lCanDeG48A	:= oMdlG48A:CanDeleteLine()
	Local lCanDeG4CA	:= oMdlG4CA:CanDeleteLine()
	
			
	For nLinha := 1 To oMdlG48A:Length()
		oMdlG48A:GoLine(nLinha)
				
		oMdlG48A:SetValue( 'G48_STATUS', '3' )
	Next
				
	oMdlG48A:SetNoDeleteLine(.F.)
	oMdlG4CA:SetNoDeleteLine(.F.)
			
	oMdlG48A:DelAllLines()
	oMdlG4CA:DelAllLines()	

	oMdlG48A:SetNoDeleteLine( !lCanDeG48A )
	oMdlG4CA:SetNoDeleteLine( !lCanDeG4CA )

Return

/*/{Protheus.doc} T34CPOEDT
(long_description)
@type function
@author osmar.junior
@since 16/11/2016
@version 1.0
@param cCampo, character, (Descrição do parâmetro)
@param cAcao, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function T34CPOEDT(lPodeAlt,cCampo,cAcao, oModel)
Local lRet := .F.
Local aCamposEdt := {}

DEFAULT cCampo := ''

If lPodeAlt
	//Não permite alterar fornecedor de report caso a chamada de alteração venha da conciliação aérea
	If FwIsInCallStack( 'T039ALTRV' ) .And. cCampo $ 'G3R_FORREP|G3R_LOJREP|'
		lRet := .F.
	Else
		lRet := .T.
	EndIf	
Else
	aCamposEdt := CamposEdit(cAcao, @lPodeAlt,oModel, IIF(cCampo $ 'G3R_FORREP|G3R_LOJREP|G3Q_SOLIC|G3Q_NOMESO' ,.T.,.F.) )

	lRet := AScan(aCamposEdt,{|x| x == cCampo }) > 0

EndIf

Return lRet


/*/{Protheus.doc} Tura34ChNo
(long_description)
@type function
@author osmar.junior
@since 28/11/2016
@version 1.0
@param cCampo, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Function Tura34ChNo(cCampo)
Local oModel    := FwModelActive()
Local lRet := .T.
Local cValor := STRTRAN(oModel:GetModel('G3S_ITENS'):GetValue(cCampo),"'","")


oModel:GetModel('G3S_ITENS'):SetValue(cCampo		,cValor)

Return lRet


/*/{Protheus.doc} T34TrSeg1
Função para cópia de campos no segmento aéreo
@type function
@author Anderson Toledo
@since 25/11/2016
@version 1.0
/*/
Function T34TrSeg1()
	Local aFldCopy	:= {'G3T_LOC','G3T_CODFOR','G3T_LOJAF','G3T_GDS'}
	Local aVlrFlds	:= {}
	Local nX			:= 0
	Local nY			:= 0		
	Local nLine		:= 0
	Local oModel 		:= FwModelActive()
	Local oModelG3T	:= oModel:GetModel( 'G3T_ITENS' )

	nLine := oModelG3T:GetLine()

	If nLine > 1 
	
		For nX := 1 to oModelG3T:Length()
			oModelG3T:GoLine( nX )
			
			If nX <> nLine .And. !oModelG3T:IsDeleted() 
				For nY := 1 to len( aFldCopy )
					If oModelG3T:HasField( aFldCopy[nY] )
						aAdd( aVlrFlds, { aFldCopy[nY], oModelG3T:GetValue( aFldCopy[nY] ) } )
					EndIf
				Next
				
				Exit
			EndIf
			
		Next
		
		oModelG3T:GoLine( nLine )
		
		For nY := 1 to len( aVlrFlds )
			oModelG3T:SetValue( aVlrFlds[nY][1], aVlrFlds[nY][2] )
		Next	
		
	EndIf

Return

Static Function T34TOTDM(oModel)
	Local nItem :=0

	//Atualiza os itens financeiros ja aplicados
	nValCliente := 0
	nValFornec  := 0
	nValReceita := 0

	nLinAux:= oModel:GetModel("G9KA_ITENS"):GetLine()
	For nItem := 1 To oModel:GetModel("G9KA_ITENS"):Length()
		oModel:GetModel("G9KA_ITENS"):GoLine(nItem)
		If !oModel:GetModel("G9KA_ITENS"):isDeleted()
			nValCliente += oModel:GetModel("G9KA_ITENS"):GetValue("G9K_VALOR")
		EndIf
	Next nItem
	oModel:GetModel("G9KA_ITENS"):GoLine(nLinAux)

	nLinAux:= oModel:GetModel("G9KB_ITENS"):GetLine()
	For nItem := 1 To oModel:GetModel("G9KB_ITENS"):Length()
		oModel:GetModel("G9KB_ITENS"):GoLine(nItem)
		If !oModel:GetModel("G9KB_ITENS"):isDeleted()
			nValFornec += oModel:GetModel("G9KB_ITENS"):GetValue("G9K_VALOR")
		EndIf
	Next nItem
	oModel:GetModel("G9KB_ITENS"):GoLine(nLinAux)

	nValReceita := nValCliente + nValFornec

	If !IsBlind() .AND. ValType(oValCliente) == "O" .AND. ValType(oValFornec) == "O" .AND. ValType(oValReceita) == "O"  .And. !IsInCallStack('TURA040')
		oValCliente:Refresh()
		oValFornec:Refresh()
		oValReceita:Refresh()
	Endif

Return

Static Function T34GetPrc( cNumId, cIdItem, cSeqPrc )
	Local cConcil	:= ""
	Local nX		:= 0
	Local oModel 	:= FwModelActive()
	Local oModelG3Q	:= oModel:GetModel( 'G3Q_ITENS' )
	Local oModelG3R	:= oModel:GetModel( 'G3R_ITENS' )
	Local aLines	:= FwSaveRows( oModel )
	
	For nX := 1 to oModelG3Q:Length()
		oModelG3Q:GoLine( nX )
		
		If oModelG3Q:GetValue( "G3Q_NUMID" ) == cNumId .And.;
		 	oModelG3Q:GetValue( "G3Q_IDITEM" ) == cIdItem .And.;
		 	oModelG3Q:GetValue( "G3Q_NUMSEQ" ) == cSeqPrc
		 		 	
		 	cConcil := oModelG3R:GetValue( "G3R_CONCIL" )
		 	Exit
		 EndIf
		 
	Next
	
	FwRestRows( aLines )
	
Return cConcil

/*/{Protheus.doc} CamposEdit
(long_description)
@type function
@author osmar.junior
@since 24/02/2017
@version 1.0
@param cAcao, character, (Descrição do parâmetro)
@param lPodeAlt, ${param_type}, (Descrição do parâmetro)
@param oModel, objeto, (Descrição do parâmetro)
@param lPergunte, ${param_type}, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function CamposEdit(cAcao, lPodeAlt, oModel, lAltReport)
Local aCamposEdt := {}

	If cAcao == "CANSETVALUE"	
		AADD(aCamposEdt, 'G44_TPTAR')
		AADD(aCamposEdt, 'G4E_DESTFN')
		AADD(aCamposEdt, 'G4E_LIMREE')
		If T34VAltSol()
			AADD(aCamposEdt, 'G3Q_SOLIC')
			AADD(aCamposEdt, 'G3Q_NOMESO')
		EndIF
		
		//Valida os itens financeiros e se está em conciliação, é a mesma usada para validar inclusão de acordos
		//Não permite alterar fornecedor de report caso a chamada de alteração venha da conciliação aérea
		If T34VIncAco('2') .And. !FwIsInCallStack( 'T039ALTRV' )
			AADD(aCamposEdt, 'G3R_FORREP')
			AADD(aCamposEdt, 'G3R_LOJREP')
			AADD(aCamposEdt, 'G3R_NOMREP')
		EndIf
		
	ElseIf cAcao == "SETVALUE"	
		AADD(aCamposEdt, 'G3Q_SOLIC')
		AADD(aCamposEdt, 'G3Q_NOMESO')
		AADD(aCamposEdt, 'G3R_VLCOMI')
		AADD(aCamposEdt, 'G3R_VLINCE')
		AADD(aCamposEdt, 'G3R_TXFORN')
		AADD(aCamposEdt, 'G3R_TAXADU')
		AADD(aCamposEdt, 'G3R_TOTREC')
		AADD(aCamposEdt, 'G3R_VLFIM')
		AADD(aCamposEdt, 'G4E_DESTFN')
		AADD(aCamposEdt, 'G4E_LIMREE')
		
		//If IsBlind() .Or. !lAltReport .Or. IsInCallStack('T34ajustac') .Or. (FwAlertYesNo(STR0232 , '') .And. Tura34Inte(oModel:GetModel('G48B_ITENS'), .T.))	// "Deseja realizar a alteração manualmente?" 
			AADD(aCamposEdt, 'G3R_FORREP')
			AADD(aCamposEdt, 'G3R_LOJREP')
			AADD(aCamposEdt, 'G3R_NOMREP')
		//EndIf
		
		If !Empty(oModel:GetValue("G3R_ITENS", "G3R_SEQPRC"))
			AADD(aCamposEdt, 'G3Q_LEGENDA')
			AADD(aCamposEdt, 'G3Q_ACORDO')	
			AADD(aCamposEdt, 'G3Q_MOTCAN')	
			AADD(aCamposEdt, 'G3Q_DESCAN')	
			AADD(aCamposEdt, 'G3Q_STATUS')	
			AADD(aCamposEdt, 'G3R_STATUS')	
			AADD(aCamposEdt, 'G48_STATUS')
			lPodeAlt := .T.
		EndIf
		
	EndIf	
	
Return aCamposEdt

/*/{Protheus.doc} T34AjustAc
(long_description)
@type function
@author osmar.junior
@since 24/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Function T34AjustAc(cCampo)
	Local oModel 		:= FwModelActive()
	Local oView     	:= FwViewActive()
	Local oModelG48B	:= oModel:GetModel('G48B_ITENS')
	Local oModelG4CB	:= oModel:GetModel('G4CB_ITENS')
	Local oModelG3R	:= oModel:GetModel('G3R_ITENS')
	Local nLinhaG48B	:= oModelG48B:GetLine()
	Local nLinhaG4CB	:= oModelG4CB:GetLine()
	Local nX			:= 0
	Local lPodeAlt	:= oModel:GetModel('G3Q_ITENS'):GetValue("G3Q_PODALT") <> '2'
	Local xRetorno 	:= oModelG3R:GetValue('G3R_NOMREP')
	
	If T34CPOEDT(lPodeAlt,cCampo,'SETVALUE', oModel)
	
		//Itens Financeiros - Venda
		For nX := 1 To oModelG4CB:Length()
			oModelG4CB:GoLine(nX)
			
			If Empty(oModelG4CB:GetValue('G4C_CARTUR')) .And. oModelG4CB:GetValue('G4C_TIPO') $ '1|2'
				oModelG4CB:LoadValue('G4C_CODIGO'	, oModelG3R:GetValue('G3R_FORREP') )
				oModelG4CB:LoadValue('G4C_LOJA'		, oModelG3R:GetValue('G3R_LOJREP') )
				oModelG4CB:LoadValue('G4C_NREDUZ'	, oModelG3R:GetValue('G3R_NOMREP') )	
			EndIf
			
		Next nX	
	
		//Itens Financeiros - Acordos de Fornecedores
		For nX := 1 To oModelG48B:Length()
			oModelG48B:GoLine(nX)
			
			If !oModelG48B:IsDeleted()
			
				If G4W->(dbSeek(xFilial("G4W")+oModelG48B:GetValue('G48_CODACD')+oModelG48B:GetValue('G48_CODREC')))	
				
					If G4W->G4W_TPENT == "2"
					
						If oModelG4CB:SeekLine( { {'G4C_NUMACD', oModelG48B:GetValue('G48_CODACD')}, {'G4C_CLASS', oModelG48B:GetValue('G48_CLASS')} } )
						
							oModelG4CB:LoadValue('G4C_CODIGO'	, oModelG3R:GetValue('G3R_FORREP') )
							oModelG4CB:LoadValue('G4C_LOJA'		, oModelG3R:GetValue('G3R_LOJREP') )
							oModelG4CB:LoadValue('G4C_NREDUZ'	, oModelG3R:GetValue('G3R_NOMREP') )						
							
						EndIf
						
					EndIf	
					
				EndIf
								
			EndIf
			
		Next nX
		
		If !IsBLind()
			oView:GetViewObj("G4CB_ITENS")[3]:Refresh(.T.,.F.)
		Endif	
		
		oModelG48B:GoLine(nLinhaG48B)
		oModelG4CB:GoLine(nLinhaG4CB)
	EndIf
	
	
Return xRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} Ta34ACFREV
	Valida Existência do acordo retornando a última revisão válida.

@since		04/03/2016
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Ta34ACFREV(cAcordo)

Local cQryAlias := GetNextAlias()
Local cRevis := ""

If !Empty(cAcordo)

	BeginSql Alias cQryAlias
		SELECT
			G4W.G4W_CODACO,
			MAX(G4W.G4W_CODREV) REVIS
		FROM
			%table:G4W% G4W
		WHERE
			G4W.G4W_FILIAL = %xFilial:G4W% AND G4W.%NotDel% AND
			G4W.G4W_CODACO = %exp:cAcordo% AND
			G4W.G4W_MSBLQL = '2'
		GROUP BY G4W_CODACO
	EndSql

	If (cQryAlias)->(!Eof())
		cRevis := (cQryAlias)->REVIS
	EndIf

	(cQryAlias)->( dbCloseArea() )

EndIf

Return cRevis

//------------------------------------------------------------------------------
/*/{Protheus.doc} T34VAltSol
Valida se os itens financeiros do cliente estão finalizados/faturados

@autor		Thiago Tavares
@since		08/03/2017
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function T34VAltSol() 

Local lRetorno := .T.
Local oModel   := FwModelActive()
Local oMdlG4C  := oModel:GetModel("G4CA_ITENS")
Local nX       := 0

//Valida se existe algum item financeiro de intermediação finalizado
For nX := 1 To oMdlG4C:Length()
	oMdlG4C:GoLine(nX)
	If !oMdlG4C:IsDeleted() .And. (oMdlG4C:GetValue('G4C_TIPO') $ '1|2|5' .Or. oMdlG4C:GetValue('G4C_CLASS') == 'V01')
		If oMdlG4C:GetValue('G4C_STATUS') == '4'
			lRetorno := .F.
			Exit
		EndIf
	EndIf
Next

Return lRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} TA034TemRat
Verifica se o item de venda posicionado tem rateio

@autor		Thiago Tavares
@since		09/03/2017
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function TA034TemRat(oModel) 

Local oMdlG4A := oModel:GetModel('G4A_ITENS')
Local lRet    := .F.
Local nX      := 0

For nX := 1 To oMdlG4A:Length()
	oMdlG4A:GoLine(nX)
	If !oMdlG4A:IsDeleted() .And. !Empty(oMdlG4A:GetValue('G4A_ITEM'))
		lRet := .T.
		Exit
	EndIf
Next nX
  
Return lRet


/*/{Protheus.doc} T34VlrSer
Função para calculo do valor líquido
@author anderson.toledo
@since 08/06/2017
@version 1.0
@param oModel, object, Objeto model do registro de venda
@param nTipo, numeric, 1 - visão do cliente, 2 - visão do fornecedor
@type function
/*/
Function T34VlrSer( oModel, nTipo )
	Local aPerFOP	:= {}
	Local nValor	:= 0
	Local oMdl		:= nil
	Local oMdlRee	:= nil

	DEFAULT oModel := FwModelActive()
	
	If nTipo == 1
		oMdl := oModel:GetModel('G3Q_ITENS')
		
		If oMdl:GetValue( 'G3Q_OPERAC' ) == '2'
		
			oMdlRee := oModel:GetModel('G4E_ITENS')
		
			nValor := 	+ oMdl:GetValue( 'G3Q_PRCBAS' );
						+ oMdl:GetValue( 'G3Q_TAXA' );
						+ oMdl:GetValue( 'G3Q_EXTRA' );
						- IIF(T34IsFatur( oModel, nTipo ) .Or. oMdlRee:GetValue( 'G4E_ESTDU' ) == '1', oMdl:GetValue( 'G3Q_TAXADU' ), 0 )	
		
		Else
			//Fórmula: Valor Serviço = Tarifa Agência + (Taxa – Taxa de Reembolso) + Extras + Taxa DU
			//G3Q_TAXA já é o resultado entre (Taxa – Taxa de Reembolso)
			//TAXA DU se é faturado, compõe o valor de serviço do cliente
			nValor := 	+ oMdl:GetValue( 'G3Q_PRCBAS' );
						+ oMdl:GetValue( 'G3Q_TAXA' );
						+ oMdl:GetValue( 'G3Q_EXTRA' );
						+ oMdl:GetValue( 'G3Q_TAXADU' )
		EndIf				
		
	Else
		oMdl := oModel:GetModel('G3R_ITENS')
		
		If oMdl:GetValue( 'G3R_OPERAC' ) == '2'
		
			oMdlRee := oModel:GetModel('G4E_ITENS')
		
			//Fórmula: Valor Serviço = Tarifa + (Taxa – Taxa de Reembolso) + Extras + Taxa DU
			//TAXA DU só entra quando não é intermediação
			nValor := 	+ oMdl:GetValue( 'G3R_TARIFA' ) ;
						+ ( oMdl:GetValue( 'G3R_TAXA' ) - oMdl:GetValue( 'G3R_TXREE' ) );
						+ oMdl:GetValue( 'G3R_EXTRAS' ) ;
						- IIF(T34IsFatur( oModel, nTipo ) .Or. oMdlRee:GetValue( 'G4E_ESTDU' ) == '1', oMdl:GetValue( 'G3R_TAXADU' ), 0 )				
		Else
			//Fórmula: Valor Serviço = Tarifa + (Taxa – Taxa de Reembolso) + Extras + Taxa DU
			//TAXA DU só entra quando não é intermediação
			nValor := 	+ oMdl:GetValue( 'G3R_TARIFA' ) ;
						+ ( oMdl:GetValue( 'G3R_TAXA' ) - oMdl:GetValue( 'G3R_TXREE' ) ) ;
						+ oMdl:GetValue( 'G3R_EXTRAS' ) ;
						+ oMdl:GetValue( 'G3R_TAXADU' )
						
		 EndIf		
	EndIf

Return nValor


/*/{Protheus.doc} T34VlrFim
Função para calculo do valor final
@type function
@param oModel, object, Objeto model do registro de venda
@param nTipo, numeric, 1 - visão do cliente, 2 - visão do fornecedor
@author Anderson Toledo
@since 05/01/2017
@version 1.0
/*/
Function T34VlrFim(  oModel, nTipo  )
	Local oMdl			:= nil
	Local nX			:= 0
	Local nValor 		:= 0
	Local aPercFOP		:= {}
	
	DEFAULT	oModel	:= FwModelActive()

	aPercFOP		:= T34PerFOP(oModel, nTipo )

	//O vetor aPercFOP possui duas posições:
	//[1][1] - FOP Intermediação
	//[1][2] - Percentual da FOP de intermediação variando de 0% a 100%
	//[2][1] - FOP Pagamento direto
	//[2][2] - Percentual da FOP de pagamento direto variando de 0% a 100%

	
	If nTipo == 2 //Valor Líquido Fornecedor
		oMdl := oModel:GetModel( 'G3R_ITENS' )
		//Fórmula: Valor Líq. Fornecedor = Valor do Serviço + Taxa Fornecedor – Comissão – Incentivo – Taxa DU
		//TADA DU apenas quando faturado entra na fórmula do valor líquido
		If aPercFOP[1][2] > 0 .Or. aPercFOP[3][2] > 0
			If oMdl:GetValue( 'G3R_OPERAC' ) == '2'
				nValor :=	( oMdl:GetValue( 'G3R_VLRSER' ) * ( (aPercFOP[1][2] + aPercFOP[3][2]) / 100 ) );
							- oMdl:GetValue( 'G3R_TXFORN' ) ;
							+ oMdl:GetValue( 'G3R_VLCOMI' ) ;
							+ oMdl:GetValue( 'G3R_VLINCE' ) ;
							+ oMdl:GetValue( 'G3R_TAXADU' )  
			Else
				nValor :=	( oMdl:GetValue( 'G3R_VLRSER' ) * ( (aPercFOP[1][2] + aPercFOP[3][2]) / 100 ) );
							+ oMdl:GetValue( 'G3R_TXFORN' ) ;
							- oMdl:GetValue( 'G3R_VLCOMI' ) ;
							- oMdl:GetValue( 'G3R_VLINCE' ) ;
							- oMdl:GetValue( 'G3R_TAXADU' ) 
			EndIf
		Else
			If oMdl:GetValue( 'G3R_OPERAC' ) == '2'
				nValor :=	- oMdl:GetValue( 'G3R_TXFORN' ) ;
							+ oMdl:GetValue( 'G3R_VLCOMI' ) ;
							+ oMdl:GetValue( 'G3R_VLINCE' ) ;
							+ oMdl:GetValue( 'G3R_TAXADU' )  
			Else
				nValor :=	+ oMdl:GetValue( 'G3R_TXFORN' ) ;
							- oMdl:GetValue( 'G3R_VLCOMI' ) ;
							- oMdl:GetValue( 'G3R_VLINCE' ) ;
							- oMdl:GetValue( 'G3R_TAXADU' )  
			EndIf
		EndIf		  
	Else
		oMdl := oModel:GetModel( 'G3Q_ITENS' )
		//Fórmula: Valor Final = Valor Serviço + Taxa Agência + Fee – Repasse
		//O valor ser serviço entra na fórmula somente quando FOP é intermediação, por isso utiliza o percentual da FOP intermediação 
		If aPercFOP[1][2] > 0
			If oMdl:GetValue( 'G3Q_OPERAC' ) == '2'
				nValor :=	( (oMdl:GetValue( 'G3Q_VLRSER' ) + oMdl:GetValue( 'G3Q_TAXADU' ) ) * ( aPercFOP[1][2] / 100 ) );
							- oMdl:GetValue( 'G3Q_TAXADU' );
							- oMdl:GetValue( 'G3Q_TAXAAG' );
							- oMdl:GetValue( 'G3Q_FEE' );
							+ oMdl:GetValue( 'G3Q_REPASS');
							+ oMdl:GetValue( 'G3Q_DESC' )			
			Else
				nValor :=	( (oMdl:GetValue( 'G3Q_VLRSER' ) - oMdl:GetValue( 'G3Q_TAXADU' ) ) * ( aPercFOP[1][2] / 100 ) );
							+ oMdl:GetValue( 'G3Q_TAXADU' );
							+ oMdl:GetValue( 'G3Q_TAXAAG' );
							+ oMdl:GetValue( 'G3Q_FEE' );
							- oMdl:GetValue( 'G3Q_REPASS' );
							- oMdl:GetValue( 'G3Q_DESC')
			EndIf
							
		Else
			If oMdl:GetValue( 'G3Q_OPERAC' ) == '2'
				nValor :=	- oMdl:GetValue( 'G3Q_TAXAAG');
					 		- oMdl:GetValue( 'G3Q_FEE');
					 		+ oMdl:GetValue( 'G3Q_REPASS');
					 		+ oMdl:GetValue( 'G3Q_DESC' )			
			Else
				nValor :=	+ oMdl:GetValue( 'G3Q_TAXAAG' );
					 		+ oMdl:GetValue( 'G3Q_FEE' );
					 		- oMdl:GetValue( 'G3Q_REPASS');
					 		- oMdl:GetValue( 'G3Q_DESC' )
			EndIf
		EndIf		 		
	EndIf
	
Return nValor 



/*/{Protheus.doc} T34PerFOP
Retorna o percentual da FOP para intermediação e direto agência
@author Anderson Toledo
@since 08/06/2017
@version 1.0
@param oModel, object, Objeto model do registro de venda
@param nTipo, numeric, 1 - visão do cliente, 2 - visão do fornecedor
@type function
/*/
Static Function T34PerFOP(oModel, nTipo )
	Local aSaveLines:= FwSaveRows( oModel )
	Local aPerFOP 	:=  { {"1",0},{"2",0},{"3",0} }
	Local nX		:= 0
	Local oModelG9K	:= IIF(nTipo==2,oModel:GetModel( 'G9KB_ITENS' ),oModel:GetModel( 'G9KA_ITENS' ))
	
	//G9K_TPFOP - 1=Intermediacao;2=Direta Agencia;3=Pagamento Direto
	//G9K_MODO	- 0=Outros;1=Fatura;2=Apuracao;3=POS;4=Cartao Agencia;5=Cartao Cliente                                                            
	
	If !( oModelG9K:IsEmpty() )
		For nX := 1 to oModelG9K:Length()
			oModelG9K:GoLine(nX)
			
			If !( oModelG9K:IsDeleted() )
			
				//Para fornecedor, cartão agência é considerado cartão
				If nTipo == 2
					If oModelG9K:GetValue( 'G9K_TPFOP' ) == '1' .And. oModelG9K:GetValue( 'G9K_MODO' ) == '1'
						aPerFOP[1][2] += oModelG9K:GetValue( 'G9K_VLPERC' )
					ElseIf oModelG9K:GetValue( 'G9K_TPFOP' ) == '1' .And. oModelG9K:GetValue( 'G9K_MODO' ) == '4'
						aPerFOP[3][2] += oModelG9K:GetValue( 'G9K_VLPERC' )
					Else
						aPerFOP[2][2] += oModelG9K:GetValue( 'G9K_VLPERC' )
					EndIf
									
				Else
					//Intermediação e direto agência tem o mesmo tratamento para cliente
					If oModelG9K:GetValue( 'G9K_TPFOP' ) == '1' .Or. oModelG9K:GetValue( 'G9K_TPFOP' ) == '2'
						aPerFOP[1][2] += oModelG9K:GetValue( 'G9K_VLPERC' )
					Else
						aPerFOP[2][2] += oModelG9K:GetValue( 'G9K_VLPERC' )
					EndIf
					
				EndIf
					
			EndIf
		Next
	EndIf
	
	FwRestRows( aSaveLines )
	
Return aPerFOP

/*/{Protheus.doc} T34IsFatur
Indica se o RV é faturado ou pagamento direto de acordo com a visão do fornecedor ou cliente
@author Anderson Toledo
@since 08/06/2017
@version 1.0
@param oModel, object, Objeto model do registro de venda
@param nTipo, numeric, 1 - visão do cliente se é intermediação, 2 - visão do fornecedor se é intermediação
@type function
/*/
Function T34IsFatur( oModel, nTipo )
	Local aPerFOP

	If nTipo == 1 
		aPerFOP := T34PerFOP( oModel, 1 )
	Else
		aPerFOP := T34PerFOP( oModel, 2 )
	EndIf
	
Return aPerFOP[1][2] > 0

/*/{Protheus.doc} T34VldAcd
Função para validar tipos de acordo são validos de acordo com a FOP utilizada
@author Anderson Toledo
@since 27/06/2017
@version 1.0
@param oModel, object, Objeto model do registro de venda
@param cMsg, String, Variável informada por referência que irá retornar o código dos acordos inválidos 
@type function
/*/
Function T34VldAcd( oModel, aAcdClass, lAtivo )
	Local aLines	:= FwSaveRows( oModel )
	Local aItSeek	:= 	{}
	Local lInterm		:= .F.
	Local lCartaoCli	:= .F.	
	Local lRet 		:= .T.
	Local nX		:= 0
	Local oModelG3Q		:= oModel:GetModel( 'G3Q_ITENS' )
	Local oModelG48A	:= oModel:GetModel( 'G48A_ITENS' )
	Local oModelG9KA	:= oModel:GetModel( 'G9KA_ITENS' )
		
	DEFAULT aAcdClass	:= {}
	DEFAULT lAtivo		:= .T.

	aItSeek	:= 	{ 	{ { {'G48_CLASS','C08'}, { 'G48_STATUS', IIF( lAtivo, '1', '3' ) } }, {|| .F. } } ,;
					{ { {'G48_CLASS','C09'}, { 'G48_STATUS', IIF( lAtivo, '1', '3' ) } }, {|| .F. } } ,;
					{ { {'G48_CLASS','C11'}, { 'G48_STATUS', IIF( lAtivo, '1', '3' ) } }, {|| lCartaoCli } } }


		
	If !oModelG9KA:IsEmpty()
		//Verifica se no demonstrativo financeiro tem itens para geração do valor de serviço	
		For nX := 1 to oModelG9KA:Length()
			oModelG9KA:GoLine( nX )
			
			If !oModelG9KA:isDeleted() .And. oModelG9KA:GetValue("G9K_VLPERC") > 0 .And. ; 
				oModelG9KA:GetValue("G9K_TPFOP") $ "1|2"
				
				lInterm := .T.
				Exit
				
			ElseIf !oModelG9KA:isDeleted() .And. oModelG9KA:GetValue("G9K_TPFOP") == "3" .And. oModelG9KA:GetValue("G9K_MODO") == '5' 
				
				lCartaoCli := .T.  
			
			EndIf
			
		Next
		
	EndIf

		
	If !lInterm
		//Verifica se o Item de Venda não gera linha de serviço G4C		
		If !(oModelG3Q:GetValue("G3Q_STATUS") $ "3|4") .And. oModelG3Q:GetValue("G3Q_OPERAC") <> '4' .And. oModelG3Q:GetValue("G3Q_DESPOP") <> '1' 
	
			For nX := 1 to len( aItSeek )
				If oModelG48A:SeekLine( aItSeek[nX][1] ) .And. !( Eval( aItSeek[nX][2] ) )
					If aScan(aAcdClass, {|x| x == oModelG48A:GetValue( 'G48_CLASS' ) } ) == 0
						aAdd( aAcdClass, oModelG48A:GetValue( 'G48_CLASS' ) )
					EndIf	
					lRet := .F.
				EndIf
			Next
			
		EndIf
		
	EndIf
	
	FwRestRows( aLines )
	
Return lRet

/*/{Protheus.doc} T34AcdToStr
Função para validar tipos de acordo são validos de acordo com a FOP utilizada
@author Anderson Toledo
@since 27/06/2017
@version 1.0
@type function
/*/
Static Function T34AcdToStr( aClassAcd )
	Local nX 	:= 0
	Local cMsg	:= ""
	
	For nX := 1 to len( aClassAcd )
		If nX > 1 
			cMsg += ','
		EndIf
		
		cMsg += aClassAcd[nX]	
	Next
	
Return cMsg

/*/{Protheus.doc} T34AcdToStr
Função para gerar rateio por quebra de entidade
@author Anderson Toledo
@since 06/07/2017
@version 1.0
@type function
/*/
Function T34GerRat( oModel )
	Local aRateio		:= {}
	Local lPri	 	:= .f.
	Local nItemRateio	:= 0
	Local nPosRat		:= 0
	Local nPax		:= 0
	Local nItemRat	:= 0	
	Local nQtdPax 	:= 0
	Local nValPer 	:= 0
	Local nValPri 	:= 0

	Local oModelG3Q := oModel:GetModel('G3Q_ITENS')
	Local oModelG4A := oModel:GetModel('G4A_ITENS')
	Local oModelG4B := oModel:GetModel('G4B_ITENS')
	Local oModelG3S := oModel:GetModel('G3S_ITENS')
	Local oMdlEntid := oModel:GetModel('ENTIDADE')
	Local oStruEnt	:= oMdlEntid:GetStruct()
	
	oStruEnt:SetProperty( 'G3E_CODIGO' , MODEL_FIELD_NOUPD, .F.)
	
	//Apura os rateios definidos
	If oModelG4A:Length(.T.) > 0
		For nItemRateio := 1 To oModelG4A:Length()
			oModelG4A:GoLine(nItemRateio)
			If !oModelG4A:isDeleted() .And. oModelG4A:GetValue("G4A_PERRAT") > 0
				//Apura o rateio
				AAdd(aRateio,{	oModelG4A:GetValue("G4A_ITEM"),;
								oModelG4A:GetValue("G4A_PERRAT"),;
								oModelG4A:GetValue("G4A_LOJA"),;
								oModelG4A:GetValue("G4A_TPENT") })
			EndIf
		Next nItemRateio
	EndIf
	
	//Gera rateio automático pela entidade de quebra
	If Len(aRateio) <= 0
	
		DbSelectarea("G67")
		G67->(DbsetOrder(2))
		If G67->(DbSeek(xFilial("G67")+oModelG3Q:GetValue("G3Q_CLICMP")+"1"+"1"+"1"))  // 1-Venda + 1-Quebra + 1-Entd. Adicional
			
			nQtdPax := oModelG3S:Length(.T.)
			nValPer := TUR34ROUND(100/nQtdPax,"G4A_PERRAT")
			nValPri := (100 - (nValPer * nQtdPax)) + nValPer
			lPri	 := .T.
			
			For nPax := 1 To oModelG3S:Length()
				oModelG3S:GoLine(nPax)
				If !oModelG3S:IsDeleted()
					If oModelG4B:SeekLine({{"G4B_TPENT",G67->G67_CODEAD}})	.And. !Empty(oModelG4B:GetValue("G4B_ITEM"))
						If lPri //Joga o ajuste de percentual no primeiro item
							AAdd(aRateio,{oModelG4B:GetValue("G4B_ITEM"),nValPri,oModelG3Q:GetValue("G3Q_LOJA"),G67->G67_CODEAD}) 
							lPri := .F.
						Else
							nPosRat := Ascan(aRateio, {|x| x[1] == oModelG4B:GetValue("G4B_ITEM")})
							If nPosRat > 0
								aRateio[nPosRat,2] := aRateio[nPosRat,2] + nValPer 
							Else
								AAdd(aRateio,{oModelG4B:GetValue("G4B_ITEM"),nValPer,oModelG3Q:GetValue("G3Q_LOJA"),G67->G67_CODEAD}) 
							EndIf
						EndIf
					EndIf
				EndIf
			Next nPax
			
			If Len(aRateio) > 0  
			 
				For nPax := 1 To Len(aRateio)
					
					If oModelG4A:Length() == 1 .And. !oModelG4A:IsDeleted() .And. Empty(oModelG4A:GetValue("G4A_ITEM"))
					
						nItemRat := 1
						
					Else
						nItemRat := oModelG4A:AddLine()
					EndIf
					
					oModelG4A:LoadValue("G4A_TPENT", aRateio[nPax][4])
					oModelG4A:LoadValue("G4A_LOJA", aRateio[nPax][3])
					oModelG4A:SetValue("G4A_ITEM", aRateio[nPax][1])
					oModelG4A:SetValue("G4A_PERRAT",aRateio[nPax][2])
					
				Next nPax
			EndIf
		EndIf
	EndIf

Return aRateio

/*/{Protheus.doc} ${function_method_class_name}
Validar a Entidade adicional caso acordo aplicado atualize IF de Cliente
@type function
@author osmar.junior
@since 23/08/2017
@version 1.0
@param oModel, objeto, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function T34vldEAd(oModel)
Local oModelG3Q 	:= oModel:GetModel('G3Q_ITENS') 
Local lRet			:= .F.

	If FWIsInCallStack("T039ALTRV")
		If oModelG3Q:GetValue("G3Q_ATUIF") $ '1|3' .Or. oModelG3Q:GetValue("G3Q_ATUIFA") $ '1|3'
			 lRet := .T.
		EndIf
	ElseIf FWIsInCallStack("TA39ALTFOP")
		If oModel:GetValue( 'G3Q_ITENS', 'G3Q_STATUS' ) == '1' //faturamento pendente
			lRet := .T.
		EndIf
	EndIf

Return lRet


/*/{Protheus.doc} T34VlrG3Q
Função para calculo dos valores de Tarifa, Taxa e Extra quando alteração de FOP abater os valores já pagos de cada campo
@author Anderson Toledo
@since 02/10/2017
@version 1.0
@param oModel, Modelo do registro de venda
@param nTarifa, numeric, variavel via referência onde será informado o valor da Tarifa
@param nTaxa, numeric, variavel via referência onde será informado o valor da Taxa
@param nExtra, numeric, variavel via referência onde será informado o valor da Extra
@type function
/*/
Static Function T34VlrG3Q( oModel, nTarifa, nTaxa, nExtra )
	Local aLines	:= FwSaveRows( oModel )
	Local cIdItem	:= ''
	Local nX		:= 0
	Local oModelG3Q := oModel:GetModel( 'G3Q_ITENS' )

	cIdItem	:= oModelG3Q:GetValue( 'G3Q_IDITEM' )
	nTarifa	:= oModelG3Q:GetValue( 'G3Q_TARIFA' )
	nTaxa	:= oModelG3Q:GetValue( 'G3Q_TAXA' )
	nExtra	:= oModelG3Q:GetValue( 'G3Q_EXTRA' )
	

	//Busca os valores originais para manter somente a diferença do que já foi paga
	If oModelG3Q:GetValue( 'G3Q_ACRFOP' ) == '1'	
		For nX := 1 To oModelG3Q:Length()
			
			oModelG3Q:GoLine(nX)
			
			If oModelG3Q:GetValue( 'G3Q_IDITEM' ) == cIdItem .And. oModelG3Q:GetValue( 'G3Q_CANFOP' ) > '0' 
				nTarifa	-= oModelG3Q:GetValue( 'G3Q_TARIFA' )
				nTaxa	-= oModelG3Q:GetValue( 'G3Q_TAXA' )
				nExtra	-= oModelG3Q:GetValue( 'G3Q_EXTRA' )
			EndIf
			
		Next
		
	EndIf
	
	FwRestRows( aLines )
Return

/*/{Protheus.doc} T34AtuNat
Função para preenchimento de naturezas 
@author Anderson Toledo
@since 02/10/2017
@version 1.0
@param oModel, Modelo do registro de venda
@type function
/*/
Static Function T34AtuNat( oModel )
	Local cNatureza	:= ''
	Local cTipo		:= ''
	Local cFornecedor	:= ''
	Local cLoja 		:= ''
	Local nX		:= 0
	Local oModelG3P	:= oModel:GetModel( 'G3P_FIELDS' )
	Local oModelG3Q := oModel:GetModel( 'G3Q_ITENS' )
	Local oModelG3R := oModel:GetModel( 'G3R_ITENS' )
	Local oModelG48A := oModel:GetModel( 'G48A_ITENS' )
	Local oModelG48B := oModel:GetModel( 'G48B_ITENS' )
	
	If oModelG3Q:GetValue( 'G3Q_STATUS' ) == '1' ;//1=Faturamento pendente
			.And. Empty( oModelG3Q:GetValue( 'G3Q_NATURE' ) )
	
		cTipo := IIF( oModelG3Q:GetValue( 'G3Q_OPERAC' ) $ '1|3|4', '1', '2' )
	
		cNatureza := U_TURNAT(	cFilAnt	,;
		 						cTipo	,; 
		 						''		,;
		 						oModelG3P:GetValue('G3P_SEGNEG'),;
		 						oModelG3Q:GetValue('G3Q_PROD')	,;
		 						'1'		,;
		 						oModelG3Q:GetValue('G3Q_CLIENT'),;
		 						oModelG3Q:GetValue('G3Q_LOJA') 	) 
		 
		If TurVldNat( cNatureza )
			oModelG3Q:LoadValue( "G3Q_NATURE"	, cNatureza )
		EndIf
		 							
	EndIf
	
	If oModelG3R:GetValue( 'G3R_STATUS' ) == '1' ;//1=Faturamento Pendente
			.And. Empty( oModelG3R:GetValue( 'G3R_NATURE' ) )
	
		cTipo := IIF( oModelG3R:GetValue( 'G3R_OPERAC' ) $ '1|3|4', '1', '2' )
			
		cNatureza := U_TURNAT( 	oModelG3R:GetValue('G3R_MSFIL')		,;
								cTipo								,;
								''									,;
								oModelG3P:GetValue('G3P_SEGNEG')	,;
								oModelG3R:GetValue('G3R_PROD')		,;
								'2'									,;
								oModelG3R:GetValue('G3R_FORREP')	,;
								oModelG3R:GetValue('G3R_LOJREP') 	)
        
		If TurVldNat( cNatureza )
			oModelG3R:LoadValue( "G3R_NATURE"	, cNatureza )
		EndIf
	EndIf

	If !( oModelG48A:IsEmpty() )
		For nX := 1 to oModelG48A:Length()
			oModelG48A:GoLine(nX)
		
			If !( oModelG48A:IsDeleted() ) .And. Empty( oModelG48A:GetValue( 'G48_NATURE' ) ) .And. oModelG48A:GetValue( 'G48_STATUS' ) == '1' //1=Pendente
				If oModelG48A:GetValue( 'G48_TPACD' )  == '1'
					cTipo := '3'
				ElseIf oModelG48A:GetValue( 'G48_TPACD' ) == '2'
					cTipo := '4'
				Else
					Loop
				EndIf
	
				cNatureza := U_TURNAT( cFilAnt								,;
										cTipo								,;
										oModelG48A:GetValue('G48_CLASS')	,;
										oModelG3P:GetValue('G3P_SEGNEG')	,;
				 						oModelG3Q:GetValue('G3Q_PROD')	,;
				 						'1'		,;
				 						oModelG3Q:GetValue('G3Q_CLIENT'),;
				 						oModelG3Q:GetValue('G3Q_LOJA') 	) 
				If TurVldNat( cNatureza )
					oModelG48A:LoadValue( 'G48_NATURE', cNatureza )
				EndIf 						
	
			EndIf
					
		Next
			
	EndIf
	
	If !( oModelG48B:IsEmpty() )
		For nX := 1 to oModelG48B:Length()
			oModelG48B:GoLine(nX)
		
			If !( oModelG48B:IsDeleted() ) .And. Empty( oModelG48B:GetValue( 'G48_NATURE' ) ) .And. oModelG48B:GetValue( 'G48_STATUS' ) == '1' //1=Pendente
				If oModelG48B:GetValue( 'G48_TPACD' )  == '1'
					cTipo := '3'
				ElseIf oModelG48B:GetValue( 'G48_TPACD' ) == '2'
					cTipo := '4'
				Else
					Loop
				EndIf
	
				G4W->(dbSetOrder(1))
				G4W->(dbSeek(xFilial("G4W")+oModelG48B:GetValue("G48_CODACD")+oModelG48B:GetValue("G48_CODREC")))
				If G4W->G4W_TPENT == "2" //Fornecedor de Reporte
					cFornecedor := oModelG3R:GetValue("G3R_FORREP")
					cLoja 		:= oModelG3R:GetValue("G3R_LOJREP")
				
				Else //Fornecedor de Produto
					cFornecedor	:= oModelG3R:GetValue("G3R_FORNEC")
					cLoja		:= oModelG3R:GetValue("G3R_LOJA"  )
				
				EndIf
				
				cNatureza := U_TURNAT( cFilAnt								,;
										cTipo								,;
										oModelG48B:GetValue('G48_CLASS')	,;
										oModelG3P:GetValue('G3P_SEGNEG')	,;
										oModelG3R:GetValue('G3R_PROD')		,;
										'2'									,;
										cFornecedor							,;
										cLoja 								)
				
				If TurVldNat( cNatureza )
					oModelG48B:LoadValue( 'G48_NATURE', cNatureza )
				EndIf
	
			EndIf
		
		Next
	EndIf
Return

/*/{Protheus.doc} TA034RecSubs

Função que libera/recupera a conciliação dos submodelos

@type 		function
@author 	Thiago Tavares
@since 		06/11/2017
@version 	1.0
@param 		oModel, objeto, modelo que terá a liberação/recuperação da conciliação 
			cId, caractere, código do submodelo que terá a liberação/recuperação da conciliação
			cConcil, caractere, código da conciliação para o qual o submodelo será recuperado - 1=Libera;2=Recupera
			nLine, numérico, número da linha que está sendo liberada/recuperada
/*/
Function TA034RecSubs(oModel, cId, cConcil, cFilRV, cNumId, cIdItem, cNumSeq, nLine)

Local aModelStruct 	:= {}
Local aDependency	:= {}
Local cAliasAux		:= ''
Local nX			:= 0
Local oModelAux		:= Nil
Local oStruAux		:= Nil

Default oModel 		:= FwModelActive()
Default cId			:= oModel:GetId()
Default cConcil     := ''
Default cNumId      := oModel:GetValue('G3R_ITENS', 'G3R_NUMID')
Default cIdItem     := oModel:GetValue('G3R_ITENS', 'G3R_IDITEM')
Default cNumSeq     := oModel:GetValue('G3R_ITENS', 'G3R_NUMSEQ')

oModelAux   := oModel:GetModel( cId )
aDependency := oModel:GetDependency( cId )
oStruAux 	:= oModelAux:GetStruct() 
cAliasAux   := oStruAux:GetTable()[1]

If (oModelAux:ClassName() == "FWFORMGRID" .And. !oModelAux:IsEmpty() .And. !oModelAux:IsDeleted()) .Or. oModelAux:ClassName() == "FWFORMFIELDS"
	If oStruAux:HasField(cAliasAux + "_CONORI")
		For nX := 1 To oModelAux:Length()
			oModelAux:GoLine(nX) 
			If oModelAux:GetValue(cAliasAux + "_FILIAL") == cFilRV  .And. ;
			   oModelAux:GetValue(cAliasAux + "_NUMID" ) == cNumId  .And. ;
			   oModelAux:GetValue(cAliasAux + "_IDITEM") == cIdItem .And. ;
			   oModelAux:GetValue(cAliasAux + "_NUMSEQ") == cNumSeq  
				oModelAux:LoadValue(cAliasAux + "_CONORI", cConcil)
			EndIf
		Next nX
	EndIf	
	
	If cId == "G3Q_ITENS"
		oModelAux:GoLine(nLine)
	EndIf
	
	For nX := 1 to Len(aDependency)
		TA034RecSubs(oModel, aDependency[nX][2], cConcil, cFilRV, cNumId, cIdItem, cNumSeq, nLine)
	Next
EndIf

Return

/*/{Protheus.doc} Ta34VlrPer
Função para calcular valor de acordo fixo referente a diarias
@type function
@author osmar.junior
@since 14/12/2017
@version 1.0
@param cTpSeg, character, (Tipo do segmento)
@param nValor, numérico, (Valor original)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Function Ta34VlrPer(cTpSeg,cCodAcordo,cRevisao)
Local aArea		:= Nil
Local oModel		:= FwModelActive()
Local oMdlAux		:= Nil
Local cModel		:= ""
Local nLine		:= 0 
Local nQtdeDias	:= 0
Local nQtdeProd	:= 0
Local nMult		:= 0
Local nX			:= 0
Local cAliasAux	:= ''
Local nValor		:= 0

If cTpSeg $ '2|3|B'

	If cTpSeg == '2'		//Segmento Hotel                
		cAliasAux := "G3U"	
	ElseIf cTpSeg == '3'	//Segmento veiculo              
		cAliasAux := "G3V"	
	ElseIf cTpSeg == 'B'	//Segmento Outros               
		cAliasAux := "G43"	
	Endif
	
	aArea		:= GetArea()
	
	DbSelectArea("G4W")
	G4W->(dbSetOrder(1))
	If G4W->(DbSeek(xFilial("G4W")+cCodAcordo+cRevisao))
	
		nValor := G4W->G4W_VALOR
		
		cModel			:= cAliasAux+"_ITENS"
		oMdlAux		:= oModel:GetModel(cModel)
		
		nLine		:= oMdlAux:GetLine() 
		For nX := 1 To oMdlAux:Length()
			oMdlAux:GoLine(nX)
			If(!oMdlAux:IsDeleted()) 
				nQtdeDias	:= IIF(oMdlAux:GetValue(cAliasAux+'_QTDDIA') < 0, 1, oMdlAux:GetValue(cAliasAux+'_QTDDIA'))
				nQtdeProd	:= oMdlAux:GetValue(cAliasAux+'_QTDPRD')
				nMult		+= (nQtdeDias * nQtdeProd)
			Endif
		Next nX
		
		nValor		:= (nMult * nValor)
		
		oMdlAux:GoLine(nLine)
		
	EndIf

	RestArea(aArea)

EndIf 

Return nValor

/*/{Protheus.doc} T34IniEnt
Função para inicializador do tabela G4A 
@author Jose Domingos
@since 02/10/2017
@version 1.0
@param oModel, Modelo do registro de venda
@param cCampo, Campo do inicialidor
@type function
/*/
Function T34IniEnt(oModel,cCampo)

Local nLine		:= oModel:Getline()
Local xRetorno 	:= "" 
Local nX			:= 0

If nLine > 0
	For nX := 1 To oModel:Length() 
		oModel:GoLine(nX)
		If !oModel:IsDeleted()
			
			xRetorno := oModel:GetValue(cCampo)

			Exit
		EndIf	
	Next

	oModel:GoLine(nLine)
	
EndIf

Return xRetorno

/*/{Protheus.doc} TA034IfApu

Função que valida se existe If de acordo em apuração

@type 		function
@author 	Thiago Tavares
@since 		06/11/2017
@version 	1.0
@param 		oModel, objeto, modelo de dados do RV
			cAcao, caractere, acao que está sendo executada
			cCampo, caractere, campo que está sendo alterado
/*/
Static Function TA034IfApu(oModel, cAcao, cCampo)
Local aArea   := GetArea()
Local nX      := 0
Local lTemIF  := .F. 

For nX := 1 To oModel:GetModel('G4CB_ITENS'):Length()
	oModel:GetModel('G4CB_ITENS'):GoLine(nX)
	If !Empty(oModel:GetValue('G4CB_ITENS', 'G4C_NUMACD')) .And. !Empty(oModel:GetValue('G4CB_ITENS', 'G4C_CODAPU')) .And. ;
	   ((cCampo $ "G3R_FORNEC|G3R_LOJA" .And. ; 
	     oModel:GetValue('G4CB_ITENS', 'G4C_CODIGO') == oModel:GetValue('G3R_ITENS', 'G3R_FORNEC') .And. ;
	     oModel:GetValue('G4CB_ITENS', 'G4C_LOJA') == oModel:GetValue('G3R_ITENS', 'G3R_LOJA')) .Or. ;
	    (cCampo $ "G3R_FORREP|G3R_LOJREP" .And. ; 
	     oModel:GetValue('G4CB_ITENS', 'G4C_CODIGO') == oModel:GetValue('G3R_ITENS', 'G3R_FORREP') .And. ;
	     oModel:GetValue('G4CB_ITENS', 'G4C_LOJA') == oModel:GetValue('G3R_ITENS', 'G3R_LOJREP')))  
		lTemIF := .T.
		Exit
	EndIf
Next nX

// alteração de fornecedor de produto tem que verificar se gatilha reporte
// caso gatilhe reporte, é preciso verificar se reporte tem IF de acordo em apuracao 
If !lTemIF .And. cAcao == "SETVALUE" .And. cCampo $ "G3R_FORREP|G3R_LOJREP" .And. FwIsInCallStack('Tura34Trig')
	DbSelectArea("G4S")
	G4S->(DbSetOrder(1))
	If G4S->(DbSeek(xFilial("G4S") + oModel:GetValue('G3R_ITENS', 'G3R_FORNEC') + oModel:GetValue('G3R_ITENS', 'G3R_LOJA')))
		If G4S->G4S_REPORT == "1" .Or. (!Empty(G4S->G4S_REPCOD) .And. !Empty(G4S->G4S_REPLOJ)) .Or. G4S->G4S_BSP == "1" //Se o fornecedor for BSP, pega o código dos parametros
			For nX := 1 To oModel:GetModel('G4CB_ITENS'):Length()
				oModel:GetModel('G4CB_ITENS'):GoLine(nX)
				If !Empty(oModel:GetValue('G4CB_ITENS', 'G4C_NUMACD')) .And. !Empty(oModel:GetValue('G4CB_ITENS', 'G4C_CODAPU')) .And. ;
				    (oModel:GetValue('G4CB_ITENS', 'G4C_CODIGO') == oModel:GetValue('G3R_ITENS', 'G3R_FORREP') .And. ;
			    	 oModel:GetValue('G4CB_ITENS', 'G4C_LOJA') == oModel:GetValue('G3R_ITENS', 'G3R_LOJREP'))  
					lTemIF := .T.
					Exit
				EndIf
			Next nX
		EndIf
	EndIf
	G4S->(DbCloseArea())
EndIf

RestArea(aArea)

Return lTemIF



/*/{Protheus.doc} T034AplG5M
Função para retornar parte da expressao utilizaada para 
validação da regra de aplicação regerente ao grupo de fornecedor
@type function
@author osmar.junior
@since 08/01/2018
@version 1.0
@param cAcordo, character, (Código do Adordo)
@param cRevisao, character, (Revisão do Acordo)
@param cForn, character, (Código do Fornecedor)
@param cFornLj, character, (Loja do Fornecedor)
@param cFornRep, character, (Código do Report)
@param cFornLjRep, character, (Loja do report)
@return ${return}, ${Expressão utilizada para validação de regra de aplicação}
@example
(examples)
@see (links_or_references)
/*/
Static Function TA034Apl5M( cAcordo, cRevisao,cForn, cFornLj, cFornRep, cFornLjRep )
Local cRet			:=	''
Local cAplic		:= T34AplicAc(cAcordo, cRevisao)
Local cFornecedor	:= ''
Local cFornecLoja	:= ''
	
	//1=Fornecedor;2=Reporte;3=Nao se Aplica                                                                                          
	If cAplic =='1'
		cRet :=	" AND TAB.G5M_CODIGO IN (SELECT G5N_CODIGO FROM "+RetSqlName('G5N')+" WHERE G5N_FILIAL = '"+xFilial('G5N')+"' AND G5N_FORNEC='"+cForn+"' AND G5N_LOJA='"+cFornLj+"' ) "
	ElseIf cAplic =='2'
		cRet :=	" AND TAB.G5M_CODIGO IN (SELECT G5N_CODIGO FROM "+RetSqlName('G5N')+" WHERE G5N_FILIAL = '"+xFilial('G5N')+"' AND G5N_FORNEC='"+cFornRep+"' AND G5N_LOJA='"+cFornLjRep+"' ) "
	EndIf
	
Return cRet


/*/{Protheus.doc} T34AplicAc
Função para retornar a forma de aplicação (Fornecedor/Report)
@type function
@author osmar.junior
@since 09/01/2018
@version 1.0
@param cAcordo, character, (Código do Adordo)
@param cRevisao, character, (Revisão do Acordo)
@return ${return}, ${1=Fornecedor;2=Reporte;3=Nao se Aplica }
@example
T34AplicAc('000033', '01')
@see (links_or_references)
/*/
Static Function T34AplicAc(cAcordo, cRevisao)
Local cRet		:= ''
Local cAliasG4W := GetNextAlias()

	BeginSql Alias cAliasG4W
	SELECT G4W_TPENT
	FROM %Table:G4W% G4W
	WHERE G4W_CODACO = %Exp:cAcordo% AND 
	      G4W_CODREV = %Exp:cRevisao% AND
	      G4W.%NotDel%
	EndSql

	If (cAliasG4W)->(!EOF())
		cRet := (cAliasG4W)->G4W_TPENT
	EndIf

	(cAliasG4W)->(DbCloseArea())
	
Return cRet

/*/{Protheus.doc} T34NatAco
(long_description)
@type function
@author osmar.junior
@since 15/01/2018
@version 1.0
@param oModel, objeto, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function T34NatAco(oModel)
Local cNatureza		:= ''
Local cNaturAux		:= ''
Local aArea   		:= GetArea()
Local oModelG48B	:= oModel:GetModel('G48B_ITENS')
Local oModelG3R		:= oModel:GetModel('G3R_ITENS')
Local oModelG3P		:= oModel:GetModel("G3P_FIELDS")
Local cTipo			:= ''
Local cFornecedor	:= ''
Local cLoja 		:= ''
Local lExistFunc	:= Findfunction('U_TURNAT')
	
	If lExistFunc
		If oModelG48B:GetValue( 'G48_TPACD' )  == '1'
			cTipo := '3'
		ElseIf oModelG48B:GetValue(  'G48_TPACD' ) == '2'
			cTipo := '4'
		EndIf
	
		G4W->(dbSetOrder(1))
		G4W->(dbSeek(xFilial("G4W")+oModelG48B:GetValue("G48_CODACD")+oModelG48B:GetValue("G48_CODREC")))
		If G4W->G4W_TPENT == "2" //Fornecedor de Reporte
			cFornecedor := oModelG3R:GetValue("G3R_FORREP")
			cLoja 		:= oModelG3R:GetValue("G3R_LOJREP")
		
		Else //Fornecedor de Produto
			cFornecedor	:= oModelG3R:GetValue("G3R_FORNEC")
			cLoja		:= oModelG3R:GetValue("G3R_LOJA"  )
		
		EndIf
		
		cNaturAux := U_TURNAT( cFilAnt								,;
								cTipo								,;
								oModelG48B:GetValue('G48_CLASS')	,;
								oModelG3P:GetValue('G3P_SEGNEG')	,;
								oModelG3R:GetValue('G3R_PROD')		,;
								'2'									,;
								cFornecedor							,;
								cLoja 								)
	
		If TurVldNat( cNaturAux  )
			cNatureza := cNaturAux
		EndIf	
		
		
	EndIf
	
	RestArea(aArea)

Return cNatureza

/*/{Protheus.doc} T34ApliAcd
Função criada para centralizar as chamada de aplicação de acordos

@author paulo.barbosa
@since 20/04/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
Function T34ApliAcd()

T34AcorFor(.F.) //Fornecedor deve vir antes do cliente, mas não aplica acordo baseado na Taxa DU.
T34AcorCli(.F.)
T34AcorFor(.T.) //Aplica apenas acordos com base na taxa DU nesse momento.

Return