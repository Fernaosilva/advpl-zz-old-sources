#INCLUDE "PROTHEUS.CH"
#INCLUDE "TAFXINTEG.CH"
#INCLUDE "FWMVCDEF.CH"         
#INCLUDE "TOPCONN.CH"      

// ---------------------------------------------------------------------------------------------------------------
#DEFINE	cStsReady	"'1'"	// Registros em prontos para ser processados 
#DEFINE	cStsProc	"2"		// Registros em Processamento (ja identificados/separados pela Slice)
#DEFINE	cStsFinal	"3"		 // Registros em Ja processados / Finalizados          
// ---------------------------------------------------------------------------------------------------------------
#DEFINE 	nS1000		001
#DEFINE 	nS1010		002
#DEFINE 	nS1020		003
#DEFINE 	nS1030		004
#DEFINE 	nS1040		005
#DEFINE 	nS1050		006
#DEFINE 	nS1060		007
#DEFINE 	nS1070		008                              
#DEFINE 	nS1080		009       
#DEFINE 	nS1100		010       
#DEFINE 	nS1200		011
#DEFINE 	nS1300		012        
#DEFINE 	nS1310		013       
#DEFINE 	nS1320		014       
#DEFINE 	nS1330		015      
#DEFINE 	nS1340		016       
#DEFINE 	nS1350		017       
#DEFINE 	nS1360		018       
#DEFINE 	nS1370		019       
#DEFINE 	nS1380		020 
#DEFINE 	nS1390		021
#DEFINE 	nS1399		022
#DEFINE 	nS1400		023  
#DEFINE 	nS1800		024       
#DEFINE 	nS2100		025       
#DEFINE 	nS2200		026       
#DEFINE 	nS2220		027       
#DEFINE 	nS2240		028       
#DEFINE 	nS2260		029       
#DEFINE 	nS2280		030       
#DEFINE 	nS2300		031       
#DEFINE 	nS2320		032       
#DEFINE 	nS2325		033       
#DEFINE 	nS2330		034       
#DEFINE 	nS2340		035       
#DEFINE 	nS2345		036       
#DEFINE 	nS2360		037       
#DEFINE 	nS2365		038       
#DEFINE 	nS2400		039       
#DEFINE 	nS2405		040       
#DEFINE 	nS2420		041       
#DEFINE 	nS2440		042       
#DEFINE 	nS2600		043       
#DEFINE 	nS2620		044       
#DEFINE 	nS2680		045       
#DEFINE 	nS2800		046       
#DEFINE 	nS2820		047       
#DEFINE 	nS2900		048  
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
Local nTamProg	:=	100000

Default cTabStru	:=	"TAFST2"

//Estrutura das tabelas compartilhadas
If cTabStru $ "TAFST1|TAFST2"

	//Estrutura campos tabela
	aAdd( aEstru, { "TAFFIL"   ,	"C",	040,	0 }  )
	aAdd( aEstru, { "TAFCODMSG",	"C",	001,	0 }  )
	aAdd( aEstru, { "TAFSEQ"   ,	"C",	003,	0 }  )
	aAdd( aEstru, { "TAFTPREG" ,	"C",	010,	0 }  )
	aAdd( aEstru, { "TAFKEY"   ,	"C",	100,	0 }  )
	aAdd( aEstru, { "TAFMSG"   ,	"M",	010,	0 }  )
	aAdd( aEstru, { "TAFSTATUS",	"C",	001,	0 }  )
	aAdd( aEstru, { "TAFIDTHRD",	"C",	010,	0 }  )
	aAdd( aEstru, { "TAFTICKET",	"C",	036,	0 }  )
	aAdd( aEstru, { "TAFDATA"  ,	"D",	008,	0 }  )
	aAdd( aEstru, { "TAFHORA"  ,	"C",	008,	0 }  )

	//Índice - Unique
	aAdd( aInd,  { "TAFFIL"   , "TAFCODMSG", "TAFSEQ"  , "TAFKEY" 			  } )
	aAdd( aInd,  { "TAFSTATUS", "TAFIDTHRD", "TAFKEY"  , "TAFSEQ" 			  } )
	aAdd( aInd,  { "TAFSTATUS", "TAFCODMSG", "TAFKEY"  , "TAFSEQ" 			  } )
	aAdd( aInd,  { "TAFSTATUS", "TAFIDTHRD", "TAFTPREG", "TAFTICKET", "TAFKEY", "TAFSEQ" } )
	aAdd( aInd,  { "TAFTICKET", "TAFKEY" } )
	aAdd( aInd,  { "TAFFIL"	  , "TAFSTATUS", "TAFCODMSG","TAFTICKET", "TAFKEY", "TAFSEQ" } )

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
		If cMvRelease <> cRpoRelease
			aAdd( aErros, { "", 0, "1", "", "", "Ambiente desatualizado, execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade", "", "", "" } )
			Conout( "Ambiente desatualizado, execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade" )
			Return( .F. )
		EndIf

		//Tratamento para verificar se há alterações na estrutura das tabelas que o ambiente não possua
		If !xTafVerSD( cTab )
			aAdd( aErros, { "", 0, "1", "", "", "Ambiente desatualizado, execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade", "", "", "" } )
			Conout( "Ambiente desatualizado, execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade" )
			MsgAlert( "Ambiente desatualizado, execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade" )
			Return( .F. )
		EndIf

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
			Conout( 'Ambiente Desatualizado, Execute a Wizard de Configuração através do Menu Miscelanea para atualizar o ambiente e liberar a utilização desta funcionalidade' ) 
			
		endif
					
	else			
		aAdd( aErros,{ '', 0, '1', '', '', 'Ocorreu o seguinte problema na conexão/criação da tabela ' + cTAB + ' -> ' + cError, '', '', '' } )		
		Conout( 'Ocorreu o seguinte problema na conexão/criação da tabela ' + cTAB + ' -> ' + cError )
							
	endif
		
else	
	aAdd( aErros,{ '', 0, '1', '', '', 'Não foi possível conectar no banco de dados para criação da tabela de controle da integração', '', '', '' } )
	Conout( 'Não foi possível conectar no banco de dados para criação da tabela de controle da integração' )
		
endif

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
cLayout	- Layout sem o "S-" / Exemplo: S-1010 -> "1010" (fundamental)
cTagReg    - Nome da Tag do Registro                       (fundamental)
aMensal    - Informacoes exclusivas de Eventos Mensais:
                1 - Indicativo de periodo de apuracao
                2 - Periodo de apuracao
                3 - Data da Apuração

@Return:
cXml - Estrutura final do Xml

@author Demetrio Fontes De Los Rios / Felipe C. Seolin
@since 09/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function xTafCabXml( cXmlLayout, cAlias, cLayout, cTagReg, aMensal )

Local cTipo 		:= ""
Local cXml       := ""
Local cIdeEvento := ""
Local cVerLay    := "1.1"
Local cId        := ""
Local cCGC       := AllTrim(SM0->M0_CGC)
Local cTpInscr   := Iif(Len(cCgc) == 14,"1","2") 

Default cLayout  := "1000"
Default cTagReg  := "InfoEmpregador"

cId := "S-" + cLayout + (cAlias)->(&( cAlias + "_VERSAO"))

If cLayout $ "1000|1010|1020|1030|1040|1050|1060|1070|1080"
	cTipo := "TABELA"
ElseIf cLayout $ "1100|1200|1300|1310|1320|1330|1340|1350|1360|1370|1380|1390|1399|1400|1500|1800"
	cTipo := "MENSAL"
ElseIf cLayout $ "2100|2200|2220|2240|2260|2280|2300|2320|2325|2330|2340|2345|2360|2365|2400|2405|2420|2440|2600|2620|2680|2800|2820"
	cTipo := "EVENTO"
EndIf

If cTipo $ "EVENTO|MENSAL"

	If (cAlias)->( &(cAlias + "_EVENTO") ) == "I"
		cIdeEvento += xTafTag("indRetif","1")
		cIdeEvento += xTafTag("nrRecibo","")
	Else
		cIdeEvento += xTafTag("indRetif","2")
		cIdeEvento += xTafTag("nrRecibo",(cAlias)->(&(cAlias + "_PROTPN")))
	EndIf

	If cTipo == "MENSAL"
		If Len(aMensal) == 2 
			cIdeEvento += xTafTag("indApuracao",aMensal[1])
			cIdeEvento += xTafTag("perApur",aMensal[2])
		Else
			cIdeEvento += xTafTag("dtApuracao",aMensal[3])		
		EndIf
	EndIf

EndIf

cXml += "<eSocial>"
cXml += 	"<evt" + cTagReg + " id='" + cId + "' versao='" + cVerLay + "'>"
cXml += 		"<ideEvento>"
cXml += 			cIdeEvento
cXml +=				xTafTag("tpAmb","3")
cXml +=				xTafTag("procEmi","1")
cXml +=				xTafTag("verProc","") 
cXml +=			"</ideEvento>"
cXml +=			"<ideEmpregador>"
cXml +=				xTafTag("tpInsc",cTpInscr)
cXml +=				xTafTag("nrInsc",cCGC)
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

@Return:
cRet - Estrutura Xml da Tag

@author Felipe C. Seolin
@since 19/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function xTafTag( cTag, xConteudo, cPicture, lHide )

Local cRet := ""

Default cPicture := ""
Default lHide    := .F.

If ValType(xConteudo) == "C"
	xConteudo := AllTrim(xConteudo)
	
ElseIf ValType(xConteudo) == "N"
	xConteudo := cValToChar( AllTrim( Transform( xConteudo , cPicture ) ) )
	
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

@Param:
cXml		- Xml especifico do Layout, a ser gravado como arquivo
cLayout	- Layout sem o "S-" / Exemplo: S-1010 -> "1010"

@Return:

@author Felipe C. Seolin
@since 20/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function xTafGerXml(cXml,cLayout)

Local nHandle    := 0
Local cFile      := ""
Local cFileXml   := ""
Local cStartPath := GetSrvProfString( "StartPath" , "" )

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

cFile    := AllTrim(StrTran(AllTrim(cEmpAnt)," ","") + "_" + StrTran(AllTrim(cFilAnt)," ","") + "_" + "S-" + cLayout + "_" + DToS(dDataBase) + "_" + StrTran(Time(),":","")) + ".xml"
cFileXml := cStartPath + cFile

nHandle := MsFCreate(cFileXml)

If nHandle < 0
	Aviso(STR0001,STR0002 + cFile + "." + STR0003 + cValToChar( FError() ),{STR0004},3) //"Geração de Arquivo Xml" ### "Não foi possível criar o arquivo: " ### "Erro: " ### "Ok"
Else
	WrtStrTxt(nHandle,cXml)
	Aviso(STR0001,STR0005 + cFile + " " + STR0006 + cStartPath + ".",{STR0004},3) //"Geração de Arquivo Xml" ### "Arquivo: " ### "gerado com sucesso no Diretório: " ### "Ok"
EndIf

FClose(nHandle)

Return ( Nil )      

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
Function FTafVldOpe( cAlias, nInd, nOpc, cFilEv, aIncons, aChave, oModel, cNomModel, cCmpsNoUpd , nIndIDVer, lRuleEvCad, aNewData, cMatTrab )

Local cId        := ''			
Local cVerAnt	  := ''
Local cProtocolo := ''  
Local cFilTaf    := ''	
Local cEvento    := '' 
Local nOpcOri    := ''
Local cChave     := ''
	
Local nlI      := 0

Local lValido   := .F. 
Local lRegTrans := .F.	 

Local aCpyCmps  := {}  
Local aDatas    := Array( 02 )

Default cCmpsNoUpd := ""
Default nInd       := 1	 
Default nIndIDVer  := 1		// Por default para as novas tabelas do eSocial, sempre sera o indice 1	
Default aChave     := {}
Default lRuleEvCad := .F.
Default cMatTrab	  := ""

//No bloco abaixo busco a filial de destino das informacoes de
//importacao                                                  
If !Empty( cFilEv ) 
    						
	cFilTAF := FTafGetFil( cFilEv, @aIncons )				
		
	If !Empty( cFilTAF )            				
	    
		//Caso eu encontre a filial de destino da importacao alimento
		//a variavel cFilAnt                                         		    
	    cFilAnt := cFilTAF
	    	             
		//|Funcao para verificar o status atual do registro a ser manutenido,  |
		//|retornando o codigo da operacao que sera realizada na sequencia   	 |
		//|Opcoes de retorno do nOpc:												 |
		//|																				 |
		//|4 - Alterar, registro nao transmitido									 |
		//|5 - Excluir, registro nao transmitido	     							 |
		//|6 - Alterar, registro ja transmitido  							 		 |
		//|7 - Excluir, registro ja transmitido								 	 |	
		//|9 - Contem Inconsistencias                           				 |
		
		nOpc := TAFRegStat( nOpc, cAlias, aChave, nInd, @cId, @cVerAnt, @aIncons, @cProtocolo, @lRegTrans, @cEvento, nIndIDVer, @cChave, @oModel, @aDatas, lRuleEvCad, aNewData, cMatTrab )
		
		//Caso a operacao seja valida
		If nOpc <> 9
										
			lValido := !Empty( cFilTAF )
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
				If lRuleEvCad .And. nOpc <> 5
				
					//Seto a data inicial para o novo registro
					If Valtype( aDatas[ 01 ] ) <> 'U'					
						oModel:LoadValue( 'MODEL_' + cAlias, cAlias + '_DTINI', Iif( Valtype( aDatas[ 01 ] ) == "D", Substr(dtos( aDatas[ 01 ] ) ,5,2) + Substr(dtos( aDatas[ 01 ] ) ,1,4), aDatas[ 01 ] ) )
					EndIf                                  
					
					//Seto a data final para o novo registro
					If Valtype( aDatas[ 02 ] ) <> 'U'
						oModel:LoadValue( 'MODEL_' + cAlias, cAlias + '_DTFIN', Iif( Valtype( aDatas[ 02 ] ) == "D", Substr(dtos( aDatas[ 02 ] ) ,5,2) + Substr(dtos( aDatas[ 02 ] ) ,1,4), aDatas[ 02 ] ))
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
					EndIf										
				EndIf
			EndIf						
		EndIf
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
Function FTafGetVal( cInfoObjto, cTipoCmp, lInfoConv, aIncons, lInfoObrig, cNomeNo, cNomCmp, lFormatNum )

Local cRet := "" 

Default cTipoCmp   := "C"
Default lInfoConv  := .F.
Default lInfoObrig := .F. 
Default cNomeNo    := ""  
Default cNomCmp    := ""                  
Default lFormatNum := .T.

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
			If lFormatNum
				cRet := Val( StrTran( StrTran( cRet, ".", "" ), ",", "." ) )

			Else
				cRet := Val( cRet )
				
			EndIf
			                    
		EndIf	
	EndIf   
Else              	
	//Gravo o valor ja corrente do campo
	If !Empty( cNomCmp )
		cRet := &( SubStr( cNomCmp, 1, 3 ) + "->" + cNomCmp )
		
	Else
	
		If cTipoCmp == "D"
			
			cRet := StoD("")
		
		ElseIf cTipoCmp == "N"	
		
			cRet := 0
			
		EndIf
		
	EndIf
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
function TAFCodFilErp()

local	aCodFil		:=	{}
local	aAreaC1E	:=	C1E->( getArea() )

CR9->(dbSetOrder(1))
C1E->(dbSetOrder(3))
If C1E->( MsSeek(xFilial('C1E')+cFilAnt) )	//Processamento somente dos registros vinculados a Filial posicionada

	while !C1E->(Eof()) .And. C1E->C1E_FILTAF==cFilAnt
	
		aAdd( aCodFil , C1E->C1E_CODFIL )
		
		If CR9->(MSSeek(xFilial('CR9')+C1E->C1E_ID))
			while !CR9->(Eof()) .And. CR9->CR9_ID==C1E->C1E_ID
				aAdd( aCodFil , CR9->CR9_CODFIL )		
				CR9->( dbSkip() )
			End
		EndIf
		
		C1E->( dbSkip() )
	
	End
EndIf

restArea( aAreaC1E )	

return aCodFil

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

@Return	
cId - Id do registro a ser gravado

@author Rodrigo Aguilar
@since 25/09/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Function FGetIdInt( cFieldLay1, cFieldLay2, cInfo1, cInfo2, lIdChave, aInfComp )

Local cId      := "" 
Local cAlias   := ""
Local cCmpTab1 := ""
Local cCmpTab2 := ""  
Local cAtivo   := ""    
Local cFonte   := ""  
Local cTxtErr  := "ERR"

Local aGrvInfo := {}

Local nOrder := 2    
 
Local lWhile := .T.   
Local lFindCUP := .F.
Local cCmpCFP := ""                                                                                         

Default cFieldLay1 := ""
Default cFieldLay2 := ""
Default cInfo1     := ""  
Default cInfo2     := ""
Default lIdChave   := .T. 
Default aInfComp   := {}

//Regra para os cenarios onde o obejto nao existe ( Integracao Protheus ) e/ou quando
//a chave de busca forem IDs, nestes casos nao deve ser realizado o tratamento
//do xPathGetNodeValue()
lIdChave := Iif( lIdChave, Iif( Type( 'oDados' ) == 'U', .F., .T. ), .F. )

//Busco os valores contidos nas TAG´s do XML
If lIdChave	
	If !Empty( cInfo1 )	
		If oDados:XPathHasNode( cInfo1  )
			cInfo1 := oDados:XPathGetNodeValue( cInfo1 )
		Else
			cInfo1 := ""
		EndIf
	EndIf   

	If !Empty( cInfo2 )
		If oDados:XPathHasNode( cInfo2  )
			cInfo2 := oDados:XPathGetNodeValue( cInfo2 )
		Else
			cInfo2 := ""
		EndIf
	EndIf   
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
		
	//Processo referenciado E-Social ( Tabela C93 )
	ElseIf (cFieldLay1 == "tpProcesso" .And. cFieldLay2 == "nrProcesso") .or. cFieldLay2 == "nrProcJud"
		cAlias   := "C93" 
		cCmpTab1 := "C93_TPPROC"
		cCmpTab2 := "C93_NRPROC"                                    
		cFonte   := "TAFA245"
		
		nOrder := 6
			
		//Caso seja uma tabela do Layout do E-Social, ou seja, passivel de
		//transmissao ao RET devo buscar apenas os registros validos      
		cAtivo   := "1"
			
	//Estabelecimento	( Tabela C92 )
	ElseIf cFieldLay1 == "tpInscricao" .And. cFieldLay2 == "nrInscricao" 
		cAlias   := "C92" 
		cCmpTab1 := "C92_TPINSC"
		cCmpTab2 := "C92_NRINSC"                                    
	
		nOrder := 6
		cAtivo   := "1"		
		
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
	ElseIf cFieldLay1 == "cpfTrab"
		cAlias   := "C9V"
		cCmpTab1 := "C9V_CPF"
		
		nOrder   := 4         
		cAtivo := "1" 		
			
	//Bancos ( Tabela C1V )
	ElseIf cFieldLay1 == "banco"   
	
		cAlias   := "C1V"
		cCmpTab1 := "C1V_CODIGO"
		nOrder   := 1         
		
	//Categoria de Trabalhador ( Tabela C87 )
	ElseIf cFieldLay1 $ "catTrabalhador|codCateg|categOrigem"
	
		cAlias := "C87"		
		cCmpTab1 := "C87_CODIGO"

	//Cargos ( Tabela C8V )
	ElseIf cFieldLay1 == "codCargo"
	
		cAlias   := "C8V"		
		cCmpTab1 := "C8V_CODIGO"

	//Funcoes ( Tabela C8X )
	ElseIf cFieldLay1 == "codFuncao"

		cAlias   := "C8X"
		cCmpTab1 := "C8X_CODIGO"

	//Tabela de Lotacoes ( Tabela C99 )
	ElseIf cFieldLay1 == "codLotacao"

		cAlias   := "C99"
		cCmpTab1 := "C99_CODIGO"

	//Horarios/Turnos de Trabalho ( Tabela C90 )
	ElseIf cFieldLay1 $ "codHorContratual|codJornadaSegSexta|codJornadaSab|codJornadaSeg|codJornadaTer|codJornadaQua|codJornadaQui|codJornadaSex|codJornadaSab|codJornadaDom|codJornada"

		cAlias   := "C90"
		cCmpTab1 := "C90_CODIGO"

	//Atestado de Saude Ocupacional ( Tabela C8B )
	ElseIf cFieldLay1 == "dtAso"

		cAlias   := "C8B"
		cCmpTab1 := "C8B_FUNC"
		cCmpTab2 := "C8B_DTASO"
		cFonte   := "TAFA258"

	//Tipo de Dependente ( Tabela CMI )
	ElseIf cFieldLay1 == "tpDep"

		cAlias   := "CMI"
		cCmpTab1 := "CMI_CODIGO"

	//Mot deslig.Diretor sem Vinculo ( Tabela CML )
	ElseIf cFieldLay1 == "tpDesligDiretorNaoEmpregado"

		cAlias   := "CML"
		cCmpTab1 := "CML_CODIGO"

	//Rubricas ( Tabela C8R )
	ElseIf cFieldLay1 == "codRubrica"

		cAlias   := "C8R"
		cCmpTab1 := "C8R_CODRUB"                                   
		cFonte   := "TAFA232"

	//Motivos de Desligamento ( Tabela C8O )
	ElseIf cFieldLay1 == "motivoDesligamento"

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
	ElseIf cFieldLay1 == "uf" .And. cFieldLay2 == "codMunicipio"				
		cAlias   := "C07"
		cCmpTab1 := "C07_UF"
		cCmpTab2 := "C07_CODIGO"
		nOrder   := 1	                                            
		
		//No caso de busca de municipio tenho que antes buscar a UF a qual 
		//o Municipio pertence, pois ela faz parte da chave unica da tabela
		cInfo1 := XFUNUFID( cInfo1 )		
			
		//De acordo com o Layout do E-Social o cliente deve informar       
		//o codigo do Municipio com o codigo da Unidade da Federacao       
		//precedendo a informacao, sendo assim, preciso tratar a informacao
		//antes de efetuar o Seek                                          
		If Len( cInfo2 ) > 5
			cInfo2 := Substr( cInfo2, 3, 5 )
		EndIf
		
	//Unidades da Federacao ( Tabela C09 )
	ElseIf cFieldLay1 $ "uf|ufCtps"
		cAlias   := "C09"
		cCmpTab1 := "C09_UF"
		nOrder   := 1			

	//Países Bco Central/SISCOMEX ( Tabela C08 )
	ElseIf cFieldLay1 $ "paisNascto|paisNacionalidade|paisResidencia"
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
	ElseIf cFieldLay1 == "tpLogradouro"	
		cAlias := "C06"		
		cCmpTab1 := "C06_CESOCI" 
		nOrder   := 4        
   	
	//Tipo de Lotação   ( Tabela C8F )
	ElseIf cFieldLay1 == "tpLotacao"	
		cAlias := "C8F"		
		cCmpTab1 := "C8F_CODIGO" 
		nOrder := 2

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

	//Cadastro de Varas   ( Tabela C9A )
	ElseIf cFieldLay1 == "idVara" .and. cFieldLay2 == "codMunicipio"	
		cAlias := "C9A"		
		cCmpTab1 := "C9A_CODIGO" 
		cCmpTab2 := "C9A_CODMUN" 
		cFonte   := "TAFA251"	
		nOrder := 4
   	
	//Indicativo de Decisão( Tabela C8S )
	ElseIf cFieldLay1 == "indDecisao"	
		cAlias := "C8S"		
		cCmpTab1 := "C8S_CODIGO" 		
		
	//Natureza da Rubrica ( Tabela C89 )
	ElseIf cFieldLay1 == "natRubrica"
		cAlias := "C89"
		cCmpTab1 := "C89_CODIGO"
	
	//Incidenc. Trib. Prev. Soc. ( Tabela C8T )
	ElseIf cFieldLay1 == "codIncidCP"
		cAlias := "C8T"
		cCmpTab1 := "C8T_CODIGO"
	
	//Incidenc. Trib. IRRF. ( Tabela C8U )
	ElseIf cFieldLay1 == "codIncidIRRF"
		cAlias := "C8U"
		cCmpTab1 := "C8U_CODIGO"
		 					
	//Parte Atingida ( Tabela C8I )
	ElseIf cFieldLay1 == "codParteAtingida"	
		cAlias := "C8I"		
		cCmpTab1 := "C8I_CODIGO" 

	//Agente causador ( Tabela C8J )		
	ElseIf cFieldLay1 == "codAgenteCausador"	
		cAlias := "C8J"		
		cCmpTab1 := "C8J_CODIGO" 				
		
	//Profissional Saude( Tabela CM7 )
	ElseIf cFieldLay1 == "nrOC"	
		cAlias := "CM7"		
		cCmpTab1 := "CM7_CODIGO" 
		nOrder   := 2 //4   
		cFonte   := "TAFA262"
		
	//Situacao Geradora ( Tabela C8J )		
	ElseIf cFieldLay1 == "codSitGeradora"
		cAlias := "C8L"		
		cCmpTab1 := "C8L_CODIGO"  
		
	//Motivo Acidente 
	ElseIf cFieldLay1 == "codMotAfastamento"
		cAlias := "C8N"		
		cCmpTab1 := "C8N_CODIGO" 	
		
	//CID CMM
	ElseIf cFieldLay1 == "codCID"
		cAlias := "CMM"		
		cCmpTab1 := "CMM_CODIGO" 

	//Nome do medico( Tabela CM7 )		
	ElseIf cFieldLay1 == "nomeMedico"	
		cAlias := "CM7"		
		cCmpTab1 := "CM7_NOME" 
		nOrder   := 3           

	//Grau de Instrucao ( Tabela CMH )
	ElseIf cFieldLay1 == "grauInstrucao"
		cAlias   := "CMH"
		cCmpTab1 := "CMH_CODIGO"  

	//Tipo de Arq. da ESocial ( Tabela C8E )
	ElseIf cFieldLay1 == "tpEvento"
		cAlias   := "C8E"
		cCmpTab1 := "C8E_CODIGO"

	//Motivo Acidente C8N
	ElseIf cFieldLay1 == "codCID"
		cAlias := "CMM"		
		cCmpTab1 := "CMM_CODIGO" 			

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
	ElseIf cFieldLay1 == "paisResidencia"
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
		
	//Processo E-Social ( Tabela C93 )             
	ElseIf (cFieldLay1 == "tpProcRRA" .And. cFieldLay2 == "nrProcRRA") .or. cFieldLay2 == "nrProcJud"
		cAlias   := "C93" 
		cCmpTab1 := "C93_TPPROC"
		cCmpTab2 := "C93_NRPROC"                            
		cFonte   := "TAFA285"		
		nOrder   := 6 
		
		
	//Processo E-Social ( Tabela CMW )             
	ElseIf (cFieldLay1 == "tpInscAdvogado" .And. cFieldLay2 == "nrInscAdvogado") 
		cAlias   := "CMW" 
		cCmpTab1 := "CMW_TPINSC"
		cCmpTab2 := "CMW_NRINSC"                            
		cFonte   := "TAFA285"		
		nOrder   := 4					
	
	//Processo E-Social ( Tabela C93 )             
	ElseIf (cFieldLay1 == "nrProcJud")
		cAlias   := "C93" 
		cCmpTab1 := "C93_NRPROC"                            
		nOrder   := 5 
		
	//Matrícula ( Tabela CUP )                     
	ElseIf (cFieldLay1 == "matricula")
		cAlias   := "CUP"
		cCmpTab1 := "CUP_MATRIC"                            
		nOrder   := 3
		
	EndIf

	DbSelectArea( cAlias )
	(cAlias)->( DbSetOrder( nOrder ) )

	//Para o Funcionario,           
	//devemos procurar nos 3 eventos
	//S2100                         
	//S2200                         
	//S2600                         
	If (cFieldLay1 == "cpfTrab" .And. cFieldLay2 == "matricula");
	   .Or. (cFieldLay1 == "cpfTrab" .And. Empty(AllTrim(cFieldLay2)));
	   .Or. (Empty(Alltrim(cFieldLay1)) .And. cFieldLay2 == "matricula") 
	                                                               
		If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + "S2100" + cAtivo ) )
			cId := (cAlias)->&( cAlias + "_ID" )	
	    ElseIf (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + "S2200" + cAtivo ) )
			cId := (cAlias)->&( cAlias + "_ID" )		    
	    ElseIf cFieldLay2 != "matricula" .And. (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + "S2600" + cAtivo ) )
			cId := (cAlias)->&( cAlias + "_ID" )		    
	    EndIf                         
	    
	    If (cFieldLay2 == "matricula") .And. !Empty(cId)
	    	("CUP")->(DBSetOrder(1))
	    	lFindCUP := .F.
	    	cCmpCPF := (cAlias)->C9V_CPF
			While ( ((cAlias)->(!Eof())) .And. ((cAlias)->C9V_CPF == SubStr(cCmpCPF,1,11)) .And. (!(lFindCUP)))
				lFindCUP := (("CUP")->( MsSeek( xFilial( "CUP" ) + (cAlias)->C9V_ID + (cAlias)->C9V_VERSAO + cInfo2 ) ))
	    		If !lFindCUP //Só dou o next se não encontrar, evitando disposicionar caso encontre.
					(cAlias)->(DBSkip())
				EndIf
			EndDo 
	    	If !lFindCUP 
				cId := ""
			EndIf
	    EndIf
	    
	//Verifico se o Seek eh chave composta
	ElseIf !Empty( cCmpTab1 ) .And. !Empty( cCmpTab2 )
		
		If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + Padr( cInfo2, TamSx3(cCmpTab2)[1] ) + cAtivo ) )
			cId := (cAlias)->&( cAlias + "_ID" )
		EndIf
		     
	Else
		
		If (cAlias)->( MsSeek( xFilial( cAlias ) + Padr( cInfo1, TamSx3(cCmpTab1)[1] ) + cAtivo ) )
			cId := (cAlias)->&( cAlias + "_ID" )
		EndIf
		     		
	EndIf
	
	//Caso nao tenha encontrado o ID com a chave informada deve-se realizar
	//a inclusao do registro na tabela de referencia para que seja gerado um ID
	//e assim atribuido a tabela principal, caso nao exista o tratamento para
	//o alias encontrado sera gravado no campo o codigo 'ERR' + o codigo enviado
	If Empty( cId )  .And. (!Empty(cInfo1) .Or. !Empty(cInfo2))		
		If cAlias == "C93"     
			aGrvInfo := { { "C93_TPPROC", cInfo1 }, { "C93_NRPROC", cInfo2 } } 
			cId := FGrvTabAux( cFonte, cAlias, aGrvInfo,aInfComp )
		ElseIf cAlias == "C8R"
			aGrvInfo := {{ "C8R_CODRUB", cInfo1 }} 	   
		   	cId := FGrvTabAux( cFonte, cAlias, aGrvInfo,aInfComp )
		ElseIf cAlias == "C9F"
			aGrvInfo := {{ "C9F_CPF", cInfo1 }} 	   
		   	cId := FGrvTabAux( cFonte, cAlias, aGrvInfo,aInfComp )	
		ElseIf cAlias == "C9A"
			aGrvInfo := {{ "C9A_CODIGO", cInfo1 }}  
		   	cId := FGrvTabAux( cFonte, cAlias, aGrvInfo,aInfComp )	
		ElseIf cAlias == "CM7"
			aGrvInfo := {{ "CM7_CODIGO", cInfo1 }} 	   
		   	cId := FGrvTabAux( cFonte, cAlias, aGrvInfo,aInfComp )
		ElseIf cAlias == "C8B"
						
			aGrvInfo := {{ "C8B_FUNC", cInfo1 }, { "C8B_DTASO", SToD( cInfo2 ) }}  	   
		   	cId := FGrvTabAux( cFonte, cAlias, aGrvInfo, aInfComp )
		   	
		Else 
			cId := cTxtErr + cInfo1
		EndIf              	
	EndIf					
