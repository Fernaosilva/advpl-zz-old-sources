#include "BIXDefs.ch"

Static lUseCC2 	:= AliasInDic("CC2")
Static cCodPLoc	:= FindSYACod()	//Código do país de instalação do Protheus 
Static lCliReg	:= BIXParInfo( PARM_CLIREG, "L", .F. )


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVldRegGeo
Função que valida o relacionamento da região (estado, cidade e país).
@param cAlias 		Alias em que as informações serão baseadas.
@param cAliasFato 	Alias da fato
@param cEstado		Informação do estado para pesquisa.
@param cCodMun		Informação da cidade para pesquisa.
@param cPais		Informação do país para pesquisa.
@param cAliasTmp	Alias caso utilize informações da query para pesquisa.

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return Vetor com as validações a serem feitas para a região
/*/
//-------------------------------------------------------------------
Function BIXVldRegGeo( cAlias, cAliasFato, cEstado, cCodMun, cPais, cAliasTmp )
	Local aArea 		:= GetArea()
	Local aVldReg		:= {}
	Local aVldCC2		:= {}
	Local aVldSX5		:= {}
	Local aVldSYA		:= {}
	Local aCpoVldSX5	:= {}
	Local aCpoVldSYA	:= {}
	Local cPrefixo		:= PrefixoCpo(cAlias)
	
	Local lFindCli	:= (cAlias == "SA1" .And. lCliReg)
	Local lFindPais	:= .F.
	Local lFindEst	:= .F.
	
	Default cEstado 	:= ""
	Default cCodMun 	:= ""
	Default cPais		:= ""
	Default cAliasTmp	:= cAlias

	// Define os vetores de validação
	If lUseCC2
		aCpoVldSX5:= {"CC2_EST"}
		aCpoVldSYA:= {"CC2_CODMUN"}
	Else
		aCpoVldSX5:= {cAliasFato+"_REGIAO"}
		aCpoVldSYA:= {cAliasFato+"_REGIAO"}
	EndIf

	// Opções para validação da região geográfica (município, estado ou país)
	If cAlias != "SRA"
		aAdd(aVldCC2, { "CC2", 1, {cAliasTmp + "->" + cPrefixo + "_EST", cAliasTmp + "->" + cPrefixo + "_COD_MUN"} , "HJB" , {"CC2_EST", "CC2_CODMUN"} , .T. } ) // Dimensão Região
		aAdd(aVldSX5, { "SX5", 1, {"'12'", cAliasTmp + "->" + cPrefixo + "_EST"}, "HJB" , aCpoVldSX5, .T. } ) // Dimensão Região
		aAdd(aVldSYA, { "SYA", 1, {cAliasTmp + "->" + cPrefixo + "_PAIS"}, "HJB" , aCpoVldSYA, .T. } ) // Dimensão Região		
	Else 
		aAdd(aVldCC2, { "CC2", 1, {cAliasTmp + "->" + cPrefixo + "_NATURAL"}, "HJB" , aCpoVldSX5 , .T. } ) // Dimensão Região
		aAdd(aVldSX5, { "SX5", 1, {"'12'", cAliasTmp + "->" + cPrefixo + "_NATURAL"}, "HJB" , aCpoVldSX5, .T. } ) // Dimensão Região
	EndIf 

	
	// Se utilizar a CC2, pesquisa pelo município
	If lUseCC2 
	 	If CC2->( MSSeek( xFilial("CC2") + cEstado + cCodMun ))
	 		Return aVldCC2
	 	EndIf
 	EndIf


	If lFindCli
		If (!Empty(cPais) .And. (cPais != cCodPLoc .And. SYA->( MSSeek( xFilial("SYA") + cPais )))) 
			aAdd(aVldReg, { "SYA", 1, {cAliasTmp + "->" + cPrefixo + "_PAIS"}, "HJB" , aCpoVldSYA, .T. } ) // Dimensão Região
			lFindPais := .T.
		EndIf
		
		If (cEstado != 'EX' .And. SX5->( MSSeek( xFilial("SX5") + '12' + cEstado )))
			aAdd(aVldReg, { "SX5", 1, {"'12'", cAliasTmp + "->" + cPrefixo + "_EST"}, "HJB" , aCpoVldSX5, .T. } ) // Dimensão Região
			lFindEst := .T.
		EndIf
		
		If !lFindPais .And. !lFindEst
	 		aVldSX5[1][6] := .F. 
	 		Return aVldSX5
		EndIf
	// Se não utilizar a CC2 ou não encontrar referêcia, pesquisa pelo estado
	ElseIf (cEstado != 'EX' .And. SX5->( MSSeek( xFilial("SX5") + '12' + cEstado )))
 		Return aVldSX5
 	// Se não utilizar a CC2 ou não encontrar referêcia, pesquisa pelo país
 	ElseIf (cPais != cCodPLoc .And. SYA->( MSSeek( xFilial("SYA") + cPais )))
 		Return aVldSYA
 	Else // Se não encontrar referêcia em nenhuma das opções acima, assume a falha na pesquisa por estado
 		aVldSX5[1][6] := .F. 
 		Return aVldSX5
	Endif
Return aVldReg
