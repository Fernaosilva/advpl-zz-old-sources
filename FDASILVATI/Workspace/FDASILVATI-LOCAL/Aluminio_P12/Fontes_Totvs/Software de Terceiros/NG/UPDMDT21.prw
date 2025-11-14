#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT21 ³ Autor ³ Roger Rodrigues	    ³ Data ³16/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criacao de Campo Filial no Plano de Acao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT21()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT21INI() }
	Local nVersao := 01

	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMDT21INI ³ Autor ³ Roger Rodrigues       ³ Data ³16/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMDT21													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMDT21INI()
Local cBoxTIPDEF := STR0767//"0=Não é portador de deficiência;1=Física;2=Auditiva;3=Visual;4=Mental;5=Múltipla;6=Reabilitado"
***************************************************
// -- Preparando SX2
***************************************************
aSX2 := {}
					 
aAdd(aSX2,{"TM0"})
aAdd(aSX2,{"TMT"})
					 
***************************************************
// -- Alteracao do SX3
***************************************************
aSX3 := {}
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º TM0 - Ficha Medica  º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
//Se o campo tiver sido criado pelo UPDMDT54, deleta
dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("TM0_TIPDEF") .and. AllTrim(SX3->X3_VALID) != 'Pertence("0123456")'
	RecLock("SX3",.F.)
	dbDelete()
	MsUnlock("SX3")
Endif

aAdd(aSX3, {'TM0',Nil,'TM0_TIPDEF','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0768,STR0768,STR0768,; //Tit. Port.,Tit.Esp.,Tit.Ing. "Tp. Deficiên."##"Tp. Deficiên."##"Tp. Deficiên."
			STR0769,STR0769,STR0769,;//Desc. Port.,Desc.Esp.,Desc.Ing."Tipo de Deficiência"##"Tipo de Deficiência"##"Tipo de Deficiência"
			'@!',;//Picture
			'Pertence("0123456")',;//Valid
			X3_EMUSO_USADO,;//Usado
			'If(Inclui,"0",TM0->TM0_TIPDEF)',;//Relacao
			'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			cBoxTIPDEF,cBoxTIPDEF,cBoxTIPDEF,;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
			'','','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3, {'TM0',Nil,'TM0_CODCID','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0770,STR0770,STR0770,; //Tit. Port.,Tit.Esp.,Tit.Ing.  "CID Deficiên."##"CID Deficiên."##"CID Deficiên."
			STR0771,STR0771,STR0771,;//Desc. Port.,Desc.Esp.,Desc.Ing."CID da Deficiência"##"CID da Deficiência"##"CID da Deficiência"
			'@!',;//Picture
			'If(!EMPTY(M->TM0_CODCID),EXISTCPO("TMR",M->TM0_CODCID),.T.)',;//Valid
			X3_EMUSO_USADO,;//Usado
			'',;//Relacao
			'TMR',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','A155WDEFIC("TM0_CODCID")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
			'N','','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3, {'TM0',Nil,'TM0_DOENCA','C',150,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0772,STR0772,STR0772,; //Tit. Port.,Tit.Esp.,Tit.Ing.  "Descrição"##"Descrição"##"Descrição"
			STR0773,STR0773,STR0773,;//Desc. Port.,Desc.Esp.,Desc.Ing."Descrição Doença"##"Descrição Doença"##"Descrição Doença"
			'@!',;//Picture
			'',;//Valid
			X3_EMUSO_USADO,;//Usado
			'TMR->(VDISP(TM0->TM0_CODCID,"TMR_DOENCA"))',;//Relacao
			'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
			'N','','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º TMT - Diagnostico  º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSX3, {'TMT',Nil,'TMT_TIPDEF','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0768,STR0768,STR0768,; //Tit. Port.,Tit.Esp.,Tit.Ing. "Tp. Deficiên."##"Tp. Deficiên."##"Tp. Deficiên."
			STR0769,STR0769,STR0769,;//Desc. Port.,Desc.Esp.,Desc.Ing."Tipo de Deficiência"##"Tipo de Deficiência"##"Tipo de Deficiência"
			'@!',;//Picture
			'Pertence("0123456")',;//Valid
			X3_EMUSO_USADO,;//Usado
			'A155RELDEF("TMT_TIPDEF")',;//Relacao
			'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			cBoxTIPDEF,cBoxTIPDEF,cBoxTIPDEF,;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'','','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
aAdd(aSX3, {'TMT',Nil,'TMT_CIDDEF','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0770,STR0770,STR0770,; //Tit. Port.,Tit.Esp.,Tit.Ing.  "CID Deficiên."##"CID Deficiên."##"CID Deficiên."
			STR0771,STR0771,STR0771,;//Desc. Port.,Desc.Esp.,Desc.Ing."CID da Deficiência"##"CID da Deficiência"##"CID da Deficiência"
			'@!',;//Picture
			'If(!EMPTY(M->TMT_CIDDEF),EXISTCPO("TMR",M->TMT_CIDDEF),.T.)',;//Valid
			X3_EMUSO_USADO,;//Usado
			'A155RELDEF("TMT_CIDDEF")',;//Relacao
			'TMR',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','A155WDEFIC("TMT_CIDDEF")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3, {'TMT',Nil,'TMT_DOENC3','C',150,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0772,STR0772,STR0772,; //Tit. Port.,Tit.Esp.,Tit.Ing.  "Descrição"##"Descrição"##"Descrição"
			STR0773,STR0773,STR0773,;//Desc. Port.,Desc.Esp.,Desc.Ing."Descrição Doença"##"Descrição Doença"##"Descrição Doença"
			'@!',;//Picture
			'',;//Valid
			X3_EMUSO_USADO,;//Usado
			'A155RELDEF("TMT_DOENC3")',;//Relacao
			'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

***************************************************
// -- Inclusao de Gatilhos
***************************************************
aSx7 := {}
aAdd(aSx7,{"TM0_CODCID","001","TMR->TMR_DOENCA","TM0_DOENCA","P","S","TMR",1,'xFILIAL("TMR")+M->TM0_CODCID',"","S"})

aAdd(aSx7,{"TMT_NUMFIC" ,"003","TM0->TM0_TIPDEF","TMT_TIPDEF","P","S","TM0",1,'xFILIAL("TM0")+M->TMT_NUMFIC',"","S"})
aAdd(aSx7,{"TMT_NUMFIC" ,"004","TM0->TM0_CODCID","TMT_CIDDEF","P","S","TM0",1,'xFILIAL("TM0")+M->TMT_NUMFIC',"","S"})
aAdd(aSx7,{"TMT_NUMFIC" ,"005","TMR->TMR_DOENCA","TMT_DOENC3","P","S","TMR",1,'xFILIAL("TMR")+M->TMT_CIDDEF',"","S"})
aAdd(aSx7,{"TMT_CIDDEF" ,"001","TMR->TMR_DOENCA","TMT_DOENC3","P","S","TMR",1,'xFILIAL("TMR")+M->TMT_CIDDEF',"","S"})

***************************************************
// -- Inclusao de Helps
***************************************************
aHelp := {}
aAdd(aHelp,{"TM0_TIPDEF" ,STR0774})//"Tipo de Deficiencia. 0 = Não é portador de deficiência; 1 = Física; 2 = Auditiva; 3 = Visual; 4 = Mental; 5 = Múltipla; 6 = Reabilitado"
aAdd(aHelp,{"TM0_CODCID" ,STR0775})//"CID. Pressione as teclas [Enter]+[F3] para selecionar o CID."
aAdd(aHelp,{"TM0_DOENCA" ,STR0776})//"Descrição da Doença."

aAdd(aHelp,{"TMT_TIPDEF" ,STR0774})//"Tipo de Deficiencia. 0 = Não é portador de deficiência; 1 = Física; 2 = Auditiva; 3 = Visual; 4 = Mental; 5 = Múltipla; 6 = Reabilitado"
aAdd(aHelp,{"TMT_CIDDEF" ,STR0775})//"CID. Pressione as teclas [Enter]+[F3] para selecionar o CID."
aAdd(aHelp,{"TMT_DOENC3" ,STR0776})//"Descrição da Doença."

Return .T.