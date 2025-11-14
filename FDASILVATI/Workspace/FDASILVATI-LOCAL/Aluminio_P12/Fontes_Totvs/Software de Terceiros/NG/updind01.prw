#Include "Protheus.ch"
#INCLUDE "UPDINDIC.ch"

#define UPDVERSAO 2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    | UPDIND01 | Autor ³ 	  Jackson Machado   ³ Data ³04/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que faz alterações nas tabelas relacionadas aos		  ³±± 
±±³			 |Indicadores     														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDIND01()

Local cModulo := "ESP" 
Local bPrepar := {|| fUPDIND01() }
Local nVersao := UPDVERSAO
Local bFinish := {|| fINDFIM() }
Local bVerEmp := {|| fVerEmp() }
NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fUPDIND01 ³Autor ³ 	  Jackson Machado   ³ Data ³04/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fUPDIND01()


aSX2 		 := {}
aSIX 		 := {}
aSX7 		 := {}
aSX3 		 := {}
aSx3Alter := {}
aHelp 	 := {}

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX2 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
aAdd(aSX2,{"TZ4"})
aAdd(aSX2,{"TZ5"})
aAdd(aSX2,{"TZ8",Nil,STR0040,STR0040,STR0040,"E",;
				"TZ8_FILIAL+TZ8_MODULO+TZ8_USER+TZ8_IND+TZ8_CODPAR"})//"Inicializadores Padrões"

aAdd(aSix,{"TZ8","1","TZ8_FILIAL+TZ8_MODULO+TZ8_USER+TZ8_IND+TZ8_CODPAR",;
			STR0041,;
			STR0041,;
			STR0041,"S","   "," ","S"})//"Modulo + Usuário + Indicador + Parâmetro"
			
aAdd(aSix,{"TZ8","2","TZ8_FILIAL+TZ8_MODULO+TZ8_IND+TZ8_CODPAR",;
			STR0042,;
			STR0042,;
			STR0042,"S","   "," ","S"})
aAdd(aSix,{"TZ8","3","TZ8_FILIAL+TZ8_MODULO+TZ8_CODPAR",;
			STR0043,;
			STR0043,;
			STR0043,"S","   "," ","S"})

