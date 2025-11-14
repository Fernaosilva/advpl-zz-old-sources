#Include 'Protheus.ch'
#include "error.ch"

/*/{Protheus.doc} SmEnvIni
Inicializa o ambiente do FIRST

@author Guilherme SPadaccia
@since 25/10/2013
@version 1.0
/*/
Function SmEnvIni(cSMEmpresa, cSMFilial, cFunName, cUser)
Local oMeuApp    := SApplication():New(,.F./*Sem Tela*/)

Public dDataBase := DATE()
Public cEmpAnt   := cSMEmpresa
Public cFilAnt   := cSMEmpresa + cSMFilial                                       
Public cPaisLoc  := GetSmlString("PAISLOC","BRA")
Public cAliasEsp := ""   //Variável Pública que conterá todas as tabelas específicas do First

Default cUser    := "Administrador  "
If !FindFunction("FWPoliceLoad")
	__xchghcons({{"Protheus 8","First"},{"Protheus","First"},{"Microsiga","First"}})
EndIf
SetSmallEnv()
FwOpenCadFil()
XX1->(dbSetorder(1))
XX2->(dbSetorder(1))

oMeuApp:dDataBase := Date()
oMeuApp:cUser     := cUser  //Usuario padrao do sistema
oMeuApp:cFunName  := cFunName

SetMainApp(oMeuApp)

Connect()

SmPrepEnv()

Return

/*/{Protheus.doc} SmPrepEnv
Prepara o ambiente do FIRST para ser usado pela primeira vez

@author Paulo Barbosa
@since 22/09/2016
@version 1.0
/*/
Function SmPrepEnv()

OpenData()

ChkFile("SX6")

ChkCFO()
ChkSAC()
ChkSAH()
ChkSA8()
SMCNAB()
ChkSF5()
ChkRMO()

If cPaisLoc <> "BRA"
    CriaSFB()
    CriaSF4()
    CriaSFC()
    CriaSFG()
EndIf

cAliasEsp := GetAliasEsp()  //Reconfigura a variavel para retornar corretamente o xFilial().

Return

/*/{Protheus.doc} SmErrChkFile
Tratamento de erro para alias não encontrado. Deve ser usado junto de errorblocks personalizados,
para que o dbSelectArea abra/crie a tabela caso ela não exista ou esteja fechada

@author Thiago Santos
@since 26/02/2015
@version 1.0
/*/
Function SmErrChkFile(e)
Local lRet       := .F.

If (e:GenCode == EG_NOALIAS)
	lRet := ErrChkfile(e:Operation)
EndIf

Return lRet