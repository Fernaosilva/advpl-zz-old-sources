#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFXFUNDIC.CH"

Static __aAliasInDic
Static __aIdIndex  

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFXFUNDIC
Fonte com funçoes genericas do TAF relacionadas a dicionario de dados

@author Denis R. de Oliveira
@since 13/08/2015
@version 1.0

@Return ( Nil )

/*/       
                                                                                                                              
//---------------------------------------------------------------------
/*/{Protheus.doc} TAFAlsInDic

Indica se um determinado alias está presente no dicionário de dados

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@return lRet  - .T. -> Validacao OK
				  .F. -> Nao Valido

/*/
//---------------------------------------------------------------------
Function TAFAlsInDic(cAlias,lHelp,lReprocessa)
Local aArea     := {}
Local aAreaSX2  := {}
Local aAreaSX3  := {}
Local lRet		:= .F.
Local nAt

Default lReprocessa   := .F. //Variável criada para validar execução de mais de uma empresa.
Default __aAliasInDic := {}
If lReprocessa 
	__aAliasInDic := {}
Endif

nAt := Ascan( __aAliasInDic, {|x| x[1]==cAlias})

If ( nAt == 0 )
	aArea		:= GetArea()
	aAreaSX2	:= SX2->( GetArea() )
	aAreaSX3	:= SX3->( GetArea() )
	
	DEFAULT lHelp	:= .F.
	
	SX2->( DbSetOrder( 1 ) )
	SX3->( DbSetOrder( 1 ) )
	
	lRet := ( SX2->( dbSeek( cAlias ) ) .And. SX3->( dbSeek( cAlias ) ) )

	Aadd(__aAliasInDic, {cAlias,lRet})
	
	SX3->( RestArea( aAreaSX3 ) )
	SX2->( RestArea( aAreaSX2 ) )
	RestArea( aArea )
Else 
	lRet := __aAliasInDic[nAt][2]
EndIf

If !lRet .And. lHelp
	Help( "", 1, "ALIASINDIC",,cAlias )
EndIf


Return( lRet )


//---------------------------------------------------------------------
/*/{Protheus.doc} TafColumnPos
Verifica se existe o campo no dicionário de dados levando em consideração a versão corrente do release
do cliente.


@Author	Rodrigo Aguilar
@Since		01/12/2015
@Version	1.0

@return lFindCmp ( Indica se o campo existe ou não no dicionário de dados )

/*/
//---------------------------------------------------------------------
Function TafColumnPos( cCampo )

Local cReleaseAtu := Substr( alltrim( GetRpoRelease() ), 1, 2 )
Local cAliasAtu   := Substr( alltrim( cCampo ), 1, 3 ) 
Local lFindCmp    := .F.

//De acordo com a versão corrente do release do cliente utilizo a funçao correta para saber se o campo
//existe ou não no dicionário de dados
dbSelectArea( cAliasAtu )
if  cReleaseAtu <> '12'
	lFindCmp := ( FieldPos( cCampo ) > 0 )  
else
	lFindCmp := ( ColumnPos( cCampo ) > 0 )
endif

Return ( lFindCmp )

//---------------------------------------------------------------------
/*/{Protheus.doc} TafVldAmb
Verifica se o ambiente (RPO + Dicionário) é válido para utilização do 
 escopo informado.

@Author		Anderson Costa
@Since		01/12/2015
@Version	1.0

@param cEscopo: 1 = Fiscal
                2 = eSocial
                3 = ECF

@param cIdentity: Identifica um registro/evento especifico para validacao 

@return lValid: .T. = Ambiente válido
                .F. = Ambiente inválido 

