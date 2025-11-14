#INCLUDE "ATFR490.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
                         
Static aStatus	 		:= {}	//Descricao de Status possiveis para um controle de provisão

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ATFR490  ³ Autor ³Mauricio Pequim Jr.    ³ Data ³ 16/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Demonstrativo: Provisao e realizado de AVP de projeto de   ³±±
±±³          ³ imobilizado                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAATF                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ATFR490()

Local oReport
Local lTReport	:= FindFunction("TRepInUse") .And. TRepInUse()
Local lDefTop	:= IIF( FindFunction("IfDefTopCTB"), IfDefTopCTB(), .F.) // verificar se pode executar query (TOPCONN)
Local lRet		:= .T.			
//Verifica implementacao da Controle de Provisao
Local lProvis	:= If(FindFunction("AFPrvAtf"),AFPrvAtf(),.F.)


Private cPerg   := "ATFR490"
Private aSelFil	:= {}   
Private cOcorSel:= {}

CriaSX1(cPerg)

If !lDefTop
	Help("  ",1,"AFR490TOP",,STR0012 ,1,0)  //"Função disponível apenas para ambientes TopConnect"
	lRet := .F.
EndIf

If !lTReport
	Help("  ",1,"AFR490R4",,STR0013,1,0) //"Função disponível apenas para TReport, por favor atualizar ambiente e verificar parametro MV_TREPORT"
	lRet := .F.
ENdIf

If !lProvis
	Help("  ",1,"AFR490NPRV",,STR0018,1,0) //'Para utilizar este relatório, é necessário que esteja implementado o processo de Controle de Provisão. Por favor, atualize o ambiente'
	lRet := .F.
ENdIf

If lRet
	If Pergunte( cPerg , .T. )
		If mv_par08 == 1 .And. Len( aSelFil ) <= 0
			aSelFil := AdmGetFil()
			If Len( aSelFil ) <= 0
				Return
			EndIf
		EndIf
		
		//Seleciona Ocorrencias
		If mv_par12 == 1 .And. !IsBlind() 
			cOcorSel := AFSelTpPrv()	
			If Empty( cOcorSel )
				Help(" ",1,"AF490GETOC",,STR0027,1,0) //"Favor selecionar ao menos uma Ocorência" 
				Return
			EndIf 	
		EndIf

		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif		
EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³Mauricio Pequim Jr.    ³ Data ³ 16/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Definicao do relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATFR490                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oReport		:= nil
Local oFNU   		:= nil
Local oFNW			:= nil
Local cDesc			:= STR0014 //"Este relatório tem o objetivo de demonstrar os movimentos do Controle de Provisão."
Local cTitulo		:= STR0015 //"Demonstrativo Planejamento de Provisão"
Local cAliasPrv 	:= GetNextAlias()
Local lTotalPer		:= .F.
Local lTotalPrv		:= .F.
Local lTotalFil		:= .F.

Pergunte(cPerg,.F.)

lTotalPer	:= MV_PAR09 == 1
lTotalPrv	:= MV_PAR10 == 1
lTotalFil	:= MV_PAR11 == 1
lTotalRev	:= (MV_PAR03 > 1 .and. MV_PAR05 > MV_PAR04)


DEFINE REPORT oReport NAME "ATFR490" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport,cPerg,cAliasPrv)} DESCRIPTION cDesc TOTAL IN COLUMN

oReport:ParamReadOnly()
oReport:SetUseGc(.F.)   //DESABILITA OPCAO GESTAO CORPORATIVA 

DEFINE SECTION oFNU OF oReport TITLE STR0016 TABLES "FNU" //"Controle de Provisão"
	DEFINE CELL NAME "FNU_FILIAL" OF oFNU ALIAS "FNU"
	DEFINE CELL NAME "FNU_COD"    OF oFNU ALIAS "FNU" TITLE STR0001 //"Provisao Cod.:"
	DEFINE CELL NAME "FNU_REV"    OF oFNU ALIAS "FNU"
	DEFINE CELL NAME "FNU_DTINI"  OF oFNU ALIAS "FNU"
	DEFINE CELL NAME "FNU_DESCR"  OF oFNU ALIAS "FNU"	
	DEFINE CELL NAME "FNUSTATUS"  OF oFNU TITLE STR0026 SIZE 30 ALIGN LEFT AUTO SIZE HEADER ALIGN LEFT BLOCK {|| Afr490Stat((cAliasPrv)->FNU_STATUS) }  //"Status"

DEFINE SECTION oFNW OF oFNU TITLE STR0017 TABLES ""  //"Movimentos de Provisão"

	DEFINE CELL NAME "CPERIODO"   OF oFNW TITLE STR0002 SIZE TamSX3('FNW_PERIOD')[1]+1 PICTURE "@R 99/9999" ALIGN LEFT AUTO SIZE HEADER ALIGN LEFT BLOCK {|| Afr490Per((cAliasPrv)->FNW_PERIOD) }  //"Periodo"
	DEFINE CELL NAME "FNW_OCOR"   OF oFNW ALIAS "FNW" 
	DEFINE CELL NAME "SLDCURTO"   OF oFNW TITLE STR0004 SIZE 18 PICTURE '@E 999,999,999,999,999.99' ALIGN RIGHT AUTO SIZE HEADER ALIGN RIGHT BLOCK {|| IIF((cAliasPrv)->FNW_PRAZO == '2',(cAliasPrv)->FNW_VALOR,0) }  //"Curto Prazo"
  	DEFINE CELL NAME "SLDLONGO"   OF oFNW TITLE STR0005 SIZE 18 PICTURE '@E 999,999,999,999,999.99' ALIGN RIGHT AUTO SIZE HEADER ALIGN RIGHT BLOCK {|| IIF((cAliasPrv)->FNW_PRAZO == '1',(cAliasPrv)->FNW_VALOR,0) }  //"Longo Prazo"
	DEFINE CELL NAME "CONTABIL"   OF oFNW ALIAS "FNW" TITLE STR0003 SIZE 20 ALIGN CENTER HEADER ALIGN CENTER BLOCK {|| Afr490DSC( (cAliasPrv)->FNW_LA ) }

DEFINE BREAK oBreakFil OF oReport WHEN oFNU:Cell("FNU_FILIAL") TITLE STR0006 //"Total Filial"
        
If lTotalPer
	DEFINE BREAK oBreakPer OF oFNW WHEN oFNW:Cell("CPERIODO") TITLE STR0007 //"Total Periodo"
	DEFINE FUNCTION oTPerSlCP FROM oFNW:Cell("SLDCURTO")  FUNCTION SUM BREAK oBreakPer NO END REPORT NO END SECTION
	DEFINE FUNCTION oTPerSlLP FROM oFNW:Cell("SLDLONGO")  FUNCTION SUM BREAK oBreakPer NO END REPORT NO END SECTION
EndIf

If lTotalPrv                                                
	DEFINE BREAK oBreakPrv OF oFNU WHEN oFNU:Cell("FNU_COD") TITLE STR0009 //"Total Provisão"
	DEFINE FUNCTION oTPrvSlCP FROM oFNW:Cell("SLDCURTO")  FUNCTION SUM BREAK oBreakPrv NO END REPORT NO END SECTION
	DEFINE FUNCTION oTPrvSlLP FROM oFNW:Cell("SLDLONGO")  FUNCTION SUM BREAK oBreakPrv NO END REPORT NO END SECTION
	oBreakPrv:OnPrintTotal({||oReport:SkipLine(),oReport:SkipLine(),oReport:SkipLine()})
EndIf
	
If lTotalFil
	DEFINE FUNCTION oTFilSlCP FROM oFNW:Cell("SLDCURTO")  FUNCTION SUM BREAK oBreakFil NO END SECTION
	DEFINE FUNCTION oTFilSlLP FROM oFNW:Cell("SLDLONGO")  FUNCTION SUM BREAK oBreakFil NO END SECTION
EndIf    

oFNU:SetHeaderPage(.T.)   			   		
oFNW:SetHeaderPage(.T.)   			   		
oFNU:SetAutoSize()
oFNW:SetAutoSize()

Return oReport


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PrintReport³ Autor ³Mauricio Pequim Jr.   ³ Data ³ 16/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Definicao do relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATFR490                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PrintReport(oReport,cPerg,cAliasPrv)

Local oFNU := oReport:Section(1)
Local oFNW := oReport:Section(1):Section(1)
Local cProvDe  := ""
Local cProvAte := ""
Local lRevAtv  := .F.
Local cRevDe   := ""
Local cRevAte  := ""
Local cCondRev := ""
Local cCondFil := "" 
Local cCondOcor:= ""
Local cTmpFil

Pergunte( cPerg , .F. )

cProvDe  := MV_PAR01
cProvAte := MV_PAR02
lRevAtv  := MV_PAR03 == 1
cRevDe   := MV_PAR04
cRevAte  := MV_PAR05
cDataDe	 := DTOS(MV_PAR06)
cDataAte := DTOS(MV_PAR07)
nContab	 := MV_PAR13		//1=Todos 2=Contabilizados 3=Nao Contabilizados	

//Provisao ativa ou selecionada
If lRevAtv
	//Condicao de revisao ativa
	cCondRev := " (FNU_STATUS <> '3') AND (FNU_MSBLQL = '2') "
Else 
	//Condicao de revisao especifica		
	cCondRev := " FNU_REV BETWEEN '" + cRevDe + "' AND '" + cRevAte + "' "	
EndIf 

//Controle de contabilizacao
If nContab == 1 //Todos
	cCondCtb := " "
ElseIf nContab == 2	//Contabilizados
	cCondCtb := " AND FNW_LA <> ' ' "
Else					//Nao Contabilizados
	cCondCtb := " AND FNW_LA = ' ' "
Endif

//Somo a condicao de contabilizacao na condicao de revisao
//para que nao necessite disponibilizar uma condicao para nContab = 1 (Todos)
cCondRev += cCondCTB

//Condicao de Filial
cCondFil  := "FNW_FILIAL " + GetRngFil( aSelfil , "FNW", .T., @cTmpFil ) + " "
cCondData := "FNW_DTMOV BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "	
If !Empty(cOcorSel)
	cCondOcor := "AND FNW_OCOR IN " + FormatIn(cOcorSel,"/") + " "
EndIf

cCondRev  := "%" + cCondRev  + "%" 
cCondData := "%" + cCondData + "%" 
cCondFil  := "%" + cCondFil  + "%" 
cCondOcor := "%" + cCondOcor + "%" 


BEGIN REPORT QUERY oFNU
	
BeginSql alias cAliasPrv

	SELECT FNU_FILIAL  ,
            FNU_COD     ,
    	       FNU_REV     ,
    	       FNU_DTINI   ,
           FNU_DESCR   ,
           FNU_STATUS  ,           
           FNU_MSBLQL  ,           
           FNW_FILIAL  ,
	       FNW_COD     ,
	       FNW_REV     ,
	       FNW_PERIOD  ,
	       FNW_OCOR    ,
	       FNW_VALOR   ,
	       FNW_PRAZO   ,	       
	       FNW_LA      ,	       
           FNW_DTMOV   
		
	FROM %table:FNU% FNU INNER JOIN %table:FNW% FNW  ON
	    FNU.FNU_FILIAL = FNW.FNW_FILIAL AND
	    FNU.FNU_COD = FNW.FNW_COD AND
	    FNU.FNU_REV = FNW.FNW_REV

	WHERE 
	       FNW.FNW_COD >= %exp:cProvDe% AND
	       FNW.FNW_COD <= %exp:cProvAte% AND
	       %exp:cCondFil% AND
	       %exp:cCondRev% AND
	       %exp:cCondData% AND
	       FNU.%notDel% AND
	       FNW.%notDel%
	       %exp:cCondOcor% 
	
	ORDER BY FNW_FILIAL,FNW_COD,FNW_REV,FNW_DTMOV,FNW_OCOR
	
