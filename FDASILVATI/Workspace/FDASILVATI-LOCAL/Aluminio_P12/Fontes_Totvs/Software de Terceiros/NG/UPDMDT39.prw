#Include "UPDNGCH.CH"
#Include "Protheus.ch"
#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDMDT39  ³ Autor ³Roger Rodrigues        ³ Data ³04/07/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que corrige os campos de login de usuario            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT39()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT39INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := Nil
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fMDT39INI  ³Autor ³Roger Rodrigues        ³ Data ³04/07/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT39                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT39INI()	
	
	aSX2      := {}
	aSx3Alter := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX2, {"TNW"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3Alter, {"TNW","TNW_LOGIN" ,"X3_TAMANHO",25})
	aAdd(aSX3Alter, {"TNW","TNW_LOGIN" ,"X3_F3","QUS"})
	aAdd(aSX3Alter, {"TNW","TNW_LOGIN" ,"X3_PICTURE",""})
	aAdd(aSX3Alter, {"TNW","TNW_USUFIM","X3_TAMANHO",25})
	aAdd(aSX3Alter, {"TNW","TNW_USUFIM","X3_F3","QUS"})
	aAdd(aSX3Alter, {"TNW","TNW_USUFIM","X3_PICTURE",""})
	aAdd(aSX3Alter, {"TNW","TNW_USUFIM","X3_TITULO",STR0962})//"Usuário Fin."
	aAdd(aSX3Alter, {"TNW","TNW_USUFIM","X3_TITSPA",STR0962})//"Usuário Fin."
	aAdd(aSX3Alter, {"TNW","TNW_USUFIM","X3_TITENG",STR0962})//"Usuário Fin."
	aAdd(aSX3Alter, {"TNW","TNW_USUFIM","X3_DESCRIC",STR0963})//"Usuário Finalizador"
	aAdd(aSX3Alter, {"TNW","TNW_USUFIM","X3_DESCENG",STR0963})//"Usuário Finalizador"
	aAdd(aSX3Alter, {"TNW","TNW_USUFIM","X3_DESCSPA",STR0963})//"Usuário Finalizador"

	If FindFunction("MDT175VAL")
		aAdd(aSX3Alter, {"TNW","TNW_LOGIN" ,"X3_VALID","MDT175VAL('TNW_LOGIN')"})
		aAdd(aSX3Alter, {"TNW","TNW_USUFIM" ,"X3_VALID","MDT175VAL('TNW_USUFIM')"})
	Endif
		
	aHelp := {}
	aAdd(aHelp,{"TNW_USUFIM",STR0964})//"Usuário finalizador do evento."
		
Return
