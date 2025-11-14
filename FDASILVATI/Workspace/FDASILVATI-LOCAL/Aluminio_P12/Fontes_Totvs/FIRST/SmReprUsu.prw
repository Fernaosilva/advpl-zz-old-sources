#INCLUDE "PROTHEUS.CH"
#INCLUDE "ISAMQry.ch"

//Estas funções são chamadas pela lib durante a conversão do arquivo de senhas (firstpss > sigapss)
Function SmBkpUsu()

dbSelectArea(0)
BackupTab("SA1", "SA1BKPUSER")
BackupTab("SC2", "SC2BKPUSER")

If Select("SA1BKPUSER") > 0
	SA1BKPUSER->(dbCloseArea())
EndIf

If Select("SC2BKPUSER") > 0
	SC2BKPUSER->(dbCloseArea())
EndIf

Return

//Estas funções são chamadas pela lib durante a conversão do arquivo de senhas (firstpss > sigapss)
Function SmReprUsu(cUserAnt, cUserNew)
Private cuserparam := cUserAnt

UPDATE SA1 SET (A1_CODUSER) ;
				VALUES (cUserNew) ;
			WHERE A1_CODUSER == ?cUserParam?

UPDATE SC2 SET (C2_APROVA) ;
				VALUES (cUserNew) ;
			WHERE C2_APROVA == ?cUserParam?
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BackupTab
Função para efetuar backup da tabela.
@author Rafael Augusto
@since 10/08/2012
/*/
//-------------------------------------------------------------------
//cOri := Alias de Origem
//cDest:= Nome do Backup
Static Function BackupTab(cOri,cDest)
Local cFile 	  := ""
Local cFileDest := ""
Local lRet      := .F.
Local cBD		:= 'TOP'
#IFDEF TOP
	cFile:=cOri
	cFileDest:=cDest   
	DBUSEAREA(.F.,'TOPCONN',cFileDest,cFileDest)
#Else
	cFile:= '\DATA\'+cOri+GetDBExtension()
	cFileDest:= '\DATA\'+cDest+GetDBExtension()
	cBD := 'CTREE'
#EndIf

DbSelectArea(cOri)
If Select(cOri) > 0 .and. Iif (cBD == 'CTREE', !File(cFileDest), !(select(cFileDest) > 0)) 
	lRet := MsCopyFile(cFile,cFileDest)
EndIf

Return lRet