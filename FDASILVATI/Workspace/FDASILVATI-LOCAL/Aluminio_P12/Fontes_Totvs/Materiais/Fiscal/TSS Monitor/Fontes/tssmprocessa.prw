#INCLUDE "PROTHEUS.CH"  
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"      
#INCLUDE "FILEIO.CH" 
#INCLUDE "TSSMPROCESSA.CH"

Function TSSMProcessa(oPanel,oApp,cURL,dDtBase)  
Local 	oWizard
Local	cTxt1	:=	STR0055	//"Atenção"
Local	cTxt2	:=	STR0056	//"Siga atentamente os passos deste assistente para a correta validacao da entidade e de infra-estrutura do servidor, em seguida, as informacoes gerencias serao apresentadas."
Local	cTexto	:=	""
Local	oPn1, oPn2, oPnSay, oPnGet, oURL, oBold, oVldURL, oLnMsg, oPnMemo, oMemo, oNormal, oPnContrib, oContrib, oLnMsg2, oPnForm, oScroll, oLnMsg3, oLnMsg4, oPn3, oPnSay2, oPnMemo1, oMemo2
Local	oTpInscr,oCNPJ,oCPF,oInscrE,oInscrM,oRazaoS,oFantas,oEndereco,oNumero,oComplemento,oBairro,oMunicipio,oCodMun,oUF,oCEP,oCP,oCEPCP,oDDD,oFone,oFax,oEMail,oNIRE,oDTRE,oNIT,oSUFRAMA, oImg
Local	oPnButt,oRefresh,oImg1,oScroll2,oPnForm2,oPnMenu0,oPn4,oTpPesq,oLocaliz1, oVar1, oVar2, oVar3, oVar4, oVar5, oVar6, oVar7, oVar8, oVar9, oVar10, oVar11,oPnMenu2,oImg3,oPnMenu3
Local	oPn5,oTpPesqNFe,oLocaliz2,oImg4,oPnNFEsLote,oNFEsLote,oLote,oRes13,oRes11,oGrafico,oHelp,oLogoIni,oBmp,oSlvURL,oUsarURL,oFonVld,oImgA,oImgB,oImgC,oPn6, oVldEnt
Local   oOk			:= LoadBitmap( GetResources(), "ENABLE" )
Local   oNo     	:= LoadBitmap( GetResources(), "DISABLE" )
Local   oOkM		:= LoadBitmap( GetResources(), "LBOK" )
Local   oNoM    	:= LoadBitmap( GetResources(), "LBNO" )
Local	cMemo		:=	"" 
Local	bValConex	:=	{||}
Local	aXContrib	:=	{{"","","","",""}}
Local	aTpInscr	:=	{"1-CNPJ","2-CPF"}
Local	aLotes		:=	{{oNo,"","","","","","","","","","","","","","","","","","","","",""}}
Local	cTpInscr	:=	Space(1)
Local	cCNPJ		:=	Space(14)
Local	cCPF		:=	Space(11)
Local	cInscrE		:=	Space(20)
Local	cInscrM		:=	Space(20)
Local	cRazaoS		:=	Space(250)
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
Local 	nLinAlt		:= 	17
Local 	nTop 		:= 	0
Local 	nTop2 		:= 	0
Local	bContr		:= 	{||}
Local	brefrCmps	:=	{||}
Local	lOkConn		:=	.F.
Local	bVldConn	:=	{||}
Local	aContrib	:=	{}
Local	bStatusSEF	:=	{||}
Local	cIdEnt		:=	""
Local	cStTSSSEF	:=	""+CRLF
Local	aParConfig	:=	{"","","","","","","","","","","","","","","",""}
Local	cLocaliz1	:=	Space(200)
Local	cLocaliz2	:=	Space(200)
Local	aTpPesq		:=	{STR0001,STR0002,STR0003}	//"1-Nr. Lote"||"2-Nr. NF-e"||"3-Todo Grid"
Local	cTpPesq		:=	STR0003	//"3-Todo Grid"
Local	aTpPesqNFe	:=	{STR0004,STR0005,STR0006}	//"1-Nr. NF-e"||"2-Nr. Protocolo"||"3-Todo Grid"
Local	cTpPesqNFe	:=	STR0006	//"3-Todo Grid"
Local	cVar1 		:=	""
Local	cVar2 		:=	""
Local	cVar3 		:=	""
Local	cVar4 		:=	""
Local	cVar5 		:=	""
Local	cVar6 		:=	""
Local	cVar7 		:=	""
Local	cVar8 		:=	""
Local	cVar9 		:=	""
Local	cVar10 		:=	""
Local	cVar11 		:=	""
Local	bRefresh	:=	{||MsgRun(STR0007,STR0008,{||cLocaliz1 := Space(200),cLocaliz2 := Space(200),TSSMFunLtRet(cIdEnt,cURL, @aLotes,dDtBase),oLote:SetArray(aLotes),oLote:nAt:=1,oLote:Refresh(),Eval(bRetNFEsLote),Eval(bLoteChange),oLote:SetFocus(),oLote:Refresh()})}	//"Atualizando Lots X NF-e(s)","Aguarde..."
Local	bRetNFEsLote:=	{||MsgRun(STR0009+aLotes[oLote:nAt,2]+")...",STR0008,{||TSSMFunNFEsRet(cIdEnt,cURL,aLotes[oLote:nAt,2],@aNFEsLote),oNFEsLote:SetArray(aNFEsLote),oNFEsLote:nAt:=1,oNFEsLote:Refresh()})}	//"Selecionando NF-e(s) do Lote (","Aguarde..."
Local	aNFEsLote 	:=	{{oNo,"","","","","","","","","","","","","","","","","","","","",""}}
Local	bPesqLote	:=	{|| MsgRun(STR0010,STR0008,{|| oLote:nAt:=PesqGrid(1,aLotes,cLocaliz1,oLote:nAt,cTpPesq),oLote:Refresh(),Eval(bRetNFEsLote),Eval(bLoteChange),oLote:SetFocus(),oLote:Refresh()})}	//"Selecionando registro...","Aguarde..."
Local	bPesqNFe	:=	{|| MsgRun(STR0010,STR0008,{|| oNFEsLote:nAt:=PesqGrid(2,aNFEsLote,cLocaliz2,oNFEsLote:nAt,cTpPesqNFe),oNFEsLote:Refresh()})}	//"Selecionando registro...","Aguarde..."
Local	bLoteChange	:=	{||}
Local	bGrafico	:=	{|| MsgRun(STR0057,STR0010,{||TSSMGrafico(oPanel,oApp,cURL,cIdEnt,nTSSMTimer,dDtBase)})}	//"Processando indicadores para exibicao do grafico..."
Local	bAcessMN	:=	{||}
Local	bSlvURL		:=	{||}
Local	bUsarURL	:=	{||}
Local	nTSSMTimer	:=	Val(AllTrim(GetSrvProfString("TSSMTimerGrafico","30000")))                                                                             
Local	cTSSMTimer	:=	""
Local	cTmpCfgGrf	:=	""
Local	cTxt		:=	STR0058	//"Este aplicativo tem por finalidade possibilitar o monitoramento do servidor TSS atraves de alguns indicadores detalhados e/ou graficos com atualizacoes automaticas e pre-configuradas."
Local	oVldConex
Local	oAlert		:=	LoadBitmap( GetResources(), "icone_alert" )
Local	aVldConex	:=	{{oAlert,STR0059}}	//"Efetuar validacao da conexao com o TSS..."
Local	aVldEnt		:=	{}
Local	cAviso		:=	""
Local	cAviso2		:=	""
                          
cTSSMTimer	:=	AllTrim(Transform("@E 999,999,999",Str(nTSSMTimer/1000)))
If nTSSMTimer<10000
	cTSSMTimer	:=	AllTrim(Transform("@E 999,999,999",Str(nTSSMTimer/1000)))
	cTmpCfgGrf	+=	STR0060+Iif(nTSSMTimer<1000,STR0061,cTSSMTimer+STR0062)	//"ALERTA - O valor mínimo para este tempo é 10 segundos, portanto não será considerado a quantidade informada nas configurações deste tempo no sistema, "||"valor inferior a 1 segundo."||" segundos."
	nTSSMTimer	:=	Iif(nTSSMTimer<10000,10000,nTSSMTimer)
Else
	cTmpCfgGrf	+=	STR0062+cTSSMTimer+STR0063	//"O valor mínimo para este tempo é 10 segundos, porém está sendo considerado ("||"), devido as configuções efetuadas no sistema."
EndIf                                                                                           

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

bVldConn	:=	{|| lOkConn:=TSSONLine(cURL,@cMemo),;
				aContrib:=Iif(lOkConn,TSSMEntBcC(cURL),{}),;
				Iif(lOKConn.And.Len(acontrib)>0,aAddVld(@aVldConex,1,AllTrim(Str(Len(acontrib)))),;
					Iif(lOKConn.And.Len(acontrib)==0,aAddVld(@aVldConex,2),;
					aAddVld(@aVldConex,3,cMemo))),ovldConex:SetArray(aVldConex),ovldConex:nAt:=Len(aVldConex),ovldConex:SetFocus(),ovldConex:Refresh()}
					


bValConex	:=	{||MsgRun(STR0064,STR0065,bVldConn)}	//"Estabelecendo conexão com o servidor TSS."||"Aguarde..."

bRefrCmps	:=	{||oTpInscr:Refresh(),oCNPJ:Refresh(),oCPF:Refresh(),oInscrE:Refresh(),oInscrM:Refresh(),oRazaoS:Refresh(),oFantas:Refresh(),oEndereco:Refresh(),oNumero:Refresh(),oComplemento:Refresh(),;
	oBairro:Refresh(),oMunicipio:Refresh(),oCodMun:Refresh(),oUF:Refresh(),oCEP:Refresh(),oCP:Refresh(),oCEPCP:Refresh(),oDDD:Refresh(),oFone:Refresh(),oFax:Refresh(),oEMail:Refresh(),;
	oNIRE:Refresh(),oDTRE:Refresh(),oNIT:Refresh(),oSUFRAMA:Refresh()}

bContr := {|| Iif(Len(aContrib)>0,;
	(cTpInscr:=Iif(Empty(aContrib[oContrib:nAt,1]),"2-CPF","1-CNPJ"),;
	cCNPJ := aContrib[oContrib:nAt,1],;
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
	Eval(bRefrCmps)),.F.)}
	
bStatusSEF	:= {||MsgRun(STR0066,STR0065,;	//"Analisando status da entidade..."||"Aguarde..."
	{||aVldEnt:={},cIdEnt:=TSSMFAdmID(cURL,cCNPJ,cCPF,cInscrE,cUF,@cStTSSSEF),aAddVld(@aVldEnt,3,cStTSSSEF),;
	aAddVld(@aVldEnt,3,TSSMFStSEFAZ(cURL,cIdEnt)),;
	TSSCFG(cURL,cIdEnt,@cAviso,@cAviso2),aAddVld(@aVldEnt,3,cAviso),aAddVld(@aVldEnt,3,cAviso2),;
	aAddVld(@aVldEnt,3,cTmpCfgGrf),ovldEnt:SetArray(aVldEnt),ovldEnt:setFocus(),ovldEnt:Refresh()}),.T.}
/*
bLoteChange	:=	{||,;
	cVarAux1:=aLotes[oLote:nAt,8]+" - "+aLotes[oLote:nAt,9],;
	cVarAux2:=aLotes[oLote:nAt,10]+" - "+aLotes[oLote:nAt,11],;
	cVar1:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos:=0,nSegundos+=TSSMFConvSeg(cVar1,0),oVar1:Refresh(),;
	cVarAux1:=cVarAux2,;
	cVarAux2:=aLotes[oLote:nAt,12]+" - "+aLotes[oLote:nAt,13],;
	cVar2:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos+=TSSMFConvSeg(cVar2,0),oVar2:Refresh(),;
	cVarAux1:=cVarAux2,;
	cVarAux2:=aLotes[oLote:nAt,14]+" - "+aLotes[oLote:nAt,15],;
	cVar3:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos+=TSSMFConvSeg(cVar3,0),oVar3:Refresh(),;	
	cVarAux1:=cVarAux2,;
	cVarAux2:=aLotes[oLote:nAt,16]+" - "+aLotes[oLote:nAt,17],;
	cVar4:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos+=TSSMFConvSeg(cVar4,0),oVar4:Refresh(),;		
	cVarAux1:=cVarAux2,;
	cVarAux2:=aLotes[oLote:nAt,18]+" - "+aLotes[oLote:nAt,19],;
	cVar5:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos+=TSSMFConvSeg(cVar5,0),oVar5:Refresh(),;
	cVarAux1:=cVarAux2,;
	cVarAux2:=aLotes[oLote:nAt,20]+" - "+aLotes[oLote:nAt,21],;
	cVar6:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos+=TSSMFConvSeg(cVar6,0),oVar6:Refresh(),;
	cVar7:=TSSMFConvSeg("",,,nSegundos),oVar7:Refresh()}

bAcessMN	:=	{||nTop:=0,TSSMFunLtRet(cIdEnt,cURL, @aLotes,dDtBase),oLote:SetArray(aLotes),oLote:nAt:=1,;
	cVarAux1:=aLotes[oLote:nAt,8]+" - "+aLotes[oLote:nAt,9],;
	cVarAux2:=aLotes[oLote:nAt,10]+" - "+aLotes[oLote:nAt,11],;
	cVar1:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos:=0,nSegundos+=TSSMFConvSeg(cVar1,0),oVar1:Refresh(),;
	cVarAux1:=cVarAux2,;
	cVarAux2:=aLotes[oLote:nAt,12]+" - "+aLotes[oLote:nAt,13],;
	cVar2:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos+=TSSMFConvSeg(cVar2,0),oVar2:Refresh(),;
	cVarAux1:=cVarAux2,;
	cVarAux2:=aLotes[oLote:nAt,14]+" - "+aLotes[oLote:nAt,15],;
	cVar3:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos+=TSSMFConvSeg(cVar3,0),oVar3:Refresh(),;	
	cVarAux1:=cVarAux2,;
	cVarAux2:=aLotes[oLote:nAt,16]+" - "+aLotes[oLote:nAt,17],;
	cVar4:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos+=TSSMFConvSeg(cVar4,0),oVar4:Refresh(),;		
	cVarAux1:=cVarAux2,;
	cVarAux2:=aLotes[oLote:nAt,18]+" - "+aLotes[oLote:nAt,19],;
	cVar5:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos+=TSSMFConvSeg(cVar5,0),oVar5:Refresh(),;
	cVarAux1:=cVarAux2,;
	cVarAux2:=aLotes[oLote:nAt,20]+" - "+aLotes[oLote:nAt,21],;
	cVar6:=TSSMFunTmp(cVarAux1,cVarAux2),nSegundos+=TSSMFConvSeg(cVar6,0),oVar6:Refresh(),;
	cVar7:=TSSMFConvSeg("",,,nSegundos),oVar7:Refresh(),;
	oLote:SetFocus(),oLote:Refresh(),.T.}

*/

