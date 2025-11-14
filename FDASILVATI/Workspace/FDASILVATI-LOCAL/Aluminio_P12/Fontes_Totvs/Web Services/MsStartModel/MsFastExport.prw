#INCLUDE "MsFastExport.ch"
#INCLUDE "MsFastExport.ch"
#Include "Protheus.ch"

//Definicao para as colunas do array usado no objeto oBroTable
#Define TB_SEL 		01 
#Define TB_FILE		02
#Define TB_ROTINE	03
#Define TB_TAB		04
#Define TB_DESC		05
#Define TB_PREV		06
#Define TB_PATH		07
#Define TB_ITEM	{.F.,space(50),space(12),space(03),space(250),space(250),space(250)}
//
Function u_MsFastExport()
	MsFastExport()
	
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ MsFastExpณ Autor ณ Alexandre Silva       ณ Data ณ 02.10.2007 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao que exporta dados para um arquivo XML.                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ AP                                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function MsFastExport()
	local oWizard 	:= nil
	local oWsFsUp	:= nil
	local lRet		:= .t.	
	//"PNL_INSTRUCAO"
	oWizard := APWizard():New(STR0001/*<chTitle>*/,;  //"Instru็ใo"
									STR0002/*<chMsg>*/, STR0003/*<cTitle>*/, ;  //"Clique no botใo avan็ar para passar para o pr๓ximo passo."###"Fast Startup"
									STR0004+chr(13)+chr(10)+STR0005+chr(13)+chr(10)+ STR0006/*<cText>*/,;  //"Este assistente o auxiliarแ na exporta็ใo de tabelas para o Fast Startup."###"Certifique-se de haver conexใo com a internet antes de prosseguir."###"Este programa farแ acesso ao Portal de WebServices da Microsiga."
									{|| MsgRun( STR0007,STR0008,{|| lRet := StartWs(oWizard,@oWsFsUp)}), lRet}/*<bNext>*/, ; //"Conectando-se ao WebService..."###"Aguarde"
									{|| .t.}	/*<bFinish>*/,;
									/*<.lPanel.>*/, , ,/*<.lNoFirst.>*/)   
	//"PNL_DADOS"
	oWizard:NewPanel( STR0009/*<chTitle>*/,;   //"Prepara็ao dos dados"
						STR0010/*<chMsg>*/,;  //"Neste passo voce deverแ informar a conta or็amentแria a ser copiada." //"Informe o tipo de importa็ใo e a qual segmento os dados importados pertencem."
						{||.T.}	/*<bBack>*/, ;
						{||val_PrepDados(oWizard)}	/*<bNext>*/, ;
						{||.T.}	/*<bFinish>*/,;
						.T.		/*<.lPanel.>*/, ;
						{||Prep_Dados(oWizard,oWsFsUp)}	/*<bExecute>*/)
    //"PNL_ORIGEM"
	oWizard:NewPanel(STR0011/*<chTitle>*/,;  //"Sele็ใo de origem."
						 STR0012/*<chMsg>*/, ;  //"Por favor, selecione o tipo de conexใo, tabelas e local para exporta็ใo das tabelas ."
						 {||.T.}/*<bBack>*/, ;
						 {||Val_Dados(oWizard)}/*<bNext>*/, ;
						 {||.T.}/*<bFinish>*/,;
						 .T.	/*<.lPanel.>*/,;
						 {||Sel_Dados(oWizard)}/*<bExecute>*/)
	 //"PNL_GERACAO"
	oWizard:NewPanel( STR0013/*<chTitle>*/,;   //"Gera็ใo dos arquivos"
						STR0014/*<chMsg>*/,;  //"Neste passo voce deverแ informar a conta or็amentแria a ser copiada." //"Executando as tarefas de exporta็ใo, por favor, aguarde..."
						{||.T.}	/*<bBack>*/, ;
						{||.F.}	/*<bNext>*/, ;
						{||.T.}	/*<bFinish>*/,;
						.T.		/*<.lPanel.>*/, ;
						{||upLoadXMLData(oWizard)}	/*<bExecute>*/)
						
	oWizard:Activate( .T./*<.lCenter.>*/,;
						 {||.T.}/*<bValid>*/, ;
						 {||onIniWiz(oWizard)}/*<bInit>*/, ;
						 {||.T.}/*<bWhen>*/)

Return .t.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณonIniWiz  บAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEvento do INI Wizard.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpO = Objeto Wizard.                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function onIniWiz(oWizard)
	//Nomeando os paineis
	oWizard:oMPanel[1]:cName := "PNL_INSTRUCAO"
	oWizard:oMPanel[2]:cName := "PNL_DADOS"	
	oWizard:oMPanel[3]:cName := "PNL_ORIGEM"	
	oWizard:oMPanel[4]:cName := "PNL_GERACAO"	
	
return .t.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณStartWs   บAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInicia o servico de WebService.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpO = Objeto Wizard.                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function StartWs(oWizard,oWs)
	local lRet		:=	.t.	
		
	//Iniciando o WebService
	oWs	:=	FsUpLoadWs()

	if ! oWs:HandShake()
		msgAlert(STR0015) //"Erro na inicializa็ใo do WebService. Verifique sua conexใo com a internet e tente novamente."
		lRet := .f.
	endif	

return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณupLoadXmlDบAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz o carregamento do XML. No WebServe.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpO = Objeto Wizard.                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function upLoadXMLData(oWizard)
  	local oFont		:=	TFont():New("Arial",,,,.T.,,,14,.T.,,,,,,,)
	local oDlg 		:=	oWizard:oMPanel[oWizard:nPanel] 
	local oGauge 	:=	FsUpGetObjByName(oDlg,"PROG_BAR")  	
	local oGaugeItem:=	nil
	local oMsgExec	:=	nil
  	
	if Valtype(oGauge) == "U"
		oGaugeItem		:=	TMeter():New( 0, 0,{||0},100,oDlg,__DlgWidth(oDlg),10)//, /*<.update.>*/,;
		oGaugeItem:cName:= 	"PROG_BAR_ITEM"
		oGaugeItem:Align:= CONTROL_ALIGN_BOTTOM		

		oMsgExec		:=	TSay():New(0,0,{||STR0016},oDlg,,,,,,.t.,,,__DlgWidth(oDlg)*.20,0)  //"Iniciando processamento..."
		oMsgExec:cName	:=	"MSG_BAR_ITEM"
		oMsgExec:Align 	:=	CONTROL_ALIGN_BOTTOM

		oGauge			:=	TMeter():New( 0, 0,{||0},100,oDlg,__DlgWidth(oDlg),10)//, /*<.update.>*/,;
		oGauge:cName	:= 	"PROG_BAR"
		oGauge:Align	:= CONTROL_ALIGN_BOTTOM		

		oMsgExec		:=	TSay():New(0,0,{||STR0016},oDlg,,,,,,.t.,,,__DlgWidth(oDlg)*.20,0)  //"Iniciando processamento... "
		oMsgExec:cName	:=	"MSG_EXPORTACAO"
		oMsgExec:Align 	:=	CONTROL_ALIGN_BOTTOM

		oMsgExec		:=	TSay():New(0,0,{||STR0018},oDlg,,oFont,,,,.t.,rgb(0,0,255),,__DlgWidth(oDlg)*.20,0)  //"Tarefa: "
		oMsgExec:Align 	:=	CONTROL_ALIGN_BOTTOM
	endif

	oWizard:oBack:lReadOnly		:=	.t.
	oWizard:oFinish:lReadOnly	:=	.t. 
	oWizard:oCancel:lReadOnly	:=	.t. 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExecuta a exporta็ใo.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ExpData(oWizard)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFinalizando a exporta็ao.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oWizard:oBack:lReadOnly		:=	.f.
	oWizard:oFinish:lReadOnly	:=	.f.
	oWizard:oCancel:lReadOnly	:=	.f.
	
