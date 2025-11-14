#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TAFXMLFUNCTIONS.CH"

//-----------------------------------------------------------------------------
/*/{Protheus.doc} TAFXmlLote 
Função utilizada para geração em lote dos XML's do eSocial, conforme layout
enviado como parâmetro.
A função fornece uma interface para seleção de status ( filtro de registros ) e
diretório que devem ser entraídos os XML's.

@param	cAliasTb  		->	Alias do Evento no TAF  
		cLayoutESocial	->	Layout do eSocial ( S-???? )
		cRegNode		->	Nó principal do XML para validação de estrutura ( não impede
			      			a geração dos arquivos )
		cFunctionXML	->	Função que gera o XML do evento -> TAF???Xml()        

@return nil 

@author Luccas Brandino Curcio
@since 21/03/2016
@version 1.0
/*/
//---------------------------------------------------------------------------
function TAFXmlLote( cAliasTb , cLayoutESocial , cRegNode , cFunctionXML )

local	oDialog	as objct
local	aMark		as array
local	aEventos	as array
local	lMarkAll	as logical
local	lNotEvtTab	as logical
local	cPath		as char
local	nTopSlct	as numeric
local	nTamDlg	as numeric
local	nLineProc1	as numeric
local	nLineProc2	as numeric

oDialog	:=	nil
aMark		:=	{ .T. , .T. , .T. , .T. , .T. , .T. , .T. , .T. }
aEventos	:=	TAFRotinas(  , , .T. , 2 )
lMarkAll	:=	.T.
lNotEvtTab	:=	aScan( aEventos , { |x| x[12] == 'I' .and. x[4] == cLayoutESocial } ) == 0
cPath		:=	""
nTopSlct	:=	999999
nTamDlg	:=	iif( lNotEvtTab , 630 , 530 )
nLineProc1	:=	iif( lNotEvtTab , 230 , 170 )
nLineProc2	:=	iif( lNotEvtTab , 240 , 180 )

