#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA212.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA212

Cadastro MVC das Categorias de Trabalhadores do eSocial

@author Felipe C. Seolin
@since 06/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFA212()

Local oBrw := FwMBrowse():New()

oBrw:SetDescription(STR0001) //"Cadastro das Categorias de Trabalhadores"
oBrw:SetAlias("C87")
oBrw:SetMenuDef("TAFA212")
oBrw:Activate()

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin
@since 06/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return(xFunMnuTAF("TAFA212"))

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin
@since 06/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruC87 := FwFormStruct(1,"C87")
Local oModel   := MpFormModel():New("TAFA212")

oModel:AddFields("MODEL_C87",/*cOwner*/,oStruC87)
oModel:GetModel("MODEL_C87"):SetPrimaryKey({"C87_FILIAL","C87_ID"})

Return(oModel)

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 06/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FwLoadModel("TAFA212")
Local oStruC87 := FwFormStruct(2,"C87")
Local oView    := FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_C87",oStruC87,"MODEL_C87")

oView:EnableTitleView("VIEW_C87",STR0001) //"Cadastro das Categorias de Trabalhadores")
oView:CreateHorizontalBox("FIELDSC87",100)
oView:SetOwnerView("VIEW_C87","FIELDSC87")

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

nVerAtu := 1005.03

If nVerEmp < nVerAtu
	aAdd( aHeader, "C87_FILIAL" )
	aAdd( aHeader, "C87_ID" )
	aAdd( aHeader, "C87_CODIGO" )
	aAdd( aHeader, "C87_DESCRI" )
	aAdd( aHeader, "C87_VALIDA" )

	aAdd( aBody, { "", "000001", "101", "EMPREGADO – GERAL", "" } )
	aAdd( aBody, { "", "000002", "102", "EMPREGADO – TRABALHADOR RURAL POR PEQUENO PRAZO DA LEI 11.718/2008", "" } )
	aAdd( aBody, { "", "000003", "103", "EMPREGADO – APRENDIZ", "" } )
	aAdd( aBody, { "", "000004", "104", "EMPREGADO – DOMESTICO", "" } )
	aAdd( aBody, { "", "000005", "105", "EMPREGADO – CONTRATO A TERMO FIRMADO NOS TERMOS DA LEI 9601/98", "" } )
	aAdd( aBody, { "", "000006", "106", "EMPREGADO – CONTRATO POR PRAZO DETERMINADO NOS TERMOS DA LEI 6019/74", "" } )
	aAdd( aBody, { "", "000007", "107", "TRABALHADOR NAO VINCULADO AO RGPS COM DIREITO AO FGTS", "" } )
	aAdd( aBody, { "", "000008", "201", "TRABALHADOR AVULSO – PORTUARIO", "" } )
	aAdd( aBody, { "", "000009", "202", "TRABALHADOR AVULSO – NAO PORTUARIO (INFORMACAO DO SINDICATO)", "" } )
	aAdd( aBody, { "", "000010", "203", "TRABALHADOR AVULSO – NAO PORTUARIO (INFORMACAO DO CONTRATANTE)", "" } )
	aAdd( aBody, { "", "000011", "301", "SERVIDOR PUBLICO – TITULAR DE CARGO EFETIVO", "" } )
	aAdd( aBody, { "", "000012", "302", "SERVIDOR PUBLICO – OCUPANTE DE CARGO EXCLUSIVO EM COMISSAO", "" } )
	aAdd( aBody, { "", "000013", "303", "SERVIDOR PUBLICO – EXERCENTE DE MANDATO ELETIVO", "" } )
	aAdd( aBody, { "", "000014", "304", "SERVIDOR PUBLICO – AGENTE PUBLICO", "" } )
	aAdd( aBody, { "", "000015", "305", "SERVIDOR PUBLICO VINCULADO A RPPS INDICADO PARA CONSELHO OU ORGAO REPRESENTATIVO, NA CONDICAO DE REPRESENTANTE DO GOVERNO, ORGAO OU ENTIDADE AD ADMINISTRACAO PUBLICA.", "" } )
	aAdd( aBody, { "", "000016", "401", "DIRIGENTE SINDICAL – EM RELACAO A REMUNERACAO RECEBIDA NO SINDICATO.", "" } )
	aAdd( aBody, { "", "000017", "701", "CONTRIB. INDIVIDUAL – AUTONOMO CONTRATADO POR EMPRESAS EM GERAL", "" } )
	aAdd( aBody, { "", "000018", "702", "CONTRIB. INDIVIDUAL – AUTONOMO CONTRATADO POR CONTRIB. INDIVIDUAL, POR PESSOA FISICA EM GERAL, OU POR MISSAO DIPLOMATICA E REPARTICAO CONSULAR DE CARREIRA ESTRANGEIRAS", "" } )
	aAdd( aBody, { "", "000019", "703", "CONTRIB. INDIVIDUAL – AUTONOMO CONTRATADO POR ENTIDADE BENEFICENTE DE ASSISTENCIA SOCIAL ISENTA DA COTA PATRONAL", "" } )
	aAdd( aBody, { "", "000020", "704", "EXCLUIDO.", "" } )
	aAdd( aBody, { "", "000021", "711", "CONTRIB. INDIVIDUAL – TRANSPORTADOR AUTONOMO CONTRATADO POR EMPRESAS EM GERAL", "" } )
	aAdd( aBody, { "", "000022", "712", "CONTRIB. INDIVIDUAL – TRANSPORTADOR AUTONOMO CONTRATADO POR CONTRIB. INDIVIDUAL, POR PESSOA FISICA EM GERAL, OU POR MISSAO DIPLOMATICA E REPARTICAO CONSULAR DE CARREIRA ESTRANGEIRAS", "" } )
	aAdd( aBody, { "", "000023", "713", "CONTRIB. INDIVIDUAL – TRANSPORTADOR AUTONOMO CONTRATADO POR ENTIDADE BENEFICENTE DE ASSISTENCIA SOCIAL ISENTA DA COTA PATRONAL", "" } )
	aAdd( aBody, { "", "000024", "721", "CONTRIB. INDIVIDUAL – DIRETOR NAO EMPREGADO COM FGTS", "" } )
	aAdd( aBody, { "", "000025", "722", "CONTRIB. INDIVIDUAL – DIRETOR NAO EMPREGADO SEM FGTS", "" } )
	aAdd( aBody, { "", "000026", "731", "CONTRIB. INDIVIDUAL – COOPERADO QUE PRESTA SERVICOS A EMPRESA POR INTERMEDIO DE COOPERATIVA DE TRABALHO", "" } )
	aAdd( aBody, { "", "000027", "732", "CONTRIB. INDIVIDUAL – COOPERADO QUE PRESTA SERVICOS A ENTIDADE BENEFICENTE DE ASSISTENCIA SOCIAL ISENTA DA COTA PATRONAL OU PARA PESSOA FISICA", "" } )
	aAdd( aBody, { "", "000028", "733", "CONTRIB. INDIVIDUAL – COOPERADO ELEITO PARA DIRECAO DA COOPERATIVA", "" } )
	aAdd( aBody, { "", "000029", "734", "CONTRIB. INDIVIDUAL – TRANSPORTADOR COOPERADO QUE PRESTA SERVICOS A EMPRESA POR INTERMEDIO DE COOPERATIVA DE TRABALHO", "" } )
	aAdd( aBody, { "", "000030", "735", "CONTRIB. INDIVIDUAL – TRANSPORTADOR COOPERADO QUE PRESTA SERVICOS A ENTIDADE BENEFICENTE DE ASSISTENCIA SOCIAL ISENTA DA COTA PATRONAL OU PARA PESSOA FISICA", "" } )
	aAdd( aBody, { "", "000031", "736", "CONTRIB. INDIVIDUAL – TRANSPORTADOR COOPERADO ELEITO PARA DIRECAO DA COOPERATIVA.", "" } )
	aAdd( aBody, { "", "000032", "741", "CONTRIB. INDIVIDUAL – COOPERADO FILIADO A COOPERATIVA DE PRODUCAO.", "" } )
	aAdd( aBody, { "", "000033", "751", "CONTRIB. INDIVIDUAL – MICRO EMPREENDEDOR INDIVIDUAL, QUANDO CONTRATADO POR PJ", "" } )
	aAdd( aBody, { "", "000034", "901", "ESTAGIARIO", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )