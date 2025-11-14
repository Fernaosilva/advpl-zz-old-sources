#INCLUDE 'Protheus.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TURA039M.CH"

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TURA039M
Conciliação de Metas

@type function

@param	
@return nil

@example
TURA039M()

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Function TURA039M()

TURA039()

Return()

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} ModelDef
Define o modelo de dados TURA039M, utilizado na pesquisa de metas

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

Local oModel	:= FwLoadModel("TURA039")
Local oStruG6M  := FWFormStruct(1, "G6M")

SX3->(DbSetOrder(2))	//X3_CAMPO

If ( !oStruG6M:HasField("G6M_CODAPU") )
		
		SX3->(DbSeek("G6M_CODAPU"))	
		
		oStruG6M:AddField(	Alltrim(SX3->X3_TITULO),; 	// [01] C Titulo do campo	//#"Cód. Fornec"
							Alltrim(SX3->X3_DESCRIC),; 	// [02] C ToolTip do campo	//#"Cód. Fornec"
							Alltrim(SX3->X3_CAMPO),; 	// [03] C identificador (ID) do Field
							SX3->X3_TIPO,; 				// [04] C Tipo do campo
							SX3->X3_TAMANHO,; 			// [05] N Tamanho do campo
							SX3->X3_DECIMAL,; 			// [06] N Decimal do campo
							MontaBlock("{|| " + Alltrim(SX3->X3_VALID) + "}"),; // [07] B Code-block de validação do campo
							MontaBlock("{|| " + Alltrim(SX3->X3_WHEN) + "}"),;	// [08] B Code-block de validação When do campoz
							NIL,; 						// [09] A Lista de valores permitido do campo
							NIL,; 						// [10] L Indica se o campo tem preenchimento obrigatório
							MontaBlock("{|| " + Alltrim(SX3->X3_RELACAO) + "}"),; // [11] B Code-block de inicializacao do campo
							NIL,; 						// [12] L Indica se trata de um campo chave
							.T.,; 						// [13] L Indica se o campo pode receber valor em uma operação de update.
							.f. ) 						// [14] L Indica se o campo é virtual
		
EndIf

oStruG6M:SetProperty('G6M_SEGNEG',MODEL_FIELD_OBRIGAT,.F.)
//Acrescentado submodelo de Metas
oModel:AddGrid("G6M_ITENS", "G6I_ITENS", oStruG6M)//, bLinePre, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )

oModel:SetRelation("G6M_ITENS", {	{ 'G6M_FILCON', 'G6I_FILIAL'} ,;
									{ 'G6M_FATMET',	'G6I_FATURA'} ,;
									{ 'G6M_ITFAT',	'G6I_ITEM'} ,;
									{ 'G6M_CONCIL', 'G6I_CONCIL'} } ,G6M->( IndexKey( 2 ) ) )

oModel:GetModel("G6M_ITENS"):SetDescription("Metas")
oModel:GetModel("G6M_ITENS"):SetOptional(.T.)
oModel:GetModel('G6M_ITENS'):SetOnlyView(.T.)

oModel:GetModel('G3R_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G3R_ITENS'):SetOptional(.T.)
	
oModel:GetModel('G3P_FIELDS'):SetOnlyQuery(.T.)
oModel:GetModel('G3P_FIELDS'):SetOptional( .T. )

oModel:GetModel('G3Q_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G3Q_ITENS'):SetOptional( .T. )

oModel:GetModel('G3S_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G3S_ITENS'):SetOptional(.T.)

oModel:GetModel('G3T_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G3T_ITENS'):SetOptional(.T.)

oModel:GetModel('G44_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G44_ITENS'):SetOptional(.T.)

oModel:GetModel('G45_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G45_ITENS'):SetOptional(.T.)

oModel:GetModel('G46_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G46_ITENS'):SetOptional(.T.)

oModel:GetModel('G47_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G47_ITENS'):SetOptional(.T.)

oModel:GetModel('G49_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G49_ITENS'):SetOptional(.T.)

oModel:GetModel('G4B_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G4B_ITENS'):SetOptional(.T.)

