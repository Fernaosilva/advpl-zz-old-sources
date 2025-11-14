#INCLUDE "PROTHEUS.CH" 
#INCLUDE "APWIZARD.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "TSMCONT.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSF_EMP   ³ Autor ³Microsiga S/A          ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de selecao da entidade responsavel pelo emissao      ³±±
±±³          ³ dos documentos fiscais a serem transmitidos a SEFAZ.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TSF_EMP(oPanel,oApp,aCNPJs,cIdEnt,cCNPJEnt,cUFEnt,cRazaoS)
Local	oAlterar, oSalvar, oDDD, oContrib, oPnContrib, oTrocCont, oSelec, oInclCont, oPnBt1,oPnBt2, oSelect, oImg1, oImg2,  oPnForm1, oPnForm2, oCancelar, oImpSiga, oPn0, oPn1
Local	oTpInscr, oPnGet, oCNPJ, oCPF, oInscrE, oInscrM, oRazaoS, oFantas, oEndereco, oNumero, oComplemento, oBairro, oMunicipio, oCodMun, oScroll
Local	oUF, oCEPCP, oCP, oCEP, oFone, oFax, oEMail, oNIRE, oDTRE, oNIT, oSUFRAMA
Local	aContrib	:=	{}
Local	aTpInscr	:=	{STR0001,STR0002}	//"1-CNPJ"###"2-CPF"
Local	cTpInscr	:=	Space(1)
Local	aXContrib	:=	{}
Local	nI			:=	0
Local	cCNPJ		:=	Space(14)
Local	cCPF		:=	Space(11)
Local	cInscrE		:=	Space(20)
Local	cInscrM		:=	Space(20)
//Local	cRazaoS		:=	Space(250)
Local	cFantas		:=	Space(250)
Local	cEndereco	:=	Space(250)
Local	cNumero		:=	Space(250)
Local	cComplemento:=	Space(250)
Local	cBairro		:=	Space(250)
Local	cMunicipio	:=	Space(250)
Local	cCodMun		:=	Space(250)
Local	cUF			:=	Space(002)
Local	aUF			:=	{}
Local	cCEP		:=	Space(008)
Local	cCEPCP		:=	Space(008)
Local	cCP			:=	Space(250)
Local	cDDD		:=	Space(002)
Local	cFone		:=	Space(008)
Local	cFax		:=	Space(008)
Local	cEMail		:=	Space(250)
Local	cNIRE		:=	Space(030)
Local	dDTRE		:=	CToD("  /  /  ")
Local	cNIT		:=	Space(030)
Local	cCOD_PAIS	:=	"1058"
Local	cSUFRAMA	:=	Space(250)
Local	bSalvar		:=	{||}
Local	bIncluir	:=	{||}
Local	bTrocar		:=	{||}
Local	bContr		:=	{||}
Local	lIncluir	:=	.F.
Local	lAlterar	:=	.T.
Local	lSemInf		:=	.T.
Local 	nLinAlt		:= 	15
Local 	nTop 		:= 	0
Local	aCancela	:=	{}
Local	lHabCad		:=	AllTrim(GetSrvProfString("TSMHABCAD","1"))=="1"

Default cRazaoS		:=	Space(250)

aAdd(aUF,"AC")
aAdd(aUF,"AL")
aAdd(aUF,"AM")
aAdd(aUF,"AP")
aAdd(aUF,"BA")
aAdd(aUF,"CE")
aAdd(aUF,"DF")
aAdd(aUF,"ES")
aAdd(aUF,"GO")
aAdd(aUF,"MA")
aAdd(aUF,"MS")
aAdd(aUF,"MT")
aAdd(aUF,"MG")
aAdd(aUF,"PA")
aAdd(aUF,"PB")
aAdd(aUF,"PR")
aAdd(aUF,"PE")
aAdd(aUF,"PI")
aAdd(aUF,"RN")
aAdd(aUF,"RS")
aAdd(aUF,"RJ")
aAdd(aUF,"RO")
aAdd(aUF,"RR")
aAdd(aUF,"SC")
aAdd(aUF,"SP")
aAdd(aUF,"SE")
aAdd(aUF,"TO")
aSort(aUF,,,{|x,y| x<y})

bIncluir	:=	{||lIncluir:=.T.,cTpInscr:=STR0001,;	//"1-CNPJ"
	cCNPJ:=Space(14),;
	cCPF:=Space(11),;
	cInscrE:=Space(20),;
	cInscrM:=Space(20),;
	cRazaoS:=Space(250),;
	cFantas:=Space(250),;
	cEndereco:=Space(250),;
	cNumero:=Space(250),;
	cComplemento:=Space(250),;
	cBairro:=Space(250),;
	cMunicipio:=Space(250),;
	cCodMun:=Space(250),;
	cUF:=aUF[1],;
	cCEP:=Space(008),;
	cCEPCP:=Space(008),;
	cCP	:=Space(250),;
	cDDD:=Space(002),;
	cFone:=Space(008),;
	cFax:=Space(008),;
	cEMail:=Space(250),;
	cNIRE:=Space(030),;
	dDTRE:=CToD("  /  /  "),;
	cNIT:=Space(030),;
	cCOD_PAIS:="1058",;
	cSUFRAMA:=Space(250)}

