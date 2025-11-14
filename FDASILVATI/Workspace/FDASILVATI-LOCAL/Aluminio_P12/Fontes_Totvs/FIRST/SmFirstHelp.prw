#include "Protheus.ch"
#include "ISAMQry.ch"

/*/{Protheus.doc} SmFly01Help
Adiciona um novo help na SXY
	
@author thiago.santos
@since 30/06/2017
@version 1.0
		
@param cId, character, Id da mensagem
@param cErro, character, Mensagem 1 (erro)
@param cSolucao, character, Mensagem 2 (solução)
@param aParams, array, Parâmetros a serem aplicados via i18n
/*/
Function SmFly01Help(cId, cErro, cSolucao, aParams)
Local aRet := GetHelp(cId, cErro, cSolucao)

If !Empty(aParams)
    If Empty(aRet)
        aRet := {cErro, cSolucao}
    EndIf
    aRet[1] := I18N(aRet[1], aParams)
    If !Empty(aRet[2])
        aRet[2] := I18N(aRet[2], aParams)
    EndIf
EndIf

Return aRet

Static Function GetHelp(cId, cMsg1Def, cMsg2Def)
Local aRet := FWGlbCache("TERMDICT_" + cId)

If Empty(aRet)
    aRet := SmSQLGet("SXY", "XY_MSG1,XY_MSG2", "XY_ID = " + Any2DbStr(cId))
    If !Empty(aRet)
        aRet[1] := Alltrim(aRet[1])
        aRet[2] := Alltrim(aRet[2])
        FWGlbCache("TERMDICT_" + cId, aRet)
    EndIf
EndIf

If Empty(aRet)
    If Empty(cMsg1Def)
        SMTHROW TYPE "SERVERERROR" ERROR "Código de Help Inválido"
    EndIf
EndIf

Return aRet

/*/{Protheus.doc} SmAddHelp
Adiciona um novo help na SXY
	
@author thiago.santos
@since 30/06/2017
@version 1.0
		
@param cId, character, Id da mensagem
@param cMsg1, character, Mensagem 1 (erro)
@param cMsg2, character, Mensagem 2 (solução)
/*/
Function SmAddHelp(cId, cMsg1, cMsg2)
Local aRet := SmSQLGet("SXY", "XY_MSG1,XY_MSG2,R_E_C_N_O_", "XY_ID = " + Any2DbStr(cId))

If Empty(aRet)
    RecLock("SXY", .T.)
    XY_ID = cId
    XY_MSG1 = cMsg1
    XY_MSG2 = cMsg2
    MSUnlock()
ElseIf Alltrim(aRet[1]) != cMsg1 .Or. Alltrim(aRet[2]) != cMsg2
    SXY->(dbGoTo(aRet[3]))
    RecLock("SXY", .F.)
    XY_MSG1 = cMsg1
    XY_MSG2 = cMsg2
    MSUnlock()
EndIf

Return

/*/{Protheus.doc} SmFly01Help
Preenche a tabela de helps do Fly01
	
@author thiago.santos
@since 30/06/2017
@version 1.0
/*/
Main Function Fly01Help()

RPCSetEnv("01", "01")
If !SmIsFly01()
    Return
EndIf

SmAddHelp("invalidTESForInflow", "O grupo tributário selecionado é inválido para operações de entrada", "")
SmAddHelp("invalidTESForOutflow", "O grupo tributário selecionado é inválido para operações de saída", "")

MsgInfo("Processo concluído!")
Return