#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT01 ³ Autor ³ Roger Rodrigues	    ³ Data ³12/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criacao de novas tabelas relacionadas a obra - PCMAT        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT01()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT01INI() }
	Local nVersao := 01

	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMDT01INI ³ Autor ³ Roger Rodrigues       ³ Data ³12/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMDT01													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMDT01INI()
Local cModoTCM := "E"
//Define tamanho de campos
Local nTamCC	:= If((TAMSX3("RA_CC")[1]) > 0,TAMSX3("RA_CC")[1], 9)
Local nTamFase	:= If((TAMSX3("TLZ_FASE")[1]) > 0,TAMSX3("TLZ_FASE")[1], 3)
Local nTamArea	:= If((TAMSX3("TLS_AREA")[1]) > 0,TAMSX3("TLS_AREA")[1], 3)
Local nTamEqu	:= If((TAMSX3("TNH_CODOBJ")[1]) > 0,TAMSX3("TNH_CODOBJ")[1], 12)
Local nTamEpc	:= If((TAMSX3("T9_CODBEM")[1]) > 0,TAMSX3("T9_CODBEM")[1], 16)

//Define compartilhamento
dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("TLM")
	cModoTCM := SX2->X2_MODO
Endif

***************************************************
// -- Alteracao do SX2
***************************************************
aSX2 := {}
aAdd(aSX2,{"TK1", Nil, STR0619, STR0619, STR0619, cModoTCM, "TK1_FILIAL+TK1_CC+TK1_FASE+TK1_SUBFAS+TK1_AREA"})//"VIVENCIAS X FASES DA OBRA"

aAdd(aSX2,{"TK2", Nil, STR0620, STR0620, STR0620, cModoTCM, "TK2_FILIAL+TK2_CC+TK2_FASE+TK2_SUBFAS+TK2_CODEQU"})//"EQUIPAMENTOS X FASES DA OBRA"

aAdd(aSX2,{"TK3", Nil, STR0621, STR0620, STR0620, cModoTCM, "TK3_FILIAL+TK3_CC+TK3_FASE+TK3_SUBFAS+TK3_CODEPC"})//"EPC'S X FASES DA OBRA"

***************************************************
// -- Alteracao do SIX
***************************************************
aSix := {}

aAdd(aSix,{"TK1","1","TK1_FILIAL+TK1_CC+TK1_FASE+TK1_SUBFAS+TK1_AREA", STR0622,STR0622,STR0622,"S","S"})//"Código Obra + Fase da Obra + Sub-Fase + Area Vivencia"

aAdd(aSix,{"TK2","1","TK2_FILIAL+TK2_CC+TK2_FASE+TK2_SUBFAS+TK2_CODEQU", STR0623,STR0623,STR0623,"S","S"})//"Código Obra + Fase da Obra + Sub-Fase + Equipamento"

aAdd(aSix,{"TK3","1","TK3_FILIAL+TK3_CC+TK3_FASE+TK3_SUBFAS+TK3_CODEPC", STR0624,STR0624,STR0624,"S","S"})//"Código Obra + Fase da Obra + Sub-Fase + Código EPC"

***************************************************
// -- Alteracao do SX3
***************************************************
aSX3 := {}