//verifica se a função de geração do XML existe no repositório
if findFunction( cFunctionXML )

	//em relação ao comprimento da dialog, utilizo a variavel nTamDlg pois quando se tratar de eventos de tabela nao
	//deve fornecer as opções de exclusão ( S-3000 ) na seleção de status ( Mark 6 e Mark 7 ), então a dimensão da
	//tela se torna dinâmica.
	oDialog := MsDialog():New( 100, 100, nTamDlg, 550,STR0001,,,,,,,,,.T.,,,,.F. )	//"XML em Lote"
	
	oPainel := TPanel():New(00,00,"",oDialog,,.F.,.F.,,,0,0,.T.,.F.) 
	oPainel:Align := CONTROL_ALIGN_ALLCLIENT
	
	TSay():New( 05, 05, {|| STR0002 },oPainel ,,,,,,.T.,,,,,,,,,,.T.)	//"Selecione quais status serão considerados na geração do lote de arquivos XML:"
	
	TCheckBox():New( 20, 05, STR0003 , {|| @aMark[1] }, oPainel, 100, 50,, {||  aMark[1] := !aMark[1]} ,,,,,,.T.,,, )	//Válidos
	TSay():New( 30, 05, {|| "<font size='3' color='#778899'>" + STR0004 },oPainel ,,,,,,.T.,,,,,,,,,,.T.)	//"Registros validados na base do TAF ( ainda não enviados ao RET )"
	
	TCheckBox():New( 50, 05, STR0012 , {|| @aMark[2] }, oPainel, 100, 50,, {||  aMark[2] := !aMark[2]} ,,,,,,.T.,,, )	//"Inválidos"
	TSay():New( 60, 05, {|| "<font size='3' color='#778899'>" + STR0005 },oPainel ,,,,,,.T.,,,,,,,,,,.T.)	//"Registros inválidos na base do TAF ( ainda não enviados ao RET )"
	
	TCheckBox():New( 80, 05, STR0013 , {|| @aMark[3] }, oPainel, 100, 50,, {||  aMark[3] := !aMark[3]} ,,,,,,.T.,,, )	//"Aguardando retorno"
	TSay():New( 90, 05, {|| "<font size='3' color='#778899'>" + STR0006 },oPainel ,,,,,,.T.,,,,,,,,,,.T.)	//"Registros enviados ao RET e aguardando retorno"
	
	TCheckBox():New( 110, 05, STR0014 , {|| @aMark[4] }, oPainel, 100, 50,, {||  aMark[4] := !aMark[4]} ,,,,,,.T.,,, )	//"Rejeitados - RET"
	TSay():New( 120, 05, {|| "<font size='3' color='#778899'>" + STR0007 },oPainel ,,,,,,.T.,,,,,,,,,,.T.)	//"Registros enviados ao RET mas que foram rejeitados"
	
	TCheckBox():New( 140, 05, STR0015 , {|| @aMark[5] }, oPainel, 100, 50,, {||  aMark[5] := !aMark[5]} ,,,,,,.T.,,, )	//"Válidos - RET"
	TSay():New( 150, 05, {|| "<font size='3' color='#778899'>" + STR0008 },oPainel ,,,,,,.T.,,,,,,,,,,.T.)	//"Registros enviados e aprovados pelo RET"
	
	//Não deve fornecer as opções de exclusão ( S-3000 ) na seleção de status ( Mark 6 e Mark 7 ) quando eventos de tabela
	if lNotEvtTab
		TCheckBox():New( 170, 05, STR0016 , {|| @aMark[6] }, oPainel, 100, 50,, {||  aMark[6] := !aMark[6]} ,,,,,,.T.,,, )	//"Aguardando Exclusão"
		TSay():New( 180, 05, {|| "<font size='3' color='#778899'>" + STR0009 },oPainel ,,,,,,.T.,,,,,,,,,,.T.)	//"Registros em que foi enviada solicitação de exclusão ( evento S-3000 ) ao RET"
	
		TCheckBox():New( 200, 05, STR0017 , {|| @aMark[7] }, oPainel, 100, 50,, {||  aMark[7] := !aMark[7]} ,,,,,,.T.,,, )	//"Exclusão Confirmada"
		TSay():New( 210, 05, {|| "<font size='3' color='#778899'>" + STR0010 },oPainel ,,,,,,.T.,,,,,,,,,,.T.)	//"Registros já excluídos na base do RET"
	endif
	
	//em relação a visualização do status não processados, utilizo as variaveis nLineProc1 e nLineProc2 pois quando
	//se tratar de eventos de tabela nao deve fornecer as opções de exclusão ( S-3000 ) na seleção de status
	//( Mark 6 e Mark 7 )
	TCheckBox():New( nLineProc1 , 05, STR0018 , {|| @aMark[8] }, oPainel, 100, 50,, {||  aMark[8] := !aMark[8]} ,,,,,,.T.,,, )	//"Não processados"
	TSay():New( nLineProc2 , 05, {|| "<font size='3' color='#778899'>" + STR0011 },oPainel ,,,,,,.T.,,,,,,,,,,.T.)	//"Registros que não foram submetidos a validação e/ou transmissão"		
	
	Activate MsDialog oDialog ON INIT ENCHOICEBAR( oDialog , {|| oDialog:End() , runProcXML( cAliasTb , cLayoutESocial , cRegNode , cFunctionXML , nTopSlct , aMark ) } , {|| oDialog:End() } , , ) Centered

endif

return

//---------------------------------------------------------------------------
/*/{Protheus.doc} runProcXml 
Função responsável por validar o diretório de destino e status selecionados
para geração do XML.
Executa a função responsável pela extração do XML.

@param	cAliasTb  		->	Alias do Evento no TAF  
		cLayoutESocial	->	Layout do eSocial ( S-???? )
		cRegNode		->	Nó principal do XML para validação de estrutura ( não impede
			      			a geração dos arquivos )
		cFunctionXML	->	Função que gera o XML do evento -> TAF???Xml()
		nTopSlct		->	Quantidade máxima de registros no retorno da query
		aMark			->	Status selecionados na tela       

@return nil 

@author Luccas Brandino Curcio
@since 21/03/2016
@version 1.0
/*/
//---------------------------------------------------------------------------
static function runProcXml( cAliasTb , cLayoutESocial , cRegNode , cFunctionXML , nTopSlct , aMark )

