#INCLUDE 'TOTVS.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "OGA490.CH"

Static __oBrowCom 	:= Nil		//Other Browser - Tabela Temporária
Static __lBrowAct	:= .F.		//Auxiliar Other Browser
Static __cTabPen	:= ''		//Tabela Temporária
Static __aCpsBrow	:= {}		//Array criar campos Other Browser

/*{Protheus.doc} OGA490
Cadastro de Fórmula para Cálculo de Componentes

@author 	ana.olegini
@since 		13/03/2017
@version 	1.0
*/
Function OGA490()
	Local oMBrowse := Nil

	//-- Proteção de Código
	If .Not. TableInDic('N74') .OR. .Not. TableInDic('N75')
		MsgNextRel() //-- É necessário a atualização do sistema para a expedição mais recente
		Return()
	Endif

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "N74" )
	oMBrowse:SetDescription( STR0001 )	//'Cadastro de Fórmula para Cálculo de Componentes'
	oMBrowse:DisableDetails()
	oMBrowse:SetMenuDef('OGA490')
	oMBrowse:Activate()
Return()

/*{Protheus.doc} MenuDef
Define as operações quer serão realizadas pela aplicação

@author 	ana.olegini
@since 		13/03/2017
@version 	1.0
@return 	aRotina , array contendo as operações
*/
Static Function MenuDef()
	Local aRotina 	:= {}

	aAdd( aRotina, { STR0002 	, "PesqBrw"        	, 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0003	, "ViewDef.OGA490"	, 0, 2, 0, .T. } ) //"Visualizar"
	aAdd( aRotina, { STR0004	, "ViewDef.OGA490"	, 0, 3, 0, .T. } ) //"Incluir"
	aAdd( aRotina, { STR0005	, "ViewDef.OGA490"	, 0, 4, 0, .T. } ) //"Alterar"
	aAdd( aRotina, { STR0006	, "ViewDef.OGA490"	, 0, 5, 0, .T. } ) //"Excluir"
Return( aRotina )

/*{Protheus.doc} ModelDef
Define a regra de negócios

@author 	ana.olegini
@since 		13/03/2017
@version 	1.0
@return 	oModel , objeto do modelo com regras
*/
Static Function ModelDef()
	Local oStruN74 		:= FWFormStruct( 1, "N74" )
	Local oStruN75 		:= FWFormStruct( 1, "N75" )
	Local oModel 		:= MPFormModel():New( "OGA490", /*<bPre >*/, /*<bPos >*/, /*<bGrava >*/, /*<bCancel >*/ )

	//*Remove Campos do Modelo
	oStruN75:RemoveField( "N75_CODCOM" )

	oModel:SetDescription( STR0007 )	//"Dados Componente Resultado"
	oModel:AddFields( 'OGA490_N74', Nil, oStruN74,/*<bPre >*/,/*< bPost >*/,/*< bLoad >*/)
	oModel:GetModel( 'OGA490_N74' ):SetDescription( STR0007 )	//"Dados Componente Resultado"
	oModel:SetPrimaryKey( {"N74_FILIAL", "N74_CODCOM"} )

	oModel:AddGrid( "OGA490_N75", "OGA490_N74", oStruN75, /*{|oModel, nLine ,cAction,cField, xVrNovo,xVrAnt| OGA490LPRE(oModel, nLine, cAction, cField, xVrNovo,xVrAnt) } */ /*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bLinePost*/,/*bLoad*/)
	oModel:GetModel( "OGA490_N75" ):SetDescription( STR0008 )	//"Componentes para Cálculo"
	oModel:GetModel( "OGA490_N75" ):SetOptional( .t. )
	oModel:GetModel( "OGA490_N75" ):SetUniqueLine({"N75_CODCOP"})

	oModel:SetRelation( "OGA490_N75", { { "N75_FILIAL", "xFilial( 'N75' )" }, { "N75_CODCOM", "N74_CODCOM" } }, N75->( IndexKey( 1 ) ) )

Return oModel

/*{Protheus.doc} ViewDef
Define como o será a interface e portanto como o usuário interage com o modelo de dados

@author 	ana.olegini
@since 		13/03/2017
@version 	1.0
@return 	oView , objeto da interface
*/
Static Function ViewDef()
	Local oStruN74	:= FWFormStruct( 2, 'N74' )
	Local oStruN75	:= FWFormStruct( 2, 'N75' )
	Local oModel  	:= FWLoadModel( 'OGA490' )
	Local oView   	:= FWFormView():New()

	//*Remove Campos da Tela
	oStruN75:RemoveField( "N75_CODCOM" )

	// Define qual Modelo de dados será utilizado
	oView:SetModel( oModel )

	// Declarando Objetos da Parte Superior
	oView:AddField( 'OGA490_N74', oStruN74, 'OGA490_N74' )
	oView:AddGrid(  'OGA490_N75', oStruN75, 'OGA490_N75' , /*uParam4 */, /*< bGotFocus >*/)

	oView:AddIncrementField( "OGA490_N75", "N75_ITEM" )

	// Criar um box horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'SUPERIOR', 15 )
	oView:CreateHorizontalBox( 'INFERIOR', 85 )

	// Dividir o box inferior em outros 2 verticais
	oView:CreateVerticalBox( 'INFERIORD', 100, 'INFERIOR'  )

	// Dividir o box da esquerda em outros 2 horizontais
	oView:CreateHorizontalBox( 'LADO_DINF', 85, 'INFERIORD' )	//Direito Inferior

	oView:SetOwnerView( "OGA490_N74" , "SUPERIOR" )
	oView:SetOwnerView( "OGA490_N75" , "LADO_DINF" )

	oView:EnableTitleView( "OGA490_N74" )
	oView:EnableTitleView( "OGA490_N75" )

	oView:SetCloseOnOk( {||.t.} )
Return oView


/*{Protheus.doc} OGA490TEL
Função Tela Temporaria - Other Object

@author 	ana.olegini
@since 		13/03/2017
@version 	1.0
@param 		oPanel, objeto, (Objeto do Paineil da tela principal)
@param 		oObj, 	objeto, (Objeto para controle da view)
*/
Static Function OGA490TEL( oPanel, oObj )
	Local aColumns		:= {}
	Local oView 		:= oObj:oControl

    //------------------------------------------------------------------
    //*** ARRAY PRINCIPAL COM OS CAMPOS PARA A TELA DE PENDENCIAS E TRB
    //********* REALIZAR MANUTENÇÕES AQUI
    //------------------------------------------------------------------
                    /*__aCpsBrow[1]  __aCpsBrow[2]  __aCpsBrow[3]             __aCpsBrow[4]             __aCpsBrow[5] 			   __aCpsBrow[6]*/
	__aCpsBrow := { {"Item"			, "ITEM"		, TamSX3( "N75_ITEM" )[3]	, TamSX3( "N75_ITEM" )[1]	, TamSX3( "N75_ITEM" )[2]	, PesqPict("NK7","N75_ITEM") 	},;
				    {"Componente"	, "COMPONENTE"	, TamSX3( "NK7_CODCOM" )[3]	, TamSX3( "NK7_CODCOM" )[1]	, TamSX3( "NK7_CODCOM" )[2]	, PesqPict("NK7","NK7_CODCOM") 	},;
				    {"Operação"		, "OPERACAO"   	, TamSX3( "N75_OPERAC" )[3] , TamSX3( "N75_OPERAC" )[1]	, TamSX3( "N75_OPERAC" )[2]	, PesqPict("N75","N75_OPERAC") 	},;
				    {"Estrutura"	, "ESTRUTURA"  	, "C" 						, 35 						, 0 						, "@!"  						} }

	// Montando a coluna para tela
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData({||ESTRUTURA})				//--Coluna da Temporaria
	aColumns[Len(aColumns)]:SetTitle(__aCpsBrow[4][1]) 			//--Titulo da Coluna
	aColumns[Len(aColumns)]:SetSize(__aCpsBrow[4][4])			//--Tamanho do Campo
	aColumns[Len(aColumns)]:SetDecimal(__aCpsBrow[4][5])		//--Tamanho do Decimal
	aColumns[Len(aColumns)]:SetPicture(__aCpsBrow[4][6])		//--Picture
	aColumns[Len(aColumns)]:SetAlign(CONTROL_ALIGN_LEFT)		//--Define alinhamento

	__cTabPen := OGA490TAB() 	// Cria a tabela temporaria com os campos informando no array "__aCpsBrow"
    OGA490REG() 				// Carrega a tabela temporaria caso possua informações gravadas

    __oBrowCom := FWMBrowse():New()											//--Fornece um objeto do tipo grid que permite a exibição de dados do tipo array, texto, tabela e query.
    __oBrowCom:SetAlias(__cTabPen)   										//--Indica o alias da tabela que será utilizada no Browse
	__oBrowCom:SetColumns(aColumns)											//--Indica os campos que serão adicionados as colunas do Browse.
    __oBrowCom:SetDescription(STR0009)	//'Detalhes da Fórmula' 			//--Indica a descrição do Browse
	__oBrowCom:SetDataQuery(.F.)											//--Indica se a tabela é de formato Query
	__oBrowCom:SetDataArray(.F.)											//--Indica se a tabela é de formato Array
	__oBrowCom:SetDataTable(.T.)											//--Indica se a tabela é de formato Alias
	__oBrowCom:SetAmbiente(.F.)												//--Indica se habilita a utilização da funcionalidade Walk-Thru no Browse
	__oBrowCom:SetWalkThru(.F.)												//--Indica se habilita a utilização da funcionalidade Walk-Thru no Browse
    __oBrowCom:SetMenuDef('') 												//--Indica o programa que será utilizado para a carga do menu funcional
    __oBrowCom:SetOwner(oPanel)	    										//--Indica o container para criação do Browse
	__oBrowCom:DisableDetail()												//--Desabilita os detalhes do Browse
	__oBrowCom:DisableConfig()												//--Desabilita a utilização das configurações do Browse
	__oBrowCom:DisableFilter()												//--Desabilita a utilização do filtro do Browse
	__oBrowCom:DisableReport()												//--Desabilita  a utilização da impressao do Browse
	__oBrowCom:Activate()													//--Método de ativação da classe
	__lBrowAct := .T.														//--Controle da ativação da classe

Return()

