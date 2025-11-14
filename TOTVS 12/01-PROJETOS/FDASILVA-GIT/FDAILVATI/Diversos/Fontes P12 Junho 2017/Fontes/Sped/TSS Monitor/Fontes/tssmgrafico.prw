#INCLUDE "TSSMGRAFICO.CH"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH" 
#INCLUDE "FILEIO.CH" 
   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TSSMGRAFICOºAutor  ³Gustavo G. Rueda    º Data ³  02/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de apresentacao grafica das estatisticas do TSS, mais º±±
±±º          ³ especificamente o tempo gasto de cada aplicacao na comuni-  º±±
±±º          ³ cacao da NF-e.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FWSMALLAPPLICATION                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TSSMGrafico(oPanel,oApp,cURL,cIdEnt,nTSSMTimer,dDtBase)

Local 	oFWChart01,oFWChart02,oFWChart03,oFWChart04,oFWChart05,oFWLayer,oDlg,oTimer,oPnButtom

Local	bTimer		:=	{||}
Local	bRefrWin	:=	{||}

Local	aLotes		:=	{{"","","","","","","","",""}}
Local	aTempMedio	:=	{}
Local	aQtdNFe		:=	{}
Local	aTmpMed2dd	:=	{}
Local	aTmpMed1dd	:=	{}
Local	aTmpMedHoj	:=	{}
Local	aTmpGasto	:=	{{},{},{}}

Local	nX			:=	0

Local	cDtIniLt	:=	"  /  /  "



bTimer	:=	{||aLotes:=ProcLotes(cIdEnt,cURL,@aTempMedio,@aQtdNFe,@aTmpGasto,@cDtIniLt),;
	TSSMF3Med(cIdEnt,cURL,@aTmpMed2dd,@aTmpMed1dd,@aTmpMedHoj,dDtBase),;	
	AtuGraficos(@oFWChart01,{{STR0001,aQtdNFe}},1),oFWChart01:refresh(),;	//"Quantidade de NF-e(s)"."Tempo médio de comunicação"
	AtuGraficos(@oFWChart06,{{STR0002,aTempMedio}},1),oFWChart06:refresh(),;
	AtuGraficos(@oFWChart02,{{STR0004,aTmpGasto[1]},{STR0005,aTmpGasto[2]},{STR0006,aTmpGasto[3]}},1),oFWChart02:refresh(),;	//"Tempo Médio Gasto pelo Cliente"."Tempo Médio Gasto pelo TSS"."Tempo Médio Gasto pela SEFAZ"
	AtuGraficos(@oFWChart03,aTmpMed2dd),oFWChart03:refresh(),;
	AtuGraficos(@oFWChart04,aTmpMed1dd),oFWChart04:refresh(),;
	AtuGraficos(@oFWChart05,aTmpMedHoj),oFWChart05:refresh()}

bRefrLn1	:=	{||aLotes:=ProcLotes(cIdEnt,cURL,@aTempMedio,@aQtdNFe,@aTmpGasto,@cDtIniLt),;
	TSSMF3Med(cIdEnt,cURL,@aTmpMed2dd,@aTmpMed1dd,@aTmpMedHoj,dDtBase),;
	AtuGraficos(@oFWChart01,{{STR0001,aQtdNFe},{STR0002,aTempMedio}},1),oFWChart01:refresh(),;	//"Quantidade de NF-e(s)"."Tempo médio de comunicação"
	AtuGraficos(@oFWChart02,{{STR0004,aTmpGasto[1]},{STR0005,aTmpGasto[2]},{STR0006,aTmpGasto[3]}},1),oFWChart02:refresh()}	//"Tempo Médio Gasto pelo Cliente"."Tempo Médio Gasto pelo TSS"."Tempo Médio Gasto pela SEFAZ"	
	
bRefrLn2	:=	{||TSSMF3Med(cIdEnt,cURL,@aTmpMed2dd,@aTmpMed1dd,@aTmpMedHoj,dDtBase),;
	AtuGraficos(@oFWChart03,aTmpMed2dd),oFWChart03:refresh(),;
	AtuGraficos(@oFWChart04,aTmpMed1dd),oFWChart04:refresh(),;
	AtuGraficos(@oFWChart05,aTmpMedHoj),oFWChart05:refresh()}

aLotes		:=	ProcLotes(cIdEnt,cURL,@aTempMedio,@aQtdNFe,@aTmpGasto,@cDtIniLt)

                                                  
TSSMF3Med(cIdEnt,cURL,@aTmpMed2dd,@aTmpMed1dd,@aTmpMedHoj,dDtBase)                                              


DEFINE DIALOG oDlg TITLE "" FROM 100,002 TO oApp:oMainWnd:nClientHeight-30,oApp:oMainWnd:nClientWidth-10 PIXEL STYLE nOr(WS_VISIBLE,WS_POPUP)

DEFINE TIMER oTimer INTERVAL nTSSMTimer ACTION MsgRun(STR0009,STR0008,bTimer) OF oDlg	//"Atualizando gráfico..."."Aguarde..."

oFWLayer := FWLayer():New()
oFWLayer:init( oDlg, .T. )


//Faz a divisao da tela em parte "Superior" e "Inferior" na proporção de 50%
oFWLayer:addLine("Superior",25)
oFWLayer:setLinSplit("Superior",CONTROL_ALIGN_TOP,bTimer)

//Primeira linha "WIN01" insiro duas colunas

//1. coluna da primeira linha da parte superior
oFWLayer:addCollumn("Col01",50,,"Superior")
oFWLayer:addWindow("Col01","Win01",STR0003,100,,,bRefrLn1,"Superior")
oFWChart01 := FWChartFactory():New()
oFWChart01 := oFWChart01:getInstance(LINECHART)
oFWChart01:init( oFWLayer:getWinPanel("Col01","Win01","Superior"))
oFWChart01:setLegend(CONTROL_ALIGN_RIGHT)
AtuGraficos(@oFWChart01,{{STR0001,aQtdNFe}},1)

//2. coluna da primeira linha da parte superior
oFWLayer:addCollumn("Col02",50,,"Superior")
oFWLayer:addWindow("Col02","Win01",STR0026,100,,,bRefrLn1,"Superior")
oFWChart06 := FWChartFactory():New()
oFWChart06 := oFWChart06:getInstance(LINECHART)
oFWChart06:init( oFWLayer:getWinPanel("Col02","Win01","Superior"))
oFWChart06:setLegend(CONTROL_ALIGN_RIGHT)
AtuGraficos(@oFWChart06,{{STR0002,aTempMedio}},1)


oFWLayer:addLine("Central",25)
oFWLayer:setLinSplit("Central",CONTROL_ALIGN_TOP,bTimer)


oFWLayer:addCollumn("Col01",100,,"Central")
oFWLayer:addWindow("Col01","Win01",STR0007,100,,,bRefrLn1,"Central")  		//"Evolucao diaria: Tempo médio de comunicação dos terminais envolvidos"
oFWChart02 := FWChartFactory():New()
oFWChart02 := oFWChart02:getInstance(LINECHART)
oFWChart02:init(oFWLayer:getWinPanel("Col01","Win01","Central"))
oFWChart02:setLegend(CONTROL_ALIGN_RIGHT)
AtuGraficos(@oFWChart02,{{STR0004,aTmpGasto[1]},{STR0005,aTmpGasto[2]},{STR0006,aTmpGasto[3]}},1)	//"Tempo Médio Gasto pelo Cliente"."Tempo Médio Gasto pelo TSS"."Tempo Médio Gasto pela SEFAZ"








//RODAPE
oFWLayer:addLine("Inferior",40)
oFWLayer:setLinSplit("Inferior",CONTROL_ALIGN_TOP,bTimer)

//Primeira coluna - Media das transmissoes de dois dias para tras
oFWLayer:addCollumn("Col01",33.3,,"Inferior")
oFWLayer:addWindow("Col01","Win01",STR0011+DToC(Date()-2),100,.F.,,bRefrLn2,"Inferior")	//"Média de transmissões até o dia "
oFWLayer:setColSplit("Col01",CONTROL_ALIGN_LEFT,"Inferior",bRefrLn2)
oFWChart03 := FWChartFactory():New()
oFWChart03 := oFWChart03:getInstance(BARCHART)
oFWChart03:init( oFWLayer:getWinPanel("Col01","Win01","Inferior"))
oFWChart03:setTitle(STR0012+DToC(Date()-2),CONTROL_ALIGN_LEFT)	//"Transmissões até o dia "
oFWChart03:setLegend(CONTROL_ALIGN_RIGHT)
AtuGraficos(@oFWChart03,aTmpMed2dd)

//Segunda coluna - Media das transmissoes de um dia para tras
oFWLayer:addCollumn("Col02",33.3,,"Inferior")
oFWLayer:addWindow("Col02","Win01",STR0013+DToC(Date()-1),100,.F.,,bRefrLn2,"Inferior")	//"Média de transmissões do dia "
oFWLayer:setColSplit("Col02",CONTROL_ALIGN_LEFT,"Inferior",bRefrLn2)
oFWChart04 := FWChartFactory():New()
oFWChart04 := oFWChart04:getInstance(BARCHART)
oFWChart04:init( oFWLayer:getWinPanel("Col02","Win01","Inferior"))
oFWChart04:setTitle(STR0014+DToC(Date()-1),CONTROL_ALIGN_LEFT)	//"Transmissões do dia "
oFWChart04:setLegend(CONTROL_ALIGN_RIGHT)
AtuGraficos(@oFWChart04,aTmpMed1dd)

//Terceira coluna - Media das transmissoes do dia atual
oFWLayer:addCollumn("Col03",33.3,,"Inferior")
oFWLayer:addWindow("Col03","Win01",STR0015+DToC(Date()),100,.F.,,bRefrLn2,"Inferior")	//"Média de transmissões de hoje, dia "
oFWLayer:setColSplit("Col03",CONTROL_ALIGN_LEFT,"Inferior",bRefrLn2)
oFWChart05 := FWChartFactory():New()
oFWChart05 := oFWChart05:getInstance(BARCHART)
oFWChart05:init( oFWLayer:getWinPanel("Col03","Win01","Inferior"))
oFWChart05:setTitle(STR0016+DToC(Date()),CONTROL_ALIGN_LEFT)	//"Transmissões de hoje, dia "
oFWChart05:setLegend(CONTROL_ALIGN_RIGHT)
AtuGraficos(@oFWChart05,aTmpMedHoj)

ACTIVATE DIALOG oDlg ON INIT oTimer:Activate() VALID oTimer:DeActivate()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuGraficosºAutor  ³Gustavo G. Rueda    º Data ³  02/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de geracao do array com as informacoes a serem apre-  º±±
±±º          ³ sentadas tanto no grafico de linha quanto no grafico de     º±±
±±º          ³ barra.                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FWSMALLAPPLICATION                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuGraficos(oObj,aValores,nOpc)
Local	nX		:=	0
Local	nY		:=	0
Local	nNumIni	:=	2

Default	nOpc	:=	0

nNumIni			:=	Iif(nOpc==0,2,1)
oObj:ASERIES	:=	{}

If nOpc==1
	aValores	:=	{aValores}
	For nX := 1 To Len(aValores[1])
		For nY := 1 To Len(aValores[1,nX,2])
			aValores[1,nX,2,nY,1]	:=	CToD(aValores[1,nX,2,nY,1])
		Next nY	
	Next nX
EndIf

For nX := nNumIni To Len(aValores[1])
	oObj:addSerie(aValores[1,nX,1],aValores[1,nX,2])
Next nX

oObj:build()
oObj:Refresh()
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcLotes  ºAutor  ³Gustavo G. Rueda    º Data ³  08/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para alimentacao dos arrays base para geracao dos gra-º±±
±±º          ³ ficos de estatiscas.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FWSMALLAPPLICATION                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function ProcLotes(cIdEnt,cURL,aTempMedio,aQtdNFe,aTmpGasto,cDtIniLt)
Local	aLotesTot	:=	{}
Local	aLotes		:=	{{"","","","","","","","",""}}
Local	nX			:=	0
Local	cVar1		:=	""
Local	cVar2		:=	""
Local	cVar3		:=	""
Local	nVarAnt		:=	0
Local	dData		:=	CToD("")
Local	nData		:=	0
Local	nSegGasto	:=	0
Local	nMedGasta	:=	0
Local	nPos		:=	0
Local	nTmpMedio	:=	0

If TSSMFunLtRet(cIdEnt,cURL,@aLotesTot)
	If Len(aLotesTot)>0
		aSort(aLotesTot,,,{|x,y| x[2]<y[2]})
		aLotes		:=	{}
		aTempMedio	:=	{}
		aQtdNFe		:=	{}
		aTmpGasto	:=	{{},{},{}}
		For nX := 1 To Len(aLotesTot)
			
			nSegGasto	:=	(aLotesTot[nX,24]+aLotesTot[nX,25]+aLotesTot[nX,26])/aLotesTot[nX,23]
			nMedGasta	:=	Round(nSegGasto+nVarAnt,0)
			
			aAdd(aLotes,{aLotesTot[nX,2],aLotesTot[nX,12],aLotesTot[nX,9],aLotesTot[nX,20],aLotesTot[nX,21],aLotesTot[nX,7],aLotesTot[nX,23],TSSMFConvSeg(Space(8),,,nSegGasto),TSSMFConvSeg(Space(8),,,nMedGasta)})
			nVarAnt	:=	nMedGasta
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Alimentacao dos arrays abaixo aTempoMedio e aQtdNFe abaixo para montar o grafico de QTD NFe(s) por Tempo medio de transmissao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTmpMedio	:=	Round(TSSMF_SxM(nSegGasto),0)
			If (nPos:=aScan(aTempMedio,{|aX|aX[1]==aLotesTot[nX,12]}))>0
				aTempMedio[nPos,2]	+=	nTmpMedio
			Else
				aAdd(aTempMedio,{aLotesTot[nX,12],nTmpMedio})
			EndIf
			
			If (nPos:=aScan(aQtdNFe,{|aX|aX[1]==aLotesTot[nX,12]}))>0
				aQtdNFe[nPos,2]	+=	aLotesTot[nX,23]
			Else
				aAdd(aQtdNFe,{aLotesTot[nX,12],aLotesTot[nX,23]})
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Array aTmpGasto contem as informacoes para o grafico de tempo do Cliente, do TSS e da SEFAZ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nPos:=aScan(aTmpGasto[1],{|aX|aX[1]==aLotesTot[nX,12]}))>0
				aTmpGasto[1,nPos,2]	+=	Round(TSSMF_SxM(aLotesTot[nX,24]/aLotesTot[nX,23]),0)
			Else
				aAdd(aTmpGasto[1],{aLotesTot[nX,12],Round(TSSMF_SxM(aLotesTot[nX,24]/aLotesTot[nX,23]),0)})
			EndIf
			
			If (nPos:=aScan(aTmpGasto[2],{|aX|aX[1]==aLotesTot[nX,12]}))>0
				aTmpGasto[2,nPos,2]	+=	Round(TSSMF_SxM(aLotesTot[nX,25]/aLotesTot[nX,23]),0)
			Else
				aAdd(aTmpGasto[2],{aLotesTot[nX,12],Round(TSSMF_SxM(aLotesTot[nX,25]/aLotesTot[nX,23]),0)})
			EndIf
			
			If (nPos:=aScan(aTmpGasto[3],{|aX|aX[1]==aLotesTot[nX,12]}))>0
				aTmpGasto[3,nPos,2]	+=	Round(TSSMF_SxM(aLotesTot[nX,26]/aLotesTot[nX,23]),0)
			Else
				aAdd(aTmpGasto[3],{aLotesTot[nX,12],Round(TSSMF_SxM(aLotesTot[nX,26]/aLotesTot[nX,23]),0)})
			EndIf			
			
		Next nX
		aSort(aLotes,,,{|x,y| x[1]>y[1]})
		aSort(aTempMedio,,,{|x,y| x[1]<y[1]})
		aSort(aQtdNFe,,,{|x,y| x[1]<y[1]})
		aSort(aTmpGasto[1],,,{|x,y| x[1]<y[1]})
		aSort(aTmpGasto[2],,,{|x,y| x[1]<y[1]})
		aSort(aTmpGasto[3],,,{|x,y| x[1]<y[1]})
		
		cDtIniLt	:=	aLotes[Len(aLotes),2]
	EndIf
EndIf
Return aLotes