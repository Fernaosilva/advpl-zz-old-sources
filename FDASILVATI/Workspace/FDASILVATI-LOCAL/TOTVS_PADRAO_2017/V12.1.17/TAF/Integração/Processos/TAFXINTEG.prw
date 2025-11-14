#INCLUDE "PROTHEUS.CH"
#INCLUDE "TAFXINTEG.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

// ---------------------------------------------------------------------------------------------------------------
#DEFINE	cStsReady	"'1'"	// Registros em prontos para ser processados
#DEFINE	cStsProc	"2"		// Registros em Processamento (ja identificados/separados pela Slice)
#DEFINE	cStsFinal	"3"		// Registros em Ja processados / Finalizados
// ---------------------------------------------------------------------------------------------------------------
#DEFINE 	nS1000		001
#DEFINE 	nS1005		002
#DEFINE 	nS1010		003
#DEFINE 	nS1020		004
#DEFINE 	nS1030		005
#DEFINE 	nS1040		006
#DEFINE 	nS1050		007
#DEFINE 	nS1060		008
#DEFINE 	nS1070		009
#DEFINE 	nS1080		010
#DEFINE 	nS1100		011
#DEFINE 	nS1200		012
#DEFINE 	nS1202		013
#DEFINE 	nS1300		014
#DEFINE 	nS1310		015
#DEFINE 	nS1320		016
#DEFINE 	nS1330		017
#DEFINE 	nS1340		018
#DEFINE 	nS1250		019
#DEFINE 	nS1360		020
#DEFINE 	nS1370		021
#DEFINE 	nS1380		022
#DEFINE 	nS1390		023
#DEFINE 	nS1299		024
#DEFINE 	nS1400		025
#DEFINE 	nS1800		026
#DEFINE 	nS2190		027
#DEFINE 	nS2200		028
#DEFINE 	nS2206		029
#DEFINE 	nS2220		030
#DEFINE 	nS2230		031
#DEFINE 	nS2250		032
#DEFINE 	nS2210		033
#DEFINE 	nS2280		034
#DEFINE 	nS2300		035
#DEFINE 	nS2320		036
#DEFINE 	nS2325		037
#DEFINE 	nS2330		038
#DEFINE 	nS2340		039
#DEFINE 	nS2345		040
#DEFINE 	nS2240		041
#DEFINE 	nS2365		042
#DEFINE 	nS2400		043
#DEFINE 	nS2405		044
#DEFINE 	nS2420		045
#DEFINE 	nS2440		046
#DEFINE 	nS2600		047
#DEFINE 	nS2620		048
#DEFINE 	nS2399		049
#DEFINE 	nS2800		050
#DEFINE 	nS2298		051
#DEFINE 	nS3000		052
#DEFINE 	nS1280		053
#DEFINE 	nS4000		054
#DEFINE	nS1220		055
#DEFINE	nS1298		056
#DEFINE	nS2299		057
#DEFINE	nS1260		058
#DEFINE	nS1270		059
#DEFINE	nS1210		060
#DEFINE	nS2205		061
#DEFINE	nS2306		062
#DEFINE	nS2241		063
#DEFINE	nS1035		064
#DEFINE 	nS1207		065
#DEFINE 	nS5012		066
#DEFINE 	nS5001		067
#DEFINE 	nS5002		068
#DEFINE 	nS5011		069
#DEFINE 	nS1295		070
#DEFINE 	nS2260		071

//-------------------------------------------------------------------
/*
Fonte que contempla todas as funcoes genericas de integracao e
geracao do arquivo XML.

@author Demetrio Fontes De Los Rios / Rodrigo Aguilar / Felipe C. Seolin
@since 26/09/2013
@version 1.0
*/
//-------------------------------------------------------------------
/*/{Protheus.doc} xTAFGetStru
Funcao retorna a estrutura das tabelas

@Param:
cTabStru - Tabela

@Return:
aRet - Array contendo estrutura da tabela e indice

@Author Demetrio Fontes De Los Rios / Felipe C. Seolin
@Since 07/10/2013
@Version 1.0

/*/
//-------------------------------------------------------------------
Function xTAFGetStru( cTabStru )

Local aEstru		:=	{}
Local aInd			:=	{}
Local aRet			:=	{}

Default cTabStru	:=	"TAFST2"

//Estrutura das tabelas compartilhadas
If cTabStru $ "TAFST1|TAFST2"

	//Estrutura campos tabela
	aAdd( aEstru, { "TAFFIL"     ,	"C",	040,	0 }  )
	aAdd( aEstru, { "TAFCODMSG"  ,	"C",	001,	0 }  )
	aAdd( aEstru, { "TAFSEQ"     ,	"C",	003,	0 }  )
	aAdd( aEstru, { "TAFTPREG"   ,	"C",	010,	0 }  )
	aAdd( aEstru, { "TAFKEY"     ,	"C",	100,	0 }  )
	aAdd( aEstru, { "TAFMSG"     ,	"M",	010,	0 }  )
	aAdd( aEstru, { "TAFSTATUS"  ,	"C",	001,	0 }  )
	aAdd( aEstru, { "TAFIDTHRD"  ,	"C",	010,	0 }  )
	aAdd( aEstru, { "TAFTICKET"  ,	"C",	036,	0 }  )
	aAdd( aEstru, { "TAFDATA"    ,	"D",	008,	0 }  )
	aAdd( aEstru, { "TAFHORA"    ,	"C",	008,	0 }  )
	aAdd( aEstru, { "TAFFILTRAN" ,	"C",	040,	0 }  )
	aAdd( aEstru, { "TAFOWNER"   ,	"C",	040,	0 }  )

	if alltrim( cTabStru ) == 'TAFST2'
		aAdd( aEstru, { "TAFPRIORIT"  ,	"C",	001,	0 }  )
		aAdd( aEstru, { "TAFSTQUEUE"  ,	"C",	001,	0 }  )
		aAdd( aEstru, { "TAFREGPRED"  ,	"C",	100,	0 }  )
	endif

	//Índice - Unique
	aAdd( aInd,  { "TAFFIL"   , "TAFCODMSG", "TAFSEQ"  , "TAFKEY" 			  } )
	aAdd( aInd,  { "TAFSTATUS", "TAFIDTHRD", "TAFKEY"  , "TAFSEQ" 			  } )
	aAdd( aInd,  { "TAFSTATUS", "TAFCODMSG", "TAFKEY"  , "TAFSEQ" 			  } )

	//indice 4
	if alltrim( cTabStru ) == 'TAFST1'
		aAdd( aInd,  { "TAFSTATUS", "TAFIDTHRD", "TAFTPREG", "TAFTICKET", "TAFKEY", "TAFSEQ" } )
	else
		aAdd( aInd,  { "TAFSTATUS", "TAFIDTHRD", "TAFPRIORIT" , "TAFTPREG", "TAFTICKET", "TAFKEY", "TAFSEQ" } )
	endif

	aAdd( aInd,  { "TAFTICKET", "TAFKEY" } )

	//indice 6
	if alltrim( cTabStru ) == 'TAFST1'
		aAdd( aInd,  { "TAFFIL"	  , "TAFSTATUS", "TAFCODMSG","TAFTICKET", "TAFKEY", "TAFSEQ" } )
	else
		aAdd( aInd,  { "TAFFIL"	  , "TAFSTATUS", "TAFCODMSG", "TAFPRIORIT" , "TAFTICKET", "TAFKEY", "TAFSEQ" } )
	endif

	//Somente realiza a criação do indice abaixo para a tabela TAFST2
	if alltrim( cTabStru ) == 'TAFST2'
		aAdd( aInd,  { "TAFIDTHRD", "TAFCODMSG", "TAFSTATUS", "TAFFIL", "TAFDATA", "TAFHORA", "TAFTICKET", "TAFKEY", "TAFSEQ" } )
	endif

ElseIf cTabStru $ "TAFXERP"

	//Campos
	aAdd( aEstru, { "TAFDATA"  ,	"D",	008,	0 }  )
	aAdd( aEstru, { "TAFHORA"  ,	"C",	008,	0 }  )
	aAdd( aEstru, { "TAFKEY"   ,	"C",	100,	0 }  )
	aAdd( aEstru, { "TAFTICKET",	"C",	036,	0 }  )
	aAdd( aEstru, { "TAFALIAS" ,	"C",	003,	0 }  )
	aAdd( aEstru, { "TAFRECNO" ,	"N",	020,	0 }  )
	aAdd( aEstru, { "TAFSTATUS",	"C",	001,	0 }  )
	aAdd( aEstru, { "TAFCODERR",	"C",	006,	0 }  )
	aAdd( aEstru, { "TAFERR"   ,	"M",	010,	0 }  )

	//Índices
	aAdd( aInd, { "TAFTICKET", "TAFKEY" } )
	aAdd( aInd, { "TAFKEY" } )

//Estruturas das tabelas de geração das obrigações acessórias
ElseIf cTabStru $ "TAFECF|TAFSPED"

	//Estrutura Campos Tabela
	aAdd( aEstru, { "FILIAL"  , "C", 100, 0 } )

	If cTabStru == "TAFSPED"
		aAdd( aEstru, { "CHAVE"  , "C", 200, 0 } )
	EndIf

	aAdd( aEstru, { "PERINI"  , "D", 008, 0 } )
	aAdd( aEstru, { "PERFIN"  , "D", 008, 0 } )
	aAdd( aEstru, { "BLOCO"   , "C", 001, 0 } )
	aAdd( aEstru, { "REGSEQ"  , "C", 010, 0 } )
	aAdd( aEstru, { "REGISTRO", "C", 004, 0 } )
	aAdd( aEstru, { "LINREG"  , "M", 300, 0 } )

	//Indice - Unique
	If cTabStru == "TAFSPED"
		aAdd( aInd, { "FILIAL", "CHAVE", "PERINI", "PERFIN", "BLOCO", "REGSEQ", "REGISTRO" } )
	Else
		aAdd( aInd, { "FILIAL", "PERINI", "PERFIN", "BLOCO", "REGSEQ" } )
	EndIf

//Estrutura da tabela de controle das obrigações acessórias
ElseIf cTabStru $ "TAFGERCTL"

	//Estrutura Campos Tabela
	aAdd( aEstru, { "EMPRESA"  , "C", 010, 0 } )
	aAdd( aEstru, { "FILIAL"   , "C", 100, 0 } )
	aAdd( aEstru, { "PERINI"   , "D", 008, 0 } )
	aAdd( aEstru, { "PERFIN"   , "D", 008, 0 } )
	aAdd( aEstru, { "OBRIGACAO", "C", 001, 0 } )
	aAdd( aEstru, { "BLOCO"    , "C", 001, 0 } )
	aAdd( aEstru, { "STATUS"   , "C", 001, 0 } )

	//Indice - Unique
	aAdd( aInd, { "EMPRESA", "FILIAL", "PERINI", "PERFIN", "OBRIGACAO", "BLOCO" } )

EndIf

//Retorno sempre sera array de 2 posicoes
//onde a primeira e' a estrutura da tabela e segunda os indices.
aRet := { aEstru, aInd }

Return ( aRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} xTAFCriaTB
Funcao de criacao de tabelas nos bancos

@Param:
nOpc      	- Parametro Inutilizado
aTopInfo 	- Informações da Conexão para criação das tabelas
cTAB		- Nome da Tabela
cAlias   	- Nome do Alias onde sera realizada a conexão
cDriver  	- Driver de Conexao
aEstru		- Campos da Tabela a ser criada
aInd		- Indices da tabela a ser criada
cTopBuild	- Versão do TopConnect
cBancoDB	- Em qual banco sera realizada a conexão
lTAFDTS 	- Indica se o controle de criacao da TAFST1 é realizado pelo ERP
lJob		- Indica se o processamento é realizado via Job


@Return:
lRet - Indica se foi possivel realizar a criação da tabela no banco de dados

@Author Demetrio Fontes De Los Rios / Felipe C. Seolin
@Since 07/10/2013
@Version 1.0

/*/
//-------------------------------------------------------------------
Function xTAFCriaTB( nOpc, aTopInfo, cTAB, cAlias, cDriver, aEstru, aInd, cTopBuild, cBancoDB, lTAFDTS, lJob, aErros, nHdlTaf )

Local cError		:=	""
Local cMvRelease	:=	GetNewPar( "MV_TAFVER", "" )
Local cRpoRelease	:=	GetRpoRelease()
Local lRet			:=	.F.
Local lCriaTab	:=	.T.

Default nHdlTaf	:=	0
Default aTopInfo	:=	FwGetTopInfo()
Default cTAB		:= ""
Default cAlias	:= ""
Default aErros 	:= {}
  
//Criada validação nos parâmetros para evitar error log
If !Empty(cTAB) .And. !Empty(cAlias)
//Atualiza as informações no Top
TcRefresh( cTAB )

//Conecta no Banco onde a tabela deverá ser criada
if cTAB == 'TAFST1'
	lRet := FConectTAF( aTopInfo[05], aTopInfo[4], aTopInfo[03], .f., @nHdlTaf)
else
	lRet := .T.
endif

If lRet

	//Verifica se o usuário possui a tabela no banco de dados
	If MSFile( RetArq( __CRDD, cTAB, .T. ),, __CRDD )

		//Tratamento para que quando o usuário não possua o ambiente atualizado a rotina não seja executada
		/*If cMvRelease <> cRpoRelease
			aAdd( aErros, { "", 0, "1", "", "", "Ambiente desatualizado, execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade", "", "", "" } )
			TAFXLogMSG( "Ambiente desatualizado, execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade" )
			Return( .F. )
		EndIf*/

		//Tratamento para verificar se há alterações na estrutura das tabelas que o ambiente não possua
		/*If !xTafVerSD( cTab )
			aAdd( aErros, { "", 0, "1", "", "", "Ambiente desatualizado, execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade", "", "", "" } )
			TAFXLogMSG( "Ambiente desatualizado, execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade" )
			MsgAlert( "Ambiente desatualizado, execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade" )
			Return( .F. )
		EndIf*/

		lCriaTab := .F.
	EndIf

	//Verifica se deve relizar a criação da tabela
	if lCriaTab

		//Tenta realizar a criação da tabela caso a mesma não exista
		lRet := FAtuTabSD( cTAB, @cError )

	endif

	//Caso a tabela ja esteja criada sem problemas na conexão e criação
	if lRet

		//Realiza a abertura da tabela para uso
		lRet := FOpnTabTAf( cTAB, cAlias )

		//Caso ocorra erro neste momento significa que a tabela do banco esta em desacordo com a estrutura da tabela no fonte
		if !lRet
			aAdd( aErros,{ '', 0, '1', '', '', 'Ambiente Desatualizado, Execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade', '', '', '' } )
			TAFXLogMSG( 'Ambiente Desatualizado, Execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade' )

		endif

	else
		aAdd( aErros,{ '', 0, '1', '', '', 'Ocorreu o seguinte problema na conexão/criação da tabela ' + cTAB + ' -> ' + cError, '', '', '' } )
		TAFXLogMSG( 'Ocorreu o seguinte problema na conexão/criação da tabela ' + cTAB + ' -> ' + cError )

	endif

else
	aAdd( aErros,{ '', 0, '1', '', '', 'Não foi possível conectar no banco de dados para criação da tabela de controle da integração', '', '', '' } )
	TAFXLogMSG( 'Não foi possível conectar no banco de dados para criação da tabela de controle da integração' )

endif
Else
	aAdd( aErros,{ '', 0, '1', '', '', 'Ocorreu um erro com os parâmetros recebidos, entre em contato com a TOTVS', '', '', '' } )
	TAFXLogMSG( 'Ocorreu um erro com os parâmetros recebidos, entre em contato com a TOTVS' )
EndIf
Return ( lRet )

//---------------------------------------------------------------------
/*/{Protheus.doc} xTafVerSD

Rotina para comparar a estrutura da shared table no banco de dados com
o esperado pela xTAFGetStru, verificando se precisa ser atualizada.

@Param		cTAB	->	Nome da tabela

@Return	lRet	->	Indica se a estrutura da tabela está igual

@Author	Felipe C. Seolin
@Since		15/03/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Function xTafVerSD( cTab )

Local nI			:=	0
Local nJ			:=	0
Local nPos			:=	0
Local aStructAtu	:=	{}
Local aStructNew	:=	{}
Local lRet			:=	.T.

Use &( cTab ) Alias &( cTab ) EXCLUSIVE NEW Via __CRDD

If !NetErr()
	aStructAtu := ( cTab )->( DBStruct() )
	aStructNew := xTAFGetStru( cTab )

	For nI := 1 to Len( aStructNew[1] )
		If ( nPos := aScan( aStructAtu, { |x| AllTrim( x[1] ) == AllTrim( aStructNew[1,nI,1] ) } ) ) > 0
			For nJ := 1 to Len( aStructNew[1,nI] )
				If aStructNew[1,nI,nJ] <> aStructAtu[nPos,nJ]
					lRet := .F.
				EndIf
			Next nJ
		Else
			lRet := .F.
		EndIf

		If !lRet
			Exit
		EndIf

	Next nI

	( cTab )->( DBCloseArea() )
EndIf

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} xTafCabXml
Funcao retorna o cabecalho generico de cada XML
Deve estar posicionado no registro desejado

@Param:
cXmlLayout	- Xml especifico do Layout                      (obrigatorio)
cAlias		- Alias para buscar informacoes do cabecalho    (obrigatorio)
cLayout		- Layout sem o "S-" / Exemplo: S-1010 -> "1010" (fundamental)
cTagReg    	- Nome da Tag do Registro                       (fundamental)
aMensal    	- Informacoes exclusivas de Eventos Mensais:
                1 - Indicativo de periodo de apuracao
                2 - Periodo de apuracao
                3 - Data da Apuração
cSeq	   	- Numero sequencial implementado para distinguir os registro enviados
			 	na mesma data/hora

@Return:
cXml - Estrutura final do Xml

@author Demetrio Fontes De Los Rios / Felipe C. Seolin
@since 09/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function xTafCabXml( cXmlLayout, cAlias, cLayout, cTagReg, aMensal , cSeq, aReg)

Local cTipo 		:= ""
Local cXml       	:= ""
Local cIdeEvento 	:= ""
Local cVerLay    	:= "1.1"
Local cId        	:= ""
Local cCGC       	:= AllTrim(SM0->M0_CGC)
Local cTpInscr   	:= Iif(Len(cCgc) == 14,"1","2")
Local cIdNtJur   	:= ""
Local cNatJur	  	:= ""
Local lOrgPub	 	:= ""
Local cVerProc		:= "1.0"
Local cNameSpace	:= ""
Local cTpAmb	   	:= ""
Local cTagInicio 	:= ""
Local aEvtTafRt		:= {}
Local cIdAnt		:= ""
Local cCGCPr		:= ""

Local cPathURLES	:= ""
Local cVerSchema	:= ""
Local lAmbSerpro	:= GetNewPar("MV_ASERPRO",.F.)
Default cLayout  	:= "1000"
Default cTagReg  	:= "InfoEmpregador"
Default cSeq		:= StrZero(Randomize(1,99999),5)
Default aReg		:= {}

cPathURLES 	 := SuperGetMv('MV_TAFPSES',.F.,"http://www.esocial.gov.br/schema/evt/")
cVerSchema	 := SuperGetMv('MV_TAFVLES',.F.,"02_04_01")
cTpAmb		 := SuperGetMv('MV_TAFAMBE',.F.,"02")

cNameSpace  := cPathURLES + "evt" + cTagReg + "/v" + cVerSchema
cTagInicio	:= "<eSocial xmlns='" + cNameSpace + "'>"

cIdNtJur := Posicione("C1E",3,xFilial("C1E")+PadR( SM0->M0_CODFIL, TamSX3( "C1E_FILTAF" )[1] )+"1","C1E_NATJUR")
cNatJur  := Posicione("C8P",1,xFilial("C8P")+cIdNtJur,"C8P_CODIGO")
lOrgPub  := !empty( cNatJur ) .and. ( cNatJur == "1015"  .or. cNatJur == "1040"  .or. cNatJur == "1074"  .or. cNatJur == "1163" )

//Novo Tratamento para se caso o emissor for Produtor Rural, deve registrar o CPF p/ envio do S-1000
If TAFColumnPos( "C1E_NRCPF" )
	cCGCPr := Posicione("C1E",3,xFilial("C1E")+PadR( SM0->M0_CODFIL, TamSX3( "C1E_FILTAF" )[1] )+"1","C1E_NRCPF")
	If !EMPTY(cCGCPr) 
		cCGC 		:= AllTrim(cCGCPr)
		cTpInscr	:= Iif(Len(cCgc) == 14,"1","2")
	Endif
EndIf 
 

If Len(cCGC) == 11 .Or. SM0->M0_TPINSC == 3 //Cpf
	cId := "ID" + cTpInscr + PadR(cCGC ,14 ,"0" ) + DTOS(date()) + StrTran(Time(),":","") + cSeq
Else //Mantem o mesmo padrao
	cId := "ID" + cTpInscr + IIf(cTpInscr == "2",cCGC,IIf(lOrgPub,cCGC,PADR(Substr(cCGC,1,8),14,"0"))) + DTOS(date()) + StrTran(Time(),":","") + cSeq
Endif

//-------- Tratamento para utilizar sempre o mesmo ID no envio e gera
If TAFColumnPos( cAlias+"_XMLID" )
	cIdAnt := (cAlias)->&(cAlias+"_XMLID")
	If Empty( cIdAnt )
		RecLock( cAlias , .F.)
		(cAlias)->&(cAlias+"_XMLID") := cId
		MsUnlock()
	Else
		cId := AllTrim( cIdAnt )
	EndIf
EndIf

aEvtTafRt := TAFRotinas("S-"+cLayout,4,.F.,2)

If aEvtTafRt[12] == "C"
	cTipo := "TABELA"
ElseIf aEvtTafRt[12] == "M"
	cTipo := "MENSAL"
ElseIf aEvtTafRt[12] == "E" .OR. aEvtTafRt[12] == "I"
	cTipo := "EVENTO"
ElseIf	aEvtTafRt[12] == "T"
	cTipo := "TOTALIZADORES"
EndIf

If cTipo $ "EVENTO|MENSAL"

	If (cAlias)->( &(cAlias + "_EVENTO") ) $ "I|F"
		If !(cLayout $ '1295|1298|1299|2190|3000')
			cIdeEvento += xTafTag("indRetif","1")
			//cIdeEvento += xTafTag("nrRecibo","")
		EndIf
	Else
		If !(cLayout $ '1295|1298|1299|2190|3000')
			cIdeEvento += xTafTag( "indRetif" ,"2" )
			cIdeEvento += xTafTag( "nrRecibo" , ( cAlias )->( &( cAlias + "_PROTPN" ) ) )
		EndIf
	EndIf

	If cTipo == "MENSAL" .OR. ( cTipo == "EVENTO" .AND. cLayout	== "1295" )

		If Len( aMensal ) == 2
			cIdeEvento += xTafTag( "indApuracao" , aMensal[ 1 ] )
			cIdeEvento += xTafTag( "perApur"	 , aMensal[ 2 ] )
		EndIf

	EndIf

ElseIf cTipo  $ "TOTALIZADORES"

	If cLayout	== "5001"
		cIdeEvento += xTafTag( "nrRecArqBase"	, aMensal[ 1 ],,.T. )
		cIdeEvento += xTafTag( "indApuracao" 	, aMensal[ 2 ] )
		cIdeEvento += xTafTag( "perApur"	 	, aMensal[ 3 ] )
	ElseIf	cLayout == "5002"
		cIdeEvento += xTafTag( "nrRecArqBase" 	, aMensal[ 1 ],,.T. )
		cIdeEvento += xTafTag( "perApur"	 	, aMensal[ 2 ] )
	ElseIf cLayout == "5011"
		cIdeEvento += xTafTag( "indApuracao" 	, aMensal[ 1 ] )
		cIdeEvento += xTafTag( "perApur"	 	, aMensal[ 2 ] )
	ElseIf cLayout == "5012"
		cIdeEvento += xTafTag( "perApur"	 	, aMensal[ 1 ] )
	EndIf

EndIf

cXml += cTagInicio
cXml += 	"<evt" + cTagReg + " Id='" + cId + "'>"
cXml += 		"<ideEvento>"
cXml += 				cIdeEvento
If !(cLayout $ "5001|5002|5011|5012")
	cXml +=				xTafTag("tpAmb",cTpAmb)
	cXml +=				xTafTag("procEmi","1")
	cXml +=				xTafTag("verProc",cVerProc)
EndIf
cXml +=			"</ideEvento>"
If !Empty(aReg)
	cXml +=	aReg
EndIf
cXml +=			"<ideEmpregador>"
cXml +=				xTafTag("tpInsc",cTpInscr)
cXml +=				xTafTag("nrInsc",IIf (cTpInscr == "1",IIf(lOrgPub,cCGC,Substr(cCGC,1,8)),cCGC))
cXml +=			"</ideEmpregador>"
cXml +=			cXmlLayout
cXml += 	"</evt" + cTagReg + ">"
cXml += "</eSocial>"

Return ( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} xTafTag
Facilitador para montar Tag de XML

@Param:
cTag		- Tag a ser enviada        (obrigatorio)
xConteudo	- Conteudo referente a Tag (obrigatorio)
cPicture	- Mascara para conteudos numericos com decimais
lHide		- Indica se a Tag nao deve ser enviada caso Conteudo esteja vazio
lEsocial	- Indica se deve ser formatado os campos númerico conforme o Esocial
lGeraZero	- Força a geração de uma tag numérica com valor 0 (zero)

@Return:
cRet - Estrutura Xml da Tag

@author Felipe C. Seolin
@since 19/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function xTafTag( cTag, xConteudo, cPicture, lHide, lEsocial,lGeraZero )

Local cRet := ""

Default cPicture := ""
Default lHide    := .F.
Default lEsocial := .T.
Default lGeraZero := .F.

If ValType(xConteudo) == "C"

	xConteudo := AllTrim(xConteudo)

	//Retira caracteres especiais/reservados descritos no manual do desenvolvedor e-Social.
	If FindFunction("TafNorStrES")
		xConteudo := TafNorStrES(xConteudo)
	Endif

ElseIf ValType(xConteudo) == "N"

	If xConteudo == 0 .And. !lGeraZero
		xConteudo := "" //Quando um campo numérico for vazio o mesmo não deve ser gerado caso lHide == .T.
	Else

		If lEsocial
			cPicture  := Strtran(cPicture, ",", "")
			xConteudo := Strtran(cValToChar( AllTrim( Transform( xConteudo , cPicture ) ) ) , ",", ".")
		Else
			xConteudo := cValToChar( AllTrim( Transform( xConteudo , cPicture ) ) )
		EndIf
	EndIf

ElseIf ValType(xConteudo) == "D"
	xConteudo := Iif( Empty(xConteudo), "", SubStr(DToS(xConteudo),1,4) + "-" + SubStr(DToS(xConteudo),5,2) + "-" + SubStr(DToS(xConteudo),7,2) )
EndIf

If !Empty(xConteudo) .or. !lHide
	cRet := "<" + cTag + ">" + xConteudo + "</" + cTag + ">"
EndIf

Return( cRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} xTafGerXml
Funcao para criar arquivo XML

@Param	cXml	-	Xml especifico do Layout, a ser gravado como arquivo
		cLayout	-	Layout sem o "S-" / Exemplo: S-1010 -> "1010"
		cPath	-	Caminho para extração dos arquivos definido previamente
					pelo usuario ou atraves do sistema
		lLote	-	Indica se o processo esta sendo gerado para um lote de
					arquivos XML, pois neste caso deve acrescentar ao nome
					do arquivo um ID, visto que pode ser gerado mais de um arquivo
					por segundo.
		lRetMsg	-	Define se exibe um Aviso ao termino da geração ou retorna
			  		o mesmo.
		nSeq	-	Sequencial de geração, quando é gerado os Xmls em lote
			  		é necessário para evitar duplicidade dos arquivos gerados
			  		no mesmo segundo.
		cFile	-
		cSigla	-	Sigla da Obrigação Fiscal para nomenclatura do arquivo.

@Return:

@author Felipe C. Seolin
@since 20/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function xTafGerXml( cXml, cLayout, cPath, lLote, lRetMsg, nSeq, cFile, cSigla )

Local nHandle		:=	0

Local cFileXml		:=	""
Local cStartPath	:=	GetSrvProfString( "StartPath" , "" )
Local cMsg			:=	""

Default cPath	:=	""
Default lLote	:=	.F.
Default lRetMsg	:=	.T.
Default nSeq	:=	0
Default cFile	:=	""
Default cSigla	:=	"S-"

//Tratamento para Linux onde a barra eh invertida
If GetRemoteType() == 2
	If !Empty( cStartPath ) .and. ( SubStr( cStartPath, Len( cStartPath ), 1 ) <> "/" )
		cStartPath +=	"/"
	EndIf
Else
	If !Empty(cStartPath) .and. ( SubStr( cStartPath, Len( cStartPath ), 1 ) <> "\" )
		cStartPath +=	"\"
	EndIf
EndIf

//se o parâmetro nSeq estiver preenchido significa que o sequencial do arquivo está sendo controlado manualmente na chamada da função
if nSeq > 0
	cFile    := AllTrim(StrTran(AllTrim(cEmpAnt)," ","") + "_" + AllTrim(cFilAnt) + "_" + cSigla + cLayout + "_" + DToS(dDataBase) + "_" + StrTran(Time(),":","")) + StrZero(nSeq,4) + ".xml"

//se a chamada desta função não controlar o nSeq e estiver gerando em lote acrescento um id unico por arquivo no nome, pois serao gerados varios por segundo
elseif !lLote
	cFile    := AllTrim(StrTran(AllTrim(cEmpAnt)," ","") + "_" + AllTrim(cFilAnt) + "_" + cSigla + cLayout + "_" + DToS(dDataBase) + "_" + StrTran(Time(),":","")) + ".xml"

else
	cFile    := AllTrim(StrTran(AllTrim(cEmpAnt)," ","") + "_" + AllTrim(cFilAnt) + "_" + cSigla + cLayout + "_" + DToS(dDataBase) + "_" + StrTran(Time(),":","")) + "_" + fwuuid( "TAF_XML" ) + ".xml"

endif

If Empty( cPath )
	cFileXml := cStartPath + cFile
Else
	cFileXml := cPath + cFile
Endif

nHandle := MsFCreate(cFileXml)

If nHandle < 0

	If Empty(cMsg)
		Aviso(STR0001,STR0002 + cFile + "." + STR0003 + cValToChar( FError() ),{STR0004},3) //"Geração de Arquivo Xml" ### "Não foi possível criar o arquivo: " ### "Erro: " ### "Ok"
	Else
		cMsg := STR0002 + cFile + "." + STR0003 + cValToChar( FError())
	EndIf

Else

	WrtStrTxt( nHandle, cXml )

	//Se estiver gerando em lote ou esperando retorno, não devo alertar
	If lLote .or. !lRetMsg
		cMsg := STR0005 + cFile + " " + STR0006 + cPath + "."
	Else
		Aviso( STR0001, STR0005 + cFile + " " + STR0006 + cStartPath + ".", { STR0004 }, 3 ) //##"Geração de Arquivo Xml" ##"Arquivo: " ##"gerado com sucesso no Diretório: " ##"Ok"
	EndIf

EndIf

FClose( nHandle )

Return( cMsg )

//-------------------------------------------------------------------
/*{Protheus.doc} FTafVldOpe

Valida se a operacao desejada pode ser realizada e retorna os campos
obrigatorios de controle da tabela ( Filial, Id, Versao Anterior )

@parametros:
cAlias    	- Alias a ser gravado
nInd      	- Indice de busca da chave unica na tabela
nOpc 	   	- Operacao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv    	- Filial de Origem do ERP, se informado sera consultada a filial de referencia
		   	 do TAF na tabela C1E
aIncons	- Array para gravacao das inconsistencias
cId		   	- No caso de se tratar de uma alteracao que ja foi previamente transmitida ao RET
             retorno o ID do REG anterior para gravacao do novo evento
cVerAnt	- No caso de se tratar de uma alteracao que ja foi previamente transmitida ao RET
             retorno a versao anterior do registro para gravacao no novo evento.
aChave    	- Chave de busca do registro na tabela
cProtocolo	- Numero do protocolo de historico do registro
oModel		- Objeto a ser criado para manutenir as informacoes
cNomModel	- Nome do Model
cCmpsNoUpd	- Campos que nao devem ser alterados no caso de Exclusao jah transmitida
nIndIDVer	- Indice para busca do registro anterior. Deve ser o indice da tabela contemplando ID + VERSAO
lRuleEvCad	- Indica se o registro se refere aos eventos cadastrais
aNewData	- Conteudo da tag novaValidade para operacoes da alteracao de eventos cadastrais
cMatTrab	- Matrícula do funcionário, quando não for evento de funcionário ignorar esse parâmetro.

@Retorno:
lValido - Indica se a operacao desejada pode ser realizada
		  ou nao

@author Rodrigo Aguilar
@since 23/09/2013
@version 1.0
*/
//-------------------------------------------------------------------
Function FTafVldOpe( cAlias, nInd, nOpc, cFilEv, aIncons, aChave, oModel, cNomModel, cCmpsNoUpd , nIndIDVer, lRuleEvCad, aNewData, cMatTrab, nCM6Recno, lTermAfas )