EndSql
	
END REPORT QUERY oFNU 

oFNW:SetParentQuery()
oFNW:SetParentFilter({|cParam| (cAliasPrv)->(FNW_FILIAL+FNW_COD+FNW_REV) == cParam},{|| (cAliasPrv)->(FNU_FILIAL+FNU_COD+FNU_REV) })
CtbTmpErase(cTmpFil)
oFNU:Print()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CriaSX1   ³ Autor ³Mauricio Pequim Jr.   ³ Data ³ 16/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Criacao das perguntas dos relatorios                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATFR490                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaSX1(cPerg)

Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {} 
Local nTamRev  := TamSX3("FNU_REV")[1]
Local nTamPerg := Len(SX1->X1_GRUPO)

aHelpPor := {"Define o código inicial do intervalo de","provisões a serem impressos."}
aHelpSpa := {"Define el codigo inicial del intervalo ","de provisiones que se imprimiran."}
aHelpEng := {"Defines the initial code of the ","provision interval to be printed."}
PutSX1(cPerg,"01","Provisão de" , "¿De Provision", "Provision From","mv_ch1","C",10,0,0,"G","","FNU","","S","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"01.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Define o código final do intervalo de","provisões a serem impressos."}
aHelpSpa := {"Define el codigo final del intervalo de","provisiones que se imprimiran."}
aHelpEng := {"Defines the final code of the provision","interval to be printed."}
PutSX1(cPerg,"02","Provisão até" , "¿A Provision", "Provision To","mv_ch2","C",10,0,0,"G","","FNU","","S","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"02.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Permite selecionar para impressão ","somente as revisões ativas das ","provisões especificadas no intervalo","de provisões ou definir um intervalo","de revisões a serem consideradas para o","intervalo de provisões definido."}
aHelpSpa := {"Permite seleccionar para impesion solo","las revisiones activas de las ","provsiones especificadas en el ","intervalo de provisiones o definir un ","intervalo de revisiones que se ","consideraran para el intervalo de ","provisiones definido."}
aHelpEng := {"Enables you to print only the active","reviews of provisions specified in the ","interval or to define the reviews."}
PutSX1(cPerg,"03","Quanto à revisão" , "¿Encuanto a Revision", "Concerning Revision","mv_ch3","N",1,0,1,"C","","","","S","mv_par03","Ativa","Activa","Active","","Seleciona","Selecciona","Select","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"03.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Define o código inicial do intervalo de","revisões a serem impressos."}
aHelpSpa := {"Define el codigo inicial del intervalo","de revisiones que se imprimiran."}
aHelpEng := {"Defines the initial code of the review ","interval to be printed."}
PutSX1(cPerg,"04","Revisão de" , "¿De Revision", "Revision From","mv_ch4","C",nTamRev,0,0,"G","","","","S","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"04.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Define o código final do intervalo de","revisões a serem impressos."}
aHelpSpa := {"Define el codigo final del intervalo de","revisiones que se imprimiran."}
aHelpEng := {"Defines the final code of the reviews ","to be printed."}
PutSX1(cPerg,"05","Revisão Até" , "¿A Revision", "Revision To","mv_ch5","C",nTamRev,0,0,"G","","","","S","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"05.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Data inicial dos movimentos da ","provisão."}
aHelpSpa := {"Fecha inicial de los movimientos de la","provision."}
aHelpEng := {"Start date of the provision ","transactions"}
PutSx1(cPerg,"06",'Data Inicial Movimentos','¿Fecha Inicial Movimientos','Transaction Start Date',"mv_ch6","D",8,0,0,"G","NaoVazio()","","","S","mv_par06","","","","","","","","","","","","","","","","")
PutHelp("P."+cPerg+"06.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Data final dos movimentos da provisão."}
aHelpSpa := {"Fecha final de los movimientos de la","provision"}
aHelpEng := {"End date of the provision transactions."}
PutSx1(cPerg,"07","Data Final Movimentos","¿Fecha Final Movimientos","Transaction End Date","mv_ch7","D",8,0,0,"G","NaoVazio()","","","S","mv_par07","","","","","","","","","","","","","","","","")
PutHelp("P."+cPerg+"07.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Permite a seleção de controles de ","provisão de múltiplas filiais ou apenas","da filial corrente.","Opção 'Sim', será apresentada tela para","seleção das filiais desejadas.","Opção 'Não', será considerada apenas a ","filial corrente."}
aHelpSpa := {"Permite la seleccion de controles de","provision de multiples sucursales o ","solo de la sucursal corriente.","Opcion 'Si', se presentara pantalla ","para seleccion de las sucursales ","deseadas.","Opcion 'No', se considerara solo la ","sucursal corriente."}
aHelpEng := {"Enables you to select projects of ","multiple branches or of only the ","current branch.","Yes, screen is displayed for selection ","of branches.","No, screen is displayed for current ","branch only."}
PutSX1(cPerg,"08","Seleciona filiais" , "¿Selecciona sucursales", "Select branches","mv_ch8","N",1,0,2,"C","","","","S","mv_par08","Sim","Si","Yes","","Não","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"08.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Define se será impresso um total por ","período."}
aHelpSpa := {"Define si se imprimira un total por ","periodo"}
aHelpEng := {"Defines whether a provision total is ","printed."}
PutSX1(cPerg,"09","Total por periodo" , "¿Total por Periodo", "Total per Period","mv_ch9","N",1,0,1,"C","","","","S","mv_par09","Sim","Si","Yes","","Não","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"09",aHelpPor,aHelpEng,aHelpSpa,.T.)         

aHelpPor := {"Define se será impresso um total da ","provisão."}
aHelpSpa := {"Define si se imprimira un total de la ","provision"}
aHelpEng := {"Defines if a total per period is ","printed."}
PutSX1(cPerg,"10","Total por provisão" , "¿Total por Provision", "Total per Provision ","mv_chA","N",1,0,1,"C","","","","S","mv_par10","Sim","Si","Yes","","Não","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"10.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Define se será impresso um total por","filial e um total geral do relatório"}
aHelpSpa := {"Define si se imprimira un total por","sucursal y un total general del ","informe."}
aHelpEng := {"Defines whether a report grand total ","and a total per branch are printed."}
PutSX1(cPerg,"11","Total por filial ?" , "¿Total por sucursal ?", "Total per branch ?","mv_chb","N",1,0,1,"C","","","","S","mv_par11","Sim","Si","Yes","","Não","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"11.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Define se será filtrada a ocorrência","dos movimentos de provisão.","Caso 'Sim', será apresentada tela para","seleção das ocorrências a serem ","demonstradas.","Caso 'Não' serão demonstradas todas as","ocorrências"}
aHelpSpa := {"Define si se filtrara la ocurrencia de","los movimientos de provision.","En caso de ser 'Si', se presentara la ","pantalla para seleccion de las ","ocurrencias a demostrar.","En caso de ser 'No', se demostraran ","todas las ocurrencias."}
aHelpEng := {"Defines whether the provision ","transaction event is filtered.","If Yes, a screen is displayed for ","selection of the events to be ","displayed.","If No, all the events are displayed" }
PutSX1(cPerg,"12","Seleciona Ocorrências" , "¿Selecciona Ocurrencia", "Select Event","mv_chc","N",1,0,1,"C","","","","S","mv_par12","Sim","Si","Yes","","Não","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"12.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Define filtro de movimentos ","contabilizados:","Todos - serão impressos todos os ","movimentos independente de terem sido","contabilizados ou não.","Contabilizados  - serão demonstrados ","apenas os movimentos de provisão ","contabilizados.","Não Contabiliz. - serão demonstrados","apenas os movimentos de provisão não","contabilizados."}
aHelpSpa := {"Define filtro de movimientos ","contabilizados.","Todos - se imprimiran todos los ","movimientos independiente de que hayan","sido contabilizados o no.","Contabilizados - se demostraran solo ","los movimientos de provision ","contabilizados.","No Contabilizados - se demostraran solo","los movimientos de provision no ","contabilizados."}
aHelpEng := {"Defines filter of accounted ","transactions.","Accounted - only accounted provision ","transactions are displayed.","Not Accounted - only not accounted ","provision transactions are displayed.","Both - all transactions are printed, ","accounted are not."}
PutSX1(cPerg,"13","Filtra Contabilizados" , "¿Filtra Contabilizados", "Filter Accounted Ones","mv_chd","N",1,0,1,"C","","","","S","mv_par13","Todos","Todos","All","","Contabilizados","Contabilizados","Accounted","Não Contabiliz.","No Contabiliz.","Do Not Account","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp("P."+cPerg+"13.",aHelpPor,aHelpEng,aHelpSpa,.T.)  

//Correcao para ajuste da pergunta 03
dbSelectArea("SX1")                
dbSetOrder(1)
If MsSeek(Padr("ATFR490",nTamPerg)+"03") .and. SX1->X1_TIPO = 'C'
	RecLock("SX1",.F.)
	SX1->X1_TIPO := 'N'
	MsUnlock()
Endif

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Afr490Per  ³ Autor ³Mauricio Pequim Jr.  ³ Data ³ 09/11/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Transforma o periodo de AnoMes em MesAno                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATFR490                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Afr490Per(cPeriod)

Local cMesAno := ""

//cPeriod = AnoMes (AAAAMM)
//Transformo em MesAno(MMAAAA)
cMesAno := Substr(cPeriod,5,2)+Substr(cPeriod,1,4)

Return cMesAno


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Afr490DSC  ³ Autor ³Mauricio Pequim Jr.  ³ Data ³ 09/11/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a descricao da ocorrencia                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATFR490                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Afr490DSC( cOcor )

Local cDescOcor := ""

DEFAULT cOcor = ""

If cOcor == '1'
	cDescOcor := STR0019		//Sim
ElseIf cOcor == '2'
	cDescOcor := STR0021		//Revisado
Else
	cDescOcor := STR0020		//Nao	
Endif

Return cDescOcor




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AFR490STAT  ºAutor ³Mauricio Pequim Jr. º Data ³ 31/07/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Combo box dos campos de Status do controle de provisao     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AFR490STAT(cCodStatus)

Local cStatus := ""

DEFAULT cCodStatus := ""

cStatus := "0="+STR0022 +";" //"Gerado"
cStatus += "1="+STR0023 +";" //"Atualizado"
cStatus += "2="+STR0024 +";" //"Efetivado"
cStatus += "3="+STR0021 +";" //"Revisado"
cStatus += "A="+STR0025      //"Realização Pendente"

//Utilizado apenas para o retorno da descricao do Status
If !Empty(cCodStatus)

	If Len(aStatus) == 0	
		aStatus := STRTOKARR(cStatus,";")
	Endif

	If (nPos := Ascan(aStatus,{|aCod| Substr(aCod,1,1) == Alltrim(cCodStatus)}) ) > 0
		cStatus := Alltrim(Substr(aStatus[nPos],3))
	Endif
Endif

Return cStatus

