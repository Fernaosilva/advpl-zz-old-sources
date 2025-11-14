#include 'totvs.ch'
#include 'Protheus.ch'
#include 'ISAMQry.ch'

Function ListSrv (cEnvironment)


Local aInfo := GetUserInfoArray()
Local aInfo2 := {}
Local aSmartHtml := StrToKArr(GetPvProfString("environment","SMARTHTML","",GetADV97()), ":")
Local aNewServer := StrToKArr(GetPvProfString("environment","NEWSERVER","",GetADV97()), ":")
Local oRpcSrv := TRpc():New( GetEnvServer() )

Default cEnvironment := ""

If oRpcSrv:Connect(aSmartHtml[1], Val(aSmartHtml[2]))
	aInfo2 := oRpcSrv:CallProc("GetUserInfoArray")
	SmArraJoin(aInfo, aInfo2)
	oRpcSrv:disconnect()
EndIf

aInfo := XSELECT #(pTab1[1]), #(pTab1[2]), #(pTab1[5]), #(pTab1[7]), #(pTab1[8]) ; //5 to 4
		FROM (ARR aInfo ;
		FOR pTab1[6] == cEnvironment .and. !Empty(pTab1[4]) ;
		)

If !Empty(aNewServer) .And. oRpcSrv:Connect(aNewServer[1], Val(aNewServer[2]))
	aInfo2 := oRpcSrv:CallProc("ListSrv", cEnvironment)
	SmArraJoin(aInfo, aInfo2)
	oRpcSrv:disconnect()
EndIf

Return aInfo

/*/{Protheus.doc} SmArraJoin
	Adiciona os itens da segundo array à primeira
@author thiago.santos
@since 24/01/2015
@version 1.0
		
@param aArray1, array, array onde os itens serão adicionados
@param aArray2, array, array de onde os itens serão obtidos

@return boolean, se foi ou não adicionado algum item
/*/

Static Function SmArraJoin(aArray1, aArray2)
Local nLen       := Len(aArray2)
Local nI

For nI := 1 To nLen
	aAdd(aArray1, aArray2[nI])
Next

Return (nLen > 0)