/*/
//---------------------------------------------------------------------
Function TafVldAmb( cEscopo , cIdentity )

Local lVldRpo	:= .F.
Local lVldDic	:= .F.
Local aRetDic	:=	{}
Local lVldAmb	:= .F.
Local lVldECFDic:=	.F.
Local lVldECFRpo:=	.F.

Default cEscopo		:= ""
Default cIdentity	:= ""

If !Empty(cEscopo)
	
	// *** FISCAL / ECF ***
	If cEscopo $ "1|3"
		
		// Validação do RPO 
		If Substr(GetRpoRelease(),1,2) == '12'
			// Na 12, utiliza a função que obtem a versão do RPO
			lVldRpo := GetRpoRelease() == '12.1.007'
		Else
			// Na 11, verifica se existe um fonte que foi criado no release corrente 
			lVldRpo := Len(GetAPOInfo("TAFIntegraeSocial.PRW")) > 0
		EndIf
		
		// Validação do dicionário
		If Substr(GetRpoRelease(),1,2) == '12'
			// Na 12, utiliza a função que obtem a versão do dicionário
			lVldDic := FWRetDicRe() == '12.1.007'
		Else
			// Na 11, verifica se existe uma tabela que foi criada no release corrente
			lVldDic := TAFAlsInDic("T12")
		EndIf
	
	// *** ESOCIAL ***
	ElseIf cEscopo == "2"
		
		// Validação do RPO
		If Substr(GetRpoRelease(),1,2) == '12'
			// Na 12, utiliza a função que obtem a versão do RPO
			lVldRpo := GetRpoRelease() == '12.1.007'
		
		// Na 11, verifica se existe um fonte que foi criado no release corrente
		Else
			
			// Caso nao tenha uma validacao especifica, utilizo a validacao de ambiente global
			If Empty( cIdentity )
				//===================================================================================
				//Verifico a existência dos fontes referentes ao novo cadastro do trabalhador.
				//Esta validação será usada também para todos os eventos relacionados ao trabalhador
				//que por primícia necessitam ter o novo cadastro do trabalhador atualizado.
				//===================================================================================
				lVldRpo := Len(GetAPOInfo("TAFA420.PRW")) > 0 .and. Len(GetAPOInfo("TAFA421.PRW")) > 0
			
			Elseif ( cIdentity == "S-2190" )
				lVldRpo := Len(GetAPOInfo("TAFA403.PRW")) > 0
			
			Endif
		EndIf

		// Validação do dicionário
		If Substr(GetRpoRelease(),1,2) == '12'
			// Na 12, utiliza a função que obtem a versão do dicionário
			lVldDic := FWRetDicRe() == '12.1.007'
		
		// Na 11, verifica se existe uma tabela que foi criada no release corrente
		Else
			
			// Caso nao tenha uma validacao especifica, utilizo a validacao de ambiente global
			If Empty( cIdentity )
				lVldDic := TAFAlsInDic("T1U") .and. TAFAlsInDic("T1V")
			
			Elseif ( cIdentity == "S-2190" )
				lVldDic := TAFAlsInDic("T3A")
						
			Endif
		EndIf
	EndIf
EndIf

aRetDic	   := VldDicECF()			
lVldECFDic := aRetDic[1]=='S' .And. aRetDic[2]=='S' .And. aRetDic[3]=='S' // Validação ECF 2017
lVldECFRpo := VldRPOECF()

lVldAmb := lVldRpo .And. lVldDic .And. lVldECFDic .And. lVldECFRpo  

Return ( lVldAmb )

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFVldEscMsg
Retorna mensagem padrão informando que o ambiente TAF está desatualizado
especificamente para o escopo enviado como parâmetro

@Author		Luccas Curcio
@Since		14/09/2016
@Version	1.0

@return cMensagem 

/*/
//---------------------------------------------------------------------
function TAFVldEscMsg( cEscopo )

local	cEnter		:=	Chr(13) + Chr(10)
local	cMensagem	:=	''
local	cDescEsc	:=	''

if cEscopo == '1'
	cDescEsc	:=	'fiscais.'
elseif cEscopo == '2'
	cDescEsc	:=	'do eSocial.'
