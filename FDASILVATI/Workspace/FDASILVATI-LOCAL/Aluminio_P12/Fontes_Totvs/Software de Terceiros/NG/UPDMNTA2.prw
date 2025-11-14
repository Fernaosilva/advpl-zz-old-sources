#Include 'Protheus.ch'

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTA2
Alteração do tamanho do campo TTF_PLACA

@author Tainã Alberto Cardoso
@since 08/10/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTA2()
    Local cModulo := "MNT"
    Local bPrepar := {|| UPDMNTA2INI() } 
    Local nVersao := 1
        
    NGCriaUpd(cModulo,bPrepar,nVersao)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTA2INI
Funcao que carrega variáveis para alteração do dicionário.

@author Tainã Alberto Cardoso
@since 08/10/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTA2INI()
    
    //-------------------------------------------
    //Variáveis PRIVATE utilizadas pelo NGCRIUPD
    //------------------------------------------- 
    aSX2 := {} 
    aSx3Alter := {} 

    //--------------------------
    //Prepara a tabela SX2
    //--------------------------
    aAdd(aSX2,{"TTF"})
    
    //-----------------
	// Alteracao de campos
	//-----------------

	aAdd(aSx3Alter,{"TTF","TTF_PLACA","X3_TAMANHO" ,8})

Return