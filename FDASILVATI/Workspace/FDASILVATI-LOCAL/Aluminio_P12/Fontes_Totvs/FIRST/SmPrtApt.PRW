#Include "Protheus.ch"
#Include "SmPrtApt.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SmPrtApt  ºAutor  ³Rafael Almeida      º Data ³  18/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                       
±±ºDesc.     ³Imprime os apontamentos da Ordem de Serviço                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SmPrtApt()                 
Local aAreaOld		:= GetArea()
Local cNomPerg		:= "SMPRTAPT"+AllTrim(xFilial())  
Local cOSIni		:= CriaVar("AB9","AB9_NUMOS")
Local cOSFin		:= CriaVar("AB9","AB9_NUMOS")
Local dAptIni		:= StoD("")
Local dAptFin		:= StoD("")
Local cTecIni		:= Space(Len(cUsuario()))
Local cTecFin		:= Space(Len(cUsuario()))
Local aParam       := {}

Private oPrtApt	
Private nLinha		:= 100    
Private nUltLin	:= 0 
Private nRadio		:= 1
Private nRadio1	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega valores default para a tela de parametros             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aParam,{1,"O.S. De:"			,cOSIni,"@!"	,,"",,60,.F.})
aadd(aParam,{1,"O.S. Até:"			,cOSFin,"@!"	,,"",,60,.T.})
aadd(aParam,{1,"Apontamento De:"	,dAptIni,""		,,"",,60,.T.})
aadd(aParam,{1,"Apontamento Até:"	,dAptFin,""		,,"",,60,.T.})
aadd(aParam,{1,"Técnico De:"		,cTecIni,""		,,"",,60,.F.})
aadd(aParam,{1,"Técnico Até:"		,cTecFin,""		,,"",,60,.T.})
aadd(aParam,{3,"Por(O.S./Técnico)"	,nRadio	,{"O.S.","Técnico"},40,,.T.})
aadd(aParam,{3,"Laudo:"				,nRadio1,{"Sim","Não"},40,,.T.})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tela de parametros                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ParamBox(aParam,"Apontamentos de Ordem de Serviço",,,,,,,,cNomPerg,.T.,.T.)
	Return Nil
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva os parametros.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ParamSave(cNomPerg,aParam,"1")

aParam[01][03] := ParamLoad(cNomPerg,aParam,1,aParam[01][03]) 
aParam[02][03] := ParamLoad(cNomPerg,aParam,2,aParam[02][03])
aParam[03][03] := ParamLoad(cNomPerg,aParam,3,aParam[03][03])
aParam[04][03] := ParamLoad(cNomPerg,aParam,4,aParam[04][03])
aParam[05][03] := ParamLoad(cNomPerg,aParam,5,aParam[05][03])
aParam[06][03] := ParamLoad(cNomPerg,aParam,6,aParam[06][03])
aParam[07][03] := ParamLoad(cNomPerg,aParam,7,aParam[07][03])
aParam[08][03] := ParamLoad(cNomPerg,aParam,8,aParam[08][03])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transfere os valores escolhidos nos paramentros para as       ³
//³variaveis usadas no programa.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOSIni    	:= aParam[01][03]   
cOSFin	    := aParam[02][03]
dAptIni	:= aParam[03][03]
dAptFin	:= aParam[04][03]
cTecIni	:= aParam[05][03]
cTecFin	:= aParam[06][03]
nRadio   	:= aParam[07][03]      
nRadio1	:= aParam[08][03]      

oPrtApt:= TMSPrinter():New("Apontamentos de Ordem de Serviço")
oPrtApt:SetPortrait()

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(,cOSIni,cOSFin,dAptIni,dAptFin,cTecIni,cTecFin,nRadio)
	oReport:PrintDialog()
Else
	If nRadio == 1//Apontamentos por O.S.
	//	RptStatus({|lEnd| FImpAptOS(cOSIni,cOSFin,dAptIni,dAptFin,cTecIni,cTecFin)},"Imprimindo apontamentos....")
		FImpAptOS(cOSIni,cOSFin,dAptIni,dAptFin,cTecIni,cTecFin)
	Else//Apontamentos por técnico.
	 //	RptStatus({|lEnd| FImpAptTec(cTecIni,cTecFin,dAptIni,dAptFin)},"Imprimindo apontamentos....")
		FImpAptTec(cOSIni,cOSFin,dAptIni,dAptFin,cTecIni,cTecFin)
	EndIf
EndIf  	