elseif cEscopo == '3'
	cDescEsc	:=	'contábeis.'
endif

cMensagem := STR0001 + cEnter + cEnter + STR0002 + cEnter + cEnter + STR0003 + cEnter + cEnter // #"Inconsistência:" #"O ambiente do TAF está com o dicionário de dados incompatível com a versão dos fontes existentes no repositório de dados, este problema ocorre devido a não execução dos compatibilizadores do produto." #"Será necessário executar o UPDDISTR e em seguida o UPDTAF com o último arquivo diferencial ( SDFBRA ) disponível no portal do cliente." 
cMensagem += "Este bloqueio se aplica ao escopo de tabelas " + cDescEsc
	
return( cMensagem )
/*/{Protheus.doc} TAFGetIdIndex

Função que retorna a ordem do indice do ID conforme alias solicitado

@param	cAliasTAF	-> Alias do TAF
@param	cFieldId	-> Campo considerado ID

@Author		Luccas Curcio
@Since		06/04/2016
@Version	1.0

@return nIdIndex - Ordem do Indice do ID da tabeça

/*/
//---------------------------------------------------------------------
function TAFGetIdIndex( cAliasTAF , cFieldId )

local	nIdIndex	:=	0
local	nPosIndex	:=	0
local	aAreaSIX	:=	{}
local	nTamFldId	:=	0

default	__aIdIndex	:=	{}
default	cFieldId	:=	"_ID"

nTamFldId	:=	iif( cFieldId == "_CHVNF" , 6 , 3 )

//Verifico se ja tenho em cache o indice deste alias
if ( nPosIndex := aScan( __aIdIndex , { |x| x[1] == cAliasTAF } ) ) > 0
	nIdIndex	:=	__aIdIndex[ nPosIndex , 2 ]

else
	
	aAreaSIX	:=	SIX->( getArea() )
	
	//Caso o alias nao tenha sido utilizado anteriormente, posiciono no primeiro indice do Alias no dicionario SIX
	if SIX->( msSeek( cAliasTAF ) )
	
		//Procuro apenas nos indices do proprio alias
		while SIX->( !eof() ) .and. allTrim( SIX->INDICE ) == ( cAliasTAF )
			
			//Se encontrar algum indice que o segundo campo da chave seja ID posso sair do laço e utilizar este indice
			//Todas os indices onde o segundo campo é ID começam com: "XXX_FILIAL+XXX" e depois "_ID" ( XXX_FILIAL+XXX_ID ). Por isso procuro da posicao 15 em diante
			if substr( SIX->CHAVE , 15 , nTamFldId ) == cFieldId
				nIdIndex	:=	val( SIX->ORDEM )
				
				//Guardo este alias e chave no array estático para agilizar futuras pesquisas do mesmo alias
				aAdd( __aIdIndex , { cAliasTAF , nIdIndex } )
				exit
			endif
			SIX->( dbSkip() )
		enddo
	endif
	
	restArea( aAreaSIX )
	
endif

return nIdIndex


//---------------------------------------------------------------------
/*/{Protheus.doc} TafAmbInvMsg

Retorna mensagem padrão informando que o ambiente TAF está desatualizado.

@Return	cMensagem

@Author	Anderson Costa
@Since		01/12/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TafAmbInvMsg()

Local cEnter		:= ""
Local cMensagem	:= ""
Local cVersion	:= ""

cEnter		:=	Chr( 13 ) + Chr( 10 )
cMensagem	:=	""
cVersion	:=	SubStr( GetRpoRelease(), 1, 2 )

cMensagem := STR0001 + cEnter + cEnter //"Inconsistência:"
cMensagem += STR0002 + cEnter + cEnter //"O ambiente do TAF está com o dicionário de dados incompatível com a versão dos fontes existentes no repositório de dados, este problema ocorre devido a não execução dos compatibilizadores do produto."

If cVersion == "11"
	cMensagem += STR0003 + cEnter + cEnter //"Será necessário executar o UPDDISTR e em seguida o UPDTAF com o último arquivo diferencial ( SDFBRA ) disponível no portal do cliente."
ElseIf cVersion == "12"
	cMensagem += STR0007 + cEnter + cEnter //"Será necessário executar o UPDDISTR com o último arquivo diferencial ( SDFBRA ) disponível no portal do cliente."
EndIf

cMensagem += STR0004 + cEnter //"Siga as instruções do link abaixo para realizar a atualização:"

If cVersion == "11"
	cMensagem += STR0005 + cEnter + cEnter //"http://tdn.totvs.com.br/pages/releaseview.action?pageId=187534210"
ElseIf cVersion == "12"
	cMensagem += STR0008 + cEnter + cEnter //"http://tdn.totvs.com.br/pages/releaseview.action?pageId=198935223"
EndIf

cMensagem += STR0006 + cEnter //"Após seguir os passos acima o acesso ao TAF será liberado!"

Return( cMensagem )

//---------------------------------------------------------------------
/*/{Protheus.doc} TafLock
Função criada para realizar a gravação das tabelas do TAF, ou seja, em termos práticos
ela substitui o RECLOCK(), realizando o controle de concorrência de gravação na tabela
que sera manutenida.

Conceito:

Gravação sem lSimpleLock: O próprio Reclock() trava o usuário na tela dizendo que o registro a ser
alterado está preso com outro usuário, a cada 5 segundos tenta novamente realizar a operação e assim
fica até conseguir efetivar a operação.

Gravação com lSimpleLock: São realizadas 5 tentativas de reservar o registro na tabela com simplelock(), tratar
o retorno como da função para saber se o registro está reservado ou não

@Author  Rodrigo Aguilar
@Since   11/11/2016
@Version 1.0

@param cAlias       - Alias a ser gravado/alterado
        lInclui      - .T. - Inclui/ .F. Altera/Exclui 
        lSimpleLock  - Indica se deve realizar o simplelock antes do reclock

@return .T. 

/*/
//---------------------------------------------------------------------
Function TafLock( cAlias, lInclui, lSimpleLock ) 

local lLock  := .F.
local lTela  := .T.

local nLock := 0

//---------------------------------------------------
//Realizo a tentativa de reservar o registro 5 vezes
//---------------------------------------------------
for nLock := 1 to 5

	//-----------------------------------------------------------------------------------------------
	//Quando o processamento não possuir tela verifico com simplelock se conseguirei reservar o Alias
	//a ser reservado e se a operação é de Alteração/Exclusão
	//-----------------------------------------------------------------------------------------------
	if lSimpleLock .and. !lInclui
		if ( lLock := ( cAlias )->( SimpleLock() ) ) 	  
			RecLock( cAlias , lInclui )
		endIf
	
	//--------------------------------------------------------
	//Para gravação em tela apenas realizo a operação desejada
	//--------------------------------------------------------
	else		
		RecLock( cAlias , lInclui )
		lLock	:=	.T.
		
	endIf
	
	//------------------------------------------------------------------------------------------
	//Se nao conseguir fazer LOCK, aguarda um 2,5 segundos e tento de novo, esse tempo vai sendo
	//exponencial a medida que for tentando.
	//------------------------------------------------------------------------------------------
	if !lLock
		Conout( 'TAF - Aguardando liberação do registro ( concorrencia ) ' +  alltrim( str( nLock ) ) )									
		Sleep( 2500 * nLock )	 								
	else
		exit
	endIf
next


Return lLock

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFObrVldEnv

Função que valida o ambiente para geração da obrigação fiscal

@param	aFields -> Campos que devem ser validados
@param	aTables -> Tabelas que devem ser validadas

@author Luccas Curcio
@since 21/11/2016
@version 1.0
/*/
//---------------------------------------------------------------------
function TAFObrVldEnv( aFields , aTables )

local	nX			:= 0
local	nOpc		:= 0
local	cCmpNoEx	:= ""
local	cTblNoEx	:= ""
local	cMsg		:= ""
local	lRet		:= .T.

default	aFields	:=	{}
default	aTables	:=	{}

nX		:=	0
nOpc	:=	0
cCmpNoEx:=	""
cTblNoEx:=	""
lRet	:=	.T.
//"O sistema identificou a ausência de componentes neste ambiente que influenciam no resultado final do processo.
//Para mais informações sobre a atualização de ambiente acesse: 
//http://tdn.totvs.com/pages/viewpage.action?pageId=198935223."
cMsg := STR0009 + STR0008 + CRLF + CRLF

if !empty( aTables )

	for nX := 1 to len( aTables )
		
		//Verifico se a tabela existe no ambiente. Caso não exista adiciono na string que fará o alerta no final da função.
		if !( tafAlsInDic( aTables[ nX ] ) )
			cTblNoEx += aTables[ nX ] + "(" + allTrim( FWX2Nome( aTables[ nX ] ) ) + "), "
		endif
	
	next nX
	
	if !empty( cTblNoEx )
		//Retiro ", " do final da string
		cTblNoEx := subStr( cTblNoEx , 1 , len( cTblNoEx ) - 2 )
	endif
	
	cMsg += STR0010 + CRLF + CRLF + cTblNoEx + CRLF + CRLF //"Tabelas:"

endif

if !empty( aFields )

	for nX := 1 to len( aFields )
		
		//Verifico se o campo existe no ambiente. Caso não exista adiciono na string que fará o alerta no final da função.
		if !( tafColumnPos( aFields[ nX ] ) )
			cCmpNoEx += aFields[ nX ] + "(" + allTrim( FWX2Nome( subStr( aFields[ nX ] , 1 , 3 ) ) ) + "), "
		endif
	
	next nX
	
	if !empty( cCmpNoEx )
		//Retiro ", " do final da string
		cCmpNoEx := subStr( cCmpNoEx , 1 , len( cCmpNoEx ) - 2 )
	endif
	
	cMsg += STR0011 + CRLF + CRLF + cCmpNoEx + CRLF + CRLF //"Campos:"

endif

if !empty( cCmpNoEx ) .or. !empty( cTblNoEx )
	nOpc := tafAviso( STR0012 , cMsg  , { STR0013 , STR0014 } , 3 ) //"Ambiente desatualizado" ## "Continuar" ## "Encerrar"
endif

if nOpc == 2
	lRet :=	.F.
endif

return lRet


//---------------------------------------------------------------------
/*/{Protheus.doc} VldDICECF

Valida o Dicionário para o ECF 2017

@Author	Gustavo G. Rueda
@Since		06/07/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Function VldDICECF()
Local lVldImpl	  := TAFAlsInDic("CH8")//Validação para a garantia do pacote de 2015
Local lVldECF2017 := TAFAlsInDic("T67")//Validação para a garantia do pacote de 2017
Local lVldUPDTAF  := .F.
Local aRet		  := {'N','N','N'}

//Validação para a garantia do UPDTAF de 2017
If Empty( Posicione( "SX3", 2, "C0Q_CODIGO", "X3_GRPSXG" ) )
	lVldUPDTAF := .T.
EndIf

If lVldImpl
	aRet[1]:=	'S'
EndIf
If lVldECF2017
	aRet[2]:=	'S'
EndIf
If lVldUPDTAF
	aRet[3]:=	'S'
EndIf

Return aRet

//---------------------------------------------------------------------
/*/{Protheus.doc} VldRPOECF

Valida o RPO para o ECF 2017

@Author	Gustavo G. Rueda
@Since		06/07/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Function VldRPOECF()
Return Len(GetAPOInfo("TAFA471.PRW")) > 0