bContr := {|| oPnBt1:Hide(),oImg1:Hide(),oPnForm1:Hide(),oPnBt2:Show(),oImg2:Show(),oScroll:Show(),oPnForm2:Show(),;
	cTpInscr:=Iif(Empty(aContrib[oContrib:nAt,1]),STR0002,STR0001),;	//"2-CPF"###"1-CNPJ"
	cCNPJ := aContrib[oContrib:nAt,1],;
	cCNPJEnt := aContrib[oContrib:nAt,1],;
	cCPF := aContrib[oContrib:nAt,2],;
	cInscrE := aContrib[oContrib:nAt,3],;
	cInscrM := aContrib[oContrib:nAt,4],;
	cRazaoS := aContrib[oContrib:nAt,5],;
	cFantas := aContrib[oContrib:nAt,6],;
	cEndereco := aContrib[oContrib:nAt,7],;
	cNumero := aContrib[oContrib:nAt,8],;
	cComplemento := aContrib[oContrib:nAt,9],;
	cBairro := aContrib[oContrib:nAt,10],;
	cMunicipio := aContrib[oContrib:nAt,11],;
	cCodMun := aContrib[oContrib:nAt,12],;
	cUF := aContrib[oContrib:nAt,13],;
	cUFEnt := aContrib[oContrib:nAt,13],;
	cCEP := aContrib[oContrib:nAt,14],;
	cCEPCP := aContrib[oContrib:nAt,15],;
	cCP := aContrib[oContrib:nAt,16],;
	cDDD := aContrib[oContrib:nAt,17],;
	cFone := aContrib[oContrib:nAt,18],;
	cFax := aContrib[oContrib:nAt,19],;
	cEMail := aContrib[oContrib:nAt,20],;
	cNIRE := aContrib[oContrib:nAt,21],;
	dDTRE := aContrib[oContrib:nAt,22],;
	cNIT := aContrib[oContrib:nAt,23],;
	cCOD_PAIS := aContrib[oContrib:nAt,24],;
	cSUFRAMA := aContrib[oContrib:nAt,25],;
	ValSlv(@cIdEnt,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,.f.,oApp,cCNPJEnt),;
	oScroll:nHeight:=0, oScroll:Align:=0, oScroll:Align := CONTROL_ALIGN_ALLCLIENT, oPnForm2:Refresh()}

bTrocar		:=	{|| Troca(aCNPJs,oPnBt1,oImg1,oPnForm1,oPnBt2,oImg2,oScroll,oPnForm2,oContrib,@aContrib,@aXContrib)}

bSalvar		:=	{|| Iif(ValSlv(@cIdEnt,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,,oApp,cCNPJEnt),lIncluir:=.F.,)}

bImpSiga	:=	{|| PreImpSiga(@cCNPJ,@cCPF,@cInscrE,@cInscrM,@cRazaoS,@cFantas,@cEndereco,@cNumero,@cComplemento,@cBairro,@cMunicipio,@cCodMun,@cUF,@cCEP,@cCEPCP,@cCP,@cDDD,@cFone,@cFax,@cEMail,@cNIRE,@dDTRE,@cNIT,@cCOD_PAIS,@cSUFRAMA)}

bCancelar	:=	{||;
	Iif(lIncluir.And.!lAlterar,;
		(cTpInscr:=STR0001,;	//"1-CNPJ"
		cCNPJ:=Space(14),;
		cCPF:=Space(11),;
		cInscrE:=Space(20),;
		cInscrM:=Space(20),;
		cRazaoS:=Space(250),;
		cFantas:=Space(250),;
		cEndereco:=Space(250),;
		cNumero:=Space(250),;
		cComplemento:=Space(250),;
		cBairro:=Space(250),;
		cMunicipio:=Space(250),;
		cCodMun:=Space(250),;
		cUF:=aUF[1],;
		cCEP:=Space(008),;
		cCEPCP:=Space(008),;
		cCP	:=Space(250),;
		cDDD:=Space(002),;
		cFone:=Space(008),;
		cFax:=Space(008),;
		cEMail:=Space(250),;
		cNIRE:=Space(030),;
		dDTRE:=CToD("  /  /  "),;
		cNIT:=Space(030),;
		cCOD_PAIS:="1058",;
		cSUFRAMA:=Space(250),lIncluir:=.F.),;
	Iif(lAlterar.And.Len(aCancela := BuscaContr({aContrib[oContrib:nAt]}))>0,;
		(cTpInscr:=Iif(Empty(aCancela[1,1]),STR0002,STR0001),;	//"2-CPF"###"1-CNPJ"
		cCNPJ := aCancela[1,1],;
		cCNPJEnt := aCancela[1,1],;
		cCPF := aCancela[1,2],;
		cInscrE := aCancela[1,3],;
		cInscrM := aCancela[1,4],;
		cRazaoS := aCancela[1,5],;
		cFantas := aCancela[1,6],;
		cEndereco := aCancela[1,7],;
		cNumero := aCancela[1,8],;
		cComplemento := aCancela[1,9],;
		cBairro := aCancela[1,10],;
		cMunicipio := aCancela[1,11],;
		cCodMun := aCancela[1,12],;
		cUF := aCancela[1,13],;
		cUFEnt := aCancela[1,13],;
		cCEP := aCancela[1,14],;
		cCEPCP := aCancela[1,15],;
		cCP := aCancela[1,16],;
		cDDD := aCancela[1,17],;
		cFone := aCancela[1,18],;
		cFax := aCancela[1,19],;
		cEMail := aCancela[1,20],;
		cNIRE := aCancela[1,21],;
		dDTRE := aCancela[1,22],;
		cNIT := aCancela[1,23],;
		cCOD_PAIS := aCancela[1,24],;
		cSUFRAMA := aCancela[1,25]),))}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao que monta a tela com todas as filiais das entidades cujo CNPJ iniciem pelos mesmo 8 digitos.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aContrib	:=	BuscaContr(aCNPJs)
