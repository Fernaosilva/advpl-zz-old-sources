#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TURA020.CH"

Static aTree    	:= {} 
Static oTree    	:= Nil
Static cRevisao  	:= 0
Static cAcordoCod 	:= 0
Static aNivelBase	:= {}

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA020

Cadastro de Acordos de Fornecedores 
@author Serviços
@since 01/06/15
@version P12

@return	Nil
/*/
//--------------------------------------------------------------------------------------------------------------------

Function TURA020()

Local oBrowse := Nil

// Popula tabela G8B - Classificação de Acordo
TURXCLASSI()
T20NivBFor()

oBrowse := FwMBrowse():New()
oBrowse:SetAlias("G4W")
oBrowse:SetMenudef('TURA020')
oBrowse:SetDescription( OEmToAnsi( STR0001 ) ) //'Cadastro de Acordo de Fornecedores'

oBrowse:AddLegend('G4W_MSBLQL == "1"',"RED"	,STR0066) //'Acordo Bloqueado'
oBrowse:AddLegend('G4W_MSBLQL <> "1"',"GREEN"	,STR0067) //'Acordo Ativo'

oBrowse:Activate()

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
	Criacao do MenuDef

@sample 	Menudef() 
@param		
@return	 	aMenu, Array, Opção para seleção no Menu
@since		01/06/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------

Static Function Menudef()

Local aRotina := {}

AAdd(aRotina,{ STR0002 , 'PesqBrw'        , 0 , 1, 0, .T. } ) // "Pesquisar"
AAdd(aRotina,{ STR0003 , 'VIEWDEF.TURA020', 0 , 2, 0, .T. } ) // "Visualizar"
AAdd(aRotina,{ STR0004 , 'VIEWDEF.TURA020', 0 , 3, 0, .T. } ) // "Incluir"
AAdd(aRotina,{ STR0005 , 'VIEWDEF.TURA020', 0 , 4, 0, .T. } ) // "Alterar" // 'Tura20Rev' OP_COPIA
AAdd(aRotina,{ STR0006 , 'VIEWDEF.TURA020', 0 , 5, 0, .T. } ) // "Excluir"
AAdd(aRotina,{ STR0101 , 'Tur20RegPad'    , 0 , 4, 0, .T. } ) // "Regra de Aplicação Padrão"

Return (aRotina)

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
	Definição do modelo de Dados

@since 01/06/2015
/*/
//-------------------------------------------------------------------

Static Function ModelDef()

Local oModel  := Nil
Local xAux    := Nil
Local oStrG4W := FWFormStruct(1,'G4W')
Local oStrG62 := FWFormStruct(1,'G62')

cRevisao  	:= G4W->G4W_CODREV
cAcordoCod	:= G4W->G4W_CODACO

xAux := FwStruTrigger( 'G4W_CLASSI', 'G4W_NIVEL', 'Tur20Trig("G4W_NIVEL")', .F. )
oStrG4W:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'G62_ACOSUB', 'G62_CODREV', 'Tur20Trig("G62_CODREV")', .F. )
oStrG62:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'G62_ACOSUB', 'G62_DESCRI', 'Tur20Trig("G62_DESCRI")', .F. )	
oStrG62:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'G62_ACOSUB', 'G62_VIGINI', 'Tur20Trig("G62_VIGINI")', .F. )
oStrG62:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'G62_ACOSUB', 'G62_VIGFIM', 'Tur20Trig("G62_VIGFIM")', .F. )
oStrG62:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

//Cria o modelo
oModel := MPFormModel():New('TURA020',,{|oModel| Tur20TdOk(oModel) }, {|oModel| Tur20Cmt(oModel,@aTree) })
oModel:SetDescription( STR0007 ) //'Acordo de Fornecedores'
oModel:AddFields('G4W_FIELDS',,oStrG4W)

oModel:AddGrid("G62_ITENS","G4W_FIELDS",oStrG62,/*bLinePre*/,{||Tura20VlSb()},/*bPreVal*/,,) 
oModel:GetModel("G62_ITENS"):SetUniqueLine({"G62_ACOSUB"})
oModel:SetRelation("G62_ITENS",{{"G62_FILIAL","xFilial('G62')"},{"G62_CODACO" ,"G4W_CODACO"}},G62->(IndexKey(1)))

oModel:GetModel('G4W_FIELDS'):SetDescription(STR0008) //'Cabecalho do Acordo'
oModel:GetModel('G62_ITENS'):SetOptional(.T.)
oModel:SetActivate({|oModel| InitDados ( oModel, @aTree ) })

oModel:SetVldActivate({|oModel| Tur20PreOk(oModel) })

// Altera campos para não obrigatório
oStrG62:SetProperty( 'G62_CODACO' , MODEL_FIELD_OBRIGAT,.F.)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
	Definição da interface

@author Serviços
@since 01/06/15
@version P12

/*/
//-------------------------------------------------------------------

Static Function ViewDef()

Local oView   := Nil
Local oModel  := ModelDef()
Local oStrG4W := FWFormStruct(2,'G4W')
Local oStrG62 := FWFormStruct(2,'G62')

// CRIA OBJETO DA VIEW
oView := FWFormView():New()

// DEFINE QUAL MODELO DE DADOS SERÁ UTILIZADO
oView:SetModel(oModel)

//Cabecalho
oView:AddField("VIEW_G4W"	,oStrG4W,"G4W_FIELDS")
oView:AddGrid("VIEW_G62" 	,oStrG62,"G62_ITENS")

oView:CreateHorizontalBox( 'CABEC', 30)
oView:SetOwnerView('VIEW_G4W','CABEC')
oView:EnableTitleView('VIEW_G4W', STR0008 ) //'Cabecalho do Acordo

//Pastas Inferiores
oView:CreateHorizontalBox('ITENS',70)
oView:CreateFolder('PASTAS','ITENS')
oView:AddSheet('PASTAS','PASTA1',STR0009)  //'Regras de Aplicação'
oView:CreateHorizontalBox('ID_PASTA1',100,,,'PASTAS', 'PASTA1' )
oView:AddSheet('PASTAS','PASTA2',STR0010)  //'Substituição'
oView:CreateHorizontalBox('ID_PASTA2',100,,,'PASTAS', 'PASTA2' )

oView:AddOtherObject("TREE_G4X", {|oPanel| Tur20RegApl(oPanel,@aTree,@oTree,'G4W_FIELDS')})
oView:SetOwnerView("TREE_G4X"	,"ID_PASTA1")
oView:SetOwnerView("VIEW_G62"	,"ID_PASTA2")

// Remove campos da estrutura
oStrG62:RemoveField("G62_CODACO")

Return(oView)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TUR20Aplic

Validacoes do campo APLICAR AO relacionado ao campo CLASSIFICACAO 
@author Serviços
@since 01/06/15
@version P12

@return	lRet = .T. quando for uma combinacao de conteudo valida ou .F. se for invalida
/*/
//--------------------------------------------------------------------------------------------------------------------

Function TUR20Aplic()

Local lRet    := .T.
Local cMenErro:= ""
Local cClassi:= FWFLDGET("G4W_CLASSI")
Local cTpEnt:= FWFLDGET("G4W_TPENT")

If cClassi $ "F01#F02#F03#F04" .And. !(cTpEnt) $ "1#2"
	lRet     := .F.
	cMenErro := STR0014 //'Aplicar ao Fornecedor ou Reporte, pode ser utilizado com classificacao Comissao, Incentivo Fixo, Taxa ou Taxa DU' 
ElseIf cClassi $ "F05" .And. !(cTpEnt) $ "3"
	lRet     := .F.
	cMenErro := STR0015 //'Opcao Nao se Aplica, pode ser utilizada com classificacao Cli/For'
EndIf

If !lRet
	Help(,,'TUR20Aplic',,cMenErro,1,0)
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TUR20BasCalc

Validacoes do campo APLICAR AO relacionado ao campo CLASSIFICACAO 
@author Serviços
@since 01/06/15
@version P12

@return	lRet = .T. quando for uma combinacao de conteudo valida ou .F. se for invalida
/*/
//--------------------------------------------------------------------------------------------------------------------

Function TUR20BasCalc()

Local lRet := .T.
Local cBasCal := FWFLDGET('G4W_BASCAL')
Local cClassi	:= FWFLDGET("G4W_CLASSI")

If lRet
	DbSelectArea ("SX5")
	SX5->(DbSetOrder(1))//X5_FILIAL, X5_TABELA, X5_CHAVE
	IF !SX5->(DbSeek(xFilial("SX5")+'X4'+cBasCal))
		lret := .F.
	Endif
	If FWFLDGET('G4W_TPVAL') == '2' //Valor Fixo  
		If !Empty(cBasCal) .AND. cBasCal <> '16' 
	   		lret := .F.
		EndIf
	EndIf
Endif

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} T20NivBFor

Carrega Array com Base de Claculo de Fornecedor e seu Nivel
@author Serviços
@since 01/06/15
@version P12

/*/
//--------------------------------------------------------------------------------------------------------------------

Function T20NivBFor()

Local nX		:= 0
Local aArea	:= GetArea()

If Len(aNivelBase) == 0
	DbSelectArea ("SX5")
	SX5->(DbSetOrder(1))//X5_FILIAL, X5_TABELA, X5_CHAVE
	SX5->(DbSeek(xFilial("SX5")+'X4'))
	While SX5->(!Eof()) .And. SX5->(X5_FILIAL+X5_TABELA) == xFilial("SX5")+"X4" 
		aAdd(aNivelBase,{AllTrim(SX5->X5_CHAVE),SX5->X5_DESCRI,""})
 		
 		nX := Len(aNivelBase)
 		
		Do Case
			Case aNivelBase[nX][1] == "01" //Tarifa                                          
				aNivelBase[nX][3] := "00"
			Case aNivelBase[nX][1] == "02" //Taxas                                                  
				aNivelBase[nX][3] := "00"
			Case aNivelBase[nX][1] == "03" //Extras                                                
				aNivelBase[nX][3] := "00"
			Case aNivelBase[nX][1] == "04" //Comissao   
				aNivelBase[nX][3] := "03"
			Case aNivelBase[nX][1] == "05" //Incentivo   
				aNivelBase[nX][3] := "04"
			Case aNivelBase[nX][1] == "06" //Taxa DU    
				aNivelBase[nX][3] := "01"
			Case aNivelBase[nX][1] == "07" //Taxa Fornecedor     
				aNivelBase[nX][3] := "02"
			Case aNivelBase[nX][1] == "08" //Receita Fornecedor      
				aNivelBase[nX][3] := "05"
			Case aNivelBase[nX][1] == "09" //Valor Servico          
				aNivelBase[nX][3] := "01"
			Case aNivelBase[nX][1] == "10" //Valor do Fornecedor       
				aNivelBase[nX][3] := "05"
			Case aNivelBase[nX][1] == "11" //Tarifa + Taxas    
				aNivelBase[nX][3] := "00"
			Case aNivelBase[nX][1] == "12" //Tarifa - Comissao    
				aNivelBase[nX][3] := "03"
			Case aNivelBase[nX][1] == "13" //Tarifa - Incentivo 
				aNivelBase[nX][3] := "04"
			Case aNivelBase[nX][1] == "14" //Comissao - Incentivo                                   
				aNivelBase[nX][3] := "04"
			Case aNivelBase[nX][1] == "15" //Tarifa - Comissao - Incentivo                          
				aNivelBase[nX][3] := "04"
			Case aNivelBase[nX][1] == "16" //Pernoite        
				aNivelBase[nX][3] :=	"00"
		EndCase
		
		SX5->(DbSkip())
	EndDo	
	
	RestArea(aArea)
