#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "TSMCONT.CH"        

#DEFINE CNPJ_TAM			14   //  Tamanho campo Cnpj aquivo TSMCAD.DBF
#DEFINE CPF_TAM			11   //  Tamanho campo CPF aquivo TSMCAD.DBF
#DEFINE INSCR_TAM			20   //  Tamanho campo Inscrição Estadual arquivo TSMCAD.DBF
#DEFINE UF_TAM				02   //  Tamanho campo UF arquivo TSMCAD.DBF
#DEFINE URLTSS_TAM			254 //  Tamanho campo URL arquivo TSMCAD.DBF      
#DEFINE NRAZAO_TAM			100 //  Tamanho campo NOME REDUZIDO arquivo TSMCAD.DBF
#DEFINE NREDZ_TAM		    50   //  Tamanho campo NOME REDUZIDO arquivo TSMCAD.DBF

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_CONT  ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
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
Function TSM_CONT(oPanel,oApp,cURL,aCNPJs,cIdEnt,cCNPJEnt,cUFEnt,cInscrE,cRazaoS)
Local	oAlterar, oSalvar, oDDD, oContrib, oPnContrib, oTrocCont, oSelec, oInclCont, oPnBt1,oPnBt2, oSelect, oImg1, oImg2,  oPnForm1, oPnForm2, oCancelar, oPn0, oPn1, oAutorizar, oStat
Local	oTpInscr, oPnGet, oCNPJ, oCPF, oInscrE, oInscrM, oRazaoS, oFantas, oEndereco, oNumero, oComplemento, oBairro, oMunicipio, oCodMun, oScroll
Local	oUF, oCEPCP, oCP, oCEP, oFone, oFax, oEMail, oNIRE, oDTRE, oNIT, oSUFRAMA, oPesq, oBtPesq, oBtInclui,oUrl, oBtExcluir
Local	aContrib	:=	{}
Local	aTpInscr	:=	{STR0001,STR0002}	//"1-CNPJ"###"2-CPF"
Local	cTpInscr	:=	Space(1)
Local	aXContrib	:=	{}
Local	nI			:=	0
Local	cCNPJ		:=	cCNPJAX:=Space(14)
Local	cCPF		:=	Space(11)
//Local	cInscrE		:=	Space(20)
Local	cInscrM		:=	Space(20)
//Local	cRazaoS		:=	Space(250)
Local	cFantas		:=	Space(250)
Local	cEndereco	:=	Space(250)
Local	cNumero		:=	Space(250)
Local	cComplemento:=	Space(250)
Local	cBairro		:=	Space(250)
Local	cMunicipio	:=	Space(250)
Local	cCodMun		:=	Space(7)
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
Local   cPesq       :=  Space(14)
Local	bSalvar		:=	{||}
Local	bIncluir	:=	{||}
Local	bTrocar		:=	{||}
Local	bContr		:=	{||}
Local	bPesq		:=	{||}  
Local 	bIncEn		:=	{||} 
Local   bCancelar	:=	{||}  
Local	lIncluir	:=	.F.
Local	lAlterar	:=	.T.
Local	lSemInf		:=	.T.
Local 	nLinAlt		:= 	15
Local 	nTop 		:= 	0
Local	nPosCont	:=	0
Local	aCancela	:=	{}
Local	lHabCad		:=	AllTrim(GetSrvProfString("TSMHABCAD","1"))=="1"
Local   cSerNF      := "0"
Local   cNumNota    := "1"
Local	cMsgExcl	:=	""
Local	bExcluir	:=	{||}
Local	bContr1		:=	{||}
Local	bContr2		:=	{||}
Local	bContrMult	:=	{||}
Local	lExclEnt	:=	.T.   

oPanel:NCLIENTHEIGHT 	:= 0
oPanel:NCLIENTWIDTH		:= 0 
oPanel:NHEIGHT 			:= 0
oPanel:NWIDTH			:= 0 
oPanel:Align 			:= CONTROL_ALIGN_ALLCLIENT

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

bExcluir	:=	{|| lExclEnt:=GENExclEnt(cIdEnt,cURL,@cMsgExcl),;
	IIf(lExclEnt,ApagReg(oPanel,oApp,aXContrib[oContrib:nAt,1],aXContrib[oContrib:nAt,2],aXContrib[oContrib:nAt,3],aXContrib[oContrib:nAt,6],oContrib,@aXContrib,.F.),),;
	Iif(lExclEnt,Sleep(1500),),;	//Aguardo um tempinho, devido ao delay de gravacao do TSS. Sem isso, ocorre de abrir o browse e a entidade ainda estar la.
	Iif(!Empty(cMsgExcl),MyAviso("Atenção",cMsgExcl,{"ok"},3),),;
	IIf(lExclEnt,Eval(bTrocar),)}

bIncluir	:=	{||lIncluir:=.T.,cTpInscr:=STR0001,;	//"1-CNPJ"
	cCNPJ:=cCNPJAX:=Space(14),;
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
	cCodMun:=Space(7),;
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
	cSUFRAMA:=Space(250)   ,;
	IIf(lUrlMultEmp, cUrl:=Space(URLTSS_TAM), Nil) }

bContr1		:=	{|| cTpInscr:=Iif(Empty(aContrib[oContrib:nAt,1]),STR0002,STR0001),;	//"2-CPF"###"1-CNPJ"
	cCNPJ := cCNPJAX:= aContrib[oContrib:nAt,1],;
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
	cUrl := aContrib[oContrib:nAt,26]}
	
bContr2		:=	{||RetContr(aAuxCont,@cCNPJ,@cCNPJEnt,@cCPF,;
					@cInscrE,@cInscrM,@cRazaoS,@cFantas,;
					@cEndereco,@cNumero,@cComplemento,@cBairro,;
					@cMunicipio,@cCodMun,@cUF,@cUFEnt,;
					@cCEP,@cCEPCP,@cCP,@cDDD,;
					@cFone,@cFax,@cEMail,@cNIRE,;
					@dDTRE,@cNIT,@cCOD_PAIS,@cSUFRAMA,;
					@cUrl,@cTpInscr,nMultItem),cCNPJAX:=cCNPJ}
	
bContr 		:= {|| oSelec:Hide(),oPesq:Hide(),oBtPesq:Hide(),oPnBt1:Hide(),oImg1:Hide(),oPnForm1:Hide(),oPnBt2:Show(),oImg2:Show(),oScroll:Show(),oPnForm2:Show(),;
	Iif(!lUrlMultEmp,Eval(bContr1),Eval(bContr2)),;
	ValSlv(@cIdEnt,cURL,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,.f.),;
	oScroll:nHeight:=0, oScroll:Align:=0, oScroll:Align := CONTROL_ALIGN_ALLCLIENT, oPnForm2:Refresh(),AvisCert(cIdEnt, cUrl),;
	oApp:SetCenterMessage("ID: "+cIdEnt+" -- CNPJ: "+cCNPJEnt+" -- "+STR0059+cRazaoS)}	//"Razão Social: "
	
//codeblock utilizado na funcao ValidEmp quando utilizado o sistema de multiTSS. Este codeblock eh chamado quando a empresa estah no DBF e 
//	nao estah no TSS, assim abro a tela para que seja incluida a entidade com as informacoes que o DBF ja possui, porem limpo a variavel cIDEnt 
//	para quando se salvar a entidade, o ID eh retornado pelo TSS.
bContrMult 	:= {|| cIdEnt := "",oSelec:Hide(),oPesq:Hide(),oBtPesq:Hide(),oPnBt1:Hide(),oImg1:Hide(),oPnForm1:Hide(),oPnBt2:Show(),oImg2:Show(),oScroll:Show(),oPnForm2:Show(),;
	Iif(!lUrlMultEmp,Eval(bContr1),Eval(bContr2)),;
	oScroll:nHeight:=0, oScroll:Align:=0, oScroll:Align := CONTROL_ALIGN_ALLCLIENT, oPnForm2:Refresh(),AvisCert(cIdEnt, cUrl),;
	oApp:SetCenterMessage("ID: "+cIdEnt+" -- CNPJ: "+cCNPJEnt+" -- "+STR0059+cRazaoS)}	//"Razão Social: "

bTrocar		:=	{|| oSelec:Show(),oPesq:Show(),oBtPesq:Show(),Troca(cURL,aCNPJs,oPnBt1,oImg1,oPnForm1,oPnBt2,oImg2,oScroll,oPnForm2,oContrib,@aContrib,@aXContrib)}

bSalvar		:=	{||;
			Iif(ValSlv(@cIdEnt,cURL,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA),;
				(lIncluir:=.F.,lSemInf := .F.,lHabCad:=AllTrim(GetSrvProfString("TSMHABCAD","1"))=="1",cCNPJEnt:=cCNPJ,GrvWebDbf(oApp,@oContrib,@aXContrib,@aContrib,cCnpj,cCpf,cInscrE,cUf,cRazaoS,cFantas,cUrl)),),;	//...ELSE...
				EnabDesabObj(lHabCad,lSemInf,oApp,oBtExcluir,oInclCont,oSalvar,oCancelar,oTrocCont,cIdEnt,cCNPJEnt,cRazaoS)}

bPesq		:=	{|| Iif((nPosCont:=aScan(aContrib,{|aX|Left(aX[1],Len(AllTrim(cPesq)))==AllTrim(cPesq)}))>0,oContrib:nAt:=nPosCont,),.t.}

bIncEnt		:= {|| EntArq(oPanel,oApp,aXContrib[oContrib:nAt,1],aXContrib[oContrib:nAt,2],aXContrib[oContrib:nAt,3] ,aXContrib[oContrib:nAt,4],aXContrib[oContrib:nAt,5], aXContrib[oContrib:nAt,6],aXContrib[oContrib:nAt,7], oContrib,@aXContrib,aCNPJs,@aContrib ) }


