#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT13 ³ Autor ³ Roger Rodrigues	    ³ Data ³14/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criacao de novos campos na tabela de Usuarios Sesmt         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT13()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT13INI() }
	Local nVersao := 01

	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMDT13INI ³ Autor ³ Roger Rodrigues       ³ Data ³10/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMDT13													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMDT13INI()
//Define tamanho de campos
Local nTamCPF	:= If((TAMSX3("RA_CIC")[1]) > 0,TAMSX3("RA_CIC")[1], 11)
Local nTamSH7	:= If((TAMSX3("H7_CODIGO")[1]) > 0,TAMSX3("H7_CODIGO")[1], 3)

***************************************************
// -- Preparando SX2
***************************************************
aSX2 := {}
					 
aAdd(aSX2,{"TMK",Nil,Nil,Nil,Nil,Nil,Nil})
					 
***************************************************
// -- Alteracao do SX3
***************************************************
aSX3 := {}

aAdd(aSX3,{	"TMK",Nil,"TMK_CIC","C",nTamCPF,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0720,STR0720,STR0720,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"C.P.F."##"C.P.F."##"C.P.F."
				STR0720,STR0720,STR0720,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"C.P.F."##"C.P.F."##"C.P.F."
				PesqPict("SRA","RA_CIC"),;//Picture
				'If(Empty(M->TMK_CIC),.T.,ChkCPF(M->TMK_CIC))',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TMK",Nil,"TMK_CALEND","C",nTamSH7,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0721,STR0721,STR0721,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Calendário"##"Calendário"##"Calendário"
				STR0721,STR0721,STR0721,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Calendário"##"Calendário"##"Calendário"
				"@!",;//Picture
				'If(Empty(M->TMK_CIC),.T.,ExistCpo("SH7",M->TMK_CALEND))',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'SH7',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','MDT70WHEN("TMK_CALEND")','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TMK",Nil,"TMK_DESCAL","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Descrição"##"Descrição##"Descrição"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição"##"Descrição##"Descrição"
				"@!",;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SH7->(VDISP(M->TMK_CALEND,"H7_DESCRI"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
***************************************************
// -- Alteracao do SX7
***************************************************
aSX7 := {}

aAdd(aSX7,{'TMK_CALEND','001','SH7->H7_DESCRI','TMK_DESCAL','P','S','SH7', 1,'xFilial("SH7")+M->TMK_CALEND','','S'})

***************************************************
// -- Inclusao de Helps
***************************************************
aHelp := {}
aAdd(aHelp,{"TMK_CIC"	, STR0722})//"Informe o C.P.F. do Usuário Atendente/Sesmt."
aAdd(aHelp,{"TMK_CALEND", STR0723})//"Informe o Calendário de Atendimento do Usuário."
aAdd(aHelp,{"TMK_DESCAL", STR0724})//"Descrição do Calendário de Atendimento do Usuário."

Return .T.