#INCLUDE "AGRA010.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} AGRA010
Função Principal do programa, nela será chamado todos os recursos e
criado o objeto oBrowse
@author thiago.rover
@since 20/01/2017
@version P12
@type AGRA010()
/*/   
//-------------------------------------------------------------------
Function AGRA010()
	Local aArea   := GetArea() //Salva o ambiente ativo
	Local oBrowse := Nil

	//Instancia o objeto Browse, seta a tabela e seta a descrição
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias('NN3')
	oBrowse:SetDescription( STR0001 )

	//Definição da legenda
	oBrowse:AddLegend( "NN3_FECHAD=='N'", "GREEN", STR0008 )
	oBrowse:AddLegend( "NN3_FECHAD=='S'", "RED"  , STR0009 )

	//Ativa o Browse
	oBrowse:Activate()

	RestArea(aArea)
Return aArea

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Função Menu que contém as ações que o user tode tomar no sistema
@author thiago.rover
@since 20/01/2017
@version P12
@type MenuDef()
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	Local nx      := 0

	ADD OPTION aRotina TITLE STR0002  ACTION 'VIEWDEF.AGRA010' OPERATION 1 ACCESS 0 // Pesquisa
	ADD OPTION aRotina TITLE STR0003  ACTION 'VIEWDEF.AGRA010' OPERATION 2 ACCESS 0 // Visualizar
	ADD OPTION aRotina TITLE STR0004  ACTION 'VIEWDEF.AGRA010' OPERATION 3 ACCESS 0 // Incluir
	ADD OPTION aRotina TITLE STR0005  ACTION 'VIEWDEF.AGRA010' OPERATION 4 ACCESS 0 // Alterar
	ADD OPTION aRotina TITLE STR0006  ACTION 'VIEWDEF.AGRA010' OPERATION 5 ACCESS 0 // Excluir
	ADD OPTION aRotina TITLE STR0013  ACTION 'VIEWDEF.AGRA010' OPERATION 8 ACCESS 0 // Imprimir


	//Ponto de Entrada para ações relacionadas
	If ExistBlock('AGRA010P')
		aRetM := ExecBlock('AGRA010P', .F.,.F.)
		if Type("aRetM") == 'A'
			For nx := 1 To Len(aRetM)
				Aadd(aRotina,aRetM[nx])
			Next nx
		Endif
	Endif

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Função Modelo que contém regra de negócio
@author thiago.rover
@since 20/01/2017
@version undefined
@type ModelDef()
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

	//Cria a estrutura a ser usada no Modelo de Dados
	Local oStruNN4   := FWFormStruct( 1, 'NN4' ) // Variedade No Talhão
	Local oStruNN3   := FWFormStruct( 1, 'NN3' ) // Talhão (Tabela Pai)
	Local oModel 	 := MPFormModel():New( "AGRA010" , ,{|oModel| GravaDado(oModel)} , ,)

	//Instancia o modelo de dados
	oModel:SetDescription( STR0002 )

	//Adiciona estrutura de campos no modelo de dados
	oModel:AddFields( 'AGRA010_NN3', /*cOwner*/, oStruNN3 )
	oModel:SetDescription( "Cadastro de Talhão" )

	//Altera a obrigatoriedade do campo 
	oStruNN4:SetProperty( 'NN4_SAFRA'  , MODEL_FIELD_OBRIGAT , .F.)
	oStruNN4:SetProperty( 'NN4_FAZ'    , MODEL_FIELD_OBRIGAT , .F.)
	oStruNN4:SetProperty( 'NN4_TALHAO' , MODEL_FIELD_OBRIGAT , .F.)

	//Cria o grid e pega o modelo  
	oModel:AddGrid( "AGRA010_NN4", "AGRA010_NN3", oStruNN4, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, /*bLoad*/  )
	oModel:GetModel('AGRA010_NN4'):SetDescription('Variedades')

	//Atribui um relacionamento de Pai X Filho
	oModel:SetRelation( 'AGRA010_NN4', {{'NN4_FILIAL', 'xFilial("NN4")'},{ 'NN4_SAFRA', 'NN3_SAFRA' },{ 'NN4_FAZ', 'NN3_FAZ' }, { 'NN4_TALHAO', 'NN3_TALHAO' }}, NN4 ->(IndexKey( 1 ) ) )

	//Permite salvar os dados mesmo que apenas seja informado o cabeçalho
	oModel:GetModel( "AGRA010_NN4" ):SetOptional( .T. )

	//Seta Chave Primária
	oModel:SetPrimaryKey( {"NN3_FILIAL","NN3_SAFRA","NN3_FAZ","NN3_TALHAO"} )

Return oModel



