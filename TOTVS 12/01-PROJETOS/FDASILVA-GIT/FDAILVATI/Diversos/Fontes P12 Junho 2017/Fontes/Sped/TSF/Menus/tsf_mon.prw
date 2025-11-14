#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSF_MON   ³ Autor ³Liber De esteban       ³ Data ³08.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao do assistente de configuracao da conexao entre o TSF ³±±
±±³          ³ e o TSS.                                                   ³±±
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
Function TSF_MON(oPanel,oApp,cIdEnt,cCNPJEnt,cRazaoS)
Local oWizDisp, oPnForm1, oPnForm2, oTpOper, oDest, oImpSel, oDispLeg, oPnDisp, oMemo
Local oPn1Grd01, oPn1Grd02, oPn1Grd03, oPn1Grd04, oPn03, oPn1, oImg2
Local cMensagem	:= ""
Local cTipOper  := "", cDestino   := "", cImpSel 	:= "", cDispLeg  := ""
Local cTipOpeAnt:= "", cDestinAnt := "", cImpSelAnt := "", cDisLegAnt:= ""
Local aTipOper  := {"Selecione...", "I - Importação", "E - Exportação"}
Local aDest		:= {"Selecione...", "1 - TOTVS SPED Service", "2 - Protheus"}
Local aDispLeg  := {"Selecione...", "1 - SPED Fiscal (EFD)","2 - Sintegra"}
Local aImpSel 	:= {"Selecione...", "1 - Importar NFE", "2 - Importar TXT para o TSS"}
Local oOPLOG
Local cFileLog	:= ""

Local nLinAlt	:= 15, nTop	:= 0, nCol1Desc := 0, nCol2Desc := 0, nCol1Cmps := 0, nCol2Cmps := 0 //Variaveis utilizada para posicionamento dos objetos na tela
Local oImg1
Local dDataIni  := cToD("  /  /  "), dDataFim := cToD("  /  /  ")
Local cMask   	:= "Arquivos de Texto(*.txt) |*.txt|"
Local cFileLoad	:= ""
Local cEmpPar	:= "  ",cFilPar	:= Space(12)

//Variaveis da tela de Importacao para Protheus
Local oPnProtheu  //Painel Importacao Protheus
Local oArqInPrt, oBtnEmp, oBtDir1, oEmp, oFil, oLoadPRT

//Variaveis Importacao de NFE
Local oPnImpNFE   //Painel Importacao NFE
Local oDtIniNFE, oDtFimNFE, oNFE

//Variaveis Importacao para o TSS
Local oPnImpTSS   //Painel Importacao para o TSS
Local oArqInTSS, oBtDir2, oLoadTSS

//Variaveis SPED Fiscal (EFD)
Local oPnExpEFD   //Painel Exportacao EFD
Local oDtIniEFD, oDtFimEFD, oArqSaida, oPerfil, oIndAtiv, oFinal, oLayout, oRESULT
Local cFileUsr	:= Space(35), cPerfPar := "", cIndPar := "", cFinalPar := "", cLayPar := ""
Local aPerfil	:= {"A - Perfil A", "B - Perfil B"}
Local aIndAtiv	:= {"0 - Industrial ou equiparado", "1 - Outros"}
Local aFinal	:= {"0 - Arquivo Normal", "1 - Arquivo Substituto"}
Local aLayout	:= {"1 - Ato Cotepe 09/2008", "2 - Ato Cotepe 19/2008", "3 - Ato Cotepe 30/2008"}

//Variaveis SINTEGRA
Local oPnExpSint  //Painel Exportacao Sintegra
Local oDtIniSint, oDtFimSint, oLayIN, oFinalid, oNatOper, oFileIN, oTipNot, oGerNFP, oGerInv, oGer60ID, oGer60R, oGer61R, oContato,  oSintegra
Local cLayIN  	:= Space(1), cFinalid:= Space(1), cNatOper := Space(1), cFileIN := Space(35), cTipNot := Space(01), cGerNFP := Space(1)
Local cGerInv 	:= Space(1), cGer60ID:= Space(1), cGer60R  := Space(1), cGer61R := Space(01), cContato:= Space(28)
Local aDadSin 	:= {}
Local aNaoSim 	:= {"1 - Nao", "2 - Sim"}
Local aProcUF 	:= {"1 - Somente a UF","2 - Exceto a UF"}
Local cDesLay1	:= "Estr.conforme Conv.ICMS 57/95,na versão estabelecida pelo Conv.ICMS 31/99"
Local cDesLay2	:= "Estr.conforme Conv.ICMS 57/95,na versão estabelecida pelo Conv.ICMS 69/02"
Local cDesLay3	:= "Estr.conforme Conv.ICMS 57/95,com as alter.promovida pelo Conv.ICMS 76/03"
Local aLayIN  	:= {"1 - "+cDesLay1, "2 - "+cDesLay2,"3 - "+cDesLay3}
Local aFinalid	:= {"1 - Normal", "2 - Retif. Total do Arq.", "3 - Retif. Adit. do Arq.","4 - Desfazimento"}
Local aNatOper	:= {"1 - Interestaduais somente oper. sujeitas ao regime de ST","2 - Interestaduais(Oper. com ou sem ST) ","3 - Totalidade das oper. do Informante"}
Local aTipNot 	:= {"1 - Entrada", "2 - Saída", "3 - Ambas"}

Local cArqThread:= ""
Local cMsgPnl1:= ""

Default cIdEnt  := "000000"
Default cCNPJEnt:= "00000000000000"
Default cRazaoS := "ZZZZZZZZZZZZZZ"

