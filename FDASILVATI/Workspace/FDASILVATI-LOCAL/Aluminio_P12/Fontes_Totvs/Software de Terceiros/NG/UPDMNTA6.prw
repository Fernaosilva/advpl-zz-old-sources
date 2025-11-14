#Include 'Protheus.ch'

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTA6
Rotina para alteração de base e dicionario MNT
Altera o tamanho do campo TUI_MOTIVO, TUI_FILORI e TUI_FILDES.

@author Jean Pytter da Costa
@since 29/01/2015
/*/
//---------------------------------------------------------------------
User Function UPDMNTA6()

    Local bPrepar := {|| UPDMNTA6IN() } 
    Local nVersao := 001
        
    NGCriaUpd("MNT", bPrepar, nVersao)
    
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTA6IN
Função que carrega variáveis para alteração do dicionário.

@author Jean Pytter da Costa
@since 29/01/2015
/*/
//---------------------------------------------------------------------
Static Function UPDMNTA6IN()
	
	Local nSizeFil := IIf( FindFunction("FWSizeFilial"), FWSizeFilial(), TamSX3('B1_FILIAL')[1] )
	Local nSizeMot := IIf( ( nSizeMot := TamSX3("TTX_MOTIVO")[1] ) > 0, nSizeMot, 6 )

	aSX2		:= {}
	aSX3Alter	:= {}
	
	/*---------------------------------------------------------------------
	PREPARANDO SX2 
	---------------------------------------------------------------------*/ 
	aAdd(aSX2, {"TUI"})
	
	/*---------------------------------------------------------------------
	PREPARANDO SX3
	---------------------------------------------------------------------*/ 
	
	//---------------------------------------------------------------------
	//Corrige grp. de cmps. dos campos FilOri e FilDes para grp. de filiais
	//---------------------------------------------------------------------
	aAdd(aSX3Alter, {"TUI", "TUI_FILORI", "X3_GRPSXG", "033"})
	aAdd(aSX3Alter, {"TUI", "TUI_FILDES", "X3_GRPSXG", "033"})
	
	//-----------------------------------------------------------------------
	//Corrige o tamanho dos campos FilOri e FilDes conforme tamanho correto,
	//visto que os campos já criados no UPDMNT33 não teriam o tamanho certo.
	//-----------------------------------------------------------------------
	aAdd(aSX3Alter, {"TUI", "TUI_FILORI", "X3_TAMANHO", nSizeFil})
	aAdd(aSX3Alter, {"TUI", "TUI_FILDES", "X3_TAMANHO", nSizeFil})
	
	//-----------------------------------------------------------------------
	//Atualiza o tamanho para o mesmo utilizado na TTX (Mot. Saída Combust.)
	//-----------------------------------------------------------------------
	aAdd(aSX3Alter, {"TUI", "TUI_MOTIVO", "X3_TAMANHO", nSizeMot})
	
	//-----------------------------------------------------------------------
	//Atualiza o valid dos campos devido a cadastro incorreto no AtuSX
	//-----------------------------------------------------------------------
	aAdd(aSX3Alter, {"TUI", "TUI_EMPORI", "X3_VALID", "MNTA651EMP(1)"})
	aAdd(aSX3Alter, {"TUI", "TUI_EMPDES", "X3_VALID", "MNTA651EMP(2)"})
	
	aAdd(aSX3Alter, {"TUI", "TUI_FILORI", "X3_VALID", "MNTA651FIL(1)"})
	aAdd(aSX3Alter, {"TUI", "TUI_FILDES", "X3_VALID", "MNTA651FIL(2)"})
	
	aAdd(aSX3Alter, {"TUI", "TUI_POSORI", "X3_VALID", "MNTA651POS(1)"})
	aAdd(aSX3Alter, {"TUI", "TUI_POSDES", "X3_VALID", "MNTA651POS(2)"})
	
	aAdd(aSX3Alter, {"TUI", "TUI_LOJORI", "X3_VALID", "MNTA651LOJ(1)"})
	aAdd(aSX3Alter, {"TUI", "TUI_LOJDES", "X3_VALID", "MNTA651LOJ(2)"})
	
	aAdd(aSX3Alter, {"TUI", "TUI_TANORI", "X3_VALID", "MNTA651TAN(1)"})
	aAdd(aSX3Alter, {"TUI", "TUI_TANDES", "X3_VALID", "MNTA651TAN(2)"})
	
	aAdd(aSX3Alter, {"TUI", "TUI_COMORI", "X3_VALID", "MNTA651COM(1)"})
	aAdd(aSX3Alter, {"TUI", "TUI_COMDES", "X3_VALID", "MNTA651COM(2)"})
	
	aAdd(aSX3Alter, {"TUI", "TUI_PROORI", "X3_VALID", "MNTA651PRO(1)"})
	aAdd(aSX3Alter, {"TUI", "TUI_PRODES", "X3_VALID", "MNTA651PRO(2)"})

Return