return  .t.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณPrep_DadosบAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem da preparacao dos Dados.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpO = Objeto Wizard.                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Prep_Dados(oWizard,oWs)
	local oDlg 		:=	oWizard:oMPanel[oWizard:nPanel] 
	local oCmbSeg	:=	FsUpGetObjByName(oDlg,"CMB_SEGMENTO")
	local aSegmento	:=	{}
	local aExpType	:=	{STR0019,STR0020,STR0021} //"1=Selecione o modo de importa็ใo"###"2=Via Rotina automแtica"###"3=Direto na tabela"
	local aIdioma	:=	{"POR=Portugu๊s","SPA=Espanhol","ING=Ingl๊s"}
  	local oLabel	:=	nil
	local oCmbOption:=	nil  	
	local oPnlLayout:=	nil
	local oCmbExpTyp:=	nil
	local oCmbIdioma:=	nil
  	local cCmbOpt	:=	"" 
  	local cCmbSeg	:=	"" 
  	local cCmbIdioma:=	"" 
  	local lOk		:=	.f.
  	local nX		:=	0

	if valType(oWs) == "O"
		lOk :=  oWs:BrwGroup()
		if lOk
			if valType(oCmbSeg) == "U"
				For nX := 1 To Len(oWs:oWSBRWGROUPRESULT:OWSGENERICSTRUCT)
					aadd(aSegmento,oWs:oWSBRWGROUPRESULT:OWSGENERICSTRUCT[nX]:cCode+"="+oWs:oWSBRWGROUPRESULT:OWSGENERICSTRUCT[nX]:cDescription)
				Next nX
				//Segmento
				oPnlLayout 			:= TPanel():New(0,0,,oDlg,,,,,,__DlgWidth(oDlg),__DlgHeight(oDlg)*.09,.F.,.F.)
				oPnlLayout:Align 	:=	CONTROL_ALIGN_TOP
	
				oLabel				:= TSay():New(0,0,{||STR0022},oPnlLayout,,,,,,.t.,,,__DlgWidth(oPnlLayout)*.20,0)  //"Segmento: "
				oLabel:Align		:= CONTROL_ALIGN_LEFT		
	
				oCmbOption			:=	TComboBox():New(0,0,{|u|if(PCount()>0,cCmbSeg:=u,cCmbSeg)},aSegmento,(__DlgWidth(oPnlLayout)*.79),0,oPnlLayout,,,,,,.T.,,,,,,,,,)
				oCmbOption:cName	:= 	"CMB_SEGMENTO"
				oCmbOption:Align 	:=	CONTROL_ALIGN_LEFT			
				//Idioma
				oPnlLayout 			:= TPanel():New(0,0,,oDlg,,,,,,__DlgWidth(oDlg),__DlgHeight(oDlg)*.09,.F.,.F.)
				oPnlLayout:Align 	:=	CONTROL_ALIGN_TOP
	
				oLabel				:= TSay():New(0,0,{||STR0023},oPnlLayout,,,,,,.t.,,,__DlgWidth(oPnlLayout)*.20,0)  //"Idioma: "
				oLabel:Align		:= CONTROL_ALIGN_LEFT		
					
				oCmbIdioma			:=	TComboBox():New(0,0,{|u|if(PCount()>0,cCmbIdioma:=u,cCmbIdioma)},aIdioma,(__DlgWidth(oPnlLayout)*.79),0,oPnlLayout,,,,,,.T.,,,,,,,,,)
				oCmbIdioma:cName	:= 	"CMB_IDIOMA"
				oCmbIdioma:Align 	:=	CONTROL_ALIGN_LEFT
				//Tipo da importacao
				oPnlLayout 			:= TPanel():New(0,0,,oDlg,,,,,,__DlgWidth(oDlg),__DlgHeight(oDlg)*.09,.F.,.F.)
				oPnlLayout:Align 	:=	CONTROL_ALIGN_TOP
	
				oLabel				:= TSay():New(0,0,{||STR0024},oPnlLayout,,,,,,.t.,,,__DlgWidth(oPnlLayout)*.20,0)  //"Tipo de importacao: "
				oLabel:Align		:= CONTROL_ALIGN_LEFT		
					
				oCmbExpTyp			:=	TComboBox():New(0,0,{|u|if(PCount()>0,cCmbOpt:=u,cCmbOpt)},aExpType,(__DlgWidth(oPnlLayout)*.79),0,oPnlLayout,,,,,,.T.,,,,,,,,,)
				oCmbExpTyp:cName	:= 	"CMB_IMPTYPE"
				oCmbExpTyp:Align 	:=	CONTROL_ALIGN_LEFT			
			endif	
		else
			msgAlert(STR0025) //"Nใo foi possํvel fazer o carregamento dos segmentos. Verifique o cadastro de segmentos e sua conexใo com a internet."
			oWizard:SetFinish()			
		EndIf
	else
		msgAlert(STR0026)	 //"A conexใo com o WebService nใo ้ vแlida. Verifique se o servi็๕ esta disponivel, e sua conexใo com a internet ้ vแlida."
		oWizard:SetFinish()					
	EndIf	

