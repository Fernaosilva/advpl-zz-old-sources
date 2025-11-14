#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FWBROWSE.CH'
#INCLUDE 'TECA800.CH'

//------------------------------------------------------------------------------
/*/{Protheus.doc} TECA800
	Visualizar dos registros de movimentação dos equipamentos
@sample 	TECA800() 
@since		06/09/2013       
@version	P11.90
@param  	cFilter, caracter, conteúdo padrão para filtro dos dados no browse
/*/
//------------------------------------------------------------------------------
Function TECA800( cFilter )

Local oBrwLocacao := FwMBrowse():New()

DEFAULT cFilter := ""

oBrwLocacao:SetAlias( 'TEW' )
oBrwLocacao:SetMenudef( "TECA800" )
oBrwLocacao:SetDescription( OEmToAnsi( STR0001 ) ) // "Movimentos dos Equipamentos de Locação"
If !Empty( cFilter )
	oBrwLocacao:SetFilterDefault( cFilter )
EndIf

//----------------------------------------
//	Adicionando filtros padrões

	oBrwLocacao:AddFilter( STR0002, "TEW->TEW_DTSEPA == CTOD('')" ) // 'Equipamentos não separados'
	oBrwLocacao:AddFilter( STR0003, "TEW->TEW_DTSEPA <> CTOD('') .And. TEW->TEW_DTRINI == CTOD('')" ) // 'Equipamentos separados'
	oBrwLocacao:AddFilter( STR0004, "TEW->TEW_DTRINI <> CTOD('') .And. TEW->TEW_DTRFIM == CTOD('')" )  // 'Equipamentos alocados'
	oBrwLocacao:AddFilter( STR0005, "TEW->TEW_DTRFIM <> CTOD('')" ) // 'Equipamentos devolvidos'
	oBrwLocacao:AddFilter( STR0006, "!Empty(TEW->TEW_NUMOS) .And. TEW->TEW_FECHOS == CTOD('')" ) // 'Equipamentos em manutenção'
	oBrwLocacao:AddFilter( STR0007, "TEW->TEW_MOTIVO <> ' '" )  // 'Locações com intervenção'
	oBrwLocacao:AddFilter( STR0008, "TEW->TEW_DTRFIM == CTOD('') .And. TEW->TEW_MOTIVO <> ' '" ) // 'Locações com intervenção e não devolvidas'
	oBrwLocacao:AddFilter( STR0009, "TEW->TEW_DTRFIM <> CTOD('') .And. TEW->TEW_MOTIVO <> ' '" ) // 'Locações com intervenção e devolvidas '
	oBrwLocacao:AddFilter( STR0010, "!Empty(TEW->TEW_CODKIT)" ) // 'Kits locados'
	oBrwLocacao:AddFilter( STR0011, "TEW->TEW_MOTIVO == '1'" )  // 'Locações substituídas'
	oBrwLocacao:AddFilter( STR0012, "TEW->TEW_MOTIVO == '2'" )  // 'Locações canceladas'

//----------------------------------------

oBrwLocacao:AddLegend( "TEW->TEW_DTSEPA == CTOD('')",;
	"RED", STR0036  )  // "Equipamento não separado"
oBrwLocacao:AddLegend( "TEW->TEW_DTSEPA <> CTOD('') .And. TEW->TEW_DTRINI == CTOD('')",;
	"PINK", STR0037  )  // "Separado"
oBrwLocacao:AddLegend( "TEW->TEW_DTRINI <> CTOD('') .And. TEW->TEW_DTRFIM == CTOD('')",;
	"GREEN", STR0038  )  // "Alocado"
oBrwLocacao:AddLegend( "TEW->TEW_MOTIVO==' ' .And. ( ( TEW->TEW_DTRFIM <> CTOD('') .And. Empty(TEW->TEW_NUMOS) ) .Or. ";
		+ " (TEW->TEW_DTRFIM <> CTOD('') .And. !Empty(TEW->TEW_NUMOS) .And. TEW->TEW_FECHOS <> CTOD('')) )",;
	"BLACK", STR0039  )  // "Devolvido"
oBrwLocacao:AddLegend( "TEW->TEW_DTRFIM <> CTOD('') .And. !Empty(TEW->TEW_NUMOS) .And. TEW->TEW_FECHOS == CTOD('')",;
	"ORANGE", STR0040  )  // "Devolvido e Em manutenção"

oBrwLocacao:AddLegend( "TEW->TEW_MOTIVO=='1' .And. TEW->TEW_DTRFIM == CTOD('')",;
	"WHITE", STR0041  )  // "Substituído e Não devolvido"
oBrwLocacao:AddLegend( "TEW->TEW_MOTIVO=='2' .And. TEW->TEW_DTRFIM == CTOD('')",;
	"BROWN", STR0042  )  // "Cancelado e Não devolvido"
oBrwLocacao:AddLegend( "TEW->TEW_MOTIVO=='1' .And. TEW->TEW_DTRFIM <> CTOD('')",;
	"BLUE", STR0043  )  // "Substituído e Devolvido"
oBrwLocacao:AddLegend( "TEW->TEW_MOTIVO=='2' .And. TEW->TEW_DTRFIM <> CTOD('')",;
	"YELLOW", STR0044  )  // "Cancelado e Devolvido"
	
oBrwLocacao:DisableDetails()
oBrwLocacao:Activate()

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
	Rotina para construção do menu
@sample 	Menudef() 
@since		06/09/2013       
@version 	P11.90
@return 	aMenu, ARRAY, lista de opções disponíveis para usuário x rotina
/*/
//------------------------------------------------------------------------------
Static Function Menudef()

Local aMenu := {}

Local aInterv  := {	{ STR0013, "At801Subs", 0, 4, 0, Nil} ,; // 'Substituição'	
						{ STR0014, "At802Canc", 0, 4, 0, Nil} }  // 'Cancelamento'

aAdd(aMenu,{ STR0015 , 'PesqBrw'       , 0 , 1, 0, .T. } ) // 'Pesquisar'
aAdd(aMenu,{ STR0016 , 'VIEWDEF.TECA800', 0 , 2, 0, .T. } ) // 'Visualizar'
aAdd(aMenu,{ STR0017 , aInterv         , 0 , 4, 0, .F. } ) // 'Intervenção'

Return aMenu

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@since 06/09/2013
@version P11.90
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oModel
Local oStr1:= FWFormStruct(1,'TEW')

oModel := MPFormModel():New('TECA800')
oModel:SetDescription(STR0018) // 'Movimentação Equipamentos'
oModel:AddFields('MOVIM',,oStr1)
oModel:GetModel('MOVIM'):SetDescription(STR0018)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@since 06/09/2013
@version P11.90
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView  := Nil
Local oModel := ModelDef()
Local oStr2  := FWFormStruct(2, 'TEW')

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('view_movi' , oStr2,'MOVIM' )
oView:CreateHorizontalBox( 'VIEW', 100)
oView:SetOwnerView('view_movi','VIEW')
oView:EnableTitleView('view_movi', STR0018 )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} Ta800Start
	Gera o movimento inicial com os dados de proposta e produto para 
a quantidade daquele item de locação

@sample 	Ta800Start()

@since  	06/09/2013
@version 	P11.90
@param  	ExpC, CHAR, conteúdo do erro identificado (par. Referência)
@param  	ExpC, CHAR, Codigo da prosposta para pesquisa na tabela TFI
/*/
//-------------------------------------------------------------------
Function At800Start( cMsgErro, cCodOrcSer )

Local lRet        := .T.
Local oMdlLocacao := Nil
Local nX         := 1

Local lProdKit     := .F.
Local nContKit     := 1
Local cSeqKit      := ""

Local cTabQry      := GetNextAlias()
Local aSave        := GetArea()
Local aSaveTFJ     := TFJ->( GetArea() )
Local aSaveTFL     := TFL->( GetArea() )
Local aSaveTFI     := TFI->( GetArea() )

Local nTamSX8      := GetSx8Len()

DEFAULT cMsgErro   := ""
DEFAULT cCodOrcSer := ""

// Possibilidade de evitar antes de chamar a rotina para criação dos movimentos
If !Empty( cCodOrcSer )
	TFJ->( DbSetOrder( 1 ) ) // TFJ_FILIAL+TFJ_CODIGO
	lRet := TFJ->( DbSeek( xFilial("TFJ")+cCodOrcSer ) )
Else
	lRet := .F.
	cMsgErro := STR0019 // 'Orçamento de Serviços não encontrado'
EndIf

// ---------------------------------------------------------------------------------
//   Faz a iteração pelos registros da TFI considerando a quantidade inserida para 
// cada item e verificando se o produto corresponde a Kit para Locação
// Caso seja kit, irá iterar na tabela TEZ e gerar os movimentos conforme a quantidade
// informada para a composição do kit... ficando assim
// Exemplo.: 
//      Supondo o kit 1 = 1 qtd do Prod 10, 3 qtd do Prod 11
//      TFI - PROD 1 - qtd. 3 :: 
//          3 movimentos do PROD 1
//      TFI - KIT 1 - qtd. 2 :: 
//          1 movimento  do PROD 10 - KIT 1 - SEQ 001 >> Representa o primeiro item do KIT 1 elemento
//          3 movimentos do PROD 11 - KIT 1 - SEQ 001
//          1 movimento  do PROD 10 - KIT 1 - SEQ 002 >> Representa o segundo item do KIT 1 elemento 
//          3 movimentos do PROD 11 - KIT 1 - SEQ 002 
If lRet
	
	BeginSql Alias cTabQry
	
		SELECT 
			TFJ.TFJ_CODIGO, TFI.TFI_COD, TFI.TFI_PRODUT, TFI.TFI_QTDVEN
		FROM
			%Table:TFJ% TFJ
			
			INNER JOIN %Table:TFL% TFL ON TFL.TFL_FILIAL = %xFilial:TFL% AND TFL.TFL_CODPAI = %exp:cCodOrcSer% AND TFL.%NotDel%
			INNER JOIN %Table:TFI% TFI ON TFI.TFI_FILIAL = %xFilial:TFI% AND TFI.TFI_CODPAI = TFL.TFL_CODIGO AND TFI.%NotDel%
		WHERE
			TFJ.%NotDel% AND TFJ.TFJ_FILIAL = %xFilial:TFJ% 
			 AND TFJ.TFJ_CODIGO = %exp:cCodOrcSer% AND
			 	NOT EXISTS ( SELECT TEW_EX.TEW_CODEQU 
			 		FROM %Table:TEW% TEW_EX
			 		WHERE TEW_EX.%NotDel% AND TEW_EX.TEW_ORCSER = %exp:cCodOrcSer% AND TEW_EX.TEW_CODEQU = TFI.TFI_COD )
		
	EndSql
	
	If !(cTabQry)->( EOF() )
	
		Begin Transaction
		
		oMdlLocacao := FwLoadModel("TECA800")
		
		DbSelectArea("TEZ")
		DbSelectArea("TFI")
		DbSelectArea("TFJ")
		TEZ->( DbSetOrder( 1 ) )
		TFI->(DbSetOrder(1) )
		TFJ->(DbSetOrder(1) )		
	
		// Avalia se ainda é a proposta para geração do início dos movimentos de equipamentos
		While lRet .And. (cTabQry)->( !EOF() )
	
			lProdKit := .F.
			nX := 1
			nContKit := 0
			
			If TEZ->( DbSeek( xFilial("TEZ")+(cTabQry)->TFI_PRODUT ) )
				lProdKit := .T.
				cSeqKit := GeraSeqKit() // usa índice da sequência de kit
			EndIf
			
			// Gera o número de movimentos conforme a quantidade de itens da proposta
			While lRet .And. nX <= (cTabQry)->TFI_QTDVEN
				
				oMdlLocacao:SetOperation( MODEL_OPERATION_INSERT )
				lRet := oMdlLocacao:Activate()
				
				lRet := lRet .And. oMdlLocacao:SetValue( "MOVIM", "TEW_CODEQU", (cTabQry)->TFI_COD )
				lRet := lRet .And. oMdlLocacao:SetValue( "MOVIM", "TEW_ORCSER", (cTabQry)->TFJ_CODIGO )
				
				// usa os dados do KIT para realizar a geração dos movimentos
				If lProdKit
					lRet := lRet .And. oMdlLocacao:SetValue( "MOVIM", "TEW_PRODUT", TEZ->TEZ_ITPROD )
					lRet := lRet .And. oMdlLocacao:SetValue( "MOVIM", "TEW_CODKIT", TEZ->TEZ_PRODUT )
					lRet := lRet .And. oMdlLocacao:SetValue( "MOVIM", "TEW_KITSEQ", cSeqKit )
					
					// passa para o próximo item do KIT
					nContKit++
					If nContKit >= TEZ->TEZ_ITQTDE
						TEZ->( DbSkip() )
						nContKit := 0   //zera a contagem de itens do Kit
						
						// verifica se acabou os itens que compõem o kit
						If !( TEZ->TEZ_PRODUT == (cTabQry)->TFI_PRODUT )
							nX++
							
							//   reposiciona no primeiro item do kit de locação quando tiver mais 
							// que 1 equipamento locado
							If lProdKit
								TEZ->( DbSeek( xFilial("TEZ")+(cTabQry)->TFI_PRODUT ) )
								cSeqKit := GeraSeqKit()  // gera outro código para a sequência
							EndIf
							
						EndIf
						
					EndIf
				Else
					// adiciona o produto normalmente quando nao é KIT
					lRet := lRet .And. oMdlLocacao:SetValue( "MOVIM", "TEW_PRODUT", (cTabQry)->TFI_PRODUT )
					nX++
				EndIf
				
				lRet := lRet .And. oMdlLocacao:VldData() .And. oMdlLocacao:CommitData()
				
				If !lRet
									
					cMsgErro += IdErrorMvc( oMdlLocacao )
				
				EndIf
				
				oMdlLocacao:DeActivate()
				
			End
			
			(cTabQry)->( DbSkip() )
			
		End
		
		oMdlLocacao:Destroy()
		
		(cTabQry)->( DbCloseArea() )
		
		If !lRet
			DisarmTransaction()
			
			While GetSx8Len() > nTamSX8
				RollbackSx8()
			End
		Else
			While GetSx8Len() > nTamSX8
				ConfirmSX8()
			End
		EndIf
		
		End Transaction
		
	EndIf
