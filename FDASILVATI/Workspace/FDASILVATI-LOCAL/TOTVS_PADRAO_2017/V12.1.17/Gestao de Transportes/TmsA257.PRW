#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'Protheus.ch'
#INCLUDE 'TMSA257.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA257  ³ Autor ³ Valdemar Roberto      ³ Data ³ 06.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Previa do Contrato a Pagar por Período                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA257()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA257()
Local oBrowse := Nil

Private aRotina := MenuDef()

oBrowse:= FWMBrowse():New()   
oBrowse:SetAlias("SA2")
oBrowse:SetMenuDef("TMSA257")
oBrowse:SetDescription(STR0001)	//-- Previa do Contrato a Pagar por Período
oBrowse:Activate()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Menudef   ³ Autor ³ Valdemar Roberto     ³ Data ³ 09.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu do browse                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Menudef()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Menudef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION "PesqBrw"         OPERATION 1 ACCESS 0	//-- Pesquisar
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.TMSA257" OPERATION 2 ACCESS 0	//-- Visualizar
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.TMSA257" OPERATION 3 ACCESS 0	//-- Incluir
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.TMSA257" OPERATION 4 ACCESS 0	//-- Alterar
ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.TMSA257" OPERATION 5 ACCESS 0	//-- Excluir

Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ModelDef ³ Autor ³ Valdemar Roberto     ³ Data ³ 08.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define modelo de dados                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ModelDef()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ModelDef()
Local oModel     := Nil
Local oStruMdFor := FWFormStruct(1,"SA2",{|cCampo| AllTrim(cCampo) + "|" $ "A2_FILIAL|A2_COD|A2_LOJA|A2_NOME|"})
Local oStruMdVia := FWFormStruct(1,"DTR",{|cCampo| AllTrim(cCampo) + "|" $ "DTR_FILIAL|DTR_FILORI|DTR_VIAGEM|DTR_CODVEI|DTR_CODRB1|DTR_CODRB2|DTR_CODRB3|DTR_CODFOR|DTR_LOJFOR|"})
Local oStruMdDes := FWFormStruct(1,"SDG",{|cCampo| AllTrim(cCampo) + "|" $ "DG_FILIAL|DG_FILORI|DG_VIAGEM|DG_CODVEI|DG_DOC|DG_ITEM|DG_EMISSAO|DG_DATVENC|DG_CODDES|DG_DESCRI|DG_CODFOR|DG_LOJFOR|DG_STATUS|DG_SALDO|"})
Local oStruMdVaz := FWFormStruct(1,"SDG",{|cCampo| AllTrim(cCampo) + "|" $ "DG_FILIAL|DG_FILORI|DG_VIAGEM|DG_CODVEI|DG_DOC|DG_ITEM|DG_EMISSAO|DG_DATVENC|DG_CODDES|DG_DESCRI|DG_CODFOR|DG_LOJFOR|DG_STATUS|DG_SALDO|"})

//-- Cria campo do tipo lógico no fornecedor
oStruMdFor:AddField("Tod Viagem"			, ;	//-- Titulo do campo
					"Todas Viagens"			, ;	//-- ToolTip do campo
					"ALLVIA"				, ;	//-- Nome do Campo
					"L"						, ;	//-- Tipo do campo
					1			 			, ;	//-- Tamanho do campo
					0						, ;	//-- Decimal do campo
					Nil						, ;	//-- Code-block de validação do campo
					Nil						, ;	//-- Code-block de validação When do campo
					{} 						, ;	//-- Lista de valores permitido do campo
					.F.						, ;	//-- Indica se o campo tem preenchimento obrigatório
					{|| .F.}				, ;	//-- Code-block de inicializacao do campo
					Nil 					, ;	//-- Indica se trata de um campo chave
					Nil 					, ;	//-- Indica se o campo pode receber valor em uma operação de update.
					.T. 					)	//-- Indica se o campo é virtual

//-- Cria campo do tipo lógico na viagem
oStruMdVia:AddField(""				, ;	//-- Titulo do campo
					""				, ;	//-- ToolTip do campo
					"MRKVIA"		, ;	//-- Nome do Campo
					"L"				, ;	//-- Tipo do campo
					1			 	, ;	//-- Tamanho do campo
					0				, ;	//-- Decimal do campo
					Nil				, ;	//-- Code-block de validação do campo
					Nil				, ;	//-- Code-block de validação When do campo
					{} 				, ;	//-- Lista de valores permitido do campo
					.F.				, ;	//-- Indica se o campo tem preenchimento obrigatório
					{|| .F.}		, ;	//-- Code-block de inicializacao do campo
					Nil 			, ;	//-- Indica se trata de um campo chave
					Nil 			, ;	//-- Indica se o campo pode receber valor em uma operação de update.
					.T. 			)	//-- Indica se o campo é virtual

//-- Cria campo do tipo botão na despesa por viagem
oStruMdDes:AddField("Retira"		, ;	//-- Titulo do campo
					"Retira Viagem"	, ;	//-- ToolTip do campo
					"BUTDES"		, ;	//-- Nome do Campo
					"BT"			, ;	//-- Tipo do campo
					20			 	, ;	//-- Tamanho do campo
					0				, ;	//-- Decimal do campo
					Nil				, ;	//-- Code-block de validação do campo
					Nil				, ;	//-- Code-block de validação When do campo
					{} 				, ;	//-- Lista de valores permitido do campo
					.F.				, ;	//-- Indica se o campo tem preenchimento obrigatório
					{|| "LIQCHECK"}	, ;	//-- Code-block de inicializacao do campo
					Nil 			, ;	//-- Indica se trata de um campo chave
					Nil 			, ;	//-- Indica se o campo pode receber valor em uma operação de update.
					.T. 			)	//-- Indica se o campo é virtual

//-- Cria campos do tipo botão na despesa vazia
oStruMdVaz:AddField("Aloca"			, ;	//-- Titulo do campo
					"Aloca Viagem"	, ;	//-- ToolTip do campo
					"BUTVAZ"		, ;	//-- Nome do Campo
					"BT"			, ;	//-- Tipo do campo
					20			 	, ;	//-- Tamanho do campo
					0				, ;	//-- Decimal do campo
					Nil				, ;	//-- Code-block de validação do campo
					Nil				, ;	//-- Code-block de validação When do campo
					{} 				, ;	//-- Lista de valores permitido do campo
					.F.				, ;	//-- Indica se o campo tem preenchimento obrigatório
					{|| "LIQCHECK"}	, ;	//-- Code-block de inicializacao do campo
					Nil 			, ;	//-- Indica se trata de um campo chave
					Nil 			, ;	//-- Indica se o campo pode receber valor em uma operação de update.
					.T. 			)	//-- Indica se o campo é virtual