EndIf 

Return()

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20TdOk

Validacoes de TudoOK 
@author Serviços
@since 01/06/15
@version P12

@return	lRet = .T. quando for uma combinacao de conteudo valida ou .F. se for invalida
/*/
//--------------------------------------------------------------------------------------------------------------------

Function Tur20TdOk(oModel)

Local cCodAco		:= FWFLDGET("G4W_CODACO")
Local cCodRev		:= FWFLDGET("G4W_CODREV")
Local cClassi   	:= FWFLDGET("G4W_CLASSI")
Local cTpEnt 		:= FWFLDGET("G4W_TPENT")
Local cForApl   	:= FWFLDGET("G4W_FORAPL")
Local cTpVal 		:= FWFLDGET("G4W_TPVAL")
Local cValor 		:= Str(FWFLDGET("G4W_VALOR"),TAMSX3("G4W_VALOR")[1],TAMSX3("G4W_VALOR")[2])
Local cBasCal   	:= FWFLDGET("G4W_BASCAL")
Local cDescFt		:= FWFLDGET("G4W_DESCFT")
Local dDtIni		:= FWFLDGET("G4W_VIGINI")
Local dDtFim		:= FWFLDGET("G4W_VIGFIM")
Local cAcoDupl  	:= ""
Local cQuery	 	:= ""
Local cAliasQry	:= GetNextAlias()
Local aArea	   	:= GetArea()
Local nPos			:= 0
Local lApura		:= TURXVLDG6O(cCodAco, cRevisao, cClassi)

If oModel:GetOperation() == MODEL_OPERATION_VIEW
	Return(.T.)
EndIf

//Exclusao, valida se existem RVs com acordo ja aplicado
If oModel:GetOperation() == MODEL_OPERATION_DELETE
	// validação se acordo + revisão está em apuração... caso afirmativo, não permitir exclusão
	If lApura
		Help( , , 'Tur20TdOk', , STR0104, 1, 0) // "Exclusão não permitida porque o acordo está em Apuração."
		Return .F.
	EndIf

	dbSelectArea("G48")
	G48->(dbSetOrder(2))
	If G48->(dbSeek(xFilial("G48")+"2"+cCodAco+cCodRev ))
		Help(,,'Tur20TdOk_JaUsado',,STR0091,1,0) //"Esse acordo + revisao ja foi utilizado em um ou mais registro de venda. Nao sera possivel excluir"
		Return(.F.)
	EndIf
EndIf

// Valida se Data Inicial é menor que a Data Final
If !Empty(dDtIni) .AND. !Empty(dDtFim)
	If dDtIni > dDtFim
		Help(,,'Tur20TdOk',,STR0081,1,0) //"A data do campo 'Vigência De' deve ser menor que a data do campo Vigência Até'."
		Return(.F.)
	EndIf
Endif


If cTpVal == "1" .And. Empty(cBasCal)
	Help(,,'TUR20Ok1',,STR0017,1,0) //'Informe a Base de Calculo para acordos com o Tipo Valor como porcentagem.'
	Return(.F.)
EndIf

If cTpVal == "2" .And. (!Empty(cBasCal) .And. cBasCal <> "16")
	Help(,,'TUR20Ok2',,STR0018,1,0) //'Informe a base de calculo PERNOITE para tipo valor fixo'
	Return(.F.)
EndIf  

//Valida a regra de aplicacao PADRAO x regra definida pelo usuario
If !Tura20RegPad(aTree)
	Help(,,'TUR20Ok3',,STR0089,1,0) //"Regra de aplicacao nao obedece aos criterios minimos da regra de aplicacao padrao."
	Return(.F.)
EndIf

If cTpVal == "1" .And. !Empty(cBasCal)
	dbSelectArea("G8B")
	G8B->(dbSetOrder(1))
	If G8B->(dbSeek(xFilial("G8B")+cClassi))
		nPos := AScan(aNivelBase,{|x| x[1] == cBasCal})
		If nPos > 0 
			If G8B->G8B_NIVEL <= aNivelBase[nPos][3]
				Help(,,'TUR20Ok4_2',,STR0090,1,0) //"Classificacao nao e compativel com o nivel desse acordo. Verifique a base de calculo."
				Return(.F.)
			EndIf
		Else
			Help(,,'TUR20Ok4_2',,STR0090,1,0) //"Classificacao nao e compativel com o nivel desse acordo. Verifique a base de calculo."
			Return(.F.)
		EndIf
	Else 
		Help(,,'TUR20Ok4_2',,STR0090,1,0) //"Classificacao nao e compativel com o nivel desse acordo. Verifique a base de calculo."
		Return(.F.)  
	EndIf
EndIf


RestArea(aArea)

Return(.T.)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20RegApl

Desenha o TREE das regras de aplicacao (tanto para acorde de fornecedores como de clientes) 
@author Serviços
@since 01/06/15
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------

Function Tur20RegApl(oPanel,aTreeCont,oTreeCont,cModelCabec)

Local oMenuTree := Nil
Local nTree     := 0
Local aBmpEnt   := {"VENDEDOR","TCFIMG32","COMIMG32","BUDGET","BMPCPO","ALTERA","BAHEAD","BMPGROUP","ESTIMG32","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD"}
Local aNomEnt   := {STR0033,STR0034,STR0035,STR0036,STR0037,STR0038,STR0040,STR0041,STR0069,STR0070,STR0071,STR0072,STR0073,STR0074,STR0075,STR0076,STR0077,STR0078,STR0079,STR0080}  //Cliente###Fornecedor###Grupo de Fornecedores###Registro de Venda###Item de Venda###Segmentos###Passageiros
Local aOperad   := {STR0044,STR0045,STR0046,STR0047,STR0048,STR0049,STR0050,STR0054}
Local aFiltro   := {}
Local oBtnAcoes := Nil
Local oModel    := FwModelActive()

oTreeCont := DbTree():New(0,0,oPanel:nClientHeight/2-2,oPanel:nClientWidth/2-50,oPanel,,,.T.)
oTreeCont:AddTree(STR0019+Space(150),.T.,"FERRAM","FERRAM",,,"XXX_XXX") //'Regras de Aplicacao'

If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE
	oBtnAcoes := TButton():New(001,oPanel:nClientWidth/2-47,STR0062,oPanel,{|| }, 40,15,,,.F.,.T.,.F.,,.F.,,,.F. )
EndIf	

For nTree := 1 To Len(aTreeCont)
	oTreeCont:TreeSeek(aTreeCont[nTree,2])
	If aTreeCont[nTree,1] == "1"
		oTreeCont:AddItem(aTreeCont[nTree,4],aTreeCont[nTree,3],"FILTRO",,,,2)
	ElseIf aTreeCont[nTree,1] == "2"
		oTreeCont:AddItem(Upper(SubStr(aNomEnt[Val(aTreeCont[nTree,4])],4)),aTreeCont[nTree,3],aBmpEnt[Val(aTreeCont[nTree,4])],,,,2)
	ElseIf aTreeCont[nTree,1] == "3"
		dbSelectArea("SX3")
		SX3->(dbSetOrder(2))
		SX3->(dbSeek(AllTrim(aTreeCont[nTree,4])))
		aFiltro := FmtExp({SX3->X3_TITULO,aTreeCont[nTree,5],aTreeCont[nTree,6],aTreeCont[nTree,7]},{{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_TITULO,SX3->X3_TITSPA,SX3->X3_TITENG,SX3->X3_PICTURE }},aOperad)
		oTreeCont:AddItem(aFiltro[1],aTreeCont[nTree,3],"RPMGROUP",,,,2)
	EndIf
	oTreeCont:TreeSeek(aTreeCont[nTree,3])
Next nTree

oTreeCont:EndTree()

If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE 
	
	MENU oMenuTree POPUP
		MENUITEM STR0020 ACTION ( IIf(VldTreeLevel(oTreeCont,"1","I"),EdtTreeLevel(@oTreeCont,@aTreeCont,Nil,oMenuTree),Nil)  ) //'Incluir Regra '
		MENUITEM STR0103 ACTION ( IIf(VldTreeLevel(oTreeCont,"1","A"),EdtTreeLevel(@oTreeCont,@aTreeCont,"A",oMenuTree),Nil)  ) //'Alterar regra'
		MENUITEM STR0021 ACTION ( IIf(VldTreeLevel(oTreeCont,"1","E"),DelTreeLevel(oTreeCont:GetCargo(),@oTreeCont,@aTreeCont),Nil)  ) //'Excluir Regra'
		MENUITEM STR0022 ACTION ( IIf(VldTreeLevel(oTreeCont,"2","I"),EdtTreeLevel(@oTreeCont,@aTreeCont,Nil,oMenuTree),Nil)  ) //'Incluir Entidade'
		MENUITEM STR0023 ACTION ( IIf(VldTreeLevel(oTreeCont,"2","E"),DelTreeLevel(oTreeCont:GetCargo(),@oTreeCont,@aTreeCont),Nil)  ) //'Excluir Entidade'
		MENUITEM STR0024 ACTION ( IIf(VldTreeLevel(oTreeCont,"3","I"),EdtTreeLevel(@oTreeCont,@aTreeCont,Nil,oMenuTree),Nil)  ) //'Incluir Atributo'
		MENUITEM STR0025 ACTION ( IIf(VldTreeLevel(oTreeCont,"3","E"),DelTreeLevel(oTreeCont:GetCargo(),@oTreeCont,@aTreeCont),Nil)  ) //'Excluir Atributo'
		MENUITEM STR0095 ACTION ( IIf(VldTreeLevel(oTreeCont,"3","A"),EdtTreeLevel(@oTreeCont,@aTreeCont,"A",oMenuTree),Nil)  ) //'Alterar Atributo'
		MENUITEM STR0026 ACTION ( Tura20PesqEnt(aTreeCont,oTreeCont,oMenuTree) ) //'Pesquisar'
	ENDMENU
	
	oTreeCont:bRClicked := { |oObject,nx,ny| oMenuTree:Activate( nX, nY/4, oObject ) }
	oBtnAcoes:SetPopUpMenu(oMenuTree)
	oTreeCont:bChange   := {|| TurCtrMenu(oMenuTree,oTreeCont)}
	
EndIf

Return(Nil)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldTreeLevel

Valida as opcoes para cada nivel do tree clicado 
@author Serviços
@since 01/06/15
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function VldTreeLevel(oTreeCont,cNivel,cAcao)

Local oModel := FwModelActive()

If (cAcao == "I" .And. ( (SubStr(oTreeCont:GetCargo(),1,1) <> "X" .And. cNivel == "1") .Or. ;
	cAcao == "I" .And. SubStr(oTreeCont:GetCargo(),1,1) == "3" .Or. ;
   (SubStr(oTreeCont:GetCargo(),1,1) <> "1" .And. cNivel == "2") )) .Or. ;
   (cAcao == "E" .And. SubStr(oTreeCont:GetCargo(),1,1) <> cNivel) .Or. ;
   (cAcao == "A" .And. SubStr(oTreeCont:GetCargo(),1,1) <> cNivel )
	Help(,,'TUR20TreVld',,STR0028,1,0) //'Opcao invalida para o nivel escolhido'
	Return(.F.)
EndIf

Return(.T.)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EdtTreeLevel

Adiciona o nivel correspondente na estrutura do TREE posicionada 
@author Serviços
@since 01/06/15
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function EdtTreeLevel(oTreeCont,aTreeCont,cAcao,oMenuTree)

Local cBitMap := ""
Local aCpos   := {}
Local aBmpEnt := {"VENDEDOR","TCFIMG32","COMIMG32","BUDGET","BMPCPO","ALTERA","BAHEAD","BMPGROUP","ESTIMG32","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD","BAHEAD"}
Local aNomEnt := {STR0033,STR0034,STR0035,STR0036,STR0037,STR0038,STR0040,STR0041,STR0069,STR0070,STR0071,STR0072,STR0073,STR0074,STR0075,STR0076,STR0077,STR0078,STR0079,STR0080}  //Cliente###Fornecedor###Grupo de Fornecedores###Registro de Venda###Item de Venda###Segmentos###Passageiros
Local aTabelas:= {"SA1","SA2","G5M","G3P","G3Q","G3R","G3S","SB1","G3T","G3U","G3V","G3W","G3X","G3Y","G3Z","G40","G41","G42","G43","G44"	} //
Local aCposSX3:= {}
Local aCombSX3:= {}
Local aFiltro := {}
Local aOperad := {STR0044,STR0045,STR0046,STR0047,STR0048,STR0049,STR0050,STR0054}
Local cParent := oTreeCont:GetCargo()
Local oDlg    := Nil
Local oCmb    := Nil
Local oCmb1   := Nil
Local oGetExp1:= Nil
Local oGetExp2:= Nil
Local oModel  := FwModelActive()
Local nOpc    := 0
Local nPos    := 0
Local nPosNiv := 0
Local bValid  := {|| }
Local lRet    := .F.
Local cCargo  := oTreeCont:GetCargo()
Local oView   := FwViewActive() 
Local cPicture := "@!"
Local cSeq     := ""	
Local cIdTree  := ""
Local nPosSX3  := 0	
Local cValor1  := "" 			
Local cValor2  := "" 	

Default cAcao := "I"

oTreeCont:TreeSeek(cParent)

Define MsDialog oDlg TITLE STR0009 FROM 000, 000 To 200, 600 Pixel //'Regras de Aplicacao'	

If SubStr(cParent,1,1) == "X" .Or. (SubStr(cParent,1,1) == "1" .And. cAcao == "A") //REGRA
	AAdd(aCpos,IIf(cAcao == "A",aTreeCont[AScan(aTreeCont,{|x| x[3] == oTreeCont:GetCargo() }),4],Space(TamSX3("G4X_DESCRI")[1])))
	@ 035,003 SAY STR0029 OF oDlg PIXEL SIZE 120,9 //'Nome da Regra:'
	@ 045,003 MSGET aCpos[1] Valid (!Empty(aCpos[1])) OF oDlg PICTURE "@!" PIXEL SIZE oDlg:nClientWidth/2-5,010	
	
	bValid := {|| lRet := !Empty(aCpos[1]) }
	
	If cAcao == "A"
		nPosNiv := AScan(aTreeCont,{|x| x[3] == oTreeCont:GetCargo() })
	EndIf
	
ElseIf SubStr(cParent,1,1) == "1" .And. cAcao == "I" //ENTIDADE
	AAdd(aCpos,"")
	
	@ 035,003 SAY STR0032 OF oDlg PIXEL SIZE 120,9 //'Entidade:'
	@ 043,003 COMBOBOX oCmb VAR aCpos[1] ITEMS {STR0033,STR0034,STR0035,STR0036,STR0037,STR0038,STR0040,STR0041,STR0069,STR0070,STR0071,STR0072,STR0073,STR0074,STR0075,STR0076,STR0077,STR0078,STR0079,STR0080} OF oDlg SIZE oDlg:nClientWidth/2-5,10 PIXEL //Cliente###Fornecedor###Grupo de Fornecedores###Registro de Venda###Item de Venda###Segmentos###Passageiros
	
	bValid := {|| lRet := !Empty(aCpos[1]) }
	
ElseIf SubStr(cParent,1,1) == "2" .Or. (SubStr(cParent,1,1) == "3" .And. cAcao == "A") //ATRIBUTO ou ALTERACAO DE ATRIBUTO
	aCpos := {"","",Space(TamSX3("G4X_VALOR1")[1]),Space(TamSX3("G4X_VALOR1")[1])}
	
	If cAcao == "A"
		nPosNiv := AScan(aTreeCont,{|x| x[3] == oTreeCont:GetCargo() })
		cParent := aTreeCont[AScan(aTreeCont,{|x| x[3] == oTreeCont:GetCargo() }),2]
	EndIf
	
	nPos := AScan(aTreeCont,{|x| x[3] == cParent }) 
	
	//Busca os campos da tabela associada no SX3
	If !Empty(aTabelas[Val(aTreeCont[nPos,4])])
		If cAcao <> "A"
			dbSelectArea("SX3")
			SX3->(dbSetOrder(1))
			SX3->(dbSeek(aTabelas[Val(aTreeCont[nPos,4])]))
			While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == aTabelas[Val(aTreeCont[nPos,4])] 
				If SX3->X3_CONTEXT <> "V" .And.  !"_FILIAL" $ SX3->X3_CAMPO 	
						AAdd(aCombSX3,SX3->X3_TITULO)
						AAdd(aCposSX3,{	SX3->X3_CAMPO,;
										SX3->X3_TIPO,;
										SX3->X3_TAMANHO,;
										SX3->X3_DECIMAL,;
										SX3->X3_TITULO,;
										SX3->X3_TITSPA,;
										SX3->X3_TITENG,;
										SX3->X3_PICTURE })
				EndIf
				SX3->(dbSkip())
			EndDo
		Else
			dbSelectArea("SX3")
			SX3->(dbSetOrder(2))
			If SX3->(dbSeek(AllTrim(aTreeCont[nPosNiv,4]))) .And. SX3->X3_CONTEXT <> "V" .And.  !"_FILIAL" $ SX3->X3_CAMPO 	
				AAdd(aCombSX3,SX3->X3_TITULO)
				AAdd(aCposSX3,{	SX3->X3_CAMPO,;
								SX3->X3_TIPO,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_TITULO,;
								SX3->X3_TITSPA,;
								SX3->X3_TITENG,;
								SX3->X3_PICTURE })
			EndIf
		EndIf
		
		@ 035,003 SAY STR0042 OF oDlg PIXEL SIZE 60,9 //'Atributo:'
		@ 043,003 COMBOBOX oCmb VAR aCpos[1] ITEMS aCombSX3 OF oDlg SIZE 70,11 ON CHANGE (ChangeFormat(@oGetExp1,@oGetExp2,aCpos[1],aCposSX3,@aCpos)) PIXEL //Atributo
		
		@ 035,080 SAY STR0043 OF oDlg PIXEL SIZE 75,9 //'Operador'
		@ 043,080 COMBOBOX oCmb1 VAR aCpos[2] ITEMS aOperad OF oDlg SIZE 75,11 ON CHANGE (ChangeFormat(@oGetExp1,@oGetExp2,aCpos[1],aCposSX3,@aCpos)) PIXEL

		@ 060,003 SAY STR0051 OF oDlg PIXEL SIZE 75,9 //'Valor 1'
		@ 060,080 MSGET oGetExp1 VAR aCpos[3] OF oDlg /*PICTURE (oGetExp1:Picture)*/ PIXEL SIZE 200,010

		@ 080,003 SAY STR0052 OF oDlg PIXEL SIZE 75,9 //'Valor 2'
		@ 080,080 MSGET oGetExp2 VAR aCpos[4] WHEN ( SubStr(aCpos[2],1,1) $ "6|8" ) OF oDlg /*PICTURE (oGetExp2:Picture)*/ PIXEL SIZE 200,010
		
		//Edicao de atributo
		If cAcao == "A" .And. nPosNiv > 0
			aCpos[2] 	:= aTreeCont[nPosNiv][5]
			nPosSX3  	:= AScan(aCposSX3,{|x| AllTrim(x[5]) == AllTrim(aCpos[1]) })
			ChangeFormat(@oGetExp1,@oGetExp2,aCpos[1],aCposSX3, aCpos)	
			aCpos[3] := aTreeCont[nPosNiv,6]
			aCpos[4] := aTreeCont[nPosNiv,7]		
			oCmb1:Refresh()
			oGetExp1:Refresh()
			oGetExp2:Refresh()
		EndIf		
		
		bValid := {|| lRet := .T. }
		
	EndIf	