//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Função visual que contém toda parte gráfica de exibição em tela
@author thiago.rover
@since 20/01/2017
@version undefined
@type ViewDef()
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oView       := Nil
	Local oModel      := FwLoadModel( "AGRA010" ) //Carrega o Modelo
	Local oStruNN4    := FwFormStruct( 2, "NN4",{|cCampo|!(Alltrim(cCampo) $ "NN4_SAFRA|NN4_FAZ|NN4_TALHAO|")}) //Oculta os campos no objeto oStruNN4 da estrutura 
	Local oStruNN3    := FwFormStruct( 2, "NN3" ) //Cria umn campo que fornece o objeto da estruturas 

	//Instância modelo de visualização
	oView := FwFormView():New()

	//Seta o modelo de dados
	oView:SetModel( oModel )

	//Adiciona os campos na estrutura do modelo de dados
	oView:AddField("AGRA010_NN3",oStruNN3, "AGRA010_NN3")

	//Adiciona ao view um formulário do tipo FWFormGrid
	oView:AddGrid( "AGRA010_NN4", oStruNN4, "AGRA010_NN4" )

	//Criar "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( "SUPERIOR", 50 )
	oView:CreateHorizontalBox( "INFERIOR", 50 )

	//Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView( "AGRA010_NN3", "SUPERIOR" )
	oView:SetOwnerView( "AGRA010_NN4" , "INFERIOR" )

	//Adiciona um campo para ser AutoIncremental em um FormGrid
	oView:AddIncrementField("AGRA010_NN4" , "NN4_ITEM" )

	//Cria um título para um formulário
	oView:EnableTitleView( "AGRA010_NN3" )
	oView:EnableTitleView( "AGRA010_NN4" )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} AGRA010VS
Função que valida o cabeçalho com a grid
@author thiago.rover
@since 01/02/2017
@version undefined
@type AGRA010VS()
/*/
//-------------------------------------------------------------------
Function AGRA010VS(oGridNN4)

	Local lRet      := .t.
	Local nX   		:= 0
	Local oModel    := FwModelActive() //Carrega o Modelo

	dbSelectArea('NNV')
	dbSetOrder(2)
	// Loop para pegar os campos da grid e compara com o cabeçalho
	For nX := 1 To oGridNN4:Length()

	 	lRet := .f.

		If dbSeek(xFilial('NNV')+oGridNN4:GetValue("NN4_CODVAR",nX))
			While !lRet .AND. !NNV->(Eof()) .AND. NNV->NNV_FILIAL == xFilial('NNV') .AND. NNV->NNV_CODIGO == oGridNN4:GetValue("NN4_CODVAR",nX)
			 	If AllTrim(FwFldGet("NN3_CODPRO")) == AllTrim(NNV->NNV_CODPRO) 
			 		lRet := .t.
			 	EndIf
				NNV->(dbSkip())
			End		
		EndIf

		If !lRet
			oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", STR0016 , STR0012, ,"","")
			Exit
		Endif

	Next nX

Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} GravaDado
Função que valida no momento do commit a soma das áreas dos hectares.
@author thiago.rover
@since 27/01/2017
@param oModel
@type GravaDado(oModel)
/*/
//-------------------------------------------------------------------
Static Function GravaDado(oModel)

	Local lRetorno   := .T.
	Local lRetorno2  := .T.
	Local lRet 		 := .T.
	Local nX         := 0
	Local nTotal     := 0
	Local oFieldNN3  := oModel:GetModel('AGRA010_NN3') //Pega o modelo da Grid
	Local oGridNN4   := oModel:GetModel('AGRA010_NN4') //Pega o modelo da Grid

	//Loop para pegar o valor através do Campo da grid 
    For nX := 1 to oGridNN4:Length() 

		If	!oGridNN4:IsDeleted() .And. !AGRA010VS(oGridNN4)
			oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", STR0016 , STR0015, ,"","")
			Return .F.

		Else
			lRetorno2 := .T.
		EndIF

		If	!oGridNN4:IsDeleted() .And. !Empty(oGridNN4:GetValue("NN4_HECTAR", nX)) 
			nTotal += oGridNN4:GetValue("NN4_HECTAR", nX) 
		Else
			oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", STR0016 , STR0015, , "", "")  
		Endif
		
	Next nX

	//Verificação se o valor da grid é diferente do cabeçalho
	If nTotal <> oFieldNN3:GetValue("NN3_HECTAR")
		lRetorno := .F.
	EndIf

	//If que valida e apresenta mensagem de erro
	If lRetorno <> lRetorno2 
		oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", STR0016 , STR0010, , "", "")
		Return .F.  
	EndIf

Return lRet