return lOk

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณsel_Dados บAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem da selecao de dados.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpO = Objeto Wizard.                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Sel_Dados(oWizard)
	local oDlg		:= oWizard:oMPanel[oWizard:nPanel] 
	local cImpType	:= alltrim(FsUpObjValue(FsUpGetObjByName(oDlg,"CMB_IMPTYPE")))
	local cDirAtu	:= SPACE(255)
	local cCmbTab	:= "1"
	local aIteCmb 	:= {STR0017,STR0056}//STR0003
	local oBroTable	:= FsUpGetObjByName(oDlg,"BRO_TABLES")
	local oOk 		:= nil
	local oNo 		:= nil
	local oCmbOption:= nil
	local oPnlCmbTab:= nil
	local oCmbTab	:= nil	
	local oPnlTab	:= nil	
	local oLblSep	:= nil
	local oPnlDir	:= nil
	local oPnlBtn	:= nil
	local oPnlSepar	:= nil	 
	local oPnlDesk	:= nil
	local oTmpCol	:= nil
	local aArea		:= getArea()
	local lNewWind	:= Valtype(oBroTable) == "U"

	//Limpa todos os objetos para recriar.
	oDlg:freeChildreen()	

	oOk	:= loadBitmap(GetResources(),'lbtik')
	oNo	:= loadBitmap(GetResources(),'lbno')
	oPnlDesk		:= TPanel():New(0,0,,oDlg,,,,,,__DlgWidth(oDlg),__DlgHeight(oDlg),.F.,.F.)

	//Separador
	oPnlSepar		:= TPanel():New(0,0,,oPnlDesk,,,,,,0,__DlgHeight(oDlg)*.03,.F.,.F.)
	oPnlSepar:Align	:= CONTROL_ALIGN_TOP

	oPnlCmbTab := TPanel():New(0,0,,oPnlDesk,,,,,,__DlgWidth(oDlg),__DlgHeight(oDlg)*.09,.F.,.F.)
	oPnlCmbTab:Align 	:=	CONTROL_ALIGN_TOP

	oCmbOption			:=	TComboBox():New(0,0,{|u|if(PCount()>0,cCmbTab:=u,cCmbTab)},aIteCmb,(__DlgWidth(oDlg)*.99),0,oPnlCmbTab,,,,,,.T.,,,,,,,,,)
	oCmbOption:cName	:= 	"CMB_TABLE"
	oCmbOption:Align 	:=	CONTROL_ALIGN_LEFT
	oCmbOption:bChange 	:=	{||onCmbOptionChange(oDlg,cCmbTab)}

	//Separador
	oPnlSepar		:= TPanel():New(0,0,,oPnlDesk,,,,,,0,__DlgHeight(oDlg)*.03,.F.,.F.)
	oPnlSepar:Align	:= CONTROL_ALIGN_TOP
		
	//Tabela
	oPnlTab 	  	:= TPanel():New(0,0,,oPnlDesk,,,,,,0,__DlgHeight(oDlg)*.75,.F.,.F.)
	oPnlTab:Align 	:= CONTROL_ALIGN_TOP                               
	//
	oBroTable 	   			:= TCBrowse():New(0,0,__DlgWidth(oDlg),0,,,,oPnlTab,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oBroTable:cName			:= "BRO_TABLES"
	oBroTable:Align 		:=	CONTROL_ALIGN_LEFT
//	oBroTable:Cargo		:= {||brEdiCel(oBroTable)}
	oBroTable:bLDblClick	:= {||brEdiCel(oBroTable,oDlg)}
   	oBroTable:bHeaderClick	:= {||onBroHeadClic(oBroTable)}	  
	//Array de inicializacao
	oBroTable:SetArray({TB_ITEM})
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDefini็ใo das colunasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//Coluna Sele็ใo
	oTmpCol				:= TCColumn():New("",{||if(oBroTable:aArray[oBroTable:nAt,TB_SEL],oOK,oNo)},,,,,10,.t.)
	oBroTable:AddColumn(oTmpCol)//"Campo"
	//Coluna de Tabela
	oTmpCol				:= 	TCColumn():New(STR0058	,{||oBroTable:aArray[oBroTable:nAt,TB_FILE]},,,,,70,.f.)
	oBroTable:AddColumn(oTmpCol)
	if cImpType == "2"
		//Coluna Rot. autom.
		oTmpCol				:=	TCColumn():New(STR0027	,{||oBroTable:aArray[oBroTable:nAt,TB_ROTINE]},,,,,70,.f.) //"Rot. automatica"
		oTmpCol:lEdit		:=	.t.
		oTmpCol:bValid		:=	{||valColRotina(oBroTable,oDlg)}
		oTmpCol:cPicture	:=	replicate("!",len(TB_ITEM[TB_ROTINE]))
		oBroTable:AddColumn(oTmpCol)		
	endif
	//Coluna Tabela
	oTmpCol				:=	TCColumn():New(STR0028	,{||oBroTable:aArray[oBroTable:nAt,TB_TAB]},,,,,70,.f.) //"Tabela"
	oTmpCol:lEdit		:=	.t.
	oTmpCol:bValid		:=	{||valColTable(oBroTable,oDlg)}
	oTmpCol:cPicture	:=	replicate("!",len(TB_ITEM[TB_TAB]))
	oBroTable:AddColumn(oTmpCol)
	//Coluna Descricao
	oTmpCol				:=	TCColumn():New(STR0029	,{||oBroTable:aArray[oBroTable:nAt,TB_DESC]},,,,,70,.f.) //"Descri็ใo"
	oTmpCol:lEdit		:=	.t.
	oTmpCol:bValid		:=	{||.t.}
	oTmpCol:cPicture	:=	replicate("X",len(TB_ITEM[TB_DESC]))
	oBroTable:AddColumn(oTmpCol)
	//Coluna Arq.Preview
	oTmpCol				:=	TCColumn():New(STR0030,{||oBroTable:aArray[oBroTable:nAt,TB_PREV]},,,,,70,.f.) //"Arq. Modelo"
	oBroTable:AddColumn(oTmpCol)

	//Separador
	oPnlSepar		:= TPanel():New(0,0,,oPnlDesk,,,,,,0,__DlgHeight(oDlg)*.02,.F.,.F.)
	oPnlSepar:Align	:= CONTROL_ALIGN_TOP

	//Local para gravacao
	oPnlDir 		:= TPanel():New(0,0,,oPnlDesk,,,,,,__DlgWidth(oDlg),__DlgHeight(oDlg)*.08,.F.,.F.)		
	oPnlDir:Align	:= CONTROL_ALIGN_TOP

	oLblLocal		:= TPanel():New(0,0,,oPnlDir,,,,,,__DlgWidth(oDlg)*.90,__DlgHeight(oDlg)*.10,.F.,.F.)
	oLblLocal:Align := CONTROL_ALIGN_LEFT

	oLblDir			:= TSay():New(0,0,{||STR0057},oLblLocal,,,,,,.t.,,,__DlgWidth(oLblLocal)*.25,0) //"Local: "
	oLblDir:Align 	:= CONTROL_ALIGN_LEFT		

	oGetDir			:= TGet():New(0,0,bSetGet(cDirAtu),oLblLocal,__DlgWidth(oLblLocal),0,,/*"<{ValidFunc}>"*/,,,,,,,,,/*<{uWhen}>*/)
	oGetDir:Align 	:= CONTROL_ALIGN_LEFT
	oGetDir:cName	:= "GET_DIRETORIO"
	
	oBtnDir 		:=  TButton():New(0,0,"...",oPnlDir,{||cDirAtu := cGetDir()}/*<{uAction}>*/,20,10,,,,,,,, /*<{WhenFunc}>*/,/*<{uValid}>*/)
	oBtnDir:Align 	:=	CONTROL_ALIGN_RIGHT

	
return .t.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณonBroHeadCบAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Metodo executado no clique do cabecalho.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL = true						                          ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function onBroHeadClic(oBrowse)
	local aItens	:=	oBrowse:aArray   
	local nItem		:=	0
	local lMarkAll	:=	.f.
	
	if len(aItens) > 0
		lMarkAll :=	! aItens[1,1]
		for nItem := 1 to len(aItens)
			aItens[nItem,1] := lMarkAll
		next nItem
		oBrowse:Refresh()
	endif

return .t.

/*฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณbrEdiCel  ณ Autor ณ Alexandre Silva       ณ Data ณ30.07.2006 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณFuncao para editcao das celulas							   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpO2: Browse com os itens.                                  ณฑฑ
ฑฑณ          ณExpA1: Array com os valores                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณNenhum                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Generico                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function brEdiCel(oBrowse,oDlg)
	local cImpType	:=	alltrim(FsUpObjValue(FsUpGetObjByName(oDlg,"CMB_IMPTYPE")))
	local nColPos	:=	oBrowse:nColPos
	local cPict		:=	oBrowse:aColumns[nColPos]:cPicture
	local cPdfFile	:=	""
	local nColPrev	:=	TB_PREV + iif(cImpType=="3",-1,0)
	local nRowPos	:=	oBrowse:nAt
	local aItens	:=	oBrowse:aArray   
	local aTmpEdit	:=	aItens
	local aLinhas	:=	{}
	local lEdit		:=	oBrowse:aColumns[nColPos]:lEdit
	local bValid	:=	oBrowse:aColumns[nColPos]:bValid

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe tabela, cria um array temporario, para a edicao poder funcionar adequadamente.ณ
	//ณDeve ser corrigido caso se altere o array de itens principal.                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if cImpType == "3"
		aTmpEdit := aClone(aItens) 		
        aEval(aTmpEdit,{|aLinhas |aDel(aLinhas,TB_ROTINE),aSize(aLinhas,6)})
	endif
	
	if nColPos == TB_SEL .or. nColPos == TB_FILE
		aItens[nRowPos,TB_SEL] := ! aItens[nRowPos,TB_SEL]
		if aItens[nRowPos,TB_SEL]
			oBrowse:DrawSelect()
		endif
	elseif(nColPos == nColPrev)
		cPdfFile:=cGetFile("PDF (*.pdf)|*.pdf",STR0031,0,"",.T.,GETF_LOCALHARD+GETF_LOCALFLOPPY) //"Selecione o modelo"
		if empty(cPdfFile)
			cPdfFile := "..."
		endif			
		aItens[nRowPos,TB_PREV] := cPdfFile	
	else
		if lEdit
		   	lEditCell(@aTmpEdit,oBrowse,cPict,nColPos,/*cF3*/,/*lEnabled*/,bValid)
			if cImpType == "3"
				aEval(aTmpEdit,{|aLinhas,nPos| aItens[nPos,TB_TAB]:=aLinhas[3], aItens[nPos,TB_DESC]:=aLinhas[4]})
				oBrowse:aArray  := aItens
				oBrowse:refresh()
			endif
		endif
	endif
	
