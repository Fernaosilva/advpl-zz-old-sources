#Include 'Protheus.ch'

/*{Protheus.doc}  Rup_ATF( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
Filtro 

@author Totvs

@version P12
@since   26/12/2016
@return  Nil
@obs

Função de ajuste de base para os dados que não sao alterados pelo UDPDISTR devido regra de atualizacao. 
 

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002  
@param  cRelFinish - Release de chegada Ex: 005 
@param  cLocaliz   - Localização (país). Ex: BRA 
*/
Function RUP_ATF( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
Local cRelLoop	:= ""
Local nRelease	:= 0 

//Atualiza SX3
ATFAtuSx3(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)

Return

/*{Protheus.doc}  ATFAtuSX3
Perguntes

@author kassia.caregnatto
   
@version P12
@since   06/06/2017
*/
Static Function ATFAtuSX3(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)

Local aArea    := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local aDados := {}

// Atualiza dicionario
aAdd( aDados, { { 'NL_BLOQ' }, { { 'X3_WHEN', 'M->NL_TIPOLOC == "1"', 'INCLUI .AND. M->NL_TIPOLOC == "1"' } } } )

EngSX3116( aDados )

RestArea(aAreaSX3)
RestArea(aArea)

Return 