// -- Alteracao do SX3
aAdd(aSx3Alter,{"TZ4","TZ4_PICTUR" ,"X3_WHEN"   ,""})
aAdd(aSx3Alter,{"TZ1","TZ1_DESCRI" ,"X3_PICTURE",""})
aAdd(aSx3Alter,{"TZ2","TZ2_TITULO" ,"X3_PICTURE",""})
aAdd(aSx3Alter,{"TZ4","TZ4_DESCRI" ,"X3_PICTURE",""})
aAdd(aSx3Alter,{"TZ5","TZ5_NOME"   ,"X3_PICTURE",""})
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX3 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	aAdd(aSX3, {"TZ4",NIL,"TZ4_VALID","C",200,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0044,STR0044,STR0044,; //Tit. Port.,Tit.Esp.,Tit.Ing.###"Validação" 
			STR0044,STR0044,STR0044,;//Desc. Port.,Desc.Esp.,Desc.Ing.###"Validação"
			"@!",;//Picture
			"TZ4VALID(M->TZ4_VALID)",;//Valid
			X3_EMUSO_USADO,;//Usado
			"",;//Relacao
			"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
			"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
			"",;	//VldUser
			"","","",;//Box Port.,Box Esp.,Box Ing.
			"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
			"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
	aAdd(aSX3,{	"TZ5",Nil,"TZ5_ATIVO","C",1,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0045,STR0045,STR0045,;//Tit. Port.,Tit.Esp.,Tit.Ing. //###"Ativo?"
			STR0065,STR0065,STR0065,;//Desc. Port.,Desc.Esp.,Desc.Ing. //###"Indica se o indicador está ativo"
			"@!",;//Picture
			"Pertence('12')",;//Valid
			X3_EMUSO_USADO,;//Usado
			"",;//Relacao
			"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
			"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
			"",;//VldUser
			STR0047,STR0047,STR0047,;//Box Port.,Box Esp.,Box Ing.###"1=Sim;2=Não"
			"","","'1'","",""})//PictVar,When,Ini BRW,GRP SXG,Folder
	aAdd(aSX3, {"TZ8","01","TZ8_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0048,STR0048,STR0048,; //Tit. Port.,Tit.Esp.,Tit.Ing.### "Filial" 
			STR0039,STR0039,STR0039,;//Desc. Port.,Desc.Esp.,Desc.Ing.###"Filial do Sistema"
			"@!",;//Picture
			"",;//Valid
			X3_NAOUSADO_USADO,;//Usado
			"",;//Relacao
			"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
			"S","N","","","",;//Propri,Browse,Visual,Context,Obrigat
			"",;	//VldUser
			"","","",;//Box Port.,Box Esp.,Box Ing.
			"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
			"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
     
	aAdd(aSX3, {"TZ8","02","TZ8_MODULO","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0049,STR0049,STR0049,; //Tit. Port.,Tit.Esp.,Tit.Ing.###"Modulo" 
			STR0050,STR0050,STR0050,;//Desc. Port.,Desc.Esp.,Desc.Ing.###"Modulo"
			"@!",;//Picture
			"",;//Valid
			X3_NAOUSADO_USADO,;//Usado
			"",;//Relacao
			"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
			"S","N","","","",;//Propri,Browse,Visual,Context,Obrigat
			"",;	//VldUser
			"","","",;//Box Port.,Box Esp.,Box Ing.
			"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
			"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3, {"TZ8","03","TZ8_USER","C",15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0051,STR0051,STR0051,; //Tit. Port.,Tit.Esp.,Tit.Ing.###"Usuário" 
			STR0052,STR0052,STR0052,;//Desc. Port.,Desc.Esp.,Desc.Ing.###"Usuário do Sistema"
			"@!",;//Picture
			"",;//Valid
			X3_EMUSO_USADO,;//Usado
			"",;//Relacao
			"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
			"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
			"",;	//VldUser
			"","","",;//Box Port.,Box Esp.,Box Ing.
			"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
			"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3, {"TZ8","04","TZ8_IND","C",12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0053,STR0053,STR0053,; //Tit. Port.,Tit.Esp.,Tit.Ing.###"Indicador" 
			STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.###"Indicador"
			"@!",;//Picture
			"",;//Valid
			X3_EMUSO_USADO,;//Usado
			"",;//Relacao
			"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
			"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
			"",;	//VldUser
			"","","",;//Box Port.,Box Esp.,Box Ing.
			"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
			"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {"TZ8","05","TZ8_CODPAR","C",12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0054,STR0054,STR0054,; //Tit. Port.,Tit.Esp.,Tit.Ing.###"Parâmetro" 
			STR0054,STR0054,STR0054,;//Desc. Port.,Desc.Esp.,Desc.Ing.###"Parâmetro"
			"@!",;//Picture
			"",;//Valid
			X3_EMUSO_USADO,;//Usado
			"",;//Relacao
			"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
			"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
			"",;	//VldUser
			"","","",;//Box Port.,Box Esp.,Box Ing.
			"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
			"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TZ8","06","TZ8_VALOR","C",25,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0055,STR0055,STR0055,; //Tit. Port.,Tit.Esp.,Tit.Ing.###"Valor" 
			STR0055,STR0055,STR0055,;//Desc. Port.,Desc.Esp.,Desc.Ing.###"Valor"
			"@!",;//Picture
			"",;//Valid
			X3_EMUSO_USADO,;//Usado
			"",;//Relacao
			"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
			"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
			"",;	//VldUser
			"","","",;//Box Port.,Box Esp.,Box Ing.
			"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
			"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
										
aAdd(aHelp,{"TZ4_VALID" ,STR0056}) //"Informe a Validação que deseja executar"
aAdd(aHelp,{"TZ5_ATIVO" ,STR0046}) //"Indica se o indicador está ativo"
aAdd(aHelp,{"TZ8_FILIAL",STR0057}) //"Informe a Filial do Sistema"
aAdd(aHelp,{"TZ8_MODULO",STR0058}) //"Informe o Modulo"
aAdd(aHelp,{"TZ8_USER"  ,STR0059}) //"Informe o Usuário do Sistema"
aAdd(aHelp,{"TZ8_IND"   ,STR0060}) //"Informe o Indicador"
aAdd(aHelp,{"TZ8_CODPAR",STR0061}) //"Informe o Parâmetro"
aAdd(aHelp,{"TZ8_VALOR" ,STR0062}) //"Informe o Valor"

dbSelectArea("SIX")
dbSetOrder(1)
If dbSeek( "TZ5"+"4") .And. Alltrim(CHAVE) == 'TZ5_FILIAL+TZ5_FORMUL'
	RecLock("SIX",.F.)
	dbDelete()
	MsUnlock("SIX")
	TcInternal(60,RetFullName("TZ5") + "|" + RetFullName("TZ5") + "4 ")
EndIf

Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    | fVerEmp  | Autor ³ 	  Jackson Machado   ³ Data ³24/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Vericação das empresas  									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fVerEmp()
If !NGCADICBASE("TZ1_FILIAL","A","TZ1",.F.)
	NGUpdObserv(STR0063+"UPDINDIC."+CRLF+; // "Para utilizar este processo é necessário executar a função "
				STR0064+"00000030805/2009.",.F.) // "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	Return .F.
Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fINDFIM   ºAutor  ³Jackson Machado     º Data ³  25/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define as mudancas a serem apos o termino do update.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fINDFIM()

dbSelectArea("TZ5")
dbSetOrder(1)
dbGoTop()
While !Eof()
	If Empty(TZ5->TZ5_ATIVO)
		RecLock("TZ5",.F.)
		TZ5->TZ5_ATIVO := "1"
		TZ5->(MsUnlock())
	EndIf
	dbSelectArea("TZ5")
	dbSkip()			
End

If SX2->( FieldPos( "X2_MODULO" ) ) > 0
	dbSelectArea( "SX2" )
	dbSetOrder( 1 )
	If dbSeek( "TZ8" )
		RecLock( "SX2" , .F. )
		SX2->X2_MODULO := 19
		MsUnLock( "SX2" )
	EndIf
EndIf

Return .T.