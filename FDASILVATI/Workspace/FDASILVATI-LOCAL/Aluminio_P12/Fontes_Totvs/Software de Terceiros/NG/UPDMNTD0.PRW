#Include 'Protheus.ch'

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTD0
Rotina para alteração de base e dicionario MNT
Altera o tamanho do campo TJ_COULTMA.

@author Diego de Oliveira
@since 05/08/2015
/*/
//---------------------------------------------------------------------
User Function UPDMNTD0()

    Local bPrepar := {|| UPDMNTD0IN() } 
    Local nVersao := 001
        
    NGCriaUpd("MNT", bPrepar, nVersao)
    
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTD0IN
Função que carrega variáveis para alteração do dicionário.

@author Diego de Oliveira
@since 05/08/2016
/*/
//---------------------------------------------------------------------
Static Function UPDMNTD0IN()
	
	Local nSizeFil := TamSX3('TF_CONMANU')[1] 

	aSX2		:= {}
	aSX3Alter	:= {}
	
	/*---------------------------------------------------------------------
	PREPARANDO SX2 
	---------------------------------------------------------------------*/ 
	aAdd(aSX2, {"STJ"})
	
	/*---------------------------------------------------------------------
	PREPARANDO SX3
	---------------------------------------------------------------------*/ 
	
	//-----------------------------------------------------------------------
	//Corrige o tamanho do campo CoUltma tamanho correto (9), para que não gere
	//erro devido à diferença do tamanho do campo TF_CONMANU (12).
	//-----------------------------------------------------------------------
	aAdd(aSX3Alter, {"STJ", "TJ_COULTMA", "X3_TAMANHO", nSizeFil})

Return