bCancelar	:=	{||;
	Iif(lIncluir.And.!lAlterar.And.!lSemInf,;
		(cTpInscr:=STR0001,;	//"1-CNPJ"
		cCNPJ:=cCNPJAX:=Space(14),;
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
		cCodMun:=Space(7),;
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
		cSUFRAMA:=Space(250),;
		cUrl:=Iif(!lUrlMultEmp,cUrl,Space(URLTSS_TAM)),lIncluir:=.F.),;
	Iif(lAlterar.And.Len(aCancela := Iif(!lUrlMultEmp,BuscaContr(cURL,{aContrib[oContrib:nAt]},Nil ,Nil ,Nil,.T.),aClone(aAuxCont)))>0,;
		(cTpInscr:=Iif(Empty(aCancela[1,1]),STR0002,STR0001),;	//"2-CPF"###"1-CNPJ"
		cCNPJ := cCNPJAX:=aCancela[1,1],;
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
		cSUFRAMA := aCancela[1,25],;
		cUrl:=Iif(!lUrlMultEmp,cUrl,aCancela[1,26])),))}	
                                              
bValid := {|| ValidEmp(@cURL,aContrib,oContrib,bContr,oContrib:nAt,oPnBt1,oPnForm1,oPnBt2,oPnForm2,oImg2,oScroll,bIncluir, bCancelar,oApp,bContrMult),oPnForm2:Refresh()} 

bAutorizar := 	{|| TSM_GETSDO(oPanel,cIdEnt, cUrl)}
//bAutorizar := 	{|| LoadEntInfra()}               
//bAutorizar := 	{|| TSMNumNfe(oPanel,cIdEnt,@cSerNF,@cNumNota), MyAviso("",cSerNF+cNumNota,{"ok"},3)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao que monta a tela com todas as filiais das entidades cujo CNPJ iniciem pelos mesmo 8 digitos.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aContrib	:=	BuscaContr(cURL,aCNPJs)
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

If IsUserAdv(oApp)
	lHabCad	:=	.T.
EndIf

If !lHabCad .And. lSemInf
	lHabCad	:=	.T.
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
oSelec	:= TButton():New( 000, 000, STR0003, oPnBt1,bValid,40,10,,,,,,,,,,)	//"Selecionar"
oSelec:Align := CONTROL_ALIGN_LEFT

@ 000,000 MSGET oPesq VAR cPesq SIZE 85,010 PICTURE "99999999999999" PIXEL OF oPnBt1 COLOR RGB(103, 103, 103)
oPesq:Align := CONTROL_ALIGN_LEFT
oBtPesq	:= TButton():New( 000, 000, STR0060, oPnBt1,bPesq,40,10,,,,,,,,,,)	//"Pesquisar"
oBtPesq:Align := CONTROL_ALIGN_LEFT

If lUrlMultEmp
	oBtInclui	:= TButton():New( 000, 000, STR0061, oPnBt1,bIncEnt,40,10,,,,,,,,,,)	//"Entidade"
	oBtInclui:Align := CONTROL_ALIGN_RIGHT
Endif

@ 000,000 BITMAP oImg1 RESOURCE "line.png" SIZE 000,5 OF oPanel PIXEL NO BORDER
oImg1:lStretch := .T.
oImg1:Align := CONTROL_ALIGN_TOP

@ 000, 000 MSPANEL oPnForm1 SIZE 000,000 OF oPanel
oPnForm1:Align := CONTROL_ALIGN_ALLCLIENT

@ 000, 000 MSPANEL oPnContrib OF oPnForm1 SIZE 000,000
oPnContrib:Align := CONTROL_ALIGN_ALLCLIENT
oContrib := TwBrowse():New(000,000,000,000,,,,oPnContrib,,,,,{||},,,,,,,.F.,,.T.,,.F.,,)

oContrib:SetArray(aXContrib)     
oContrib:AddColumn(TCColumn():New(OemToAnsi(STR0004)		,{|| aXContrib[oContrib:nAt,1] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "CNPJ"
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0005)		,{|| aXContrib[oContrib:nAt,2] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "CPF"
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0006)       ,{|| aXContrib[oContrib:nAt,3] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "IE"
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0007)		,{|| aXContrib[oContrib:nAt,4] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "Razão Social"
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0008)		,{|| aXContrib[oContrib:nAt,5] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "Nome Fantasia"
oContrib:AddColumn(TCColumn():New(OemtoAnsi("UF")	    	,{|| aXContrib[oContrib:nAt,6] },,,,'LEFT',,.F.,.F.,,,,.F.,)) // "UF"
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0062)		,{|| aXContrib[oContrib:nAt,7] },,,,'LEFT',,.F.,.F.,,,,.F.,)) //"Url Servidor TSS"
oContrib:bLDbLClick := bValid
oContrib:Align 	:= 	CONTROL_ALIGN_ALLCLIENT
oContrib:Refresh()

If lSemInf
	oPnBt1:Hide()
	oPnBt1:Hide()
	oPnForm1:Hide()
EndIf

@ 000, 000 MSPANEL oPnBt2 OF oPanel SIZE 000,015
oPnBt2:Align := CONTROL_ALIGN_TOP

oSalvar:= TButton():New( 000, 000, STR0009, oPnBt2,Iif(lHabCad,bSalvar,{||}),040,000,,,,,,,,,,)			//"Salvar"
oSalvar:Align := CONTROL_ALIGN_LEFT

oTrocCont:= TButton():New( 000, 000, STR0010, oPnBt2,bTrocar,040,000,,,,,,,,,,) 							//"Trocar"
oTrocCont:Align := CONTROL_ALIGN_LEFT

oInclCont:= TButton():New( 000, 000, STR0011, oPnBt2,Iif(lHabCad,bIncluir,{||}),040,000,,,,,,,,,,)		//"Incluir"
oInclCont:Align := CONTROL_ALIGN_LEFT

oBtExcluir:= TButton():New( 000, 000, STR0103, oPnBt2,bExcluir,040,000,,,,,,,,,,)	//"Excluir"
oBtExcluir:Align := CONTROL_ALIGN_LEFT

oCancelar:= TButton():New( 000, 000, STR0012, oPnBt2,Iif(lHabCad,bCancelar,{||}),040,000,,,,,,,,,,)		//"Cancelar"
oCancelar:Align := CONTROL_ALIGN_LEFT
                
oStat  := TButton():New( 000, 000, STR0063, oPnBt2,{|| MsgRun(STR0064,STR0065,{|| TSM_STATUS(cURL,cIdEnt)})},40,10,,,,,,,,,,)	//"Status Sefaz"###"Verificando Status..."###"Aguarde"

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
@ nTop	,100 MSGET oCNPJ VAR cCNPJ SIZE 070,013 PICTURE "@R 99.999.999/9999-99" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN (lIncluir .Or. lAlterar) .And. SubStr(cTpInscr,1,1)=="1" VALID IIf(lIncluir,.T.,(cCNPJ:=cCNPJAX,BuscaContr(cURL,aContrib)))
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
@ nTop	,185 MSGET oCodMun VAR cCodMun SIZE 50,013 PICTURE "9999999" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN lIncluir .Or. lAlterar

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

//Url Servidor Tss
@ nTop+4,000 SAY  STR0062 SIZE 050,010 PIXEL RIGHT OF oPnForm2 COLOR RGB(103, 103, 103)	//"/Url Servidor Tss"
@ nTop	,055 MSGET oUrl VAR cUrl SIZE 250,013 PICTURE "@!" PIXEL OF oPnForm2 COLOR RGB(103, 103, 103) WHEN IIF(lIncluir .And. lUrlMultEmp, .T.,.F.)
nTop += nLinAlt


oPnForm2:ReadClientCoors()
oPnForm2:nHeight := nTop*2

If lSemInf
	oPnBt2:Show()
	oImg2:Show()
	oPnForm2:Show()
	oScroll:Show()
EndIf

EnabDesabObj(lHabCad,lSemInf,oApp,oBtExcluir,oInclCont,oSalvar,oCancelar,oTrocCont,cIdEnt,cCNPJEnt,cRazaoS)

oSelec:Align := CONTROL_ALIGN_LEFT	
oSelec:SETCSS( STYLE_BTN_COMFIRM )
oStat:Align := CONTROL_ALIGN_RIGHT
oStat:SETCSS( STYLE_BTN_COMFIRM )
oSalvar:Align := CONTROL_ALIGN_LEFT
oSalvar:SETCSS( STYLE_BTN_COMFIRM )
oTrocCont:Align := CONTROL_ALIGN_LEFT
oTrocCont:SETCSS( STYLE_BTN_COMFIRM )
oInclCont:Align := CONTROL_ALIGN_LEFT
oInclCont:SETCSS( STYLE_BTN_COMFIRM )
oBtExcluir:Align := CONTROL_ALIGN_LEFT
oBtExcluir:SETCSS( STYLE_BTN_COMFIRM )
oCancelar:SETCSS( STYLE_BTN_COMFIRM )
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
oUrl:SETCSS(STYLE_FORM)        
oPesq:SETCSS(STYLE_FORM)
oBtPesq:SETCSS( STYLE_BTN_COMFIRM )   
If lUrlMultEmp
	oBtInclui:SETCSS( STYLE_BTN_COMFIRM )
Endif	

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
Static Function Troca(cURL,aCNPJs,oPnBt1,oImg1,oPnForm1,oPnBt2,oImg2,oScroll,oPnForm2,oContrib,aContrib,aXContrib)
Local	cMsg	:=	""

aContrib := BuscaContr(cURL,aCNPJs)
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

If !lUrlMultEmp .Or.  Len (aContrib) > 0 // Se for multipla empresa entrará somente se arquivo TSMCAD.DBF existir e estiver com registros
	If  !lUrlMultEmp 
		For nI := 1 To Len (aContrib)
			aAdd(aXContrib, {aContrib[nI,1],aContrib[nI,2],aContrib[nI,3],aContrib[nI,5],aContrib[nI,6],aContrib[nI,13],aContrib[nI,26]})
		Next nI
	Else
		For nI := 1 To Len (aContrib)
			aAdd(aXContrib, {aContrib[nI,1],aContrib[nI,2],aContrib[nI,3],aContrib[nI,4],aContrib[nI,5],aContrib[nI,6],aContrib[nI,7]})
		Next nI	
	Endif
	
Else // Se for  múltiplos endereços URL e for o primeiro acesso cria com o elementos em branco para possibilitar a inclusão pelo botão entidade.
	aAdd(aXContrib, {"", "", "","","","","" })
Endif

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

Function BuscaContr(cURL,aCNPJs,cInscrE,cUFEnt,lAuto,lMultSel,lShowCad)
Local	oWSContr
Local	lRet		:= .T.
Local	nI			:= 0
Local	nX			:= 0    
Local 	ny			:= 0	
Local	aContrib	:= {}
Local	cCNPJCPF	:= ""
Local cUrlBkp		:= cURL	// Usa valor original para apresentar no GRID  
Local aRetCad		:= {}

Default cInscrE     := ""
Default cUFEnt      := ""
Default lAuto       := .F.
Default lShowCad    := .F.
Default lMultSel   	:= .F.    // Este parâmetro é fundamental para tratamento de  múltiplos endereços URL, e deve sempre ser passado como .T. APÓS a comunicação ser realizada.

cURL		:=	AllTrim(cURL)+"/SPEDADM.apw"

