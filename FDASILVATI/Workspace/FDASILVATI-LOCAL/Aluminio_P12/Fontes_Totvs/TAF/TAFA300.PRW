#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA300.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA300
Cadastro MVC Códigos de Rendimento            

@author Evandro dos Santos Oliveira
@since 23/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFA300()

Local oBrw := FwMBrowse():New()

oBrw:SetDescription(STR0001) //"Códigos de Rendimento"
oBrw:SetAlias("CUF")
oBrw:SetMenuDef("TAFA300")
oBrw:Activate()

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Evandro dos Santos Oliveira
@since 23/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return(xFunMnuTAF("TAFA300"))

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Evandro dos Santos Oliveira
@since 23/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCUF := FwFormStruct(1,"CUF")
Local oModel   := MpFormModel():New("TAFA300")

oModel:AddFields("MODEL_CUF",/*cOwner*/,oStruCUF)
oModel:GetModel("MODEL_CUF"):SetPrimaryKey({"CUF_FILIAL","CUF_ID"})

Return(oModel)

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Evandro dos Santos Oliveira
@since 23/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FwLoadModel("TAFA300")
Local oStruCUF := FwFormStruct(2,"CUF")
Local oView    := FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_CUF",oStruCUF,"MODEL_CUF")

oView:EnableTitleView("VIEW_CUF",STR0001) //"Códigos de Rendimento"
oView:CreateHorizontalBox("FIELDSCUF",100)
oView:SetOwnerView("VIEW_CUF","FIELDSCUF")

Return(oView)

//-------------------------------------------------------------------
/*/{Protheus.doc} FAtuCont

Rotina para carga e atualização da tabela autocontida.

@Param		nVerEmp	-	Versão corrente na empresa
			nVerAtu	-	Versão atual ( passado como referência )

@Return	aRet		-	Array com estrutura de campos e conteúdo da tabela

@Author	Felipe de Carvalho Seolin
@Since		24/11/2015
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function FAtuCont( nVerEmp, nVerAtu )

Local aHeader	:=	{}
Local aBody	:=	{}
Local aRet		:=	{}

nVerAtu := 1003

If nVerEmp < nVerAtu
	aAdd( aHeader, "CUF_FILIAL" )
	aAdd( aHeader, "CUF_ID" )
	aAdd( aHeader, "CUF_IDGRP" )
	aAdd( aHeader, "CUF_DIDGRP" )
	aAdd( aHeader, "CUF_CODIGO" )
	aAdd( aHeader, "CUF_DESCRI" )
	aAdd( aHeader, "CUF_VALIDA" )

	aAdd( aBody, { "", "000001", "000001", "", "0561", "RENDIMENTO DO TRABALHO ASSALARIADO NO PAIS", "" } )
	aAdd( aBody, { "", "000002", "000001", "", "0588", "RENDIMENTO DO TRABALHO SEM VINCULO EMPREGATICIO", "" } )
	aAdd( aBody, { "", "000003", "000001", "", "5936", "RENDIMENTO DECORRENTE DE DECISAO DA JUSTICA DO TRABALHO EXCETO O DISPOSTO NO ARTIGO 12-A DA LEI Nº 7.713, DE 1988", "" } )
	aAdd( aBody, { "", "000004", "000001", "", "1889", "RENDIMENTOS ACUMULADOS – ART. 12-A DA LEI Nº 7.713, DE 1988", "" } )
	aAdd( aBody, { "", "000005", "000001", "", "3223", "RESGATE DE PREVIDENCIA PRIVADA E FAPI – NAO OPTANTES", "" } )
	aAdd( aBody, { "", "000006", "000001", "", "5565", "BENEFICIO OU RESGATE DE PREVIDENCIA PRIVADA E FAPI – OPTANTES", "" } )
	aAdd( aBody, { "", "000007", "000001", "", "2063", "REMUNERACAO INDIRETA", "" } )
	aAdd( aBody, { "", "000008", "000002", "", "5706", "JUROS SOBRE O CAPITAL PROPRIO", "" } )
	aAdd( aBody, { "", "000009", "000002", "", "3426", "APLICACOES FINANCEIRAS DE RENDA FIXA, EXCETO EM FUNDOS DE INVESTIMENTO - PESSOA JURIDICA", "" } )
	aAdd( aBody, { "", "000010", "000002", "", "8053", "APLICACOES FINANCEIRAS DE RENDA FIXA, EXCETO EM FUNDOS DE INVESTIMENTO - PESSOA FISICA", "" } )
	aAdd( aBody, { "", "000011", "000002", "", "6800", "FUNDOS DE INVESTIMENTO E FUNDOS DE INVESTIMENTO EM QUOTAS DE FUNDOS DE INVESTIMENTO", "" } )
	aAdd( aBody, { "", "000012", "000002", "", "6813", "FUNDOS DE INVESTIMENTO EM ACOES E FUNDOS DE INVESTIMENTO EM QUOTAS DE FUNDOS DE INVESTIMENTO EM ACOES", "" } )
	aAdd( aBody, { "", "000013", "000002", "", "5232", "FUNDOS DE INVESTIMENTO IMOBILIARIO", "" } )
	aAdd( aBody, { "", "000014", "000002", "", "0924", "FUNDOS DE INVESTIMENTO CULTURAL E ARTISTICO (FICART) E DEMAIS RENDIMENTOS DE CAPITAL", "" } )
	aAdd( aBody, { "", "000015", "000002", "", "3208", "ALUGUEIS, ROYALTIES E JUROS PAGOS A PESSOA FISICA", "" } )
	aAdd( aBody, { "", "000016", "000002", "", "3277", "RENDIMENTOS DE PARTES BENEFICIARIAS OU DE FUNDADOR", "" } )
	aAdd( aBody, { "", "000017", "000002", "", "5273", "OPERACOES DE SWAP", "" } )
	aAdd( aBody, { "", "000018", "000002", "", "8468", "OPERACOES DAY TRADE", "" } )
	aAdd( aBody, { "", "000019", "000002", "", "5557", "MERCADO DE RENDA VARIAVEL", "" } )
	aAdd( aBody, { "", "000020", "000003", "", "8045", "COMISSOES E CORRETAGENS PAGAS A PESSOA JURIDICA", "" } )
	aAdd( aBody, { "", "000021", "000003", "", "5217", "PAGAMENTOS A BENEFICIARIOS NAO IDENTIFICADOS", "" } )
	aAdd( aBody, { "", "000022", "000003", "", "0916", "PREMIOS EM BENS E SERVICOS / PREMIOS E SORTEIOS EM GERAL / PREMIOS DE PROPRIETARIOS E CRIADORES DE CAVALOS DE CORRIDA / TITULOS DE CAPITALIZACAO", "" } )
	aAdd( aBody, { "", "000023", "000003", "", "8673", "JOGOS DE BINGO PERMANENTE OU EVENTUAL - PREMIOS EM BENS E SERVICOS / EM DINHEIRO", "" } )
	aAdd( aBody, { "", "000024", "000003", "", "9385", "MULTAS E VANTAGENS", "" } )
	aAdd( aBody, { "", "000025", "000003", "", "3280", "REMUNERACAO DE SERVICOS PESSOAIS PRESTADOS POR ASSOCIADOS DE COOPERATIVAS DE TRABALHO", "" } )
	aAdd( aBody, { "", "000026", "000003", "", "1708", "REMUNERACAO DE SERVICOS PROFISSIONAIS PRESTADOS POR PESSOA JURIDICA", "" } )
	aAdd( aBody, { "", "000027", "000003", "", "5944", "PAGAMENTOS DE PESSOA JURIDICA A PESSOA JURIDICA POR SERVICOS DE ASSESSORIA CREDITICIA, MERCADOLOGICA E ADM DE CONTAS A PAGAR E A RECEBER", "" } )
	aAdd( aBody, { "", "000028", "000003", "", "5204", "JUROS E INDENIZACOES POR LUCROS CESSANTES", "" } )
	aAdd( aBody, { "", "000029", "000003", "", "6891", "BENEFICIO OU RESGATE DE SEGURO DE VIDA COM CLAUSULA DE COBERTURA POR SOBREVIVENCIA – VGBL – NAO OPTANTE", "" } )
	aAdd( aBody, { "", "000030", "000003", "", "5928", "RENDIMENTO DECORRENTE DE DECISAO DA JUSTICA FEDERAL, EXCETO O DISPOSTO NO ARTIGO 12-A DA LEI Nº 7.713, DE 1988", "" } )
	aAdd( aBody, { "", "000031", "000003", "", "1895", "RENDIMENTOS DECORRENTES DE DECISAO DA JUSTICA DOS ESTADOS/DISTRITO FEDERAL, EXCETO O DISPOSTO NO ARTIGO 12-A DA LEI Nº 7.713, DE 1988", "" } )
	aAdd( aBody, { "", "000032", "000004", "", "0422", "ROYALTIES E PAGAMENTO DE ASSISTENCIA TECNICA", "" } )
	aAdd( aBody, { "", "000033", "000004", "", "0490", "RENDIMENTOS DE APLICACOES EM FUNDOS DE INVESTIMENTO DE CONVERSAO DE DEBITOS EXTERNOS", "" } )
	aAdd( aBody, { "", "000034", "000004", "", "0481", "JUROS E COMISSOES EM GERAL", "" } )
	aAdd( aBody, { "", "000035", "000004", "", "9453", "JUROS SOBRE O CAPITAL PROPRIO", "" } )
	aAdd( aBody, { "", "000036", "000004", "", "9478", "ALUGUEL E ARRENDAMENTO", "" } )
	aAdd( aBody, { "", "000037", "000004", "", "5286", "APLICACOES EM FUNDOS OU ENTIDADES DE INVESTIMENTO COLETIVO/APLICACOES EM CARTEIRAS DE VALORES MOBILIARIOS/ APLICACOES FINANCEIRAS NOS MERCADOS DE RENDA FIXA OU RENDA VARIAVEL", "" } )
	aAdd( aBody, { "", "000038", "000004", "", "0473", "RENDA E PROVENTOS DE QUALQUER NATUREZA", "" } )
	aAdd( aBody, { "", "000039", "000004", "", "9412", "FRETES INTERNACIONAIS", "" } )
	aAdd( aBody, { "", "000040", "000004", "", "0610", "SERVICOS DE TRANSPORTE RODOVIARIO INTERNACIONAL DE CARGA, AUFERIDOS POR TRANSPORTADOR AUTONOMO PESSOA FISICA, RESIDENTE NA REPUBLICA DO PARAGUAI, CONSIDERADO COMO SOCIEDADE UNIPESSOAL NESSE PAIS", "" } )
	aAdd( aBody, { "", "000041", "000004", "", "9466", "BENEFICIO OU RESGATE DE PREVIDENCIA PRIVADA E FAPI", "" } )
	aAdd( aBody, { "", "000042", "000004", "", "9427", "REMUNERACAO DE DIREITOS", "" } )
	aAdd( aBody, { "", "000043", "000004", "", "5192", "OBRAS AUDIOVISUAIS, CINEMATOGRAFICAS E VIDEOFONICAS", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )