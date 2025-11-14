#INCLUDE "PROTHEUS.CH"
#INCLUDE "MNTR205.ch"

#DEFINE _nVERSAO 10 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTR205  ³ Autor ³ Vitor Emanuel Batista ³ Data ³13/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de Check List Padrao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Manutencao de Ativos                                       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                      
Function MNTR205(cCODFAM,cTIPMOD,cSEQFAM)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)
Local lSeqFam := NGCADICBASE("TTD_SEQFAM","A","TTD",.F.)
Default cSEQFAM := ""

Private cPerg := 'MNT205    '
Private cSEQFML := cSEQFAM

dbSelectArea("SX1")
dbSetOrder(1)
If !dbSeek(cPerg+"01")   

	aPerg := {}

	aAdd(aPerg, {STR0001,"C",06,0,"If(Empty(mv_par01),.t.,ExistCpo('ST6',mv_par01))","ST6","G"})  //"De Familia      ?"
	aAdd(aPerg, {STR0002,"C",06,0,"If(Atecodigo('ST6',mv_par01,mv_par02,1),.T.,.F.)","ST6","G"}) 	  //"Ate Familia     ?"
	aAdd(aPerg, {STR0003,"C",10,0,'If(Empty(mv_par03),.t.,EXISTCPO("TQR",MV_PAR03))' ,"TQR","G"})  //"De Tipo Modelo ?"
	aAdd(aPerg, {STR0031,"C",10,0,'If(Atecodigo("TQR",mv_par03,mv_par04,1),.T.,.F.)' ,"TQR","G"}) 	//"Ate Tipo Modelo ?"
	aAdd(aPerg, {STR0004,"N",01,0,"NaoVazio()","   ","C",STR0005,STR0006}) //"Tipo de Impressao  ?"###"Em Disco"###"Via Spool"
	NgChkSx1(cPerg,aPerg)

Endif
  
If (cCODFAM <> Nil) .And. (cTIPMOD <> Nil)
	MV_PAR01 := cCODFAM
	MV_PAR02 := cCODFAM	
	MV_PAR03 := cTIPMOD
	MV_PAR04 := cTIPMOD
	MV_PAR05 := 1
Else
	If !Pergunte(cPerg,.t.)
		Return
	EndIf
Endif    

RptStatus({|lEnd| MNT205R(),STR0007,STR0008 }) //"Check-List"###"Imprimindo..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNT205R   ³ Autor ³Vitor Emanuel Batista  ³ Data ³13/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT205R()
Private oPrint
Private lin := 0
Private oFont08,oFont09,oFont10,oFont11,oFont12,oFont13,oFont14

oFont07  := TFont():New("Arial",07,07,,.F.,,,,.F.,.F.)
oFont08  := TFont():New("Arial",08,08,,.F.,,,,.F.,.F.)
oFont09  := TFont():New("Arial",09,09,,.F.,,,,.F.,.F.)
oFont09B := TFont():New("Arial",09,09,,.T.,,,,.F.,.F.)
oFont09s := TFont():New("Arial",09,09,,.T.,,,,.T.,.T.)
oFont10  := TFont():New("Arial",10,10,,.F.,,,,.F.,.F.)
oFont10s := TFont():New("Arial",10,10,,.F.,,,,.F.,.T.)
oFont11  := TFont():New("Arial",11,11,,.T.,,,,.F.,.F.)

oPrint	:= TMSPrinter():New(OemToAnsi(STR0010))  //"Check List"
oPrint:Setup()

R205Imp(oPrint)
If Mv_par05 == 2
	oPrint:Print()
Else
	oPrint:Preview()
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R205Imp  ³ Autor ³Vitor Emanuel Batista  ³ Data ³12/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao do Relatorio                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R205Imp(oPrint)      
Local lAlta, lMedia, lBaixa
Local lEntrou := .F.
Local lSeqFam := NGCADICBASE("TTD_SEQFAM","A","TTD",.F.)
Local cKeyTTE, cKeyETA 
Local cWhileTTE, cWhileETA
Local nOrd    := If(lSeqFam,3,1)
cFileLogo := NGLOCLOGO()

Store .F. to lAlta, lMedia, lBaixa

Private nPag
dbSelectArea("TTD")
DbGoTop()
SetRegua(LastRec())
While !Eof()
	
    IncRegua()
	
	cKeyTTE   := TTD->TTD_CODFAM+TTD->TTD_TIPMOD
	cKeyETA   := TTD->TTD_CODFAM+TTD->TTD_TIPMOD
	
    cWhileTTE := "TTE->TTE_FILIAL+TTE->TTE_CODFAM+TTE->TTE_TIPMOD"
    cWhileETA := "TTE->TTE_FILIAL+TTE->TTE_CODFAM+TTE->TTE_TIPMOD"
    
    If lSeqFam
    	cKeyETA   := TTD_CODFAM+TTD_TIPMOD+TTD_SEQFAM
    	cWhileETA := "TTE_FILIAL+TTE_CODFAM+TTE_TIPMOD+TTE_SEQFAM"
    EndIf
	
	If !Empty(cSEQFML)
		If TTD->TTD_CODFAM < MV_PAR01 .Or. TTD->TTD_CODFAM > MV_PAR02 .Or. ;
		   TTD->TTD_TIPMOD < MV_PAR03 .Or. TTD->TTD_TIPMOD > MV_PAR04 .Or. ;
		   (lSeqFam .And. TTD->TTD_SEQFAM != cSEQFML)
		   dbSelectArea("TTD")
		   dbSkip()
		   Loop
		EndIf
	Else
		If TTD->TTD_CODFAM < MV_PAR01 .Or. TTD->TTD_CODFAM > MV_PAR02 .Or. ;
		   TTD->TTD_TIPMOD < MV_PAR03 .Or. TTD->TTD_TIPMOD > MV_PAR04		 
		   dbSelectArea("TTD")
		   dbSkip()
		   Loop
		EndIf
	EndIf	
	
	cKeyTTE   += If(lSeqFam,TTD->TTD_SEQFAM,"")
	cWhileTTE += If(lSeqFam," + TTE->TTE_SEQFAM","")
	
	lEntrou := .T.
	nPag := 0
	oPrint:StartPage()
	nPag ++
	lin := 100
	
	If File(cFileLogo)
		oPrint:SayBitMap(100,100,cFileLogo,250,120)
	EndIf
	
	oPrint:Say(lin+40,1050,STR0010,oFont11) //"CHECK LIST"
	oPrint:Say(lin+10,2120,STR0011 + cValToChar(nPag),oFont07) //"PÁG.:   "
	oPrint:Say(lin+45,2120,STR0012 + cValToChar(Date()),oFont07) //"DATA.: "
 	oPrint:Say(lin+80,2120,STR0013 + Time(),oFont07) //"HORA.: "
			 
	lin := 220 
	oPrint:Line(lin,100,lin,2300)
	
	lin += 120 
	oPrint:Say(lin,130,STR0014,oFont09B)  //"Família.:"
	oPrint:Say(lin,300,TTD->TTD_CODFAM  + ' - ' + NGSEEK("ST6",TTD->TTD_CODFAM,1,"T6_NOME"),oFont10)
	If(lSeqFam,oPrint:Say(lin,1250,STR0033,oFont09B),"")  //"Sequência.:"
	If(lSeqFam,oPrint:Say(lin,1420,TTD->TTD_SEQFAM,oFont10),"")
	oPrint:Say(lin+100,130,STR0015,oFont09B)  //"Modelo.:"
	oPrint:Say(lin+100,300,TTD->TTD_TIPMOD + ' - ' + NGSEEK("TQR",TTD->TTD_TIPMOD,1,"TQR_DESMOD"),oFont10)	
	
	lin += 200 
	
	oPrint:Say(lin,130,STR0016,oFont09B)  //"Executante.:"
	oPrint:Line(lin+30,300,lin+30,1040)
	oPrint:Say(lin,1060,STR0017,oFont09B)  //"Assinatura.:"
	oPrint:Line(lin+30,1230,lin+30,1660)
	oPrint:Say(lin,1680,Capital(STR0012),oFont09B)  //"Data.:"
	oPrint:Say(lin,1785,"_____/_____/_____",oFont08)	
	oPrint:Say(lin,2060,STR0018,oFont09B)  //"Hora.:"
	
	lin += 100
	oPrint:Say(lin,130,STR0019,oFont09B)  //"Bem.:"
	oPrint:Line(lin+30,300,lin+30,800)
	If GetNewPar('MV_NGMNTFR','N') == 'S'
		oPrint:Say(lin,820,STR0020,oFont09B)  //"Placa.:"
		oPrint:Line(lin+30,940,lin+30,1230)
		oPrint:Say(lin,1250,STR0021,oFont09B)  //"Contador 1.:"
		oPrint:Line(lin+30,1420,lin+30,1750)
		oPrint:Say(lin,1770,STR0022,oFont09B) 	 //"Contador 2.:"
		oPrint:Line(lin+30,1940,lin+30,2250)
	Else
		oPrint:Say(lin,820,STR0021,oFont09B)  //"Contador 1.:"
		oPrint:Line(lin+30,990,lin+30,1320)
		oPrint:Say(lin,1340,STR0022,oFont09B) 	 //"Contador 2.:"
		oPrint:Line(lin+30,1510,lin+30,1820)
	Endif
	
	lin += 150
	oPrint:Say(lin,130,STR0023,oFont09B)  //"Obs.:"
	
	lin += 50
	oPrint:Line(lin,300,lin,2250)
	oPrint:Line(lin+70,300,lin+70,2250)
	oPrint:Line(lin+140,300,lin+140,2250)	
	oPrint:Line(lin+210,300,lin+210,2250)
	     
	dbSelectArea("TTE")
	dbSetOrder(nOrd)
	dbSeek(xFilial("TTE")+cKeyTTE)
	While !Eof() .And. xFilial("TTE") + cKeyTTE == &cWhileTTE
		If !Empty(TTE->TTE_ALTA)
			lAlta := .T.
		EndIf
		If !Empty(TTE->TTE_MEDIA)
			lMedia := .T.
		Endif
		If !Empty(TTE->TTE_BAIXA)
			lBaixa := .T.
		EndIf	
		
		dbSelectArea("TTE")
		dbSkip()		
	End           
	
	lin += 310
	oPrint:Say(lin,1770,STR0027,oFont09B) //"Criticidade"
	lin += 50
	oPrint:Say(lin,130,STR0024,oFont09B) //"Problema"
	oPrint:Say(lin,300,STR0025,oFont09B) //"Etapa"
	oPrint:Say(lin,500,STR0026,oFont09B) //"Descrição Etapa"
	
	oPrint:Say(lin,1600,STR0028,oFont09B) //"Alta"
	oPrint:Say(lin,1800,STR0029,oFont09B) //"Média"
	oPrint:Say(lin,2000,STR0030,oFont09B) //"Baixa"
	oPrint:Line(lin+50,100,lin+50,2300)  
	oPrint:Line(lin+52,100,lin+52,2300)  

	dbSelectArea("TTE")
	dbSetOrder(nOrd)
	dbSeek(xFilial("TTE")+cKeyETA)
	While !Eof() .And. xFilial("TTE") + cKeyETA == &cWhileETA
		
		Somalinha(100,.T.)
		oPrint:Box(lin,160,lin+35,210)
		oPrint:Say(lin,300,TTE->TTE_ETAPA,oFont09)
		oPrint:Say(lin,500,Substr(NGSEEK("TPA",TTE->TTE_ETAPA,1,"TPA_DESCRI"),1,50),oFont09)
		
		If !Empty(TTE->TTE_ALTA)
			oPrint:Box(lin,1600,lin+35,1650)
		EndIf
		If !Empty(TTE->TTE_MEDIA)
			oPrint:Box(lin,1810,lin+35,1860)
		Endif
		If !Empty(TTE->TTE_BAIXA)
			oPrint:Box(lin,2010,lin+35,2060)
		EndIf
		
		dbSelectArea("TTE")
		dbSkip()
	End

	oPrint:EndPage()
	
	dbSelectArea("TTD")
	dbSkip()
