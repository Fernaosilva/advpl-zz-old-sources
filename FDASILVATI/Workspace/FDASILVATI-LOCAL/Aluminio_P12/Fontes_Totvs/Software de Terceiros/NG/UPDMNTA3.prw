#Include 'Protheus.ch'

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTA3
Deleta indice criado incorretamente na tabela TS1

@author Tainã Alberto Cardoso
@since 13/11/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTA3()
    Local cModulo := "MNT"
    Local bPrepar := {|| UPDMNTA3IN() } 
    Local nVersao := 1
        
    NGCriaUpd(cModulo,bPrepar,nVersao)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTA3INI
Funcao que carrega variáveis para alteração do dicionário.

@author Tainã Alberto Cardoso
@since 13/11/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTA3IN()

dbSelectArea("SIX")
dbSetOrder(1)
If dbSeek( "TS1"+"4") .And. Alltrim(CHAVE) == 'TS1_FILIAL+TS1_DOCTO+TS1_NUMSE2'
	RecLock("SIX",.F.)
	dbDelete()
	MsUnlock("SIX")
EndIf

TcInternal(60,RetFullName("TS1") + "|" + RetFullName("TS1") + "4 ")

Return