/*{Protheus.doc} OGA490LPRE
Função para enviar a tela de estrutura - temporaria

@author 	ana.olegini
@since 		13/03/2017
@version 	1.0
@param 		oModel, 	objeto, 	(objeto do Modelo de dados)
@param 		nLine, 		numérico, 	(linha posicionada)
@param 		cAction, 	character, 	(ação da linha posicionada)
@param 		cField, 	character, 	(campo da linha posicionada)
@param 		xVrNovo, 	variável, 	(valor novo quando alteração)
@param 		xVrAnt, 	variável, 	(valor anterior quando alteração)
@return 	lRetorno, 	lógico,		(retorna se verdadeiro .T. ou se falso .F.)
*/
Static Function OGA490LPRE(oModel, nLine, cAction, cField,xVrNovo,xVrAnt)
	Local oModel	:= FwModelActive()
	Local oModelN75	:= oModel:GetModel("OGA490_N75")
	Local nLinha 	:= oModelN75:GetLine()
	Local lGrava 	:= .F.
	Local lRetorno	:= .T.
	Local nX		:= 0

	// 1 Se ação for uma alteração
	If cAction == 'SETVALUE' .AND. lRetorno
		// 2 Se o campo Operação não for vazio
		If .NOT. Empty(FWFldGet("N75_OPERAC"))
			// 3 Se o campo for o código do componente
			If cField == 'N75_CODCOP' .AND. lRetorno
				// 4 Verifica na temporaria se valor anterior existe - para alteração
				If (__cTabPen)->(DbSeek(oModelN75:GetValue("N75_ITEM")+xVrAnt))
					// 5 Se componente for igual ao valor anterior
					If (__cTabPen)->COMPONENTE == xVrAnt
						cDescr := Posicione("NK7",1,xFilial("NK7")+xVrNovo,"NK7_DESCRI")
						// 6 Verifica qual o tipo de operação
						If oModelN75:GetValue("N75_OPERAC") == '1'
							cSimb:= " + "
						ElseIf oModelN75:GetValue("N75_OPERAC") == '2'
							cSimb:= " - "
						ElseIf oModelN75:GetValue("N75_OPERAC") == '3'
							cSimb:= " / "
						ElseIf oModelN75:GetValue("N75_OPERAC") == '4'
							cSimb:= " * "
						EndIf	//Fim - 6

						// Atualiza a temporaria com o valor novo de componente
						RecLock((__cTabPen),.F.)
							(__cTabPen)->COMPONENTE	:= xVrNovo
							(__cTabPen)->ESTRUTURA	:= Alltrim(cDescr)+" ("+cSimb+")"
						MsUnlock()
						__oBrowCom:Refresh(.T.)
					EndIf	//Fim - 5
				Else
					// Se não encontrou valor anterior na tabela temporaria
					lGrava := .T.
				EndIf	//Fim - 4
			// Se o campo for a operação
			ElseIf cField == 'N75_OPERAC' .AND. lRetorno
				// 7 Verifica na tabela temporaria se existe o código do componente
				If (__cTabPen)->(DbSeek(oModelN75:GetValue("N75_ITEM")+oModelN75:GetValue("N75_CODCOP")))
					// 8 Se operação for igual ao valor anterior
					If(__cTabPen)->OPERACAO == xVrAnt
						cDescr := Posicione("NK7",1,xFilial("NK7")+oModelN75:GetValue("N75_CODCOP"),"NK7_DESCRI")
						// 9 Verifica qual o tipo de operação novo
						If xVrNovo == '1'
							cSimb:= " + "
						ElseIf xVrNovo == '2'
							cSimb:= " - "
						ElseIf xVrNovo == '3'
							cSimb:= " / "
						ElseIf xVrNovo == '4'
							cSimb:= " * "
						EndIf //Fim - 9

						// Atualiza a temporaria com o valor novo de operação
						RecLock((__cTabPen),.F.)
							(__cTabPen)->OPERACAO	:= xVrNovo
							(__cTabPen)->ESTRUTURA	:= Alltrim(cDescr)+" ("+cSimb+")"
						MsUnlock()
						__oBrowCom:Refresh(.T.)
					EndIf	//Fim - 8
				Else
					// Se não encontrou valor anterior na tabela temporaria
					lGrava := .T.
				EndIf	//Fim - 7
			EndIf	//Fim - 3

			// 10 Se não for alteração - irá gravar um novo
			If lGrava
				cDescr := Posicione("NK7",1,xFilial("NK7")+FWFldGet("N75_CODCOP"),"NK7_DESCRI")
				// 11 Verifica qual o tipo de operação
				If FWFldGet("N75_OPERAC") == '1'
					cSimb:= " + "
				ElseIf FWFldGet("N75_OPERAC") == '2'
					cSimb:= " - "
				ElseIf FWFldGet("N75_OPERAC") == '3'
					cSimb:= " / "
				ElseIf FWFldGet("N75_OPERAC") == '4'
					cSimb:= " * "
				EndIf	//Fim - 11

				// Grava na tabela temporaria
				RecLock((__cTabPen),.T.)
					(__cTabPen)->ITEM		:= FWFldGet("N75_ITEM")
					(__cTabPen)->COMPONENTE	:= FWFldGet("N75_CODCOP")
					(__cTabPen)->OPERACAO	:= FWFldGet("N75_OPERAC")
					(__cTabPen)->ESTRUTURA	:= Alltrim(cDescr)+" ("+cSimb+")"
				MsUnlock()
				__oBrowCom:Refresh(.T.)
			EndIf	//Fim - 10
		EndIf //Fim - 2
	// 1 Se a ação for exclusao	- EXCLUSAO DE LINHA
	ElseIf cAction == "DELETE" .AND. lRetorno
		// 12 Verifica na temporaria se existe
		If (__cTabPen)->(DbSeek(oModelN75:GetValue("N75_ITEM")+oModelN75:GetValue("N75_CODCOP")))
			// Exclui da temporaria
			RecLock((__cTabPen),.F.)
				DbDelete()
			MsUnlock()
			__oBrowCom:Refresh(.T.)
		EndIf	//Fim - 12
	// 1 Se a ação for refaz exclusao - EXCLUSAO DE LINHA
	ElseIf cAction == "UNDELETE" .AND. lRetorno
		cDescr := Posicione("NK7",1,xFilial("NK7")+FWFldGet("N75_CODCOP"),"NK7_DESCRI")
		// 13 Verifica qual o tipo de operação
		If FWFldGet("N75_OPERAC") == '1'
			cSimb:= " + "
		ElseIf FWFldGet("N75_OPERAC") == '2'
			cSimb:= " - "
		ElseIf FWFldGet("N75_OPERAC") == '3'
			cSimb:= " / "
		ElseIf FWFldGet("N75_OPERAC") == '4'
			cSimb:= " * "
		EndIf	//Fim - 13

		// Grava na temporaria
		RecLock((__cTabPen),.T.)
			(__cTabPen)->ITEM		:= oModelN75:GetValue("N75_ITEM")
			(__cTabPen)->COMPONENTE	:= oModelN75:GetValue("N75_CODCOP")
			(__cTabPen)->OPERACAO	:= oModelN75:GetValue("N75_OPERAC")
			(__cTabPen)->ESTRUTURA	:= Alltrim(cDescr)+" ("+cSimb+")"
		MsUnlock()
		__oBrowCom:Refresh(.T.)
	EndIf	//Fim - 1