EndIf	    

//Zerando os arrays e os Objetos utilizados no processamento
aSize( aGrvInfo, 0 )
aGrvInfo := Nil

aSize( aInfComp, 0 )
aInfComp := Nil

Return ( cId ) 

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
If !(cAlias $ 'C9F|C9A|CM7')
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_VERSAO", xFunGetVer())  
EndIf

For nlI := 1 To Len( aGrava )
	oModel:LoadValue( "MODEL_" + cAlias, aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] ) 
Next   

If Len( aInfComp ) > 0
	If (cAlias $ 'C9F|C9A|CM7')
		For nlI := 1 To Len( aInfComp )
			oModel:LoadValue( "MODEL_" + cAlias, aInfComp[ nlI, 1 ], aInfComp[ nlI, 2 ] ) 
		Next nlI 
	ElseIf cAlias = 'C93'
		For nlI:=1 To Len( aInfComp )
			If aInfComp[ nlI, 01 ] == 'extDecisao'
	 			oModel:LoadValue( "MODEL_" + cAlias, 'C93_EPROCC', aInfComp[ nlI, 02 ] )
	 		EndIf
	 	Next
	ElseIf cAlias = 'C8B'
		For nlI := 1 To Len( aInfComp )
			oModel:LoadValue( "MODEL_" + SubStr( aInfComp[ nlI, 1 ], 1, 3 ), aInfComp[ nlI, 1 ], aInfComp[ nlI, 2 ] ) 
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

@return 
( Nil )                         			 