local	aStatusMark	as array
local	lMark01		as logical
local	lMark02		as logical
local	lMark03		as logical
local	lMark04		as logical
local	lMark05		as logical
local	lMark06		as logical
local	lMark07		as logical
local	lMark08		as logical
local	cPath			as char
local	cStatus		as char

aStatusMark	:=	aClone( aMark )//guardo o conteudo selecionado, pois a funcao cGetFile despociona o conteudo do array conforme foco na tela
lMark01		:=	aMark[ 1 ]
lMark02		:=	aMark[ 2 ]
lMark03		:=	aMark[ 3 ]
lMark04		:=	aMark[ 4 ]
lMark05		:=	aMark[ 5 ]
lMark06		:=	aMark[ 6 ]
lMark07		:=	aMark[ 7 ]
lMark08		:=	aMark[ 8 ]
cPath			:=	cGetFile( "Diretório" + "|*.*" , "Procurar" , 0, , .T. , GETF_LOCALHARD + GETF_RETDIRECTORY , .T. )
cStatus		:=	convStatMark( lMark01 , lMark02 , lMark03 , lMark04 , lMark05 , lMark06 , lMark07 , lMark08 )

if empty( cPath )
	TAFAviso( STR0001 , STR0019 , { STR0021 } )	//"Xml em Lote" ### "Selecione um diretório de destino" ### "Ok"

elseif aScan( aStatusMark , {|x| x } ) == 0
	TAFAviso( STR0001 , STR0020 , { STR0021 } )	//"Xml em Lote" ### "Selecione ao menos um status" ### "Ok"

else
	MsgRun( STR0022 + cLayoutESocial , STR0023 , { || procXML( cAliasTb , cLayoutESocial , cRegNode , cFunctionXML , nTopSlct , cPath , cStatus , .T. ) } )	//"Processando os arquivos XML do Evento: " ### "Aguarde..."

endif

return

//---------------------------------------------------------------------------
/*/{Protheus.doc} convStatMark 
Função responsável por converter os status selecionados na tela para filtro de geração
do XML na string esperada pela query

@param	lMark01	->	Indica se a opção 1 foi selecionada ( .T. foi selecionada, .F. não foi selecionada )
		lMark02	->	Indica se a opção 2 foi selecionada ( .T. foi selecionada, .F. não foi selecionada )
		lMark03	->	Indica se a opção 3 foi selecionada ( .T. foi selecionada, .F. não foi selecionada )
		lMark04	->	Indica se a opção 4 foi selecionada ( .T. foi selecionada, .F. não foi selecionada )
		lMark05	->	Indica se a opção 5 foi selecionada ( .T. foi selecionada, .F. não foi selecionada )	
		lMark06	->	Indica se a opção 6 foi selecionada ( .T. foi selecionada, .F. não foi selecionada )
		lMark07	->	Indica se a opção 7 foi selecionada ( .T. foi selecionada, .F. não foi selecionada )
		lMark08	->	Indica se a opção 8 foi selecionada ( .T. foi selecionada, .F. não foi selecionada )

@return cStatus	->	String no formato esperado pela query, com os status selecionados 

@author Luccas Brandino Curcio
@since 21/03/2016
@version 1.0
/*/
//---------------------------------------------------------------------------
static function convStatMark( lMark01 , lMark02 , lMark03 , lMark04 , lMark05 , lMark06 , lMark07 , lMark08 )

local	cStatus as char

cStatus	:=	""

if lMark01
	cStatus	+=	" '0',"
endif

if lMark02
	cStatus	+=	" '1',"
endif

if lMark03
	cStatus	+=	" '2',"
endif

if lMark04
	cStatus	+=	" '3',"
endif