EndIf

Activate MsDialog oDlg ON INIT EnchoiceBar(oDlg,{|| Eval(bValid), Iif(lRet,nOpc := 1,nOpc := 0), Iif(nOpc == 1,oDlg:End(),Nil) },{||oDlg:End()}) Centered

If nOpc == 1
	//Habilitar botao SALVAR da dialog
	
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		oModel:lModify       := .T.
		oView:oModel:lModify := .T.
		oView:lModify        := .T. 
		oView:Refresh()
	EndIf
	
	cSeq := If(Len(aTreeCont)>0,Soma1(Substr(ATail(aTreeCont)[3],5,3)),"001")
	
	If SubStr(cParent,1,1) == "X"
		cCargo := "100_"+cSeq
		AAdd(aTreeCont,{"1",cParent,cCargo,aCpos[1],,,,,.F.,,,GetSXENum("G4X","G4X_IDTREE",xFilial("G4X")+RetSqlName("G4X")+"ID",2)})
		ConfirmSx8()
		oTreeCont:AddItem(aCpos[1],cCargo,"FILTRO",,,,2)
	ElseIf SubStr(cParent,1,1) == "1" .And. cAcao <> "A"
		cCargo := "200_"+cSeq
		cIdTree := aTreeCont[AScan(aTreeCont,{|x| x[3] == cParent }),12]
		AAdd(aTreeCont,{"2",cParent,cCargo,StrZero(Val(aCpos[1]),2),,,,,.F.,,,cIdTree})
		oTreeCont:AddItem(Upper(SubStr(aNomEnt[Val(aCpos[1])],4)),cCargo,aBmpEnt[Val(aCpos[1])],,,,2)
	ElseIf SubStr(cParent,1,1) == "1" .And. cAcao == "A"	
		oTreeCont:ChangePrompt(aCpos[1])
		aTreeCont[nPosNiv,4] := aCpos[1]
		aTreeCont[nPosNiv,9] := .T.
	ElseIf SubStr(cParent,1,1) == "2"
		
		If cAcao == "A"
			DelTreeLevel(oTreeCont:GetCargo(),oTreeCont,aTreeCont)
		EndIf

		cCargo  := "300_"+cSeq
		cIdTree := aTreeCont[AScan(aTreeCont,{|x| x[3] == cParent }),12]
		nPos    := AScan(aCombSX3,{|x| AllTrim(x) == AllTrim(aCpos[1]) })

		AAdd(aTreeCont,{"3",cParent,cCargo,aCposSX3[nPos,1],;
										SubStr(aCpos[2],1,1),;
										aCpos[3],;
										aCpos[4],,.F.,,,cIdTree })


		aFiltro := FmtExp(aCpos,aCposSX3,aOperad)
		aTreeCont[Len(aTreeCont),8] := aFiltro[2]
		aTreeCont[Len(aTreeCont),11] := aFiltro[3]
		
		oTreeCont:AddItem(aFiltro[1],cCargo,"RPMGROUP",,,,2)
	EndIf 
	oTreeCont:TreeSeek(cCargo)
	TurCtrMenu(oMenuTree,oTreeCont)