aXContrib	:=	addContr(aContrib)
If Len(aXContrib)==0
	lIncluir	:=	.F.
	lAlterar	:=	.F.
	lSemInf		:=	.T.
	aXContrib	:=	{{"1-CNPJ",Space(14),Space(11),Space(20),Space(20),Space(250),Space(250),Space(250),Space(250),;
		Space(250),Space(250),Space(250),Space(250),aUF[1],Space(008),Space(008),Space(250),Space(002),;
		Space(008),Space(008),Space(250),Space(030),CToD("  /  /  "),Space(030),"1058",Space(250)}}
Else
	lIncluir	:=	.F.
	lAlterar	:=	.T.
	lSemInf		:=	.F.
EndIf          

If !lHabCad .And. lSemInf
	lHabCad	:=	.t.
EndIf

If !lHabCad
	lIncluir	:=	.F.
	lAlterar	:=	.F.
EndIf
     
If lHabCad .And. lSemInf
	lIncluir:=	.T.	
EndIf

@ 000, 000 MSPANEL oPnBt1 OF oPanel SIZE 000,015
oPnBt1:Align := CONTROL_ALIGN_TOP
oSelec	:= TButton():New( 000, 000, STR0003, oPnBt1,bContr,40,10,,,,,,,,,,)	//"Selecionar"
oSelec:Align := CONTROL_ALIGN_LEFT

@ 000,000 BITMAP oImg1 RESOURCE "line.png" SIZE 000,5 OF oPanel PIXEL NO BORDER
oImg1:lStretch := .T.
oImg1:Align := CONTROL_ALIGN_TOP

@ 000, 000 MSPANEL oPnForm1 SIZE 000,000 OF oPanel
oPnForm1:Align := CONTROL_ALIGN_ALLCLIENT