//-----------------------------------//
//TK1 - VIVENCIAS X FASES DA OBRA    //
//-----------------------------------//
aAdd(aSX3,{	'TK1',Nil,'TK1_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK1',Nil,'TK1_CC','C',nTamCC,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0297,STR0297,STR0297,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Obra"###"Obra"###"Obra"
				STR0297,STR0297,STR0297,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Obra"###"Obra"###"Obra"
				'@!',;//Picture
				'ExistCpo("CTT",M->TK1_CC)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(!lCodObra,cTLL_CC,"")',;//Relacao
				'CTT',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lCodObra','','004','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK1',Nil,'TK1_NOMECC','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0298,STR0298,STR0298,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Nome da Obra"###"Nome da Obra"###"Nome da Obra"
				STR0298,STR0298,STR0298,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome da Obra"###"Nome da Obra"###"Nome da Obra"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TLL",1,xFilial("TLL")+M->TK1_CC,"TLL_NOMECC")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TLL",1,xFilial("TLL")+TK1->TK1_CC,"TLL_NOMECC")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TK1',Nil,'TK1_FASE','C',nTamFase,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0296,STR0296,STR0296,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Fase da Obra"##"Fase da Obra"##"Fase da Obra"
				STR0296,STR0296,STR0296,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Fase da Obra"##"Fase da Obra"##"Fase da Obra"
				'@!',;//Picture
				'ExistCpo("TLZ",M->TK1_FASE)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(!lCodObra,cTLM_FASE,"")',;//Relacao
				'TLZ',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lCodObra','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK1',Nil,'TK1_NOMFAS','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0331,STR0331,STR0331,; //Tit. Port.,Tit.Esp.,Tit.Ing.    //"Nome Fase"##"Nome Fase"##"Nome Fase"
				STR0331,STR0331,STR0331,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Nome Fase"##"Nome Fase"##"Nome Fase"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TLZ",1,xFilial("TLZ")+M->TK1_FASE,"TLZ_DESCRI")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TLZ",1,xFilial("TLZ")+TK1->TK1_FASE,"TLZ_DESCRI")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK1',Nil,'TK1_SUBFAS','C',nTamFase,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0302,STR0302,STR0302,; //Decimal//Titulo//Titulo SPA//Titulo ENG "Sub-fase"###"Sub-fase"###"Sub-fase"
				STR0302,STR0302,STR0302,; //Decimal//Titulo//Titulo SPA//Titulo ENG "Sub-fase"###"Sub-fase"###"Sub-fase"
				'@!',;//Picture
				'ExistCpo("TLZ",M->TK1_SUBFAS)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(!lCodObra,cTLM_SUBFASE,"")',;//Relacao
				'TLZ',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lCodObra','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK1',Nil,'TK1_DESSUB','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0332,STR0332,STR0332,; //Decimal//Titulo//Titulo SPA//Titulo ENG  "Nom Sub-Fase"###"Nom Sub-Fase"###"Nom Sub-Fase"
				STR0332,STR0332,STR0332,; //Decimal//Titulo//Titulo SPA//Titulo ENG  "Nom Sub-Fase"###"Nom Sub-Fase"###"Nom Sub-Fase"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TLZ",1,xFilial("TLZ")+M->TK1_SUBFAS,"TLZ_DESCRI")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TLZ",1,xFilial("TLZ")+TK1->TK1_SUBFAS,"TLZ_DESCRI")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK1',Nil,'TK1_AREA','C',nTamArea,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0308,STR0308,STR0308,; //Tit. Port.,Tit.Esp.,Tit.Ing.    //"Area Vivencia"##"Area Vivencia"##"Area Vivencia"
				STR0308,STR0308,STR0308,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Area Vivencia"##"Area Vivencia"##"Area Vivencia"
				'@!',;//Picture
				'MDT730MEMO(M->TK1_AREA)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'TLS',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK1',Nil,'TK1_DESVIV','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.    //"Descricao"##"Descricao"##"Descricao"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Descricao"##"Descricao"##"Descricao"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TLS",1,xFilial("TLS")+TK1->TK1_AREA,"TLS_DESVIV")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TLS",1,xFilial("TLS")+TK1->TK1_AREA,"TLS_DESVIV")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK1',Nil,'TK1_CARACT','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0406,STR0406,STR0406,; //Tit. Port.,Tit.Esp.,Tit.Ing.  '//"Caracterist."##"Caracterist."##"Caracterist."
				STR0406,STR0406,STR0406,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Caracterist."##"Caracterist."##"Caracterist."
				'@!',;//Picture
				'NaoVazio()',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	'TK1',Nil,'TK1_MEMO1','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0406,STR0406,STR0406,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Caracterist."##"Caracterist."##"Caracterist."
				STR0406,STR0406,STR0406,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Caracterist."##"Caracterist."##"Caracterist."
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI,"",MSMM(TK1->TK1_CARACT,80))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr


//-----------------------------------//
//TK2 - EQUIPAMENTOS X FASES DA OBRA //
//-----------------------------------//
aAdd(aSX3,{	'TK2',Nil,'TK2_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK2',Nil,'TK2_CC','C',nTamCC,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0297,STR0297,STR0297,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Obra"###"Obra"###"Obra"
				STR0297,STR0297,STR0297,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Obra"###"Obra"###"Obra"
				'@!',;//Picture
				'ExistCpo("CTT",M->TK2_CC)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(!lCodObra,cTLL_CC,"")',;//Relacao
				'CTT',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lCodObra','','004','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK2',Nil,'TK2_NOMECC','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0298,STR0298,STR0298,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Nome da Obra"###"Nome da Obra"###"Nome da Obra"
				STR0298,STR0298,STR0298,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome da Obra"###"Nome da Obra"###"Nome da Obra"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TLL",1,xFilial("TLL")+M->TK2_CC,"TLL_NOMECC")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TLL",1,xFilial("TLL")+TK2->TK2_CC,"TLL_NOMECC")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TK2',Nil,'TK2_FASE','C',nTamFase,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0296,STR0296,STR0296,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Fase da Obra"##"Fase da Obra"##"Fase da Obra"
				STR0296,STR0296,STR0296,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Fase da Obra"##"Fase da Obra"##"Fase da Obra"
				'@!',;//Picture
				'ExistCpo("TLZ",M->TK2_FASE)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(!lCodObra,cTLM_FASE,"")',;//Relacao
				'TLZ',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lCodObra','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK2',Nil,'TK2_NOMFAS','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0331,STR0331,STR0331,; //Tit. Port.,Tit.Esp.,Tit.Ing.    //"Nome Fase"##"Nome Fase"##"Nome Fase"
				STR0331,STR0331,STR0331,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Nome Fase"##"Nome Fase"##"Nome Fase"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TLZ",1,xFilial("TLZ")+M->TK2_FASE,"TLZ_DESCRI")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TLZ",1,xFilial("TLZ")+TK2->TK2_FASE,"TLZ_DESCRI")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


