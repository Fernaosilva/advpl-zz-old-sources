#Include "Protheus.ch"
#INCLUDE "UPDMDTCH.CH"

#define UPDVERSAO 2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    | UPDMDT40 | Autor ³ 	  Jackson Machado   ³ Data ³07/07/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atestado médico sequencial											  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT40()

Local cModulo := "MDT" 
Local bPrepar := {|| fUPDMDT40() }
Local nVersao := UPDVERSAO

NGCriaUpd(cModulo,bPrepar,nVersao)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fUPDMDT40 ³Autor ³ 	  Jackson Machado   ³ Data ³07/07/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fUPDMDT40()
	Local lPrimeiro := .T.
	aSx2  := {}
	aSx3  := {}
	aHelp := {}

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX2,{"TNY"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	dbSelectArea("SIX")
	dbSetOrder(1)
	If dbSeek("TNY")
		While !Eof()
			If AllTrim(SIX->CHAVE) == "TNY_FILIAL+TNY_ATEANT"
				If !lPrimeiro
					RecLock("SIX",.F.)
					dbDelete()
					MsUnLock("SIX")
				Endif
				lPrimeiro := .F.
			Endif
			dbSkip()
		End
	Endif
	
	nOrd := NGRETORDEM("TNY","TNY_FILIAL+TNY_ATEANT",.T.)
	If nOrd == 0
		dbSelectArea("SIX")
		dbSetOrder(1)
		dbSeek("TNY")
		While !eof() .and. SIX->INDICE == "TNY"
			nOrd := SIX->ORDEM
			dbSkip()
		End
		nOrd := If(FindFunction("Soma1Old"),Soma1Old(nOrd),Soma1(nOrd))
	Else
		nOrd := cValToChar(nOrd)
	Endif
	aAdd(aSix,{"TNY",nOrd,"TNY_FILIAL+TNY_ATEANT",;
					STR0002,;//"Atestado Anterior"
					STR0002,;//"Atestado Anterior" 
					STR0002,"S","S"})//"Atestado Anterior" 
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aSX3, {"TNY",NIL,"TNY_ATEANT","C",10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0002,STR0002,STR0002,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Atest. Ant."###"Atest. Ant."###"Atest. Ant."
			STR0001,STR0001,STR0001,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Atestado Anterior"###"Atestado Anterior"###"Atestado Anterior"
			"@!",;//Picture
			"",;//Valid
			X3_EMUSO_USADO,;//Usado
			"",;//Relacao
			"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
			"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
			"",;	//VldUser
			"","","",;//Box Port.,Box Esp.,Box Ing.
			"","","","","1",; //PictVar,When,Ini BRW,GRP SXG,Folder		
			"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra 
			
	aAdd(aHelp,{"TNY_ATEANT",STR0003})//"Informe se o atestado tem vinculo com um atestado anterior."

Return