If !lUrlMultEmp .Or. lMultSel    // Caso não seja múltiplos endereços URL, faz o tratamento normal para um único endereço.   
	For nX := 1 To Len(aCNPJs)
		
		cCNPJCPF	:=	GENRetNum(aCNPJs[nX,1])
		
		oWSContr			:=	WsSPEDAdm():New()
		oWSContr:cUSERTOKEN := 	"TOTVS"
		oWSContr:cCNPJ		:=	Iif(Len(AllTrim(cCNPJCPF))==8.Or.Len(AllTrim(cCNPJCPF))==14,cCNPJCPF,"")
		oWSContr:cCPF		:=	Iif(Len(AllTrim(cCNPJCPF))>8.And.Len(AllTrim(cCNPJCPF))<>14,cCNPJCPF,"")
		oWSContr:cUF		:=	AllTrim(cUFEnt)
		oWSContr:cIE		:=	AllTrim(cInscrE)
		oWSContr:_URL		:=	AllTrim(cURL)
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
				aAdd(aTail(aContrib), cUrlBkp)
			Next
		Else
			If lAuto
				conout(IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))	//"Erro de Post
			Else
				MyAviso(STR0030,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs Sped Manager"
					If lUrlMultEmp
						lShowCad	:= .T.
					Endif
			EndIf
		EndIf
	Next nX

Else
	If  ExistDbf() // Se existir o arquivo, então será carregado caso existam registros válidos 
		aRetCad	:= LoadDbf()
		If Len(aRetCad) > 0
			For nX := 1 To Len(aCNPJs)
      			For ny := 1 To Len (aRetCad)
      				If 	Alltrim(aCNPJs [nX][1] ) == Alltrim(aRetCad [ny][1])      // Será carregado apenas os CNPJ´s das empresas que estão vinculadas ao usuário.
    					aAdd(aContrib, {aRetCad[ny,1],aRetCad[ny,2],aRetCad[ny,3],aRetCad[ny,4],aRetCad[ny,5],aRetCad[ny,6], aRetCad[ny,7] })  			
  	    			Endif	
    			Next ny  			
			Next nX         
		Endif
	Endif
Endif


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
Function ValSlv(cIdEnt,cURL,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,lMsg)
Local	lSalvou	:=	.T.
Default	lMsg	:=	.T.

If lMsg
	If MyAviso(STR0030,STR0034,{STR0066,STR0067},3)==1	//"Totvs SPED Manager"###"Confirma gravação das informações da entidade ?"###"Sim"###"Não"
		cIdEnt := SlvCont(@lSalvou,cURL,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA)
		If lSalvou
			MyAviso(STR0030,STR0036,{"Ok"},3)//"Cadastro do Contribuinde foi atualizado com sucesso!"###"Atenção"
		EndIf
	Else
		lSalvou	:=	.f.
	EndIf
Else
	cIdEnt := SlvCont(@lSalvou,cURL,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA)
EndIf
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

Function SlvCont(lSalvou,cURL,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,lAuto)
Local	oWS
Local	cIdEnt	:=	""

Default lAuto   := .F.

If !Empty(cURL)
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
	oWS:_URL := AllTrim(cURL)+"/SPEDADM.apw"
	If oWs:ADMEMPRESAS()
		cIdEnt  := oWs:cADMEMPRESASRESULT
		lSalvou	:=	.T.
	Else
		If lAuto
			conout(IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))	//"Erro de Post
		Else
			MyAviso(STR0030,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs Sped Manager"
		EndIf
	
		lSalvou	:=	.F.
	EndIf
Else
	MyAviso(STR0030,STR0104,{"Ok"},3)	//"Totvs Sped Manager"###"Entidade não pode ser salva porque a URL do servidor TSS deve ser informada."
	lSalvou	:=	.F.
EndIf

Return(cIdEnt)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |ValidEmp  ³ Autor ³ROberto Souza          ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o acesso a empresa de acordo com a senha gravada no  ³±±
±±³          ³servidor do TSS.                                            ³±±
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
Function ValidEmp(cURL,aContrib,oContrib,bContr,nItem,oPnBt1,oPnForm1,oPnBt2,oPnForm2,oImg2,oScroll,bIncluir,bCancelar,oApp,bContrMult)

Local oBmp1 , oDlgPsw , oPsw, oButOk, oButCanc, oAltSenha
Local cCNPJ ,cCNPJEnt, cCPF, cInscrE, cInscrM, cRazaoS, cFantas, cEndereco, cNumero, cComplemento, cBairro
Local cMunicipio, cCodMun, cUF, cUFEnt, cCEP, cCEPCP, cCP, cDDD, cFone, cFax, cEMail, cNIRE, dDTRE, cNIT, cCOD_PAIS, cSUFRAMA
Local cPsw      :=Space(120)           
Local lOpc      := .F.
Local lPsw      := .F.
Local lOk       := .F.
Local nOpc      := 1
Local cRetPsw   := ""
Local cNewPass  := ""  
Local cIdEnt    := ""
Local lRet      := .F.        
Local cIdEnt1	:=	Space(6)      
Local aAux		:= {}
Local aRetorno 	:= {}                        
Local lLoad		:= .F.  
Local lShowCad	:= .F. 
Local lAchou	:= .F.

Private oFont08    := TFont():New("Arial",08,14,,.T.,,,,.T.,.F.) 

If  Len(aContrib) > 0 .And. lUrlMultEmp // Se o array estiver maior que zero (já carregou do DBF) e a opção for  múltiplos endereços URL  a conexão é realizada neste momento                                      
    cURL 		:= 	oContrib:AARRAY[nItem][7]
    cURL 		:= 	GetUrl(cURL)
	cCNPJ 		:= 	oContrib:AARRAY[nItem,1]
	cCNPJEnt 	:= 	oContrib:AARRAY[nItem,1]
	cInscrE 	:= 	oContrib:AARRAY[nItem,3]
	cRazaoS 	:= 	oContrib:AARRAY[nItem,4]
	cFantas 	:= 	oContrib:AARRAY[nItem,5]
	cUF			:=	oContrib:AARRAY[nItem,6]
	cUFEnt		:=	oContrib:AARRAY[nItem,6]
				
	If GENIsReady(cURL,cIdEnt1,1,.T.)  // Valida a Conexão
	    aAux		:=	{{cCNPJEnt}}
 	 	aRetorno 	:=	BuscaContr(cURL, aAux ,cInscrE,cUFEnt,Nil, .T.,@lShowCad)
 	 	nItemReal 	:= 	GetItTSM(aRetorno,aContrib,nItem,@lAchou)
	Else
		Return 	lRet	
	Endif		
Endif
       
If   Len(aContrib) > 0 .And. !lUrlMultEmp  
	cCNPJ 		:= 	aContrib[oContrib:nAt,1]
	cCNPJEnt 	:= 	aContrib[oContrib:nAt,1]
	cCPF 		:= 	aContrib[oContrib:nAt,2]
	cInscrE 	:= 	aContrib[oContrib:nAt,3]
	cInscrM 	:= 	aContrib[oContrib:nAt,4]
	cRazaoS 	:= 	aContrib[oContrib:nAt,5]
	cFantas 	:= 	aContrib[oContrib:nAt,6]
	cEndereco 	:= 	aContrib[oContrib:nAt,7]
	cNumero 	:= 	aContrib[oContrib:nAt,8]
	cComplemento:= 	aContrib[oContrib:nAt,9]
	cBairro 	:= 	aContrib[oContrib:nAt,10]
	cMunicipio 	:= 	aContrib[oContrib:nAt,11]
	cCodMun 	:= 	aContrib[oContrib:nAt,12]
	cUF 		:= 	aContrib[oContrib:nAt,13]
	cUFEnt 		:= 	aContrib[oContrib:nAt,13]
	cCEP 		:= 	aContrib[oContrib:nAt,14]
	cCEPCP 		:= 	aContrib[oContrib:nAt,15]
	cCP 		:= 	aContrib[oContrib:nAt,16]
	cDDD 		:= 	aContrib[oContrib:nAt,17]
	cFone 		:= 	aContrib[oContrib:nAt,18]
	cFax 		:= 	aContrib[oContrib:nAt,19]
	cEMail 		:= 	aContrib[oContrib:nAt,20]
	cNIRE 		:= 	aContrib[oContrib:nAt,21]
	dDTRE 		:= 	aContrib[oContrib:nAt,22]
	cNIT 		:= 	aContrib[oContrib:nAt,23]
	cCOD_PAIS 	:= 	aContrib[oContrib:nAt,24]
	cSUFRAMA 	:= 	aContrib[oContrib:nAt,25]
	cUrl 		:= 	aContrib[oContrib:nAt,26]    
	
	lLoad    := .T.
	
Elseif Len(aRetorno) > 0 // Tratamento exclusivo para o retorno da função BuscaContr validando somente a conexão selecionada no Grid e não para todos os CNPJ´s existentes
	// Atualiza WEBSERVICE VIA DBF
 	aRetorno[nItemReal][6] := aContrib [nItem][5] // NOME FANTASIA
 	aRetorno[nItemReal][5] := aContrib [nItem][4] // RAZÃO SOCIAL
 	aRetorno[nItemReal][26]:= aContrib [nItem][7] // END. TSS
 	
	RetContr(aRetorno,@cCNPJ,@cCNPJEnt,@cCPF,;
			@cInscrE,@cInscrM,@cRazaoS,@cFantas,;
			@cEndereco,@cNumero,@cComplemento,@cBairro,;
			@cMunicipio,@cCodMun,@cUF,@cUFEnt,;
			@cCEP,@cCEPCP,@cCP,@cDDD,;
			@cFone,@cFax,@cEMail,@cNIRE,;
			@dDTRE,@cNIT,@cCOD_PAIS,@cSUFRAMA,;
			@cUrl,Nil,nItemReal)
								
								
	lLoad	:= .T.	                		
	
Endif

If lLoad	
	    
	ValSlv(@cIdEnt,cURL,cCNPJ,cCPF,cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,cCodMun,cUF,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA, .f.)
	
	DEFINE MSDIALOG oDlgPsw TITLE STR0045 FROM 0,0 TO 220,310 OF oDlgPsw PIXEL STYLE DS_MODALFRAME //"Digite a senha para a entidade"
	
	oBmp1          := TBITMAP():Create(oDlgPsw)
	oBmp1:cName    := "oBmp1"
	oBmp1:nWidth   := 520
	oBmp1:nHeight  := 60
	oBmp1:cBmpFile := "bg_header.png"
	oBmp1:lStretch := .T.
	oBmp1:nTop     := 0
	oBmp1:nLeft    := 0
	
	oBmp2          := TBITMAP():Create(oDlgPsw)
	oBmp2:cName    := "oBmp2"
	oBmp2:nWidth   := 180
	oBmp2:nHeight  := 60
	oBmp2:cBmpFile := "logo_totvs.png"
	oBmp2:lStretch := .T.
	oBmp2:nTop     := 0
	oBmp2:nLeft    := 0
	
	oBmp3          := TBITMAP():Create(oDlgPsw)
	oBmp3:cName    := "oBmp2"
	oBmp3:nWidth   := 120
	oBmp3:nHeight  := 60
	oBmp3:cBmpFile := GetPartLogo()//"logo_moore.png"
	oBmp3:lStretch := .T.
	oBmp3:nTop     := 0
	oBmp3:nLeft    := 180
	
	
	@ 040,010 SAY STR0058 SIZE 60,7 PIXEL OF oDlgPsw COLOR CLR_BLUE FONT oFont08 //"Senha:"
	@ 050,010 MSGET oPsw     VAR cPsw     SIZE 135,012 PIXEL OF oDlgPsw COLOR RGB(103, 103, 103) PASSWORD
	
	oButOk	    	:= 	TButton():New( 007.5  , 002.3, STR0046 , oDlgPsw,{|| lOpc:=.T.,oDlgPsw:End()},45,20,,,,,,,,,,)	//"Confirmar"
	If IsUserAdv(oApp)
		oAltSenha	:=	TButton():New( 007.5  , 013.65, STR0057, oDlgPsw,{|| PutPsw(cIdEnt,cUrl)},45,20,,,,,,,,,,)	//"Alterar"
	EndIf
	oButCanc    	:= 	TButton():New( 007.5  , 025, STR0012 , oDlgPsw,{|| lOpc:=.F.,oDlgPsw:End()},45,20,,,,,,,,,,)	//"Cancelar"
	
	@ 037,005 TO 071,150 OF oDlgPsw PIXEL
	@ 038,006 TO 070,149 OF oDlgPsw PIXEL
	
	@ 073,005 TO 100,150 OF oDlgPsw PIXEL
	@ 074,006 TO 101,149 OF oDlgPsw PIXEL
	
	oDlgPsw:setCSS( STYLE_FORM )
	oPsw:setCSS( STYLE_FORM )
	
	oButOk:SETCSS( STYLE_BTN_COMFIRM )
	oButCanc:SETCSS( STYLE_BTN_COMFIRM )
	
	If IsUserAdv(oApp)
		oAltSenha:SETCSS( STYLE_BTN_COMFIRM )
	EndIf
	
	ACTIVATE MSDIALOG oDlgPsw CENTERED
	
	
	/*
	Chamada do WS
	*/
	If lOpc
		
		oWS := WsSPEDAdm():New()
		oWS:cUSERTOKEN           := "TOTVS"
		oWS:cID_ENT              := cIdEnt
		oWS:cNewPass             := cNewPass
		oWS:nOpc                 := nOpc
		oWS:_URL                 := AllTrim(cURL)+"/SPEDADM.apw"
		lOk := oWS:GetPassEnt()
		If lOk			
			cRetPsw := AllTrim(oWS:CGETPASSENTRESULT)
			If AllTrim(Decode64(cRetPsw)) == AllTrim(cPsw) .And. !Empty(cRetPsw)
				
				MsgRun(STR0068,STR0069,{|| CursorWait(),TSM_LOAD(cIdEnt,cCNPJ),CursorArrow()})//"Carregando dados da empresa...","Acesso concedido"
				lRet := .T.
				
			ElseIf Empty(cRetPsw)
				MyAviso(STR0030, STR0070+CRLF+STR0071,{"Ok"}) //"Senha em Branco!" Configure
				lRet := PutPsw(cIdEnt,cUrl)
				
			Else
				MyAviso(STR0030,STR0072,{"Ok"})//"Senha invalida!"
				lRet := .F.
				
			EndIf
		Else
			MyAviso(STR0030,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs Sped Manager"
		EndIf
		
	EndIf
	
	If lRet
		If !lUrlMultEmp .OR. (lUrlMultEmp .And. lAchou)
			EVal(bContr)
		Else  
			If IsUserAdv(oApp) // Se for usuário Master
				Alert(STR0073)	//'Não foi encontrado um registro cadastrado com a chave: CNPJ/CPF,IE e UF. Inclua uma entidade válida.'
				oPnBt1:Hide()
				oPnBt1:Hide()
				oPnForm1:Hide()
				oPnBt2:Show()
				oImg2:Show()
				oPnForm2:Show()
				oScroll:Show()
				cCNPJEnt := aContrib[nItem][1]
				cCPF	 := aContrib[nItem][2]
				cInscrE	 := aContrib[nItem][3]
				cRazaoS  := aContrib[nItem][4] 
				cFantas	 := aContrib[nItem][5] 
				cUF		 := aContrib[nItem][6]
				cUrl	 := aContrib[nItem][7]
				aRetorno:= TsmCanc(cCNPJEnt,cCPF,cInscrE,cRazaoS,cFantas,cUF,cUrl)
				RetContr(aRetorno,cCNPJ,cCNPJEnt,cCPF,;
						 cInscrE,cInscrM,cRazaoS,cFantas,;
						 cEndereco,cNumero,cComplemento,cBairro,;
						 cMunicipio,cCodMun,cUF,cUFEnt,;
						 cCEP,cCEPCP,cCP,cDDD,;
						 cFone,cFax,cEMail,cNIRE,;
						 dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,;
						 cUrl,Nil,Nil  ) 
				Eval(bCancelar)			
			Else
				Alert(STR0074)				//'Não foi encontrado um registro cadastrado com a chave: CNPJ/CPF,IE e UF. Solicite ao usuário MASTER que faça a manutenção.'
			Endif
		Endif	
	ENdIf
Else
		If !lShowCad
			Alert(STR0075)	//'Não existe registro a ser selecionado. Inclua um novo através do botão ENTIDADE '
		Else
			lRet	:= .F.				                                                             
			oPnBt1:Hide()
			oPnBt1:Hide()
			oPnForm1:Hide()
			oPnBt2:Show()
			oImg2:Show()
			oPnForm2:Show()
			oScroll:Show()
			aRetorno:= TsmCanc(cCNPJEnt,cCPF,cInscrE,cRazaoS,cFantas,cUF,cUrl)
			RetContr(aRetorno,@cCNPJ,@cCNPJEnt,@cCPF,;
				@cInscrE,@cInscrM,@cRazaoS,@cFantas,;
				@cEndereco,@cNumero,@cComplemento,@cBairro,;
				@cMunicipio,@cCodMun,@cUF,@cUFEnt,;
				@cCEP,@cCEPCP,@cCP,@cDDD,;
				@cFone,@cFax,@cEMail,@cNIRE,;
				@dDTRE,@cNIT,@cCOD_PAIS,@cSUFRAMA,;
				@cUrl,Nil,nItemReal)
			Eval(bContrMult)
		Endif
Endif
			

Return(lRet) 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |PutPsw    ³ Autor ³ROberto Souza          ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atera a senha de acesso da empresa para uso com o TSM       ³±±
±±³          ³                                                            ³±±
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

Static Function PutPsw(cIdEnt,cUrl)
Local oBmp1 , oDlgPsw , oPsw, oButOk, oButCanc
Local cPsw :=Space(20)           
Local lOpc := .F.
Local lPsw := .F.
Local lOk  := .F.
Local lRet  := .F.
Local nOpc := 2
Local cRetPsw := ""
Local cNewPass := ""
Local cPswNew1 := cPswNew2 := Space(120)

      
DEFINE MSDIALOG oDlgPsw TITLE STR0051 FROM 0,0 TO 330,310 OF oDlgPsw PIXEL STYLE DS_MODALFRAME //"Alteracao de senha para a entidade"  

oBmp1          := TBITMAP():Create(oDlgPsw)
oBmp1:cName    := "oBmp1"
oBmp1:nWidth   := 520
oBmp1:nHeight  := 60
oBmp1:cBmpFile := "bg_header.png"
oBmp1:lStretch := .T.   
oBmp1:nTop     := 0                     
oBmp1:nLeft    := 0                     

oBmp2          := TBITMAP():Create(oDlgPsw)
oBmp2:cName    := "oBmp2"
oBmp2:nWidth   := 180
oBmp2:nHeight  := 60
oBmp2:cBmpFile := "logo_totvs.png"
oBmp2:lStretch := .T.   
oBmp2:nTop     := 0                     
oBmp2:nLeft    := 0                     

oBmp3          := TBITMAP():Create(oDlgPsw)
oBmp3:cName    := "oBmp2"
oBmp3:nWidth   := 120
oBmp3:nHeight  := 60
oBmp3:cBmpFile := GetPartLogo()//"logo_moore.png"
oBmp3:lStretch := .T.   
oBmp3:nTop     := 0                     
oBmp3:nLeft    := 180                     


@ 065,010 SAY STR0053 SIZE 80,7 PIXEL OF oDlgPsw COLOR CLR_BLUE FONT oFont08
@ 075,010 MSGET oPsw     VAR cPswNew1     SIZE 135,012 PIXEL OF oDlgPsw COLOR RGB(103, 103, 103) PASSWORD;
			VALID VldPutPsw1(cPswNew1)

@ 090,010 SAY STR0054 SIZE 80,7 PIXEL OF oDlgPsw COLOR CLR_BLUE FONT oFont08 
@ 100,010 MSGET oPsw     VAR cPswNew2     SIZE 135,012 PIXEL OF oDlgPsw COLOR RGB(103, 103, 103) PASSWORD ;
			VALID VldPutPsw2(cPswNew1,cPswNew2)


oButOk	    := TButton():New( 013.3  , 012, STR0046 , oDlgPsw,{|| lOpc:=VldPutPsw2(cPswNew1,cPswNew2),Iif(lOpc,oDlgPsw:End(),)},45,20,,,,,,,,,,)	//"Confirmar"	         
oButCanc    := TButton():New( 013.3  , 025, STR0012 , oDlgPsw,{|| lOpc:=.F.,oDlgPsw:End()},45,20,,,,,,,,,,)	//"Cancelar"	         

@ 037,005 TO 128,150 OF oDlgPsw PIXEL  
@ 038,006 TO 127,149 OF oDlgPsw PIXEL 

@ 130,005 TO 158,150 OF oDlgPsw PIXEL 
@ 131,006 TO 157,149 OF oDlgPsw PIXEL 


@ 040,010 SAY STR0052 SIZE 80,7 PIXEL OF oDlgPsw COLOR CLR_BLUE FONT oFont08
@ 050,010 MSGET oPsw     VAR cPsw     SIZE 135,012 PIXEL OF oDlgPsw COLOR RGB(103, 103, 103) PASSWORD READONLY

oDlgPsw:setCSS( STYLE_FORM )
oPsw:setCSS( STYLE_FORM )

oButOk:SETCSS( STYLE_BTN_COMFIRM )
oButCanc:SETCSS( STYLE_BTN_COMFIRM )

ACTIVATE MSDIALOG oDlgPsw CENTERED
                                

If lOpc
	oWS := WsSPEDAdm():New()
	oWS:cUSERTOKEN           := "TOTVS"
	oWS:cID_ENT              := cIdEnt 
	oWS:cNewPass             := Encode64(AllTrim(cPswNew1))
	oWS:nOpc                 := nOpc
	oWS:_URL                 := AllTrim(cURL)+"/SPEDADM.apw"
	lOk := oWS:GetPassEnt()
	If lOk 
		cRetPsw := AllTrim(oWS:CGETPASSENTRESULT) 
		If AllTrim(Decode64(cRetPsw)) == AllTrim(cPswNew1) .And. !Empty(cRetPsw)
   		 	lRet := .T.
	    	MyAviso(STR0030,STR0076,{"Ok"},3)	//"Totvs Sped Manager"###"Senha atualizada com sucesso!"
   	    EndIf	
    Else
    	MyAviso(STR0030,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs Sped Manager"
    EndIf
EndIf
Return(lRet)                       
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |VldPutPsw1³ Autor ³ROberto Souza          ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que valida a digitacao de senha para a empresa.      ³±±
±±³          ³                                                            ³±±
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
Static Function VldPutPsw1(cPswNew1)
Local lret := .F.
If Len(AllTrim(cPswNew1)) < 4
   	MyAviso(STR0030,STR0055 ,{"Ok"})//"Senha precisa ter no minimo 4 caracteres."
ElSe
	lret := .T.
EndIf
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |VldPutPsw2³ Autor ³ROberto Souza          ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que valida a digitacao de senha para a empresa.      ³±±
±±³          ³                                                            ³±±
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
Static Function VldPutPsw2(cPswNew1,cPswNew2)
Local lret := .F.
If  AllTrim(cPswNew2)==AllTrim(cPswNew1)
	If Len(AllTrim(cPswNew1)) < 4
    	MyAviso(STR0030,STR0055 ,{"Ok"})//"Senha precisa ter no minimo 4 caracteres."
	ElSe
		lret := .T.
	EndIf
Else
   	MyAviso(STR0030,STR0056 ,{"Ok"})//"Confirmacao difere da senha digitada."
EndIf

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |VldPutPsw2³ Autor ³ROberto Souza          ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de teste para inclusao de pedido de autizacao de     ³±±
±±³          ³ emissao de NF-e.                                           ³±±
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
Function SaldoEnt(cIdEnt,cURL,cCNPJ)
Local oWs    
Local lOk := .F.
Local cCpf := ""
Local cIe:= ""
Local cUf:= ""
Local nOpc:= 4 //Consultar

Local cFCNPJ  := " "
Local cFCPF  := " "
Local cFIE  := " "
Local cFUf  := " "
Local cFPedido   := "0000000555" 
Local dFDataPed:= cTod("01/06/09")
Local nFQtdePed:= 50
Local cParceiro := "MOORE"

oWS := WsSPEDAdm():New()
oWS:cUSERTOKEN           := "TOTVS"
oWS:cID_ENT              := cIdEnt 
oWS:_URL                 := AllTrim(cURL)+"/SPEDADM.apw"
oWS:cCNPJ                := cCnpj
oWS:cCPF                 := cCpf
oWS:cIE                  := cIe
oWS:cUF                  := cUf
oWS:nOPC                 := nOpc
oWS:cPartner             := cParceiro
oWS:oWSARQUIVO:cCNPJ     := cFCNPJ  
oWS:oWSARQUIVO:cCPF      := cFCPF  
oWS:oWSARQUIVO:cIE       := cFIE  
oWS:oWSARQUIVO:cUF       := cFUf  
oWS:oWSARQUIVO:cPEDIDO   := cFPedido    
oWS:oWSARQUIVO:dDATAPED  := dFDataPed
oWS:oWSARQUIVO:nQTDPED   := nFQtdePed
lOk := oWS:ADMEMISS()
If lOk 

	oRetorno := oWS:oWsADMEMISSResult    
	
	oRetorno:NQTDE
	oRetorno:NSALDO
	
	cMsg := STR0077+ Str(oRetorno:NQTDE)+CRLF	//"Total dos pedidos:"
	cMsg += CRLF
	cMsg += STR0078+Str(oRetorno:NSALDO)+CRLF	//"Saldo Atual: "
	
	MyAviso(STR0079,cMsg,{"Ok"},3)	//"Saldo diaponivel de NF-e: "
    Else
    	MyAviso(STR0030,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs Sped Manager"
    EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AvisCert ³ Autor ³Marcos Taranta         ³ Data ³06.01.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o certificado ira expirar em 30 dias ou menos.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: ID da entidade.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AvisCert(cIdEnt, cUrl)

Local oWS

If cIdEnt == Nil .Or. cUrl == Nil
	Return
EndIf

cUrl := AllTrim(cURL) + "/SPEDCFGNFE.apw"

oWS            := WSSPEDCfgNFe():New()
oWS:cUSERTOKEN := "TOTVS"
oWS:cID_ENT    := cIdEnt
oWS:_URL       := cUrl

oWS:CfgStatusCertificate()
If Len(oWS:oWSCFGSTATUSCERTIFICATERESULT:oWSDIGITALCERTIFICATE) > 0 .And. (oWS:oWSCFGSTATUSCERTIFICATERESULT:oWSDIGITALCERTIFICATE[1]:dVALIDTO - Date()) <= 30 .And. (oWS:oWSCFGSTATUSCERTIFICATERESULT:oWSDIGITALCERTIFICATE[1]:dVALIDTO - Date()) > 0
	MyAviso(STR0080, STR0081 + AllTrim(Str(oWS:oWSCFGSTATUSCERTIFICATERESULT:oWSDIGITALCERTIFICATE[1]:dVALIDTO - Date())) + STR0082, {"OK"}, 3)	//"Certificado digital expirando!"###"Faltam "###" dias para o certificado digital expirar!"
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |EntArq    |Autor  ³Fabio Margini          ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela para manipulação das entidades que existem no arquivo DBF³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function EntArq(oPanel,oApp,cCNPJ,cCPF,cInscr,cRazao,cReduz,cUf,cURL,oContrib, aXContrib,aCNPJs, aContrib)
Local oButton1
Local oButton2
Local oButton3
Local oButton4
Local oFont1 := TFont():New("MS Sans Serif",,018,,.T.,,,,,.F.,.F.)
Local oFont2 := TFont():New("MS Sans Serif",,016,,.T.,,,,,.F.,.F.)
Local oCnpj
Local oCpf
Local oInscr
Local oUf
Local oUrl       
Local oRazao
Local oReduz
Local oCadest
Local oDlg      
Local lInclui	:= .F.
Local cCnpjPic			:= ("@! " + Replicate("9",CNPJ_TAM))
Local cCpfPic			:= ("@! " + Replicate("9",CPF_TAM))  
Local cInscrPic		:= ("@!")
Local cUfPic			:= ("@! " + Replicate("A",UF_TAM))  
Local cUrlPic	  		:= ("@! " + Replicate("!",URLTSS_TAM))
Local cRazaoPic		:= ("@! " + Replicate("!",NRAZAO_TAM))
Local cReduzPic		:= ("@! " + Replicate("!",NREDZ_TAM))  

lGet	:=	IsUserAdv(oApp)

  DEFINE MSDIALOG oDlg TITLE STR0083 FROM 000, 000  TO 500, 500 OF oPanel	PIXEL 	//"Cadastro da entidade"

    @ 226, 008 BUTTON oButton1 PROMPT STR0084 SIZE 037, 012 OF oDlg PIXEL ACTION (ClearGet(@cCnpj,@cCpf,@cInscr,@cUf,@cRazao,@cReduz ,@cUrl,@lInclui),oDlg:Refresh() ) WHEN lGet	//"Incluir"
    @ 226, 070 BUTTON oButton2 PROMPT STR0085 SIZE 037, 012 OF oDlg PIXEL ACTION(ApagReg(oPanel,oApp,cCnpj,cCpf,cInscr,cUf,oContrib,axContrib),oDlg:End())  WHEN lGet	//"Excluir"
    @ 226, 137 BUTTON oButton3 PROMPT STR0086 SIZE 037, 012 OF oDlg PIXEL ACTION (IIF(GrvReg(oPanel,oApp,cCnpj,cCpf,cInscr,cUf,cRazao,cReduz ,cUrl,lInclui, oContrib,@aXContrib,aCNPJs,@aContrib),oDlg:End(),oDlg:Refresh())) WHEN lGet	//"Confirmar"
    @ 226, 202 BUTTON oButton4 PROMPT STR0087 SIZE 037, 012 OF oDlg PIXEL ACTION oDlg:End()		//"Cancelar"
 
    @ 008, 008 GROUP oCadest TO 213, 240 PROMPT STR0088 OF oDlg COLOR 8388608, 16777215 PIXEL	//"Informações da entidade"
 
    @ 018, 019 SAY   "CNPJ" SIZE 025, 007 OF oDlg FONT oFont1 COLORS 0, 16777215 PIXEL
    @ 045, 019 SAY   "CPF" SIZE 025, 007 OF oDlg FONT oFont1 COLORS 0, 16777215 PIXEL
    @ 071, 019 SAY   "IE" SIZE 025, 007 OF oDlg FONT oFont1 COLORS 0, 16777215 PIXEL
    @ 098, 019 SAY   "UF" SIZE 025, 007 OF oDlg FONT oFont1 COLORS 0, 16777215 PIXEL 
    @ 124, 019 SAY   STR0089 SIZE 025, 007 OF oDlg FONT oFont1 COLORS 0, 16777215 PIXEL  	//"RAZÃO SOCIAL"
    @ 151, 019 SAY   STR0090 SIZE 025, 007 OF oDlg FONT oFont1 COLORS 0, 16777215 PIXEL	//"NOME FANTASIA"
    @ 177, 019 SAY   "URL TSS" SIZE 025, 007 OF oDlg FONT oFont1 COLORS 0, 16777215 PIXEL
    
    @ 029, 019 MSGET oCnpj VAR cCnpj Picture cCnpjPic  SIZE 211, 010 OF oDlg  COLORS 0, 16777215 PIXEL WHEN (lInclui .And. Empty(cCpf)) .And. lGet
    @ 056, 019 MSGET oCpf VAR cCpf Picture cCpfPic    SIZE 211, 010 OF oDlg   COLORS 0, 16777215 PIXEL WHEN (lInclui .And. Empty(cCnpj)) .And. lGet
    @ 082, 019 MSGET oInscr VAR cInscr Picture cInscrPic  SIZE 211, 010 OF oDlg   COLORS 0, 16777215 PIXEL WHEN (lGet .And. lInclui)
    @ 109, 019 MSGET oUf VAR cUf  Picture cUfPic SIZE 211, 010 OF oDlg COLORS 0, 16777215 PIXEL WHEN (lGet .And. lInclui) Valid ValUf(cUf)
    @ 135, 019 MSGET oRazao VAR cRazao Picture cRazaoPic SIZE 211, 010 OF oDlg COLORS 0, 16777215 WHEN (lGet) PIXEL
    @ 162, 019 MSGET oReduz VAR cReduz Picture cReduzPic SIZE 211, 010 OF oDlg COLORS 0, 16777215 WHEN (lGet) PIXEL  
    @ 188, 019 MSGET oUrl VAR cUrl Picture  cUrlPic  SIZE 211, 010 OF oDlg  COLORS 0, 16777215 PIXEL WHEN lGet
    


  ACTIVATE MSDIALOG oDlg CENTERED 
  


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |ClearGet  |Autor  ³Fabio Margini          ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao limpa campos da tela para inclusão de nova entidade  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TSMCNPJINI(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Nome do Parametro de CNPJ no INI do Server         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ClearGet(cCnpj,cCpf,cInscr,cUf,cRazao,cReduz ,cUrl,lInclui)

cCnpj		:= Space(CNPJ_TAM)
cCpf		:= Space(CPF_TAM)
cInscr		:= Space(INSCR_TAM)
cUf			:= Space(UF_TAM)      
cRazao		:= Space(NRAZAO_TAM)      
cReduz		:= Space(NREDZ_TAM)     
cUrl		:= Space(URLTSS_TAM) 
lInclui 	:= .T.

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |ApagReg   |Autor  ³Fabio Margini          ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³FuncaoValida apaga entidade selecionada					  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ApagReg(oPanel,oApp,cCnpj,cCpf,cInscr,cUf,oContrib,axContrib,lMSG)
Local cChave      := IndKey(cCnpj,cCpf)
Local cArqInd  	:= ""
Local cDbf	        :=  NameDbf()
Local nPos			:=  oContrib:NAT
Local lUserAdv		:=	IsUserAdv(oApp)
Local lModo			:= IIF(lUserAdv,.F.,.T.)
Local cSeek			:= ""
Local lRet			:=	.T.
Local lContinua		:=	.T.

Default cUf   	    := ""     
Default lMSG   	    := .T.

If lMSG
	lContinua	:=	MyAviso(STR0102,STR0091,{STR0086,STR0087},3) ==1	//"Totvs SPED Manager"###"Confirma exclusão ?"###"Confirma"###"Cancela"
EndIf

If lContinua

If ExistDbf()
	
	dbUseArea( .T. ,Nil, cDbf, "TSS", lModo , lModo )
	cArqInd	:= CriaTrab(Nil, .F.)
	
	IndRegua("TSS",cArqInd,cChave)       // Uso do índice temporário minimiza possibilidade do arquivo ficar corrompido, uma vez que será usado somente em instruções específicas
	
	DbSelectArea("TSS")
	DbSetOrder(1)
	IF !Empty(cCnpj)
		cSeek := (cCnpj+cInscr+cUf)
	Else
		cSeek := (cCpf+cInscr+cUf)
	Endif
		
	IF DbSeek(cSeek)
		RecLock("TSS", .F. , .F.)
		dbDelete()
		pack           // Executar o pack para evitar que o arquivo cresça sem necessidade
		MsUnLock()
		If Len(aXContrib)  > 1
			Adel(aXContrib,nPos)     // ajusta Grid para novo tamanho após exclusão
			Asize(aXContrib,Len(aXContrib)-1)
		Elseif Len(aXContrib) == 1
			aXContrib[1][1] := Space(CNPJ_TAM)
			aXContrib[1][2] := Space(CPF_TAM)
			aXContrib[1][3] := Space(INSCR_TAM)
			aXContrib[1][4] := Space(NRAZAO_TAM)  
			aXContrib[1][5] := Space(NREDZ_TAM)     
			aXContrib[1][6] := Space(UF_TAM)
			aXContrib[1][7] := Space(URLTSS_TAM)
		Endif
	Else
		lRet	:=	.F.		
	Endif
	dbCloseArea() 
	FErase(cArqInd+OrdBagExt()) // apaga índice temporário
	
Endif

Endif

Return lRet  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    GrvReg  Autor ³Fabio Margini     ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao Grava/altera Entidade selecionada							.   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GrvReg(oPanel,oApp,cCnpj,cCpf,cInscr,cUf,cRazao,cReduz ,cUrl,lInclui, oContrib,aXContrib,aCNPJs,aContrib)            
Local lRet 		:= .F.
Local cChave    := IndKey(cCnpj,cCpf)
Local cArqInd  	:= ""
Local cDbf	    :=  NameDbf()
Local nPos		:= 0    
Local lFirst	:= .F.      
Local nx		:= 0
Local lUserAdv	:=	IsUserAdv(oApp)
Local lModo		:= IIF(lUserAdv,.F.,.T.)   
Local cSeek		:= ""    
Local lCnpj		:= .F.
Default cUf   	:= ""


IF !Empty(cCnpj)
	cSeek 	:= (cCnpj+cInscr+cUf)
	lCnpj	:= .T.
Else
	cSeek := (cCpf+cInscr+cUf)
Endif     

If MyAviso(STR0102,STR0093,{STR0086,STR0087},3) ==1	//"Totvs SPED Manager"###"Deseja gravar novos dados?"###"Confirma"###"Cancela"
	
	cUrl:= GetUrl(cUrl) // Tratamento para eliminar último caracter caso seja "/" 
	
	If lInclui
		
		
		If !ExistDbf()
			CriaDbf()
		Endif
		
		If Len(aXContrib) > 0
			If Len(aXContrib [1] ) > 0
				If Empty(aXContrib [1] [1]) .and. Empty(aXContrib [1] [2])  // se CPF e CNPJ estiver em branco, não existe registro
					lFirst := .T.
				Endif
			Endif
		Endif
		
		Do Case
			
			Case Empty(cCnpj)  .And. Empty(cCpf)
				Alert(STR0095)	//'Campo CNPJ / CPF em branco!'
			Case Empty(cInscr)
				Alert(STR0096)	//'Inscrição Estadual em branco!'
			Case Empty(cUf)
				Alert(STR0097)	//'Estado inválido'
			Case Empty(cUrl)
				Alert(STR0098)	//'Endereço TSS em branco!'
			OtherWise
			   
				dbUseArea( .T. ,Nil, cDbf, "TSS", lModo , lModo ) 
				cArqInd	:= CriaTrab(Nil, .F.)
				IndRegua("TSS",cArqInd,cChave)
				
				DbSelectArea("TSS")			
				IF !DbSeek(cSeek)   // Se não achou através da chave única inclui registro
					RecLock("TSS",.T.)
					TSS->CNPJ    		:= cCnpj
					TSS->CPF   			:= cCpf
					TSS->IE   				:= cInscr
					TSS->UF	    		:= cUf
					TSS->RAZAO		:= cRazao
					TSS->NREDUZ		:= cReduz
					TSS->URLTSS 	:= cUrl
					MsUnLock()
					nPos := Ascan(aCNPJs,{|x| x[1] == cCnpj }) // Só irá aparecer no Grid caso o CNPJ esteja vinculado ao usuário
					If nPos >  0
						If ! lFirst
							aAdd(aXContrib, {  cCnpj, cCpf , cInscr, cRazao , cReduz ,cUf, cUrl } )
							aAdd(aContrib,  {  cCnpj, cCpf , cInscr, cRazao , cReduz ,cUf ,cUrl } )
							oContrib:Refresh()
						Else                   					// Se for o primeiro acesso e não existir o DBF, aContrib já vem com um elemento vazio, bastando atualizá-lo
							aXContrib[1][1] := cCnpj
							aXContrib[1][2] := cCpf
							aXContrib[1][3] := cInscr
							aXContrib[1][4] := cRazao
							aXContrib[1][5] := cReduz
							aXContrib[1][6] := cUf
							aXContrib[1][7] := cUrl
							aAdd(aContrib, {  cCnpj, cCpf , cInscr, cRazao , cReduz ,cUf ,cUrl } )
							oContrib:Refresh()
						Endif
					Else
						Alert(STR0099)	//'Entidade incluída com sucesso, mas só aparecerá no Grid se o CNPJ estiver vinculada ao usuário.'
					Endif
					lRet := .T.
				Else
					IF lCnpj
						Alert(STR0100)		//'Já existe um registro cadastrado com o mesmo CNPJ, IE e UF. Gravação não realizada'
					Else
						Alert(STR0101)		//'Já existe um registro cadastrado com o mesmo CPF, IE e UF. Gravação não realizada'
					Endif		
				Endif
				dbCloseArea()
				FErase(cArqInd+OrdBagExt())
		EndCase
		
	Else
		If ExistDbf()
			
			dbUseArea( .T. ,Nil, cDbf, "TSS", lModo , lModo )
			cArqInd	:= CriaTrab(Nil, .F.)
			
			IndRegua("TSS",cArqInd,cChave)
			
			DbSelectArea("TSS")
			DbSetOrder(1)
			IF DbSeek(cSeek)
				RecLock("TSS",.F.)
				TSS->CNPJ    		:= cCnpj
				TSS->CPF   			:= cCpf
				TSS->IE   				:= cInscr
				TSS->UF	    		:= cUf
				TSS->RAZAO		:= cRazao
				TSS->NREDUZ		:= cReduz
				TSS->URLTSS 	:= cUrl
				MsUnLock()
				dbCloseArea()
				FErase(cArqInd+OrdBagExt())
				aXContrib[oContrib:nAt,1] := cCnpj
				aXContrib[oContrib:nAt,2] := cCpf
				aXContrib[oContrib:nAt,3] := cInscr
				aXContrib[oContrib:nAt,4] := cRazao
				aXContrib[oContrib:nAt,5] := cReduz
				aXContrib[oContrib:nAt,6] := cUf
				aXContrib[oContrib:nAt,7] := cUrl
				aContrib[oContrib:nAt][1] := cCnpj
				aContrib[oContrib:nAt][2] := cCpf
				aContrib[oContrib:nAt][3] := cInscr
				aContrib[oContrib:nAt][4] := cRazao
				aContrib[oContrib:nAt][5] := cReduz
				aContrib[oContrib:nAt][6] := cUf
				aContrib[oContrib:nAt][7] := cUrl
				oContrib:Refresh()
				lRet := .T.
			Else
				dbCloseArea()
				FErase(cArqInd+OrdBagExt())
			Endif
			
		Endif
		
	Endif
	
Endif



Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | ValUf    |Autor  ³Fabio Margini          ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³FuncaoValida UF digitada							          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValUf(cUf)

Local lRet		:= .F. 
Local nPos	:= 0
Local aUF	:= {}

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

nPos := Ascan(aUF,Alltrim(cUf))
							  	
If nPos > 0
	lRet := .T.
Endif	

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |ExistDbf  |Autor  ³Fabio Margini          ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³FuncaoValida existência do arquivo de Entidades			  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TSMCNPJINI(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Nome do Parametro de CNPJ no INI do Server         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ExistDbf()

Local lRet		:= File("TSMCAD.DBF") // Se existir o arquivo, então será carregado 

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |LoadDbf   |Autor  ³Fabio Margini          ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcaoque carrega entidades do DBF	                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function  LoadDbf()

Local aRetCad := {}        
Local nAux		:= 0 
Local cDbf	:=  NameDbf()


dbUseArea( .T.,,cDbf,"TSS",.T.,.T.)	
DbSelectArea("TSS")
dbGoTop() // Uso em Dbf sem restrição para DbGotop()

While !EOF()
	
	nAux++
	aAdd(aRetCad, {  "", "", "", "", "" ,"" , "" } )
	aRetCad  [nAux][1] := TSS->CNPJ
	aRetCad  [nAux][2] := TSS->CPF 
	aRetCad  [nAux][3] := TSS->IE   
	aRetCad  [nAux][4] := TSS->RAZAO   
	aRetCad  [nAux][5] := TSS->NREDUZ
	aRetCad  [nAux][6] := TSS->UF	 
	aRetCad  [nAux][7] := TSS->URLTSS 
	
	DbSkip()

End

DbCloseArea()

Return aRetCad                    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    CriaDbf  Autor ³Fabio Margini     ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que cria arquivo DBF							.   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CriaDbf()

Local cDbf	     :=  NameDbf()
Local aStru   

aStru := {	{"CNPJ",	"C",	CNPJ_TAM, 0}	,;
			{"CPF",		"C",	CPF_TAM,0}		,;
			{"IE",		"C",	INSCR_TAM,0}	,;
			{"UF",		"C",	UF_TAM,0} 		,;
			{"RAZAO",	"C",	NRAZAO_TAM ,0} 	,;
			{"NREDUZ",	"C",	NREDZ_TAM,0} 	,;
			{"URLTSS",	"C",	URLTSS_TAM,0} }

dbCreate(cDbf,aStru)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    IndKey  Autor ³Fabio Margini     ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que retorna a chave do índice temporário usado com o DBF³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ 	                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IndKey(cCnpj,cCpf)

Local cChave       

If !Empty(cCnpj)
	cChave := ("CNPJ+IE+UF")       
Else
	cChave := ("CPF+IE+UF")       
Endif

Return cChave       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    NameDbf  Autor ³Fabio Margini     ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Função que retorna o nome a ser usado pelo arquivo DBF	  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NameDbf()

Local cDbf	     := "TSMCAD" 

Return cDbf

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |RetContr  |Autor  ³Fabio Margini          ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao retorna somente a entidade que será usada. Exclusivo |±±
±±³          ³ para  múltiplos endereços URL                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : 								                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RetContr(aRetorno,cCNPJ,cCNPJEnt,cCPF,	cInscrE,cInscrM,cRazaoS,cFantas,cEndereco,cNumero,cComplemento,cBairro,cMunicipio,;
											cCodMun,cUF,cUFEnt,cCEP,cCEPCP,cCP,cDDD,cFone,cFax,cEMail,cNIRE,dDTRE,cNIT,cCOD_PAIS,cSUFRAMA,cUrl ,cTpInscr,nItem )
																			
Default nItem := 1

If Len(aRetorno)==1 // Se aRetorno só tiver um elemento, a variável nItem sempre será 1, independente do parâmetro passado
	nItem := 1
Else
	nMultItem	:= nItem
Endif         

If Len(aRetorno) > 0
	aAuxCont[1][1]		:= aRetorno[nItem][1]
	aAuxCont[1][2]		:= aRetorno[nItem][2]
	aAuxCont[1][3] 		:= aRetorno[nItem][3]
	aAuxCont[1][4]		:= aRetorno[nItem][4]
	aAuxCont[1][5]		:= aRetorno[nItem][5]
	aAuxCont[1][6]		:= aRetorno[nItem][6]
	aAuxCont[1][7]		:= aRetorno[nItem][7]
	aAuxCont[1][8]		:= aRetorno[nItem][8]
	aAuxCont[1][9]		:= aRetorno[nItem][9]
	aAuxCont[1][10] 	:= aRetorno[nItem][10]
	aAuxCont[1][11]		:= aRetorno[nItem][11]
	aAuxCont[1][12]		:= aRetorno[nItem][12]
	aAuxCont[1][13]		:= aRetorno[nItem][13]
	aAuxCont[1][14]		:= aRetorno[nItem][14]
	aAuxCont[1][15]		:= aRetorno[nItem][15]
	aAuxCont[1][16]		:= aRetorno[nItem][16]
	aAuxCont[1][17]		:= aRetorno[nItem][17]
	aAuxCont[1][18]		:= aRetorno[nItem][18]
	aAuxCont[1][19]		:= aRetorno[nItem][19]
	aAuxCont[1][20]		:= aRetorno[nItem][20]
	aAuxCont[1][21]		:= aRetorno[nItem][21]
	aAuxCont[1][22] 	:= aRetorno[nItem][22]
	aAuxCont[1][23] 	:= aRetorno[nItem][23]
	aAuxCont[1][24] 	:= aRetorno[nItem][24]
	aAuxCont[1][25] 	:= aRetorno[nItem][25]
	aAuxCont[1][26]		:= aRetorno[nItem][26]
Endif


If  ValType(cTpInscr) # Nil
	If  Empty( aRetorno[1][1])
		cTpInscr := 	STR0002
	Else
		cTpInscr := 	STR0001
	Endif
Endif		
		

cCNPJ 				:= aRetorno[nItem][1]
cCNPJEnt			:= aRetorno[nItem][1]
cCPF 				:= aRetorno[nItem][2]
cInscrE 			:= aRetorno[nItem][3]
cInscrM 			:= aRetorno[nItem][4]
cRazaoS 			:= aRetorno[nItem][5]
cFantas 			:= aRetorno[nItem][6]
cEndereco 			:= aRetorno[nItem][7]
cNumero 			:= aRetorno[nItem][8]
cComplemento 		:= aRetorno[nItem][9]
cBairro 			:= aRetorno[nItem][10]
cMunicipio 			:= aRetorno[nItem][11]
cCodMun 			:= aRetorno[nItem][12]
cUF 				:= aRetorno[nItem][13]
cUFEnt 				:= aRetorno[nItem][13]
cCEP 				:= aRetorno[nItem][14]
cCEPCP 				:= aRetorno[nItem][15]
cCP 				:= aRetorno[nItem][16]
cDDD 				:= aRetorno[nItem][17]
cFone				:= aRetorno[nItem][18]
cFax				:= aRetorno[nItem][19]
cEMail 				:= aRetorno[nItem][20]
cNIRE 				:= aRetorno[nItem][21]
dDTRE 				:= aRetorno[nItem][22]
cNIT 				:= aRetorno[nItem][23]
cCOD_PAIS			:= aRetorno[nItem][24]
cSUFRAMA 			:= aRetorno[nItem][25]
cUrl 				:= aRetorno[nItem][26]

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    TsmCanc  Autor ³Fabio Margini     ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao Retorna Array que será utilizado quando o botão ³±±
±±³          ³Cancelar for acionado nas situação em que a entidade não    ³±±
±±³			 ³possuir o cadastro no WebService	
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : 								         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Static Function TsmCanc(cCNPJEnt,cCPF,cInscrE,cRazaoS,cFantas,cUF,cUrl)

Local aRet := {}
Default	cCNPJEnt := Space(14)	
Default	cCPF	 := Space(11)	
Default	cInscrE	 := Space(20)	
Default	cRazaoS  := Space(250)	
Default	cFantas  := Space(250)
Default	cUF 	 := Space(02)
Default	cUrl   	 := Space(URLTSS_TAM)	



aRet	:=	{{cCNPJEnt,cCPF,cInscrE,Space(20),cRazaoS,cFantas,Space(250),Space(250),;
		Space(250),Space(250),Space(250),Space(250),cUF,Space(008),Space(008),Space(250),Space(002),;
		Space(008),Space(008),Space(250),Space(030),CToD("  /  /  "),Space(030),"1058",Space(250),cUrl}}

Return aRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    GetItTSM  Autor ³Fabio Margini     ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao Retorna Item selecionado no GRID					  ³±±
±±³          ³Cancelar for acionado nas situação em que a entidade não    ³±±
±±³			 ³possuir o cadastro no WebService	
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : 								         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GetItTSM(aRetorno,aContrib,nItem,lAchou)

Local nItemReal := 1
Local cCnpj		:= aContrib [nItem][1] // CNPJ selecionado no Grid
Local cCpf		:= aContrib [nItem][2] // CPF
Local cInscr	:= aContrib [nItem][3] // IE
Local cUF		:= aContrib [nItem][6] // UF
Local nx
Local cCnpjf	:= IIF(!Empty(cCnpj),cCnpj,cCpf)


For nx := 1 To Len(aRetorno)
	If Alltrim(aRetorno [nx][1]) == Alltrim(cCnpjf) .And. Alltrim(aRetorno [nx][3]) == Alltrim(cInscr) .And. Alltrim(aRetorno [nx][13]) == Alltrim(cUF) // Retorno do item selecionado no GRID
		nItemReal := nx
		lAchou	  := .T.	
	Endif	
Next nx



Return nItemReal

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    GrvWebDbf  Autor ³Fabio Margini     ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao Grava Dbf com base no WebService					  ³±±
±±³          ³															  ³±±
±±³			 ³
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : 								         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GrvWebDbf(oApp,oContrib,aXContrib,aContrib,cCnpj,cCpf,cInscr,cUf,cRazao,cReduz,cUrl)

Local cChave      := IndKey(cCnpj,cCpf)
Local cArqInd  	  := ""
Local cSeek			:=  ""    
Local cDbf	        :=  NameDbf() 
Local lUserAdv		:=	IsUserAdv(oApp)
Local lModo			:= IIF(lUserAdv,.F.,.T.)


If lUrlMultEmp .And. lUserAdv
	
	IF !Empty(cCnpj)
		cSeek := (aContrib[oContrib:nAt][1]+aContrib[oContrib:nAt][3]+aContrib[oContrib:nAt][6])
	Else
		cSeek := (aContrib[oContrib:nAt][2]+aContrib[oContrib:nAt][3]+aContrib[oContrib:nAt][6])
	Endif
	
	
	dbUseArea( .T. ,Nil, cDbf, "TSS", lModo , lModo )
	cArqInd	:= CriaTrab(Nil, .F.)
	
	IndRegua("TSS",cArqInd,cChave)
	
	DbSelectArea("TSS")
	DbSetOrder(1)
	IF DbSeek(cSeek)
		RecLock("TSS",.F.)
		TSS->CNPJ    		:= cCnpj
		TSS->CPF   			:= cCpf
		TSS->IE   			:= cInscr
		TSS->UF	    		:= cUf
		TSS->RAZAO		    := cRazao
		TSS->NREDUZ			:= cReduz
		TSS->URLTSS 		:= cUrl
		MsUnLock()
		
		aXContrib[oContrib:nAt,1] := cCnpj
		aXContrib[oContrib:nAt,2] := cCpf
		aXContrib[oContrib:nAt,3] := cInscr
		aXContrib[oContrib:nAt,4] := cRazao
		aXContrib[oContrib:nAt,5] := cReduz
		aXContrib[oContrib:nAt,6] := cUf
		aXContrib[oContrib:nAt,7] := cUrl
		aContrib[oContrib:nAt][1] := cCnpj
		aContrib[oContrib:nAt][2] := cCpf
		aContrib[oContrib:nAt][3] := cInscr
		aContrib[oContrib:nAt][4] := cRazao
		aContrib[oContrib:nAt][5] := cReduz
		aContrib[oContrib:nAt][6] := cUf
		aContrib[oContrib:nAt][7] := cUrl
		oContrib:Refresh()
	Endif
	
	dbCloseArea()
	FErase(cArqInd+OrdBagExt())
	
Endif

Return Nil 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    GetUrl  Autor ³Fabio Margini     ³ Data ³26/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao trata caracter "\"	do endereço TSS					  ³±±
±±³          ³															  ³±±
±±³			 ³
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : 								         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ FNC  ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GetUrl(cUrl) 

Local nTamUrl := Len(Alltrim(cUrl))
Local cString := substr(cUrl,nTamUrl,nTamUrl)

If cString = "/"
	cUrl:= Stuff(cUrl,nTamUrl,nTamUrl,"")
Endif


Return cUrl


Static Function EnabDesabObj(lHabCad,lSemInf,oApp,oBtExcluir,oInclCont,oSalvar,oCancelar,oTrocCont,cIdEnt,cCNPJEnt,cRazaoS)
If !IsUserAdv(oApp)
	oBtExcluir:Disable()
	If !lHabCad
		If !lSemInf
			oInclCont:Disable()
			oSalvar:Disable()
			oCancelar:Disable()
		Else
			oInclCont:Enable()
			oSalvar:Enable()
			oCancelar:Enable()
		EndIf
		
	Else
		If !lSemInf
			oInclCont:Disable()
		ElseIf lSemInf
			//oTrocCont:Disable()
		Else
			oTrocCont:Enable()
		EndIf
	EndIf
Else
	oBtExcluir:Enable()
EndIf
oApp:SetCenterMessage("ID: "+cIdEnt+" -- CNPJ: "+cCNPJEnt+" -- "+STR0059+cRazaoS)
Return