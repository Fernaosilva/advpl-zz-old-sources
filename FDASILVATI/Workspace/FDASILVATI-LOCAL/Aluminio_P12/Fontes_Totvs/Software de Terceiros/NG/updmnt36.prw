#INCLUDE "UPDMNTCH.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMNT36 ³ Autor ³Bruno Souza            ³ Data ³16/03/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria campo sequencia para check list.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT36()
	Local cModulo := "MNT" 
	Local bPrepar := {|| fMNT36INI() }
	Local nVersao := 2
	Local bFinish := {|| fMNT36FIM()}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMNT36INI ³Autor ³Bruno souza            ³ Data ³16/03/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT36                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMNT36INI()	
	
	aSX2 := {}
	aSX3 := {}
	aSIX := {}
	aHelp:= {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX2,{"TTD",Nil,Nil,Nil,Nil,Nil,"TTD_FILIAL+TTD_CODFAM+TTD_TIPMOD+TTD_SEQFAM"})
	aAdd(aSX2,{"TTE",Nil,Nil,Nil,Nil,Nil,"TTE_FILIAL+TTE_CODFAM+TTE_TIPMOD+TTE_ETAPA+TTE_SEQFAM"})
	aAdd(aSX2,{"TTF",Nil,Nil,Nil,Nil,Nil,"TTF_FILIAL+TTF_CHECK+TTF_CODFAM+TTF_TIPMOD+TTF_SEQFAM"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSix,{	"TTD","1",	"TTD_FILIAL+TTD_CODFAM+TTD_TIPMOD+TTD_SEQFAM",;
							STR0100,;//"Cod. Família + Tipo Modelo + Seq. Fam."
							STR0100,;//"Cod. Família + Tipo Modelo + Seq. Fam."
							STR0100,"S","S"})//"Cod. Família + Tipo Modelo + Seq. Fam."
							
	aAdd(aSix,{	"TTE","1",	"TTE_FILIAL+TTE_CODFAM+TTE_TIPMOD+TTE_ETAPA+TTE_SEQFAM",;
							STR0101,;//"Cod. Família + Tipo Modelo + Etapa + Seq. Fam."
							STR0101,;//"Cod. Família + Tipo Modelo + Seq. Fam."
							STR0101,"S","S"})//"Cod. Família + Tipo Modelo + Seq. Fam."
							
	Aadd(aSIX,{"TTE","2",  "TTE_FILIAL+TTE_SERVIC",;
           					STR0104,;//"Serviço"
           					STR0104,;//"Serviço"
           					STR0104,"S","  "}) //"Serviço"
							
	aAdd(aSix,{	"TTE","3",	"TTE_FILIAL+TTE_CODFAM+TTE_TIPMOD+TTE_SEQFAM+TTE_ETAPA",;
							STR0101,;//"Cod. Família + Tipo Modelo + Seq. Fam. + Etapa"
							STR0101,;//"Cod. Família + Tipo Modelo + Seq. Fam. + Etapa"
							STR0101,"S","S"})//"Cod. Família + Tipo Modelo + Seq. Fam. + Etapa"
							
	aAdd(aSix,{	"TTF","1",	"TTF_FILIAL+TTF_CHECK+TTF_CODFAM+TTF_TIPMOD+TTF_SEQFAM",;
							STR0103,;//"Check List + Cod. Família + Tipo Modelo + Seq. Fam."
							STR0103,;//"Check List + Cod. Família + Tipo Modelo + Seq. Fam."
							STR0103,"S","S"})//"Check List + Cod. Família + Tipo Modelo + Seq. Fam."
							
	aAdd(aSix,{	"TTF","2",	"TTF_FILIAL+TTF_CODFAM+TTF_TIPMOD+TTF_SEQFAM",;
							STR0100,;//"Cod. Família + Tipo Modelo + Seq. Fam."
							STR0100,;//"Cod. Família + Tipo Modelo + Seq. Fam."
							STR0100,"S","S"})//"Cod. Família + Tipo Modelo + Seq. Fam."

	aAdd(aSX3,{	"TTD",Nil,"TTD_SEQFAM","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Tipo"###"Tipo"###"Tipo"
					STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo"###"Tipo"###"Tipo"
					"@!",;//Picture
					"NaoVazio()  .And. EXISTCHAV('TTD',M->TTD_CODFAM+M->TTD_TIPMOD+M->TTD_SEQFAM)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","R",,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					,,;//Box Port.,Box Esp.,Box Ing. //"1=Grupo;2=Usuário"###"1=Grupo;2=Usuário"###"1=Grupo;2=Usuário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Orlias,Ordem,Campo,Tipo,Tamanho,Decimais
					
	aAdd(aSX3,{	"TTE",Nil,"TTE_SEQFAM","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Tipo"###"Tipo"###"Tipo"
					STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo"###"Tipo"###"Tipo"
					"@!",;//Picture
					"NaoVazio()  .And. EXISTCHAV('TTE',M->TTE_CODFAM+M->TTE_TIPMOD+M->TTE_SEQFAM+M->TTE_ETAPA)",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","R",,;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					,,;//Box Port.,Box Esp.,Box Ing. //"1=Grupo;2=Usuário"###"1=Grupo;2=Usuário"###"1=Grupo;2=Usuário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Orlias,Ordem,Campo,Tipo,Tamanho,Decimais
					
	aAdd(aSX3,{	"TTF",Nil,"TTF_SEQFAM","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Tipo"###"Tipo"###"Tipo"
					STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo"###"Tipo"###"Tipo"
					"@!",;//Picture
					"MNT735SEQ()",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"TTDSEQ",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R","€",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					,,;//Box Port.,Box Esp.,Box Ing. //"1=Grupo;2=Usuário"###"1=Grupo;2=Usuário"###"1=Grupo;2=Usuário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Orlias,Ordem,Campo,Tipo,Tamanho,Decimais


	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aHelp,{"TTD_SEQFAM",STR0099}) //"Sequênca da Família"
	aAdd(aHelp,{"TTE_SEQFAM",STR0099}) //"Sequênca da Família"
	aAdd(aHelp,{"TTF_SEQFAM",STR0099}) //"Sequênca da Família"
    
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMNT36FIM ³ Autor ³ Bruno Souza           ³ Data ³ 27/03/2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a tabela de check list padrao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMNT36                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMNT36FIM()

NGSETIFARQUI("TTD")
While !Eof()
   RecLock("TTD",.F.)
	If Empty(TTD->TTD_SEQFAM)
		TTD->TTD_SEQFAM := "001"
	Endif
   TTD->(MsUnlock())
   NGDBSELSKIP("TTD")
End

NGSETIFARQUI("TTE")
While !Eof()
   RecLock("TTE",.F.)
	If Empty(TTE->TTE_SEQFAM)
		TTE->TTE_SEQFAM := "001"
	Endif
   TTE->(MsUnlock())
   NGDBSELSKIP("TTE")
End

Return