EndIf


RestArea( aSaveTFI )
RestArea( aSaveTFL )
RestArea( aSaveTFJ )
RestArea( aSave )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} At800AtuMov
	Realiza a atualização dos dados conforme os campos e conteúdos 
passados no array.

@sample 	At800AtuMov()

@since  	21/10/2013
@version 	P11.90
@param  	ExpC, CHAR, conteúdo do erro identificado (Referência)
@param  	ExpA, ARRAY, lista com os campos e conteúdos a serem inseridos no movimetno
		POSICAO 1 = Id dos Campos
		POSICAO 2 = Conteúdo dos Campos
@param  	ExpC, CHAR, conteúdo para seek na tabela TEW
/*/
//-------------------------------------------------------------------
Function At800AtuMov( cCaptErro, aDadosIns, cChaveSeek )

Local lRet         := .T.

Local oObjMov      := Nil
Local nPos         := 0

DEFAULT cCaptErro   := ''
DEFAULT aDadosIns   := {}
DEFAULT cChaveSeek  := ''

If !Empty(cChaveSeek) .And. ValType(cChaveSeek)=='C'
	lRet := TFJ->( DbSeek( cChaveSeek ) )
	cCaptErro := STR0021 + cChaveSeek // 'Registro não encontrado com a chave informada: '
EndIf

If lRet

	oObjMov := FwLoadModel('TECA800')
	oObjMov:SetOperation( MODEL_OPERATION_UPDATE )
	
	lRet := oObjMov:Activate()
	
	If lRet
	
		For nPos := 1 To Len( aDadosIns )
		
			lRet := lRet .And. oObjMov:SetValue('MOVIM', aDadosIns[nPos,1], aDadosIns[nPos,2] )
			
			If !lRet
				cCaptErro := IdErrorMvc( oObjMov )
				Exit
			EndIf
			
		Next nPos
		
		If !( oObjMov:VldData() .And. oObjMov:CommitData() )
			lRet     := .F.
			cCaptErro := IdErrorMvc( oObjMov )
		EndIf
		
	Else
	
		cCaptErro := IdErrorMvc( oObjMov )
	
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} IdErrorMvc
	Função para captura do erro gerado dentro do MVC

@sample 	IdErrorMvc()

@since  	21/10/2013
@version 	P11.90
@param  	ExpO, OBJECT, Objeto principal do MVC em que o erro aconteceu
/*/
//-------------------------------------------------------------------
Static Function IdErrorMvc( oObj )

Local xAux := oObj:GetErrorMessage()

Local cMsgErro := ;
			STR0022 + '[' + ConvAllToChar( xAux[MODEL_MSGERR_IDFIELDERR] ) + ']' + ; // " Id do campo de erro: "
			STR0023 + '[' + ConvAllToChar( xAux[MODEL_MSGERR_MESSAGE] ) + ']' + ;  // " Mensagem do erro:    "
			STR0024 + '[' + ConvAllToChar( xAux[MODEL_MSGERR_SOLUCTION] ) + ']' + ;  // " Mensagem da solução: "
			STR0025 + '[' + ConvAllToChar( xAux[MODEL_MSGERR_VALUE]  ) + ']'  // " Valor atribuido:     "

Return cMsgErro

//-------------------------------------------------------------------
/*/{Protheus.doc} ConvAllToChar
	Converte um dado em String

@sample 	ConvAllToChar()

@since  	25/10/2013
@version 	P11.90
@param  	ExpX, SEM TIPO DEFINIDO, Valor a ser convertido
@return  	ExpC, Char, valor convertido em string
/*/
//-------------------------------------------------------------------
Static Function ConvAllToChar( xValue )

If ValType(xValue) == 'U'
	xValue := 'Nil'
ElseIf ValType(xValue) == 'D'
	xValue := DtoC( xValue )
ElseIf ValType(xValue) == 'L' .Or. ValType(xValue) == 'N'
	xValue := cValToChar( xValue )
EndIf 

Return xValue

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraSeqKit
	Função para captura do erro gerado dentro do MVC

@sample 	GeraSeqKit()

@since  	22/10/2013
@version 	P11.90

@return 	ExpC, Char, Código sequencial para os kits
/*/
//-------------------------------------------------------------------
Static Function GeraSeqKit()

Local cCod := ''

Local aSave := GetArea()
Local aSaveTEW := TEW->( GetArea() )

Local cAliasQry := GetNextAlias()

BeginSql Alias cAliasQry

	SELECT 
		MAX( TEW.TEW_KITSEQ ) TEW_KITSEQ
	FROM 
		%Table:TEW% TEW
	WHERE 
		TEW.TEW_FILIAL = %xFilial:TEW% AND TEW.%NotDel% 

EndSql

If (cAliasQry)->(!EOF()) .And. !Empty((cAliasQry)->TEW_KITSEQ)
	cCod := Soma1((cAliasQry)->TEW_KITSEQ )
Else
	cCod := StrZero( 1, TamSx3('TEW_KITSEQ')[1] )
EndIf

(cAliasQry)->( DbCloseArea() )

RestArea( aSaveTEW )
RestArea( aSave )

Return cCod

//-------------------------------------------------------------------
/*/{Protheus.doc} At800AtNFSai
	Atualiza os dados da nota de saída

@sample 	At800AtNFSai()

@since  	28/10/2013
@version 	P11.90
/*/
//-------------------------------------------------------------------
Function At800AtNFSai(  )

Local aDados := {}

Local aSave  := GetArea()
Local aSaveF2  := SF2->( GetArea() )
Local aSaveD2  := SD2->( GetArea() )
Local lSeek    := .F.

DbSelectArea('TEW')
TEW->( DbSetOrder( 4 ) ) //TEW_FILIAL+TEW_NUMPED+TEW_ITEMPV

SD2->( DbSetOrder( 3 ) ) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_ITEM
lSeek := SD2->( DbSeek( SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA) ) )

//----------------------------------------------
// Itera sobre os itens gerados para a NF
While lSeek .And. SD2->(!EOF()) .And. SD2->D2_FILIAL == SF2->F2_FILIAL .And. SD2->D2_DOC==SF2->F2_DOC .And. SD2->D2_SERIE == SF2->F2_SERIE .And. ; 
		SD2->D2_CLIENTE == SF2->F2_CLIENTE .And. SD2->D2_LOJA == SF2->F2_LOJA

	If TEW->( DbSeek( xFilial('TEW')+SD2->(D2_PEDIDO+D2_ITEMPV) ) )
		
		aAdd( aDados, { 'TEW_NFSAI' , SD2->D2_DOC } )
		aAdd( aDados, { 'TEW_SERSAI', SD2->D2_SERIE } )
		aAdd( aDados, { 'TEW_ITSAI' , SD2->D2_ITEM } )
		aAdd( aDados, { 'TEW_DTRINI', SD2->D2_EMISSAO } )
		
		If At800AtuMov( , aDados )
			At800Status( , { { 'AA3_STATUS' , '01' } } ) // atualiza o status da base de atendimento :: "Equipamento em Cliente"
		EndIf
		
		aSize( aDados, 0 )
		aDados := {}
	EndIf
	
	SD2->( DbSkip() )
End

RestArea( aSaveD2 )
RestArea( aSaveF2 )
RestArea( aSave )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} At800ExNFSai
	Atualiza os dados da nota de saída quando é realizada a exclusão
dela no sistema

@sample 	At800ExNFSai()

@since  	28/10/2013
@version 	P11.90
/*/
//-------------------------------------------------------------------
Function At800ExNFSai()

Local aDados := {}
Local aSave  := GetArea()
Local aSaveD2  := SD2->( GetArea() )

DbSelectArea('TEW')
TEW->( DbSetOrder( 5 ) ) //TEW_FILIAL+TEW_NFSAI+TEW_SERSAI_TEW_ITSAI

//----------------------------------------------
// Itera sobre os itens gerados para a NF
If TEW->( DbSeek( xFilial('TEW')+SD2->(D2_DOC+D2_SERIE+D2_ITEM) ) )
	
	aAdd( aDados, { 'TEW_NFSAI' , Space( Len( SD2->D2_DOC ) ) } )
	aAdd( aDados, { 'TEW_SERSAI', Space( Len( SD2->D2_SERIE ) ) } )
	aAdd( aDados, { 'TEW_ITSAI' , Space( Len( SD2->D2_ITEM ) ) } )
	aAdd( aDados, { 'TEW_DTRINI', CtoD('') } )
	
	If At800AtuMov( , aDados )
		At800Status( , { { 'AA3_STATUS' , '07' } } ) // atualiza o status da base de atendimento :: "Equipamento Separado"
	EndIf
End

RestArea( aSaveD2 )
RestArea( aSave )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} At800ItNf
	validação dos campos de Item das Notas Fiscais

@sample 	At800ItNf()

@since  	28/10/2013
@version 	P11.90
@param  	lSaida, Logico, indica se é a validação de nf de saida ou entrada
@return 	lRet, Logico, define se permite ou não a inclusão/alteração de conteúdo no campo 
/*/
//-------------------------------------------------------------------
Function At800ItNf( lSaida )

Local lRet       := .T.
Local cCodCliente := ''
Local cCodLoja    := ''

Local aArea       := GetArea()
Local aAreaTmp    := {}

If lSaida
	aAreaTmp := SD2->( GetArea() )
	
	If !Empty( FWFLDGET("TEW_ITSAI") )
	
		If At820CliLoj( @cCodCliente, @cCodLoja, FwFldGet('TEW_CODEQU') )
		// ORDEM 3 = D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
			lRet := ExistCpo('SD2', FwFldGet('TEW_NFSAI')+FwFldGet('TEW_SERSAI')+cCodCliente+cCodLoja+FwFldGet('TEW_PRODUT')+FwFldGet('TEW_ITSAI'),3)
		Else
			lRet := .F.
			Help(,,'AT800Item',,STR0026,1,0) // 'Cliente e loja não identificados no orçamento dde serviços'
		EndIf
		
	EndIf
	
	RestArea( aAreaTmp )
Else
	aAreaTmp := SD1->( GetArea() )
	
	If !Empty( FWFLDGET("TEW_ITENT") )
	
		If At820CliLoj( @cCodCliente, @cCodLoja, FwFldGet('TEW_CODEQU') )
		// ORDEM 1 = D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
			lRet := ExistCpo('SD1', FwFldGet('TEW_NFENT')+FwFldGet('TEW_SERENT')+cCodCliente+cCodLoja+FwFldGet('TEW_PRODUT')+FwFldGet('TEW_ITENT'),1)
		Else
			lRet := .F.
			Help(,,'AT800Item',,STR0027,1,0)  // 'Cliente e loja não identificados no orçamento dde serviços'
		EndIf
		
	EndIf
	
	RestArea( aAreaTmp )
EndIf


RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} At800AtNFEnt
	Realiza a atualizaçao dos movimentos vinculado à NF de devolução

@since  	29/10/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Function At800AtNFEnt( lExclusao )

Local lSeek     := .F.
Local aDados    := {}
Local cNotaDoc  := ''
Local cNotaSer  := ''
Local cNotaIte  := ''
Local xAux      := {}
Local aTEWRecnos := {}
Local nX        := 0
Local aSave     := GetArea()
Local aSaveSD1  := SD1->( GetArea() )

Local lOk       := .T.
Local cDetErro   := ''
Local cCodClient := ''
Local cLojClient := ''

DbSelectArea('TEW')

DbSelectArea('AA3')
AA3->( DbSetOrder( 6 ) ) 

If !lExclusao

	TEW->( DbSetOrder( 5 ) ) //TEW_FILIAL+TEW_NFSAI+TEW_SERSAI_TEW_ITSAI
	
	SD1->( DbSetOrder( 1 ) ) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	
	lSeek := SD1->( DbSeek( SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA) ) )
	
	While lSeek .And. SD1->( !EOF() ) .And. SF1->F1_FILIAL == SD1->D1_FILIAL .And. ;
			SF1->F1_DOC == SD1->D1_DOC .And. SF1->F1_SERIE == SD1->D1_SERIE .And. ;
			SF1->F1_FORNECE == SD1->D1_FORNECE .And. SF1->F1_LOJA == SD1->D1_LOJA
		
		cNotaDoc := SD1->D1_NFORI
		cNotaSer := SD1->D1_SERIORI
		cNotaIte := SD1->D1_ITEMORI
		
		If TEW->( DbSeek( xFilial('TEW')+cNotaDoc+cNotaSer+cNotaIte ) )
			
			aAdd( aDados, { 'TEW_NFENT'  , SD1->D1_DOC } )
			aAdd( aDados, { 'TEW_SERENT' , SD1->D1_SERIE } )
			aAdd( aDados, { 'TEW_ITENT'  , SD1->D1_ITEM } )
			aAdd( aDados, { 'TEW_DTRFIM' , SD1->D1_EMISSAO } )
			
			//-----------------------------------------------------------------
			// Atualiza o movimento de locação e o status da base de atendimento
			lOk := At800AtuMov( @cDetErro, aDados )
			
			If lOk
				aSize( aDados, 0 )
				aDados := {}
				
				AA3->( DbSetOrder( 6 ) ) // AA3_FILIAL+AA3_NUMSER
				AA3->( DbSeek( xFilial('AA3')+TEW->TEW_BAATD ) )
				
				// somente atualiza a base de atendimento e gera OS quando status igual a Manutenção ou Em Cliente
				If AA3->AA3_STATUS $ '03-01'  
					// -----------------------------------------------------------------
					//  Caso equipamento esteja configurado para receber manutenção preventiva
					// atualiza somente o status
					// quando não configurado, limpa os demais dados (cliente/loja,local,etc)
					If AA3->AA3_MANPRE == '1'
						
						aAdd( xAux, { 'AA3_STATUS', '03' } )  // Status = "Equipamento em Manutenção"
						lOk := At800Status( @cDetErro, xAux )
						//-------------------------------------------------
						//  Rotina para a geração de Ordem de Serviço
						If lOk
							lOk := At800AtuOs( , .F. /*Exclusão?*/)
						EndIf
						
					Else
						aAdd( xAux, { 'AA3_STATUS', '02' } )  // Status = "Equipamento em Estoque"
						aAdd( xAux, { 'AA3_CODCLI', Space( Len( AA3->AA3_CODCLI ) ) } )
						aAdd( xAux, { 'AA3_LOJA'  , Space( Len( AA3->AA3_LOJA ) ) } )
						aAdd( xAux, { 'AA3_INALOC', CTOD('') } )
						aAdd( xAux, { 'AA3_FIALOC', CTOD('') } )
						aAdd( xAux, { 'AA3_CODLOC', Space( Len( AA3->AA3_CODLOC ) ) } )
						
						lOk := At800Status( @cDetErro, xAux )
					EndIf
				
				EndIf
				
				aSize( xAux, 0)
				xAux := {} 
			EndIf
			
			aSize( aDados, 0 )
			aDados := {}
			
		EndIf
		
		SD1->( DbSkip() )  
	End
Else

	TEW->( DbSetOrder( 6 ) ) //TEW_FILIAL+TEW_NFENT+TEW_SERENT+TEW_ITENT
	
	cNotaDoc := SF1->F1_DOC
	cNotaSer := SF1->F1_SERIE
	
	lSeek := TEW->( DbSeek( xFilial('TEW')+cNotaDoc+cNotaSer ) )
	
	While lSeek .And. TEW->( !EOF() ) .And. TEW->TEW_NFENT == cNotaDoc .And. TEW->TEW_SERENT == cNotaSer
		aAdd( aTEWRecnos , TEW->( Recno() ) )
		TEW->( DbSkip() )
	End

	For nX := 1 To Len( aTEWRecnos ) 
		
		TEW->( DbGoTo( aTEWRecnos[nX] ) )
		
		aAdd( aDados, { 'TEW_NFENT'  , Space( Len( cNotaDoc ) ) } )
		aAdd( aDados, { 'TEW_SERENT' , Space( Len( cNotaSer ) ) } )
		aAdd( aDados, { 'TEW_ITENT'  , Space( Len( SD1->D1_ITEM ) ) } )
		aAdd( aDados, { 'TEW_DTRFIM' , CtoD('') } )
		
		lOk := At800AtuMov( @cDetErro, aDados )
		
		aSize( xAux, 0 )
		xAux := {}

		AA3->( DbSeek( xFilial('AA3')+TEW->TEW_BAATD ) )

		// Somente reverte o status da base de atendimento, quando estive em Manutenção ou Estoque
		If AA3->AA3_STATUS $ '03#02' 
			//--------------------------------------------------------
			//  Refaz todas as atualizações que foram feitas com a inclusão da devolução
			If AA3->AA3_MANPRE == '1'
				
				// quando tem manutenção preventiva a única alteração é o status
				aAdd( xAux, { 'AA3_STATUS', '01' } )  // Status = "Equipamento em Cliente"
				lOk := At800Status( @cDetErro, xAux )
				//-------------------------------------------------
				//  Rotina para a geração de Ordem de Serviço
				If lOk
					lOk := At800AtuOs( @cDetErro, .T. /*Exclusão?-Sim*/ )
				EndIf
				
				aSize( xAux, 0 )
				xAux := {}
				
			Else
			
				// quando NÃO tem manutenção preventiva é necessário reverter
				//    - Status
				//    - Cliente
				//    - Loja
				//    - Local
				//    - Dt Início e Fim
				aAdd( xAux, { 'AA3_STATUS', '01' } )  // Status = "Equipamento em Cliente"
				
				// Captura os dados de cliente e posiciona nas tabelas superiores ao item de locação
				If At820CliLoj( @cCodClient, @clojClient, TEW->TEW_CODEQU )  
					aAdd( xAux, { 'AA3_CODCLI', cCodClient } )
					aAdd( xAux, { 'AA3_LOJA'  , clojClient } )
					aAdd( xAux, { 'AA3_CODLOC', TFI->TFI_LOCAL } )
					aAdd( xAux, { 'AA3_INALOC', TFI->TFI_PERINI } )
					aAdd( xAux, { 'AA3_FIALOC', TFI->TFI_PERFIM } )
				EndIf
				
				lOk := At800Status( @cDetErro, xAux )
				
				aSize( xAux, 0 )
				xAux := {}
				
			EndIf
		
		aSize( aDados, 0 )
		aDados := {}
		
		EndIf
	Next nX

EndIf

If !lOk
	Help(,,'AT800NFE',, STR0028 + CRLF + ; // 'Não foi possível realizar a atualização completa dos itens de locação inserção da nota será cancelada'
				STR0029 + CRLF + ;  // 'Detalhes: '
				cDetErro, 1,0)
	DisarmTransaction()
EndIf

RestArea( aSaveSD1 )
RestArea( aSave )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} At800Status
	Atualiza os dados da base de atendimento conforme os dados recebidos
por parâmetro
	
@sample 	At800Status()
@since  	29/10/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Function At800Status( cErro, aInfsGrv, cSeekAA3 )

Local lStatus     := .F.
Local nZ         := 0

Default cErro    := ''
Default aInfsGrv := {}
Default cSeekAA3 := xFilial('AA3')+TEW->TEW_BAATD

DbSelectArea('AA3')
AA3->( DbSetOrder( 6 ) ) // AA3_FILIAL+AA3_NUMSER

If AA3->( DbSeek( cSeekAA3 ) )

	Reclock('AA3', .F. )
		For nZ := 1 To Len( aInfsGrv )
			AA3->&(aInfsGrv[nZ,1]) := aInfsGrv[nZ,2]
		Next nZ
	AA3->( MsUnlock() )
	
	lStatus := .T.
	
Else
	cErro := STR0030 // 'Número de Série não encontrado'
EndIf

Return lStatus

//-------------------------------------------------------------------
/*/{Protheus.doc} At800AtuOs
	Realiza a criação/exclusão da Os de Manutenção preventiva para os equipamentos 
que precisam
	
@sample 	At800AtuOs( @cErro )
@since  	29/10/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Static Function At800AtuOs( cErro, lExclui )

Local lStatus     := .T.

Local aCabOs      := {}
Local aItensOs    := {}
Local xAux        := {}

Local cCliOs      := ''
Local cLojOs      := ''

Local cOcorPad := SuperGetMv('MV_GSLOCOC', , '')

Local nOper       := 3
Local cCodOs      := ''

Default cErro := ''
Default lExclui := .F.

Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

If ( lStatus := (!Empty( cOcorPad ) .And. At820CliLoj( @cCliOs, @cLojOs, TEW->TEW_CODEQU ) ) )  // preenche cliente/loja e posiciona dados da TFJ e TFL
	
	If lExclui
		nOper := 5
		
		DbSelectArea('AB6')
		AB6->( DbSetOrder( 1 ) ) // AB6_FILIAL+AB6_NUMOS
		
		DbSelectArea('AB7')
		AB7->( DbSetOrder( 1 ) )  // AB7_FILIAL+AB7_NUMOS+AB7_ITEM
		
		If AB6->( DbSeek( xFilial('AB6')+TEW->TEW_NUMOS ) ) .And. AB7->( DbSeek( xFilial('AB7')+TEW->(TEW_NUMOS+TEW_ITEMOS) ) )
		
			aAdd( aCabOs, {'AB6_FILIAL', AB6->AB6_FILIAL, Nil } )
			aAdd( aCabOs, {'AB6_NUMOS' , AB6->AB6_NUMOS , Nil } )
			aAdd( aCabOs, {'AB6_CODCLI', AB6->AB6_CODCLI, Nil } )
			aAdd( aCabOs, {'AB6_LOJA'  , AB6->AB6_LOJA  , Nil } )
			aAdd( aCabOs, {'AB6_EMISSA', AB6->AB6_EMISSA, Nil } )
			aAdd( aCabOs, {'AB6_CONPAG', AB6->AB6_CONPAG, Nil } )
			
			While AB7->( !EOF() ) .And. AB7->AB7_NUMOS == AB6->AB6_NUMOS
			
				aAdd( xAux, {'AB7_FILIAL' , AB7->AB7_FILIAL , Nil } )
				aAdd( xAux, {'AB7_NUMOS'  , AB7->AB7_NUMOS  , Nil } )
				aAdd( xAux, {'AB7_ITEM'   , AB7->AB7_ITEM   , Nil } )
				aAdd( xAux, {'AB7_TIPO'   , AB7->AB7_TIPO   , Nil } )
				aAdd( xAux, {'AB7_CODPRO' , AB7->AB7_CODPRO , Nil } )
				aAdd( xAux, {'AB7_NUMSER' , AB7->AB7_NUMSER , Nil } )
				aAdd( xAux, {'AB7_CODPRB' , AB7->AB7_CODPRB , Nil } )
				
				aAdd( aItensOs, aClone( xAux ) )
				aSize( xAux, 0 )
				xAux := {}
				
				AB7->( DbSkip() )
			End
		
		EndIf
		
	Else
		aAdd( aCabOs, {'AB6_CODCLI', cCliOs, Nil})
		aAdd( aCabOs, {'AB6_LOJA'  , cLojOs, Nil})
		aAdd( aCabOs, {'AB6_EMISSA', dDataBase, Nil})
		aAdd( aCabOs, {'AB6_CONPAG', TFJ->TFJ_CONDPG, Nil})
		
		aAdd( xAux, {'AB7_ITEM'   , StrZero(1,2), Nil } )
		aAdd( xAux, {'AB7_TIPO'   , '1', Nil } ) // Tipo = O.S.
		aAdd( xAux, {'AB7_CODPRO' , AA3->AA3_CODPRO, Nil } )
		aAdd( xAux, {'AB7_NUMSER' , AA3->AA3_NUMSER, Nil } )
		aAdd( xAux, {'AB7_CODPRB' , cOcorPad, Nil } )
		
		aAdd( aItensOs, aClone( xAux ) )
		aSize( xAux, 0 )
		xAux := {} 
	EndIf
	
	// dispara a execauto e captura o código da Os
	If Len(aCabOs) == 0 .And. Len(aItensOs) == 0 .And. !lExclui
		lStatus := .F.
		cErro   := STR0035 // 'Dados para exclusão da OS não identificados'
	EndIf
	
	If lStatus
		
		TECA450( NIL, aCabOs, aItensOs, NIL, nOper, @cCodOs )	
	
		If lMsErroAuto
			lStatus := .F.
			aEval( GetAutoGrLog(), {|x| cErro+= ConvAllToChar( x ) + CRLF } )
		Else
	
			If nOper == 5
				//-------------------------------------------------
				//  Remove a OS do registro de movimentação do Equipamento
				aAdd( xAux, { 'TEW_NUMOS'  , Space( TamSX3('AB6_NUMOS')[1] ) } )
				aAdd( xAux, { 'TEW_ITEMOS' , Space( TamSX3('AB7_ITEM')[1] ) } )
				
			Else
				//-------------------------------------------------
				//  Inclui a OS no registro de movimentação do Equipamento
				aAdd( xAux, { 'TEW_NUMOS'  , cCodOs } )
				aAdd( xAux, { 'TEW_ITEMOS' , '01' } )
			EndIf
			
			//---------------------------------
			// Atualiza o movimento de locação
			lStatus := At800AtuMov( @cErro, xAux )
			
			aSize( xAux, 0 )
			xAux := {} 
		EndIf
	
	EndIf
	
	aSize( aCabOs, 0)
	aSize( aItensOs, 0)
	aSize( xAux, 0)
	aCabOs   := Nil
	aItensOs := Nil
	xAux     := Nil
EndIf
	
Return lStatus

//-------------------------------------------------------------------
/*/{Protheus.doc} At800FechOs
	Atualiza as informações do Equipamento de Locação
	
@sample 	At800FechOs()
@since  	01/11/2013
@version  	P11.90
@param  	lExclusao, Logico, indica se é a operação de inclusão ou exclusão
@return 	lRet, Logico, Atualizou ou não os dados da Base e Movimentação
/*/
//-------------------------------------------------------------------
Function At800FechOs( lExclusao )

Local lAtualizou   := .F.
Local cMsgErro     := STR0031 // 'Atualização não realizada'
Local aAux         := { {},{} }

If !lExclusao
	aAdd( aAux[1], { 'TEW_FECHOS', dDataBase } )
	
	aAdd( aAux[2], { 'AA3_STATUS', '02'    } )  // Status = 'Equipamento em Estoque'
	aAdd( aAux[2], { 'AA3_CODCLI', '  '    } )
	aAdd( aAux[2], { 'AA3_LOJA'  , '  '    } )
	aAdd( aAux[2], { 'AA3_CODLOC', '  '    } )
	aAdd( aAux[2], { 'AA3_INALOC', CTOD('') } )
	aAdd( aAux[2], { 'AA3_FIALOC', CTOD('') } )
Else
	
	DbSelectArea('TFI')
	TFI->( DbSetOrder( 1 ) ) // TFI_FILIAL+TFI_CODIGO
	
	If TFI->( DbSeek( xFilial('TFI')+TEW->TEW_CODEQU ) )
		aAdd( aAux[1], { 'TEW_FECHOS', CTOD('') } )
		
		aAdd( aAux[2], { 'AA3_STATUS', '03'           } )  // Status = 'Equipamento em Manutenção'
		aAdd( aAux[2], { 'AA3_CODCLI', AB6->AB6_CODCLI } )
		aAdd( aAux[2], { 'AA3_LOJA'  , AB6->AB6_LOJA   } )
		aAdd( aAux[2], { 'AA3_CODLOC', TFI->TFI_LOCAL  } )
		aAdd( aAux[2], { 'AA3_INALOC', TFI->TFI_PERINI } )
		aAdd( aAux[2], { 'AA3_FIALOC', TFI->TFI_PERFIM } )
		
	EndIf
EndIf

If ( Len( aAux[1] ) > 0 .And. Len( aAux[2] ) > 0 )
	lAtualizou := ( At800AtuMov( @cMsgErro, aAux[1] ) .And. At800Status( @cMsgErro, aAux[2] ) )
EndIf

If !lAtualizou
	Help(" ",1,'AT450ATULOC',, ;
			STR0032 + CRLF + ; // 'Não foi possível atualizar o movimento de locação de equipamentos.'
			STR0033 + cMsgErro, 1, 0) // 'Detalhes: ' 
EndIf

aSize( aAux, 0)

Return lAtualizou

//-------------------------------------------------------------------
/*/{Protheus.doc} At800HasMov
	Verifica se há movimentos mais recentes 
	
@sample 	At800HasMov()
@since  	01/11/2013
@version  	P11.90
@param  	ExpN, Numerico, numero do recno da AB7 a ser validada 
@return 	ExpL, Logico, se tem registro ou não vinculados a OS informada
/*/
//-------------------------------------------------------------------
Function At800HasMov( lOs, nRecnoAval )

Local lRet          := .F.
Local cAliasVld      := GetNextAlias()

Default lOs         := .T.
Default nRecnoAval    := If( lOs, AB7->( Recno() ), SD1->( Recno() ) )

If lOs
	BeginSql Alias cAliasVld
	
		SELECT 1 FIND
		FROM %Table:AB7% AB7
			INNER JOIN %Table:TEW% TEW ON TEW.TEW_FILIAL = %xFilial:TEW% AND TEW.TEW_NUMOS = AB7.AB7_NUMOS AND TEW.TEW_ITEMOS = AB7.AB7_ITEM
		WHERE AB7.R_E_C_N_O_ = %Exp:nRecnoAval% 
			AND EXISTS (
				SELECT TEW_BAATD 
				FROM %Table:TEW% TEWEX
				WHERE TEWEX.%NotDel% AND TEWEX.TEW_BAATD = AB7.AB7_NUMSER AND 
					NOT TEWEX.R_E_C_N_O_ = TEW.R_E_C_N_O_ AND TEWEX.TEW_DTSEPA > TEW.TEW_DTSEPA )
		
	EndSql
Else
	BeginSql Alias cAliasVld
	
		SELECT 1 FIND
		FROM %Table:SD1% SD1
			INNER JOIN %Table:TEW% TEW ON TEW.TEW_FILIAL = %xFilial:TEW% AND
				TEW.TEW_NFENT = SD1.D1_DOC AND TEW.TEW_SERENT = SD1.D1_SERIE AND TEW.TEW_ITENT = SD1.D1_ITEM AND TEW.TEW_PRODUT = SD1.D1_COD 
		WHERE SD1.R_E_C_N_O_ = %Exp:nRecnoAval% 
			AND EXISTS (
				SELECT TEW_BAATD 
				FROM %Table:TEW% TEWEX
				WHERE TEWEX.%NotDel% AND TEWEX.TEW_BAATD = TEW.TEW_BAATD AND 
					NOT TEWEX.R_E_C_N_O_ = TEW.R_E_C_N_O_ AND TEWEX.TEW_DTSEPA > TEW.TEW_DTSEPA )
		
	EndSql
EndIf

If (cAliasVld)->( !EOF() )
	lRet := .T.
EndIf

(cAliasVld)->( DbCloseArea() )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} At800ExcD1
	Valida a exclusão da nota de entrada (doc. devolução do equipamento de locação) 
	
@sample 	At800ExcD1()
@since  	01/11/2013
@version  	P11.90
@param  	ExpN, Numerico, numero do recno da AB7 a ser validada 
@return 	ExpL, Logico, se tem registro ou não vinculados a OS informada
/*/
//-------------------------------------------------------------------
Function At800ExcD1( nPosSF1 )

Local lRet       := .T.

Local aSave      := GetArea()
Local aSaveSF1   := SF1->( GetArea() )
Local aSaveSD1   := SD1->( GetArea() )

SF1->( DbGoTo( nPosSF1 ) )

SD1->( DbSetOrder( 1 ) ) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM

lRet := SD1->( DbSeek( SF1->( F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA ) ) )

While lRet .And. SD1->( !EOF() ) .And. SF1->F1_FILIAL == SD1->D1_FILIAL .And. ;
		SF1->F1_DOC == SD1->D1_DOC .And. SF1->F1_SERIE == SD1->D1_SERIE .And. ;
		SF1->F1_FORNECE == SD1->D1_FORNECE .And. SF1->F1_LOJA == SD1->D1_LOJA
	
	lRet := !At800HasMov( .F., SD1->( Recno() ) )
	
	SD1->( DbSkip() )
End

If !lRet
	Help(,,'AT800DelNF',,STR0034,1,0) // 'Não é possível excluir a NF de devolução pois já houve novos movimentos no equipamento devolvido'
EndIf

RestArea( aSaveSD1 )
RestArea( aSaveSF1 )
RestArea( aSave )

Return lRet