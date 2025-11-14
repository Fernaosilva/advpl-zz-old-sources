#INCLUDE "Protheus.ch"
#INCLUDE "UPDMDTCH.CH"
#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT45 ³ Autor ³Jackson Machado        ³ Data ³09/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Novos campos para Extintores					              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT45()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT45INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fMDT45FIM() } 
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDT45INI ³Autor ³Jackson Machado        ³ Data ³09/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT45                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT45INI()
	aSX2      := {}
	aSX3      := {}
	aSX3Alter := {}
	aSX6      := {}
	aSX7      := {}
	aSIX      := {}
	aHelp     := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	aAdd(aSX2, {"TLA"})
	aAdd(aSX2, {"TLD"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	If NGRETORDEM("TLA","TLA_FILIAL+TLA_ATIFIX",.F.) == 0
		dbSelectArea("SIX")
		dbSetOrder(1)
		dbSeek("TLA")
		While !eof() .and. SIX->INDICE == "TLA"
			cOrd := SIX->ORDEM
			dbSkip()
		End
		cOrd := If(FindFunction("Soma1Old"),Soma1Old(cOrd),Soma1(cOrd))
		
		aAdd(aSix,{"TLA",cOrd,"TLA_FILIAL+TLA_ATIFIX",;
					STR0685,; //"Ativo Fixo"
					STR0685,; //"Ativo Fixo"
					STR0685,"S","   "," ","S"}) //"Ativo Fixo"
	Endif						
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	Aadd(aSX3,{"TLA",Nil,"TLA_ATIFIX","C",14,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0685,STR0685,STR0685,;  		//Decimal//Titulo//Titulo SPA//Titulo //"Ativo Fixo"###"Ativo Fixo"###"Ativo Fixo" 
		STR0686,STR0686,STR0686,;//DESC//DESC//DESC//"Código Ativo Fixo"###"Código Ativo Fixo"###"Código Ativo Fixo" 
		"@!","IF(!Empty(M->TLA_ATIFIX),EXISTCPO('SN1',M->TLA_ATIFIX) .and. VA540AT(),.T.)",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
		"NG9",1,X3_USADO_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
		"","SuperGetMv('MV_NGMDTAT',.F.,'2') == '1'"," "," "," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
		"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
		
	Aadd(aSX3,{"TLA",Nil,"TLA_ABNT","C",15,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0687,STR0687,STR0687,;  		//Decimal//Titulo//Titulo SPA//Titulo//"ABNT"###"ABNT"###"ABNT" 
		STR0688,STR0688,STR0688,;//DESC//DESC//DESC//"Código ABNT"###"Código ABNT"###"Código ABNT"
		"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
		"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
		"",""," "," "," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
		"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TLD",Nil,"TLD_RECEBI","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0691,STR0691,STR0691,;  		//Decimal//Titulo//Titulo SPA//Titulo//"Recebido"###"Recebido"###"Recebido" 
		STR0692,STR0692,STR0692,;//DESC//DESC//DESC//"Extintor Recebido"###"Extintor Recebido"###"Extintor Recebido"
		"@!","Pertence('12')",X3_EMUSO_USADO,"IF(INCLUI,'2',TLD->TLD_RECEBI)",;  	//Picture//VALID//USADO//RELACAO
		"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","","","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		STR0203,STR0203,STR0203,;                   	//CBOX//CBOX SPA//CBOX ENG//"1=Sim;2=Não"###"1=Sim;2=Não"###"1=Sim;2=Não"
		"","!IsInCallStack('MDTA556') .and. !IsInCallStack('MDT555Fim')"," "," "," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
		"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
		
	aAdd(aSx3Alter,{"TLA","TLA_CC","X3_WHEN" ,"MDT540WCC()"})
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	aAdd(aSx7,{"TLA_ATIFIX","001","SN3->N3_CUSTBEM","TLA_CC"    ,"P","S","SN3",1,"xFILIAL('SN3')+M->TLA_ATIFIX","","S"})
	aAdd(aSx7,{"TLA_ATIFIX","002","CTT->CTT_DESC01","TLA_NOMECC","P","S","CTT",1,"xFILIAL('CTT')+M->TLA_CC"    ,"","S"})
		
	aAdd(aHelp,{"TLA_ATIFIX",STR0689})//"Informe o código do ativo fixo relacionando ao extintor."
	aAdd(aHelp,{"TLA_ABNT"  ,STR0690})//"Informe o código da ABNT."
	aAdd(aHelp,{"TLD_RECEBI",STR0693})//"Indica se o extintor foi recebido."
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX6 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	aAdd(aSX6, {"MV_NGMDTAT","C",STR0652,; //"Indica se ha integracao entre o modulo SIGAMDT com"
					 			STR0652,; //"Indica se ha integracao entre o modulo SIGAMDT com"
								STR0652,; //"Indica se ha integracao entre o modulo SIGAMDT com"
							 	STR0684,; //"o modulo SIGAATF."
							 	STR0684,; //"o modulo SIGAATF."
							 	STR0684,; //"o modulo SIGAATF."
					 			STR0654,; //"Informar 1=Sim ou 2=Nao"
					 			STR0654,; //"Informar 1=Sim ou 2=Nao"
							 	STR0654,; //"Informar 1=Sim ou 2=Nao"
							 	"2","2","2","S"})
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fMDT45FIM ºAutor  ³Jackson Machado     º Data ³  18/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define as mudancas a serem apos o termino do update.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT45FIM()

dbSelectArea("TLD")
dbSetOrder(1)
dbGoTop()
While !Eof()
	If Empty(TLD->TLD_RECEBI)
		RecLock("TLD",.F.)
		TLD->TLD_RECEBI := IF(TLD->TLD_SITUAC == "2","1","2")
		TLD->(MsUnlock())
	EndIf
	dbSelectArea("TLD")
	dbSkip()			
End

Return .T.