bLoteChange	:=	{||,;
	cVar1:=TSSMFConvSeg("",,,aLotes[oLote:nAt,25]/aLotes[oLote:nAt,23]),oVar1:Refresh(),;
	cVar3:=TSSMFConvSeg("",,,aLotes[oLote:nAt,26]/aLotes[oLote:nAt,23]),oVar3:Refresh(),;
	cVar5:=TSSMFConvSeg("",,,aLotes[oLote:nAt,24]/aLotes[oLote:nAt,23]),oVar5:Refresh(),;
	cVar7:=TSSMFConvSeg("",,,(aLotes[oLote:nAt,24]+aLotes[oLote:nAt,25]+aLotes[oLote:nAt,26])/aLotes[oLote:nAt,23]),oVar7:Refresh()}

bAcessMN	:=	{||nTop:=0,TSSMFunLtRet(cIdEnt,cURL, @aLotes,dDtBase),oLote:SetArray(aLotes),oLote:nAt:=1,;
	cVar1:=TSSMFConvSeg("",,,aLotes[oLote:nAt,25]/aLotes[oLote:nAt,23]),oVar1:Refresh(),;
	cVar3:=TSSMFConvSeg("",,,aLotes[oLote:nAt,26]/aLotes[oLote:nAt,23]),oVar3:Refresh(),;
	cVar5:=TSSMFConvSeg("",,,aLotes[oLote:nAt,24]/aLotes[oLote:nAt,23]),oVar5:Refresh(),;
	cVar7:=TSSMFConvSeg("",,,(aLotes[oLote:nAt,24]+aLotes[oLote:nAt,25]+aLotes[oLote:nAt,26])/aLotes[oLote:nAt,23]),oVar7:Refresh(),;
	oLote:SetFocus(),oLote:Refresh(),.T.}
	
bSlvURL		:=	{||TSSMSlvURL(cUrl)}
bUsarURL	:=	{||TSSMUsarURL()}

DEFINE FONT oBold NAME "Arial" SIZE 0, -14 BOLD
DEFINE FONT oNormal NAME "Arial" SIZE 0, -14
DEFINE FONT oRes13 NAME "Arial" SIZE 0, -13 //BOLD
DEFINE FONT oRes11 NAME "Arial" SIZE 0, -11 //BOLD
DEFINE FONT oFonVld NAME "Arial" SIZE 0, -15

oApp:SetFolderTitle(STR0067)	//"Aplicativo destinado ao monitoramento do Totvs SPED Service."
oWizard:= FwSmallWizard():New(oPanel,"T S S M - Totvs SPED Service Monitor",cTxt,cTexto,{|| ovldConex:SetFocus(),ovldConex:Refresh(),.T.},{|| oApp:SetPanel(1),.T.},{|| .T.},.T.)

@ 000, 000 MSPANEL oLogoIni OF oWizard:oMPanel[1] SIZE 000,800
oLogoIni:Align := CONTROL_ALIGN_ALLCLIENT

//oBmp	:=	TBitmap():New(000,000,200,400,"img_inicial", "img_inicial.jpg",.T.,oLogoIni)
//oBmp:Align := CONTROL_ALIGN_TOP

oWizard:NewPanel(cTxt1,cTxt2,{|| .T.},{|| Iif(lOkConn,(aXContrib:=TSSMEntAdC(aContrib),oContrib:SetArray(aXContrib),oContrib:refresh(),Eval(bContr),oContrib:SetFocus(),oContrib:Refresh(),oPnForm:Refresh(),.T.),(TSSMFunAvs("TSSMonitor","Antes de avancar, e necessario efetuar a validacao da URL informada.",{"Ok"},3,"Validacao da conecxao deve ser efetuada..."),.F.))}, {|| .T.}, {|| .T.},)

@ 000, 000 MSPANEL oPn1 SIZE 000,017 OF oWizard:oMPanel[2]
oPn1:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnSay OF oPn1 SIZE 000,017
oPnSay:Align := CONTROL_ALIGN_ALLCLIENT
@ 000,000 SAY STR0068  SIZE 270,015 PIXEL OF oPnSay COLOR CLR_BLUE FONT oBold	//"Informe a URL do servidor Totvs SPED Service(TSS)"

@ 000, 000 MSPANEL oPn2 OF oWizard:oMPanel[2] SIZE 000,017
oPn2:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn2 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000,000 MSGET oURL VAR cURL SIZE 270,015 PIXEL OF oPnGet
oURL:Align := CONTROL_ALIGN_ALLCLIENT
oURL:setCSS( STYLE_FORM )

oUsarURL	:= TButton():New( 000, 000, STR0069, oPnGet,bUsarURL,60,17,,,,,,,,,,)	//"Histórico URL"
oUsarURL:Align := CONTROL_ALIGN_RIGHT
oUsarURL:SETCSS( STYLE_BTN_COMFIRM )

oSlvURL	:= TButton():New( 000, 000, STR0070, oPnGet,bSlvURL,60,17,,,,,,,,,,)	//"Salvar URL"
oSlvURL:Align := CONTROL_ALIGN_RIGHT
oSlvURL:SETCSS( STYLE_BTN_COMFIRM )

oVldURL	:= TButton():New( 000, 000, STR0071, oPnGet,bValConex,60,17,,,,,,,,,,)	//"Validar URL"
oVldURL:Align := CONTROL_ALIGN_RIGHT
oVldURL:SETCSS( STYLE_BTN_COMFIRM )

@ 000,000 BITMAP oLnMsg RESOURCE "line.png" SIZE 000,5 OF oWizard:oMPanel[2] PIXEL NO BORDER
oLnMsg:lStretch := .T.
oLnMsg:Align := CONTROL_ALIGN_TOP

@ 000, 000 MSPANEL oPnMemo OF oWizard:oMPanel[2] SIZE 000,000
oPnMemo:Align := CONTROL_ALIGN_ALLCLIENT
ovldConex := TwBrowse():New(000,000,000,000,,,,oPnMemo,,,,,,,/*oFonVld*/,,,,,.F.,,.T.,,.F.,,)
ovldConex:SetArray(aVldConex)     
ovldConex:AddColumn(TCColumn():New(OemToAnsi("")			,{||aVldConex[ovldConex:nAt,1]}	,,,,'LEFT',015,.t.,.F.,,,,.F.,))
ovldConex:AddColumn(TCColumn():New(OemtoAnsi(STR0072)	,{||aVldConex[ovldConex:nAt,2]}	,,,,'LEFT',300,.F.,.F.,,,,.F.,))	//"Mensagem"
ovldConex:bLDbLClick := {||TSSMFunAvs("TSSMonitor",aVldConex[ovldConex:nAt,2],{"Ok"},3,STR0073)}	//"Verifique o detalhe da validacao..."
ovldConex:Align := CONTROL_ALIGN_ALLCLIENT
ovldConex:Refresh()

oWizard:NewPanel(cTxt1,cTxt2,{|| .T.},bStatusSEF, {|| .T.}, {|| .T.},)

@ 000, 000 MSPANEL oPnContrib OF oWizard:oMPanel[3] SIZE 000,080
oPnContrib:Align := CONTROL_ALIGN_TOP
oContrib := TwBrowse():New(000,000,000,000,,,,oPnContrib,,,,,,,,,,,,.F.,,.T.,,.F.,,)
oContrib:SetArray(aXContrib)     
oContrib:AddColumn(TCColumn():New(OemToAnsi("CNPJ")	,{|| aXContrib[oContrib:nAt,1] },,,,'LEFT',050,.F.,.F.,,,,.F.,))
oContrib:AddColumn(TCColumn():New(OemtoAnsi("CPF")		,{|| aXContrib[oContrib:nAt,2] },,,,'LEFT',050,.F.,.F.,,,,.F.,))
oContrib:AddColumn(TCColumn():New(OemtoAnsi("IE")      ,{|| aXContrib[oContrib:nAt,3] },,,,'LEFT',050,.F.,.F.,,,,.F.,))
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0074)	,{|| aXContrib[oContrib:nAt,4] },,,,'LEFT',150,.F.,.F.,,,,.F.,))	//"Razão Social"
oContrib:AddColumn(TCColumn():New(OemtoAnsi(STR0075)	,{|| aXContrib[oContrib:nAt,5] },,,,'LEFT',150,.F.,.F.,,,,.F.,)) // "Nome Fantasia"
oContrib:bChange := bContr
oContrib:Align := CONTROL_ALIGN_ALLCLIENT
oContrib:Refresh()

@ 000,000 BITMAP oLnMsg2 RESOURCE "line.png" SIZE 000,5 OF oWizard:oMPanel[3] PIXEL NO BORDER
oLnMsg2:lStretch := .T.
oLnMsg2:Align := CONTROL_ALIGN_TOP

oScroll := TScrollArea():New( oWizard:oMPanel[3], 000, 000, 000, 000)
oScroll:Align := CONTROL_ALIGN_ALLCLIENT

@ 000, 000 MSPANEL oPnForm SIZE 000,000 OF oScroll
oPnForm:Align := CONTROL_ALIGN_TOP

oScroll:SetFrame( oPnForm )

// "Tipo Inscrição"
@ nTop+4,000 SAY STR0076 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Tipo Inscrição"
@ nTop	,055 MSPANEL oPn0 OF oPnForm SIZE 040,015
	@ 000,000 COMBOBOX oTpInscr VAR cTpInscr ITEMS aTpInscr SIZE 040,015 OF oPn0 PIXEL WHEN .F.
	oTpInscr:Align := CONTROL_ALIGN_LEFT
@ nTop	,100 MSGET oCNPJ VAR cCNPJ SIZE 070,015 PICTURE "@R 99.999.999/9999-99" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
@ nTop	,175 MSGET oCPF VAR cCPF SIZE 070,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103)  WHEN .F.
nTop += nLinAlt

// "Inscrição Estadual"
@ nTop+4,000 SAY STR0077 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Inscrição Estadual"
@ nTop	,055 MSGET oInscrE VAR cInscrE SIZE 070,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "Inscrição Municipal"
@ nTop+4,000 SAY STR0078 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Inscrição Municipal"
@ nTop	,055 MSGET oInscrM VAR cInscrM SIZE 70,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "Razão Social"
@ nTop+4,000 SAY STR0079 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Razão Social"
@ nTop	,055 MSGET oRazaoS VAR cRazaoS SIZE 250,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt 

// "Nome Fantasia"
@ nTop+4,000 SAY STR0080 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Nome Fantasia"
@ nTop	,055 MSGET oFantas VAR cFantas SIZE 250,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "Endereço"
@ nTop+4,000 SAY STR0081 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Endereço"
@ nTop	,055 MSGET oEndereco VAR cEndereco SIZE 250,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.

// "Numero"
@ nTop+4,280 SAY STR0082 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"NÚmero"
@ nTop	,335 MSGET oNumero VAR cNumero SIZE 40,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "Complemento"
@ nTop+4,000 SAY STR0083 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Complemento"
@ nTop	,055 MSGET oComplemento VAR cComplemento SIZE 100,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "Bairro"
@ nTop+4,000 SAY STR0084 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Bairro"
@ nTop	,055 MSGET oBairro VAR cBairro SIZE 100,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "Municipio"
@ nTop+4,000 SAY STR0085 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Municipio"
@ nTop	,055 MSGET oMunicipio VAR cMunicipio SIZE 100,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.

// "Código"
@ nTop+4,130 SAY STR0086 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Código"
@ nTop	,185 MSGET oCodMun VAR cCodMun SIZE 50,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.

// "UF"
@ nTop+4,230 SAY "UF" SIZE 030,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)
@ nTop,265 MSPANEL oPn1 OF oPnForm SIZE 040,015
	@ 000,030 COMBOBOX oUF VAR cUF ITEMS aUF SIZE 40,015 OF oPn1 PIXEL COLOR RGB(103, 103, 103) WHEN .F.
	oUF:Align := CONTROL_ALIGN_LEFT
nTop += nLinAlt

