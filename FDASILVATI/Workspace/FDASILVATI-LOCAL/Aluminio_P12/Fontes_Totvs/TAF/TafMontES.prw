#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TAFCSS.CH"
#INCLUDE "TAFMONDEF.CH"
#INCLUDE "TAFMONTES.CH"

#DEFINE GRID_MOVEUP       0
#DEFINE GRID_MOVEDOWN     1
#DEFINE GRID_MOVEHOME     2
#DEFINE GRID_MOVEEND      3
#DEFINE GRID_MOVEPAGEUP   4
#DEFINE GRID_MOVEPAGEDOWN 5  
//---------------------------------------------------------------------
/*/{Protheus.doc} TAFMONTES
Tela de Parâmetros do Monitor e-Social
@author evandro.oliveira
@param lFirstTime - Indica de a tela está sendo chamada do monitor
ou se é a primeira execução.
@since 26/01/2016
@version 1.0
@return ${nil}
/*/
//---------------------------------------------------------------------
Function TafMontES(lFirstTime)
Local oSize 	   	:= FwDefSize():New(.F.)
Local nTop	   		:= 0
Local nLeft	   		:= 0
Local nBottom    	:= 0
Local nRight	   	:= 0
Local nX		   	:= 0
Local nLVisao    	:= 0
Local nAVisao    	:= 0
Local nLEvento   	:= 0
Local nAEvento   	:= 0
Local nLPeriod   	:= 0
Local nAPeriod   	:= 0
Local nLStatus   	:= 0
Local aRowsGer   	:= {}	
Local lChkPenT   	:= .T. 
Local lChkTras   	:= .T.
Local nCursorPos 	:= 0
Local nRecNo     	:= 1
Local nLenData   	:= 0
Local nTPGeral   	:= 0
Local oCPendTr   	:= Nil 
Local oCNProce   	:= Nil 
Local oCValido   	:= Nil
Local oCInvali   	:= Nil
Local oSayAmb    	:= Nil
Local lCloseDlg  	:= .F.
Local cMsgAmb	   	:= ""
Local cAmbEsocial	:= GetNewPar( "MV_TAFAMBE", "3" )
Local cNmAmb	   	:= ""

Private aHeadGer  	:= {} 
Private aRotESoc  	:= {} 
Private aParamES  	:= Array(14)
Private aEventos  	:= {}
Private oMBrwTabs 	:= Nil
Private lMarkAll  	:= .F.
Private aStatus 	:= { {01,STR0001 ,STR0007}; //"Pendente/Inválido"#"TRANSMISSÃO NÃO EFETUADA - Informações inválidas que necessitam de revisão."
						,{02,STR0002 ,STR0008}; //"Transmitido/Aguardando"#"Aguardando retorno do RET."
						,{03,STR0003 ,STR0009}; //"Retornado/Inconsitente"#"Retornado do Governo com inconsitências. NECESSÁRIO INTERVENÇÃO MANUAL."
						,{04,STR0004 ,STR0010}; //"Retornado/Consistente"#"Validado e Protocolado pelo Governo"
						,{99,STR0005 ,STR0011}; //"Pendente/Não Validado"#"Não realizado a validação do registro pelo usuário."
						,{00,STR0006 ,STR0012}; //"Pendente/Valido"#"Pronto para Transmissão."
					   }
				
Private aLegEvts 	:= { {01,"C"};
						,{02,"I"};
						,{03,"M"};
						,{04,"E"};
					}
					   
