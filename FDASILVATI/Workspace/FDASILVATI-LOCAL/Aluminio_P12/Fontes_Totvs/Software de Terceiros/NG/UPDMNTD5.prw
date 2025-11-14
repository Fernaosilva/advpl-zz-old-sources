#include 'protheus.ch'
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTD5
Update para aumentar o tamanho do campo TTA_CONBOM para 3 casas decimais

@author Wexlei Silveira
@since 21/02/2017
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
user function UPDMNTD5()
	Local cModulo := "MNT"
	Local bPrepar := {|| UPDMNTD5IN()}
	Local nVersao := 1
	Local bFinish := .T.

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTD5IN
Função que carrega variáveis para alteração do dicionário.

@author Wexlei Silveira
@since 21/02/2017
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTD5IN()

/*---------------------------------------------------------------------
PREPARANDO SX2
---------------------------------------------------------------------*/ 
aAdd(aSX2,{"TTA"})

/*---------------------------------------------------------------------
PREPARANDO SX3
---------------------------------------------------------------------*/

aAdd(aSX3Alter,{"TTA", "TTA_CONBOM", "X3_DECIMAL", 3})
aAdd(aSX3Alter,{"TTA", "TTA_TOTCOM", "X3_DECIMAL", 3})
aAdd(aSX3Alter,{"TTA", "TTA_CONBOM", "X3_PICTURE", "@E 9,999,999.999"})
aAdd(aSX3Alter,{"TTA", "TTA_TOTCOM", "X3_PICTURE", "@E 9,999,999.999"})

Return