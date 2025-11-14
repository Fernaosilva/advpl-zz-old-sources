#Include 'Protheus.ch'
#INCLUDE "TURA038A.CH"
#INCLUDE "TURA038M.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWEDITPANEL.CH"

Static oTblHeader	:= nil //Tabela temporária com os campos referente a pesquisa
Static oTblDetail	:= nil //Tabela temporária com os campos referente aos DR's encontrados

Static nLinMark     := 0

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} ModelDef
Define o modelo de dados TURA038M, utilizado na pesquisa de metas

@type static function

@param	
@return oModel:	Objeto. Objeto da Classe MPFormModel

@example
oModel := ModelDef()

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function ModelDef()

Local oModel		:= MPFormModel():New( "TURA038M", /*bPreValidacao*/, /*bPosValid*/,{|oModel| TA038MCommit(oModel) }, {|oModel| FWFormCancel(oModel) } )

Local oStructCab 	:= FWFormModelStruct():New()
Local oStructDet 	:= FWFormModelStruct():New()

TA038MCrTb()

oStructCab:AddTable( oTblHeader:GetAlias(), , STR0001, {|| oTblHeader:GetRealName() })//"Dados comparação"
oStructDet:AddTable( oTblDetail:GetAlias(), , STR0002, {|| oTblDetail:GetRealName() })//"Metas"

AddFldCab( oStructCab, 1 )
AddFldDet( oStructDet, 1 )

oModel:AddFields( "TMP_MASTER", /*cOwner*/, oStructCab )
oModel:GetModel("TMP_MASTER"):SetOnlyQuery(.T.)

oModel:AddGrid("TMP_DETAIL", "TMP_MASTER", oStructDet)//, , /*bLinePost*/, /*bPre*/, /*bLinePost*/, /*bLoad*/)
oModel:GetModel("TMP_DETAIL"):SetOnlyQuery(.T.)
oModel:SetRelation( "TMP_DETAIL", { }, ( oTblDetail:GetAlias() )->( IndexKey( 1 ) ) )

oModel:GetModel("TMP_DETAIL"):SetNoInsertLine(.T.)
oModel:GetModel("TMP_DETAIL"):SetNoDeleteLine(.T.)

oModel:SetPrimaryKey({})
oModel:SetDeActivate( {|| TA038ADestroy() } )
	
Return oModel

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} ViewDef
Define a view TURA038M, utilizado na pesquisa de metas

@type static function

@param	
@return oView:	Objeto. Objeto da Classe FwFormView

@example
oView := ViewDef()

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function ViewDef()

Local oModel   		:= FWLoadModel( "TURA038M" )
Local oView			:= FWFormView():New()
Local oStructCab	:= FWFormViewStruct():New()
Local oStructDet 	:= FWFormViewStruct():New()

oView:SetModel( oModel )

AddFldCab( oStructCab, 2 )
AddFldDet( oStructDet, 2 )

oView:AddField("VIEW_TMPM", oStructCab, "TMP_MASTER" )
oView:AddGrid( "VIEW_TMPD", oStructDet, "TMP_DETAIL" )
oView:EnableTitleView( 'VIEW_TMPD' )

oView:AddUserButton( STR0049+"-F5", "CLIPS", {|oView| FwMsgRun(,{|| TA038MQry(oView) },,STR0001 ) },,VK_F5 )//"Pesquisar"##"Pesquisando documentos..."

oView:CreateHorizontalBox( "SUPERIOR"	, 30 )
oView:CreateHorizontalBox( "INFERIOR"	, 70 )

oView:SetOwnerView( "VIEW_TMPM"	, "SUPERIOR" )
oView:SetOwnerView( "VIEW_TMPD"	, "INFERIOR" )

oView:SetFieldAction( 'TMP_OK', { |oView| oView:Refresh() } )

oView:SetCloseOnOk( {|| .T.} )
oView:ShowUpdateMsg(.F.)
oView:ShowInsertMsg(.F.)

oView:SetAfterViewActivate( {|oView| TA038MQry(oView,.t.),oView:Refresh() } )

Return oView

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA038MQry
Função que executa a query que busca as apurações de metas para serem listadas em grida na tela de pesquisa
de metas.

@type static function

@param	oView: Objeto. Objeto da Classe FWFormView	
@return nil

@example
TA038MQry(oView)

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function TA038MQry(oView,lInit)

Local cAlias 		:= GetNextAlias()
Local cWhere		:= ""

Local lNewLine		:= .F.

Local nX			:= 0

Local aApura		:= {}