EndIf

Return(Nil)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DelTreeLevel

Apaga o nivel correspondente na estrutura do TREE posicionada (e todos os inferiores)
@author Serviços
@since 01/06/15
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function DelTreeLevel(cNivelApagar,oTreeCont,aTreeCont)

Local nPosCargo := 0
Local nTree     := 0
Local oModel    := FwModelActive()
Local oView     := FwViewActive() 

//Habilitar botao SALVAR da dialog
oModel:lModify       := .T.
oView:oModel:lModify := .T.
oView:lModify        := .T.
oView:Refresh()

//Apaga o proprio nivel
nPosCargo := AScan(aTreeCont,{|x| AllTrim(x[3]) == AllTrim(cNivelApagar) })
aTreeCont[nPosCargo,9] := .T.
If oTreeCont:TreeSeek(aTreeCont[nPosCargo,3])
	oTreeCont:DelItem()
EndIf

//Apaga todos os niveis abaixo
For nTree := 1 To Len(aTreeCont)
	If AllTrim(aTreeCont[nTree,2]) == AllTrim(cNivelApagar)
		aTreeCont[nTree,9] := .T.
		If oTreeCont:TreeSeek(aTreeCont[nTree,3])
			oTreeCont:DelItem()
		EndIf
		
		//Recursiva para apagar os niveis inferiores
		DelTreeLevel(aTreeCont[nTree,3],@oTreeCont,@aTreeCont)
	EndIf
Next nTree

Return(Nil)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FmtExp

Formata a expressao do filtro atribuido (regras de aplicacao) 
@author Serviços
@since 01/06/15
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function FmtExp(aCpos,aCposSX3,aOperad)

Local aRetorno 	:= {"","",""}
Local cExpInt  	:= ""
Local cExpUsr  	:= ""
Local cExpAdvpl	:= ""
Local nPosSX3  	:= AScan(aCposSX3,{|x| AllTrim(x[5]) == AllTrim(aCpos[1]) })
Local aSinais  	:= {"=",">",">=","<","<=","BETWEEN","NOT IN","NOT BETWEEN"}
Local aSinalAdv 	:= {"==",">",">=","<","<=",">=","<>","<="}
Local aConteudo	:= {}
Local nExp     	:= 0

//Monta a expressao para o usuario (legivel)
cExpUsr := AllTrim(Upper(aCposSX3[nPosSX3,5])) + " "
cExpUsr += Upper(SubStr(aOperad[Val(aCpos[2])],3)) + " "
If aCposSX3[nPosSX3,2] $ "C|M"
	cExpUsr += "'" + AllTrim(aCpos[3]) + "'"
ElseIf aCposSX3[nPosSX3,2] == "N"
	cExpUsr += AllTrim(Transform(aCpos[3],aCposSX3[nPosSX3,8]))
ElseIf aCposSX3[nPosSX3,2] == "D"
	cExpUsr += DToC(aCpos[3])
EndIf

//Operador ENTRE
If aCpos[2] $ "6|8"
	cExpUsr += STR0053 //' E '

	If aCposSX3[nPosSX3,2] $ "C|M"
		cExpUsr += "'" + AllTrim(aCpos[4]) + "'"
	ElseIf aCposSX3[nPosSX3,2] == "N"
		cExpUsr += AllTrim(Transform(aCpos[4],aCposSX3[nPosSX3,8]))
	ElseIf aCposSX3[nPosSX3,2] == "D"
		cExpUsr += DToC(aCpos[4])
	EndIf
EndIf

aRetorno[1] := cExpUsr

//Monta a expressao em SQL para gravacao
cExpInt := AllTrim(Upper(aCposSX3[nPosSX3,1])) + " "

If aCposSX3[nPosSX3,2] $ "C|M"

	If aCpos[2] $ "1|7" .And. ( "," $ aCpos[3] .Or. ";" $ aCpos[3]  ) 
		aCpos[3] := StrTran(aCpos[3],",","#")
		aCpos[3] := StrTran(aCpos[3],";","#")
		
		
		If Right(AllTrim(aCpos[3]),1) <> "#"
			aCpos[3] := AllTrim(aCpos[3])+"#"
		EndIf 
		aConteudo := StrToKarr(aCpos[3],"#")
	Else
		aConteudo := {AllTrim(aCpos[3])}
		If aCpos[2] $ "6|8" //BETWEEN
			AAdd(aConteudo,AllTrim(aCpos[4]))
		EndIf
	EndIf
	
	//Exceto de (NOT IN)
	If aCpos[2] == "7"
		If Len(aConteudo) > 1
			cExpInt += aSinais[Val(aCpos[2])]
			cExpInt += "(" 
			For nExp := 1 To Len(aConteudo)
				 cExpInt += "'"+AllTrim(aConteudo[nExp])+"',"
			Next nExp
			cExpInt := SubStr(cExpInt,1,Len(cExpInt)-1)
			cExpInt += ")"
		Else
			cExpInt += " <> '" + AllTrim(aConteudo[1]) + "' " 
		EndIf
	ElseIf aCpos[2] == "1"	
		If Len(aConteudo) > 1
			cExpInt += " IN ("
			For nExp := 1 To Len(aConteudo)
			 cExpInt += "'"+AllTrim(aConteudo[nExp])+"',"
			Next nExp
			cExpInt := SubStr(cExpInt,1,Len(cExpInt)-1)
			cExpInt += ")"
		Else
			cExpInt += " = '" + AllTrim(aConteudo[1]) + "' " 
		EndIf
	ElseIf aCpos[2] $ "6|8"
		cExpInt += aSinais[Val(aCpos[2])]+ " '" + aConteudo[1] + "' AND '" + aConteudo[2] + "' "
	Else
		cExpInt += aSinais[Val(aCpos[2])] += " '" + AllTrim(aCpos[3]) + "' "
	EndIf
Else
	cExpInt += aSinais[Val(aCpos[2])] + " "
	If aCposSX3[nPosSX3,2] == "N"
		cExpInt += AllTrim(Str(aCpos[3]))
		
		If aCpos[2] $ "6|8" //BETWEEN
			cExpInt += " AND " + AllTrim(Str(aCpos[4]))
		EndIf
	ElseIf aCposSX3[nPosSX3,2] == "D"
		cExpInt += "'" + AllTrim(DToS(aCpos[3])) + "' "
		
		If aCpos[2] $ "6|8" //BETWEEN
			cExpInt += " AND '" + AllTrim(DToS(aCpos[4])) + "' " 
		EndIf
	EndIf
EndIf

aRetorno[2] := cExpInt


//Monta a expressao em Advpl para gravacao

If aCposSX3[nPosSX3,2] $ "C|M"
	//Exceto de (NOT IN)
	If aCpos[2] == "7"
		If Len(aConteudo) > 1
			cExpAdvpl := "!('" 
			For nExp := 1 To Len(aConteudo)
				 cExpAdvpl += AllTrim(aConteudo[nExp])+"|"
			Next nExp
			cExpAdvpl := SubStr(cExpAdvpl,1,Len(cExpAdvpl)-1)
			cExpAdvpl += "' $ "
			cExpAdvpl += "AllTrim(oModelAux:GetValue('"+ AllTrim(Upper(aCposSX3[nPosSX3,1])) +"')) "
			cExpAdvpl += ")"
		Else
			cExpAdvpl := "!(AllTrim(oModelAux:GetValue('"+ AllTrim(Upper(aCposSX3[nPosSX3,1])) +"')) " 
			cExpAdvpl += " == '" + AllTrim(aConteudo[1]) + "') "
		EndIf
	ElseIf aCpos[2] == "1"	
		cExpAdvpl := "AllTrim(oModelAux:GetValue('"+ AllTrim(Upper(aCposSX3[nPosSX3,1])) +"')) " 
		If Len(aConteudo) > 1
			cExpAdvpl += " $ "
			For nExp := 1 To Len(aConteudo)
			 cExpAdvpl += "'"+AllTrim(aConteudo[nExp])+"'|"
			 
			Next nExp
			cExpAdvpl := SubStr(cExpAdvpl,1,Len(cExpAdvpl)-1)
		Else
			cExpAdvpl += " == '" + AllTrim(aConteudo[1]) + "' " 
		EndIf
	ElseIf aCpos[2] $ "6|8"
		cExpAdvpl := "AllTrim(oModelAux:GetValue('"+ AllTrim(Upper(aCposSX3[nPosSX3,1])) +"')) "
		cExpAdvpl += aSinalAdv[Val(aCpos[2])] + " "
		cExpAdvpl += "'"+AllTrim(aConteudo[1])+"'"
		cExpAdvpl += " .And. " 
		cExpAdvpl += AllTrim(Upper(aCposSX3[nPosSX3,1])) 
		cExpAdvpl += IIf( aCpos[2] == "6", "<= ", ">= ")
		cExpAdvpl += "'"+AllTrim(aConteudo[2])+"'"
	Else
		cExpAdvpl := "AllTrim(oModelAux:GetValue('"+ AllTrim(Upper(aCposSX3[nPosSX3,1])) +"')) "
		cExpAdvpl += aSinalAdv[Val(aCpos[2])] += " '" + AllTrim(aCpos[3]) + "' "
	EndIf
