#INCLUDE "Protheus.ch"
#INCLUDE "UPDNGCH.CH"
#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMNT28 ³ Autor ³Jackson Machado        ³ Data ³18/08/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Adequação de dicionário para grupo de campos                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT28()
	Local cModulo := "MNT" 
	Local bPrepar := {|| fMDT28INI() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDT28INI ³Autor ³Jackson Machado        ³ Data ³18/08/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT28                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT28INI()

	nTamSB1	 := 15
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("B1_COD")
		nTamSB1 := SX3->X3_TAMANHO
	Endif
	nTamFilial:= If(FindFunction("FWSizeFilial"),FwSizeFilial(),LEN(TR3->TR3_FILIAL))
	lTTT 		 := .F.
	aSX2		 := {}
	aSx3Alter := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd (aSX2, {"TR3"})
	dbSelectArea("SX2")
	dbSetOrder(1)
    If dbSeek("TTT")
		aAdd (aSX2, {"TTT"})
		lTTT := .T.
    Endif
   	dbSelectArea("SX3")
 	dbSetOrder(2)
 	If dbSeek("TTC_DATA")
 		aAdd (aSX2, {"TTC"})
 	Endif
   
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 Alter º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	aSX3Alter := {}	
 	aAdd(aSx3Alter,{"TR3","TR3_CODPRO","X3_TAMANHO",nTamSB1})
  	aAdd(aSx3Alter,{"TR3","TR3_CODPRO","X3_GRPSXG","030"})
 	dbSelectArea("SX3")
 	dbSetOrder(2)
 	If dbSeek("TTC_DATA")
 		aAdd(aSx3Alter,{"TTC","TTC_DATA","X3_TAMANHO",8})
 	Endif
 	If lTTT
		aAdd(aSx3Alter,{"TTT","TTT_FILPRO","X3_TAMANHO",nTamFilial})
		aAdd(aSx3Alter,{"TTT","TTT_FILPRO","X3_GRPSXG","033"})
	Endif
 
Return
