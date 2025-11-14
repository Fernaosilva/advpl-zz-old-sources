#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"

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
dbSelectArea( cAliasAtu )
if  cReleaseAtu <> '12'
	lFindCmp := ( FieldPos( cCampo ) > 0 )  
else
	lFindCmp := ( ColumnPos( cCampo ) > 0 )
endif

Return ( lFindCmp )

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