Else
	cExpAdvpl := "oModelAux:GetValue('"+ AllTrim(Upper(aCposSX3[nPosSX3,1])) +"') "
	cExpAdvpl += aSinalAdv[Val(aCpos[2])] + " "
	If aCposSX3[nPosSX3,2] == "N"
		cExpAdvpl += AllTrim(Str(aCpos[3]))
		
		If aCpos[2] $ "6|8" //BETWEEN
			cExpAdvpl += IIf( aCpos[2] == "6", " .And. ", " .Or. ") 
			cExpAdvpl += "oModelAux:GetValue('"+ AllTrim(Upper(aCposSX3[nPosSX3,1])) +"') "
			cExpAdvpl += IIf( aCpos[2] == "6", "<= ", ">= ")
			cExpAdvpl += AllTrim(Str(aCpos[4]))
		EndIf
	ElseIf aCposSX3[nPosSX3,2] == "D"
		cExpAdvpl += "STOD('" + AllTrim(DToS(aCpos[3])) + "') "
		
		If aCpos[2] $ "6|8" //BETWEEN
			cExpAdvpl += IIf( aCpos[2] == "6", " .And. ", " .Or. ") 
			cExpAdvpl += "oModelAux:GetValue('"+ AllTrim(Upper(aCposSX3[nPosSX3,1])) +"') "
			cExpAdvpl += IIf( aCpos[2] == "6", "<= ", ">= ")
			cExpAdvpl += "STOD('"+AllTrim(DToS(aCpos[4]))+"') "
		EndIf
	EndIf
EndIf

aRetorno[3] := cExpAdvpl

Return(aRetorno)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChangeFormat

Altera a formatacao do campo de expressao conforme campo selecionado 
@author Serviços
@since 01/06/15
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function ChangeFormat(oGetExp1,oGetExp2,cCpoSelec,aCposSX3,aCpos)

Local nPosCpo 	:= AScan(aCposSX3,{|x| AllTrim(x[5]) == AllTrim(cCpoSelec) })
Local cPicture	:= ""

If aCposSX3[nPosCpo,2] $ "C|M"
	aCpos[3] := Space(200)	//Space(aCposSX3[nPosCpo,3])
	aCpos[4] := Space(200)	//Space(aCposSX3[nPosCpo,3])
	cPicture := IIF(Empty(AllTrim(aCposSX3[nPosCpo,8])),"@!",aCposSX3[nPosCpo,8])
ElseIf aCposSX3[nPosCpo,2] $ "D"
	aCpos[3] := CToD("  /  /  ")
	aCpos[4] := CToD("  /  /  ")
	cPicture := aCposSX3[nPosCpo,8]
ElseIf aCposSX3[nPosCpo,2] $ "N"
	aCpos[3] := 0
	aCpos[4] := 0
	cPicture := aCposSX3[nPosCpo,8]
EndIf

oGetExp1:Picture := cPicture
oGetExp2:Picture := cPicture
oGetExp1:Refresh()
oGetExp2:Refresh()

Return(Nil)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20GrvReg

Gravacao das regras de aplicacao  
@author Serviços
@since 01/06/15
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------

Function Tur20GrvReg(oModel,aTreeCont,cModel,cCpoAcordo,cTpAcordo,cCpoRevisa,cAcordoCod,cRevisao,lRevisao,lDelete)

Local nRegras      	:= 0
Local nPosReg      	:= 0
Local nPosEnt      	:= 0
Local oModelAcordo 	:= Nil
Local cAcotab		:= ""
Local cRevtab		:= ""
Local aAltNome      := {}
Local nX            := 0

Default lRevisao := .F.
Default lDelete  := .F.

dbSelectArea("G4X")
G4X->(dbSetOrder(1))

For nRegras := 1 To Len(aTreeCont)
	
	If aTreeCont[nRegras,1] == "1" .And. aTreeCont[nRegras,9]
		aAdd(aAltNome,{aTreeCont[nRegras,12],aTreeCont[nRegras,4]})
	EndIf
	
	If aTreeCont[nRegras,1] <> "3"
		Loop
	EndIf
		
	nPosEnt := AScan(aTreeCont,{|x| AllTrim(x[3]) == AllTrim(aTreeCont[nRegras,2]) })
	nPosReg := AScan(aTreeCont,{|x| AllTrim(x[3]) == AllTrim(aTreeCont[nPosEnt,2]) }) 			
	//Sempre adiciona devido ao controle de REVISOES
	If !aTreeCont[nRegras,9] .And. (Empty(aTreeCont[nRegras,10]) .Or. lRevisao ) .And. !lDelete
		G4X->(RecLock("G4X",.T.))
		G4X->G4X_FILIAL	:= xFilial("G4X")
		G4X->G4X_CODACO	:= cAcordoCod 
		G4X->G4X_CODREG	:= GetSXENum("G4X","G4X_CODREG",xFilial("G4X")+RetSqlName("G4X")+"REG",2)
		G4X->G4X_CODREV	:= cRevisao 
		G4X->G4X_TPACOR	:= cTpAcordo
		G4X->G4X_DESCRI	:= aTreeCont[nPosReg,4]
		G4X->G4X_IDTREE	:= aTreeCont[nRegras,12]
		G4X->G4X_TPENT	:= aTreeCont[nPosEnt,4]
		G4X->G4X_ATRIB	:= aTreeCont[nRegras,4]
		G4X->G4X_OPERAD	:= aTreeCont[nRegras,5]

		If ValType(aTreeCont[nRegras,6]) == "C"
			G4X->G4X_VALOR1 := AllTrim(aTreeCont[nRegras,6])
			G4X->G4X_VALOR2 := AllTrim(aTreeCont[nRegras,7])
		ElseIf ValType(aTreeCont[nRegras,6]) == "N"
			G4X->G4X_VALOR1 := AllTrim(Str(aTreeCont[nRegras,6]))
			G4X->G4X_VALOR2 := AllTrim(Str(aTreeCont[nRegras,7]))
		ElseIf ValType(aTreeCont[nRegras,6]) == "D"
			G4X->G4X_VALOR1 := DToS(aTreeCont[nRegras,6])
			G4X->G4X_VALOR2 := DToS(aTreeCont[nRegras,7])
		EndIf

		G4X->G4X_SQL		:= aTreeCont[nRegras,8]
		G4X->G4X_APLCRV	:= aTreeCont[nRegras,11]
		G4X->(MsUnlock())
	
		ConfirmSX8()

	ElseIf (aTreeCont[nRegras,9] .And. !Empty(aTreeCont[nRegras,10]) .And. !lRevisao) .Or. lDelete
		dbSelectArea("G4X")
		G4X->(dbSetOrder(1))
		If G4X->(dbSeek(xFilial("G4X")+cTpAcordo+cAcordoCod+aTreeCont[nRegras,10]))
			G4X->(RecLock("G4X",.F.))
				G4X->(dbDelete())
			G4X->(MsUnlock())
		EndIf
	EndIf
	
Next nRegras

For nX := 1 To Len(aAltNome)
	
	dbSelectArea("G4X")
	
	G4X->(dbSetOrder(4))//G4X_FILIAL, G4X_TPACOR, G4X_CODACO, G4X_CODREV, G4X_IDTREE, G4X_TPENT, G4X_CODREG
	
	If G4X->(dbSeek(xFilial("G4X")+cTpAcordo+cAcordoCod+cRevisao+aAltNome[nX,1]))
	
		While ( G4X->(!Eof()) .And.; 
				G4X->(Alltrim(G4X_TPACOR+G4X_CODACO+G4X_CODREV+G4X_IDTREE)) ==; 
				Alltrim(cTpAcordo+cAcordoCod+cRevisao+aAltNome[nX,1]) )
	
			G4X->(RecLock("G4X",.F.))
			G4X->G4X_DESCRI := aAltNome[nX,2]
			G4X->(MsUnlock())
		
			G4X->(DbSkip())
		
		EndDo
		
	EndIf
	
Next

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20Cmt

