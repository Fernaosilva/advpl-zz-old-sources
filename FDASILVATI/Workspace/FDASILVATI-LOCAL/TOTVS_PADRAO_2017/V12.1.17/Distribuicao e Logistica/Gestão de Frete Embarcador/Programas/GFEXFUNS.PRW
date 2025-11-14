//#INCLUDE "GFEXFUNS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FILEIO.CH"
Static aCacheSX3 := {}
Static nLenSX3Cache := 0
Static aCacheDICSX3 := {}  
Static nLenDICSX3   := 0
     
/*----------------------------------------------------------------------------------
Funções para suavização
----------------------------------------------------------------------------------*/
/*/{Protheus.doc} GFXCP12116
Função para verificar se o campo existe
@author leonardo.jimenez
@since 13/04/2017
@version 1.0
@param cAlias, cCampo
@return 
@example
@see 
/*/
Function GFXCP12116(cAlias,cCampo,lVerUso)
	Local lRet := .F.
	Default lVerUso := .T.
	
	// Quando a função for chamada no MenuDef, os Alias ainda não existem.
	// Estamos colocando esta proteção para evitar erro ao montar o menu na tela inicial do protheus
	If Select('SX2') == 0
		Return .F.
	EndIf

	If lVerUso
		Return GFXCPUSO(cCampo)
	EndIf

	If (cAlias)->(FieldPos(cCampo)) > 0
		lRet := .T.
	EndIf

Return lRet

/*/{Protheus.doc} GFXXB12116
Função para verificar se a consulta padrão existe
@author leonardo.jimenez
@since 17/04/2017
@version 1.0
@param cConsulta
@return 
@example
@see 
/*/
Function GFXXB12116(cConsulta)
	Local lRet := .F.
  
	If SXB->(msSeek(cConsulta))
		lRet := .T.
	EndIf
Return lRet

/*/{Protheus.doc} GFXXB12117
Função para verificar se a consulta padrão existe
@author leonardo.jimenez
@since 17/04/2017
@version 1.0
@param cConsulta
@return 
@example
@see 
/*/
Function GFXXB12117(cConsulta)
	Local lRet := .F.
  
	If SXB->(msSeek(cConsulta))
		lRet := .T.
	EndIf

Return lRet

/*/{Protheus.doc} GFXCPUSO
Função para verificar se o campo existe no dicionário e é usado
@author siegklenes.beulke
@since 23/05/2017
@version 1.0
@param cCampo
@return 
@example
@see 
/*/
Static Function GFXCPUSO(cCampo)
Return X3Usado(cCampo)

/*/{Protheus.doc} GFXTB12117
Função para verificar se o alias existe
@author leonardo.jimenez
@since 10/05/2017
@version 1.0
@param cAlias
@return 
@example
@see 
/*/
Function GFXTB12117(cAlias)
	// Quando a função for chamada no MenuDef, os Alias ainda não existem.
	// Estamos colocando esta proteção para evitar erro ao montar o menu na tela inicial do protheus
	if Select("SX2") > 0
		SX2->(dbSetOrder(1))
	Else
		Return .F.
	EndIf
Return SX2->(MsSeek(cAlias))


/*/{Protheus.doc} GFXPR12116
Função para verificar se o parâmetro existe
@author siegklenes.beulke
@since 23/05/2017
@version 1.0
@param cParametro
@return 
@example
@see 
/*/
Function GFXPR12116(cParametro)
	Local cFilSpace := Space(FwSizeFilial()) 
Return SX6->(msSeek(cFilSpace + cParametro)) .Or. SX6->(msSeek(xFilial("SX6") + cParametro))

/*/{Protheus.doc} GFXPR12116
Função para verificar se o parâmetro existe
@author siegklenes.beulke
@since 23/05/2017
@version 1.0
@param cParametro
@return 
@example
@see 
/*/
Function GFXPR12117(cParametro)
	Local cFilSpace := Space(FwSizeFilial()) 
Return SX6->(msSeek(cFilSpace + cParametro)) .Or. SX6->(msSeek(xFilial("SX6") + cParametro))

/*/{Protheus.doc} GFXPR12118
Função para verificar se o parâmetro existe (SX6)
@since 07/07/2017
@version 1.0
@param cParametro
@return 
@example
@see 
/*/
Function GFXPR12118(cParametro)
	Local cFilSpace := Space(FwSizeFilial()) 
Return SX6->(msSeek(cFilSpace + cParametro)) .Or. SX6->(msSeek(xFilial("SX6") + cParametro))

/*/{Protheus.doc} GFXPE12118
Função para verificar se o pergunte ou um item do pergunte existe.
@author 
@since 23/06/2017
@version 1.0
@param cPergunte
@return 
@example
@see 
/*/
Function GFXPE12118(cPergunte, cOrdem)
	Local 	cReturn := .F.
	Default cOrdem	:= ""

	Pergunte(cPergunte,.F.)
	SX1->(dbSetOrder(1))
	If SX1->(MsSeek(cPergunte + cOrdem ))
		cReturn := .T.	
	EndIf
	
Return cReturn

/*/{Protheus.doc} GFXCP12117
Função para verificar se o campo existe NA BASE ou está usado no dicionário
@author siegklenes.beulke
@since 24/04/2017
@version 1.0
@param cCampo
@return 
@example
@see 
/*/
Function GFXCP12117(cCampo,lVerUso)
Return GFXCP12118(cCampo,lVerUso)

/*/{Protheus.doc} GFXCP12117
Função para verificar se o campo existe NA BASE ou está usado no dicionário
@author elynton.bazzo
@since 24/04/2017
@version 1.0
@param cCampo
@return 
@example
@see 
/*/
Function GFXCP12118(cCampo,lVerUso)
Return GFXCP12121(cCampo,lVerUso)

/*/{Protheus.doc} GFXCP12117
Função para verificar se o campo existe NA BASE ou está usado no dicionário
@author elynton.bazzo
@since 24/04/2017
@version 1.0
@param cCampo
@return 
@example
@see 
/*/
Function GFXCP12121(cCampo,lVerUso)
	Local cAlias
	Local nPos
	Default lVerUso := .T.
	
	// Quando a função for chamada no MenuDef, os Alias ainda não existem.
	// Estamos colocando esta proteção para evitar erro ao montar o menu na tela inicial do protheus
	if Select("SX2") == 0
		Return .F.
	EndIf

	If lVerUso
		Return GFXCPUSO(cCampo)
	EndIf

	cAlias := SubStr(cCampo,1,At("_",cCampo)-1)
	
	If Len(cAlias) == 2
		cAlias := "S" + cAlias
	EndIf
	If (nPos := aScan(aCacheSX3,{|x| x[1] == cCampo})) == 0
		aAdd(aCacheSX3,{cCampo,(cAlias)->(FieldPos(cCampo)) > 0})
		nLenSX3Cache++
		Return aCacheSX3[nLenSX3Cache,2]
	EndIf
Return aCacheSX3[nPos,2]

/*/{Protheus.doc} GFXPR12121
Função para verificar se o parâmetro existe
@author siegklenes.beulke
@since 23/05/2017
@version 1.0
@param cParametro
@return 
@example
@see 
/*/
Function GFXPR12121(cParametro)
	Local cFilSpace := Space(FwSizeFilial()) 
Return SX6->(msSeek(cFilSpace + cParametro)) .Or. SX6->(msSeek(xFilial("SX6") + cParametro))