Local cId        	:= ''
Local cVerAnt	 	:= ''
Local cProtocolo 	:= ''
Local cFilTaf    	:= ''
Local cEvento    	:= ''
Local nOpcOri    	:= ''
Local cChave     	:= ''

Local nlI        	:= 0

Local lValido    	:= .T.
Local lRegTrans  	:= .F.

Local aCpyCmps   	:= {}
Local aDatas     	:= Array( 02 )

Default cCmpsNoUpd	:= ""
Default nInd       	:= 1
Default nIndIDVer  	:= 1		// Por default para as novas tabelas do eSocial, sempre sera o indice 1
Default aChave     	:= {}
Default lRuleEvCad	:= .F.
Default cMatTrab   	:= ""
Default cNomModel  	:= ""
Default nCM6Recno		:= 0
Default lTermAfas		:= .F. 

//No bloco abaixo busco a filial de destino das informacoes de
//importacao
If !Empty( cFilEv )

	cFilTAF := FTafGetFil( cFilEv, @aIncons, cAlias ) 

	//Caso eu encontre a filial de destino da importacao alimento
	//a variavel cFilAnt
	If  !Empty(cFilTAF)
    	cFilAnt := cFilTAF
	EndIf    

	//|Funcao para verificar o status atual do registro a ser manutenido,  |
	//|retornando o codigo da operacao que sera realizada na sequencia     |
	//|Opcoes de retorno do nOpc:										   |
	//|															           |
	//|4 - Alterar, registro nao transmitido						 	   |
	//|5 - Excluir, registro nao transmitido	     					   |
	//|6 - Alterar, registro ja transmitido  							   |
	//|7 - Excluir, registro ja transmitido								   |
	//|9 - Contem Inconsistencias                           			   |

	nOpc := TAFRegStat( nOpc, cAlias, aChave, nInd, @cId, @cVerAnt, @aIncons, @cProtocolo, @lRegTrans, @cEvento, nIndIDVer, @cChave, @oModel, @aDatas, lRuleEvCad, aNewData, cMatTrab, cNomModel, nCM6Recno, lTermAfas )

	//Caso a operacao seja valida
	If nOpc <> 8 .and. nOpc <> 9

		//lValido := !Empty( cFilTAF )

		nOpcOri := nOpc

		//Caso tenha encontrado a filial de Destino das informacoes
		If lValido

			If lRegTrans

				//Seto registro corrente como Inativo
				FAltRegAnt( cAlias, "2" )
				nOpc := 3
			EndIf

			//Funcao para criacao do Model de integracao de acordo com a operacao a ser realizada
			FCModelInt( cAlias, cNomModel, @oModel, nOpc )

			//Tratamento de data de vigencia para registros cadastrais ( S-1010 / S-1080 )
			If lRuleEvCad
				If lRegTrans
					xAltDates( cAlias, @oModel, nOpcOri, aDatas, aNewData, lRegTrans )
				Else
					xAltDates( cAlias, @oModel, nOpc, aDatas, aNewData, lRegTrans )
				EndIf
			EndIf

			If nOpcOri == 7
				nOpc := nOpcOri
			EndIf

			//Quando se tratar de uma alteracao/Exclusao eu mantenho algumas informacoes do registro anterior
			If lRegTrans
				oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_ID", cId )
				oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_VERANT", cVerAnt )
				oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_PROTPN", cProtocolo )
			EndIf

			//Quando se tratar de uma inclusao nao deve alterar o Evento
			If !Empty( cEvento )
				oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_EVENTO", cEvento )
			EndIf

			//Quando se tratar de uma Exclusao direta apenas preciso realizar
			//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
			If nOpc <> 5
				oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_FILIAL", xFilial( cAlias ) )
				oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_VERSAO", xFunGetVer() )

				//Caso se trate de uma exclusao apenas as datas iniciais e finais
				//sao declaradas no aRules, sendo assim preciso gravar as demais
				//informacoes que estao em memoria do registro atual, replicando as
				//mesmas para o novo registro criado
				If nOpc == 7
					DbSelectArea( cAlias )
					aCpyCmps := DbStruct()

					For nlI := 1 To Len( aCpyCmps )
						If !( aCpyCmps[ nlI, 01 ] $ ( cCmpsNoUpd ) )
						 	oModel:LoadValue( "MODEL_" + cAlias , aCpyCmps[ nlI, 01 ], (cAlias)->&( aCpyCmps[ nlI, 01 ] ) )
						EndIf
					Next
					
					If cNomModel == "TAFA050"
					
						oModel:LoadValue( "MODEL_C1E", "C1E_FILTAF", C1E->C1E_FILTAF )
						oModel:LoadValue( "MODEL_C1E", "C1E_CODFIL", C1E->C1E_CODFIL )
					
					ElseIf cNomModel == "TAFA051"

						oModel:LoadValue( "MODEL_C1G", "C1G_ESOCIA", "1" )
		   				oModel:LoadValue( "MODEL_C1G", "C1G_FILIAL", C1G->C1G_FILIAL )

					EndIf
					
					//Limpa o campo referente ao protocolo
					oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_PROTUL", ' ' )
				EndIf
			EndIf
		EndIf

		nOpc := nOpcOri
		if nOpc == 4 .Or. nOpc == 6
			nOpc := 4
		elseif nOpc == 5 .or. nOpc == 7
			nOpc := 5
		endif
	Else

		lValido := .F. 

	EndIf
Else
	Aadd( aIncons, "Não foi informada a Filial de referência do ERP para importação das informações no TAF." )
EndIf

aSize( aCpyCmps, 0 )
aCpyCmps   := Nil

Return ( lValido )

