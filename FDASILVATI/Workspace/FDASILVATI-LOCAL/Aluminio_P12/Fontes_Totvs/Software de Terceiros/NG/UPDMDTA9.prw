#INCLUDE "UPDMDTCH.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTA9
Preenchimentos dos campos da rotina de Epi X Risco.

@author Jean Pytter da Costa
@since 22/09/2014
@version 1.0
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDTA9()
    
    Local cModulo := "MDT"
    Local bPrepar := {|| .T. }
    Local nVersao := UPDVERSAO
    Local bFinish := {|| fMDTA9FIM() }
    
    NGCRIAUPD( cModulo, bPrepar, nVersao, bFinish )    
    
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTA9FIM
Efetua atualização dos campos de Agente
que estão vazios na rotina MDTA130.

@author Jean Pytter da Costa
@since 22/09/2014
@version 1.0
@return .T.
/*/
//---------------------------------------------------------------------
Static Function fMDTA9FIM()

NGUpdObserv( STR1358 ,.F.) //"Atualiza os campos Código do Agente que estão vazios."
dbSelectArea("TNX")
dbSetOrder(2)
dbGoTop()
While !Eof()
	dbSelectArea("TN0")
	dbSetOrder(1)
	If dbSeek( xFilial( "TN0" , TNX->TNX_FILIAL ) + TNX->TNX_NUMRIS )
		If Empty(TNX->TNX_AGENTE) 
			RecLock("TNX",.F.)
			TNX->TNX_AGENTE	:= TN0->TN0_AGENTE
			TNX->(MsUnlock())
		EndIf
	EndIf
	dbSelectArea("TNX")
	dbSkip()	
End
	
Return .T.