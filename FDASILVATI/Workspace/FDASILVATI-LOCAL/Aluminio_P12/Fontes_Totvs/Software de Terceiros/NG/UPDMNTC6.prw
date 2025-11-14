#include 'Protheus.ch'

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC6
Update para utilização do parâmetro MV_NGPERCV 

@author Wexlei Silveira
@since 19/07/2016
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTC6()
	Local cModulo := "MNT"
	Local bPrepar := {|| UPDMNTC6IN()}
	Local nVersao := 1
	Local bFinish := .T.

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC6IN
Função que carrega variáveis para alteração do dicionário.

@author Wexlei Silveira
@since 19/07/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTC6IN()

Local nSizeFil	 := If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(SX6->X6_FIL))

aSX2		:= {}
aSX6		:= {}
aSX3Alter	:= {}

/*---------------------------------------------------------------------
PREPARANDO SX2
---------------------------------------------------------------------*/ 


/*---------------------------------------------------------------------
PREPARANDO SX3
---------------------------------------------------------------------*/


/*---------------------------------------------------------------------
PREPARANDO SX6
---------------------------------------------------------------------*/

aAdd(aSX6, {"MV_NGPERCV","N","Estabelece mínimo percentual para realizar virada",;
				 			"Estabelece mínimo percentual para realizar virada",;
							"Estabelece mínimo percentual para realizar virada",;
							"de contador. Informe um valor entre 1 e 100",;
							"de contador. Informe um valor entre 1 e 100",;
							"de contador. Informe um valor entre 1 e 100",;
						 	"ou vazio para não considerar.",;
						 	"ou vazio para não considerar.",;
						 	"ou vazio para não considerar.",;
						 	" "," "," ","S"})

Return