Local oModel		:= oView:GetModel()
Local oModelMaster	:= oView:GetModel("TMP_MASTER")
Local oModelDetail	:= oView:GetModel("TMP_DETAIL")

Local bScan			:= {|x| Alltrim(x[1]+x[2]+x[3]) == Alltrim((cAlias)->(G6L_FILIAL+G6L_CODAPU+G6M_TIPOAC)); 
							.And. x[4] == (cAlias)->G6M_TOTAL; 
							.And. x[5] == (cAlias)->G6L_DTGERA }

Default lInit		:= .f.

If ( !lInit )

	If Empty(oModel:GetModel("TMP_MASTER"):GetValue("TMP_APUATE"))
		FwAlertHelp(STR0007,STR0008,STR0009)//"Não há dados suficientes para efetuar a pesquisa."#"Informe ao menos os parâmetros Apuração de e Apuração até, antes de efetuar a consulta."#"Pesquisa de Metas"
		Return()
		
	EndIf

EndIf

oModel:GetModel("TMP_DETAIL"):SetNoInsertLine(.F.)
oModel:GetModel("TMP_DETAIL"):SetNoDeleteLine(.F.)

oModelDetail:ClearData()

If ( !lInit )

	cWhere := "%"
	If ( !Empty(oModelMaster:GetValue("TMP_APUDE")) )
		cWhere += " AND G6L_CODAPU >= '" + oModelMaster:GetValue("TMP_APUDE") + "'" 
	EndIf
	If ( !Empty(oModelMaster:GetValue("TMP_APUATE")) )
		cWhere += " AND G6L_CODAPU <= '" + oModelMaster:GetValue("TMP_APUATE") + "'" 
	EndIf
	

	If ( !Empty(oModelMaster:GetValue("TMP_DATADE")) )
		cWhere += " AND G6L_DTGERA >= '" + DtoS(oModelMaster:GetValue("TMP_DATADE")) + "'"
	EndIf
	If ( !Empty(oModelMaster:GetValue("TMP_DATATE")) )
		cWhere += " AND G6L_DTGERA <='" + DtoS(oModelMaster:GetValue("TMP_DATATE")) + "'"
	EndIf
	
	cWhere += "%"
	
	BeginSql Alias cAlias
		
		Column G6L_DTGERA as date
		Column G6L_DTINI as date
		Column G6L_DTFIM as date
		
		//Query que traz as apurações de metas que NÃO possuem fatura G81, mas que a apuração não foi associada
		SELECT
			'2' FATURADO,
			G6L_FILIAL,
			G6L_CODAPU,
			G6L_DTGERA,
			G6L_DTINI,
			G6L_DTFIM,
			G6M_SEGNEG,
			G6M_TIPOAC,
			G6M_VLACD,
			G6M_PERDES,
			G6M_VLDESC,
			G6M_PERCTX,
			G6M_VLTXAD,
			G6M_TOTAL,
			G81_IDIFA
		FROM
			%Table:G6L% G6L
		INNER JOIN
			%Table:G6M%	G6M
		ON
			G6L_FILIAL = G6M_FILIAL
			AND G6L_CODAPU = G6M_CODAPU
			AND G6M_CONCIL = ''
			AND G6M.%NotDel%
		LEFT JOIN
			%Table:G81% G81
		ON
			G81_FILIAL = G6M_FILIAL
			AND G81_CODAPU = G6M_CODAPU
			AND G81_SEGNEG = G6M_SEGNEG
			AND G81_STATUS <> '2'
			AND G81.%NotDel%	
		WHERE
			G6L_FILIAL = %XFilial:G6L%
			%Exp:cWhere%
			AND G6L_TPAPUR = '2'					//Apurações de Metas
			AND G6L_FORNEC = %Exp:G6H->G6H_FORNEC%
			AND G6L_LJFORN = %Exp:G6H->G6H_LOJA%
			AND NOT EXISTS 
			(
				SELECT 1
				FROM
					%Table:G81% G81
				WHERE
					G81_FILIAL = G6L_FILIAL
					AND G81_CODAPU = G6L_CODAPU
					AND G81_SEGNEG = G6M_SEGNEG
					AND G81_STATUS = '2'
					AND G81.%NotDel%
			)
			AND G6L.%NotDel%
		
		UNION
		//Query que traz as apurações de metas que possuem número de fatura mas NÃO foram Associadas
		SELECT
			'1' FATURADO, 
			G6L_FILIAL,
			G6L_CODAPU,
			G6L_DTGERA,
			G6L_DTINI,
			G6L_DTFIM,
			G6M_SEGNEG,
			G6M_TIPOAC,
			G6M_VLACD,
			G6M_PERDES,
			G6M_VLDESC,
			G6M_PERCTX,
			G6M_VLTXAD,
			G6M_TOTAL,
			G81_IDIFA
		FROM
			%Table:G6L% G6L
		INNER JOIN
			%Table:G6M%	G6M
		ON
			G6L_FILIAL = G6M_FILIAL
			AND G6L_CODAPU = G6M_CODAPU
			AND G6M_FATMET = %Exp:G6H->G6H_FATURA%
			AND G6M_CONCIL = ''
			AND G6M.%NotDel%
		LEFT JOIN
			%Table:G81% G81
		ON
			G81_FILIAL = G6M_FILIAL
			AND G81_CODAPU = G6M_CODAPU
			AND G81_SEGNEG = G6M_SEGNEG
			AND G81_STATUS <> '2'
			AND G81.%NotDel%	
		WHERE
			G6L_FILIAL = %XFilial:G6L%
			AND G6L_TPAPUR = '2'					//Apurações de Metas
			AND G6L_FORNEC = %Exp:G6H->G6H_FORNEC%
			AND G6L_LJFORN = %Exp:G6H->G6H_LOJA%
			AND NOT EXISTS 
			(
				SELECT 1
				FROM
					%Table:G81% G81
				WHERE
					G81_FILIAL = G6L_FILIAL
					AND G81_CODAPU = G6L_CODAPU
					AND G81_SEGNEG = G6M_SEGNEG
					AND G81_STATUS = '2'
					AND G81.%NotDel%
			)
			AND G6L.%NotDel%
		ORDER BY
			FATURADO,
			G6L_FILIAL,
			G6L_CODAPU,
			G6L_DTGERA
				
	EndSQL

Else

	BeginSQL Alias cAlias
		
		Column G6L_DTGERA as date
		Column G6L_DTINI as date
		Column G6L_DTFIM as date
		
		//Query que traz as apurações de metas que possuem número de fatura mas NÃO foram Associadas
		SELECT
			'1' FATURADO, 
			G6L_FILIAL,
			G6L_CODAPU,
			G6L_DTGERA,
			G6L_DTINI,
			G6L_DTFIM,
			G6M_SEGNEG,
			G6M_TIPOAC,
			G6M_VLACD,
			G6M_PERDES,
			G6M_VLDESC,
			G6M_PERCTX,
			G6M_VLTXAD,
			G6M_TOTAL,
			G81_IDIFA
		FROM
			%Table:G6L% G6L
		INNER JOIN
			%Table:G6M%	G6M
		ON
			G6L_FILIAL = G6M_FILIAL
			AND G6L_CODAPU = G6M_CODAPU
			AND G6M_FATMET = %Exp:G6H->G6H_FATURA%
			AND G6M_CONCIL = ''
			AND G6M.%NotDel%
		LEFT JOIN
			%Table:G81% G81
		ON
			G81_FILIAL = G6M_FILIAL
			AND G81_CODAPU = G6M_CODAPU
			AND G81_SEGNEG = G6M_SEGNEG
			AND G81_STATUS <> '2'
			AND G81.%NotDel%	
		WHERE
			G6L_FILIAL = %XFilial:G6L%
			AND G6L_TPAPUR = '2'					//Apurações de Metas
			AND G6L_FORNEC = %Exp:G6H->G6H_FORNEC%
			AND G6L_LJFORN = %Exp:G6H->G6H_LOJA%
			AND NOT EXISTS 
			(
				SELECT 1
				FROM
					%Table:G81% G81
				WHERE
					G81_FILIAL = G6L_FILIAL
					AND G81_CODAPU = G6L_CODAPU
					AND G81_SEGNEG = G6M_SEGNEG
					AND G81_STATUS = '2'
					AND G81.%NotDel%
			)
			AND G6L.%NotDel%
		ORDER BY
			FATURADO,
			G6L_FILIAL,
			G6L_CODAPU,
			G6L_DTGERA
				
	EndSQL

EndIf

While (cAlias)->( !EOF() )
	
	If ( Len(aApura) == 0 .Or. aScan( aApura, bScan ) == 0 )

		aAdd(aApura,{	G6L_FILIAL,;
						G6L_CODAPU,;
						G6M_TIPOAC,;
						G6M_TOTAL,;
						G6L_DTGERA})		
		
		If lNewLine
			oModelDetail:AddLine()
		EndIf
	
		For nX := 1 to (cAlias)->( FCount() )
			
			If ( (cAlias)->( FieldName(nX) ) <> "FATURADO" )		
				oModelDetail:SetValue( (cAlias)->( FieldName(nX) ), (cAlias)->( FieldGet(nX) )  )
			EndIf	
	
		Next nX
		
		oModelDetail:LoadValue("G6M_TPDESC", Posicione("G8B", 1, xFilial("G8B") + (cAlias)->G6M_TIPOAC, "G8B_DESCRI"))
		
		lNewLine := .T.
	
	EndIf
	
	(cAlias)->( dbSkip() )

EndDo

oModelDetail:GoLine(1)
(cAlias)->(dbCloseArea())

oModel:GetModel("TMP_DETAIL"):SetNoInsertLine(.T.)
oModel:GetModel("TMP_DETAIL"):SetNoDeleteLine(.T.)
	
Return

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA038MCrTb
Função que cria as tabelas temporárias para composição da tela de pesquisa. São criadas tabela para o cabeçalho
e para o item

@type static function

@param		
@return nil

@example
TA038MCrTb()

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function TA038MCrTb()

Local nX	:= 0

Local aStruHeader	:= {}
Local aStruDetail	:= {}
Local aMetaFld		:= {	"G6L_FILIAL",;
							"G6L_CODAPU",;
							"G6L_DTGERA",;
							"G6L_DTINI",;
							"G6L_DTFIM",;
							"G6M_SEGNEG",;
							"G6M_TIPOAC",;
							"G6M_TPDESC",;
							"G6M_VLACD",;
							"G6M_PERDES",;
							"G6M_VLDESC",;
							"G6M_PERCTX",;
							"G6M_VLTXAD",;
							"G6M_TOTAL",;
							"G81_IDIFA"}

//Estrutura do Cabeçalho
AAdd(aStruHeader,{"TMP_APUDE"	,"C",TamSx3("G6L_CODAPU")[1],0})
AAdd(aStruHeader,{"TMP_APUATE"	,"C",TamSx3("G6L_CODAPU")[1],0})
AAdd(aStruHeader,{"TMP_DATADE"	,"D",08,0})
AAdd(aStruHeader,{"TMP_DATATE"	,"D",08,0})	

oTblHeader := FWTemporaryTable():New()

oTblHeader:SetFields( aStruHeader )
oTblHeader:AddIndex( "index1", {"TMP_APUDE","TMP_APUATE"} )
oTblHeader:Create()

AAdd(aStruDetail,{"TMP_OK",	"L", 1, 0})

SX3->( dbSetOrder(2) )

For nX := 1 to len(aMetaFld)

	If SX3->( dbSeek( aMetaFld[nX] ) )
		AAdd(aStruDetail,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	EndIf

Next nX

oTblDetail := FWTemporaryTable():New()

oTblDetail:SetFields( aStruDetail )
oTblDetail:AddIndex( "index1", {"G6L_CODAPU", "G6L_DTGERA", "G6M_SEGNEG", "G6M_TIPOAC", "G81_IDIFA"} )
oTblDetail:Create()

Return

/*/{Protheus.doc} AddFldCab
Adiciona os campos do cabeçalho.
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function AddFldCab( oStruct, nOpc )

If ( nOpc == 1 )
	
	oStruct:AddField(	; 							// Ord. Tipo Desc.
						STR0003,; 					// [01] C Titulo do campo	//"Apuração de"
						STR0003,;		 			// [02] C ToolTip do campo	//"Apuração de"
						"TMP_APUDE",;		 		// [03] C identificador (ID) do Field
						"C",; 						// [04] C Tipo do campo
						TamSx3("G6L_CODAPU")[1],;	// [05] N Tamanho do campo
						0,; 						// [06] N Decimal do campo
						{|| .T.},; 					// [07] B Code-block de validação do campo
						NIL,; 						// [08] B Code-block de validação When do campo
						{},; 						// [09] A Lista de valores permitido do campo
						.F.,; 						// [10] L Indica se o campo tem preenchimento obrigatório
						Nil,; 						// [11] B Code-block de inicializacao do campo
						NIL,; 						// [12] L Indica se trata de um campo chave
						NIL,; 						// [13] L Indica se o campo pode receber valor em uma operação de update.
						.T. ) 				   		// [14] L Indica se o campo é virtual
	
	oStruct:AddField(	; 							// Ord. Tipo Desc.
						STR0004,; 					// [01] C Titulo do campo	//"Apuração até"
						STR0004,;				 	// [02] C ToolTip do campo	//"Apuração até"
						"TMP_APUATE",;		 		// [03] C identificador (ID) do Field
						"C",; 						// [04] C Tipo do campo
						TamSx3("G6L_CODAPU")[1],;	// [05] N Tamanho do campo
						0,; 						// [06] N Decimal do campo
						{|| .T.},; 					// [07] B Code-block de validação do campo
						NIL,; 						// [08] B Code-block de validação When do campo
						{},; 						// [09] A Lista de valores permitido do campo
						.F.,; 						// [10] L Indica se o campo tem preenchimento obrigatório
						Nil,; 						// [11] B Code-block de inicializacao do campo
						NIL,; 						// [12] L Indica se trata de um campo chave
						NIL,; 						// [13] L Indica se o campo pode receber valor em uma operação de update.
						.T. ) 				   		// [14] L Indica se o campo é virtual
	
	oStruct:AddField(	; 							// Ord. Tipo Desc.
						STR0005,; 				// [01] C Titulo do campo		//"Data de"
						STR0005,;		 			// [02] C ToolTip do campo	//"Data de"
						"TMP_DATADE",;		 		// [03] C identificador (ID) do Field
						"D",; 						// [04] C Tipo do campo
						08,;						// [05] N Tamanho do campo
						0,; 						// [06] N Decimal do campo
						{|| .T.},; 					// [07] B Code-block de validação do campo
						NIL,; 						// [08] B Code-block de validação When do campo
						{},; 						// [09] A Lista de valores permitido do campo
						.F.,; 						// [10] L Indica se o campo tem preenchimento obrigatório
						Nil,; 						// [11] B Code-block de inicializacao do campo
						NIL,; 						// [12] L Indica se trata de um campo chave
						NIL,; 						// [13] L Indica se o campo pode receber valor em uma operação de update.
						.T. ) 				   		// [14] L Indica se o campo é virtual
	
	oStruct:AddField(	; 							// Ord. Tipo Desc.
						STR0006,; 					// [01] C Titulo do campo	//"Data até"
						STR0006,;			 		// [02] C ToolTip do campo	//"Data até"
						"TMP_DATATE",;		 		// [03] C identificador (ID) do Field
						"D",; 						// [04] C Tipo do campo
						08,;						// [05] N Tamanho do campo
						0,; 						// [06] N Decimal do campo
						{|| .T.},; 					// [07] B Code-block de validação do campo
						NIL,; 						// [08] B Code-block de validação When do campo
						{},; 						// [09] A Lista de valores permitido do campo
						.F.,; 						// [10] L Indica se o campo tem preenchimento obrigatório
						Nil,; 						// [11] B Code-block de inicializacao do campo
						NIL,; 						// [12] L Indica se trata de um campo chave
						NIL,; 						// [13] L Indica se o campo pode receber valor em uma operação de update.
						.T. ) 				   		// [14] L Indica se o campo é virtual

Else

	oStruct:AddField( ; 						// Ord. Tipo Desc.
						"TMP_APUDE",; 			// [01] C Nome do Campo
						"01",; 					// [02] C Ordem
						STR0003,; 				// [03] C Titulo do campo		//"Apuração de"
						STR0003,; 				// [04] C Descrição do campo	//"Apuração de"
						{},; 					// [05] A Array com Help
						"GET",; 				// [06] C Tipo do campo
						"@!",; 					// [07] C Picture
						NIL,; 					// [08] B Bloco de Picture Var
						"G6LMET",;				// [09] C Consulta F3
						.T.,; 					// [10] L Indica se o campo é editável
						NIL,; 					// [11] C Pasta do campo
						NIL,; 					// [12] C Agrupamento do campo
						{},; 					// [13] A Lista de valores permitido do campo (Combo)
						NIL,; 					// [14] N Tamanho Máximo da maior opção do combo
						NIL,; 					// [15] C Inicializador de Browse
						.T.,; 					// [16] L Indica se o campo é virtual
						NIL ) 					// [17] C Picture Variável


	oStruct:AddField(	"TMP_APUATE",;
						'02',;
						STR0004,;		//"Apuração ate"
						STR0004,;		//"Apuração ate"
						{},;
						'GET',;
						'@!',;
						Nil,;
						"G6LMET",;
						.T.,;
						Nil,;
						Nil,;
						{},;
						Nil,;
						Nil,;
						.T.,;
						Nil)

	oStruct:AddField(	"TMP_DATADE",;
						'03',;
						STR0005,;	//"Data de"
						STR0005,;	//"Data de"
						{},;
						'GET',;
						'',;
						Nil,;
						'',;
						.T.,;
						Nil,;
						Nil,;
						{},;
						Nil,;
						Nil,;
						.T.,;
						Nil)
						
	oStruct:AddField(	"TMP_DATATE",;
						'04',;
						STR0006,;	//"Data até"
						STR0006,;	//"Data até"
						{},;
						'GET',;
						'',;
						Nil,;
						'',;
						.T.,;
						Nil,;
						Nil,;
						{},;
						Nil,;
						Nil,;
						.T.,;
						Nil)

EndIf

Return

/*/{Protheus.doc} AddFldDet
Adiciona as colunas da grid.
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function AddFldDet(oStructDet, nOpc)
	
Local aStruHis	:= ( oTblDetail:GetAlias() )->( dbStruct() )
Local aFields	:= {}

Local nX		:= 0

Local bVldLine	:= Nil

If FwIsInCallStack("Ta38GIt")
	bVldLine := Nil
Else
	bVldLine := {|oMdl, cCampo, xValueNew, nLine, xValueOld| vldMark(oMdl, cCampo, xValueNew, nLine, xValueOld) }
Endif 

SX3->( dbSetOrder(2) )

//Adiciona o campo OK
If nOpc == 1
	
	oStructDet:AddField( ; // Ord. Tipo Desc.
							""			, ; // [01] C Titulo do campo
							"" 			, ; // [02] C ToolTip do campo
							"TMP_OK"	, ; // [03] C identificador (ID) do Field
							"L"			, ; // [04] C Tipo do campo
							1			, ; // [05] N Tamanho do campo
							0			, ; // [06] N Decimal do campo
							bVldLine, ; // bValid			, ; // [07] B Code-block de validação do campo
							NIL 		, ; // [08] B Code-block de validação When do campoz
							NIL 		, ; // [09] A Lista de valores permitido do campo
							NIL 		, ; // [10] L Indica se o campo tem preenchimento obrigatório
							NIL			, ; // [11] B Code-block de inicializacao do campo
							NIL 		, ; // [12] L Indica se trata de um campo chave
							.T. 		, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
							.F. 		) // [14] L Indica se o campo é virtual


Else
	
	oStructDet:AddField( ; // Ord. Tipo Desc.
							"TMP_OK" 	, ; // [01] C Nome do Campo
							"00"		, ; // [02] C Ordem
							""			, ; // [03] C Titulo do campo
							""	, 		; // [04] C Descrição do campo
							NIL			, ; // [05] A Array com Help
							"CHECK" 		, ; // [06] C Tipo do campo
							"@!"		, ; // [07] C Picture
							NIL 		, ; // [08] B Bloco de Picture Var
							"" 			, ; // [09] C Consulta F3
							.T. 		, ; // [10] L Indica se o campo é editável
							NIL 		, ; // [11] C Pasta do campo
							NIL 		, ; // [12] C Agrupamento do campo
							NIL 		, ; // [13] A Lista de valores permitido do campo (Combo)
							NIL 		, ; // [14] N Tamanho Máximo da maior opção do combo
							NIL 		, ; // [15] C Inicializador de Browse
							.F. 		, ; // [16] L Indica se o campo é virtual
							NIL 		) 	// [17] C Picture Variável
EndIf

//Adiciona os demais campos da tabela
For nX := 1 to len( aStruHis )
	If SX3->( dbSeek( aStruHis[nX][1] ) )

		If nOpc == 1
			oStructDet:AddField( ; // Ord. Tipo Desc.
									X3Titulo() , ; // [01] C Titulo do campo
									"" 				, ; // [02] C ToolTip do campo
									AllTrim(SX3->X3_CAMPO) , ; // [03] C identificador (ID) do Field
									SX3->X3_TIPO 	, ; // [04] C Tipo do campo
									SX3->X3_TAMANHO 	, ; // [05] N Tamanho do campo
									SX3->X3_DECIMAL 	, ; // [06] N Decimal do campo
									NIL				, ; // [07] B Code-block de validação do campo
									NIL 			, ; // [08] B Code-block de validação When do campoz
									NIL 			, ; // [09] A Lista de valores permitido do campo
									NIL 			, ; // [10] L Indica se o campo tem preenchimento obrigatório
									NIL				, ; // [11] B Code-block de inicializacao do campo
									NIL 			, ; // [12] L Indica se trata de um campo chave
									.F. 			, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
									.F. 			) // [14] L Indica se o campo é virtual


		ElseIf nOpc == 2
	
			oStructDet:AddField( ; // Ord. Tipo Desc.
									AllTrim(SX3->X3_CAMPO) 	, ; // [01] C Nome do Campo
									StrZero(nX, 2)			, ; // [02] C Ordem
									X3Titulo()	, ; // [03] C Titulo do campo
									X3Titulo()	, ; // [04] C Descrição do campo
									NIL			, ; // [05] A Array com Help
									SX3->X3_TIPO 		, ; // [06] C Tipo do campo
									SX3->X3_PICTURE	, ; // [07] C Picture
									NIL 			, ; // [08] B Bloco de Picture Var
									"" 				, ; // [09] C Consulta F3
									.F. 			, ; // [10] L Indica se o campo é editável
									NIL 			, ; // [11] C Pasta do campo
									NIL 			, ; // [12] C Agrupamento do campo
									NIL 			, ; // [13] A Lista de valores permitido do campo (Combo)
									NIL 			, ; // [14] N Tamanho Máximo da maior opção do combo
									NIL 			, ; // [15] C Inicializador de Browse
									.F. 			, ; // [16] L Indica se o campo é virtual
									NIL 			) 	// [17] C Picture Variável


		EndIf
	
	EndIf
	
Next

Return

/*/{Protheus.doc} VldMark
Permite a marcação de apenas um item no mark.
@type Static Function
@author Enaldo Cardoso Junior
@since 14/03/2016
@version 12.1.7
/*/

Static Function VldMark( oMdlBase, cCampo, xValueNew, nLine, xValueOld )

Local nLinAtual   := 0
Local lRet        := !Empty(oMdlBase:GetValue("G6L_CODAPU"))

	If lRet .And. xValueNew
		nLinAtual   := oMdlBase:GetLine()
		
		If nLinAtual # nLinMark
		
			If nLinMark # 0
				oMdlBase:GoLine( nLinMark )
				oMdlBase:SetValue("TMP_OK", .F. ) // desmarca o item anterior
			EndIf
			
			oMdlBase:GoLine( nLinAtual )  // retorna ao item posicionado antes
			
		EndIf
		
		nLinMark := nLinAtual
	Else
		nLinMark := 0
	EndIf

Return lRet

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA038MCommit
Função que efetua a associação da meta com o item da fatura aérea.

@type static function

@param	oModelPesq: Objeto. Objeto da Classe FwFormModel	
@return .T.

@example
TA038MCommit(oModelPesq )

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function TA038MCommit(oModelPesq )
	
Local aMdlTUR038 	:=  Tur038Modelo()
Local aConcil		:= {}
Local aRegG6J	 	:= {}

Local oTur038Mdl 	 	:= aMdlTUR038[1]
Local oMdlPesqResult 	:= oModelPesq:GetModel("TMP_DETAIL")
Local oModelConc		:= nil

Local nLine			 := 0

Local lRet       	 := .T.
		
BeginTran()
		
oModelConc := FwLoadModel( "TURA038D" )
oModelConc:SetOperation( MODEL_OPERATION_UPDATE )

oModelConc:Activate()

For nLine := 1 to oMdlPesqResult:Length()

	oMdlPesqResult:GoLine( nLine )

	If oMdlPesqResult:GetValue("TMP_OK") .And. !oMdlPesqResult:IsDeleted()
	
		//Pesquisa se já existe uma conciliação aberta para este posto ou cria uma nova
		If T38AddConc( oModelConc, "M", " ", " ", '2'  )
	
			If oModelConc:GetModel('G6I_ITENS'):SeekLine({ { 'G6I_ITEM', oTur038Mdl:GetValue('G6IDETAIL','G6I_ITEM') } } )

				//Cria o vinculo da G6I com G3R				
				lRet := TA38MUpdItem(oModelConc, oMdlPesqResult:GetValue('G81_IDIFA'))	
				
				If ( lRet )
				
					lRet := TA38MUpdMeta(oModelConc, oMdlPesqResult:GetValue('G6L_FILIAL'),; 
								oMdlPesqResult:GetValue('G6L_CODAPU'),; 
								oMdlPesqResult:GetValue('G6M_SEGNEG'))
					
					If ( lRet )
						
						If ( oModelConc:GetModel("G6I_ITENS"):GetValue("G6I_META") == "1" )						
							
							If oModelConc:GetModel('G6J_ITENS'):SeekLine({ { 'G6J_CONCIL', oModelConc:GetValue('G6I_ITENS','G6I_CONCIL') } } )							
								lRet := oModelConc:SetValue("G6J_ITENS","G6J_TIPO","3")//Metas
							EndIf	
							
						EndIf
						
					EndIf
						
				EndIf
				
			Else
				lRet := .F.
			EndIf

		Else
			lRet := .F.
		EndIf	
	EndIf
	
	If ( !lRet )
		Exit
	EndIf	
	
Next nLine

If ( lRet .And. oModelConc:VldData() )
	oModelConc:CommitData()	
Else
	lRet := .F.
EndIf
If lRet
	FwMsgRun(,{|| lRet := T38AtuSt(oModelConc:GetValue('G6H_MASTER','G6H_FATURA')) },,STR0010)	//"Atualizando status"
Endif

oModelConc:DeActivate()
oModelConc:Destroy()	

If lRet
	EndTran()
Else
	DisarmTransaction()
EndIf	

FwModelActive( oModelPesq )

Return .T.

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA38MUpdItem
Função que atualiza o item da fatura aérea, com as informações da conciliação

@type static function

@param	oModel: Objeto. Objeto da Classe FwFormModel
		cIdIFA: Caractere. Identificador do Item Financeiro de Apuração	
@return lRet:	Lógico. .t. se executou a atualização com sucesso

@example
lRet := TA38MUpdItem(oModel,cIdIFA)

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function TA38MUpdItem(oModel,cIdIFA)

Local lRet	:= .f.

lRet := oModel:SetValue('G6I_ITENS', 'G6I_CONCIL', oModel:GetValue( 'G6J_ITENS', 'G6J_CONCIL' ) ) .And.;
		oModel:SetValue('G6I_ITENS', 'G6I_ASSAUT', "2")	.And.;	//1-Sim;2-Não
		oModel:SetValue('G6I_ITENS', 'G6I_SITUAC', "2")	//2 - Associado
		oModel:SetValue('G6I_ITENS', 'G6I_IDIFA', cIdIFA)

G81->(ConfirmSX8())

Return(lRet)

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA38MUpdMeta
Função que atualiza as apurações de metas que possuem a conciliação e fatura definidas no modelo pelo item da 
fatura.

@type static function

@param	oModel: 	Objeto. Objeto da Classe FwFormModel
		cFilApu:	Caractere. Filial da Apuração da metas
		cCodApu:	Caractere. Código da Apuração da metas
		cSegNeg: 	Caractere. Segmento de Negócio da Apuração de metas	
@return lRet:		Lógico. .t. se executou a atualização com sucesso

@example
lRet := TA38MUpdMeta(oModel,cFilApu,cCodApu,cSegNeg)

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function TA38MUpdMeta(oModel,cFilApu,cCodApu,cSegNeg)

Local cSts := ""

Local lRet := .F.	

cSts := "UPDATE " + chr(13)
cSts += "	" + RetSQLName("G6M") + chr(13)
cSts += "SET " + chr(13)
cSts += "	G6M_FILCON = '" + oModel:GetValue("G6I_ITENS", "G6I_FILIAL") + "', " + chr(13)
cSts += "	G6M_CONCIL = '" + oModel:GetValue("G6J_ITENS", "G6J_CONCIL") + "', " + chr(13)
cSts += "	G6M_FATMET = '" + oModel:GetValue("G6I_ITENS", "G6I_FATURA") + "', " + chr(13)
cSts += "	G6M_ITFAT = '" + oModel:GetValue("G6I_ITENS", "G6I_ITEM") + "' " + chr(13)
cSts += "WHERE " + chr(13)
cSts += "	G6M_FILIAL = '" + cFilApu + "' " + chr(13)
cSts += "	AND G6M_CODAPU = '" + cCodApu + "' " + chr(13)
cSts += "	AND G6M_SEGNEG = '" + cSegNeg + "' " + chr(13)
cSts += IIF( TCSrvType() == "AS/400", "	AND @DELETED@ = ' '", "	AND D_E_L_E_T_ = ' '" )

lRet := TCSQLExec( cSts ) >= 0
	
Return(lRet)

/*/{Protheus.doc} TA038ADestroy
Destroi os objetos.
@author Enaldo Cardoso Junior
@since 12/02/2015
@version 1.0
/*/
Static Function TA038ADestroy()

	//É necessário verificar se a chamada veio do botão 'Salvar' da tela apresentada no botão cancelar
	//fechando as tabelas temporárias somente na última chamada
	If !FwIsInCallStack( 'FwAlertExitPage' )
		
		//Verifica se o objeto FwTemporaryTable está instanciado
		If ValType( oTblHeader ) == "O"
			oTblHeader:Delete()
			FreeObj( oTblHeader )
		EndIf
	
		//Verifica se o objeto FwTemporaryTable está instanciado
		If ValType( oTblDetail ) == "O"
			oTblDetail:Delete()
			FreeObj( oTblDetail )
		EndIf
	
	EndIf

Return .T.