if lMark05
	cStatus	+=	" '4',"
endif

if lMark06
	cStatus	+=	" '6',"
endif

if lMark07
	cStatus	+=	" '7',"
endif

if lMark08
	cStatus	+=	" ' ',"
endif

cStatus	:=	subStr( cStatus , 1 , len( cStatus ) - 1 )

return cStatus

//---------------------------------------------------------------------------
/*/{Protheus.doc} procXML 
Função responsável por validar o diretório de destino e status selecionados
para geração do XML.
Executa a função responsável pela extração do XML.

@param	cAliasTb  		->	Alias do Evento no TAF  
		cLayoutESocial	->	Layout do eSocial ( S-???? )
		cRegNode		->	Nó principal do XML para validação de estrutura ( não impede
			      			a geração dos arquivos )
		cFunctionXML	->	Função que gera o XML do evento -> TAF???Xml()
		nTopSlct		->	Quantidade máxima de registros no retorno da query
		cPath			->	Diretório de destino dos arquivos
		cStatus			->	Status que devem ser filtrados ( precisa estar no formato esperado
		       				pelo banco de dados - exemplo:"' ' , '1' , '2'"
		lLote			->	Indica processamento de XML em lote

@return nil 

@author Luccas Brandino Curcio
@since 21/03/2016
@version 1.0
/*/
//---------------------------------------------------------------------------
static function procXML( cAliasTb , cLayoutESocial , cRegNode , cFunctionXML , nTopSlct , cPath , cStatus , lLote )

local	cQry 		as char
local	cXml 		as char
local	cFunction 	as char 
local	cId 		as char
local	aXmls		as array
local	oXML		as object 
local	nQtdRegs	as numeric 
local	cBanco		as char
local	cAmbte		as char 
local	cMsgProc	as char
local	nByteXML 	as numeric 
local  nSeq		as numeric

default	nTopSlct	:=	999999
default	cStatus		:=	""

cQry 		:= ""
cXml 		:= ""  
cFunction 	:= ""   
cId 		:= ""
aXmls		:= {} 
oXML		:= Nil 
nQtdRegs	:= 0  
cBanco		:= upper( allTrim( tcGetDB() ) )
cAmbte		:= "2"  
cMsgProc	:= "" 
nByteXML 	:= 0
nSeq		:= 0

if TAFAlsInDic( cAliasTb ) .and. !empty( cStatus )
	
	cQry	:=	TAFQryXMLeSocial( cBanco , nTopSlct , cAliasTb , cStatus,,,,,cLayoutESocial) 
	
	cQry := ChangeQuery(cQry) 
	TcQuery cQry New Alias "TabsTaf"

	count to nQtdRegs
	
	//processo a geracao dos arquivos apenas se houver retorno da consulta
	if nQtdRegs > 0
		
		TabsTaf->(DbGoTop())
		DbSelectArea(cAliasTb)
		DbSetOrder(1)
	
		while TabsTaf->(!Eof()) 
		
			( cAliasTb )->( dbGoTo( TabsTaf->RECTAB ) )
			nSeq++
			If findFunction( cFunctionXML )
				
				cXml := &cFunctionXML.( cAliasTb , TabsTaf->RECTAB , , .T. )  
				oXML := tXmlManager():New()
				oXML:Parse( encodeUtf8( cXml ) ) 
				
				If oXml:XPathHasNode( oXML:cPath + "/" + cRegNode )  
					cId := strTran( cLayoutESocial , "-" , "" ) + TabsTaf->ID + TabsTaf->VERSAO  //oXML:XPathGetAtt(oXML:cPath+"/"+cRegNode ,"Id" ) 
			   		aAdd( aXmls , { cXml , cId , TabsTaf->RECTAB } )
			   		nByteXML += Len( cXML )
			   	Else
			   		conout( "Erro na Identificação do IdEvento " + cRegNode + " " + cLayoutESocial + " - Tabela " + cAliasTb + " - Rec " + allTrim( str( TabsTaf->RECTAB ) ) )
			   	EndIf 
			
			Else
				cMsgProc	:=	STR0024 + cFunctionXML	//"Função para geração de XML não encontrada no repositório: "
				exit					
			Endif 
			xTafGerXml( cXml , subStr( cLayoutESocial , 3 , 4 ) , cPath , lLote,,nSeq )
			aXmls 	 := {}
			nByteXML := 0
			TabsTaf->( dbSkip() )
		enddo
		
		cMsgProc	:=	STR0027	//"Processamento finalizado com sucesso."
	
	else
		cMsgProc	:=	STR0026	//"Não foram encontrados registros na base de dados."
	endif
	
	TabsTaf->( dbCloseArea() )
	
