#Include 'Protheus.ch'

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTA4
Deleta indice criado incorretamente na tabela TS1

@author Tainã Alberto Cardoso
@since 08/12/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTA4()
    Local cModulo := "MNT"
    Local bPrepar := {|| UPDMNTA4IN() } 
    Local nVersao := 1
        
    NGCriaUpd(cModulo,bPrepar,nVersao)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTA4INI
Funcao que carrega variáveis para alteração do dicionário.

@author Tainã Alberto Cardoso
@since 08/12/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTA4IN()

	aSX2		:= {}
	aSX3Alter	:= {}
	
	/*---------------------------------------------------------------------
	PREPARANDO SX2 
	---------------------------------------------------------------------*/ 
	aAdd(aSX2,{"STJ"})
	
	/*---------------------------------------------------------------------
	PREPARANDO SX3
	---------------------------------------------------------------------*/
	aAdd(aSX3Alter,{"STJ","TJ_SUBSTIT","X3_TAMANHO",100})

Return