aAdd(aSX3,{	'TK2',Nil,'TK2_SUBFAS','C',nTamFase,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0302,STR0302,STR0302,; //Decimal//Titulo//Titulo SPA//Titulo ENG "Sub-fase"###"Sub-fase"###"Sub-fase"
				STR0302,STR0302,STR0302,; //Decimal//Titulo//Titulo SPA//Titulo ENG "Sub-fase"###"Sub-fase"###"Sub-fase"
				'@!',;//Picture
				'ExistCpo("TLZ",M->TK2_SUBFAS)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(!lCodObra,cTLM_SUBFASE,"")',;//Relacao
				'TLZ',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lCodObra','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK2',Nil,'TK2_DESSUB','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0332,STR0332,STR0332,; //Decimal//Titulo//Titulo SPA//Titulo ENG  "Nom Sub-Fase"###"Nom Sub-Fase"###"Nom Sub-Fase"
				STR0332,STR0332,STR0332,; //Decimal//Titulo//Titulo SPA//Titulo ENG  "Nom Sub-Fase"###"Nom Sub-Fase"###"Nom Sub-Fase"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TLZ",1,xFilial("TLZ")+M->TK2_SUBFAS,"TLZ_DESCRI")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TLZ",1,xFilial("TLZ")+TK2->TK2_SUBFAS,"TLZ_DESCRI")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK2',Nil,'TK2_CODEQU','C',nTamEqu,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0341,STR0341,STR0341,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Equipamento"###"Equipamento"###"Equipamento"
				STR0341,STR0341,STR0341,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Equipamento"###"Equipamento"###"Equipamento"
				'@!',;//Picture
				'MDT730MEMO(M->TK2_CODEQU)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'TNH',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK2',Nil,'TK2_DESCRI','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.    //"Descricao"###"Descricao"###"Descricao"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Descricao"###"Descricao"###"Descricao"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TNH",1,xFilial("TNH")+TK2->TK2_CODEQU,"TNH_DESOBJ")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TNH",1,xFilial("TNH")+TK2->TK2_CODEQU,"TNH_DESOBJ")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


aAdd(aSX3,{	'TK2',Nil,'TK2_OBSERV','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observacao"###"Observacao"###"Observacao"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observacao"###"Observacao"###"Observacao"
				'@!',;//Picture
				'NaoVazio()',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	'TK2',Nil,'TK2_MEMO1','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observacao"###"Observacao"###"Observacao"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observacao"###"Observacao"###"Observacao"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI,"",MSMM(TK2->TK2_OBSERV,80))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr


//-----------------------------------//
//TK3 - EPC's X FASES DA OBRA        //
//-----------------------------------//
aAdd(aSX3,{	'TK3',Nil,'TK3_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Filial"#"Filial"#"Filial"
				STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"#"Filial do Sistema"#"Filial do Sistema"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK3',Nil,'TK3_CC','C',nTamCC,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0297,STR0297,STR0297,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Obra"###"Obra"###"Obra"
				STR0297,STR0297,STR0297,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Obra"###"Obra"###"Obra"
				'@!',;//Picture
				'ExistCpo("CTT",M->TK3_CC)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(!lCodObra,cTLL_CC,"")',;//Relacao
				'CTT',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lCodObra','','004','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK3',Nil,'TK3_NOMECC','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0298,STR0298,STR0298,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Nome da Obra"###"Nome da Obra"###"Nome da Obra"
				STR0298,STR0298,STR0298,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome da Obra"###"Nome da Obra"###"Nome da Obra"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TLL",1,xFilial("TLL")+M->TK3_CC,"TLL_NOMECC")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TLL",1,xFilial("TLL")+TK3->TK3_CC,"TLL_NOMECC")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	'TK3',Nil,'TK3_FASE','C',nTamFase,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0296,STR0296,STR0296,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Fase da Obra"##"Fase da Obra"##"Fase da Obra"
				STR0296,STR0296,STR0296,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Fase da Obra"##"Fase da Obra"##"Fase da Obra"
				'@!',;//Picture
				'ExistCpo("TLZ",M->TK3_FASE)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(!lCodObra,cTLM_FASE,"")',;//Relacao
				'TLZ',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lCodObra','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK3',Nil,'TK3_NOMFAS','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0331,STR0331,STR0331,; //Tit. Port.,Tit.Esp.,Tit.Ing.    //"Nome Fase"##"Nome Fase"##"Nome Fase"
				STR0331,STR0331,STR0331,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Nome Fase"##"Nome Fase"##"Nome Fase"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TLZ",1,xFilial("TLZ")+M->TK3_FASE,"TLZ_DESCRI")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TLZ",1,xFilial("TLZ")+TK3->TK3_FASE,"TLZ_DESCRI")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


aAdd(aSX3,{	'TK3',Nil,'TK3_SUBFAS','C',nTamFase,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0302,STR0302,STR0302,; //Decimal//Titulo//Titulo SPA//Titulo ENG "Sub-fase"###"Sub-fase"###"Sub-fase"
				STR0302,STR0302,STR0302,; //Decimal//Titulo//Titulo SPA//Titulo ENG "Sub-fase"###"Sub-fase"###"Sub-fase"
				'@!',;//Picture
				'ExistCpo("TLZ",M->TK3_SUBFAS)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(!lCodObra,cTLM_SUBFASE,"")',;//Relacao
				'TLZ',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lCodObra','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK3',Nil,'TK3_DESSUB','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0332,STR0332,STR0332,; //Decimal//Titulo//Titulo SPA//Titulo ENG  "Nom Sub-Fase"###"Nom Sub-Fase"###"Nom Sub-Fase"
				STR0332,STR0332,STR0332,; //Decimal//Titulo//Titulo SPA//Titulo ENG  "Nom Sub-Fase"###"Nom Sub-Fase"###"Nom Sub-Fase"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("TLZ",1,xFilial("TLZ")+M->TK3_SUBFAS,"TLZ_DESCRI")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("TLZ",1,xFilial("TLZ")+TK3->TK3_SUBFAS,"TLZ_DESCRI")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK3',Nil,'TK3_CODEPC','C',nTamEpc,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0625,STR0625,STR0625,;//Tit. Port.,Tit.Esp.,Tit.Ing.    "Código EPC"##"Código EPC"##"Código EPC"
				STR0625,STR0625,STR0625,;//Desc. Port.,Desc.Esp.,Desc.Ing. "Código EPC"##"Código EPC"##"Código EPC"
				'@!',;//Picture
				'MDT730MEMO(M->TK3_CODEPC)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'ST9EPC',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	'TK3',Nil,'TK3_DESCRI','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.    //"Descricao"###"Descricao"###"Descricao"
				STR0111,STR0111,STR0111,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Descricao"###"Descricao"###"Descricao"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'Posicione("ST9",1,xFilial("ST9")+TK3->TK3_CODEPC,"T9_NOME")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','Posicione("ST9",1,xFilial("ST9")+TK3->TK3_CODEPC,"T9_NOME")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


aAdd(aSX3,{	'TK3',Nil,'TK3_OBSERV','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observacao"###"Observacao"###"Observacao"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observacao"###"Observacao"###"Observacao"
				'@!',;//Picture
				'NaoVazio()',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	'TK3',Nil,'TK3_MEMO1','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observacao"###"Observacao"###"Observacao"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observacao"###"Observacao"###"Observacao"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI,"",MSMM(TK3->TK3_OBSERV,80))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				

***************************************************
// -- Alteracao do SX7
***************************************************
aSX7 := {}

aAdd(aSX7,{'TK1_AREA','001','TLS->TLS_DESVIV','TK1_DESVIV','P','S','TLS', 1,'xFilial("TLS")+M->TK1_AREA','','S'})

aAdd(aSX7,{'TK2_CODEQU','001','TNH->TNH_DESOBJ','TK2_DESCRI','P','S','TNH', 1,'xFilial("TNH")+M->TK2_CODEQU','','S'})

aAdd(aSX7,{'TK3_CODEPC','001','ST9->T9_NOME','TK3_DESCRI','P','S','ST9', 1,'xFilial("ST9")+M->TK3_CODEPC','','S'})

	
***************************************************
// -- Inclusao de Helps
***************************************************
aHelp := {}
aAdd(aHelp,{"TK1_FILIAL"	,STR0107	}) // "Filial do Sistema."
aAdd(aHelp,{"TK1_CC"		,STR0350	}) // "Codigo do Centro de Custo que corresponde a obra. Utilizar as teclas [ENTER]+[F3] para pesquisar."
aAdd(aHelp,{"TK1_NOMECC"	,STR0351	}) // "Nome da Obra."
aAdd(aHelp,{"TK1_FASE"		,STR0371	}) // "Codigo da fase da obra."
aAdd(aHelp,{"TK1_NOMFAS"	,STR0373	}) // "Descricao da fase da obra."
aAdd(aHelp,{"TK1_SUBFAS"	,STR0372	}) // "Codigo da sub-fase da obra."
aAdd(aHelp,{"TK1_DESSUB"	,STR0374	}) // "Descricao da sub-fase da obra."
aAdd(aHelp,{"TK1_AREA"		,STR0347	}) // "Codigo da Area de Vivencia."
aAdd(aHelp,{"TK1_DESVIV"	,STR0348	}) // "Descricao da Area de Vivencia."
aAdd(aHelp,{"TK1_CARACT"	,STR0382	}) // "Detalhar as caracteristicas da area de vivencia."
aAdd(aHelp,{"TK1_MEMO01"	,STR0382	}) // "Detalhar as caracteristicas da area de vivencia."

aAdd(aHelp,{"TK2_FILIAL"	,STR0107	}) // "Filial do Sistema."
aAdd(aHelp,{"TK2_CC"		,STR0350	}) // "Codigo do Centro de Custo que corresponde a obra. Utilizar as teclas [ENTER]+[F3] para pesquisar."
aAdd(aHelp,{"TK2_NOMECC"	,STR0351	}) // "Nome da Obra."
aAdd(aHelp,{"TK2_FASE"		,STR0371	}) // "Codigo da fase da obra."
aAdd(aHelp,{"TK2_NOMFAS"	,STR0373	}) // "Descricao da fase da obra."
aAdd(aHelp,{"TK2_SUBFAS"	,STR0372	}) // "Codigo da sub-fase da obra."
aAdd(aHelp,{"TK2_DESSUB"	,STR0374	}) // "Descricao da sub-fase da obra."
aAdd(aHelp,{"TK2_CODEQU"	,STR0389	}) // "Codigo do equipamento. Utilizar as teclas [ENTER]+[F3] para pesquisar."
aAdd(aHelp,{"TK2_DESCRI"	,STR0390	}) // "Descricao do equipamento."
aAdd(aHelp,{"TK2_OBSERV"	,STR0391	}) // "Detalhar seus sistemas de operação e controles de segurança."
aAdd(aHelp,{"TK2_MEMO1"		,STR0391	}) // "Detalhar seus sistemas de operação e controles de segurança."

aAdd(aHelp,{"TK3_FILIAL"	,STR0107	}) // "Filial do Sistema."
aAdd(aHelp,{"TK3_CC"		,STR0350	}) // "Codigo do Centro de Custo que corresponde a obra. Utilizar as teclas [ENTER]+[F3] para pesquisar."
aAdd(aHelp,{"TK3_NOMECC"	,STR0351	}) // "Nome da Obra."
aAdd(aHelp,{"TK3_FASE"		,STR0371	}) // "Codigo da fase da obra."
aAdd(aHelp,{"TK3_NOMFAS"	,STR0373	}) // "Descricao da fase da obra."
aAdd(aHelp,{"TK3_SUBFAS"	,STR0372	}) // "Codigo da sub-fase da obra."
aAdd(aHelp,{"TK3_DESSUB"	,STR0374	}) // "Descricao da sub-fase da obra."
aAdd(aHelp,{"TK3_CODEPC"	,STR0626	}) // "Codigo do equipamento de proteção coletiva. Utilizar as teclas [ENTER]+[F3] para pesquisar."
aAdd(aHelp,{"TK3_DESCRI"	,STR0390	}) // "Descricao do equipamento."
aAdd(aHelp,{"TK3_OBSERV"	,STR0627	}) //"Detalhar informações sobre o EPC na fase da obra."
aAdd(aHelp,{"TK3_MEMO1"		,STR0627	}) //"Detalhar informações sobre o EPC na fase da obra."

Return .T.