Gravacao dos dados nas tabelas relacionadas 
@author Serviços
@since 01/06/15
@version P12
/*/
//--------------------------------------------------------------------------------------------------------------------

Function Tur20Cmt(oModel,aTreeCont)

Local lRet      	:= .F.
Local cRevisao  	:= oModel:GetModel("G4W_FIELDS"):GetValue("G4W_CODREV")
Local cClassi		:= oModel:GetModel("G4W_FIELDS"):GetValue("G4W_CLASSI")
Local aCampos		:= {} 
Local aConteudo 	:= {}
Local nCampos   	:= 0
Local lNovaRevisao  := .F.
Local cAliasG48 := GetNextAlias()

//Replica as tabelas em caso de alteracao, para gerar nova revisao
If oModel:GetOperation() == MODEL_OPERATION_UPDATE 
	//Valida se esse acordo + revisao ja foi utilizado em algum acordo aplicado
	BeginSql Alias cAliasG48
	SELECT G48_NUMID
	FROM %Table:G48% G48
	WHERE G48_CODACD = %Exp:Fwfldget("G4W_CODACO")% AND 
	      G48_CODREC = %Exp:Fwfldget("G4W_CODREV")% AND
	      G48_CLIFOR = '2' AND 
	      G48.%NotDel%
	EndSql

	If (cAliasG48)->(!EOF())
		lNovaRevisao := .T.
	EndIf

	(cAliasG48)->(DbCloseArea())
	
	If lNovaRevisao 
		Posicione('G4W', 1, XFILIAL('G4W')+Fwfldget("G4W_CODACO")+Fwfldget("G4W_CODREV"),"")
		//Replica estrutura da tabela
		aCampos := G4W->(dbStruct())
		For nCampos := 1 To Len(aCampos)
			AAdd(aConteudo,{aCampos[nCampos,1],G4W->&(aCampos[nCampos,1])})
		Next nCampos
		
		//Incrementa a revisao
		oModel:GetModel("G4W_FIELDS"):SetValue("G4W_CODREV",Soma1(cRevisao))
		oModel:GetModel("G4W_FIELDS"):SetValue("G4W_DTALT",dDataBase)
		oModel:GetModel("G4W_FIELDS"):SetValue("G4W_USERAL",SubStr(cUsuario,7,15))
	EndIf
EndIf

Begin Transaction

	lRet := FwFormCommit( oModel,,,, { |oModel| Tur20After(oModel, lNovaRevisao, aConteudo) } , { |oModel| Tur20Commt(oModel, aTreeCont, cRevisao, lNovaRevisao) } )

End Transaction

Return(lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} InitDados
	
Inicializa os objetos adicionais (TREE)
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Static Function InitDados ( oModel, aTreeCont )

cAcordoCod	:= oModel:GetModel("G4W_FIELDS"):GetValue("G4W_CODACO")
cRevisao	:= oModel:GetModel("G4W_FIELDS"):GetValue("G4W_CODREV")

//Carrega o conteudo do TREE
Tur20LoadTree(oModel,"G4W_FIELDS",@aTreeCont,'G4W_CODACO','2',"G4W_CODREV",cAcordoCod,cRevisao)

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20LoadTree
	
Inicializa os objetos adicionais (TREE)
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function Tur20LoadTree(oModel,cNomeModel,aTreeCont,cCpoAcordo,cTpAcordo,cCpoRevisao,cAcordoCod,cRevisao)

Local nPosIdTree:= 0
Local oModelAco := oModel:GetModel(cNomeModel)
Local cParent   := ""
Local uVal1     := Nil
Local uVal2     := Nil
Local cSeq		  := ""	

aTreeCont := {}

dbSelectArea("G4X")
G4X->(dbSetOrder(4))
G4X->(dbSeek(xFilial("G4X")+cTpAcordo+cAcordoCod+cRevisao )) 
While G4X->(!Eof()) .And. G4X->(G4X_FILIAL+G4X_TPACOR+G4X_CODACO+G4X_CODREV) == xFilial("G4X")+cTpAcordo+cAcordoCod+cRevisao

	nPosIdTree := AScan(aTreeCont,{|x| x[12] == G4X->G4X_IDTREE })
	If nPosIdTree <= 0
		//Adiciona REGRA
		cSeq := If(Len(aTreeCont)>0,Soma1(Substr(ATail(aTreeCont)[3],5,3)),"001")
		AAdd(aTreeCont,{"1","XXX_XXX","100_"+cSeq,G4X->G4X_DESCRI,,,,,.F.,,,G4X->G4X_IDTREE})
		cParent := "100_"+cSeq
	Else
		cParent := aTreeCont[nPosIdTree,3]
	EndIf
		
	//Busca a ENTIDADE
	nPosIdTree := AScan(aTreeCont,{|x| x[1] == "2" .And. x[4] == G4X->G4X_TPENT .And. x[12] == G4X->G4X_IDTREE })
	If nPosIdTree <= 0
		cSeq := If(Len(aTreeCont)>0,Soma1(Substr(ATail(aTreeCont)[3],5,3)),"001")
		AAdd(aTreeCont,{"2",cParent,"200_"+cSeq,G4X->G4X_TPENT,,,,,.F.,,,G4X->G4X_IDTREE})
		cParent := "200_"+cSeq
	Else
		cParent := aTreeCont[nPosIdTree,3]
	EndIf
	
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	SX3->(dbSeek(AllTrim(G4X->G4X_ATRIB)))
	If SX3->X3_TIPO == "C"
		uVal1 := G4X->G4X_VALOR1
		uVal2 := G4X->G4X_VALOR2
	ElseIf SX3->X3_TIPO == "N"
		uVal1 := Val(G4X->G4X_VALOR1)
		uVal2 := Val(G4X->G4X_VALOR2)
	ElseIf SX3->X3_TIPO == "D"
		uVal1 := SToD(G4X->G4X_VALOR1)
		uVal2 := SToD(G4X->G4X_VALOR2)
	EndIf

	cSeq := If(Len(aTreeCont)>0,Soma1(Substr(ATail(aTreeCont)[3],5,3)),"001")
	
	AAdd(aTreeCont,{"3",cParent,"300_"+cSeq,	G4X->G4X_ATRIB,;
													G4X->G4X_OPERAD,;
													uVal1,;
													uVal2,;
													G4X->G4X_SQL,;
													.F.,;
													G4X->G4X_CODREG,;
													G4X->G4X_APLCRV,;
													G4X->G4X_IDTREE})
	
	G4X->(dbSkip())
EndDo

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura20PesqEnt
	
Pesquisa a entidade dentro das regras 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Function Tura20PesqEnt(aTree,oTree,oMenuTree)
Local oDlg     	:= Nil
Local oCmb     	:= Nil
Local oCmbEnt   := Nil
Local oBtn1    	:= Nil
Local oBtn2    	:= Nil
Local cEnt     	:= ""
Local cAtributo := ""
Local cCampo    := ""
Local nPSQ 	 	:= 0
Local cPSQ		:= Space(50)
Local aNomEnt   := {STR0033,STR0034,STR0035,STR0036,STR0037,STR0038,STR0040,STR0041,STR0069,STR0070,STR0071,STR0072,STR0073,STR0074,STR0075,STR0076,STR0077,STR0078,STR0079,STR0080}  //Cliente###Fornecedor###Grupo de Fornecedores###Registro de Venda###Item de Venda###Segmentos###Passageiros
Local aTabelas  := {"SA1","SA2","G5M","G3P","G3Q","G3R","G3S","SB1","G3T","G3U","G3V","G3W","G3X","G3Y","G3Z","G40","G41","G42","G43","G44"	} //
Local cChave   	:= Space(30)
Local lOk      	:= .F.
Local nPosTree 	:= 0
Local aItemsAtr := {}

Define MsDialog oDlg TITLE STR0055 FROM 000, 000 To 120, 400 Pixel //'Pesquisar Entidade'	

@ 003,003 SAY STR0056 OF oDlg PIXEL SIZE 050,10 //'Entidade'
@ 003,050 COMBOBOX oCmb VAR cEnt ITEMS aNomEnt Valid(RetCposEnt(cEnt,@aItemsAtr,@oCmbEnt,.F.)) OF oDlg SIZE oDlg:nClientWidth/2-65,11 PIXEL

@ 014,003 SAY STR0057 OF oDlg PIXEL SIZE 050,10 //'Chave'
@ 014,050 COMBOBOX oCmbEnt VAR cAtributo ITEMS aItemsAtr OF oDlg SIZE oDlg:nClientWidth/2-65,11 PIXEL

@ 025,003 SAY STR0092 OF oDlg PIXEL SIZE 050,10 //"Pesquisa"
@ 025,050 MSGET cPSQ OF oDlg SIZE oDlg:nClientWidth/2-65,11 PIXEL
 

@ 043,003 Button oBtn1 Prompt STR0058  Of oDlg Size 035, 010 Pixel //"Ok"
	oBtn1:bAction := { || lOk := .T., oDlg:End() }
@ 043,040 Button oBtn2 Prompt STR0059  Of oDlg Size 035, 010 Pixel //"Cancelar"
	oBtn2:bAction := { || lOk := .F., oDlg:End() }

Activate MsDialog oDlg Centered

If lOk
	cCampo := RetCposEnt(cEnt,Nil,cAtributo,.T.)
	nPsq   := AScan(aTree,{|x| x[8] <> Nil .And. Upper(AllTrim(cCampo)) $ Upper(x[8]) .And. Upper(AllTrim(cPSQ)) $ Upper(x[8]) })

	If nPsq <= 0
		Help(,,'TUR20Pesq',,STR0060,1,0) //'Nao foi localizada a chave da entidade nas regras de aplicacao desse acordo'
	Else
		oTree:TreeSeek(aTree[nPsq,3])
	EndIf
	
	TurCtrMenu(oMenuTree,oTree)
	
EndIf

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20PreOk
	
Validacao de entrada na tela 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur20PreOk(oModel)

Local lRetorno := .T.

If oModel:GetOperation() <> MODEL_OPERATION_VIEW .And. oModel:GetOperation() <> MODEL_OPERATION_INSERT .And. G4W->G4W_MSBLQL == "1"
	If !Tura20URev()
		Help(,,'Tur20PreOk',,STR0068,1,0) //'Registro bloqueado para edicao'
		lRetorno := .F.
	EndIf
EndIf

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20RegPad
	
Tela de regra de aplicacao padrao, escolha 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur20RegPad()
Local oDlgRegra := Nil
Local oRegras   := Nil
Local oBtnGravar:= Nil
Local aRegras   := {}
Local nOpc      := 0
Local cAtributo := Space(10)
Local oCombo    := Nil
Local aNomEnt   := {STR0033,STR0034,STR0035,STR0036,STR0037,STR0038,STR0040,STR0041}  //Cliente###Fornecedor###Grupo de Fornecedores###Registro de Venda###Item de Venda###Segmentos###Passageiros //STR0039

Private cEntidade := ""

//Carrega a regra de aplicacao padrao
dbSelectArea("G4X")
G4X->(dbSetOrder(1))
G4X->(dbSeek(xFilial("G4X")+"4"))
While G4X->(!Eof()) .And. G4X->G4X_FILIAL + G4X->G4X_TPACOR == xFilial("G4X")+"4"
	AAdd(aRegras,{.F.,SubStr(aNomEnt[Val(G4X->G4X_TPENT)],4),G4X->G4X_ATRIB,Posicione("SX3",2,AllTrim(G4X->G4X_ATRIB),"SX3->X3_TITULO")})
	G4X->(dbSkip())
EndDo 

If Len(aRegras) <= 0
	AAdd(aRegras,{.F.,"","",""})
EndIf

Define MsDialog oDlg TITLE STR0082 FROM 000, 000 To 400, 650 Pixel //"Regra de Aplicação Padrão"
	@ 035,001 SAY STR0084 OF oDlg PIXEL SIZE 120,9 //'Entidade'
	@ 045,001 COMBOBOX oCombo VAR cEntidade ITEMS {STR0033,STR0034,STR0035,STR0036,STR0037,STR0038,STR0040,STR0041,STR0069,STR0070,STR0071,STR0072,STR0073,STR0074,STR0075,STR0076,STR0077,STR0078,STR0079,STR0080} OF oDlg SIZE 100,10 PIXEL //Cliente###Fornecedor###Grupo de Fornecedores###Registro de Venda###Item de Venda###Segmentos###Passageiros

	@ 035,110 SAY STR0085 OF oDlg PIXEL SIZE 120,9 //'Atributo'
	@ 045,110 MSGET cAtributo OF oDlg PICTURE "@!" F3 "SX3G4X" PIXEL SIZE 100,010
	
	@ 045,220 Button oBtnGravar Prompt STR0086  Of oDlg Size 040, 010 Pixel // "Adicionar"
	oBtnGravar:bAction := {|| Tur20UpdAt("I",cAtributo,@aRegras,@oRegras,cEntidade), cAtributo := Space(10)  }

	oRegras := TWBrowse():New( 065,001,oDlg:nClientWidth/2-2,oDlg:nClientHeight/2-080,,{" ",STR0084,STR0085,STR0083},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.) //"Entidade"###"Atributo"###"Nome Atributo"
	oRegras:SetArray(aRegras)
	oRegras:bLdblClick := {|| Tur20UpdAt("E",cAtributo,@aRegras,@oRegras)}
	oRegras:bLine 	   := {|| {  LoadBitmap( GetResources(), "NOCHECKED" ),;
								 aRegras[oRegras:nAt,2],;
								 aRegras[oRegras:nAt,3],;
								 aRegras[oRegras:nAt,4] }}
							 
Activate MsDialog oDlg ON INIT EnchoiceBar(oDlg,{|| nOpc := 1,Tur20GrvG4X(@aRegras,cAtributo,cEntidade,aNomEnt) ,oDlg:End() },{||oDlg:End()}) Centered

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20GrvG4X
	
Grava a regra padrão. 
@since		21/10/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tur20GrvG4X(aRegras,cAtributo,cEntidade,aNomEnt)

Local nx
Local nEnt
Local aTabelas:= {"SA1","SA2","G5M","G3P","G3Q","G3R","G3S","SB1","G3T","G3U","G3V","G3W","G3X","G3Y","G3Z","G40","G41","G42","G43","G44"	} //
Local cEnt

	For nx := 1 to len(aRegras)
		IF !Empty(aRegras[nx,3])
			dbSelectArea("G4X")
			G4X->(dbSetOrder(3))
			IF !G4X->(DbSeek(xFilial("G4X")+'4'+aRegras[nx,3]))
				If SubStr(aRegras[nx,3],3,1) == "_"
					cEnt := "S"+SubStr(aRegras[nx,3],1,2)
				Else
					cEnt := SubStr(aRegras[nx,3],1,3)
				Endif
				nEnt := AScan(aTabelas,{|x| x == cEnt })
		
				G4X->(RecLock("G4X",.T.))
					G4X->G4X_FILIAL	:= xFilial("G4X")
					G4X->G4X_TPACOR := "4"
					G4X->G4X_ATRIB  := aRegras[nx,3]
					G4X->G4X_IDTREE	:= GetSXENum("G4X","G4X_IDTREE",xFilial("G4X")+RetSqlName("G4X")+"ID",2)
					G4X->G4X_TPENT	:= StrZero(nEnt,2)
				G4X->(MsUnlock())
	
				ConfirmSX8()
			Endif
		Endif
	Next

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20UpdAt
	
Adiciona/Remove a regra do atributo a relacao e a tabela G4X 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tur20UpdAt(cAcao,cAtributo,aRegras,oRegras,cEntidade)
Local cQuery    := ""
Local cAliasQry := ""
Local aTabelas:= {"SA1","SA2","G5M","G3P","G3Q","G3R","G3S","SB1","G3T","G3U","G3V","G3W","G3X","G3Y","G3Z","G40","G41","G42","G43","G44"	} //

Default cEntidade := ""

If cAcao == "I" .And. !Empty(cAtributo) .And. !Empty(cEntidade) //incluir
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	If !SX3->(dbSeek(AllTrim(cAtributo)))
		Return(Nil)
	EndIf

	//Valida se ja nao existe 
	If AScan(aRegras,{|x| AllTrim(x[3]) == AllTrim(cAtributo) })
		Return(Nil)
	EndIf
	
	If SubStr(aTabelas[val(cEntidade)],1,1) <> 'S' .and. SubStr(alltrim(cAtributo),1,3) <> alltrim(aTabelas[val(cEntidade)])
		Help(,,'Tur20UpdAt',,STR0100,1,0) // "Atributo não consta na Entidade!"
		Return
	ElseIf SubStr(aTabelas[val(cEntidade)],1,1) == 'S' .and. SubStr(alltrim(cAtributo),1,2) <> SubStr(alltrim(aTabelas[val(cEntidade)]),2,2)
		Help(,,'Tur20UpdAt',,STR0100,1,0) // "Atributo não consta na Entidade!"
		Return
	Endif
	
	If Len(aRegras) == 1 .And. Empty(aRegras[1,2])
		aRegras := {}
	EndIf
	
	AAdd(aRegras,{.F.,;
				  Posicione("SX2",1,SX3->X3_ARQUIVO,"SX2->X2_NOME"),;
				  cAtributo,;
				  SX3->X3_TITULO })

ElseIf cAcao == "E" //excluir
	cQuery := " SELECT G4X.R_E_C_N_O_ AS REGNO FROM " + RetSQLName("G4X") + " G4X "
	cQuery += " WHERE G4X_FILIAL = '" + xFilial("G4X") + "' AND G4X_ATRIB = '" + aRegras[oRegras:nAt,3] + "' AND G4X_TPACOR = '4' AND G4X.D_E_L_E_T_ = ' ' " 
	cAliasQry 	:= GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGENQRY(, , cQuery), cAliasQry, .F., .T.)
	dbSelectArea(cAliasQry)
	If (cAliasQry)->(!Eof())
		If MsgYesNo(STR0088) //"Confirma a exclusao desse atributo da regra de aplicacao padrao ?"
			dbSelectArea("G4X")
			G4X->(dbGoTo((cAliasQry)->REGNO))
			G4X->(RecLock("G4X",.F.))
				G4X->(dbDelete())
			G4X->(MsUnlock())
			
			//Remove do vetor
			ADel(aRegras,oRegras:nAt)
			ASize(aRegras,Len(aRegras)-1)
		EndIf
	EndIf
	
	If (Len(aRegras) == 1 .And. aRegras[1] == Nil) .Or. Len(aRegras) == 0
		aRegras := {{.F.,"","",""}}
	EndIf
	
EndIf

//Atualiza tela
oRegras:nAt := 1
oRegras:SetArray(aRegras)
oRegras:bLine 	:= {|| { LoadBitmap( GetResources(), "NOCHECKED" ),;
					 	aRegras[oRegras:nAt,2],;
					 	aRegras[oRegras:nAt,3],;
					 	aRegras[oRegras:nAt,4] } }
oRegras:Refresh()						 


Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20SX3G4X
	
Consulta padrao dos atributos de uma entidade 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur20SX3G4X()
Local aTabelas  := {"SA1","SA2","G5M","G3P","G3Q","G3R","G3S","SB1","G3T","G3U","G3V","G3W","G3X","G3Y","G3Z","G40","G41","G42","G43","G44"	} //
Local aCombSX3  := {}
Local aCposSX3  := {}
Local oDlg      := Nil
Local oBtnGravar:= Nil
Local oBtnCanc  := Nil
Local nOpc      := 0
Local cCampo    := ""
Local lOk       := .F.

If Val(cEntidade) <= 0
	Return(.F.)
EndIf

dbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek(aTabelas[Val(cEntidade)]))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == aTabelas[Val(cEntidade)] 
	If SX3->X3_CONTEXT <> "V" .And.  !"_FILIAL" $ SX3->X3_CAMPO 		
		AAdd(aCombSX3,SX3->X3_TITULO)
		AAdd(aCposSX3,SX3->X3_CAMPO)
	EndIf
	SX3->(dbSkip())
EndDo

Define MsDialog oDlg TITLE STR0082 FROM 000, 000 To 090, 300 Pixel //"Regra de Aplicação Padrão"
	@ 001,001 SAY STR0085 OF oDlg PIXEL SIZE 120,10 //'Atributo'
	@ 015,001 COMBOBOX oCombo VAR cCampo ITEMS aCombSX3 OF oDlg SIZE oDlg:nClientWidth/2-5,012 PIXEL 
	
	@ 030,001 Button oBtnGravar Prompt STR0086  Of oDlg Size 040, 010 Pixel // "Adicionar"
	oBtnGravar:bAction := { || lOk := .T., nOpc := oCombo:nAt, oDlg:End()  }
	
	@ 030,045 Button oBtnCanc Prompt STR0087  Of oDlg Size 040, 010 Pixel // "Cancelar"
	oBtnCanc:bAction := { || oDlg:End() }
Activate MsDialog oDlg Centered

If nOpc <> 0 .And. lOk
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	SX3->(dbSeek(AllTrim(aCposSX3[nOpc])))
EndIf

Return(.T.)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura20RegPad
	
Valida a regra de aplicacao x regra de aplicacao padrao 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura20RegPad(aTreeCont)
Local lRetorno := .T.
Local nItem    := 0
Local nPosEnt  := 0
Local nPosReg  := 0
Local aRegPad  := {}

//Carrega a regra de aplicacao padrao
dbSelectArea("G4X")
G4X->(dbSetOrder(1))
G4X->(dbSeek(xFilial("G4X")+"4"))
While G4X->(!Eof()) .And. G4X->G4X_FILIAL + G4X->G4X_TPACOR == xFilial("G4X")+"4"
	
	nPosEnt := AScan(aTreeCont,{|x| AllTrim(x[4]) == AllTrim(G4X->G4X_TPENT) .And. x[1] == "2" })
	If nPosEnt <= 0
		lRetorno := .F.
		Exit
	EndIf
	
	//Busca pelo atributo
	nPosReg := AScan(aTreeCont,{|x| AllTrim(x[2]) == AllTrim(aTreeCont[nPosEnt,3]) .And. AllTrim(x[4]) == AllTrim(G4X->G4X_ATRIB) })
	If nPosReg <= 0
		lRetorno := .F.
		Exit
	EndIf
	
	G4X->(dbSkip())
EndDo 

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20Trig
	
Retorna o gatilho de diversos campos da tabela
 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur20Trig(cCampo)
Local xRetorno 	:= Nil
Local oModel 		:= FwModelActive()
Local oModG4W		:= oModel:GetModel('G4W_FIELDS')
Local aAreaTrig	:= GetArea()
Local aAreaG4W 	:= GetArea("G4W")

If cCampo == "G4W_NIVEL"
	dbSelectArea("G8B")
	G8B->(dbSetOrder(1))
	If G8B->(dbSeek(xFilial("G8B")+M->G4W_CLASSI))
		xRetorno := G8B->G8B_NIVEL
	EndIf
	
ElseIf cCampo == "G62_CODREV"

	DbSelectArea("G4W")
	DbSetOrder(1)
	DbSeek(xfilial("G4W")+M->G62_ACOSUB)
	xRetorno := ""
	While !EOF() .and. G4W->G4W_CODACO == M->G62_ACOSUB
		xRetorno := G4W->G4W_CODREV
		G4W->(DbSkip())
	End

ElseIf cCampo == "G62_DESCRI"

	DbSelectArea("G4W")
	DbSetOrder(1)
	DbSeek(xfilial("G4W")+M->G62_ACOSUB)
	xRetorno := ""
	While !EOF() .and. G4W->G4W_CODACO == M->G62_ACOSUB
		xRetorno := G4W->G4W_DESCRI
		G4W->(DbSkip())
	End

ElseIf cCampo == "G62_VIGFIM"

	DbSelectArea("G4W")
	DbSetOrder(1)
	DbSeek(xfilial("G4W")+M->G62_ACOSUB)
	xRetorno := ""
	While !EOF() .and. G4W->G4W_CODACO == M->G62_ACOSUB
		xRetorno := G4W->G4W_VIGFIM
		G4W->(DbSkip())
	End

ElseIf cCampo == "G62_VIGINI"

	DbSelectArea("G4W")
	DbSetOrder(1)
	DbSeek(xfilial("G4W")+M->G62_ACOSUB)
	xRetorno := ""
	While !EOF() .and. G4W->G4W_CODACO == M->G62_ACOSUB
		xRetorno := G4W->G4W_VIGINI
		G4W->(DbSkip())
	End

EndIf

RestArea(aAreaG4W)
RestArea(aAreaTrig)

Return(xRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} RetCposEnt
	
Retorna em um vetor os campos da entidade para escolha
 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------

Static Function RetCposEnt(cEntidade,aItemsAtr,oCmbEnt,lRetConteudo)
Local cRetorno  := ""
Local aTabelas  := {"SA1","SA2","G5M","G3P","G3Q","G3R","G3S","SB1","G3T","G3U","G3V","G3W","G3X","G3Y","G3Z","G40","G41","G42","G43","G44"	} //

If lRetConteudo
	dbSelectArea("SX3")
	SX3->(dbSetOrder(1))
	SX3->(dbSeek(aTabelas[Val(cEntidade)]))
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == aTabelas[Val(cEntidade)]	
		If AllTrim(SX3->X3_TITULO) == AllTrim(oCmbEnt)
			cRetorno := SX3->X3_CAMPO
			Exit
		EndIf
	
		SX3->(dbSkip())
	EndDo
	
	Return(cRetorno)

Else
	
	aItemsAtr := {}
	
	If Len(aTabelas) >= Val(cEntidade)
		
		dbSelectArea("SX3")
		SX3->(dbSetOrder(1))
		SX3->(dbSeek(aTabelas[Val(cEntidade)]))
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == aTabelas[Val(cEntidade)]	
			If SX3->X3_CONTEXT <> "V" .And.  !"_FILIAL" $ SX3->X3_CAMPO 	
				AAdd(aItemsAtr,SX3->X3_TITULO)
			EndIf
		
			SX3->(dbSkip())
		EndDo
	EndIf
	
	oCmbEnt:aItems := aItemsAtr
	oCmbEnt:Refresh()
EndIf

Return(.T.)



//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20VldRev
	
Inicializador dos campos conforme regra de edicao (NOVA REVISAO)
 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur20VldRev()
Local oModel := FwModelActive()
Local lRet   := .T.

If oModel:GetOperation() == MODEL_OPERATION_UPDATE
	dbSelectArea("G48")
	G48->(dbSetOrder(2))
	If G48->(dbSeek(xFilial("G48")+"2"+FwFldGet("G4W_CODACO")+FwFldGet("G4W_CODREV") ))
		lRet := .F.
	EndIf
EndIf

If !lRet
	Help(,,'Tur20VldRev',,STR0094,1,0) // "Esse acordo + revisao ja foi utilizado em registros de venda, portanto esse campo nao pode ser editado."
EndIf

Return(lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20InBrw
	
Regra para inicializador padrão do Browser
 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur20InBrw(cTpOco)

Local cTpOco
Local cRet

If cTpOco == "1"
	cRet := STR0097 //Receita
ElseIf cTpOco == "2"
	cRet := STR0098 //Abatimento
Else
	cRet := STR0099 //Demonstrativo
Endif                                                                               

Return(cRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura20VlSb
	
Validação da linha de Substituição
 
@since		19/11/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura20VlSb()

Local lRet := .T.
Local oModel
Local oModG62
oModel 	:= FwModelActive()
oModG62	:= oModel:GetModel('G62_ITENS')

If !Empty(FwFldGet("G62_ACOSUB"))
	If POSICIONE("G4W",1,xFilial("G4W")+FwFldGet("G62_ACOSUB")+FwFldGet("G62_CODREV"),"G4W_VIGFIM") < ddatabase                                  
		lRet := .F.
		Help(,,'Tura20VlSb',,STR0102,1,0)	// "Acordo com vigência vencida."
	Endif
Endif

Return(lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura20URev
	
Verifica se possui uma revisão mais recente
 
@since		09/12/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura20URev()

Local aArea	    := G4W->(GetArea())
Local lRecent	:= .T.
Local cAcordo	:= G4W->G4W_CODACO
Local cRevisao	:= G4W->G4W_CODREV

dbSelectArea("G4W")
G4W->(dbSetOrder(1))
If G4W->(dbSeek(xFilial("G4W")+cAcordo+Soma1(cRevisao) ))
	lRecent := .F.
EndIf

RestArea(aArea)
	
Return	lRecent

//------------------------------------------------------------------------------
/*/{Protheus.doc} TurCtrMenu
	
