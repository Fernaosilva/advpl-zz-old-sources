#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FINXSE5.CH"

Static nTamFil	:= Len(cFilAnt)


//-------------------------------------------------------------------
/*/{Protheus.doc} FINDELFKs
Função para retornar a identificação do processo do movimento
financeiro

@param cChave, Identificação do registro de origem
@param cAlias, Identificação da tabela de origem

@author Totvs
@since 18/04/2014
@version P12
/*/
//-------------------------------------------------------------------

Function FINDELFKs(cChave, cAlias)

Local aArea := GetArea()

dbSelectArea( "FK7" )
FK7->(DbSetOrder(2)) //FK7_FILIAL+FK7_ALIAS+FK7_CHAVE         
If MsSeek(xFilial("FK7")+cAlias+cChave)
	Reclock("FK7", .F.)
		FK7->(DbDelete())
	FK7->(Msunlock())
Endif	

RestArea(aArea)

Return 



	
/*{Protheus.doc}FINGRVFK7
Verifica se existe FK7 para o título, caso não exista grava
Retorno: FK7_IDDOC
@author Totvs
@since  23/04/2014
@version P12
*/
Function FINGRVFK7(cAlias, cChave, cFilMov)
	Local aAreaAnt	:= GetArea()
	Local cRet 		:= ""
	Local lChave	:= .T.
	
	Default cFilMov := Substr(cChave,1,nTamFil)
 
 	dbSelectArea("FK7")
 	dbSetOrder(2)
 
 	If msSeek(xFilial("FK7", cFilMov)+cAlias+cChave)
 		cRet := FK7->FK7_IDDOC
 	Else

		//Tratativa para validar a ocorrência de repetição da chave da FWUUIDV4, caso ocorra	
 		FK7->(dbSetOrder(1))
 		While lChave
 			
 			cRet:= FWUUIDV4()
 		
 			If MsSeek(xFilial("FK7", cFilMov)+cRet)
 				lChave = .T.
 			Else
 				lChave := .F.
 			EndIf 
 			
 		EndDo
 		
 		Reclock("FK7", .T.)
 		FK7_FILIAL := xFilial("FK7", cFilMov)
 		FK7_IDDOC:= cRet
		FK7_ALIAS:= cAlias
		FK7_CHAVE:= cChave  
		
		FK7->(Msunlock())
 	Endif
 
 	RestArea(aAreaAnt)
Return cRet
	
//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}FinFK7Key
Processa e retorna a chave do título gravada na tabela FK7

@param cKeyOrig, Chave original gravada na tabela FK7 para processamento
@param cIdDoc, IdDoc da tabela FK7. Caso seja passado posicionará a tabela FK7 para obter a chave (FK7_CHAVE)

@return cChave, Chave processada para utilizar em Seeks e demais posicionamentos de títulos

@author Pedro Pereira Lima
@since  09/09/2015
@version 12.1.7
/*/
//-------------------------------------------------------------------------------------------------------------
Function FinFK7Key(cKeyOrig,cIdDoc)
Local cChave	:= ''
Local aQuebra	:= {}
Local aTamCpos	:= {}

Default cKeyOrig	:= ''
Default cIdDoc		:= ''

aAdd(aTamCpos,TamSXG('033')[1])
aAdd(aTamCpos,               3)
aAdd(aTamCpos,TamSXG('018')[1])
aAdd(aTamCpos,TamSXG('011')[1])
aAdd(aTamCpos,               3)
aAdd(aTamCpos,TamSXG('001')[1])
aAdd(aTamCpos,TamSXG('002')[1])

If !Empty(cIdDoc)
	FK7->(DbSetOrder(1)) // Filial + IdDoc
	FK7->(DbSeek(xFilial('FK7')+cIdDoc))
	cKeyOrig := FK7->FK7_CHAVE
EndIf

//Transforma a linha em um array com todos os registros
aQuebra := StrToKarr(cKeyOrig,'|')

cChave := PadR(aQuebra[1],aTamCpos[1]) // Filial
cChave += PadR(aQuebra[2],aTamCpos[2]) // Prefixo
cChave += PadR(aQuebra[3],aTamCpos[3]) // Numero
cChave += PadR(aQuebra[4],aTamCpos[4]) // Parcela
cChave += PadR(aQuebra[5],aTamCpos[5]) // Tipo
cChave += PadR(aQuebra[6],aTamCpos[6]) // Cliente
cChave += PadR(aQuebra[7],aTamCpos[7]) // Loja

Return cChave