Return lRetorno

/*{Protheus.doc} OGA490TAB
Função para realizar a criação da tabela temporária

@author 	ana.olegini
@since 		16/08/2016
@version 	1.0
@return 	cTabela 	- Caracter	- Retorna a tabela criada
*/
Function OGA490TAB()
    Local nCont 	:= 0
    Local cTabela	:= ''
	Local aStrTab 	:= {}	//Estrutura da tabela
	Local oArqTemp	:= Nil	//Objeto retorno da tabela

    //-- Busca no __aCpsBrow as propriedades para criar as colunas
    For nCont := 1 to Len(__aCpsBrow)
        aADD(aStrTab,{__aCpsBrow[nCont][2], __aCpsBrow[nCont][3], __aCpsBrow[nCont][4], __aCpsBrow[nCont][5] })
    Next nCont
   	//-- Tabela temporaria de pendencias
   	cTabela  := GetNextAlias()
   	//-- A função AGRCRTPTB está no fonte AGRUTIL01 - Funções Genericas
    oArqTemp := AGRCRTPTB(cTabela, {aStrTab, {{"","ITEM","COMPONENTE"}}})
Return cTabela

/*{Protheus.doc} OGA490REG
Função para realizar a busca de informações para a tabela temporaria

@author 	ana.olegini
@since 		16/08/2016
@version 	1.0
@return 	lRetorno 	- logico	- Retorna verdadeiro .T. ou falso .F.
*/
Function OGA490REG()
	Local lRetorno 	:= .T.
	Local oModel	:= FwModelActive()
	Local nOperation:= oModel:GetOperation()

	// 1 Se operação for diferente de INSERÇÂO
	If  nOperation <> MODEL_OPERATION_INSERT
		DbSelectArea("N75")
		DbSetOrder(1)
		// 2 Se existir na tabela N75
		If DbSeek(xFilial('N75')+N74->N74_CODCOM)
			// Enquanto Filial e Código de Componente for igual.
			While .NOT. N75->(Eof()) .AND. N75->N75_FILIAL == xFilial('N75') .AND. N75->N75_CODCOM == N74->N74_CODCOM
				//Busca descrição para montar estrutura da formula
				cDescr := Posicione("NK7",1,xFilial("NK7")+N75->N75_CODCOP,"NK7_DESCRI")
				If N75->N75_OPERAC == '1'
					cSimb:= " + "
				ElseIf N75->N75_OPERAC == '2'
					cSimb:= " - "
				ElseIf N75->N75_OPERAC == '3'
					cSimb:= " / "
				ElseIf N75->N75_OPERAC == '4'
					cSimb:= " * "
				EndIf
				// Grava na tabela temporaria
				RecLock((__cTabPen),.T.)
					(__cTabPen)->ITEM		:= N75->N75_ITEM
					(__cTabPen)->COMPONENTE	:= N75->N75_CODCOP
					(__cTabPen)->OPERACAO	:= N75->N75_OPERAC
					(__cTabPen)->ESTRUTURA	:= Alltrim(cDescr)+" ("+cSimb+")"
				MsUnlock()
				//Pula registro
				N75->(dbSkip())
			EndDo
		EndIf	//Fim - 2
	EndIf	//Fim - 1
Return(lRetorno)

/*{Protheus.doc} OGA490VLD
Função para realizar a validação de componentes tipo resultado.
Validação nos CAMPOS N74_CODCOM e N75_CODCOP [X3_VALID]

@author 	ana.olegini
@since 		16/08/2016
@version 	1.0
@param 		nOp			- numerico	- Informa qual o tipo de operação 1=CAMPO N74_CODCOM e 2=CAMPO=N75_CODCOP
@return 	lRetorno 	- logico	- Retorna verdadeiro .T. ou falso .F.
*/
Function OGA490VLD(nOp)
	Local lRetorno	:= .T.
	Local oModel	:= FwModelActive()
	Local oModelN74	:= oModel:GetModel("OGA490_N74")
	Local oModelN75	:= oModel:GetModel("OGA490_N75")

	// Se opção for 1=CAMPO N74_CODCOM
	If nOp == 1
		// Verifica se o campo de calculo é diferente de Resultado
		If Posicione("NK7",1,xFilial("NK7")+oModelN74:GetValue("N74_CODCOM"),"NK7_CALCUL") <> "R"
			lRetorno := .F.
			oModel:GetModel():SetErrorMessage(oModelN74:GetId(), , oModelN74:GetId(), "", "", STR0010, STR0011, "", "")	//"Componente informado não é do tipo de cálculo Resultado.""Favor informar um componente do tipo de cálculo Resultado."
		Else
			lRetorno := .T.
		EndIf
	ElseIf nOp == 2
		// Verifica se o campo de calculo é igual de Resultado
		If Posicione("NK7",1,xFilial("NK7")+oModelN75:GetValue("N75_CODCOP"),"NK7_CALCUL") == "R"
			lRetorno := .F.
			oModel:GetModel():SetErrorMessage(oModelN75:GetId(), , oModelN75:GetId(), "", "", STR0012, STR0013, "", "")	//"Componente informado é do tipo de cálculo Resultado.""Favor informar um componente diferente do tipo de cálculo Resultado."
		Else
			lRetorno := .T.
		EndIf
	EndIf
Return lRetorno