Faz o controle de apresentação do menu
 
@since		11/12/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function TurCtrMenu(oMenu,oTree)

Local cTipo	:= SubStr(oTree:GetCargo(),1,1)

oMenu:aItems[1]:Disable()
oMenu:aItems[2]:Disable()
oMenu:aItems[3]:Disable()
oMenu:aItems[4]:Disable()
oMenu:aItems[5]:Disable()
oMenu:aItems[6]:Disable()
oMenu:aItems[7]:Disable()
oMenu:aItems[8]:Disable()

DO CASE
Case cTipo == "X" //Regras
	oMenu:aItems[1]:Enable() //Incluir Regra
	
Case cTipo == "1" //Regra
	oMenu:aItems[2]:Enable() //Excluir Regra
	oMenu:aItems[3]:Enable() //Alterar Regra
	oMenu:aItems[4]:Enable() //Incluir Entidade
Case cTipo == "2" //Entidade
	oMenu:aItems[5]:Enable() //Excluir Entidade
	oMenu:aItems[6]:Enable() //Incluir Atributo
Case cTipo == "3" //Atributo	
	oMenu:aItems[7]:Enable() //Excluir Atributo
	oMenu:aItems[8]:Enable() //Alterar Atributo
ENDCASE

Return(.T.)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur20Commt
Gravação de dados do Commit