@ 000, 000 MSPANEL oPnContrib OF oPnForm1 SIZE 000,000
oPnContrib:Align := CONTROL_ALIGN_ALLCLIENT
oContrib := TwBrowse():New(000,000,000,000,,,,oPnContrib,,,,,,,,,,,,.F.,,.T.,,.F.,,)
oContrib:SetArray(aXContrib)     
oContrib:AddColumn(TCColumn():New(OemToAnsi(STR0004)		,{|| aXContrib[oContrib:nAt,1] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "CNPJ"
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0005)		,{|| aXContrib[oContrib:nAt,2] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "CPF"
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0006)       ,{|| aXContrib[oContrib:nAt,3] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "IE"
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0007)		,{|| aXContrib[oContrib:nAt,4] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "Razão Social"
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0008)		,{|| aXContrib[oContrib:nAt,5] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "Nome Fantasia"
oContrib:bLDbLClick := bContr
oContrib:Align := CONTROL_ALIGN_ALLCLIENT
oContrib:Refresh()

If lSemInf
	oPnBt1:Hide()
	oImg1:Hide()
	oPnForm1:Hide()
EndIf

@ 000, 000 MSPANEL oPnBt2 OF oPanel SIZE 000,015
oPnBt2:Align := CONTROL_ALIGN_TOP
oSalvar:= TButton():New( 000, 000, STR0009, oPnBt2,Iif(lHabCad,bSalvar,{||}),040,000,,,,,,,,,,)		//"Salvar"
oSalvar:Align := CONTROL_ALIGN_LEFT
oTrocCont:= TButton():New( 000, 000, STR0010, oPnBt2,bTrocar,040,000,,,,,,,,,,) 		//"Trocar"
oTrocCont:Align := CONTROL_ALIGN_LEFT
oInclCont:= TButton():New( 000, 000, STR0011, oPnBt2,Iif(lHabCad,bIncluir,{||}),040,000,,,,,,,,,,)		//"Incluir"
oInclCont:Align := CONTROL_ALIGN_LEFT
oCancelar:= TButton():New( 000, 000, STR0012, oPnBt2,Iif(lHabCad,bCancelar,{||}),040,000,,,,,,,,,,)	//"Cancelar"
oCancelar:Align := CONTROL_ALIGN_LEFT

oImpSiga:= TButton():New( 000, 000, "Importar", oPnBt2,Iif(lHabCad,bImpSiga,{||}),040,000,,,,,,,,,,)
oImpSiga:Align := CONTROL_ALIGN_LEFT

oPnBt2:Hide()

@ 000,000 BITMAP oImg2 RESOURCE "line.png" SIZE 000,5 OF oPanel PIXEL NO BORDER
oImg2:lStretch := .T.
oImg2:Align := CONTROL_ALIGN_TOP
oImg2:Hide()

oScroll := TScrollArea():New( oPanel, 000, 000, 000, 000)
oScroll:Align := CONTROL_ALIGN_ALLCLIENT
oScroll:Hide()

@ 000, 000 MSPANEL oPnForm2 SIZE 000,000 OF oScroll
oPnForm2:Align := CONTROL_ALIGN_TOP
oPnForm2:Hide()

oScroll:SetFrame( oPnForm2 )

// "Tipo Inscrição"
@ nTop+4,000 SAY STR0013 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Tipo Inscrição"
@ nTop	,055 MSPANEL oPn0 OF oPnForm2 SIZE 040,015
	@ 000,000 COMBOBOX oTpInscr VAR cTpInscr ITEMS aTpInscr SIZE 040,015 OF oPn0 PIXEL VALID (Iif(SubStr(cTpInscr,1,1)=="1",cCPF:=Space(11),cCNPJ:=Space(14)),.t.) WHEN lIncluir .Or. lAlterar
	oTpInscr:Align := CONTROL_ALIGN_LEFT
@ nTop	,100 MSGET oCNPJ VAR cCNPJ SIZE 070,013 PICTURE "@R 99.999.999/9999-99" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN (lIncluir .Or. lAlterar) .And. SubStr(cTpInscr,1,1)=="1" VALID IIf(lIncluir,.T.,BuscaContr(aContrib[1],@aContrib,@oPanel))
@ nTop	,175 MSGET oCPF VAR cCPF SIZE 070,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN (lIncluir .Or. lAlterar) .And. SubStr(cTpInscr,1,1)=="2"
nTop += nLinAlt

// "Inscrição Estadual"
@ nTop+4,000 SAY STR0014 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Inscrição Estadual"
@ nTop	,055 MSGET oInscrE VAR cInscrE SIZE 070,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "Inscrição Municipal"
@ nTop+4,000 SAY STR0015 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Inscrição Municipal"
@ nTop	,055 MSGET oInscrM VAR cInscrM SIZE 70,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "Razão Social"
@ nTop+4,000 SAY STR0016 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Razão Social"
@ nTop	,055 MSGET oRazaoS VAR cRazaoS SIZE 250,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "Nome Fantasia"
@ nTop+4,000 SAY STR0017 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Nome Fantasia"
@ nTop	,055 MSGET oFantas VAR cFantas SIZE 250,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "Endereço"
@ nTop+4,000 SAY STR0018 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Endereço/NÚmero"
@ nTop	,055 MSGET oEndereco VAR cEndereco SIZE 250,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar

// "Numero"
@ nTop+4,280 SAY STR0044 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"NÚmero"
@ nTop	,335 MSGET oNumero VAR cNumero SIZE 40,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "Complemento"
@ nTop+4,000 SAY STR0019 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Complemento"
@ nTop	,055 MSGET oComplemento VAR cComplemento SIZE 100,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "Bairro"
@ nTop+4,000 SAY STR0020 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Bairro"
@ nTop	,055 MSGET oBairro VAR cBairro SIZE 100,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "Municipio"
@ nTop+4,000 SAY STR0021 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Municipio"
@ nTop	,055 MSGET oMunicipio VAR cMunicipio SIZE 100,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar

// "Código"
@ nTop+4,130 SAY STR0037 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Código"
@ nTop	,185 MSGET oCodMun VAR cCodMun SIZE 50,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar

// "UF"
@ nTop+4,230 SAY STR0038 SIZE 030,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"UF"
@ nTop,265 MSPANEL oPn1 OF oPnForm2 SIZE 040,015
	@ 000,030 COMBOBOX oUF VAR cUF ITEMS aUF SIZE 40,015 OF oPn1 PIXEL COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
	oUF:Align := CONTROL_ALIGN_LEFT
nTop += nLinAlt

// "CEP"
@ nTop+4,000 SAY STR0022 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"CEP"
@ nTop	,055 MSGET oCEP VAR cCEP SIZE 50,013 PICTURE "@R 99999-999" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "Caixa Postal"
@ nTop+4,000 SAY STR0023 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Caixa Postal"
@ nTop	,055 MSGET oCP VAR cCP SIZE 100,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar

//"CEP CP"
@ nTop+4,130 SAY STR0039 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"CEP CP"
@ nTop	,185 MSGET oCEPCP VAR cCEPCP SIZE 50,013 PICTURE "@R 99999-999" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "DDD"
@ nTop+4,000 SAY STR0024 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"DDD"
@ nTop	,055 MSGET oDDD VAR cDDD SIZE 30,013 PICTURE "@R 999" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar

// Fone
@ nTop+4,085 SAY STR0040 SIZE 020,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Fone"
@ nTop	,110 MSGET oFone VAR cFone SIZE 50,013 PICTURE "@R 99999999" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar

//FAX
@ nTop+4,160 SAY STR0041 SIZE 020,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"DDD/Fone/Fax"
@ nTop	,185 MSGET oFax VAR cFax SIZE 50,013 PICTURE "@R 99999999" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "E-Mail"
@ nTop+4,000 SAY STR0025 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"E-Mail"
@ nTop	,055 MSGET oEMail VAR cEMail SIZE 250,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "Nr. Reg. Junta Coml"
@ nTop+4,000 SAY STR0026 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Nr. Reg. Junta Coml"
@ nTop	,055 MSGET oNIRE VAR cNIRE SIZE 50,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar

// "Data Registro"
@ nTop+4,105 SAY STR0042 SIZE 040,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Nr. Reg. Junta Coml"
@ nTop	,150 MSGET oDTRE VAR dDTRE SIZE 50,013 PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

//NIT
@ nTop+4,000 SAY STR0043 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Nr. inscr. Trab (NIT)"
@ nTop	,055 MSGET oNIT VAR cNIT SIZE 50,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

// "Cód. SUFRAMA"
@ nTop+4,000 SAY STR0027 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"Cód. SUFRAMA"
@ nTop	,055 MSGET oSUFRAMA VAR cSUFRAMA SIZE 50,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar
nTop += nLinAlt

oPnForm2:ReadClientCoors()
oPnForm2:nHeight := nTop*2

If lSemInf
	oPnBt2:Show()
	oImg2:Show()
	oPnForm2:Show()
	oScroll:Show()
EndIf

If !lSemInf
	oSelec:Align := CONTROL_ALIGN_LEFT	
	oSelec:SETCSS( STYLE_BTN_COMFIRM )
EndIf

oSalvar:Align := CONTROL_ALIGN_LEFT
oSalvar:SETCSS( STYLE_BTN_COMFIRM )
oTrocCont:Align := CONTROL_ALIGN_LEFT
oTrocCont:SETCSS( STYLE_BTN_COMFIRM )
oInclCont:Align := CONTROL_ALIGN_LEFT
oInclCont:SETCSS( STYLE_BTN_COMFIRM )
oCancelar:SETCSS( STYLE_BTN_COMFIRM )
oImpSiga:SETCSS( STYLE_BTN_COMFIRM )
oTpInscr:SETCSS(STYLE_COMBOBOX)
oCNPJ:setCSS( STYLE_FORM )
oCPF:setCSS( STYLE_FORM )
oInscrE:setCSS( STYLE_FORM )
oInscrM:setCSS( STYLE_FORM )
oRazaoS:setCSS( STYLE_FORM )
oFantas:setCSS( STYLE_FORM )
oEndereco:setCSS( STYLE_FORM )
oNumero:setCSS( STYLE_FORM )
oComplemento:setCSS( STYLE_FORM )
oBairro:setCSS( STYLE_FORM )
oMunicipio:setCSS( STYLE_FORM )
oCodMun:setCSS( STYLE_FORM )
oUF:SETCSS(STYLE_COMBOBOX)
oCEP:SETCSS(STYLE_FORM)
oCP:SETCSS(STYLE_FORM)
oCEPCP:SETCSS(STYLE_FORM)
oDDD:SETCSS(STYLE_FORM)
oFone:SETCSS(STYLE_FORM)
oFax:SETCSS(STYLE_FORM)
oEMail:SETCSS(STYLE_FORM)
oNIRE:SETCSS(STYLE_FORM)
oDTRE:SETCSS(STYLE_FORM)
oNIT:SETCSS(STYLE_FORM)
oSUFRAMA:SETCSS(STYLE_FORM)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Troca     ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que permite exibir/esconder os paineis de cadastro de³±±
±±³          ³ entidade e painel de selecao de entidades.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Troca(aCNPJs,oPnBt1,oImg1,oPnForm1,oPnBt2,oImg2,oScroll,oPnForm2,oContrib,aContrib,aXContrib)
Local	cMsg	:=	""

aContrib := BuscaContr(aCNPJs)
If Len(aContrib)>0
	oPnBt1:Show()
	oImg1:Show()
	oPnForm1:Show()
	oPnBt2:Hide()
	oImg2:Hide()
	oScroll:Hide()
	oPnForm2:Hide()
	
	aXContrib := addContr(aContrib)
	oContrib:SetArray(aXContrib)
Else
	cMsg	:=	STR0028+CRLF+CRLF	//"O cadastro da entidade não foi encontrado."
	cMsg	+=	STR0029				//"É necessário o cadastramento das informações antes da utilização das funcionalidades deste aplicativo."
	MyAviso(STR0030,cMsg,{"Ok"},3)	//"Totvs SPED Manager"
EndIf
Return	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³addContr  ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que adiciona em um array as informacoes das entidades|±±
±±³          ³ particulares para o browse de exibicao.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/	
Function addContr(aContrib)
Local	nI			:=	0
Local	aXContrib	:=	{}

For nI := 1 To Len (aContrib)
	aAdd(aXContrib, {aContrib[nI,1],aContrib[nI,2],aContrib[nI,3],aContrib[nI,5],aContrib[nI,6]})
Next nI
Return(aXContrib)	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BuscaContr³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que retorna todos as entidades do TSS que possuem a  |±±
±±³          ³ mesma raiz de CNPJ.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/	
Function BuscaContr(aCNPJs)
Local	oWSContr
Local	lRet		:=	.T.
Local	nI			:=	0
Local	nX			:=	0
Local	aContrib	:=	{}
Local	cCNPJCPF	:=	""

cURL		:=	AllTrim(cURLTss)+"/SPEDADM.apw"

For nX := 1 To Len(aCNPJs)

	If Valtype(aCNPJs[nX]) == "A"
		cCNPJCPF	:=	GENRetNum(aCNPJs[nX,1])
	
		oWSContr			:=	WsSPEDAdm():New()
		oWSContr:cUSERTOKEN := 	"TOTVS"
		oWSContr:cCNPJ		:=	Iif(Len(AllTrim(cCNPJCPF))==8.Or.Len(AllTrim(cCNPJCPF))==14,cCNPJCPF,"")
		oWSContr:cCPF		:=	Iif(Len(AllTrim(cCNPJCPF))>8.And.Len(AllTrim(cCNPJCPF))<>14,cCNPJCPF,"")
		oWSContr:cUF		:=	""
		oWSContr:cIE		:=	""
		oWSContr:_URL		:=	cURL
		lRet				:=	oWSContr:GetAdmEmpresas()
		
		If lRet
			oContrib			:=	oWSContr:oWSGETADMEMPRESASRESULT
			For nI := 1 To Len(oContrib:oWSSPED_ENTIDADE)
				aAdd(aContrib,{})
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cCNPJ)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cCPF)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cIE)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cIM)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cNOME)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cFANTASIA)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cENDERECO)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cNUM)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cCOMPL)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cBAIRRO)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cMUN)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cCOD_MUN)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cUF)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cCEP)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cCEP_CP)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cCP)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cDDD)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cFONE)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cFAX)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cEMAIL)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cNIRE)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:dDTRE)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cNIT)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cCOD_PAIS)
				aAdd(aTail(aContrib), oContrib:oWSSPED_ENTIDADE[nI]:cSUFRAMA)	
			Next
		Else
			MyAviso(STR0030,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs Sped Manager"
		EndIf
	EndIf
Next nX
Return (aContrib)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValSlv    ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida salvacao das informacoes da entidade selecionada.    ³±±
±±³          ³Esta validacao retorna o ID da entdade selecionada.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValSlv(cIdEnt,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,lMsg,oApp,cCNPJEnt)
Local	lSalvou	:=	.T.
Default	lMsg	:=	.T.

If lMsg
	If MyAviso(STR0030,STR0034,{"Sim","Não"},3)==1	//"Totvs SPED Manager"###"Confirma gravação das informações da entidade ?"
		cIdEnt := SlvCont(@lSalvou,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA)
		If lSalvou
			MyAviso(STR0030,STR0036,{"Ok"},3)//"Cadastro do Contribuinde foi atualizado com sucesso!"###"Atenção"
		EndIf
	Else
		lSalvou	:=	.f.
	EndIf
Else
	cIdEnt := SlvCont(@lSalvou,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA)
EndIf

if !lOnlyPt
	oApp:SetCenterMessage("ID: "+cIdEnt+" | CNPJ: "+cCNPJEnt+" | Razão Social: "+cRazaoS )
endif

Return lSalvou 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SlvCont   ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava as informacoes da entidade.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SlvCont(lSalvou,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA)
Local	oWS
Local	cIdEnt	:=	""

oWS := WsSPEDAdm():New()
oWS:cUSERTOKEN := "TOTVS"
	
oWS:oWSEMPRESA:cCNPJ       := cCNPJ
oWS:oWSEMPRESA:cCPF        := cCPF
oWS:oWSEMPRESA:cIE         := cInscrE
oWS:oWSEMPRESA:cIM         := cInscrM
oWS:oWSEMPRESA:cNOME       := cRazaoS
oWS:oWSEMPRESA:cFANTASIA   := cFantas
oWS:oWSEMPRESA:cENDERECO   := cEndereco
oWS:oWSEMPRESA:cNUM        := cNumero
oWS:oWSEMPRESA:cCOMPL      := cComplemento
oWS:oWSEMPRESA:cUF         := cUF
oWS:oWSEMPRESA:cCEP        := cCEP
oWS:oWSEMPRESA:cCOD_MUN    := cCodMun
oWS:oWSEMPRESA:cCOD_PAIS   := Iif(Empty(cCOD_PAIS),"1058",cCOD_PAIS)
oWS:oWSEMPRESA:cBAIRRO     := cBairro
oWS:oWSEMPRESA:cMUN        := cMunicipio
oWS:oWSEMPRESA:cCEP_CP     := cCEPCP
oWS:oWSEMPRESA:cCP         := cCP
oWS:oWSEMPRESA:cDDD        := cDDD
oWS:oWSEMPRESA:cFONE       := cFone
oWS:oWSEMPRESA:cFAX        := cFax
oWS:oWSEMPRESA:cEMAIL      := AllTrim(cEMail)
oWS:oWSEMPRESA:cNIRE       := cNIRE
oWS:oWSEMPRESA:dDTRE       := dDTRE
oWS:oWSEMPRESA:cNIT        := cNIT
oWS:oWSEMPRESA:cSUFRAMA    := cSUFRAMA
oWS:oWSEMPRESA:cINDSITESP  := ""
oWS:oWSEMPRESA:cID_MATRIZ  := ""

//Teste de outras inscricoes ST
	oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
	
	//IE ST valida para RJ
	aadd(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT,SPEDADM_SPED_GENERICSTRUCT():New())	
	Atail(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT):cCODE        := "RJ"
	Atail(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT):cDescription := "84964433"
	
	//IE ST valida para MG
	aadd(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT,SPEDADM_SPED_GENERICSTRUCT():New())	
	Atail(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT):cCODE        := "MG"
	Atail(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT):cDescription := "0626155110084"
	
	//IE ST invalida para MG
	//aadd(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT,SPEDADM_SPED_GENERICSTRUCT():New())	
	//Atail(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT):cCODE        := "MG"
	//Atail(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT):cDescription := "IEINVALIDA"
	
	//CODIGO DE OUTRASINSC invalido
	//aadd(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT,SPEDADM_SPED_GENERICSTRUCT():New())	
	//Atail(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT):cCODE        := "XX"
	//Atail(oWS:oWSOUTRASINSCRICOES:oWSInscricao:OWSSPED_GENERICSTRUCT):cDescription := "IEINVALIDA"
	
//Teste


oWS:_URL := AllTrim(cURLTss)+"/SPEDADM.apw"
If oWs:ADMEMPRESAS()
	cIdEnt  := oWs:cADMEMPRESASRESULT
	lSalvou	:=	.T.
Else
	MyAviso(STR0030,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs Sped Manager"

	lSalvou	:=	.F.
EndIf

Return(cIdEnt)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PreImpSiga³ Autor ³Liber De Esteban       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Importa dados de entidade a partir de um SIGAMAT.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PreImpSiga(cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,cEmpSiga,cFilSiga)

Local lOk	:= .F.
Local cSigaFile	:= SPACE(60)
Local cMask := "Arquivos de empresa (*.EMP) |*.emp|"
Local oDlgKey, oBtnArq, oBtnOut, oBtnImp, oCbox
Local aRecnoSM0 := {}
Local aEmpresas := {}
Local nEmp		:= 0

DEFAULT cCNPJ		:= ""
DEFAULT cCPF		:= ""
DEFAULT cInscrE		:= ""
DEFAULT cInscrM		:= ""
DEFAULT cRazaoS		:= ""
DEFAULT cFantas		:= ""
DEFAULT cEndereco	:= ""
DEFAULT cNumero		:= ""
DEFAULT cComplemento:= ""
DEFAULT cBairro		:= ""
DEFAULT cMunicipio	:= ""
DEFAULT cCodMun		:= ""
DEFAULT cUF			:= ""
DEFAULT cCEP		:= ""
DEFAULT cCEPCP		:= ""
DEFAULT cCP			:= ""
DEFAULT cDDD		:= ""
DEFAULT cFone		:= ""
DEFAULT cFax		:= ""
DEFAULT cEMail		:= ""
DEFAULT cNIRE		:= ""
DEFAULT dDTRE		:= ""
DEFAULT cNIT		:= ""
DEFAULT cCOD_PAIS	:= ""
DEFAULT cSUFRAMA	:= ""
DEFAULT cEmpSiga	:= ""
DEFAULT cFilSiga	:= ""

DEFINE MSDIALOG oDlgKey TITLE "Seleção Arquivo de Empresas" FROM 0,0 TO 160,310 PIXEL OF GetWndDefault()

@ 12,008 SAY "Selecione o arquivo: " PIXEL OF oDlgKey
@ 20,008 MSGET cSigaFile SIZE 135,10 PIXEL OF oDlgKey VALID (Empty(cSigaFile) .Or. VerSigamat(cSigaFile,@aRecnoSM0,@aEmpresas,@oCbox))
@ 08,111 BUTTON oBtnArq PROMPT "Procurar" SIZE 30,11 PIXEL ACTION (cSigaFile:=cGetFile(cMask,OemToAnsi("Procurar")),IIF(Empty(cSigaFile),cSigaFile:=Space(60),VerSigamat(cSigaFile,@aRecnoSM0,@aEmpresas,@oCbox)))

@ 35,008 SAY "Selecione a Empresa/Filial: " PIXEL OF oDlgKey
@ 43,008 MSCOMBOBOX oCbox VAR nEmp ITEMS aEmpresas PIXEL SIZE 120,10 OF oDlgKey When (len(aEmpresas)>0) SIZE 40,50 OF oDlgKey PIXEL

@ 63,033 BUTTON oBtnImp PROMPT "Importar" SIZE 38,11 PIXEL ACTION (IIF(ImpSigamat(oCbox:nAt,aRecnoSM0,@cCNPJ,@cCPF,@cInscrE,@cInscrM,@cRazaoS,@cFantas,@cEndereco,@cNumero,@cComplemento,@cBairro,@cMunicipio,@cCodMun,@cUF,@cCEP,@cCEPCP,@cCP,@cDDD,@cFone,@cFax,@cEMail,@cNIRE,@dDTRE,@cNIT,@cCOD_PAIS,@cSUFRAMA,@cEmpSiga,@cFilSiga),oDlgKey:End(),))
@ 63,075 BUTTON oBtnOut PROMPT "Cancelar" SIZE 38,11 PIXEL ACTION oDlgKey:End()
                        
ACTIVATE DIALOG oDlgKey CENTERED

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VerSigamat³ Autor ³Liber De Esteban       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Importa dados de entidade a partir de um SIGAMAT.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VerSigamat(cSigaFile,aRecnoSM0,aEmpresas,oCbox)

Local nLoop 	:= 0
Local lOpen 	:= .F.
Local cNameFile	:= ""
Local cExtFile	:= ""

If file(cSigaFile)
	//Copia arquivo pro rootpath para poder manipular
	If AT(":",cSigaFile) > 0
		CpyT2S( cSigaFile, "\TEMP" )
	EndIf
	SplitPath (cSigaFile,,,@cNameFile,@cExtFile)
	cNameFile += cExtFile
	For nLoop := 1 To 20
		If Empty( Select( "SM0" ) )
			dbUseArea( .T.,, cNameFile, "SM0", .F., .F. ) 
		EndIf
		If !Empty( Select( "SM0" ) )
			lOpen := .T. 
			Exit
		EndIf
		Sleep( 500 )
	Next nLoop
	If File("\TEMP\"+cNameFile)
		FERASE("\TEMP\"+cNameFile)
	EndIf
EndIf

If lOpen

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		//Adiciona todas as empresas num array
		If !SM0->(Deleted()) .And. (nPos := aScan (aRecnoSM0, {|aX| aX[2]==SM0->M0_CODIGO .And. aX[3]==SM0->M0_CODFIL})) == 0
			Aadd(aRecnoSM0,{SM0->(RECNO()),SM0->M0_CODIGO,SM0->M0_CODFIL,SM0->M0_NOME})
			Aadd(aEmpresas,SM0->M0_CODIGO+"/"+SM0->M0_CODFIL+" - "+Alltrim(SM0->M0_NOME))
		EndIf
		dbSkip()
	EndDo
EndIf

If len(aEmpresas) > 0
	oCbox:aItems  := aEmpresas
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImpSigamat³ Autor ³Liber De Esteban       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Importa dados de entidade a partir de um SIGAMAT.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpSigamat(nEmp,aRecnoSM0,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,cEmpSiga,cFilSiga)

Local nRegEmp
Local lOk := .F.

If nEmp > 0 .And. nEmp <= len(aRecnoSM0)
	nRegEmp := aRecnoSM0[nEmp][1]
	SM0->(dbGoTo(nRegEmp))
	
	cCNPJ		:= 	IIF(SM0->M0_TPINSC==2 .Or. Empty(SM0->M0_TPINSC),SM0->M0_CGC,"")	
	cCPF		:= 	IIF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
	cInscrE		:= 	SM0->M0_INSC
	cInscrM		:= 	SM0->M0_INSCM		
	cRazaoS		:= 	SM0->M0_NOMECOM
	cFantas		:= 	SM0->M0_NOME
	cEndereco	:= 	FisGetEnd(SM0->M0_ENDENT)[1]
	cNumero		:= 	FisGetEnd(SM0->M0_ENDENT)[3]
	cComplemento:= 	SM0->M0_COMPENT
	cBairro		:= 	SM0->M0_BAIRENT
	cMunicipio	:= 	SM0->M0_CIDENT
	cCodMun		:= 	SM0->M0_CODMUN
	cUF			:= 	SM0->M0_ESTENT
	cCEP		:= 	SM0->M0_CEPENT
	cCEPCP		:= 	SM0->M0_CEPENT
	cCP			:= 	SM0->M0_CAIXA
	cDDD		:= 	Str(FisGetTel(SM0->M0_TEL)[2],3)
	cFone		:= 	AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
	cFax		:= 	AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
	cNIRE		:= 	SM0->M0_NIRE
	dDTRE		:= 	date()
	cNIT		:= 	IIF(SM0->M0_TPINSC==1,SM0->M0_CGC,Space(030))
	cCOD_PAIS	:= 	"01058"
	cSUFRAMA	:= 	SM0->M0_INS_SUF
	cEmpSiga	:= 	SM0->M0_CODIGO
	cFilSiga	:= 	SM0->M0_CODFIL
	
	lOk := .T.
	
	SM0->(DbCloseArea ())	
EndIf

Return lOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FisGetEnd ³ Autor ³Nereu Humberto Jr      ³ Data ³12.12.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a estrutura do endereco passado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA:  [1] Endereco                                         ³±±
±±³          ³       [2] Numero                                           ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Texto do Endereco                                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FisGetEnd(cEndereco)

Local nVirgula		:= Rat(",",cEndereco)
Local cNumero   	:= AllTrim(SubStr(cEndereco,nVirgula+1))
Local nNumero 		:= Val(cNumero)
Local lEndNfe       := If (FunName()=="SPEDNFE", .T., .F.)
Local cEnderec		:= If (lEndNfe == .F.,PadR(IIf(nNumero!=0,SubStr(cEndereco,1,nVirgula-1),cEndereco),34),PadR(IIf(nNumero!=0,SubStr(cEndereco,1,nVirgula-1),cEndereco),60))
Local cCompl		:= AllTrim(SubStr(cEndereco,nVirgula+1))
Local cComplemen	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando nao ha virgula no endereco procura-se o caracter branco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nVirgula == 0 )
	nVirgula 	:= Rat(" ",AllTrim(cEndereco))
	cNumero     := AllTrim(SubStr(cEndereco,nVirgula+1))
	nNumero		:= Val(cNumero)
	If lEndNfe == .F.
		lEnderec	:= PadR(IIf(nNumero!=0,SubStr(cEndereco,1,nVirgula-1),cEndereco),34)
    Else
    	lEnderec	:= PadR(IIf(nNumero!=0,SubStr(cEndereco,1,nVirgula-1),cEndereco),60)
    EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando o numero é numerico, obtem-se o complemento            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nNumero <> 0 
	If At(" ",AllTrim(cCompl)) > 0
		cComplemen := Alltrim(SubStr(cCompl,At(" ",AllTrim(cCompl))+1))
	Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para o numero caracter extrai o complemmento.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNumero := StrTran(cNumero,cComplemen,"")

Return({cEnderec,nNumero,cNumero,cComplemen})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FisGetTel ³ Autor ³Eduardo Riera          ³ Data ³26.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a estrutura do telefone passado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA:  ExpN[1] Codigo do Pais                               ³±±
±±³          ³       ExpN[2] Codigo de Area                               ³±±
±±³          ³       ExpN[3] Telefone                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Texto do Telefone                                    ³±±
±±³          ³ExpC2: Codigo de area                                       ³±±
±±³          ³ExpC3: Codigo do Pais                                       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FisGetTel(cTelefone,cArea,cPais)

Local nX      := 0
Local cAux    := ""
Local cNumero := ""
Local lFone   := .T.
Local lArea   := .F.
Local lPais   := .F.

DEFAULT cArea := ""
DEFAULT cPais := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico o que deve ser extraido do numero do telefone        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lArea := Empty(cArea)
lPais := Empty(cPais) .And. lArea
cTelefone := AllTrim(cTelefone)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtenho o codigo de pais/area e telefone do Telefone          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := Len(cTelefone) To 1 Step -1
	cAux := SubStr(cTelefone,nX,1)
	If cAux >= "0" .And. cAux <= "9"
		Do Case
		Case lFone
			cNumero := cAux + cNumero
		Case lArea
			cArea := cAux + cArea
		Case lPais
			cPais := cAux + cPais
		EndCase
	Else
		Do Case
		Case lFone
			If Len(cNumero) > 5
				lFone := .F.
			EndIf
		Case lArea
			If !Empty(cArea)
				lArea := .F.
			EndIf
		EndCase
	EndIf
Next nX

Return({Val(cPais),Val(cArea),Val(cNumero)})