@author Rodrigo Aguilar

@since 25/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FAltRegAnt( cAlias, cOper )

Default cOper      := "2"

If RecLock( cAlias, .F. )
	(cAlias)->&( cAlias + "_ATIVO"  ) := cOper
	(cAlias)->( MsUnlock() )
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
Function TAFRegStat( nOpc, cAlias, aChave, nInd, cId, cVerAnt, aIncons, cProtocolo, lRegTrans, cEvento, nIndIDVer, cChave, oModel, aDatas, lRuleEvCad, aNewData, cMatTrab )
      
Local cTags   := ""
Local cInfo   := ""   

Local nlY      := 0
Local lFindReg := .T.
Local lFindCod := .F.
Local lEvAlt   := .F.

Default cChave := ""
Default cMatTrab := ""

//Monta a chave para buscar as informacoes
For nlY := 1 To Len( aChave )
	cInfo  := FTafGetVal(  aChave[ nlY, 3 ], aChave[ nlY, 1 ], aChave[ nlY, 4 ], @aIncons, .F., ,aChave[ nlY, 2 ] )
	cTags  += Alltrim( aChave[ nlY, 3 ] ) +  ", "  		
	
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

If nOpc == 4
	lEvAlt := .T.
EndIf

If !Empty( cChave )                	
	DbSelectArea( cAlias )	
	(cAlias)->( DbSetOrder( nInd ) )
	If (cAlias)->( MsSeek( xFilial( cAlias ) + cChave + "1" ) )
	    
		//Caso seja um evento cadastral ( Possui Data Inicial e Final de Vigencia ), deve-se
		//verificar se a chave informada possui um periodo em aberto
		If lRuleEvCad 
			lFindReg := TafVldPer( cAlias, cChave, @oModel, aChave, @aDatas ) 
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
				If !( (cAlias)->&( cAlias + "_STATUS") ) $ ( "2|3|4" )
		
					//Inclusao
					If AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "I"						
		
						If nOpc == 3
							nOpc := 4 				//Altera mantendo o Evento como "I"					
							
						ElseIf nOpc == 4            
							nOpc    := 4			//Altera mantendo o Evento como "I"
							
						ElseIf nOpc == 5
							nOpc := 5               //Deleta o registro fisicamente
							
						EndIf
		
				
					//Alteracao	
					ElseIf AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "A"
	
						If nOpc == 3
							cEvento := "A" 		   
							nOpc    := 4			//Altera mantendo o Evento como "A"					
							
						ElseIf nOpc == 4
							cEvento := "A"         
							nOpc    := 4			//Altera mantendo o Evento como "A"
							
						ElseIf nOpc == 5					
							cChave := (cAlias)->&( cAlias + "_ID" + "+" + cAlias + "_VERANT" )
							TAFRastro( cAlias, nIndIDVer, cChave, .T. )	//Reabro o registro anterior					
							nOpc := 5								//Excluo o registro fisicamente
							
						EndIf
					
					//Exclusao 
					ElseIf AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "E"
						
						If nOpc == 3
							nOpc    := 3				//Inclui novo registro com Evento "I"	
							
						ElseIf nOpc == 4
							cEvento := "A"
							nOpc    := 4			    //Altera mentendo evento como "A"
							
						ElseIf nOpc == 5
							nOpc    := 9				//Quando se tratar da exclusao de um registro jah excluido nao se deve ter nenhuma acao, sendo assim
						EndIf                           //retorno 9 para encerrar o processamento
						
					EndIf			
																					
				//Registro ja transmitido
				Else  
					lRegTrans  := .T.           
					cId        := (cAlias)->&(cAlias + "_ID" )
					cVerAnt    := (cAlias)->&(cAlias + "_VERSAO" )			
					cProtocolo := (cAlias)->&(cAlias + "_PROTUL" )			
		
		
					//Inclusao
					If AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "I"
					
						If nOpc == 3
							cEvento := "A"
							nOpc    := 4  		//Inclui novo registro com evento "A"					
							
						ElseIf nOpc == 4
							cEvento := "A"
							nOpc    := 4		//Inclui novo registro com evento "A"	
							
						ElseIf nOpc == 5
							cEvento := "E"					
							nOpc := 5           //Inclui novo registro com evento "E"
							
						EndIf
		
					//Alteracao
					ElseIf AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "A"			
	
						If nOpc == 3
							cEvento := "A"			//Inclui novo registro com Evento "A"
							
						ElseIf nOpc == 4
							cEvento := "A"          //Inclui novo registro com Evento "A"
							
						ElseIf nOpc == 5
							cEvento := "E"          
							nOpc := 5				//Inclui novo registro com evento "E"
							
						EndIf
					
					//Exclusao 
					ElseIf AllTrim((cAlias)->&( cAlias + "_EVENTO" )) == "E"
						If nOpc == 3
							cEvento := "I"
							nOpc    := 3				//Inclui novo registro com Evento "I"	
							
						ElseIf nOpc == 4
							cEvento := "I"
							nOpc    := 3			   //Inclui novo registro com Evento "I"
							
						ElseIf nOpc == 5
							cEvento := "E"
							nOpc    := 5				//Inclui novo registro com dados do registro original com Evento "E"							
							
						EndIf
					EndIf			
												
					//Alteracao direta
					If nOpc == 3 .Or. nOpc == 4
						nOpc := 6  
								
					//Exclusao direta
					ElseIf nOpc == 5
						nOpc := 7
						
					EndIf           				
				EndIf   						
			Else         
			    
			    //Caso nao possua regisro em aberto para a chave informada deve ser realizada
			    //a inclusao de um novo registro
				nOpc := 3
			EndIf 
			
			//Apos verificar qual a operacao que sera realizada pelo evento
			//eu verifico se se trata de um eveto cadastral, se sim, devo
			//realizar a alteracao dos valor da data inicial e final do mesmo
			If lRuleEvCad
				xAltDates( cAlias, nOpc, @aDatas, lEvAlt, aNewData, aChave )
			EndIf
			
		EndIf		    											
	Else 
	   
	   If !Empty(cMatTrab)
	   		//Se for um evento de cadastramento/alterações do funcionário
	   		//Verifica se a matricula já existe para outro funcionário;
	   	   TafExtMat(cChave, cMatTrab, @nOpc, @aIncons)
	   EndIf  
		//Mesmo quando nao for encontrado o registro preciso chamar a funcao abaixo
		//para eventos cadastraia, garantindo assim que sejam gravadas para o mesmo as
		//suas datas iniciais e finais
		If lRuleEvCad 
			lFindReg := TafVldPer( cAlias, cChave, @oModel, aChave, @aDatas ) 
		EndIf
			       
		//Caso seja enviado um evento de alteracao para um registro
		//que nao exista no TAF deve ser realizada a inclusao      
		If nOpc == 4
			nOpc := 3			
		EndIf						
	EndIf   
Else
	Aadd ( aIncons, "A(s) Tag(s) " + Iif( Empty( cTags), "<eSocial>", Substr( cTags, 1, Len( cTags ) - 2 ) ) + " são obrigatórias e não " +;
				    "foram informadas" ) 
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
Function TAFRastro( cAlias, nIndice, cChave, lInatRgAnt )

Local aArea := {}    
Local lRet  := .F.

aArea := (cAlias)->( GetArea() )

DbSelectArea( cAlias )
(cAlias)->( DbSetOrder( nIndice ) )
If (cAlias)->( MsSeek( xFilial( cAlias ) + cChave ) )
	lRet  := .T.
	If lInatRgAnt
		FAltRegAnt( cAlias, "1" )
	EndIf
EndIf