//If VerSrvTotvs(.T.,cIdEnt)	           	
	//Cria pasta no server para downloads do FTP
	If !ExistDir("FTP\SINTEGRA\")
		Makedir("FTP\SINTEGRA\")
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Folder "Dispositivo" - Passo 01 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lOnlyPt //Habilitado somente Importacao do arquivo TXT para o Protheus
		cMsgPnl1 := "Esta interface permite a importação de escriturações (no layout TSF) para o Protheus. Clique em <Avançar> para prosseguir."
	else
		cMsgPnl1 := "Esta interface permite o envio de escriturações (no layout TSF), possibilitando a gravação destes dados no DataBase do TSS ou num ambiente do Protheus."+CHR(13)+CHR(10)
		cMsgPnl1 += "Pode-se também importar a base do TSS da NFE para a base do TSF para ser utilizado na geração do arquivo magnético." 
	endif
	
	oApp:SetFolderTitle("Dispositivo legal Totvs SPED Fiscal")                             
	oWizDisp:= FwSmallWizard():New(oPanel, "Passo 01 - Início", cMsgPnl1, , {|| VldPasso01(cTipOper,cDestino,cDispLeg,cImpSel)}, {|| oApp:SetPanel(1),.T.}, {|| .T.},.T.)
	oWizDisp:oFinish:bAction := {||oApp:SetPanel(1)}
	
	if !lOnlyPt
		
		@ 000, 000 MSPANEL oPnForm1 SIZE 1200,300 OF oWizDisp:oMPanel[1]
		
		//Combo 1 "Tipo de Operação: "
		@ nTop, 000 MSPANEL oPn1Grd01                               SIZE 200,015           		OF oPnForm1 //COLOR CLR_RED, CLR_RED
		@ nTop+4,000 SAY "Tipo de Operação:"                       	SIZE 060,010 PIXEL RIGHT 	OF oPn1Grd01 COLOR RGB(103, 103, 103)
		@ nTop, 060 COMBOBOX oTpOper   VAR cTipOper ITEMS aTipOper  SIZE 080,015             	OF oPn1Grd01 PIXEL ON CHANGE ChgBox01(cTipOper,oPn1Grd02,oPn1Grd03,oPn1Grd04,@oDest,@cDestino,@oDispLeg,@cDispLeg,@oImpSel,@cImpSel)
		oTpOper:SETCSS(STYLE_COMBOBOX)
		
		
		//Combo 2 "Importar para: "
		@ nTop+25,000 MSPANEL oPn1Grd02                             SIZE 200,015           		OF oPnForm1
		@ nTop+4,000 SAY "Importar para:"                         	SIZE 060,010 PIXEL RIGHT 	OF oPn1Grd02 COLOR RGB(103, 103, 103)
		@ nTop,060 COMBOBOX oDest   VAR cDestino ITEMS aDest    	SIZE 080,015             	OF oPn1Grd02 PIXEL ON CHANGE ChgBox02(cDestino,oPn1Grd04,@oImpSel,@cImpSel)
		oDest:SETCSS(STYLE_COMBOBOX)
		oPn1Grd02:Hide()
		
		
		//Combo 3 "Dispositivo Legal "
		@ nTop,200 MSPANEL oPn1Grd03                              	SIZE 200,015           		OF oPnForm1
		@ nTop+4,000 SAY "Dispositivo Legal: "                  	SIZE 060,010 PIXEL RIGHT 	OF oPn1Grd03 COLOR RGB(103, 103, 103)
		@ nTop, 060 COMBOBOX oDispLeg   VAR cDispLeg ITEMS aDispLeg SIZE 080,015             	OF oPn1Grd03 PIXEL
		oDispLeg:SETCSS(STYLE_COMBOBOX)
		oPn1Grd03:Hide()
		
		
		//Combo 4 "Importar... "
		@ nTop+25,200 MSPANEL oPn1Grd04                             SIZE 200,015           		OF oPnForm1
		@ nTop+4,000 SAY "Importar..."                          	SIZE 060,010 PIXEL RIGHT 	OF oPn1Grd04 COLOR RGB(103, 103, 103)
		@ nTop, 060 COMBOBOX oImpSel   VAR cImpSel ITEMS aImpSel   	SIZE 090,015             	OF oPn1Grd04 PIXEL
		oImpSel:SETCSS(STYLE_COMBOBOX)
		oPn1Grd04:Hide()
	endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Folder "Dispositivo" - Passo 02 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTop := 0
	
	oWizDisp:NewPanel( "Passo 02 - Parâmetros",  "", {|| .T.}, {|| VerSrvTotvs()},{||oApp:SetPanel(3),.T.},{|| TsfShowHide(@oWizDisp,cTipOper,cDestino,cImpSel,cDispLeg,@oPnProtheu,@oPnImpNFE,@oPnImpTSS,@oPnExpEFD,@oPnExpSint,@cTipOpeAnt,@cDestinAnt,@cImpSelAnt,@cDisLegAnt,@dDataIni,@dDataFim,@cFileLoad)}, .T.)
	
	if lOnlyPt
		cTipOper := "I" //Importacao
		cDestino := "2" //Protheus
	endif
	
	@ nTop,000 MSPANEL oPnForm2 SIZE 1200,300 OF oWizDisp:oMPanel[2]
	oPnForm2:Align := CONTROL_ALIGN_TOP
	
	@ nTop,000 BITMAP oImg1 RESOURCE "line.png" SIZE 000,5 OF oPnForm2 PIXEL NO BORDER
	oImg1:lStretch := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta os campos da Folder "Dispositivo" - Passo 02, conforme opcoes escolhidas na tela anterior (Passo 01)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Importacao para o Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//**********************************************************************************************
	nTop := 0
	nCol1Desc := 0  	//Posicao inicial de descricao de campos coluna 1
	nCol1Cmps := 60		//Posicao de campos coluna 1
	nCol2Desc := 200	//Posicao inicial de descricao de campos coluna 2
	nCol2Cmps := 260	//Posicao de campos coluna 2
	
	@ nTop,000 MSPANEL oPnProtheu SIZE 1200,300 OF oPnForm2
	
	@ nTop+4,nCol1Desc SAY "Arquivo para UPLOAD: "      	SIZE 060,010 PIXEL RIGHT OF oPnProtheu COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps MSGET oArqInPrt VAR cFileLoad        	SIZE 140,012 PIXEL       OF oPnProtheu COLOR RGB(103, 103, 103)
	oArqInPrt:setCSS( STYLE_FORM )
	
	oBtDir1	:=	TButton():New( nTop,nCol2Desc,"...",oPnProtheu,{||cFileLoad:=AllTrim(cGetFile(cMask,"Selecione o Arquivo"))},,14,,,,.T.)
	oBtDir1:SETCSS( STYLE_BTN_COMFIRM )
	
	oBtnEmp:=TButton():New( nTop, 285, "Selecionar Empresa", oPnProtheu,{|| PreImpSiga(,,,,,,,,,,,,,,,,,,,,,,,,,@cEmpPar,@cFilPar)},70,14,,,,.T.,,,,,,)
	oBtnEmp:SETCSS( STYLE_BTN_COMFIRM )
	
	nTop += nLinAlt
	
	@ nTop+4,260 SAY "Empresa: "               				SIZE 025,010 PIXEL RIGHT OF oPnProtheu COLOR RGB(103, 103, 103)
	@ nTop,285 MSGET oEmp       VAR cEmpPar  				SIZE 025,012 PIXEL       OF oPnProtheu COLOR RGB(103, 103, 103) WHEN .F.
	oEmp:SETCSS( STYLE_FORM )
	
	@ nTop+4,305 SAY "Filial: "                				SIZE 025,010 PIXEL RIGHT OF oPnProtheu COLOR RGB(103, 103, 103)
	@ nTop,330 MSGET oFil       VAR cFilPar  				SIZE 050,012 PIXEL       OF oPnProtheu COLOR RGB(103, 103, 103) WHEN .F.
	oFil:SETCSS( STYLE_FORM )
	
	nTop += nLinAlt
	
	oLoadPRT :=	TButton():New( nTop, nCol1Cmps, "IMPORTAR", oPnProtheu,;
	{|| ImportFile(oPanel,@cArqThread,cDestino,cFileLoad,cEmpPar,cFilPar,@cMensagem)},60,14,,,,.T.,,,,,,)
	oLoadPRT:SETCSS( STYLE_BTN_COMFIRM )
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Importacao de NFE³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//**********************************************************************************************
	nTop := 0
	nCol1Desc := 0  	//Posicao inicial de descricao de campos coluna 1
	nCol1Cmps := 60		//Posicao de campos coluna 1
	nCol2Desc := 200	//Posicao inicial de descricao de campos coluna 2
	nCol2Cmps := 260	//Posicao de campos coluna 2
	
	@ 000,000 MSPANEL oPnImpNFE SIZE 1200,300 OF oPnForm2
	
	@ nTop+4,nCol1Desc SAY "Data Inicial: "             	SIZE 060,010                PIXEL RIGHT OF oPnImpNFE COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps MSGET oDtIniNFE VAR dDataIni       	SIZE 050,012 PICTURE "@D"   PIXEL 		OF oPnImpNFE COLOR RGB(103, 103, 103)
	oDtIniNFE:setCSS( STYLE_FORM )
	
	@ nTop+4,nCol2Desc SAY "Data Final: " 	           		SIZE 060,010                PIXEL RIGHT OF oPnImpNFE COLOR RGB(103, 103, 103)
	@ nTop,nCol2Cmps MSGET oDtFimNFE VAR dDataFim      		SIZE 050,012 PICTURE "@D"   PIXEL 		OF oPnImpNFE COLOR RGB(103, 103, 103)
	oDtFimNFE:SETCSS( STYLE_FORM )
	
	nTop += nLinAlt+nLinAlt
	
	oNFE	:= 	TButton():New( nTop, nCol1Cmps, "IMPORTAR NFE", oPnImpNFE,;
	{|| ImportNFE(oPanel,@cArqThread,cFileIN ,cFileLoad,cEmpPar,cFilPar,@cMensagem,dDataIni,dDataFim)},60,14,,,,.T.,,,,,,)
	oNFE:SETCSS( STYLE_BTN_COMFIRM )
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Importacao da Dados para o TSS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//**********************************************************************************************
	nTop := 0
	nCol1Desc := 0  	//Posicao inicial de descricao de campos coluna 1
	nCol1Cmps := 60		//Posicao de campos coluna 1
	nCol2Desc := 200	//Posicao inicial de descricao de campos coluna 2
	nCol2Cmps := 260	//Posicao de campos coluna 2
	
	@ nTop,000 MSPANEL oPnImpTSS SIZE 1200,300 OF oPnForm2
	
	@ nTop+4,nCol1Desc SAY "Arquivo para UPLOAD: "      	SIZE 060,010 PIXEL RIGHT OF oPnImpTSS COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps MSGET oArqInTSS VAR cFileLoad        	SIZE 140,012 PIXEL       OF oPnImpTSS COLOR RGB(103, 103, 103)
	oArqInTSS:setCSS( STYLE_FORM )
	
	oBtDir2	:=	TButton():New( nTop,nCol2Desc,"...",oPnImpTSS,{||cFileLoad:=AllTrim(cGetFile(cMask,"Selecione o Arquivo"))},,14,,,,.T.)
	oBtDir2:SETCSS( STYLE_BTN_COMFIRM )
	
	nTop += nLinAlt+nLinAlt
	
	oLoadTSS :=	TButton():New( nTop, nCol1Cmps, "IMPORTAR", oPnImpTSS,;
	{|| ImportFile(oPanel,@cArqThread,cDestino,cFileLoad,cEmpPar,cFilPar,@cMensagem)},60,14,,,,.T.,,,,,,)
	oLoadTSS:SETCSS( STYLE_BTN_COMFIRM )
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exportacao SPED Fiscal (EFD)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//**********************************************************************************************
	nTop := 0
	nCol1Desc := 0  	//Posicao inicial de descricao de campos coluna 1
	nCol1Cmps := 80		//Posicao de campos coluna 1
	nCol2Desc := 200	//Posicao inicial de descricao de campos coluna 2
	nCol2Cmps := 280	//Posicao de campos coluna 2
	
	@ nTop,000 MSPANEL oPnExpEFD SIZE 1200,300 OF oPnForm2
	
	@ nTop+4,nCol1Desc SAY "Data Inicial: "             			SIZE 080,010              PIXEL RIGHT OF oPnExpEFD COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps MSGET oDtIniEFD VAR dDataIni      				SIZE 050,012 PICTURE "@D" PIXEL 		OF oPnExpEFD COLOR RGB(103, 103, 103)
	oDtIniEFD:setCSS( STYLE_FORM )
	
	@ nTop+4,nCol2Desc SAY "Data Final: " 	          				SIZE 080,010              PIXEL RIGHT OF oPnExpEFD COLOR RGB(103, 103, 103)
	@ nTop,nCol2Cmps MSGET oDtFimEFD VAR dDataFim      				SIZE 050,012 PICTURE "@D" PIXEL 		OF oPnExpEFD COLOR RGB(103, 103, 103)
	oDtFimEFD:SETCSS( STYLE_FORM )
	
	nTop += nLinAlt
	
	@ nTop+4,nCol1Desc SAY "Nome do Arquivo de Retorno: "          	SIZE 080,010 PIXEL RIGHT OF oPnExpEFD COLOR RGB(103, 103, 103)
	@ nTop  ,nCol1Cmps MSGET oArqSaida VAR cFileUsr                 SIZE 160,012 PIXEL       OF oPnExpEFD COLOR RGB(103, 103, 103)
	oArqSaida:setCSS( STYLE_FORM )
	
	nTop += nLinAlt
	
	@ nTop+4,nCol1Desc SAY "Perfil de Apresentação: "              	SIZE 080,010 PIXEL RIGHT OF oPnExpEFD COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps COMBOBOX oPerfil VAR cPerfPar   ITEMS aPerfil 	SIZE 050,012             OF oPnExpEFD PIXEL //VALID (Iif(SubStr(cTpInscr,1,1)=="1",cCPF:=Space(11),cCNPJ:=Space(14)),.t.) WHEN lIncluir .Or. lAlterar
	oPerfil:SETCSS(STYLE_COMBOBOX)
		
	@ nTop+4,nCol2Desc SAY "Indicador de Atividade: "              	SIZE 080,010 PIXEL RIGHT OF oPnExpEFD COLOR RGB(103, 103, 103)
	@ nTop,nCol2Cmps COMBOBOX oIndAtiv VAR cIndPar   ITEMS aIndAtiv SIZE 090,012             OF oPnExpEFD PIXEL //VALID (Iif(SubStr(cTpInscr,1,1)=="1",cCPF:=Space(11),cCNPJ:=Space(14)),.t.) WHEN lIncluir .Or. lAlterar
	oIndAtiv:SETCSS(STYLE_COMBOBOX)
	
	nTop += nLinAlt
	
	@ nTop+4,nCol1Desc SAY "Finalidade: "                          	SIZE 080,010 PIXEL RIGHT OF oPnExpEFD COLOR RGB(103, 103, 103)
	@ nTop	,nCol1Cmps COMBOBOX oFinal VAR cFinalPar ITEMS aFinal 	SIZE 080,012             OF oPnExpEFD PIXEL //VALID (Iif(SubStr(cTpInscr,1,1)=="1",cCPF:=Space(11),cCNPJ:=Space(14)),.t.) WHEN lIncluir .Or. lAlterar
	oFinal:SETCSS(STYLE_COMBOBOX)
	
	@ nTop+4,nCol2Desc SAY "Layout: "                              	SIZE 080,010 PIXEL RIGHT OF oPnExpEFD COLOR RGB(103, 103, 103)
	@ nTop	,nCol2Cmps COMBOBOX oLayout VAR cLayPar  ITEMS aLayout  SIZE 080,012             OF oPnExpEFD PIXEL //VALID (Iif(SubStr(cTpInscr,1,1)=="1",cCPF:=Space(11),cCNPJ:=Space(14)),.t.) WHEN lIncluir .Or. lAlterar
	oLayout:SETCSS(STYLE_COMBOBOX)

	nTop += nLinAlt+nLinAlt

	oRESULT	:= 	TButton():New( nTop, nCol1Cmps, "GERAR RETORNO", oPnExpEFD,;
	{|| GeraEFD(oPanel,cFileLoad,cEmpPar,cFilPar,@cArqThread,@cMensagem,cDestino,dDataini,dDataFim,cPerfPar,cIndPar,cFinalPar,cLayPar,cFileUsr)},60,14,,,,.T.,,,,,,)
	oRESULT:SETCSS( STYLE_BTN_COMFIRM )
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exportacao Sintegra³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//**********************************************************************************************
	nTop := 0			
	nCol1Desc := 0  	//Posicao inicial de descricao de campos coluna 1
	nCol1Cmps := 60		//Posicao de campos coluna 1
	nCol2Desc := 280	//Posicao inicial de descricao de campos coluna 2
	nCol2Cmps := 340	//Posicao de campos coluna 2
	
	@ nTop,000 MSPANEL oPnExpSint SIZE 1200,300 OF oPnForm2
	
	@ nTop+4,nCol1Desc SAY "Data Inicial: "             			SIZE 060,010               PIXEL RIGHT OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps MSGET oDtIniSint VAR dDataIni      			SIZE 050,012 PICTURE "@D"  PIXEL 		OF oPnExpSint COLOR RGB(103, 103, 103)
	oDtIniSint:setCSS( STYLE_FORM )
	
	@ nTop+4,nCol2Desc SAY "Data Final: " 	          				SIZE 060,010               PIXEL RIGHT OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol2Cmps MSGET oDtFimSint VAR dDataFim      			SIZE 050,012 PICTURE "@D"  PIXEL 		OF oPnExpSint COLOR RGB(103, 103, 103)
	oDtFimSint:SETCSS( STYLE_FORM )
	
	nTop += nLinAlt
	
	@ nTop+4,nCol1Desc SAY "Layout: "                   			SIZE 060,010 PIXEL RIGHT 	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps COMBOBOX oLayIN VAR cLayIN     ITEMS aLayIN  	SIZE 220,012       			OF oPnExpSint PIXEL
	oLayIN:SETCSS(STYLE_COMBOBOX)
		
	@ nTop+4,nCol2Desc SAY "Finalidade: "               			SIZE 060,010 PIXEL RIGHT  	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol2Cmps COMBOBOX oFinalid VAR cFinalid ITEMS aFinalid 	SIZE 080,012       			OF oPnExpSint PIXEL 
	oFinalid:SETCSS(STYLE_COMBOBOX)
		
	nTop += nLinAlt
	
	@ nTop+4,nCol1Desc SAY "Natureza Operação: "        			SIZE 060,010 PIXEL RIGHT  	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps COMBOBOX oNatOper VAR cNatOper ITEMS aNatOper  SIZE 180,012      			OF oPnExpSint PIXEL 
	oNatOper:SETCSS(STYLE_COMBOBOX)
			
	@ nTop+4,nCol2Desc SAY "Arquivo Destino: "          			SIZE 060,010 PIXEL RIGHT  	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol2Cmps MSGET oFileIN     VAR cFileIN    				SIZE 080,012 PICTURE "@!" PIXEL OF oPnExpSint COLOR RGB(103, 103, 103)  
	oFileIN:setCSS( STYLE_FORM )
			
	nTop += nLinAlt
	
	@ nTop+4,nCol1Desc SAY "Tipo de Nota: "             			SIZE 060,010 PIXEL RIGHT  	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps COMBOBOX oTipNot  VAR cTipNot  ITEMS aTipNot  	SIZE 60,012        			OF oPnExpSint PIXEL 
	oTipNot:SETCSS(STYLE_COMBOBOX)
			
	@ nTop+4,nCol2Desc SAY "Gera NF Produtor: "         			SIZE 060,010 PIXEL RIGHT  	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol2Cmps COMBOBOX oGerNFP  VAR cGerNFP  ITEMS aNaoSim  	SIZE 040,012        		OF oPnExpSint PIXEL 
	oGerNFP:SETCSS(STYLE_COMBOBOX)
			
	nTop += nLinAlt
			
	@ nTop+4,nCol1Desc SAY "Gera Inventário: "          			SIZE 060,010 PIXEL RIGHT  	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps COMBOBOX oGerInv  VAR cGerInv  ITEMS aNaoSim  	SIZE 040,012     			OF oPnExpSint PIXEL 
	oGerInv:SETCSS(STYLE_COMBOBOX)
			
	@ nTop+4,nCol2Desc SAY "Gera Reg.60I e 60D: "       			SIZE 060,010 PIXEL RIGHT  	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol2Cmps COMBOBOX oGer60ID VAR cGer60ID ITEMS aNaoSim  	SIZE 040,012        		OF oPnExpSint PIXEL 
	oGer60ID:SETCSS(STYLE_COMBOBOX)
			
	nTop += nLinAlt
	
	@ nTop+4,nCol1Desc SAY "Gera Reg.60R: "             			SIZE 060,010 PIXEL RIGHT  	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps COMBOBOX oGer60R VAR cGer60R   ITEMS aNaoSim  	SIZE 040,012        		OF oPnExpSint PIXEL 
	oGer60R:SETCSS(STYLE_COMBOBOX)
			
	@ nTop+4,nCol2Desc SAY "Gera Reg.61R:"              SIZE 060,010             PIXEL RIGHT  	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol2Cmps COMBOBOX oGer61R VAR cGer61R   ITEMS aNaoSim  	SIZE 040,012       			OF oPnExpSint PIXEL 
	oGer61R:SETCSS(STYLE_COMBOBOX)

	nTop += nLinAlt                
	
	@ nTop+4,nCol1Desc SAY "Nome do Contato: "          			SIZE 060,010 PIXEL RIGHT  	OF oPnExpSint COLOR RGB(103, 103, 103)
	@ nTop,nCol1Cmps MSGET oContato   VAR cContato   PICTURE "@!"   SIZE 128,012 PIXEL  		OF oPnExpSint COLOR RGB(103, 103, 103)
	oContato:setCSS( STYLE_FORM )
	
	nTop += nLinAlt+nLinAlt                
	
	oSintegra := TButton():New( nTop, 060, "GERAR SINTEGRA", oPnExpSint,;
	{|| GerSintegr(oPanel,cFileLoad,cEmpPar,cFilPar,@cArqThread,@cMensagem,dDataini,dDataFim,cLayIN,cFinalid,cNatOper,cFileIN,cTipNot,cGerNFP,cGerInv,cGer60ID,cGer60R,cGer61R,cContato)},60,14,,,,.T.,,,,,,)
	oSintegra:SETCSS( STYLE_BTN_COMFIRM )
	
	
	oWizDisp:Activate()
//Else
//	oApp:SetPanel(1)
//EndIf

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LoadSPED ³ Autor ³ Liber De Esteban      ³ Data ³ 16-06-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Sobe arquivo para o FTP e chama o WebService para leitura  ³±±
±±³          ³ e gravação do arquivo (metodo LOAD)                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LoadSPED(cArqThread,cDestino,cSpedFile,cEmpPar,cFilPar,cMensagem)
Local	oSpedFiscal	:=	Nil
Local	cMsg		:=	""
Local	lProtheus	:=	Substr(cDestino,1,1) == "2"
Local 	cNameFile	:=	""
Local 	cExtFile	:=	"" 
Local	cEndFtp		:=	IIF(lProtheus,cPtUrlFtp,cUrlFtp)
Local	nFtpPort	:=	IIF(lProtheus,Val(cPtFtpPort),Val(cFtpPort))
Local 	lProsseg 	:= .F.
Local   aRet  		:= {.T.,""}

if !lOnlyPt .and. lProtheus
	lProsseg := VerSrvTotvs()
else
	lProsseg := VerSrvTotvs(.T.,cIdEnt)
endif

If lProsseg
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conecta-se ao FTP para subir arquivo de escrituracao fiscal ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !FTPCONNECT ( cEndFtp , nFtpPort , "Anonymous" , "test@test.com" )
		cMsg := "Nao foi possivel conectar ao FTP"
	Else
		If !FTPDIRCHANGE ( "/LOAD" )
			cMsg := "Nao foi possivel modificar diretório para LOAD"
		EndIf
		
		//Copia arquivo pro rootpath para poder manipular
		SplitPath (cSpedFile,,,@cNameFile,@cExtFile)
		cNameFile += cExtFile
		If AT(":",cSpedFile) > 0
			CpyT2S( cSpedFile, "\TEMP" )
			cSpedFile := "\TEMP\"+cNameFile
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Salva arquivo no FTP ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! FTPUPLOAD ( cSpedFile,cNameFile )
			//Força UPLOAD do arquivo
			If ! FTPUPLOAD ( cSpedFile,cNameFile )
				cMsg := "Nao foi possivel realizar o upload!!"
			EndIf
		EndIf
		
		FTPDISCONNECT ()
		If File("\TEMP\"+cNameFile)
			FERASE("\TEMP\"+cNameFile)
		EndIf
		
	EndIf
Else
	aRet[1] := .F.
EndIf

If lProsseg .and. Empty(cMsg)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conecta-se ao WebService para passar o nome do arquivo e identificacao da entidade ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lProtheus
		oSpedFiscal 						:=	WSSPEDFILEFISCAL():New()
		oSpedFiscal:cUSERTOKEN				:=	"TOTVS"
		oSpedFiscal:_URL  					:=	AllTrim(cPtURL)+"/SPEDFILEFISCAL.apw"
		oSpedFiscal:oWSCFGLOADPRT			:=	WsClassNew("SPEDFILEFISCAL_SPED_CFGLOADPRT")
		oSpedFiscal:oWSCFGLOADPRT:cID_ENT	:=	cIdEnt
		oSpedFiscal:oWSCFGLOADPRT:cFILELOC	:=	cNameFile
		oSpedFiscal:oWSCFGLOADPRT:cEMPRESA	:=	cEmpPar
		oSpedFiscal:oWSCFGLOADPRT:cFILEMP	:=	cFilPar
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa metodo LOADPRT para efetuar a leitura do arquivo e gravacao dos dados no Protheus ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oSpedFiscal:LOADPRT()
			cArqThread := oSpedFiscal:cLOADPRTRESULT
			cMensagem := "Estabelecendo conexão com o TSS..."
		Else
			cMsg := IIf( Empty(GetWscError(3)),GetWscError(1),GetWscError(3) )
		EndIf
	Else
		oSpedFiscal 						:= WSSPEDFILEFISCAL():New()
		oSpedFiscal:cUSERTOKEN				:= "TOTVS"
		oSpedFiscal:_URL  					:= AllTrim(cURLTss)+"/SPEDFILEFISCAL.apw"
		oSpedFiscal:oWSCFGFISLOAD			:= WsClassNew("SPEDFILEFISCAL_SPED_CFGFISLOAD")
		oSpedFiscal:oWSCFGFISLOAD:cID_ENT	:= cIdEnt
		oSpedFiscal:oWSCFGFISLOAD:cFILELOC	:= cNameFile
		oSpedFiscal:oWSCFGFISLOAD:nKEEPFILE	:= 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa metodo LOAD para efetuar a leitura do arquivo e gravacao dos dados no TSS ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oSpedFiscal:LOAD()
			cArqThread := oSpedFiscal:cLOADRESULT
			cMensagem := "Estabelecendo conexão com o TSS..."
		Else
			cMsg := IIf( Empty(GetWscError(3)),GetWscError(1),GetWscError(3) )
		EndIf
	EndIf
EndIf

If !Empty(cMsg)
	cMensagem := "Nao foi possivel realizar a operação solicitada." + CHR(13)+CHR(10) + cMsg
	aRet[1] := .F.
	aRet[2] := cMsg
EndIf

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |ResultSPED³ Autor ³ Liber De Esteban      ³ Data ³ 16-06-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Solicita arquivo de retorno do WebService                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ResultSPED(cArqThread,dDataini,dDataFim,cPerfPar,cIndPar,cFinalPar,cLayPar,cFileUsr,cMensagem)
Local 	aRet  		:= {.T.,""}
Local	oSpedFiscal	:=	Nil
Local	nLayPar 	:= IIF(Valtype(cLayPar)=="C",Val(Substr(cLayPar,1,1)),cLayPar)
Local	lApag		:=	.T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conecta-se ao WebService para passar o nome do arquivo e identificacao da entidade ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If VerSrvTotvs(.T.,cIdEnt)
	oSpedFiscal 							:= 	WSSPEDFILEFISCAL():New()
	oSpedFiscal:cUSERTOKEN					:=	"TOTVS"
	oSpedFiscal:_URL  						:=	AllTrim(cURLTss)+"/SPEDFILEFISCAL.apw"
	oSpedFiscal:oWSCFGFISRET				:=	WsClassNew("SPEDFILEFISCAL_SPED_CFGFISRET")
	oSpedFiscal:oWSCFGFISRET:cID_ENT		:=	cIdEnt                      
	oSpedFiscal:oWSCFGFISRET:nDISPLEGAL		:= 	1
	oSpedFiscal:oWSCFGFISRET:cPERFIL		:=	Substr(cPerfPar,1,1)
	oSpedFiscal:oWSCFGFISRET:cINDATIV		:=	Substr(cIndPar,1,1)
	oSpedFiscal:oWSCFGFISRET:dDATAINI		:=	dDataini
	oSpedFiscal:oWSCFGFISRET:dDATAFIM		:=	dDataFim
	oSpedFiscal:oWSCFGFISRET:cFINALIDADE	:=	Substr(cFinalPar,1,1)
	oSpedFiscal:oWSCFGFISRET:nLAYOUT		:=  nLayPar
	oSpedFiscal:oWSCFGFISRET:cFILENAME		:=	cFileUsr
	oSpedFiscal:oWSCFGFISRET:nKEEPDATA		:= 	IIf(lApag,0,1)


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa metodo RESULT para receber o nome do arquivo de retorno do WebService     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oSpedFiscal:RESULT()
		cArqThread := oSpedFiscal:cRESULTRESULT
		cMensagem := "Estabelecendo conexão com o TSS..."
	Else
		cMensagem := "Nao foi possivel realizar a operação solicitada." + CHR(13)+CHR(10)
		cMensagem += IIf( Empty(GetWscError(3)),GetWscError(1),GetWscError(3) )
		aRet[1] := .F.
		aRet[2] := cMensagem
	EndIf
Else
	aRet[1] := .F.
EndIf

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |ResultSint³ Autor ³ Liber De Esteban      ³ Data ³ 16-06-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Solicita arquivo de retorno do WebService                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ResultSint(cArqThread,dDataini,dDataFim,cPerfPar,cIndPar,cFinalPar,cLayPar,cFileUsr,cMensagem,aDadSint)
Local	oSpedFiscal	:=	Nil
Local	nLayPar 	:= IIF(Valtype(cLayPar)=="C",Val(Substr(cLayPar,1,1)),cLayPar)
Local	lApag		:= .T.
Local 	aRet  		:= {.T.,""}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conecta-se ao WebService para passar o nome do arquivo e identificacao da entidade ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If VerSrvTotvs(.T.,cIdEnt)
	oSpedFiscal 							:= 	WSSPEDFILEFISCAL():New()
	oSpedFiscal:cUSERTOKEN					:=	"TOTVS"
	oSpedFiscal:_URL  						:=	AllTrim(cURLTss)+"/SPEDFILEFISCAL.apw"
	oSpedFiscal:oWSCFGFISRET				:=	WsClassNew("SPEDFILEFISCAL_SPED_CFGFISRET")
	oSpedFiscal:oWSCFGFISSIN				:=	WsClassNew("SPEDFILEFISCAL_SPED_CFGFISSIN")                       	
	oSpedFiscal:oWSCFGFISRET:cID_ENT		:=	cIdEnt                      
	oSpedFiscal:oWSCFGFISSIN:cID_ENT		:=	cIdEnt	
	oSpedFiscal:oWSCFGFISRET:nDISPLEGAL		:= 	2//1-Sped Fiscal|2-Sintegra
	If Len(aDadSint)>0          
		oSpedFiscal:oWSCFGFISSIN:nNATOPER	:= Val(Substr(aDadSint[1][1],1,1))//Natureza de Operacao
		oSpedFiscal:oWSCFGFISSIN:nTIPNOT	:= Val(Substr(aDadSint[1][2],1,1))//Tipo da Nota
		oSpedFiscal:oWSCFGFISSIN:nGERINV  	:= Val(Substr(aDadSint[1][3],1,1))//gera inventario
		oSpedFiscal:oWSCFGFISSIN:nGER60ID  	:= Val(Substr(aDadSint[1][4],1,1))//Gera Registro 60ID
		oSpedFiscal:oWSCFGFISSIN:nGER60R 	:= Val(Substr(aDadSint[1][5],1,1))//Gera Registro 60R
		oSpedFiscal:oWSCFGFISSIN:nGER61R  	:= Val(Substr(aDadSint[1][6],1,1))//Gera Registro 61R
		oSpedFiscal:oWSCFGFISSIN:nGERNFP  	:= Val(Substr(aDadSint[1][7],1,1))//Gera Registro Nota Fiscal Produtor
		oSpedFiscal:oWSCFGFISSIN:cCONTATO   := aDadSint[1][8]//Contato
	Endif
	oSpedFiscal:oWSCFGFISRET:dDATAINI		:=	dDataini
	oSpedFiscal:oWSCFGFISRET:dDATAFIM		:=	dDataFim
	oSpedFiscal:oWSCFGFISRET:cFINALIDADE	:=	Substr(cFinalPar,1,1)
	oSpedFiscal:oWSCFGFISRET:nLAYOUT		:=  nLayPar
	oSpedFiscal:oWSCFGFISRET:cFILENAME		:=	cFileUsr
	oSpedFiscal:oWSCFGFISRET:nKEEPDATA		:= 	IIf(lApag,0,1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa metodo RESULT para receber o nome do arquivo de retorno do WebService     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oSpedFiscal:RESSIN()
		cArqThread := oSpedFiscal:cRESSINRESULT
		cMensagem := "Estabelecendo conexão com o TSS..."
	Else
		cMensagem := "Nao foi possivel realizar a operação solicitada." + CHR(13)+CHR(10)
		cMensagem += IIf( Empty(GetWscError(3)),GetWscError(1),GetWscError(3) )
		aRet[1] := .F.
		aRet[2] := cMensagem
	EndIf
Else
	aRet[1] := .F.
EndIf

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o   |LoadNFESped³ Autor ³ Liber De Esteban      ³ Data ³ 16-06-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Solicita arquivo de retorno do WebService                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LoadNFESped(cArqThread,dDataini,dDataFim,cMensagem)
Local	oSpedFiscal	:=	Nil
Local   aRet 		:= {.T.,""}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conecta-se ao WebService para passar o nome do arquivo e identificacao da entidade ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If VerSrvTotvs(.T.,cIdEnt)
	oSpedFiscal 							:= 	WSSPEDFILEFISCAL():New()
	oSpedFiscal:cUSERTOKEN					:=	"TOTVS"
	oSpedFiscal:_URL  						:=	AllTrim(cURLTss)+"/SPEDFILEFISCAL.apw"
	oSpedFiscal:oWSCFGFISRET				:=	WsClassNew("SPEDFILEFISCAL_SPED_CFGFISRET")
	oSpedFiscal:oWSCFGFISRET:cID_ENT		:=	cIdEnt                      
	oSpedFiscal:oWSCFGFISRET:nDISPLEGAL		:= 	2//1-Sped Fiscal|2-Sintegra
	oSpedFiscal:oWSCFGFISRET:dDATAINI		:=	dDataini
	oSpedFiscal:oWSCFGFISRET:dDATAFIM		:=	dDataFim
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa metodo RESULT para receber o nome do arquivo de retorno do WebService     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oSpedFiscal:LOADNFE()
		cArqThread := oSpedFiscal:cLOADNFERESULT
		cMensagem := "Estabelecendo conexão com o TSS..."
	Else
		cMensagem := "Nao foi possivel realizar a operação solicitada." + CHR(13)+CHR(10)
		cMensagem += IIf( Empty(GetWscError(3)),GetWscError(1),GetWscError(3) )
		aRet[1] := .F.
		aRet[2] := cMensagem
	EndIf
Else
	aRet[1] := .F.
EndIf

Return aRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³STATUSSPED³ Autor ³ Liber De Esteban      ³ Data ³ 16-06-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica status do processamento no TSF                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function STATUSSPED(cArqThread,cMensagem,cDestino,oOPLOG,cFileLog,lEnd)
Local	oSpedFiscal	:=	Nil
Local	cFileLocal	:=	""
Local	cFileSPLoc	:=	""
Local	cMsg 		:=	""
Local	cFileSPED	:=	""
Local	nPos1		:=	0
Local	nPos2		:=	0
Local	lProtheus	:=	Substr(cDestino,1,1) == "2"
Local	cUrlStat	:=	IIF(lProtheus,cPtURL,cURLTss)

If (("log"$cMensagem) .And. !Empty(cFileLog) .And. (File("\RECEIVE\"+cFileLog).OR.File("\FTP\LOGS\"+cFileLog))) .Or. ("Internal error"$cMensagem)
	oOPLOG:Show()
	lEnd := .T.
Else
	oOPLOG:Hide()
	lEnd := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conecta-se ao WebService ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cArqThread)
	cArqThread := ""
Else
	oSpedFiscal 			:= 	WSSPEDFILEFISCAL():New()
	oSpedFiscal:cUSERTOKEN	:=	"TOTVS"
	oSpedFiscal:_URL  		:= AllTrim(cUrlStat)+"/SPEDFILEFISCAL.apw"
	oSpedFiscal:cIDTHREAD	:= cArqThread
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa metodo STATUS para verificar andamento do processamento no TSF            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oSpedFiscal:STATUS()
		If !(oSpedFiscal:cSTATUSRESULT$cMensagem)
			cMensagem += CHR(13)+CHR(10)
		EndIf
		cMensagem := "(" + Time() + ") " + oSpedFiscal:cSTATUSRESULT +CRLF+ cMensagem
		If "<log>" $ cMensagem
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Baixa o arquivo de log do servidor    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPos1 := AT("<log>",cMensagem)
			nPos2 := RAT("<log>",cMensagem)
			If nPos1 > 0 .And. nPos2 > 0
				cFileLog := SUBSTR(cMensagem,nPos1+5,nPos2-(nPos1+5))
			EndIf
			cMsg := ""
			If !Empty(cFileLog)
				If TSFFTPDown("/LOGS/",cFileLog,"\RECEIVE\",@cMsg,@cFileLocal,lProtheus)
					cMensagem := "Arquivo de log disponivel em \RECEIVE\" +CRLF+ cMensagem
					If File("\RECEIVE\"+cFileLog)
						oOPLOG:Show()
						lEnd := .T.
					EndIf
				EndIf
			EndIf
		EndIf
		
		If File(cFileLocal)
			nHandle  := FOpen(cFileLocal)
			nTamanho := Fseek(nHandle,0,2)
			FSeek(nHandle,0,0)
			
			FT_FUse(cFileLocal)
			FT_FGotop()

			cTexto    := ""
			cFileSPED := ""
			
			//Leitura do arquivo
			While (!FT_FEof()) .And. Empty(cFileSPED)
				cTexto  := ""
				cTexto  := Alltrim(FT_FREADLN())
				If ("<sped>" $ cTexto)
					nPos1 := AT("<sped>",cTexto)
					nPos2 := RAT("<sped>",cTexto)
					If nPos1 > 0 .And. nPos2 > 0
						cFileSPED := SUBSTR(cTexto,nPos1+6,nPos2-(nPos1+6))
					EndIf
				EndIf
				FT_FSkip()
			EndDo
			
			FT_FUse()
			FClose(nHandle)
			
			/*FSeek(nHandle,0,FS_SET)
			FRead(nHandle,@cTexto,nTamanho)
			FClose(nHandle)
			
			If ("<sped>" $ cTexto)
				nPos1 := AT("<sped>",cTexto)
				nPos2 := RAT("<sped>",cTexto)
				If nPos1 > 0 .And. nPos2 > 0
					cFileSPED := SUBSTR(cTexto,nPos1+6,nPos2-(nPos1+6))
				EndIf
			EndIf*/
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Baixa o arquivo de escrituracao do servidor    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMsg := ""
			If !Empty(cFileSPED)
				If TSFFTPDown("/RESULT/",cFileSPED,"\RECEIVE\",@cMsg,@cFileSPLoc,lProtheus)
					cMensagem := "Arquivo de escrituração "+ Alltrim(cFileSPED) +" disponivel em \RECEIVE\"+CRLF+cMensagem
				EndIf
			EndIf
			
		EndIf
		
		If ("CONCLUIDA"$Upper(cMensagem)) .Or. ("ERRO"$Upper(cMensagem))
			cArqThread := ""
		EndIf
	Else
		cArqThread := ""
		cMensagem := "Nao foi possivel realizar a operação solicitada." + CHR(13)+CHR(10)
		cMensagem += IIf( Empty(GetWscError(3)),GetWscError(1),GetWscError(3) )
		lEnd := .T.
	EndIf
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSFFTPDown³ Autor ³ Liber De Esteban      ³ Data ³ 16-06-08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Download de arquivos do FTP - TSS                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TSFFTPDown(cPathFTP,cFileFTP,cPathLocal,cMsg,cFileLocal,lProtheus)

Local 	lRet 		:=	.F.
Local	cEndFtp		:=	IIF(lProtheus,cPtUrlFtp,cUrlFtp)
Local	nFtpPort	:=	IIF(lProtheus,Val(cPtFtpPort),Val(cFtpPort))

If !FTPCONNECT ( cEndFtp , nFtpPort ,"Anonymous", "test@test.com" )
	cMsg := "Nao foi possivel conectar ao FTP"
Else
	If !FTPDIRCHANGE ( cPathFTP )
		cMsg := "Nao foi possivel modificar diretório para " +Alltrim(cPathFTP)
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Baixa arquivo de LOG ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !FTPDOWNLOAD (cPathLocal+cFileFTP, cFileFTP)
			cMsg := "Nao foi possível baixar o arquivo de LOG do FTP"
		Else
			cFileLocal := cPathLocal+cFileFTP
			lRet := .T.
		EndIf
	Endif
	FTPDISCONNECT ()
EndIf

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OPSPEDLOG ³ Autor ³ Liber De Esteban      ³ Data ³ 07-05-09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Abre arquivo de log via notepad                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OPSPEDLOG(cFileLog)

IF !Empty(cFileLog)                          
	If File(Trim(GetSrvProfString("RootPath","")) + "\RECEIVE\"+cFileLog)
		//Abre direto no servido
		WinExec("notepad " + Trim(GetSrvProfString("RootPath","")) + "\RECEIVE\"+cFileLog)
	ElseIf	File(Trim(GetSrvProfString("RootPath","")) + "\FTP\LOGS\"+cFileLog)
		//Abre direto no servido
		WinExec("notepad " + Trim(GetSrvProfString("RootPath","")) + "\FTP\LOGS\"+cFileLog)	
	ElseIf CpyS2T( "\RECEIVE\"+cFileLog, "C:\TSFTEMP\") .And. File("C:\TSFTEMP\"+cFileLog)
		//Faz uma copia no terminal
		WinExec("notepad " + "C:\TSFTEMP\"+cFileLog)
	Else
		MyAviso("TOTVS SPED Fiscal","Não foi possivel abrir arquivo",{"Ok"},3)
	EndIf
Else
	MyAviso("TOTVS SPED Fiscal","Não foi possivel abrir arquivo",{"Ok"},3)
EndIf

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ShowLog   ³ Autor ³ Roberto               ³ Data ³ 03-10-09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ShowLog(oMainWnd,cArqThread,cDestino,cFileLoad,cEmpPar,cFilPar,cMensagem)
Local lContinua := .F.
Local lEnd      := .F.
Local nSegundos := 1
Local nTimeOut  := 10
Local nOpcA     := 0
Local aSerNF    := {}
Local aSerNFAnt := {}
Local cNumNF    := ""
Local oDlg
Local oQual
Local oTimer
Local oBmp             
Local oMemo
Local oBold 
Local cCadastro := OemToAnsi("Status")
Local lValRPS	:= .F.
Local cAliasX5  := "TSMSX5"
Local cFileLog	:= ""
Local bTimer    := { ||STATUSSPED(@cArqThread,@cMensagem,cDestino,oOPLOG,@cFileLog,@lEnd);
						,oDlg:Refresh();
						,oMemo:Refresh();
						 }
Local lCheck1   := .F.
Local cTitle1   := "Configurações"  
Local cTitle2   := "Auto Refresh do Status"
Local cTitle3   := "Intervalo de Atualização"+CRLF+"em segundos:"
Local cTitle4   := "O Auto Refresh influencia no desempenho do processamento."+CRLF+;
					"O Processamento pode ser afetado em até 50%."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da janela de exibicao                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


	DEFINE MSDIALOG oDlgTime TITLE cTitle1 FROM 0,0 TO 250,350 pixel STYLE DS_MODALFRAME

	DEFINE FONT oBold  NAME "Arial" SIZE 0, -13 BOLD
	DEFINE FONT oBold1 NAME "Arial" SIZE 0, -11 BOLD
		
	@ 000,000 BITMAP oBmp RESNAME "login_tsm" oF oDlg SIZE 40, 125 NOBORDER WHEN .F. PIXEL ADJUST .T.
	@ 003,045 SAY oSay1 VAR cTitle1 FONT oBold PIXEL
	@ 014,045 TO 016 ,265 LABEL '' OF oDlgTime PIXEL

	@ 020,045 TO 038 ,165 LABEL '' OF oDlgTime PIXEL
	@ 021,046 TO 037 ,164 LABEL '' OF oDlgTime PIXEL
	@ 025,050 SAY oSay2 VAR cTitle2 FONT oBold PIXEL
	@ 024,140 CHECKBOX oCheck1 VAR lCheck1 PROMPT "" SIZE 40,20 PIXEL OF oDlgTime ;

/*
	oCheck1:BCHANGE := {|| Iif(lCheck1,(MyAviso("Atenção", "Habilitar o Auto Refresh influencia no desempenho do processamento."+CRLF+;
												"Dependendo do intervalo selecionado o processamento será afetado em até 50%.",{"ok"},3),;
								oSay3:show(),oTimeOut:show(),oTimeOut:lCanGotFocus:=.T. ),;
							(oSay3:hide(),oTimeOut:hide(),oTimeOut:lCanGotFocus:=.F. )) }
*/                                                        
	oCheck1:BCHANGE := {|| Iif(lCheck1,(oSay4:hide(),oSay3:show(),oTimeOut:show(),oTimeOut:lCanGotFocus:=.T. ),;
									   (oSay4:show(),oSay3:hide(),oTimeOut:hide(),oTimeOut:lCanGotFocus:=.F. )) }


	@ 050,045 TO 053 ,165 LABEL '' OF oDlgTime PIXEL

	@ 065,050 SAY oSay3 VAR cTitle3 SIZE 080, 125 FONT oBold PIXEL
	@ 060,050 SAY oSay4 VAR cTitle4 SIZE 110, 125 FONT oBold PIXEL

	@ 062,130 GET oTimeOut VAR nTimeOut PICTURE "99999" SIZE 30,13 PIXEL OF oDlgTime Valid(Iif(nTimeOut >= 10,.T.,(MyAviso("","O Tempo mínimo é 10 segundos.",{"ok"}),.F.)))
	oTimeOut:SETCSS( STYLE_FORM )
    
	@ 010,032 BUTTON oButOk PROMPT "OK" SIZE 40,16 OF oDlgTime ;
		Action(IIF(lCheck1,Iif(nTimeOut >= 10,(.T.,oDlgTime:End(),lContinua:=.T. ),(MyAviso("","O Tempo mínimo é 10 segundos.",{"ok"}),.F.)),(.T.,oDlgTime:End(),lContinua:=.T.)),;
		)
	oButOk:SETCSS( STYLE_BTN_COMFIRM )

	oSay3:hide()
	oTimeOut:hide()
	
	ACTIVATE MSDIALOG oDlgTime CENTERED

	If 	lContinua 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Montagem da janela de exibicao                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		DEFINE MSDIALOG oDlg TITLE CCADASTRO FROM 0,0 TO 450,550 OF oDlg PIXEL STYLE DS_MODALFRAME
	
		DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
	
		@ 000,000 BITMAP oBmp RESNAME "login_tsm" oF oDlg SIZE 40, 225 NOBORDER WHEN .F. PIXEL ADJUST .T.
		@ 003,045 SAY CCADASTRO FONT oBold PIXEL
		@ 014,045 TO 16 ,265 LABEL '' OF oDlg PIXEL
			
		If lCheck1
			@ 025,045 SAY "Auto Refresh : Ativado" FONT oBold PIXEL
			@ 035,045 SAY "Intervalo : "+AllTrim(Str(nTimeOut )) +" segundos" FONT oBold PIXEL
		Else
			@ 035,045 SAY "Auto Refresh : Desativado" FONT oBold PIXEL
		EndIf    
	
		@ 055,045 GET oMemo VAR cMensagem SIZE 220,140 MEMO PIXEL OF oDlg READONLY
	
		@ 020,33.5  BUTTON oOPLOG PROMPT "Abrir Log" SIZE 40,16 OF oDlg Action(OPSPEDLOG(cFileLog))
		oOPLOG:SETCSS( STYLE_BTN_COMFIRM )
		oOPLOG:Hide()
	
		@ 020,045   BUTTON oSTATUS PROMPT "Atualizar" SIZE 40,16 OF oDlg Action(STATUSSPED(@cArqThread,@cMensagem,cDestino,oOPLOG,@cFileLog,@lEnd))
		oSTATUS:SETCSS( STYLE_BTN_COMFIRM )
	
		@ 020,056.5 BUTTON oButOk PROMPT "OK"        SIZE 40,16 OF oDlg Action(Iif(	lEnd ,oDlg:End(),MyAviso("Aguarde!","Aguarde a finalização do processo.",{"OK"})))
		oButOk:SETCSS( STYLE_BTN_COMFIRM )
	
		If lCheck1
//			oSTATUS:Hide()
	    EndIf
	
		If lCheck1
			oTimer:= TTimer():New(nTimeOut * 1000,bTimer,oDlg)
			oTimer:Activate()
	    EndIf
	
		ACTIVATE MSDIALOG oDlg VALID (Iif(lCheck1,oTimer:End(),.T.),.T.) CENTERED
	Else
    	MyAviso("","Operação abortada.",{"OK"})
	EndIF    

Return(lContinua)         


Function TSF_PTO(oPanel,oApp)

Local oPnForm2
Local nTop 		:= 	0

@ 000, 000 MSPANEL oPnForm2 SIZE 000,000 OF oPanel
oPnForm2:Align := CONTROL_ALIGN_TOP

@ nTop,000 SAY "Modo exclusivo para transmissão de dados." SIZE 500,010 PIXEL OF oPnForm2 COLOR RGB(103, 103, 103)
@ nTop+8,000 SAY "Esta opção permite o envio de informações fiscais (no layout TSF), possibilitando a integração com um ambiente Protheus." SIZE 500,010 PIXEL OF oPnForm2 COLOR RGB(103, 103, 103)

oPnForm2:ReadClientCoors()
oPnForm2:nHeight := nTop*2 + 100
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldPasso01ºAutor  ³ Alberto Deviciente º Data ³ 29/Jun/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida dados informados no Passo 01 da folder "Dispositivo"º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TSF (Totvs Sped Fiscal)                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VldPasso01(cTipOper,cDestino,cDispLeg,cImpSel)
Local lRet := .T.

if empty(cTipOper) .or. cTipOper == "Selecione..."

	MsgAlert("O campo [Tipo de Operação] deve ser informado.")
	lRet := .F.
	
elseif SubStr(cTipOper,1,1) == "I" //Importacao

	if empty(cDestino) .or. cDestino == "Selecione..."
		MsgAlert("O campo [Importar para] deve ser informado.")
		lRet := .F.
	elseif SubStr(cDestino,1,1) == "1" //TOTVS SPED Service
		if empty(cImpSel) .or. cImpSel == "Selecione..."
			MsgAlert("O campo [Importar...] deve ser informado.")
			lRet := .F.
		endif
	endif

elseif SubStr(cTipOper,1,1) == "E" //Exportacao

	if empty(cDispLeg) .or. cDispLeg == "Selecione..."
		MsgAlert("O campo [Dispositivo Legal] deve ser informado.")
		lRet := .F.
	endif
	
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ChgBox01 ³ Autor ³ Alberto Deviciente    ³ Data ³28/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ ChangeBox do combo "Tipo de Operacao".                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ChgBox01(cTipOper,oPn1Grd02,oPn1Grd03,oPn1Grd04,oDest,cDestino,oDispLeg,cDispLeg,oImpSel,cImpSel,dDataIni,dDataFim)

if SubStr(cTipOper,1,1) == "I" //Importacao
	oPn1Grd02:Show()
	
	oPn1Grd03:Hide()
	oPn1Grd04:Hide()
	
	cDispLeg := ""
	oDispLeg:nAt := 1
	oDispLeg:Refresh()
	
	cImpSel := ""
	oImpSel:nAt := 1
	oImpSel:Refresh()
elseif SubStr(cTipOper,1,1) == "E" //Exportacao
	oPn1Grd03:Show()
	
	oPn1Grd02:Hide()
	oPn1Grd04:Hide()
	
	cDestino := ""
	oDest:nAt := 1
	oDest:Refresh()
	
	cImpSel := ""
	oImpSel:nAt := 1
	oImpSel:Refresh()
else
	oPn1Grd02:Hide()
	oPn1Grd03:Hide()
	oPn1Grd04:Hide()
	
	cDestino := ""
	oDest:nAt := 1
	oDest:Refresh()
	
	cDispLeg := ""
	oDispLeg:nAt := 1
	oDispLeg:Refresh()
	
	cImpSel := ""
	oImpSel:nAt := 1
	oImpSel:Refresh()
endif

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ChgBox02 ³ Autor ³ Alberto Deviciente    ³ Data ³29/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ ChangeBox do combo "Importar para".                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ChgBox02(cDestino,oPn1Grd04,oImpSel,cImpSel)

if SubStr(cDestino,1,1) == "1" //1 - TOTVS SPED Service
	oPn1Grd04:Show()
else
	oPn1Grd04:Hide()
	
	cImpSel := ""
	oImpSel:nAt := 1
	oImpSel:Refresh()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³TsfShowHideºAutor  ³ Alberto Deviciente º Data ³ 01/Jul/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mostra ou Esconde objetos da tela da folder "Dispositivo" noº±±
±±º          ³passo 02 conforme parametrizacao na tela anterior (Passo 01)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TSF (Totvs Sped Fiscal)                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TsfShowHide(oWizDisp,cTipOper,cDestino,cImpSel,cDispLeg,oPnProtheu,oPnImpNFE,oPnImpTSS,oPnExpEFD,oPnExpSint,cTipOpeAnt,cDestinAnt,cImpSelAnt,cDisLegAnt,dDataIni,dDataFim,cFileLoad)
Local cMsgPrinc := ""

oPnProtheu:Hide()
oPnImpNFE:Hide()
oPnImpTSS:Hide()
oPnExpEFD:Hide()
oPnExpSint:Hide()

if SubStr(cTipOper,1,1) == "I" //Importacao
	if SubStr(cDestino,1,1) == "2" //Importacao para o Protheus
		
		//Descricao principal
		cMsgPrinc := "Esta opção permite a importação de dados de um arquivo TXT (no layout TSF) para a base de dados do Protheus."+CHR(13)+CHR(10)
		cMsgPrinc += "Informe o arquivo a ser importado para o Protheus."
		
		oPnProtheu:Show() //Exibe Painel Importacao Protheus
		
	elseif SubStr(cImpSel,1,1) == "1" //1 - Importar NFE
		
		//Descricao principal
		cMsgPrinc := "Informe os parâmetros abaixo para importação da NFE."
		
		oPnImpNFE:Show() //Exibe Painel Importacao NFE
		
	elseif SubStr(cImpSel,1,1) == "2" //2 - Importar TXT para o TSS
		
		//Descricao principal
		cMsgPrinc := "Esta opção permite a importação de dados de um arquivo TXT (no layout TSF) para a base de dados do TSS."+CHR(13)+CHR(10)
		cMsgPrinc += "Informe o arquivo a ser importado para o TSS."
		
		oPnImpTSS:Show() //Exibe Painel Importacao para o TSS
		
	endif
else //Exportacao
	if SubStr(cDispLeg,1,1) == "1" //Exportacao SPED Fiscal (EFD)
		
		//Descricao principal
		cMsgPrinc := "Esta opção permite a geração da Escrituração Fiscal Digital (no layout SPED) diretamente do TSS."+CHR(13)+CHR(10)
		cMsgPrinc += "Informe os parâmetros abaixo para geração do arquivo EFD (Escrituração Fiscal Digital)."
		
		oPnExpEFD:Show() //Exibe Painel Exportacao EFD
		
	elseif SubStr(cDispLeg,1,1) == "2" //Exportacao Sintegra
		
		//Descricao principal
		cMsgPrinc := "Esta opção permite a geração do arquivo magnético do Sintegra por meio de dados gravados na base de dados do TSS."+CHR(13)+CHR(10)
		cMsgPrinc += "Informe os parâmetros abaixo para geração do arquivo Sintegra."
		
		oPnExpSint:Show() //Exibe Painel Exportacao Sintegra

	endif
endif

oWizDisp:CHMSG:CCAPTION := cMsgPrinc


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza variaveis caso os parametros iniciais tenham sido alterados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cTipOpeAnt <> cTipOper .or. cDestinAnt <> cDestino .or. cImpSelAnt <> cImpSel .or. cDisLegAnt <> cDispLeg
	//Limpa os campos
	dDataIni := cToD("  /  /  ")
	dDataFim := cToD("  /  /  ")
	cFileLoad := ""
endif

//Guarda o ultimo valor
cTipOpeAnt	:= cTipOper
cDestinAnt 	:= cDestino
cImpSelAnt 	:= cImpSel
cDisLegAnt	:= cDispLeg

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImportFileºAutor  ³Cesar A. Bianchi    º Data ³  19/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida dados basicos antes de iniciar o processamento do TXTº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TSF - Fiscal                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImportFile(oPanel,cArqThread,cDestino,cFileLoad,cEmpPar,cFilPar,cMensagem)
Local lOk 		:= .T.
Local cMsg 		:= ""
Local lProtheus	:=	Substr(cDestino,1,1) == "2"
Local aRetorno 	:= {}

Default cEmpPar := "  "
Default cFilPar := "  "

//Valida o arquivo a ser importado
if !Empty(cFileLoad) .And. File(cFileLoad)
	if lProtheus
		if !Empty(cEmpPar) .and. !Empty(cFilPar)
		    cMsg := "Confirma a importação do arquivo TXT utilizando a Empresa: " + alltrim(cEmpPar) + " e Filial: " + cFilPar + " ?" +CHR(13)+CHR(10)
		    cMsg += "Os códigos de Empresa e Filial presentes no arquivo TXT serão desconsiderados."
		    lOk := .T.
		elseif 	Empty(cEmpPar) .and. Empty(cFilPar)
		    cMsg := "Confirma a importação dos dados utilizando a(s) Empresa(s) e Filia(s) presentes no arquivo TXT?" 
		    lOk := .T.
		elseif !Empty(cEmpPar) .and. Empty(cFilPar)	
			cMsg := "É necessário o preenchimento de uma Filial se for escolhida uma Empresa."
			lOk := .F.
		elseif Empty(cEmpPar) .and. !Empty(cFilPar)
			cMsg := "É necessário o preenchimento de uma Empresa se for escolhida uma Filial."
			lOk := .F.
		endif
		
		if lOk
			lOk := MsgYesNo(cMsg)
		else
			MsgInfo(cMsg)
		endif
	endif
	
	//Se Dados estao OK
	if lOk
		//Executa importacao do Arquivo
		aRetorno := LoadSPED(@cArqThread,cDestino,cFileLoad,cEmpPar,cFilPar,@cMensagem)
		if aRetorno[1]
			ShowLog(oPanel,cArqThread,cDestino,cFileLoad,cEmpPar,cFilPar,cMensagem)
		else
			if !empty(aRetorno[2])
				MyAviso("TOTVS SPED Fiscal",aRetorno[2],{"Ok"},3)
			endif
		endif
	endif
else
	MyAviso("TOTVS SPED Fiscal","Selecione um arquivo válido",{"Ok"},3)
endif

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImportNFE ºAutor  ³ Alberto Deviciente º Data ³ 02/Jul/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida dados basicos antes de iniciar o processamento da NFEº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TSF (Totvs Sped Fiscal)                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImportNFE(oPanel,cArqThread,cFileIN ,cFileLoad,cEmpPar,cFilPar,cMensagem,dDataIni,dDataFim)
Local aRetorno := {}

if Empty(dDataini) .Or. Empty(dDataFim)
	MyAviso("TOTVS SPED Fiscal","Preencha os parâmetros para geração",{"Ok"},3)
elseif dDataini > dDataFim
	MyAviso("TOTVS SPED Fiscal","A Data Final não pode ser menor que a Data Inicial.",{"Ok"},3)
else
	//Executa processamento da NFE
	aRetorno := LoadNFESped(@cArqThread,dDataIni,dDataFim,@cMensagem)
	if aRetorno[1]
		CursorWait()
		sleep(5000) //Aguarda 5 segundos para que o processo inicie antes de abrir a janela de LOG
		CursorArrow()
		ShowLog(oPanel,cArqThread,cFileIN,cFileLoad,cEmpPar,cFilPar,cMensagem)
	else
		if !empty(aRetorno[2])
			MyAviso("TOTVS SPED Fiscal",aRetorno[2],{"Ok"},3)
		endif
	endif	
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GerSintegrºAutor  ³ Alberto Deviciente º Data ³ 05/Jul/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida dados basicos antes de iniciar o processamento de    º±±
±±º          ³geracao do SINTEGRA.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TSF (Totvs Sped Fiscal)                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GerSintegr(oPanel,cFileLoad,cEmpPar,cFilPar,cArqThread,cMensagem,dDataini,dDataFim,cLayIN,cFinalid,cNatOper,cFileIN,cTipNot,cGerNFP,cGerInv,cGer60ID,cGer60R,cGer61R,cContato)
Local aDadSint 	:= {}
Local aRetorno 	:= {}

if Empty(dDataIni) .Or. Empty(dDataFim) .Or. Empty(cContato) .Or. Empty(cFileIN)
	MyAviso("TOTVS Sintegra","Preencha os parâmetros Data Inicial, Data Final, Contato e Arquivo Destino para geração.",{"Ok"},3)
elseif dDataini > dDataFim
	MyAviso("TOTVS Sintegra","A Data Final não pode ser menor que a Data Inicial.",{"Ok"},3)
else
	//Executa processamento do SINTEGRA
	Aadd(aDadSint,{cNatOper,cTipNot,cGerInv,cGer60ID,cGer60R,cGer61R,cGerNFP,cContato})
	aRetorno := ResultSint(@cArqThread, dDataini, dDataFim," "," ", cFinalid ,cLayIN ,cFileIN ,@cMensagem, aDadSint)
	if aRetorno[1]
		CursorWait()
		sleep(5000) //Aguarda 5 segundos para que o processo inicie antes de abrir a janela de LOG
		CursorArrow()
		ShowLog(oPanel,cArqThread,cFileIN,cFileLoad,cEmpPar,cFilPar,cMensagem)
	else
		if !empty(aRetorno[2])
			MyAviso("TOTVS Sintegra",aRetorno[2],{"Ok"},3)
		endif
	endif
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GeraEFD  ºAutor  ³ Alberto Deviciente º Data ³ 05/Jul/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica os parametros informados antes de iniciar a geracaoº±±
±±º          ³ da EFD.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TSF (Totvs Sped Fiscal)                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GeraEFD(oPanel,cFileLoad,cEmpPar,cFilPar,cArqThread,cMensagem,cDestino,dDataini,dDataFim,cPerfPar,cIndPar,cFinalPar,cLayPar,cFileUsr)
Local aRetorno := {}

if Empty(dDataini) .Or. Empty(dDataFim) .Or. Empty(cPerfPar) .Or. Empty(cIndPar) .Or. Empty(cFinalPar) .Or. Empty(cLayPar)
	MyAviso("TOTVS SPED Fiscal","Existem parâmetros não informados. Preencha os parâmetros para geração.",{"Ok"},3)
elseif dDataini > dDataFim
	MyAviso("TOTVS SPED Fiscal","A Data Final não pode ser menor que a Data Inicial.",{"Ok"},3)
else
	aRetorno := ResultSPED(@cArqThread,dDataini,dDataFim,cPerfPar,cIndPar,cFinalPar,cLayPar,cFileUsr,@cMensagem)
	if aRetorno[1]
		ShowLog(oPanel,cArqThread,cDestino,cFileLoad,cEmpPar,cFilPar,cMensagem)
	else
		if !empty(aRetorno[2])
			MyAviso("TOTVS SPED Fiscal",aRetorno[2],{"Ok"},3)
		endif
	endif
endif

Return