// "CEP"
@ nTop+4,000 SAY "CEP" SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)
@ nTop	,055 MSGET oCEP VAR cCEP SIZE 50,015 PICTURE "@R 99999-999" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "Caixa Postal"
@ nTop+4,000 SAY STR0087 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Caixa Postal"
@ nTop	,055 MSGET oCP VAR cCP SIZE 100,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.

//"CEP CP"
@ nTop+4,130 SAY "CEP CP" SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)
@ nTop	,185 MSGET oCEPCP VAR cCEPCP SIZE 50,015 PICTURE "@R 99999-999" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "DDD"
@ nTop+4,000 SAY "DDD" SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)
@ nTop	,055 MSGET oDDD VAR cDDD SIZE 30,015 PICTURE "@R 999" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.

// Fone
@ nTop+4,085 SAY STR0088 SIZE 020,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Fone"
@ nTop	,110 MSGET oFone VAR cFone SIZE 50,015 PICTURE "@R 99999999" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.

//FAX
@ nTop+4,160 SAY "Fax" SIZE 020,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)
@ nTop	,185 MSGET oFax VAR cFax SIZE 50,015 PICTURE "@R 99999999" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "E-Mail"
@ nTop+4,000 SAY "E-Mail" SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)
@ nTop	,055 MSGET oEMail VAR cEMail SIZE 250,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "Nr. Reg. Junta Coml"
@ nTop+4,000 SAY STR0089 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Nr. Reg. Junta Coml"
@ nTop	,055 MSGET oNIRE VAR cNIRE SIZE 50,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.

// "Data Registro"
@ nTop+4,105 SAY STR0090 SIZE 040,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Data Registro"
@ nTop	,150 MSGET oDTRE VAR dDTRE SIZE 50,015 PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

//NIT
@ nTop+4,000 SAY STR0091 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Nr. inscr. Trab (NIT)"
@ nTop	,055 MSGET oNIT VAR cNIT SIZE 50,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

// "Cód. SUFRAMA"
@ nTop+4,000 SAY STR0092 SIZE 050,010 PIXEL RIGHT OF oPnForm COLOR RGB(103, 103, 103)	//"Cód. SUFRAMA"
@ nTop	,055 MSGET oSUFRAMA VAR cSUFRAMA SIZE 50,015 PICTURE "@!" PIXEL OF oPnForm COLOR RGB(103, 103, 103) WHEN .F.
nTop += nLinAlt

oPnForm:ReadClientCoors()
oPnForm:nHeight := nTop*2

oWizard:NewPanel(cTxt1,cTxt2,{|| .T.},bAcessMN, {|| .T.}, {|| .T.},)

@ 000, 000 MSPANEL oPn3 SIZE 000,013 OF oWizard:oMPanel[4]
oPn3:Align := CONTROL_ALIGN_TOP

@ 000,000 BITMAP oImgA RESOURCE "entidade_select.jpg" SIZE 305,15 OF oPn3 PIXEL NO BORDER
oImgA:Align := CONTROL_ALIGN_LEFT
@ 000,000 BITMAP oImgB RESOURCE "seq_entidade_select.jpg" SIZE 000,15 OF oPn3 PIXEL NO BORDER
oImgB:Align := CONTROL_ALIGN_ALLCLIENT
oImgB:lStretch := .T.
@ 000,000 BITMAP oImgC RESOURCE "direita_entidade_select.jpg" SIZE 025,015 OF oPn3 PIXEL NO BORDER
oImgC:Align := CONTROL_ALIGN_RIGHT

@ 003,010 SAY Transform(cCNPJ,"@R 99.999.999/9999-99")+" - "+cRazaoS  SIZE 270,012 PIXEL OF oPn3 COLOR RGB(38, 65, 98) FONT oBold

@ 000, 000 MSPANEL oPn6 SIZE 000,010 OF oWizard:oMPanel[4]
oPn6:Align := CONTROL_ALIGN_TOP

@ 000, 000 MSPANEL oPnMemo1 OF oWizard:oMPanel[4] SIZE 000,000
oPnMemo1:Align := CONTROL_ALIGN_ALLCLIENT
ovldEnt := TwBrowse():New(000,000,000,000,,,,oPnMemo1,,,,,,,/*oFonVld*/,,,,,.F.,,.T.,,.F.,,)
ovldEnt:SetArray(aVldEnt)     
ovldEnt:AddColumn(TCColumn():New(OemToAnsi("")			,{||aVldEnt[ovldEnt:nAt,1]}	,,,,'LEFT',015,.t.,.F.,,,,.F.,))
ovldEnt:AddColumn(TCColumn():New(OemtoAnsi(STR0072)	,{||aVldEnt[ovldEnt:nAt,2]}	,,,,'LEFT',300,.F.,.F.,,,,.F.,))	//"Mensagem"
ovldEnt:bLDbLClick := {||TSSMFunAvs("TSSMonitor",aVldEnt[ovldEnt:nAt,2],{"Ok"},3,STR0073)}	//"Verifique o detalhe da validacao..."
ovldEnt:Align := CONTROL_ALIGN_ALLCLIENT
ovldEnt:Refresh()

oWizard:NewPanel(cTxt1,cTxt2,{|| .T.},{||.T.}, {||.t.}, {|| .T.},)

@ 000, 000 MSPANEL oPnButt OF oWizard:oMPanel[5] SIZE 000,017
oPnButt:Align := CONTROL_ALIGN_TOP
oRefresh	:= TButton():New( 000, 000, "Refresh", oPnButt,bRefresh,60,17,,,,,,,,,,)
oRefresh:Align := CONTROL_ALIGN_LEFT
oRefresh:SETCSS( STYLE_BTN_COMFIRM ) 
oGrafico	:= TButton():New( 000, 000, STR0093, oPnButt,bGrafico,60,17,,,,,,,,,,)	//"Analisar Grafico"
oGrafico:Align := CONTROL_ALIGN_LEFT
oGrafico:SETCSS( STYLE_BTN_COMFIRM )

@ 000,000 BITMAP oImg1 RESOURCE "line.png" SIZE 000,5 OF oWizard:oMPanel[5] PIXEL NO BORDER
oImg1:lStretch := .T.
oImg1:Align := CONTROL_ALIGN_TOP

oScroll2 := TScrollArea():New( oWizard:oMPanel[5], 000, 000, 000, 000)
oScroll2:Align := CONTROL_ALIGN_ALLCLIENT
		
@ 000, 000 MSPANEL oPnForm2 SIZE 000,000 OF oScroll2
oPnForm2:Align := CONTROL_ALIGN_TOP
		
oScroll2:SetFrame( oPnForm2 )

@ 000, 000 MSPANEL oPnMenu0 OF oPnForm2 SIZE 000,nLinAlt
oPnMenu0:Align := CONTROL_ALIGN_TOP
@ 003,000 SAY STR0074 SIZE 070,13 PIXEL OF oPnMenu0 COLOR RGB(103, 103, 103) FONT oBold	//"Lotes Transmitidos"
nTop2 += nLinAlt

@ 000, 000 MSPANEL oPnMenu1 OF oPnForm2 SIZE 000,nLinAlt
oPnMenu1:Align := CONTROL_ALIGN_TOP
@ 003,010 SAY STR0095 SIZE 040,13 PIXEL OF oPnMenu1 COLOR RGB(103, 103, 103) //FONT oBold	//"Pesquisar por"
@ 000,045 MSPANEL oPn4 OF oPnMenu1 SIZE 060,015
@ 000,000 COMBOBOX oTpPesq VAR cTpPesq ITEMS aTpPesq SIZE 060,015 OF oPn4 PIXEL
oTpPesq:Align := CONTROL_ALIGN_LEFT
oTpPesq:SETCSS(STYLE_COMBOBOX)
@ 000,105 MSGET oLocaliz1 VAR cLocaliz1 SIZE 365,13 PICTURE "@!" PIXEL OF oPnMenu1 COLOR RGB(103, 103, 103) VALID Eval(bPesqLote,cLocaliz1)
oLocaliz1:setCSS( STYLE_FORM )
nTop2 += nLinAlt
		
@ 000,000 BITMAP oImg2 RESOURCE "line.png" SIZE 000,5 OF oPnForm2 PIXEL NO BORDER
oImg2:lStretch := .T.
oImg2:Align := CONTROL_ALIGN_TOP
nTop2+=5

@ 000, 000 MSPANEL oPnLote OF oPnForm2 SIZE 000,058
oPnLote:Align := CONTROL_ALIGN_TOP
oLote := TwBrowse():New(000,000,000,000,,,,oPnLote,,,,,,,,,,,,.F.,,.T.,,.F.,,)
oLote:SetArray(aLotes)
oLote:nAt:=1
oLote:AddColumn(TCColumn():New(OemToAnsi("")			,{|| aLotes[oLote:nAt,1] }	,,,,'LEFT',0005,.T.,.F.,,,,.T.,)) // "Nome"
oLote:AddColumn(TCColumn():New(OemToAnsi(STR0014)		,{|| aLotes[oLote:nAt,2] }	,,,,'LEFT',0020,.F.,.F.,,,,.T.,)) // "Nome"
oLote:AddColumn(TCColumn():New(OemToAnsi(STR0015)		,{|| aLotes[oLote:nAt,3] }	,,,,'LEFT',0050,.F.,.F.,,,,.T.,)) // "Nome"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0016)      ,{|| aLotes[oLote:nAt,4] }	,,,,'LEFT',0050,.F.,.F.,,,,.F.,)) 	// "ID"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0017)      ,{|| aLotes[oLote:nAt,5] }	,,,,'LEFT',0050,.F.,.F.,,,,.F.,)) 	// "ID"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0018)      ,{|| aLotes[oLote:nAt,6] }	,,,,'LEFT',0150,.F.,.F.,,,,.F.,)) 	// "ID"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0053)		,{|| aLotes[oLote:nAt,7] }	,,,,'LEFT',0050,.F.,.F.,,,,.F.,)) 	// "ID"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0050)      ,{|| aLotes[oLote:nAt,8] }	,,,,'LEFT',0050,.F.,.F.,,,,.F.,)) 	// "ID"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0051)      ,{|| aLotes[oLote:nAt,9] }	,,,,'LEFT',0050,.F.,.F.,,,,.F.,)) 	// "ID"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0019)     	,{|| aLotes[oLote:nAt,10]}	,,,,'LEFT',0050,.F.,.F.,,,,.F.,))	 	// "Ambiente"	
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0020) 	 	,{|| aLotes[oLote:nAt,11]}	,,,,'LEFT',0050,.F.,.F.,,,,.F.,))	 	// "Modalidade"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0021) 		,{|| aLotes[oLote:nAt,12]}	,,,,'LEFT',0050,.F.,.F.,,,,.F.,)) 	// "Protocolo"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0022)		,{|| aLotes[oLote:nAt,13]}	,,,,'LEFT',0050,.F.,.F.,,,,.F.,)) // "Recomendação"
oLote:AddColumn(TCColumn():New(OemToAnsi(STR0023)		,{|| aLotes[oLote:nAt,14]}	,,,,'LEFT',0050,.F.,.F.,,,,.T.,)) // "Nome"
oLote:AddColumn(TCColumn():New(OemToAnsi(STR0024)		,{|| aLotes[oLote:nAt,15]}	,,,,'LEFT',0050,.F.,.F.,,,,.T.,)) // "Nome"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0025)      ,{|| aLotes[oLote:nAt,16]}	,,,,'LEFT',0050,.F.,.F.,,,,.F.,)) 	// "ID"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0026)      ,{|| aLotes[oLote:nAt,17]}	,,,,'LEFT',0050,.F.,.F.,,,,.F.,))	 	// "Ambiente"	
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0027)     	,{|| aLotes[oLote:nAt,18]}	,,,,'LEFT',0050,.F.,.F.,,,,.F.,))	 	// "Modalidade"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0028) 		,{|| aLotes[oLote:nAt,19]}	,,,,'LEFT',0050,.F.,.F.,,,,.F.,)) 	// "Protocolo"
oLote:AddColumn(TCColumn():New(OemtoAnsi(STR0029)		,{|| aLotes[oLote:nAt,20]}	,,,,'LEFT',0050,.F.,.F.,,,,.F.,)) // "Recomendação"
oLote:AddColumn(TCColumn():New(OemToAnsi(STR0030)		,{|| aLotes[oLote:nAt,21]}	,,,,'LEFT',0050,.F.,.F.,,,,.T.,)) // "Nome"
oLote:AddColumn(TCColumn():New(OemToAnsi(STR0031)		,{|| aLotes[oLote:nAt,22]}	,,,,'LEFT',2000,.F.,.F.,,,,.T.,)) // "Nome"
oLote:bLDbLClick :=  bRetNFEsLote
oLote:bChange := bLoteChange
oLote:Align := CONTROL_ALIGN_ALLCLIENT
nTop2+=058

@ 000, 000 MSPANEL oPnResumo OF oPnForm2 SIZE 120,045
oPnResumo:Align := CONTROL_ALIGN_TOP
@ 005,000 SAY STR0096 SIZE 180,13 PIXEL OF oPnResumo COLOR RGB(103, 103, 103) FONT oBold	//"Tempo medio gasto na comunicacao"

@ 018,010 SAY STR0097 SIZE 130,13 PIXEL OF oPnResumo COLOR CLR_RED //FONT oBoldR	//"Pelo TSS"
@ 025,009 MSGET oVar1 VAR cVar1 SIZE 70,13 PICTURE "@!" PIXEL OF oPnResumo COLOR RGB(103, 103, 103) WHEN .F.
oVar1:setCSS( STYLE_FORM )
//@ 040,010 SAY "Tempo que o TSS levou para transmitir o lote" SIZE 130,13 PIXEL OF oPnResumo COLOR CLR_RED //FONT oBoldR
//@ 047,009 MSGET oVar2 VAR cVar2 SIZE 70,13 PICTURE "@!" PIXEL OF oPnResumo COLOR RGB(103, 103, 103)  WHEN .F.
//oVar2:setCSS( STYLE_FORM )
                                                                                                            