RestArea( aArea )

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
/*/{Protheus.doc} xTafSlice

Funcao

@param

@author Demetrio Fontes De Los Rios

@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xTafSlice( cAlias, cTopSelec, cIDThread, cBancoDB, lExecUpd, cAliasTrb, lVldCompl, nHandleST1 , aCodFil )

Local cQuery		:=	""
Local cBanco		:=	Upper( AllTrim( TcGetDB() ) )
Local aTopInfo	:=	FwGetTopInfo()
Local cMvTAFTDB	:=	GetNewPar( "MV_TAFTDB", aTopInfo[04] )		//Parametro MV_TAFTDB  - TOP DATABASE DO ERP
Local cMvTAFTALI	:=	GetMV( "MV_TAFTALI" )						//Parametro MV_TAFTALI - TOP ALIAS DO ERP
Local nMvTAFPort	:=	GetNewPar( "MV_TAFPORT", aTopInfo[03] )	//Parametro MV_TAFPORT - PORTA DO DBACCESS - DEFAULT PORTA CORRENTE
Local nHandleTAF	:=	AdvConnection()
Local nHandleST1	:=	0
//Local aCodFil		:= TAFCodFilErp()
Local cCodFil		:= ""
Local nX			:= 0

Default cTopSelec		:=	"100"
Default lExecUpd	  	:=	.T.
Default cAliasTrb	  	:=	""
Default lVldCompl  	:= .T.
Default nHandleST1 	:= 0

//Tratamento para quando o MV_TAFPORT estiver 0 pegar o valor corrente da base de dados
if nMvTAFPort == 0 
	nMvTAFPort := aTopInfo[03]
endif

//atribuo as filiais ( TAFFIL ) relacionadas a empresa que executou o Job a uma string
//que sera utilizada na clausula WHERE
for nX := 1 to len( aCodFil )
	cCodFil	+=	"'" + allTrim( aCodFil[ nX ] ) + "', "
next nX

//retiro os dois ultimos caracteres ", "
cCodFil	:=	subStr( cCodFil , 1 , len( cCodFil ) - 2 )

If Len(aCodFil) == 0
	ConOut(PROCNAME() +  " - Tabela C1E sem cadastro de filiais. " )
	//Tratamento para evitar erro na Clausula IN (SQL)
	cCodFil := IIf (Empty(Alltrim(cCodFil)),"''",cCodFil)
EndIf 

If cAlias == "TAFST1"
	nHandleST1 := TcLink( cMvTAFTDB + "/" + cMvTAFTALI, aTopInfo[1], nMvTAFPort )

	If nHandleST1 < 0
		xTAFMsgJob( "Falha ao conectar com " + AllTrim( cMvTAFTDB ) + "/" + AllTrim( cMvTAFTALI ) + " em " + aTopInfo[1] )
	EndIf

	cBanco := AllTrim( cMvTAFTDB )
EndIf

If lExecUpd

	If cAlias == "TAFST2"

		cQuery := FSliceQry( lExecUpd, cTopSelec, cAlias, cBanco, .F. , cCodFil, lVldCompl )

		cUpdt := "UPDATE " + cAlias + " "
		cUpdt += "SET TAFSTATUS = '3' "  							 //"SET " + cAlias + ".TAFSTATUS = '3' "
		cUpdt += "  ,TAFIDTHRD = '" + cIdThread + "' "  			 //"  , " + cAlias + ".TAFIDTHRD = '" + cIdThread + "' "
		cUpdt += "WHERE R_E_C_N_O_ IN ( " + cQuery + " ) " 		 //"WHERE " + cAlias + ".R_E_C_N_O_ IN ( " + cQuery + " ) "

		If TCSQLExec( cUpdt ) >= 0
			xTAFMsgJob( "Update Realizado..." )
			TCSQLExec( "COMMIT" )
		Else
			xTAFMsgJob( "Erro... " + TCSQLError() + " -> " + cUpdt )
		EndIf

	EndIf

	cQuery := FSliceQry( lExecUpd, cTopSelec, cAlias, cBanco, .T. , cCodFil, lVldCompl)

	//Monta Update
	cUpdt := "UPDATE " + cAlias + " "
	cUpdt += "SET " + "TAFSTATUS = '2' "
	cUpdt += "  , " + "TAFIDTHRD = '" + cIdThread + "' "
	cUpdt += "WHERE " + "R_E_C_N_O_ IN ( " + cQuery + " ) "
	
	//Executa Update
	If TCSQLExec( cUpdt ) >= 0
		xTAFMsgJob( "Update Realizado..." )
		TCSQLExec( "COMMIT" )
	Else
		xTAFMsgJob( "Erro... " + TCSQLError() + " -> " + cUpdt )
	EndIf

Else
	cQuery := FSliceQry( lExecUpd, cTopSelec, cAlias, cBanco, .T. , cCodFil, lVldCompl )
	cQuery := ChangeQuery( cQuery )
	DBUseArea( .T., "TOPCONN", TCGenQry( ,, cQuery ), cAliasTrb, .T., .F. )
EndIf

Return()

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
Static Function FSliceQry( lExecUpd, cTopSelec, cAlias, cBanco, lProc , cCodFil, lVldCompl )

Local cQuery	:=	""

Default lVldCompl:= .T.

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
	cQuery += "WHERE TAF2.TAFSTATUS " + Iif( lProc, "", "NOT" ) + " IN ( " + cStsReady + ", '8' )"
Else
	cQuery += "WHERE ( TAF2.TAFSTATUS = '6' OR TAF2.TAFSTATUS = '7' OR TAF2.TAFSTATUS = '8' OR TAF2.TAFSTATUS = '9' ) "
EndIf

// Validação não sera efetuada na chamada do job 0
If lVldCompl 
	cQuery += "AND TAF2.TAFFIL IN ( " + cCodFil + " ) " //Busca o Codigo 08 pois caso tenha sido cadastrado o complemento de empresa no TAF informacao pode ser integrada.
Endif

cQuery += "AND TAF2.TAFCODMSG IN ( '1', '2', '3' ) "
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

	
	If IPCWaitEx( cSemaphore, nTimeOut 	, 	@uParm01,;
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
Local cLayValid	:= "1000|1010|1020|1030|1040|1050|1060|1070|1080" +;
					   "1100|1200|1300|1310|1320|1330|1340|1350|1360|1370|1380|1390|1399|1400|1800" +;//Layouts mensais
					   "2100|2200|2220|2240|2260|2280|2300|2320|2325|2330|2340|2345|" +; //Layouts Eventuais
				   	   "2360|2365|2400|2405|2420|2440|2600|2620|2680|2800|2820|2900|"        

Local aFuncXLay	:= { {"TAF050Grv","TAF050Vld", "TAF050Xml","C1E"} ,; 	// 01 - 1000
						{"TAF232Grv","TAF232Vld", "TAF232Xml","C8R"} ,; 	// 02 - 1010
						{"TAF246Grv","TAF246Vld", "TAF246Xml","C99"} ,; 	// 03 - 1020
						{"TAF235Grv","TAF235Vld", "TAF235Xml","C8V"} ,; 	// 04 - 1030
						{"TAF236Grv","TAF236Vld", "TAF236Xml","C8X"} ,; 	// 05 - 1040
						{"TAF238Grv","TAF238Vld", "TAF238Xml","C90"} ,; 	// 06 - 1050
						{"TAF253Grv","TAF253Vld", "TAF253Xml","C92"} ,; 	// 07 - 1060
						{"TAF245Grv","TAF245Vld", "TAF245Xml","C93"} ,; 	// 08 - 1070
						{"TAF248Grv","TAF248Vld", "TAF248Xml","C8W"} ,; 	// 09 - 1080
						{"TAF249Grv","TAF249Vld", "TAF249Xml","C8Y"} ,; 	// 10 - 1100
						{"TAF250Grv","TAF250Vld", "TAF250Xml","C91"} ,; 	// 11 - 1200
						{"TAF285Grv","TAF285Vld", "TAF285Xml","CRW"} ,; 	// 12 - 1300
						{"TAF271Grv","TAF271Vld", "TAF271Xml","CMN"} ,; 	// 13 - 1310
						{"TAF288Grv","TAF288Vld", "TAF288Xml","CMN"} ,; 	// 14 - 1320
						{"TAF289Grv","TAF289Vld", "TAF289Xml","CMN"} ,; 	// 15 - 1330
						{"TAF290Grv","TAF290Vld", "TAF290Xml","CMN"} ,; 	// 16 - 1340
						{"TAF272Grv","TAF272Vld", "TAF272Xml","CMR"} ,; 	// 17 - 1350
						{"TAF252Grv","TAF252Vld", "TAF252Xml","C8Q"} ,; 	// 18 - 1360
						{"TAF255Grv","TAF255Vld", "TAF255Xml","C9B"} ,; 	// 19 - 1370     
						{"TAF239Grv","TAF239Vld", "TAF239Xml","CRR"} ,; 	// 20 - 1380
						{"TAF292Grv","TAF292Vld", "TAF292Xml","CRV"} ,; 	// 21 - 1390
						{"TAF303Grv","TAF303Vld", "TAF303Xml","CUO"} ,; 	// 22 - 1399
						{"TAF274Grv","TAF274Vld", "TAF274Xml","CMX"} ,; 	// 23 - 1400
						{"TAF298Grv","TAF298Vld", "TAF298Xml","CRS"} ,; 	// 24 - 1800
						{"TAF256Grv","TAF256Vld", "TAF256Xml","C9V"} ,; 	// 25 - 2100
						{"TAF278Grv","TAF278Vld", "TAF278Xml","C9V"} ,; 	// 26 - 2200
						{"TAF275Grv","TAF275Vld", "TAF275Xml","CRA"} ,; 	// 27 - 2220
						{"TAF276Grv","TAF276Vld", "TAF276Xml","CRB"} ,; 	// 28 - 2240
						{"TAF257Grv","TAF257Vld", "TAF257Xml","CM0"} ,; 	// 29 - 2260
						{"TAF258Grv","TAF258Vld", "TAF258Xml","C8B"} ,; 	// 30 - 2280
						{"TAF259Grv","TAF259Vld", "TAF259Xml","CM4"} ,; 	// 31 - 2300
						{"TAF261Grv","TAF261Vld", "TAF261Xml","CM6"} ,; 	// 32 - 2320
						{"TAF281Grv","TAF281Vld", "TAF281Xml","CRE"} ,; 	// 33 - 2325
						{"TAF291Grv","TAF291Vld", "TAF291Xml","CRF"} ,; 	// 34 - 2330
						{"TAF260Grv","TAF260Vld", "TAF260Xml","CM5"} ,; 	// 35 - 2340
						{"TAF287Grv","TAF287Vld", "TAF287Xml","CRH"} ,; 	// 36 - 2345
						{"TAF264Grv","TAF264Vld", "TAF264Xml","CM9"} ,; 	// 37 - 2360
						{"TAF282Grv","TAF282Vld", "TAF282Xml","CRI"} ,; 	// 38 - 2365
						{"TAF263Grv","TAF263Vld", "TAF263Xml","CM8"} ,; 	// 39 - 2400
						{"TAF286Grv","TAF286Vld", "TAF286Xml","CRG"} ,; 	// 40 - 2405
						{"TAF268Grv","TAF268Vld", "TAF268Xml","CRK"} ,; 	// 41 - 2420
						{"TAF265Grv","TAF265Vld", "TAF265Xml","CMC"} ,; 	// 42 - 2440
						{"TAF279Grv","TAF279Vld", "TAF279Xml","C9V"} ,; 	// 43 - 2600
						{"TAF277Grv","TAF277Vld", "TAF277Xml","CRC"} ,; 	// 44 - 2620
						{"TAF280Grv","TAF280Vld", "TAF280Xml","CRD"} ,; 	// 45 - 2680
						{"TAF266Grv","TAF266Vld", "TAF266Xml","CMD"} ,; 	// 46 - 2800
						{"TAF267Grv","TAF267Vld", "TAF267Xml","CMF"} ,; 	// 47 - 2820
						{"TAF269Grv","TAF269Vld", "TAF269Xml","CMJ"} } 	// 48 - 2900
						
						
Default nOpc := 1 	// Default opcao de integracao 


// Verifica se Layout é valido.
If cLayout$cLayValid                           
	// Utilizando Case com posicoes fixas definidas para evitar aScan 
	Do Case     
		Case cLayout$"1000"
			cFunction 	:= aFuncXLay[nS1000,nOpc]
			cTagEvt		:= "/evtInfoEmpregador/infoEmpregador"
		Case cLayout$"1010"
			cFunction := aFuncXLay[nS1010,nOpc]    
			cTagEvt		:= "/evtTabRubrica/infoRubrica"
		Case cLayout$"1020"
			cFunction := aFuncXLay[nS1020,nOpc] 
			cTagEvt		:= "/evtTabLotacao/infoLotacao"
		Case cLayout$"1030"
			cFunction := aFuncXLay[nS1030,nOpc] 
			cTagEvt		:= "/evtTabCargo/infoCargo"
		Case cLayout$"1040"
			cFunction := aFuncXLay[nS1040,nOpc] 
			cTagEvt		:= "/evtTabFuncao/infoFuncao"
		Case cLayout$"1050"
			cFunction := aFuncXLay[nS1050,nOpc] 
			cTagEvt		:= "/evtTabHorContratual/infoHorContratual"
		Case cLayout$"1060"
			cFunction := aFuncXLay[nS1060,nOpc] 
			cTagEvt		:= "/evtTabEstab/infoEstab"
		Case cLayout$"1070"
			cFunction := aFuncXLay[nS1070,nOpc] 
			cTagEvt		:= "/evtTabProcesso/infoProcesso"
		Case cLayout$"1080"
			cFunction := aFuncXLay[nS1080,nOpc] 
			cTagEvt		:= "/evtTabOperPortuario/infoOperPortuario"
		Case cLayout$"1100"
			cFunction := aFuncXLay[nS1100,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"1200"
			cFunction := aFuncXLay[nS1200,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"1300"
			cFunction := aFuncXLay[nS1300,nOpc] 
			cTagEvt		:= "/"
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
		Case cLayout$"1350"
			cFunction := aFuncXLay[nS1350,nOpc] 
			cTagEvt		:= "/"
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
		Case cLayout$"1399"
			cFunction := aFuncXLay[nS1399,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"1400"
			cFunction := aFuncXLay[nS1400,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"1800"
			cFunction := aFuncXLay[nS1800,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"2100"
			cFunction := aFuncXLay[nS2100,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"2200"
			cFunction := aFuncXLay[nS2200,nOpc]
			cTagEvt		:= "/"
		Case cLayout$"2220"
			cFunction := aFuncXLay[nS2220,nOpc] 			
			cTagEvt		:= "/"
		Case cLayout$"2240"
			cFunction := aFuncXLay[nS2240,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"2260"
			cFunction := aFuncXLay[nS2260,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"2280"
			cFunction := aFuncXLay[nS2280,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"2300"
			cFunction := aFuncXLay[nS2300,nOpc] 
			cTagEvt		:= "/"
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
		Case cLayout$"2360"
			cFunction := aFuncXLay[nS2360,nOpc] 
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
		Case cLayout$"2680"
			cFunction := aFuncXLay[nS2680,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"2800"
			cFunction := aFuncXLay[nS2800,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"2820"
			cFunction := aFuncXLay[nS2820,nOpc] 
			cTagEvt		:= "/"
		Case cLayout$"2900"
			cFunction := aFuncXLay[nS2900,nOpc] 
			cTagEvt		:= "/"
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
oMode  - Modelo que esta senfo manutenido
aChave - Array com a chave dos registros 
aDatas - Array com a data de vigencia do codigo

@author Rodrigo Aguilar

@since 24/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TafVldPer( cAlias, cChave, oModel, aChave, aDatas )

Local cNameCmp    := ''
Local dOldEndDate := ''  
Local lRet        := .F.
Local nTamMax     := 3  
Local aArea       := (cAlias)->( GetArea() )

Local cDtIni	:= ""
Local cDtFim	:= ""
aDatas[ 01 ] := dDataBase  //Quando Informado apenas o codigo a data inicial sera a data base
aDatas[ 02 ] := CToD( '' ) 	//Quando nao encontrada a chave do registro a data final sera vazia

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
		
	Case cAlias == 'C93'
		cNameCmp := 'C93_TPPROC + C93_NRPROC'
		nTamMax  := 4
		
	Case cAlias == 'C8W'
		cNameCmp := 'C8W_CNPJOP'	
			
End Case      

//Chave Completa ( Codigo + Data Inicial + Data Final )
If Len( aChave ) == nTamMax
	cNameCmp  += ( " + " + cAlias + "_DTINI + " + cAlias + "_DTFIN " )
	aDatas[ 01 ] := CtoD("01/" + Substr( aChave[ nTamMax - 1, 3 ],1,2 ) + "/" + Substr(aChave[ nTamMax - 1, 3 ],3,4 ))
	aDatas[ 02 ] := LastDate( CtoD("01/" + Substr( aChave[ nTamMax, 3 ],1,2) + "/" + Substr(aChave[ nTamMax, 3 ],3,4)))

//Chave composta por codigo + Data Inicial
ElseIf Len( aChave ) == ( nTamMax - 1 )
	cNameCmp  += ( " + " + cAlias + "_DTINI " )
	aDatas[ 01 ] := CtoD("01/" + Substr( aChave[ nTamMax - 1, 3 ],1,2 ) + "/" + Substr(aChave[ nTamMax - 1, 3 ],3,4 ))	 
	
EndIf
 	
While (cAlias)->( !Eof() ) .And. cChave == (cAlias)->&( cNameCmp ) .And.;
	   (cAlias)->&( cAlias + '_ATIVO' ) == '1'            

	cDtIni := CtoD("01/" + Substr((cAlias)->&(cAlias + '_DTINI'),1,2) + "/" + Substr((cAlias)->&(cAlias + '_DTINI'),3,4))
	cDtFim := LastDate(CtoD("01/" + Substr((cAlias)->&(cAlias + '_DTFIN'),1,2) + "/" + Substr((cAlias)->&(cAlias + '_DTFIN'),3,4)))

	//Verifica se existe periodo em aberto para a data inicial e final informadas
	If  cDtIni <= aDatas[ 01 ] .And. ( Empty( cDtFim ) .Or. cDtFim >= aDatas[ 01 ] )
	
		lRet := .T.
		Exit		
	EndIf
	
	(cAlias)->( DbSkip() )
EndDo         

//Caso nao encontre o periodo para a data inicial e final eu volto a Area para
//que o regisro encontrado primeiramente no seek da funcao chamadora seja
//alterado
If !lRet
	RestArea( aArea ) 
	lRet := .T.
EndIf

Return ( lRet )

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

Funcao para alterar as Datas Iniciais e Finais dos registros do 
E-Social

@param	  
cAlias    - Alias da Tabela
nOpc      - Opcao de Operacao escolhida pelo usuario
aDatas    - Array com a Data Inicial e Final do registro
lEvAlt    - Informa quando for evento de alteracao
aNewData  - Conteudo da tag novaValidade para operacoes da alteracao de eventos cadastrais
aChave    - Conteudo da chave enviada na integracao

@author Rodrigo Aguilar

@since 31/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xAltDates( cAlias, nOpc, aDatas, lEvAlt, aNewData, aChave )

If lEvAlt
	aDatas := aClone(aNewData)
EndIf

//Caso seja uma opercao de inclusao / Alteracao de registro jah trasmitido
//deve-se guardar o valor da data final corrente e em seguida altera-lo 
//de acordo com a regra abaixo
If (nOpc == 3 .Or. nOpc == 6) .and. Len( aChave ) == 1
	RecLock( cAlias, .F. )

		//Caso a Database -1 seja maior do que a data de inicio de vigencia do registro
		If ( dDataBase - 1 ) > (cAlias)->&( cAlias + '_DTINI'  ) 
			(cAlias)->&( cAlias + '_DTFIN' ) :=  ( dDataBase - 1 ) 

		//Caso contrario utilizo a mesma data de inicio para finalizar o evento
		Else
			(cAlias)->&( cAlias + '_DTFIN' ) :=  (cAlias)->&( cAlias + '_DTINI' )
		EndIf
	(cAlias)->( MsUnlock() )									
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
Function xTAFCmpUnq( aCmpUnq , aAliasUnq , cCampo )

Local nPos			:= 0
Local cChvUniq 	:= "" 
Local cSX2Alias 	:= "SX2"
Local lRet			:= .F. 
Local cExcecao	:= "|C35_MODBC|C2F_CODSER|C35_CST|C2F_CST|CH5_CODCUS|CAD_CODCUS|CAF_CODCUS|CEQ_CODCUS|CHT_CODCUS|CET_CTACP|T19_CODPAR|C1F_VALIDA|C4U_SERIE|C6Z_CODCTA|C3N_NRPROC|CHB_NUMARQ|LEH_NRPROC|LEH_DOCARR|LEQ_SUBSER|C5B_CODPAR|C23_NDRAW|C26_SUBSER|C3A_DESPAC|C32_CCLASS|C2V_SUBSER|C2V_CODITE|C2U_NRPROC|C2T_IDTMOT|C2K_IDTMOT"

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
		If (cSX2Alias)->(MsSeek(aAliasUnq))	
			// Adiciona para array de cache da sessao 
			cChvUniq := AllTrim((cSX2Alias)->X2_UNICO)
			aAdd(aCmpUnq,{aAliasUnq,cChvUniq})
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
Local aErrChav      := {}
Local aErrIntr	    := {}
Local cSeparador	:= "|"
Local cLine			:= ""
Local cPessoa 		:= ""
Local cTpPessoa		:= ""
Local cCGC 			:= ""
Local cCPF			:= ""
Local cInscr		:= ""
Local cCodMun		:= ""
Local cSuframa		:= ""
Local cEndereco		:= ""
Local cUF 			:= ""
Local cFax			:= ""
Local cCodPart		:= ""
Local lRet 			:= .F.
Local lIntegT005	:= .F.

DEFAULT cLayInteg	:= ""
DEFAULT nOpc 		:= Iif(Altera,4,Iif(Inclui,3,Iif(Deleta,5,2)) )
DEFAULT cFil		:= cFilAnt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida Ambiente - Realiza Integracao somente se Atualizado  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("TAFVldAmb") .And. TAFVldAmb("1")	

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
		&("M->"+_cAlias+"_CODPAIS")				    + cSeparador +; // 04 - COD PAIS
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
		
 		aDadosST2 := FLine2Array(AllTrim(cLine),SubSTR(cLayInteg,1,4),nOpc)
 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Unidade de Medidas                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cLayInteg $ "T005"  

		dbSelectArea("C1J")
		C1J->(dbSetOrder(1))
		
		dbSelectArea("SAH")
		SAH->(dbSetOrder(1))

		If AliasIndic("C1J") // Verifica se existe tabela C1J - Unidade de medida do TAF
			// Verifica se a unidade de medida do produto consta no TAF
			If (lIntegT005 := !(C1J->(MsSeek(xFilial("C1J")+M->B1_UM ))))
				// Se não existir, posiciona no cadastro de unidade de medida SAH
				// para integração
				lIntegT005 := SAH->(MsSeek( xFilial("SAH") + M->B1_UM ) )
			EndIf
		EndIF
		
		cLine := ""
		cLine :=  cSeparador + cLayInteg + cSeparador + ;
		Iif(lIntegT005,SAH->AH_UNIMED, M->AH_UNIMED ) + cSeparador + ;
		Iif(lIntegT005,SAH->AH_DESCPO, M->AH_DESCPO ) + cSeparador + CRLF
		
		aDadosST2 := FLine2Array(cLine,cLayInteg,nOpc)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Produto                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cLayInteg $ "T007"
		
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
		M->B1_CODISS 						+ cSeparador +;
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
		If AIF->(MsSeek(cFilAnt+M->B1_COD),.T.)
			
			// ----------------------------
			// T007AA
			While AIF->( !Eof() .And. cFilAnt+M->B1_COD == AIF_FILIAL+AIF_FILTAB+AIF_TABELA+AIF_CODPRO)
				
				cLine += cSeparador + cLayInteg+"AA"+ cSeparador +;
				DtoS(AIF->AIF_DATA)                 + cSeparador +;
				FDeParaTAF("SB1_AIF", {AllTrim(AIF->AIF_CAMPO),AIF->AIF_CONTEU}) + cSeparador +;
				AIF->AIF_CONTEU                     + cSeparador + CRLF
				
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
	TAFProcLine( .T. , "" , cFil , aDadosST2 , /*aRecInt*/ , /*aRecErr*/ , @aErrChav , @aErrIntr , @aIncons , cLayInteg )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusao e Alteracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == 3 .Or. nOpc == 4
		
		If !Empty( aErrChav ) .Or. !Empty( aErrIntr )
			Conout("Atenção! - Não foi possível incluir o "+cLayInteg+" no TAF - TOTVS Automação Fiscal")
		Else
			lRet := !Empty(aIncons)
		Endif
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Exclusao ³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	ElseIf nOpc == 5
			
		If !Empty( aErrChav ) .or. !Empty( aErrIntr )
			Conout("Atenção! - Não foi possível excluir o "+cLayInteg+" no TAF - TOTVS Automação Fiscal")
		Endif
				
	EndIf

Else
	
	aAdd( aIncons , "Não foi possível integrar com o TAF - Ambiente desatualizado." )

	ConOut( "Tentativa de integração com TAF: Não foi possível integrar com o TAF - Ambiente desatualizado.")
	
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

@return lRet - Boleano que indica integracao com o TAF

@author Demetrio Fontes de Los Rios

@since

@version 1.0

/*/
//-------------------------------------------------------------------
// Verifica se o produto existe no ambiente chamado 
Function TAFExstInt()

Local lRet :=  	"S"$Upper(AllTrim(SuperGetMV("MV_INTTAF", .F., .F.))) .AND. ;
					FindFunction("TAFIntOnLn") .AND.;
					FindFunction("TAFProcLine") .AND.;
					AliasInDic("C1E") .AND.;
					cPaisLoc=="BRA"  
					

Return lRet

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
