#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT25 ³ Autor ³Denis Hyroshi de Souza ³ Data ³20/12/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criacao de Campos no Cadastro de Riscos                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT25()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT25INI() }
	Local nVersao := 01

	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMDT25INI ³ Autor ³Denis Hyroshi de Souza ³ Data ³20/12/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMDT25													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMDT25INI()
Local cBox01 := STR0793 //"1=Salubre;2=Insalubre"
Local cBox02 := STR0794 //"1=Não Periculosa;2=Periculosa"

// -- Preparando SX2
aSX2 := {}
aAdd(aSX2,{"TN0"})
					 
// -- Alteracao do SX3
aSX3 := {}
aAdd(aSX3, {'TN0',Nil,'TN0_ATISAL','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0795,STR0795,STR0795,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Ativ. Insal."
			STR0796,STR0796,STR0796,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Atividade Insalubre"
			'@!',;//Picture
			'Pertence("12")',;//Valid
			X3_EMUSO_USADO,;//Usado
			'If(Inclui,"1",TM0->TN0_ATISAL)',;//Relacao
			'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			cBox01,cBox01,cBox01,;//Box Port.,Box Esp.,Box Ing.
			'','RisAtiWhen(1)','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
			'','','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3, {'TN0',Nil,'TN0_ATIPER','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0797,STR0797,STR0797,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Ativ. Peric."
			STR0798,STR0798,STR0798,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Atividade Periculosa"
			'@!',;//Picture
			'Pertence("12")',;//Valid
			X3_EMUSO_USADO,;//Usado
			'If(Inclui,"1",TM0->TN0_ATIPER)',;//Relacao
			'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			cBox02,cBox02,cBox02,;//Box Port.,Box Esp.,Box Ing.
			'','RisAtiWhen(2)','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
			'','','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3, {'TN0',Nil,'TN0_ENQLEG','C',100,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0799,STR0799,STR0799,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Enqua. Legal"
			STR0800,STR0800,STR0800,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Enquadramento Legal"
			'@!',;//Picture
			'',;//Valid
			X3_EMUSO_USADO,;//Usado
			'',;//Relacao
			'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
			'N','','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aSx7 := {}
aHelp := {}
aAdd(aHelp,{'TN0_ATISAL' ,STR0801}) //"Indica se a atividade é insalubre ou salubre."
aAdd(aHelp,{'TN0_ATIPER' ,STR0802}) //"Indica se a atividade é periculosa ou não."
aAdd(aHelp,{'TN0_ENQLEG' ,STR0803}) //"Enquadramento legal da atividade como Insalubre ou Periculosa."

Return .T.