@ 018,140 SAY STR0098 SIZE 130,13 PIXEL OF oPnResumo COLOR CLR_RED //FONT oBoldR	//"Pela SEFAZ"
@ 025,139 MSGET oVar3 VAR cVar3 SIZE 70,13 PICTURE "@!" PIXEL OF oPnResumo COLOR RGB(103, 103, 103)  WHEN .F.
oVar3:setCSS( STYLE_FORM )
//@ 040,135 SAY "Tempo que a SEFAZ levou para processar o lote" SIZE 130,13 PIXEL OF oPnResumo COLOR CLR_RED //FONT oBoldR
//@ 047,134 MSGET oVar4 VAR cVar4 SIZE 70,13 PICTURE "@!" PIXEL OF oPnResumo COLOR RGB(103, 103, 103)  WHEN .F.
//oVar4:setCSS( STYLE_FORM )

@ 018,273 SAY STR0099 SIZE 130,13 PIXEL OF oPnResumo COLOR CLR_RED //FONT oBoldR	//"Pelo cliente (ERP)"
@ 025,272 MSGET oVar5 VAR cVar5 SIZE 70,13 PICTURE "@!" PIXEL OF oPnResumo COLOR RGB(103, 103, 103)  WHEN .F.
oVar5:setCSS( STYLE_FORM )
//@ 040,273 SAY "Tempo que o ERP levou para solicitar o lote" SIZE 130,13 PIXEL OF oPnResumo COLOR CLR_RED //FONT oBoldR
//@ 047,272 MSGET oVar6 VAR cVar6 SIZE 70,13 PICTURE "@!" PIXEL OF oPnResumo COLOR RGB(103, 103, 103)  WHEN .F.
//oVar6:setCSS( STYLE_FORM )

@ 018,400 SAY STR0100 SIZE 130,13 PIXEL OF oPnResumo COLOR CLR_BLUE //FONT oBoldR	//"Tempo total"
@ 025,399 MSGET oVar7 VAR cVar7 SIZE 70,13 PICTURE "@!" PIXEL OF oPnResumo COLOR RGB(103, 103, 103)  WHEN .F.
oVar7:setCSS( STYLE_FORM )

nTop2 += 045
		
@ 000,000 BITMAP oImg3 RESOURCE "line.png" SIZE 000,5 OF oPnForm2 PIXEL NO BORDER
oImg3:lStretch := .T.
oImg3:Align := CONTROL_ALIGN_TOP
nTop2+=5

@ 000, 000 MSPANEL oPnMenu2 OF oPnForm2 SIZE 120,nLinAlt
oPnMenu2:Align := CONTROL_ALIGN_TOP
@ 003,000 SAY STR0101 SIZE 120,13 PIXEL OF oPnMenu2 COLOR RGB(103, 103, 103) FONT oBold
nTop2 += nLinAlt
		
@ 000, 000 MSPANEL oPnMenu3 OF oPnForm2 SIZE 000,nLinAlt
oPnMenu3:Align := CONTROL_ALIGN_TOP
@ 003,010 SAY STR0095 SIZE 040,13 PIXEL OF oPnMenu3 COLOR RGB(103, 103, 103) //FONT oBold	//"Pesquisar por"
@ 000,045 MSPANEL oPn5 OF oPnMenu3 SIZE 060,015
@ 000,000 COMBOBOX oTpPesqNFe VAR cTpPesqNFe ITEMS aTpPesqNFe SIZE 060,015 OF oPn5 PIXEL
oTpPesqNFe:Align := CONTROL_ALIGN_LEFT
oTpPesqNFe:SETCSS(STYLE_COMBOBOX)
@ 000,105 MSGET oLocaliz2 VAR cLocaliz2 SIZE 365,13 PICTURE "@!" PIXEL OF oPnMenu3 COLOR RGB(103, 103, 103) VALID Eval(bPesqNFe,cLocaliz2)
oLocaliz2:setCSS( STYLE_FORM )
nTop2 += nLinAlt
		
@ 000,000 BITMAP oImg4 RESOURCE "line.png" SIZE 000,5 OF oPnForm2 PIXEL NO BORDER
oImg4:lStretch := .T.
oImg4:Align := CONTROL_ALIGN_TOP
nTop2+=5
		
@ 000, 000 MSPANEL oPnNFEsLote OF oPnForm2 SIZE 000,058
oPnNFEsLote:Align := CONTROL_ALIGN_TOP
oNFEsLote := TwBrowse():New(000,000,000,000,,,,oPnNFEsLote,,,,,,,,,,,,.F.,,.T.,,.F.,,)
oNFEsLote:SetArray(aNFEsLote)
oNFEsLote:nAt:=1
oNFEsLote:AddColumn(TCColumn():New(OemToAnsi("")			,{|| aNFEsLote[oNFEsLote:nAt,1] }	,,,,'LEFT',005,.T.,.F.,,,,.T.,)) // "Nome"
oNFEsLote:AddColumn(TCColumn():New(OemToAnsi(STR0033)		,{|| aNFEsLote[oNFEsLote:nAt,2] }	,,,,'LEFT',020,.F.,.F.,,,,.T.,)) // "Nome"
oNFEsLote:AddColumn(TCColumn():New(OemToAnsi(STR0034)		,{|| aNFEsLote[oNFEsLote:nAt,3] }	,,,,'LEFT',050,.F.,.F.,,,,.T.,)) // "Nome"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0035)      ,{|| aNFEsLote[oNFEsLote:nAt,4] }	,,,,'LEFT',050,.F.,.F.,,,,.F.,)) 	// "ID"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0036)      ,{|| aNFEsLote[oNFEsLote:nAt,5] }	,,,,'LEFT',050,.F.,.F.,,,,.F.,)) 	// "ID"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0037)      ,{|| aNFEsLote[oNFEsLote:nAt,6] }	,,,,'LEFT',150,.F.,.F.,,,,.F.,)) 	// "ID"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0054)      ,{|| aNFEsLote[oNFEsLote:nAt,7] }	,,,,'LEFT',050,.F.,.F.,,,,.F.,)) 	// "ID"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0048)      ,{|| aNFEsLote[oNFEsLote:nAt,8] }	,,,,'LEFT',050,.F.,.F.,,,,.F.,)) 	// "ID"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0049)      ,{|| aNFEsLote[oNFEsLote:nAt,9] }	,,,,'LEFT',050,.F.,.F.,,,,.F.,)) 	// "ID"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0052)		,{|| aNFEsLote[oNFEsLote:nAt,10]}	,,,,'LEFT',100,.F.,.F.,,,,.F.,)) 	// "ID"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0019)    	,{|| aNFEsLote[oNFEsLote:nAt,11]}	,,,,'LEFT',050,.F.,.F.,,,,.F.,))	 	// "Ambiente"	
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0020)     	,{|| aNFEsLote[oNFEsLote:nAt,12]}	,,,,'LEFT',050,.F.,.F.,,,,.F.,))	 	// "Modalidade"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0021)	 	,{|| aNFEsLote[oNFEsLote:nAt,13]}	,,,,'LEFT',050,.F.,.F.,,,,.F.,)) 	// "Protocolo"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0022)		,{|| aNFEsLote[oNFEsLote:nAt,14]}	,,,,'LEFT',050,.F.,.F.,,,,.F.,)) // "Recomendação"
oNFEsLote:AddColumn(TCColumn():New(OemToAnsi(STR0023)		,{|| aNFEsLote[oNFEsLote:nAt,15]}	,,,,'LEFT',050,.F.,.F.,,,,.T.,)) // "Nome"
oNFEsLote:AddColumn(TCColumn():New(OemToAnsi(STR0024)		,{|| aNFEsLote[oNFEsLote:nAt,16]}	,,,,'LEFT',050,.F.,.F.,,,,.T.,)) // "Nome"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0025)      ,{|| aNFEsLote[oNFEsLote:nAt,17]}	,,,,'LEFT',050,.F.,.F.,,,,.F.,)) 	// "ID"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0026)      ,{|| aNFEsLote[oNFEsLote:nAt,18]}	,,,,'LEFT',050,.F.,.F.,,,,.F.,))	 	// "Ambiente"	
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0027)     	,{|| aNFEsLote[oNFEsLote:nAt,19]}	,,,,'LEFT',050,.F.,.F.,,,,.F.,))	 	// "Modalidade"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0028)	 	,{|| aNFEsLote[oNFEsLote:nAt,20]}	,,,,'LEFT',050,.F.,.F.,,,,.F.,)) 	// "Protocolo"
oNFEsLote:AddColumn(TCColumn():New(OemtoAnsi(STR0029)		,{|| aNFEsLote[oNFEsLote:nAt,21]}	,,,,'LEFT',050,.F.,.F.,,,,.F.,)) // "Recomendação"
oNFEsLote:AddColumn(TCColumn():New(OemToAnsi(STR0030)		,{|| aNFEsLote[oNFEsLote:nAt,22]}	,,,,'LEFT',050,.F.,.F.,,,,.T.,)) // "Nome"
oNFEsLote:Align := CONTROL_ALIGN_ALLCLIENT
nTop2+=058

oPnForm2:ReadClientCoors()
oPnForm2:nHeight := nTop2*2

oWizard:Activate()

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
±±³Fun‡…o    ³TSSMEntBcC³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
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
Static Function TSSMEntBcC(cURL)
Local	oWSContr
Local	lRet		:=	.T.
Local	nI			:=	0
Local	aContrib	:=	{}

cURL		:=	AllTrim(cURL)+"/TSSMonitor.apw"

oWSContr		   		:=	WSTSSMONITOR():New()
oWSContr:cUSERTOKEN 	:= 	"TOTVS"
oWSContr:cAUTORIZACAO	:=	"TOTVSGETEMPRESASAUTORIZATION01082009"
oWSContr:_URL			:=	cURL

lRet					:=	oWSContr:GetEmpresas()
	
If lRet
	oContrib			:=	oWSContr:oWSGETEMPRESASRESULT
	For nI := 1 To Len(oContrib:oWSTSSMEntidade)
		aAdd(aContrib,{})
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cCNPJ)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cCPF)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cIE)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cIM)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cNOME)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cFANTASIA)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cENDERECO)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cNUM)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cCOMPL)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cBAIRRO)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cMUN)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cCOD_MUN)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cUF)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cCEP)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cCEP_CP)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cCP)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cDDD)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cFONE)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cFAX)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cEMAIL)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cNIRE)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:dDTRE)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cNIT)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cCOD_PAIS)
		aAdd(aTail(aContrib), oContrib:oWSTSSMEntidade[nI]:cSUFRAMA)	
	Next
EndIf
Return (aContrib)

Static Function PesqGrid(nTp,aPesq,cString,nPosAtual,cTpPesq)
Local	nPos	:=	0
Local	nX		:=	1

If !Empty(cString)

	cString	:=	AllTrim(cString)
	
	For nX := 1 To Len(aPesq)
		If "1"$cTpPesq .And. cString==AllTrim(aPesq[nX,2])
			nPos := nX
			Exit
		ElseIf "3"$cTpPesq
			If aScan(aPesq[nX],{|aX| If(ValType(aX)=="C",cString$AllTrim(aX),)},2)>0
				nPos := nX
				Exit
			EndIf
		ElseIf "2"$cTpPesq
			If nTp==1 .And. cString$AllTrim(aPesq[nX,21])
				nPos := nX
				Exit
			ElseIf nTp==2 .And. cString$AllTrim(aPesq[nX,4])
				nPos := nX
				Exit
			EndIf
		EndIf
	
	Next nX
	
	If nPos==0
		TSSMFunAvs("TSSMonitor",STR0047,{"Ok"},3,STR0046)
	EndIf
EndIf
nPos	:=	Iif(nPos==0,nPosAtual,nPos)	
Return (nPos)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSSMEntAdC³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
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
*/	
Static Function TSSMEntAdC(aContrib)
Local	nI			:=	0
Local	aXContrib	:=	{}

For nI := 1 To Len (aContrib)
	aAdd(aXContrib, {aContrib[nI,1],aContrib[nI,2],aContrib[nI,3],aContrib[nI,5],aContrib[nI,6]})
Next nI
Return(aXContrib)

Function aAddVld(aArray,nTp,cStr)
Local	oAlert		:=	LoadBitmap( GetResources(), "icone_alert" )
Local	oErro		:=	LoadBitmap( GetResources(), "icone_failure" )
Local	oOk			:=	LoadBitmap( GetResources(), "icone_ok")

If nTp==0
	aArray	:=	{{oAlert,STR0102}}	//"Efetuar validacao da conexao com o TSS..."
ElseIf nTp==1
	aAdd(aArray,{oOk,STR0103+cStr+STR0104})	//"Conexão com o TSS estabelecida com sucesso, "||" entidade(s) foi(foram) localizada(s) neste servidor."
ElseIf nTp==2
	aAdd(aArray,{oAlert,STR0105})	//"Conexão com o TSS foi validada com sucesso, porém nenhuma entidade foi localizada neste servidor."
ElseIf nTp==3
	aAdd(aArray,{IIf(SubStr(cStr,1,4)=="ERRO",oErro,IIf(SubStr(cStr,1,4)=="ALER",oAlert,oOk)),cStr})
EndIf

Return