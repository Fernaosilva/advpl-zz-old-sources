#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"                                             
#INCLUDE "TAFA182.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA182
Cadastro MVC da Tabela Código de Atividades, Produtos e Serviços Sujeitos à Contribuição Previdenciária sobre a Receita Bruta

@author Fabio V. Santana
@since 21/08/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA182()
Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription(STR0001) //Cadastro da Tabela Código de Atividades, Produtos e Serviços Sujeitos à Contribuição Previdenciária sobre a Receita Bruta
oBrw:SetAlias( 'C5V')
oBrw:SetMenuDef( 'TAFA182' )
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Fabio V. Santana
@since 21/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA182" )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Fabio V. Santana
@since 21/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC5V 	:= 	FWFormStruct( 1, 'C5V' )
Local oModel 	:= 	MPFormModel():New( 'TAFA182' )

oModel:AddFields('MODEL_C5V', /*cOwner*/, oStruC5V)

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Fabio V. Santana
@since 21/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local 	oModel 		:= 	FWLoadModel( 'TAFA182' )
Local 	oStruC5V 	:= 	FWFormStruct( 2, 'C5V' )
Local 	oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C5V', oStruC5V, 'MODEL_C5V' )

oView:EnableTitleView( 'VIEW_C5V', STR0001 ) //Cadastro da Tabela Código de Atividades, Produtos e Serviços Sujeitos à Contribuição Previdenciária sobre a Receita Bruta
oView:CreateHorizontalBox( 'FIELDSC5V', 100 )
oView:SetOwnerView( 'VIEW_C5V', 'FIELDSC5V' )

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
	aAdd( aHeader, "C5V_FILIAL" )
	aAdd( aHeader, "C5V_ID" )
	aAdd( aHeader, "C5V_CODIGO" )
	aAdd( aHeader, "C5V_DESCRI" )
	aAdd( aHeader, "C5V_GRUNCM" )
	aAdd( aHeader, "C5V_ALQNCM" )
	aAdd( aHeader, "C5V_VALIDA" )
	aAdd( aHeader, "C5V_MEMNCM" )

	aAdd( aBody, { "", "000001", "00000010", "EXCLUSIVAMENTE DE SERVICOS DE TECNOLOGIA DA INFORMACAO (TI)", "", "2.5", "", "" } )
	aAdd( aBody, { "", "000002", "00000011", "QUE SE DEDICAM A SERVICOS DE TECNOLOGIA DA INFORMACAO (TI) E A OUTRAS ATIVIDADES", "", "2.5", "", "" } )
	aAdd( aBody, { "", "000003", "00000020", "EXCLUSIVAMENTE DE SERVICOS E DE TECNOLOGIA DA INFORMACAO E COMUNICACAO (TIC)", "", "2.5", "", "" } )
	aAdd( aBody, { "", "000004", "00000021", "QUE SE DEDICAM A SERVICOS DE TECNOLOGIA DA INFORMACAO E COMUNICACAO (TIC) E A OUTRAS ATIVIDADES", "", "2.5", "", "" } )
	aAdd( aBody, { "", "000005", "00000030", "SERVICOS DE CALL CENTER", "", "2.5", "", "" } )
	aAdd( aBody, { "", "000006", "39262000", "VESTUARIO E SEUS ACESSORIOS (INCLUINDO AS LUVAS, MITENES E SEMELHANTES)", "3926.20.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000007", "40150000", "VESTUARIO E SEUS ACESSORIOS (INCLUINDO AS LUVAS, MITENES E SEMELHANTES), DE BORRACHA VULCANIZADA NAO ENDURECIDA, PARA QUAISQUER USOS.", "40.15", "1.5", "", "" } )
	aAdd( aBody, { "", "000008", "41040000", "COUROS E PELES CURTIDOS OU CRUST, DE BOVINOS (INCLUINDO OS BUFALOS) OU DE EQUIDEOS, DEPILADOS, MESMO DIVIDIDOS, MAS NAO PREPARADOS DE OUTRO MODO.", "41.04", "1.5", "", "" } )
	aAdd( aBody, { "", "000009", "41050000", "PELES CURTIDAS OU CRUST DE OVINOS, DEPILADAS, MESMO DIVIDIDAS, MAS NAO PREPARADAS DE OUTRO MODO.", "41.05", "1.5", "", "" } )
	aAdd( aBody, { "", "000010", "41060000", "COUROS E PELES, DEPILADOS, DE OUTROS ANIMAIS E PELES DE ANIMAIS DESPROVIDOS DE PELOS, CURTIDOS OU CRUST, MESMO DIVIDIDOS, MAS NAO PREPARADOS DE OUTRO MODO.", "41.06", "1.5", "", "" } )
	aAdd( aBody, { "", "000011", "41070000", "COUROS PREPARADOS APOS CURTIMENTA OU APOS SECAGEM E COUROS E PELES APERGAMINHADOS, DE BOVINOS (INCLUINDO OS BUFALOS) OU DE EQUIDEOS, DEPILADOS, MESMO DIVIDIDOS, EXCETO OS DA POSICAO 41.14", "41.07", "1.5", "", "" } )
	aAdd( aBody, { "", "000012", "41140000", "COUROS E PELES ACAMURCADOS (INCLUINDO A CAMURCA COMBINADA); COUROS E PELES ENVERNIZADOS OU REVESTIDOS; COUROS E PELES METALIZADOS", "41.14", "1.5", "", "" } )
	aAdd( aBody, { "", "000013", "42021100", "BAUS PARA VIAGEM, MALAS E MALETAS, INCLUINDO AS DE TOUCADOR E AS MALETAS E PASTAS DE DOCUMENTOS E PARA ESTUDANTES E ARTEFATOS SEMELHANTES, BOLSAS - COM A SUPERFICIE EXTERIOR DE COURO NATURAL OU RECONSTITUIDO", "4202.11.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000014", "42022100", "BOLSAS, MESMO COM TIRACOLO, INCLUINDO AS QUE NAO POSSUAM ALCAS - COM A SUPERFICIE EXTERIOR DE COURO NATURAL OU RECONSTITUIDO", "4202.21.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000015", "42023100", "ARTIGOS DO TIPO DOS NORMALMENTE LEVADOS NOS BOLSOS OU EM BOLSAS - COM A SUPERFICIE EXTERIOR DE COURO NATURAL OU RECONSTITUIDO", "4202.31.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000016", "42029100", "BAUS PARA VIAGEM, MALAS E MALETAS, INCLUINDO AS DE TOUCADOR E AS MALETAS E PASTAS DE DOCUMENTOS E PARA ESTUDANTES E ARTEFATOS SEMELHANTES - COM A SUPERFICIE EXTERIOR DE COURO NATURAL OU RECONSTITUIDO", "4202.91.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000017", "42030000", "VESTUARIO E SEUS ACESSORIOS, DE COURO NATURAL OU RECONSTITUIDO.", "42.03", "1.5", "", "" } )
	aAdd( aBody, { "", "000018", "42050000", "OUTRAS OBRAS DE COURO NATURAL OU RECONSTITUIDO", "4205.00.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000019", "43030000", "VESTUARIO, SEUS ACESSORIOS E OUTROS ARTEFATOS DE PELES COM PELO.", "43.03", "1.5", "", "" } )
	aAdd( aBody, { "", "000020", "48185000", "VESTUARIO E SEUS ACESSORIOS, DE PASTA DE PAPEL, PAPEL, PASTA (OUATE) DE CELULOSE OU DE MANTAS DE FIBRAS DE CELULOSE.", "4818.50.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000021", "61000000", "VESTUARIO E SEUS ACESSORIOS, DE MALHA", "61", "1.5", "", "" } )
	aAdd( aBody, { "", "000022", "62000000", "VESTUARIO E SEUS ACESSORIOS, EXCETO DE MALHA", "62", "1.5", "", "" } )
	aAdd( aBody, { "", "000023", "63010000", "COBERTORES E MANTAS", "63.01", "1.5", "", "" } )
	aAdd( aBody, { "", "000024", "63020000", "ROUPAS DE CAMA, MESA, TOUCADOR OU COZINHA", "63.02", "1.5", "", "" } )
	aAdd( aBody, { "", "000025", "63030000", "CORTINADOS, CORTINAS, REPOSTEIROS E ESTORES; SANEFAS", "63.03", "1.5", "", "" } )
	aAdd( aBody, { "", "000026", "63040000", "OUTROS ARTEFATOS PARA GUARNICAO DE INTERIORES, EXCETO DA POSICAO 94.04.", "63.04", "1.5", "", "" } )
	aAdd( aBody, { "", "000027", "63050000", "SACOS DE QUAISQUER DIMENSOES, PARA EMBALAGEM", "63.05", "1.5", "", "" } )
	aAdd( aBody, { "", "000028", "63090000", "ARTEFATOS DE MATERIAS TEXTEIS, CALCADOS, CHAPEUS E ARTEFATOS DE USO SEMELHANTE, USADOS", "6309.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000029", "64010000", "CALCADOS IMPERMEAVEIS DE SOLA EXTERIOR E PARTE SUPERIOR DE BORRACHA OU PLASTICOS, EM QUE A PARTE SUPERIOR NAO TENHA SIDO REUNIDA A SOLA EXTERIOR POR COSTURA OU POR MEIO DE REBITES, PREGOS, PARAFUSOS, ESPIGOES OU DISPOSIT", "64.01", "1.5", "", "" } )
	aAdd( aBody, { "", "000030", "64020000", "OUTROS CALCADOS COM SOLA EXTERIOR E PARTE SUPERIOR DE BORRACHA OU PLASTICOS", "64.02", "1.5", "", "" } )
	aAdd( aBody, { "", "000031", "64030000", "CALCADOS COM SOLA EXTERIOR DE BORRACHA, PLASTICOS, COURO NATURAL OU RECONSTITUIDO E PARTE SUPERIOR DE COURO NATURAL", "64.03", "1.5", "", "" } )
	aAdd( aBody, { "", "000032", "64040000", "CALCADOS COM SOLA EXTERIOR DE BORRACHA, PLASTICOS, COURO NATURAL OU RECONSTITUIDO E PARTE SUPERIOR DE MATERIAS TEXTEIS", "64.04", "1.5", "", "" } )
	aAdd( aBody, { "", "000033", "64050000", "OUTROS CALCADOS", "64.05", "1.5", "", "" } )
	aAdd( aBody, { "", "000034", "64060000", "PARTES DE CALCADOS (INCLUINDO AS PARTES SUPERIORES, MESMO FIXADAS A SOLAS QUE NAO SEJAM AS SOLAS EXTERIORES); PALMILHAS AMOVIVEIS, REFORCOS INTERIORES E ARTEFATOS SEMELHANTES, AMOVIVEIS; POLAINAS, PERNEIRAS E ARTEFATOS S", "64.06", "1.5", "", "" } )
	aAdd( aBody, { "", "000035", "68129100", "OBRAS DE AMIANTO OU DE CARBONATO DE MAGNESIO, OU DESSAS MISTURAS - VESTUARIO, ACESSORIOS DE VESTUARIO, CALCADOS E CHAPEUS", "6812.91.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000036", "83081000", "GRAMPOS, COLCHETES E ILHOSES", "8308.10.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000037", "83082000", "REBITES TUBULARES OU DE HASTE FENDIDA", "8308.20.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000038", "94049000", "SUPORTES PARA CAMAS (SOMIES); COLCHOES, EDREDOES, ALMOFADAS, PUFES, TRAVESSEIROS E ARTIGOS SEMELHANTES - OUTROS", "9404.90.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000039", "95066200", "BOLAS INFLAVEIS", "9506.62.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000040", "96061000", "BOTOES DE PRESSAO E SUAS PARTES", "96.06.10.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000041", "96062100", "BOTOES DE PLASTICOS, NAO RECOBERTOS DE MATERIAS TEXTEIS", "9606.21.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000042", "96062200", "BOTOES DE METAIS COMUNS, NAO RECOBERTOS DE MATERIAS TEXTEIS", "9606.22.00", "1.5", "", "" } )
	aAdd( aBody, { "", "000043", "99999999", "OUTRAS ATIVIDADES, PRODUTOS E SERVICOS", "", "0", "", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )