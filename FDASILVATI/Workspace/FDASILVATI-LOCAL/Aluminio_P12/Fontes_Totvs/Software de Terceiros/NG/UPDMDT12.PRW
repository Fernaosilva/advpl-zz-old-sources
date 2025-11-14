#include "Protheus.ch"
#include "Tbiconn.ch"
#include "UPDNGCH.CH"

#define UPDVERSAO 1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT12 ³ Autor ³ Andrey Martim Pegorini³ Data ³08/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao do campo Memo na tabela Ambiente Fisico            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT (Ver11 - UPDMDT12)                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT12()

	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIni12() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fFim12() }

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fUpdIni12 ³Autor ³ Andrey Martim Pegorini³ Data ³08/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT12                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fUpdIni12()

aSX2 := {}
aSIX := {}
aSX3 := {}
aSX6 := {}
aSX7 := {}
aSXB := {}
aSx3Alter := {}
aHelp := {}

aAdd(aSX2,{"TNE",Nil,Nil,Nil,Nil,Nil,Nil})

cOrdTNE := nil
dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("TNE_DESAMB")
	cOrdTNE := SX3->X3_ORDEM
Endif
dbSetOrder(1)
//Aadd(aSX3,{"TNE",Nil,"TNE_MEMOCD","C",6,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
//			0,"Descricao","Descricao","Descricao",; //Decimal//Titulo//Titulo SPA//Titulo ENG
//			"Descricao","Descricao","Descricao",; //Decimal//Titulo//Titulo SPA//Titulo ENG
//			"@!","NaoVazio()",X3_NAOUSADO_USADO,"",;//Picture//VALID//USADO//RELACAO
//			" ",1,X3_USADO_RESERV,""," ","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
//			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
//			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
//			"","","","","","N","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
//			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

//			" "," ",X3_EMUSO_USADO,'If(inclui,"",MSMM(TNE->TNE_MEMOCD,80))',;//Picture//VALID//USADO//RELACAO

Aadd(aSX3,{"TNE",cOrdTNE,"TNE_MEMODS","M",80,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Descricao","Descricao","Descricao",; //Decimal//Titulo//Titulo SPA//Titulo ENG ***** "Carac Padrao"###"Carac Padrao"###"Carac Padrao"
			"Descricao","Descricao","Descricao",; //Decimal//Titulo//Titulo SPA//Titulo ENG ***** "Carac Padrao"###"Carac Padrao"###"Carac Padrao"
			" "," ",X3_EMUSO_USADO,"",;//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,""," ","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

//aAdd(aHelp,{"TNE_MEMOCD","Descrição detalhada do ambiente fisico.",,," "})
aAdd(aHelp,{"TNE_MEMODS","Descrição detalhada do ambiente fisico.",,," "})

aAdd(aSx3Alter,{"TNE","TNE_DESAMB" ,"X3_USADO"	, X3_NAOUSADO_USADO ,""})
aAdd(aSx3Alter,{"TNE","TNE_DESAMB" ,"X3_BROWSE"	, "N"				,""})
aAdd(aSx3Alter,{"TNE","TNE_DESAM1" ,"X3_USADO"	, X3_NAOUSADO_USADO ,""})
aAdd(aSx3Alter,{"TNE","TNE_DESAM2" ,"X3_USADO"	, X3_NAOUSADO_USADO ,""})
aAdd(aSx3Alter,{"TNE","TNE_DESAM3" ,"X3_USADO"	, X3_NAOUSADO_USADO ,""})
aAdd(aSx3Alter,{"TNE","TNE_DESAM4" ,"X3_USADO"	, X3_NAOUSADO_USADO ,""})

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fFim12   ³ Autor ³ Andrey Martim Pegorini³ Data ³08/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche automaticamente o campo novo.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fFim12()

dbSelectArea("TNE")
dbSetOrder(1)
dbGoTop()
While !Eof()
	RecLock("TNE",.F.)
	cDados := AllTrim(TNE->TNE_DESAMB)+" "+AllTrim(TNE->TNE_DESAM1)+" "+AllTrim(TNE->TNE_DESAM2)+" "+AllTrim(TNE->TNE_DESAM3)+" "+AllTrim(TNE->TNE_DESAM4)
	//MSMM(,80,,cDados,1,,,"TNE","TNE_MEMOCD")
	TNE->TNE_MEMODS := cDados
	TNE->(MsUnlock())
	dbSelectArea("TNE")
	dbSkip()
End

Return