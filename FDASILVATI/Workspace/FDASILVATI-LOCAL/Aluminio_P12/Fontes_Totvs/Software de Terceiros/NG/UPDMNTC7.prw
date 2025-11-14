#INCLUDE "UPDMNTCH.CH"
#INCLUDE "Protheus.ch"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC7()
Update utilizado para criar um novo campo na tabela de Abastecimento 
Manual (TQN).

@author	Tainã Alberto Cardoso
@since		29/07/2016
@version	MP11
/*/
//---------------------------------------------------------------------
User Function UPDMNTC7()

	Local cModulo := "MNT"
	Local bPrepar := {|| UPDMNTC7INI()}
	Local nVersao := UPDVERSAO
	Local bFinish
	Local bVerEmp

	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish, bVerEmp )

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC7INI()
Cria um novo campo na tabela de abastecimento manual.

@author	Tainã Alberto Cardoso
@since		29/07/2016
@version	MP11
/*/
//---------------------------------------------------------------------
Static Function UPDMNTC7INI()
	
	
	aHelp := {}
	aSX2  := {}
	aSX3  := {}
	
	//------------------------
	// PREPARANDO SX2 - Tabela
	//------------------------
	aAdd( aSX2, { "TTA" } )
	
	//------------------------
	// PREPARANDO SX3 - CAMPOS
	//------------------------
	aAdd(aSX3Alter,{"TTA","TTA_CONBOM","X3_TAMANHO",11})
	aAdd(aSX3Alter,{"TTA","TTA_CONBOM","X3_DECIMAL",3})                
	aAdd(aSX3Alter,{"TTA","TTA_CONBOM","X3_PICTURE","@E 9,999,999.999"})
	aAdd(aSX3Alter,{"TTA","TTA_TOTCOM","X3_TAMANHO",11})
	aAdd(aSX3Alter,{"TTA","TTA_TOTCOM","X3_DECIMAL",3})                
	aAdd(aSX3Alter,{"TTA","TTA_TOTCOM","X3_PICTURE","@E 9,999,999.999"})
	
	
Return