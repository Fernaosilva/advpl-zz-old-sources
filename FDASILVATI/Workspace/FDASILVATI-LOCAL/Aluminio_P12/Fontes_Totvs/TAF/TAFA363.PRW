#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA363.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA363
Cadastro MVC de Codigos Retencao Rec. Federal

@author Denis R de Oliveira
@since 15/05/2014
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA363()
Local   oBrw        :=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Cadastro de Codigos Retencao Rec. Federal"
oBrw:SetAlias( 'CW9')
oBrw:SetMenuDef( 'TAFA363' ) 
CW9->(DbSetOrder(2))
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Denis R de Oliveira
@since 15/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA363" ,,,,.T. )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Denis R de Oliveira
@since 15/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruCW9  :=  FWFormStruct( 1, 'CW9' )
Local oModel    :=  MPFormModel():New( 'TAFA363' )

oModel:AddFields('MODEL_CW9', /*cOwner*/, oStruCW9)
oModel:GetModel('MODEL_CW9'):SetPrimaryKey({'CW9_FILIAL','CW9_ID'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Denis R de Oliveira
@since 15/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local   oModel      :=  FWLoadModel( 'TAFA363' )
Local   oStruCW9    :=  FWFormStruct( 2, 'CW9' )
Local   oView       :=  FWFormView():New()
                                            
oStruCW9:RemoveField('CW9_ID')

oView:SetModel( oModel )
oView:AddField( 'VIEW_CW9', oStruCW9, 'MODEL_CW9' )

oView:EnableTitleView( 'VIEW_CW9', STR0001 )    //"Cadastro de Codigos Retencao Rec. Federal"
oView:CreateHorizontalBox( 'FIELDSCW9', 100 )
oView:SetOwnerView( 'VIEW_CW9', 'FIELDSCW9' )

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

Local aHeader	:=	{}
Local aBody	:=	{}
Local aRet		:=	{}

nVerAtu := 1003

If nVerEmp < nVerAtu
	aAdd( aHeader, "CW9_FILIAL" )
	aAdd( aHeader, "CW9_ID" )
	aAdd( aHeader, "CW9_CODIGO" )
	aAdd( aHeader, "CW9_DESCRI" )
	aAdd( aHeader, "CW9_DESCOM" )
	aAdd( aHeader, "CW9_DTINI" )
	aAdd( aHeader, "CW9_DTFIN" )

	aAdd( aBody, { "", "7ebb9b31-02d8-bb09-d6dd-0ce453a2ba2e", "4085", "CSLL – RETENÇÃO ÓRGÃOS/AUTARQUIAS/FUNDAÇÕES DOS ESTADOS, DISTRITO FEDERAL E MUNICÍPIOS", "", "20140101", "" } )
	aAdd( aBody, { "", "ae7b99f2-cae7-33ac-706b-b9950dd3fde2", "4397", "CSLL – RETENÇÃO ÓRGÃOS/AUTARQUIAS/FUNDAÇÕES DOS ESTADOS, DISTRITO FEDERAL E MUNICÍPIOS ( PJ AMPARADA POR MEDIDA JUDICIAL)", "", "20140101", "" } )
	aAdd( aBody, { "", "8c2ddf93-0687-9c81-959f-153f79e3e585", "5928", "RENDIMENTOS DECORRENTES DE DECISÃO DA JUSTIÇA FEDERAL", "", "20140101", "" } )
	aAdd( aBody, { "", "5ada0c32-fb94-0377-45d1-5348dd41448c", "5936", "RENDIMENTOS DECORRENTES DE DECISÃO DA JUSTIÇA DO TRABALHO", "", "20140101", "" } )
	aAdd( aBody, { "", "cb3426ea-3da8-1914-5af6-0f4f0adc8669", "5944", "PAGAMENTOS DE PESSOA JURÍDICA A PESSOA JURÍDICA POR SERVIÇOS DE FACTORING", "", "20140101", "" } )
	aAdd( aBody, { "", "cd2b0233-1d81-79b8-e6b0-b60a8973ba01", "6147", "ALIMENTAÇÃO/ENERGIA ELÉTRICA/SERVIÇOS PRESTADOS COM EMPREGO DE MATERIAIS/CONSTRUÇÃO CIVIL POR EMPREITADA COM EMPREGO DE MATÉRIAS/SERVIÇOS HOSPITALARES PRESTADOS POR ESTABELECIMENTOS", "", "20140101", "" } )
	aAdd( aBody, { "", "95cb7755-aa39-d3c4-ecc3-93b9cf109e0b", "6175", "PASSAGENS AÉREAS, RODOVIÁRIAS E DEMAIS SERVIÇOS DE TRANSPORTE DE PASSAGEIROS, EXCETO AS RELACIONADAS NO CÓDIGO 8850", "", "20140101", "" } )
	aAdd( aBody, { "", "563e922b-16b1-27ca-a1d7-2b17cf4fe6c4", "6188", "SERVIÇOS PRESTADOS POR BANCOS COMERCIAIS, DE INVESTIMENTO E DE DESENVOLVIMENTO, CAIXAS ECONÔMICAS, SOCIEDADES DE CRÉDITO, FINANCIAMENTO, INVESTIMENTO, DE CRÉDITO IMOBILIÁRIO E CÂMBIO", "", "20140101", "" } )
	aAdd( aBody, { "", "7d802bcf-52c8-e1f2-74ad-5e20c8744623", "6190", "SERVIÇOS DE ABASTECIMENTO DE ÁGUA, TELEFONE, CORREIO E TELÉGRAFOS, VIGILÂNCIA, LIMPEZA, LOCAÇÃO DE MÃO DE OBRA, INTERMEDIAÇÃO DE NEGÓCIOS, ADMINISTRAÇÃO OU CESSÃO DE BENS IMÓVEIS, MÓ", "", "20140101", "" } )
	aAdd( aBody, { "", "88553b1c-38e6-4a3a-c162-98b569600b04", "6228", "CSLL - RETENÇÃO EMPRESA PÚBLICA/SOCIEDADE DE ECONOMIA MISTA/DEMAIS ENTIDADES (PJ AMPARADA POR MEDIDA JUDICIAL)", "", "20140101", "" } )
	aAdd( aBody, { "", "fb0ef8f0-304d-7a03-81e5-85ef82d10d8f", "6256", "IRPJ - RETENÇÃO EMPRESA PÚBLICA/SOCIEDADE DE ECONOMIA MISTA/DEMAIS ENTIDADES (PJ AMPARADA POR MEDIDA JUDICIAL)", "", "20140101", "" } )
	aAdd( aBody, { "", "4191e39e-754b-e3cd-ac30-3a77bad581c0", "8739", "GASOLINA/DIESEL/GLP E ÁLCOOL ADQUIRIDO NO VAREJO", "", "20140101", "" } )
	aAdd( aBody, { "", "d3e577c2-1d74-39a9-ae46-83c63a48db50", "8767", "TRANSPORTE INTERNACIONAL DE CARGAS OU DE PASSAGEIROS EFETUADOS POR EMPRESAS NACIONAIS/ESTALEIROS NAVAIS BRASILEIROS NAS ATIVIDADES DE CONSTRUÇÃO, CONSERVAÇÃO, MODERNIZAÇÃO, CONVERSÃO", "", "20140101", "" } )
	aAdd( aBody, { "", "0407352d-cf75-d578-96b5-1689a4bf9644", "8850", "TRANSPORTE INTERNACIONAL DE PASSAGEIROS EFETUADO POR EMPRESAS NACIONAIS", "", "20140101", "" } )
	aAdd( aBody, { "", "445e20f6-8f74-ee42-1959-22f81ce9bd48", "8863", "BENS OU SERVIÇOS ADQUIRIDOS DE SOCIEDADES COOPERATIVAS E ASSOCIAÇÕES PROFISSIONAIS OU ASSEMELHADAS", "", "20140101", "" } )
	aAdd( aBody, { "", "96eca266-cb36-437d-506f-e95fd88b1237", "9060", "GASOLINA, ÓLEO DIESEL, GÁS LIQUEFEITO DE PETRÓLEO (GLP) E QUEROSENE DE AVIAÇÃO ADQUIRIDO DE PRODUTOR OU IMPORTADOR/DEMAIS COMBUSTÍVEIS DERIVADOS DE PETRÓLEO, ADQUIRIDOS DE PRODUTOR,", "", "20140101", "" } )
	aAdd( aBody, { "", "c1d3bb4a-cf44-dc1e-8efe-03223296ef4f", "9997", "OUTRAS RETENÇÕES NÃO ESPECIFICADAS ACIMA", "", "20140101", "" } )
	aAdd( aBody, { "", "e139b360-374c-64d7-56e6-ed3b11b74f40", "0916", "PRÊMIOS OBTIDOS EM CONCURSOS E SORTEIOS", "", "20140101", "" } )
	aAdd( aBody, { "", "9e3976e2-9d48-ecc5-0d87-66629f401659", "0924", "FICART E DEMAIS RENDIMENTOS DE CAPITAL (DAY-TRADE)", "", "20140101", "" } )
	aAdd( aBody, { "", "ad311761-7c17-c50f-648d-f40538dacdbe", "1708", "REMUNERAÇÃO DE SERVIÇOS PROFISSIONAIS PRESTADOS POR PESSOA JURÍDICA", "", "20140101", "" } )
	aAdd( aBody, { "", "37535630-9b41-4684-9798-ee8efbdd2f8e", "3277", "RENDIMENTOS DE PARTES BENEFICIÁRIAS OU DE FUNDADOR", "", "20140101", "" } )
	aAdd( aBody, { "", "b572770e-68a9-7278-b026-3aac03c33090", "3426", "APLICAÇÕES FINANCEIRAS DE RENDA FIXA", "", "20140101", "" } )
	aAdd( aBody, { "", "f925d75e-efb1-7c63-2480-cde691f24bd8", "5204", "FRANQUIAS EMPRESARIAIS/LUCROS CESSANTES", "", "20140101", "" } )
	aAdd( aBody, { "", "365a6769-d645-6ec3-c188-61f1120a8292", "5232", "APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO IMOBILIÁRIOS", "", "20140101", "" } )
	aAdd( aBody, { "", "daf2d9f0-11b8-bf1a-a1b9-f2a57821bb00", "5273", "OPERAÇÕES DE SWAP", "", "20140101", "" } )
	aAdd( aBody, { "", "c985a977-bae1-9e9b-6501-a84f61cf998f", "5557", "MERCADO DE RENDA VARIÁVEL", "", "20140101", "" } )
	aAdd( aBody, { "", "1f541b8f-9f8e-a631-bd75-9785e2684b60", "5706", "JUROS SOBRE O CAPITAL PRÓPRIO", "", "20140101", "" } )
	aAdd( aBody, { "", "8442467e-cd69-6896-0471-0cab30c49c0c", "5928", "RENDIMENTOS DECORRENTES DE DECISÃO DA JUSTIÇA FEDERAL", "", "20140101", "" } )
	aAdd( aBody, { "", "7c2b72b5-85c4-776c-e502-cb6c7f862242", "5936", "RENDIMENTOS DECORRENTES DE DECISÃO DA JUSTIÇA DO TRABALHO", "", "20140101", "" } )
	aAdd( aBody, { "", "f095562d-a545-cca4-d1b7-c087e5a8edf4", "5944", "PAGAMENTO DE PESSOA JURÍDICA A PESSOA JURÍDICA POR SERVIÇOS DE FACTORING", "", "20140101", "" } )
	aAdd( aBody, { "", "fc0fa76c-cefa-f87b-c306-04fe082e1f93", "5952", "CSLL – RETENÇÃO SOBRE PAGAMENTOS DE PESSOA JURÍDICA A PESSOA JURÍDICA DE DIREITO PRIVADO/LEI N° 10.833/2003", "", "20140101", "" } )
	aAdd( aBody, { "", "509ccc7c-37da-1419-a1ef-3893d75cc895", "5987", "CSLL – RETENÇÃO SOBRE PAGAMENTOS DE PESSOA JURÍDICA A PESSOA JURÍDICA DE DIREITO PRIVADO- PAGAMENTOS A PJ AMPARADA POR MEDIDA JUDICIAL (LEI N° 10.833/2003)", "", "20140101", "" } )
	aAdd( aBody, { "", "888063f9-689a-37cf-1ea8-0bf447aeacef", "6800", "APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO - RENDA FIXA", "", "20140101", "" } )
	aAdd( aBody, { "", "328cc640-6409-580e-eb4c-5054cdb0e034", "6813", "APLICAÇÕES FINANCEIRAS EM FUNDOS DE INVESTIMENTO – AÇÕES", "", "20140101", "" } )
	aAdd( aBody, { "", "3a898632-95be-8143-0e8d-44bb7a5bb53f", "8045", "RENDIMENTOS NAO ESPECIFICADOS (CONDENACOES JUDICIAIS, MULTAS E VANTAGENS)", "", "20140101", "" } )
	aAdd( aBody, { "", "d0734388-82bd-9981-2c37-6e6ba5f1ed18", "8468", "OPERAÇÕES DAY-TRADE", "", "20140101", "" } )
	aAdd( aBody, { "", "56d17263-5eda-b5c5-cb72-f0a595de1fc2", "9385", "MULTAS E QUALQUER OUTRA VANTAGEM EM VIRTUDE DE RESCISÃO DE CONTRATO", "", "20140101", "" } )
	aAdd( aBody, { "", "b956199c-8d48-0320-1047-a12f0dc82631", "9998", "CSLL - OUTRAS RETENÇÕES NÃO ESPECIFICADAS ACIMA", "", "20140101", "" } )
	aAdd( aBody, { "", "9ceac37d-b40b-076c-0c6f-f98da7d2a551", "9999", "IRPJ - OUTRAS RETENÇÕES NÃO ESPECIFICADAS ACIMA", "", "20140101", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )