 #INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA177.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA177
Cadastro MVC de Tipos de Creditos de ICMS 

@author Danilo L Zanaga
@since 10/08/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA177()
Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription(STR0001) //Cadastro de Tipos de Creditos de ICMS 
oBrw:SetAlias( 'C4Z')
oBrw:SetMenuDef( 'TAFA177' )
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Danilo L Zanaga
@since 10/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA177" )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Danilo L Zanaga
@since 10/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC4Z 	:= 	FWFormStruct( 1, 'C4Z' )
Local oModel 	:= 	MPFormModel():New( 'TAFA177' )

oModel:AddFields('MODEL_C4Z', /*cOwner*/, oStruC4Z)

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Danilo L Zanaga
@since 10/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local 	oModel 		:= 	FWLoadModel( 'TAFA177' )
Local 	oStruC4Z 	:= 	FWFormStruct( 2, 'C4Z' )
Local 	oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C4Z', oStruC4Z, 'MODEL_C4Z' )

oView:EnableTitleView( 'VIEW_C4Z', STR0001 ) //Cadastro de Tipos de Creditos de ICMS 
oView:CreateHorizontalBox( 'FIELDSC4Z', 100 )
oView:SetOwnerView( 'VIEW_C4Z', 'FIELDSC4Z' )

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

nVerAtu := 1011

If nVerEmp < nVerAtu

	aAdd( aHeader, "C4Z_FILIAL" )
	aAdd( aHeader, "C4Z_ID" )
	aAdd( aHeader, "C4Z_CODIGO" )
	aAdd( aHeader, "C4Z_DESCRI" )
	aAdd( aHeader, "C4Z_VALIDA" )

	aAdd( aBody, { "", "000001", "AC01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000002", "AC21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000003", "AC41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000004", "AC61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000005", "AC81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000006", "AC99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000007", "AL01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000008", "AL21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000009", "AL41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000010", "AL61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000011", "AL81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000012", "AL99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000013", "AM01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000014", "AM21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000015", "AM41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000016", "AM61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000017", "AM81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000018", "AM99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000019", "AP01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000020", "AP21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000021", "AP41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000022", "AP61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000023", "AP81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000024", "AP99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000025", "BA01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000026", "BA21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000027", "BA41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000028", "BA61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000029", "BA81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000030", "BA99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000031", "CE01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000032", "CE21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000033", "CE41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000034", "CE61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000035", "CE81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000036", "CE99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000037", "DF01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000038", "DF21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000039", "DF41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000040", "DF61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000041", "DF81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000042", "DF99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000043", "ES01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000044", "ES21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000045", "ES41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000046", "ES61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000047", "ES81",	"ESTORNO", "" } )
	aAdd( aBody, { "", "000048", "ES99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000049", "GO01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000050", "GO21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000051", "GO41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000052", "GO61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000053", "GO81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000054", "GO99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000055", "MA01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000056", "MA21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000057", "MA41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000058", "MA61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000059", "MA81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000060", "MA99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000061", "MG01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000062", "MG21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000063", "MG41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000064", "MG61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000065", "MG81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000066", "MG99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000067", "MS01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000068", "MS21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000069", "MS41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000070", "MS61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000071", "MS81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000072", "MS99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000073", "MT01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000074", "MT21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000075", "MT41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000076", "MT61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000077", "MT81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000078", "MT99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000079", "PA01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000080", "PA21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000081", "PA41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000082", "PA61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000083", "PA81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000084", "PA99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000085", "PB01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000086", "PB21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000087", "PB41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000088", "PB61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000089", "PB81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000090", "PB99",	"OUTROS", "" } )
	aAdd( aBody, { "", "000091", "PE01",	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000092", "PE21",	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000093", "PE41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000094", "PE61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000095", "PE81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000096", "PE99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000097", "PI01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000098", "PI21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000099", "PI41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000100", "PI61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000101", "PI81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000102", "PI99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000103", "PR01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000104", "PR21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000105", "PR41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000106", "PR61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000107", "PR81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000108", "PR99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000109", "RJ01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000110", "RJ21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000111", "RJ41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000112", "RJ61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000113", "RJ81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000114", "RJ99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000115", "RN01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000116", "RN21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000117", "RN41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000118", "RN61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000119", "RN81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000120", "RN99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000121", "RO01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000122", "RO21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000123", "RO41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000124", "RO61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000125", "RO81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000126", "RO99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000127", "RR01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000128", "RR21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000129", "RR41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000130", "RR61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000131", "RR81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000132", "RR99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000133", "RS01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000134", "RS21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000135", "RS41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000136", "RS61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000137", "RS81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000138", "RS99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000139", "SC01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000140", "SC21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000141", "SC41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000142", "SC61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000143", "SC81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000144", "SC99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000145", "SE01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000146", "SE21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000147", "SE41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000148", "SE61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000149", "SE81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000150", "SE99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000151", "SP01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000152", "SP21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000153", "SP41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000154", "SP61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000155", "SP81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000156", "SP99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000157", "TO01", 	"DEDUCAO", "" } )
	aAdd( aBody, { "", "000158", "TO21", 	"COMPENSACAO", "" } )
	aAdd( aBody, { "", "000159", "TO41", 	"TRANSFERENCIA", "" } )
	aAdd( aBody, { "", "000160", "TO61", 	"RESTITUICAO", "" } )
	aAdd( aBody, { "", "000161", "TO81", 	"ESTORNO", "" } )
	aAdd( aBody, { "", "000162", "TO99", 	"OUTROS", "" } )
	aAdd( aBody, { "", "000163", "BA02",	"DEDUÇÃO - UTILIZADO PARA PAGAMENTO DE DÉBITO DO IMPOSTO DECORRENTE DE ENTRADA DE MERCADORIA IMPORTADA DO EXTERIOR, DO PRÓPRIO CONTRIBUINTE",                                                                                  	 	 ""} )	        
	aAdd( aBody, { "", "000164", "BA03",	"DEDUÇÃO - UTILIZADO PARA PAGAMENTO DE DÉBITO DO IMPOSTO DECORRENTE DE DENÚNCIA ESPONTÂNEA (DECLARAÇÃO DE DÉBITO), DO PRÓPRIO CONTRIBUINTE",                                                                                   	 	 ""} )	        
	aAdd( aBody, { "", "000165", "BA04",	"DEDUÇÃO - UTILIZADO PARA PAGAMENTO DE DÉBITO DO IMPOSTO DECORRENTE DE AUTUAÇÃO FISCAL E NOTIFICAÇÃO FISCAL, DO PRÓPRIO CONTRIBUINTE",                                                                                          	 ""} )	        
	aAdd( aBody, { "", "000166", "BA05",	"DEDUÇÃO - UTILIZADO NA TRANSFERÊNCIA A OUTRO ESTABELECIMENTO DA MESMA EMPRESA, PARA COMPENSAÇÃO COM O ICMS NORMAL",                                                                                                            	 ""} )	        
	aAdd( aBody, { "", "000167", "BA06",	"DEDUÇÃO - UTILIZADO PARA TRANSFERÊNCIA OUTRO ESTABELECIMENTO DA MESMA EMPRESA, PARA PAGAMENTO DE DÉBITO DO IMPOSTO DECORRENTE DE ENTRADA DE MERCADORIA IMPORTADA DO EXTERIOR",                                                 	 ""} )	        
	aAdd( aBody, { "", "000168", "BA07",	"DEDUÇÃO - UTILIZADO PARA TRANSFERÊNCIA A OUTRO ESTABELECIMENTO DA MESMA EMPRESA, PARA PAGAMENTO DE DÉBITO DO IMPOSTO DECORRENTE DE DENÚNCIA ESPONTÂNEA",                                                                       	 ""} )	        
	aAdd( aBody, { "", "000169", "BA08",	"DEDUÇÃO - UTILIZADO PARA TRANSFERÊNCIA A OUTRO ESTABELECIMENTO DA MESMA EMPRESA, PARA PAGAMENTO DE DÉBITO DO IMPOSTO DECORRENTE DE AUTUAÇÃO FISCAL E NOTIFICAÇÃO FISCAL",                                                      	 ""} )	        
	aAdd( aBody, { "", "000170", "BA09",	"DEDUÇÃO - UTILIZADO NA TRANSFERÊNCIA A TERCEIROS, PARA COMPENSAÇÃO COM O ICMS NORMAL",                                                                                                                                         	 ""} )	        
	aAdd( aBody, { "", "000171", "BA10",	"DEDUÇÃO - UTILIZADO NA TRANSFERÊNCIA A TERCEIROS, PARA PAGAMENTO DE DÉBITO DO IMPOSTO DECORRENTE DE ENTRADA DE MERCADORIA IMPORTADA DO EXTERIOR",                                                                              	 ""} )	        
	aAdd( aBody, { "", "000172", "BA11",	"DEDUÇÃO - UTILIZADO NA TRANSFERÊNCIA A TERCEIROS, PARA PAGAMENTO DE DÉBITO DO IMPOSTO DECORRENTE DE DENÚNCIA ESPONTÂNEA",                                                                                                      	 ""} )	        
	aAdd( aBody, { "", "000173", "BA12",	"DEDUÇÃO - UTILIZADO NA TRANSFERÊNCIA A TERCEIROS, PARA PAGAMENTO DE DÉBITO DO IMPOSTO DECORRENTE DE AUTUAÇÃO FISCAL E NOTIFICAÇÃO FISCAL",                                                                                     	 ""} )	        
	aAdd( aBody, { "", "000174", "GO02",	"COMPENSAÇÃO DE AUTO DE INFRAÇÃO",                                                                                                                                                                                              	 ""} )	        
	aAdd( aBody, { "", "000175", "GO03",	"TRANSFERÊNCIA DE CRÉDITO",                                                                                                                                                                                                     	 ""} )	        
	aAdd( aBody, { "", "000176", "GO04",	"RESTITUIÇÃO DE CRÉDITO EM MOEDA",                                                                                                                                                                                              	 ""} )	        
	aAdd( aBody, { "", "000177", "GO05",	"DEDUÇÃO DO ICMS SUBSTITUIÇÃO TRIBUTÁRIA APURADO NO MÊS (SUBSTITUTO)",                                                                                                                                                          	 ""} )	        
	aAdd( aBody, { "", "000178", "GO06",	"COMPENSAÇÃO COM DOCUMENTO DE ARRECADAÇÃO (SUBSTITUIÇÃO TRIBUTÁRIA)",                                                                                                                                                           	 ""} )	        
	aAdd( aBody, { "", "000179", "GO07",	"ESTORNO DE CRÉDITO",                                                                                                                                                                                                           	 ""} )	        
	aAdd( aBody, { "", "000180", "GO08",	"DEDUÇÃO DO ICMS OPERAÇÕES NÃO INCENTIVADAS - FOMENTAR/PRODUZIR",                                                                                                                                                               	 ""} )	        
	aAdd( aBody, { "", "000181", "GO09",	"DEDUÇÃO DO ICMS MÉDIA - FOMENTAR/PRODUZIR",                                                                                                                                                                                    	 ""} )	        
	aAdd( aBody, { "", "000182", "GO10",	"DEDUÇÃO DO ICMS PARCELA NÃO FINANCIADA - FOMENTAR/PRODUZIR",                                                                                                                                                                   	 ""} )	        
	aAdd( aBody, { "", "000183", "MG02",	"UTILIZAÇÃO DE CRÉDITO LIMITADO PARA ABATIMENTO DE SALDO DEVEDOR",                                                                                                                                                              	 ""} )	        
	aAdd( aBody, { "", "000184", "MG03",	"UTILIZAÇÃO DE CRÉDITO PARA ABATIMENTO DE SALDO DEVEDOR SEM LIMITAÇÃO",                                                                                                                                                         	 ""} )
	aAdd( aBody, { "", "000185", "MG03",	"UTILIZAÇÃO DE CRÉDITO PARA ABATIMENTO DE SALDO DEVEDOR NA APURAÇÃO DE ICMS OPERAÇÕES PRÓPRIAS",                                                                                                                                	 ""} )	        
	aAdd( aBody, { "", "000186", "MG04",	"UTILIZAÇÃO DE CRÉDITO PARA ABATIMENTO DE SALDO DEVEDOR - FEM OPERAÇÕES PRÓPRIAS",                                                                                                                                              	 ""} )	        
	aAdd( aBody, { "", "000187", "MG05",	"UTILIZAÇÃO DE CRÉDITO PARA ABATIMENTO DE SALDO DEVEDOR - FEM SUBSTITUIÇÃO TRIBUTÁRIA",                                                                                                                                         	 ""} )	        
	aAdd( aBody, { "", "000188", "MG22",	"UTILIZAÇÃO DE CRÉDITO PARA PAGAMENTO DE CRÉDITO TRIBUTÁRIO",                                                                                                                                                                   	 ""} )	        
	aAdd( aBody, { "", "000189", "MG23",	"UTILIZAÇÃO DE CRÉDITO PARA PAGAMENTO DE ICMS IMPORTAÇÃO DE ATIVO PERMANENTE",                                                                                                                                                  	 ""} )	        
	aAdd( aBody, { "", "000190", "MG24",	"UTILIZAÇÃO DE CRÉDITO PARA PAGAMENTO DE ICMS DIF. ALÍQUOTA DE MERCADORIA P/ ATIVO PERMANENTE",                                                                                                                                 	 ""} )	        
	aAdd( aBody, { "", "000191", "MG42",	"CRÉDITO TRANSFERIDO PARA PAGAMENTO DE COTAS / AÇÕES",                                                                                                                                                                          	 ""} )	        
	aAdd( aBody, { "", "000192", "MG43",	"CRÉDITO TRANSFERIDO PARA AQUISIÇÃO DE ATIVO PERMANENTE",                                                                                                                                                                      		 ""} )	        
	aAdd( aBody, { "", "000193", "MG44",	"CRÉDITO TRANSFERIDO PARA AQUISIÇÃO DE MATERIAL DE CONSTRUÇÃO",                                                                                                                                                                 	 ""} )	        
	aAdd( aBody, { "", "000194", "MG45",	"CRÉDITO TRANSFERIDO PARA AQUISIÇÃO DE MERCADORIA",                                                                                                                                                                             	 ""} )	        
	aAdd( aBody, { "", "000195", "MG46",	"CRÉDITO TRANSFERIDO PARA DISTRIBUIDOR DE ENERGIA/COMUNICAÇÃO OU CONSORCIADO",                                                                                                                                                  	 ""} )	        
	aAdd( aBody, { "", "000196", "MG47",	"CRÉDITO TRANSFERIDO PARA ESTABELECIMENTO DE MESMA TITULARIDADE SITUADO NO ESTADO",                                                                                                                                             	 ""} )	        
	aAdd( aBody, { "", "000197", "MG48",	"CRÉDITO TRANSFERIDO PARA OUTRO CONTRIBUINTE MINEIRO",                                                                                                                                                                          	 ""} )	        
	aAdd( aBody, { "", "000198", "MG49",	"CRÉDITO TRANSFERIDO PARA CONTRIBUINTE MINEIRO P/ INSTALAÇÃO OU EXPANSÃO DO ESTABELECIMENTO",                                                                                                                                   	 ""} )	        
	aAdd( aBody, { "", "000199", "MG50",	"CRÉDITO TRANSFERIDO PARA ESTABELECIMENTO DE MESMA TITULARIDADE P/ PGTO. DE CRÉD. TRIBUTÁRIO",                                                                                                                                  	 ""} )	        
	aAdd( aBody, { "", "000200", "MG51",	"CRÉDITO TRANSFERIDO PARA OUTRO CONTRIBUINTE MINEIRO PARA PGTO. DE CRÉDITO TRIBUTÁRIO",                                                                                                                                         	 ""} )	        
	aAdd( aBody, { "", "000201", "MG52",	"CRÉDITO TRANSFERIDO PARA OUTRO CONTRIBUINTE MINEIRO PARA PGTO. DE ICMS IMPORTAÇÃO",                                                                                                                                            	 ""} )	        
	aAdd( aBody, { "", "000202", "MG53",	"CRÉDITO TRANSFERIDO PARA CONTRIBUINTE PAULISTA - PROT. ICMS 12/84",                                                                                                                                                            	 ""} )	        
	aAdd( aBody, { "", "000203", "SE42",	"TRANSFERÊNCIA DE SALDO CREDOR ACUMULADO PARA O LIVRO APURAÇÃO II",                                                                                                                                                             	 ""} )	        
	aAdd( aBody, { "", "000204", "SE43",	"TRANSF. CRÉDITO FISCAL ACUMULADO PARA O LIVRO APURAÇÃO I",                                                                                                                                                                     	 ""} )	        
	aAdd( aBody, { "", "000205", "SE44",	"TRANSF. CRÉDITO FISCAL ACUMULADO PARA OUTRO CONTRIBUINTE",                                                                                                                                                                     	 ""} )	        
	aAdd( aBody, { "", "000206", "SE45",	"CENTRALIZADA:TRANSF. DE SALDO CREDOR",                                                                                                                                                                                         	 ""} )	        
	aAdd( aBody, { "", "000207", "SE46",	"CRÉDITO FISCAL ACUMULADO DO MÊS TRANSFERIDO DO LIVRO APURAÇÃO I",                                                                                                                                                              	 ""} )	        
	aAdd( aBody, { "", "000208", "SE91",	"CRÉDITO FISCAL ACUMULADO UTILIZADO NA AQUISIÇÃO DE BENS",                                                                                                                                                                      	 ""} )	        
	aAdd( aBody, { "", "000209", "SE92",	"CRÉDITO FISCAL ACUMULADO UTILIZADO NA AQUISIÇÃO DE INSUMO E MATÉRIA-PRIMA",                                                                                                                                                    	 ""} )	        
	aAdd( aBody, { "", "000210", "SE93",	"CRÉDITO FISCAL ACUMULADO UTILIZADO NO PAGAMENTO DE DÉBITOS",                                                                                                                                                                   	 ""} )	        
	aAdd( aBody, { "", "000211", "RJ02",	"UTILIZAÇÃO DO PRÓPRIO PARA PAGAMENTO DE DÍVIDA ATIVA",                                                                                                                                                                         	 ""} )	        
	aAdd( aBody, { "", "000212", "RJ03",	"UTILIZAÇÃO DO PRÓPRIO PARA PAGAMENTO DE PARCELAMENTO",                                                                                                                                                                         	 ""} )	        
	aAdd( aBody, { "", "000213", "RJ04",	"UTILIZAÇÃO DO PRÓPRIO PARA PAGAMENTO DE ICMS DE IMPORTAÇÃO",                                                                                                                                                                   	 ""} )	        
	aAdd( aBody, { "", "000214", "RJ05",	"UTILIZAÇÃO DO PRÓPRIO PARA PAGAMENTO DE SUCATA EM GERAL",                                                                                                                                                                     		 ""} )	        
	aAdd( aBody, { "", "000215", "RJ10",	"COMPENSAÇÕES ENTRE ESTABELECIMENTOS PARA UTILIZAÇÃO NA  APURAÇÃO NORMAL",                                                                                                                                                      	 ""} )	        
	aAdd( aBody, { "", "000216", "RJ11",	"TRANSFERÊNCIA ENTRE ESTABELECIMENTOS DO MESMO SUJEITO PASSIVO PARA PAGAMENTO DE AUTO DE INFRAÇÃO",                                                                                                                             	 ""} )	        
	aAdd( aBody, { "", "000217", "RJ12",	"TRANSFERÊNCIA ENTRE ESTABELECIMENTOS DO MESMO SUJEITO PASSIVO PARA PAGAMENTO DE DÉBITO INSCRITO EM DÍVIDA ATIVA",                                                                                                              	 ""} )	        
	aAdd( aBody, { "", "000218", "RJ13",	"TRANSFERÊNCIA ENTRE ESTABELECIMENTOS DO MESMO SUJEITO PASSIVO PARA PAGAMENTO DE PARCELAMENTO",                                                                                                                                 	 ""} )	        
	aAdd( aBody, { "", "000219", "RJ14",	"TRANSFERÊNCIA ENTRE ESTABELECIMENTOS DO MESMO SUJEITO PASSIVO PARA PAGAMENTO DE IMPORTAÇÃO",                                                                                                                                   	 ""} )	        
	aAdd( aBody, { "", "000220", "RJ15",	"TRANSFERÊNCIA ENTRE ESTABELECIMENTOS DO MESMO SUJEITO PASSIVO PARA PAGAMENTO DE SUCATA EM GERAL",                                                                                                                              	 ""} )	        
	aAdd( aBody, { "", "000221", "RJ20",	"TRANSFERÊNCIA PARA TERCEIROS PARA UTILIZAÇÃO NA APURAÇÃO NORMAL",                                                                                                                                                              	 ""} )	        
	aAdd( aBody, { "", "000222", "RJ22",	"TRANSFERÊNCIA PARA TERCEIROS PARA PAGAMENTO DE DÉBITO INSCRITO EM DÍVIDA ATIVA",                                                                                                                                               	 ""} )	        
	aAdd( aBody, { "", "000223", "RJ23",	"TRANSFERÊNCIA PARA TERCEIROS PARA PAGAMENTO DE PARCELAMENTO",                                                                                                                                                                  	 ""} )	        
	aAdd( aBody, { "", "000224", "RJ24",	"TRANSFERÊNCIA PARA TERCEIROS PARA PAGAMENTO DE ICMS DE IMPORTAÇÃO",                                                                                                                                                            	 ""} )	        
	aAdd( aBody, { "", "000225", "RJ25",	"TRANSFERÊNCIA PARA TERCEIROS PARA PAGAMENTO DE SUCATA EM GERAL",                                                                                                                                                             	 	 ""} )	        
	aAdd( aBody, { "", "000226", "RJ30",	"BAIXA DE PROVISÃO POR INDEFERIMENTO",                                                                                                                                                                                          	 ""} )	        
	aAdd( aBody, { "", "000227", "RJ31",	"BAIXA DE PROVISÃO POR DESISTÊNCIA",                                                                                                                                                                                            	 ""} )	        
	aAdd( aBody, { "", "000228", "RJ32",	"UTILIZAÇÃO DA PROVISÃO PARA USO PRÓPRIO",                                                                                                                                                                                      	 ""} )	        
	aAdd( aBody, { "", "000229", "RJ33",	"UTILIZAÇÃO DA PROVISÃO PARA TRANSFERÊNCIA PARA TERCEIROS",                                                                                                                                                                     	 ""} )	        
	aAdd( aBody, { "", "000230", "RJ06",	"UTILIZAÇÃO DO PRÓPRIO NA APURAÇÃO NORMAL",                                                                                                                                                                                     	 ""} )	        
	aAdd( aBody, { "", "000231", "RN70",	"EXPORTAÇÃO - CRÉDITO EXPORTAÇÃO HOMOLOGADO",                                                                                                                                                                                   	 ""} )	        
	aAdd( aBody, { "", "000232", "RN71",	"EXPORTAÇÃO – BAIXA DE CRÉDITO EXPORTAÇÃO POR ACUMULAÇÃO INDEVIDA",                                                                                                                                                             	 ""} )	        
	aAdd( aBody, { "", "000233", "RN72",	"EXPORTAÇÃO - COMPENSAÇÃO CRÉDITO EXPORTAÇÃO HOMOLOGADO",                                                                                                                                                                       	 ""} )	        
	aAdd( aBody, { "", "000234", "RN73",	"EXPORTAÇÃO - PROVISIONAMENTO CRÉDITO EXPORTAÇÃO HOMOLOGADO",                                                                                                                                                                   	 ""} )	        
	aAdd( aBody, { "", "000235", "RN74",	"EXPORTAÇÃO - COMPENSAÇÃO CRÉDITO EXPORTAÇÃO PROVISIONADO COM DÉBITO DE ICMS ANTECIPADO",                                                                                                                                       	 ""} )	        
	aAdd( aBody, { "", "000236", "RN75",	"EXPORTAÇÃO - COMPENSAÇÃO CRÉDITO EXPORTAÇÃO PROVISIONADO COM DÉBITO DE DIFERENÇA DE ALÍQUOTA ",                                                                                                                                	 ""} )	        
	aAdd( aBody, { "", "000237", "RN76",	"EXPORTAÇÃO - TRANSFERÊNCIA CRÉDITO EXPORTAÇÃO HOMOLOGADO",                                                                                                                                                                     	 ""} )	        
	aAdd( aBody, { "", "000238", "RS02",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, NOTA 01, A, 2",                                                                                                   	 ""} )
	aAdd( aBody, { "", "000239", "RS03",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, NOTA 01, B ",                                                                                                     	 ""} )
	aAdd( aBody, { "", "000240", "RS04",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, NOTA 02    ",                                                                                                     	 ""} )
	aAdd( aBody, { "", "000241", "RS05",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, NOTA 05, A ",                                                                                                     	 ""} )
	aAdd( aBody, { "", "000242", "RS06",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, NOTA 05, B  ",                                                                                                    	 ""} )
	aAdd( aBody, { "", "000243", "RS07",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, NOTA 07     ",                                                                                                    	 ""} )
	aAdd( aBody, { "", "000244", "RS08",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, NOTA 08   ",                                                                                                      	 ""} )
	aAdd( aBody, { "", "000245", "RS09",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, NOTA 09  ",                                                                                                       	 ""} )
	aAdd( aBody, { "", "000246", "RS10",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, NOTA 10  ",                                                                                                       	 ""} )
	aAdd( aBody, { "", "000247", "RS02",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, 'D', 2, NOTA 01, A, 2 ",                                                                                          	 ""} )	        
	aAdd( aBody, { "", "000248", "RS03",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, 'D', 2, NOTA 01, B   ",                                                                                           	 ""} )	        
	aAdd( aBody, { "", "000249", "RS04",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, 'D', 2, NOTA 02    ",                                                                                             	 ""} )	        
	aAdd( aBody, { "", "000250", "RS05",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, 'D', 2, NOTA 05, A ",                                                                                             	 ""} )	        
	aAdd( aBody, { "", "000251", "RS06",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, 'D', 2, NOTA 05, B  ",                                                                                            	 ""} )	        
	aAdd( aBody, { "", "000252", "RS07",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, 'D', 2, NOTA 07",                                                                                                 	 ""} )	        
	aAdd( aBody, { "", "000253", "RS08",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, 'D', 2, NOTA 08",                                                                                                 	 ""} )	        
	aAdd( aBody, { "", "000254", "RS09",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, 'D', 2, NOTA 09",                                                                                                 	 ""} )	        
	aAdd( aBody, { "", "000255", "RS10",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §2°, 'D', 2, NOTA 10",                                                                                                 	 ""} )	        
	aAdd( aBody, { "", "000256", "RS11",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §8°",                                                                                                                  	 ""} )	        
	aAdd( aBody, { "", "000257", "RS12",	"TRANSFERÊNCIA DO CRÉDITO CONTROLADO EXTRA-APURAÇÃO PARA A APURAÇÃO COM BASE NO RICMS, LIVRO I, ART. 37, §10",                                                                                                                  	 ""} )	        
	aAdd( aBody, { "", "000258", "UF01",	"DEDUÇÃO",                                                                                                                                                                                                                      	 ""} )	        
	aAdd( aBody, { "", "000259", "UF21",	"COMPENSAÇÃO",                                                                                                                                                                                                                 		 ""} )	        
	aAdd( aBody, { "", "000260", "UF41",	"TRANSFERÊNCIA",                                                                                                                                                                                                                	 ""} )	        
	aAdd( aBody, { "", "000261", "UF61",	"RESTITUIÇÃO",                                                                                                                                                                                                                  	 ""} )	        
	aAdd( aBody, { "", "000262", "UF81",	"ESTORNO",                                                                                                                                                                                                                   	 	 ""} )	        
	aAdd( aBody, { "", "000263", "UF99",	"OUTROS",                                                                                                                                                                                                                      		 ""} )	        
		
	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )