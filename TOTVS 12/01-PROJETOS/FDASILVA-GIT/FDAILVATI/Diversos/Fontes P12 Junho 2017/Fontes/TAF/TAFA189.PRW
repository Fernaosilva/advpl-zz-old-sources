#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"                                        
#INCLUDE "TAFA189.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA189
Cadastro MVC dos Codigos de Receita para emissao do Documento de Arrecadação

@author Rodrigo Aguilar
@since 26/09/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA189()

Local oBrw	as object

oBrw	:=	FWmBrowse():New()

oBrw:SetDescription(STR0001)	//"Cadastro das Receitas para emissao do Documento de Arrecadação
oBrw:SetAlias( 'C6R')
oBrw:SetMenuDef( 'TAFA189' )
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Rodrigo Aguilar
@since 26/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA189" )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Rodrigo Aguilar
@since 26/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruC6R	as object
Local oModel		as object

oStruC6R	:=	FWFormStruct( 1, "C6R" )
oModel		:=	MPFormModel():New( "TAFA189" )

oModel:AddFields('MODEL_C6R', /*cOwner*/, oStruC6R)

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Rodrigo Aguilar
@since 26/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel		as object
Local oStruC6R	as object
Local oView		as object

oModel		:=	FWLoadModel( "TAFA189" )
oStruC6R	:=	FWFormStruct( 2, "C6R" )
oView		:=	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C6R', oStruC6R, 'MODEL_C6R' )

oView:EnableTitleView( 'VIEW_C6R', STR0001 )	//"Cadastro das Receitas para emissao do Documento de Arrecadação
oView:CreateHorizontalBox( 'FIELDSC6R', 100 )
oView:SetOwnerView( 'VIEW_C6R', 'FIELDSC6R' )

Return oView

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

Local aHeader	as array
Local aBody	as array
Local aRet		as array

aHeader	:=	{}
aBody		:=	{}
aRet		:=	{}

nVerAtu := 1009.04

If nVerEmp < nVerAtu
	aAdd( aHeader, "C6R_FILIAL" )
	aAdd( aHeader, "C6R_ID" )
	aAdd( aHeader, "C6R_CODIGO" )
	aAdd( aHeader, "C6R_DESCRI" )
	aAdd( aHeader, "C6R_VALIDA" )

	//CÓDIGOS SPED FISCAL
	aAdd( aBody, { "", "000001", "100013", "ICMS COMUNICAÇÃO", "" } )
	aAdd( aBody, { "", "000002", "100021", "ICMS ENERGIA ELÉTRICA", "" } )
	aAdd( aBody, { "", "000003", "100030", "ICMS TRANSPORTE", "" } )
	aAdd( aBody, { "", "000004", "100048", "ICMS SUBSTITUIÇÃO TRIBUTÁRIA POR APURAÇÃO", "" } )
	aAdd( aBody, { "", "000005", "100056", "ICMS IMPORTAÇÃO", "" } )
	aAdd( aBody, { "", "000006", "100064", "ICMS AUTUAÇÃO FISCAL", "" } )
	aAdd( aBody, { "", "000007", "100072", "ICMS PARCELAMENTO", "" } )
	aAdd( aBody, { "", "000008", "100080", "ICMS RECOLHIMENTOS ESPECIAIS", "" } )
	aAdd( aBody, { "", "000009", "100099", "ICMS SUBST. TRIBUTÁRIA POR OPERAÇÃO", "" } )
	aAdd( aBody, { "", "000010", "150010", "ICMS DÍVIDA ATIVA", "" } )
	aAdd( aBody, { "", "000011", "500011", "MULTA P/ INFRAÇÃO À OBRIGAÇÃO ACESSÓRIA", "" } )
	aAdd( aBody, { "", "000012", "600016", "TAXA", "" } )

	aAdd( aBody, { "", "000013", "100102", "ICMS CONSUMIDOR FINAL NÃO CONTRIBUINTE OUTRA UF POR OPERAÇÃO", "" } )
	aAdd( aBody, { "", "000014", "100110", "ICMS CONSUMIDOR FINAL NÃO CONTRIBUINTE OUTRA UF POR APURAÇÃO", "" } )
	aAdd( aBody, { "", "000015", "100129", "ICMS FUNDO ESTADUAL DE COMBATE À POBREZA POR OPERAÇÃO", "" } )
	aAdd( aBody, { "", "000016", "100137", "ICMS FUNDO ESTADUAL DE COMBATE À POBREZA POR APURAÇÃO", "" } )

	//CÓDIGOS E-SOCIAL
	aAdd( aBody, { "", "000017", "108201", "CONTRIBUIÇÃO PREVIDENCIÁRIA (CP) DESCONTADA DO SEGURADO EMPREGADO/AVULSO, ALÍQUOTAS 8%, 9% OU 11%", "" } )
	aAdd( aBody, { "", "000018", "108202", "CP DESCONTADA DO SEGURADO EMPREGADO RURAL CURTO PRAZO, ALÍQUOTA DE 8%, LEI 11718/2008", "" } )
	aAdd( aBody, { "", "000019", "108203", "CP DESCONTADA DO SEGURADO EMPREGADO DOMÉSTICO OU SEGURADO ESPECIAL, ALÍQUOTA DE 8%, 9% OU 11%", "" } )
	aAdd( aBody, { "", "000020", "108204", "CP DESCONTADA DO SEGURADO ESPECIAL CURTO PRAZO, ALÍQUOTA DE 8%, LEI 11718/2008", "" } )
	aAdd( aBody, { "", "000021", "108221", "CP DESCONTADA DO SEGURADO EMPREGADO/AVULSO 13°SALÁRIO, ALÍQUOTAS 8%, 9% OU 11%", "" } )
	aAdd( aBody, { "", "000022", "108222", "CP DESCONTADA DO SEGURADO EMPREGADO RURAL CURTO PRAZO 13° SALÁRIO, ALÍQUOTA DE 8%, LEI 11718/2008", "" } )
	aAdd( aBody, { "", "000023", "108223", "CP DESCONTADA DO SEGURADO EMPREGADO DOMÉSTICO OU SEGURADO ESPECIAL 13° SALÁRIO, ALÍQUOTA DE 8%, 9% OU 11%", "" } )
	aAdd( aBody, { "", "000024", "108224", "CP DESCONTADA DO SEGURADO ESPECIAL CURTO PRAZO 13° SALÁRIO, ALÍQUOTA DE 8%, LEI 11718/2008", "" } )
	aAdd( aBody, { "", "000025", "109901", "CP DESCONTADA DO CONTRIBUINTE INDIVIDUAL, ALÍQUOTA DE 11%", "" } )
	aAdd( aBody, { "", "000026", "109902", "CP DESCONTADA DO CONTRIBUINTE INDIVIDUAL, ALÍQUOTA DE 20%", "" } )
	aAdd( aBody, { "", "000027", "121802", "CONTRIBUIÇÃO AO SEST, DESCONTADA DO TRANSPORTADOR AUTÔNOMO, À ALÍQUOTA DE 1,5%", "" } )
	aAdd( aBody, { "", "000028", "122102", "CONTRIBUIÇÃO AO SENAT, DESCONTADA DO TRANSPORTADOR AUTÔNOMO, À ALÍQUOTA DE 1,0%", "" } )
	aAdd( aBody, { "", "000029", "056107", "IRRF MENSAL, 13° SALÁRIO E FÉRIAS SOBRE TRABALHO ASSALARIADO NO PAÍS OU AUSENTE NO EXTERIOR A SERVIÇO DO PAÍS, EXCETO SE CONTRATADO POR EMPREGADOR DOMÉSTICO", "" } )
	aAdd( aBody, { "", "000030", "056108", "IRRF MENSAL, 13° SALÁRIO E FÉRIAS SOBRE TRABALHO ASSALARIADO NO PAÍS OU AUSENTE NO EXTERIOR A SERVIÇO DO PAÍS, EMPREGADO DOMÉSTICO OU TRABALHADOR CONTRATADO POR SEGURADO", "" } )
	aAdd( aBody, { "", "000031", "056109", "IRRF 13° SALÁRIO NA RESCISÃO DE CONTRATO DE TRABALHO RELATIVO A EMPREGADOR SUJEITO A RECOLHIMENTO UNIFICADO", "" } )
	aAdd( aBody, { "", "000032", "058806", "IRRF SOBRE RENDIMENTO DO TRABALHO SEM VÍNCULO EMPREGATÍCIO", "" } )
	aAdd( aBody, { "", "000033", "061001", "IRRF SOBRE RENDIMENTOS RELATIVOS A PRESTAÇÃO DE SERVIÇOS DE TRANSPORTE RODOVIÁRIO INTERNACIONAL DE CARGA, PAGOS A TRANSPORTADOR AUTÔNOMO PF RESIDENTE NO PARAGUAI", "" } )
	aAdd( aBody, { "", "000034", "328006", "IRRF SOBRE SERVIÇOS PRESTADOS POR ASSOCIADOS DE COOPERATIVAS DE TRABALHO", "" } )
	aAdd( aBody, { "", "000035", "356201", "IRRF SOBRE PARTICIPAÇÃO DOS TRABALHADORES EM LUCROS OU RESULTADOS (PLR)", "" } )
	aAdd( aBody, { "", "000036", "206201", "IRRF SOBRE REMUNERAÇÃO INDIRETA A BENEFICIÁRIO NÃO IDENTIFICADO", "" } )

	//CÓDIGOS SPED PIS COFINS
	aAdd( aBody, { "", "000037", "0067", "PRODUTOS-RETENÇÃO EM PAGAMENTOS POR ÓRGÃOS PÚBLICOS-OPERAÇÕES INTRA ORÇAMENTÁRIAS", "" } )
	aAdd( aBody, { "", "000038", "0070", "TRANSPORTE DE PASSAGEIROS-RETENÇÃO EM PAGAMENTOS POR ÓRGÃOS PÚBLICOS-OPERAÇÕES INTRA ORÇAMENTÁRIAS", "" } )
	aAdd( aBody, { "", "000039", "0082", "FINANCEIRAS-RETENÇÃO EM PAGAMENTOS POR ÓRGÃOS PÚBLICOS-OPERAÇÕES INTRA ORÇAMENTÁRIAS", "" } )
	aAdd( aBody, { "", "000040", "0095", "SERVIÇOS-RETENÇÃO EM PAGAMENTOS POR ÓRGÃOS PÚBLICOS-OPERAÇÕES INTRA ORÇAMENTÁRIAS", "" } )
	aAdd( aBody, { "", "000041", "0123", "BENS E SERVIÇOS ADQUIRIDOS DE SOCIEDADES COOPERATIVAS E ASSOCIAÇÕES PROFISSIONAIS OU ASSEMELHADAS - RETIDO POR ÓRGÃO PÚBLICO - OPERAÇÕES INTRA-ORÇAMENTÁRIAS", "" } )
	aAdd( aBody, { "", "000042", "3316", "COFINS - RET FONTE PAG PJ/PJ D PRIV -L OFICIO", "" } )
	aAdd( aBody, { "", "000043", "3332", "COFINS - RET PAGT ENT PUBL A PJ - L OFICIO", "" } )
	aAdd( aBody, { "", "000044", "3359", "PIS - RET FONTE PAG PJ/PJ DIR PRIV - L OFICIO", "" } )
	aAdd( aBody, { "", "000045", "3360", "PIS - RET FONTE PAGT ENT PUBL A PJ - L OFICIO", "" } )
	aAdd( aBody, { "", "000046", "3346", "COFINS - RETENÇÃO NA FONTE/AQUISIÇÃO DE AUTOPEÇAS", "" } )
	aAdd( aBody, { "", "000047", "3370", "PIS/PASEP - RETENÇÃO NA FONTE/AQUISIÇÃO DE AUTOPEÇAS", "" } )
	aAdd( aBody, { "", "000048", "4085", "RET CONTRIB PAGT EST/DF/MUNIC - BENS/SERVIÇOS - CSLL/COFINS/PIS", "" } )
	aAdd( aBody, { "", "000049", "4166", "COFINS - REGIME ESPECIAL DE TRIBUTAÇÃO DO PATRIMÔNIO DE AFETAÇÃO", "" } )
	aAdd( aBody, { "", "000050", "4407", "COFINS - RET FONTE PAGT ESTADOS/DF/MUNICÍPIOS - BENS/SERVIÇOS", "" } )
	aAdd( aBody, { "", "000051", "4409", "PIS - RET FONTE PAGT ESTADOS/DF/MUNICÍPIOS - BENS/SERVIÇOS", "" } )
	aAdd( aBody, { "", "000052", "5952", "RETENÇÃO DE CONTRIBUIÇÕES SOBRE PAGAMENTOS DE PESSOA JURÍDICA A PESSOA JURÍDICA DE DIREITO PRIVADO - CSLL, COFINS E PIS", "" } )
	aAdd( aBody, { "", "000053", "5960", "COFINS - RETENÇÃO SOBRE PAGAMENTOS DE PESSOA JURÍDICA A PESSOA JURÍDICA DE DIREITO PRIVADO (ART. 30 DA LEI Nº 10.833/2003)", "" } )
	aAdd( aBody, { "", "000054", "5979", "PIS - RETENÇÃO SOBRE PAGAMENTOS DE PESSOA JURÍDICA A PESSOA JURÍDICA DE DIREITO PRIVADO", "" } )
	aAdd( aBody, { "", "000055", "6147", "PRODUTOS - RETENÇÃO EM PAGAMENTOS POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000056", "6175", "TRANSPORTE DE PASSAGEIROS - RETENÇÃO EM PAGAMENTO POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000057", "6188", "FINANCEIRAS - RETENÇÃO EM PAGAMENTO POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000058", "6190", "SERVIÇOS - RETENÇÃO EM PAGAMENTO POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000059", "6215", "ENTIDADES ISENTAS - RETENÇÃO EM PAGAMENTO POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000060", "6230", "PIS - RETENÇÃO NA FONTE SOBRE PAGAMENTO EFETUADO POR ÓRGÃO PÚBLICO À PESSOA JURÍDICA", "" } )
	aAdd( aBody, { "", "000061", "6243", "COFINS - RETENÇÃO NA FONTE SOBRE PAGAMENTO À PESSOA JURÍDICA (ART. 34 DA LEI Nº 10.833/2003", "" } )
	aAdd( aBody, { "", "000062", "8863", "BENS OU SERVIÇOS ADQUIRIDOS DE SOCIEDADES COOPERATIVAS E ASSOCIAÇÕES PROFISSIONAIS OU ASSEMELHADAS - RETIDO POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000063", "9060", "QUEROSENE DE AVIAÇÃO ADQUIRIDO DE PRODUTOR OU IMPORTADOR - RETIDO POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000064", "298501", "CONTRIBUIÇÃO PREVIDENCIÁRIA SOBRE RECEITA BRUTA - ART. 7º DA LEI 12.546/2011", "" } )
	aAdd( aBody, { "", "000065", "298503", "CONTRIBUIÇÃO PREVIDENCIÁRIA SOBRE RECEITA BRUTA - ART. 7º DA LEI 12.546/2011 - SCP", "" } )
	aAdd( aBody, { "", "000066", "299101", "CONTRIBUIÇÃO PREVIDENCIÁRIA SOBRE RECEITA BRUTA - ART. 8º DA LEI 12.546/2011", "" } )
	aAdd( aBody, { "", "000067", "299103", "CONTRIBUIÇÃO PREVIDENCIÁRIA SOBRE RECEITA BRUTA - ART. 8º DA LEI 12.546/2011 - SCP", "" } )

	//CÓDIGOS ECF
	aAdd( aBody, { "", "000068", "4085", "RET CONTRIB PAGT EST/DF/MUNIC - BENS/SERVIÇOS - CSLL/COFINS/PIS", "" } )
	aAdd( aBody, { "", "000069", "4397", "CSLL - RET FONTE PAGT ESTADOS/DF/MUNICÍPIOS - BENS/SERVIÇOS", "" } )
	aAdd( aBody, { "", "000070", "5928", "IRRF -REND DECOR DECISÃO JUSTIÇA FEDERAL, EXCETO ART 12A L 7713/88", "" } )
	aAdd( aBody, { "", "000071", "5936", "IRRF - REND DECOR DEC JUSTIÇA TRABALHO, EXCETO ART 12A L. 7.713/88", "" } )
	aAdd( aBody, { "", "000072", "5944", "IRRF - PAGAMENTO DE PJ A PJ POR SERVIÇOS DE FACTORING", "" } )
	aAdd( aBody, { "", "000073", "6147", "PRODUTOS - RETENÇÃO EM PAGAMENTOS POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000074", "6175", "TRANSPORTE DE PASSAGEIROS - RETENÇÃO EM PAGAMENTO POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000075", "6188", "FINANCEIRAS - RETENÇÃO EM PAGAMENTO POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000076", "6190", "SERVIÇOS - RETENÇÃO EM PAGAMENTO POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000077", "6228", "CSLL - RETENÇÃO NA FONTE SOBRE PAGAMENTO DE ÓRGÃO PUBLICO A PESSOA JURÍDICA", "" } )
	aAdd( aBody, { "", "000078", "6256", "IRPJ - PAGAMENTO EFETUADO POR ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000079", "8739", "GASOL/DIESEL/GLP E ALCOOL NO VAREJO-R ORG PUB", "" } )
	aAdd( aBody, { "", "000080", "8767", "MEDICAMENTO ADQUIR DISTRIB/VAREJ-RET ORG PUBL", "" } )
	aAdd( aBody, { "", "000081", "8850", "TRANSPORTE INTERNACIONAL PASSAGEIRO-R ORG PUB", "" } )
	aAdd( aBody, { "", "000082", "8863", "BENS OU SERVIÇOS ADQUIRIDOS DE SOCIEDADES COOPERATIVAS E ASSOCIAÇÃO", "" } )
	aAdd( aBody, { "", "000083", "9060", "QUEROSENE DE AVIAÇÃO ADQUIRIDO DE PRODUTOR OU IMPORTADOR - RETIDO", "" } )
	aAdd( aBody, { "", "000084", "9997", "OUTRAS RETENÇÕES NÃO ESPECIFICADAS ACIMA", "" } )
	aAdd( aBody, { "", "000085", "916",  "IRRF - PRÊMIOS OBTIDOS EM CONCURSOS SORTEIOS", "" } )
	aAdd( aBody, { "", "000086", "924",  "IRRF - DEMAIS RENDIMENTOS CAPITAL", "" } )
	aAdd( aBody, { "", "000087", "1708", "IRRF - REMUNERAÇÃO SERVIÇOS PRESTADOS POR PESSOA JURÍDICA", "" } )
	aAdd( aBody, { "", "000088", "3277", "IRRF - RENDIMENTOS DE PARTES BENEFICIÁRIAS OU DE FUNDADOR", "" } )
	aAdd( aBody, { "", "000089", "3426", "IRRF - APLICAÇÕES FINANCEIRAS DE RENDA FIXA - PESSOA JURÍDICA", "" } )
	aAdd( aBody, { "", "000090", "5204", "IRRF - JUROS INDENIZAÇÕES LUCROS CESSANTES", "" } )
	aAdd( aBody, { "", "000091", "5232", "IRRF - APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO IMOBILIÁRIOS", "" } )
	aAdd( aBody, { "", "000092", "5273", "IRRF - OPERAÇÕES DE SWAP (ART. 74 L 8981/95)", "" } )
	aAdd( aBody, { "", "000093", "5557", "IRRF - GANHOS LÍQUIDOS EM OPERAÇÕES EM BOLSAS E ASSEMELHADOS", "" } )
	aAdd( aBody, { "", "000094", "5706", "IRRF - JUROS SOBRE O CAPITAL PRÓPRIO", "" } )
	aAdd( aBody, { "", "000095", "5952", "RETENÇÃO CONTRIBUIÇÕES PAGT DE PJ A PJ DIR PRIV - CSLL/COFINS/PIS", "" } )
	aAdd( aBody, { "", "000096", "5987", "CSLL - RETENÇÃO PAGAMENTOS DE PJ A PJ DIREITO PRIVADO", "" } )
	aAdd( aBody, { "", "000097", "6800", "IRRF - APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO DE RENDA FIXA", "" } )
	aAdd( aBody, { "", "000098", "6813", "IRRF - FUNDOS DE INVESTIMENTO - AÇÕES", "" } )
	aAdd( aBody, { "", "000099", "8045", "IRRF - OUTROS RENDIMENTOS", "" } )
	aAdd( aBody, { "", "000100", "8468", "IRRF - DAY-TRADE OPERAÇÕES EM BOLSA", "" } )
	aAdd( aBody, { "", "000101", "9385", "IRRF - MULTAS E VANTAGENS", "" } )
	aAdd( aBody, { "", "000102", "9998", "CSLL - OUTRAS RETENÇÕES NÃO ESPECIFICADAS ACIMA", "" } )
	aAdd( aBody, { "", "000103", "9999", "IRPJ - OUTRAS RETENÇÕES NÃO ESPECIFICADAS ACIMA", "" } )

	//CÓDIGOS ESOCIAL 2.2
	aAdd( aBody, { "", "000104", "056110", "IRRF - EMPREGADO DOMÉSTICO - 13º SALÁRIO", "" } )
	aAdd( aBody, { "", "000105", "056111", "IRRF - EMPREGADO/TRABALHADOR RURAL - SEGURADO ESPECIAL", "" } )
	aAdd( aBody, { "", "000106", "056112", "IRRF - EMPREGADO/TRABALHADOR RURAL - SEGURADO ESPECIAL 13° SALÁRIO", "" } )
	aAdd( aBody, { "", "000107", "056113", "IRRF - EMPREGADO/TRABALHADOR RURAL - SEGURADO ESPECIAL 13° SALÁRIO RESCISÓRIO", "" } )

	//IMPOSTO DE RENDA DA PESSOA JURÍDICA
	aAdd( aBody, { "", "000108", "0220", "IRPJ - PJ OBRIGADAS AO LUCRO REAL – ENTIDADES NÃO FINANCEIRAS – BALANÇO TRIMESTRAL", "" } )
	aAdd( aBody, { "", "000109", "0231", "IRPJ - GANHO LIQ OPER BOLSA - LUCRO PRES/ARBITRADO-PAG EM SEPARADO", "" } )
	aAdd( aBody, { "", "000110", "0416", "IRPJ - REGIME ESPECIAL TRIB-PATRIMÔNIO AFETAÇÃO-LANÇAMENTO DE OFÍCIO", "" } )
	aAdd( aBody, { "", "000111", "0450", "IRPJ - GANHO DE CAPITAL - ALIEN ATIVO ME/EPP SIMPLES- LANC OFÍCIO", "" } )
	aAdd( aBody, { "", "000112", "0507", "IRPJ - GANHO CAP-ALIENAÇÃO ATIVOS ME/EPP OPTANTES SIMPLES NACIONAL", "" } )
	aAdd( aBody, { "", "000113", "0733", "IRPJ – DEVOLUÇÃO DE RECURSO APLICADOS - REDUÇÃO POR REINVESTIMENTO", "" } )
	aAdd( aBody, { "", "000114", "1113", "IRPJ - SIMPLES NACIONAL - LANÇAMENTO DE OFÍCIO", "" } )
	aAdd( aBody, { "", "000115", "1496", "DEVOLUÇÃO DE RESTITUIÇÃO INDEVIDA - IRPJ - NÃO TRIBUTÁRIO", "" } )
	aAdd( aBody, { "", "000116", "1599", "IRPJ - PJ OBRIGADAS AO LUCRO REAL – ENTIDADES FINANCEIRAS – BALANÇO TRIMESTRAL", "" } )
	aAdd( aBody, { "", "000117", "1800", "IRPJ - FINOR (EXTINTO)", "" } )
	aAdd( aBody, { "", "000118", "1825", "IRPJ - FINAM (EXTINTO)", "" } )
	aAdd( aBody, { "", "000119", "1838", "IRPJ - FUNRES (EXTINTO)", "" } )
	aAdd( aBody, { "", "000120", "2089", "IRPJ - LUCRO PRESUMIDO", "" } )
	aAdd( aBody, { "", "000121", "2319", "IRPJ - PJ OBRIGADAS AO LUCRO REAL - ENTIDADES FINANCEIRAS - ESTIMATIVA MENSAL", "" } )
	aAdd( aBody, { "", "000122", "2362", "IRPJ - PJ OBRIGADAS AO LUCRO REAL - ENTIDADES NÃO FINANCEIRAS - ESTIMATIVA MENSAL", "" } )
	aAdd( aBody, { "", "000123", "2390", "IRPJ - PJ OBRIGADAS AO LUCRO REAL - ENTIDADES FINANCEIRAS - DECLARAÇÃO DE AJUSTE", "" } )
	aAdd( aBody, { "", "000124", "2430", "IRPJ - PJ OBRIGADAS AO LUCRO REAL-ENTIDADES NÃO FINANCEIRAS-DECLARAÇÃO DE AJUSTE", "" } )
	aAdd( aBody, { "", "000125", "2456", "IRPJ - PJ NÃO OBRIGADAS AO LUCRO REAL - DECLARAÇÃO DE AJUSTE", "" } )
	aAdd( aBody, { "", "000126", "2783", "IRPJ - CONVERSÃO DEPÓSITO JUDICIAL (EXTINTO)", "" } )
	aAdd( aBody, { "", "000127", "2917", "IRPJ - LANÇAMENTO DE OFÍCIO", "" } )
	aAdd( aBody, { "", "000128", "3219", "IRPJ - GANHO CAPITAL -ALIENAÇÃO ATIVO - SIMPLES NACIONAL - LANÇ OF", "" } )
	aAdd( aBody, { "", "000129", "3225", "IRPJ - GANHOS LÍQUIDOS OPERAÇÕES NA BOLSA - SIMPLES NACIONAL", "" } )
	aAdd( aBody, { "", "000130", "3317", "IRPJ - RENDA VARIÁVEL", "" } )
	aAdd( aBody, { "", "000131", "3320", "IRPJ - LUCRO INFLACIONÁRIO", "" } )
	aAdd( aBody, { "", "000132", "3373", "IRPJ - PJ NÃO OBRIGADAS AO LUCRO REAL - BALANÇO TRIMESTRAL", "" } )
	aAdd( aBody, { "", "000133", "3375", "IRPJ - RET FONTE PAG E PÚBL, SOC EC MISTA A PJ DIR PRIV - L OFÍCIO", "" } )
	aAdd( aBody, { "", "000134", "3548", "IRPJ - COBRANÇA", "" } )
	aAdd( aBody, { "", "000135", "5625", "IRPJ - LUCRO ARBITRADO", "" } )
	aAdd( aBody, { "", "000136", "5719", "IRPJ - FINOR DEVOLUÇÃO EXERCÍCIOS ANTERIORES (EXTINTO)", "" } )
	aAdd( aBody, { "", "000137", "5721", "IRPJ - FINAM DEVOLUÇÃO EXERCÍCIOS ANTERIORES (EXTINTO)", "" } )
	aAdd( aBody, { "", "000138", "5734", "IRPJ - INCENTIVOS RELATIVOS A EXERCÍCIOS ANTERIORES (EXTINTO)", "" } )
	aAdd( aBody, { "", "000139", "5788", "IRPJ - SUPLEMENTAR", "" } )
	aAdd( aBody, { "", "000140", "5993", "IRPJ - OPTANTES APURAÇÃO C/ BASE NO LUCRO REAL-ESTIMATIVA MENSAL", "" } )
	aAdd( aBody, { "", "000141", "6297", "IRPJ - GANHOS DE CAPITAL NA ALIEN. DE ATIVOS–MICROEMPRESA/EPP OPTANTE PELO SIMPLES", "" } )
	aAdd( aBody, { "", "000142", "6378", "MULTA ISOLADA - IRPJ (ART. 43 L.9430)", "" } )
	aAdd( aBody, { "", "000143", "6570", "JUROS IRPJ - (ART. 43 L.9430)", "" } )
	aAdd( aBody, { "", "000144", "6677", "IRPJ - FINOR - ESTIMATIVA (EXTINTO)", "" } )
	aAdd( aBody, { "", "000145", "6692", "IRPJ - FINAM - ESTIMATIVA (EXTINTO)", "" } )
	aAdd( aBody, { "", "000146", "6704", "IRPJ - FUNRES - ESTIMATIVA (EXTINTO)", "" } )
	aAdd( aBody, { "", "000147", "7104", "IRPJ - SIMPLES", "" } )
	aAdd( aBody, { "", "000148", "7429", "IRPJ - DEPÓSITO JUDICIAL", "" } )
	aAdd( aBody, { "", "000149", "7581", "IRPJ - DEPÓSITO ADMINISTRATIVO", "" } )
	aAdd( aBody, { "", "000150", "7756", "IRPJ - TRANS NAVIOS", "" } )
	aAdd( aBody, { "", "000151", "7920", "IRPJ - FINOR AJUSTE ANUAL (EXTINTO)", "" } )
	aAdd( aBody, { "", "000152", "7933", "IRPJ - FINAM AJUSTE ANUAL (EXTINTO)", "" } )
	aAdd( aBody, { "", "000153", "7946", "IRPJ - FUNRES AJUSTE ANUAL (EXTINTO)", "" } )
	aAdd( aBody, { "", "000154", "8128", "MULTA ISOLADA IRPJ - SIMPLES (ART.43 L.9430)", "" } )
	aAdd( aBody, { "", "000155", "8211", "JUROS ISOLADO IRPJ - SIMPLES (ART.43 L.9430)", "" } )
	aAdd( aBody, { "", "000156", "8972", "IRPJ - RENDIMENTO DE PROVISÕES, RESERVAS TÉCNICAS E FUNDOS DE ENTI", "" } )
	aAdd( aBody, { "", "000157", "8998", "IRPJ - IN SRF 89/2001,ART 7, PARÁGRAFO 8 (EXTINTO)", "" } )
	aAdd( aBody, { "", "000158", "9004", "IRPJ - FINOR - BALANÇO TRIMESTRAL - PESSOA JURÍDICA QUE ATENDA ÀS", "" } )
	aAdd( aBody, { "", "000159", "9017", "IRPJ - FINOR - ESTIMATIVA - PESSOA JURÍDICA QUE ATENDA ÀS CONDIÇÕ", "" } )
	aAdd( aBody, { "", "000160", "9020", "IRPJ - FINAM - BALANÇO TRIMESTRAL - PESSOA JURÍDICA QUE ATENDA ÀS", "" } )
	aAdd( aBody, { "", "000161", "9032", "IRPJ - FINAM - ESTIMATIVA - PESSOA JURÍDICA QUE ATENDA ÀS CONDIÇÕ", "" } )
	aAdd( aBody, { "", "000162", "9045", "IRPJ - FUNRES - BALANÇO TRIMESTRAL - PESSOA JURÍDICA QUE ATENDA À", "" } )
	aAdd( aBody, { "", "000163", "9058", "IRPJ - FUNRES - ESTIMATIVA - PESSOA JURÍDICA QUE ATENDA ÀS CONDIÇ", "" } )
	aAdd( aBody, { "", "000164", "9086", "IRPJ - GANHOS LÍQ OPER BOLSA INVEST PAÍS C/ TRIBUTAÇÃO FAVORECIDA", "" } )
	aAdd( aBody, { "", "000165", "9210", "IRPJ - DESISTÊNCIA DE AÇÃO JUDICIAL DE QUE TRATA O ARTIGO 11 DA MP (EXTINTO)", "" } )
	aAdd( aBody, { "", "000166", "9344", "IRPJ - FINOR - AJUSTE ANUAL - PESSOA JURÍDICA QUE ATENDA ÀS CONDIÇ", "" } )
	aAdd( aBody, { "", "000167", "9360", "IRPJ - FINAM - AJUSTE ANUAL - PESSOA JURÍDICA QUE ATENDA ÀS CONDIÇ", "" } )
	aAdd( aBody, { "", "000168", "9372", "IRPJ - FUNRES - AJUSTE ANUAL - PESSOA JURÍDICA QUE ATENDA ÀS CONDI", "" } )
	aAdd( aBody, { "", "000169", "9481", "IRPJ - GANHOS LÍQ OPER BOLSA-PJ ISENTA OU SIMPLES-OPÇÃO MP 16/01 (EXTINTO)", "" } )

	//CSLL
	aAdd( aBody, { "", "000170", "0191", "CSLL - TRIBUTAÇÃO DIFERIDA/OPÇÃO PELO SIMPLES - LANÇ OFÍCIO", "" } )
	aAdd( aBody, { "", "000171", "0542", "CSLL - REGIME ESPECIAL TRIBUTAÇÃO-PATRIMÔNIO AFETAÇÃO-LANÇ OFÍCIO", "" } )
	aAdd( aBody, { "", "000172", "1324", "CSLL - SIMPLES NACIONAL - LANÇAMENTO DE OFÍCIO", "" } )
	aAdd( aBody, { "", "000173", "2030", "CSLL - ENTIDADES FINANCEIRAS - BALANÇO TRIMESTRAL", "" } )
	aAdd( aBody, { "", "000174", "2372", "CSLL - PJ QUE APURAM O IRPJ COM BASE EM LUCRO PRESUMIDO OU ARBITRADO", "" } )
	aAdd( aBody, { "", "000175", "2469", "CSLL - ENTIDADES FINANCEIRAS - ESTIMATIVA MENSAL", "" } )
	aAdd( aBody, { "", "000176", "2484", "CSLL - DEMAIS PJ QUE APURAM O IRPJ COM BASE EM LUCRO REAL - ESTIMATIVA MENSAL", "" } )
	aAdd( aBody, { "", "000177", "2851", "CSLL - CONVERSÃO DE DEPÓSITO JUDICIAL (EXTINTO)", "" } )
	aAdd( aBody, { "", "000178", "2973", "CSLL - LANÇAMENTO DE OFÍCIO", "" } )
	aAdd( aBody, { "", "000179", "3260", "CSLL - RETENÇÃO FONTE PAGT PJ A PJ DIR PRIV - LANÇAMENTO OFÍCIO", "" } )
	aAdd( aBody, { "", "000180", "3308", "CSLL - RET FONTE PAGT E PÚB, SOC EC MISTA A PJ D PRIV - L OFÍCIO", "" } )
	aAdd( aBody, { "", "000181", "3657", "CSLL - COBRANÇA", "" } )
	aAdd( aBody, { "", "000182", "3877", "CSLL - PGT A PJ FORN INSUMO/TRANSP CARGA GERA DIR CRÉD PRESUMIDO (EXTINTO)", "" } )
	aAdd( aBody, { "", "000183", "5638", "CSLL - LUCRO ARBITRADO", "" } )
	aAdd( aBody, { "", "000184", "5802", "CSLL - SUPLEMENTAR", "" } )
	aAdd( aBody, { "", "000185", "6012", "CSLL - DEMAIS PJ QUE APURAM O IRPJ COM BASE EM LUCRO REAL - BALANÇO TRIMESTRAL", "" } )
	aAdd( aBody, { "", "000186", "6094", "MULTA ISOLADA - CSLL (ART. 43 L.9430)", "" } )
	aAdd( aBody, { "", "000187", "6649", "JUROS CSLL - (ART. 43 L.9430)", "" } )
	aAdd( aBody, { "", "000188", "6758", "CSLL - ENTIDADES FINANCEIRAS - DECLARAÇÃO DE AJUSTE", "" } )
	aAdd( aBody, { "", "000189", "6773", "CSLL - DEMAIS PESSOAS JURÍDICAS - DECLARAÇÃO DE AJUSTE", "" } )
	aAdd( aBody, { "", "000190", "7307", "CSLL - SIMPLES", "" } )
	aAdd( aBody, { "", "000191", "7485", "CSLL - DEPÓSITO JUDICIAL", "" } )
	aAdd( aBody, { "", "000192", "7647", "CSLL - DEPÓSITO ADMINISTRATIVO", "" } )
	aAdd( aBody, { "", "000193", "7837", "CSLL - TRANS NAVIOS", "" } )
	aAdd( aBody, { "", "000194", "8169", "MULTA ISOLADA CSLL - SIMPLES (ART.43 L.9430)", "" } )
	aAdd( aBody, { "", "000195", "8252", "JUROS ISOLADO CSLL - SIMPLES (ART.43 L.9430)", "" } )
	aAdd( aBody, { "", "000196", "9235", "CSLL - DESISTÊNCIA DE AÇÃO JUDICIAL DE QUE TRATA O ARTIGO 11 DA MP (EXTINTO)", "" } )
	
	
	//Código de Receita SPED Fiscal - SP
	aAdd( aBody, { "", "000197", "046-2", "Regime Periódico de Apuração", "" } )
	aAdd( aBody, { "", "000198", "060-7", "Regime de Estimativa", "" } )
	aAdd( aBody, { "", "000199", "063-2", "Outros recolhimentos especiais", "" } )
	aAdd( aBody, { "", "000200", "075-9", "Dívida ativa ou cobrançaa amigável", "" } )
	aAdd( aBody, { "", "000201", "077-2", "Dívida ativa ajuizada ou parcelamento", "" } )
	aAdd( aBody, { "", "000202", "078-4", "Dívida ativa ajuizada", "" } )
	aAdd( aBody, { "", "000203", "081-4", "Parcelamento de débito fiscal não inscrito", "" } )
	aAdd( aBody, { "", "000204", "087-5", "ICM/ICMS ou Programa de Parcelamento Incentivado ou PPI", "" } )
	aAdd( aBody, { "", "000205", "089-9", "ICM/ICMS - Programa Especial de Parcelamento - PEP", "" } )
	aAdd( aBody, { "", "000206", "100-4", "ICMS recolhimento antecipado (outra UF)", "" } )
	aAdd( aBody, { "", "000207", "101-6", "Consumidor final não contribuinte por operação (outra UF)", "" } )
	aAdd( aBody, { "", "000208", "102-8", "Consumidor final não contribuinte por apuração (outra UF)", "" } )
	aAdd( aBody, { "", "000209", "106-5", "Exigido em Auto de Infração e Imposição de Multa ou AIIM", "" } )
	aAdd( aBody, { "", "000210", "107-7", "Exigido em Auto de Infração e Imposição de MultaÂ  AIIMÂ  (outra UF)", "" } )
	aAdd( aBody, { "", "000211", "110-7", "Transporte (transportador autônomo do Estado de São Paulo)", "" } )
	aAdd( aBody, { "", "000212", "111-9", "Transporte (outra UF)", "" } )
	aAdd( aBody, { "", "000213", "112-0", "Comunicação (no Estado de São Paulo)", "" } )
	aAdd( aBody, { "", "000214", "113-2", "Comunicação (outra UF)", "" } )
	aAdd( aBody, { "", "000215", "114-4", "Mercadorias destinadas a consumo ou a ativo imobilizado", "" } )
	aAdd( aBody, { "", "000216", "115-6", "Energia elétrica (no Estado de São Paulo)", "" } )
	aAdd( aBody, { "", "000217", "116-8", "Energia elétrica (outra UF)", "" } )
	aAdd( aBody, { "", "000218", "117-0", "Combustível (no Estado de São Paulo)", "" } )
	aAdd( aBody, { "", "000219", "118-1", "Combustível (outra UF)", "" } )
	aAdd( aBody, { "", "000220", "119-3", "Recolhimentos especiais (outra UF)", "" } )
	aAdd( aBody, { "", "000221", "120-0", "Mercadoria importada (desembaraçada no Estado de São Paulo)", "" } )
	aAdd( aBody, { "", "000222", "123-5", "Exportação de café cru", "" } )
	aAdd( aBody, { "", "000223", "128-4", "Operações internas e interestaduais com café cru", "" } )
	aAdd( aBody, { "", "000224", "137-5", "Abate de gado", "" } )
	aAdd( aBody, { "", "000225", "141-7", "Operações com feijão", "" } )
	aAdd( aBody, { "", "000226", "146-6", "Substituição tributária (contribuinte do Estado de São Paulo)", "" } )
	aAdd( aBody, { "", "000227", "154-5", "Diferença de estimativa", "" } )
	aAdd( aBody, { "", "000228", "214-8", "Mercadoria importada (desembaraçada em outra UF)", "" } )
	aAdd( aBody, { "", "000229", "246-0", "Substituição tributária por apuração (contribuinte de outra UF)", "" } )
	aAdd( aBody, { "", "000230", "247-1", "Substituição tributária por operação (outra UF)", "" } )
	aAdd( aBody, { "", "000231", "103-0", "Fundo estadual de combate e erradicação da pobreza (FECOEP) ou por operação", "" } )
	aAdd( aBody, { "", "000232", "104-1", "Fundo estadual de combate e erradicação da pobreza (FECOEP) ou por apuração", "" } )
	
	//Código de Receita SPED Fiscal - MG
	aAdd( aBody, { "", "000232", "100056", "ICMS Importação", "" }  )
	aAdd( aBody, { "", "000233", "1016", "ICMS MINERAIS", "" }  )
	aAdd( aBody, { "", "000234", "1024", "ICMS CIMENTO", "" }  )
	aAdd( aBody, { "", "000235", "1032", "ICMS SIDERURGIA", "" }  )
	aAdd( aBody, { "", "000236", "1040", "ICMS VEÍCULOS/AUTOMOTORES", "" }  )
	aAdd( aBody, { "", "000237", "1057", "ICMS COMBUSTÍVEIS/LUBRIFICANTES", "" }  )
	aAdd( aBody, { "", "000238", "1065", "ICMS CAFÉ", "" }  )
	aAdd( aBody, { "", "000239", "1073", "ICMS GADO/CARNE BOVINA E SUÍNA", "" }  )
	aAdd( aBody, { "", "000240", "1081", "ICMS AVES", "" }  )
	aAdd( aBody, { "", "000241", "1099", "ICMS LEITE/DERIVADOS", "" }  )
	aAdd( aBody, { "", "000242", "1107", "ICMS AÇÚCAR-DE-CANA", "" }  )
	aAdd( aBody, { "", "000243", "1115", "ICMS BEBIDAS", "" }  )
	aAdd( aBody, { "", "000244", "1123", "ICMS MEDICAMENTOS", "" }  )
	aAdd( aBody, { "", "000245", "1131", "ICMS CIGARROS", "" }  )
	aAdd( aBody, { "", "000246", "1149", "ICMS ENERGIA ELÉTRICA", "" }  )
	aAdd( aBody, { "", "000247", "1156", "ICMS TRANSPORTES", "" }  )
	aAdd( aBody, { "", "000248", "1164", "ICMS COMUNICAÇÃO", "" }  )
	aAdd( aBody, { "", "000249", "1198", "ICMS AGROPECUÁRIA - OUTROS", "" }  )
	aAdd( aBody, { "", "000250", "1206", "ICMS COMÉRCIO - OUTROS", "" }  )
	aAdd( aBody, { "", "000251", "1214", "ICMS INDÚSTRIA - OUTROS", "" }  )
	aAdd( aBody, { "", "000252", "1750", "DEP. ADM. JUDICIAL - ICMS", "" }  )
	aAdd( aBody, { "", "000253", "1826", "MULTA ISOLADA DE ICMS - DEMAIS", "" }  )
	aAdd( aBody, { "", "000254", "2022", "ICMS SUBST. TRIB. CIMENTO", "" }  )
	aAdd( aBody, { "", "000255", "2048", "ICMS SUBST. TRIB. VEÍC. AUTOMOTORES", "" }  )
	aAdd( aBody, { "", "000256", "2055", "ICMS SUBST. TRIB. COMB./LUBRIFICANTES", "" }  )
	aAdd( aBody, { "", "000257", "2063", "ICMS SUBST. TRIB. CAFÉ", "" }  )
	aAdd( aBody, { "", "000258", "2071", "ICMS SUBST. TRIB. GADO/CARNE BOVINA SUÍNA", "" }  )
	aAdd( aBody, { "", "000259", "2089", "ICMS SUBST. TRIB. AVES", "" }  )
	aAdd( aBody, { "", "000260", "2097", "ICMS SUBST. TRIB. - ENTRADAS", "" }  )
	aAdd( aBody, { "", "000261", "2105", "ICMS SUBST. TRIB. AÇÚCAR DE CANA", "" }  )
	aAdd( aBody, { "", "000262", "2113", "ICMS SUBST. TRIB. BEBIDAS", "" }  )
	aAdd( aBody, { "", "000263", "2121", "ICMS SUBST. TRIB. MEDICAMENTOS", "" }  )
	aAdd( aBody, { "", "000264", "2139", "ICMS SUBST. TRIB. CIGARROS", "" }  )
	aAdd( aBody, { "", "000265", "2147", "ICMS SUBST. TRIB. LEITE / DERIVADOS", "" }  )
	aAdd( aBody, { "", "000266", "2154", "ICMS SUBST. TRIB. TRANSPORTE", "" }  )
	aAdd( aBody, { "", "000267", "2162", "COMBUSTIVEIS - REPASSE RETIDO P/ OUTROS CONTRIBUINTES", "" }  )
	aAdd( aBody, { "", "000268", "2170", "ICMS OUTROS - PRODUTOR GRANDE PORTE", "" } )
	aAdd( aBody, { "", "000269", "2188", "ICMS COMÉRCIO TTD", "" } )
	aAdd( aBody, { "", "000270", "2196", "ICMS INDÚST", "IA TTD", "" } )
	aAdd( aBody, { "", "000271", "2204", "ICMS SUBST. TRIB. COMÉRCIO - OUTROS", "" }  )
	aAdd( aBody, { "", "000272", "2212", "ICMS SUBST. TRIB. INDUST. - OUTROS", "" }  )
	aAdd( aBody, { "", "000273", "2220", "ICMS SUBST. TRIB. ENERGIA ELETRICA", "" }  )
	aAdd( aBody, { "", "000274", "2436", "MULTA ISOLADA DE ICMS - ART. 55 LEI 6763/75", "" }  )
	aAdd( aBody, { "", "000275", "3012", "ICMS MINERAIS - OUTROS", "" }  )
	aAdd( aBody, { "", "000276", "3053", "FUNDO DE ERRADICACAO DA MISERIA - FEM POR APURACAO", "" }  )
	aAdd( aBody, { "", "000277", "3061", "ICMS OUTROS CAFÉ", "" }  )
	aAdd( aBody, { "", "000278", "3079", "ICMS - SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000279", "3087", "ICMS NFA - PRODUTOR RURAL", "" }  )
	aAdd( aBody, { "", "000280", "3095", "FUNDO DE ERRADICACAO DA MISERIA - FEM POR OPERACAO", "" }  )
	aAdd( aBody, { "", "000281", "3103", "FUNDO ERRADICAÇÃO DA MISÉRIA  – NOTIFICAÇÃO", "" }  )
	aAdd( aBody, { "", "000282", "3111", "NOTA FISCAL AVULSA - ICMS", "" }  )
	aAdd( aBody, { "", "000283", "3129", "NOTIFICAÇÃO ICMS SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000284", "3137", "ICMS SUBST. TRIB. - ANTECIPADA", "" }  )
	aAdd( aBody, { "", "000285", "3145", "ICMS OUTROS - DÉBITO EXTEMPORÂNEO", "" }  )
	aAdd( aBody, { "", "000286", "3152", "ICMS TRANSPORTES - OUTROS", "" }  )
	aAdd( aBody, { "", "000287", "3160", "ICMS COMUNICAÇÃO", "" }  )
	aAdd( aBody, { "", "000288", "3178", "ICMS OUTROS DIFERENÇA DE ALÍQUOTA", "" }  )
	aAdd( aBody, { "", "000289", "3186", "ICMS OUTROS IMPORTAÇÃO", "" }  )
	aAdd( aBody, { "", "000290", "3194", "ICMS OUTROS AGROPECUÁRIA - OUTROS", "" }  )
	aAdd( aBody, { "", "000291", "3202", "ICMS COMÉRCIO - OUTROS", "" }  )
	aAdd( aBody, { "", "000292", "3210", "ICMS OUTROS INDÚSTRIA - OUTROS", "" }  )
	aAdd( aBody, { "", "000293", "3228", "ICMS OUTRAS ORIGENS", "" }  )
	aAdd( aBody, { "", "000294", "3236", "ICMS SUBST. TRIB. - NOTIFICAÇÃO", "" }  )
	aAdd( aBody, { "", "000295", "3244", "ICMS DIFERENÇA DE ALÍQUOTA - AUTUAÇÕES", "" }  )
	aAdd( aBody, { "", "000296", "3251", "ICMS SUBST. TRIB. - ENTRADAS - AUTUAÇÃO", "" }  )
	aAdd( aBody, { "", "000297", "3269", "ICMS OUTROS - RECEITA ANTECIPADA - COMÉRCIO", "" }  )
	aAdd( aBody, { "", "000298", "3277", "ICMS OUTROS - RECEITA ANTECIPADA - INDÚSTRIA", "" }  )
	aAdd( aBody, { "", "000299", "3285", "ICMS OUTROS - ESTORNO ABATIMENTOS EPP", "" }  )
	aAdd( aBody, { "", "000300", "3293", "ICMS DIFERENÇA DE ALÍQUOTA - CONSTRUÇÃO CIVIL", "" }  )
	aAdd( aBody, { "", "000301", "3301", "ICMS - IMPORTAÇAO- CORREIOS", "" }  )
	aAdd( aBody, { "", "000302", "4002", "MULTA DE MORA S/ICMS - NORMAL", "" }  )
	aAdd( aBody, { "", "000303", "4226", "MULTA DE MORA S/ICMS - OUTROS", "" }  )
	aAdd( aBody, { "", "000304", "4234", "MULTA DE MORA S/ICMS - SUBST. TRIBUTÁRIA-NOT.", "" }  )
	aAdd( aBody, { "", "000305", "4242", "MULTA DE MORA S/ICMS - SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000306", "4606", "MULTA DE MORA S/ICMS - AUTO DENÚNCIA", "" }  )
	aAdd( aBody, { "", "000307", "4754", "MULTA DE MORA S/DEP. ADM-JUD. - ICMS", "" }  )
	aAdd( aBody, { "", "000308", "4945", "MULTA DE MORA FUNDO ERRAD MISERIA", "" }  )
	aAdd( aBody, { "", "000309", "4994", "MULTA DE MORA FUNDO ERRAD MISERIA - NOTIFICAÇÃO", "" }  )
	aAdd( aBody, { "", "000310", "5124", "MULTA REV. ICMS SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000311", "5223", "MULTA REV. ICMS - OUTROS - NORMAL", "" }  )
	aAdd( aBody, { "", "000312", "5231", "MULTA REV. ICMS - OUTROS EM DOBRO", "" }  )
	aAdd( aBody, { "", "000313", "5249", "MULTA ME/EPP", "" }  )
	aAdd( aBody, { "", "000314", "5256", "MULTA REV. ICMS - SUBS. TRIB. ENTRADAS - AUTUAÇÃO", "" }  )
	aAdd( aBody, { "", "000315", "5264", "MULTA REV. ICMS - DIF. ALÍQUOTA - AUTUAÇÕES", "" }  )
	aAdd( aBody, { "", "000316", "5272", "MULTA REV. NORMAL - FEM - NOTIFICACAO", "" }  )
	aAdd( aBody, { "", "000317", "5751", "MULTA REV. NORMAL S/DEP. ADM-JUD. ICMS", "" }  )
	aAdd( aBody, { "", "000318", "5769", "MULTA REV. DOBRO S/DEP. ADM-JUD. ICMS", "" }  )
	aAdd( aBody, { "", "000319", "6007", "JUROS S/ICMS NORMAL", "" }  )
	aAdd( aBody, { "", "000320", "6080", "JUROS S/ICMS - SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000321", "6122", "JUROS MORA - ICMS SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000322", "6221", "JUROS DE MORA SOBRE ICMS - OUTROS", "" }  )
	aAdd( aBody, { "", "000323", "6254", "JUROS S/MULTA ISOLADA ICMS ART.55", "" }  )
	aAdd( aBody, { "", "000324", "6759", "JUROS S/DEP. ADM. JUDICIAL - ICMS", "" }  )
	aAdd( aBody, { "", "000325", "6890", "JUROS SOBRE FUNDO DE ERRADICACAO DA MISERIA - FEM", "" }  )
	aAdd( aBody, { "", "000326", "6908", "JUROS MORA S/FEM - NOTIFICACAO", "" }  )
	aAdd( aBody, { "", "000327", "7120", "ICMS CONSUMIIDOR FINAL NÃO CONTRIB. OUTRA UF - POR OPERAÇÃO", "" }  )
	aAdd( aBody, { "", "000328", "7138", "ICMS CONSUMIDOR FINAL NÃO CONTRIB. OUTRA UF - POR APURACAO", "" }  )
	aAdd( aBody, { "", "000329", "7146", "ICMS FUNDO ESTADUAL DE COMBATE À POBREZA POR OPERAÇÃO EC/87", "" }  )
	aAdd( aBody, { "", "000330", "7153", "ICMS FUNDO ESTADUAL DE COMBATE À POBREZA POR APURAÇÃO EC/87", "" }  )
	aAdd( aBody, { "", "000331", "7187", "FUNDO DE COMBATE A POBREZA – EC/87 - NOTIFICAÇÃO", "" }  )
	aAdd( aBody, { "", "000332", "7211", "ICMS CONSUMIDOR FINAL NÃO CONTRIB. OUTRA UF-  NOTIFICAÇÃO", "" }  )
	aAdd( aBody, { "", "000333", "7286", "FUNDO DE ERRADICAÇÃO DA MISÉRIA – OPERAÇÃO PRÓPRIA", "" }  )
	aAdd( aBody, { "", "000334", "8193", "DIVIDA ATIVA DE ICMS - SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000335", "8201", "DIVIDA ATIVA NOTIFICACAO - ICMS SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000336", "8383", "DIVIDA ATIVA - MULTA DE MORA SOBRE ICMS - SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000337", "8482", "DIVIDA ATIVA DE FUNDO DE ERRADICACAO DA MISERIA", "" }  )
	aAdd( aBody, { "", "000338", "8516", "DIVIDA ATIVA DE MULTA DE REVALIDACAO - ICMS SIMPLES", "" }  )
	aAdd( aBody, { "", "000339", "8557", "DIVIDA ATIVA DE MULTA DE MORA - FEM", "" }  )
	aAdd( aBody, { "", "000340", "8607", "DIVIDA ATIVA DE MULTA DE REVALIDACAO - FEM - NOTIFICACAO", "" }  )
	aAdd( aBody, { "", "000341", "8763", "DIVIDA ATIVA - JUROS SOBRE ICMS - SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000342", "8813", "DIVIDA ATIVA DE JUROS DE MORA - ICMS SIMPLES NACIONAL", "" }  )
	aAdd( aBody, { "", "000343", "8821", "DIVIDA ATIVA -JUROS S/FUNDO ERRAD MISERIA-FEM", "" }  )
	aAdd( aBody, { "", "000344", "9019", "DÍVIDA ATIVA DE ICMS", "" }  )
	aAdd( aBody, { "", "000345", "9027", "DÍVIDA ATIVA MULTA ISOLADA - ICMS", "" }  )
	aAdd( aBody, { "", "000346", "9092", "DÍVIDA ATIVA ICMS SUBSTITUIÇÃO TRIBUTÁRIA", "" }  )
	aAdd( aBody, { "", "000347", "9126", "DÍVIDA ATIVA ICMS - DIFERENÇA DE ALÍQUOTA", "" }  )
	aAdd( aBody, { "", "000348", "9134", "DÍVIDA ATIVA ICMS  - SUBST. TRIB. - ENTRADA", "" }  )
	aAdd( aBody, { "", "000349", "9183", "DIVIDA ATIVA – MULTA ISOLADA DE ICMS – ART. 55 LEI 6763/75", "" }  )
	aAdd( aBody, { "", "000350", "9217", "DÍVIDA ATIVA DE MULTA DE MORA S/ICMS", "" }  )
	aAdd( aBody, { "", "000351", "9290", "DÍVIDA ATIVA DE MULTA DE MORA S/ICMS SUBST. TRIB.", "" }  )
	aAdd( aBody, { "", "000352", "9415", "DÍVIDA ATIVA MULTA REV. NORMAL ICMS", "" }  )
	aAdd( aBody, { "", "000353", "9605", "DÍVIDA ATIVA M. MORA S/ICMS", "" }  )
	aAdd( aBody, { "", "000354", "9613", "DÍVIDA ATIVA MULTA REV. EM DOBRO S/ICMS", "" }  )
	aAdd( aBody, { "", "000355", "9639", "DÍVIDA ATIVA MULTA REV. DIFERENÇA DE ALÍQUOTA", "" }  )
	aAdd( aBody, { "", "000355", "9647", "DÍVIDA ATIVA MULTA REV. SUBST. TRIB. - ENTRADA", "" }  )
	aAdd( aBody, { "", "000356", "9712", "DÍVIDA ATIVA MULTA ME/EPP", "" }  )
	aAdd( aBody, { "", "000357", "9811", "DÍVIDA ATIVA JUROS S/ICMS", "" }  )
	aAdd( aBody, { "", "000358", "9812", "DIV. ATIV.JUROS S/ M.ISOL. ICMS", "" }  )
	aAdd( aBody, { "", "000359", "9829", "DIVIDA ATIVA – MULTA ISOLADA DE ICMS – ART. 55 LEI 6763/75", "" }  )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )