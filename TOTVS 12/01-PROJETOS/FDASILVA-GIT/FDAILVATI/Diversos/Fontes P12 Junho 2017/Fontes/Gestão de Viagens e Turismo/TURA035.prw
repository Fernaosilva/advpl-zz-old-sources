#INCLUDE "TURA035.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH"


//============================================================================================================
/*/{Protheus.doc} TURA035()

CADASTRO DE PARÂMETRO FISCAL E FINANCEIRO DE RECEITA - SIGATUR

@sample 	TURA035()
@return                             
@author  	Fanny Mieko Suzuki
@since   	25/06/2015
@version  	P12
@return	.T.
/*/
//============================================================================================================

Function TURA035()

Local oBrowse	:= Nil

		// CRIA O BROWSE
		oBrowse:= FWMBrowse():New()
		oBrowse:SetAlias('G6A')
		oBrowse:SetDescription(STR0001)  //"Parâmetro Fiscal e Financeiro de Receita"
		oBrowse:Activate()

Return .T.                   
  
  
//============================================================================================================
/*/{Protheus.doc} MENUDEF()

MENUDEF - CADASTRO DE PARÂMETRO FISCAL E FINANCEIRO DE RECEITA - SIGATUR

@sample 	TURA035()
@return                             
@author  	Fanny Mieko Suzuki
@since   	25/06/2015
@version  	P12
@return	aRotina
/*/
//============================================================================================================

Static Function MENUDEF()     

Local aRotina := {}
Local aArea   := GetArea()

		// ADICIONA MENU
		ADD OPTION aRotina TITLE STR0005  ACTION 'PesqBrw' 			OPERATION 1  ACCESS 0 // "Pesquisar"
		ADD OPTION aRotina TITLE STR0006  ACTION 'VIEWDEF.TURA035'	OPERATION 2  ACCESS 0 // "Visualizar"
		ADD OPTION aRotina TITLE STR0007  ACTION 'VIEWDEF.TURA035'	OPERATION 3  ACCESS 0 // "Incluir"
		ADD OPTION aRotina TITLE STR0008  ACTION 'VIEWDEF.TURA035'	OPERATION 4  ACCESS 0 // "Alterar"
		ADD OPTION aRotina TITLE STR0009  ACTION 'VIEWDEF.TURA035'	OPERATION 5  ACCESS 0 // "Excluir"
	
	RestArea(aArea)
	
Return(aRotina) 
 
//============================================================================================================
/*/{Protheus.doc} TURA035()

MODELDEF - CADASTRO DE PARÂMETRO FISCAL E FINANCEIRO DE RECEITA - SIGATUR

@sample 	TURA035()
@return                             
@author  	Fanny Mieko Suzuki
@since   	25/06/2015
@version  	P12
@return	oModel
/*/
//============================================================================================================

Static Function MODELDEF()

// CRIA ESTRUTURA DO OBJETO
Local oModel      := Nil
Local oStructG6A  := Nil
Local oStructG6B  := Nil
Local auMovStatus := {}

	// MONTA A ESTRUTURA DO FORMULÁRIO COM BASE NO DICIONÁRIO DE DADOS
	oStructG6A := FWFormStruct(1,"G6A",/*bAvalCampo*/,/*lViewUsado*/)
	oStructG6B := FWFormStruct(1,"G6B",/*bAvalCampo*/,/*lViewUsado*/)
		
	// CRIA OBJETO DO MODELO DE DADOS
	oModel:= MPFormModel():New('TURA035',,,/*CANCEL*/,/*CANCEL*/)
	                                          
	// ADICIONA AO MODELO ESTRUTURA DE FORMULÁRIO DE EDIÇÃO POR CAMPOS
	oModel:AddFields('G6AMASTER',/*cOwner*/,oStructG6A,/*Criptog()*/,{|oModel|TR035PrCmt(oModel:GetModel( 'G6AMASTER' ))},/*bCarga*/)
	
	// ADICIONA AO MODELO ESTRUTURA DE FORMULÁRIO DE EDIÇÃO DE GRID
	oModel:AddGrid( 'G6BDETAIL', 'G6AMASTER', oStructG6B, /*bLinePre*/,{|oModel|TR035VlLine(oModel)},/*bPosValidacao*/ , /*BLoad*/ )
	
	// DEFINE A INSERÇÃO DE UM ITEM NO GRID
	oModel:GetModel( 'G6BDETAIL' ):SetOptional( .T. )
	
	// FAZ RELACIONAMENTO ENTRE COMPONENTES DO MODEL
	oModel:SetRelation( 'G6BDETAIL', { { 'G6B_FILIAL', 'xFilial("G6B")' }, { 'G6B_CODIGO', 'G6A_CODIGO' } }, G6B->( IndexKey( 1 ) ) )// G6B_FILIAL+G6B_CODIGO+G6B_ITEM
	
	// ADICIONA A DESCRIÇÃO DO MODELO DE DADOS
	oModel:SetDescription(STR0002) // "Parâmetro Fiscal e Financeiro de Receita - Item"
	
	// Define a inserção de um item no grid como 
	oModel:GetModel( 'G6BDETAIL' ):SetOptional( .F. )
	
	
	// ADICIONA A DESCRIÇÃO DO COMPONENTE DO MODELO DE DADOS
	oModel:GetModel( 'G6AMASTER' ):SetDescription( STR0001 ) // "Parâmetro Fiscal e Financeiro de Receita"
	oModel:GetModel( 'G6BDETAIL' ):SetDescription( STR0002 ) // "Parâmetro Fiscal e Financeiro de Receita - Item"
	
	// ALTERA PROPRIEDADE DO CAMPO PARA NÃO OBRIGATÓRIO
	oStructG6B:SetProperty( 'G6B_CODIGO' ,	MODEL_FIELD_OBRIGAT,.F.)
	
	// INCLUI VALIDAÇÃO NO CAMPO
	oStructG6B:SetProperty( 'G6B_ALQIMP' ,	MODEL_FIELD_VALID,{|oModel| At035Valida(oModel)})
			
	oModel:GetModel("G6BDETAIL"):SetUniqueLine({"G6B_CODIGO","G6B_ITEM"})
	
	
Return(oModel)


//============================================================================================================
/*/{Protheus.doc} VIEWDEF()

CADASTRO DE PARÂMETRO FISCAL E FINANCEIRO DE RECEITA - SIGATUR

@sample 	TURA035()
@return                             
@author  	Fanny Mieko Suzuki
@since   	25/06/2015
@version  	P12
@return	oView
/*/
//============================================================================================================

Static Function VIEWDEF()

Local oView  		:= Nil
Local oModel  	:= FWLoadModel("TURA035")
Local oStructG6A 	:= Nil
Local oStructG6B 	:= Nil
Local aButtons  	:= {}
Local aUsrBut   	:= {} 
Local nX			:= 0

		
	// CRIA OBJETO DE MODELO DE DADOS BASEADO NA MODELDEF
	oStructG6A 	:= FWFormStruct(2,'G6A')
	oStructG6B 	:= FWFormStruct(2,'G6B')
	
	// REMOVE CAMPOS DO FIELD
	oStructG6B:RemoveField("G6B_CODIGO")
		
	// CRIA OBJETO DA VIEW
	oView:= FWFormView():New()
	
	// DEFINE QUAL MODELO DE DADOS SERÁ UTILIZADO
	oView:SetModel(oModel)
	
	// ADICIONA VIEW DE CONTROLE DO TIPO FORMFIELDS
	oView:AddField('VIEW_G6A', oStructG6A,'G6AMASTER')
	
	// ADICIONA VIEW DE CONTROLE DO TIPO FORMGRID
	oView:AddGrid('VIEW_G6B', oStructG6B, 'G6BDETAIL' )
	
	// CRIA BOX HORIZONTAL
	oView:CreateHorizontalBox( 'SUPERIOR', 40 )
	oView:CreateHorizontalBox( 'INFERIOR', 60 )
	
	// AUTO INCREMENTA OS VALORES DO ITEM E DO NIVEL
	oView:AddIncrementField( 'G6BDETAIL', 'G6B_ITEM' )
	
	// RELACIONA O ID DA VIEW COM BOX DE EXIBIÇÃO
	oView:SetOwnerView( 'VIEW_G6A', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_G6B', 'INFERIOR' )

	
Return oView

//============================================================================================================
/*/{Protheus.doc} TR035PrCmt(oG6AMASTER)

VALIDA SE FOI SELECIONADO ALGUM SEGMENTO PARA ESTE GRUPO  DE PRODUTO

@sample 	TR035PrCmt()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	18/06/2015
@version  	P12
@return 	lRet
/*/
//============================================================================================================

Static Function TR035PrCmt(oG6AMASTER)

Local nOperation	:= 0
Local lLazer		:= ""
Local lCorpor		:= ""
Local lEvento		:= ""
Local cValid 		:= ""
Local lRet 		:= .T.
Local cQuery		:= ""
Local cAliasG6A	:= GetNextAlias()
Local aAreaG6A 	:= GetArea()
Local cCodigo		:= ""
Local cCdClas		:= ""

// VERIFICAR QUAL O TIPO DE OPERAÇÃO ESTA SENDO REALIZADA
nOperation 	:= oG6AMASTER:GetOperation()

cCorpor 	:= IIF(FwFldGet("G6A_CORP"),"T","F")
cEvento 	:= IIF(FwFldGet("G6A_EVENTO"),"T","F")
cLazer 	:= IIF(FwFldGet("G6A_LAZER"),"T","F")
cCodigo	:= FwFldGet("G6A_CODIGO")
cCdClas	:= FwFldGet("G6A_CDCLAS")

// VERIFICA SE É INCLUSÃO OU ALTERAÇÃO?
IF nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 

	// VALIDA SE NENHUM SEGMENTO FOI SELECIONADO PARA ESTA ENTIDADE
	IF cCorpor == "F" .AND. cEvento == "F" .AND. cLazer == "F"
		Help( "TR035PrCmt", 1, STR0003, , STR0010, 1, 0) // "Atenção" - "É necessário selecionar pelo menos um segmento para este Grupo de Produto."
		lRet:= .F.
	// VERIFICA SE JÁ EXISTE ALGUM REGISTRO QUE UTILIZE ESTA CLASSE E QUE TENHA O MESMO SEGMENTO SELECIONADO
	ELSE
		dbSelectArea("G6A")
		G6A->(dbSetOrder(1))
		cQuery  := "SELECT G6A_CODIGO, G6A_CDCLAS, G6A_CORP, G6A_EVENTO, G6A_LAZER "
		cQuery  += " FROM " + RetSqlName( 'G6A' )
		cQuery  += " WHERE D_E_L_E_T_ = ' ' "  
		cQuery  += " And G6A_FILIAL ='" + FWXFILIAL("G6A")+ "' "   
		cQuery  += " And G6A_CODIGO <> '" + cCodigo + "' "  
		cQuery  += " And G6A_CDCLAS = '" + cCdClas + "' "  
		cQuery  += " AND (G6A_CORP = '" + cCorpor + "' " 
		cQuery  += " Or G6A_EVENTO = '" + cEvento + "' " 
		cQuery  += " Or G6A_LAZER = '" + cLazer + "') " 
			
		dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),cAliasG6A, .F., .T.)
		dbSelectArea(cAliasG6A)
		
		IF (cAliasG6A)->(!Eof())
 			Help( "TR035PrCmt", 1, STR0003, , STR0011, 1, 0) // "Atenção" - "Não é possível ter dois registros com a mesma Classe / Segmento selecionados."
			lRet  := .F.
		ENDIF   
		RestArea(aAreaG6A) 
	ENDIF
ENDIF



	
Return lRet


//============================================================================================================
/*/{Protheus.doc} TR035VlLine(oG6BDETAIL)

VALIDA SE TIPO DE FORNECEDOR = AMBOS E NÃO DEIXA INCLUIR OUTRO GRUPO DE PRODUTO IGUAL

@sample 	TR035VlLine()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	18/06/2015
@version  	P12
@return 	lRet
/*/
//============================================================================================================

Static Function TR035VlLine(oModel)

Local lRet 		:= .T.
Local cCodigo		:= ""
Local cCodgrp		:= ""
Local cTpforn		:= ""
Local cItem		:= ""
Local nX			:= 0
Local nOperation	:= 0
Local oMdlDet		:= oModel

// VERIFICAR QUAL O TIPO DE OPERAÇÃO ESTA SENDO REALIZADA
nOperation 	:= oMdlDet:GetOperation()

cCodigo 	:= FwFldGet("G6A_CODIGO")
cCodgrp 	:= FwFldGet("G6B_CODGRP")
cTpforn 	:= FwFldGet("G6B_TPFORN")
cItem		:= FwFldGet("G6B_ITEM")

// VERIFICA SE É INCLUSÃO OU ALTERAÇÃO?
IF nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 

	FOR nX := 1 To oMdlDet:Length()
		oMdlDet:GoLine(nX)
		// VERIFICA SE NÃO É DELETADO
		IF !oMdlDet:IsDeleted()
			IF cTpforn == "3" .AND.(AllTrim(oMdlDet:GetValue("G6B_CODGRP"))) == cCodgrp .AND. (AllTrim(oMdlDet:GetValue("G6B_ITEM"))) <> cItem
				Help( "TR035VlLine", 1, STR0003, , STR0013, 1, 0) // "Atenção" - "Não é possível inserir este Grupo de Produto como AMBOS, pois já existe este Grupo de Produto cadastrado!"
				lRet:= .F.
				EXIT	
			ELSE// SE ITENS FOREM = 	
				IF (AllTrim(oMdlDet:GetValue("G6B_CODGRP"))) == cCodgrp .AND. (AllTrim(oMdlDet:GetValue("G6B_TPFORN"))) == "3" .AND. (AllTrim(oMdlDet:GetValue("G6B_ITEM"))) <> cItem
					Help( "TR035VlLine", 1, STR0003, , STR0012, 1, 0) // "Atenção" - "Já existe este Grupo de Produto, aonde o Tipo de Fornecedor esta cadastrado como AMBOS!"
					lRet:= .F.
					EXIT	
				ELSEIF (AllTrim(oMdlDet:GetValue("G6B_CODGRP"))) == cCodgrp .AND. (AllTrim(oMdlDet:GetValue("G6B_TPFORN"))) == cTpforn .AND. (AllTrim(oMdlDet:GetValue("G6B_ITEM"))) <> cItem
					Help( "TR035VlLine", 1, STR0003, , STR0013, 1, 0) // "Atenção" - "Já existe este Grupo de Produto cadastrado!"
					lRet:= .F.
					EXIT	
				ENDIF
				
			ENDIF	
			
		ENDIF	
		
	NEXT nX	
	
ENDIF		
			
	
Return lRet


//============================================================================================================
/*/{Protheus.doc} At035Valida(oMdl)

VALIDA DE VALOR DA ALIQUOTA É POSITIVO E MENOR QUE 100

@sample 	A035ValSeg()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	18/06/2015
@version  	P12
@return 	lRet
/*/
//============================================================================================================


Static Function At035Valida(oMdl)
Local lRet := .T.

IF !(oMdl:GetValue('G6B_ALQIMP') >= 0 .AND. oMdl:GetValue('G6B_ALQIMP') <= 100)
	lRet := .F.
ENDIF

RETURN lRet