Default lFirstTime := .T.


	
	//Verifica qual tipo de ambiente foi configurado 
	//pela wizard de configuração do esocial
	If cAmbEsocial == "1"
		cNmAmb := STR0171 //Produção
	ElseIf cAmbEsocial == "2"
		cNmAmb := STR0172 //Pré-produção - dados reais
	Else
		cNmAmb := STR0173 //Pré-produção - dados fictícios
	EndIf

	FRetEvts()
	If !FLoadProf()
		aParamES[1] := .T.	//paramStsNaoProcessados
		aParamES[2] := .T. 	//paramStsValidos
		aParamES[3] := .T. 	//paramStsInvalidos
		aParamES[4] := .T. 	//paramStsSemRetorno
		aParamES[5] := .T. 	//paramStsConsistente
		aParamES[6] := .T. 	//paramStsInconsistente
		aParamES[7] := 1   	//paramVisao
		aParamES[8] := .T. 	//paramEtvTabelas
		aParamES[9] := .T. 	//paramEtvIniciais
		aParamES[10] := .T.	//paramEtvPeriodicos
		aParamES[11] := .T.	//paramEtvNaoPeriodicos
		aParamES[12] := dDatabase	//paramDataInicial
		aParamES[13] := dDatabase	//paramDataFim
		aParamES[14] := {}			//paramFiliais
	Else
		If !(paramStsNaoProcessados .Or. paramStsValidos .Or. paramStsInvalidos)
			lChkPenT := .F.
		EndIf
		If !(paramStsSemRetorno .Or. paramStsConsistente .Or. paramStsInconsistente)
			lChkTras := .F.
		Endif
	EndIf
	
	oSize:lLateral := .T.
	oSize:AddObject( "LAYER", 100, 100, .T., .T. )
	
	oSize:Process()
	
	nTop    := oSize:aWindSize[1] - (oSize:aWindSize[1] * 0.08)
	nLeft   := oSize:aWindSize[2] - (oSize:aWindSize[2] * 0.08)
	nBottom := oSize:aWindSize[3] - (oSize:aWindSize[3] * 0.08)
	nRight  := oSize:aWindSize[4] - (oSize:aWindSize[4] * 0.08)
		

	Define MsDialog oDlg Title STR0013 From nTop,nLeft To nBottom,nRight  Pixel //"Parâmetros - Monitor de Integração e-Social"

	oLayer := FWLayer():New()
	oLayer:Init( oDlg, .F. )
	oLayer:AddLine( "LINE01", 37 )
	oLayer:AddLine( "LINE02", 58 )
	oLayer:AddLine( "LINE03", 05 )
	
	oLayer:AddCollumn( "BOX_SUPERIOR",100,,"LINE01" )
	oLayer:AddCollumn( "BOX_ESQUERDO",50,,"LINE02" )
	oLayer:AddCollumn( "BOX_DIREITO",50,,"LINE02" )
	
	oLayer:AddWindow( "BOX_SUPERIOR","PANEL00",STR0014, 100, .F.,,,"LINE01" ) //"Status Geral das movimentações:"
 
	oLayer:AddWindow( "BOX_DIREITO"	, "PANEL01",STR0015,033, .F.,,,"LINE02" ) //"Eventos:"
	oLayer:AddWindow( "BOX_DIREITO"	, "PANEL03",STR0016,033, .F.,,,"LINE02" ) //"Visão:"
	oLayer:AddWindow( "BOX_DIREITO"	, "PANEL04",STR0017,034, .F.,,,"LINE02" ) //"Período*:"	
	
	oLayer:AddWindow( "BOX_ESQUERDO", "PANEL02",STR0018,100, .F.,,,"LINE02" ) //"Status:"
	
	oGeral   := oLayer:GetWinPanel("BOX_SUPERIOR","PANEL00","LINE01")
	oVisao	  := oLayer:GetWinPanel("BOX_DIREITO","PANEL03","LINE02")
	oStatus  := oLayer:GetWinPanel("BOX_ESQUERDO" ,"PANEL02","LINE02")
	oEventos := oLayer:GetWinPanel("BOX_DIREITO","PANEL01","LINE02")
	oPeriodo := oLayer:GetWinPanel("BOX_DIREITO","PANEL04","LINE02")
	oRodape  := oLayer:getLinePanel("LINE03")
 
	/*+----------------------------------------------------+
	  | Criação do Objeto TGRID - Painel Status Geral Mov. |
	  +----------------------------------------------------+*/ 	
	oPGeral := TPanel():New(00,00,"",oGeral,,.F.,.F.,,,0,oGeral:NCLIENTHEIGHT * 0.13,.F.,.F.) 
	oPGeral:Align = CONTROL_ALIGN_TOP
	  
	cMsgAmb := "<font size='3' color='RED'>"
	cMsgAmb +=  STR0170 + "<b>" + cNmAmb + "</b>" //Ambiente do eSocial configurado para transmissão de Eventos
	cMsgAmb += "</font>"
	oSayAmb := TSay():New(000,005,{||cMsgAmb},oPGeral,,,,,,.T.,,,oPGeral:NCLIENTWIDTH * 0.49,030,,,,,,.T.)
		
	cMsg := FONT_HELP
	cMsg += STR0019 //'Este Painel ilustra um resumo de todas as movimentações do eSocial contidas no sistema, '
	cMsg += STR0020 //'dando uma visão genérica sobre possíveis problemas junto ao Goveno e a possibilidade ' 
	cMsg += STR0021 //'de explorá-los com mais detalhes e objetividade na interface de monitoramento;  '
	cMsg += STR0022 //'passo seguinte as parametrizações abaixo."
	
	oSInfoSG1 := TSay():New(009,005,{||cMsg},oPGeral,,,,,,.T.,,,oPGeral:NCLIENTWIDTH * 0.49,030,,,,,,.T.)	
	
	oPGrid := TPanel():New(00,00,"",oGeral,,.F.,.F.,,,0,oGeral:NCLIENTHEIGHT * 0.28,.F.,.F.) //40.88       //146 total
	oPGrid:Align = CONTROL_ALIGN_TOP
 	/*+-----------------------------------+
	  | Montagem da barra de rolagem	   |
	  +-----------------------------------+*/ 
	oPBarra := TPanel():New(0,0,,oPGrid,,,,,, 10,200,.F.,.T. )   
   	oPBarra:Align:= CONTROL_ALIGN_RIGHT  
   	oPBarra:SetCSS(QLABEL_AZUL_A)  
   	
    oBttUp := TBtnBmp():NewBar( "VCUP.BMP",,,,,{||FMvGoUp(1,oGrid,@nCursorPos,@nRecno,aRowsGer)},,oPBarra)
    oBttUp:Align:= CONTROL_ALIGN_TOP
    
    oBttDown := TBtnBmp():NewBar( "VCDOWN.BMP",,,,, {||FMvGoDown(1,oGrid,@nCursorPos,@nRecno,aRowsGer,@nLenData)},,oPBarra)
    oBttDown:Align:= CONTROL_ALIGN_BOTTOM
    
	/*+------------------------------------------------------------+
	  | Esse array controla quais dados devem ser exibidos na TGrid|
	  | pode-se incluir/alterar posição/remover itens desde que os |
	  | mesmos tenham na terceira posição um status válido para o 	|
	  | eSocial															|
	  +-----------------------------------------------------------+*/ 
   	aHeadGer := {  {STR0023,CONTROL_ALIGN_LEFT,Nil}; //'Eventos'
   					,{STR0024,0,Nil}; //'Geral'
   					,{STR0025,0,STATUS_NAO_PROCESSADO[1]}; //'Não Processados'
   					,{STR0026,0,STATUS_VALIDO[1]}; //'Aguardando Transmissão'
   					,{STR0027,0,STATUS_INVALIDO[1]}; //'Inválidos'
   					,{STR0028,0,STATUS_SEM_RETORNO_GOV[1]}; //'Sem Retorno do Governo'
   					,{STR0029,0,STATUS_INCONSISTENTE[1]}} //'Inconsitente'
   					
	nTamCol := ((oPGrid:NCLIENTWIDTH) * 0.97)/ Len(aHeadGer)
	
   	aRowsGer := FCountRegs()
	
	oGrid:= tGrid():New(oPGrid,000,000,oPGrid:NCLIENTWIDTH * 0.492,oPGrid:NCLIENTHEIGHT * 0.50) 
	oGrid:SetSelectionMode(1) 
	oGrid:lShowGrid := .F.
	oGrid:SetCSS(TGRID_HEADER_GRADIENTE_B) 
	nLenData := Len(aRowsGer)
	oGrid:bCursorMove:= {|o,nMvType,nCurPos,nOffSet,nVisRows|FOnMove(o,nMvType,nCurPos,nOffSet,nVisRows,@nCursorPos,@nRecno,aRowsGer,@nLenData) }
	oGrid:bLDblClick := {|o|FMarkPar(o,nRecno)}
 
	aEval(aHeadGer,{|h|oGrid:AddColumn(1,h[1]	,nTamCol,h[2],.F.)})
	
  	For nX := 1 To Len(aRowsGer)
   		oGrid:SetRowData(nX,{||aRowsGer[nX]})
	Next nX  
	
	oPRodp := TPanel():New(00,00,"",oGeral,,.F.,.F.,,,0,oGeral:NCLIENTHEIGHT * 0.30,.F.,.F.)
	oPRodp:Align = CONTROL_ALIGN_TOP

   	oBRefresh := TButton():New(002,003,STR0030,oPRodp,{||FWMsgRun(oGrid,{||FRfTGrid(oGrid)})  }, 70,10,,,.F.,.T.,.F.,,.F.,,,.F. )  //"Atualizar Resumo" 
   	oBRefresh:SetCSS(BTNLINK) 
   	
   	oBValid3 := TButton():New(002,075,STR0031,oPRodp,{||TAFAINTEG(,3),FWMsgRun(oGrid,{||FRfTGrid(oGrid)})}, 70,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Validar Não Processados"
   	oBValid3:SetCSS(BTNLINK) 
   	
	cMsg1 := FONT_BLACK_3
	cMsg1 += STR0032 //'* Por serem relacionadas a uma apuração, os números apresentados '
	cMsg1 += '<b>' + STR0033 + ' - ' + Substr(DTOC(dDatabase),4,7) + '</b> ' //correspondem ao período atual
	cMsg1 += STR0034 //'da data base informada no login. '

	oSInfoSG2 := TSay():New(004,oPRodp:NCLIENTWIDTH  * 0.155,{||cMsg1},oPRodp,,,,,,.T.,,,oPRodp:NCLIENTWIDTH * 0.35,030,,,,,,.T.)		
   	
	/*+-----------------------------------------+
	  | Criação do Objeto TPanel - Painel Visão |
	  +-----------------------------------------+*/ 
	nAVisao := oVisao:NCLIENTHEIGHT * 0.50
	nLVisao := oVisao:NCLIENTWIDTH
   	oPVisao := TPanel():New(00,00,"",oVisao,,.F.,.F.,,,nLVisao,nAVisao,.F.,.F.) 
	cMsgVisao := FONT_HELP
	cMsgVisao += STR0035 //'Determina a forma de apresentação das informações para monitoramento'
	oSInfoVis := TSay():New(002,005,{||cMsgVisao},oPVisao,,,,,,.T.,,,oPVisao:NCLIENTWIDTH * 0.49,030,,,,,,.T.) 
	
	oRadio := TRadMenu():New (nAVisao * 0.62,010,{STR0036,STR0037},,oPVisao,,,,,,,,200,30,,,,.T.,.T.) //"Por Evento"#"Por Trabalhor"
	oRadio:bSetGet := {|u|Iif (PCount()==0,aParamES[7],aParamES[7]:=u)}	

	/*+-------------------------------------------+
	  | Criação do Objeto TPanel - Painel Eventos |
	  +-------------------------------------------+*/
	nAEvento := oEventos:NCLIENTHEIGHT * 0.50
	nLEvento := oEventos:NCLIENTWIDTH
	
  	oPEvento := TPanel():New(00,00,"",oEventos,,.F.,.F.,,,nLEvento,nAEvento,.F.,.F.)	  
  	lCheck := .T.   
  	
  	cMsgEvts := FONT_HELP
	cMsgEvts += STR0038 //'Permite Filtrar os tipos de eventos a serem visualizados durante o monitoramento.'  
	oSInfEvts := TSay():New(002,005,{||cMsgEvts},oPEvento,,,,,,.T.,,,oPEvento:NCLIENTWIDTH * 0.49,030,,,,,,.T.) 
	 
  	oCTab  := TCheckBox():New(oPEvento:NCLIENTHEIGHT * 0.30,oPEvento:NCLIENTWIDTH * 0.015,STR0039,{||aParamES[8]},oPEvento,100,210,,{||aParamES[8] := !aParamES[8]},,,,,,.T.,,,) //'Tabelas'        
  	oCIni  := TCheckBox():New(oPEvento:NCLIENTHEIGHT * 0.30,oPEvento:NCLIENTWIDTH * 0.075,STR0040,{||aParamES[9]},oPEvento,100,210,,{||aParamES[9] := !aParamES[9]},,,,,,.T.,,,) //'Iniciais'         
  	oCPer  := TCheckBox():New(oPEvento:NCLIENTHEIGHT * 0.30,oPEvento:NCLIENTWIDTH * 0.135,STR0041,{||aParamES[10]},oPEvento,100,210,,{||aParamES[10] := !aParamES[10]},,,,,,.T.,,,)//'Periódicos'          
  	oCNPer := TCheckBox():New(oPEvento:NCLIENTHEIGHT * 0.30,oPEvento:NCLIENTWIDTH * 0.195,STR0042,{||aParamES[11]},oPEvento,100,210,,{||aParamES[11] := !aParamES[11]},,,,,,.T.,,,)//'Não Periódicos'               
   	  
	/*+-------------------------------------------+
	  | Criação do Objeto TPanel - Painel Período |
	  +-------------------------------------------+*/
	nLPeriod := oPeriodo:NCLIENTWIDTH
	nAPeriod := oPeriodo:NCLIENTHEIGHT * 0.50  
	  
  	oPPeriodo := TPanel():New(00,00,"",oPeriodo,,.F.,.F.,,,nLPeriod,nAPeriod,.F.,.F.)
  	
  	cMsgPer := FONT_HELP
	cMsgPer += STR0043 +  "<b><u> " + STR0044+ " </u></b>" + STR0045 //Permite Filtrar os eventos#Periódicos e Não periódicos#que são controlados por período de apuração.  
	oSInfPer 	:= TSay():New(002,005,{||cMsgPer},oPPeriodo,,,,,,.T.,,,oPPeriodo:NCLIENTWIDTH * 0.49,030,,,,,,.T.) 	
  	
	oSDtIni 	:= TSay():New(nAPeriod * 0.58,oPPeriodo:NCLIENTWIDTH * 0.010,{||STR0046},oPPeriodo,,,,,,.T.,,,oPPeriodo:NCLIENTWIDTH * 0.49,030,,,,,,.T.) //"Data Inicial "
  	oTDataIni 	:= TGet():New(nAPeriod * 0.50,oPPeriodo:NCLIENTWIDTH * 0.048,{|u|If( PCount()==0,aParamES[12],aParamES[12] := u )},oPPeriodo,065,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,STR0046,,,,.T.) //"Data Inicial"

	oSDtFim 	:= TSay():New(nAPeriod * 0.58,oPPeriodo:NCLIENTWIDTH * 0.141,{||STR0047},oPPeriodo,,,,,,.T.,,,oPPeriodo:NCLIENTWIDTH * 0.49,030,,,,,,.T.) //"Data Fim"
  	oTDataFIm 	:= TGet():New(nAPeriod * 0.50,oPPeriodo:NCLIENTWIDTH * 0.170,{|u|If( PCount()==0,aParamES[13],aParamES[13] := u )},oPPeriodo,065,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,STR0048,,,,.T.) //"Data Final"

	/*+-------------------------------------------+
	  | Criação do Objeto TPanel - Painel Status  |
	  +-------------------------------------------+*/   
	nLStatus := oStatus:NCLIENTWIDTH
	
  	oPStatus := TPanel():New(00,00,"",oStatus,,.F.,.F.,,,nLStatus,oStatus:NCLIENTHEIGHT,.F.,.F.)
 	nAStatus := oPStatus:NCLIENTHEIGHT 
 	cMsgSts := FONT_HELP
	cMsgSts += STR0049 //'Estas opções permitem filtrar as movimentações a serem apresentados para monitoramento conforme status de processamento.'
	oSatus  := TSay():New(nAStatus*0.005,005,{||cMsgSts},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.24,030,,,,,,.T.) 
	
  	oCPendTr := TCheckBox():New(nAStatus*0.045,005,STR0050,{||lChkPenT},oPStatus,100,210,,; //'Pendentes de TRANSMISSÃO'
  	{||lChkPenT := !lChkPenT,(aParamES[1] := lChkPenT,aParamES[2] := lChkPenT,aParamES[3] := lChkPenT),oCNProce:Refresh(),oCValido:Refresh(),oCInvali:Refresh()},,,,,,.T.,,,)		
  	cMsgPTr := FONT_HELP
	cMsgPTr += STR0051 // 'Permite filtrar registros antes da TRANSMISSÃO do Governo para monitoramento.'
	oSPenTr := TSay():New(nAStatus*0.060,005,{||cMsgPTr},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.45,030,,,,,,.T.) 
	 
 	oCNProce := TCheckBox():New(nAStatus*0.083,oPStatus:NCLIENTWIDTH * 0.015,STR0052,{||aParamES[1]},oPStatus,100,210,,; //'Não processados'
 	{||aParamES[1] := FVldChk(aParamES[1],aParamES[2],aParamES[3],@lChkPenT),oCPendTr:Refresh()},,,,,,.T.,,,)	
  	cMsgNP := FONT_HELP
	cMsgNP +=  STR0053 //'Ainda não avalidados pelo sistema.'
	oSPenTr := TSay():New(nAStatus*0.100,oPStatus:NCLIENTWIDTH * 0.015,{||cMsgNP},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.07,030,,,,,,.T.) 
	
  	oCValido := TCheckBox():New(nAStatus*0.083,oPStatus:NCLIENTWIDTH * 0.100,STR0054,{||aParamES[2]},oPStatus,100,210,,; //'Válidos'
  	{||aParamES[2] := FVldChk(aParamES[2],aParamES[1],aParamES[3],@lChkPenT),oCPendTr:Refresh()},,,,,,.T.,,,)	
  	cMsgVld := FONT_HELP
	cMsgVld +=  STR0055 // 'Registros prontos para transmissão.'
	oSPenTr := TSay():New(nAStatus*0.100,oPStatus:NCLIENTWIDTH * 0.100,{||cMsgVld},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.07,030,,,,,,.T.) 
	
  	oCInvali := TCheckBox():New(nAStatus*0.083,oPStatus:NCLIENTWIDTH * 0.170,STR0056,{||aParamES[3]},oPStatus,100,210,,; //'Inválidos'
  	{||aParamES[3] := FVldChk(aParamES[3],aParamES[1],aParamES[2],@lChkPenT),oCPendTr:Refresh()},,,,,,.T.,,,)	
  	cMsgInv := FONT_HELP
	cMsgInv += STR0057 + "<b><i> " + STR0058 + " </i></b>"	//Registros com inconsistências#NÃO SERÃO TRANSMITIDOS
	oSPenIv := TSay():New(nAStatus*0.100,oPStatus:NCLIENTWIDTH * 0.170,{||cMsgInv},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.08,030,,,,,,.T.) 
	
	//-------------------------

  	oCTrans := TCheckBox():New(nAStatus*0.142,005,STR0059,{||lChkTras},oPStatus,150,210,,; //'Transmitidos/Retornados pelo Governo'
  	{||lChkTras := !lChkTras,aParamES[4] := lChkTras,oCSRet:Refresh(),aParamES[5] := lChkTras,oCRtns:Refresh(),aParamES[6] := lChkTras,oCIncos:Refresh()},,,,,,.T.,,,)
  	cMsgTrs := FONT_HELP
	cMsgTrs += STR0060
	oSPenTr := TSay():New(nAStatus*0.156,005,{||cMsgTrs},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.40,030,,,,,,.T.) 
	 	           
  	oCSRet  := TCheckBox():New(nAStatus*0.177,oPStatus:NCLIENTWIDTH * 0.015,STR0061,{||aParamES[4]},oPStatus,100,210,,; //'Sem retorno'
  	{||aParamES[4] := FVldChk(aParamES[4],aParamES[5],aParamES[6],@lChkTras),oCTrans:Refresh()},,,,,,.T.,,,)
  	cMsgST := FONT_HELP
	cMsgST += STR0062 //'Registros pendentes com o Governo; Aguardando retorno do mesmo.'
	oSPenTr := TSay():New(nAStatus*0.194,oPStatus:NCLIENTWIDTH * 0.015,{||cMsgST},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.07,030,,,,,,.T.) 
	
 	oCRtns := TCheckBox():New(nAStatus*0.177,oPStatus:NCLIENTWIDTH * 0.100,STR0063,{||aParamES[5]},oPStatus,100,210,,; //'Consistente'
 	{||aParamES[5] := FVldChk(aParamES[5],aParamES[4],aParamES[6],@lChkTras),oCTrans:Refresh()},,,,,,.T.,,,)	
  	cMsgCst := FONT_HELP
	cMsgCst += STR0064 //'Registro processados com sucesso.'
	oSRetor := TSay():New(nAStatus*0.194,oPStatus:NCLIENTWIDTH * 0.100,{||cMsgCst},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.07,030,,,,,,.T.) 
	
  	oCIncos  := TCheckBox():New(nAStatus*0.177,oPStatus:NCLIENTWIDTH * 0.170,STR0065,{||aParamES[6]},oPStatus,100,210,,; //'Inconsistente'    
  	{||aParamES[6] := FVldChk(aParamES[6],aParamES[4],aParamES[5],@lChkTras),oCTrans:Refresh()},,,,,,.T.,,,)	
  	cMsgInc := FONT_HELP
	cMsgInc += STR0066 + ' <b><i> ' + STR0067 + ' </i></b>'
	oSPenTr := TSay():New(nAStatus*0.194,oPStatus:NCLIENTWIDTH * 0.170,{||cMsgInc},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.08,030,,,,,,.T.) 

	oBCancl := TButton():New(000,oRodape:NCLIENTWIDTH * 0.015,STR0068,oRodape,{||IIf(lFirstTime,(oDlg:End(),lCloseDlg := .F.),(lCloseDlg := .T.,oDlg:End()) ) }, 47,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Cancelar"#'Monitor eSocial'#'Carregando Monitor eSocial'
	oBApli2 := TButton():New(000,oRodape:NCLIENTWIDTH * 0.390,"Selecionar Filiais",oRodape,{||aParamES[14] := xFunTelaFil(.T.)},47,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Selecionar Filiais'
	oBAplic := TButton():New(000,oRodape:NCLIENTWIDTH * 0.445,STR0069,oRodape,{||IIf(FValdPar(aParamES[14]),(lCloseDlg := .T.,oDlg:End()),.F.)},47,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Aplicar Filtro"#'Monitor eSocial'#'Carregando Monitor eSocial'
	
	Activate MsDialog oDlg Centered
	
	If lCloseDlg
		FWMsgRun(,{||FCriaMonit(@lFirstTime)},STR0070,STR0071)
	EndIf
	
Return Nil
//---------------------------------------------------------------------
/*/{Protheus.doc} FValdPar
Valida a consistência dos parâmetros selecionados
@author evandro.oliveira
@since 19/02/2016
@version 1.0
@return ${logico}, ${Verifica se o monitor pode ser criado ou não}
@example
(examples)
@see (links_or_references)
/*/
//---------------------------------------------------------------------
Static Function FValdPar(aFSelFil)
Local lValid 	:= .T.
Local cMsg	:= ""

Default aFSelFil := {}

	/*+----------------------------------------------------------------+
	  | Quando selecionado somente o parâmetro evento cadastro inicial |
	  | a visão obrigatoriamente deve ser por trabalhador              |
	  +----------------------------------------------------------------+*/
	If !paramEtvIniciais .And. !paramEtvTabelas .And. !paramEtvPeriodicos .And. !paramEtvNaoPeriodicos
		cMsg := STR0072 //"Selecionar ao menos 1 parâmetro do grupo Eventos"
		lValid := .F.
	ElseIf (paramEtvIniciais .And. (!paramEtvTabelas .And. !paramEtvPeriodicos .And. !paramEtvNaoPeriodicos) .And. (paramVisao == 1))
		cMsg := STR0073 //"Quando selecionado somente o parâmetro INICIAIS (Box Eventos) a VISÃO deve obrigatoriamente ser por trabalhador."
		lValid := .F.
	ElseIf (paramEtvIniciais .And. paramEtvTabelas) .And. (!paramEtvPeriodicos .And. !paramEtvNaoPeriodicos) .And. (paramVisao == 1)
		cMsg := STR0074 //"Quando selecionado somente os parâmetrosINICIAIS e TABELAS (Box Eventos) a VISÃO deve obrigatoriamente ser por trabalhador."
		lValid := .F.
	ElseIf !paramStsNaoProcessados .And. !paramStsValidos .And. !paramStsInvalidos .And. !paramStsSemRetorno .And. !paramStsConsistente .And. !paramStsInconsistente
		cMsg := STR0075 //"Selecionar ao menos 1 item do Box Status."
		lValid := .F.
	ElseIf paramDataFim < paramDataInicial
		cMsg := STR0161 // "Data Final não pode ser menor que a Data Inicial"
		lValid := .F.
	ElseIf Len(aFSelFil) <= 0
		cMsg := "Nenhuma filial selecionada"
		lValid := .F.		
	EndIf
	
	If !lValid
		Aviso(STR0076,cMsg,{STR0077},3) //"Divergência de Parâmetros"#"Ok"   
	Else
		FSalvProf()                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
	EndIf
	
Return (lValid)
//---------------------------------------------------------------------
/*/{Protheus.doc} FVldChk
Valida a ação de mudança de estado do checkbox e verifica se
o valor do Check pai deve receber o valor do check filho
@author evandro.oliveira
@since 16/03/2016
@version 1.0
@param cChkAtu, character, (CheckBox que está executando a ação)
@param cChkGrp1, character, (CheckBox Pertencente ao Grupo)
@param cChkGrp2, character, (CheckBox Pertencente ao Grupo)
@param lChkPai, ${param_type}, (Descrição do parâmetro)
@return ${!cChkAtu}, ${Valor do CheckBox após a ação}
@obs Cada grupo tem 3 checkboxs
//---------------------------------------------------------------------
/*/Static Function FVldChk(cChkAtu,cChkGrp1,cChkGrp2,lChkPai)

	If lChkPai
		If !cChkAtu != lChkPai
			If  (cChkGrp1 != lChkPai) .And. (cChkGrp2 != lChkPai)
				lChkPai := !cChkAtu
			EndIf
		EndIf  
	Else
		If !cChkAtu != lChkPai
			If  (cChkGrp1 == lChkPai) .And. (cChkGrp2 == lChkPai)
				lChkPai := !cChkAtu
			EndIf
		EndIf  
	EndIf

Return !cChkAtu
//---------------------------------------------------------------------
/*/{Protheus.doc} FMarkPar
Marca Parâmetro de Status na ação do duplo clique na grid 
de status geral das movimentações
@author evandro.oliveira
@since 15/03/2016
@version 1.0
@param oGrid, objeto, (Descrição do parâmetro)
@param nCursorPos, numérico, (Descrição do parâmetro)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FMarkPar(oGrid,nRecno)
Local nPosCol := oGrid:ColPos()
	
	If nPosCol == 1
		If nRecno == 1
			aParamES[8] := !aParamES[8]	//paramEtvTabelas
		ElseIf nRecno == 2
			aParamES[9] := !aParamES[9] //paramEtvIniciais
		ElseIf nRecno == 3
			aParamES[10] := !aParamES[10] //paramEtvPeriodicos
		ElseIf nRecno == 4
			aParamES[11] := !aParamES[11] //paramEtvNaoPeriodicos
		EndIf
	ElseIf nPosCol == 3
		aParamES[1] := !aParamES[1] //paramStsNaoProcessados
	ElseIf nPosCol == 4
		aParamES[2] := !aParamES[2] //paramStsValidos
	ElseIf nPosCol == 5
		aParamES[3] := !aParamES[3] //paramStsInvalidos
	ElseIf nPosCol == 6
		aParamES[4] := !aParamES[4] //paramStsSemRetorno
	ElseIf nPosCol == 7
		aParamES[6] := !aParamES[6]	//paramStsInconsistente
	EndIf
	
Return Nil
//---------------------------------------------------------------------
/*/{Protheus.doc} FRfTGrid
Atualiza Grid de Status Geral das movimentações
@author evandro.oliveira
@since 18/02/2016
@version 1.0
@param oGrid, objeto, (Objeto TGrid da tela de parâmetros)
@return ${true}
/*/
//---------------------------------------------------------------------
Static Function FRfTGrid(oGrid)
Local aRowsGer   := {}
Local nX 		 := 0

oGrid:ClearRows()
aRowsGer := FCountRegs()

For nX := 1 To Len(aRowsGer)
	oGrid:SetRowData(nX,{||aRowsGer[nX]})
Next nX  
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} FRetEvts
Alimenta os arrays aEventos e aRotESoc com as informações dos 
eventost eSocial separados por tipo.
@author evandro.oliveira
@since 22/02/2016
@version 1.0
@return ${nil}
/*/
//---------------------------------------------------------------------
Static Function FRetEvts()
Local nX := 0

	aEventos := Array(4)
	aRotESoc := TAFRotinas(,,.T.,2)
	
	//Inicio os Sub Arrays baseando-se nos defines de eventos
	aEventos[EVENTO_INICIAL_VINCULO[1]] := {}
	aEventos[EVENTOS_INICIAIS[1]] := {}
	aEventos[EVENTOS_MENSAIS[1]] := {}
	aEventos[EVENTOS_EVENTUAIS[1]] := {}
	
	dbSelectArea("C8E")
	dbSetOrder(2)
	
	For nX := 1 To Len(aRotESoc)
	
		If MsSeek(xFilial("C8E")+aRotESoc[nX][4])
			If aRotESoc[nX][12] == EVENTO_INICIAL_VINCULO[2] 
				aAdd(aEventos[EVENTO_INICIAL_VINCULO[1]],{aRotESoc[nX][3],aRotESoc[nX][4],C8E->C8E_DESCRI})
			ElseIf aRotESoc[nX][12] == EVENTOS_INICIAIS[2]
				aAdd(aEventos[EVENTOS_INICIAIS[1]],{aRotESoc[nX][3],aRotESoc[nX][4],C8E->C8E_DESCRI})
			ElseIf aRotESoc[nX][12] == EVENTOS_MENSAIS[2]
				aAdd(aEventos[EVENTOS_MENSAIS[1]],{aRotESoc[nX][3],aRotESoc[nX][4],C8E->C8E_DESCRI})
			ElseIf aRotESoc[nX][12] == EVENTOS_EVENTUAIS[2]
				aAdd(aEventos[EVENTOS_EVENTUAIS[1]],{aRotESoc[nX][3],aRotESoc[nX][4],C8E->C8E_DESCRI})
			EndIf
		EndIf
	Next nX

Return Nil
//---------------------------------------------------------------------
/*/{Protheus.doc} FCountRegs
Cria a consulta do Painel de Status Geral das Movimentações,
buscando as informações dos eventos do TafRotinas.
@author evandro.oliveira
@since 26/01/2016
@version 1.0
@return ${return}, ${return_description}
/*/
//---------------------------------------------------------------------
Static Function FCountRegs()
Local cQuery	 := ""
Local nX	 	 := 0
Local nI	 	 := 0
Local nY       	 := 0
Local nEventos 	 := 0
Local aRet	 	 := {}
Local lAuxU	 	 := .F.
Local lCalcTr    := .F. /*Paramentro*/
Local nZ		 := 0
	
	For nI := 1 To Len(aEventos)
	
		nEventos := Len(aEventos[nI])
		lAuxU	  := .F.
		If nEventos > 0
			cQuery :=	"SELECT  TB.XSTATUS  XSTATUS"
			cQuery +=	" ,COUNT(TB.XSTATUS) NREG "
			cQuery += " FROM ("
			
			For nX := 1 To nEventos
				
				If TAFAlsInDic(aEventos[nI][nX][1])
					
					If lAuxU
						cQuery +=	" UNION ALL "
					EndIf
				
					cQuery +=	"  SELECT " + aEventos[nI][nX][1] +"_STATUS XSTATUS "
					cQuery +=	"  FROM " + RetSqlName(aEventos[nI][nX][1])
					cQuery +=	", WHERE " + aEventos[nI][nX][1]+ "_ATIVO = '1' "
					cQuery +=	"  AND D_E_L_E_T_ <> '*' "
					If aEventos[nI][nX][1] == "C9V"
						cQuery += 	"  AND C9V_NOMEVE = '" + StrTran(aEventos[nI][nX][2],"-","") + "'"
					EndIf
					If nI == EVENTOS_MENSAIS[1]
						cQuery += " AND " + aEventos[nI][nX][1] + "_PERAPU >= '" + AnoMes(paramDataInicial)  + "' AND " + aEventos[nI][nX][1] + "_PERAPU <= '" + AnoMes(paramDataFim) + "'"
					EndIf
					//cQuery += " AND " + aEventos[nI][nX][1] + "_FILIAL = '" + xFilial(aEventos[nI][nX][1]) + "'"
					
					if len( paramFiliais ) > 0
						cQuery += "   AND " + aEventos[nI][nX][1] + "_FILIAL IN (" 
						nZ := 0
					  	For nY := 1 To Len(paramFiliais)
					  		If nZ = 0
						  		If paramFiliais[nY][1]
							  		cQuery += "'" + xFilial(aEventos[nI][nX][1],paramFiliais[nY][2]) + "'"
							  		nZ++		
						  		EndIf
						  	Else
						  		If paramFiliais[nY][1]
						  			cQuery += ",'" + xFilial(aEventos[nI][nX][1],paramFiliais[nY][2]) + "'"
						  		EndIf
						  	EndIf
					  	Next
					  	cQuery += ") "
					endif
				  	
					lAuxU := .T.
				EndIf

			Next nX
			
			cQuery +=	") TB "
			cQuery +=	" GROUP BY XSTATUS "
			
			cQuery := ChangeQuery(cQuery)
			TCQuery cQuery New Alias 'TMP1'
			/*+----------------------------------------------------------------+
			  | Agrupo os registros por Status e Quantidade, troco o status    |
			  | "em branco" por 99 para controle interno dos registros sem     |
			  | validação													           |
			  +----------------------------------------------------------------+*/
			aAux := {}
			nTotal  := 0
			While TMP1->(!EOF())
				aAdd(aAux,{nI,IIf(Empty(TMP1->XSTATUS),STATUS_NAO_PROCESSADO[1],Val(TMP1->XSTATUS)),TMP1->NREG})
				//Soma o Total Geral por linha
				nTotal += TMP1->NREG
				TMP1->(dbSkip())
			EndDo

			aAdd(aRet,FRetTotLin(aAux,nTotal,nI))
			TMP1->(dbCloseArea())
		Else
			aAdd(aRet,FRetTotLin({},0,nI,.T.))
		EndIf

	Next nI
	
Return aRet
//---------------------------------------------------------------------
/*/{Protheus.doc} FRetTotLin
Retorna a Linha formatada para a criação do objeto TGrid,
subdividindo os eventos por linha.
@author evandro.oliveira
@since 26/01/2016
@version 1.0
@param aDados, array, (Totalizador do evento "quebrado" por status)
@param nTotal, numérico, ()
@param nLinha, numérico, (Descrição do parâmetro)
@return ${aLin}, ${Array contendo o totalizador da linha de acordo com o Evento x Status}
/*/
//---------------------------------------------------------------------
Static Function FRetTotLin(aDados,nTotal,nLinha,lVazio)
Local aLin 		:= Array(Len(aHeadGer))
Local cTitulo 	:= ""
Local nX		:= 0
Local nAux		:= 0
Local nAux2		:= 0

Default lVazio	:= .F.

	If !lVazio
		aLin[2] := AllTrim(Str(nTotal))
		
		For nX := 1 To Len(aHeadGer)
			If aHeadGer[nX][3] <> Nil 
				aLin[nX] := AllTrim(Str(IIf((nAux := aScan(aDados,{|x|x[2] == aHeadGer[nX][3]})) > 0,aDados[nAux][3],0)))
			EndIf
		Next nX
	Else
		For nX := 1 To Len(aLin)
			aLin[nX] := "0"	
		Next nX
	EndIf
	
	cTitulo := FRetTitulo(nLinha) 
	aLin[1] := cTitulo
		
Return aLin
//---------------------------------------------------------------------
/*/{Protheus.doc} FRetTitulo
Retorna o Titulo das Colunas do Painel Status Geral das Movimentações
@author evandro.oliveira
@since 27/01/2016
@version 1.0
@param nLinha, numérico, (Linha determinada para o evento no "DEFINE")
@return ${cTitulo}, ${Titulo do Painel}
/*/
//---------------------------------------------------------------------
Static Function FRetTitulo(nLinha)
Local cTitulo := ""

	Do Case
		Case EVENTOS_INICIAIS[1] == nLinha
			cTitulo := STR0039 // "Tabelas"	
		Case EVENTOS_MENSAIS[1] == nLinha
			cTitulo := STR0041 //"Periódicos *"
		Case EVENTO_INICIAL_VINCULO[1] == nLinha
			cTitulo := STR0040 //"Iniciais"
		Case EVENTOS_EVENTUAIS[1] == nLinha
			cTitulo := STR0042 //"Não Periódicos *"
	End Case 

Return (cTitulo)

//---------------------------------------------------------------------
/*/{Protheus.doc} FCriaMonit
Define Variaveis para os Paineis/Alias/Browse e executa a View Principal
@author evandro.oliveira
@since 03/03/2016
@version 1.0
@param lFirstTime - logico (Variavel criada para controlar se a tela de parâmetros
descende da FCriaMonit, neste caso ao voltar para os parâmetros o botão cancelar irá
retornar para para esta interface (monitor) ao invez de sair da aplicação.)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FCriaMonit(lFirstTime)

Local aButtons 	:= {}
Local oSize 		:= FwDefSize():New(.F.)
Local nPercAux	:= 0
Local oBttExpTb 	:= Nil 
Local oBttTrsTb	:= Nil 
Local oBttEdtTb	:= Nil 
Local oBttExpTr	:= Nil 
Local oBttTrsTr	:= Nil 
Local oBttEdtTr	:= Nil
Local oBttExpEv	:= Nil 
Local oBttTrsEv	:= Nil 
Local oBttEdtEv	:= Nil 
Local oBttExpSc	:= Nil 
Local oDlgMon 	:= Nil 
Local lBackPar	:= .F.
Local aChecks 	:= {}
Local nRegSelTrb	:= 0
Local nRegSelEvt	:= 0
Local oMBrwTabs	:= Nil 

Private oMarkTrb	:= Nil
Private oMarkEvt 	:= Nil
Private oPanelTbl	:= Nil 
Private oPanelTrb	:= Nil
Private oPanelEvt	:= Nil 
Private cAliasEvt	:= GetNextAlias()
Private cAliasTrb	:= GetNextAlias()
Private cAliasTab	:= GetNextAlias()
Private cArqTabls	:= ''
Private cArqEvts	:= ''
Private cArqTrb 	:= ''

Default lFirstTime := .F.

	//					Parâmetro (logico)			  Campo	  Descrição			 Status (numerico)
	aChecks :=   {{  paramStsNaoProcessados		,"REGNPROC",STR0052	,STATUS_NAO_PROCESSADO[1]}; 	//"Não Processados"
					, {paramStsValidos				,"REGVALID",STR0054	,STATUS_VALIDO[1]}; 				//"Válidos"
					, {paramStsInvalidos				,"REGINVLD",STR0056	,STATUS_INVALIDO[1]}; 			//"Invalidos"
					, {paramStsSemRetorno			,"REGSRET" ,STR0061	,STATUS_SEM_RETORNO_GOV[1]}; 	//"Sem Retorno"
					, {paramStsInconsistente			,"REGINCOS",STR0065	,STATUS_INCONSISTENTE[1]}; 		//"Inconsistente"	
					, {paramStsConsistente			,"REGCONST",STR0063	,STATUS_TRANSMITIDO_OK[1]}}		//"Consistente"

	Define MsDialog oDlgMon Title STR0078 From oSize:aWindSize[1],oSize:aWindSize[2] To oSize:aWindSize[3],oSize:aWindSize[4]  Pixel //"Monitor eSocial - Detalhamento"

	oLayer := FWLayer():New()
	oLayer:Init( oDlgMon, .F. )
	
	oLayer:AddLine("BOX_PARAMETRO"			, 007)
	oPanelPar := oLayer:getLinePanel("BOX_PARAMETRO")
	TAFBrwPar(oPanelPar,oDlgMon,@lBackPar)
	
	
	If paramEtvTabelas
		nPercAux := IIf(paramEtvPeriodicos .Or. paramEtvNaoPeriodicos .Or. paramEtvIniciais,35,75)
		oLayer:AddLine("BOX_TABELAS"			, nPercAux)
		oPanelTbl := oLayer:getLinePanel("BOX_TABELAS")
		TafMonETab(oPanelTbl,,aChecks,@oMBrwTabs)
		oLayer:AddLine("BOX_RODAPE_TABELAS",005)
		oRodTabs := oLayer:getLinePanel("BOX_RODAPE_TABELAS")               
		TAFBrwRod(oRodTabs,'Tabelas',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)
	EndIf
	/*+-----------------------------------------------------+
	  | Cria as Views do Trabalhador e Eventos de acordo    |
	  | com os filtros Visão e Eventos					    	|
	  +-----------------------------------------------------+*/ 
	If !paramEtvTabelas .And.  (paramEtvIniciais .Or. paramEtvPeriodicos .Or. paramEtvNaoPeriodicos)
		If paramEtvIniciais .And. (!paramEtvPeriodicos .And. !paramEtvNaoPeriodicos)
			oLayer:AddLine("BOX_TRABALHADOR", 035)
			oPanelTrb := oLayer:getLinePanel("BOX_TRABALHADOR")
			TafMonETrb(oPanelTrb,,aChecks,@nRegSelTrb,@nRegSelEvt)
					
			oLayer:AddLine("BOX_RODTRABALHADOR", 005)
			oRodTrab  := oLayer:getLinePanel("BOX_RODTRABALHADOR")
			TAFBrwRod(oRodTrab,'Eventos',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)
		Else
			If (paramVisao == 1)
				oLayer:AddLine("BOX_PERIODICOS"		, 035)
				oLayer:AddLine("BOX_TRABALHADOR"	, 040)
				oLayer:AddLine("BOX_RODPERIODICOS"	, 005)

				oPanelEvt := oLayer:getLinePanel("BOX_PERIODICOS")
				oPanelTrb := oLayer:getLinePanel("BOX_TRABALHADOR")
				oRodEvts  := oLayer:getLinePanel("BOX_RODPERIODICOS")
				
				TafMonEPer(oPanelEvt,,aChecks,@nRegSelTrb,@nRegSelEvt)
				TafMonETrb(oPanelTrb,,aChecks,@nRegSelTrb,@nRegSelEvt)
				TAFBrwRod(oRodEvts,'Eventos',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)
				
			Else
				oLayer:AddLine("BOX_TRABALHADOR"	, 035)
				oLayer:AddLine("BOX_PERIODICOS"		, 040)
				oLayer:AddLine("BOX_RODPERIODICOS"	, 005)

				oPanelTrb := oLayer:getLinePanel("BOX_TRABALHADOR")
				oPanelEvt := oLayer:getLinePanel("BOX_PERIODICOS")
				oRodEvts  := oLayer:getLinePanel("BOX_RODPERIODICOS")
				
				TafMonETrb(oPanelTrb,,aChecks,@nRegSelTrb,@nRegSelEvt)
				TafMonEPer(oPanelEvt,,aChecks,@nRegSelTrb,@nRegSelEvt)
				TAFBrwRod(oRodEvts,'Eventos',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)
			EndIf
		EndIf
	Else
		If paramEtvPeriodicos .Or. paramEtvNaoPeriodicos
			nPercAux := IIf(paramEtvTabelas,35,75)
			oLayer:AddLine("BOX_EVENTOS",035)
			oLayer:AddLine("BOX_RODAPE_EVENTOS",005)
			
			If (paramVisao == 1)
				oLayer:addCollumn("COL_EVENTOS_PER", 050 ,.F.,"BOX_EVENTOS")
				oPanelEvt := oLayer:getColPanel("COL_EVENTOS_PER","BOX_EVENTOS")
				TafMonEPer(oPanelEvt,,aChecks,@nRegSelTrb,@nRegSelEvt)

				oLayer:addCollumn("COL_EVENTOS_TRB", 050 ,.F.,"BOX_EVENTOS")
				oPanelTrb := oLayer:getColPanel("COL_EVENTOS_TRB","BOX_EVENTOS")
				TafMonETrb(oPanelTrb,,aChecks,@nRegSelTrb,@nRegSelEvt)
				
				oLayer:addCollumn("COL_RODEVENTOS_PER"	, 100 ,.F.,"BOX_RODAPE_EVENTOS" )
				oRodEvts  := oLayer:getColPanel("COL_RODEVENTOS_PER","BOX_RODAPE_EVENTOS")
				TAFBrwRod(oRodEvts,'Eventos',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)
				
			Else
				oLayer:addCollumn("COL_EVENTOS_TRB", 050 ,.F.,"BOX_EVENTOS")
				oPanelTrb := oLayer:getColPanel("COL_EVENTOS_TRB","BOX_EVENTOS")
				TafMonETrb(oPanelTrb,,aChecks,@nRegSelTrb,@nRegSelEvt)

				oLayer:addCollumn("COL_EVENTOS_PER", 050 ,.F.,"BOX_EVENTOS")
				oPanelEvt := oLayer:getColPanel("COL_EVENTOS_PER","BOX_EVENTOS")
				TafMonEPer(oPanelEvt,,aChecks,@nRegSelTrb,@nRegSelEvt)
				
				oLayer:addCollumn("COL_RODEVENTOS_PER"	, 100 ,.F.,"BOX_RODAPE_EVENTOS" )
				oRodEvts  := oLayer:getColPanel("COL_RODEVENTOS_PER","BOX_RODAPE_EVENTOS")
				TAFBrwRod(oRodEvts,'Eventos',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)
			EndIf
		ElseIf paramEtvIniciais .And. paramEtvTabelas
			oLayer:AddLine("BOX_TRABALHADOR"	, 035)
			oLayer:AddLine("BOX_RODTRABALHADOR", 005)
			oPanelTrb := oLayer:getLinePanel("BOX_TRABALHADOR")
			oRodTrab  := oLayer:getLinePanel("BOX_RODTRABALHADOR")

			TafMonETrb(oPanelTrb,,aChecks,@nRegSelTrb,@nRegSelEvt)
			TAFBrwRod(oRodTrab,'Eventos',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)
		EndIf
	EndIf
	
	oLayer:AddLine("BOX_LEGENDA", 013)
	oPanelLeg := oLayer:getLinePanel("BOX_LEGENDA") 
	TAFBrrLeg(oPanelLeg,@oDlgMon)
	
	Activate MsDialog oDlgMon Centered	
	
	If lBackPar
		FWMsgRun(,{||TafMontes(.F.)},'Parâmetros de filtros','Carregando tela de parâmetros')
		lBackPar := .F.
	EndIf

	IIf(oDlgMon <> Nil,FreeObj(oDlgMon),)
	FLimpaTbls()

Return Nil 
//---------------------------------------------------------------------
/*/{Protheus.doc} TAFBrwRod
Cria painel com os botões para transmissão,exportação e edição dos registros
@author evandro.oliveira
@since 26/02/2016
@version 1.0
@param oPanel, objeto, (Objeto no qual os elemento devem ser criados)
@param cIdBrowse, character, (Id do Browse que os botões serão relacionados)
@param lBtnTrans, logico, (Indica que deve ser criado o botão de Transmissão)
@param lBtnExp, logico, (Indica que deve ser criado o botão de Exportação)
@param lBtnEdt, logico, (Indica que deve ser ciado o botão de Edição)
@param lBtnSCh, logico, (Indica que deve ser ciado o botão de Valida Schema)
@param aChecks, array, (Contem informações dos status selecionados na tela de parâmetros)
@param 	nRegSelTrb, numerico, Contador de Registros selecionados no browse trabalhador
@param 	nRegSelEvt, numerico, Contador de Registros selecionados no browse eventos 
@param oMBrwTabs, objeto, (Browse dos Eventos de Tabelas)
@return ${nil} 
/*/
//---------------------------------------------------------------------
Function TAFBrwRod(oPanel,cIdBrowse,lBtnExp,lBtnTrans,lBtnEdt,lBtnSCh,oBtnExp,oBtnTrans,oBtnEdt,oBtnSche,aChecks,nRegSelTrb,nRegSelEvt,oMBrwTabs)
Local oBrows   := Nil 
Local cDescEdt := ""
Local aColunas := {}
Local nLargura := 001
Local nAltura  := oPanel:NCLIENTHEIGHT 
Local oPanLeg  := Nil

Default lBtnTrans := .T.

	oPanLeg  := TPanel():New(00,00,"",oPanel,,.F.,.F.,,,10,20,.F.,.F.)
	oPanLeg:Align := CONTROL_ALIGN_ALLCLIENT
	oPanLeg:setCSS(QLABEL_AZUL_C)
	
	If lBtnTrans
		oBtnExp := TButton():New(001, nLargura,STR0082,oPanLeg,{||FSelItens(cIdBrowse,'EX',aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)}, 75,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Exportar XMLs"      
	   	oBtnExp:SetCSS(BTNLINK)
	   	nLargura+=100
	EndIf
	If lBtnExp
		oBtnTrans := TButton():New(001, nLargura,STR0083,oPanLeg,{||FSelItens(cIdBrowse,'TG',aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)}, 75,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Transmitir ao Governo"         
	   	oBtnTrans:SetCSS(BTNLINK)
	   	nLargura+=100
   	EndIf
   	If lBtnSch
		oBtnSche := TButton():New(001, nLargura,STR0174,oPanLeg,{||FSelItens(cIdBrowse,'VD',aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)}, 75,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Validação de Schemas"      
	   	oBtnSche:SetCSS(BTNLINK)
	   	nLargura+=100
	Endif		
   	If lBtnEdt
   		If cIdBrowse == "Eventos"
   			nLargura := oPanLeg:NCLIENTWIDTH * 0.43
   		EndIf
		oBtnEdt := TButton():New(001,nLargura,STR0080,oPanLeg,{||FSelItens(cIdBrowse,'EM',aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)}, 75,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Editar Movimentação" 
	   	oBtnEdt:SetCSS(BTNLINK)
	EndIf
	
Return Nil 
//---------------------------------------------------------------------
/*/{Protheus.doc} TAFBrwPar
Cria Painel com o botão da Tela de Parâmetros
@author evandro.oliveira
@since 29/02/2016
@version 1.0
@param oPanel, objeto, (Objeto no qual o painel deve ser criado)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Function TAFBrwPar(oPanel,oDlgMon,lBackPar)
Local cMsgPar := ""

	oPanPar  := TPanel():New(00,00,"",oPanel,,.F.,.F.,,,012,012,.T.,.F.)
	oPanPar:Align := CONTROL_ALIGN_ALLCLIENT
	oPanPar:setCSS( QLABEL_AZUL_A )
	
	oBttPar := TButton():New(oPanPar:NCLIENTHEIGHT * 0.085 , 010, STR0099,oPanel,{||oDlgMon:End(),lBackPar := .T./*,FWMsgRun(,{||TafMontes(.F.)},'Parâmetros de filtros','Carregando tela de parâmetros')*/}, 60,17,,,.F.,.T.,.F.,,.F.,,,.F. )   
   	oBttPar:SetCSS(CSSBOTAO)

	cMsgPar := FONT_HELP
	cMsgPar += STR0100 + '<br>' 
	oSayPar 	:= TSay():New(oPanPar:NCLIENTHEIGHT * 0.150 ,095,{||cMsgPar},oPanPar,,,,,,.T.,,,oPanel:NCLIENTWIDTH * 0.40,030,,,,,,.T.)
	oSayPar:setCSS(QLABEL_AZUL_A_FONTE)

Return Nil 
//---------------------------------------------------------------------
/*/{Protheus.doc} FLimpaTbls
Apaga Arquivo de Trabalho
@author evandro.oliveira
@since 01/03/2016
@version 1.0
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FLimpaTbls()

	If Select((cAliasTab)) > 0
		(cAliasTab)->(dbCloseArea())
	EndIf

	FErase(cArqTabls + GetDbExtension()) 
	FErase(cArqTabls + OrdBagExt())
	
	If Select((cAliasEvt)) > 0
		(cAliasEvt)->(dbCloseArea())
	EndIf

	FErase(cArqEvts + GetDbExtension()) 
	FErase(cArqEvts + OrdBagExt())

Return Nil 

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFBrrLeg
Legenda do Rodapé 
@author evandro.oliveira
@since 29/02/2016
@version 1.0
@param oPanel, objeto, (Objeto no qual a legenda deve ser criada)
@param oDlgMon,objeto, (Parent)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Function TAFBrrLeg(oPanel,oDlgMon)
Local cMsgLegd    := ""
Local cTitLegd    := ""
Local cMsgAmb     := ""
Local cAmbEsocial := GetNewPar( "MV_TAFAMBE", "3" )
Local cNmAmb	  := ""

	//Verifica qual tipo de ambiente foi configurado 
	//pela wizard de configuração do esocial
	If cAmbEsocial == "1"
		cNmAmb := STR0171 //Produção
	ElseIf cAmbEsocial == "2"
		cNmAmb := STR0172 //Pré-produção - dados reais
	Else
		cNmAmb := STR0173 //Pré-produção - dados fictícios
	EndIf

	//cStyle   := "QLabel{ border-style:solid; border-color:#A0AAAE; border-bottom-width:3px;background-color:#D6E4EA}"
	oPanLgTop := TPanel():New(00,00,"",oPanel,,.F.,.F.,,CLR_WHITE,oPanel:NCLIENTWIDTH * 0.49,oPanel:NCLIENTHEIGHT * 0.28,.F.,.F.) 
	oPanLgTop:Align = CONTROL_ALIGN_TOP
	oPanLgTop:setCSS( QLABEL_AZUL_A )

	cMsgAmb := "<font size='2' color='RED'>"
	cMsgAmb +=  STR0170 + '<b>' + cNmAmb + '</b>' //Ambiente do eSocial configurado para transmissão de Eventos
	cMsgAmb +='</font>'
	oSayAmb := TSay():New(002,005,{||cMsgAmb},oPanLgTop,,,,,,.T.,,,oPanLgTop:NCLIENTWIDTH * 0.49,030,,,,,,.T.) 
	
	cTitLegd := FONT_HELP
	cTitLegd += '<b>'+ STR0101 + '</b><br><br>' //Legenda
	oSayTit 	:= TSay():New(015,005,{||cTitLegd},oPanLgTop,,,,,,.T.,,,oPanLgTop:NCLIENTWIDTH * 0.49,050,,,,,,.T.) 
	oSayTit:setCSS( "QLabel{background-color:#D6E4EA}" )
	
	oPanLgBot := TPanel():New(00,00,"",oPanel,,.F.,.F.,,CLR_WHITE,oPanel:NCLIENTWIDTH * 0.49,oPanel:NCLIENTHEIGHT * 0.36,.F.,.F.) 
	oPanLgBot:Align = CONTROL_ALIGN_TOP
	oPanLgBot:setCSS(QLABEL_AZUL_A)
	
	cMsgLegd := FONT_HELP
	cMsgLegd += '<font size="2" color="#000000">'
	cMsgLegd += '<b>'+ STR0102 + '</b> - '+ STR0104 + '<br>' //Com Pendência#Alguma pendência de algum evento existe para este trabalhador, ou até mesmo a inexistência de qualquer um deles.
	cMsgLegd += '<b>'+ STR0103 + '</b> - '+ STR0105 + '</font>' //Sem Pendência#Trabalhador com eventos transmitidos e validados pelo Governo.
	oSayLeg 	:= TSay():New(002,005,{||cMsgLegd},oPanLgBot,,,,,,.T.,,,oPanLgBot:NCLIENTWIDTH * 0.49,050,,,,,,.T.) 
	oSayLeg:setCSS( "QLabel{background-color:#D6E4EA}" )
	
	oBttSair := TButton():New(003,oPanLgBot:NCLIENTWIDTH * 0.47, STR0106,oPanLgBot,{||oDlgMon:End()}, 30,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Sair"
	oBttSair:SetCSS(CSSBOTAO)
	
Return Nil 
//---------------------------------------------------------------------
/*/{Protheus.doc} FOnMove
Valida a mudança de linha do TGrid
@author evandro.oliveira
@since 16/03/2016
@version 1.0
@param o, objeto, (instancia do objeto TGrid)
@param nMvType, numérico, (indica o tipo de movimento)
@param nCurPos, numérico, (indica a posição visual da linha selecionada)
@param nOffSet, numérico, (Indica a diferença de linhas, entre a posição
inicial e final)
@param nVisRows, numérico, (Indica o numero de linha visiveis na grade 
no momento da movimentação)
@param nCursorPos, numérico, (Variavel de controle do cursor no momento 
movimentação)
@param nRecno, numérico, (Numero da linha selecionada)
@param aRowsGer, array, (Array com o conteudo da Grid)
@param nLenData, numérico, (Numero de linhas da Grid)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FOnMove(o,nMvType,nCurPos,nOffSet,nVisRows,nCursorPos,nRecno,aRowsGer,nLenData)
	
	If nMvType == GRID_MOVEUP 
	    FMvGoUp(nOffSet,o,@nCursorPos,@nRecno,aRowsGer)
	Elseif nMvType == GRID_MOVEDOWN      
	    FMvGoDown(nOffSet,o,@nCursorPos,@nRecno,aRowsGer,@nLenData)
/*	ElseIf nMvType == GRID_MOVEPAGEDOWN 
		FMvGoEnd(nOffSet,o,@nCursorPos,@nRecno,aRowsGer,@nLenData)*/
	Endif

Return Nil
//---------------------------------------------------------------------
/*/{Protheus.doc} FMvGoUp
Movimenta uma linha do TGrid para cima.
@author evandro.oliveira
@since 16/03/2016
@version 1.0
@param nOffSet, numérico, (Indica a diferença de linhas, entre a posição
inicial e final)
@param o, objeto, (instancia do objeto TGrid)
@param nCursorPos, numérico, (Variavel de controle do cursor no momento 
movimentação)
@param nRecno, numérico, (Numero da linha selecionada)
@param aRowsGer, array, (Array com o conteudo da Grid)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FMvGoUp(nOffSet,oGrid,nCursorPos,nRecno,aRowsGer) 
Local lAdjustCursor:= .F.
    
    If nRecNo==1
        Return
    Endif
    
    If nCursorPos==0
        oGrid:scrollLine(-1)
        lAdjustCursor:= .T.
    Else         
        nCursorPos -= nOffSet
    Endif
    nRecno -= nOffSet   
       
    // atualiza linha corrente 
    oGrid:setRowData(nCursorPos, {|o| {aRowsGer[nRecno,1],aRowsGer[nRecno,2],aRowsGer[nRecno,3],aRowsGer[nRecno,4],aRowsGer[nRecno,5],aRowsGer[nRecno,6],aRowsGer[nRecno,7] } } )
       
    If lAdjustCursor 
        nCursorPos:= 0
    Endif
    oGrid:setSelectedRow(nCursorPos)
    
Return Nil 
//---------------------------------------------------------------------
/*/{Protheus.doc} FMvGoDown
Movimenta uma linha do TGrid para baixo.
@author evandro.oliveira
@since 16/03/2016
@version 1.0
@param nOffSet, numérico, (Indica a diferença de linhas, entre a posição
inicial e final)
@param o, objeto, (instancia do objeto TGrid)
@param nCursorPos, numérico, (Variavel de controle do cursor no momento 
movimentação)
@param nRecno, numérico, (Numero da linha selecionada)
@param aRowsGer, array, (Array com o conteudo da Grid)
@param nLenData, numérico, (Numero de linha do TGrid)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FMvGoDown(nOffSet,oGrid,nCursorPos,nRecno,aRowsGer,nLenData) 
Local lAdjustCursor := .F.   
Local nVisRows 	    := oGrid:getVisibleRows()
	
	If nRecno==nLenData
	    Return Nil
	EndIf   
	   
	If nCursorPos== nVisRows-1
	    oGrid:scrollLine(1)
	    lAdjustCursor:= .T.
	Else
	    nCursorPos += nOffSet
	EndIf                
	nRecno += nOffSet
	   
	// atualiza linha corrente 
	 oGrid:setRowData(nCursorPos, {|o| {aRowsGer[nRecno,1],aRowsGer[nRecno,2],aRowsGer[nRecno,3],aRowsGer[nRecno,4],aRowsGer[nRecno,5],aRowsGer[nRecno,6],aRowsGer[nRecno,7] } } )
	If lAdjustCursor
	    nCursorPos:= nVisRows-1 
	EndIf
	oGrid:setSelectedRow(nCursorPos)  
        
Return Nil 

Static Function FMvGoEnd(nOffSet,oGrid,nCursorPos,nRecno,aRowsGer,nLenData)
Local nVisRows := oGrid:getVisibleRows()
	
	If nRecno==nLenData
	    Return Nil
	EndIf                                     
       
    nRecno := nLenData
    oGrid:ClearRows()
    ShowData(nRecno - nVisRows + 1, nVisRows,nLenData,oGrid) 
    nCursorPos := nVisRows-1
    oGrid:setSelectedRow(nCursorPos) 
Return Nil 

//---------------------------------------------------------------------
/*/{Protheus.doc} ShowData
Cria uma nova linha no TGrid
@author evandro.oliveira
@since 16/03/2016
@version 1.0
@param nFirstRec, numérico, (linha q deve começar a inclusão)
@param nCount, numérico, (quantidade de linhas a serem criadas)
@param nLenData, numérico, (total de linhas do Grid)
@param oGrid, objeto, (instancia do objeto TGrid)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function ShowData( nFirstRec, nCount,nLenData,oGrid ) 
Local nX	 := 0
Local nRec   := 0
Local nY 	 := 0
Local bLinha := {||}

Default nCount := 30

    For nX:=0 to nCount-1
        nRec:= nFirstRec+nX
        If nRec > nLenData
            Return Nil 
        EndIf
        nY:= Str( nRec )            
        bLinha:= "{|o| { Self:aData["+nY+",1], Self:aData["+nY+",2], Self:aData["+nY+",3], Self:aData["+nY+",4], Self:aData["+nY+",5], Self:aData["+nY+",6], Self:aData["+nY+",7] } }"
        oGrid:setRowData( nX, &bLinha )
    Next i
    
Return Nil 
//---------------------------------------------------------------------
/*/{Protheus.doc} FSalvProf
Grava os Parâmentros em um arquivo de profile
@author evandro.oliveira
@since 07/04/2016
@version 1.0
@return ${boolean}, ${A função MemoWrite Retorna True ou False}
/*/
//---------------------------------------------------------------------
Static Function FSalvProf ()
Local  nX			:= 0
Local  cWrite		:= ""
Local  cBarra		:= If ( IsSrvUnix () , "/" , "\" )
Local  lRet			:= .F.	    
Local  cUserName	:= __cUserID
Local  cNomeProf 	:= ""

// --> Gera a string em formato JSON
cWrite := FwJsonSerialize(aParamES)
	
cNomeProf	:=	FunName() +"_" +cUserName
	
Return (MemoWrite ( cBarra + "PROFILE" + cBarra + Alltrim ( cNomeProf ) + ".PRB" , cWrite ))

/*/{Protheus.doc} FConvType
Verifica o Tipo de dado do parâmetro e o retorna 
em uma String.
@author evandro.oliveira
@since 07/04/2016
@version 1.0
@param cPar, character, (Valor do Parâmetro)
@return ${string}, ${string com o tipo de dado}
/*/
Static Function FConvType(cPar)
Local cString 	:= ""
Local nX 		:= 0
Local nY		:= 0
	
	
	If ValType(cPar) == "L"
		cString := IIf(cPar,'.T.','.F.')
	ElseIf ValType(cPar) == "D"
		cString := "'" + DTOC(cPar)	+ "'"
	ElseIf ValType(cPar) == "N"
		cString := AllTrim(Str(cPar))
	ElseIf ValType(cPar) == "C"
		cString := cPar
	ElseIf ValType(cPar) == "A"
		cString += "'["
		For nX := 1 to Len(cPar)
			cString += "["
			For	nY := 1 to Len(cPar[nX])
				If ValType(cPar[nX][nY]) == "L"
					If Len(cPar[nX]) = nY
						cString += IIf(cPar[nX][nY],'true','false') 
					Else
						cString += IIf(cPar[nX][nY],'true','false') + ","
					EndIf
				Else
					If Len(cPar[nX]) = nY
						cString +=  '|' + AllTrim(cPar[nX][nY])+ '|' 
					Else
						cString +=  '|' + AllTrim(cPar[nX][nY])+ '|' + ","
					EndIf
				EndIf
				
			Next
			
			If Len(cPar) = nX
				cString += "]]'"
			Else
				cString += "],"
			EndIf
			
		Next		
	Else
		MsgInfo('Problemas na tentativa de gravar o profile dos parâmetros.')
	EndIf
	
Return cString
//---------------------------------------------------------------------
/*/{Protheus.doc} FLoadProf
Lê arquivo de profile e "alimenta" os parâmetros
@author evandro.oliveira
@since 07/04/2016
@version 1.0
@return ${lRetorno}, ${Informa se a rotina foi executada com sucesso}
/*/
//---------------------------------------------------------------------
Static Function FLoadProf()
Local nJ			:=	0
Local cBarra 		:= 	Iif ( IsSrvUnix() , "/" , "\" )
Local cUserName		:= __cUserID
Local cNomeProf 	:= ""
Local aParLoad		:= {}
Local aAuxPar		:= {}
Local lRetorno		:= .F.
Local cJsonProf		:= ""
Local cArquivo		:= ""
Local aObjProf		:= Nil

Private cLinha		:=	""
	
	If !ExistDir ( cBarra + "PROFILE" + cBarra )
		Makedir ( cBarra + "PROFILE" + cBarra )
	EndIf
	
	cNomeProf	:=	FunName() +"_" +cUserName
	cArquivo := cBarra + "PROFILE" + cBarra + Alltrim ( cNomeProf ) + ".PRB" 

	If File ( cArquivo )
	
		If FT_FUse ( cArquivo ) <> -1
	
			FT_FGoTop ()
			While ( !FT_FEof () )
				cLinha := FT_FReadLn () 
				//aAdd(aParLoad,&(cLinha))
				cJsonProf += cLinha 
				FT_FSkip ()
			Enddo		
			
			If FT_FUse() != -1
				lRetorno := .T.
			EndIf
			
			// Deserializa a String JSON 
			If FwJsonDeserialize(cJsonProf, @aObjProf)
			
				If Len(aObjProf) == Len(aParamES)
					For nJ := 1 To Len(aObjProf)
						aParamES[nJ] := aObjProf[nJ]
					Next nJ
				Else
					lRetorno := .F.
				EndIf
			Else
				//Apago o arquivo quando não está de acordo para que na proxima execução
				//o sistema recrie corretamente evitando error.log.
				FErase(cArquivo,,.T.)
				lRetorno := .F.
			EndIf
		EndIf
	EndIf

Return (lRetorno)
//---------------------------------------------------------------------
/*/{Protheus.doc} FSelItens
Verifica os itens com "Marca" para a edição ou transmissão dos mesmos.
@author evandro.oliveira
@since 26/02/2016
@version 1.0
@param cIdBrowse, 	character, (Identificador do Browse)
@param cIdBotao, 		character, (Identificador do botão que está executando 
@param aChecks, 		array, 		(Status selecionados nos parâmetros)
@param nRegSelTrb, 	numerico, 	(Contador de Itens selecionados no browse trabalhador)
@param nRegSelEvt, 	numerico, 	(Contador de Itens selecionados no browse eventos)
@param oMBrwTabs, 	objeto, 	(Browse dos eventos de tabela)
a chamada da função)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FSelItens(cIdBrowse,cIdBotao,aChecks,nRegSelTrb,nRegSelEvt,oMBrwTabs)
Local nTop	 	 := 0
Local nLeft	 	 := 0
Local nBottom  	 := 0
Local nRight	 := 0
Local nLin	     := 005
Local nCol	 	 := 0
Local nTamCol	 := 0
Local oSize 	 := FwDefSize():New(.F.)
Local aSelStus 	 := Array(Len(aChecks))
Local aItsSelc   := {}
Local nX 		 := 0
Local cMsgBtt	 := ""
Local cRadio1	 := ""
Local cRadio2	 := ""
Local nRadio	 := 1
Local lDetal	 := .F.
Local lOk		 := .F.
Local lVirgula 	 := .F.
Local cStatus	 := ""
Local cRecNos	 := ""
Local lEnd	 	 := .T.
Local aEvtsSel 	 := {}
Local aIdsSel  	 := {}
Local cMsgRet  	 := ""
Local lMultEvt   := .F.
Local cMsgBtt	 := ""
Local cMsgErr	 := ""
Local cMsgTit	 := ""

DEFAULT  cIdBrowse := ''
DEFAULT  cIdBotao := ''
DEFAULT  aChecks := {}
DEFAULT  nRegSelTrb := 0
DEFAULT  nRegSelEvt := 0
DEFAULT  oMBrwTabs := NIL
	
	FVerChks(@lDetal,@cRecNos,@aEvtsSel,@aIdsSel,@lMultEvt,cIdBrowse,cIdBotao,@nRegSelTrb,@nRegSelEvt,oMBrwTabs)
	
	If !lDetal
		If Len(aEvtsSel) > 0 .Or. Len(aIdsSel) > 0
			nTop    := oSize:aWindSize[1] - (oSize:aWindSize[1] * 0.73)
			nLeft   := oSize:aWindSize[2] - (oSize:aWindSize[2] * 0.70)
			nBottom := oSize:aWindSize[3] - (oSize:aWindSize[3] * 0.67)
			nRight  := oSize:aWindSize[4] - (oSize:aWindSize[4] * 0.70)
		
			Define MsDialog oDlgT Title "Seleção de Status" From nTop,nLeft To nBottom,nRight  Pixel 
			
			oPanel := TPanel():New(00,00,"",oDlgT,,.F.,.F.,,,10,20,.F.,.F.)
			oPanel:Align := CONTROL_ALIGN_ALLCLIENT
			oPanel:setCSS(QLABEL_AZUL_D)
			
			cMsgTit := "Selecione os Status que devem ser considerados para "
			cMsgTit += IIf(cIdBotao == 'EM',"Consulta - Edição ",IIf(cIdBotao == "EX"," Geração dos Xmls ","Transmissão "))
			cMsgTit += "dos registros Selecionados."
			
			oSayTit := TSay():New(nLin,oPanel:NCLIENTWIDTH  * 0.02,{||cMsgTit},oPanel,,,,,,.T.,,,oPanel:NCLIENTWIDTH * 0.45,030,,,,,,.T.)	
   			nLin += 25
			
			For nX := 1 To Len(aChecks)	
				nCol++
				nTamCol := IIf(nCol==1,oPanel:NCLIENTWIDTH * 0.12,oPanel:NCLIENTWIDTH * 0.28)
				If aChecks[nX][1]	
					aSelStus[nX] := .T.
		  			&('oChk' + AllTrim(Str(nX))) := TCheckBox():New(nLin,nTamCol,aChecks[nX][3],&("{|u|IIf (PCount()==0,aSelStus[" + AllTrim(Str(nX)) + " ],aSelStus[" + AllTrim(Str(nX)) + "] := u)}"),oPanel,100,210,,,,,,,,.T.,,,) 
					&('oChk' + AllTrim(Str(nX))):Enable()
				Else
					aSelStus[nX] := .F.
		  			&('oChk' + AllTrim(Str(nX))) := TCheckBox():New(nLin,nTamCol,aChecks[nX][3],&("{|u|IIf (PCount()==0,aSelStus[" + AllTrim(Str(nX)) + " ],aSelStus[" + AllTrim(Str(nX)) + "] := u)}"),oPanel,100,210,,,,,,,,.T.,,,) 
					&('oChk' + AllTrim(Str(nX))):Disable()
				EndIf
				nLin += IIf(nCol==2,10,0)
				nCol := IIf(nCol==2,0,nCol)
			Next nX
			
			cRadio1 := "Periódicos/Não Periódicos"
			cRadio2 := "Trabalhador"
		
			nLin+= 10
			cMsgBtt := IIf(cIdBotao == 'EM',"Consultar/Editar",IIf(cIdBotao == "EX","Gerar Xmls","Transmitir"))
			//oBttOK   := TButton():New(nLin,oPanel:NCLIENTWIDTH * 0.05,cMsgBtt,oDlgT,{||lOk := .T.,oDlgT:End() }, 70,12,,,.F.,.T.,.F.,,.F.,,,.F. )
			//oBttSair := TButton():New(nLin,oPanel:NCLIENTWIDTH * 0.3,"Cancelar",oDlgT,{||oDlgT:End()},70,12,,,.F.,.T.,.F.,,.F.,,,.F. )  
		   //	oBttOK:SetCSS(BTNLINK) 
			Activate MsDialog oDlgT ON INIT (EnchoiceBar(oDlgT,{||lOk :=.T.,oDlgT:End()},{||oDlgT:End()},,,,,.F.,.F.,.F.,.T.,.F.))

			If lOk
				//Considera os Status Selecionados
				For nX := 1 To Len(aSelStus)
					If 	aSelStus[nX]
						IIf (lVirgula,cStatus += ",",lVirgula := .T.)
						cStatus += IIf(aChecks[nX][4] == STATUS_NAO_PROCESSADO[1],"' '","'" + AllTrim(Str(aChecks[nX][4])) + "'")
					EndIf
				Next nX
			EndIf	
		Else
			cMsgErr := IIf(cIdBotao == 'EM',STR0097,IIf(cIdBotao == "EX",STR0096,STR0092)) //"Edição"#"Exportação"#"Transmissão"
			MsgStop(STR0098 + cMsgErr) //"Selecionar ao menos 1 item para a operação de "	
		EndIf
	Else
		lOk := .T.
	EndIf
	
	If lOk 
		//Quando selecionado registros do painel da direita eu considero os status dos parâmetros
		If lDetal
			For nX := 1 To Len(aChecks)
				If 	aChecks[nX][1]
					IIf (lVirgula,cStatus += ",",lVirgula := .T.)
					cStatus += IIf(aChecks[nX][4] == STATUS_NAO_PROCESSADO[1],"' '","'" + AllTrim(Str(aChecks[nX][4])) + "'")
				EndIf
			Next nX
		EndIf
		
		If cIdBotao == "EX" 
			cPathXml := cGetFile(STR0087 + "|*.*", STR0088, 0,, .T., GETF_LOCALHARD + GETF_RETDIRECTORY, .T. ) //Diretorio#Procurar
			If !Empty(AllTrim(cPathXml))
				If paramVisao == 2
					FWMsgRun(,{||TAFProc4Tss(.F.,aEvtsSel,cStatus,cPathXml,aIdsSel,,,@cMsgRet,.T.)},STR0089,STR0090)//"Geração de XMLs"#"Gerando os Xmls Selecionados"
				Else
					FWMsgRun(,{||TAFProc4Tss(.F.,aEvtsSel,cStatus,cPathXml,,cRecNos,,@cMsgRet,.T.)},STR0089,STR0090)//"Geração de XMLs"#"Gerando os Xmls Selecionados"
				EndIf
				
				If Empty(cMsgRet)
					MsgInfo(STR0091) //"Processamento Finalizado"
				Else	
					MsgInfo(cMsgRet)
				EndIf
			EndIf
		ElseIf cIdBotao == "TG" 
			If paramVisao == 2
				FWMsgRun(,{||TAFProc4Tss(.F.,aEvtsSel,cStatus,,aIdsSel,,@lEnd,@cMsgRet)},STR0089,STR0090)//"Geração de XMLs"#"Gerando os Xmls Selecionados"
			Else
				FWMsgRun(,{||TAFProc4Tss(.F.,aEvtsSel,cStatus,,,cRecNos,@lEnd,@cMsgRet)},STR0089,STR0090)//"Geração de XMLs"#"Gerando os Xmls Selecionados"	
			EndIf
			If lEnd
				Aviso(STR0094,cMsgRet,{STR0077},3) //"Transmissão e-Social"
				If cIdBrowse == 'Tabelas' 
					FWMsgRun(,{||TafMonETab(,.T.,aChecks,@oMBrwTabs)},STR0166,STR0167) //"Atualizar Browser"#"Atualizando Browser"       
				ElseIf cIdBrowse == 'EvtsPer' 
					FWMsgRun(,{||TafMonEPer(,.T.,aChecks,@nRegSelTrb,@nRegSelEvt)},STR0166,STR0167) //"Atualizar Browser"#"Atualizando Browser" 
				ElseIf cIdBrowse == 'Trabalhador' 
					FWMsgRun(,{||TafMonETrb(,.T.,aChecks,@nRegSelTrb,@nRegSelEvt)},STR0166,STR0167) //"Atualizar Browser"#"Atualizando Browser" 
				EndIf
				
				If MsgYesNo( STR0163 , STR0164 ) //"Deseja abrir os detalhes da transmissão?" ## "Monitor do eSocial - Detalhes"
					FWMsgRun(,{||TafMonDet(Nil,cStatus,'',aEvtsSel,.T.,lMultEvt,cRecNos,aIdsSel,lDetal,cIdBrowse)},STR0084,STR0085) //'Detalhamento'#Consultando Registros no RET'
				Endif
			EndIf
		ElseIf cIdBotao == "VD"
			TafGerSch( aEvtsSel , cStatus ) //Valida Schema
		Else
			FWMsgRun(,{||TafMonDet(Nil,cStatus,'',aEvtsSel,.T.,lMultEvt,cRecNos,aIdsSel,lDetal,cIdBrowse)},STR0084,STR0085) //'Detalhamento'#Consultando Registros no RET'
			If cIdBrowse == 'Tabelas'
				FWMsgRun(oPanelTbl:oParent,{||TafMonETab(,.T.,aChecks,@oMBrwTabs)})
			ElseIf cIdBrowse == 'EvtsPer'
				FWMsgRun(oPanelEvt:oParent,{||TafMonEPer(,.T.,aChecks,@nRegSelTrb,@nRegSelEvt)})
			ElseIf cIdBrowse == 'Trabalhador'
				FWMsgRun(oPanelTrb:oParent,{||TafMonETrb(,.T.,aChecks,@nRegSelTrb,@nRegSelEvt)})
			EndIf
		EndIf
	EndIf
	
Return Nil 

//---------------------------------------------------------------------
/*/{Protheus.doc} FVerChks
Verifica a Seleção dos Itens dos Browses de Tabelas,Trabalhador e Eventos 
Os Browses Trabalhador e Eventos variam de posição na tela de acordo com os 
parâmetros, o Browse localizado a esquerda é um aglutinado dos itens do browse 
da direita, sendo assim o browse da direita tem um detalhamento do item 
posicionado no da direita; Não é permitido que os 2 browses sejam marcados.
@author evandro.oliveira
@since 07/04/2016
@version 1.0
@param lDetal, ${param_type}, (Descrição do parâmetro)
@param cRecNos, character, (Descrição do parâmetro)
@param aEvtSel, array, (Descrição do parâmetro)
@param aIdsSel, array, (Descrição do parâmetro)
@param lMultEvt, ${param_type}, (Descrição do parâmetro)
@param cIdBrowse, character, (Descrição do parâmetro)
@param cIdBotao, character, (Descrição do parâmetro)
@param nRegSelTrb, numérico, (Descrição do parâmetro)
@param nRegSelEvt, numérico, (Descrição do parâmetro)
@param oMBrwTabs, objeto, (Descrição do parâmetro)
@return ${Nil}
/*/
//---------------------------------------------------------------------
Static Function FVerChks(lDetal,cRecNos,aEvtSel,aIdsSel,lMultEvt,cIdBrowse,cIdBotao,nRegSelTrb,nRegSelEvt,oMBrwTabs)
Local cCmpMark  := ""
Local cAliasP	:= ""
Local lVirgula  := .F.
Local nLinBrwEv := 0
Local nLinBrwTr := 0
Local lSelAll   := .T.

Default cRecNos := ""

	If cIdBrowse == "Tabelas"
	
		nLinBrw := oMBrwTabs:oBrowse:nAt
		dbSelectArea(cAliasTab)
		dbGoTop(cAliasTab)
		While (cAliasTab)->(!Eof())
			If !Empty((cAliasTab)->MARK)
				aAdd(aEvtSel,TAFRotinas(Substr((cAliasTab)->XEVENTO,1,6),4,.F.,2))
			EndIf
			(cAliasTab)->(dbSkip())
		EndDo
		oMBrwTabs:GoTo(nLinBrw)
	Else
		nLinBrwTr := oMarkTrb:oBrowse:nAt
		nLinBrwEv := oMarkEvt:oBrowse:nAt
		If paramVisao == 1
			dbSelectArea(cAliasTrb)
			dbGoTop(cAliasTrb)
			//Verifico se no Painel do Trabalhador há registros selecionados tbm
			While  (cAliasTrb)->(!Eof())
				If !Empty((cAliasTrb)->C9V_OK)	
					IIf (lVirgula,cRecNos += ",",lVirgula := .T.)
					cRecNos += AllTrim(Str((cAliasTrb)->RECNO))
				EndIf
				(cAliasTrb)->(dbSkip())
			EndDo
			lVirgula:= .F.	
			oMarkTrb:GoTo(nLinBrwTr)
			
			lDetal := IIf(!Empty(AllTrim(cRecNos)),.T.,.F.)
			
			If !lDetal
				dbGoTop(cAliasEvt)
				While (cAliasEvt)->(!Eof())
					If !Empty((cAliasEvt)->MARK)
						aAdd(aEvtSel,TAFRotinas(Substr((cAliasEvt)->XEVENTO,1,6),4,.F.,2))
					EndIf
					(cAliasEvt)->(dbSkip())
				EndDo
				oMarkEvt:GoTo(nLinBrwEv)
			Else
				//Quando seleciono os registros do painel da direita, considero o registro posicionado na esquerda
				aAdd(aEvtSel,TAFRotinas(Substr((cAliasEvt)->XEVENTO,1,6),4,.F.,2))
			EndIf
		Else
		
			dbSelectArea(cAliasEvt)
			dbGoTop(cAliasEvt)
			//Verifico se no Painel do Trabalhador há registros selecionados tbm
			While  (cAliasEvt)->(!Eof())
				//If !Empty((cAliasEvt)->MARK)	
					If !Empty((cAliasEvt)->MARK)
						aAdd(aEvtSel,TAFRotinas(Substr((cAliasEvt)->XEVENTO,1,6),4,.F.,2))
						lSelAll := .F. //Flag que indica que um dos eventos foi selecionado, portante não devo considerar todos no detalhamento
					EndIf
				//EndIf
				(cAliasEvt)->(dbSkip())
			EndDo
			
			If lSelAll
				dbGoTop(cAliasEvt)
				While  (cAliasEvt)->(!Eof())
					aAdd(aEvtSel,TAFRotinas(Substr((cAliasEvt)->XEVENTO,1,6),4,.F.,2))
					(cAliasEvt)->(dbSkip())
				EndDo
			Endif
			
			lVirgula:= .F.
			oMarkEvt:GoTo(nLinBrwEv)
			
			lDetal := IIf(Len(aEvtSel) > 0,.T.,.F.)
			
			If !lDetal
				dbGoTop(cAliasTrb)
				While (cAliasTrb)->(!Eof())
					If !Empty((cAliasTrb)->C9V_OK)
						aAdd(aIdsSel,(cAliasTrb)->C9V_ID)
					EndIf
					(cAliasTrb)->(dbSkip())
				EndDo
				oMarkTrb:GoTo(nLinBrwTr)
			Else
				//Quando seleciono os registros do painel da direita, considero o registro posicionado na esquerda
				aAdd(aIdsSel,(cAliasTrb)->C9V_ID)
			EndIf
		EndIf	
	EndIf	
	
Return Nil 
//---------------------------------------------------------------------
/*/{Protheus.doc} MtFCalOk
Checa marcacao das filiais para calculo por empresa 
@author eduardo.mantoan
@since 20/03/2017
@version 1.0
@return ${lRetorno}, ${Informa se a rotina foi executada com sucesso}
/*/
//---------------------------------------------------------------------
Static Function MtFCalOk(aFilsCalc,lValidaArray,lMostraTela,lConsolida,nValida)
	Local lRet    	:= .F.
	Local nX   	  	:= 0
	Local nOpca		:= 0
	Local nPos		:= 0
	Local aEmpresas := {}
	
	Default lMostraTela := .T.
	Default lConsolida	:= .F.
	Default nValida		:= 0
	
	If !lValidaArray
		aFilsCalc := {}
		lRet := .T.
	Else
		//-- Checa se existe alguma filial marcada na confirmacao
		If !(lRet := aScan(aFilsCalc,{|x| x[1]}) > 0) .And. lMostraTela
			Aviso(OemToAnsi("Atenção"),OemToAnsi("Nenhuma filial foi selecionada"),{"Ok"})
		EndIf
	
		//-- Se rotina consolidada, valida se todas as filiais da empresa (CNPJ+IE) foram marcadas
		If lRet .And. lConsolida
			For nX := 1 To Len(aFilsCalc)
				If nValida == 1         		// CNPJ Igual
					nPos := aScan(aEmpresas,{|x| x[3] == aFilsCalc[nX,4]})
				ElseIf nValida == 2			// CNPJ + I.E. iguais
					nPos := aScan(aEmpresas,{|x| x[1] == aFilsCalc[nX,4]+aFilsCalc[nX,5]})
				ElseIf nValida == 3			// CNPJ Raiz
					nPos := aScan(aEmpresas,{|x| x[4] == Substr(aFilsCalc[nX,4],1,8)})
				ElseIf nValida == 4			// CNPJ + Insc.Municipal iguais
					nPos := aScan(aEmpresas,{|x| x[5] == aFilsCalc[nX,4]+aFilsCalc[nX,6] })
				Else						// Legado - n valida
					nPos := 0
				EndIf
			
				If !Empty(nPos) .And. aFilsCalc[nX,1] # aEmpresas[nPos,2]
					If Empty(nOpca)
						If lMostraTela
							nOpca := Aviso(STR0030,STR0056,{STR0057,STR0058,STR0059},2) //"A execuo desta rotina foi parametrizada para modo consolidado   foram selecionadas todas as filiais de uma ou mais empresas. Deseja que estas filiais sejam adicionadas a seleo ou mant a seleo atual?"
						Else
							nOpca := 1
						EndIf
					EndIf
					If nOpca == 1
						aEmpresas[nPos,2] := .T.
					Else
						If nOpca == 3
							lRet := .F.
						EndIf
						Exit
					EndIf
				ElseIf Empty(nPos)
					aAdd(aEmpresas,{aFilsCalc[nX,4]+aFilsCalc[nX,5], aFilsCalc[nX,1], aFilsCalc[nX,4], Substr(aFilsCalc[nX,4],1,8), aFilsCalc[nX,4]+aFilsCalc[nX,6] })
				EndIf					
			Next nX
			
			If nOpca == 1
				aFilsCalc := {}
							
				//-- Percorre SM0 adicionando filiais com CNPJ+IE marcados
				SM0->(dbGoTop())
				If nValida < 2         		// CNPJ Igual
					SM0->(dbEval({|| If(aScan(aEmpresas,{|x| M0_CODIGO == cEmpAnt .And. x[3] == M0_CGC .And. x[2]}) == 0,NIL,aAdd(aFilsCalc,{.T.,M0_CODFIL,M0_FILIAL,M0_CGC,M0_INSC,M0_INSCM}))}))
				ElseIf nValida == 2			// CNPJ + I.E. iguais
					SM0->(dbEval({|| If(aScan(aEmpresas,{|x| M0_CODIGO == cEmpAnt .And. x[1] == M0_CGC+M0_INSC .And. x[2]}) == 0,NIL,aAdd(aFilsCalc,{.T.,M0_CODFIL,M0_FILIAL,M0_CGC,M0_INSC,M0_INSCM}))}))
				ElseIf nValida == 3			// CNPJ Raiz
					SM0->(dbEval({|| If(aScan(aEmpresas,{|x| M0_CODIGO == cEmpAnt .And. x[4] == SubStr(M0_CGC,1,8) .And. x[2]}) == 0,NIL,aAdd(aFilsCalc,{.T.,M0_CODFIL,M0_FILIAL,M0_CGC,M0_INSC,M0_INSCM}))}))
				ElseIf nValida == 4			// CNPJ + Insc.Municipal iguais
					SM0->(dbEval({|| If(aScan(aEmpresas,{|x| M0_CODIGO == cEmpAnt .And. x[5] == M0_CGC+M0_INSCM .And. x[2]}) == 0,NIL,aAdd(aFilsCalc,{.T.,M0_CODFIL,M0_FILIAL,M0_CGC,M0_INSC,M0_INSCM}))}))
				EndIf
				
				//-- Ordena por CNPJ+IE+Ins.Mun+Codigo para facilitar a quebra da rotina
				aSort(aFilsCalc,,,{|x,y| x[4]+x[5]+x[6]+x[2] < y[4]+y[5]+x[6]+y[2]})
				
			ElseIf nOpca # 3
				//-- Deleta filiais que nao serao processadas
				nX := 1
				While nX <= Len(aFilsCalc)
					If !aFilsCalc[nX,1]
						aDel(aFilsCalc,nX)
						aSize(aFilsCalc,Len(aFilsCalc)-1)
					Else
						nX++
					EndIf
				End
			EndIf
		EndIf	
	EndIf

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} MtFClTroca
Troca marcador entre x e branco 
@author eduardo.mantoan
@since 20/03/2017
@version 1.0
@return ${lRetorno}, ${Informa se a rotina foi executada com sucesso}
/*/
//---------------------------------------------------------------------
Static Function MtFClTroca(nIt,aArray,nValida,nSelCNPJIE,cSelCNPJIE)
	Default nValida := 0 	//1= Valida apenas CNPJ com mesmo numero MatFilCalc() / 2=Valida apenas CNPJ+IE com mesmo numero MatFilCalc()
							//3= Valida CNPJ Raiz (8 primeiros ditos) com mesmo nero/ 4= Valida CNPJ+IE+Insc.Municipal com mesmo nero
	If nValida == 0
		aArray[nIt,1] := !aArray[nIt,1]
	Else
		If aArray[nIt,1]
		   	nSelCNPJIE--
			If nSelCNPJIE==0
	 	   		cSelCNPJIE:=""
			Endif
			aArray[nIt,1] := !aArray[nIt,1]
		Else
	 		If nSelCNPJIE > 0
	 	    	If ( nValida==1 .and. aArray[nIt,4]==cSelCNPJIE ) .or. ( nValida==2 .and. aArray[nIt,4]+aArray[nIt,5]==cSelCNPJIE ) .or.;
	 	    		( nValida==3 .and. Substr(aArray[nIt,4],1,8) == Substr(cSelCNPJIE,1,8) ) .or. ( nValida==4 .and. aArray[nIt,4]+aArray[nIt,6] == cSelCNPJIE )
		 	   		nSelCNPJIE++
			 	   	aArray[nIt,1] := !aArray[nIt,1]
		 	  	Else
		 	  		If nValida == 1 
		 	  			//'SIGACUSCNPJ' ; 'A Consolidao por CNPJ est?habilitado. Selecione apenas Filiais com o mesmo CNPJ [' ; '] j?marcado, ou refasua seleo!'
			 	  		Help(nil,1,STR0060,nil,STR0061+Transform(cSelCNPJIE,"@R 99.999.999/9999-99")+STR0062,3,0)
			 	  	ElseIf nValida == 2
			 	  	   //'SIGACUSCNPJIE' ; 'A Consolidao por CNPJ+IE est?habilitado. Selecione apenas Filiais com o mesmo CNPJ+IE [' ; '] j?marcado, ou refa sua seleo!'
			 	  		Help(nil,1,STR0063,nil,STR0064+Transform(Substr(cSelCNPJIE,1,14),"@R 99.999.999/9999-99")+" - "+Substr(cSelCNPJIE,15)+STR0062,3,0)
			 	  	ElseIf nValida == 3
						//'SIGACUSCNPJP' ; 'A Consolidao por CNPJ Raiz est?habilitado. Selecione apenas Filiais com o mesmo CNPJ Raiz [' ; '] j?marcado, ou refa sua seleo!'
						Help(nil,1,STR0066,nil,STR0067+Transform(Substr(cSelCNPJIE,1,8),"@R 99.999.999")+" - "+Substr(cSelCNPJIE,15)+STR0062,3,0)
			 	  	Else	
						//'SIGACUSCNPJIM' ; 'A Consolidao por CNPJ + Insc.Municiap est?habilitado. Selecione apenas Filiais com o mesmo CNPJ e Inscrio Municipal [' ; '] j?marcado, ou refa sua seleo!'
						Help(nil,1,STR0068,nil,STR0069+Transform(Substr(cSelCNPJIE,1,14),"@R 99.999.999/9999-99")+" - "+Substr(cSelCNPJIE,15)+STR0062,3,0)
			 	  	Endif
		 	   	Endif
			Else
				nSelCNPJIE++ 
				If nValida==1									// Valida CNPJ 
					cSelCNPJIE := aArray[nIt,4]
				ElseIf nValida ==2								// Valida CNPJ + I.E.
					cSelCNPJIE := aArray[nIt,4]+aArray[nIt,5]
				ElseIf nValida ==3								// Valida CNPJ Raiz (oito primeiros ditos)
					cSelCNPJIE := Subs(aArray[nIt,4],1,8)
				Else											// Valida CNPJ + Insc.Municipal
					cSelCNPJIE := aArray[nIt,4]+aArray[nIt,6]
				Endif
				aArray[nIt,1] := !aArray[nIt,1]
	 		Endif
	 	Endif
	Endif 	   	
Return aArray


//---------------------------------------------------------------------
/*/{Protheus.doc} TafGerSch
Valida os Xmls com os schemas do governo.
@author graziella.souza
@since 03/05/2016
@param aEvents,array, (Eventos para filtro da query)
@version 1.0
@return ${nil}
/*/
//---------------------------------------------------------------------
Static Function TafGerSch(aEvtSel,cStatus)                     
Local nX				:= 0
Local cEvento			:= ""
Local lVirgula			:= .F.
Local cMsgRet			:= ""
Local cSchemasNotFound	:= ""	
Local lFindSchema		:= .F.
Local lFindProblem		:= .F.
Local lEnd				:= .F.
Local oSize     		:= FwDefSize():New(.F.)
Local aHeaderT  		:= {}
Local bMXml 			:= { || Processa( { || FShowXml( oMBrowse ), "Processando", "Buscando..." } ) } //##"Processando" ##"Buscando Informações"
Local aCampos			:= {	{"Filial"		, "C" , TamSx3( "C1E_FILIAL" )[1]		, 0	, .T. },; //FILIAL DO EVENTO
								{"Cadastro" 	, "C" , 25								, 0 , .T. },; //TABELA ONDE O CADASTRO FOI GRAVADO
								{"Id"		  	, "C" , TamSX3("C1E_ID")[1]				, 0 , .T. },; //ID DO CADASTRO NA TABELA
								{"Status"		, "C" , 20								, 0 , .T. },; //STATUS DO EVENTO 0/1/2/3/4/6/7
								{"Evento"		, "C" , 08								, 0 , .T. },; //EVENTO I/A/E
								{"Ativo"		, "C" , 06								, 0 , .T. },; //CADASTRO 1 - ATIVO OU 2 - NÃO
								{"Layout"		, "C" , 06								, 0 , .T. },; //LAYOUT EX S-1000
								{"Erro"			, "C" , 500								, 0 , .T. },; //MENSAGEM DE ERRO
								{"Atencao"		, "C" , 500								, 0 , .T. },; //MENSAGEM DE WARNNING
								{"Recno"		, "N" , 10								, 0 , .F. },; //RECNO DA TABELA PARA BUSCA DO XML
								{"Xml"			, "M" , 10								, 0 , .T. } } //GERAÇÃO DO XML PARA VALIDAÇÃO

If Substr(GetRpoRelease(),1,2) == '12'
	oTmpTRB1 := FWTemporaryTable():New("TRB1")
	oTmpTRB1:SetFields( aCampos )
	oTmpTRB1:Create() 
Else
	cArqTrab	:= CriaTrab(aCampos,.T.)
	//Seleciona o arquivo temporário como uma área de trabalho válida e atribui o Alias "TRB1"
	dbUseArea(.T.,"DBFCDX",cArqTrab,"TRB1",.T.,.F.)
	dbSelectArea("TRB1")
Endif
oProcess := MsNewProcess():New( {|lEnd| LoadTRB( aEvtSel , @cStatus , @cSchemasNotFound , @lFindProblem , @lFindSchema , oProcess ) } )
oProcess:Activate()

If lFindProblem
	cSchemasNotFound := Substr(cSchemasNotFound,1,Len(Alltrim(cSchemasNotFound))-1) //removendo ultima virgula de string
	cMsgRet  := STR0197 //"Não foi possivel encontrar o schema referente a esse(s) evento(s) dentro da pasta \schema\esocial\ no diretório \startPath\ ( exemplo: \system\schema\esocial\ )."
	cMsgRet  += STR0198 + CRLF + cSchemasNotFound + CRLF + STR0199 //'Verifique se o(s) arquivo(s): ' ## ' se encontra(m) dentro dela.'
	Aviso( STR0200 , cMsgRet , { STR0077 } , 3 ) //"Schema não encontrado!" ## "Validação dos Xml´s"
EndIf

If lFindSchema
	Define MsDialog oDlg1 TITLE "Validação de Schemas" From oSize:aWindSize[1],oSize:aWindSize[2] To oSize:aWindSize[3],oSize:aWindSize[4]  PIXEL   
		
	oLayer := FWLayer():New()
	oLayer:Init( oDlg1, .F. )
		
	oLayer:AddLine( "LINE01", 100 )
	oCabec   := oLayer:getLinePanel("LINE01")
		
	For nX := 1 To Len( aCampos )
		if aCampos[ nX , 5 ] //a posicao 5 do array indica se o campo deve aparecer no browse
			aAdd(aHeaderT,FWBrwColumn():New())
			aHeaderT[ len( aHeaderT ) ]:SetData( &( "{ || " + aCampos[nX][1] + " }" ) ) 
			aHeaderT[ len( aHeaderT ) ]:SetTitle(aCampos[nX][1])  
			aHeaderT[ len( aHeaderT ) ]:SetType(aCampos[nX][2])
			aHeaderT[ len( aHeaderT ) ]:SetSize(aCampos[nX][3])
			aHeaderT[ len( aHeaderT ) ]:SetDecimal(0)
		endif
	Next nX
	
	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias("TRB1")
	oMBrowse:SetColumns(aHeaderT)
	oMBrowse:SetDescription("Validação de Schemas" ) 
	oMBrowse:DisableDetails() 
	oMBrowse:SetUseFilter( .T. )
	oMBrowse:SetDBFFilter()
	oMBrowse:SetDoubleClick(bMXml)
	oMBrowse:Activate(oCabec) 
	
	ACTIVATE MsDialog oDlg1 CENTERED
EndIf

If Substr(GetRpoRelease(),1,2) == '12'
	oTmpTRB1:Delete() 
Else
	DbCloseArea("TRB1")
Endif

Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} FShowXml

Interface de visualização do XML e dos erros de schema

@Param	oBrowse	->	Objeto FWMBrowse para visualizar o resultado do processamento

@Author	graziella.souza
@Since	03/05/2017

@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FShowXml( oBrowse )

Local oModal		:=	Nil
Local cMsg		:=	""
Local cAlias		:=	oBrowse:Alias()
Local cError		:=	""

oModal := FWDialogModal():New()
oModal:SetTitle( "XML" )
oModal:SetFreeArea( 250, 250 )
oModal:SetEscClose( .T. )
oModal:SetBackground( .T. )
oModal:CreateDialog()

cMsg	:= ( cAlias )->XML
cError	:= ( cAlias )->ERRO

//Nos casos em que exista mensagem de erro do registro, a tela exibe as duas informações
If Empty( cError )
	TMultiGet():New( 030, 020, { || cMsg }, oModal:GetPanelMain(), 210, 190,, .T. ,,,, .T.,,,,,, .T.,,,,, .T. )
Else
	TSay():New( 010, 020, {|| STR0195 }, oModal:GetPanelMain(),,,,,, .T.,,, 210, 010 ) //"Erro(s) na validação de Schema"
	TMultiGet():New( 020, 020, { || cError }, oModal:GetPanelMain(), 210, 095,, .T. ,,,, .T.,,,,,, .T.,,,,, .T. )
	TSay():New( 125, 020, {|| STR0196 }, oModal:GetPanelMain(),,,,,, .T.,,, 210, 010 ) //"Mensagem"
	TMultiGet():New( 135, 020, { || cMsg }, oModal:GetPanelMain(), 210, 095,, .T. ,,,, .T.,,,,,, .T.,,,,, .T. )
EndIf

oModal:Activate()

Return()

//--------------------------------------------------------------------
/*/{Protheus.doc} LoadTRB

Função responsável por carregar os dados na tabela temporária TRB1 que será
utilizada na browse de validação de schema do Monitor do eSocial

@Param		aEvtSel				->	Array de Eventos selecionados no monitor
			cStatus				->	Variável contendo os status considerados no filtro
			cSchemasNotFound	->	Arquivos de schema não localizados
			lFindProblem		->	Flag que indica problemas no processamento
			lFindSchema			->	Flag que indica que arquivos de schema não foram localizados
			oProcess			->	Objeto MsNewProcess para que o usuário acompanhe o processamento
									através de uma barra de progressp

@Author	Luccas Curcio
@Since		26/05/2017

@Version	1.0
/*/
//---------------------------------------------------------------------
static function LoadTRB( aEvtSel , cStatus , cSchemasNotFound , lFindProblem , lFindSchema , oProcess )

Local nX			:=	0
Local nX			:=	0
Local nRecNo		:=	0
Local cTabela		:=	''
Local cLayout		:=	''
Local cFunction	:=	''
Local cSchema		:=	''
Local cStatus1	:=	iif( empty( cStatus ) , '0' , cStatus )
Local cArquivo	:=	''
Local cXml		:=	''
Local cError		:=	''
Local cWarning	:=	''
Local cStartPath	:=	getSrvProfString( "StartPath" , "" )
Local cAtivo		:=	''

oProcess:setRegua1( len( aEvtSel ) )
oProcess:setRegua1( 1 )

for nX:= 1 to len( aEvtSel )

	oProcess:incRegua1( STR0191 + aEvtSel[ nX , 4 ] ) //"Validando Schema - Evento: "
	
	cTabela 	:= alltrim( aEvtSel[ nX , 3 ] )
	cLayout		:= aEvtSel[ nX , 4 ]
	cFunction 	:= aEvtSel[ nX , 8 ] 
	cSchema		:= alltrim( aEvtSel[ nX , 9 ] ) + ".xsd" 
	cStatus1	:= strTran( strtran( cStatus , "'" , "" ) , "," , "|" )
	cArquivo	:= cStartPath + "Schema\Esocial\" + cSchema 
	
	//Verifica se Schema existe no diretório acima
	If !file( cArquivo )	
		cSchemasNotFound += '"' + cSchema + '" ' + CRLF
		lFindProblem := .T.	
	EndIf
	
	( cTabela )->( dbGoTop() )
	
	while !( cTabela )->( eof() ) .and. ( cTabela )->&( cTabela + "_STATUS" ) $ cStatus1
					
		iF !empty( aEvtSel[ nX , 8 ] )
		
			oProcess:incRegua2( STR0192 + ( cTabela )->&( cTabela + "_ID" ) ) //"Validando Schema - ID: "
		   	
		   	nRecNo	:=	( cTabela )->( Recno() )
		   	
		   	cXml	:=	&cFunction.( cTabela , , , .T. )
			cAtivo	:=	( cTabela )->&( cTabela + "_ATIVO" )
			
			( cTabela )->( dbGoTo( nRecNo ) )
			
			cTpEvento	:=	( cTabela )->&( cTabela + "_EVENTO" )
			cTpEvento	:=	iif( findFunction('TAFGetDTpEvento'), TAFGetDTpEvento( cTpEvento ) , cTpEvento )
			
			recLock("TRB1", .T.)
			TRB1->FILIAL	:= ( cTabela )->&( cTabela + "_FILIAL" )
			TRB1->EVENTO 	:= cTpEvento
			TRB1->CADASTRO 	:= FWX2Nome( cTabela )
			TRB1->ID 		:= ( cTabela )->&( cTabela + "_ID" )
			TRB1->STATUS	:= GetTafDStatus( ( cTabela )->&( cTabela + "_STATUS" ) )
          	TRB1->ATIVO		:= iif( cAtivo == '1' , 'Ativo' , 'Inativo' )
          	TRB1->LAYOUT	:= cLayout
			TRB1->XML 		:= cXml			
			TRB1->RECNO		:= nRecNo

			if File( cArquivo ) 
				// Valida um arquivo XML com o XSD - XML válido
				if XmlSVldSch ( cXml, cArquivo, @cError, @cWarning ) //xmlFVldSch(TRB1->XML, cArquivo, @cError, @cWarning)
					conOut( "[OK]XML from XSD" )					
				else
					conOut( "[ERROR]XML from XSD error" , "Error: " + cError , "Warning: "+ cWarning )
				endif
				
				lFindSchema := .T.
			else				
				cError	 := STR0193 + alltrim( aEvtSel[ nX , 9 ] ) + STR0194 //'Não foi possivel realizar a validação de schema referente a esse evento pois o arquivo "' ## '.xsd" não se encontra no diretório de arquivos de schema (  \schema\esocial\ dentro de \startPath\ ).'
				cWarning := cError			
			endif
			
			TRB1->ERRO 		:= cError
			TRB1->ATENCAO	:= cWarning
			TRB1->( msUnlock() )
			
			cError	 := ""
			cWarning := ""
		endif
		
		( cTabela )->( dbSkip() )
	
	enddo
next

return