endif

MsgInfo( cMsgProc , STR0028 )	//"Processo Finalizado"

return

//---------------------------------------------------------------------------
/*/{Protheus.doc} TAFQryXMLeSocial 
Função que retorna a query que será utilizada na geração dos arquivos XML ou na
consulta a ser realizada no TSS.

@param	cBancoDB	->	Banco de dados do ambiente
		nTopSlct	->	Qantidade maxima de registros a ser retornada na consulta
		cAliasTb	->	Tabela a ser consultada (nao necessário caso aEvtsESoc esteja sendo informado)
		cStatus	->	Status que devem ser filtrados ( precisa estar no formato esperado
		       			pelo banco de dados - exemplo:"' ' , '1' , '2'"
		
		aEvtsESoc	-> 	(Opcional) - Array de retorno do TAFRotinas contendo 1 ou mais eventos do e-Social
						(Caso enviado, anula o parâmetro cAliasTb)
		aIdTrab	-> 	(Opcional) - Array com Ids de trabalhadores  caso o evento(s) seja(m) trabalhista
		cRecNos    ->	(Opcional) - Filtra os registro pelo RecNo do Evento, pode ser utilizado um range 
		de recnos. ex: "1,5,40,60"
		cMsgProc	->	(Opcional) - Mensagem de processamento
		cLayoutESocial -> Layout do evento
@return 

@author Luccas Brandino Curcio
@since 21/03/2016
@version 1.0
/*/
//---------------------------------------------------------------------------
function TAFQryXMLeSocial( cBancoDB , nTopSlct , cAliasTb , cStatus , aEvtsESoc , aIdTrab , cRecNos, cMsgProc,cLayoutESocial)

	local	cMaxRegs	as char
	local	cQry		as char
	local   lMultSts 	as logical
	local 	lEvtTrb		as char 
	local 	nY, nX		as numeric
	local 	lJob		as logical
	
	default	cBancoDB		:=	"" //tcGetDb()
	default	nTopSlct		:=	999999
	default aEvtsESoc 		:= {}
	default aIdTrab			:= {}
	default cStatus			:= ""
	default	lMultSts 		:= .F.
	default cLayoutESocial	:= ""
	
	cMaxRegs	:=	""
	cQry		:=	""
	lMultSts 	:= .F.
	lEvtTrb	:= ""
	nY			:= 0
	nX			:= 0
	lJob		:= .F.
	
	
	If Empty(aEvtsESoc)
		If cAliasTb == "C9V" // Se for C9V(trabalhador) deve buscar pelo layout do evt
			aAdd(aEvtsESoc,TAFRotinas(cLayoutESocial,4,.F.,2))	
		Else
			aAdd(aEvtsESoc,TAFRotinas(cAliasTb,3,.F.,2))
		EndIf
	EndIf

	lJob := IsBlind()
	lMultSts 	:= IIf(AT(",",cStatus) > 0,.T.,.F.)
	lEvtTrb 	:= IIf(Len(aIdTrab) > 0,.T.,.F.)
	
	//nao utilizo o comando TOP quando o banco de dados for INFORMIX, ORACLE, DB2 ou POSTGRES
	cMaxRegs	:=	 iif( !( cBancoDB $ ( "INFORMIX|ORACLE|DB2|POSTGRES|" ) ) , "TOP " + allTrim( str( nTopSlct ) ) , "" )       

	For nX := 1 To Len(aEvtsESoc)
	
		cFunction 	:= aEvtsESoc[nX][8]
		cAliasTb 	:= aEvtsESoc[nX][3] 
		cLayout	:= aEvtsESoc[nX][4]
		cRegNode 	:= aEvtsESoc[nX][9]
		cIdTrab	:= aEvtsESoc[nX][11]
		
		If lJob
			xTAFMsgJob( cMsgProc + cAliasTb )
		ElseIf !Empty(cMsgProc)
			IncProc( cMsgProc + cAliasTb )
		EndIf 
		
		If AliasInDic(cAliasTb) .And. !Empty(cLayout) .And. IIf(lEvtTrb,!Empty(cIdTrab),.T.)
		
			If !Empty(cQry)
				cQry += " UNION ALL "	
			EndIf
		
			//formato a query de acordo com a tabela enviada como parametro e o status desejado
			//todas as tabelas do eSocial possuem o campo _VERSAO, por este motivo esta no select
			cQry += " SELECT " 	+ cMaxRegs 	+ " " + cAliasTb	+"_ID 	ID " 
			cQry += " ,'" 		+ cAliasTb 	+ "' 						ALIASEVT "
			cQry += " ,'" 		+ cFunction 	+ "' 						FUNCXML "
			cQry += " ,'" 		+ cLayout 		+ "' 						LAYOUT "
			cQry += " , " 		+ cAliasTb 	+ "_VERSAO					VERSAO "
			cQry += " , '" 		+ cRegNode 	+ "' 						REGNODE "
			cQry += " , R_E_C_N_O_ 											RECTAB " 
			cQry += " FROM   	 " 					+ RetSqlName((cAliasTb)) 
			If lMultSts	
				cQry += " WHERE  	 "  + cAliasTb	+ "_STATUS IN (" + cStatus +  ")"	
			Else
				cQry += " WHERE  	 " 	 + cAliasTb	+ "_STATUS = '" + cStatus + "'"
			EndIf
			cQry += " AND    	 " 					+ cAliasTb	+ "_ATIVO  = '1'" 
			cQry += " AND " + cAliasTb	+ "_FILIAL = '" + xFilial((cAliasTb)) + "'" 
			
			//Verifico se a Filial deve gerar o registro S-1000 caso a rotina esteja sendo 
			//executada por um job
			If lJob .And. cLayout == "S-1000" 
				cQry += " AND " + cAliasTb	+ "_FILTAF = '" + AllTrim(mv_par01) + "'"
			EndIf
			
			If cAliasTb == "C9V"
				cQry += " AND C9V_NOMEVE = '" +  StrTran(cLayout,"-","") +"'"
			EndIf
			If !Empty(cIdTrab) .And. lEvtTrb
				cQry += " AND (" 
				For nY := 1 To Len(aIdTrab)
					cQry += IIf(nY>1," OR ","")
					cQry += cIdTrab + " = '" + aIdTrab[nY] + "'"
				Next nY
				cQry += ")"
			EndIf
			If !Empty(AllTrim(cRecNos))
				cQry += " AND R_E_C_N_O_ IN (" + cRecNos +")"	
			EndIf
			cQry += " AND D_E_L_E_T_ <> '*' "	
			cQry += IIf( cBancoDB$"ORACLE", " AND ROWNUM <= " + AllTrim(Str(nTopSlct)),;
			IIf( cBancoDB$"DB2", ("FETCH FIRST "+ AllTrim(Str(nTopSlct)) + " ROWS ONLY "), "") )	
			If (cBancoDB$ "POSTGRES")
				cQry += " LIMIT " + AllTrim(Str(nTopSlct)) + " "
			Endif
		Else
			If !AliasInDic(cAliasTb)
				xTAFMsgJob( "Alias " + cAliasTb + " não encontrado no dicionário.")
			ElseIf Empty(cLayout)
				xTAFMsgJob( "Layout não encontrado para o fonte " + cFunction)
			EndIf
		EndIf
		
	Next nX

return cQry