//-------------------------------------------------------------------
/*/{Protheus.doc} FTafGetVal

Verifica se a TAG do XML foi informada, se sim, retorna o conteudo
da mesma para gravacao ja convertido de acordo com o tipo desejado

@Param:
cInfoObjto		- Informacao do arquivo XML a ser retornada
cTipoCmp		- Tipo esperado pela chamada da funcao
lInfoConv		- Indica se a informacao ja esta pronta para grvacao, ou seja,
			 	  se .T. basta gravar a informacao da variavel cInfoObjto sem
			 	  macroexecutar o XML
aIncons		- Array com as inconsistencias encontradas
lInfoObrig		- Indica se o Noh eh obrigatoria na importacao
cNomeNo		- Nome do Noh que deve ser informado, esta informacao servira para
			 	  compor o Help do Campo
cNomCmp		- Nome do campo que esta sendo executado, tratamento para que quando a
			 	  informacao enviada seja Vazia mantenho o valor corrente do campo.

lFormatNum		- Indica se deve formatar o numero do padrao brasileiro (ex.: 1.900,00)
			 	  para o padrao americano se separador de milhar (ex.: 1900.00)

@Return
cRet 	   - Informacao a ser gravada

@author Rodrigo Aguilar
@since 23/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function FTafGetVal( cInfoObjto, cTipoCmp, lInfoConv, aIncons, lInfoObrig, cNomeNo, cNomCmp, lFormatNum, lEmpty )

Local cRet := ""

Default cTipoCmp   := "C"
Default lInfoConv  := .F.
Default lInfoObrig := .F.
Default cNomeNo    := ""
Default cNomCmp    := ""
Default lFormatNum := .T.
Default lEmpty		:= .F.

If !lInfoConv

	If oDados:XPathHasNode( cInfoObjto  )
		cRet := Alltrim( oDados:XPathGetNodeValue( cInfoObjto ) )

		// Transforma a data que vem do XML no formato AAAA-MM-DD para Char DD/MM/AAAA
		If cTipoCmp == "D"
			cRet := TAFGetData( cRet, "DDMMAAAA", "/" )
		EndIf

	Else

		If lInfoObrig
			Aadd( aIncons, " O Nó " + cInfoObjto + " não foi preenchido e é uma informação " +;
						   " obrigatória para a importação" )
		EndIf
	EndIf
Else
	cRet := cInfoObjto
EndIf

//Caso seja enviada uma informacao vazia nao se deve apagar
//a informacao corrente da tabela
If !Empty( cRet )

	//Tratamento para que o retorno esteja de acordo com o esperado
	//pela chamada da funcao
	If Valtype( cRet ) <> cTipoCmp
		If cTipoCmp == "D"
			cRet := CToD( cRet )

		ElseIf cTipoCmp == "N"
			If lFormatNum .AND. At(',',cRet) > 0
				cRet := Val( StrTran( StrTran( cRet, ".", "" ), ",", "." ) )

			Else
				cRet := Val( cRet )

			EndIf

		EndIf
	EndIf

	lEmpty := .F.

Else

	If cTipoCmp == "D"

		cRet := StoD("")

	ElseIf cTipoCmp == "N"

		cRet := 0

	EndIf

	lEmpty := .T.

EndIf

Return ( cRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} FTafGetFil

Funcao para retornar a filial para onde as informacoes de integracao serao
importadas

@param
	cSeekFil  - CNPJ ou Filial a ser verificada a existencia
	aIncons   - Array contendo as inconsistencias encontradas
	cAliasTAF - Alias que esta em processamento. Parametro utilizado
			    para indetificar as tabelas que estão compartilhadas
			    no sistema.

@return
	cFilTAF - Filial de Referencia do TAF

@obs Luccas ( 31/03/2016 ): Devido a mudança em relação ao compartilhamento das tabelas
do TAF ( inicialmente todas eram exclusivas, mas o cliente pode optar por ter tabelas
compartilhadas, por exemplo Plano de Contas, Centro de Custo, Itens, etc. ), as rotinas
de geração das obrigações e integração tiveram que ser alteradas ( em algumas situações ) para a
utilização da função xFilial ao invés da variável cFilSel.
Em relação as integrações, essa alteração foi feita na função FTAFGetFil().

@author Rodrigo Aguilar
@since 23/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function FTafGetFil( cSeekFil, aIncons , cAliasTAF )

Local cFilTAF	:=	""
Local cIdCR9	:=	""

Default	aIncons		:=	{}
Default	cAliasTAF	:=	""

//Caso a tabela seja compartilhada no nivel de filial, devo utilizar o xFilial ao invés do
//conteudo cadastro no Complemento de Empresa.
If !Empty( cAliasTAF ) .And. FWModeAccess( cAliasTAF ) == "C"
	cFilTAF	:=	xFilial( cAliasTAF )
Else
	//Validação para verificar se existe C1E ( De/Para ) para
	//a filial em que as informações serão importadas
	If C1E->( IndexOrd() ) <> 7
		C1E->( DBSetOrder( 7 ) )
	EndIf

	If C1E->( MsSeek( xFilial( "C1E" ) + PadR( cSeekFil, TamSX3( "C1E_CODFIL" )[1] ) + "1" ) )
		cFilTAF := C1E->C1E_FILTAF
	Else
		//Tratamento para que quando a informação de filial de importação
		//esteja na tabela CR9 ela seja utilizada na integração
		CR9->( DBSetOrder( 2 ) )
		CR9->( DBGoTop() )

		While CR9->( !Eof() )
			//If CR9->( MsSeek( xFilial( "CR9" ) + PadR( cSeekFil, TamSX3( "CR9_CODFIL" )[1] ) + "1" ) )
			If CR9->CR9_CODFIL == PadR( cSeekFil, TamSX3( "CR9_CODFIL" )[1] ) .And. CR9->CR9_ATIVO == '1'
				cIdCR9 := CR9->CR9_ID

				C1E->( DBSetOrder( 5 ) )
				If C1E->( MsSeek( xFilial( "C1E" ) + cIdCR9 + "1" ) )
					cFilTAF := C1E->C1E_FILTAF
					Exit
				EndIf
			EndIf
			CR9->(dbSkip())
		EndDo
	EndIf
Endif

//Só valido o retorno diferente de vazio caso a tabela seja exclusiva, do contrario o retorno pode ser "  "
If Empty( cFilTAF ) .And. FWModeAccess( cAliasTAF ) == "E"
	//"Não foi encontrada a filial de referência do TAF para a importação das informações."
	//"É necessário que seja incluído no cadastro de complemento de empresa a filial de destino para a importação das informações."
	aAdd( aIncons,	STR0007 + STR0008 )
EndIf

Return( cFilTAF )

//-------------------------------------------------------------------
/*{Protheus.doc} TAFCodFilErp

Funcao responsavel por retornar os codigos de filial do ERP relacionados em uma empresa
cadastrada no TAF. Exemplo de cenario:

	|--	Empresa 01 --- C1E: Filial 01 --- De/para com ERP: 0101, 0102
	|			   --- C1E: Filial 02 --- De/para com ERP: 0103, 0104
TAF	|
	|
	|--	Empresa 02 --- C1E: Filial 01 --- De/para com ERP: 0201, 0202
				   --- C1E: Filial 02 --- De/para com ERP: 0203, 0204

O objetivo da funcao eh retornar o codigo das filiais do ERP relacionadas a empresa, neste caso
o retorno da funcao sera um array contendo: { "0101" , "0102" , "0103" , "0104" }


@Return aCodFil -> Array contendo todos os codigos de filial

@author Luccas Curcio
@since 26/05/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFCodFilErp()

	Local cSql := ""
	Local aCodFil := {}
	Local cFils := GetNextAlias()

	cSql := " SELECT C1E_CODFIL, CR9_CODFIL FROM " + RetSqlName("C1E") + " C1E "
	cSql += " LEFT JOIN " + RetSqlName("CR9") + " CR9 "
	cSql += " ON C1E_ID = CR9_ID AND C1E_VERSAO = CR9_VERSAO AND CR9.D_E_L_E_T_ = ' ' "
	cSql += " WHERE C1E_FILTAF = '" + cFilAnt + "'"
	cSql += " AND C1E_ATIVO = '1' "
	cSql += " AND C1E.D_E_L_E_T_ = ' ' "

	cSql := ChangeQuery (cSql)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),cFils,.F.,.T.)

	If !Empty((cFils)->C1E_CODFIL)

		aAdd(aCodFil,AllTrim((cFils)->C1E_CODFIL))

		If !Empty((cFils)->CR9_CODFIL)

			While (cFils)->(!Eof())

				aAdd(aCodFil,AllTrim((cFils)->CR9_CODFIL))
				(cFils)->(dbSkip())
			EndDo
		EndIf
	EndIf

	(cFils)->(dbCloseArea())

Return aCodFil

//-------------------------------------------------------------------
/*{Protheus.doc} FCModelInt

Funcao responsavel por carregar o Model da(s) tabela(s) a serem
populadas no momento da integracao

@Param
cAlias     - Alias da Tabela
cFonte 	   - Nome do Fonte referente ao Model
oModel     - Objeto Model a ser manipulado ( Deve ser criado na funcao Raiz )
nOperation - Operacao a ser realizada ( 3 - Inclusao, 4 - Alteracao, 5 - Exclusao )

@Return
( Nil )

@author Rodrigo Aguilar
@since 24/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FCModelInt( cAlias, cFonte, oModel, nOperation )

oModel := FWLoadModel( cFonte )

oModel:SetOperation( nOperation )
oModel:Activate()

Return ( Nil )

//-------------------------------------------------------------------
/*{Protheus.doc} FGetIdInt

Funcao responsavel por retornar os IDs para gravacao nas tabelas do TAF
durante a integracao

@Param
cFieldLay1   - Primeiro nome do campo do Layout do E-Social a que se
               refere a informacao
cFieldLay2   - Segundo nome do campo do Layout do E-Social a que se
			   refere a informacao
cInfo1       - Informacao referente ao primeiro campo informado
cInfo2       - Informazao referente ao segundo campo informado
lIdChave     - Indica se os valores indicados sao TAGs ou valores ja para
               execucao do Seek ( .T. = Tag ,  .F. = Valor )
aInfComp     - Array com os campos a mais da chave que devem ser
               incluidos na tabela auxiliar
cInconMsg 	 - Contem todas as inconsitencias encontradas
nSeqErrGrv	 - Número que indica a Sequencia do erro encontrado
@Return
cId - Id do registro a ser gravado

@author Rodrigo Aguilar
@since 25/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FGetIdInt( cFieldLay1, cFieldLay2, cInfo1, cInfo2, lIdChave, aInfComp, cInconMsg, nSeqErrGrv, cFieldLay3, cInfo3, lEmpty )

Local cId      		:= ""
Local cAlias		:= ""
Local cCmpTab1 		:= ""
Local cCmpTab2 		:= ""
Local cAtivo   		:= ""
Local cFonte   		:= ""
Local cNmTag		:= ""
Local cNmTag2		:= ""
Local cValorTag		:= ""
Local cValorTag2	:= ""
Local cTxtErr  		:= "ERR"
Local cIdTpBen		:= ""

Local aGrvInfo		:= {}

Local nOrder   		:= 2

Local lWhile		:= .T.
Local lFindCUP 		:= .F.
Local cCmpCFP 		:= ""
Local cMsgType		:= ""

Local lCadIni		:= .F.
Local lTauto		:= .F. //Variável de controle para processar registro c/ Trabalhador Autonomo.

Default cFieldLay1 := ""
Default cFieldLay2 := ""
Default cFieldLay3 := ""
Default cInfo1     := ""
Default cInfo2     := ""
Default cInfo3     := ""
Default cInconMsg  := ""
Default nSeqErrGrv := 0
Default lIdChave   := .T.
Default aInfComp   := {}
Default lEmpty		:= .F.

//Regra para os cenarios onde o obejto nao existe ( Integracao Protheus ) e/ou quando
//a chave de busca forem IDs, nestes casos nao deve ser realizado o tratamento
//do xPathGetNodeValue()
lIdChave := Iif( lIdChave, Iif( Type( 'oDados' ) == 'U', .F., .T. ), .F. )

//Busco os valores contidos nas TAG´s do XML
If lIdChave
	If !Empty( cInfo1 )
		If oDados:XPathHasNode( cInfo1 )
			cInfo1 := oDados:XPathGetNodeValue( cInfo1 )
		Else
			cInfo1 := ""
		EndIf
	EndIf

	If !Empty( cInfo2 )
		If oDados:XPathHasNode( cInfo2 )
			cInfo2 := oDados:XPathGetNodeValue( cInfo2 )
		Else
			cInfo2 := ""
		EndIf
	EndIf
	If !Empty( cInfo3 )
		If oDados:XPathHasNode( cInfo3 )
			cInfo3 := oDados:XPathGetNodeValue( cInfo3 )
			cInfo3 := Posicione( "C87", 2, xFilial("C87") + cInfo3, "C87_ID" )
		Else
			cInfo3 := ""
		EndIf
	EndIf
EndIf

//Verifico se a TAG enviada foi em branco
If Empty(cInfo1) .AND. Empty(cInfo2) .AND. Empty(cInfo3)
	lEmpty := .T.
Else
	lEmpty := .F.
EndIf

//Verifico se existem valores a serem processados
If !Empty( cInfo1 ) .Or. !Empty( cInfo2 )

	//Afastamento Temporario CM6
	If cFieldLay1 == "cpfTrab" .and. cFieldLay2 == "codMotivoAnterior"
		cAlias   := "CM6"
		cCmpTab1 := "CM6_FUNC"
		cCmpTab2 := "CM6_MOTVAF"
		cAtivo   := "1"

	//Estabilidade Inicial CM5
	ElseIf cFieldLay1 == "IniEst"
		cAlias   := "CM5"
		cCmpTab1 := "CM5_TRABAL"
		cCmpTab2 := "CM5_CODEST"
		cAtivo   := "1"
		nOrder := 3

	//Beneficiario C9Z
	ElseIf cFieldLay1 == "cpfBeneficiario"
		cAlias   := "C9Z"
		cCmpTab1 := "C9Z_ID"
		cCmpTab2 := "C9Z_CPF"
		nOrder 	 := 3

	//Processo referenciado E-Social ( Tabela C1G )
	ElseIf (cFieldLay1 $ "tpProc|nrProc" .And. cFieldLay2 $ "nrProc|tpProc")
		cAlias   	:= "C1G"
		cCmpTab1	:= "C1G_TPPROC"
		cCmpTab2 	:= "C1G_NUMPRO"
		cFonte   	:= "TAFA051"
		If Alltrim(cInfo1) == "1"
			cInfo1 := "2"
		ElseIf Alltrim(cInfo1) == "2"
			cInfo1 := "1"
		Else
			cInfo1 := cInfo1
		EndIf
		cValorTag	:= cInfo2
		nOrder   	:= 9

		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"
		cMsgType := 'chvComposta'

	//Processo referenciado E-Social ( Tabela C1G ) - Processo Judicial
	ElseIf (Empty(cFieldLay1) .Or. cFieldLay1 $ "ideProcessoIRRF|ideProcessoFGTS|ideProcessoSIND") .AND. (cFieldLay2 == "nrProcJud" .OR. cFieldLay2 == "nrProc")
		cAlias   := "C1G"
		cCmpTab1 := "C1G_TPPROC"
		cCmpTab2 := "C1G_NUMPRO"
		cFonte   := "TAFA051"
		cInfo1   := "2"
		cValorTag := cInfo2
		nOrder := 9

		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"


	//Estabelecimento	( Tabela C92 )
	ElseIf cFieldLay1 $ "tpInsc|nrInsc" .And. cFieldLay2 $ "nrInsc|tpInsc"
		cAlias   := "C92"
		cCmpTab1 := "C92_TPINSC"
		cCmpTab2 := "C92_NRINSC"
		cValorTag := cInfo1
		cValorTag2 := cInfo2
		nOrder := 6

		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"
		cMsgType := 'chvComposta'

	//Classificacao Tributaria ( Tabela C8D )
	ElseIf cFieldLay1 == "classTrib"
		cAlias   := "C8D"
		cCmpTab1 := "C8D_CODIGO"

	//Agente Químico ( Tabela CUA )
	ElseIf cFieldLay1 == "codAgenteQuimico"
		cAlias   := "CUA"
		cCmpTab1 := "CUA_CODIGO"

	//Material Biológico ( Tabela CUM )
	ElseIf cFieldLay1 == "codAnalise"
		cAlias   := "CUM"
		cCmpTab1 := "CUM_CODIGO"

	//Código Agente ( Tabela C98 )
	ElseIf cFieldLay1 == "codAgente"
		cAlias   := "C98"
		cCmpTab1 := "C98_CODIGO"

	//Tipo de Despesa ( Tabela CUV )
	ElseIf cFieldLay1 == "tpDespesa"
		cAlias   := "CUV"
		cCmpTab1 := "CUV_CODIGO"

	//Código Motivo Estabilidade (Tabela CUR)
	ElseIf cFieldLay1 == "codMotivoEstabilidade"
		cAlias   := "CUR"
		cCmpTab1 := "CUR_CODIGO"

	//Trabalhador ( Tabela C9V )
	ElseIf cFieldLay1 == "cpfTrab" .And. (Empty(cFieldLay2) .And. cFieldLay2 != "matricula") .And. cFieldLay3 != "codCateg"
		cAlias   := "C9V"
		cCmpTab1 := "C9V_CPF"
		nOrder   := 4
		cAtivo := "1"
		cFonte   := 'TAFA473'

	//Trabalhador ( Tabela T0W )
	ElseIf cFieldLay1 == "cnpjOper"
		cAlias   := "T0W"
		cCmpTab1 := "T0W_CNPJOP"

	//Bancos ( Tabela C1V )
	ElseIf cFieldLay1 == "banco"

		cAlias   := "C1V"
		cCmpTab1 := "C1V_CODIGO"
		nOrder   := 1

	//Categoria de Trabalhador ( Tabela C87 )
	ElseIf cFieldLay1 $ "catTrabalhador|codCateg|categOrigem|categOrig"

		cAlias := "C87"
		cCmpTab1 := "C87_CODIGO"

			//Tabela de Carreiras Públicas ( Tabela T5K )
		ElseIf cFieldLay1 $ "codCarreira"

			cAlias		:= "T5K"
			cCmpTab1 	:= "T5K_CODIGO"
			cFonte   	:= "TAFA467"
			nOrder   	:= 4

	//Cargos ( Tabela C8V )
	ElseIf cFieldLay1 == "codCargo"

		cAlias   := "C8V"
		cCmpTab1 := "C8V_CODIGO"
		cFonte   := "TAFA235"
		nOrder	  := 5

		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"

	//Funcoes ( Tabela C8X )
	ElseIf cFieldLay1 == "codFuncao"

		cAlias   := "C8X"
		cCmpTab1 := "C8X_CODIGO"
		cFonte   := "TAFA236"
		nOrder   := 4

		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"
	//Código da Receita ( Tabela C6R )
	ElseIf cFieldLay1 == "tpCR"

		cAlias   := "C6R"
		cCmpTab1 := "C6R_CODIGO"
		nOrder   := 1

	//Funcoes ( Tabela C8X )
	ElseIf cFieldLay1 $ "rendTrib|retIR|dedIR|isenIR|demJud|nRetIrProc"
		cAlias   := "C8U"
		cCmpTab1 := "C8U_CODIGO"
		cFonte   := "TAFA234"
	//Tabela de Lotacoes ( Tabela C99 )
	ElseIf cFieldLay1 == "codLotacao"

		cAlias   := "C99"
		cCmpTab1 := "C99_CODIGO"
		nOrder   := 5
		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"

	//Horarios/Turnos de Trabalho ( Tabela C90 )
	ElseIf cFieldLay1 $ "codHorContrat|codJornadaSegSexta|codJornadaSab|codJornadaSeg|codJornadaTer|codJornadaQua|codJornadaQui|codJornadaSex|codJornadaSab|codJornadaDom|codJornada"

		cAlias   := "C90"
		cCmpTab1 := "C90_CODIGO"
		nOrder   := 4
		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"

	//Atestado de Saude Ocupacional ( Tabela C8B )
	ElseIf cFieldLay1 == "dtAsoAdm"

		cAlias   := "C8B"
		cCmpTab1 := "C8B_FUNC"
		cCmpTab2 := "C8B_DTASO"
		cFonte   := "TAFA258"

	//Tipo de Dependente ( Tabela CMI )
	ElseIf cFieldLay1 == "tpDep"

		cAlias   := "CMI"
		cCmpTab1 := "CMI_CODIGO"

	//Mot deslig.Diretor sem Vinculo ( Tabela CML )
	ElseIf cFieldLay1 == "mtvDesligTSV"

		cAlias   := "CML"
		cCmpTab1 := "CML_CODIGO"

	//Rubricas ( Tabela C8R )
	ElseIf cFieldLay1 == "codRubr" .and. cFieldLay2 == "ideTabRubr"

		cAlias   := "C8R"
		cCmpTab1 := "C8R_CODRUB"
		cCmpTab2 := "C8R_IDTBRU"
		cFonte   := "TAFA232"
		nOrder   := 6

		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"

	//Rubricas ( Tabela C8R )
	ElseIf cFieldLay1 == "codRubr"

		cAlias   := "C8R"
		cCmpTab1 := "C8R_CODRUB"
		cFonte   := "TAFA232"
		nOrder   := 3

		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"

	//Motivos de Desligamento ( Tabela C8O )
	ElseIf cFieldLay1 == "mtvDeslig"

		cAlias   := "C8O"
		cCmpTab1 := "C8O_CODIGO"

	//Grau Exposicao Agentes Nocivos ( Tabela C88 )
	ElseIf cFieldLay1 == "grauExp"

		cAlias   := "C88"
		cCmpTab1 := "C88_CODIGO"

	//Tipo de Contribuicao ( Tabela C8H )
	ElseIf cFieldLay1 == "tpContrib"

		cAlias := "C8H"
		cCmpTab1 := "C8H_CODIGO"

	//Municipios ( Tabela C07 )
	ElseIf cFieldLay1 $ "uf|codMunic" .And. cFieldLay2 $ "codMunic|uf"
		cAlias   := "C07"
		cCmpTab1 := "C07_UF"
		cCmpTab2 := "C07_CODIGO"
		nOrder   := 1
		cValorTag := cInfo2

		//No caso de busca de municipio tenho que antes buscar a UF a qual
		//o Municipio pertence, pois ela faz parte da chave unica da tabela
		If !Empty(cInfo2)
			cInfo1 := XFUNUFID( cInfo1 )
		EndIf

		//De acordo com o Layout do E-Social o cliente deve informar
		//o codigo do Municipio com o codigo da Unidade da Federacao
		//precedendo a informacao, sendo assim, preciso tratar a informacao
		//antes de efetuar o Seek
		If Len( cInfo2 ) > 5
			cInfo2 := Substr( cInfo2, 3, 5 )
		EndIf

	//Unidades da Federacao ( Tabela C09 )
	ElseIf cFieldLay1 $ "uf|ufCtps|ufCnh|ufVara"
		cAlias   := "C09"
		cCmpTab1 := "C09_UF"
		nOrder   := 1

	//Indicativo de Comercialização: ( Tabela T1T )
	ElseIf cFieldLay1 $ "indComerc"
		cAlias   := "T1T"
		cCmpTab1 := "T1T_CODIGO"
	//Países Bco Central/SISCOMEX ( Tabela C08 )
	ElseIf cFieldLay1 $ "paisNascto|paisNacionalidade|paisResidencia|codPais"
		cAlias   := "C08"
		cCmpTab1 := "C08_PAISSX"
		nOrder   := 4

	//Codigo Brasileiro de Ocupacao ( Tabela C8Z )
	ElseIf cFieldLay1 == "codCBO"
		cAlias   := "C8Z"
		cCmpTab1 := "C8Z_CODIGO"

	//Cod.Aliq.FPAS/Terceiros ( Tabela C8A )
	ElseIf cFieldLay1 == "fpas" .and. cFieldLay2 == "codTerceiros"
		cAlias   := "C8A"
		cCmpTab1 := "C8A_CDFPAS"
		cCmpTab2 := "C8A_CODTER"

	//Tipo de Logradouro   ( Tabela C06 )
	ElseIf cFieldLay1 $ "tpLogradouro|tpLograd"
		cAlias := "C06"
		cCmpTab1 := "C06_CESOCI"
		nOrder   := 4

	//Tipo de Lotação   ( Tabela C8F )
	ElseIf cFieldLay1 == "tpLotacao"
		cAlias := "C8F"
		cCmpTab1 := "C8F_CODIGO"
		nOrder := 2

	//Cadastro de Varas   ( Tabela C9A )
	ElseIf cFieldLay1 == "idVara" .and. cFieldLay2 == "codMunic"
		cAlias := "C9A"
		cCmpTab1 := "C9A_CODIGO"
		cCmpTab2 := "C9A_CODMUN"
		cFonte   := "TAFA251"
		nOrder := 4

		cInfo2 := Posicione("C07",5,xFilial("C07") + Substr( cInfo2, 3, 5 ),"C07_ID")

	//Cadastro de Varas   ( Tabela C9A )
	ElseIf cFieldLay1 == "idVara" .and. cFieldLay2 == "ufVara"
		cAlias := "C9A"
		cCmpTab1 := "C9A_CODIGO"
		cCmpTab2 := "C9A_UF"
		cFonte   := "TAFA251"
		nOrder := 2
		If Len(cInfo2) < 6
			cInfo2 := Posicione("C09",1,xFilial("C09") + cInfo2,"C09_ID")
		EndIf

	//Indicativo de Decisão( Tabela C8S )
	ElseIf cFieldLay1 == "indSusp"
		cAlias := "C8S"
		cCmpTab1 := "C8S_CODIGO"

	//Tipo de valor que influi na apuração da contribuição devida( Tabela C8U )
	ElseIf cFieldLay1 == "tpValor"
		cAlias := "C8U"
		cCmpTab1 := "C8U_CODIGO"
		nOrder := 2

	//Tipo de valor que influi na apuração da contribuição devida( Tabela T2T )
	ElseIf cFieldLay2 == "tpValor"
		cAlias 		:= "T2T"
		cCmpTab1 	:= "T2T_CODIGO"
		nOrder 		:= 1

	//Natureza da Rubrica ( Tabela C89 )
	ElseIf cFieldLay1 == "natRubr"
		cAlias := "C89"
		cCmpTab1 := "C89_CODIGO"

	//Incidenc. Trib. Prev. Soc. ( Tabela C8T )
	ElseIf cFieldLay1 == "codIncCP"
		cAlias := "C8T"
		cCmpTab1 := "C8T_CODIGO"

	//Incidenc. Trib. IRRF. ( Tabela C8U )
	ElseIf cFieldLay1 == "codIncIRRF"
		cAlias := "C8U"
		cCmpTab1 := "C8U_CODIGO"

	//Parte Atingida ( Tabela C8I )
	ElseIf cFieldLay1 == "codParteAting"
		cAlias := "C8I"
		cCmpTab1 := "C8I_CODIGO"

	//Agente causador ( Tabela C8J )
	ElseIf cFieldLay1 == "codAgntCausador"
		cAlias := "C8J"
		cCmpTab1 := "C8J_CODIGO"

	//Profissional Saude( Tabela CM7 )
	ElseIf cFieldLay1 == "nrOC"	.OR. cFieldLay1 == "nrCRM" .or. cFieldLay1 == "nrOc"
		cAlias := "CM7"
		cCmpTab1 := "CM7_CODIGO"
		nOrder   := 2 //4
		cFonte   := "TAFA262"

	//Situacao Geradora ( Tabela C8J )
	ElseIf cFieldLay1 == "codSitGeradora"
		cAlias := "C8L"
		cCmpTab1 := "C8L_CODIGO"

	//Motivo Acidente
	ElseIf cFieldLay1 == "codMotAfastamento" .OR. cFieldLay1 == "codMotAfast"
		cAlias := "C8N"
		cCmpTab1 := "C8N_CODIGO"

	//Nome do medico( Tabela CM7 )
	ElseIf cFieldLay1 == "nomeMedico"
		cAlias := "CM7"
		cCmpTab1 := "CM7_NOME"
		nOrder   := 3

	//Grau de Instrucao ( Tabela CMH )
	ElseIf cFieldLay1 == "grauInstrucao" .or. cFieldLay1 == "grauInstr"
		cAlias   := "CMH"
		cCmpTab1 := "CMH_CODIGO"

	//Tipo de Arq. da ESocial ( Tabela C8E )
	ElseIf cFieldLay1 == "tpEvento"
		cAlias   := "C8E"
		cCmpTab1 := "C8E_CODIGO"
		nOrder   := 2

	//Motivo Acidente C8N
	ElseIf cFieldLay1 == "codCID"
		cAlias := "CMM"
		cCmpTab1 := "CMM_CODIGO"
		nOrder   := 2

		cInfo1 := Alltrim(cInfo1)
		If Len(cInfo1) == 4
			cInfo1 := Substr(cInfo1,1,3)+ "." + Substr(cInfo1,4,4)
		EndIf

	//Tabela de Estabelecimentos ( Tabela C92 )
	ElseIf cFieldLay1 == "tpEstabelecimento"
		cAlias   := "C92"
		cCmpTab1 := "C92_TPINSC"
		cCmpTab2 := "C92_NRINSC"
		cFonte   := "TAFA253"

		nOrder := 6

		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"

	//Tipo servico E-Social ( Tabela C8C )
	ElseIf cFieldLay1 == "tpServico"
		cAlias   := "C8C"
		cCmpTab1 := "C8C_CODIGO"
		cFonte   := "TAFA217"

	//Aviso Previo( Tabela CM8 )
	ElseIf cFieldLay1 == "dtCancAvisoPrevio"
		cAlias   := "CM8"
		cCmpTab1 := "CM8_TRABAL"
		nOrder   := 3
		cAtivo   := "1"

	//Responsavel Informacao ( Tabela C9F )
	ElseIf cFieldLay1 == "cpfResponsavel"
		cAlias   := "C9F"
		cCmpTab1 := "C9F_CPF"
		nOrder   := 2
		cFonte   := "TAFA254"

	//Natureza Jurídica Contribuinte ( Tabela C8P )
	ElseIf cFieldLay1 == "natJuridica"
		cAlias 	 := "C8P"
		cCmpTab1 := "C8P_CODIGO"
		nOrder   := 2

	//Tipo Condição Dif. Trabalho ( Tabela CUN )
	ElseIf cFieldLay1 == "tpCondicao"
		cAlias 	 := "CUN"
		cCmpTab1 := "CUN_CODIGO"
		nOrder   := 2

	//Tipo Isenção ( Tabela CMY )
	ElseIf cFieldLay1 == "tpIsencao"
		cAlias 	 := "CMY"
		cCmpTab1 := "CMY_CODIGO"
	     nOrder := 2

	//Tipo Rendimento ( Tabela CUC )
	ElseIf cFieldLay1 == "tpRendimento"
		cAlias 	 := "CUC"
		cCmpTab1 := "CUC_CODIGO"
	     nOrder := 2

	//Tipo Tributação ( Tabela CUD )
	ElseIf cFieldLay1 == "formaTributacao"
		cAlias 	 := "CUD"
		cCmpTab1 := "CUD_CODIGO"
	     nOrder := 2

	//Codigo Pais ( Tabela C08 )
	ElseIf cFieldLay1 == "paisResidencia|pais"
		cAlias 	 := "C08"
		cCmpTab1 := "C08_CODIGO"

	//Cod. Redimento ( Tabela CUF )
	ElseIf cFieldLay1 == "codRendimento"
		cAlias 	 := "CUF"
		cCmpTab1 := "CUF_CODIGO"
		nOrder := 2

	//Relação fonte pagadora ( Tabela CUB )
	ElseIf cFieldLay1 == "relFontePagadora"
		cAlias 	 := "CUB"
		cCmpTab1 := "CUB_CODIGO"
		nOrder   := 2

	//Tipo de Dependente ( Tabela CMI )
	ElseIf cFieldLay1 == "relDependencia"

		cAlias   := "CMI"
		cCmpTab1 := "CMI_CODIGO"
		nOrder   := 2

	//Processo E-Social ( Tabela CMW )
	ElseIf (cFieldLay1 == "tpInscAdvogado" .And. cFieldLay2 == "nrInscAdvogado")
		cAlias   := "CMW"
		cCmpTab1 := "CMW_TPINSC"
		cCmpTab2 := "CMW_NRINSC"
		cFonte   := "TAFA285"
		nOrder   := 4

	//Matrícula ( Tabela C9V )
	ElseIf (cFieldLay1 == "matricula")
		cAlias   := "C9V"
		cCmpTab1 := "C9V_MATRIC"
		nOrder   := 11
	/*
	//Fatores de Riscos Ambientais ( Tabela T12 )
	ElseIf cFieldLay1 == "codFatRis"
		cAlias   := "T12"
		cCmpTab1 := "T12_CODFAT"
		nOrder   := 2
	*/
	//Municipios ( Tabela C07 )
	ElseIf cFieldLay1 == "codMun"
		cAlias   := "C07"
		cCmpTab1 := "C07_CODIGO"
		nOrder   := 5

	//Código Terceiros ( Tabela C8A )
	ElseIf cFieldLay1 == "codTerc"
		cAlias   := "C8A"
		cCmpTab1 := "C8A_CODTER"
		nOrder   := 4

	//Processo E-Social ( Tabela T13 )
	ElseIf cFieldLay1 == "classTrabEstrang"
		cAlias   := "T13"
		cCmpTab1 := "T13_CODIGO"
		nOrder   := 2


	// Identificador de Rubrica
	ElseIf cFieldLay1 == "ideTabRubr"
		cAlias	 := "T3M"
		cCmpTab1 := "T3M_CODERP"
		nOrder	 := 2
		cFonte	 := "TAFA406"

	//Processo E-Social ( Tabela C1G )
	ElseIf (cFieldLay1 == "nrProcJ")
		cAlias   := "C1G"
		cCmpTab1 := "C1G_NUMPRO"
		nOrder   := 6
		cFonte   := "TAFA051"

	//Demonstrativos Pagamentos Rescisão ( Tabela T06 )
	ElseIf cFieldLay1 == "ideRecPgto"
		cAlias   := "T06"
		cCmpTab1 := "T06_RECPAG"

	//Demonstrativos Pagamentos Rescisão ( Tabela T06 )
	ElseIf cFieldLay1 == "vlrPgto"
		cAlias   := "T06"
		cCmpTab1 := "T06_VLRPAG"
	//Ident.Estabelecimento/Lotação ( Tabela T3G )
	ElseIf cFieldLay1 == "indSimples"
		cAlias   := "T3G"
		cCmpTab1 := "T3G_INDCSU"

	//Processos Relacionados (Tabela T3H)
	ElseIf cFieldLay1 == "indSimples"
		cAlias   := "T3H"
		cCmpTab1 := "T3H_INDCSU"

	//Trabalhador ( Tabela C9V )
	ElseIf cFieldLay1 == "cpfTrab/Recibo"
		cAlias   := "C9V"
		cCmpTab1 := "C9V_CPF"
		cCmpTab2 := "C9V_MATRIC"

		nOrder   := 12
		cAtivo	  := "1"

	//Cadastro de Profissional de Sáude (Tabela CM7)
	ElseIf cFieldLay1 == "nrIOC"
		cAlias   := "CM7"
		cCmpTab1 := "CM7_NRIOC"
		cFonte   := "TAFA262"
		nOrder	 := 4

	//Descrição da Natureza Lesão(Tabela C8M)
	ElseIf cFieldLay1 == "dscLesao"
		cAlias   := "C8M"
		cCmpTab1 := "C8M_CODIGO"
		nOrder	 := 2

	//Cadastro de Ambiente de Trabalho(Tabela T04)
	ElseIf cFieldLay1 == "codAmb"
		cAlias   := "T04"
		cCmpTab1 := "T04_CODIGO"
		nOrder	 := 2

	//Cadastro de Operadores Portuários(C8W)
	ElseIf cFieldLay1 == "cnpjOpPortuario"
		cAlias   := "C8W"
		cCmpTab1 := "C8W_CNPJOP"
		nOrder	 := 4

	//Cadastro de Contabilistas(C2J)
	ElseIf cFieldLay1 == "cpfResp"
		cAlias   := "C2J"
		cCmpTab1 := "C2J_CPF"
		nOrder	 := 3
		cFonte	 := 'TAFA052'

	ElseIf cFieldLay1 == "nrInscAdq"
		cAlias   := "C92"
		cCmpTab1 := "C92_TPINSC"
		cCmpTab2 := "C92_NRINSC"
		cInfo1	  := "3"

		nOrder := 6

		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos
		cAtivo   := "1"

	ElseIf cFieldLay1 == "codFatRis" .OR. cFieldLay2 == "codFatRis"
		cAlias   := "T3E"
		cCmpTab1 := "T3E_CODIGO"
		nOrder	  := 2


	ElseIf cFieldLay1 == "tpAcid"
		cAlias   := "LE5"
		cCmpTab1 := "LE5_CODIGO"
		nOrder	  := 2


	ElseIf cFieldLay1 == "indMatProc"
		cAlias   := "LE7"
		cCmpTab1 := "LE7_CODIGO"
		nOrder	  := 1

	ElseIf cFieldLay1 == "tpBenef" .And. cFieldLay2 == "nrBenefic"
		cAlias   := "T5T"
		cCmpTab2 := "T5T_NUMBEN"
		nOrder	  := 5
		cAtivo	  := "1"

	ElseIf cFieldLay1 == "tpBenef"
		cAlias   := "T5G"
		cCmpTab1 := "T5G_CODIGO"
		nOrder	  := 2
		
	ElseIf cFieldLay1 == "mtvFim"
		cAlias   := "T5H"
		cCmpTab1 := "T5H_CODIGO"
		nOrder	  := 2
	
	//Info. iden. registrador da CAT(T0I)
	ElseIf cFieldLay1 == "tpRegistrador"
		cAlias   := "T0I"
		cCmpTab1 := "T0I_CODIGO"
		nOrder	  := 2

	ElseIf cFieldLay1 == "codSusp"
		cAlias   := "T5L"
		nOrder	  := 1

	ElseIf cFieldLay1 == "tpBcIRRF"
		cAlias   := "C8U"
		cCmpTab1 := "C8U_CODIGO"
		nOrder	  := 2
		
	ElseIf cFieldLay1 == "cpfBenef"
		cAlias   := "C9V"
		cCmpTab1 := "C9V_CPF"
		nOrder   := 3
		cAtivo   := "1"

	ElseIf cFieldLay1 == "codConv"
		cAlias := "T87"
		cCmpTab1 := "CMD_FUNC"
		cCmpTab2 := "T88_CODCON"
		cAtivo := "1"
		nOrder := 2
		
	ElseIf cFieldLay1 == "cpfTrab"  .And. cFieldLay2 == "matricula" .And. cFieldLay3 != "codCateg"
		cAlias   := "C9V"
		cCmpTab1 := "C9V_CPF"
		cCmpTab2 := "C9V_MATRIC"
		nOrder   := 10
		cAtivo   := "1"
		cFonte   := 'TAFA473
		
	ElseIf cFieldLay1 == "cpfTrab" .And.  cFieldLay3 == "codCateg"
		cAlias   := "C9V"
		cCmpTab1 := "C9V_CPF"
		cCmpTab2 := "C9V_CATCI"
		nOrder   := 18
		cAtivo   := "1"
	EndIf

	//Verifica a existência da tabela e indice
	if TafIndexInDic(cAlias, nOrder, .T.)

		DbSelectArea( cAlias )
		(cAlias)->( DbSetOrder( nOrder ) )

		//Para o Funcionario,
		//devemos procurar nos 2 eventos
		//S2200
		//S2300
		If (cFieldLay1 == "cpfTrab" .And. cFieldLay2 == "matricula");
		.Or. (cFieldLay1 == "cpfTrab" .And. Empty(AllTrim(cFieldLay2)));
		.Or. (Empty(Alltrim(cFieldLay1)) .And. cFieldLay2 == "matricula")
		
			If cFieldLay2 != "matricula" .And. (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + "S2300" + cAtivo ) ) .OR.;
				(cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + "S2200" + cAtivo ) )
				cId := (cAlias)->&( cAlias + "_ID" )

				/*--------------------------------------------------------------------------
				Cadastro Inicial do Vínculo
				eSocial layout 2.3
				--------------------------------------------------------------------------*/
			Else
				C9V->(DbSetOrder(17))	//C9V_FILIAL+C9V_ID+C9V_CADINI+C9V_ATIVO

				If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + "S" + cAtivo ) )
					cId 		:= (cAlias)->&( cAlias + "_ID" )
					lCadIni	:= .F.
				EndIf

				C9V->(DbSetOrder(nOrder))
			EndIf

			If !lCadIni
				If cFieldLay3 == "codCateg"
					If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] )+ Padr( cInfo3, TamSx3(cCmpTab2)[1] )+ cAtivo + "S2300"  ) )
						cId := (cAlias)->&( cAlias + "_ID" )
					ElseIf (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + "TAUTO" + cAtivo ) )
						cId := (cAlias)->&( cAlias + "_ID" )
					EndIf

				ElseIf cFieldLay3 != "codCateg" .And. !Empty(cCmpTab2)
					If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] )+Padr( cInfo2, TamSx3(cCmpTab2)[1] ) + "S2200" + cAtivo ) )
						cId := (cAlias)->&( cAlias + "_ID" )
					ElseIf (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + "TAUTO" + cAtivo ) )
						cId := (cAlias)->&( cAlias + "_ID" )
					EndIf
				Else
					If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] )+ "S2200" + cAtivo ) ) .Or.;
						(cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] )+ "S2300" + cAtivo ) )
						cId := (cAlias)->&( cAlias + "_ID" )
					ElseIf (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + "TAUTO" + cAtivo ) )
						cId := (cAlias)->&( cAlias + "_ID" )
					EndIf
				EndIf
			EndIf

		//Para eventos que utilizam o campo recibo como chave.
		ElseIf (cFieldLay1 == "cpfTrab/Recibo" .And. cFieldLay2 == "matricula/Recibo")

			cInfo1 := substr(cInfo1,1,41) //CPF + MATRIC

			If (cAlias)->( MsSeek( xFilial( cAlias ) + cInfo1 + cAtivo ) )
				cId := (cAlias)->&( cAlias + "_ID" )
			EndIf
			If EmpTy(cId) .And. Empty(cInfo2) .And. !Empty(cInfo1) .And. cAlias == "C9V" // Como no S300 não existe TAG de matricula, a pesquisa precisa ser apenas por CPF
				(cAlias)->( DbSetOrder( 3 ) ) //CPF
				If (cAlias)->( MsSeek( xFilial( cAlias ) + cInfo1 + cAtivo ) )
				  cId := (cAlias)->&( cAlias + "_ID" )
				EndIf
				(cAlias)->( DbSetOrder( nOrder ) )
			EndIf

		ElseIf cFieldLay1 == "codSusp"

			cVersao := Posicione("C1G",8,xFilial("C1G")+cInfo2+"1","C1G_VERSAO")

			//Garanto que o código de suspensão existe
			If (cAlias)->( MsSeek( xFilial(cAlias) + cInfo2 + cVersao + cInfo1  ) )
				cId := cInfo2 + cVersao + T5L->T5L_CODSUS
			EndIf
			
		ElseIf cFieldLay1 == "tpBenef" .And. cFieldLay2 == "nrBenefic"
		
			cIdTpBen := Posicione("T5G",2,xFilial("T5G") + cInfo1, "T5G_ID")
			
			If (cAlias)->( MsSeek( xFilial( cAlias ) + cIdTpBen + Padr( cInfo2, TamSx3(cCmpTab2)[1] ) + cAtivo ) )
				cId := (cAlias)->&( cAlias + "_ID" )
			EndIf
			
		//Verifico se o Seek eh chave composta
		ElseIf !Empty( cCmpTab1 ) .And. !Empty( cCmpTab2 )

			If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + Padr( cInfo2, TamSx3(cCmpTab2)[1] ) + cAtivo ) )
				cId := (cAlias)->&( cAlias + "_ID" )
			EndIf

			//Tratamento para nrProcJud
			If Empty(cId) .and. cFieldLay2 $ 'nrProcJud|nrProc'
				If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( '1', TamSx3(cCmpTab1)[1] ) + Padr( cInfo2, TamSx3(cCmpTab2)[1] ) + cAtivo ) )
					cId := (cAlias)->&( cAlias + "_ID" )
				EndIf
			EndIf
		
		ElseIf cAlias == "T2T"
			If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo2, TamSx3(cCmpTab1)[1])))
				cId := (cAlias)->&( cAlias + "_ID" )
			EndIf
		Else
			If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1]) + cAtivo ) )
				cId := (cAlias)->&( cAlias + "_ID" )
			EndIf

		EndIf

		//Pega os nomes das Tags
		If cMsgType == 'chvComposta'
			cNmTag := cFieldLay1
			cNmTag2 := cFieldLay2
		ELseIf !Empty(cFieldLay1)
			cNmTag := cFieldLay1
		ElseIf !Empty(cFieldLay2)
			cNmTag := cFieldLay2
		EndIf


		//Caso nao tenha encontrado o ID com a chave informada deve-se realizar
		//a inclusao do registro na tabela de referencia para que seja gerado um ID
		//e assim atribuido a tabela principal, caso nao exista o tratamento para
		//o alias encontrado sera gravado no campo o codigo 'ERR' + o codigo enviado

		If Empty( cId )  .And. (!Empty(cInfo1) .Or. !Empty(cInfo2))

			If cAlias == "C9F"
				aGrvInfo := {{ "C9F_CPF", cInfo1 }}
				cId := FGrvTabAux( cFonte, cAlias, aGrvInfo,aInfComp )
			ElseIf cAlias == "C9A"
				aGrvInfo := {{ "C9A_CODIGO", cInfo1 }, { "C9A_CODMUN", cInfo2 } }
				cId := FGrvTabAux( cFonte, cAlias, aGrvInfo,aInfComp )
			ElseIf cAlias == "CM7"
				aGrvInfo := {{ "CM7_CODIGO", cInfo1 }, { "CM7_NRIOC", cInfo1 }}
				cId := FGrvTabAux( cFonte, cAlias, aGrvInfo,aInfComp )
			ElseIf cAlias == "C8B"
				aGrvInfo := {{ "C8B_FUNC", cInfo1 }, { "C8B_DTASO", SToD( cInfo2 ) }}
				cId := FGrvTabAux( cFonte, cAlias, aGrvInfo, aInfComp )
			ElseIf cAlias == "T3M"
				aGrvInfo := {{ "T3M_CODERP", cInfo1 }}
				cId := FGrvTabAux( cFonte, cAlias, aGrvInfo, aInfComp )
			ElseIf cAlias == "C9V" .and. len( aInfComp ) > 0 //somente cadastrar trabalhador autonomo
				aGrvInfo := {{ "C9V_CPF", cInfo1 }}
				cId := FGrvTabAux( cFonte, cAlias, aGrvInfo, aInfComp )
			ElseIf cAlias == "C2J" .and. len( aInfComp ) > 0 //cadastro de contabilista: eh necessario pois nao existe evento de contabilista no eSocial
				aGrvInfo := {{ "C2J_CPF", cInfo1 }}
				cId := FGrvTabAux( cFonte, cAlias, aGrvInfo, aInfComp )
			Else
				//cId := cTxtErr + Iif(!Empty(cInfo1), Substr(StrZero(Val(cInfo1),6),4,3), Substr(StrZero(Val(cInfo2),6),4,3))

				If Empty( cValorTag )
					cValorTag := cInfo1
				EndIf

				//Gera mensagem de erro
				TAFMsgIncons( @cInconMsg, @nSeqErrGrv,,, .T., cNmTag, cValorTag,cMsgType,,cNmTag2,cValorTag2 )
			Endif
		Else

			//Tratamento para registros integrados pela Fila de Processamento.
			//Quando um registro é enviado ao TAF com o flag de Fila - campo TAFSTQUEUE = 'F' - além de verificar se a chave estrangeira existe na base de dados
			//é necessário verificar o status do registro da FK, pois dependendo do status (se for <>'4') o registro será rejeitado ou retornado para a fila
			//até que o status esteja = '4'.

			If Type( "cStatQueue" ) <> "U" .and. cStatQueue == 'F'

				//Variável de controle para processar registro c/ Trabalhador Autonomo.
				//Impedir o bloqueio do registro na importação com Fila de Processamento ativa.
				If TAFColumnPos(cAlias + "_NOMEVE")
					If (cAlias)->&( cAlias + "_NOMEVE" ) == 'TAUTO'
						lTauto := .T.
					EndIf
				EndIf
			 	
			 	//registro de processamento em fila - cStatQueue é variável Private na TAFProc2()
				//a variável cAtivo == '1' identifica um registro do TAF que gera um evento para o eSocial. Esta regra não se aplica a registro de autocontidas.
				If cAtivo == '1' .and. (cAlias)->&( cAlias + "_STATUS" ) <> '4' .and. !lTauto
					TAFMsgIncons( @cInconMsg , @nSeqErrGrv , , , .T. , cNmTag , cValorTag , 'queue' , (cAlias)->&( cAlias + "_STATUS" ) )
					cId := ''
				Endif
			Endif
		EndIf
	Endif