oModel:GetModel('G4A_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G4A_ITENS'):SetOptional(.T.)

oModel:GetModel('G48A_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G48A_ITENS'):SetOptional(.T.)

oModel:GetModel('G48B_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G48B_ITENS'):SetOptional(.T.)

oModel:GetModel('G4E_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G4E_ITENS'):SetOptional(.T.)

oModel:GetModel('G4CA_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G4CA_ITENS'):SetOptional(.T.)

oModel:GetModel('G4CB_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G4CB_ITENS'):SetOptional(.T.)

oModel:GetModel('G4D_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G4D_ITENS'):SetOptional(.T.)
	
oModel:GetModel('G9KA_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G9KA_ITENS'):SetOptional(.T.)

oModel:GetModel('G9KB_ITENS'):SetOnlyQuery(.T.)
oModel:GetModel('G9KB_ITENS'):SetOptional(.T.)

oModel:GetModel('ENTIDADE'):SetOnlyQuery(.T.)
oModel:GetModel('ENTIDADE'):SetOptional(.T.)									
									
Return(oModel)

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} ViewDef
Define a view TURA039M, utilizado na pesquisa de metas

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

Local oModel	:= FwLoadModel("TURA039M")
Local oView		:= FWFormView():New()
Local oStruG6J  := FWFormStruct(2, 'G6J')
Local oStruG6I  := FWFormStruct(2, 'G6I')
Local oStruG6M  := FWFormStruct(2, 'G6M')

T39MStrItFat(oStruG6I,"V")

oView:SetModel(oModel)

oView:AddField("VIEW_G6J", oStruG6J, "G6J_MASTER")
oView:AddGrid("VIEW_G6I", oStruG6I, "G6I_ITENS")
oView:AddGrid("VIEW_G6M", oStruG6M, "G6M_ITENS")

oView:CreateHorizontalBox( "SUPERIOR"	, 20 )
oView:CreateHorizontalBox( "MEIO"		, 30 )
oView:CreateHorizontalBox( "INFERIOR"	, 50 )

oView:SetOwnerView( "VIEW_G6J"	, "SUPERIOR" )
oView:SetOwnerView( "VIEW_G6I"	, "MEIO" )
oView:SetOwnerView( "VIEW_G6M"	, "INFERIOR" )

oView:EnableTitleView("VIEW_G6J")
oView:EnableTitleView( "VIEW_G6I",STR0001)	//"Itens da Fatura(Bilhetes)"
oView:EnableTitleView( "VIEW_G6M",STR0002)	//"Apurações de Metas"

oView:AddUserButton(STR0003,STR0003,{|oModel| Tur039Des() })	//"Desassociar"#"Desassociar"
oView:AddUserButton(STR0004,STR0004,{|oModel| Tur039Apr() })	//"Aprovar/Desaprovar"

Return(oView)

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} MenuDef
Define o menu de opções baseado na rotina TURA039 conciliação aérea

@type static function

@param	
@return aRotina:	Array. Array aRotina

@example
aRotina := MenuDef()

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function MenuDef()

Local aRotina := {}

aRotina := FWLoadMenuDef("TURA039")
	
Return(aRotina)

/*/{Protheus.doc} T39MStrItFat
Função para criação dos campos virtuais referente ao Model
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function T39MStrItFat(oStruG6I,cTipo)
	
If ( cTipo == "M" )	

	oStruG6I:AddField( ; // Ord. Tipo Desc.
						""			, ; // [01] C Titulo do campo
						"" 			, ; // [02] C ToolTip do campo
						"TMP_OK"	, ; // [03] C identificador (ID) do Field
						"L"			, ; // [04] C Tipo do campo
						1			, ; // [05] N Tamanho do campo
						0			, ; // [06] N Decimal do campo
						NIL			, ; // [07] B Code-block de validação do campo
						NIL 		, ; // [08] B Code-block de validação When do campoz
						NIL 		, ; // [09] A Lista de valores permitido do campo
						NIL 		, ; // [10] L Indica se o campo tem preenchimento obrigatório
						NIL			, ; // [11] B Code-block de inicializacao do campo
						.F. 		, ; // [12] L Indica se trata de um campo chave
						.F. 		, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
						.F. 		) // [14] L Indica se o campo é virtual

	oStruG6I:AddField( ;
						"" 				, ; // [01] C Titulo do campo
						"" 				, ; // [02] C ToolTip do campo
						"G6I_LEGASS" 	, ; // [03] C identificador (ID) do Field
						"BT" 			, ; // [04] C Tipo do campo
						1 				, ; // [05] N Tamanho do campo
						0 				, ; // [06] N Decimal do campo
						{||Tur039Leg()}	, ; // [07] B Code-block de validação do campo
						NIL 			, ; // [08] B Code-block de validação When do campoz
						NIL 			, ; // [09] A Lista de valores permitido do campo
						.F. 			, ; // [10] L Indica se o campo tem preenchimento obrigatório
						{||Tur039Sts()} , ;	// [11] B Code-block de inicializacao do campo
						NIL 			, ; // [12] L Indica se trata de um campo chave
						.T. 			, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
						.T. 			) 	// [14] L Indica se o campo é virtual
	
Else

	oStruG6I:AddField( ; // Ord. Tipo Desc.
						"TMP_OK" 	, ; // [01] C Nome do Campo
						"00"		, ; // [02] C Ordem
						""			, ; // [03] C Titulo do campo
						""	, 		; // [04] C Descrição do campo
						NIL			, ; // [05] A Array com Help
						"L" 		, ; // [06] C Tipo do campo
						NIL			, ; // [07] C Picture
						NIL 		, ; // [08] B Bloco de Picture Var
						"" 			, ; // [09] C Consulta F3
						.T. 		, ; // [10] L Indica se o campo é editável
						NIL 		, ; // [11] C Pasta do campo
						NIL 		, ; // [12] C Agrupamento do campo
						NIL 		, ; // [13] A Lista de valores permitido do campo (Combo)
						NIL 		, ; // [14] N Tamanho Máximo da maior opção do combo
						NIL 		, ; // [15] C Inicializador de Browse
						.T. 		, ; // [16] L Indica se o campo é virtual
						NIL 		) 	// [17] C Picture Variável
	
	oStruG6I:AddField( ;
						"G6I_LEGASS" 	, ; // [01] C Nome do Campo
						"01" 			, ; // [02] C Ordem
						"" 				, ; // [03] C Titulo do campo
						""				, ; // [04] C Descrição do campo
						{}				, ; // [05] A Array com Help
						"BT" 			, ; // [06] C Tipo do campo
						"" 				, ; // [07] C Picture
						NIL 			, ; // [08] B Bloco de Picture Var
						NIL 			, ; // [09] C Consulta F3
						.F. 			, ; // [10] L Indica se o campo é editável
						"" 				, ; // [11] C Pasta do campo
						NIL 			, ; // [12] C Agrupamento do campo
						NIL 			, ; // [13] A Lista de valores permitido do caadampo (Combo)
						NIL 			, ; // [14] N Tamanho Máximo da maior opção do combo
						NIL 			, ; // [15] C Inicializador de Browse
						.T. 			, ; // [16] L Indica se o campo é virtual
						NIL 			) 	// [17] C Picture Variável

EndIf

Return()

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA39MEsAsMts
Função que efetua a desassociação das apurações de metas - atualizando em massa a tabela G6M - no momento em 
que a conciliação é excluída. Opção do MenuDef. Ações Relacionadas > Excluir

@type function

@param	oMdlG6I:	Objeto. Objeto da Classe FwFormGridModel (G6I_ITENS) 
		nLine:		Numérico. Nro da Linha posicionada no grid do objeto oMdlG6I

@return lRet:	Lógico. .t. atualização efetuada com sucesso.

@example
lRet := TA39MEsAsMts(oMdlG6I,nLine)

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Function TA39MEsAsMts(oMdlG6I,nLine)

Local lRet	:= .T.

Local cSts	:= ""

cSts := "UPDATE " + chr(13)
cSts += "	" + RetSQLName("G6M") + chr(13)
cSts += "SET " + chr(13)
cSts += "	G6M_FILCON = '', " + chr(13)
cSts += "	G6M_CONCIL = '', " + chr(13)
cSts += "	G6M_FATMET = '', " + chr(13)
cSts += "	G6M_ITFAT = '' " + chr(13)
cSts += "WHERE " + chr(13)
cSts += "	G6M_FILCON = '" + oMdlG6I:GetValue("G6I_FILIAL",nLine) + "' " + chr(13)
cSts += "	AND G6M_FATMET = '" + oMdlG6I:GetValue("G6I_FATURA",nLine) + "' " + chr(13)
cSts += "	AND G6M_ITFAT = '" + oMdlG6I:GetValue("G6I_ITEM",nLine) + "' " + chr(13)
cSts += "	AND G6M_CONCIL = '" + oMdlG6I:GetValue("G6I_CONCIL",nLine) + "' " + chr(13)
cSts += IIF( TCSrvType() == "AS/400", "	AND @DELETED@ = ' '", "	AND D_E_L_E_T_ = ' '" )

lRet := TCSQLExec( cSts ) >= 0

Return(lRet)

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA39MEsAsMts
Função que efetua a desassociação das apurações de metas através da opção de formulário (tela de Conciliação) em
Outras Ações > Desassociar

@type function

@param	oModel:	Objeto. Objeto da Classe FwFormModel
		
@return lRet:	Lógico. .t. atualização efetuada com sucesso.

@example
TA39MDesMetas(oModel)

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Function TA39MDesMetas(oModel)

Local oModelG6I	:= oModel:GetModel("G6I_ITENS")
Local oModelG6M	:= oModel:GetModel("G6M_ITENS")
Local lRet			:= .T.
Local nI			:= 0
Local nY			:= 0

For nI := 1 to oModelG6I:Length()
	
	If ( oModelG6I:GetValue("TMP_OK",nI) .And. oModelG6I:GetValue("G6I_META",nI) == "1" )
		
		oModelG6I:GoLine(nI)
		//Estorno da Associação de Meta. Atualiza os registros de G6M  
		lRet := TA39MEsAsMts(oModelG6I,nI)
		//Estorno da Conciliação de Meta. Atualiza os registros de G6I
		lRet := Tur39EsG6I( oModel )
		
	EndIf
	
Next nI

Return lRet

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA39MVldMetas
Função que efetua algumas validações antes de aprovar a meta associada ao item da fatura. As validações são:
	- O Valor da apuração de meta não pode ser diferente do valor líquido do item da fatura
	- A apuração deve estar liberada para efetuar a aprovação
	- A apuração de meta não pode ter uma conciliação que fora efetivada previamente.  

@type function

@param	oModelG6I:	Objeto. Objeto da Classe FwFormGridModel (G6I_ITENS)
		
@return lRet:	Lógico. .t. validado com sucesso.

@example
lRet := TA39MVldMetas(oModelG6I)

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Function TA39MVldMetas(oModelG6I)

Local lRet		:= .T.

Local cChave	:= ""
Local cMsg		:= ""
Local cMsgSolu	:= ""
Local cRet		:= ""

Local nI		:= 0	

G6M->(DbSetOrder(2))	//G6M_FILIAL+G6M_FATMET+G6M_ITFAT+G6M_CONCIL

For nI := 1 to oModelG6I:Length()
	
	If ( oModelG6I:GetValue("TMP_OK", nI) )
		
		cChave := PadR(oModelG6I:GetValue("G6I_FILIAL",nI),TamSx3("G6M_FILCON")[1])
		cChave += PadR(oModelG6I:GetValue("G6I_FATURA",nI),TamSx3("G6M_FATMET")[1])
		cChave += PadR(oModelG6I:GetValue("G6I_ITEM",nI),TamSx3("G6M_ITFAT")[1])
		cChave += PadR(oModelG6I:GetValue("G6I_CONCIL",nI),TamSx3("G6M_CONCIL")[1])
		
		If ( G6M->(DbSeek(cChave)) )
			
			If ( G6M->G6M_TOTAL <> oModelG6I:GetValue("G6I_VLRLIQ",nI) )
				
				lRet := .f.
				
				cMsg := STR0005 + Alltrim(G6M->G6M_CODAPU)	//"A apuração de metas " 
				cMsg += STR0006								//" não possui o mesmo valor que o item da fatura " 
				cMsg += Alltrim(oModelG6I:GetValue("G6I_FATURA",nI)) + "/" 
				cMsg += Alltrim(oModelG6I:GetValue("G6I_ITEM",nI))
				
				cMsgSolu := STR0007 + chr(13)				//"Ajuste o valor da apuração. "
				cMsgSolu += STR0008							//"O Valor do item da fatura é " 
				cMsgSolu += Transform(oModelG6I:GetValue("G6I_VLRLIQ",nI),PesqPict("G6I","G6I_VLRLIQ")) + CHR(13)
				cMsgSolu += STR0009							//"O Valor da apuração de metas é "
				cMsgSolu += Transform(G6M->G6M_TOTAL,PesqPict("G6I","G6I_VLRLIQ"))
				
				FwAlertHelp(cMsg,cMsgSolu,STR0010)		//"Atenção"
				
				Exit
				
			EndIf
			
			If ( lRet )

				cRet := TA43SeekG81("G81_STATUS",G6M->G6M_FILIAL,G6M->G6M_CODAPU,G6M->G6M_SEGNEG)
				
				If ( Empty(cRet) )
					
					lRet := .f.
				
					cMsg := STR0005 + Alltrim(G6M->G6M_CODAPU)		//"A apuração de metas " 
					cMsg += STR0011									//" que foi conciliada com o item da fatura "
					cMsg += Alltrim(oModelG6I:GetValue("G6I_FATURA",nI)) + "/" 
					cMsg += Alltrim(oModelG6I:GetValue("G6I_ITEM",nI)) + ","
					cMsg += STR0012									//" não foi liberada." 
					
					cMsgSolu := STR0013								//"Somente os itens de fatura conciliados com"
					cMsgSolu += STR0014 + chr(13)					//" Apurações Liberadas poderão ser aprovadas."
					cMsgSolu += STR0015								//"Na rotina de Apuração de Receitas de Metas, libere a apuração mencionada." 
					
					FwAlertHelp(cMsg,cMsgSolu,STR0010)//"Atenção"
					Exit
				
				ElseIf ( cRet == "2" )
					
					cMsg := STR0005 + Alltrim(G6M->G6M_CODAPU)		//"A apuração de metas "
					cMsg += STR0011									//" que foi conciliada com o item da fatura "
					cMsg += Alltrim(oModelG6I:GetValue("G6I_FATURA",nI)) + "/" 
					cMsg += Alltrim(oModelG6I:GetValue("G6I_ITEM",nI)) + ","
					cMsg += STR0016									//" foi efetivada."
					
					cMsgSolu := STR0017								//"A fatura aérea/item não pode estar efetivado para desaprovar."
					 
				Endif
				
			EndIf
			
		EndIf
		
	EndIf
	
Next nI

Return(lRet)

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA39MTtlConcil
Função que retorna o total das apurações de metas de uma determinada fatura e fornecedor

@type function

@param	cFatura:	Caractere. Nro da Fatura Aérea
		cCodFor:	Caractere. Código do Fornecedor da Fatura Aérea e da Meta
		cLojFor:	Caractere. Loja do Fornecedor da Fatura Aérea e da Meta
		cFilCon:	Caractere. Filial da Conciliação de metas	
		
@return nRet:	Numérico. Valor total das metas que foram conciliadas para um determinado fornecedor, de acordo
com a fatura informada

@example
nRet := TA39MTtlConcil(cFatura,cCodFor,cLojFor,cFilCon)

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Function TA39MTtlConcil(cFatura,cCodFor,cLojFor,cFilCon)

Local cNxtTab	:= GetNextAlias() 

Local nRet		:= 0

Default cFilCon	:= xFilial("G6J")

BeginSQL Alias cNxtTab

	SELECT
		SUM(G6M_TOTAL) TOTAL
	FROM
		%Table:G6M% G6M
	INNER JOIN
		%Table:G6L% G6L
	ON
		G6L_FILIAL = G6M_FILIAL
		AND G6L_CODAPU = G6M_CODAPU
		AND G6L_TPAPUR = '2'
		AND G6L_FORNEC = %Exp:cCodFor%
		AND G6L_LJFORN = %Exp:cLojFor%
		AND G6L.%NotDel%
	INNER JOIN
		%Table:G6I% G6I
	ON
		G6I_FILIAL = G6M_FILCON
		AND G6I_FATURA = G6M_FATMET
		AND G6I_ITEM = G6M_ITFAT
		AND G6I_CONCIL = G6M_CONCIL
		AND G6I_SITUAC = '3'
		AND G6I.%NotDel%
	WHERE
		G6M_FILCON = %Exp:cFilCon%
		AND G6M_FATMET = %Exp:cFatura%
		AND G6M_CONCIL <> ''
		AND G6M.%NotDel%

EndSQL

nRet := (cNxtTab)->TOTAL

(cNxtTab)->(DbCloseArea())

Return(nRet)

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA39MItNFS
Função que valida parâmetros fiscais e também monta array dos Itens da Nota Fiscal de saída

@type function

@param	aItensNFS:	Array. Array passado por referência para montagem futura da nota fiscal de saída. 
		oModel:		Objeto. Objeto da Classe FwFormModel
		
@return lRet:	Lógico. .t. Se o Parâmetro fiscal do produto da meta e classificação do acordo de meta foi 
validado com sucesso

@example
lRet := TA39MItNFS(aItensNFS, oModel)

@author Fernando Radu Muscalu
@since 28/12/2016
@version 1.0

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Function TA39MItNFS(aItensNFS, oModel,cFornec,cLoja)

Local oModelG6M	:= oModel:GetModel("G6M_ITENS")
Local oModelG81	:= oModel:GetModel("G81_ITENS")

Local cMsg		:= ""

Local nI		:= 0
Local nX		:= 0

Local aParFis	:= {}
Local aFldMsg	:= {}
	
Local lRet		:= .T.

For nI := 1 to oModelG6M:Length()
	
	oModelG6M:GoLine(nI)
	
	For nX := 1 to oModelG81:Length()
	
		aParFis := T35PesqPFF(cFilAnt,;	//nÃO ALIMENTOU O FILREF. verificar o TURA043
								oModelG6M:GetValue("G6M_TIPOAC"),;	
								"",;								//parametros fiscais de Metas utiliza qualquer segmento 
								oModelG81:GetValue("G81_CODPRD",nX),;
								"2",;
								cFornec,;
								cLoja)

		//Verifica se o produto possui código de produto cadastrado nos parametros fiscais e financeiros
		If ( Len(aParFis) > 0 .And. !Empty(aParFis[4]) )
			
			TA42AddItNf(aItensNFS,; 
						oModelG6M:GetValue("G6M_FILREF"),;
						aParFis[3],; 
						oModelG6M:GetValue( 'G6M_NATURE' ),; 
						aParFis[4],; 
						aParFis[2],; 
						oModelG81:GetValue( "G81_VALOR", nX )  )
		Else
			
			aFldMsg := { oModelG6M:GetValue("G6M_TIPOAC"),; 
						oModelG6M:GetValue("G6M_SEGNEG"),; 
						oModelG81:GetValue("G81_CODPRD",nX) }
			
			cMsg	:= STR0018	//"Não foi localizado o parametro fiscal e financeiro para a "
			cMsg	+= STR0019	//"Classificação #1[Class]#, Seg. Neg. #2[Segmento]# e Produto #3[Produto]#"
						
			FwAlertHelp(	i18N(cMsg,aFldMsg),;
							STR0020,;	//"Cadastre o parametro fiscal e financeiro."
							STR0010)	//"Atenção"
			lRet := .F.
		
		EndIf
		
		If (!lRet)
			Exit
		EndIf	
		
	Next nX
	
	If (!lRet)
		Exit
	EndIf
	
Next nI	

Return(lRet)
