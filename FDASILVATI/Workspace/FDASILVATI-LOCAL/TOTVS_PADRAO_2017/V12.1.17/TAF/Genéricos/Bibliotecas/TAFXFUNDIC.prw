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
Function TAFAlsInDic(cAlias,lHelp)
Local aArea     := {}
Local aAreaSX2  := {}
Local aAreaSX3  := {}
Local lRet		:= .F.
Local nAt

Default __aAliasInDic := {}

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
if (TAFAlsInDic(cAliasAtu))
	dbSelectArea( cAliasAtu )
	if  cReleaseAtu <> '12'
		lFindCmp := ( FieldPos( cCampo ) > 0 )  
	else
		lFindCmp := ( ColumnPos( cCampo ) > 0 )
	endif
endIf

Return ( lFindCmp )



//---------------------------------------------------------------------
/*/{Protheus.doc} TafIndexInDic
Verifica se existe o indice no dicionário de dados e no banco de dados

@param	cAlias		-> Alias da tabela
@param	uIdIndex	-> Número ou Id caracter do indice

@Author	Felipe Rossi Moreira
@Since		12/01/2018
@Version	1.0

@return lRet (indica se existe o indice e pode ser usado)

/*/
//---------------------------------------------------------------------

Function TafIndexInDic(cAlias, uIdIndex, lHelp)
Local lRet := .F.
Local cIndex := ""
Local cAliasSQLName := ""

Default lHelp := .F.

if TAFAlsInDic(cAlias, lHelp)
	//Verifica o Id do indice e converte para formato caracter caso numérico
	if ValType(uIdIndex) == 'C'
		cIndex := uIdIndex
	elseif ValType(uIdIndex) == 'N'
		if uIdIndex > 9
			cIndex := Chr(65+uIdIndex-10)
		else
			cIndex := AllTrim(Str(uIdIndex))
		endif
	endif

	//Nome da tabela no banco para validação da existência do indice no banco de dados
	cAliasSQLName := RetSQLName(cAlias)

	lRet := !Empty(cIndex) .and. !Empty(Posicione("SIX",1,cAlias+cIndex,"CHAVE")) .and. TcCanOpen(cAliasSQLName,cAliasSQLName+cIndex)
	If !lRet .And. lHelp
		MsgInfo( STR0069+CRLF+STR0070+cAlias+CRLF+STR0071+cIndex, STR0072 ) //"O seguinte indice não está disponível na dicionário de dados:" ## "Tabela: " ## "Indice: " ## "Ambiente Desatualizado!"
	EndIf
endif

Return(lRet)




//---------------------------------------------------------------------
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
local	nTamFldCod	:=	0 //Criação da variável que verifica o tamanho que o campo _CODIGO 
Local	cFieldCodi	:=	"_CODIGO" //Criação da variável que verifica o nomedo campo que o campo que será o índice 

default	__aIdIndex	:=	{}
default	cFieldId	:=	"_ID"


nTamFldId	:=	iif( cFieldId  == "_CHVNF" , 6 , 3 )
nTamFldCod	:= 	iif( cFieldCodi == "_CODIGO" , 7 , 3 )//Definição de tamanho da varável que receberá o índice  

//Caso o Alias seja C8A / Fpas, modifico o campo pois não existe _CODIGO
If cAliasTAF == "C8A"
	cFieldCodi := "_CDFPAS"
	nTamFldCod := 7
EndIf

//Verifico se ja tenho em cache o indice deste alias
if ( nPosIndex := aScan( __aIdIndex , { |x| x[1] == cAliasTAF } ) ) > 0
	nIdIndex	:=	__aIdIndex[ nPosIndex , 2 ]

else
	
	aAreaSIX	:=	SIX->( getArea() )
	
	//Caso o alias nao tenha sido utilizado anteriormente, posiciono no primeiro indice do Alias no dicionario SIX
	if SIX->( msSeek( cAliasTAF ) )
	
		//Procuro apenas nos indices do proprio alias
		while SIX->( !eof() ) .and. allTrim( SIX->INDICE ) == ( cAliasTAF )
			
			//Se encontrar algum indice que o segundo campo da chave seja o código posso sair do laço e utilizar este indice (DSERTAF2-777/DSERTAF2-776 
			//Todas os indices onde o segundo campo é CODIGO começam com: "XXX_FILIAL+XXX" e depois "_CODIGO" ( XXX_FILIAL+XXX_CODIGO ). Por isso procuro da posicao 11 em diante 
			If cAliasTAF $ ('C3Z|C1A|C6U|C8Z|C8A|CHY|C1U|T71|CUF|') .And. !IsInCallStack("FAtuTabTAF")  
				if substr( SIX->CHAVE , 15 , nTamFldCod ) == cFieldCodi 
					nIdIndex	:=	val( SIX->ORDEM ) 
					//Guardo este alias e chave no array estático para agilizar futuras pesquisas do mesmo alias 
					aAdd( __aIdIndex , { cAliasTAF , nIdIndex } ) 
					exit	 
				Endif 					
			Else			  
				//Se encontrar algum indice que o segundo campo da chave seja ID posso sair do laço e utilizar este indice
				//Todas os indices onde o segundo campo é ID começam com: "XXX_FILIAL+XXX" e depois "_ID" ( XXX_FILIAL+XXX_ID ). Por isso procuro da posicao 15 em diante
				if substr( SIX->CHAVE , 15 , nTamFldId ) == cFieldId
					nIdIndex	:=	val( SIX->ORDEM )
					//Guardo este alias e chave no array estático para agilizar futuras pesquisas do mesmo alias
					aAdd( __aIdIndex , { cAliasTAF , nIdIndex } )
					exit
				endif
			Endif 
			SIX->( dbSkip() )
		enddo
	endif
	
	restArea( aAreaSIX )
	
endif

return nIdIndex

//---------------------------------------------------------------------
/*/{Protheus.doc} TafVldAmb
Função tem como objetivo realizar a validação do dicionário de dados, verificando se o TAF
esta em uma versão compatível com a execução da integração Online.

Para a versão 12 essa função não tem sentido pois sempre que utilizada a integração online
o dicionário do cliente estará atualizado devido a execução do upddistr, porém com a nova estruturação 
dos fontes o módulo SIGAFIS irá possuir fontes únicos (MATXFIS, por exemplo), assim devemos manter 
a função para que na versão 12 sempre retorne .T., indicando que o dicionário está atualizado.

@Author     Rodrigo Aguilar
@Since       10/10/2016
@Version    1.0

@param cEscopo   - Compatibilidade com a versão 11
       cIdentity - Compatibilidade com a versão 11 

@return .T. 

/*/
//---------------------------------------------------------------------
Function TafVldAmb( cEscopo , cIdentity )

Return .T.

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

Local cEnter		as character
Local cMensagem	as character
Local cVersion	as character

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
function TAFObrVldEnv( aFields as array , aTables as array )

local	nX		as numeric
local	nOpc		as numeric
local	cCmpNoEx	as character
local	cTblNoEx	as character
local	cMsg		as character
local	lRet		as logical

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
/*/{Protheus.doc} CboTpAdmiss()

Função que retorna as opções do CBO do evento S-2200

@author Ricardo Lovrenovic
@since 07/11/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Function CboTpAdmiss()
Local cString as Char

cString := "1="+STR0015+";" //"Admissão"
cString += "2="+STR0016+";" //"Transferência de empresa do mesmo grupo econômico"
cString += "3="+STR0017+";" //"Transferência de empresa consorciada ou de consórcio"
cString += "4="+STR0018+";" //"Transferência por motivo de sucessão, incorporação, cisão ou fusão"
cString += "5="+STR0019 //"Transferência do empregado doméstico para outro representante da mesma unidade familiar"

Return(cString)

//---------------------------------------------------------------------
/*/{Protheus.doc} CboTpRegJ

Função que retorna as opções do CBO do evento S-2200 e S-2206
Campos: CUP_TPREGJ e T1V_TPREGJ
Tag: tpRegJor
Definição: Identifica o regime de jornada do empregado

@author Ricardo Lovrenovic / Felipe Rossi Moreira
@since 07/11/2017 / 21/11/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Function CboTpRegJ()
Local cString as Char

cString := "1="+STR0020+";" //"Submetidos a Horário de Trabalho (Cap. II da CLT)"
cString += "2="+STR0021+";" //"Atividade Externa especificada no Inciso I do Art. 62 da CLT"
cString += "3="+STR0022+";" //"Funções especificadas no Inciso II do Art. 62 da CLT"
cString += "4="+STR0023 //"Teletrabalho, previsto no Inciso III do Art. 62 da CLT"

Return(cString)

//---------------------------------------------------------------------
/*/{Protheus.doc} CbotpPgto

Função que retorna as opções do CBO do evento S-1210
Campos: T3Q_TPPGTO
Tag: tpPgto
Definição: Informar o tipo de pagamento

@author Felipe Rossi Moreira
@since 30/11/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Function CbotpPgto()
Local cString as Char

cString := "1="+STR0024+";" //"Pagamento de remuneração, conforme apurado em {dmDev} do S-1200"
cString += "2="+STR0025+";" //"Pagamento de verbas rescisórias conforme apurado em {dmDev} do S-2299"
cString += "3="+STR0026+";" //"Pagamento de verbas rescisórias conforme apurado em {dmDev} do S-2399"
cString += "5="+STR0027+";" //"Pagamento de remuneração conforme apurado em {dmDev} do S-1202"
cString += "6="+STR0028+";" //"Pagamento de Benefícios Previdenciários, conforme apurado em {dmDev} do S-1207"
cString += "7="+STR0029+";" //"Recibo de férias"
cString += "9="+STR0030 //Pagamento relativo a competências anteriores ao início de obrigatoriedade dos eventos periódicos para o contribuinte

Return(cString)

//---------------------------------------------------------------------
/*/{Protheus.doc} CboIndCum

Função que retorna as opções do CBO do evento S-2299
Campos: CMD_INDCUM
Tag: indCumprParc
Definição: Indicador de cumprimento de aviso prévio:

@author Felipe Rossi Moreira
@since 19/12/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Function CboIndCum()
Local cString as Char

cString := "0="+STR0031+";" //Cumprimento total
cString += "1="+STR0032+";" //Cumprimento parcial em razão de obtenção de novo emprego pelo empregado
cString += "2="+STR0033+";" //Cumprimento parcial por iniciativa do empregador
cString += "3="+STR0034+";" //Outras hipóteses de cumprimento parcial do aviso prévio
cString += "4="+STR0035		//Aviso prévio indenizado ou não exigível

Return(cString)

//---------------------------------------------------------------------
/*/{Protheus.doc} CboCodAjus

Função que retorna as opções de combo do código de ajuste 
Campos: T9T_CODAJU
Tag: CodAjuste
Definição: Código de Ajuste da contribuição apurada no período

@author anieli.rodrigues
@since 29/01/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Function CboCodAjus()
	
	Local cString as Char
	
	cString := "01="+STR0058+";" //Ajuste da CPRB: Adoção do Regime de Caixa
	cString += "02="+STR0059+";" //Ajuste da CPRB: Diferimento de Valores a recolher no período
	cString += "03="+STR0060+";" //Adição de valores Diferidos em Período(s) Anteriores(es)
	cString += "04="+STR0061+";" //Exportações diretas
	cString += "05="+STR0062+";" //Transporte internacional de cargas
	cString += "06="+STR0063+";" //Vendas canceladas e os descontos incondicionais concedidos
	cString += "07="+STR0064+";" //IPI, se incluído na receita bruta
	cString += "08="+STR0065+";" //ICMS, quando cobrado pelo vendedor dos bens ou prestador dos serviços na condição de substituto tributário
	cString += "09="+STR0066+";" //Receita bruta reconhecida pela construção, recuperação, reforma, ampliação ou melhoramento da infraestrutura, cuja contrapartida seja ativo intangível representativo de direito de exploração, no caso de contratos de concessão de serviços públicos
	cString += "10="+STR0067+";" //O valor do aporte de recursos realizado nos termos do art 6 §3 inciso III da Lei 11.079/2004
	cString += "11="+STR0068 //Demais ajustes oriundos da Legislação Tributária, estorno ou outras situações.

Return(cString)