EndDo

If !lEntrou
	MsgStop(STR0009,STR0032) //"Relatório sem dados."###"Atenção"
	Return .F.
EndIf
Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SOMALINHA ³ Autor ³Vitor Emanuel Batista  ³ Data ³13/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao do Relatorio                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Somalinha(nLinhas,lLinFim)

If lLinFim == Nil
	lLinFim := .t.
EndIf

If nLinhas == Nil
	Lin += 50
Else
	Lin += nLinhas
EndIf

If lin > 3100
	If lLinFim
		oPrint:Line(lin,100,lin,2300)
	Endif
	oPrint:EndPage()
	oPrint:StartPage()
	nPag++
	lin := 100
	
	If File(cFileLogo)
		oPrint:SayBitMap(100,100,cFileLogo,250,120)
	EndIf
	
	oPrint:Say(lin+40,1000,STR0010,oFont11) //"CHECK LIST"
	oPrint:Say(lin+10,2120,STR0011 + cValToChar(nPag),oFont07) //"PÁG.:   "
	oPrint:Say(lin+45,2120,STR0012 + cValToChar(Date()),oFont07) //"DATA.: "
 	oPrint:Say(lin+80,2120,STR0013 + Time(),oFont07) //"HORA.: "		 
 	
	lin := 220 
	oPrint:Line(lin,100,lin,2300)
	lin += 100 
EndIf