@author paulo.barbosa
@since 12/09/2017
@version 1.0
/*/
//------------------------------------------------------------------------------------------------
Function Tur20Commt(oModel, aTreeCont, cRevisao, lNovaRevisao)
Local lRet       := .T.
Local cCodAco    := oModel:GetModel("G4W_FIELDS"):GetValue("G4W_CODACO")

//Caso permita a exclusão do Acordo, deleta as regras de aplicação - Este trecho tem que ficar após todas as validações. 
If oModel:GetOperation() == MODEL_OPERATION_DELETE
	dbSelectArea("G4X")
	G4X->(dbSetOrder(4))
	G4X->(dbSeek(xFilial("G4X")+"2"+cCodAco+cRevisao))
	While G4X->(!Eof()) .And. xFilial("G4X")+"2"+cCodAco+cRevisao == G4X->(G4X_FILIAL+G4X_TPACOR+G4X_CODACO+G4X_CODREV)
			G4X->(RecLock("G4X",.F.))
			G4X->(dbDelete())
			G4X->(MsUnlock())
			G4X->(dbSkip())
	EndDo                                

	//Atualiza a revisao anterior como VIGENTE caso exista
	G4W->(dbSetOrder(1))
	If G4W->(dbSeek(xFilial("G4W")+cCodAco+StrZero(Val(cRevisao)-1,2) ))
		G4W->(RecLock("G4W",.F.))
			G4W->G4W_MSBLQL := "2"
		G4W->(MsUnLock())
	EndIf
EndIf

If lRet .And. oModel:GetOperation() == MODEL_OPERATION_UPDATE
	dbSelectArea("G4W")
	If G4W->(dbSeek(xFilial("G4W")+cCodAco+cRevisao))
		G4W->(RecLock("G4W",.F.))
			G4W->G4W_DTALT := ddatabase
			G4W->G4W_USERAL := SubStr(cUsuario,7,15)
		G4W->(MsUnlock())
	Else
		lRet := .F.
	EndIf
Endif

//Grava as regras de aplicacao
If Len(aTreeCont) > 0 .And. (oModel:GetOperation() <> MODEL_OPERATION_VIEW .And. oModel:GetOperation() <> MODEL_OPERATION_DELETE)
	Tur20GrvReg(oModel, aTreeCont, "G4W_FIELDS", "G4W_CODACO", "2", "G4W_CODREV", cCodAco, oModel:GetModel("G4W_FIELDS"):GetValue("G4W_CODREV"), lNovaRevisao)
	aTreeCont := {}
EndIf
	
Return lRet

Function Tur20After(oModel, lNovaRevisao, aConteudo)
Local lRet       := .T.
Local nCampos    := 0

If oModel:GetOperation() == MODEL_OPERATION_UPDATE .And. lNovaRevisao  
	dbSelectArea("G4W")
	G4W->(RecLock("G4W",.T.))
		For nCampos := 1 To Len(aConteudo)
			G4W->&(aConteudo[nCampos,1]) := aConteudo[nCampos,2]
		Next nCampos
		G4W->G4W_MSBLQL := "1" //Bloqueia o registro
	G4W->(MsUnlock())
EndIf

Return lRet