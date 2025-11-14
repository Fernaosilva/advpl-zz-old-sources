#INCLUDE "Protheus.ch"
#INCLUDE "CCTR022.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR022   ³ Rev.  ³ Edson Maricate        ³ Data ³ 07/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao das Composicoes Unitarias do Banco de Composicoes ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CCTR022()
Local aArea		:= GetArea()
Local lOk		:= .F.
Local nRecAK1

Private nLin	:= 5000
Private cRevisa

oPrint := PcoPrtIni("Composicoes" ,,2,,@lOk,"CCR022") 

If lOk
	RptStatus( {|lEnd| CCTR022Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
	
Return


Static Function CCTR022Imp(lEnd,oPrint)

Local nCustoD	:= 0
Local cTrunca	:= alltrim(str(MV_PAR03))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime os dados da composicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(AE1->(LastRec()))

dbSelectArea("AE1")       
dbSetOrder(1)
ProcRegua(AE1->(RecCount()))
MsSeek(xFilial("AE1")+Mv_Par01,.T.)
While !Eof() .And. AE1->AE1_FILIAL == xFilial("AE1") .And. AE1->AE1_COMPOS >= Mv_Par01 .And. AE1->AE1_COMPOS <= Mv_Par02
	nCustoD:= ExecTemplate("CCTAE1CALC",.F.,.F.,{AE1->AE1_COMPOS,cTrunca})
	If PcoPrtLim(nLin)
		nLin := 200
		PcoPrtCab(oPrint)			
		PcoPrtCol({20,370,1600,1700,1950,2250},.T.,2)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE1_COMPOS")
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE1_DESCRI")
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE1_UM")
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,,oPrint,6,1,RGBConv(230,230,230),,,"AE1_ULTATU")
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Custo Unitario",oPrint,2,1,RGBConv(230,230,230),,.T.)
		nLin+=90
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_CODIGO,oPrint,4,2,/*RgbColor*/,STR0007)  //"*** CANCELADO PELO OPERADOR ***"
	   Exit
	EndIf
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AE1->AE1_COMPOS,oPrint,1,2,/*RgbColor*/,,,"AE1_COMPOS")
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,AE1->AE1_DESCRI,oPrint,1,2,/*RgbColor*/,,,"AE1_DESCRI")
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,AE1->AE1_UM,oPrint,1,2,/*RgbColor*/,,,"AE1_UM")
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,DTOC(AE1->AE1_ULTATU),oPrint,1,2,/*RgbColor*/,,,"AE1_ULTATU")
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,nCustoD,oPrint,1,2,/*RgbColor*/,,.T.,"AE1_CUSTO")
	nLin+=40
	dbSelectArea("AE1")
	dbSkip()
	IncRegua()
End

Return