EndIf

//Zerando os arrays e os objetos utilizados no processamento
aSize( aGrvInfo, 0 )
aGrvInfo := Nil

aSize( aInfComp, 0 )
aInfComp := Nil

Return( cId )

//-------------------------------------------------------------------
/*/{Protheus.doc} FGrvTabAux

Funcao generica responsavl por gravar as informacoes das tabelas auxiliares
que pertencem ao XML que esta sendo importado

@param
cFonte   - Nome do fonte a que se refere a rotina para Load do Model
cAlias   - Alias da tabela que sera populada
aGrava   - Array com o nome do campo e a informacao que devera ser gravada
aInfComp - Informacoes a serem gravadas que nao fazem parte da chave do registro

@return
cId  -  Id Gerado para gravacao da informacao

@author Rodrigo Aguilar

@since 25/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FGrvTabAux( cFonte, cAlias, aGrava, aInfComp )

Local cId       := ""

Local oModel    := Nil

Local nlI := 0

FCModelInt( cAlias, cFonte, @oModel, 3 )

oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_FILIAL", xFilial( cAlias ) )
If !(cAlias $ 'C9F|C9A|CM7|C9V|T3M|C2J')
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_VERSAO", xFunGetVer())
EndIf

For nlI := 1 To Len( aGrava )
	oModel:LoadValue( "MODEL_" + cAlias, aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
Next

If Len( aInfComp ) > 0
	If ( cAlias $ "C9F|C9A|CM7|T3M|C9V|C2J" )
		For nlI := 1 to Len( aInfComp )
			If cAlias == "C9V" .and. SubStr( aInfComp[nlI,1], 1, 3 ) == "CUP"
				oModel:LoadValue( "MODEL_" + SubStr( aInfComp[nlI,1], 1, 3 ), aInfComp[nlI,1], aInfComp[nlI,2] )
			Else
				oModel:LoadValue( "MODEL_" + cAlias, aInfComp[nlI,1], aInfComp[nlI,2] )
			EndIf
		Next nlI
	ElseIf cAlias == "C8B"
		For nlI := 1 to Len( aInfComp )
			oModel:LoadValue( "MODEL_" + SubStr( aInfComp[nlI,1], 1, 3 ), aInfComp[nlI,1], aInfComp[nlI,2] )
		Next nlI
	EndIf
EndIf

//Guardo o ID que foi gerado
cId := oModel:GetValue( "MODEL_" + cAlias, cAlias + "_ID" )

//Efetiva a operacao desejada
FWFormCommit( oModel )

//Zerando os arrays e os Objetos utilizados no processamento
oModel:DeActivate()
oModel     := Nil

Return ( cId )

//-------------------------------------------------------------------
/*/{Protheus.doc} FAltRegAnt

Funcao que seta o registro alterado (anterior ) como Inativo, o registro
a ser alterado jah deve estar posicionado

@param
cAlias - Alias da tabela a ser alterada
cOper  - Seta o registro como Ativo/Inativo
lGravaDt - Informa se deve fechar a data do registro anterior (somente eventos de tabelas)
cDtOldFim - Data Fim do registro Anterior (somente eventos de tabelas)
cDtNewReg - Valor do campo Data Inicial do registro Novo depois do input no campo (somente eventos de tabelas)
cDtOldReg - Valor do campo Data Inicial do registro Novo antes do input no campo (somente eventos de tabelas)

@return
( Nil )

@author Rodrigo Aguilar

@since 25/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FAltRegAnt( cAlias, cOper, lGravaDt, cDtOldFim, cDtNewReg, cDtOldReg )

Local cMes 		:= ""
Local cAno 		:= ""
Local cDtIni		:= ""
Local cDtIniAnt	:= ""
Local aAreaCM6	:= {}

Default cOper      := "2"
Default lGravaDt   := .F.
Default cDtOldFim  := ""
Default cDtNewReg  := ""
Default cDtOldReg  := ""

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

If !lGoExtemp

	If RecLock( cAlias, .F. )
		(cAlias)->&( cAlias + "_ATIVO"  ) := cOper
		If lGravaDt
			If Empty(cDtOldFim)
				cDtIniAnt := Substr(cDtOldReg,3,4) + Substr(cDtOldReg,1,2)
				If Len(cDtNewReg) > 5
					cDtIni := Substr(cDtNewReg,3,4) + Substr(cDtNewReg,1,2)
				EndIf
				If cDtIni == cDtIniAnt
					(cAlias)->&( cAlias + "_DTFIN" ) :=  cDtNewReg
				ElseIf cDtIni > cDtIniAnt
					cMes := Substr(cDtNewReg,1,2)
					cAno := Substr(cDtNewReg,3,4)
					cMes := StrZero((Val(cMes)-1),2)
					//Quando mês for 00 será igual a 12 e diminui um ano
					If(cMes == '00')
						cMes := '12'
						cAno := StrZero((Val(cAno)-1),4)
					EndIf
					(cAlias)->&( cAlias + "_DTFIN"  ) := cMes+cAno
				EndIf
			EndIf
		EndIf
		(cAlias)->( MsUnlock() )
	EndIf
	
	//Se evento de afastamento (S-2230)
	If cAlias == "CM6"
		
		//Posiciono o registro para pegar a área 
		aAreaCM6 := CM6->( GetArea() )
		
		CM6->( DBSetOrder( 3 ) )
		If CM6->( MsSeek( xFilial( 'CM6' ) + CM6->CM6_ID + "1" ) )
			RecLock( cAlias, .F. )
			
			(cAlias)->&( cAlias + "_ATIVO"  ) := cOper
			
			(cAlias)->( MsUnlock() )
		EndIf
		
		RestArea( aAreaCM6 )
	EndIf
	
EndIf

Return( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFRegStat

Funcao que identifica o tipo de operacao a ser realizada pela rotina de
integracao.

@param
nOpc       - Opcao de operacao a ser realizada ( 3 = Incluir, 4 = Alterar, 5 = Excluir )
cAlias     - Alias da tabela a ser validada
aChave     - Chave para o Seek
nInd       - Indice do Seek
cId        - ID do registro anterior
cVerAnt    - Versao do registro anterior
aIncons    - Array com as inconsistencias encontradas
cProtocolo - Numero do protocolo anterior
lRegTrans  - Indica se o registro jah foi transmitido ou nao
cEvento    - Evento a ser realizado
nIndIDVer  - Indice para busca do registro anterior. Deve ser o indice da tabela contemplando ID + VERSAO
cChave     - Chave informada para buscar a informacao
oModel     - Model que esta sendo manutenido
aDatas     - Data Inicial e Final do registro ( Atual e Anterior )
lRuleEvCad - Indica se a operacao eh referente a registros cadastrais ( S-1010 / S-1080 )
aNewData   - Conteudo da tag novaValidade para operacoes da alteracao de eventos cadastrais
cMatTrab	- Matrícula do funcionário, quando não for evento de funcionário ignorar esse parâmetro.
nCM6Recno - Recno do evento de afastamento

@return
nOpcRet  -  Opcao a ser realizada, sendo que:
			4 = Alterar, registro nao transmitido
			5 = Excluir, registro nao transmitido
			6 = Alterar, registro ja transmitido
			7 = Excluir, registro ja transmitido
			9 = Contem Inconsistencias

@author Rodrigo Aguilar

@since 25/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFRegStat( nOpc, cAlias, aChave, nInd, cId, cVerAnt, aIncons, cProtocolo, lRegTrans, cEvento, nIndIDVer, cChave, oModel, aDatas, lRuleEvCad, aNewData, cMatTrab, cNomModel, nCM6Recno, lTermAfas )

Local cTags	:= ""
Local cInfo	:= ""

Local nlY        	:= 0
Local lFindReg   	:= .T.
Local lFindCod   	:= .F.
local lGerNewReg 	:= .F.
Local aTafRot	 	:= {}

Default cChave 	:= ""
Default cMatTrab 	:= ""
Default cNomModel	:= ""
Default nCM6Recno	:= 0
Default lTermAfas	:= .F.

//Monta a chave para buscar as informacoes
For nlY := 1 To Len( aChave )
	cInfo  := FTafGetVal(  aChave[ nlY, 3 ], aChave[ nlY, 1 ], aChave[ nlY, 4 ], @aIncons, .F., ,aChave[ nlY, 2 ] )
	If !Empty(Alltrim( aChave[ nlY, 3 ] ))
		cTags  += Alltrim( aChave[ nlY, 3 ] ) +  ", "
	EndIf

	If aChave[ nlY, 1 ] == "C"
		cChave += Padr( cInfo, Tamsx3( aChave[ nlY, 2 ])[1] )
		If lRuleEvCad
			lFindCod := .T.
		EndIf
	ElseIf aChave[ nlY, 1 ] == "D"
		cChave += DToS( cInfo )

	EndIf
Next

//Regra para Eventos de Cadastro
//- Caso nao tenha enviado o codigo, nao deve realizar acoes
If lRuleEvCad .and. !lFindCod
	cChave := ""
EndIf

If !Empty( cChave )
	// Obtem as datas inicial e final do registro
	If lRuleEvCad
		aDatas := TafChvData(cAlias, aChave)
	EndIf
	
	DbSelectArea( cAlias )
	
	If cNomModel == "TAFA050"
	
		C1E->(dbSetOrder(7))
		if !( lFindCod := (cAlias)->( MsSeek( xFilial( cAlias ) + cChave + "1" ) ) )
			
			CR9->( DbSetOrder( 2 ) )
			if ( lFindCod := ( "CR9" )->( MsSeek( xFilial( "CR9" ) + AllTrim(cChave) ) ) )
				C1E->( DbSetOrder( 5 ) )
				lFindCod := ( "C1E" )->( MsSeek( xFilial( "C1E" ) + CR9->( CR9_ID + "1" ) ) )
			endif
		endif
		
	ElseIf cNomModel == "TAFA261"
	
		//Se Recno maior que zero, registro foi encontrado
		If nCM6Recno > 0
			lFindCod := .T.
			CM6->( DBGoTo( nCM6Recno ) )
		Else
			(cAlias)->( DbSetOrder( nInd ) )
			lFindCod := (cAlias)->( MsSeek( xFilial( cAlias ) + cChave + "1" ) )
		EndIf
		
		//Verifica se existe para a chave enviada um registro de exclusão com retorno do ret positivo(_STATUS = '7')
		//e desativa ele para realizar a integração desse novo registro
		If lFindCod	
			aTafRot	:= TAFRotinas(cAlias,3,.F.,2)
			If !Empty(aTafRot[2]) .And. aTafRot[12] $ "EM"
				If !aTafRot[4] $ ("S-1298|S-1299")
					If (cAlias)->&( cAlias + "_STATUS") == "7" .and. (cAlias)->&( cAlias + "_EVENTO")  == 'E'
						
						//Desativa o evento de exclusão com retorno positivo do ret
						FAltRegAnt( cAlias, '2' ) 
						
						//Seta a variável lFindCod como .F. pois o registro não pode ser mais encontrado como ativo
						lFindCod := .F.
					EndIf
				Endif
			Endif
		EndIf
	
	Else
		(cAlias)->( DbSetOrder( nInd ) )
		lFindCod := (cAlias)->( MsSeek( xFilial( cAlias ) + cChave + "1" ) )
		
		//Verifica se existe para a chave enviada um registro de exclusão com retorno do ret positivo(_STATUS = '7')
		//e desativa ele para realizar a integração desse novo registro
		If lFindCod	
			aTafRot	:= TAFRotinas(cAlias,3,.F.,2)
			If !Empty(aTafRot[2]) .And. aTafRot[12] $ "EM"
				If !aTafRot[4] $ ("S-1298|S-1299")
					If (cAlias)->&( cAlias + "_STATUS") == "7" .and. (cAlias)->&( cAlias + "_EVENTO")  == 'E'
						
						//Desativa o evento de exclusão com retorno positivo do ret
						FAltRegAnt( cAlias, '2' ) 
						
						//Seta a variável lFindCod como .F. pois o registro não pode ser mais encontrado como ativo
						lFindCod := .F.
					EndIf
				Endif
			Endif
		EndIf
		
	EndIf	
	
	If lFindCod
	 
		//Caso seja um evento cadastral ( Possui Data Inicial e Final de Vigencia ), deve-se
		//verificar se a chave informada possui um periodo em aberto
		If lRuleEvCad
			lFindReg := TafVldPer( cAlias, cChave, aChave, aDatas )
		EndIf

		//Caso seja um evento referente ao vínculo, além de buscar o funcionário na C9V
		//é necessário procurar o vínculo na CUP, pois o mesmo funcionário pode ter vários vínculos.
		If !Empty(cMatTrab)
			("CUP")->(DBSetOrder(1))
			lFindReg := .F.
			While ( ((cAlias)->(!Eof())) .And. ((cAlias)->C9V_CPF == SubStr(cChave,1,11)) .And. (!(lFindReg)))
				lFindReg := ("CUP")->( MsSeek( xFilial("CUP") + (cAlias)->C9V_ID + (cAlias)->C9V_VERSAO + cMatTrab))
				If !lFindReg //Só dou o next se não encontrar, evitando disposicionar caso encontre.
					(cAlias)->(DBSkip())
				EndIf
			EndDo

			//Verifica se a matricula já existe para outro funcionário;
			TafExtMat(cChave, cMatTrab, @nOpc, @aIncons)
		EndIf

		If nOpc <> 9
		
			If lFindReg

				//Registro nao foi transmitido ao RET ainda
				If !( (cAlias)->&( cAlias + "_STATUS") ) $ ( "2|6|4|7" ) .AND. !lTermAfas

					//Inclusao
					If AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "I"

						If nOpc == 3

							If cNomModel == "TAFA050"
								nOpc := 4 //A operação será de alteração (Exclusivo para o evento S-1000)
							ElseIf cNomModel == "TAFA276"
								nOpc := 4 //A operação será de alteração (Exclusivo para o evento S-2206)
							Else
								nOpc := 8 //Chave duplicada
							EndIf

						ElseIf nOpc == 4

							nOpc	:= 4	//Altera mantendo o Evento como "I"
							TAFAltStat( cAlias, " " )
							
						ElseIf nOpc == 5

							nOpc	:= 5	//Deleta o registro fisicamente

						EndIf


					//Alteracao
					ElseIf AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "A"

						If nOpc == 3
							cEvento := ""
							nOpc    := 9			//A operação não pode ser realizada

						ElseIf nOpc == 4
							cEvento := "A"
							nOpc    := 4			//Altera mantendo o Evento como "A"
							TAFAltStat( cAlias, " " )

						ElseIf nOpc == 5
							cChave := (cAlias)->&( cAlias + "_ID" + "+" + cAlias + "_VERANT" )
							TAFRastro( cAlias, nIndIDVer, cChave, .T. )	//Reabro o registro anterior
							nOpc := 5								//Excluo o registro fisicamente

						EndIf

					//Exclusao
					ElseIf AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "E"

						If nOpc == 3
							nOpc    := 9				//A operação não pode ser realizada
							TAFAltStat( cAlias, " " )

						ElseIf nOpc == 4
							cEvento := "A"
							nOpc    := 4			    //Altera mentendo evento como "A"
							TAFAltStat( cAlias, " " )

						ElseIf nOpc == 5
							nOpc    := 9				//A operação não pode ser realizada
						EndIf

					EndIf

				Elseif	(cAlias)->&( cAlias + "_STATUS") $( "2|6" )
					cEvento := ""
					nOpc    := 9  	   //A operação não pode ser realizada

				//Registro ja transmitido
				Elseif (cAlias)->&( cAlias + "_STATUS") $ ( "4|7" ) .OR. lTermAfas
					lRegTrans  := .T.
					cId        := (cAlias)->&(cAlias + "_ID" )
					cVerAnt    := (cAlias)->&(cAlias + "_VERSAO" )
					cProtocolo := (cAlias)->&(cAlias + "_PROTUL" )

					//Inclusao
					If AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "I"

						If nOpc == 3
							cEvento := ""
							nOpc    := 9  	   //A operação não pode ser realizada

						ElseIf nOpc == 4
							lGerNewReg := .T.
							cEvento := "A"
							nOpc    := 4		   //Inclui novo registro com evento "A"

						ElseIf nOpc == 5
							cEvento := "E"
							lGerNewReg := .T.
							nOpc := 5           //Inclui novo registro com evento "E"

						EndIf

					//Alteracao
					ElseIf AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "A"

						If nOpc == 3
							cEvento := ""			//A operação não pode ser realizada
							nOpc    := 9

						ElseIf nOpc == 4
							lGerNewReg := .T.
							cEvento := "A"       //Inclui novo registro com Evento "A"

						ElseIf nOpc == 5
							lGerNewReg := .T.
							cEvento := "E"
							nOpc := 5				//Inclui novo registro com evento "E"
						EndIf

					//Exclusao
					ElseIf AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "E"
						If nOpc == 3
							cEvento := "I"
							nOpc    := 3				//Inclui novo registro com Evento "I"

						ElseIf nOpc == 4
							cEvento := ""
							nOpc    := 9			   //A operação não pode ser realizada

						ElseIf nOpc == 5
							cEvento := ""
							nOpc    := 9				//A operação não pode ser realizada

						EndIf
					EndIf

					//Quando se alterar ou inclui um registro já transmitido deve-se incluir um novo reg
					If lGerNewReg .and. nOpc == 4
						nOpc := 6

					//Exclusao direta
					ElseIf lGerNewReg .and. nOpc == 5
						nOpc := 7

					EndIf
				EndIf
			Else

			    //Caso nao possua regisro em aberto para a chave informada deve ser realizada
			    //a inclusao de um novo registro
				nOpc := 3
			EndIf
		EndIf
	Else
	   /*
	   If !Empty(cMatTrab)
	   		//Se for um evento de cadastramento/alterações do funcionário
	   		//Verifica se a matricula já existe para outro funcionário;
	   	   TafExtMat(cChave, cMatTrab, @nOpc, @aIncons)
	   EndIf*/
	   
	   	If cNomModel == "TAFA050"
	   		If nOpc == 3 .Or.  nOpc == 4
	   			nOpc := 9
	   			Aadd (aIncons,"000002") //"Filial não cadastrada no Cadastro de Complemento de Empresa do TAF."
	   		Endif
	   	EndIf
		//Quando for realizada uma operação de Alteração e Exclusão de dados que não existam na base do TAF/
		//será retornado um erro no gerenciador de integração para o usuário
		If nOpc == 4 .Or. nOpc == 5
			nOpc := 9
			Aadd (aIncons,"000007") //"A operação solicitada no XML está em desacordo com o cenário do registro na base do TAF"
		EndIf
	EndIf
Else
	If !Empty( cTags)
		Aadd ( aIncons, "A(s) Tag(s) " + Iif( Empty( cTags), "<eSocial>", Substr( cTags, 1, Len( cTags ) - 2 ) ) + " são obrigatórias e não " +;
				    "foram informadas" )
	Else
		Aadd ( aIncons, "Um ou mais campos que compoem a chave e que são obrigatórios não foram informados." )
	EndIf
	nOpc := 9

EndIf

Return ( nOpc )


//-------------------------------------------------------------------
/*{Protheus.doc} TAFRastro

Verifica o ultimo registro corrente antes do atual e seta o mesmo
como Ativo caso solciitado via parametro

@Param
cAlias	   - Alias da tabela a ser verificada
nIndice    - Indice de Busca
cChave     - Chave de busca da informacao
lInatRgAnt - Indica se deve setar o registro como Ativo

@Return
lRet - Indica se a referencia foi anterior foi encontrada

@author Rodrigo Aguilar
@since 07/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFRastro( cAlias, nIndice, cChave, lInatRgAnt, lMens )

Local aArea := {}
Local lRet  := .F.

Default cAlias		:= ""
Default nIndice		:= 0
Default cChave		:= ""
Default lInatRgAnt	:= .F.
Default lMens 		:= .F.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

If !lGoExtemp

	aArea := (cAlias)->( GetArea() )

	DbSelectArea( cAlias )
	(cAlias)->( DbSetOrder( nIndice ) )
	If (cAlias)->( MsSeek( xFilial( cAlias ) + cChave ) )
		lRet  := .T.
		If lInatRgAnt
			FAltRegAnt( cAlias, "1" )
			If lMens
				//"Registro atual excluído com sucesso!"
				//##
				//"A versão anterior do cadastro foi restaurada."
				MsgInfo( STR0009 + Chr(13) + Chr(10) + STR0010 )
			Endif
		EndIf
	EndIf
	
	RestArea( aArea )

EndIf

Return ( lRet )

//-------------------------------------------------------------------
/*{Protheus.doc} TAFAltStat

Funcao que altera o campo referente ao Status de acordo com
a informacao enviada no parametro

@Param
cAlias	   - Alias da tabela a ser verificada
cConteud   - Conteudo a ser gravado no campo de Status da tabela

@Return
( Nil )

@author Rodrigo Aguilar
@since 07/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFAltStat( cAlias, cConteud )

If RecLock( cAlias, .F. )
	(cAlias)->&( cAlias + "_STATUS" ) := cConteud
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} xTAFMsgJob

Funcao padrao para Msg Jobs.

@param
xMsg 		- Mensagem a ser executada no server/monitor - Pode ser 'C' ou 'A'
nOpc 		- Opcao de apresentacao da mensagem:
				1 - Via conout
				2 - Via Monitor
nServico	- Numero do Serviço executado (1 - E-SOCIAL, 2 - NFe)

@author Demetrio Fontes De Los Rios

@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xTAFMsgJob(xMsg,nOpc,nServico)

Local nCont	 := 0
Local cMsg 	 := ""
Default nOpc := 1
Default xMsg := "-"
Default nServico := 1

// Tratamento para Logs em Arrays
If ValType(xMsg)=="A"
	aEval(xMsg,{|x| cMsg+= xMsg[x]+CRLF} )
Else
	cMsg := xMsg
EndIf

//--------------------------
// Msg completa
If nServico == 1
	cMsg	:=  ("TAF_eSocial -> " + FunName()+": "+DToS(dDataBase)+"-"+Time()+" ->  "+cMsg)
Else
	cMsg	:=  ("TAF_NFe -> " + FunName()+": "+DToS(dDataBase)+"-"+Time()+" ->  "+cMsg)
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} xTAFSlice

@param cAlias		-> Alias da tabela que será executado o SELECT/UPDATE
@param cTopSelec	-> Quantidade máxima de registros que será considerada na query ( comando TOP no SQL )
@param cIDThread	-> ID da Thread
@param cBancoDB		-> Nome do banco ( retorno do TCGetDb ). Mantido por compatibilidade.
@param lExecUpd		-> Flag que indica se deve ser executado o update ( .T. ) na tabela ou apenas o SELECT ( .F. )
@param cAliasTrb	-> Alias do arquivo que será executado o dbUseArea ( parâmetro de compatibilidade )
@param lVldCompl	-> Flag que indica se deve considerar a validação do de/para no
					   Complemento de Empresa ( para o Job 0 por exemplo não é necessário )
@param nHandleST1	-> Handle de acesso a tabela TAFST1 ( retorno do TCLink )
@param aCodFil		-> Array contendo as filiais relacionadas no Complemento de Empresa ( retorno da TAFCodFilERP )

@author Luccas Curcio

@since 22/11/2016
@version 2.0
/*/
//-------------------------------------------------------------------
Function xTAFSlice( cAlias , cTopSelec , cIDThread , cBancoDB , lExecUpd , cAliasTrb , lVldCompl , nHandleST1 , aCodFil )

local cQuery		as character
local cBanco		as character
local cMvTAFTDB		as character
local cMvTAFTALI	as character
local cCodFil		as character
local aTopInfo		as array
local nMvTAFPort	as numeric
local nX			as numeric

default cTopSelec	:=	"100"
default cAliasTrb  	:=	""
default lExecUpd  	:=	.T.
default lVldCompl  	:=	.T.
default nHandleST1 	:=	0

cQuery		:=	""
cBanco		:=	upper( allTrim( tcGetDB() ) )
aTopInfo	:=	{}
cMvTAFTDB	:=	""
cMvTAFTALI	:=	""
cCodFil		:=	""
nMvTAFPort	:=	0
nX			:=	0

//Quando se tratar de Slice na TAFST1, deve executar o acesso a tabela caso esteja em outro banco/dbaccess
if cAlias == "TAFST1"

	aTopInfo	:=	FwGetTopInfo()
	cMvTAFTDB	:=	GetNewPar( "MV_TAFTDB", aTopInfo[04] )		//Parametro MV_TAFTDB  - TOP DATABASE DO ERP
	cMvTAFTALI	:=	GetMV( "MV_TAFTALI" )						//Parametro MV_TAFTALI - TOP ALIAS DO ERP
	nMvTAFPort	:=	GetNewPar( "MV_TAFPORT", aTopInfo[03] )		//Parametro MV_TAFPORT - PORTA DO DBACCESS - DEFAULT PORTA CORRENTE

	//Tratamento para quando o MV_TAFPORT estiver 0 pegar o valor corrente da base de dados
	if nMvTAFPort == 0
		nMvTAFPort := aTopInfo[03]
	endif

	nHandleST1 := TcLink( cMvTAFTDB + "/" + cMvTAFTALI, aTopInfo[1], nMvTAFPort )

	if nHandleST1 < 0
		xTAFMsgJob( "Falha ao conectar com " + AllTrim( cMvTAFTDB ) + "/" + AllTrim( cMvTAFTALI ) + " em " + aTopInfo[1] )
	endIf

	cBanco := AllTrim( cMvTAFTDB )
endIf

//atribuo as filiais ( TAFFIL ) relacionadas a empresa que executou o Job a uma string
//que sera utilizada na clausula WHERE
for nX := 1 to len( aCodFil )
	cCodFil	+=	"'" + allTrim( aCodFil[ nX ] ) + "', "
next nX

//retiro os dois ultimos caracteres ", "
cCodFil	:=	subStr( cCodFil , 1 , len( cCodFil ) - 2 )

if len( aCodFil ) == 0

	TAFXLogMSG( procName() +  " - Tabela C1E sem cadastro de filiais. " )

	//Tratamento para evitar erro na Clausula IN (SQL)
	cCodFil := iif( empty( alltrim( cCodFil ) ) , "''" , cCodFil )

endIf

if lExecUpd

	if cAlias == "TAFST2"

		cQuery := FSliceQry( lExecUpd, cTopSelec, cAlias, cBanco, .F. , cCodFil, lVldCompl )

		cUpdt := "UPDATE " + cAlias + " "
		cUpdt += "SET TAFSTATUS = '3' "  							 //"SET " + cAlias + ".TAFSTATUS = '3' "
		cUpdt += "  ,TAFIDTHRD = '" + cIdThread + "' "  			 //"  , " + cAlias + ".TAFIDTHRD = '" + cIdThread + "' "
		cUpdt += "WHERE R_E_C_N_O_ IN ( " + cQuery + " ) " 		 //"WHERE " + cAlias + ".R_E_C_N_O_ IN ( " + cQuery + " ) "

		if TCSQLExec( cUpdt ) >= 0
			If InTransAction()
				xTAFMsgJob( "Update Realizado..." )
				TCSQLExec( "COMMIT" )
			EndIf
		else
			xTAFMsgJob( "Erro... " + TCSQLError() + " -> " + cUpdt )
		endif

	endif

	cQuery := fSliceQry( lExecUpd, cTopSelec, cAlias, cBanco, .T. , cCodFil, lVldCompl)

	//Monta Update
	cUpdt := "UPDATE " + cAlias + " "
	cUpdt += "SET " + "TAFSTATUS = '2' "
	cUpdt += "  , " + "TAFIDTHRD = '" + cIdThread + "' "
	cUpdt += "WHERE " + "R_E_C_N_O_ IN ( " + cQuery + " ) "

	//Executa Update
	if TCSQLExec( cUpdt ) >= 0
		If InTransAction()
			xTAFMsgJob( "Update Realizado..." )
			TCSQLExec( "COMMIT" )
		EndIf
	else
		xTAFMsgJob( "Erro... " + TCSQLError() + " -> " + cUpdt )
	endif

else
	cQuery := FSliceQry( lExecUpd, cTopSelec, cAlias, cBanco, .T. , cCodFil, lVldCompl )
	cQuery := ChangeQuery( cQuery )
	DBUseArea( .T., "TOPCONN", TCGenQry( ,, cQuery ), cAliasTrb, .T., .F. )
endif

return()

//-------------------------------------------------------------------
/*/{Protheus.doc} FSliceQry

Funcao utilizada para realizar as devidas consultas nas tabelas de integracao
verificando algumas particularidade de cada banco de dados

@param

@author Felipe C. Seolin

@since 16/04/2015
@version 1.0

@Altered by

09/06/2015 - Luccas Curcio
	Alteracao para considerar as filiais da empresa correta
	no momento de separar os registros da TAFST1 ( TAFCodFilErp )

25/06/2015 - Paulo Santana
	Alteração para eliminar a validação da existencia do complemento
	de empresa na execução do job 0.

/*/
//-------------------------------------------------------------------
Static Function FSliceQry( lExecUpd, cTopSelec, cAlias, cBanco, lProc , cCodFil, lVldCompl, nTpProc )

Local cQuery	:=	""

Default lVldCompl	:= .T.
Default nTpProc		:= 1

//Monta Select
If lExecUpd

	If !( cBanco $ ( "INFORMIX|ORACLE|DB2|OPENEDGE|POSTGRES|" ) )
		cQuery := "SELECT TOP " + cTopSelec + " TAF2.R_E_C_N_O_ "
	Else
		cQuery := "SELECT TAF2.R_E_C_N_O_ "
	EndIf

Else
	cQuery += "SELECT TAFTPREG, TAFKEY, TAFSTATUS, TAFFIL "
EndIf

cQuery += "FROM " + cAlias + " TAF2 "

If lExecUpd
	cQuery += "WHERE TAF2.TAFSTATUS " + Iif( lProc, "", "NOT" ) + " IN ( " + cStsReady + ", '8' ) "
Else
	cQuery += "WHERE ( TAF2.TAFSTATUS = '6' OR TAF2.TAFSTATUS = '7' OR TAF2.TAFSTATUS = '8' OR TAF2.TAFSTATUS = '9' ) "
EndIf

// Validação não sera efetuada na chamada do job 0
If lVldCompl
	cQuery += "AND TAF2.TAFFIL IN ( " + cCodFil + " ) " //Busca o Codigo 08 pois caso tenha sido cadastrado o complemento de empresa no TAF informacao pode ser integrada.
Endif

If nTpProc == 1
	cQuery += " AND TAF2.TAFCODMSG IN ( '1', '2', '3' ) "
ElseIf nTpProc == 2
	cQuery += " AND TAF2.TAFCODMSG IN ('2') "
EndIf

cQuery += "AND TAF2.D_E_L_E_T_ = ' ' "

If cBanco == "ORACLE"
	cQuery += " AND ROWNUM <= " + cTopSelec
ElseIf cBanco == "DB2"
	cQuery += "FETCH FIRST " + cTopSelec + " ROWS ONLY "
Elseif cBanco $ "POSTGRES"
	cQuery += " LIMIT " + cTopSelec + " "
Endif

Return( cQuery )

//-------------------------------------------------------------------
/*/{Protheus.doc} xTafSliceF
Funcao para selecionar os arquivos que serao integrados

@param

@author Daniel Magalhaes

@since 18/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xTafSliceF( cDirFile, cExtFile, nTopFiles, cIDThread )

Local aDirFile := {}
Local aFileDel := {}
Local cDirProc := ""
Local cFilName := ""
Local nFileAdd := 0
Local nDel     := 0
Local nFor     := 0
Local lRet     := .F.

Default cDirFile := GetMv("MV_DIMPTAF",,"\xml")
Default cExtFile := "xml"
Default cIDThread:= xTAFSemaphore()+xTAFIDThread(1)

//Verifica a presenca do caracter "\" no final do path
cDirFile := AllTrim(cDirFile)
cDirFile += IIf( Right(cDirFile,1) != "\", "\", "" )

//Gera a lista de arquivos na pasta de origem
aDirFile := Directory( cDirFile + "*." + cExtFile )

//Define o caminho da pasta de trabalho
cDirProc := cDirFile + "TAFAINTEG_"
cDirProc += StrZero( Year( Date() ) ,4 ) + "-"
cDirProc += StrZero( Month( Date() ) ,2 ) + "-"
cDirProc += StrZero( Day( Date() ) ,2 ) + "_"
cDirProc += StrTran( Time(), ":", "-" ) + "_"
cDirProc += "TR" + AllTrim(cIDThread) + "\"

//Verifica a criacao da pasta de trabalho
lRet     := ( MakeDir( cDirProc ) == 0 )

//Inicia a separacao dos arquivos
If lRet

	For nFor := 1 To Len(aDirFile)

		//Recupera o nome do arquivo
		cFilName := aDirFile[nFor][1]

		//Efetua a copia
		__CopyFile( cDirFile + cFilName, cDirProc + cFilName )

		//Verifica se o arquivo foi gravado na pasta de trabalho
		If File( cDirProc + cFilName )

			nFileAdd++
			FErase( cDirFile + cFilName )

		EndIf

		If nFileAdd == nTopFiles
			Exit
		EndIf

	Next nFor
EndIf

//Verifica se foram copiados arquivos para a pasta de trabalho
If nFileAdd == 0

	//Se nao houver arquivos para processamento, remove a pasta de trabalho
	DirRemove( cDirProc )

	//Retorna branco, indicando que nao existe a pasta
	cDirProc := ""

EndIf

Return cDirProc

//-------------------------------------------------------------------
/*/{Protheus.doc} xTafBark

Funcao

@param

@author Demetrio Fontes De Los Rios

@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xTafBark(cSemaphore, cFunction, cEmp, cFil)

Local 	uParm01, uParm02,uParm03, uParm04, uParm05, uParm06, uParm07,  uParm08, uParm09,;
	  		uParm10, uParm11, uParm12, uParm13, uParm14, uParm15, uParm16, uParm17

Local nTimeOut := 	0

// Prepara/Abre Ambiente
RpcSetType(3)
RpcSetEnv(cEmp,cFil)

nTimeOut := 	10000 //SuperGetMv("MV_",,190000000) // Parametro que define TimeOut da Bark -> DEFAULT 190000000 = 52HORAS

// ---------------------------------
// LISTEN - AGUARDANDO COMANDO GO
While !KillApp()


	If IPCWaitEx( cSemaphore, nTimeOut , 	@uParm01,;
					   							@uParm02,;
										  		@uParm03,;
												@uParm04,;
												@uParm05,;
												@uParm06,;
												@uParm07,;
												@uParm08,;
												@uParm09,;
												@uParm10,;
												@uParm11,;
												@uParm12 )

		// -------------------------------------------
		// Comando EXIT
		If ValType(uParm1) == "C" .And. uParm1 == "_E_X_I_T_"
			Exit
		EndIF

		// ----------------------
		// Função a ser executada
		&cFunction.(		uParm01,;
							uParm02,;
							uParm03,;
							uParm04,;
							uParm05,;
							uParm06,;
							uParm07,;
							uParm08,;
							uParm09,;
							uParm10,;
							uParm11,;
							uParm12 )
	Else
		// --------------------
		// Abandona por TimeOut
		xTAFMsgJob("_E_X_I_T_!!! -> " + Time() )
	  	Exit
	EndIf
End

Return  Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} xTAFFunLay

Funcao
@param
@author Demetrio Fontes De Los Rios

@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xTAFFunLay(cLayout,nOpc,cTagEvt)

Local cFunction := ""
Local cLayValid := "1000|1005|1010|1020|1030|1035|1040|1050|1060|1070|1080" +;
				     "1100|1200|1202|1207|1210|1220|1250|1260|1270|1280|1300|1310|1320|1330|1340|1360|1370|1380|1390|1299|1400|1800|1298|" +;	//Layouts mensais
				     "2190|2200|2205|2206|2220|2230|2250|2210|2280|2298|2299|2399|2300|2306|2320|2325|2330|2340|2345|2241|" +; 				   //Layouts Eventuais
				     "2240|2365|2400|2405|2420|2440|2600|2620|2399|2800|2820|3000|4000|5001|5002|5011|5012|1295|2260"

Local aFuncXLay := { {"TAF050Grv","TAF050Vld", "TAF050Xml","C1E"} ,;	// 01 - 1000
						{"TAF253Grv","TAF253Vld", "TAF253Xml","C92"} ,; 	// 02 - 1005
						{"TAF232Grv","TAF232Vld", "TAF232Xml","C8R"} ,; 	// 03 - 1010
						{"TAF246Grv","TAF246Vld", "TAF246Xml","C99"} ,; 	// 04 - 1020
						{"TAF235Grv","TAF235Vld", "TAF235Xml","C8V"} ,; 	// 05 - 1030
						{"TAF236Grv","TAF236Vld", "TAF236Xml","C8X"} ,; 	// 06 - 1040
						{"TAF238Grv","TAF238Vld", "TAF238Xml","C90"} ,; 	// 07 - 1050
						{"TAF389Grv","TAF389Vld", "TAF389Xml","T04"} ,; 	// 08 - 1060
						{"TAF051Grv","TAF051Vld", "TAF051Xml","C1G"} ,; 	// 09 - 1070
						{"TAF248Grv","TAF248Vld", "TAF248Xml","C8W"} ,; 	// 10 - 1080
						{"TAF249Grv","TAF249Vld", "TAF249Xml","C8Y"} ,; 	// 11 - 1100
						{"TAF250Grv","TAF250Vld", "TAF250Xml","C91"} ,; 	// 12 - 1200
						{"TAF413Grv","TAF413Vld", "TAF413Xml","C91"} ,; 	// 13 - 1202
						{"TAF412Grv","TAF412Vld", "TAF412Xml","T3Z"} ,; 	// 14 - 1300
						{"TAF271Grv","TAF271Vld", "TAF271Xml","CMN"} ,; 	// 15 - 1310
						{"TAF288Grv","TAF288Vld", "TAF288Xml","CMN"} ,; 	// 16 - 1320
						{"TAF289Grv","TAF289Vld", "TAF289Xml","CMN"} ,; 	// 17 - 1330
						{"TAF290Grv","TAF290Vld", "TAF290Xml","CMN"} ,; 	// 18 - 1340
						{"TAF272Grv","TAF272Vld", "TAF272Xml","CMR"} ,; 	// 19 - 1250
						{"TAF252Grv","TAF252Vld", "TAF252Xml","C8Q"} ,; 	// 20 - 1360
						{"TAF255Grv","TAF255Vld", "TAF255Xml","C9B"} ,; 	// 21 - 1370
						{"TAF239Grv","TAF239Vld", "TAF239Xml","CRR"} ,; 	// 22 - 1380
						{"TAF292Grv","TAF292Vld", "TAF292Xml","CRV"} ,; 	// 23 - 1390
						{"TAF303Grv","TAF303Vld", "TAF303Xml","CUO"} ,; 	// 24 - 1299
						{"TAF274Grv","TAF274Vld", "TAF274Xml","CMX"} ,; 	// 25 - 1400
						{"TAF298Grv","TAF298Vld", "TAF298Xml","CRS"} ,; 	// 26 - 1800
						{"TAF403Grv","TAF403Vld", "TAF403Xml","T3A"} ,; 	// 27 - 2190
						{"TAF278Grv","TAF278Vld", "TAF278Xml","C9V"} ,; 	// 28 - 2200
						{"TAF276Grv","TAF276Vld", "TAF276Xml","T1V"} ,; 	// 29 - 2206
						{"TAF258Grv","TAF258Vld", "TAF258Xml","C8B"} ,; 	// 30 - 2220
						{"TAF261Grv","TAF261Vld", "TAF261Xml","CM6"} ,; 	// 31 - 2230
						{"TAF263Grv","TAF263Vld", "TAF263Xml","CM8"} ,; 	// 32 - 2250
						{"TAF257Grv","TAF257Vld", "TAF257Xml","CM0"} ,; 	// 33 - 2210
						{"TAF258Grv","TAF258Vld", "TAF258Xml","C8B"} ,; 	// 34 - 2280
						{"TAF279Grv","TAF279Vld", "TAF279Xml","C9V"} ,; 	// 35 - 2300
						{"TAF261Grv","TAF261Vld", "TAF261Xml","CM6"} ,; 	// 36 - 2320
						{"TAF281Grv","TAF281Vld", "TAF281Xml","CRE"} ,; 	// 37 - 2325
						{"TAF291Grv","TAF291Vld", "TAF291Xml","CRF"} ,; 	// 38 - 2330
						{"TAF260Grv","TAF260Vld", "TAF260Xml","CM5"} ,; 	// 39 - 2340
						{"TAF287Grv","TAF287Vld", "TAF287Xml","CRH"} ,; 	// 40 - 2345
						{"TAF264Grv","TAF264Vld", "TAF264Xml","CM9"} ,; 	// 41 - 2240
						{"TAF282Grv","TAF282Vld", "TAF282Xml","CRI"} ,; 	// 42 - 2365
						{"TAF469Grv","TAF469Vld", "TAF469Xml","T5T"} ,;	// 43 - 2400
						{"TAF286Grv","TAF286Vld", "TAF286Xml","CRG"} ,; 	// 44 - 2405
						{"TAF268Grv","TAF268Vld", "TAF268Xml","CRK"} ,; 	// 45 - 2420
						{"TAF265Grv","TAF265Vld", "TAF265Xml","CMC"} ,; 	// 46 - 2440
						{"TAF279Grv","TAF279Vld", "TAF279Xml","C9V"} ,; 	// 47 - 2600
						{"TAF277Grv","TAF277Vld", "TAF277Xml","CRC"} ,; 	// 48 - 2620
						{"TAF280Grv","TAF280Vld", "TAF280Xml","T92"} ,; 	// 49 - 2399
						{"TAF266Grv","TAF266Vld", "TAF266Xml","CMD"} ,; 	// 50 - 2800
						{"TAF267Grv","TAF267Vld", "TAF267Xml","CMF"} ,; 	// 51 - 2298
						{"TAF269Grv","TAF269Vld", "TAF269Xml","CMJ"} ,; 	// 52 - 3000
						{"TAF410Grv","TAF410Vld", "TAF410Xml","T3V"} ,; 	// 53 - 1280
						{"TAF415Grv","TAF415Vld", "TAF415Xml","T1R"} ,; 	// 54 - 4000
						{"TAF411Grv","TAF411Vld", "TAF411Xml","T3W"} ,; 	// 55 - 1220
						{"TAF416Grv","TAF416Vld", "TAF416Xml","T1S"} ,;	// 56 - 1298
						{"TAF266Grv","TAF266Vld", "TAF266Xml","CMD"} ,; 	// 57 - 2299
						{"TAF414Grv","TAF414Vld", "TAF414Xml","T1M"} ,; 	// 58 - 1260
						{"TAF408Grv","TAF408Vld", "TAF408Xml","T2A"} ,;	// 59 - 1270
						{"TAF407Grv","TAF407Vld", "TAF407Xml","T3P"} ,;	// 60 - 1210
						{"TAF275Grv","TAF275Vld", "TAF275Xml","T1U"} ,;	// 61 - 2205
						{"TAF277Grv","TAF277Vld", "TAF277Xml","T0F"} ,; 	// 62 - 2306
						{"TAF404Grv","TAF404Vld", "TAF404Xml","T3B"} ,;	// 63 - 2241
						{"TAF467Grv","TAF467Vld", "TAF467Xml","T5K"} ,;	// 64 - 1035
						{"TAF470Grv","TAF470Vld", "TAF470Xml","T62"} ,; 	// 65 - 1207
						{"TAF426Grv",""         , "TAF426Xml","T0G"} ,;	// 66 - 5012
						{"TAF423Grv",""         , "TAF423Xml","T2M"} ,; 	// 67 - 5001
						{"TAF422Grv",""         , "TAF422Xml","T2G"} ,;	// 68 - 5002
						{"TAF425Grv",""         , "TAF425Xml","T2V"} ,;	// 69 - 5011
						{"TAF477Grv","TAF477Vld", "TAF477Xml","T72"} ,;	// 70 - 1295
						{"TAF484Grv","TAF484Vld", "TAF484Xml","T87"} }	// 71 - 2260
												

Default nOpc := 1 	// Default opcao de integracao


// Verifica se Layout é valido.
If cLayout$cLayValid
	// Utilizando Case com posicoes fixas definidas para evitar aScan
	Do Case
		Case cLayout$"1000"
			cFunction 	:= aFuncXLay[nS1000,nOpc]
			cTagEvt		:= "/evtInfoEmpregador/infoEmpregador"
		Case cLayout$"1005"
			cFunction 	:= aFuncXLay[nS1005,nOpc]
			cTagEvt		:= "/evtTabEstab/infoEstab"
		Case cLayout$"1010"
			cFunction := aFuncXLay[nS1010,nOpc]
			cTagEvt		:= "/evtTabRubrica/infoRubrica"
		Case cLayout$"1020"
			cFunction := aFuncXLay[nS1020,nOpc]
			cTagEvt		:= "/evtTabLotacao/infoLotacao"
		Case cLayout$"1030"
			cFunction := aFuncXLay[nS1030,nOpc]
			cTagEvt		:= "/evtTabCargo/infoCargo"
		Case cLayout$"1035"
			cFunction := aFuncXLay[nS1035,nOpc]
			cTagEvt		:= "/evtTabCarreira/infoCarreira"
		Case cLayout$"1040"
			cFunction := aFuncXLay[nS1040,nOpc]
			cTagEvt		:= "/evtTabFuncao/infoFuncao"
		Case cLayout$"1050"
			cFunction := aFuncXLay[nS1050,nOpc]
			cTagEvt		:= "/evtTabHorTur/infoHorContratual"
		Case cLayout$"1060"
			cFunction := aFuncXLay[nS1060,nOpc]
			cTagEvt		:= "/evtTabAmbiente/infoAmbiente"
		Case cLayout$"1070"
			cFunction := aFuncXLay[nS1070,nOpc]
			cTagEvt		:= "/evtTabProcesso/infoProcesso"
		Case cLayout$"1080"
			cFunction := aFuncXLay[nS1080,nOpc]
			cTagEvt		:= "/evtTabOperPort/infoOperPortuario"
		Case cLayout$"1100"
			cFunction := aFuncXLay[nS1100,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1200"
			cFunction := aFuncXLay[nS1200,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1202"
			cFunction := aFuncXLay[nS1202,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1207"
			cFunction := aFuncXLay[nS1207,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1260"
			cFunction := aFuncXLay[nS1260,nOpc]
			cTagEvt		:= "/evtComProd/infoComProd"
		Case cLayout$"1270"
			cFunction := aFuncXLay[nS1270,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1300"
			cFunction := aFuncXLay[nS1300,nOpc]
			cTagEvt		:= "/evtContrSindPatr"
		Case cLayout$"1310"
			cFunction := aFuncXLay[nS1310,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1320"
			cFunction := aFuncXLay[nS1320,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1330"
			cFunction := aFuncXLay[nS1330,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1340"
			cFunction := aFuncXLay[nS1340,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1250"
			cFunction := aFuncXLay[nS1250,nOpc]
			cTagEvt		:= "/evtAqProd/infoAquisProd/ideEstabAdquir"
		Case cLayout$"1360"
			cFunction := aFuncXLay[nS1360,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1370"
			cFunction := aFuncXLay[nS1370,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1380"
			cFunction := aFuncXLay[nS1380,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1390"
			cFunction := aFuncXLay[nS1390,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1299"
			cFunction := aFuncXLay[nS1299,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1400"
			cFunction := aFuncXLay[nS1400,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1800"
			cFunction := aFuncXLay[nS1800,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2190"
			cFunction := aFuncXLay[nS2190,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2200"
			cFunction := aFuncXLay[nS2200,nOpc]
			cTagEvt		:= "/evtAdmissao"
		Case cLayout$"2205"
			cFunction := aFuncXLay[nS2205,nOpc]
			cTagEvt		:= "/evtAltCadastral"
		Case cLayout$"2206"
			cFunction := aFuncXLay[nS2206,nOpc]
			cTagEvt		:= "/evtAltContratual"
		Case cLayout$"2220"
			cFunction := aFuncXLay[nS2220,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2230"
			cFunction := aFuncXLay[nS2230,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2250"
			cFunction := aFuncXLay[nS2250,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2210"
			cFunction := aFuncXLay[nS2210,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2280"
			cFunction := aFuncXLay[nS2280,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2300"
			cFunction := aFuncXLay[nS2300,nOpc]
			cTagEvt		:= "/evtTSVInicio"
		Case cLayout$"2306"
			cFunction := aFuncXLay[nS2306,nOpc]
			cTagEvt		:= "/evtTSVAltContr"
		Case cLayout$"2320"
			cFunction := aFuncXLay[nS2320,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2325"
			cFunction := aFuncXLay[nS2325,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2330"
			cFunction := aFuncXLay[nS2330,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2340"
			cFunction := aFuncXLay[nS2340,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2345"
			cFunction := aFuncXLay[nS2345,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2240"
			cFunction := aFuncXLay[nS2240,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2365"
			cFunction := aFuncXLay[nS2365,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2400"
			cFunction := aFuncXLay[nS2400,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2405"
			cFunction := aFuncXLay[nS2405,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2420"
			cFunction := aFuncXLay[nS2420,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2440"
			cFunction := aFuncXLay[nS2440,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2600"
			cFunction := aFuncXLay[nS2600,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2620"
			cFunction := aFuncXLay[nS2620,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2399"
			cFunction := aFuncXLay[nS2399,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2299"
			cFunction := aFuncXLay[nS2299,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2298"
			cFunction := aFuncXLay[nS2298,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"3000"
			cFunction := aFuncXLay[nS3000,nOpc]
			cTagEvt		:= "/evtExclusao"
		Case cLayout$"1280"
			cFunction := aFuncXLay[nS1280,nOpc]
			cTagEvt		:= "/evtInfoComplPer"
		Case cLayout$"4000"
			cFunction := aFuncXLay[nS4000,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1220"
			cFunction := aFuncXLay[nS1220,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1298"
			cFunction := aFuncXLay[nS1298,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"1210"
			cFunction := aFuncXLay[nS1210,nOpc]
			cTagEvt		:= "/evtPgtos/ideBenef"
		Case cLayout$"2205"
			cFunction := aFuncXLay[nS2205,nOpc]
			cTagEvt		:= "/evtAltCadastral"
		Case cLayout$"2306"
			cFunction := aFuncXLay[nS2306,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2241"
			cFunction 	:= aFuncXLay[nS2241,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"5012"
			cFunction 	:= aFuncXLay[nS5012,nOpc]
			cTagEvt		:= "/evtIrrf"
		Case cLayout$"5001"
			cFunction 	:= aFuncXLay[nS5001,nOpc]
			cTagEvt		:= "/evtBasesTrab"
		Case cLayout$"5002"
			cFunction 	:= aFuncXLay[nS5002,nOpc]
			cTagEvt		:= "/evtIrrfBenef"
		Case cLayout$"5011"
			cFunction 	:= aFuncXLay[nS5011,nOpc]
			cTagEvt		:= "/evtCS"
		Case cLayout$"1295"
			cFunction 	:= aFuncXLay[nS1295,nOpc]
			cTagEvt		:= "/evtTotConting"
		Case cLayout$"2260"
			cFunction 	:= aFuncXLay[nS2260,nOpc]
			cTagEvt		:= "/evtConvInterm"
			
	End Case
EndIf

Return cFunction

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFExisTag

Retorna o conteudo da TAG informada

@param
cTag - TAG a ser verificada

@author Rodrigo Aguilar

@since 16/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFExisTag( cTag )

Local cRet := ""

If !Empty( cTag )
	If oDados:XPathHasNode( cTag  )
		cRet := oDados:XPathGetNodeValue( cTag )
	EndIf
EndIf

Return ( cRet )


//-------------------------------------------------------------------
/*/{Protheus.doc} TafVldPer
Faz uma busca na tabela para posicionar o regisro no periodo
de acordo com as datas iniciais e finais informadas, caso a data seja
vazia eh adotada a database para o processamento

@param
cAlias - Alias da Tabela
cChave - Chave de Busca

aChave - Array com a chave dos registros
aDatas - Array com a data de vigencia do codigo

@author Rodrigo Aguilar

@since 24/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TafVldPer(cAlias, cChave, aChave, aDatas)

Local cNameCmp	:= ''
Local lRet		:= .F.
Local nTamMax	:= 3
Local aArea		:= (cAlias)->(GetArea())
Local cDtIni	:= ""
Local cDtFim	:= ""

//Define o nome dos campos referentes aos codigos
Do Case
	Case cAlias == 'C8R'
		cNameCmp := 'C8R_CODRUB'

	Case cAlias == 'C99'
		cNameCmp := 'C99_CODIGO'

	Case cAlias == 'C8V'
		cNameCmp := 'C8V_CODIGO'

	Case cAlias == 'C8X'
		cNameCmp := 'C8X_CODIGO'

	Case cAlias == 'C90'
		cNameCmp := 'C90_CODIGO'

	Case cAlias == 'C92'
		cNameCmp := 'C92_TPINSC + C92_NRINSC'
		nTamMax  := 4

	Case cAlias == 'C1G'
		cNameCmp := 'C1G_TPPROC + C1G_NUMPRO'
		nTamMax  := 4

	Case cAlias == 'C8W'
		cNameCmp := 'C8W_CNPJOP'

	Case cAlias == 'T04'
		cNameCmp := 'T04_CODIGO'
End Case

//Chave Completa ( Codigo + Data Inicial + Data Final )
If Len(aChave) == nTamMax
	cNameCmp  += (" + " + cAlias + "_DTINI + " + cAlias + "_DTFIN ")
//Chave composta por codigo + Data Inicial
ElseIf Len(aChave) == (nTamMax - 1)
	cNameCmp  += (" + " + cAlias + "_DTINI ")
EndIf

While (cAlias)->( !Eof() ) .And.;
		cChave == (cAlias)->&( cNameCmp ) .And.;
		(cAlias)->&( cAlias + '_ATIVO' ) == '1'

	cDtIni := xFunDtPer((cAlias)->&(cAlias + '_DTINI'))
	cDtFim := xFunDtPer((cAlias)->&(cAlias + '_DTFIN'), .T.)

	//Verifica se existe periodo em aberto para a data inicial e final informadas
	If  cDtIni <= aDatas[1] .And. (Empty(cDtFim) .Or. cDtFim >= aDatas[1])

		lRet := .T.
		Exit
	EndIf

	(cAlias)->(DbSkip())
EndDo

//Caso nao encontre o periodo para a data inicial e final eu volto a Area para
//que o regisro encontrado primeiramente no seek da funcao chamadora seja
//alterado
If !lRet
	RestArea(aArea)
	lRet := .T.
EndIf

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} xTafMemo
Funcao que converte os caracteres com acento de um MEMO
para a correta vizualizacao no XML

@parametros

cString - String a ser convertida

@author Fabio V. Santana
@since 24/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xTafMemo(cString)

Local cRet := ''
Local nI , nT := len(cString)
Local cChar

For nI := 1 to nT
	cChar := substr(cString,nI,1)

	If ASC(cChar) < 32 .Or. ASC(cChar) > 127
		cRet += '&#x'+xTafToHex(cChar)+';'
	Else
		cRet += cChar
	Endif
Next

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} xTafToHex
Funcao que converte o caractere HEXADECIMAL

@parametros
cString - String a ser convertida

@author Fabio V. Santana
@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xTafToHex(cChar)

Local hx := '0123456789ABCDEF'
Local n1,n2,nI
Local xRet := ''

For nI := 1 to len(cChar)

	nS := asc(substr(cChar,nI,1))
	n1 := Int(nS/16)
	n2 := nS-(n1*16)

	xRet += substr(hx,n1+1,1) + substr(hx,n2+1,1)
Next

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFGetData

Transforma a data no formato AAAA-MM-DD para o formato indicado no
 parametro cFormato

@param
cData - Data a ser transformada
cFormato - Formato no qual a data deve ser retornada
cSep - Indica o separador que deve ser utilizado no retorno

@author Anderson Costa

@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFGetData( cData, cFormato, cSep )

Local cRet := ""
Local cDia := ""
Local cMes := ""
Local cAno := ""

Default cFormato := "DDMMAAAA"
Default cSep := ""

If !Empty( cData )
	cData := StrTran(cData,"-","") //Garante que a data que vem do XML nao possua separadores

	cDia := Substr(cData,7,2)
	cMes := Substr(cData,5,2)
	cAno := Substr(cData,1,4)

	If cFormato == "DDMMAAAA"
		cRet := cDia + AllTrim(cSep) + cMes + AllTrim(cSep) + cAno
	ElseIf cFormato == "AAAAMMDD"
		cRet := cAno + AllTrim(cSep) + cMes + AllTrim(cSep) + cDia
	EndIf
EndIf

Return ( cRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} xAltDates

Função para alterar as Datas Inicial e Final do registro corrente.


@param
cAlias    - Alias da Tabela
nOpc      - Opcao de Operacao escolhida pelo usuario
aDatas    - Array com a Data Inicial e Final do registro

aNewData  - Conteudo da tag novaValidade para operacoes da alteracao de eventos cadastrais
aChave    - Conteudo da chave enviada na integracao

@author Rodrigo Aguilar

@since 31/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xAltDates( cAlias, oModel, nOpc, aDatas, aNewData, lRegTrans )

Local dDataFin := MonthSub( dDataBase , 1 ) // Obtém data referente ao mês anterior
Local cDtFinAt := ""

// Inclusão normal
If nOpc == 3

	// --> Efetua os tratamentos de datas, caso seja recebido o valor vazio então converte para null para não gravar "000000".
	If Empty( DTOS(aDatas[1]) )
		aDatas[1] := Nil
	EndIf

	If Valtype(aDatas[2]) <> 'U' .And. Empty( DTOS(aDatas[2]) )
		aDatas[2] := Nil
	EndIf

	// Preenche a data inicial para o novo registro
	oModel:LoadValue('MODEL_' + cAlias, cAlias + '_DTINI', StrZero(Month(aDatas[1]), 2) + StrZero(Year(aDatas[1]), 4))

	// Preenche a data final para o novo registro
	If Valtype(aDatas[2]) <> 'U'
		oModel:LoadValue('MODEL_' + cAlias, cAlias + '_DTFIN', StrZero(Month(aDatas[2]), 2) + StrZero(Year(aDatas[2]), 4))
	EndIf

// Alteração direta
ElseIf nOpc == 4

	// --> Efetua os tratamentos de datas, caso seja recebido o valor vazio então converte para null para não gravar "000000".
	If Len(aNewData) > 0
		If Valtype(aNewData[1]) <> 'U' .And. Empty( aNewData[1] )
			aNewData[1] := Nil
		EndIf
		
		If Len( aNewData ) >= 2
			If Valtype(aNewData[2]) <> 'U' .And. Empty( aNewData[2] )
				aNewData[2] := Nil
			EndIf
		EndIf
	EndIf

	RecLock( cAlias, .F. )

	// Preenche a data inicial para o novo registro
	If Len(aNewData) > 0 .And. Valtype(aNewData[1]) <> 'U'
		(cAlias)->&(cAlias + '_DTINI') := aNewData[1]
	EndIf

	// Preenche a data final para o novo registro
	If Len(aNewData) > 1 .And. Valtype(aNewData[2]) <> 'U'
		(cAlias)->&(cAlias + '_DTFIN') := aNewData[2]
	EndIf

	(cAlias)->(MsUnlock())

ElseIf lRegTrans
	// Alteração de registro transmitido
	If nOpc == 6
		// Se a data final do registro corrente está vazia,
		// preenche com o Mês/Ano anterior à data atual
		// Lógica abaixo foi desabilitada de acordo com layout do eSocial 2.2 //
		/*If Empty((cAlias)->&( cAlias + '_DTFIN' ))
			TafCloseTb("I",,,,aDatas[2],aNewData[1],aDatas[1],@cDtFinAt)
			(cAlias)->&( cAlias + '_DTFIN' ) := cDtFinAt
		EndIf*/

		// --> Efetua os tratamentos de datas, caso seja recebido o valor vazio então converte para null para não gravar "000000".
		If Len( aNewData ) >= 1
			If ValType( aNewData[1] ) <> "U" .and. Empty( aNewData[1] )
				aNewData[1] := Nil
			EndIf
		EndIf

		If Len( aNewData ) >= 2
			If ValType( aNewData[2] ) <> "U" .and. Empty( aNewData[2] )
				aNewData[2] := Nil
			EndIf
		EndIf

		If aNewData[1] == Nil .And. !Empty(aDatas[1])
			aNewData[1] := StrZero(Month(aDatas[1]), 2) + StrZero(Year(aDatas[1]), 4)
		EndIf

		If aNewData[2] == Nil .And. !Empty(aDatas[2])
			 aNewData[2] := StrZero(Month(aDatas[2]), 2) + StrZero(Year(aDatas[2]), 4)
		EndIf

		// Preenche a data inicial para o novo registro
		If Len( aNewData ) >= 1 .and. ValType( aNewData[1] ) <> "U"
			oModel:LoadValue('MODEL_' + cAlias, cAlias + '_DTINI', aNewData[1])
		EndIf

		// Preenche a data final para o novo registro
		If Len( aNewData ) >= 2 .and. ValType( aNewData[2] ) <> "U"
			oModel:LoadValue('MODEL_' + cAlias, cAlias + '_DTFIN', aNewData[2])
		EndIf

	// Exclusão de registro transmitido
	ElseIf nOpc == 7
		// Mantem as datas inicial e final originais no novo registro
		oModel:LoadValue( 'MODEL_' + cAlias, cAlias + '_DTINI', (cAlias)->&(cAlias + '_DTINI'))
		oModel:LoadValue( 'MODEL_' + cAlias, cAlias + '_DTFIN', (cAlias)->&(cAlias + '_DTFIN'))
	EndIf
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} xTafSplit

Facilitador para dividir um conteudo de arquivo XML em tamanhos
definidos de acordo com a necessidade.

@Param:
cInfo - Caminho a ser buscado informacao no arquivo XML
aTam  - Array com conteudo numerico, informando o tamanho
        de cada campo. Exemplo de Tag de Telefone:
			* Utilizando o seguinte caracter '011987654321'
			* aTam = {3,12}
			* Retorno sera um Array tamanho 2 com '011' e '987654321'

@Return:
aRet - Array com a quantidade de campos definidos pela quantidade
       de informacoes contidas em aTam. Seu conteudo sera definido
       pela divisao da informacao repassada em cInfo pelos tamanhos
       informados em aTam

@author Felipe C. Seolin
@since 09/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function xTafSplit( cInfo, aTam )

Local aRet := {}
Local nI   := 0
Local nIni := 1

Default cInfo := ""
Default aTam  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busco os valores contidos nas TAG´s do XML³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cInfo )
	If oDados:XPathHasNode( cInfo )
		cInfo := oDados:XPathGetNodeValue( cInfo )
	Else
		cInfo := ""
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se existem valores a serem processados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cInfo )
	For nI := 1 to Len( aTam )
		aAdd( aRet, SubStr( cInfo, nIni, aTam[nI] ) )
		nIni := aTam[nI] + 1
	Next nI
Else
	For nI := 1 to Len( aTam )
		aAdd( aRet, "" )
	Next nI
EndIf

Return( aRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} TafExtMat

Facilitador para dividir um conteudo de arquivo XML em tamanhos
definidos de acordo com a necessidade.

@Param:
cChave: String com a chave do registro na C9V
cMatTrab: Matricula do funcionário
nOpc: Variável que armazena a opção que será utilizada para o model (recebe 9 se matricula já em uso)
aIncons: Array de inconsistencias;

@author Leandro Prado
@since 14/07/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TafExtMat( cChave, cMatTrab, nOpc, aIncons )

Local aAreaCUP := ("CUP")->( GetArea() )
Local aAreaC9V := ("C9V")->( GetArea() )

("CUP")->(DBSetOrder(3))
("CUP")->( MsSeek( xFilial("CUP") + cMatTrab))
//Percorro toda a tabela CUP, onde são armazenadas informações sobre o vínculo.
While ( ("CUP")->(!Eof()) .And. AllTrim(("CUP")->CUP_MATRICULA) == AllTrim(cMatTrab) .And. nOpc <> 9)
	("C9V")->(DBSetOrder(2)) //Filial + ID + Ativo
	If ("C9V")->( MsSeek( xFilial("C9V") + ("CUP")->CUP_ID + "1"))
		//Percorro a tabela C9V onde são armazenadas informações sobre o funcionário.
		While ( ("C9V")->(!Eof()) .And. ("C9V")->C9V_ID == ("CUP")->CUP_ID .And. nOpc <> 9)
			//Se o CPF for diferente do que está sendo cadastrado, alerta que já existe
			//e retorna o nOpc como 9;
			If ( ("C9V")->C9V_CPF <> SubStr(cChave,1,11) )
				Aadd ( aIncons,"Matricula já informada para o funcionário: ID:" +;
						("C9V")->C9V_ID + CRLF + "Nome: " + AllTrim(("C9V")->C9V_NOME) ;
						+ " ;CPF: " + ("C9V")->C9V_CPF + " ;Matricula: " + cMatTrab)
				nOpc := 9
			EndIf
			("C9V")->(DBSkip())
		EndDo
	EndIf
	("CUP")->(DBSkip())
EndDo

RestArea( aAreaC9V )
RestArea( aAreaCUP )

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} TafRetFun

Rotina para retornar todos os eventos referentes ao trabalhador com ou sem vínculo.
Onde a função recebe o CPF e retorna um array de cinco posições com nome do evento, status,
evento (inclusão ou retificação), código da categoria do funcionário e matricula (se for um
funcionário com vínculo).

@Param:
cCPF: CPF do trabalhador com ou sem vínculo.

@Return:
aRet: Array com cinco posições:
	{1,: Nome do evento do funcionário ( S - XXXX )
	 2,: Status do evento - 0 = Válido;1 = Inválido;2 = Transmitido;3 = Transmitido c/ inconsistência;
	 			    4 = Transmitido válido; 9 = Em Processamento
	 3,: Evento - I = Inclusão; A = Retificação
	 4,: código da categoria do funcionário (referente a Tabela 1 do eSocial)
	 5}: Matricula, se trabalhador com vínculo.

@author Leandro Prado
@since 22/07/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TafRetFun( cCPF )
Local aRet := {}
Local aAreaCUP := ("CUP")->( GetArea() )
Local aAreaCUU := ("CUU")->( GetArea() )
Local aAreaC9V := ("C9V")->( GetArea() )
Local cMatric := ""
Local cCateg := ""
("C9V")->(DBSetOrder(3))
If ("C9V")->( MsSeek( xFilial("C9V") + cCPF + "1"))
//Percorro toda a tabela C9V, onde são armazenadas informações sobre o funcionário com ou sem vínculo.
	While ( ("C9V")->(!Eof()) .And. AllTrim(("C9V")->C9V_CPF) == AllTrim(cCPF))
		IF ("C9V")->C9V_ATIVO == "1" //Só retorna algo se for ativo;
			cMatric := ""
			cCateg := ""
			("CUP")->(DBSetOrder(1)) //Filial + ID + Versao ( + Matricula )
			If ("CUP")->( MsSeek( xFilial("CUP") + ("C9V")->C9V_ID + ("C9V")->C9V_VERSAO))
				cMatric := ("CUP")->CUP_MATRIC
				cCateg := Posicione("C87",1,xFilial("C87") + ("CUP")->(CUP_CODCAT),"C87_CODIGO")
			Else
				//Se não encontrou a matricula, significa que é sem vínculo. Então busca a categoria na CUU.
				If !TAFColumnPos( "C9V_DTINIV" )
					
					("CUU")->(DBSetOrder(1)) //Filial + ID + Versao
					If ("CUU")->( MsSeek( xFilial("CUU") + ("C9V")->C9V_ID + ("C9V")->C9V_VERSAO))
						If !Empty(("CUU")->(CUU_CATAV))
							cCateg := Posicione("C87",1,xFilial("C87") + ("CUU")->(CUU_CATAV),"C87_CODIGO")
						ElseIf !Empty(("CUU")->(CUU_CATCI))
							cCateg := Posicione("C87",1,xFilial("C87") + ("CUU")->(CUU_CATCI),"C87_CODIGO")
						ElseIf !Empty(("CUU")->(CUU_CATSP))
							cCateg := Posicione("C87",1,xFilial("C87") + ("CUU")->(CUU_CATSP),"C87_CODIGO")
						ElseIf !Empty(("CUU")->(CUU_CATDS))
							cCateg := Posicione("C87",1,xFilial("C87") + ("CUU")->(CUU_CATDS),"C87_CODIGO")
						ElseIf !Empty(("CUU")->(CUU_CATODS))
							cCateg := Posicione("C87",1,xFilial("C87") + ("CUU")->(CUU_CATODS),"C87_CODIGO")
						ElseIf !Empty(("CUU")->(CUU_CATES))
							cCateg := Posicione("C87",1,xFilial("C87") + ("CUU")->(CUU_CATES),"C87_CODIGO")
						EndIf
					EndIf
					
				Else
					cCateg := C9V->C9V_CATCI
				EndIf
			EndIf

			//Adiciono ao array de retorno as informações sobre o funcionário
			aAdd(aRet, { C9V->C9V_NOMEVE, C9V->C9V_STATUS, C9V->C9V_EVENTO, cCateg, cMatric, C9V->C9V_ID, C9V->C9V_VERSAO }  )
		EndIf
		("C9V")->(DBSkip())
	EndDo
EndIf
RestArea( aAreaC9V )
RestArea( aAreaCUU )
RestArea( aAreaCUP )

Return aRet



// LIXO
Function FTAFVariaveis()
	PRIVATE  Z1_LAYOUT := 01
	PRIVATE  Z1_DESC   := 02
	PRIVATE  Z1_ADAPT   :=03
	PRIVATE  Z1_TABLE   :=04
	PRIVATE  Z1_DESTAB  :=05
	PRIVATE  Z1_ORDER   :=06
	PRIVATE  Z1_MVCOPT  :=07
	PRIVATE  Z1_MVCMET  :=08
	PRIVATE  Z1_CHANELS :=09

	PRIVATE  Z2_CHANEL  :=01
	PRIVATE  Z2_SUPER   :=02
	PRIVATE  Z3_RELAC   :=03
	PRIVATE  Z3_DESC    :=04
	PRIVATE  Z3_IDOUT   :=05
	PRIVATE  Z3_OCCURS := 06
	PRIVATE  Z3_FIELDS  :=07

	PRIVATE  Z4_SEQ     :=01
	PRIVATE  Z4_FIELD   :=02
	PRIVATE  Z4_DESC    :=03
	PRIVATE  Z4_TYPFLD :=04
	PRIVATE  Z4_SOURCE  :=05
	PRIVATE  Z4_EXEC   := 06

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} xTAFCmpUnq


@author Demetrio Fontes De Los Rios
@since 20/08/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function xTAFCmpUnq( aCmpUnq , aAliasUnq , cCampo, nSixInd )

Local nPos			:= 0
Local cChvUniq 	:= ""
Local cSX2Alias 	:= "SX2"
Local lRet			:= .F.
Local cExcecao		:= ""

Default nSixInd	:= 0

cExcecao	:=	"|C35_MODBC|C2F_CODSER|C35_CST|C2F_CST|CH5_CODCUS|CAD_CODCUS|CAF_CODCUS|CEQ_CODCUS|CHT_CODCUS|CET_CTACP|T19_CODPAR|C2T_CODAJU|C2T_CODAJ1"
cExcecao	+=	"|C1F_VALIDA|C4U_SERIE|C6Z_CODCTA|C3N_NRPROC|CHB_NUMARQ|LEH_NRPROC|LEH_DOCARR|LEQ_SUBSER|C5B_CODPAR|C23_NDRAW|C26_SUBSER"
cExcecao	+=	"|C3A_DESPAC|C32_CCLASS|C2V_SUBSER|C2V_CODITE|C2U_NRPROC|C78_ALQICM|C2T_IDSUBI|CHB_CODCUS|C2T_IDTMOT|C2K_IDTMOT|C5T_MODBC"
cExcecao	+=	"|C2D_IDSUBI|C48_ALQQTD|C3K_IDTMOT|C4A_NUMDOC|CA9_DETBCC|CA9_CODCTA|C48_ALQQTD|C5G_CDPAR|C5G_SER|C5G_SUBSER|C5G_NUMDOC|T60_SUBSER|C2Z_NRPROC|C3K_IDSUBI|LEY_CODPAR|"
cExcecao	+=  "|T86_CODPAR|T86_CODAJU|T86_SERDOC|T86_SUBSER|T86_CODITE|C7C_CTA|C7D_CTA|C20_CODPAR"
// ********************** Campos que não devem ser utilizados na exceção **********************
//
// C25_IDENTI: Este campo era utilizado como exceção mas deixou de ser pois, apesar de não ser
//	obrigatório, é o único campo da C25 ( com exceção dos outros campos que fazem relacionamento com o pai ).
//	Por este motivo sempre deve ser informado pelo extrator do ERP.
//
// ********************** ************ ************ ************ ************ **********************

Default aCmpUnq	:= {}
Default aAliasUnq	:= ""
Default cCampo	:= ""

// Para nao fazer o's campo's exceção
If !(cCampo$cExcecao)

	// Verifica se ja existe informação cacheada para a tabela a ser pesquisada.
	nPos := aScan( aCmpUnq ,{|x| x[1]==aAliasUnq }   )
	If nPos >0
		cChvUniq := aCmpUnq[nPos][2]
	Else
		If nSixInd == 0
			If (cSX2Alias)->(MsSeek(aAliasUnq))
				// Adiciona para array de cache da sessao
				cChvUniq := AllTrim((cSX2Alias)->X2_UNICO)
				aAdd(aCmpUnq,{aAliasUnq,cChvUniq})
			EndIf
		ElseIf nSixInd > 0 .And. X3Obrigat(cCampo)
			cChvUniq := (aAliasUnq)->(IndexKey(nSixInd))
		EndIf
	EndIf

EndIf

// Retorno, Trata se o campo faz parte da chave unica da tabela
lRet := (cCampo$cChvUniq)

Return lRet

// ==================================================================================
// **********************************************************************************

// 							FUNCOES DE INTEGRAÇÃO ONLINE - SIGATAF

// **********************************************************************************
// ==================================================================================

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFIntOnLn

Funcao de integracao onLine FisXTAF, chamada atraves do ERP

@param cLayInteg - Registro do layout TAF que sera integrado
@param nOpc - Operacao: Alteracao, Inclusao, Exclusao
@param cFil - Filial da integracao

@return lRet - Indica se a integracao foi realizada com sucesso

@author Alexandre Inacio Lemes

@since 15/03/2016

@version 3.0

/*/
//-------------------------------------------------------------------
Function TAFIntOnLn( cLayInteg , nOpc , cFil )

Local aDadosST2 	:= {}
Local aIncons		:= {}
Local aErrChav   	:= {}
Local aErrIntr	:= {}

Local cSeparador	:= "|"
Local cLine		:= ""
Local cPessoa 	:= ""
Local cEmpFil    	:= ""

Local cTpPessoa	:= ""
Local cCGC 		:= ""
Local cCPF			:= ""
Local cInscr		:= ""
Local cCodMun		:= ""
Local cSuframa	:= ""
Local cEndereco	:= ""
Local cUF 			:= ""
Local cFax			:= ""
Local cCodPart	:= ""
Local cAIF_TAB	:= ""
Local cSec			:= ""
Local nOrder		:= 0
Local cChv			:= ""
Local cAliasAIF	:= ""
Local cNumCpo		:= ""
Local cCodIss		:= ""
Local cProdCDN	:= ""

Local aReturn    	:= {}
Local aLayout    	:= {}
Local aLayDel    	:= {}

Local lRet 		:= .F.
Local lIntegT005	:= .F.
Local lRepetChv	:= .T.
Local cTextErro	:= ""
Local ni			:= 0

DEFAULT cLayInteg	:= ""
DEFAULT nOpc 		:= Iif(Altera,4,Iif(Inclui,3,Iif(Deleta,5,2)) )
DEFAULT cFil		:= cFilAnt

cEmpFil := ( cEmpAnt + cFil ) //( FWCodEmp() + cFil )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processos Referenciados                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cLayInteg $ "T001AB"

	aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro de Veiculos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cLayInteg $ "T001AC"

	aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Documentos de Arrecadacao                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cLayInteg $ "T001AE"

	aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Informacoes Complementares                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cLayInteg $ "T001AK"

	aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lancamento Fiscal do Documento                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cLayInteg $ "T001AL"

	aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro de Contabilistas                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cLayInteg $ "T002"

		aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Participante - Cliente / Fornecedor / Transportadora     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ElseIf cLayInteg $ "T003CLI|T003FOR|T003TRA"



	_cAlias := "A" + IIf("CLI"$cLayInteg,"1",Iif("FOR"$cLayInteg ,"2","4"))

	//--------------------------------------------------------------------------------
	// Coloca a frente C-para Cliente / F-para fornecedor / T-para Transportadora
	// conforme regra do extrator ExtFisxTAF
	cCodPart := SubStr(cLayInteg,5,1)
	// --------------------------------
	// Aplica o código
	cCodPart += AllTrim(&("M->"+_cAlias+"_COD"))
	IF _cAlias <> "A4"
		cCodPart += AllTrim(&("M->"+_cAlias+"_LOJA"))
	Endif

	// --------------------------------
	// Tipo de pessoa
	cPessoa := Iif("CLI"$cLayInteg,M->A1_PESSOA,Iif("FOR"$cLayInteg,M->A2_TIPO,""))

	// --------------------------------
	// Inscrição
	cInscr	:= AllTrim(Iif("CLI"$cLayInteg,M->A1_INSCR,Iif("FOR"$cLayInteg,M->A2_INSCR,M->A4_INSEST)))

	// --------------------------------
	// Tratamento CGC/CPF e Tipo de pessoa
	// Verificar qual o Tipo de Pessoa e CPF/CGC
	If (cLayInteg $ "T003CLI|T003FOR") .And. AllTrim(cPessoa) <> "X" //Se tipo X(Outros), deve verificar se eh CPF ou CNPJ
		If AllTrim(cPessoa) == "F"
			cCpf := &("M->"+_cAlias+"_CGC")	 // CPF
			cTpPessoa := "1"
		ElseIf AllTrim(cPessoa)== "J"
			cCgc := &("M->"+_cAlias+"_CGC")	// CGC
			cTpPessoa := "2"
		EndIf
	Else
		If Len(AllTrim(&("M->"+_cAlias+"_CGC"))) == 11
			cCpf := &("M->"+_cAlias+"_CGC") // CPF
			cTpPessoa := "1"
		ElseIf Len(AllTrim(&("M->"+_cAlias+"_CGC"))) == 14
			cCgc := &("M->"+_cAlias+"_CGC") // CGC
			cTpPessoa := "2"
		EndIf
	EndIf

	// --------------------------------
	// Endereco
	cEndereco := &("M->"+_cAlias+"_END")
	cUF 	  := &("M->"+_cAlias+"_EST")
	cFax	  := Iif("CLI"$cLayInteg,M->A1_FAX,Iif("FOR"$cLayInteg,M->A2_FAX,""))

	// --------------------------------
	// Cod. Municipio
	If cUF == "EX"
		cCodMun := "99999"
	Else
		cCodMun := &("M->"+_cAlias+"_COD_MUN")
	EndIf

	// --------------------------------
	// SUFRAMA
	cSuframa := IIf("CLI"$cLayInteg,M->A1_SUFRAMA,Iif("FOR"$cLayInteg ,"",M->A4_SUFRAMA))

	cLine := ""
	cLine :=  	cSeparador + Left(cLayInteg,4) 	+ cSeparador +;
	cCodPart									+ cSeparador +;	// 02 - CODIGO
	&("M->"+_cAlias+"_NOME")					+ cSeparador +;	// 03 - NOME
	&("M->"+_cAlias+"_CODPAIS")				+ cSeparador +; // 04 - COD PAIS
	cCgc										+ cSeparador +;	// 05 - CGC
	cCpf										+ cSeparador +; // 06 - CPF
	cInscr										+ cSeparador +;	// 07 - INSCR
	cCodMun									    + cSeparador +;	// 08 - CODMUN
	cSuframa									+ cSeparador +;	// 09 - SUFRAMA
	""						 					+ cSeparador +;	// 10 - TP LOGRADOURO
	FisGetEnd( cEndereco, cUF )[1]			    + cSeparador +;	// 11 - ENDEREÇO
	Iif( !Empty( FisGetEnd( cEndereco, cUF )[2] ), FisGetEnd( cEndereco, cUF )[3], "SN" )	+ cSeparador +;	// 12 - NUMERO
	&("M->"+_cAlias+"_COMPLEM")				    + cSeparador +;	// 13 - COMPLEMENTO
	""											+ cSeparador +;	// 14 - Tp Bairro
	&("M->"+_cAlias+"_BAIRRO")				    + cSeparador +;	// 15 - BAIRRO
	cUF											+ cSeparador +;	// 16 - UF
	&("M->"+_cAlias+"_CEP")					    + cSeparador +;	// 17 - CEP
	&("M->"+_cAlias+"_DDD")					    + cSeparador +;	// 18 - DDD
	&("M->"+_cAlias+"_TEL")					    + cSeparador +;	// 19 - FONE
	&("M->"+_cAlias+"_DDD")					    + cSeparador +;	// 20 - DDD
	cFax 										+ cSeparador +;	// 21 - FAX
	&("M->"+_cAlias+"_EMAIL")				    + cSeparador +;	// 22 - EMAIL
	dTos(dDataBase)							    + cSeparador +;	// 23 - DT INCLUSAO
	cTpPessoa									+ cSeparador + CRLF// 24 - TPPESSOA

	// ------------------------------------------------------------------
	// Verifico se houve alteração junto AIF para geração do T007AA
	nOrder    := IIF(_cAlias $ ("A1|A2"),1,3)
	cAliasAIF := "S"+_cAlias
	cAIF_TAB  := PADR(cAliasAIF,TAMSX3("AIF_TABELA")[1])

	cChv := xFilial("AIF") + xFilial(cAliasAIF) + cAliasAIF
	cChv += &("M->"+_cAlias+"_COD")
	If Alltrim(_cAlias) <> "A4"
		cChv += &("M->"+_cAlias+"_LOJA")
	Endif
	cLayInteg := SubSTR(cLayInteg,1,4)
	AIF->(dbSetOrder(nOrder))
	If AIF->(MsSeek(cChv))
		cSec := "01"
		// ----------------------------
		// T003AA
		cAliasDePa := IIF(_cAlias == "A4","SA4_AIF","SA1_AIF")
		While AIF->( !Eof() ) .And. lRepetChv
			cNumCpo:= FDeParaTAF(cAliasDePa, {AllTrim(AIF->AIF_CAMPO),AIF->AIF_CONTEU})
			If !Empty(cNumCpo)
				cSec := Soma1(cSec)
				cLine += cSeparador + cLayInteg + "AA"+ cSeparador +;
				DtoS(AIF->AIF_DATA)                 + cSeparador +;
				AIF->AIF_HORA + ":" + cSec 			 + cSeparador +;
				cNumCpo								 + cSeparador +;
				AIF->AIF_CONTEU       				 + cSeparador +CRLF
			Endif
			AIF->( DbSkip() )

			IF !( (Alltrim(_cAlias) <> "A4" .AND. cChv == AIF->(AIF_FILIAL+AIF_FILTAB+AIF_TABELA+AIF_CODIGO+AIF_LOJA )) .OR. ;
				(Alltrim(_cAlias) == "A4" .And. cChv == AIF->(AIF_FILIAL+AIF_FILTAB+AIF_TABELA+AIF_TRANSP)) )
				lRepetChv := .F. //Mudou a chave de relacionamento com o registro pai
			Endif

		EndDo
	EndIf

	aDadosST2 := FLine2Array(AllTrim(cLine),cLayInteg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Unidade de Medidas                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cLayInteg $ "T005"

	cLine := ""
	cLine :=  cSeparador + cLayInteg + cSeparador + ;
	FWFLDGET("AH_UNIMED") + cSeparador + ;
	FWFLDGET("AH_DESCPO") + cSeparador + CRLF

	aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Produto                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cLayInteg $ "T007"

	//---------------------------------------------------------------------------------------
		//Obtendo o codigo do ISS atraves do cadastro da tabela CDN. Este codigo deverah
		//estar conforme LC 116/03
		//Tratamento para considerar também mais de um Cod LST por Cod ISS, conforme a legislação
		//existe a possibilidade de ser n / n
		//---------------------------------------------------------------------------------------
		cCodIss  := SubStr ( M->B1_CODISS, 1, 5)
		cProdCDN := Alltrim( M->B1_COD )

		If CDN->( MsSeek( xFilial( "CDN" ) + PadR( cCodIss, 8) + cProdCDN ) )
			cCodIss := SubStr( CDN->CDN_CODLST, 1, 4 )

		Elseif CDN->( MsSeek( xFilial( "CDN" ) + PadR( cCodIss, 8 ) ) )
			cCodIss := SubStr( CDN->CDN_CODLST, 1, 4 )

		else
			cCodIss := ''
		EndIf
	cLine := ""
	cLine := cSeparador + cLayInteg 	+ cSeparador +;
	M->B1_COD 							+ cSeparador +;
	M->B1_DESC 						    + cSeparador +;
	M->B1_CODBAR 						+ cSeparador +;
	M->B1_UM 							+ cSeparador +;
	FDeParaTAF( "SB1", { M->B1_TIPO, M->B1_CODISS } ) + cSeparador +;
	M->B1_POSIPI 						+ cSeparador +;
	M->B1_EX_NCM 						+ cSeparador +;
	IIf(Empty(M->B1_CODISS),Left(M->B1_POSIPI,2),"00") + cSeparador +;
	cCodIss	 						+ cSeparador +;
	"" 									+ cSeparador +;
	""/*B5_TABINC*/ 					+ cSeparador +;
	""/*B5_CODGRU*/ 					+ cSeparador +;
	M->B1_ORIGEM 						+ cSeparador +;
	DToS( dDataBase )					+ cSeparador +;
	Val2Str( IIf(M->B1_PICM > 0,M->B1_PICM,SuperGetMV("MV_ICMPAD",,18)) , 6, 2 ) + cSeparador +;
	"" 									+ cSeparador +;
	Val2Str( M->B1_IPI, 5, 2 )		    + cSeparador +;
	"" 									+ cSeparador + CRLF

	dbSelectArea("C1J")
	C1J->(dbSetOrder(1))


	dbSelectArea("SAH")
	SAH->(dbSetOrder(1))

	// Verifico se a unidade de medida não esta no TAF
	// Se nao estiver aproveito para integrar também o Layout T005
	If AliasIndic("C1J") 	// Verifica se existe tabela C1J - Unidade de medida do TAF

		// Verifica se a unidade de medida do produto consta no TAF
		If (lIntegT005 := !(C1J->(MsSeek(xFilial("C1J")+M->B1_UM ))))

			// Se não existir, posiciona no cadastro de unidade de medida SAH
			// para integração
			lIntegT005 := SAH->(MsSeek( xFilial("SAH") + M->B1_UM ) )

		EndIf

	EndIF

	// ------------------------------------------------------------------
	// Verifico se houve alteração junto AIF para geração do T007AA
	AIF->(dbSetOrder(2))
	cAIF_TAB:= PADR("SB1",TAMSX3("AIF_TABELA")[1])
	If AIF->(MsSeek(xFilial("AIF") + xFilial("SB1") + cAIF_TAB + M->B1_COD))
		cSec := "01"
		// ----------------------------
		// T007AA
		While AIF->( !Eof() .And. xFilial("AIF")+cFilAnt+cAIF_TAB+M->B1_COD == AIF_FILIAL+AIF_FILTAB+AIF_TABELA+AIF_CODPRO)
			cNumCpo:= FDeParaTAF("SB1_AIF", {AllTrim(AIF->AIF_CAMPO),AIF->AIF_CONTEU})
			If !Empty(cNumCpo)
				cSec := Soma1(cSec)
				cLine += cSeparador + cLayInteg+"AA"+ cSeparador +;
				DtoS(AIF->AIF_DATA)                 + cSeparador +;
				cNumCpo								 + cSeparador +;
				AIF->AIF_CONTEU                     + cSeparador +;
				AIF->AIF_HORA + ":" + cSec          + cSeparador +CRLF
			Endif
			AIF->( DbSkip() )
		EndDo
	EndIf

	// ---------------------------------------------------------------------
	// Transforma o cLine no aDadosST2 como o motor deseja receber
	aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

	// -----------------------------------------------------
	// T005 - UNIDADE DE MEDIDA
	// -----------------------------------------------------
	If lIntegT005

		cLayInteg := "T005"

		cLine := ""
		cLine :=  cSeparador + cLayInteg + cSeparador + ;
		Iif(lIntegT005,SAH->AH_UNIMED, M->AH_UNIMED ) + cSeparador + ;
		Iif(lIntegT005,SAH->AH_DESCPO, M->AH_DESCPO ) + cSeparador + CRLF

		aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Natureza da Operacao                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cLayInteg $ "T009"

	aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta Contabil                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cLayInteg $ "T010"

	aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Centro de Custo                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cLayInteg $ "T011"

	aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Documento Fiscal                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Elseif cLayInteg $ "T013"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A integracao ON LINE NATIVA com Protheus e realizada por JOB startado na funcao ATUSF3()³
	//³do MATXFIS, A rotina abaixo somente realiza a EXCLUSAO das Notas Fiscais de terceiros   ³
	//³F1_FORMUL = "N" disparadas pelos programas MATA103.PRW, MATA116.PRW e MATA119.PRW.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == 5
		/*
		Chave do registro:
			02 - IND_OPER
			03 - TIPO_DOC
			04 - IND_EMIT
			05 - COD_PART
			06 - COD_SIT
			07 - SER
			08 - SUB
			09 - NUM_DOC
			10 - DT_DOC
			15 - COD_MOD
			19 - DT_E_S
		*/

		cLine	  :=	cSeparador + "T013"					+ cSeparador +;	// 01 - T013
						"0"							        + cSeparador +;	// 02 - IND_OPER - Fixo "0" - Entrada
						FDeParaTAF("SFT_TIPO",{SF1->F1_TIPO})+cSeparador+;	// 03 - TIPO_DOC -  Utiliza FDeParaTAF para converter o campo FT_TIPO para o codigo do TAF
						"1"							        + cSeparador +;	// 04 - IND_EMIT - Formulario Proprio = Nao
						"F"+SF1->F1_FORNECE+SF1->F1_LOJA	+ cSeparador +;	// 05 - COD_PART
						"00"								+ cSeparador +;	// 06 - COD_SIT
						SF1->F1_SERIE						+ cSeparador +;	// 07 - SER
						""									+ cSeparador +;	// 08 - SUB
						SF1->F1_DOC 						+ cSeparador +;	// 09 - NUM_DOC
						DToS( SF1->F1_EMISSAO )				+ cSeparador +;	// 10 - DT_DOC
						""									+ cSeparador +;	// 11 -
						""									+ cSeparador +;	// 12 -
						""									+ cSeparador +;	// 13 -
						""									+ cSeparador +;	// 14 -
						AModNot( SF1->F1_ESPECIE )			+ cSeparador +;	// 15 - COD_MOD
						""									+ cSeparador +;	// 16 -
						""									+ cSeparador +;	// 17 -
						""									+ cSeparador +;	// 18 -
						DToS( SF1->F1_DTDIGIT )				+ cSeparador +;	// 19 - DT_E_S
						""									+ cSeparador +;	// 20 -
						"" 									+ cSeparador +;	// 21 -
						""									+ cSeparador +;	// 22 -
						""									+ cSeparador +;	// 23 -
						""									+ cSeparador +;	// 24 -
						""									+ cSeparador +;	// 25 -
						""									+ cSeparador +;	// 26 -
						""									+ cSeparador +;	// 27 -
						""									+ cSeparador +;	// 28 -
						""									+ cSeparador +;	// 29 -
						""									+ cSeparador +;	// 30 -
						""									+ cSeparador +;	// 31 -
						""									+ cSeparador +;	// 32 -
						""									+ cSeparador +;	// 33 -
						""									+ cSeparador +;	// 34 -
						""									+ cSeparador +;	// 35 -
						""									+ cSeparador +;	// 37 -
						""									+ cSeparador +;	// 38 -
						""									+ cSeparador +;	// 39 -
						""									+ cSeparador +;	// 40 -
						""									+ cSeparador +;	// 41 -
						""									+ cSeparador +;	// 42 -
						""									+ cSeparador +;	// 43 -
						""									+ cSeparador +;	// 44 -
						""									+ cSeparador +;	// 45 -
						""									+ cSeparador +;	// 46 -
						""									+ cSeparador +;	// 47 -
						""									+ cSeparador +;	// 48 -
						""									+ cSeparador +;	// 49 -
						""									+ cSeparador +;	// 50 -
						""									+ cSeparador +;	// 51 -
						""									+ cSeparador +;	// 52 -
						""									+ cSeparador +;	// 53 -
						""									+ cSeparador +;	// 54 -
						""									+ cSeparador +;	// 55 -
						""									+ cSeparador +;	// 56 -
						""									+ cSeparador +;	// 57 -
						""									+ cSeparador +;	// 58 -
						""									+ cSeparador +;	// 59 -
						""									+ cSeparador + CRLF	// 60 -

		aDadosST2:= FLine2Array(cLine,cLayInteg,nOpc)

	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Depois de montar os registros do Layout TAF manualmente, eh feita a chamada da funcao TAFProcLine ( Motor de Integracao )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReturn := FReadLayout( cLayInteg, .T. )

aLayout := aReturn[1]
aLaydel := aReturn[2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Depois de montar os registros do Layout TAF manualmente, eh feita a chamada da funcao TAFProcLine ( Motor de Integracao )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TAFProcLine( .T. , "" , cEmpFil , aDadosST2 , /*aRecInt*/ , /*aRecErr*/ , @aErrChav , @aErrIntr , @aIncons , cLayInteg , , , ,aLayout , aLaydel )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusao e Alteracao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3 .Or. nOpc == 4

	If !Empty( aErrChav ) .Or. !Empty( aErrIntr )
		TAFXLogMSG("Atenção! - Não foi possível incluir o "+cLayInteg+" no TAF - TOTVS Automação Fiscal")
	Else
		lRet := !Empty(aIncons)
	Endif
//ÚÄÄÄÄÄÄÄÄÄ¿
//³Exclusao ³
//ÀÄÄÄÄÄÄÄÄÄÙ
ElseIf nOpc == 5

	If !Empty( aErrChav ) .or. !Empty( aErrIntr )
		TAFXLogMSG("Atenção! - Não foi possível excluir o "+cLayInteg+" no TAF - TOTVS Automação Fiscal")
	Endif

EndIf

IF len(aErrIntr) > 0
	For ni:= 1 to Len(aErrIntr)
		cTextErro += aErrIntr[1] + Chr(13) + Chr(10)
	Next
	Aviso("Integração TAF",cTextErro,{"Fechar"},3)
Endif


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FLine2Array

Funcao Auxiliar que adequa a cLine e corta os dados para o array aDadosST2

@param cLine - Registro do layout TAF que sera integrado com todos os campos separados por pipe "|"
@param cChannel - Layout TOTVS
@param nOpc - Operacao: Alteracao, Inclusao, Exclusao

@return aDadosST2 -Array com os dados prontos para o Motor de Integracao TAFProcLine()

@author Alexandre Inacio Lemes

@since 15/03/2016

@version 2.0

/*/
//-------------------------------------------------------------------
Static Function FLine2Array(cLine,cChannel,nOpc)

Local aDadosST2	:= {}
Local nTagEnd	:= 0
Local cRegistro	:= ""

DEFAULT cLine 	:= ""
DEFAULT cChannel:= ""
DEFAULT nOpc    := 3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³No caso de Exclusao do registro do Layout TAF eh necessario que a cLine³
//³seja modificada inciando a linha com o LayOut T999. Mais detalhes favor³
//³consultar no Layout TOTVS.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 5
	cLine	:= "T999" + cLine
	cChannel:= "T999"
EndIf

While .T.

	nTagEnd := AT( CHR(10) , cLine ) - 2

	If nTagEnd < 0
		cLine += CHR(10)
		nTagEnd := AT( CHR(10) , cLine ) - 2
	EndIf

	//Em alguns casos o nTagEnd esta retornando uma posicao antes do Pipe final ocasionando erro
	//na integracao, incluido esse tratamento para que nesses casos o Pipe final seja incluido
	If Right( Substr( cLine , 1 , nTagEnd ) , 1 ) <> "|"
		cRegistro :=  Substr( cLine , 1 , nTagEnd ) + "|"
	Else
		cRegistro :=  Substr( cLine , 1 , nTagEnd )
	EndIf

	//Tratamento para que seja retirado o primeiro pipe da linha do registro, o mesmo não pode ser utilizado
	//senao ocorre erro no Str2Arr().
	If Substr(cRegistro,1,1) == "|"
		cRegistro := Substr(cRegistro,2,nTagEnd+5)
	EndIf

	aAdd( aDadosST2, Str2Arr( cRegistro , "|" ) )

	//Aadd(aKeyDupl,{(cST2Alias)->TAFKEY, (cST2Alias)->TAFSEQ } )

	cSlice := Substr( cLine , nTagEnd + 3 , Len(cLine) )

	If Empty( cSlice )
		Exit
	EndIf

	cChannel := Substr( cSlice ,  1 ,  AT( "|" , cSlice ) - 1 )
	cLine := Substr( cSlice , 1 , Len(cSlice) )

	If AT( CHR(10) , cLine ) == 0

		cLine := cLine

		//Tratamento para que seja retirado o primeiro pipe da linha do registro, o mesmo não pode ser utilizado
		//senao ocorre erro no Str2Arr().
		If Substr(cLine,1,1) == "|"
			cLine := Substr(cLine,2,Len(cLine))
		EndIf

		aAdd( aDadosST2, Str2Arr( cLine  , "|" ) )

		//Aadd(aKeyDupl,{(cST2Alias)->TAFKEY, (cST2Alias)->TAFSEQ } )
		Exit
	EndIf
EndDo

Return aDadosST2

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFExstInt

Funcao que valida se o ERP possui integracao nativa com o TAF

@Param lESocial - Indica se a validação é chamada nativa do Protheus e-Social
@return lRet - Boleano que indica integracao com o TAF

@author Demetrio Fontes de Los Rios

@since

@version 1.0

/*/
//-------------------------------------------------------------------
// Verifica se o produto existe no ambiente chamado
Function TAFExstInt( lESocial )

Local lRet :=  		FindFunction("TAFIntOnLn") .AND.;
					FindFunction("TAFProcLine") .AND.;
					AliasInDic("C1E") .AND.;
					cPaisLoc=="BRA"

default lESocial := .F.

if lRet .and. !lESocial
	lRet := "S"$Upper(AllTrim(SuperGetMV("MV_INTTAF", .F., .F.)))
endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFXCHKKEY
Funcao que verifica se um model possui chave duplicada

@param    cModel - Model que deseja verificar se existe erros

@Return   lRet   - Retorna .T. quando não houver erros no model

@author Vitor Siqueira
@since 19/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFXCHKKEY(oModel)
Local lRet 	:= .T.
Local nCnt 	:=  2 //Começa apartir da posição 2 pois assim não pega o model pai
Local nCntGrv :=  1
Local cModel  := ''
Local aGrava  := {}
Local oStru	:= Nil

	While  nCnt <= Len(oModel:Adependency) .AND. lRet
		cModel := oModel:Adependency[nCnt][1] // Pega o model a ser criada a estrutura

		oStru := FWFormStruct( 1, Substr(cModel, 1, 3) )

		lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

		oStru:SetProperty( "*", MODEL_FIELD_VALID  , {|| lVldModel }) // Remove a validação dos campos
		oStru:SetProperty( "*", MODEL_FIELD_OBRIGAT, {|| .F. }) 	  // Remove a obrigatoriedade dos campos

		If oModel:VldData(oModel:Adependency[nCnt][1],.T.)
			lRet := .T.
		Else
			lRet := .F.
			EndIf

		nCnt++
	EndDo
Return	lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFRegEmp

Funcao de transforma os valores recebidos do ERP para valores válidos
do cadastro de Regime da Mepresa (T39 e filhos T36, T35 e T38)

@param	cCampo - Recebe o campo do layout que será transformado
        cValor - Recebe o valor que será transformado

@return lRet - Retorna o valor válido

@author Daniel Maniglia

@version 1.0

/*/

Function TAFRegEmp(cCampo,cValor)

Local lRet

	If cCampo == 'T39_TIPREG' // Nome do campo do layout
		Do Case
			Case cValor == 'N' // Regime Normal
				lRet := '01'
			Case cValor == 'S' // Simples Nacional
				lRet := '08'
		End Case
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TafExisEsc
Função que informa para o GPE se o TAF está configurado para integração com a base do cliente
e a versão do evento do eSocial no TAF

@param    cEvento - Evento que deve ser validado para indicar a qual versão existe no TAF

@Return   aRet   - [1] - Indica se o cliente possui integração com o TAF
					 [2] - Indica a versão do Layout do eSocial para o event enviado

@author Rodrigo Aguilar
@since 23/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function TafExisEsc( cEvento )

local lRet := TAFExstInt( .T. )
local aRet := Array(2)

default cEvento := ''

aRet[1] := lRet
if aRet[1]
	if cEvento == 'S1000'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1005'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1010'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1020'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1030'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1035'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1040'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1050'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1060'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1070'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1080'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1200'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1202'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1207'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1210'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1250'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1260'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1270'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1280'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1295'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1298'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1299'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S1300'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2190'
		aRet[2] := '2.4.02'
	elseif cEvento $ 'S2100|S2200'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2205'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2206'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2210'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2220'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2230'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2240'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2241'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2250'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2260'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2298'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2299'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2300'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2306'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2399'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S2400'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S3000'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S5001'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S5011'
		aRet[2] := '2.4.02'
	elseif cEvento == 'S5012'
		aRet[2] := '2.4.02'
	endif
else
	aRet[2] := ''
endif

return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TafChvData

Retorna as datas inicial e final a partir da chave do registro.

@param	cAlias - Alias da Tabela
		aChave - Array com a chave do registro

@return aDatas - Array com as datas inicial e final

@author Anderson Costa
@since 10/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function TafChvData(cAlias, aChave)

Local nTamMax	:= 3
Local aDatas	:= {nil,nil}

Default cAlias 	:= ''
Default aChave 	:= {}

aDatas[1] := dDataBase	//Caso não tenha sido informada na chave, a data inicial será a data base

//Esses registro possuem chave composta, por exemplo: TIPO + CODIGO.
//Portanto o nTamMax deve ser incrementado
If cAlias $ 'C92|C1G'
	nTamMax  := 4
EndIf

//Chave Completa ( Codigo + Data Inicial + Data Final )
If Upper(Alltrim(cAlias)) == "C8R" .And. Len( aChave ) == 4 .And. nTamMax == 3
	aDatas[1] := xFunDtPer(aChave[ nTamMax - 1, 3 ])
	aDatas[2] := xFunDtPer(aChave[ nTamMax, 3 ], .T. , , cAlias)
	
ElseIf Len( aChave ) == nTamMax
	aDatas[1] := xFunDtPer(aChave[ nTamMax - 1, 3 ])
	aDatas[2] := xFunDtPer(aChave[ nTamMax, 3 ], .T. , , cAlias)

//Chave Parcial (Codigo + Data Inicial)
ElseIf Len( aChave ) == (nTamMax - 1)
	aDatas[1] := xFunDtPer(aChave[ nTamMax - 1, 3 ])
EndIf

Return (aDatas)

//-------------------------------------------------------------------
/*/{Protheus.doc} TafCheckReg

Funcao que verifica se um determinado registro existe no banco, caso contrario cadastra ele.
@param cAlias  -> Alias que deseja realizar a busca pelo produto
@param nIndice -> Indice que deseja realizar a busca
@param cChave -> Chave para realizar a busca

@author Vitor Henrique
@since 18/08/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Function TafCheckReg(cAlias , nIndice, cChave)

	DbSelectArea(cAlias)
	(cAlias)->( DbSetOrder( nIndice ) )

	// Verifica se existe um determinado produto na tabela C1L
	If cAlias == 'C1L'
		//No caso da C1L ele ira realizar a busca pelo codigo do produto
		If !(cAlias)->( MsSeek( xFilial( "C1L" ) + cChave ) )

			If RecLock(cAlias,.T.)                
		        ( cAlias )->C1L_FILIAL := xFilial("C1L")
		        ( cAlias )->C1L_ID     := GETSX8NUM("C1L","C1L_ID")

				( cAlias )->(ConfirmSX8())

		        ( cAlias )->C1L_CODIGO := cChave
				( cAlias )->C1L_DESCRI := cChave
		        MsUnlock()
			EndIf

		EndIf
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFSeqReg
Esta função tem como objetivo buscar a próxima sequência do campo nas tabelas
 que utilizam controle interno com campo sequencial e que não permite a integração
 desse campo.

@Author Rafael Völtz
@since 28/06/2017
@version 1.0

@param cTable	 - Tabela que possui o campo sequencia.
        cIdWhere - Identificador do registro que busca-se sequenciar.

/*/
//-------------------------------------------------------------------
Function TAFSeqReg( cTable as char, cIdWhere as char )

 Local cAliasSeq as char
 Local cSelect   as char
 Local cFrom     as char
 Local cWhere    as char
 Local nSeqReg   as numeric

 cAliasSeq := GetNextAlias()

 cSelect 	:= "MAX("+cTable+"_SEQREG)  SEQ"

 cFrom		:= RetSqlName( cTable )

 cWhere		:= cTable + "_FILIAL = '" + xFilial( cTable ) + "' AND "
 cWhere		+= cTable + "_ID     = '" + cIdWhere + "' AND "
 cWhere		+= "D_E_L_E_T_ = '' "

 cSelect	:= "%" + cSelect	+ "%"
 cFrom		:= "%" + cFrom		+ "%"
 cWhere		:= "%" + cWhere		+ "%"

 BeginSql Alias cAliasSeq
	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%Exp:cWhere%
 EndSql

 nSeqReg := (cAliasSeq)->SEQ

 Iif (nSeqReg == 0, nSeqReg := 1, nSeqReg++)
 
 (cAliasSeq)->(DbCloseArea())

Return nSeqReg

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFExcPrd
Esta função tem como objetivo de excluir os produtos dentro do taf

@Author Graziella Souza
@since 09/02/2018
@version 1.0

@param cTable	 - Tabela que possui o campo sequencia.
        cIdWhere - Identificador do registro que busca-se sequenciar.

/*/
//-------------------------------------------------------------------
Function TAFExcPrd( cLayInteg , nOpc , cFil, cCodigo )

Local cLayInteg as cha
Local cAliasPro as char
Local cSelect   as char
Local cFrom     as char
Local cWhere    as char
Local cQuery    as char

if cLayInteg $ "T007"
	cAliasPro 	:= GetNextAlias()
	cSelect	:= " C30.C30_CODITE, C30.C30_CHVNF "
	cFrom   	:= RetSqlName("C30") + " C30 "
	cFrom   	+= " INNER JOIN "  + RetSqlName("C1L") + " C1L ON C1L.C1L_FILIAL = '" + xFilial("C1L") + "' "
	cFrom   	+= " AND C1L.C1L_ID = C30.C30_CODITE AND C1L.C1L_CODIGO = '" + cCodigo + "' "
	cWhere    	:= " C30.D_E_L_E_T_ <> '*' "

	cSelect	:= "%" + cSelect	+ "%"
 	cFrom		:= "%" + cFrom	+ "%"
 	cWhere		:= "%" + cWhere	+ "%"

 	BeginSql Alias cAliasPro

	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%Exp:cWhere%
 	EndSql

	If ( cAliasPro )->( !Eof() )
		lRet := .F.
		MsgStop("Atenção! - Não foi possível excluir o "+cLayInteg+" no TAF - TOTVS Automação Fiscal, pois existem movimentos para o produto.")
	Else
		cQuery := "UPDATE "  + RetSqlName("C1L") + " SET D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_ WHERE C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L_CODIGO = '" + cCodigo + "' AND D_E_L_E_T_ <> '*' "
		if TCSQLExec(cQuery) <0
			MsgStop( "TCSQLError() " + TCSQLError(), '' )
			lRet := .F.
			Return( Nil )
		Else
			TcSqlExec( "COMMIT" )
			lRet := .T.
		Endif
	Endif

Endif
Return lRet
