#Include "Protheus.ch"
#INCLUDE "UPDNGCH.CH"
#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT28 ³ Autor ³Denis                  ³ Data ³19/02/2011 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria os campos TIPOEX (Natureza) nas tabelas     ³±±
±±³          ³TN2, TN8 e TN9                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT28()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fFinal() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fInicio   ³Autor ³Denis                  ³ Data ³19/02/2011 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT28                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fInicio()	

	aSX2		 := {}
	aSX3 		 := {}
	aSIX 		 := {}
	aHelp		 := {}
	aSx3Alter    := {}
	aSX3 		 := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	aAdd(aSX2, {"TN2",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TN8",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TN9",Nil,Nil,Nil,Nil,Nil,Nil})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	cBoxNat := STR0807 //"1=Adm;2=Period;3=Mud.Funcao;4=Ret Trab;5=Dem;6=Adm/Per;7=Per/Dem;8=Adm/Per/Dem;9=Adm/Dem;10=Adm/Mud Func;11=Todos"
 	Aadd(aSX3,{"TN2",nil,"TN2_TIPOEX","C",2,; 			//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0808,STR0808,STR0808,;					//Decimal//Titulo//Titulo SPA//Titulo ENG //"Tipo Exame"
			STR0808,STR0808,STR0808,;					//Decimal//Titulo//Titulo SPA//Titulo ENG //"Tipo Exame"
			"@!","",X3_EMUSO_USADO,"'11'",;				//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;			//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;							//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			cBoxNat,cBoxNat,cBoxNat,;					//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;					//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 								//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TN8",nil,"TN8_TIPOEX","C",2,; 			//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0808,STR0808,STR0808,;					//Decimal//Titulo//Titulo SPA//Titulo ENG //"Tipo Exame"
			STR0808,STR0808,STR0808,;					//Decimal//Titulo//Titulo SPA//Titulo ENG //"Tipo Exame"
			"@!","",X3_EMUSO_USADO,"'11'",;				//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;			//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;							//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			cBoxNat,cBoxNat,cBoxNat,;					//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;					//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 								//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TN9",nil,"TN9_TIPOEX","C",2,; 			//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0808,STR0808,STR0808,;					//Decimal//Titulo//Titulo SPA//Titulo ENG //"Tipo Exame"
			STR0808,STR0808,STR0808,;					//Decimal//Titulo//Titulo SPA//Titulo ENG //"Tipo Exame"
			"@!","",X3_EMUSO_USADO,"'11'",;				//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;			//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;							//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			cBoxNat,cBoxNat,cBoxNat,;					//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;					//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 								//ChkSQL,IdxSrv,Idx,Ortogra

	cHelpNat := STR0809+" "+STR0810+; //"Indica a natureza que este exame será considerado." //"Podendo ser:"
				STR0811+Chr(13)+Chr(10)+; //"1-Admissional"
				STR0812+Chr(13)+Chr(10)+; //"2-Periodico"
				STR0813+Chr(13)+Chr(10)+; //"3-Mudança de Função"
				STR0814+Chr(13)+Chr(10)+; //"4-Retorno ao Trabalho"
				STR0815+Chr(13)+Chr(10)+; //"5-Demissional"
				STR0816+Chr(13)+Chr(10)+; //"6-Admissional/Periodico"
				STR0817+Chr(13)+Chr(10)+; //"7-Periodico/Demissional"
				STR0818+Chr(13)+Chr(10)+; //"8-Admissional/Periodico/Demissional"
				STR0819+Chr(13)+Chr(10)+; //"9-Admissional/Demissional"
				STR0820+Chr(13)+Chr(10)+; //"10-Admissional/Mudança de Função"
				STR0821 //"11-Todos"
	aAdd(aHelp,{"TN2_TIPOEX",cHelpNat,,," "})
	aAdd(aHelp,{"TN8_TIPOEX",cHelpNat,,," "})
	aAdd(aHelp,{"TN9_TIPOEX",cHelpNat,,," "})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  fFinal   ³Autor ³Denis                  ³ Data ³19/02/2011 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao executa apos atualizacao do dicionario.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT84                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fFinal()

dbSelectArea("TN2")
dbGoTop()   
While !Eof()
	If Empty(TN2->TN2_TIPOEX)
		RecLock("TN2",.F.)
		TN2->TN2_TIPOEX := "11"
		TN2->(MsUnLock())
	Endif
	dbSelectArea("TN2")
	dbSkip()
End

dbSelectArea("TN8")
dbGoTop()   
While !Eof()
	If Empty(TN8->TN8_TIPOEX)
		RecLock("TN8",.F.)
		TN8->TN8_TIPOEX := "11"
		TN8->(MsUnLock())
	Endif
	dbSelectArea("TN8")
	dbSkip()
End

dbSelectArea("TN9")
dbGoTop()   
While !Eof()
	If Empty(TN9->TN9_TIPOEX)
		RecLock("TN9",.F.)
		TN9->TN9_TIPOEX := "11"
		TN9->(MsUnLock())
	Endif
	dbSelectArea("TN9")
	dbSkip()
End

Return