oStruMdVaz:AddField("Separa"		, ;	//-- Titulo do campo
					"Separa Despesa", ;	//-- ToolTip do campo
					"SEPVAZ"		, ;	//-- Nome do Campo
					"BT"			, ;	//-- Tipo do campo
					20			 	, ;	//-- Tamanho do campo
					0				, ;	//-- Decimal do campo
					Nil				, ;	//-- Code-block de validação do campo
					Nil				, ;	//-- Code-block de validação When do campo
					{} 				, ;	//-- Lista de valores permitido do campo
					.F.				, ;	//-- Indica se o campo tem preenchimento obrigatório
					{|| "DESTINOS"}	, ;	//-- Code-block de inicializacao do campo
					Nil 			, ;	//-- Indica se trata de um campo chave
					Nil 			, ;	//-- Indica se o campo pode receber valor em uma operação de update.
					.T. 			)	//-- Indica se o campo é virtual
oStruMdVaz:AddField("Agrupa"		, ;	//-- Titulo do campo
					"Agrupa Despesa", ;	//-- ToolTip do campo
					"AGRVAZ"		, ;	//-- Nome do Campo
					"BT"			, ;	//-- Tipo do campo
					20			 	, ;	//-- Tamanho do campo
					0				, ;	//-- Decimal do campo
					Nil				, ;	//-- Code-block de validação do campo
					Nil				, ;	//-- Code-block de validação When do campo
					{} 				, ;	//-- Lista de valores permitido do campo
					.F.				, ;	//-- Indica se o campo tem preenchimento obrigatório
					{|| "BUDGETY"}	, ;	//-- Code-block de inicializacao do campo
					Nil 			, ;	//-- Indica se trata de um campo chave
					Nil 			, ;	//-- Indica se o campo pode receber valor em uma operação de update.
					.T. 			)	//-- Indica se o campo é virtual
oStruMdVaz:AddField("Div"			, ;	//-- Titulo do campo
					"Dividida"		, ;	//-- ToolTip do campo
					"DIVVAZ"		, ;	//-- Nome do Campo
					"BT"			, ;	//-- Tipo do campo
					20			 	, ;	//-- Tamanho do campo
					0				, ;	//-- Decimal do campo
					Nil				, ;	//-- Code-block de validação do campo
					Nil				, ;	//-- Code-block de validação When do campo
					{} 				, ;	//-- Lista de valores permitido do campo
					.F.				, ;	//-- Indica se o campo tem preenchimento obrigatório
					{|| "PCOFXCANCEL"}	, ;	//-- Code-block de inicializacao do campo
					Nil 			, ;	//-- Indica se trata de um campo chave
					Nil 			, ;	//-- Indica se o campo pode receber valor em uma operação de update.
					.T. 			)	//-- Indica se o campo é virtual

//-- Cria campo do tipo numerico nas despesas por viagem
oStruMdDes:AddField("Linha"					, ;	//-- Titulo do campo
					"Linha Des Vazia"		, ;	//-- ToolTip do campo
					"DG_LINVAZ"				, ;	//-- Nome do Campo
					"N"						, ;	//-- Tipo do campo
					8			 			, ;	//-- Tamanho do campo
					0						, ;	//-- Decimal do campo
					Nil						, ;	//-- Code-block de validação do campo
					Nil						, ;	//-- Code-block de validação When do campo
					{} 						, ;	//-- Lista de valores permitido do campo
					.F.						, ;	//-- Indica se o campo tem preenchimento obrigatório
					Nil						, ;	//-- Code-block de inicializacao do campo
					Nil 					, ;	//-- Indica se trata de um campo chave
					Nil 					, ;	//-- Indica se o campo pode receber valor em uma operação de update.
					.T. 					)	//-- Indica se o campo é virtual

//-- Cria campo do tipo numerico nas despesas vazias
oStruMdVaz:AddField("Linha"					, ;	//-- Titulo do campo
					"Linha Mae"				, ;	//-- ToolTip do campo
					"DG_LINMAE"				, ;	//-- Nome do Campo
					"N"						, ;	//-- Tipo do campo
					8			 			, ;	//-- Tamanho do campo
					0						, ;	//-- Decimal do campo
					Nil						, ;	//-- Code-block de validação do campo
					Nil						, ;	//-- Code-block de validação When do campo
					{} 						, ;	//-- Lista de valores permitido do campo
					.F.						, ;	//-- Indica se o campo tem preenchimento obrigatório
					Nil						, ;	//-- Code-block de inicializacao do campo
					Nil 					, ;	//-- Indica se trata de um campo chave
					Nil 					, ;	//-- Indica se o campo pode receber valor em uma operação de update.
					.T. 					)	//-- Indica se o campo é virtual

oModel := MPFormModel():New("TMSA257",/*bPreValidacao*/,{|oMdl| TMSA257Vld(oMdl)} /*bPosValid*/,{|oMdl| TMSA257Grv(oMdl)} /*bCommit*/,/*bCancel*/)
oModel:SetDescription(STR0001)	//-- Previa do Contrato a Pagar por Período
oModel:AddFields("MdFieldFor",,oStruMdFor,,,)
oModel:GetModel("MdFieldFor"):SetDescription(STR0008)	//-- Fornecedor
oModel:SetPrimaryKey({"A2_COD","A2_LOJA"})

oModel:AddGrid("MdGridVia","MdFieldFor",oStruMdVia,/*bLinePre*/,/*nLinePost*/,/*bPre*/,/*bPos*/,/*BLoad*/)
oModel:SetRelation("MdGridVia",{{'DTR_FILIAL','xFilial("DTR")'},{'DTR_CODFOR','A2_COD'},{'DTR_LOJFOR','A2_LOJA'}},DTR->(IndexKey(7)))
oModel:GetModel("MdGridVia"):SetNoInsertLine(.T.)
oModel:GetModel("MdGridVia"):SetNoDeleteLine(.T.)
oModel:GetModel("MdGridVia"):SetDescription(STR0009)	//-- Viagens
oModel:GetModel("MdGridVia"):SetOptional(.T.)
oModel:GetModel("MdGridVia"):SetOnlyQuery(.T.)
oModel:GetModel("MdGridVia"):SetLoadFilter({{"DTR_VIAGEM","MV_PAR01",MVC_LOADFILTER_GREATER_EQUAL},;
											{"DTR_VIAGEM","MV_PAR02",MVC_LOADFILTER_LESS_EQUAL}})

oModel:AddGrid("MdGridDes","MdGridVia",oStruMdDes,/*bLinePre*/,/*nLinePost*/,/*bPre*/,/*bPos*/,/*BLoad*/)
oModel:SetRelation("MdGridDes",{{'DG_FILIAL','xFilial("SDG")'},{'DG_FILORI','DTR_FILORI'},{'DG_VIAGEM','DTR_VIAGEM'}},SDG->(IndexKey(5)))
oModel:GetModel("MdGridDes"):SetNoInsertLine(.T.)
oModel:GetModel("MdGridDes"):SetNoDeleteLine(.T.)
oModel:GetModel("MdGridDes"):SetDescription(STR0010)	//-- Despesas Vinculadas a Viagem
oModel:GetModel("MdGridDes"):SetOptional(.T.)
oModel:GetModel("MdGridDes"):SetOnlyQuery(.T.)
oModel:GetModel("MdGridDes"):SetLoadFilter({{"DG_VIAGEM","Space(Len(SDG->DG_VIAGEM))",MVC_LOADFILTER_NOT_EQUAL},;
											{"DG_STATUS","{'1','2'}",MVC_LOADFILTER_IS_CONTAINED}})

oModel:AddGrid("MdGridVaz","MdFieldFor",oStruMdVaz,/*bLinePre*/,/*nLinePost*/,/*bPre*/,/*bPos*/,/*BLoad*/)
oModel:SetRelation("MdGridVaz",{{'DG_FILIAL','xFilial("SDG")'},{'DG_CODFOR','A2_COD'},{'DG_LOJFOR','A2_LOJA'}},SDG->(IndexKey(9)))
oModel:GetModel("MdGridVaz"):SetNoInsertLine(.T.)
oModel:GetModel("MdGridVaz"):SetNoDeleteLine(.T.)
oModel:GetModel("MdGridVaz"):SetDescription(STR0011)	//-- Despesas nao Vinculadas à Viagem
oModel:GetModel("MdGridVaz"):SetOptional(.T.)
oModel:GetModel("MdGridVaz"):SetOnlyQuery(.T.)
oModel:GetModel("MdGridVaz"):SetLoadFilter({{"DG_VIAGEM","Space(Len(SDG->DG_VIAGEM))",MVC_LOADFILTER_EQUAL},;
											{"DG_STATUS","{'1','2'}",MVC_LOADFILTER_IS_CONTAINED}})

//-- Calcula prévia do frete e impostos
oModel:SetActivate({|oModel| TMSA257Cal(oModel,1)})

Return oModel

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ViewDef   ³ Autor ³ Valdemar Roberto     ³ Data ³ 08.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define tela                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ViewDef()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ViewDef()
Local oView      := Nil
Local oModel     := FwLoadModel("TMSA257")
Local oStruVwFor := FWFormStruct(2,"SA2",{|cCampo| AllTrim(cCampo) + "|" $ "A2_FILIAL|A2_COD|A2_LOJA|A2_NOME|"})
Local oStruVwVia := FWFormStruct(2,"DTR",{|cCampo| AllTrim(cCampo) + "|" $ "DTR_FILIAL|DTR_FILORI|DTR_VIAGEM|DTR_CODVEI|DTR_CODRB1|DTR_CODRB2|DTR_CODRB3|DTR_CODFOR|DTR_LOJFOR|"})
Local oStruVwDes := FWFormStruct(2,"SDG",{|cCampo| AllTrim(cCampo) + "|" $ "DG_FILIAL|DG_FILORI|DG_VIAGEM|DG_CODVEI|DG_DOC|DG_ITEM|DG_EMISSAO|DG_DATVENC|DG_CODDES|DG_DESCRI|DG_CODFOR|DG_LOJFOR|DG_STATUS|DG_SALDO|"})
Local oStruVwVaz := FWFormStruct(2,"SDG",{|cCampo| AllTrim(cCampo) + "|" $ "DG_FILIAL|DG_FILORI|DG_VIAGEM|DG_CODVEI|DG_DOC|DG_ITEM|DG_EMISSAO|DG_DATVENC|DG_CODDES|DG_DESCRI|DG_CODFOR|DG_LOJFOR|DG_STATUS|DG_SALDO|"})

oStruVwFor:SetProperty("*",MVC_VIEW_CANCHANGE,.F.)
oStruVwVia:SetProperty("*",MVC_VIEW_CANCHANGE,.F.)
oStruVwDes:SetProperty("*",MVC_VIEW_CANCHANGE,.F.)
oStruVwVaz:SetProperty("*",MVC_VIEW_CANCHANGE,.F.)

oStruVwFor:SetProperty("*",MVC_VIEW_FOLDER_NUMBER," ")

//-- Ajusta ordem dos campos no Grid de despesas por viagem
oStruVwDes:SetProperty("DG_DOC"    ,MVC_VIEW_ORDEM,"02")
oStruVwDes:SetProperty("DG_ITEM"   ,MVC_VIEW_ORDEM,"03")
oStruVwDes:SetProperty("DG_EMISSAO",MVC_VIEW_ORDEM,"04")
oStruVwDes:SetProperty("DG_DATVENC",MVC_VIEW_ORDEM,"05")
oStruVwDes:SetProperty("DG_CODDES" ,MVC_VIEW_ORDEM,"06")
oStruVwDes:SetProperty("DG_DESCRI" ,MVC_VIEW_ORDEM,"07")
oStruVwDes:SetProperty("DG_SALDO"  ,MVC_VIEW_ORDEM,"08")

//-- Ajusta ordem dos campos no Grid de despesas vazias
oStruVwVaz:SetProperty("DG_DOC"    ,MVC_VIEW_ORDEM,"05")
oStruVwVaz:SetProperty("DG_ITEM"   ,MVC_VIEW_ORDEM,"06")
oStruVwVaz:SetProperty("DG_EMISSAO",MVC_VIEW_ORDEM,"07")
oStruVwVaz:SetProperty("DG_DATVENC",MVC_VIEW_ORDEM,"08")
oStruVwVaz:SetProperty("DG_CODDES" ,MVC_VIEW_ORDEM,"09")
oStruVwVaz:SetProperty("DG_DESCRI" ,MVC_VIEW_ORDEM,"10")
oStruVwVaz:SetProperty("DG_SALDO"  ,MVC_VIEW_ORDEM,"11")

//-- Cria campo do tipo lógico no fornecedor
oStruVwFor:AddField("ALLVIA"				, ; //-- Nome do Campo
					"06"				 	, ; //-- Ordem
					"Tod Viagem"			, ; //-- Titulo do campo
					"Todas Viagens"			, ; //-- Descrição do campo
					{" "}					, ; //-- Array com Help
					"L"						, ; //-- Tipo do campo
					""						, ; //-- Picture
					Nil						, ; //-- Bloco de Picture Var
					""						, ; //-- Consulta F3
					.T.						, ; //-- Indica se o campo é editável
					" "						, ; //-- Pasta do campo
					Nil						, ; //-- Agrupamento do campo
					{ }						, ; //-- Lista de valores permitido do campo (Combo)
					Nil						, ; //-- Tamanho Maximo da maior opção do combo
					Nil						, ; //-- Inicializador de Browse
					.T.						, ; //-- Indica se o campo é virtual
					Nil						)   //-- Picture Variável

//-- Cria campo do tipo lógico na viagem
oStruVwVia:AddField("MRKVIA"			, ; //-- Nome do Campo
					"01"			 	, ; //-- Ordem
					""					, ; //-- Titulo do campo
					""					, ; //-- Descrição do campo
					{" "}				, ; //-- Array com Help
					"L"					, ; //-- Tipo do campo
					""					, ; //-- Picture
					Nil					, ; //-- Bloco de Picture Var
					""					, ; //-- Consulta F3
					.T.					, ; //-- Indica se o campo é editável
					Nil					, ; //-- Pasta do campo
					Nil					, ; //-- Agrupamento do campo
					{ }					, ; //-- Lista de valores permitido do campo (Combo)
					Nil					, ; //-- Tamanho Maximo da maior opção do combo
					Nil					, ; //-- Inicializador de Browse
					.T.					, ; //-- Indica se o campo é virtual
					Nil					)   //-- Picture Variável

//-- Cria campo do tipo botão na despesa por viagem
oStruVwDes:AddField("BUTDES"		, ; //-- Nome do Campo
					"01"		 	, ; //-- Ordem
					"Retira"		, ; //-- Titulo do campo
					"Retira Viagem"	, ; //-- Descrição do campo
					{" "}			, ; //-- Array com Help
					"BT"			, ; //-- Tipo do campo
					"@BMP"			, ; //-- Picture
					Nil				, ; //-- Bloco de Picture Var
					""				, ; //-- Consulta F3
					.F.				, ; //-- Indica se o campo é editável
					Nil				, ; //-- Pasta do campo
					Nil				, ; //-- Agrupamento do campo
					{ }				, ; //-- Lista de valores permitido do campo (Combo)
					Nil				, ; //-- Tamanho Maximo da maior opção do combo
					Nil				, ; //-- Inicializador de Browse
					.T.				, ; //-- Indica se o campo é virtual
					Nil				)   //-- Picture Variável

//-- Cria campos do tipo botão na despesa vazia
oStruVwVaz:AddField("BUTVAZ"		, ; //-- Nome do Campo
					"01"		 	, ; //-- Ordem
					"Aloca"			, ; //-- Titulo do campo
					"Aloca Viagem"	, ; //-- Descrição do campo
					{" "}			, ; //-- Array com Help
					"BT"			, ; //-- Tipo do campo
					"@BMP"			, ; //-- Picture
					Nil				, ; //-- Bloco de Picture Var
					""				, ; //-- Consulta F3
					.F.				, ; //-- Indica se o campo é editável
					Nil				, ; //-- Pasta do campo
					Nil				, ; //-- Agrupamento do campo
					{ }				, ; //-- Lista de valores permitido do campo (Combo)
					Nil				, ; //-- Tamanho Maximo da maior opção do combo
					Nil				, ; //-- Inicializador de Browse
					.T.				, ; //-- Indica se o campo é virtual
					Nil				)   //-- Picture Variável
oStruVwVaz:AddField("SEPVAZ"		, ; //-- Nome do Campo
					"02"		 	, ; //-- Ordem
					"Separa"		, ; //-- Titulo do campo
					"Separa Despesa", ; //-- Descrição do campo
					{" "}			, ; //-- Array com Help
					"BT"			, ; //-- Tipo do campo
					"@BMP"			, ; //-- Picture
					Nil				, ; //-- Bloco de Picture Var
					""				, ; //-- Consulta F3
					.F.				, ; //-- Indica se o campo é editável
					Nil				, ; //-- Pasta do campo
					Nil				, ; //-- Agrupamento do campo
					{ }				, ; //-- Lista de valores permitido do campo (Combo)
					Nil				, ; //-- Tamanho Maximo da maior opção do combo
					Nil				, ; //-- Inicializador de Browse
					.T.				, ; //-- Indica se o campo é virtual
					Nil				)   //-- Picture Variável
oStruVwVaz:AddField("AGRVAZ"		, ; //-- Nome do Campo
					"03"		 	, ; //-- Ordem
					"Agrupa"		, ; //-- Titulo do campo
					"Agrupa Despesa", ; //-- Descrição do campo
					{" "}			, ; //-- Array com Help
					"BT"			, ; //-- Tipo do campo
					"@BMP"			, ; //-- Picture
					Nil				, ; //-- Bloco de Picture Var
					""				, ; //-- Consulta F3
					.F.				, ; //-- Indica se o campo é editável
					Nil				, ; //-- Pasta do campo
					Nil				, ; //-- Agrupamento do campo
					{ }				, ; //-- Lista de valores permitido do campo (Combo)
					Nil				, ; //-- Tamanho Maximo da maior opção do combo
					Nil				, ; //-- Inicializador de Browse
					.T.				, ; //-- Indica se o campo é virtual
					Nil				)   //-- Picture Variável
oStruVwVaz:AddField("DIVVAZ"		, ; //-- Nome do Campo
					"04"		 	, ; //-- Ordem
					"Div"			, ; //-- Titulo do campo
					"Dividida"		, ; //-- Descrição do campo
					{" "}			, ; //-- Array com Help
					"BT"			, ; //-- Tipo do campo
					"@BMP"			, ; //-- Picture
					Nil				, ; //-- Bloco de Picture Var
					""				, ; //-- Consulta F3
					.F.				, ; //-- Indica se o campo é editável
					Nil				, ; //-- Pasta do campo
					Nil				, ; //-- Agrupamento do campo
					{ }				, ; //-- Lista de valores permitido do campo (Combo)
					Nil				, ; //-- Tamanho Maximo da maior opção do combo
					Nil				, ; //-- Inicializador de Browse
					.T.				, ; //-- Indica se o campo é virtual
					Nil				)   //-- Picture Variável

//-- Cria campo do tipo numerico nas despesas por viagem
oStruVwDes:AddField("DG_LINVAZ"				, ; //-- Nome do Campo
					"99"				 	, ; //-- Ordem
					"Linha"					, ; //-- Titulo do campo
					"Linha Des Vazia"		, ; //-- Descrição do campo
					{" "}					, ; //-- Array com Help
					"N"						, ; //-- Tipo do campo
					""						, ; //-- Picture
					Nil						, ; //-- Bloco de Picture Var
					""						, ; //-- Consulta F3
					.T.						, ; //-- Indica se o campo é editável
					"1"						, ; //-- Pasta do campo
					Nil						, ; //-- Agrupamento do campo
					{ }						, ; //-- Lista de valores permitido do campo (Combo)
					Nil						, ; //-- Tamanho Maximo da maior opção do combo
					Nil						, ; //-- Inicializador de Browse
					.T.						, ; //-- Indica se o campo é virtual
					Nil						)   //-- Picture Variável

//-- Cria campo do tipo numerico nas despesas vazias
oStruVwVaz:AddField("DG_LINMAE"				, ; //-- Nome do Campo
					"99"				 	, ; //-- Ordem
					"Linha"					, ; //-- Titulo do campo
					"Linha Mae"				, ; //-- Descrição do campo
					{" "}					, ; //-- Array com Help
					"N"						, ; //-- Tipo do campo
					""						, ; //-- Picture
					Nil						, ; //-- Bloco de Picture Var
					""						, ; //-- Consulta F3
					.T.						, ; //-- Indica se o campo é editável
					"1"						, ; //-- Pasta do campo
					Nil						, ; //-- Agrupamento do campo
					{ }						, ; //-- Lista de valores permitido do campo (Combo)
					Nil						, ; //-- Tamanho Maximo da maior opção do combo
					Nil						, ; //-- Inicializador de Browse
					.T.						, ; //-- Indica se o campo é virtual
					Nil						)   //-- Picture Variável

oView := FWFormView():New()

oView:SetModel(oModel)

oStruVwVia:RemoveField("DTR_CODFOR")
oStruVwVia:RemoveField("DTR_LOJFOR")

oStruVwDes:RemoveField("DG_CODFOR")
oStruVwDes:RemoveField("DG_LOJFOR")
oStruVwDes:RemoveField("DG_FILORI")
oStruVwDes:RemoveField("DG_VIAGEM")
oStruVwDes:RemoveField("DG_STATUS")
oStruVwDes:RemoveField("DG_CODVEI")
oStruVwDes:RemoveField("DG_LINVAZ")

oStruVwVaz:RemoveField("DG_CODFOR")
oStruVwVaz:RemoveField("DG_LOJFOR")
oStruVwVaz:RemoveField("DG_FILORI")
oStruVwVaz:RemoveField("DG_VIAGEM")
oStruVwVaz:RemoveField("DG_STATUS")
oStruVwVaz:RemoveField("DG_CODVEI")
oStruVwVaz:RemoveField("DG_LINMAE")

oView:AddField("VwFieldFor",oStruVwFor,"MdFieldFor")
oView:CreateHorizontalBox("BoxFor",10)	//-- Cria box para o fornecedor
oView:SetOwnerView("VwFieldFor","BoxFor")

oView:AddGrid("VwGridVia",oStruVwVia,"MdGridVia")
oView:CreateHorizontalBox("BoxVia",50)	//-- Cria box para a viagem
oView:SetOwnerView("VwGridVia","BoxVia")
oView:EnableTitleView("VwGridVia",STR0009)	//-- Viagens

oView:AddGrid("VwGridDes",oStruVwDes,"MdGridDes")
oView:CreateHorizontalBox("BoxDes",40)	//-- Cria box para a despesa
oView:CreateVerticalBox("Vinculadas",50,"BoxDes")
oView:SetOwnerView("VwGridDes","Vinculadas")
oView:EnableTitleView("VwGridDes",STR0010)	//-- Despesas vinculadas a viagem

oView:AddGrid("VwGridVaz",oStruVwVaz,"MdGridVaz")
oView:CreateVerticalBox("NaoVinculadas",50,"BoxDes")
oView:SetOwnerView("VwGridVaz","NaoVinculadas")
oView:EnableTitleView("VwGridVaz",STR0011)	//-- Despesas nao vinculadas a viagem

//-- Define rotina de ação das marcações do fornecedor
oView:SetFieldAction("ALLVIA",{|oView,cIdForm,cIdCampo,cValue| TMSA257Mrk(oView,cIdForm,cIdCampo,cValue) } )

//-- Define tela tipo WEB
oView:SetContinuousForm()

//-- Define ação no duplo click
oView:SetViewProperty("VwGridDes","GRIDDOUBLECLICK",{{|oGrdView,cFieldName,nLineGrid,nLineModel| TMSA257Clk(oGrdView,cFieldName,nLineGrid,nLineModel)}})
oView:SetViewProperty("VwGridVaz","GRIDDOUBLECLICK",{{|oGrdView,cFieldName,nLineGrid,nLineModel| TMSA257Clk(oGrdView,cFieldName,nLineGrid,nLineModel)}})

//-- Acrescenta botões
oView:AddUserButton(STR0015,"",{|| TMSA257Pre()})	//-- Prévia da viagem

Return oView

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA257Mrk³ Autor ³ Valdemar Roberto     ³ Data ³ 12.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca/Desmarca todos os registros                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA257Mrk(oExp01,cExp01,cExp02,cExp03)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oExp01 := Objeto view                                        ³±±
±±³          ³ cExp01 := Nome do formulário                                 ³±±
±±³          ³ cExp02 := Nome do campo                                      ³±±
±±³          ³ cExp03 := Conteúdo do campo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA257Mrk(oView,cIdForm,cIdCampo,cValue)
Local nCntFor1 := 0
Local nQtdLin  := 0
Local oMdlVia  := oView:GetModel("MdGridVia")

DEFAULT oView    := Nil
DEFAULT cIdForm  := ""
DEFAULT cIdCampo := ""
DEFAULT cValue   := .T.

nQtdLin := oMdlVia:Length()

For nCntFor1 := 1 To nQtdLin
	oMdlVia:GoLine(nCntFor1)
	oMdlVia:LoadValue("MRKVIA",cValue)
Next nCntFor1

oMdlVia:GoLine(1)

oView:Refresh("VwGridVia")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA257Clk³ Autor ³ Valdemar Roberto     ³ Data ³ 12.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Vincula despesa a uma viagem                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA257Clk(oExp01,cExp01,nExp01,nExp02)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oExp01 := Grid view                                          ³±±
±±³          ³ cExp01 := Nome do campo                                      ³±±
±±³          ³ nExp01 := Linha do grid                                      ³±±
±±³          ³ nExp02 := Linha da model                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA257Clk(oGrdView,cFieldName,nLineGrid,nLineModel)
Local oModel  := FwModelActive()
Local oView   := FwViewActive()
Local oMdlVia := oModel:GetModel("MdGridVia")
Local oMdlDes := oModel:GetModel("MdGridDes")
Local oMdlVaz := oModel:GetModel("MdGridVaz")
Local nLinVaz := 0

DEFAULT oGrdView   := Nil
DEFAULT cFieldName := ""
DEFAULT nLineGrid  := 0
DEFAULT nLineModel := 0

//-- Altera propriedade de deleção e inserção de linhas
oModel:GetModel("MdGridDes"):SetNoInsertLine(.F.)
oModel:GetModel("MdGridDes"):SetNoDeleteLine(.F.)
oModel:GetModel("MdGridVaz"):SetNoInsertLine(.F.)
oModel:GetModel("MdGridVaz"):SetNoDeleteLine(.F.)

If cFieldName == "BUTVAZ"

	If oMdlVaz:IsDeleted()
		MsgAlert("Despesa excluida não pode ser alocada.","Atenção")
	Else
		//-- Captura linha da despesa vazia
		nLinVaz := oMdlVaz:GetLine()
	
		If oMdlDes:SeekLine({{"DG_LINVAZ",nLinVaz}},.T.)
			//-- Marca a linha da despesa por viagem como não deletada
			oMdlDes:UnDeleteLine() 
		Else
			//-- Adiciona e posiciona linha na despesa por viagem
			If Empty(oMdlDes:GetValue("DG_DOC",1))
				oMdlDes:GoLine(1)
			Else
				oMdlDes:Addline()
			EndIf
				
			//-- Carrega dados na linha da despesa por viagem
		   	oMdlDes:LoadValue("BUTDES"    ,oMdlVaz:GetValue("BUTVAZ"))
		   	oMdlDes:LoadValue("DG_FILIAL" ,oMdlVaz:GetValue("DG_FILIAL"))
		   	oMdlDes:LoadValue("DG_FILORI" ,oMdlVia:GetValue("DTR_FILORI"))
		   	oMdlDes:LoadValue("DG_VIAGEM" ,oMdlVia:GetValue("DTR_VIAGEM"))
		   	oMdlDes:LoadValue("DG_CODVEI" ,oMdlVia:GetValue("DTR_CODVEI"))
		   	oMdlDes:LoadValue("DG_DOC"    ,oMdlVaz:GetValue("DG_DOC"))
		   	oMdlDes:LoadValue("DG_ITEM"   ,oMdlVaz:GetValue("DG_ITEM"))
		   	oMdlDes:LoadValue("DG_EMISSAO",oMdlVaz:GetValue("DG_EMISSAO"))
		   	oMdlDes:LoadValue("DG_DATVENC",oMdlVaz:GetValue("DG_DATVENC"))
		   	oMdlDes:LoadValue("DG_CODDES" ,oMdlVaz:GetValue("DG_CODDES"))
		   	oMdlDes:LoadValue("DG_DESCRI" ,oMdlVaz:GetValue("DG_DESCRI"))
		   	oMdlDes:LoadValue("DG_CODFOR" ,oMdlVaz:GetValue("DG_CODFOR"))
		   	oMdlDes:LoadValue("DG_LOJFOR" ,oMdlVaz:GetValue("DG_LOJFOR"))
		   	oMdlDes:LoadValue("DG_STATUS" ,oMdlVaz:GetValue("DG_STATUS"))
		   	oMdlDes:LoadValue("DG_SALDO"  ,oMdlVaz:GetValue("DG_SALDO"))
		   	oMdlDes:LoadValue("DG_LINVAZ" ,nLinVaz)
		EndIf	
	
		//-- Marca a linha da despesa vazia como deletada
		oMdlVaz:DeleteLine() 
    EndIf

	oMdlVaz:GoLine(1)
 
ElseIf cFieldName == "BUTDES"

	If oMdlDes:IsDeleted()
		MsgAlert("Despesa excluida não pode ser retirada da viagem.","Atenção")
	Else
		//-- Captura e posiciona linha na despesa vazia
		nLinVaz := oMdlDes:GetValue("DG_LINVAZ")
		oMdlVaz:GoLine(nLinVaz)
	
		If oMdlVaz:IsDeleted()
			//-- Marca a linha da despesa vazia como não deletada
			oMdlVaz:UnDeleteLine() 
		EndIf	
	
		//-- Marca a linha da despesa por viagem como deletada
		oMdlDes:DeleteLine() 
	EndIf

	oMdlDes:GoLine(1)
	
ElseIf cFieldName == "SEPVAZ"

	If oMdlVaz:IsDeleted()
		MsgAlert("Despesa excluida não pode ser separada.","Atenção")
	Else
		TMSA257Sep()
	EndIf

	oMdlVaz:GoLine(1)
	
ElseIf cFieldName == "AGRVAZ"

	If oMdlVaz:IsDeleted()
		MsgAlert("Despesa excluida não pode ser agrupada.","Atenção")
	Else
		TMSA257Agr()
	EndIf

	oMdlVaz:GoLine(1)
	
EndIf

oView:Refresh("VwGridDes")
oView:Refresh("VwGridVaz")

//-- Volta propriedade de deleção e inserção de linhas
oModel:GetModel("MdGridDes"):SetNoInsertLine(.T.)
oModel:GetModel("MdGridDes"):SetNoDeleteLine(.T.)
oModel:GetModel("MdGridVaz"):SetNoInsertLine(.T.)
oModel:GetModel("MdGridVaz"):SetNoDeleteLine(.T.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA257Cal³ Autor ³ Valdemar Roberto     ³ Data ³ 12.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula prévia do frete                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA257Cal(oExp01,nExp01)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oExp01 := Objeto model                                       ³±±
±±³          ³ nExp01 := Linha inicial                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA257Cal(oModel,nLinIni)
Local nCntFor1 := 0
Local nGrupVei := 0		//-- verificar
Local aAreas   := {DTQ->(GetArea()),GetArea()}
Local aRet     := {}
Local aMsgErr  := {}	//-- verificar
Local aFrete   := {}	//-- verificar
Local aDiaHist := {}	//-- verificar
Local aVarBak  := {}
Local cSerOld  := ""	//-- verificar
Local lRet     := .T.
Local oMdlVia  := Nil
Local aVisErr  := {}

DEFAULT oModel  := FwModelActive()
DEFAULT nLinIni := 1

oMdlVia := oModel:GetModel("MdGridVia")

DTQ->(DbSetOrder(2))

For nCntFor1 := 1 To 1 //oMdlVia:Length()
	oMdlVia:GoLine(nCntFor1)

	If oMdlVia:GetValue("MRKVIA")

		If DTQ->(DbSeek(xFilial("DTQ") + oMdlVia:GetValue("DTR_FILORI") + oMdlVia:GetValue("DTR_VIAGEM")))

			//-- Calcula o frete
//					aRet := TMSCalFrePag(DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM,DTR->DTR_CODVEI,aMsgErr,.T.,aFrete,nGrupVei,,,@aDiaHist,cSerOld)
//					oView:GetModel("MdGridFor"):LoadValue("MRKFOR",.T.)
//			Processa({|lEnd| lRet := TMSA250Proc("DTY",3,DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM,,,aVisErr,mv_par07,,,,.F.,.F.)},"Gerando Contratos","Gerando ...",.F.)
TMSA250Mnt("DTY",0,3,,.F.)

		EndIf
		
	EndIf
	
Next nCntFor1

oMdlVia:GoLine(nLinIni)

AEval(aAreas,{|x,y| RestArea(x) })

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA257Sep³ Autor ³ Valdemar Roberto     ³ Data ³ 08.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Separa despesas                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA257Sep()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA257Sep()
Local aInfo    := {}
Local aPosObj  := {}
Local aObjects := {}
Local aSize    := MsAdvSize(.T.)
Local aButtons := {}
Local nOpca    := 0
Local nVlrNew  := 0
Local nVlrSld  := 0
Local nVlrRet  := 0
Local nLinMae  := 0
Local dDatVen  := CToD("")
Local oModel   := FwModelActive()
Local oMdlVaz  := oModel:GetModel("MdGridVaz")
Local oDlgDes
Local oVlrSld
Local oVlrRet
Local oDatVen

//-- Variáveis usadas para cópia da linha
Local xButVaz
Local cFilial  := ""
Local cFilOri  := ""
Local cViagem  := ""
Local cCodVei  := ""
Local cDoc     := ""
Local cItem    := ""
Local cCodDes  := ""
Local cDescri  := ""
Local cCodFor  := ""
Local cLojFor  := ""
Local cStatus  := ""
Local dEmissao := CToD("")

aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],1,1}
AAdd(aObjects,{100,100,.T.,.T.})
aPosObj := MsObjSize(aInfo,aObjects,.T.)

nVlrSld := oMdlVaz:GetValue("DG_SALDO")

DEFINE MSDIALOG oDlgDes FROM aSize[7],00 TO aSize[6]/2,aSize[5]/2 TITLE STR0007 PIXEL //-- Desmembramento de Despesas

	@ 11,005 SAY STR0012 SIZE 40,8 OF oDlgDes PIXEL //-- Saldo:
	@ 10,047 MSGet oVlrSld Var nVlrSld Picture PesqPict("SDG","DG_SALDO") SIZE 50,8 OF oDlgDes PIXEL WHEN .F.

	@ 31,005 SAY STR0013 SIZE 40,8 OF oDlgDes PIXEL //-- Valor Retirado:
	@ 30,047 MSGet oVlrRet Var nVlrRet Picture PesqPict("SDG","DG_TOTAL") VALID TMSA257Vld(nVlrSld,nVlrRet) SIZE 50,8 OF oDlgDes PIXEL WHEN .T.

	@ 51,005 SAY STR0014 SIZE 40,8 OF oDlgDes PIXEL //-- Vencimento:
	@ 50,047 MSGet oDatVen Var dDatVen Picture PesqPict("SDG","DG_DATVENC") VALID TMSA257Vld(,,dDatVen) SIZE 50,8 OF oDlgDes PIXEL WHEN .T.

	DEFINE SBUTTON FROM 70,015 TYPE 1 ACTION (nOpca := 1,oDlgDes:End()) ENABLE OF oDlgDes
	DEFINE SBUTTON FROM 70,057 TYPE 2 ACTION (nOpca := 0,oDlgDes:End()) ENABLE OF oDlgDes
 
ACTIVATE MSDIALOG oDlgDes CENTERED

If nOpca == 1
	//-- Calcula o novo valor da despesa
	nVlrNew := nVlrSld - nVlrRet

	//-- Salva conteúdo da linha atual
	xButVaz  := oMdlVaz:GetValue("BUTVAZ")
	cFilial  := oMdlVaz:GetValue("DG_FILIAL")
	cFilOri  := oMdlVaz:GetValue("DG_FILORI")
	cViagem  := oMdlVaz:GetValue("DG_VIAGEM")
	cCodVei  := oMdlVaz:GetValue("DG_CODVEI")
	cDoc     := oMdlVaz:GetValue("DG_DOC")
	cItem    := oMdlVaz:GetValue("DG_ITEM")
	dEmissao := oMdlVaz:GetValue("DG_EMISSAO")
	cCodDes  := oMdlVaz:GetValue("DG_CODDES")
	cDescri  := oMdlVaz:GetValue("DG_DESCRI")
	cCodFor  := oMdlVaz:GetValue("DG_CODFOR")
	cLojFor  := oMdlVaz:GetValue("DG_LOJFOR")
	cStatus  := oMdlVaz:GetValue("DG_STATUS")
	nLinMae  := oMdlVaz:GetLine()
    
	//-- Atualiza o valor da despesa anterior
   	oMdlVaz:LoadValue("DG_SALDO",nVlrNew)

	//-- Troca condição de despesa dividida
	oMdlVaz:LoadValue("DIVVAZ"  ,"PCOFXOK")
	
	//-- Cria nova linha no Grid
	oMdlVaz:Addline()
		
	//-- Carrega dados na linha da despesa por viagem
   	oMdlVaz:LoadValue("BUTVAZ"    ,xButVaz)
   	oMdlVaz:LoadValue("DG_FILIAL" ,cFilial)
   	oMdlVaz:LoadValue("DG_FILORI" ,cFilOri)
   	oMdlVaz:LoadValue("DG_VIAGEM" ,cViagem)
   	oMdlVaz:LoadValue("DG_CODVEI" ,cCodVei)
   	oMdlVaz:LoadValue("DG_DOC"    ,cDoc)
   	oMdlVaz:LoadValue("DG_ITEM"   ,Soma1(cItem))
   	oMdlVaz:LoadValue("DG_EMISSAO",dEmissao)
   	oMdlVaz:LoadValue("DG_DATVENC",dDatVen)
   	oMdlVaz:LoadValue("DG_CODDES" ,cCodDes)
   	oMdlVaz:LoadValue("DG_DESCRI" ,cDescri)
   	oMdlVaz:LoadValue("DG_CODFOR" ,cCodFor)
   	oMdlVaz:LoadValue("DG_LOJFOR" ,cLojFor)
   	oMdlVaz:LoadValue("DG_STATUS" ,cStatus)
   	oMdlVaz:LoadValue("DG_SALDO"  ,nVlrRet)
   	oMdlVaz:LoadValue("DG_LINMAE" ,nLinMae)
	oMdlVaz:LoadValue("DIVVAZ"    ,"")
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA257Vld³ Autor ³ Valdemar Roberto     ³ Data ³ 21.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida digitação da separação das despesas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA257Vld(nExp01,nExp02,dExp01)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 := Valor do saldo da despesa                          ³±±
±±³          ³ nExp02 := Valor a ser retirado                               ³±±
±±³          ³ dExp01 := Data de vencimento                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA257Vld(nVlrSld,nVlrRet,dDatVen)
Local lRet   := .T.
Local cCampo := ReadVar()

DEFAULT nVlrSld := 0
DEFAULT nVlrRet := 0
DEFAULT nDatVen := CToD("")

If Upper(cCampo) == "NVLRRET"
	If nVlrRet <= 0 .Or. nVlrRet >= nVlrSld
		MsgAlert("Valor retirado deve ser maior que zero e menor que o saldo da despesa.","Atenção")
		lRet := .F.
	EndIf
ElseIf Upper(cCampo) == "DDATVEN"
	If lRet
		If dDatVen < dDataBase
			MsgAlert("Data de vencimento deve ser menor que a data do sistema.","Atenção")
			lRet := .F.
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA257Agr³ Autor ³ Valdemar Roberto     ³ Data ³ 08.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Agrupa despesas                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA257Agr()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA257Agr()
Local aItens     := {}
Local aTitulo    := {}
Local aNewButton := {}
Local aCabec     := {}
Local nRet       := 0
Local nCntFor1   := 0
Local nLinMae    := 0
Local oModel     := FwModelActive()
Local oMdlVaz    := oModel:GetModel("MdGridVaz")
Local lCont      := .T.
Local lAchou     := .T.

//-- Monta arvore das linhas desmembradas
If Empty(oMdlVaz:GetValue("DIVVAZ"))
	MsgAlert("Despesa não foi dividida.","Atenção")
	lCont := .F.
Else
	nLinMae := oMdlVaz:GetLine()
	Aadd(aItens,{oMdlVaz:GetValue("DG_DOC"),;
				 oMdlVaz:GetValue("DG_ITEM"),;
				 oMdlVaz:GetValue("DG_EMISSAO"),;
				 oMdlVaz:GetValue("DG_DATVENC"),;
				 oMdlVaz:GetValue("DG_CODDES"),;
				 oMdlVaz:GetValue("DG_DESCRI"),;
				 Transform(oMdlVaz:GetValue("DG_SALDO"),PesqPict("SE1","E1_SALDO")),;
				 nLinMae,;
				 })
	While lAchou
		lAchou := .F.
		For nCntFor1 := 1 To oMdlVaz:Length()
			oMdlVaz:GoLine(nCntFor1)
			If !oMdlVaz:IsDeleted() .And. oMdlVaz:GetValue("DG_LINMAE") == nLinMae
				nLinMae := oMdlVaz:GetLine()
				Aadd(aItens,{oMdlVaz:GetValue("DG_DOC"),;
							 oMdlVaz:GetValue("DG_ITEM"),;
							 oMdlVaz:GetValue("DG_EMISSAO"),;
							 oMdlVaz:GetValue("DG_DATVENC"),;
							 oMdlVaz:GetValue("DG_CODDES"),;
							 oMdlVaz:GetValue("DG_DESCRI"),;
							 Transform(oMdlVaz:GetValue("DG_SALDO"),PesqPict("SE1","E1_SALDO")),;
							 nLinMae,;
							 })
				lAchou  := .T.
				Exit
			EndIf
		Next nCntFor1
	EndDo
EndIf

If lCont
	Aadd(aTitulo,RetTitSX3("DG_DOC"))
	Aadd(aTitulo,RetTitSX3("DG_ITEM"))
	Aadd(aTitulo,RetTitSX3("DG_EMISSAO"))
	Aadd(aTitulo,RetTitSX3("DG_DATVENC"))
	Aadd(aTitulo,RetTitSX3("DG_CODDES"))
	Aadd(aTitulo,RetTitSX3("DG_DESCRI"))
	Aadd(aTitulo,RetTitSX3("DG_SALDO"))
	Aadd(aTitulo,STR0017)
	
	aCabec := Aclone(aTitulo)
			
	nRet := TmsF3Array(aTitulo,aItens,STR0016,.F.,aNewButton,aCabec)	//-- Agrupa Despesas

	If !Empty(nRet)
		TMSA257Grv(Aclone(aItens))
	EndIf
EndIf                                                     

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA257Grv³ Autor ³ Valdemar Roberto     ³ Data ³ 21.09.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava o agrupamento das despesas                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA257Grv()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA257Grv(aItens)
Local nCntFor1 := 0
Local oModel   := FwModelActive()
Local oMdlVaz  := oModel:GetModel("MdGridVaz")
Local nValor   := 0

DEFAULT aItens := {}

For nCntFor1 := Len(aItens) To 2 Step -1

	//-- Posiciona na linha da despesa que será agrupada
	oMdlVaz:GoLine(aItens[nCntFor1,8])

	//-- Captura o valor que será agrupado
	nValor := oMdlVaz:GetValue("DG_SALDO")
	
	//-- Posiciona na linha da despesa que receberá o valor
	oMdlVaz:GoLine(oMdlVaz:GetValue("DG_LINMAE"))

	//-- Adiciona o valor da despesa que será agrupada
	oMdlVaz:LoadValue("DG_SALDO",oMdlVaz:GetValue("DG_SALDO") + nValor)

	//-- Posiciona novamente na linha da despesa que será agrupada
	oMdlVaz:GoLine(aItens[nCntFor1,8])

	//-- Marca a linha da despesa que será agrupada como deletada
	oMdlVaz:DeleteLine() 
	
Next nCntFor1

Return