return .f.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณvalColRotiบAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a digitacao da rotina na Browse.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpO = Objeto browse esperado.                              ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function valColRotina(oBrowse, oDlg)
	local nRowPos	:=	oBrowse:nAt
	local cActCell	:=	"M->CELL"+StrZero(nRowPos,6)
	local cValCell	:=	&cActCell
	local lValid	:=	.t.
	
	if ! FindFunction(cValCell)
		msgAlert(STR0032  + cValCell + STR0033) //"A rotina"###"nใo foi encontrada no rpo."
		lValid	:=	.f.
	endif
	
return lValid

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณvalColTablบAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a digitacao da rotina na Browse.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpO = Objeto browse esperado.                              ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function valColTable(oBrowse, oDlg)
	local nRowPos	:=	oBrowse:nAt
	local cActCell	:=	"M->CELL"+StrZero(nRowPos,6)
	local cValCell	:=	&cActCell
	local lValid	:=	.t.
	
	SX2->(dbSetOrder(1))		
	if ! SX2->(dbSeek(cValCell))
		msgAlert(STR0034  + cValCell + STR0035) //"A tabela "###" nใo foi encontrada no dicionแrio de dados."
		lValid := .f.
	elseif empty(SX2->(X2_UNICO))
		msgAlert(STR0034  + cValCell + STR0036) //"A tabela "###" nใo possui chave ๚nica de indice."
		lValid := .f.		
	endif

return lValid

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณval_Dados บAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida todos os dados digitado na Browse.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpO = Objeto Wizard.                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function val_Dados(oWizard)
	local oPnlOrig	:=	FsUpGetPnlByName(oWizard	,"PNL_ORIGEM")
	local oBrowse	:=	FsUpGetObjByName(oPnlOrig	,"BRO_TABLES")
	local cDirAtu	:= 	alltrim(FsUpObjValue(FsUpGetObjByName(oPnlOrig,"GET_DIRETORIO")))
	local cImpType	:=	alltrim(FsUpObjValue(FsUpGetObjByName(oPnlOrig,"CMB_IMPTYPE")))	
	local aItens	:=	oBrowse:aArray
	local aLinha	:=	{}
	local nItem		:=	0 
	local lValid	:=	.t.
	local lExitSel	:=	.f.

	if cImpType	== "3"
		SX2->(dbSetOrder(1))		
	endif

	for nItem := 1 to len(aItens)
		aLinha	:=	aItens[nItem]
		if aLinha[TB_SEL]
			lExitSel := .t.
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณValidacao depende do tipo da importacao.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if cImpType	== "2"
		        if empty(aLinha[TB_ROTINE])
		        	MsgAlert(STR0037 + alltrim(str(nItem))) //"Por favor, preencha o campo Rotina Automแtica na linha "
					return .f.
				elseif ! FindFunction(aLinha[TB_ROTINE])
		        	MsgAlert(STR0038 + alltrim(str(nItem)) + STR0039) //"A rotina na linha "###" nใo fui encontrada no RPO."
					return .f.
				endif					
			else
				if empty(SX2->(X2_UNICO))
					msgAlert(STR0042 + " " + alltrim(str(nItem)) + STR0044) //"A tabela na linha "###"nใo possui chave ๚nica de indice."
					return .f.
				endif					
			endif			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณValidacao em comum.                     ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	        if Empty(aLinha[TB_DESC])
	        	MsgAlert(STR0040 + alltrim(str(nItem)))         //"Por favor, preencha o campo Descri็ใo na linha: "
				return .f.
	        elseif empty(aLinha[TB_TAB])
	        	MsgAlert(STR0041 + alltrim(str(nItem))) //"Por favor, preencha o campo tabela na linha "
				return .f.
			elseif ! SX2->(dbSeek(aLinha[TB_TAB]))
	        	MsgAlert(STR0042 + alltrim(str(nItem)) + STR0043) //"A tabela na linha "###" nใo fui encontrada no dicionแrio."
				return .f.
			endif			
		endif			
	next nItem
	
	if ! lExitSel
		msgAlert(STR0045) //"Voc๊ deve selecionar pelo menos um item para exporta็ใo."
		return .f.
	endif

	//Correcao da barra de endere็o.
	if ! (right(alltrim(cDirAtu),1) == "\")  
		cDirAtu += "\"
	endif

	if ! lExisteDir(cDirAtu) .and. lValid 
		msgAlert(STR0046) //"O local de grava็ใo informado nใo ้ vแlido."
		return .f.
	endif

return lValid

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณval_PrepDaบAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida da preparacao dos dados.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpO = Objeto Wizard.                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function val_PrepDados(oWizard)
	local oPnlOrig	:=	FsUpGetPnlByName(oWizard	,"PNL_DADOS")	 
  	local cOpcSele	:= 	alltrim(FsUpObjValue(FsUpGetObjByName(oPnlOrig,"CMB_SEGMENTO")))
	local cImpType	:=	alltrim(FsUpObjValue(FsUpGetObjByName(oPnlOrig,"CMB_IMPTYPE")))
  	local lRet		:=	.f.
  	
	if empty(cOpcSele) 
		msgAlert(STR0047) //"Por favor, selecione um segmento para prosseguir."
	elseif cImpType == "1"
		msgAlert(STR0048)	 //"Por favor, selecione um tipo de importa็ใo."
	else
		lRet	:= .t.	
	endif
  	
return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณcGetDir   บAuthor ณAlexandre Silva     บ Date ณ  17/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Adiciona as tabelas do sistema na combo para selecao       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpC = Nome do local selecionado                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ AP                                                         ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static function cGetDir()
	local cDirAtu := cGetFile("",STR0010,0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY) 	 //"Seleciona o local para grava็ใo"
return cDirAtu	

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ ExpData   ณ Autor ณ Alexandre Silva      ณ Data ณ 21.08.2007 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao de exportacao das tabelas do first para XML.          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ AP                                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ExpData(oWizard)
	local oPnlOrig	:=	FsUpGetPnlByName(oWizard	,"PNL_ORIGEM")
	local oBroTable :=	FsUpGetObjByName(oPnlOrig	,"BRO_TABLES")
	local oGauge	:=	FsUpGetObjByName(oPnlOrig	,"PROG_BAR")
	local oMsgExp	:=	FsUpGetObjByName(oPnlOrig	,"MSG_EXPORTACAO")
	local oMsgItem	:=	FsUpGetObjByName(oPnlOrig	,"MSG_BAR_ITEM")
	local oPnlPrepD	:=	FsUpGetPnlByName(oWizard	,"PNL_DADOS")
	local cCmdSeg	:=	alltrim(FsUpObjValue(FsUpGetObjByName(oPnlPrepD	,"CMB_SEGMENTO")))
	local cImpType	:=	alltrim(FsUpObjValue(FsUpGetObjByName(oPnlPrepD	,"CMB_IMPTYPE")))
	local cDirAtu	:= 	alltrim(FsUpObjValue(FsUpGetObjByName(oPnlOrig	,"GET_DIRETORIO")))
	local cOpcSele	:= 	alltrim(FsUpObjValue(FsUpGetObjByName(oPnlOrig	,"CMB_TABLE")))
	local cIdioma	:= 	alltrim(FsUpObjValue(FsUpGetObjByName(oPnlOrig	,"CMB_IDIOMA")))
	local cFileName := 	""
	local cArq		:= 	""
	local cAlias	:= 	""
	local cXmlFile	:=	""
	local cTipoImp	:=	iif(cImpType == "3","2","1")
	local aTblSel	:= 	oBroTable:aArray
	local nX 		:= 	0	
	local nTotBar	:=	0
	local bErro 	:= 	ErrorBlock({|e|  tErro(e)})
	local lRetXml	:=	.f.

	//Correcao da barra de endere็o.
	if ! (right(cDirAtu,1) == "\")  
		cDirAtu += "\"
	endif

	if chkDir(cDirAtu) 
		oGauge:nTotal := 100
		nTotBar	:=	Len(aTblSel) * 2
		oGauge:Show()
		for nX := 1 to len(aTblSel)
			if aTblSel[nX][TB_SEL]
		        if cOpcSele == "2"//Processando os arquivos DBF
					cArq	:= aTblSel[nX][TB_PATH]
					cAlias	:= aTblSel[nX][TB_FILE]
					Begin Sequence
						Use &(cArq) Alias &(cAlias) New Shared Via "DBFCDX"
					End Sequence
					ErrorBlock(bErro)
		        elseif cOpcSele == "3"
		        endif
				
				oMsgExp:cCaption := STR0049 + cAlias + ".xml" //"Criando o arquivo "
				oMsgItem:cCaption := STR0050 + cArq //"Processando arquivo: "
				oGauge:Set( ((nX*2-1)*100)/nTotBar )

				if cImpType == "2"
					lRetXml	:=	doTxtMSAutoXML(oPnlOrig,cAlias,aTblSel[nX][TB_ROTINE],allTrim(aTblSel[nX,TB_TAB]))
				elseif cImpType == "3"
					lRetXml	:= doTxtMSSincXML(oPnlOrig,cAlias,allTrim(aTblSel[nX,TB_TAB]))
				else
					lRetXml	:=	.f.
				endif				
				 //Fechando o arquivo que estava aberto;				
				use
				oGauge:Set( ((nX*2)*100)/nTotBar )
				oMsgExp:cCaption := STR0051 + cAlias+".xml" //"Fazendo o upload do arquivo "
				cXmlFile := cDirAtu+cAlias+".xml"

				if lRetXml 
					FsUpAddModel("",cCmdSeg,"",aTblSel[nX][TB_ROTINE],"",aTblSel[nX][TB_DESC],cXmlFile,;
								aTblSel[nX][TB_PREV],cIdioma,aTblSel[nX][TB_TAB],cTipoImp)
				endif					
			endif
			oMsgItem:cCaption := STR0052 //"Aguarde..."
			oGauge:Set( ((nX*2)*100)/nTotBar )
		next nX
	else
		return .f.	
	endif
	oMsgExp:cCaption := STR0053 //"Exporta็ใo finaliza."
	oMsgItem:cCaption := STR0053 //"Exporta็ใo finaliza."
	oGauge:Set(100)
	processMessages()	

Return .t.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณtErro     บAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTratamento do erro de processamento                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Static Function tErro(e)
	conout(e:DESCRIPTION)
return .t.	

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณoNewXMLRooบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria um novo objeto de xml.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpN=Apontador para o arquivo.                              ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function oNewXMLRoot(oPnlOrig)
	local oMSDoc	:= TBIXMLNode():New("MsDoc")
	local cImpType	:= alltrim(FsUpObjValue(FsUpGetObjByName(oPnlOrig,"CMB_IMPTYPE")))
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSetando o no MSDoc.           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if cImpType == "2"
		oMSDoc:oAddChild(TBIXMLNode():New("GlobalDocumentFunctionCode","MS_AUTO"))
	elseif cImpType == "3"
		oMSDoc:oAddChild(TBIXMLNode():New("GlobalDocumentFunctionCode","MS_SYNC"))
	endif	
	
	oMSDoc:oAddChild(TBIXMLNode():New("DocVersion"		,"1.0.2"))
	oMSDoc:oAddChild(TBIXMLNode():New("DocDateTime"		,Dtoc(MsDate())+' '+Time()))
	oMSDoc:oAddChild(TBIXMLNode():New("DocIdentifier"	,"")) 
	oMSDoc:oAddChild(TBIXMLNode():New("DocCompany"		,"")) 
	oMSDoc:oAddChild(TBIXMLNode():New("DocBranch"		,"")) 

return oMSDoc

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณdoMSAutoXMบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a exportacao das tabelas do sistema para um arquivo XML.บฑฑ
ฑฑบ          ณpadrao MS_AUTO.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1:Endereco do arquivo texto.                            ณฑฑ
ฑฑณ          ณExpC2:Nome da tabela para exportacao                        ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se gravar.                                         ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function doMSAutoXML(oDlg,oXML,cTable,cRoutina)
	local aTblStru	:=	&(cTable)->(dbStruct())
	local nTotFld	:=	len(aTblStru)
	local cDirAtu	:=	alltrim(FsUpObjValue(FsUpGetObjByName(oDlg,"GET_DIRETORIO")))
	local cFldValue	:=	""
	local cFldType	:=	""
	local oMessage	:=  oXML:oChildByName("Message")
	local oXMLFile	:=	MsExpTxtFile():New()	
	local oGauge	:=	FsUpGetObjByName(oDlg,"PROG_BAR_ITEM")
	local oMsgItem	:=	FsUpGetObjByName(oDlg,"MSG_BAR_ITEM")
	local nItem		:=	1
	local nField	:=	0
		
	dbSelectArea(cTable) 
	dbGoTop()    
	oGauge:nTotal := RecCount()
	oGauge:Show()

	oMsAuto		:= nil
	oParameter	:= nil
	oParamColl	:= nil
	oDataColl	:= nil
	do while ! eof()
		nField := 1
		oGauge:Set(nItem++)
		oMsAuto		:=	oMessage:oAddChild(TBIXMLNode():New("MS_AUTO"))
		oParameter	:=	oMsAuto:oAddChild(TBIXMLNode():New("Parameters"))
		oParamColl	:=	oParameter:oAddChild(TBIXMLNode():New("ParametersCollection"))
		oDataColl	:=	oParamColl:oAddChild(TBIXMLNode():New("DataCollection"))
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSetando o no MSAuto.          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
		oMsAuto:oAddChild(TBIXMLNode():New("Identifier"		,"01")) 
		oMsAuto:oAddChild(TBIXMLNode():New("RoutineCode"	,alltrim(cRoutina))) 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSetando o no oDataColl.       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		oParamColl::oAddChild(TBIXMLNode():New("DataType"	,"A")) 
		oParamColl::oAddChild(TBIXMLNode():New("DataValue"	,"")) 
		oParamColl::oAddChild(TBIXMLNode():New("FormatType"	,"")) 

	    for nField := 1 to nTotFld
			cFldValue	:=	cBIStr(fieldGet(nField)) 
			cFldType	:=	alltrim(aTblStru[nField,2])
			
			if ! empty(cFldValue) .and. ! (cFldType == "N" .and. alltrim(cFldValue)=="0")
				oData	:=	oDataColl:oAddChild(TBIXMLNode():New("Data"))
				oData:oAddChild(TBIXMLNode():New("FieldName",alltrim(aTblStru[nField,1])))
				oData:oAddChild(TBIXMLNode():New("FieldData",alltrim(cFldValue)))
				oData:oAddChild(TBIXMLNode():New("FieldType",cFldType))			
			endif
	    next nField
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIndetificacao de como sera executado a rotina automatica.  			 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		oParamColl := oParameter:oAddChild(TBIXMLNode():New("ParametersCollection"))
		oParamColl:oAddChild(TBIXMLNode():New("DataType"	,"N"))
		oParamColl:oAddChild(TBIXMLNode():New("DataValue"	,"3")) 	
		oParamColl:oAddChild(TBIXMLNode():New("FormatType"	,"N")) 

		dbskip()
	enddo
	oMsgItem:cCaption := STR0054 //"Criando o arquivo XML. Esta tarefa pode levar alguns minutos."
	oXMLFile:cFileName(cDirAtu+cTable+".xml")
	
	if oXMLFile:lCreateFile()
		oXML:XMLFile(,.t.,"ISO-8859-1",,oXmlFile)
		oXMLFile:lCloseFile()
	endif
	
return .t.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณdoMSSincXMบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a exportacao das tabelas do sistema para um arquivo XML.บฑฑ
ฑฑบ          ณpadrao MS_SYNC.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1:Endereco do arquivo texto.                            ณฑฑ
ฑฑณ          ณExpC2:Nome da tabela para exportacao                        ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se gravar.                                         ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function doMSSincXML(oDlg,oXML,cTable,cSXTable)
	local aTblStru	:=	&(cTable)->(dbStruct())
	local nTotFld	:=	len(aTblStru)
	local nItem		:=	1
	local cDirAtu	:=	alltrim(FsUpObjValue(FsUpGetObjByName(oDlg,"GET_DIRETORIO")))
	local cFldValue	:=	""
	local cUniKey	:=	""
	local cUniOrd	:=	""
	local cKeyValue	:=	""
	local cFldName	:=	""
	local cOldVal	:=	""
	local cFldType	:=	""
	local oMessage	:=  oXML:oChildByName("Message")
	local oXMLFile	:=	MsExpTxtFile():New()
	local oGauge	:=	FsUpGetObjByName(oDlg,"PROG_BAR_ITEM")
	local oMsSinc	:=	nil
	local oTblRecord:=	nil
	local oParamColl:=	nil
	local oDataitem	:=	nil
	local oData		:=	nil
	local oUniKey	:=	nil
	local lSX2Valid	:=	.f.
	local nField	:=	0
	local nTotReg	:=	0
	
	oMsSinc		:=	oMessage:oAddChild(TBIXMLNode():New("MS_SYNC"))
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSetando o no MS_SYNC.         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oMsSinc:oAddChild(TBIXMLNode():New("Identifier"	,""))
	oMsSinc:oAddChild(TBIXMLNode():New("TableAlias"	,cSXTable))

	SX2->(dbSetOrder(1))
	SIX->(dbSetOrder(1))

	if SX2->(dbSeek(alltrim(cSXTable))) .and. SIX->(dbSeek(alltrim(cSXTable)))
		cUniKey	:= alltrim(SX2->(X2_UNICO))
		do while ! SIX->(eof()) .and. alltrim(SIX->CHAVE) == cUniKey
			if alltrim(SIX->(CHAVE)) == cUniKey
				cUniOrd 	:=	SIX->(ORDEM)
				lSX2Valid	:=	.t.
				exit
			endif
			SIX->(dbSkip())
		enddo
	endif

	if lSX2Valid 
		dbSelectArea(cTable) 
		dbGoTop()    
		nTotReg	:=	recCount()
		oGauge:nTotal := 100
		oGauge:Show()

		do while ! eof()
			nItem++
			oGauge:Set((nItem*100)/nTotReg)	
			oGauge:Show()		
			oTblRecord	:=	oMsSinc:oAddChild(TBIXMLNode():New("TableRecord"))
			oDataItem	:=	oTblRecord:oAddChild(TBIXMLNode():New("DataItem"))
			cKeyValue	:=	""
		    for nField := 1 to nTotFld
				cFldName 	:=	alltrim(aTblStru[nField,1])
				if !("_FILIAL" $  cFldName) 
					cFldValue	:=	cBIStr(fieldGet(nField))
					cOldVal		:=	cFldValue
					cFldType	:=	alltrim(aTblStru[nField,2])
					if ! empty(cFldValue) .and. ! (cFldType == "N" .and. alltrim(cFldValue)=="0")
//						cFldValue := "<![CDATA[" + alltrim(cFldValue) + "]]>"
						oData:=	oDataItem:oAddChild(TBIXMLNode():New("Data"))
						oData:oAddChild(TBIXMLNode():New("FieldName",cFldName))
						oData:oAddChild(TBIXMLNode():New("FieldData",cFldValue))
					endif
					//Montando a chave unica.
					if cFldName $ cUniKey
						cKeyValue += cOldVal
					endif					
				endif
		    next nField
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณIndetificacao do UniqueKey.                                			 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oUniKey	:=	oTblRecord:oAddChild(TBIXMLNode():New("UniqueKey"))
			oUniKey:oAddChild(TBIXMLNode():New("OrderKey"	,cUniOrd))
			oUniKey:oAddChild(TBIXMLNode():New("Key"		,cKeyValue))
			dbskip()
		enddo
	
		oXMLFile:cFileName(cDirAtu+cTable+".xml")
		
		if oXMLFile:lCreateFile()
			oXML:XMLFile(,.t.,"ISO-8859-1",,oXmlFile)
			oXMLFile:lCloseFile()
		endif

	endif
	
return lSX2Valid 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณlExisteDirบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o nome de um diretorio e valido.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1: Nome do diretorio.                                   ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se o diretorio existir.                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function chkDir(cDirAtu)
	local lDirOk 	:= .t.
	local cMsg		:= ""
	local cSolution	:= STR0008 //"Verifique o caminho informado."
	
	if Empty(cDirAtu)
		cMsg 		:= STR0009 //"Caminho invแlido."
		lDirOk		:= .F.
	else
        if ! lExisteDir(cDirAtu)
			cMsg 	:= STR0010	 //"O Caminho nใo existe."
			lDirOk	:= .F.
		endif
	EndIf

	if ! lDirOk  
		Help(2,"DIRERRO",cMsg,cSolution)	
	endif

Return lDirOk

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณonCmbOptioบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecucao do metodo change da combo.         				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpO1: Janela que cont้m a combo                            ณฑฑ
ฑฑณ          ณExpC1: Valor da combo.                                      ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL= .T. execucao sem erro.   							  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function onCmbOptionChange(oDlg,cOpc)
	local oBroTable := FsUpGetObjByName(oDlg,"BRO_TABLES")
	local aTables  	:= {}
	local aValores	:= {}
	local nTab		:= 	0
	local cDBFDir	:=	""
	local aTmpItem	:=	{}

	//Setando o numero de itens
	if cOpc == "1"

	elseif cOpc == "2"//DBF
		cDBFDir	:=	cGetFile("*.DBF",STR0055,1,'',.F., GETF_RETDIRECTORY) //"Diret๓rio"
		aTables :=	directory(cDBFDir+"*.DBF") 
		for nTab := 1 to len(aTables)
			aTmpItem 			:= TB_ITEM
			aTmpItem[TB_FILE]	:= strTran(aTables[nTab,1],".DBF")
			aTmpItem[TB_PATH]	:= cDBFDir+aTables[nTab,1]
			aTmpItem[TB_PREV]	:= "..."
//			if cImpType == "3"
				aTmpItem[TB_TAB] := Upper(left(aTables[nTab,1],3))
//			endif
			aadd(aValores,aTmpItem)
		next nTab
	else
		aValores := {TB_ITEM}
	endif
   
	oBroTable:aArray := aValores   
	oBroTable:Refresh()

return .t.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณlExisteDirบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a existencia de um diretorio                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1: Nome do diretorio.                                   ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se o diretorio existir.                            ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function lExisteDir(cDirName)
	local cLastChar	:= right(alltrim(cDirName),1)
	local aDirs 	:= {}
	local lExist	:= .f.
	local cFolder	:= alltrim(cDirName)
	
	if cLastChar == "\" 
		cFolder  := left(cDirName, len(cDirName)-1)
	endif
	
	aDirs := Directory(cFolder,"D")
	if len(aDirs) > 0
		lExist := .t.
	endif

return lExist

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณdoTxtMSSinบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a exportacao das tabelas do sistema para um arquivo XML.บฑฑ
ฑฑบ          ณpadrao MS_SYNC, gravando diretamente no disco.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpC1:Endereco do arquivo texto.                            ณฑฑ
ฑฑณ          ณExpC2:Nome da tabela para exportacao                        ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se gravar.                                         ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function doTxtMSSincXML(oDlg,cTabela,cSXTable)
	local aStru		:=	(cTabela)->(dbStruct())
	local nHandle	:=	0
	local nX		:=	0
	local nItem		:=	1	
	local nTotFld	:=	0	
	local cXml		:=	""
	local cExpKey	:=	""	
	local cUniOrd	:=	""
	local lSX2Valid	:=	.f.
	local cXmlName	:=	alltrim(FsUpObjValue(FsUpGetObjByName(oDlg,"GET_DIRETORIO"))) + cTabela+".xml"
	local oGauge	:=	FsUpGetObjByName(oDlg,"PROG_BAR_ITEM")
	local oMsgItem	:=	FsUpGetObjByName(oDlg,"MSG_BAR_ITEM") 
	local cFilName	:=	PrefixoCpo(cSXTable)+"_FILIAL"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerificacao da existencia dos indices.                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SX2->(dbSetOrder(1))
	SIX->(dbSetOrder(1))
	if SX2->(dbSeek(alltrim(cSXTable))) .and. SIX->(dbSeek(alltrim(cSXTable)))
		cExpKey	:= alltrim(SX2->(X2_UNICO))
		do while ! SIX->(eof()) .and. alltrim(SIX->CHAVE) == cExpKey
			if alltrim(SIX->(CHAVE)) == cExpKey
				cUniOrd 	:=	SIX->(ORDEM)
				lSX2Valid	:=	.t.
				exit
			endif
			SIX->(dbSkip())
		enddo
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria o arquivo temporario                                               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nHandle := FCreate(cXmlName,1)
	If lSX2Valid .and. nHandle > 0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMontagem do cabecalho do XML                                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cXML := ""
		cXML += '<?xml version="1.0" encoding="ISO-8859-1"?>'
		cXML += '<MSDoc>'
		cXML += '<GlobalDocumentFunctionCode>MS_SYNC</GlobalDocumentFunctionCode>'
		cXML += '<DocVersion>1.0.2</DocVersion>'
		cXML += '<DocDateTime>'+Dtos(dDataBase)+' '+Time()+'</DocDateTime>'
		cXML += '<DocIdentifier></DocIdentifier>'
		cXML += '<DocCompany></DocCompany>'
		cXML += '<DocBranch></DocBranch>'
		cXML += '<Message>'
		cXML += '<MS_SYNC>'
		cXML += '<Identifier></Identifier>'
		cXML += '<TableAlias>'+cSXTable+'</TableAlias>'		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava o arquivo                                                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cXML += CRLF
		FWrite(nHandle,cXML,Len(cXML))
		cXml := ""
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMontagem da mensagem do XML                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea(cTabela)
		dbGoTop()		
		lFilial := aScan(aStru,{|x| AllTrim(x[1]) == PrefixoCpo(Alias())+"_FILIAL"})<>0
		oGauge:nTotal := 100
		oGauge:Show()
		nTotFld := reccount()
		While !Eof() .And. IIf(lFilial,xFilial(cSXTable)==FieldGet(FieldPos(PrefixoCpo(Alias())+"_FILIAL")),.T.)
			nField := 1
			nItem++			
			oGauge:Set((nItem*100)/nTotFld)

			cXML += '<TableRecord>'
			cXML += '<DataItem>'
			For nX := 1 To Len(aStru)
				cFldValue	:=	cBIStr(fieldGet(nX)) 
				cFldType	:=	alltrim(aStru[nX,2])
				If aStru[nX][1]<> cFilName .And. !Empty(cFldValue) .and. ! (cFldType == "N" .and. alltrim(cFldValue)=="0")
					cXML += '<Data>'
					cXML += '<FieldName>'+aStru[nX][1]+'</FieldName>'			
					cXML += '<FieldData><![CDATA['+cFldValue+']]></FieldData>'
					cXML += '</Data>'
				EndIf
			Next nX
			
			cXML += '</DataItem>'
			If cExpKey <> Nil .And. cUniOrd<>Nil
				cXML += '<UniqueKey>'
				cXML += '<OrderKey>'+cUniOrd+'</OrderKey>'
				cXML += '<Key>'+cExpKey+'</Key>'  
				cXML += '</UniqueKey>'
			EndIf
			cXML += '<OperationType>3</OperationType>'
			cXML += '</TableRecord>'
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGrava o arquivo                                                         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cXML += CRLF
			FWrite(nHandle,cXML,Len(cXML))
			cXml := ""
					
			dbSelectArea(cTabela)
			dbSkip()	
		EndDo
		cXML += '</MS_SYNC>'
		cXML += '</Message>'
		cXML += '</MSDoc>'
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava o arquivo                                                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cXML += CRLF
		FWrite(nHandle,cXML,Len(cXML))
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFecha o arquivo                                                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		FClose(nHandle)
		cXml := nil
		oMsgItem:cCaption := STR0054 //"Criando o arquivo XML. Esta tarefa pode levar alguns minutos."		
	EndIf 
	oGauge:Set(100)

Return(.t.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณdoTxtMSAutบAuthor ณAlexandre           บ Date ณ  27/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a exportacao das tabelas do sistema para um arquivo XML.บฑฑ
ฑฑบ          ณpadrao MS_SYNC, gravando diretamente no disco.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณExpO1:Objeto da tela.                                       ณฑฑ
ฑฑณ          ณExpC1:Tabela Origem.                                        ณฑฑ
ฑฑณ          ณExpC2:Tabela Destino.                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณExpL=.T. Se gravar.                                         ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function doTxtMSAutoXML(oDlg,cTabela,cRoutina,cSXTable)
	local aTblStru	:=	&(cTabela)->(dbStruct())
	local nTotFld	:=	len(aTblStru)
	local nTotReg	:=	0
	local cXmlName	:=	alltrim(FsUpObjValue(FsUpGetObjByName(oDlg,"GET_DIRETORIO"))) + cTabela+".xml"
	local cFldValue	:=	""
	local cFldType	:=	""
	local cFilName	:=	PrefixoCpo(cSXTable)+"_FILIAL"	
	local oGauge	:=	FsUpGetObjByName(oDlg,"PROG_BAR_ITEM")
	local oMsgItem	:=	FsUpGetObjByName(oDlg,"MSG_BAR_ITEM")
	local nItem		:=	1
	local nField	:=	0	
	local lFilial	:=	.t.		

	
	dbSelectArea(cTabela) 
	dbGoTop()    
	nTotReg := RecCount()
	oGauge:nTotal := 100
	oGauge:Show()
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria o arquivo temporario                                               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nHandle := FCreate(cXmlName,1)
	If nHandle > 0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMontagem do cabecalho do XML                                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cXML := ""
		cXML += '<?xml version="1.0" encoding="ISO-8859-1"?>'+ CRLF
		cXML += '<MSDoc>'+ CRLF
		cXML += '<GlobalDocumentFunctionCode>MS_AUTO</GlobalDocumentFunctionCode>'+ CRLF
		cXML += '<DocVersion>1.0.2</DocVersion>'+= CRLF
		cXML += '<DocDateTime>'+Dtos(dDataBase)+' '+Time()+'</DocDateTime>'+CRLF
		cXML += '<DocIdentifier></DocIdentifier>'+= CRLF
		cXML += '<DocCompany></DocCompany>'+ CRLF
		cXML += '<DocBranch></DocBranch>'+ CRLF
		cXML += '<Message>'+ CRLF
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava o arquivo                                                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
		FWrite(nHandle,cXML,Len(cXML))
		cXml := ""

		dbSelectArea(cTabela)		
		dbGoTop()
		lFilial := aScan(aTblStru,{|x| AllTrim(x[1]) == PrefixoCpo(cSXTable)+"_FILIAL"})<>0
						
		While !Eof() .And. IIf(lFilial,xFilial(cSXTable)==FieldGet(FieldPos(PrefixoCpo(cSXTable)+"_FILIAL")),.T.)

			nField := 1
			nItem++
			oGauge:Set((nItem*100)/nTotReg)

      		cXML += '<MS_AUTO>'+ CRLF
        	cXML += '<Identifier>01</Identifier>'+ CRLF
       		cXML += '<RoutineCode>'+alltrim(cRoutina)+'</RoutineCode>'+ CRLF
       		cXML += '<Parameters>'+ CRLF
       		cXML += '<ParametersCollection>'+ CRLF
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSetando o no DataColl.        ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cXML += '<DataType>A</DataType>'+ CRLF
            cXML += '<DataValue></DataValue>'+ CRLF
            cXML += '<FormatType></FormatType>'+ CRLF
       		cXML += '<DataCollection>'+ CRLF
		    for nField := 1 to nTotFld
				cFldValue	:=	cBIStr(fieldGet(nField)) 
				cFldType	:=	alltrim(aTblStru[nField,2])

				if aTblStru[nField][1] <> cFilName .And. ! empty(cFldValue) .and. ! (cFldType == "N" .and. alltrim(cFldValue)=="0")
                    cXML += '<Data>'+ CRLF
					cXML += '<FieldName>'+alltrim(aTblStru[nField,1])+'</FieldName>'+ CRLF
					cXML += '<FieldData><![CDATA['+alltrim(cFldValue)+']]></FieldData>'+ CRLF
					cXML += '<FieldType>'+cFldType+'</FieldType>'+ CRLF
					cXML += '</Data>'+ CRLF
				endif			
	
		    next nField
       		cXML += '</DataCollection>'+ CRLF			
       		cXML += '</ParametersCollection>' + CRLF      		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณIndetificacao de como sera executado a rotina automatica.  			 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
       		cXML += '<ParametersCollection>'+ CRLF       		
	       	cXML += '<DataType>N</DataType>'+ CRLF
    	   	cXML += '<DataValue>3</DataValue>'+ CRLF
       		cXML += '<FormatType>N</FormatType>'+ CRLF
       		cXML += '</ParametersCollection>'+ CRLF
       		cXML += '</Parameters>'+ CRLF
      		cXML += '</MS_AUTO>'
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGrava o arquivo                                                         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cXML += CRLF
			FWrite(nHandle,cXML,Len(cXML))
			cXml := ""

			dbskip()
		enddo
		cXML += '</Message>'+ CRLF
		cXML += '</MSDoc>'
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava o arquivo                                                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cXML += CRLF
		FWrite(nHandle,cXML,Len(cXML))
		cXML := nil
		oMsgItem:cCaption := STR0054 //"Criando o arquivo XML. Esta tarefa pode levar alguns minutos."
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFecha o arquivo                                                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		FClose(nHandle)
	endif  
	oGauge:Set(100)
		
return .t.