RestArea(aAreaOld)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  15/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg,cOSIni,cOSFin,dAptIni,dAptFin,cTecIni,cTecFin,nRadio)
Local oReport
Local oSec1
Local oSec11
Local nTotal  := 0
Local cString := ""

DbSelectArea("AB9")
DbSetOrder(1)

If nRadio == 1
	cString := STR0001 //"Apontamentos de Ordem de Serviço - Por O.S"
Else                                                                      
	cString := STR0002 //"Apontamentos de Ordem de Serviço - Por Técnico"
EndIf

oReport:= TReport():New("SMPRTAPT",cString,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport,cOSIni,cOSFin,dAptIni,dAptFin,cTecIni,cTecFin,nRadio)},STR0003,,,,,.F.)//"Apontamentos de Ordem de Serviço"
oReport:SetPortrait()  //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.T.)//Define que o acumulador será impresso em linhas.
oReport:nFontBody := 8 //Aumenta o tamanho da fonte
oReport:lPrtParamPage := .T.//Não imprime os parametros

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cabeçalho de apontamento      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0013,{"AB9"},)
oSec1:SetTotalInLine(.T.)//SetTotalInLine

oSec1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

oSec1:SetBorder(2)//Define as bordas da célula - Tipo Numérico: 1-Superior,2-Inferior,3-Esquerda,4-Direita,5-Todas

TRCell():New(oSec1,"cTecnico"       ,"AB9",STR0005,PesqPict("AB9","AB9_CODTEC"),TamSX3("AB9_CODTEC" )[1],/*lPixel*/,{||AB9->AB9_CODTEC})//"Tecnico"
TRCell():New(oSec1,"cOS"             ,"AB9",STR0006,PesqPict("AB9","AB9_NUMOS"   ),TamSX3("AB9_NUMOS" )[1],/*lPixel*/,{||AB9->AB9_NUMOS})//"O.S."
oSec1:Cell("cOS"):SetCellBreak(.T.)
TRCell():New(oSec1,"cItem"          ,"AB9",STR0007,PesqPict("SB1","B1_DESCRI"),TamSX3("AB9_ITEM")[1]+3+TamSX3("B1_DESCRI" )[1],/*lPixel*/,{||AB9->AB9_ITEM+" - "+SB1->B1_DESCRI})//"Item"
oSec1:Cell("cItem"):SetCellBreak(.T.)
TRCell():New(oSec1,"cDesc"          ,"AB9",STR0008,PesqPict("SB1","B1_DESCRI"),TamSX3("AB9_SUBITE")[1]+3+TamSX3("B1_DESCRI" )[1],/*lPixel*/,{||AB9->AB9_SUBITE+" - "+POSICIONE("SB1",1,AB9->AB9_CODPRO,"B1_DESCRI")})//"Serviço"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apontamento                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec11:= TRSection():New(oSec1,STR0004,{"AB9"},)
oSec11:SetTotalInLine(.T.)//SetTotalInLine

TRCell():New(oSec11,"cOS"            ,"AB9",STR0006,PesqPict("AB9","AB9_NUMOS" ),TamSX3("AB9_NUMOS" )[1],/*lPixel*/,{||AB9->AB9_NUMOS},,.T.)//"O.S."
TRCell():New(oSec11,"cTecnico"      ,"AB9",STR0005,PesqPict("AB9","AB9_CODTEC"),TamSX3("AB9_CODTEC" )[1],/*lPixel*/,{||AB9->AB9_CODTEC},,.T.)//"Tecnico"
TRCell():New(oSec11,"dInicio"       ,"AB9",STR0009,,20,/*lPixel*/,{||DtoC(AB9->AB9_DTINI)+" - "+AB9->AB9_HRINI},,.T.)//"Início"
TRCell():New(oSec11,"dTermino"      ,"AB9",STR0010,,20,/*lPixel*/,{||DtoC(AB9->AB9_DTFIM)+" - "+AB9->AB9_HRFIM},,.T.)//"Término"
TRCell():New(oSec11,"cStatus"       ,"AB9",STR0011,,20,/*lPixel*/,{||Iif(AB9->AB9_TIPO=="A","Aberto","Encerrado")},,.T.)//"Status"
TRCell():New(oSec11,"nTotal"        ,"AB9",STR0012,PesqPict("AB9","AB9_HORTOT"),TamSX3("AB9_HORTOT" )[1],/*lPixel*/,{||AB9->AB9_HORTOT},,.T.)//"Total"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Total Apontamento             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec111:= TRSection():New(oSec11,STR0018,{"AB9"},)
oSec111:SetTotalInLine(.T.)//SetTotalInLine
oSec111:SetLineStyle(.T.)

TRCell():New(oSec111,"cColuna1"       ,"AB9","",,70,,)
TRCell():New(oSec111,"cTotServ"       ,"AB9",STR0014,,TamSX3("AB9_HORTOT" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"Total Horas do Serviço"
oSec111:Cell("cTotServ"):SetCellBreak(.T.)
TRCell():New(oSec111,"cColuna2"       ,"AB9","",,70,,)
TRCell():New(oSec111,"cTotOs"         ,"AB9",STR0015,,TamSX3("AB9_HORTOT" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"Total Horas da O.S"
oSec111:Cell("cTotOs"  ):SetCellBreak(.T.)
TRCell():New(oSec111,"cColuna3"       ,"AB9","",,70,,)
TRCell():New(oSec111,"cTotHrTec"      ,"AB9",STR0017,,TamSX3("AB9_HORTOT" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"Total de Horas do Técnico."
TRCell():New(oSec111,"cColuna4"       ,"AB9","",,70,,)
TRCell():New(oSec111,"cTotHora"       ,"AB9",STR0016,,TamSX3("AB9_HORTOT" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")//"Total de Horas"
oSec111:Cell("cTotHora"):SetCellBreak(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Laudo                         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec2:= TRSection():New(oReport,STR0019,{"AB9"},)
oSec2:SetTotalInLine(.T.)//SetTotalInLine
oSec2:SetLineStyle(.T.)

TRCell():New(oSec2,"cLaudo"        ,"AB9",STR0019,PesqPict("AB9","AB9_MEMO2") ,TamSX3("AB9_MEMO2" )[1]               ,/*lPixel*/,,,.T.)//"LAUDO"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³David Moraes        º Data ³    15/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport,cOSIni,cOSFin,dAptIni,dEmiFin,cTecIni,cTecFin,nRadio)
Local oSec1       := oReport:Section(1)
Local oSec11      := oReport:Section(1):Section(1)
Local oSec111     := oReport:Section(1):Section(1):Section(1)
Local oSec2       := oReport:Section(2) 
Local cOcorrencia	:= ""
Local nXj			:= 1
Local lImprime    := .F.
Local dEmiIni     := dAptIni
Local dAptFin     := dEmiFin 

Local nTotHrTec	:= 0
Local nTotHora	    := 0                  
Local nTamHr		:= 0

Local cNumOsAux	:= ""
Local cServAux	    := ""  
Local cItemAux	    := ""
Local cSubItAux	    := ""
Local cTecAux	    := ""
   
Local nTotHrServ  := 0
Local nTotHrOS	    := 0

oReport:SetCustomText( SmPrtCab() )

DbSelectArea("SB1")
DbSetOrder(1)           

DbSelectArea("AB7")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Visualiza por OS             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nRadio == 1

	DbSelectArea("AB9")
	DbSetOrder(1)
	DbSeek(xFilial("AB9")+AllTrim(cOSIni))
	While AB9->(!Eof()) .And. AB9->AB9_NUMOS <= cOSFin    
		If !(Upper(AllTrim(cTecIni))<= Upper(AllTrim(AB9->AB9_CODTEC)) .And. Upper(AllTrim(cTecFin)) >= Upper(AllTrim(AB9->AB9_CODTEC)))
			AB9->(dbSkip())
			Loop
		EndIF
		
		If	!(dEmiIni <= AB9->AB9_DTINI .And. AB9->AB9_DTINI <= dEmiFin)
			AB9->(dbSkip())
			Loop
		EndIF          
		
		oSec111:Init()
		If cNumOSAux <> AB9->AB9_NUMOS  .Or. cServAux <> AB9->AB9_CODPRO  ;
			.Or. cItemAux <> AB9->AB9_ITEM .Or. cSubItAux <> AB9->AB9_SUBITE
			
			oSec111:Cell("cTotHrTec"):Disable()
			oSec111:Cell("cTotHora" ):Disable()
			If !Empty(cServAux)			
				nTamHr := Len(cValToChar(Int(nTotHrServ)))			
				oSec111:Cell("cTotServ"  ):SetValue(IntToHora2(nTotHrServ,nTamHr))
						
				nTotHrServ := 0
				lImprime   := .T.		
			EndIf                        
			
			If !Empty(cNUmOsAux).And. cNumOSAux <> AB9->AB9_NUMOS
				nTamHr := Len(cValToChar(Int(nTotHrOS)))
				oSec111:Cell("cTotOs"    ):SetValue(IntToHora2(nTotHrOS,nTamHr))
				oSec111:Cell("cTotOs"    ):Enable() //Habilita para gravar no final do registro de uma OS

				nTotHrServ := 0
				nTotHrOS   := 0
				lImprime   := .T.			
			EndIf
			
			If lImprime
				//Suprime o total
				If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
					oSec111:lEnabled:=.F.
				EndIf 			
				oSec111:PrintLine()
				oSec111:Finish()
				oSec111:Cell("cTotOs"    ):Disable() //Desabilita para não imprimir essa informação para cada serviço da OS
				lImprime := .F.
			EndIf
			
			cNumOsAux	:= AB9->AB9_NUMOS      
			cServAux	:= AB9->AB9_CODPRO
			cItemAux	:= AB9->AB9_ITEM
			cSubItAux  := AB9->AB9_SUBITE
			
			DbSelectArea("AB7")
			DbSeek(xFilial("AB7")+AB9->AB9_NUMOS+AB9->AB9_ITEM)
			
			DbSelectArea("SB1")
			DbSeek(xFilial("SB1")+AB7->AB7_CODPRO)
			oSec1:Init()
			oSec1:Cell("cTecnico"):Disable()
			oSec1:PrintLine()		
			oSec1:Finish()
			
			cNumOSAux := AB9->AB9_NUMOS 
			
		EndIf                       
		
		nTotHrServ	+= HoraToInt2(AB9->AB9_HORTOT)
		nTotHrOS	+= HoraToInt2(AB9->AB9_HORTOT)
		nTotHora	+= HoraToInt2(AB9->AB9_HORTOT)
		
		oSec11:Init()
		oSec11:Cell("cOS"):Disable()
		oSec11:PrintLine()
				                 
		If !Empty(AB9->AB9_MEMO2) .And. nRadio1 == 1
			cOcorrencia := AB9->AB9_MEMO2
			oSec2:Init()
			oSec2:Cell("cLaudo"  ):SetValue(UPPER(Alltrim(cOcorrencia)))
			oSec2:PrintLine()
			oSec2:Finish()
		EndIf
	     
		AB9->(dbSkip())                               
	EndDo
	oSec11:Finish()
	
	nTamHr := Len(cValToChar(Int(nTotHrServ)))
	oSec111:Init()
	oSec111:Cell("cTotHrTec"):Disable()
	
	oSec111:Cell("cTotServ"  ):SetValue(IntToHora2(nTotHrServ,nTamHr))
	
	nTamHr := Len(cValToChar(Int(nTotHrOS)))
	oSec111:Cell("cTotOs"    ):SetValue(IntToHora2(nTotHrOS,nTamHr))
	oSec111:Cell("cTotOs"    ):Enable() //Habilita para impressão do último total por OS
	nTotHrServ := 0                      
	
	nTamHr := Len(cValToChar(Int(nTotHora)))
	oSec111:Cell("cTotHora"  ):Enable()
	oSec111:Cell("cTotHora"  ):SetValue(IntToHora2(nTotHora,nTamHr))
	nTotHrServ := 0 
	
	//Suprime o total
	If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
		oSec111:lEnabled:=.F.
	EndIf 
	oSec111:PrintLine()
	oSec111:Finish()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Visualiza por Técnico        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	DbSelectArea("AB9")
	DbSetOrder(3)
	DbSeek(xFilial("AB9")+AllTrim(cTecIni))
	oSec11:Init()
	While AB9->(!Eof()) .And. Upper(AllTrim(AB9->AB9_CODTEC)) <= Upper(AllTrim(cTecFin))
		If !(AllTrim(cOSIni) <= AllTrim(AB9->AB9_NUMOS) .And. AllTrim(AB9->AB9_NUMOS) <= AllTrim(cOSFin))
			AB9->(dbSkip())
			Loop
		EndIF              
		
		If !(dAptIni <= AB9->AB9_DTINI .And. AB9->AB9_DTINI <= dAptFin)
			AB9->(dbSkip())
			Loop
		EndIF              
		
		oSec111:Init()
		If cTecAux <> AB9->AB9_CODTEC
			
			oSec111:Cell("cTotServ" ):Disable()
			oSec111:Cell("cTotOs"   ):Disable()				
			If !Empty(cTecAux)
				nTamHr := Len(cValToChar(Int(nTotHrTec)))
				oSec111:Cell("cTotHrTec"  ):SetValue(IntToHora2(nTotHrServ,nTamHr))
				nTotHrTec := 0
				
				oSec111:PrintLine()
				oSec111:Finish()
			EndIf                        
			
			cTecAux := AB9->AB9_CODTEC
			
			oSec1:Init()
			oSec1:Cell("cOS"  ):Disable()
			oSec1:Cell("cItem"):Disable()
			oSec1:Cell("cDesc"):Disable()
			oSec1:PrintLine()
			oSec1:Finish()
		EndIf
		
		nTotHrTec	+= HoraToInt2(AB9->AB9_HORTOT)
		nTotHora	+= HoraToInt2(AB9->AB9_HORTOT)                    
		
		oSec11:Cell("cTecnico"):Disable()
		oSec11:PrintLine()

		If !Empty(AB9->AB9_MEMO2) .And. nRadio1 == 1
			cOcorrencia := AB9->AB9_MEMO2
			oSec2:Init()
			oSec2:Cell("cLaudo"  ):SetValue(UPPER(Alltrim(cOcorrencia)))
			oSec2:PrintLine()
			oSec2:Finish()
		EndIf
     
		AB9->(dbSkip())                               
	EndDo
	oSec11:Finish()
	
	oSec111:Init()
	nTamHr := Len(cValToChar(Int(nTotHrTec)))
	oSec111:Cell("cTotHrTec"  ):SetValue(IntToHora2(nTotHrTec,nTamHr))
	
	nTamHr := Len(cValToChar(Int(nTotHora)))
	oSec111:Cell("cTotHora"  ):SetValue(IntToHora2(nTotHora,nTamHr))
	nTotHrServ := 0
			
	//Suprime o total
	If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
		oSec111:lEnabled:=.F.
	EndIf                      
	oSec111:PrintLine()
	oSec111:Finish()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SmPrtCab  ºAutor  ³ David Moraes       º Data ³  14/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cabeçalho customizado                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SmPrtCab()
Local aCabec    :={}    
Local cChar	  := chr(160)  // caracter dummy para alinhamento do cabeçalho
Local cString   := ""

If nRadio == 1
	cString := STR0001 //"Apontamentos de Ordem de Serviço - Por O.S"
Else                                                                      
	cString := STR0002 //"Apontamentos de Ordem de Serviço - Por Técnico"
EndIf

aCabec:= {	"__LOGOEMP__" ,;
			  cChar + "       " + cString    + "       " + cChar,;
			  cChar + "       " + "      "   + "       " + cChar }	        

Return aCabec
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FImpAptOS  ºAutor  ³Rafael Almeida    º Data ³  18/12/09    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                       
±±ºDesc.     ³Imprime os apontamentos da Ordem de Serviço por OS          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FImpAptOS(cOSIni,cOSFin,dEmiIni,dEmiFin,cTecIni,cTecFin)

Local cOcorrencia	:= ""
Local nXj			:= 1

Private cNumOsAux	:= ""
Private cServAux	:= ""  
Private cItemAux	:= ""
Private cSubItAux := ""             

Private nTotHrServ	:= 0
Private nTotHrOS	:= 0
Private nTotHora	:= 0                  
Private nTamHr		:= 0

Private oFont10		:= TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
Private oFont10N	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Private oFont14N	:= TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
     
oPrtApt:StartPage()
oPrtApt:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))
nUltLin := oPrtApt:nVertRes()-100


FImpCabPag()

dbSelectArea("SB1")
dbSetOrder(1)           

dbSelectArea("AB7")
dbSetOrder(1)

dbSelectArea("AB9")
dbSetOrder(1)
dbSeek(xFilial("AB9")+AllTrim(cOSIni))
While AB9->(!Eof()) .And. AB9->AB9_NUMOS <= cOSFin    
	If !(Upper(AllTrim(cTecIni))<= Upper(AllTrim(AB9->AB9_CODTEC)) .And. Upper(AllTrim(cTecFin)) >= Upper(AllTrim(AB9->AB9_CODTEC)))
		AB9->(dbSkip())
		Loop
	EndIF          
	
	If	!(dEmiIni <= AB9->AB9_DTINI .And. AB9->AB9_DTINI <= dEmiFin)
		AB9->(dbSkip())
		Loop
	EndIF          

	If cNumOSAux <> AB9->AB9_NUMOS  .Or. cServAux <> AB9->AB9_CODPRO  ;
			.Or. cItemAux <> AB9->AB9_ITEM .Or. cSubItAux <> AB9->AB9_SUBITE

		If !Empty(cServAux)
			
			oPrtApt:Line(nLinha,0100,nLinha,2500)			
			nTamHr := Len(cValToChar(Int(nTotHrServ)))
			oPrtApt:Say(nLinha,1700,"Total de Horas do Serviço: ",oFont10N)
			oPrtApt:Say(nLinha,2300,IntToHora2(nTotHrServ,nTamHr),oFont10N)
			nTotHrServ := 0                      
			FIncLinha(@nLinha,100)
			oPrtApt:Line(nLinha,0100,nLinha,2500)			
			
		EndIf                        
		
		If !Empty(cNUmOsAux).And. cNumOSAux <> AB9->AB9_NUMOS	
			oPrtApt:Line(nLinha,0100,nLinha,2500)			
			nTamHr := Len(cValToChar(Int(nTotHrOS)))
			oPrtApt:Say(nLinha,1700,"Total de Horas da O.S.: ",oFont10N)
			oPrtApt:Say(nLinha,2300,IntToHora2(nTotHrOS,nTamHr),oFont10N)
			nTotHrServ := 0                      
			FIncLinha(@nLinha,100)
			oPrtApt:Line(nLinha,0100,nLinha,2500)			              
			nTotHrOS := 0
		EndIf
		
		cNumOsAux	:= AB9->AB9_NUMOS      
		cServAux	:= AB9->AB9_CODPRO     
		cItemAux	:= AB9->AB9_ITEM
		cSubItAux	:= AB9->AB9_SUBITE
		
		dbSelectArea("AB7")
		dbSeek(xFilial("AB7")+AB9->AB9_NUMOS+AB9->AB9_ITEM)
		
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+AB7->AB7_CODPRO)
		cNumOSAux := AB9->AB9_NUMOS 
		FIncLinha(@nLinha,150)
		oPrtApt:Say(nLinha,0100,"O.S.:"				,oFont10N)
		oPrtApt:Say(nLinha,0300,AB9->AB9_NUMOS		,oFont10 )
		
		FIncLinha(@nLinha,50)
		oPrtApt:Say(nLinha,0100,"Item:"			,oFont10N)		
		oPrtApt:Say(nLinha,0300,AB9->AB9_ITEM+" - "+SB1->B1_DESCRI		,oFont10 )
		
		FIncLinha(@nLinha,50)
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+AB9->AB9_CODPRO)
		oPrtApt:Say(nLinha,0100,"Serviço:"			,oFont10N)		
		oPrtApt:Say(nLinha,0300,AB9->AB9_SUBITE+" - "+SB1->B1_DESCRI		,oFont10 )

		FIncLinha(@nLinha,100)
		oPrtApt:Line(nLinha,0100,nLinha,2500)
		
		FIncLinha(@nLinha,100)
		oPrtApt:Say(nLinha,0100,"Técnico"			,oFont10N)
		oPrtApt:Say(nLinha,0500,"Início"			,oFont10N)
		oPrtApt:Say(nLinha,0900,"Término"			,oFont10N)
		oPrtApt:Say(nLinha,1300,"Status"			,oFont10N)
		oPrtApt:Say(nLinha,1700,"Total"				,oFont10N)
		FIncLinha(@nLinha,100)
	EndIf                       
	
	
	nTotHrServ	+= HoraToInt2(AB9->AB9_HORTOT)
	nTotHrOS	+= HoraToInt2(AB9->AB9_HORTOT)
	nTotHora	+= HoraToInt2(AB9->AB9_HORTOT)                    
	
	oPrtApt:Say(nLinha,0100,AB9->AB9_CODTEC								,oFont10)
	oPrtApt:Say(nLinha,0500,DtoC(AB9->AB9_DTINI)+" - "+AB9->AB9_HRINI	,oFont10)
	oPrtApt:Say(nLinha,0900,DtoC(AB9->AB9_DTFIM)+" - "+AB9->AB9_HRFIM	,oFont10)
	oPrtApt:Say(nLinha,1300,Iif(AB9->AB9_TIPO=="A","Aberto","Encerrado"),oFont10)
	oPrtApt:Say(nLinha,1700,AB9->AB9_HORTOT								,oFont10)
	FIncLinha(@nLinha,100)                                           
    If !Empty(AB9->AB9_MEMO2) .And. nRadio1 == 1
		oPrtApt:Say(nLinha,0100,"Laudo:"			,oFont10N)
		cOcorrencia := AB9->AB9_MEMO2
		For nXj := 1 to MlCount(cOcorrencia,147)
			oPrtApt:Say( nLinha,0500,MemoLine(cOcorrencia,110,nXj),oFont10)
	
			// Cálculo da próxima linha.
			FIncLinha(@nLinha,(10*50)/9)
		Next                                
	EndIf
     
	AB9->(dbSkip())                               
EndDo              

oPrtApt:Line(nLinha,0100,nLinha,2500)			
nTamHr := Len(cValToChar(Int(nTotHrServ)))
oPrtApt:Say(nLinha,1700,"Total de Horas do Serviço: ",oFont10N)
oPrtApt:Say(nLinha,2300,IntToHora2(nTotHrServ,nTamHr),oFont10N)
FIncLinha(@nLinha,100)

nTamHr := Len(cValToChar(Int(nTotHrOS)))
oPrtApt:Say(nLinha,1700,"Total de Horas da O.S.: ",oFont10N)
oPrtApt:Say(nLinha,2300,IntToHora2(nTotHrOS,nTamHr),oFont10N)
nTotHrServ := 0                      
FIncLinha(@nLinha,100)

nTamHr := Len(cValToChar(Int(nTotHora)))
oPrtApt:Say(nLinha,1700,"Total de Horas: ",oFont10N)
oPrtApt:Say(nLinha,2300,IntToHora2(nTotHora,nTamHr),oFont10N)
nTotHrServ := 0                      
FIncLinha(@nLinha,100)
oPrtApt:Line(nLinha,0100,nLinha,2500)

oPrtApt:EndPage()                                 
oPrtApt:Preview()


Return Nil  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FImpAptTec  ºAutor  ³Rafael Almeida    º Data ³  18/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                       
±±ºDesc.     ³Imprime os apontamentos da Ordem de Serviço por técnico     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FImpAptTec(cOSIni,cOSFin,dAptIni,dAptFin,cTecIni,cTecFin)

Local cOcorrencia	:= ""
Local nXj			:= 1

Private cTecAux	:= ""
Private cServAux	:= ""  
Private cItemAux	:= ""
Private cSubItAux	:= ""             

Private nTotHrTec	:= 0
Private nTotHora	:= 0                  
Private nTamHr		:= 0

Private oFont10		:= TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
Private oFont10N	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Private oFont14N	:= TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
     
oPrtApt:StartPage()
oPrtApt:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))
nUltLin := oPrtApt:nVertRes()-100

FImpCabPag()

dbSelectArea("SB1")
dbSetOrder(1)           

dbSelectArea("AB7")
dbSetOrder(1)

dbSelectArea("AB9")
dbSetOrder(3)
dbSeek(xFilial("AB9")+AllTrim(cTecIni))
While AB9->(!Eof()) .And. (Upper(AllTrim(AB9->AB9_CODTEC))) <= Upper(AllTrim(cTecFin))
	If !(AllTrim(cOSIni) <= AllTrim(AB9->AB9_NUMOS) .And. AllTrim(AB9->AB9_NUMOS) <= AllTrim(cOSFin))
		AB9->(dbSkip())
		Loop
	EndIF              
	
	If !(dAptIni <= AB9->AB9_DTINI .And. AB9->AB9_DTINI <= dAptFin)
		AB9->(dbSkip())
		Loop
	EndIF              
	
	If cTecAux <> AB9->AB9_CODTEC

		If !Empty(cTecAux)
			
			oPrtApt:Line(nLinha,0100,nLinha,2500)			
			nTamHr := Len(cValToChar(Int(nTotHrTec)))
			oPrtApt:Say(nLinha,1700,"Total de Horas do Técnico: ",oFont10N)
			oPrtApt:Say(nLinha,2300,IntToHora2(nTotHrTec,nTamHr),oFont10N)
			nTotHrTec := 0                      
			FIncLinha(@nLinha,100)
			oPrtApt:Line(nLinha,0100,nLinha,2500)			
			
		EndIf                        
		
		cTecAux := AB9->AB9_CODTEC
		
		oPrtApt:Say(nLinha,0100,"Técnico"				,oFont10N)
		oPrtApt:Say(nLinha,0500,AB9->AB9_CODTEC			,oFont10N)
		FIncLinha(@nLinha,100)
		oPrtApt:Line(nLinha,0100,nLinha,2500)
		
		FIncLinha(@nLinha,100)
		oPrtApt:Say(nLinha,0100,"O.S."				,oFont10N)
		oPrtApt:Say(nLinha,0500,"Início"			,oFont10N)
		oPrtApt:Say(nLinha,0900,"Término"			,oFont10N)
		oPrtApt:Say(nLinha,1300,"Status"			,oFont10N)
		oPrtApt:Say(nLinha,1700,"Total"				,oFont10N)
		FIncLinha(@nLinha,100)
	EndIf                       
	
	
	nTotHrTec	+= HoraToInt2(AB9->AB9_HORTOT)
	nTotHora	+= HoraToInt2(AB9->AB9_HORTOT)                    
	
	oPrtApt:Say(nLinha,0100,AB9->AB9_NUMOS								,oFont10)
	oPrtApt:Say(nLinha,0500,DtoC(AB9->AB9_DTINI)+" - "+AB9->AB9_HRINI	,oFont10)
	oPrtApt:Say(nLinha,0900,DtoC(AB9->AB9_DTFIM)+" - "+AB9->AB9_HRFIM	,oFont10)
	oPrtApt:Say(nLinha,1300,Iif(AB9->AB9_TIPO=="A","Aberto","Encerrado"),oFont10)
	oPrtApt:Say(nLinha,1700,AB9->AB9_HORTOT								,oFont10)
	FIncLinha(@nLinha,100)                                           
    If !Empty(AB9->AB9_MEMO2) .And. nRadio1 == 1
		oPrtApt:Say(nLinha,0100,"Laudo:"			,oFont10N)
		cOcorrencia := AB9->AB9_MEMO2
		For nXj := 1 to MlCount(cOcorrencia,147)
			oPrtApt:Say( nLinha,0500,MemoLine(cOcorrencia,110,nXj),oFont10)
	
			// Cálculo da próxima linha.
			FIncLinha(@nLinha,(10*50)/9)
		Next                                
	EndIf
     
	AB9->(dbSkip())                               
EndDo              

oPrtApt:Line(nLinha,0100,nLinha,2500)			
nTamHr := Len(cValToChar(Int(nTotHrTec)))
oPrtApt:Say(nLinha,1700,"Total de Horas do Técnico: ",oFont10N)
oPrtApt:Say(nLinha,2300,IntToHora2(nTotHrTec,nTamHr),oFont10N)
FIncLinha(@nLinha,100)

nTamHr := Len(cValToChar(Int(nTotHora)))
oPrtApt:Say(nLinha,1700,"Total de Horas: ",oFont10N)
oPrtApt:Say(nLinha,2300,IntToHora2(nTotHora,nTamHr),oFont10N)
nTotHrServ := 0                      
FIncLinha(@nLinha,100)
oPrtApt:Line(nLinha,0100,nLinha,2500)

oPrtApt:EndPage()                                 
oPrtApt:Preview()


Return Nil  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FImpCabPag  ºAutor  ³Rafael Almeida    º Data ³  28/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                       
±±ºDesc.     ³Imprime o cabeçalho do relatorio de apontamentos            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FImpCabPag()

Local cStartPath	:= GetSrvProfString("Startpath","")
Local cLogo			:= cStartPath + GetLogoFst()

//Imprime o cabeçalho  da página de apontamentos.  
oPrtApt:SayBitmap(nLinha-50,0050,cLogo,270,150)//090
If nRadio == 1
	oPrtApt:Say(nLinha,0600,"Apontamentos de Ordem de Serviço - Por O.S"	,oFont14N)
Else                                                                      
	oPrtApt:Say(nLinha,0600,"Apontamentos de Ordem de Serviço - Por Técnico",oFont14N)
EndIf
oPrtApt:Say(nLinha,2300,"Página:"+AllTrim(Str(oPrtApt:nPage))	,oFont10 )         
FIncLinha(@nLinha,100)
oPrtApt:Line(nLinha,0500,nLinha,2500) //1ªLinha
nLinha += 10 //190
oPrtApt:Line(nLinha,0500,nLinha,2500) //2ªLinha -  Cabeçalho

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIncLinha  ºAutor  ³Rafael Almeida    º Data ³  18/12/09    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                       
±±ºDesc.     ³Incrementa a linha da impressão controlando a quebra de pag.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FIncLinha(nLinha,nQtd)

Local nUltLin 	:= oPrtApt:nVertRes()-100

nLinha+= nQtd

If nLinha >= nUltLin
	oPrtApt:Say(nUltLin,0100,"Continua..."	,oFont10N)
	nLinha		:= 100    
	oPrtApt:EndPage()
	oPrtApt:StartPage()     
	oPrtApt:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))
	FImpCabPag()
EndIf

Return