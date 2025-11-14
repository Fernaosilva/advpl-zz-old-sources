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
//--------------------------------------------------------------------
/*/{Protheus.doc} TAFMONTES
Tela de Parâmetros do Monitor e-Social
@author evandro.oliveira
@param lFirstTime - Indica de a tela está sendo chamada do monitor
ou se é a primeira execução.
@since 26/01/2016
@version 1.0
@return ${nil}
/*/
//--------------------------------------------------------------------
Function TafMontES(lFirstTime)

	Local oSize 	  as object
	Local nTop	  as numeric
	Local nLeft	  as numeric
	Local nBottom  	  as numeric
	Local nRight	  as numeric
	Local nX		  as numeric
	Local nLVisao  	  as numeric
	Local nAVisao  	  as numeric
	Local nLEvento 	  as numeric
	Local nAEvento 	  as numeric
	Local nLPeriod 	  as numeric
	Local nAPeriod 	  as numeric
	LoCAL nLStatus    as numeric
	Local aRowsGer    as array	
	Local lChkPenT    as logical
	Local lChkTras    as logical
	Local nCursorPos  as numeric
	Local nRecNo      as numeric
	Local nLenData 	  as numeric
	Local nTPGeral 	  as numeric
	Local oCPendTr 	  as object
	Local oCNProce 	  as object 
	Local oCValido 	  as object
	Local oCInvali 	  as object
	Local oSayAmb  	  as object
	Local lCloseDlg   as logical
	Local cMsgAmb 	  as char
	Local cAmbEsocial as char
	Local cNmAmb      as char
	Local cVerSchema  as char
	Local cIniEsoc	  as char
	Local cTamFont	  as char
	Local cTamFont1	  as char
	Local cTamFont2	  as char
	Local cTamFont3	  as char
	Local cTamFont4	  as char
	Local nVerLib	  as char
	Local lOkC8E	  as logical
	Local lTransFil   as logical 	
	Local lehMatriz	  as logical
	Local oGrid	  as object

	Private aHeadGer  		as array
	Private aParamES  		as array
	Private aEventosParm  	as array
	Private oMBrwTabs 		as object
	Private aStatus   		as array
	Private aLegEvts  		as array
	Private lMarkAll 		as logical
	Private lInformix		as logical
						
	Default lFirstTime := .T.

	oSize 	   := FwDefSize():New(.F.)
	nTop	   := 0
	nLeft	   := 0
	nBottom    := 0
	nRight	   := 0
	nX		   := 0
	nLVisao    := 0
	nAVisao    := 0
	nLEvento   := 0
	nAEvento   := 0
	nLPeriod   := 0
	nAPeriod   := 0
	nLStatus   := 0
	aRowsGer   := {}	
	lChkPenT   := .T. 
	lChkTras   := .T.
	lInformix  := (TcGetDb()=="INFORMIX")
	nCursorPos := 0
	nRecNo     := 1
	nLenData   := 0
	nTPGeral   := 0
	oCPendTr   := Nil 
	oCNProce   := Nil 
	oCValido   := Nil
	oCInvali   := Nil
	oSayAmb    := Nil
	lCloseDlg  := .F.
	cMsgAmb	   := ""
	cAmbEsocial	:= GetNewPar( "MV_TAFAMBE", "2" )
	cVerSchema	:= SuperGetMv('MV_TAFVLES',.F.,"02_04_01")
	cIniEsoc	:= SuperGetMv('MV_TAFINIE',.F.," ")
	cNmAmb	   	:= ""
	lOkC8E		:= .T.
	lTransFil 	:= SuperGetMv('MV_TAFTFIL',.F.,.F.) //Permite que seja realizado a transmissão pela Filial
	lehMatriz	:= .F.
	oGrid		:= Nil 

	aHeadGer  := {} 
	aParamES  := Array(15)
	aEventosParm  := {}
	oMBrwTabs := Nil
	lMarkAll	:= .F.
	aStatus := { {01,STR0001 ,STR0007}; //"Pendente/Inválido"#"TRANSMISSÃO NÃO EFETUADA - Informações inválidas que necessitam de revisão."
				,{02,STR0002 ,STR0008}; //"Transmitido/Aguardando"#"Aguardando retorno do RET."
				,{03,STR0003 ,STR0009}; //"Retornado/Inconsitente"#"Retornado do Governo com inconsitências. NECESSÁRIO INTERVENÇÃO MANUAL."
				,{04,STR0004 ,STR0010}; //"Retornado/Consistente"#"Validado e Protocolado pelo Governo"
				,{06,STR0209 ,STR0210}; //"Transmitido/Aguardando Exclusão"#"Aguardando retorno da Exclusão do RET."
				,{07,STR0004 ,STR0211}; //"Evento de Exclusão validado e protocolado pelo Governo."
				,{99,STR0005 ,STR0011}; //"Pendente/Não Validado"#"Não realizado a validação do registro pelo usuário."
				,{00,STR0006 ,STR0012}; //"Pendente/Valido"#"Pronto para Transmissão."
			}
					
	aLegEvts := { {01,"C"};
				,{02,"I"};
				,{03,"M"};
				,{04,"E"};
				}

	//Verifica se a filial logada é a filial matriz
	DBSelectArea("C1E")
	C1E->( DBSetOrder(3) )
	If C1E->( MSSeek( xFilial("C1E") + PadR( SM0->M0_CODFIL, TamSX3( "C1E_FILTAF" )[1] ) + "1" ) )
		If C1E->C1E_MATRIZ == .T.
			lehMatriz := .T.
		EndIf
	EndIf

	DbSelectArea("C8E")
	C8E->(DbSetOrder(2))
	C8E->(DbGoTop())
	If C8E->( Eof() )
		lOkC8E := .F. 
	EndIf

	If (lehMatriz .Or. lTransFil) .And. TAFAlsInDic('T0X') .And. TAFColumnPos( "T0X_USER" ) .And. lOkC8E 

		nVerLib:= GetRemoteType()
		cTamFont := IIF(nVerLib == 5,'-18','-11')
		cTamFont1:= IIF(nVerLib == 5,'-1','2')
		cTamFont2:= IIF(nVerLib == 5,FONT_HELP_2,FONT_HELP)
		cTamFont3:= IIF(nVerLib == 5,FONT_HELP_4,FONT_HELP_1)
		cTamFont4:= IIF(nVerLib == 5,FONT_BLACK_5,FONT_BLACK_3)
	
		//Verifica qual tipo de ambiente foi configurado 
		//pela wizard de configuração do esocial.
		If cAmbEsocial == "1"
			cNmAmb := STR0171 //Produção
		ElseIf cAmbEsocial == "2"
			cNmAmb := STR0172 //Pré-produção - dados reais
		Else
			cNmAmb := STR0173 //Pré-produção - dados fictícios
		EndIf
	
		FRetEvts()
		If !FLoadProf()
			aParamES[1]		:=	.T.			//paramStsNaoProcessados
			aParamES[2]		:=	.T.			//paramStsValidos
			aParamES[3]		:=	.T.			//paramStsInvalidos
			aParamES[4]		:=	.T.			//paramStsSemRetorno
			aParamES[5]		:=	.T.			//paramStsConsistente
			aParamES[6]		:=	.T.			//paramStsInconsistente
			aParamES[7]		:=	1			//paramVisao
			aParamES[8]		:=	.T.			//paramEtvTabelas
			aParamES[9]		:=	.T.			//paramEtvIniciais ** Descontinuado ** 
			aParamES[10]	:=	.T.			//paramEtvPeriodicos
			aParamES[11]	:=	.T.			//paramEtvNaoPeriodicos
			aParamES[12]	:=	dDatabase	//paramDataInicial
			aParamES[13]	:=	dDatabase	//paramDataFim
			aParamES[14]	:=	{}			//paramFiliais
			aParamES[15]	:=	{}			//paramTAFKEY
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
		IF !(nVerLib == 5)
		oPGeral := TPanel():New(00,00,"",oGeral,,.F.,.F.,,,0,oGeral:NCLIENTHEIGHT * 0.13,.F.,.F.)
		oPGeral:Align = CONTROL_ALIGN_TOP
			cMsgAmb := "<font size='"+cTamFont1+"' color='RED'>"
		cMsgAmb +=  STR0170 + "<b>" + cNmAmb + "</b>" //Ambiente do eSocial configurado para transmissão de Eventos
		cMsgAmb += "</font>"
		oSayAmb := TSay():New(000,005,{||cMsgAmb},oPGeral,,,,,,.T.,,,oPGeral:NCLIENTWIDTH * 0.49,030,,,,,,.T.)
			
			cMsg := cTamFont2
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
	   	Else
			oPGeral := TPanel():New(00,00,"",oGeral,,.F.,.F.,,,0,oGeral:NCLIENTHEIGHT * 0.13,.F.,.F.)
			oPGeral:Align = CONTROL_ALIGN_TOP
	   		cMsgAmb := "<font size='"+cTamFont+"' color='RED'>"
			cMsgAmb +=  STR0170 + "<b>" + cNmAmb + "</b>" //Ambiente do eSocial configurado para transmissão de Eventos
			cMsgAmb += "</font>"
			cMsg := ""
			oSayAmb 	:= TSay():New(000,005,{||cMsgAmb},oPGeral,,,,,,.T.,,,oPGeral:NCLIENTWIDTH  * 0.49,030,,,,,,.T.)			
			oSInfoSG1 	:= TSay():New(009,005,{||cMsg}   ,oPGeral,,,,,,.T.,,,oPGeral:NCLIENTWIDTH  * 0.49,030,,,,,,.T.)			
			oPGrid 	:= TPanel():New(00,00,""         ,oGeral,,.F.,.F.,,,0,oGeral:NCLIENTHEIGHT * 0.28,.F.,.F.) //40.88       //146 total
			oPGrid:Align = CONTROL_ALIGN_TOP
		 	/*+-----------------------------------+
			  | Montagem da barra de rolagem	   |
			  +-----------------------------------+*/ 
			oPBarra := TPanel():New(0,0,,oPGrid,,,,,, 10,200,.F.,.T. )   
		   	oPBarra:Align:= CONTROL_ALIGN_RIGHT  
		   	oPBarra:SetCSS(QLABEL_AZUL_A)
	   	Endif
	    oBttUp := TBtnBmp():NewBar( "VCUP.BMP",,,,,{||FMvGoUp(1,oGrid,@nCursorPos,@nRecno,aRowsGer)},,oPBarra)
	    oBttUp:Align:= CONTROL_ALIGN_TOP
	    
	    oBttDown := TBtnBmp():NewBar( "VCDOWN.BMP",,,,, {||FMvGoDown(1,oGrid,@nCursorPos,@nRecno,aRowsGer,@nLenData)},,oPBarra)
	    oBttDown:Align:= CONTROL_ALIGN_BOTTOM
	    
		/*+------------------------------------------------------------+
		  | Esse array controla quais dados devem ser exibidos na TGrid|
		  | pode-se incluir/alterar posição/remover itens desde que os |
		  | mesmos tenham na terceira posição um status válido para o  |
		  | eSocial												       |
		  +-----------------------------------------------------------+*/ 
	   	aHeadGer := {  {STR0023,CONTROL_ALIGN_LEFT,Nil}; //'Eventos'
	   					,{STR0024,0,Nil}; //'Geral'
	   					,{STR0025,0,STATUS_NAO_PROCESSADO[1]}; //'Não Processados'
	   					,{STR0026,0,STATUS_VALIDO[1]}; //'Aguardando Transmissão'
	   					,{STR0027,0,STATUS_INVALIDO[1]}; //'Inválidos'
	   					,{STR0028,0,STATUS_SEM_RETORNO_GOV[1]}; //'Sem Retorno do Governo'
	   					,{STR0029,0,STATUS_INCONSISTENTE[1]}} //'Inconsitente'
	   					
		nTamCol := ((oPGrid:NCLIENTWIDTH) * 0.97)/ Len(aHeadGer)
		
	   	aRowsGer := FCountRegs(cVerSchema,cIniEsoc)
		
		IF !(nVerLib == 5)
		oGrid:= tGrid():New(oPGrid,000,000,oPGrid:NCLIENTWIDTH * 0.492,oPGrid:NCLIENTHEIGHT * 0.50) 
		else
			oGrid:= tGrid():New(oPGrid,000,000,oPGrid:NCLIENTWIDTH * 0.492,oPGrid:NCLIENTHEIGHT * 0.50)
		Endif 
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
	
	   	oBRefresh := TButton():New(002,003,STR0030,oPRodp,{||FWMsgRun(oGrid,{||FRfTGrid(oGrid,cVerSchema,cIniEsoc,@aRowsGer)})  }, 70,10,,,.F.,.T.,.F.,,.F.,,,.F. )  //"Atualizar Resumo" 
	   	oBRefresh:SetCSS(BTNLINK) 
	   	
	   	oBValid3 := TButton():New(002,075,STR0031,oPRodp,{||TafVldNProc(),FWMsgRun(oGrid,{||FRfTGrid(oGrid,cVerSchema,cIniEsoc,@aRowsGer)})}, 70,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Validar Não Processados"
	   	oBValid3:SetCSS(BTNLINK) 
	   	
		cMsg1 := cTamFont4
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
		cMsgVisao := cTamFont2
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
	  	
	  	cMsgEvts := cTamFont2
		cMsgEvts += STR0038 //'Permite Filtrar os tipos de eventos a serem visualizados durante o monitoramento.'  
		oSInfEvts := TSay():New(002,005,{||cMsgEvts},oPEvento,,,,,,.T.,,,oPEvento:NCLIENTWIDTH * 0.49,030,,,,,,.T.) 
		 
	  	oCTab  := TCheckBox():New(oPEvento:NCLIENTHEIGHT * 0.30,oPEvento:NCLIENTWIDTH * 0.010,STR0215,{||aParamES[8]},oPEvento,200,050,,{||aParamES[8] := !aParamES[8]},,,,,,.T.,,,) //"Tabelas e Eventos Sem Relação com o Trabalhador"              
	  	oCPer  := TCheckBox():New(oPEvento:NCLIENTHEIGHT * 0.30,oPEvento:NCLIENTWIDTH * 0.145,STR0041,{||aParamES[10]},oPEvento,100,050,,{||aParamES[10] := !aParamES[10]},,,,,,.T.,,,)//'Periódicos'          
	  	oCNPer := TCheckBox():New(oPEvento:NCLIENTHEIGHT * 0.30,oPEvento:NCLIENTWIDTH * 0.200,STR0042,{||aParamES[11]},oPEvento,100,050,,{||aParamES[11] := !aParamES[11]},,,,,,.T.,,,)//'Não Periódicos'               
	   	  
		/*+-------------------------------------------+
		  | Criação do Objeto TPanel - Painel Período |
		  +-------------------------------------------+*/
		nLPeriod := oPeriodo:NCLIENTWIDTH
		nAPeriod := oPeriodo:NCLIENTHEIGHT * 0.50  
		  
	  	oPPeriodo := TPanel():New(00,00,"",oPeriodo,,.F.,.F.,,,nLPeriod,nAPeriod,.F.,.F.)
	  	
	  	cMsgPer := cTamFont2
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
	 	cMsgSts := cTamFont2
		cMsgSts += STR0049 //'Estas opções permitem filtrar as movimentações a serem apresentados para monitoramento conforme status de processamento.'
		oSatus  := TSay():New(nAStatus*0.005,005,{||cMsgSts},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.24,030,,,,,,.T.) 
		
	  	oCPendTr := TCheckBox():New(nAStatus*0.045,005,STR0050,{||lChkPenT},oPStatus,100,210,,; //'Pendentes de TRANSMISSÃO'
	  	{||lChkPenT := !lChkPenT,(aParamES[1] := lChkPenT,aParamES[2] := lChkPenT,aParamES[3] := lChkPenT),oCNProce:Refresh(),oCValido:Refresh(),oCInvali:Refresh()},,,,,,.T.,,,)		
	  	cMsgPTr := cTamFont2
		cMsgPTr += STR0051 // 'Permite filtrar registros antes da TRANSMISSÃO do Governo para monitoramento.'
		oSPenTr := TSay():New(nAStatus*0.060,005,{||cMsgPTr},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.45,030,,,,,,.T.) 
		 
	 	oCNProce := TCheckBox():New(nAStatus*0.083,oPStatus:NCLIENTWIDTH * 0.015,STR0052,{||aParamES[1]},oPStatus,100,210,,; //'Não processados'
	 	{||aParamES[1] := FVldChk(aParamES[1],aParamES[2],aParamES[3],@lChkPenT),oCPendTr:Refresh()},,,,,,.T.,,,)	
	  	cMsgNP := cTamFont2
		cMsgNP +=  STR0053 //'Ainda não avalidados pelo sistema.'
		oSPenTr := TSay():New(nAStatus*0.100,oPStatus:NCLIENTWIDTH * 0.015,{||cMsgNP},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.07,030,,,,,,.T.) 
		
	  	oCValido := TCheckBox():New(nAStatus*0.083,oPStatus:NCLIENTWIDTH * 0.100,STR0054,{||aParamES[2]},oPStatus,100,210,,; //'Válidos'
	  	{||aParamES[2] := FVldChk(aParamES[2],aParamES[1],aParamES[3],@lChkPenT),oCPendTr:Refresh()},,,,,,.T.,,,)	
	  	cMsgVld := cTamFont2
		cMsgVld +=  STR0055 // 'Registros prontos para transmissão.'
		oSPenTr := TSay():New(nAStatus*0.100,oPStatus:NCLIENTWIDTH * 0.100,{||cMsgVld},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.07,030,,,,,,.T.) 
		
	  	oCInvali := TCheckBox():New(nAStatus*0.083,oPStatus:NCLIENTWIDTH * 0.170,STR0056,{||aParamES[3]},oPStatus,100,210,,; //'Inválidos'
	  	{||aParamES[3] := FVldChk(aParamES[3],aParamES[1],aParamES[2],@lChkPenT),oCPendTr:Refresh()},,,,,,.T.,,,)	
	  	cMsgInv := cTamFont2
		cMsgInv += STR0057 + "<b><i> " + STR0058 + " </i></b>"	//Registros com inconsistências#NÃO SERÃO TRANSMITIDOS
		oSPenIv := TSay():New(nAStatus*0.100,oPStatus:NCLIENTWIDTH * 0.170,{||cMsgInv},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.08,030,,,,,,.T.) 
		
		//-------------------------
	
	  	oCTrans := TCheckBox():New(nAStatus*0.142,005,STR0059,{||lChkTras},oPStatus,150,210,,; //'Transmitidos/Retornados pelo Governo'
	  	{||lChkTras := !lChkTras,aParamES[4] := lChkTras,oCSRet:Refresh(),aParamES[5] := lChkTras,oCRtns:Refresh(),aParamES[6] := lChkTras,oCIncos:Refresh()},,,,,,.T.,,,)
	  	cMsgTrs := cTamFont2
		cMsgTrs += STR0060
		oSPenTr := TSay():New(nAStatus*0.156,005,{||cMsgTrs},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.40,030,,,,,,.T.) 
		 	           
	  	oCSRet  := TCheckBox():New(nAStatus*0.177,oPStatus:NCLIENTWIDTH * 0.015,STR0061,{||aParamES[4]},oPStatus,100,210,,; //'Sem retorno'
	  	{||aParamES[4] := FVldChk(aParamES[4],aParamES[5],aParamES[6],@lChkTras),oCTrans:Refresh()},,,,,,.T.,,,)
	  	cMsgST := cTamFont2
		cMsgST += STR0062 //'Registros pendentes com o Governo; Aguardando retorno do mesmo.'
		oSPenTr := TSay():New(nAStatus*0.194,oPStatus:NCLIENTWIDTH * 0.015,{||cMsgST},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.07,030,,,,,,.T.) 
		
	 	oCRtns := TCheckBox():New(nAStatus*0.177,oPStatus:NCLIENTWIDTH * 0.100,STR0063,{||aParamES[5]},oPStatus,100,210,,; //'Consistente'
	 	{||aParamES[5] := FVldChk(aParamES[5],aParamES[4],aParamES[6],@lChkTras),oCTrans:Refresh()},,,,,,.T.,,,)	
	  	cMsgCst := FONT_HELP
		cMsgCst += STR0064 //'Registro processados com sucesso.'
		oSRetor := TSay():New(nAStatus*0.194,oPStatus:NCLIENTWIDTH * 0.100,{||cMsgCst},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.07,030,,,,,,.T.) 
		
	  	oCIncos  := TCheckBox():New(nAStatus*0.177,oPStatus:NCLIENTWIDTH * 0.170,STR0065,{||aParamES[6]},oPStatus,100,210,,; //'Inconsistente'    
	  	{||aParamES[6] := FVldChk(aParamES[6],aParamES[4],aParamES[5],@lChkTras),oCTrans:Refresh()},,,,,,.T.,,,)	
	  	cMsgInc := cTamFont2
		cMsgInc += STR0066 + ' <b><i> ' + STR0067 + ' </i></b>'
		oSPenTr := TSay():New(nAStatus*0.194,oPStatus:NCLIENTWIDTH * 0.170,{||cMsgInc},oPStatus,,,,,,.T.,,,oPStatus:NCLIENTWIDTH * 0.08,030,,,,,,.T.) 
	
		oBCancl := TButton():New(000,oRodape:NCLIENTWIDTH * 0.015,STR0068,oRodape,{||IIf(lFirstTime,(oDlg:End(),lCloseDlg := .F.),(lCloseDlg := .T.,oDlg:End()) ) }, 55,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Cancelar"#'Monitor eSocial'#'Carregando Monitor eSocial'
		
		If lehMatriz 
			oBApli3 := TButton():New(000,oRodape:NCLIENTWIDTH * 0.335,STR0201,oRodape,{||aParamES[15] := PergTAFKEY()},55,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Chave de Integração"
			oBApli2 := TButton():New(000,oRodape:NCLIENTWIDTH * 0.390,"Selecionar Filiais",oRodape,{||aParamES[14] := xFunTelaFil(.T.,Nil,Nil,Nil,Nil,.F.,,.T.)},55,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Selecionar Filiais'
		Else
			oBApli3 := TButton():New(000,oRodape:NCLIENTWIDTH * 0.390,STR0201,oRodape,{||aParamES[15] := PergTAFKEY()},55,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Chave de Integração"
			aParamES[14] := TafMSelFilias()
		Endif

		oBAplic := TButton():New(000,oRodape:NCLIENTWIDTH * 0.445,STR0069,oRodape,{||IIf(FValdPar(aParamES[14],lehMatriz),(lCloseDlg := .T.,oDlg:End()),.F.)},55,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Aplicar Filtro"#'Monitor eSocial'#'Carregando Monitor eSocial'
		
		Activate MsDialog oDlg Centered

		If lCloseDlg
			FWMsgRun(,{||FCriaMonit(@lFirstTime)},STR0070,STR0071)
		EndIf
	Else

		If !lehMatriz .And. !lTransFil
			//"Só é possivel acessar a rotina do monitor de transmissão do eSocial logado na filial matriz." 
			Aviso(STR0213 , STR0212, { STR0214 }, 2 ) // "#Rotina indisponível#Encerrar"
		ElseIf !lOkC8E
			Aviso(STR0213 , STR0231, { STR0214 }, 2 ) // "Autocontidas desatualizadas. É necessário executar o Wizard de Configuração do TAF e a atualização das Tabelas AutoContidas para o correto funcionamento do monitor."
		Else
			Aviso(STR0213 , STR0222 , { STR0214 }, 2 ) //"Dicionário de dados desatualizado, é necessário que as atualizações de dicionário do layout 2.04.01 estejam aplicadas para o correto funcionamento do monitor. "
		EndIf
	EndIf
	
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} PergTAFKEY

Interface de parâmetros do filtro de Chaves de Integração.

@Author		Felipe C. Seolin
@Since		05/07/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function PergTAFKEY()

Local oDlg			as object
Local oFont			as object
Local cTAFKEY		as character
Local nTamTAFKEY	as numeric
Local nPos			as numeric
Local nLarguraBox	as numeric
Local nAlturaBox	as numeric
Local nLarguraSay	as numeric
Local nTop			as numeric
Local nAltura		as numeric
Local nLargura		as numeric
Local nPosIni		as numeric
Local aTAFXERP		as array
Local lRet			as logical

Local cTamFont1		as char
Local nVerLib		as char
Local cTamFont2		as char
oDlg		:=	Nil
oFont		:=	Nil
cTAFKEY		:=	""
nTamTAFKEY	:=	500
nPos		:=	0
nLarguraBox	:=	0
nAlturaBox	:=	0
nLarguraSay	:=	0
nTop		:=	0
nAltura		:=	250
nLargura	:=	1040
nPosIni		:=	0
aTAFXERP	:=	{}
lRet		:=	.F.

nVerLib 	:= GetRemoteType()
cTamFont1	:= IIF(nVerLib == 5,'-1','2')
cTamFont2	:= IIF(nVerLib == 5,FONT_HELP_2,FONT_HELP)
aTAFXERP := xTAFGetStru( "TAFXERP" )[1]
If ( nPos := aScan( aTAFXERP, { |x| AllTrim( x[1] ) == "TAFKEY" } ) ) > 0
	nTamTAFKEY := aTAFXERP[nPos,3]
	nTamTAFKEY *= 10
EndIf

cTAFKEY	:=	Space( nTamTAFKEY )

oFont := TFont():New( "Arial",, -11 )

oDlg := MsDialog():New( 0, 0, nAltura, nLargura, STR0202,,,,,,,,, .T. ) //"Seleciona Chaves de Integração"

nAlturaBox := ( nAltura - 60 ) / 2
nLarguraBox := ( nLargura - 20 ) / 2

@10,10 to nAlturaBox,nLarguraBox of oDlg Pixel

nLarguraSay := nLarguraBox - 30
nTop := 20

@15,15 to 50,nLarguraBox - 10 of oDlg Pixel

cMsgAmb := "<font size='"+cTamFont1+"' color='RED'>"
cMsgAmb += "<b>" + STR0203 + "</b>" //"Orientações de uso do filtro de Chaves de Integração"
cMsgAmb += "</font>"

TSay():New( nTop, 20, { || cMsgAmb }, oDlg,,,,,, .T.,,, oDlg:nClientWidth * 0.46, 010,,,,,, .T. )

nTop += 10

cMsg := cTamFont2
cMsg += "- " + STR0204 //"Digite o código da Chave de Integração ( TAFKEY ) que você deseja considerar no filtro."
cMsg += "<br>"
cMsg += "- " + STR0205 //"Separe os diversos códigos com uma vírgula para que o sistema considere mais de um código no filtro."

TSay():New( nTop, 20,{ || cMsg} , oDlg,,,,,, .T.,,, oDlg:nClientWidth * 0.46, 020,,,,,, .T. )

nTop += 30

TGet():New( nTop, 20, { |x| If( PCount() == 0, cTAFKEY, cTAFKEY := x ) }, oDlg, oDlg:nClientWidth * 0.46, 10,,,,,,,, .T.,,,,,,,,,, "cTAFKEY",,,,,,, STR0201, 1, oFont ) //"Chave de Integração"
nTop += 10

nPosIni := ( ( nLargura - 20 ) / 2 ) - ( 2 * 32 )

SButton():New( nAlturaBox + 10, nPosIni, 1, { |x| Iif( lRet := VldTAFKEY( cTAFKEY ), x:oWnd:End(), ) }, oDlg )
SButton():New( nAlturaBox + 10, nPosIni + 32, 2, { |x| x:oWnd:End() }, oDlg )

oDlg:Activate( ,,,.T. )

Return( cTAFKEY )

//---------------------------------------------------------------------
/*/{Protheus.doc} VldTAFKEY

Validação da entrada de dados dos parâmetros do filtro de Chaves de Integração.

@Param		cTAFKEY	- Conteúdo do campo de Chaves de Integração

@Return		lRet 	- Indica se todas as condições foram respeitadas

@Author		Felipe C. Seolin
@Since		06/07/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function VldTAFKEY( cTAFKEY )

Local cAliasQry		as character
Local cSelect		as character
Local cFrom			as character
Local cWhere		as character
Local cIN			as character
Local nI			as numeric
Local aTAFKEY		as array
Local aCompare		as array
Local lRet			as logical

cAliasQry	:=	""
cSelect		:=	""
cFrom		:=	""
cWhere		:=	""
cIN			:=	""
nI			:=	0
aTAFKEY		:=	Separa( cTAFKEY, "," )
aCompare	:=	{}
lRet		:=	.T.

For nI := 1 to Len( aTAFKEY )
	If Empty( aTAFKEY[nI] )
		MsgInfo( STR0206 ) //"Código para busca digitado incorretamente. Favor seguir orientações de uso."
		lRet := .F.
		Exit
	Else
		cIN += Iif( Empty( cIN ), "", "," ) + "'" + AllTrim( aTAFKEY[nI] ) + "'"
	EndIf
Next nI

If lRet
	cAliasQry := GetNextAlias()

	cSelect	:= "DISTINCT TAFXERP.TAFKEY "
	cFrom	:= "TAFXERP TAFXERP "
	cWhere	:= "     TAFXERP.TAFKEY IN( " + cIN + " ) "
	cWhere	+= "AND TAFXERP.D_E_L_E_T_ = '' "

	cSelect	:= "%" + cSelect + "%"
	cFrom  	:= "%" + cFrom   + "%"
	cWhere 	:= "%" + cWhere  + "%"

	BeginSql Alias cAliasQry
		SELECT
			%Exp:cSelect%
		FROM
			%Exp:cFrom%
		WHERE
			%Exp:cWhere%
	EndSql

	( cAliasQry )->( DBGoTop() )

	While ( cAliasQry )->( !Eof() )
		aAdd( aCompare, AllTrim( ( cAliasQry )->TAFKEY ) )
		( cAliasQry )->( DBSkip() )
	EndDo

	( cAliasQry )->( DBCloseArea() )

	For nI := 1 to Len( aTAFKEY )
		If aScan( aCompare, { |x| AllTrim( x ) == AllTrim( aTAFKEY[nI] ) } ) <= 0
			MsgInfo( I18N( STR0207, { AllTrim( aTAFKEY[nI] ) } ) ) //"O código #1 não existe na base de dados do TAF."
			lRet := .F.
			Exit
		EndIf
	Next nI
EndIf

Return( lRet )
//--------------------------------------------------------------------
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
//--------------------------------------------------------------------
Static Function FValdPar( aFSelFil,lehMatriz )

Local cMsg		as character
Local lValid	as logical
Local lCancSel	as logical

Default aFSelFil	:=	{}

cMsg	:=	""
lValid	:=.T.
lCancSel:= .F.

	/*+----------------------------------------------------------------+
	  | Quando selecionado somente o parâmetro evento cadastro inicial |
	  | a visão obrigatoriamente deve ser por trabalhador              |
	  +----------------------------------------------------------------+*/
	If !paramEtvTabelas .And. !paramEtvPeriodicos .And. !paramEtvNaoPeriodicos
		cMsg := STR0072 //"Selecionar ao menos 1 parâmetro do grupo Eventos"
		lValid := .F.
	ElseIf (paramEtvIniciais .And. (!paramEtvTabelas .And. !paramEtvPeriodicos .And. !paramEtvNaoPeriodicos) .And. (paramVisao == 1))
		cMsg := STR0073 //"Quando selecionado somente o parâmetro INICIAIS (Box Eventos) a VISÃO deve obrigatoriamente ser por trabalhador."
		lValid := .F.

	ElseIf !paramStsNaoProcessados .And. !paramStsValidos .And. !paramStsInvalidos .And. !paramStsSemRetorno .And. !paramStsConsistente .And. !paramStsInconsistente
		cMsg := STR0075 //"Selecionar ao menos 1 item do Box Status."
		lValid := .F.
	ElseIf paramDataFim < paramDataInicial
		cMsg := STR0161 // "Data Final não pode ser menor que a Data Inicial"
		lValid := .F.
	ElseIf Len(aFSelFil) <= 0

		If lehMatriz 	
			lCancSel := .F.
			While Empty(aParamES[14]) .And. !lCancSel				
				aParamES[14] := xFunTelaFil(.T., Nil, Nil, Nil, Nil, .F.,@lCancSel,.T.)
			EndDo
			If lCancSel
				lValid := .F.
				cMsg := STR0232 // "Nenhuma filial selecionada"
			EndIf
		EndIf 

	EndIf

	If !lValid
		Aviso(STR0076,cMsg,{STR0077},3) //"Divergência de Parâmetros"#"Ok"   
	Else
		FSalvProf()                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
	EndIf
	
Return (lValid)
//--------------------------------------------------------------------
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
//--------------------------------------------------------------------
/*/
Static Function FVldChk(cChkAtu,cChkGrp1,cChkGrp2,lChkPai)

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
//--------------------------------------------------------------------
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
//--------------------------------------------------------------------
Static Function FMarkPar(oGrid,nRecno)
Local nPosCol as numeric

nPosCol := oGrid:ColPos()
	
	If nPosCol == 3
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
//--------------------------------------------------------------------
/*/{Protheus.doc} FRfTGrid
Atualiza Grid de Status Geral das movimentações
@author evandro.oliveira
@since 18/02/2016
@version 1.0
@param oGrid, objeto, (Objeto TGrid da tela de parâmetros)
@param cVerSchema, char, (Versao do Layout e-Social)
@param cIniEsoc, char, (Data de Inicio do e-Social)
@return ${true}
/*/
//--------------------------------------------------------------------
Static Function FRfTGrid(oGrid,cVerSchema,cIniEsoc,aRowsGer)
Local nX 	   as numeric

aRowsGer := {}
nX 		 := 0

oGrid:ClearRows()
aRowsGer := FCountRegs(cVerSchema,cIniEsoc)

For nX := 1 To Len(aRowsGer)
	oGrid:SetRowData(nX,{||aRowsGer[nX]})
Next nX  
	
Return .T.
//--------------------------------------------------------------------
/*/{Protheus.doc} FRetEvts
Alimenta os arrays aEventosParm e aRotESoc com as informações dos 
eventost eSocial separados por tipo.

@author evandro.oliveira
@since 22/02/2016
@version 1.0
@return ${nil}
/*/
//--------------------------------------------------------------------
Static Function FRetEvts()

	Local nX 		as numeric
	Local aRotESoc  as array

	nX := 0

	aEventosParm := Array(4)
	aRotESoc := TAFRotinas(,,.T.,2)
	
	//Inicio os Sub Arrays baseando-se nos defines de eventos
	//[1] - Array com eventos
	//[2] - Determina se o parametro relacionado ao evento foi selecionado na tela de filtro.
	//[3] - Informa o Tipo do Evento (I=inicial, M=mensal etc)
	aEventosParm[EVENTO_INICIAL_VINCULO[1]] := {{},.T.,EVENTO_INICIAL_VINCULO[2]} /** Compatibilidade - Fora de Uso */
	aEventosParm[EVENTOS_INICIAIS[1]] := {{},.T.,EVENTOS_INICIAIS[2]} //Aqui estão também os eventos sem relação com o trabalhador
	aEventosParm[EVENTOS_MENSAIS[1]] := {{},.T.,EVENTOS_MENSAIS[2]}
	aEventosParm[EVENTOS_EVENTUAIS[1]] := {{},.T.,EVENTOS_EVENTUAIS[2]}
	
	dbSelectArea("C8E")
	dbSetOrder(2)
	
	For nX := 1 To Len(aRotESoc)
		If !Empty(aRotESoc[nX][4]) .And. MsSeek(xFilial("C8E")+aRotESoc[nX][4])							
			If aRotESoc[nX][12] == EVENTOS_INICIAIS[2] .Or. aRotESoc[nX][15] == "S"
	
				criaArraydeEventos(EVENTOS_INICIAIS[1],nX,aRotESoc)
					
			ElseIf aRotESoc[nX][12] == EVENTOS_MENSAIS[2] .And. aRotESoc[nX][15] != "S"

				criaArraydeEventos(EVENTOS_MENSAIS[1],nX,aRotESoc)

			ElseIf aRotESoc[nX][12] == EVENTOS_EVENTUAIS[2] .And. aRotESoc[nX][15] != "S"
				If aRotESoc[nX][4] != "TAUTO"
					criaArraydeEventos(EVENTOS_EVENTUAIS[1],nX,aRotESoc)
				EndIf
			EndIf
		EndIf
	Next nX


Return Nil
//--------------------------------------------------------------------
/*/{Protheus.doc} criaArraydeEventos
Função auxiliar para a criação do array aEventosParm

@param cTipoEvento - Tipo do evento e-Social (inicial, periodico etc..)
@param nX 		- Indexador do laço 
@param aRotESoc - Array com os eventos do e-Social e seus atributos


@author evandro.oliveira
@since 24/08/2017
@version 1.0
@return ${return}, ${return_description}
/*/
//--------------------------------------------------------------------
Static Function criaArrayDeEventos(cTipoEvento,nX,aRotESoc)


	If TAFAlsInDic(aRotESoc[nX][3])
		aAdd(aEventosParm[cTipoEvento][1]; 	//Tipo do Evento 
			,{aRotESoc[nX][3];  		//[1]Alias
			,aRotESoc[nX][4];   		//[2]Codigo do Evento	
			,AllTrim(C8E->C8E_DESCRI);  //[3]Descrição do Evento
			,aRotESoc[nX][8];   		//[4]Função de geração do XML 	
			,aRotESoc[nX][9];   		//[5]Tag de Identificação do Evento	
			,aRotESoc[nX][11];			//[6]Nome do campo relativo ao Id do Trabalhador
			,aRotESoc[nX][6];   		//[7]Data do Evento
			,aRotESoc[nX][12];			//[8]Tipo do Evento (I-Inicial,M-Mensal,E-Eventual,C-Carga,T-Totalizador)	
			,aRotESoc[nX][13];			//[9]Índice chave do protocolo(recibo) (Filial + PROTUL + ATIVO)
			,aRotESoc[nX][14];			//[10]Campo de descrição do evento no monitor do e-Social. Deve ser um campo que identifique o registro ex: Nome do trabalhador, Desc. Rubrica etc.
			,aRotESoc[nX][15];			//[11]Eventos Periodicos/Não Periodicos que não tem relação com o trabalhador. Marcar com S.
			,.F.;  						//[12]Determona se o evento foi selecionado no browse  (DEFAULT - false)
		})

	EndIf
	
Return Nil
//--------------------------------------------------------------------
/*/{Protheus.doc} FCountRegs
Cria a consulta do Painel de Status Geral das Movimentações,
buscando as informações dos eventos do TafRotinas.

@param cVerSchema -> Versão do layout e-Social
@param cIniEsoc -> Data de inicio do e-Social

@author evandro.oliveira
@since 26/01/2016
@version 1.0
@return ${return}, ${return_description}
/*/
//--------------------------------------------------------------------
Static Function FCountRegs(cVerSchema,cIniEsoc)

	Local cQuery	 as char
	Local nX,nI,nY	 as numeric
	Local nEventos 	 as numeric
	Local aRet		 as array
	Local lAuxU	 	 as logical
	Local lCalcTr  	 as logical
	Local aEventos   as array
	Local aRotinas	 as array
	Local cAliasEvt  as char
	Local cLayout    as char
	Local cCmpData   as char
	Local cTipoEvt   as char

	cQuery	  := ""
	nX	 	  := 0
	nI	 	  := 0
	nY        := 0
	nEventos  := 0
	aRet	  := {}
	aEventos  := {}
	aRotinas  := {}
	lAuxU	  := .F.
	lCalcTr   := .F. /*Paramentro*/
	nZ		  := 0
	cAliasEvt := ""
	cLayout   := ""
	cCmpData  := ""
	cTipoEvt  := ""

	aEventos := Array(4)
	aRotinas := TAFRotinas(,,.T.,2)
	
	//Inicio os Sub Arrays baseando-se nos defines de eventos
	aEventos[EVENTO_INICIAL_VINCULO[1]] := {} //**Compatibilidade */
	aEventos[EVENTOS_INICIAIS[1]] := {}
	aEventos[EVENTOS_MENSAIS[1]] := {}
	aEventos[EVENTOS_EVENTUAIS[1]] := {}
	

	For nX := 1 To Len(aRotinas)
		If aRotinas[nX][12] == EVENTOS_INICIAIS[2]
			aAdd(aEventos[EVENTOS_INICIAIS[1]],{aRotinas[nX][3],aRotinas[nX][4],aRotinas[nX][6],aRotinas[nX][12]})
		ElseIf aRotinas[nX][12] == EVENTOS_MENSAIS[2]
			aAdd(aEventos[EVENTOS_MENSAIS[1]],{aRotinas[nX][3],aRotinas[nX][4],aRotinas[nX][6],aRotinas[nX][12]})
		ElseIf aRotinas[nX][12] == EVENTOS_EVENTUAIS[2]
			aAdd(aEventos[EVENTOS_EVENTUAIS[1]],{aRotinas[nX][3],aRotinas[nX][4],aRotinas[nX][6],aRotinas[nX][12]})
		EndIf
	Next nX


	For nI := 1 To Len(aEventos)
	
		nEventos := Len(aEventos[nI])
		lAuxU	  := .F.
		If nEventos > 0
			cQuery :=	"SELECT  TB.XSTATUS  XSTATUS"
			cQuery +=	" ,COUNT(TB.XSTATUS) NREG "
			cQuery += " FROM ("
			
			For nX := 1 To nEventos

				cAliasEvt := aEventos[nI][nX][1]
				cLayout   := aEventos[nI][nX][2]
				cCmpData  := aEventos[nI][nX][3]  //Campo que determina o periodo ou data do eventos periodicos/nao periodicos
				cTipoEvt  := aEventos[nI][nX][4]  //Tipo do Evento
				
				If TAFAlsInDic(cAliasEvt)
					
					If lAuxU
						cQuery +=	" UNION ALL "
					EndIf
				
					cQuery +=	" SELECT " + cAliasEvt +"_STATUS XSTATUS "
					cQuery +=	" FROM " + RetSqlName(cAliasEvt) + " " + cAliasEvt

					If cLayout = "S-2200"
						
						cQuery += " LEFT JOIN " + RetSqlName("CUP") + " CUP ON C9V_FILIAL = CUP_FILIAL "
						cQuery += " AND C9V_ID = CUP_ID "
						cQuery += " AND C9V_VERSAO = CUP_VERSAO "
						cQuery += " AND CUP.D_E_L_E_T_ <> '*' "
						cQuery += TafMonPVinc(cIniEsoc,cVerSchema,cLayout,DTOS(FirstDate(dDatabase)),DTOS(LastDate(dDatabase)),cTipoEvt)
					
					EndIf

					cQuery +=	" WHERE " + cAliasEvt + "_ATIVO = '1' "
					cQuery +=	" AND " + cAliasEvt + ".D_E_L_E_T_ <> '*' "
					//Pego somente as tabelas do periodo atual considerando a database

					If cLayout == "S-2300" 
						cQuery +=  TafMonPSVinc(cIniEsoc,cVerSchema,cLayout) 
					Else

						If cTipoEvt == EVENTOS_INICIAIS[2]
							cQuery +=	" AND " + cAliasEvt + "_DTINI = '" + StrZero(Month(dDatabase),2) + AllTrim(Str(Year(dDatabase))) + "'" 
						ElseIf cTipoEvt == EVENTOS_MENSAIS[2] .Or. cLayout $ "CMJ"  
							cQuery += " AND ( "
							cQuery += " (" + cAliasEvt + "_INDAPU = '1' " 						
							cQuery += " AND " + cCmpData + " = '" + AnoMes(dDatabase) + "')" 
							cQuery += " OR (" + cAliasEvt + "_INDAPU = '2' " 
							cQuery += " AND " + cCmpData +  " = '" + AllTrim(Str(Year(dDatabase))) + "')" 
							cQuery += ")"		
						ElseIf cTipoEvt == EVENTOS_EVENTUAIS[2] .And. !Empty(AllTrim(cCmpData)) .And.  cLayout <> "CMJ" 
						
							If cAliasEvt ==  "CM6"
								cQuery += "AND  "
								cQuery += TafMonPAfast(cVerSchema,DTOS(FirstDate(dDatabase)),DTOS(LastDate(dDatabase)))
							Else
								cQuery += " AND " + cCmpData + " >= '" + DTOS(FirstDate(dDatabase)) + "'" 
								cQuery += " AND " + cCmpData + " <= '" + DTOS(LastDate(dDatabase)) + "'"
							EndIf
						EndIf

					EndIf
					
					If cAliasEvt == "C9V"
						cQuery += 	" AND C9V_NOMEVE = '" + StrTran(cLayout,"-","") + "'"
					EndIf
					
					//Só faço contagem do registro da Matriz
					If cAliasEvt == "C1E"
						cQuery += " AND C1E_MATRIZ = 'T' "
					EndIf
					//Não colocar filtro de Filiais aqui !! O Correto é pegar de todas.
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
			If EVENTO_INICIAL_VINCULO[1] != nI 
				aAdd(aRet,FRetTotLin({},0,nI,.T.))
			EndIf
		EndIf

	Next nI
	
Return aRet

//--------------------------------------------------------------------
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
//--------------------------------------------------------------------
Static Function FRetTotLin(aDados,nTotal,nLinha,lVazio)
Local aLin 		as array
Local cTitulo 	as char
Local nX		as numeric
Local nAux		as numeric
Local nAux2		as numeric

Default lVazio	:= .F.

aLin 	:= Array(Len(aHeadGer))
cTitulo := ""
nX		:= 0
nAux	:= 0
nAux2	:= 0
	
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
//--------------------------------------------------------------------
/*/{Protheus.doc} FRetTitulo
Retorna o Titulo das Colunas do Painel Status Geral das Movimentações
@author evandro.oliveira
@since 27/01/2016
@version 1.0
@param nLinha, numérico, (Linha determinada para o evento no "DEFINE")
@return ${cTitulo}, ${Titulo do Painel}
/*/
//--------------------------------------------------------------------
Static Function FRetTitulo(nLinha)
Local cTitulo as char

cTitulo := ""

	Do Case
		Case EVENTOS_INICIAIS[1] == nLinha
			cTitulo := STR0039 // "Tabelas"	
		Case EVENTOS_MENSAIS[1] == nLinha
			cTitulo := STR0041 //"Periódicos *"
		Case EVENTOS_EVENTUAIS[1] == nLinha
			cTitulo := STR0042 //"Não Periódicos *"
	End Case 

Return (cTitulo)

//--------------------------------------------------------------------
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
//--------------------------------------------------------------------
Static Function FCriaMonit(lFirstTime)

	Local aButtons 		as array
	Local oSize 		as object
	Local nPercAux		as numeric
	Local oBttExpTb 	as object 
	Local oBttTrsTb		as object 
	Local oBttEdtTb		as object 
	Local oBttExpTr		as object 
	Local oBttTrsTr		as object 
	Local oBttEdtTr		as object
	Local oBttExpEv		as object 
	Local oBttTrsEv		as object 
	Local oBttEdtEv		as object 
	Local oDlgMon 		as object 
	Local lBackPar		as logical
	Local aChecks 		as array
	Local nRegSelTrb	as numeric
	Local nRegSelEvt	as numeric
	Local oMBrwTabs		as object
	Local lTempTable	as logical 

	Private oMarkTrb	as object
	Private oMarkEvt 	as object
	Private oPanelTbl	as object 
	Private oPanelTrb	as object
	Private oPanelEvt	as object 
	Private cAliasTab	as char
	Private cAliasEvt	as char
	Private cAliasTrb	as char
	Private cArqTabls	as char
	Private cArqEvts	as char
	Private cArqTrb		as char
	Private cArqTrb1 	as char
	Private cArqTrb2 	as char
	Private cArqTrb3 	as char
	Private cArqTrb4 	as char
	Private cArqTrb5 	as char

	Default lFirstTime := .F.

	aButtons 	:= {}
	oSize 		:= FwDefSize():New(.F.)
	nPercAux	:= 0
	oBttExpTb 	:= Nil 
	oBttTrsTb	:= Nil 
	oBttEdtTb	:= Nil 
	oBttExpTr	:= Nil 
	oBttTrsTr	:= Nil 
	oBttEdtTr	:= Nil
	oBttExpEv	:= Nil 
	oBttTrsEv	:= Nil 
	oBttEdtEv	:= Nil 
	oBttExpSc	:= Nil 
	oDlgMon 	:= Nil 
	lBackPar	:= .F.
	aChecks 	:= {}
	nRegSelTrb	:= 0
	nRegSelEvt	:= 0
	oMBrwTabs	:= Nil 
	oMarkTrb	:= Nil
	oMarkEvt 	:= Nil
	oPanelTbl	:= Nil 
	oPanelTrb	:= Nil
	oPanelEvt	:= Nil 
	cAliasTab	:= GetNextAlias()
	cAliasEvt	:= GetNextAlias()
	cAliasTrb	:= GetNextAlias()
	cArqTabls	:= ''
	cArqEvts	:= ''
	cArqTrb 	:= ''
	cArqTrb1 	:= ''
	cArqTrb2 	:= ''
	cArqTrb3 	:= ''
	cArqTrb4 	:= ''
	cArqTrb5 	:= ''
	lTempTable  := .F. 

	/* aChecks
	[1]Parametro
	[2]Campo
	[3]Descrição
	[4]Status (numerico)
	*/
	aChecks :=   {{    paramStsNaoProcessados	,"REGNPROC",STR0052	,STATUS_NAO_PROCESSADO[1]}; 	//"Não Processados"
					, {paramStsValidos			,"REGVALID",STR0054	,STATUS_VALIDO[1]}; 			//"Válidos"
					, {paramStsInvalidos	 	,"REGINVLD",STR0056	,STATUS_INVALIDO[1]}; 			//"Invalidos"
					, {paramStsSemRetorno		,"REGSRET" ,STR0061	,STATUS_SEM_RETORNO_GOV[1]}; 	//"Sem Retorno"
					, {paramStsInconsistente	,"REGINCOS",STR0065	,STATUS_INCONSISTENTE[1]}; 		//"Inconsistente"	
					, {paramStsConsistente		,"REGCONST",STR0063	,STATUS_TRANSMITIDO_OK[1]}}		//"Consistente"
					
	aEventosParm[EVENTOS_INICIAIS[1]][2] := paramEtvTabelas
	aEventosParm[EVENTOS_MENSAIS[1]][2] := paramEtvPeriodicos
	aEventosParm[EVENTOS_EVENTUAIS[1]][2] := paramEtvNaoPeriodicos				

	If FindFunction("TafDicInDb")
		lTempTable := TafDicInDb()
	Else
		lTempTable := .F. 
	EndIf 

	Define MsDialog oDlgMon Title STR0216 From oSize:aWindSize[1],oSize:aWindSize[2] To oSize:aWindSize[3],oSize:aWindSize[4]  Pixel //"Monitor e-Social - Visão Consolidada"

	oLayer := FWLayer():New()
	oLayer:Init( oDlgMon, .F. )
	
	oLayer:AddLine("BOX_PARAMETRO"	, 007)
	oPanelPar := oLayer:getLinePanel("BOX_PARAMETRO")
	TAFBrwPar(oPanelPar,oDlgMon,@lBackPar)

	oLayer:AddLine("BOX_LINHA",001)
	oPanelLin := oLayer:getLinePanel("BOX_LINHA")

	oPanPar  := TPanel():New(00,00,"",oPanelLin,,.F.,.F.,,CLR_BLUE,005,005,.F.,.F.)
	oPanPar:Align := CONTROL_ALIGN_ALLCLIENT

	oLayer:AddLine("BOX_AMBIENTE",003)
	oPanelAmb := oLayer:getLinePanel("BOX_AMBIENTE")

	TAFBrwAmb(oPanelAmb,@oDlgMon)


	If paramEtvTabelas
		nPercAux := IIf(paramEtvPeriodicos .Or. paramEtvNaoPeriodicos ,40,79)
		oLayer:AddLine("BOX_TABELAS", nPercAux)
		oPanelTbl := oLayer:getLinePanel("BOX_TABELAS")
		TafMonETab(oPanelTbl,,aChecks,@oMBrwTabs,lTempTable)
		oLayer:AddLine("BOX_RODAPE_TABELAS",005)
		oRodTabs := oLayer:getLinePanel("BOX_RODAPE_TABELAS")               
		TAFBrwRod(oRodTabs,'Tabelas',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs,lTempTable)
	EndIf
	/*+-----------------------------------------------------+
	  | Cria as Views do Trabalhador e Eventos de acordo    |
	  | com os filtros Visão e Eventos					    	|
	  +-----------------------------------------------------+*/ 
	If !paramEtvTabelas .And. (paramEtvPeriodicos .Or. paramEtvNaoPeriodicos)

		If (paramVisao == 1)
			oLayer:AddLine("BOX_PERIODICOS"		, 040)
			oLayer:AddLine("BOX_TRABALHADOR"	, 044)
			oLayer:AddLine("BOX_RODPERIODICOS"	, 005)

			oPanelEvt := oLayer:getLinePanel("BOX_PERIODICOS")
			oPanelTrb := oLayer:getLinePanel("BOX_TRABALHADOR")
			oRodEvts  := oLayer:getLinePanel("BOX_RODPERIODICOS")
				
			TafMonEPer(oPanelEvt,,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)
			TafMonETrb(oPanelTrb,,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)
			TAFBrwRod(oRodEvts,'Eventos',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs,lTempTable)
				
		Else
			oLayer:AddLine("BOX_TRABALHADOR"	, 040)
			oLayer:AddLine("BOX_PERIODICOS"		, 044)
			oLayer:AddLine("BOX_RODPERIODICOS"	, 005)

			oPanelTrb := oLayer:getLinePanel("BOX_TRABALHADOR")
			oPanelEvt := oLayer:getLinePanel("BOX_PERIODICOS")
			oRodEvts  := oLayer:getLinePanel("BOX_RODPERIODICOS")
				
			TafMonETrb(oPanelTrb,,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)
			TafMonEPer(oPanelEvt,,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)
			TAFBrwRod(oRodEvts,'Eventos',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,,@nRegSelTrb,@nRegSelEvt,oMBrwTabs,lTempTable)
		EndIf
	Else
		If paramEtvPeriodicos .Or. paramEtvNaoPeriodicos

			oLayer:AddLine("BOX_EVENTOS",040)
			oLayer:AddLine("BOX_RODAPE_EVENTOS",005)
			
			If (paramVisao == 1)
				oLayer:addCollumn("COL_EVENTOS_PER", 050 ,.F.,"BOX_EVENTOS")
				oPanelEvt := oLayer:getColPanel("COL_EVENTOS_PER","BOX_EVENTOS")
				TafMonEPer(oPanelEvt,,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)

				oLayer:addCollumn("COL_EVENTOS_TRB", 050 ,.F.,"BOX_EVENTOS")
				oPanelTrb := oLayer:getColPanel("COL_EVENTOS_TRB","BOX_EVENTOS")
				TafMonETrb(oPanelTrb,,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)
				
				oLayer:addCollumn("COL_RODEVENTOS_PER"	, 100 ,.F.,"BOX_RODAPE_EVENTOS" )
				oRodEvts  := oLayer:getColPanel("COL_RODEVENTOS_PER","BOX_RODAPE_EVENTOS")
				TAFBrwRod(oRodEvts,'Eventos',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs,lTempTable)

			Else
				oLayer:addCollumn("COL_EVENTOS_TRB", 050 ,.F.,"BOX_EVENTOS")
				oPanelTrb := oLayer:getColPanel("COL_EVENTOS_TRB","BOX_EVENTOS")
				TafMonETrb(oPanelTrb,,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)

				oLayer:addCollumn("COL_EVENTOS_PER", 050 ,.F.,"BOX_EVENTOS")
				oPanelEvt := oLayer:getColPanel("COL_EVENTOS_PER","BOX_EVENTOS")
				TafMonEPer(oPanelEvt,,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)
				
				oLayer:addCollumn("COL_RODEVENTOS_PER"	, 100 ,.F.,"BOX_RODAPE_EVENTOS" )
				oRodEvts  := oLayer:getColPanel("COL_RODEVENTOS_PER","BOX_RODAPE_EVENTOS")
				TAFBrwRod(oRodEvts,'Eventos',.T.,.T.,.T.,.T.,oBttExpTb,oBttEdtTb,oBttExpTr,oBttExpSc,aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs,lTempTable)
			EndIf
		EndIf
	EndIf
	
	Activate MsDialog oDlgMon Centered 

	If lBackPar
		FWMsgRun(,{||TafMontes(.F.)},'Parâmetros de filtros','Carregando tela de parâmetros')
		lBackPar := .F.
	EndIf

	IIf(oDlgMon <> Nil,FreeObj(oDlgMon),)
	FLimpaTbls(lTempTable)

Return Nil 
//--------------------------------------------------------------------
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
@param lTempTable - Indica que o arquivo de trabalho foi criado no banco
@return ${nil} 
/*/
//--------------------------------------------------------------------
Function TAFBrwRod(oPanel,cIdBrowse,lBtnExp,lBtnTrans,lBtnEdt,lBtnSCh,oBtnExp,oBtnTrans,oBtnEdt,oBtnSche,aChecks,nRegSelTrb,nRegSelEvt,oMBrwTabs,lTempTable)
Local oBrows   as object 
Local cDescEdt as char
Local aColunas as array
Local nLargura as numeric
Local nAltura  as numeric 
Local oPanLeg  as object
Local cTafAmbe as char 

Default lBtnTrans := .T.

oBrows   := Nil 
cDescEdt := ""
aColunas := {}
nLargura := 001
nAltura  := oPanel:NCLIENTHEIGHT 
oPanLeg  := Nil 
cTafAmbE := GetNewPar("MV_TAFAMBE", "3")
	
	oPanLeg  := TPanel():New(00,00,"",oPanel,,.F.,.F.,,,10,20,.F.,.F.)
	oPanLeg:Align := CONTROL_ALIGN_ALLCLIENT
	oPanLeg:setCSS(QLABEL_AZUL_C)
	
	If lBtnTrans
		oBtnExp := TButton():New(001, nLargura,STR0082,oPanLeg,{||FSelItens(cIdBrowse,'EX',aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs,lTempTable)}, 75,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Exportar XMLs"      
	   	oBtnExp:SetCSS(BTNLINK)
	   	nLargura+=100
	EndIf
	If lBtnExp
		oBtnTrans := TButton():New(001, nLargura,STR0083,oPanLeg,{||FSelItens(cIdBrowse,'TG',aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs,lTempTable)}, 75,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Transmitir ao Governo"         
	   	oBtnTrans:SetCSS(BTNLINK)
	   	nLargura+=100
   	EndIf
   	If lBtnSch
		oBtnSche := TButton():New(001, nLargura,STR0174,oPanLeg,{||FSelItens(cIdBrowse,'VD',aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs,lTempTable)}, 75,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Validação de Schemas"      
	   	oBtnSche:SetCSS(BTNLINK)
	   	nLargura+=100
	Endif		
   	If lBtnEdt
   		If cIdBrowse == "Eventos"
   			nLargura := oPanLeg:NCLIENTWIDTH * 0.43
   		EndIf
		oBtnEdt := TButton():New(001,nLargura,"Detalhamento",oPanLeg,{||FSelItens(cIdBrowse,'EM',aChecks,@nRegSelTrb,@nRegSelEvt,oMBrwTabs,lTempTable)}, 75,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Editar Movimentação" 
	   	oBtnEdt:SetCSS(BTNLINK)
	   	nLargura+=100
	EndIf
	
	If cIdBrowse == "Tabelas" .And. cTafAmbE == "2"
		oBtnSche := TButton():New(001, nLargura, STR0230 ,oPanLeg,{||TafLimpEmp(paramFiliais)}, 150,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Remover empregador da base de dados"      
	   	oBtnSche:SetCSS(BTNLINK)
	   	nLargura+=100
	EndIf
	
Return Nil 
//--------------------------------------------------------------------
/*/{Protheus.doc} TAFBrwPar
Cria Painel com o botão da Tela de Parâmetros
@author evandro.oliveira
@since 29/02/2016
@version 1.0
@param oPanel, objeto, (Objeto no qual o painel deve ser criado)
@return ${Nil}
/*/
//--------------------------------------------------------------------
Function TAFBrwPar(oPanel,oDlgMon,lBackPar)


	Local cMsgPar as char
	Local nHeight as numeric 
	Local cTamFont1 as char 
	Local cTamFont2 as char 
	Local cMsgLegd as char
	Local cTitLegd as char 

	
	cMsgLegd    := ""
	cTitLegd    := ""
	
	If (GetRemoteType() == REMOTE_HTML)
		cTamFont1 := '2'
		cTamFont2 := '1'
	Else
		cTamFont1 := '3'
		cTamFont2 := '2'
	EndIf 

	oPanPar  := TPanel():New(00,00,"",oPanel,,.F.,.F.,,,020,012,.F.,.F.)
	oPanPar:Align := CONTROL_ALIGN_ALLCLIENT
	oPanPar:setCSS( "QLabel{background-color:#D6E4EA}" )

	nHeight := oPanPar:NCLIENTHEIGHT * 0.085 

	oBttPar := TButton():New(nHeight, oPanPar:NCLIENTWIDTH * 0.42, STR0099,oPanel,{||oDlgMon:End(),lBackPar := .T.}, 60,15,,,.F.,.T.,.F.,,.F.,,,.F. )   

	oBttSair := TButton():New(nHeight, oPanPar:NCLIENTWIDTH * 0.47, STR0106,oPanel,{||oDlgMon:End()}, 35,15,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Sair"
	oBttSair:SetCSS(CSSBOTAO)

	cMsgLegd += '<b><font size="' + cTamFont1 + '" color="#848484">'+ STR0102 + '</font></b> - <font size="' + cTamFont2 + '" color="#000000"> '+ STR0104 + '</font><br>' //Com Pendência#Alguma pendência de algum evento existe para este trabalhador, ou até mesmo a inexistência de qualquer um deles.
	cMsgLegd += '<b><font size="' + cTamFont1 + '" color="#848484">'+ STR0103 + '</font></b> - <font size="' + cTamFont2 + '" color="#000000">' + STR0105 + '</font>' //Sem Pendência#Trabalhador com eventos transmitidos e validados pelo Governo.
	oSayLeg 	:= TSay():New(nHeight,005,{||cMsgLegd},oPanPar,,,,,,.T.,,,oPanPar:NCLIENTWIDTH * 0.30,050,,,,,,.T.) 

	If (GetRemoteType() == REMOTE_HTML)
		oSayLeg:setCSS( "QLabel{background-color:#D6E4EA}" )
	EndIf 

Return Nil 
//--------------------------------------------------------------------
/*/{Protheus.doc} FLimpaTbls
Apaga Arquivo de Trabalho
@author evandro.oliveira
@since 01/03/2016
@version 1.0
@return ${Nil}
/*/
//--------------------------------------------------------------------
Static Function FLimpaTbls(lTempTable)

	Default lTempTable := .F.

	//Tabelas
	If !Empty(cArqTabls)
		TafMEraseTrab(cArqTabls,lTempTable,cAliasTab,.T.)
	EndIf 

	//Eventos Periódicos e Não Periódicos
	If !Empty(cArqEvts)
		TafMEraseTrab(cArqEvts,lTempTable,cAliasEvt,.T.)
	EndIf 

	//Eventos Trabalhador
	If !Empty(cArqTrb)
		TafMEraseTrab(cArqTrb,lTempTable,cAliasTrb,.T.,'cArqTrb')
	EndIf 

Return()
//--------------------------------------------------------------------
/*/{Protheus.doc} TAFBrwAmb
Painel com a Indentificação do Ambiente
@author evandro.oliveira
@since 29/02/2016
@version 1.0
@param oPanel, objeto, (Objeto no qual a legenda deve ser criada)
@param oDlgMon,objeto, (Parent)
@return ${Nil}
/*/
//--------------------------------------------------------------------
Function TAFBrwAmb(oPanel,oDlgMon)

	Local cMsgLegd    as char
	Local cTitLegd    as char
	Local cMsgAmb     as char
	Local cAmbEsocial as char  
	Local cNmAmb	  as char
	Local cTamFont1	  as char 
	Local cTamFont2	  as char 

	cMsgLegd    := ""
	cTitLegd    := ""
	cMsgAmb     := ""
	cAmbEsocial := GetNewPar( "MV_TAFAMBE", "2" )
	cNmAmb		:= ""

	If (GetRemoteType() == REMOTE_HTML)
		cTamFont1 := '1'
		cTamFont2 := '2'
	Else
		cTamFont1 := '2'
		cTamFont2 := '3'
	EndIf 

	//Verifica qual tipo de ambiente foi configurado 
	//pela wizard de configuração do esocial
	If cAmbEsocial == "1"
		cNmAmb := STR0171 //Produção
	ElseIf cAmbEsocial == "2"
		cNmAmb := STR0172 //Pré-produção - dados reais
	Else
		cNmAmb := STR0173 //Pré-produção - dados fictícios
	EndIf

	oPanLgTop  := TPanel():New(00,00,"",oPanel,,.F.,.F.,,,005,005,.F.,.F.)
	oPanLgTop:Align := CONTROL_ALIGN_ALLCLIENT

	cMsgAmb := '<font size="' + cTamFont1 + '" color="RED">'  
	cMsgAmb +=  STR0170 + '</font>'
	cMsgAmb += '<b><font size="' + cTamFont2 + '" color="RED">' + cNmAmb + '</font></b>' //Ambiente do eSocial configurado para transmissão de Eventos
	cMsgAmb += '</font>'
	oSayAmb := TSay():New(001,005,{||cMsgAmb},oPanLgTop,,,,,,.T.,,,oPanLgTop:NCLIENTWIDTH * 0.49,030,,,,,,.T.) 
	
Return Nil 
//--------------------------------------------------------------------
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
//--------------------------------------------------------------------
Static Function FOnMove(o,nMvType,nCurPos,nOffSet,nVisRows,nCursorPos,nRecno,aRowsGer,nLenData)

	//Evita erro de posicionamento quando executado pela primeira vez
	if nCurPos == -1
		nOffSet -= 1
	endif
	
	If nMvType == GRID_MOVEUP 
	    FMvGoUp(nOffSet,o,@nCursorPos,@nRecno,aRowsGer)
	Elseif nMvType == GRID_MOVEDOWN      
	    FMvGoDown(nOffSet,o,@nCursorPos,@nRecno,aRowsGer,@nLenData)
/*	ElseIf nMvType == GRID_MOVEPAGEDOWN 
		FMvGoEnd(nOffSet,o,@nCursorPos,@nRecno,aRowsGer,@nLenData)*/
	Endif

Return Nil
//--------------------------------------------------------------------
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
//--------------------------------------------------------------------
Static Function FMvGoUp(nOffSet,oGrid,nCursorPos,nRecno,aRowsGer) 
Local lAdjustCursor as logical

lAdjustCursor:= .F.
    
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
//--------------------------------------------------------------------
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
//--------------------------------------------------------------------
Static Function FMvGoDown(nOffSet,oGrid,nCursorPos,nRecno,aRowsGer,nLenData) 
Local lAdjustCursor as logical
Local nVisRows 		as numeric

lAdjustCursor := .F.   
nVisRows 	  := oGrid:getVisibleRows()
	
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
//--------------------------------------------------------------------
Static Function FMvGoEnd(nOffSet,oGrid,nCursorPos,nRecno,aRowsGer,nLenData)
Local nVisRows as numeric

nVisRows := oGrid:getVisibleRows()
	
	If nRecno==nLenData
	    Return Nil
	EndIf                                     
       
    nRecno := nLenData
    oGrid:ClearRows()
    ShowData(nRecno - nVisRows + 1, nVisRows,nLenData,oGrid) 
    nCursorPos := nVisRows-1
    oGrid:setSelectedRow(nCursorPos) 
Return Nil 
//--------------------------------------------------------------------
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
//--------------------------------------------------------------------
Static Function ShowData( nFirstRec, nCount,nLenData,oGrid ) 
Local nX, nRec, nY as numeric
Local bLinha       as array
Default nCount := 30

nX	   := 0
nRec   := 0
nY 	   := 0
bLinha := {||}
     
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
//--------------------------------------------------------------------
/*/{Protheus.doc} FSalvProf
Grava os Parâmentros em um arquivo de profile
@author evandro.oliveira
@since 07/04/2016
@version 1.0
@return ${boolean}, ${A função MemoWrite Retorna True ou False}
/*/
//--------------------------------------------------------------------
Static Function FSalvProf ()
Local  nX			as numeric
Local  cWrite		as char
Local  cBarra		as char
Local  lRet			as logical	    
Local  cUserName	as char
Local  cNomeProf 	as char

nX			:= 0
cWrite		:= ""
cBarra		:= If ( IsSrvUnix () , "/" , "\" )
lRet		:= .F.	    
cUserName	:= __cUserID
cNomeProf 	:= ""
	
// --> Gera a string em formato JSON
cWrite := FwJsonSerialize(aParamES)
	
cNomeProf	:=	FunName() +"_" +cUserName
	
Return (MemoWrite ( cBarra + "PROFILE" + cBarra + Alltrim ( cNomeProf ) + ".PRB" , cWrite ))
//--------------------------------------------------------------------
/*/{Protheus.doc} FConvType
Verifica o Tipo de dado do parâmetro e o retorna 
em uma String.
@author evandro.oliveira
@since 07/04/2016
@version 1.0
@param cPar, character, (Valor do Parâmetro)
@return ${string}, ${string com o tipo de dado}
/*/
//--------------------------------------------------------------------
Static Function FConvType(cPar)
	Local cString 	as char
	Local nX 		as numeric
	Local nY		as numeric
	
	cString := ""
	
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
//--------------------------------------------------------------------
/*/{Protheus.doc} FLoadProf
Lê arquivo de profile e "alimenta" os parâmetros
@author evandro.oliveira
@since 07/04/2016
@version 1.0
@return ${lRetorno}, ${Informa se a rotina foi executada com sucesso}
/*/
//--------------------------------------------------------------------
Static Function FLoadProf()
	Local nJ			as numeric
	Local cBarra 		as char
	Local cUserName		as char
	Local cNomeProf 	as char
	Local aParLoad		as array
	Local aAuxPar		as array
	Local lRetorno		as logical
	Local cJsonProf		as char
	Local aObjProf		as array
	Local cArquivo		as char
	Private cLinha		as char
	
	nJ			:=	0
	cBarra 		:= 	Iif ( IsSrvUnix() , "/" , "\" )
	cUserName	:= __cUserID
	cNomeProf 	:= ""
	aParLoad	:= {}
	aAuxPar		:= {}
	lRetorno	:= .F.
	cJsonProf	:= ""
	aObjProf	:= Nil
	cLinha		:=	""
	cArquivo	:= ""
	
	If !ExistDir ( cBarra + "PROFILE" + cBarra )
		Makedir ( cBarra + "PROFILE" + cBarra )
	EndIf
	
	cNomeProf	:=	FunName() +"_" +cUserName
	cArquivo := cBarra + "PROFILE" + cBarra + Alltrim ( cNomeProf ) + ".PRB" 
	If File (cArquivo)
	
		If FT_FUse (cArquivo ) <> -1
	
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
						If nJ <> 15 .And. nJ <> 14  //filiais e paramTAFKEY não devem ser reaproveitáveis
							aParamES[nJ] := aObjProf[nJ]
						EndIf
					Next nJ
					
					//Tratamento para converter a data de 2010/01/15 15:00:00:000 para 15/01/2010
					aParamES[12] := CTOD(DTOC(aParamES[12]))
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
//--------------------------------------------------------------------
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
@pram lTempTable, logico, Indica que o arquivo temporario foi criado no banco
a chamada da função)
@return ${Nil}
/*/
//--------------------------------------------------------------------
Static Function FSelItens(cIdBrowse,cIdBotao,aChecks,nRegSelTrb,nRegSelEvt,oMBrwTabs,lTempTable)

Local nTop		 as numeric
Local nLeft	     as numeric
Local nBottom    as numeric
Local nRight	 as numeric
Local nLin		 as numeric
Local nCol		 as numeric
Local nTamCol	 as numeric
Local oSize 	 as object
Local aSelStus   as array
Local aItsSelc   as array
Local aRetEvts	 as array
Local nX 		 as numeric
Local cMsgBtt	 as char
Local cRadio1	 as char //???
Local cRadio2	 as char //???
Local nRadio	 as numeric
Local lDetal	 as logical
Local lOk		 as logical
Local lVirgula   as logical
Local cStatus	 as char
Local cRecNos	 as char
Local lAtualiza	 as logical
Local aEvtsSel 	 as array
Local aIdsSel  	 as array
Local cMsgRet  	 as char
Local lMultEvt 	 as logical
Local cMsgBtt	 as char
Local cMsgErr	 as char
Local cMsgTit	 as char
Local aInfoTrab	 as array
Local oCBoxTodos as object
Local lSelTodos	 as logical

DEFAULT  cIdBrowse := ''
DEFAULT  cIdBotao := ''
DEFAULT  aChecks := {}
DEFAULT  nRegSelTrb := 0
DEFAULT  nRegSelEvt := 0
DEFAULT  oMBrwTabs := NIL

nTop	 := 0
nLeft	 := 0
nBottom  := 0
nRight	 := 0
nLin	 := 005
nCol	 := 0
nTamCol	 := 0
oSize 	 := FwDefSize():New(.F.)
aSelStus := Array(Len(aChecks))
aItsSelc := {}
nX 		 := 0
cMsgBtt	 := ""
cRadio1	 := "" //???
cRadio2	 := "" //???
nRadio	 := 1
lDetal	 := .F.
lOk		 := .F.
lVirgula := .F.
cStatus	 := ""
cRecNos	 := ""
lAtualiza := .T.
aEvtsSel := {}
aIdsSel  := {}
aRetEvts := {}
cMsgRet  := ""
lMultEvt := .F.
cMsgBtt	 := ""
cMsgErr	 := ""
cMsgTit	 := ""
oCBoxTodos := Nil 
lSelTodos := .F.

FVerChks(@lDetal,@cRecNos,@aEvtsSel,@aIdsSel,@lMultEvt,cIdBrowse,cIdBotao,@nRegSelTrb,@nRegSelEvt,oMBrwTabs, @aInfoTrab)

If !lDetal
	If Len(aEvtsSel) > 0 .Or. Len(aIdsSel) > 0

		nTop    := oSize:aWindSize[1] - (oSize:aWindSize[1] * 0.73)
		nLeft   := oSize:aWindSize[2] - (oSize:aWindSize[2] * 0.70)

		If (GetRemoteType() == REMOTE_HTML)
			nBottom := oSize:aWindSize[3] - (oSize:aWindSize[3] * 0.60)
		Else
			nBottom := oSize:aWindSize[3] - (oSize:aWindSize[3] * 0.67)
		EndIf 

		nRight  := oSize:aWindSize[4] - (oSize:aWindSize[4] * 0.70)
	
		Define MsDialog oDlgT Title "Seleção de Status" From nTop,nLeft To nBottom,nRight  Pixel 
		
		oPanel := TPanel():New(00,00,"",oDlgT,,.F.,.F.,,,10,20,.F.,.F.)
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT
		If !(GetRemoteType() == REMOTE_HTML)
			oPanel:setCSS(QLABEL_AZUL_D)
		EndIf 
		
		cMsgTit := "Selecione os Status que devem ser considerados para "
		cMsgTit += IIf(cIdBotao == 'EM',"Consulta - Edição ",IIf(cIdBotao == "EX"," Geração dos Xmls ","Transmissão "))
		cMsgTit += "dos registros Selecionados."
		
		oSayTit := TSay():New(nLin,oPanel:NCLIENTWIDTH  * 0.02,{||cMsgTit},oPanel,,,,,,.T.,,,oPanel:NCLIENTWIDTH * 0.45,030,,,,,,.T.)	
		nLin += 25

		/* aChecks
		[1]Parametro
		[2]Campo
		[3]Descrição
		[4]Status (numerico)
		*/
		
		For nX := 1 To Len(aChecks)	
			
			nCol++
			nTamCol := IIf(nCol==1,oPanel:NCLIENTWIDTH * 0.14,oPanel:NCLIENTWIDTH * 0.30)
			If aChecks[nX][1]	

			 	/*+---------------------------------------------------------------------------------------+
			 	  | Quando a chamada da função for oriunda do botão for TG (Transmissao ao Governo)       |
			 	  | a marcação default do checkBox deve ser True somente para o check dos eventos Validos.|
			 	  | Para os demais botões a Marcação default é sempre True                                |
			 	  +---------------------------------------------------------------------------------------+*/ 
				If cIdBotao == "TG" .And. aChecks[nX][4] == STATUS_VALIDO[1] .Or. cIdBotao != "TG"  
					aSelStus[nX] := .T.
				Else
					aSelStus[nX] := .F.
				EndIf
	  			
	  			&('oChk' + AllTrim(Str(nX))) := TCheckBox():New(nLin,nTamCol,aChecks[nX][3],&("{|u|IIf (PCount()==0,aSelStus[" + AllTrim(Str(nX)) + " ],aSelStus[" + AllTrim(Str(nX)) + "] := u)}"),oPanel,100,210,,,,,,,,.T.,,,) 	
				
				If cIdBotao == "TG" .And. aChecks[nX][4] == STATUS_TRANSMITIDO_OK[1] //Não Habilita a transmissão de um item já autorizado.
					&('oChk' + AllTrim(Str(nX))):Disable()
				Else
					&('oChk' + AllTrim(Str(nX))):Enable()
				EndIf
				
			Else
				aSelStus[nX] := .F.
	  			&('oChk' + AllTrim(Str(nX))) := TCheckBox():New(nLin,nTamCol,aChecks[nX][3],&("{|u|IIf (PCount()==0,aSelStus[" + AllTrim(Str(nX)) + " ],aSelStus[" + AllTrim(Str(nX)) + "] := u)}"),oPanel,100,210,,,,,,,,.T.,,,) 
				&('oChk' + AllTrim(Str(nX))):Disable()
			EndIf
			nLin += IIf(nCol==2,10,0)
			nCol := IIf(nCol==2,0,nCol)
			
		Next nX
		
		cRadio1 := "Periódicos/Não Periódicos" //???
		cRadio2 := "Trabalhador" //???
	
		nLin+= 10
		cMsgBtt := IIf(cIdBotao == 'EM',"Consultar/Editar",IIf(cIdBotao == "EX","Gerar Xmls","Transmitir"))
		
		if Len(aChecks) > 0
			lSelTodos := (cIdBotao != "TG") //todos selecionados caso nao seja Transmissao ao Governo
			@ 52,10 CheckBox oCBoxTodos var lSelTodos Prompt "Todos" Size 50,10 Of oDlgT Pixel On Click( SelTodosStus(lSelTodos, aSelStus) )
		endif

		//oBttOK   := TButton():New(nLin,oPanel:NCLIENTWIDTH * 0.05,cMsgBtt,oDlgT,{||lOk := .T.,oDlgT:End() }, 70,12,,,.F.,.T.,.F.,,.F.,,,.F. )
		//oBttSair := TButton():New(nLin,oPanel:NCLIENTWIDTH * 0.3,"Cancelar",oDlgT,{||oDlgT:End()},70,12,,,.F.,.T.,.F.,,.F.,,,.F. )  
	   //	oBttOK:SetCSS(BTNLINK) 
		Activate MsDialog oDlgT Centered On Init (EnchoiceBar(oDlgT,{||lOk :=.T.,oDlgT:End()},{||oDlgT:End()},,,,,.F.,.F.,.F.,.T.,.F.))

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
				Processa({|lCancel|TAFProc4Tss(.F.,aEvtsSel,cStatus,cPathXml,aIdsSel,,,@cMsgRet,.T.,paramFiliais,paramDataInicial,paramDataFim,@lCancel)},STR0089,STR0090,.T.)//"Geração de XMLs"#"Gerando os Xmls Selecionados"
			Else
				Processa({|lCancel|TAFProc4Tss(.F.,aEvtsSel,cStatus,cPathXml,aIdsSel,cRecNos,,@cMsgRet,.T.,paramFiliais,paramDataInicial,paramDataFim,@lCancel)},STR0089,STR0090,.T.)//"Geração de XMLs"#"Gerando os Xmls Selecionados"	
			EndIf

			MsgInfo(STR0091) //"Processamento Finalizado"
			
		EndIf
	ElseIf cIdBotao == "TG" 
		If paramVisao == 2
			Processa({|lCancel|aRetEvts := TAFProc4Tss(.F.,aEvtsSel,cStatus,,aIdsSel,,@lAtualiza,@cMsgRet,,paramFiliais,paramDataInicial,paramDataFim,@lCancel)},"Transmissão de Eventos","Consultando eventos para a transmissão",.T.)
		Else
			Processa({|lCancel|aRetEvts := TAFProc4Tss(.F.,aEvtsSel,cStatus,,aIdsSel,cRecNos,@lAtualiza,@cMsgRet,,paramFiliais,paramDataInicial,paramDataFim,@lCancel)},"Transmissão de Eventos","Consultando eventos para a transmissão",.T.)
		EndIf

		TAFMErrT0X(aRetEvts) //Verificar o uso cFilAnt

		Aviso(STR0094,cMsgRet,{STR0077},2) //"Transmissão e-Social"
		If lAtualiza 

			If MsgYesNo( STR0163 , STR0164 ) //"Deseja abrir os detalhes da transmissão?" ## "Monitor do eSocial - Detalhes"

				oProcess:= MsNewProcess():New( {|lCancel|TafMonDet(Nil,"'1','2','3','6','7'",'',aEvtsSel,.T.,lMultEvt,cRecNos,aIdsSel,lDetal,cIdBrowse,lTempTable,@oProcess,@lCancel)} , "Detalhamento/Consulta TSS" , "Aguarde ... Consultando registros.",.T.)  
				oProcess:Activate()
			
			Endif

			If cIdBrowse == 'Tabelas' 
				FWMsgRun(,{||TafMonETab(,.T.,aChecks,@oMBrwTabs,lTempTable)},STR0166,STR0167) //"Atualizar Browser"#"Atualizando Browser"       
			ElseIf cIdBrowse == 'EvtsPer' 
				FWMsgRun(,{||TafMonEPer(,.T.,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)},STR0166,STR0167) //"Atualizar Browser"#"Atualizando Browser" 
			ElseIf cIdBrowse == 'Trabalhador' 
				FWMsgRun(,{||TafMonETrb(,.T.,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)},STR0166,STR0167) //"Atualizar Browser"#"Atualizando Browser" 
			EndIf
			
		EndIf
	ElseIf cIdBotao == "VD"
		TafGerSch( aEvtsSel , cStatus, aIdsSel, aInfoTrab) //Valida Schema
	Else
		
		oProcess:= MsNewProcess():New( {|lCancel|TafMonDet(Nil,cStatus,'',aEvtsSel,.T.,lMultEvt,cRecNos,aIdsSel,lDetal,cIdBrowse,lTempTable,@oProcess,@lCancel)} , "Detalhamento/Consulta TSS" , "Aguarde ... Consultando registros.",.T. )  
		oProcess:Activate()

		If cIdBrowse == 'Tabelas'
			FWMsgRun(oPanelTbl:oParent,{||TafMonETab(,.T.,aChecks,@oMBrwTabs,lTempTable)})
		ElseIf cIdBrowse == 'EvtsPer'
			FWMsgRun(oPanelEvt:oParent,{||TafMonEPer(,.T.,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)})
		ElseIf cIdBrowse == 'Trabalhador'
			FWMsgRun(oPanelTrb:oParent,{||TafMonETrb(,.T.,aChecks,@nRegSelTrb,@nRegSelEvt,lTempTable)})
		EndIf
	EndIf
EndIf

Return Nil 

//--------------------------------------------------------------------
/*/{Protheus.doc} SelTodosStus()

Seleciona todos os status

@author Felipe Rossi Moreira
@since 26/03/2018
@version 1.0
@param aSelStus -> Array com os status de cada checkbox

@return Nil 
/*/
//--------------------------------------------------------------------
Static Function SelTodosStus(lSelTodos, aSelStus)
Local nX := 0
For nX := 1 To Len(aSelStus)	
	If &('oChk' + AllTrim(Str(nX))):lActive
		aSelStus[nX] := lSelTodos// .T. //!aSelStus[nX]
		&('oChk' + AllTrim(Str(nX))):Refresh()
	EndIf
Next nX	
Return


//--------------------------------------------------------------------
/*/{Protheus.doc} TAFMErrT0X()

Grava erros de transmissão com origem na camada TAF/TSS

@author evandro.oliveira
@since 27/11/2017
@version 1.0
@param aRetEvts -> Array com o Retorno da Transmissão

@return Nil 
/*/
//--------------------------------------------------------------------
Function TAFMErrT0X(aRetEvts,lJob)

	Local nI 			:= 0
	Local nX 			:= 0
	Local lRec 			:= .T.
	Local cIdUnic 		:= ""
	Local cErro 		:= ""
	Local cTpErro 		:= ""
	Local lTramitido 	:= .F.
	Local cFilBkp		:= cFilAnt //Backup da Filial

	Default lJob := .F.

	dbSelectArea("T0X")
	T0X->(dbSetOrder(3))

	BEGIN TRANSACTION 
	For nI := 1 To Len(aRetEvts)
		//Tratar Erros no Lote

		For nX := 1 To Len(aRetEvts[nI][3])

			lTramitido := aRetEvts[nI][3][nX][1] 
			cTpErro := aRetEvts[nI][3][nX][5]

			If !lTramitido .And. cTpErro $ "SA" //Erros de Schema e Ambiente

				cIdUnic	:= aRetEvts[nI][3][nX][3]
				cErro	:= aRetEvts[nI][3][nX][4]

				//Ajuste da filial com a filial do registro
				if Len(aRetEvts[nI][3][nX]) > 5
					cFilAnt	:= aRetEvts[nI][3][nX][6]
				else	
					cFilAnt	:= cFilBkp
				endif
				
				lRec := !TafSeekT0X(cIdUnic)
				
				If RecLock( "T0X", lRec )

					T0X->T0X_FILIAL := xFilial("T0X")

					If lRec
						T0X->T0X_ID := TafGeraID("TAF")
					EndIf
					
					T0X->T0X_IDCHVE   := cIdUnic
					T0X->T0X_DCERRO   := cErro
					T0X->T0X_TPERRO   := cTpErro
					If lJob
						T0X->T0X_USER := "__Schedule"
					Else
						T0X->T0X_USER := cUserName 
					Endif
					T0X ->(MsUnlock())
				EndIf

			EndIf
		Next nX
	Next nI
	END TRANSACTION

	cFilAnt := cFilBkp //Restaura a Filial
	
Return Nil

//--------------------------------------------------------------------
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
//--------------------------------------------------------------------
Static Function FVerChks(lDetal,cRecNos,aEvtSel,aIdsSel,lMultEvt,cIdBrowse,cIdBotao,nRegSelTrb,nRegSelEvt,oMBrwTabs, aInfoTrab)

	Local cCmpMark  as char
	Local cAliasP	as char
	Local lVirgula  as logical
	Local nLinBrwEv as numeric
	Local nLinBrwTr as numeric
	Local lSelAll	as logical
	Local nPos	 	as numeric
	Local nX 		as numeric
	Local aAuxSel 	as array
	
	Default cRecNos    := ""
	Default	aInfoTrab  := {}
	
	aAuxSel 	:= {}
	cCmpMark  	:= ""
	cAliasP	:= ""
	lVirgula  	:= .F.
	nLinBrwEv 	:= 0
	nLinBrwTr 	:= 0
	nPos 		:= 0
	nX			:= 0
	lSelAll   	:= .T.
	aIdsSel 	:= {}
	
	If cIdBrowse == "Tabelas"
	
		nLinBrw := oMBrwTabs:oBrowse:nAt
		dbSelectArea(cAliasTab)
		(cAliasTab)->(dbGoTop())
		While (cAliasTab)->(!Eof())
			If !Empty((cAliasTab)->MARK)
				aAdd(aEvtSel,TAFRotinas(Substr((cAliasTab)->XEVENTO,1,6),4,.F.,2))
			EndIf
			(cAliasTab)->(dbSkip())
		EndDo
		oMBrwTabs:GoTo(nLinBrw)
	Else
		/*+----------------------------------------------------------------+
		  | Verifico se no Painel do Trabalhador há registros selecionados |
		  | Neste caso o filtro será por Id + Filial do trabalhador        |
		  +----------------------------------------------------------------+*/	
		If paramEtvNaoPeriodicos
			nLinBrwTr := oMarkTrb:oBrowse:nAt
			
			dbSelectArea(cAliasTrb)
			(cAliasTrb)->(dbGoTop())
		
			While  (cAliasTrb)->(!Eof())
				If !Empty((cAliasTrb)->C9V_OK)	
					nPos := 0
					For nX := 1 To Len(aIdsSel)
						If aIdsSel[nX][1] == (cAliasTrb)->C9V_FILIAL
							nPos := nX
							Exit
						Endif
					Next nX
					
					If nPos == 0
						aAuxSel := {(cAliasTrb)->C9V_FILIAL,{(cAliasTrb)->C9V_ID}}
						aAdd(aIdsSel,aAuxSel)
						aAuxSel := {}
										
					Else
						aAdd(aIdsSel[nPos][2],(cAliasTrb)->C9V_ID)
					EndIf	
					
					aAdd(aInfoTrab,{(cAliasTrb)->C9V_FILIAL,(cAliasTrb)->C9V_ID})	
				EndIf
				(cAliasTrb)->(dbSkip())
			EndDo
			lVirgula   := .F.	
			oMarkTrb:GoTo(nLinBrwTr)
		EndIf

		If Len(aIdsSel) == 0 .And. (paramEtvPeriodicos .Or. paramEtvNaoPeriodicos) 
			/*+-----------------------------------------------------------------+
			  | Quando seleciono os registros do Painel periodico/nao periodico |
			  | utilizo os mesmos  para fazer o filtro.                         |
			  +-----------------------------------------------------------------+*/	
			nLinBrwEv := oMarkEvt:oBrowse:nAt
			
			(cAliasEvt)->(dbGoTop())
			While (cAliasEvt)->(!Eof())
				If !Empty((cAliasEvt)->MARK)
					aAdd(aEvtSel,TAFRotinas(Substr((cAliasEvt)->XEVENTO,1,6),4,.F.,2))
				EndIf
				(cAliasEvt)->(dbSkip())
			EndDo
			
			//Quando a visão é por trabalhador e há seleção no browse de eventos periodicos
			//devo pegar o trabalhador posicionado para fazer o filtro.
			If paramVisao == 2
				aAuxSel := {(cAliasTrb)->C9V_FILIAL,{(cAliasTrb)->C9V_ID}}
				aAdd(aIdsSel,aAuxSel)
			EndIf
			
			oMarkEvt:GoTo(nLinBrwEv)
		Else
			If paramVisao == 1 .And. (paramEtvPeriodicos .Or. paramEtvNaoPeriodicos) 
					aAdd(aEvtSel,TAFRotinas(Substr((cAliasEvt)->XEVENTO,1,6),4,.F.,2))
			EndIf
			/*+-----------------------------------------------------------------------------------------+
			  | Quando paramVisao é igual a 2 (Visao por Trabalhador) e tenho marcação no Browse        |
			  | do trabalhador, eu deixo o aEvtSel vazio para que na tela do detalhamento eu considere  |
			  | todos os eventos do e-Social.																	 |
			  +-----------------------------------------------------------------------------------------+*/	
		EndIf
	EndIf	
	
Return Nil 
//--------------------------------------------------------------------
/*/{Protheus.doc} MtFCalOk
Checa marcacao das filiais para calculo por empresa 
@author eduardo.mantoan
@since 20/03/2017
@version 1.0
@return ${lRetorno}, ${Informa se a rotina foi executada com sucesso}
/*/
//--------------------------------------------------------------------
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

//--------------------------------------------------------------------
/*/{Protheus.doc} MtFClTroca
Troca marcador entre x e branco 
@author eduardo.mantoan
@since 20/03/2017
@version 1.0
@return ${lRetorno}, ${Informa se a rotina foi executada com sucesso}
/*/
//--------------------------------------------------------------------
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


//--------------------------------------------------------------------
/*/{Protheus.doc} TafGerSch
Valida os Xmls com os schemas do governo.
@author graziella.souza
@since 03/05/2016
@param aEvents,array, (Eventos para filtro da query)
@param aIdsSel		->	Array com os Eventos selecionados no monitor
@param aInfoTrab	->  Array de informações do trabalhador
@version 1.0
@return ${nil}
/*/
//--------------------------------------------------------------------
Static Function TafGerSch(aEvtSel, cStatus, aIdsSel, aInfoTrab)
Local nX				as numeric
Local cEvento			as char
Local lVirgula			as boolean
Local cMsgRet			as char
Local cSchemasNotFound  as char	
Local lFindSchema		as boolean
Local lFindProblem		as boolean
Local lEnd				as boolean		
Local oSize       		as object
Local aHeaderT    		as array
Local bMXml				as codeblock
Local aCampos			as array
	                      
nX					:= 0
cEvento				:= ""
lVirgula			:= .F.
cMsgRet				:= ""
cSchemasNotFound	:= ""	
lFindSchema			:= .F.
lFindProblem		:= .F.
lEnd				:= .F.
oSize     			:= FwDefSize():New(.F.)
aHeaderT  			:= {}
bMXml 				:= { || Processa( { || FShowXml( oMBrowse ), "Processando", "Buscando..." } ) } //##"Processando" ##"Buscando Informações"

aCampos			:= {	{"Filial"				, "C" , TamSx3( "C1E_FILIAL" )[1]		, 0	, .T. },; //FILIAL DO EVENTO
								{"Cadastro" 	, "C" , 25								, 0 , .T. },; //TABELA ONDE O CADASTRO FOI GRAVADO
								{"Id"		  	, "C" , TamSX3("C1E_ID")[1]				, 0 , .T. },; //ID DO CADASTRO NA TABELA
								{"Status"		, "C" , 20								, 0 , .T. },; //STATUS DO EVENTO 0/1/2/3/4/6/7
								{"Evento"		, "C" , 08								, 0 , .T. },; //EVENTO I/A/E
								{"Ativo"		, "C" , 06								, 0 , .T. },; //CADASTRO 1 - ATIVO OU 2 - NÃO
								{"Layout"		, "C" , 06								, 0 , .T. },; //LAYOUT EX S-1000
								{"Erro"			, "C" , iif(lInformix,250,500)			, 0 , .T. },; //MENSAGEM DE ERRO
								{"Atencao"		, "C" , iif(lInformix,250,500)			, 0 , .T. },; //MENSAGEM DE WARNNING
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

oProcess := MsNewProcess():New( {|lEnd| LoadTRB( aEvtSel , @cStatus , @cSchemasNotFound , @lFindProblem , @lFindSchema , oProcess, aIdsSel, aInfoTrab) } )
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
Else
	Aviso(STR0249, STR0250, { STR0214 }, 2 ) // "#Não foram encontrados erros na validação de Schema#Encerrar"
EndIf

If Substr(GetRpoRelease(),1,2) == '12'
	oTmpTRB1:Delete() 
Else
	TRB1->(DbCloseArea())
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

Local oModal		as object
Local cMsg			as character
Local cAlias		as character
Local cError		as character

oModal		:=	Nil
cMsg		:=	""
cAlias		:=	oBrowse:Alias()
cError		:=	""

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
			aIdsSel				->	Array com os Eventos selecionados no monitor	
			aInfoTrab			->  Array de informações do trabalhador

@Author	Luccas Curcio
@Since		26/05/2017

@Version	1.0
/*/
//---------------------------------------------------------------------
static function LoadTRB( aEvtSel , cStatus , cSchemasNotFound , lFindProblem , lFindSchema , oProcess, aIdsSel, aInfoTrab )

local	nY			as	numeric
local	nX			as	numeric
local	nI			as	numeric
local	nRecNo		as	numeric
local 	nEventos	as 	numeric
LOCAL   nPos		as  numeric
local	cTabela		as	char
local	cLayout		as	char
local	cFunction	as	char
local	cSchema		as	char
local	cStatus1	as	char
local	cArquivo	as	char
local	cXml		as	char
local	cError		as	char
local	cWarning	as	char
local	cStartPath	as	char
local	cAtivo		as	char
local 	cAliasQry	as  char
local   cQry		as  char
local 	cAliasLay  	as 	char
local 	cTipoEvt 	as 	char
local 	cLayout 	as 	char
local 	cCmpData 	as 	char
local 	cCmpTrab	as 	char
local 	cRelacTrb	as 	char
local   cVerSchema	as  char
local   cIniEsoc	as  char
local	cVerAtuS	as	char
local   cFilBkp		as  char
local   aEvts		as  array
local   aEvtPTrab	as  array
local   aRetSchem	as  array
local	aSchema		as	array
Local 	lEvtMarcado as  logical

nY			:=  0
nX			:=	0
nI			:=  0
nRecNo		:=	0
nEventos	:= 	0
nPos		:=  0
cTabela		:=	''
cLayout		:=	''
cFunction	:=	''
cSchema		:=	''
cStatus1	:=	iif( empty( cStatus ) , '0' , cStatus )
cArquivo	:=	''
cXml		:=	''
cError		:=	''
cWarning	:=	''
cStartPath	:=	getSrvProfString( "StartPath" , "" )
cAtivo		:=	''
cAliasQry	:=  ''
cQry		:=  ''
cVerAtuS	:=	'02_04_01'
aEvts		:=  {}
aEvtPTrab	:=  {}
aRetSchem	:=	{}
aSchema		:=	{}
cVerSchema	:= SuperGetMv('MV_TAFVLES',.F.,"02_04_01")
cIniEsoc	:= SuperGetMv('MV_TAFINIE',.F.," ")
cFilBkp		:= cFilAnt

For nX := 1 To Len(aEventosParm)
	If aEventosParm[nX][2]
		For nI := 1 To Len(aEventosParm[nX][1])
			nPos := aScan(aEvtSel,{|x|x[4] == aEventosParm[nX][1][nI][2] })
			If nPos > 0
				aEventosParm[nX][1][nI][12] := .T. 
			Else
				aEventosParm[nX][1][nI][12] := .F.
			EndIf
		Next nI
	EndIf
Next nX

oProcess:setRegua1( len( aEvtSel ) )
oProcess:setRegua1( 1 )

//Quando a visão é por trabalhador e há seleção no browse de eventos periodicos
//devo pegar o trabalhador posicionado para fazer o filtro.
If Len(aInfoTrab) > 0
	
	For nI := 1 To Len(aEventosParm)
	
		nEventos	:= Len(aEventosParm[nI][1]) 
			
		If nEventos > 0 .And. aEventosParm[nI][2] .And. aEventosParm[nI][3] $ EVENTOS_MENSAIS[2] + EVENTOS_EVENTUAIS[2] 
			For nX := 1 To nEventos 

				lEvtMarcado	:= aEventosParm[nI][1][nX][12] 

				If lEvtMarcado

					cAliasLay := aEventosParm[nI][1][nX][1]  //Alias do Evento
					cLayout   := aEventosParm[nI][1][nX][2]  //Layout
					cCmpTrab  := aEventosParm[nI][1][nX][6]  //Campo relacionado ao Trabalhador 
					cTipoEvt  := aEventosParm[nI][1][nX][8]  //Tipo do Evento
					cCmpData  := aEventosParm[nI][1][nX][7]  //Campo que determina o periodo ou data do evento
					cRelacTrb := aEventosParm[nI][1][nX][11] //Define se o evento tem relação com o Trabalhador
					

					If cRelacTrb != "S" 

						For nY := 1 to len(aInfoTrab)
							
							cAliasQry := GetNextAlias()
							cQry += "SELECT COUNT(*) QTD FROM " + RetSqlName(cAliasLay) + " " + cAliasLay
							If cAliasLay = "S-2200"
								
								cQry += " LEFT JOIN " + RetSqlName("CUP") + " CUP ON C9V_FILIAL = CUP_FILIAL "
								cQry += " AND C9V_ID = CUP_ID "
								cQry += " AND C9V_VERSAO = CUP_VERSAO "
								cQry += " AND CUP.D_E_L_E_T_ <> '*' "
								cQry += TafMonPVinc(cIniEsoc,cVerSchema,cLayout,,,cTipoEvt)
							
							EndIf
							
							cQry += "	WHERE " + cCmpTrab + " = '" + aInfoTrab[nY, 2] + "'"
							cQry += "   AND " + cAliasLay + "_FILIAL = '" + aInfoTrab[nY, 1] + "'"
							cQry += "   AND " + cAliasLay + "_ATIVO = '1' "
		
							If cTipoEvt == EVENTOS_MENSAIS[2] .Or. cAliasLay $ "CMJ"  
								cQry += " AND ( "
								cQry += " (" + cAliasLay + "_INDAPU = '1' " 
								cQry += " AND " + cCmpData + " >= '" + AnoMes(paramDataInicial) + "'" 
								cQry += " AND " + cCmpData + " <= '" + AnoMes(paramDataFim) + "')"
								cQry += " OR (" + cAliasLay + "_INDAPU = '2' " 
								cQry += " AND " + cCmpData +  " BETWEEN '" + AllTrim(Str(Year(paramDataInicial))) + "' AND '" + AllTrim(Str(Year(paramDataFim))) + "')" 
								cQry += ")"		
							ElseIf cTipoEvt == EVENTOS_EVENTUAIS[2] .And. !Empty(AllTrim(cCmpData)) .And.  cAliasLay <> "CMJ" 
								cQry += " AND " + cCmpData + " >= '" + DtoS(paramDataInicial) + "'" 
								cQry += " AND " + cCmpData + " <= '" + DtoS(paramDataFim) + "'"
							EndIf
				
							If cAliasLay $ "C9V|C91"
								cQry  += " AND " + cAliasLay + "_NOMEVE = '" + StrTran(cLayout,"-","") + "'"
							EndIf

							If cAliasLay ==  "CM6"
								cQry += " AND ( "
								cQry += TafMonPAfast(cVerSchema)
								cQry += " ) " 							
							EndIf	

							If  cLayout = "S-2100"
								cQry += " AND '" + cIniEsoc + "' >= '" + DtoS(paramDataInicial) + "'" 
								cQry += " AND '" + cIniEsoc + "' <= '" + DtoS(paramDataFim) + "'"
							EndIf

							If cLayout == "S-2300" 
		        				cQry += TafMonPSVinc(cIniEsoc,cVerSchema,cLayout) 
							EndIf

							cQry += "   AND " + cAliasLay + ".D_E_L_E_T_ <> '*' "
												
							cQry := ChangeQuery(cQry)
									
							dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQry ), cAliasQry, .F., .T. )
							If (cAliasQry)->QTD >= 1
								aAdd(aEvtPTrab,{aInfoTrab[nY, 1], aInfoTrab[nY, 2], aEventosParm[nI][1][nX]})
							EndIf
							
							cQry := ''
							(cAliasQry)->(dbCloseArea())
						Next nY
					EndIf
				EndIf
			Next Nx
		EndIf
	Next nI

	For nX:= 1 to len( aEvtPTrab )
		oProcess:incRegua1( STR0191 + aEvtPTrab[nX, 3, 2] ) //"Validando Schema - Evento: "

		cTabela 	:= alltrim( aEvtPTrab[nX, 3, 1] )
		cLayout		:= aEvtPTrab[nX, 3, 2] 
		cFunction 	:= aEvtPTrab[nX, 3, 4] 
		cSchema		:= alltrim( aEvtPTrab[nX, 3, 5] ) + ".xsd" 
		cStatus1	:= strTran( strtran( cStatus , "'" , "" ) , "," , "|" )
		cArquivo	:= cStartPath + "Schema\Esocial\" + cSchema 
		cCmpTrab    := aEvtPTrab[nX, 3, 6]
/*
		//Verifica se Schema existe no diretório acima
		If !file( cArquivo )	
			cSchemasNotFound += '"' + cSchema + '" ' + CRLF
			lFindProblem := .T.	
		EndIf
*/		
		If !Empty( cFunction )
		
			( cTabela )->( dbGoTop() )
			
			while !( cTabela )->( eof() ) .and. ( cTabela )->&( cTabela + "_STATUS" ) $ cStatus1
										
				oProcess:incRegua2( STR0192 + ( cTabela )->&( cTabela + "_ID" ) ) //"Validando Schema - ID: "
			   	
				cTpEvento	:=	( cTabela )->&( cTabela + "_EVENTO" )
				cTpEvento	:=	iif( findFunction('TAFGetDTpEvento'), TAFGetDTpEvento( cTpEvento ) , cTpEvento )
								
				If ( cTabela )->&( cTabela + "_FILIAL") == aEvtPTrab[nX, 1] .and. ( cTabela )->&(cCmpTrab)  == aEvtPTrab[nX, 2]

					nRecNo	:=	( cTabela )->( Recno() )
					
					cFilAnt := ( cTabela )->&( cTabela + "_FILIAL" )
			   		cXml	:= &cFunction.( cTabela , , , .T. )
			   		cFilAnt := cFilBkp

					cAtivo	:=	( cTabela )->&( cTabela + "_ATIVO" )
					
					( cTabela )->( dbGoTo( nRecNo ) )						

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
/*		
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
*/
					aAdd(aSchema,{cLayout,StrTran(cLayout,'-',''),EncodeUTF8(cXml)})
					aRetSchem := TafVldSche(aSchema, @cError, @cWarning)

					If Empty(cError) .And. Empty(cWarning)
						For nY := 1 To Len(aRetSchem)
							If !aRetSchem[nY][4]
								cWarning := STR0195 //"Erro(s) na validação de Schema"

								If "/schema/" $ aRetSchem[nY][3] .And. !"/v"+cVerAtuS $ aRetSchem[nY][3]
									cError := STR0224 + CHR(10) + CHR(13) + aRetSchem[nY][3]	//"Verifique se o parâmetro 'MV_TAFVLES' está com a versão do layout correta e/ou se os arquivos de Schema não estão desatualizados no TSS."
								Else
									cError := aRetSchem[nY][3]
								EndIf
								lFindSchema := .T.
							EndIf
						Next
					Else
						lFindSchema := .T.
					EndIf

					TRB1->ERRO 		:= iif(lInformix,SubStr(cError,1,250),cError)
					TRB1->ATENCAO	:= iif(lInformix,SubStr(cWarning,1,250),cWarning)
					TRB1->( msUnlock() )
					
					cError		:= ""
					cWarning	:= ""
					aRetSchem	:= {}
					aSchema		:= {}
				EndIf
		
				( cTabela )->( dbSkip() )
			
			enddo
		EndIf
	Next nX
Else

	for nX:= 1 to len( aEvtSel )
	
		oProcess:incRegua1( STR0191 + aEvtSel[ nX , 4 ] ) //"Validando Schema - Evento: "
		
		cTabela 	:= alltrim( aEvtSel[ nX , 3 ] )
		cLayout		:= aEvtSel[ nX , 4 ]
		cFunction 	:= aEvtSel[ nX , 8 ] 
		cSchema		:= alltrim( aEvtSel[ nX , 9 ] ) + ".xsd" 
		cStatus1	:= strTran( strtran( cStatus , "'" , "" ) , "," , "|" )
		cArquivo	:= cStartPath + "Schema\Esocial\" + cSchema 
		
		//Verifica se Schema existe no diretório acima
/*
		If !file( cArquivo )	
			cSchemasNotFound += '"' + cSchema + '" ' + CRLF
			lFindProblem := .T.	
		EndIf
*/		
		( cTabela )->( dbGoTop() )
		
		while !( cTabela )->( eof() ) .and. ( cTabela )->&( cTabela + "_STATUS" ) $ cStatus1
						
			If !empty( aEvtSel[ nX , 8 ] )
			
				oProcess:incRegua2( STR0192 + ( cTabela )->&( cTabela + "_ID" ) ) //"Validando Schema - ID: "
			   	
			   	nRecNo	:=	( cTabela )->( Recno() )						   	

				cFilAnt := ( cTabela )->&( cTabela + "_FILIAL" )
			   	cXml	:= &cFunction.( cTabela , , , .T. )
			   	cFilAnt := cFilBkp

				cAtivo	:=	( cTabela )->&( cTabela + "_ATIVO" )
				
				( cTabela )->( dbGoTo( nRecNo ) )
				
				cTpEvento	:=	( cTabela )->&( cTabela + "_EVENTO" )
				cTpEvento	:=	iif( findFunction('TAFGetDTpEvento'), TAFGetDTpEvento( cTpEvento ) , cTpEvento )
				
				If Len(aIdsSel) == 1 //Validação apenas para um trabalhador
					
					If ( cTabela )->&( cTabela + "_FILIAL") == aIdsSel[1][1] .and. ( cTabela )->&( aEvtSel[ nX , 11 ] )  == aIdsSel[1][2][1]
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
/*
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
*/
						aAdd(aSchema,{cLayout,StrTran(cLayout,'-',''),EncodeUTF8(cXml)})
						aRetSchem := TafVldSche(aSchema, @cError, @cWarning)
	
						If Empty(cError) .And. Empty(cWarning)
							For nY := 1 To Len(aRetSchem)
								If !aRetSchem[nY][4]
									cWarning := STR0195 //"Erro(s) na validação de Schema"

									If "/schema/" $ aRetSchem[nY][3] .And. !"/v"+cVerAtuS $ aRetSchem[nY][3]
										cError := STR0224 + CHR(10) + CHR(13) + aRetSchem[nY][3]	//"Verifique se o parâmetro 'MV_TAFVLES' está com a versão do layout correta e/ou se os arquivos de Schema não estão desatualizados no TSS."
									Else
										cError := aRetSchem[nY][3]
									EndIf
									lFindSchema := .T.
								EndIf
							Next
						Else
							lFindSchema := .T.
						EndIf

						TRB1->ERRO 		:= iif(lInformix,SubStr(cError,1,250),cError)
						TRB1->ATENCAO	:= iif(lInformix,SubStr(cWarning,1,250),cWarning)
						TRB1->( msUnlock() )

						cError		:= ""
						cWarning	:= ""
						aRetSchem	:= {}
						aSchema		:= {}
					EndIf
				Else
				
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
/*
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
*/
					aAdd(aSchema,{cLayout,StrTran(cLayout,'-',''),EncodeUTF8(cXml)})
					aRetSchem := TafVldSche(aSchema, @cError, @cWarning)

					If Empty(cError) .And. Empty(cWarning)
						For nY := 1 To Len(aRetSchem)
							If !aRetSchem[nY][4]
								cWarning := STR0195 //"Erro(s) na validação de Schema"

								If "/schema/" $ aRetSchem[nY][3] .And. !"/v"+cVerAtuS $ aRetSchem[nY][3]
									cError := STR0224 + CHR(10) + CHR(13) + aRetSchem[nY][3]	//"Verifique se o parâmetro 'MV_TAFVLES' está com a versão do layout correta e/ou se os arquivos de Schema não estão desatualizados no TSS."
								Else
									cError := aRetSchem[nY][3]
								EndIf
								lFindSchema := .T.
							EndIf
						Next
					Else
						lFindSchema := .T.
					EndIf

					TRB1->ERRO 		:= iif(lInformix,SubStr(cError,1,250),cError)
					TRB1->ATENCAO	:= iif(lInformix,SubStr(cWarning,1,250),cWarning)
					TRB1->( msUnlock() )
					
					cError		:= ""
					cWarning	:= ""
					aRetSchem	:= {}
					aSchema		:= {}
					
				EndIf
			endif
			
			( cTabela )->( dbSkip() )
		
		enddo
	next
EndIf

return

//--------------------------------------------------------------------
/*/{Protheus.doc} TafVldSche

Valida Schema do XML comunicando com o TSS

@aParam	[1] -> Código do evento
 		[2] -> ID do Evento
 		[3] -> XML

@Return cQryParam -> String com as filiais para uso na query

@Author	Leonardo Kichitaro/Helena Leal
@Since	13/12/2017

@Version 1.0
/*/
//---------------------------------------------------------------------
Function TafVldSche(aSchema, cError, cWarning)

local	oSocial 	as	object
local	cUrl		as	char
local	cCheckURL	as	char
local	cIdEnt		as	char
local	nX			as	numeric
local	aRet		as	array

default	aSchema		:= {}
default	cError		:= ""
default	cWarning	:= ""

oSocial 	:= Nil

cUrl		:= GetMv("MV_TAFSURL")  
cIdEnt		:= TAFRIdEnt()
cCheckURL	:= ""

nX			:= 0

aRet		:= {}

If Empty(AllTrim(cUrl))
	cError		:= STR0225 //"Erro de comunicação." 
	cWarning	:= STR0226 //"O parâmetro 'MV_TAFSURL' não está preenchido." 
Else
	If !("TSSWSSOCIAL.APW" $ Upper(cUrl)) 
		cCheckURL := cUrl
		cUrl += "/TSSWSSOCIAL.apw"
	Else
		cCheckURL := Substr(cUrl,1,Rat("/",cUrl)-1)
	EndIf
	
	oSocial 	   						:= WSTSSWSSOCIAL():New()
 	oSocial:_Url 						:= cUrl
	oSocial:oWSENTXSDDADOS:cUSERTOKEN 	:= "TOTVS"
	oSocial:oWSENTXSDDADOS:cID_ENT    	:= cIdEnt

	oSocial:oWSENTXSDDADOS:oWSENTXSDDOCS				:= WsClassNew("TSSWSSOCIAL_ARRAYOFENTXSDDOC")   
	oSocial:oWSENTXSDDADOS:oWSENTXSDDOCS:OWSENTXSDDOC 	:= {}

	For nX := 1 To Len(aSchema)
    	aAdd(oSocial:oWSENTXSDDADOS:oWSENTXSDDOCS:OWSENTXSDDOC,WsClassNew("TSSWSSOCIAL_ENTXSDDOC"))
		Atail(oSocial:oWSENTXSDDADOS:oWSENTXSDDOCS:OWSENTXSDDOC):CCODIGO	:= aSchema[nX][1]
		Atail(oSocial:oWSENTXSDDADOS:oWSENTXSDDOCS:OWSENTXSDDOC):CID		:= aSchema[nX][2]
		Atail(oSocial:oWSENTXSDDADOS:oWSENTXSDDOCS:OWSENTXSDDOC):CXML		:= aSchema[nX][3]
	Next nX   

	lRetWS := oSocial:ValidarDocumentos()

	If ValType(lRetWS) == "L"     
		If ValType(oSocial:oWSVALIDARDOCUMENTOSRESULT:oWSSAIDAXSDDOCS) <> "U"
			For nX := 1 To Len(oSocial:oWSVALIDARDOCUMENTOSRESULT:oWSSAIDAXSDDOCS:oWSSAIDAXSDDOC)
				aAdd(aRet,{	AllTrim(oSocial:oWSVALIDARDOCUMENTOSRESULT:oWSSAIDAXSDDOCS:oWSSAIDAXSDDOC[nX]:CID),;
							AllTrim(oSocial:oWSVALIDARDOCUMENTOSRESULT:oWSSAIDAXSDDOCS:oWSSAIDAXSDDOC[nX]:CCODIGO),;
							AllTrim(oSocial:oWSVALIDARDOCUMENTOSRESULT:oWSSAIDAXSDDOCS:oWSSAIDAXSDDOC[nX]:CMENSAGEM),;
							oSocial:oWSVALIDARDOCUMENTOSRESULT:oWSSAIDAXSDDOCS:oWSSAIDAXSDDOC[nX]:LSUCESSO})
			Next nX
		Else
			cError		:= STR0227 //"Erro no retorno do WS." 
			cWarning	:= STR0228 //"Tipo de dado indefinido no retorno do WS." 
		EndIf
	Else
		cError		:= STR0227 //"Erro no retorno do WS."
		cWarning	:= STR0229 //"Retorno do WS não é do Tipo Lógico." 
	EndIf
EndIf

Return aRet

//--------------------------------------------------------------------
/*/{Protheus.doc} TafMonPFil

Retorna as filias selecionadas na tela e filtro

@Param	cAliasTab -> Alias do evento 
@Return cQryParam -> String com as filiais para uso na query

@Author	Evandro dos Santos Oliveira
@Since	27/06/2017

@Version 1.0
/*/
//---------------------------------------------------------------------
Function TafMonPFil(cAliasTab)

	Local nY as numeric
	Local cQryParam as char
	Local lVirgula	as boolean

	cQryParam := ""
	
	lVirgula := .F.

  	For nY := 1 To Len(paramFiliais)
  		
  		If paramFiliais[nY][1]
  		
  			Iif( lVirgula, cQryParam += ",", )
  		
	  		if cAliasTab == 'C1E'
				cQryParam += "'" + paramFiliais[nY][2] + "'"
			else	
				cQryParam += "'" + xFilial(cAliasTab,paramFiliais[nY][2]) + "'"
			endif
			
			lVirgula := .T.
					
  		EndIf
	  	
  	Next

Return  cQryParam

//--------------------------------------------------------------------
/*/{Protheus.doc} TafMonPVinc

Condição SQL para Filtro do Evento do Trabalhador COM Vinculo 
(S-2200)

@Param cIniEsoc -> Data de Inicio do e-Social
@param cVerSchema -> Versão do Layout e-Social
@param cLayout -> Nome do Layout
@param cDataIni -> Data Inicial do Filtro
@param cDataIni -> Data Final do Filtro
@param cTipoEvt -> Tipo do Evento (C-Carga,I-Inicial etc..)

@return cQry -> trecho de query para filtro do evento.

@Author	Evandro dos Santos Oliveira
@Since	03/10/2017

@Version 1.0
/*/
//---------------------------------------------------------------------
Function TafMonPVinc(cIniEsoc,cVerSchema,cLayout,cDataIni,cDataFim,cTipoEvt) 

	Local cQry as character 

	Default cDataIni := DtoS(paramDataInicial)
	Default cDataFim := DtoS(paramDataFim)
	Default cTipoEvt := ""

	cQry := ""

	cQry += " AND ( "

	cQry += " (C9V_CADINI = '2' " 
	cQry += " AND CUP_DTADMI >= '" + cDataIni + "'" 
	cQry += " AND CUP_DTADMI <= '" + cDataFim + "')"

	cQry += " OR "

	cQry += " (C9V_CADINI = '1' " 
	cQry += " AND '" + cIniEsoc + "' >= '" + cDataIni + "'" 
	cQry += " AND '" + cIniEsoc + "' <= '" + cDataFim + "')"

	cQry += " ) "

Return cQry

//--------------------------------------------------------------------
/*/{Protheus.doc} TafMonPSVinc

Condição SQL para Filtro do Evento do Trabalhador SEM Vinculo 
(S-2300)

@Param cIniEsoc -> Data de Inicio do e-Social
@param cVerSchema -> Versão do Layout e-Social
@param cLayout -> Nome do Layout
@param cDataIni -> Data Inicial do Filtro
@param cDataIni -> Data Final do Filtro
@param cTipoEvt -> Tipo do Evento (C-Carga,I-Inicial etc..)

@return cQry -> trecho de query para filtro do evento.

@Author	Evandro dos Santos Oliveira
@Since	03/10/2017

@Version 1.0
/*/
//---------------------------------------------------------------------
Function TafMonPSVinc(cIniEsoc,cVerSchema,cLayout,cDataIni,cDataFim,cTipoEvt)

	Local cQry as character 

	Default cDataIni := DtoS(paramDataInicial)
	Default cDataFim := DtoS(paramDataFim)
	Default cTipoEvt := ""

	cQry := " AND ("

	cQry += " (C9V_CADINI = '2' "
	cQry += " AND C9V_DTINIV >= '" + cDataIni + "'" 
	cQry += " AND C9V_DTINIV <= '" + cDataFim + "')"

	cQry += " OR "

	cQry += " (C9V_CADINI = '1' " 
	cQry += " AND '" + cIniEsoc + "' >= '" + cDataIni + "'" 
	cQry += " AND '" + cIniEsoc + "' <= '" + cDataFim + "')"

	cQry += " ) "

Return cQry 


//--------------------------------------------------------------------
/*/{Protheus.doc} TafMonPAfast

Condição SQL para Filtro do Evento de Afastamento Temporário

@param cVerSchema -> Versão do Layout e-Social
@return cQry -> trecho de query para filtro do evento.

@Author	Evandro dos Santos Oliveira
@Since	03/10/2017

@Version 1.0
/*/
//---------------------------------------------------------------------
Function TafMonPAfast(cVerSchema,cDataIni,cDataFim)

	Local cQry as character

	Default cDataIni := DtoS(paramDataInicial)
	Default cDataFim := DtoS(paramDataFim)

	cQry := ""
	cQry += " CM6_DTAFAS >= '"  + cDataIni + "'" 
	cQry += " AND CM6_DTAFAS <= '"  + cDataFim + "'" 

	cQry += " OR CM6_DTFAFA >= '"  + cDataIni + "'" 
	cQry += " AND CM6_DTFAFA <= '"  + cDataFim + "'" 

Return cQry

//--------------------------------------------------------------------
/*/{Protheus.doc} TafLimpEmp

Função utilizada para limpeza do empregador da base de dados do governo e gravação de erros na tabela T0X.  

@Author	anieli.rodrigues
@Since	26/12/2017

@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function TafLimpEmp()

	Local aRetEvts as array

	aRetEvts := TafTrmLimp()
	
	If Len(aRetEvts) > 0 
		TAFMErrT0X(aRetEvts)
	EndIf 

Return Nil
//--------------------------------------------------------------------
/*/{Protheus.doc} TafVldNProc

Função chamada para validar registros não processados

@Author	Vitor.siqueira
@Since	26/12/2017

@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function TafVldNProc()

Local nI			as numeric
Local cOrigFilAnt   as char
Local aFiliais		as array

nI		    := 1
cOrigFilAnt := cFilAnt
aFiliais    := xFunTelaFil(.T., Nil, Nil, Nil, Nil, .F.,,.T.)

For nI := 1 to Len(aFiliais)

	If aFiliais[nI][1]
		cFilAnt := aFiliais[nI][2] 
		TAFAINTEG(,3,,,,,"3")
	EndIf
	
Next nI

cFilAnt := cOrigFilAnt

Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} TafSeekT0X

Verificar se existe inconsistência na tabela T0X para o usuário logado

@param cIdUnic - Chave do registro no TSS e no monitor de detalhamento


@Author	Evandro dos Santos Oliveira
@Since	14/01/2018

@Version 1.0
/*/
//---------------------------------------------------------------------
Function TafSeekT0X(cIdUnic)

	Local lSeek := .F. 

	Default cIdUnic := ""

	If T0X->(MsSeek(xFilial("T0X")+cIdUnic))
		//Tem que fazer a operação abaixo até ser incluido o usuário no indice utilizado
		//Não foi incluido por que os pacotes estavam fechados.
		While T0X->(!Eof()) .And. AllTrim(T0X->T0X_IDCHVE) == AllTrim(cIdUnic) 
			If AllTrim(T0X->T0X_USER) == AllTrim(cUserName) .Or. AllTrim(T0X->T0X_USER) == "__Schedule"
				lSeek := .T.
				Exit
			EndIf
			T0X->(dbSkip())
		EndDo
	EndIf

Return lSeek

//---------------------------------------------------------------------
/*/{Protheus.doc} TafMSelFilias

Retorna as informações da Filial

@Author		Evandro dos Santos Oliveira
@Since		01/03/2018
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function TafMSelFilias()

	Local aFiliais  := {}
	Local aParamFil := {}


	aParamFil	:= Array(6)

	aParamFil[1] := .T.
	aParamFil[2] := AllTrim(SM0->M0_CODFIL) 
	aParamFil[3] := AllTrim(SM0->M0_FILIAL)
	aParamFil[4] := AllTrim(SM0->M0_CGC)
	aParamFil[5] := AllTrim(SM0->M0_INSC)
	aParamFil[6] := ""

	aAdd(aFiliais,aParamFil)

Return aFiliais

Function TafMEraseTrab(cArqTabls,lTempTable,cAlias,lDestroy,cIdArq)

	Local cErroSQL := ""
	Local nX := 0

	Default lDestroy := .F.
	Default lTempTable := .F. 

	If lTempTable
		If !TafDelTempTable(cArqTabls:GetRealName(),@cErroSQL)
			MsgInfo (cErroSQL,"Exclusão Tabela Temporária") 
		EndIf 
	Else

		If lDestroy 
			If Select( ( cAlias ) ) > 0
				(cAlias)->( DBCloseArea() )
			EndIf

			FErase(cAlias + GetDBExtension())
			
			If cIdArq == 'cArqTrb'
				For nX := 1 to 5 //01/08/2017 - Quantidade de índices do Browse de Trabalhador - Alterar o contador quando a quantidade de índice sofrer alteração
					FErase( &( "cArqTrb" + AllTrim( Str( nX ) ) ) + OrdBagExt() )
				Next nX
			Else
				FErase(cAlias + OrdBagExt())
			EndIf

		Else
			dbSelectArea(cAlias)
			ZAP
		EndIf 
	EndIf 

Return Nil 

