#include "protheus.ch"
#INCLUDE "TOPCONN.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  TFACC06 ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 11/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posicao a Receber                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TFACC06()

SetPrvt("CIMPNORM,CIMPREDU,CIMPON,CIMPOFF,cPerg")
SetPrvt("PAG,cString,lAbortPrint,NLIN,NOMEPROG")
SetPrvt("WNREL,CDESC1,CDESC2,CDESC3,LHABILDICT,AORDEMINDEX")
SetPrvt("LHABILCOMPR,CTAMRELATO,ARETURN,NLASTKEY,CCABEC1,CCABEC2")
SetPrvt("NomeProg,nTipo")
SetPrvt("aVetor")
Private oFont:=TFont():New( "Mono AS", 6, 15 )
//DEFINE FONT oFont1 NAME "Times New Roman" SIZE 5,15
ChkTemplate("FAC")

cTitulo 	:= "Posicao a Receber"
nDiasMes	:= {"31","28","31","30","31","30","31","31","30","31","30","31"}
nAquiMes	:= 0 // Aquisicoes no mes
nCheDev		:= 0 // cheques devolvidos
nOutros		:= 0 // outros
nTotAqui   	:= 0 // total de aquisicoes no mes
nPAquiMes	:= 0 // % de aquisicoes no mes
nPCheDev	:= 0 // % cheques devolvidos
nPOtros		:= 0 // % outros
nPTotAqui  	:= 0 // % total de aquisicoes no mes


nTotDup		:= 0 // total de duplicatas
nTotChe		:= 0 // total de cheques
nTotRec   	:= 0 // total posicao geral a receber
nPTotDup	:= 0 // % de duplicatas
nPTotChe	:= 0 // % de cheques
nPTotRec  	:= 0 // % posicao geral a receber


nVenAT05:= 0 // total ate 05 dias cheques
nVen0610:= 0 // total de 06 a 10 cheques
nVen1120:= 0 // total de 11 a 20 cheques
nVen2130:= 0 // total de 21 a 30 cheques
nVen3145:= 0 // total de 31 a 45 cheques
nVen4660:= 0 // total de 46 a 60 cheques
nVen6190:= 0 // total de 61 a 90 cheques
nVenAC90:= 0 // total acima de 90 dias cheques
nVenAT05B:= 0 // total ate 05 dias duplicata
nVen0610B:= 0 // total de 06 a 10 duplicata
nVen1120B:= 0 // total de 11 a 20 duplicata
nVen2130B:= 0 // total de 21 a 30 duplicata
nVen3145B:= 0 // total de 31 a 45 duplicata
nVen4660B:= 0 // total de 46 a 60 duplicata
nVen6190B:= 0 // total de 61 a 90 duplicata
nVenAC90B:= 0 // total acima de 90 dias duplicata
nVenChe  := 0 // total titulos a vencer cheque
nVenDup  := 0 // total titulos a vencer duplicata
nPVenAT05:= 0 // % ate 05 dias
nPVen0610:= 0 // % de 06 a 10
nPVen1120:= 0 // % de 11 a 20
nPVen2130:= 0 // % de 21 a 30
nPVen3145:= 0 // % de 31 a 45
nPVen4660:= 0 // % de 46 a 60
nPVen6190:= 0 // % de 61 a 90
nPVenAC90:= 0 // % acima de 90 dias
nPerVen  := 0 // % titulos a vencer


nVcdAT05:= 0 // total ate 05 dias cheque
nVcd0610:= 0 // total de 06 a 10 cheque
nVcd1120:= 0 // total de 11 a 20 cheque
nVcd2130:= 0 // total de 21 a 30 cheque
nVcd3145:= 0 // total de 31 a 45 cheque
nVcd4660:= 0 // total de 46 a 60 cheque
nVcd6190:= 0 // total de 61 a 90 cheque
nVcdAC90:= 0 // total acima de 90 dias
nVcdChe := 0 // total titulos vencidos cheque
nVcdDup := 0 // total titulos vencidos duplicata
nVcdAT05B:= 0 // total ate 05 dias duplicata
nVcd0610B:= 0 // total de 06 a 10 duplicata
nVcd1120B:= 0 // total de 11 a 20 duplicata
nVcd2130B:= 0 // total de 21 a 30 duplicata
nVcd3145B:= 0 // total de 31 a 45 duplicata
nVcd4660B:= 0 // total de 46 a 60 duplicata
nVcd6190B:= 0 // total de 61 a 90 duplicata
nVcdAC90B:= 0 // total acima de 90 dias duplicata
nPVcdAT05:= 0 // % ate 05 dias
nPVcd0610:= 0 // % de 06 a 10
nPVcd1120:= 0 // % de 11 a 20
nPVcd2130:= 0 // % de 21 a 30
nPVcd3145:= 0 // % de 31 a 45
nPVcd4660:= 0 // % de 46 a 60
nPVcd6190:= 0 // % de 61 a 90
nPVcdAC90:= 0 // % acima de 90 dias
nPerVcd := 0 // % titulos vencidos
nTotGer := 0


// Colunas da tela
nC1 := 65
nC2 := 110 
nC3 := 265
nC4 := 310


nOpca	:= 2
//DEFINE MSDIALOG oDlg TITLE OemToAnsi(cTitulo) From 3,0 to 30,100 FONT oFont1 of oMainWnd
DEFINE MSDIALOG oDlg TITLE OemToAnsi(cTitulo) From 3,0 to 28,100 of oMainWnd
@  030,010 SAY OemtoAnsi("Aquisicoes no Mes") OF oDlg PIXEL COLOR CLR_BLUE
@  030,nC1 MSGET oAquiMes VAR nAquiMes PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  030,156 MSGET oPAquiMes VAR nPAquiMes PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  040,010 SAY OemtoAnsi("Cheque Devolvido") OF oDlg PIXEL COLOR CLR_BLUE
@  040,nC1 MSGET oCheDev VAR nCheDev PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  040,156 MSGET oPCheDev VAR nPCheDev  PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  050,010 SAY OemtoAnsi("Outros") OF oDlg PIXEL COLOR CLR_BLUE
@  050,nC1 MSGET oOutros VAR nOutros PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  050,156 MSGET oPOtros VAR nPOtros  PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  060,010 SAY OemtoAnsi("Total") OF oDlg PIXEL COLOR CLR_BLUE
@  060,nC1 MSGET oTotAqui VAR nTotAqui PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  060,156 MSGET oPTotAqui VAR nPTotAqui PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  020,005 TO 075,190 LABEL OemtoAnsi("TITULOS INCLUIDOS NO MES") OF oDlg PIXEL

@  030,210 SAY OemtoAnsi("Duplicatas") OF oDlg PIXEL COLOR CLR_BLUE
@  030,nC4 MSGET oTotDup  VAR nTotDup  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  030,356 MSGET oPTotDup VAR nPTotDup PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  040,210 SAY OemtoAnsi("Cheques") OF oDlg PIXEL COLOR CLR_BLUE
@  040,nC4 MSGET oTotChe  VAR nTotChe  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  040,356 MSGET oPTotChe VAR nPTotChe PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  060,210 SAY OemtoAnsi("Total") OF oDlg PIXEL COLOR CLR_BLUE
@  060,nC4 MSGET oTotRec  VAR nTotRec  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  060,356 MSGET oPTotRec VAR nPTotRec PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  020,195 TO 075,390 LABEL OemtoAnsi("POSICAO GERAL A RECEBER") OF oDlg PIXEL

@  090,010 SAY OemtoAnsi("Ate 5 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  090,nC1 MSGET oVenAT05  VAR nVenAT05  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  090,nC2 MSGET oVenAT05B VAR nVenAT05B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  090,156 MSGET oPVenAT05 VAR nPVenAT05 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  100,010 SAY OemtoAnsi("6 a 10 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  100,nC1 MSGET oVen0610  VAR nVen0610  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  100,nC2 MSGET oVen0610B VAR nVen0610B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  100,156 MSGET oPVen0610 VAR nPVen0610 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  110,010 SAY OemtoAnsi("11 a 20 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  110,nC1 MSGET oVen1120  VAR nVen1120  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  110,nC2 MSGET oVen1120B VAR nVen1120B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  110,156 MSGET oPVen1120 VAR nPVen1120 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  120,010 SAY OemtoAnsi("21 a 30 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  120,nC1 MSGET oVen2130  VAR nVen2130  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  120,nC2 MSGET oVen2130B VAR nVen2130B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  120,156 MSGET oPVen2130 VAR nPVen2130 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  130,010 SAY OemtoAnsi("31 a 45 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  130,nC1 MSGET oVen3145  VAR nVen3145  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  130,nC2 MSGET oVen3145B VAR nVen3145B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  130,156 MSGET oPVen3145 VAR nPVen3145 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  140,010 SAY OemtoAnsi("46 a 60 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  140,nC1 MSGET oVen4660  VAR nVen4660  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  140,nC2 MSGET oVen4660B VAR nVen4660B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  140,156 MSGET oPVen4660 VAR nPVen4660 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  150,010 SAY OemtoAnsi("61 a 90 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  150,nC1 MSGET oVen6190  VAR nVen6190  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  150,nC2 MSGET oVen6190B VAR nVen6190B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  150,156 MSGET oPVen6190 VAR nPVen6190 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  160,010 SAY OemtoAnsi("Acima de 90 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  160,nC1 MSGET oVenAC90  VAR nVenAC90  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  160,nC2 MSGET oVenAC90B VAR nVenAC90B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  160,156 MSGET oPVenAC90 VAR nPVenAC90 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  170,010 SAY OemtoAnsi("Total") OF oDlg PIXEL COLOR CLR_BLUE
@  170,nC1 MSGET oVenChe  VAR nVenChe PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  170,nC2 MSGET oVenDup  VAR nVenDup PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  170,156 MSGET oPerVen  VAR nPerVen PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  080,005 TO 185,190 LABEL OemtoAnsi("TITULOS A VENCER                Cheques            Duplicatas") OF oDlg PIXEL


@  090,210 SAY OemtoAnsi("Ate 5 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  090,nC3 MSGET oVcdAT05  VAR nVcdAT05  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  090,nC4 MSGET oVcdAT05B VAR nVcdAT05B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  090,356 MSGET oPVcdAT05 VAR nPVcdAT05 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  100,210 SAY OemtoAnsi("6 a 10 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  100,nC3 MSGET oVcd0610  VAR nVcd0610  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  100,nC4 MSGET oVcd0610B VAR nVcd0610B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  100,356 MSGET oPVcd0610 VAR nPVcd0610 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  110,210 SAY OemtoAnsi("11 a 20 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  110,nC3 MSGET oVcd1120  VAR nVcd1120  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  110,nC4 MSGET oVcd1120B VAR nVcd1120B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  110,356 MSGET oPVcd1120 VAR nPVcd1120 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  120,210 SAY OemtoAnsi("21 a 30 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  120,nC3 MSGET oVcd2130  VAR nVcd2130  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  120,nC4 MSGET oVcd2130B VAR nVcd2130B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  120,356 MSGET oPVcd2130 VAR nPVcd2130 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  130,210 SAY OemtoAnsi("31 a 45 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  130,nC3 MSGET oVcd3145  VAR nVcd3145  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  130,nC4 MSGET oVcd3145B VAR nVcd3145B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  130,356 MSGET oPVcd3145 VAR nPVcd3145 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  140,210 SAY OemtoAnsi("46 a 60 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  140,nC3 MSGET oVcd4660  VAR nVcd4660  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  140,nC4 MSGET oVcd4660B VAR nVcd4660B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  140,356 MSGET oPVcd4660 VAR nPVcd4660 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  150,210 SAY OemtoAnsi("61 a 90 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  150,nC3 MSGET oVcd6190  VAR nVcd6190  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  150,nC4 MSGET oVcd6190B VAR nVcd6190B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  150,356 MSGET oPVcd6190 VAR nPVcd6190 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  160,210 SAY OemtoAnsi("Acima de 90 dias") OF oDlg PIXEL COLOR CLR_BLUE
@  160,nC3 MSGET oVcdAC90  VAR nVcdAC90  PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  160,nC4 MSGET oVcdAC90B VAR nVcdAC90B PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  160,356 MSGET oPVcdAC90 VAR nPVcdAC90 PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  170,210 SAY OemtoAnsi("Total") OF oDlg PIXEL COLOR CLR_BLUE
@  170,nC3 MSGET oVcdChe VAR nVcdChe PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  170,nC4 MSGET oVcdDup VAR nVcdDup PICTURE "@E 999,999,999.99" SIZE 45,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  170,356 MSGET oPerVcd VAR nPerVcd PICTURE "999.99" SIZE 20,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
@  080,195 TO 185,390 LABEL OemtoAnsi("TITULOS VENCIDOS                      Cheques             Duplicatas") OF oDlg PIXEL

@ 178, 405 BTNBMP oBtn01 RESOURCE  "BOTTOM" OF oDlg PIXEL SIZE 10, 18 ACTION ExibeTit(1) WHEN (nVcdAT05+nVcdAT05B)>0
@ 198, 405 BTNBMP oBtn02 RESOURCE  "BOTTOM" OF oDlg PIXEL SIZE 10, 18 ACTION ExibeTit(2) WHEN (nVcd0610+nVcd0610B)>0
@ 218, 405 BTNBMP oBtn03 RESOURCE  "BOTTOM" OF oDlg PIXEL SIZE 10, 18 ACTION ExibeTit(3) WHEN (nVcd1120+nVcd1120B)>0
@ 238, 405 BTNBMP oBtn04 RESOURCE  "BOTTOM" OF oDlg PIXEL SIZE 10, 18 ACTION ExibeTit(4) WHEN (nVcd2130+nVcd2130B)>0
@ 258, 405 BTNBMP oBtn05 RESOURCE  "BOTTOM" OF oDlg PIXEL SIZE 10, 18 ACTION ExibeTit(5) WHEN (nVcd3145+nVcd3145B)>0
@ 278, 405 BTNBMP oBtn06 RESOURCE  "BOTTOM" OF oDlg PIXEL SIZE 10, 18 ACTION ExibeTit(6) WHEN (nVcd4660+nVcd4660B)>0
@ 298, 405 BTNBMP oBtn07 RESOURCE  "BOTTOM" OF oDlg PIXEL SIZE 10, 18 ACTION ExibeTit(7) WHEN (nVcd6190+nVcd6190B)>0
@ 318, 405 BTNBMP oBtn08 RESOURCE  "BOTTOM" OF oDlg PIXEL SIZE 10, 18 ACTION ExibeTit(8) WHEN (nVcdAC90+nVcdAC90)>0

//@  200,010 SAY OemtoAnsi("Total Geral") OF oDlg PIXEL COLOR CLR_BLUE
//@  200,160 SAY nTotGer PICTURE "@E 999,999,999.99" OF oDlg PIXEL COLOR CLR_BLUE
//@  190,005 TO 220,190 LABEL OemtoAnsi("") OF oDlg PIXEL

Inicia()
ACTIVATE MSDIALOG oDlg ON INIT EnFacc06(oDlg,{||nOpca := 1,oDlg:End()},{||nOpca := 2,oDlg:End() }) CENTER


return()





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Inicia   ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 11/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicia processamento do financeiro                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Inicia
lEnd   := .F.
bBloco := { |lEnd| Processa() }
MsAguarde(bBloco,"Aguarde","Gerando Posicao a Receber",.F.)
return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Processa ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 11/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Processa

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Titulos adiquiridos no mes           ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsProcTxt("Titulos adquiridos no mes")
DbSelectArea("SE1")  // Receber
DbSetOrder(6)		 // E1_FILIAL+DTOS(E1_EMISSAO)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA

nDias   := 0 // dias de atraso ou a vencer
cDaEmis := alltrim(str(year(DDATABASE)) + strzero(month(DDATABASE),2) + "01") // Data Inicial do Mes
cUltDia := IF(month(DDATABASE) == 2 .AND. MOD(year(DDATABASE),4)==0,"29",nDiasMes[month(DDATABASE)])
cAtEmis := alltrim(str(year(DDATABASE)) + strzero(month(DDATABASE),2) + cUltDia) // Data Final do Mes
DbSeek(xFilial("SE1")+cDaEmis,.T.)

DO WHILE dtos(SE1->E1_EMISSAO) >= cDaEmis .and. dtos(SE1->E1_EMISSAO) <= cAtEmis .and. SE1->E1_FILIAL==xFilial("SE1") .and. !eof()
	
	IF SE1->E1_TIPO == "PR " // nao considera os provisorios
		DbSkip()
		LOOP
	ENDIF
	
	nTotAqui += round(SE1->E1_VALOR,2)
	
	IF SE1->E1_PREFIXO#"DEV"
		IF SE1->E1_TIPO == "DP " .OR. SE1->E1_TIPO == "CH "
			nAquiMes	+=  round(SE1->E1_VALOR,2)
		ELSE
			nOutros	+=  round(SE1->E1_VALOR,2)
		ENDIF
	ELSE
		IF SE1->E1_TIPO == "CH "
			nCheDev	+=  round(SE1->E1_VALOR,2)
		ELSE
			nOutros	+=  round(SE1->E1_VALOR,2)
		ENDIF
	ENDIF
	
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Percentuais de aquisicoes            ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPAquiMes   := (nAquiMes*100) / nTotAqui
	nPCheDev 	:= (nCheDev*100)  / nTotAqui
	nPOtros 	:= (nOutros*100)  / nTotAqui
	nPTotAqui 	:= (nTotAqui*100) / nTotAqui
	
	DbSkip()
ENDDO



// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Posicao Geral a Receber/Vencer            ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsProcTxt("Posicao a receber/vencer")

#IFDEF TOP
	// Seleciona titulos em aberto, nao considera provisorios
	cSql := "SELECT SE1.E1_TIPO, SE1.E1_SALDO, SE1.E1_VENCREA, SE1.E1_FILIAL, SE1.E1_STATUS "
	cSql += "FROM "+ RetSqlName("SE1") + " SE1 "
	cSql += "WHERE SE1.E1_SALDO <> 0 AND SE1.E1_TIPO <> 'PR'  AND  "
	cSql += "SE1.E1_FILIAL  = '" + XFILIAL("SE1") + "' AND "
	cSql += "SE1.D_E_L_E_T_ <> '*'"
  	TCQUERY cSql NEW ALIAS "TIT"
	DbSelectArea("TIT")
	DbGoTop()

#ELSE

	DbSelectArea("SE1")
	DBOrderNickName("FACE102")  // STATUS+VENCREA
	DbSeek(xFilial("SE1")+"A")
#ENDIF


//IF E1_STATUS=="A"

 WHILE xFilial("SE1")==E1_FILIAL .AND. E1_STATUS=="A" .and. !EOF()



	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Posicao Geral                             ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotRec += round(E1_SALDO,2)
	nTotGer += round(E1_SALDO,2)
	IF E1_TIPO == "CH " // Cheque
		nTotChe += round(E1_SALDO,2)
	ELSEIF E1_TIPO == "DP " // Duplicata
		nTotDup += round(E1_SALDO,2)
	ENDIF
	
	#IFDEF TOP
		nDias := DDATABASE - STOD(E1_VENCREA)
	#ELSE
		nDias := DDATABASE - E1_VENCREA
	#ENDIF
	IF nDias > 0 // a vencidos
		IF E1_TIPO == "CH " // Cheque
			nVcdChe   += round(E1_SALDO,2)
			
			DO CASE
				
				CASE nDias <= 5
					nVcdAT05 += round(E1_SALDO,2)
				CASE nDias >= 6 .and. nDias <= 10
					nVcd0610 += round(E1_SALDO,2)
				CASE nDias >= 11  .and. nDias <= 20
					nVcd1120 += round(E1_SALDO,2)
				CASE nDias >= 21  .and. nDias <= 30
					nVcd2130 += round(E1_SALDO,2)
				CASE nDias >= 31  .and. nDias <= 45
					nVcd3145 += round(E1_SALDO,2)
				CASE nDias >= 46  .and. nDias <= 60
					nVcd4660 += round(E1_SALDO,2)
				CASE nDias >= 61  .and. nDias <= 90
					nVcd6190 += round(E1_SALDO,2)
				CASE nDias > 90
					nVcdAC90 += round(E1_SALDO,2)
			ENDCASE
		ELSEIF E1_TIPO == "DP " // Duplicata
			nVcdDup   += round(E1_SALDO,2)
			DO CASE
				CASE nDias <= 5
					nVcdAT05B += round(E1_SALDO,2)
				CASE nDias >= 6 .and. nDias <= 10
					nVcd0610B += round(E1_SALDO,2)
				CASE nDias >= 11  .and. nDias <= 20
					nVcd1120B += round(E1_SALDO,2)
				CASE nDias >= 21  .and. nDias <= 30
					nVcd2130B += round(E1_SALDO,2)
				CASE nDias >= 31  .and. nDias <= 45
					nVcd3145B += round(E1_SALDO,2)
				CASE nDias >= 46  .and. nDias <= 60
					nVcd4660B += round(E1_SALDO,2)
				CASE nDias >= 61  .and. nDias <= 90
					nVcd6190B += round(E1_SALDO,2)
				CASE nDias > 90
					nVcdAC90B += round(E1_SALDO,2)
			ENDCASE
		ENDIF
		
		// Percetuais
		nPVcdAT05 := ((nVcdAT05+nVcdAT05B)*100) / (nVcdChe+nVcdDup)
		nPVcd0610 := ((nVcd0610+nVcd0610B)*100) / (nVcdChe+nVcdDup)
		nPVcd1120 := ((nVcd1120+nVcd1120B)*100) / (nVcdChe+nVcdDup)
		nPVcd2130 := ((nVcd2130+nVcd2130B)*100) / (nVcdChe+nVcdDup)
		nPVcd3145 := ((nVcd3145+nVcd3145B)*100) / (nVcdChe+nVcdDup)
		nPVcd4660 := ((nVcd4660+nVcd4660B)*100) / (nVcdChe+nVcdDup)
		nPVcd6190 := ((nVcd6190+nVcd6190B)*100) / (nVcdChe+nVcdDup)
		nPVcdAC90 := ((nVcdAC90+nVcdAC90B)*100) / (nVcdChe+nVcdDup)
		nPerVcd   := ((nVcdChe+nVcdDup)*100)    / (nVcdChe+nVcdDup)
		
		
	ELSE
		// a vencer
		nDias := nDias * -1
		IF E1_TIPO == "CH " // Cheque
			nVenChe   += round(E1_SALDO,2)
			
			DO CASE
				
				CASE nDias <= 5
					nVenAT05 += round(E1_SALDO,2)
				CASE nDias >= 6 .and. nDias <= 10
					nVen0610 += round(E1_SALDO,2)
				CASE nDias >= 11  .and. nDias <= 20
					nVen1120 += round(E1_SALDO,2)
				CASE nDias >= 21  .and. nDias <= 30
					nVen2130 += round(E1_SALDO,2)
				CASE nDias >= 31  .and. nDias <= 45
					nVen3145 += round(E1_SALDO,2)
				CASE nDias >= 46  .and. nDias <= 60
					nVen4660 += round(E1_SALDO,2)
				CASE nDias >= 61  .and. nDias <= 90
					nVen6190 += round(E1_SALDO,2)
				CASE nDias > 90
					nVenAC90 += round(E1_SALDO,2)
			ENDCASE
			
			
		ELSEIF E1_TIPO == "DP " // Duplicata
			nVenDup   += round(E1_SALDO,2)
			
			DO CASE
				CASE nDias <= 5
					nVenAT05B += round(E1_SALDO,2)
				CASE nDias >= 6 .and. nDias <= 10
					nVen0610B += round(E1_SALDO,2)
				CASE nDias >= 11  .and. nDias <= 20
					nVen1120B += round(E1_SALDO,2)
				CASE nDias >= 21  .and. nDias <= 30
					nVen2130B += round(E1_SALDO,2)
				CASE nDias >= 31  .and. nDias <= 45
					nVen3145B += round(E1_SALDO,2)
				CASE nDias >= 46  .and. nDias <= 60
					nVen4660B += round(E1_SALDO,2)
				CASE nDias >= 61  .and. nDias <= 90
					nVen6190B += round(E1_SALDO,2)
				CASE nDias > 90
					nVenAC90B += round(E1_SALDO,2)
			ENDCASE
			
		ENDIF
		
		
	ENDIF
	
	DbSkip()
END

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Percentuais                          ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPVcdAT05 := ((nVcdAT05+nVcdAT05B)*100) / (nVcdChe+nVcdDup)
nPVcd0610 := ((nVcd0610+nVcd0610B)*100) / (nVcdChe+nVcdDup)
nPVcd1120 := ((nVcd1120+nVcd1120B)*100) / (nVcdChe+nVcdDup)
nPVcd2130 := ((nVcd2130+nVcd2130B)*100) / (nVcdChe+nVcdDup)
nPVcd3145 := ((nVcd3145+nVcd3145B)*100) / (nVcdChe+nVcdDup)
nPVcd4660 := ((nVcd4660+nVcd4660B)*100) / (nVcdChe+nVcdDup)
nPVcd6190 := ((nVcd6190+nVcd6190B)*100) / (nVcdChe+nVcdDup)
nPVcdAC90 := ((nVcdAC90+nVcdAC90B)*100) / (nVcdChe+nVcdDup)
nPerVcd   := ((nVcdChe+nVcdDup)*100)    / (nVcdChe+nVcdDup)


nPVenAT05 := ((nVenAT05+nVenAT05B)*100) / (nVenChe+nVenDup)
nPVen0610 := ((nVen0610+nVen0610B)*100) / (nVenChe+nVenDup)
nPVen1120 := ((nVen1120+nVen1120B)*100) / (nVenChe+nVenDup)
nPVen2130 := ((nVen2130+nVen2130B)*100) / (nVenChe+nVenDup)
nPVen3145 := ((nVen3145+nVen3145B)*100) / (nVenChe+nVenDup)
nPVen4660 := ((nVen4660+nVen4660B)*100) / (nVenChe+nVenDup)
nPVen6190 := ((nVen6190+nVen6190B)*100) / (nVenChe+nVenDup)
nPVenAC90 := ((nVenAC90+nVenAC90B)*100) / (nVenChe+nVenDup)
nPerVen   := ((nVenChe+nVenDup)*100)    / (nVenChe+nVenDup)

nPTotDup	:= (nTotDup*100) / nTotRec
nPTotChe	:= (nTotChe*100) / nTotRec
nPTotRec	:= (nTotRec*100) / nTotRec

#IFDEF TOP
	DbSelectArea("TIT")
	DbCloseArea()
#ENDIF

return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ImpFACC06 ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 11/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Posicao a Receber                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpFACC06()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString   	:= "SE1"
Wnrel		:= "TFACC06"
cTitulo     := "Posicao a Receber"
cDesc1  	:= "Emite Posicao a Receber"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.    // habilita dicionario
aOrdemIndex := NIL    // array ordem de indexacao
lHabilCompr := .T.    // habilita compressao
cTamRelato  := "P"    // "P"=80, "M"=132, "G"=220
cPerg := NIL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o Set Default                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReturn                 := { "Branco ", 1,"Financeiro", 2, 2, 1, "",1}
nLastKey                := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o Cabe‡alho do Relatorio                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCabec1		:= "                                              Cheques        Duplicatas   Indice"
cCabec2		:= ""
NomeProg	:= "TFACC06"
nTipo		:= 15
nLin 		:= 80
m_pag      	:= 01
lAbortPrint := .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia Controle Para a Funcao SETPRINT                             ³
//³   nome arq. = arq.principal / nome relat / perg. / 4 x descr.rel .³
//³   dicionario / compr.rel./tamanho                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WNREL := SetPrint(cString,NomeProg,NIL,@cTitulo,cDesc1,cDesc2,cDesc3,lHabilDict,aOrdemIndex,lHabilCompr,cTamRelato)

If nLastKey == 27
	Set Device to Screen
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Device to Screen
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| CImp()},cTitulo)
Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ cImp     ³ Autor ³  Jose Choite Kita Jr  ³ Data ³ 11/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CImp()

IF nLin>58
	nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
	nLin++
ENDIF

@ nLin,000 PSAY "TITULOS INCLUIDOS NO MES"
nLin := nLin + 2
@  nLin,000 PSAY "Aquisicoes no mes"
@  nLin,057 PSAY nAquiMes PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPAquiMes PICTURE "999.99"
nLin++

@  nLin,000 PSAY "Cheque Devolvido"
@  nLin,057 PSAY nCheDev PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPCheDev PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Outros"
@  nLin,057 PSAY nOutros PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPOtros PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Total"
@  nLin,057 PSAY nTotAqui PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPTotAqui PICTURE "999.99"
nLin++
@  nLin,000 PSAY replicate("_",80)
nLin++

@ nLin,000 PSAY "POSICAO GERAL A RECEBER"
nLin := nLin + 2
@  nLin,000 PSAY "Duplicatas"
@  nLin,057 PSAY nTotDup PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPTotDup PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Cheques"
@  nLin,057 PSAY nTotChe PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPTotChe PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Total"
@  nLin,057 PSAY nTotRec PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPTotRec PICTURE "999.99"
nLin++
@  nLin,000 PSAY replicate("_",80)
nLin++

@ nLin,000 PSAY "TITULOS A VENCER"
nLin := nLin + 2
@  nLin,000 PSAY "Vencer ate 5 dias"
@  nLin,038 PSAY nVenAT05 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVenAT05B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVenAT05 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencer de 6 a 10 dias"
@  nLin,038 PSAY nVen0610 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVen0610B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVen0610 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencer de 11 a 20 dias"
@  nLin,038 PSAY nVen1120 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVen1120B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVen1120 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencer de 21 a 30 dias"
@  nLin,038 PSAY nVen2130 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVen2130B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVen2130 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencer de 31 a 45 dias"
@  nLin,038 PSAY nVen3145 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVen3145B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVen3145 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencer de 46 a 60 dias"
@  nLin,038 PSAY nVen4660 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVen4660B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVen4660 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencer de 61 a 90 dias"
@  nLin,038 PSAY nVen6190 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVen6190B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVen6190 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencer acima de 90 dias"
@  nLin,038 PSAY nVenAC90 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVenAC90B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVenAC90 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Total"
@  nLin,038 PSAY nVenChe PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVenDup PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPerVen PICTURE "999.99"
nLin++
@  nLin,000 PSAY replicate("_",80)
nLin++

@ nLin,000 PSAY "TITULOS VENCIDOS"
nLin := nLin + 2
@  nLin,000 PSAY "Vencidos a 5 dias"
@  nLin,038 PSAY nVcdAT05 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVcdAT05B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVcdAT05 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencidos de 6 a 10 dias"
@  nLin,038 PSAY nVcd0610 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVcd0610B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVcd0610 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencidos de 11 a 20 dias"
@  nLin,038 PSAY nVcd1120 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVcd1120B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVcd1120 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencidos de 21 a 30 dias"
@  nLin,038 PSAY nVcd2130 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVcd2130B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVcd2130 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencidos de 31 a 45 dias"
@  nLin,038 PSAY nVcd3145 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVcd3145B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVcd3145 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencidos de 46 a 60 dias"
@  nLin,038 PSAY nVcd4660 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVcd4660B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVcd4660 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencidos de 61 a 90 dias"
@  nLin,038 PSAY nVcd6190 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVcd6190B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVcd6190 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Vencidos acima de 90 dias"
@  nLin,038 PSAY nVcdAC90 PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVcdAC90B PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPVcdAC90 PICTURE "999.99"
nLin++
@  nLin,000 PSAY "Total"
@  nLin,038 PSAY nVcdChe PICTURE "@E 999,999,999.99"
@  nLin,057 PSAY nVcdDup PICTURE "@E 999,999,999.99"
@  nLin,074 PSAY nPerVcd PICTURE "999.99"
nLin++
@  nLin,000 PSAY replicate("_",80)
nLin++


@ nLin,000 PSAY "TOTAL GERAL DE TITULOS/CHEQUES EM ABERTO"
@  nLin,057 PSAY nTotGer PICTURE "@E 999,999,999.99"
nLin++
@  nLin,000 PSAY replicate("_",80)

SET DEVICE TO SCREEN

If aReturn[5] == 1
	Set Printer To
	DbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()
return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ExibeTit ³ Autor ³  Jose Choite Kita Jr  ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibicao de Titulos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ExibeTit(nFaixa)
Local k:=0
Private i:=0

// 1-ATE 5 DIAS
// 2-DE 6 A 10
// 3-DE 11 A 20
// 4-DE 21 A 30
// 5-DE 31 A 45
// 6-DE 46 A 60
// 7-DE 61 A 90
// 8-MAIS DE 90

#IFDEF TOP
	cSql := "SELECT SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, "
	cSql += "SE1.E1_SALDO, SE1.E1_VENCREA, SE1.E1_CLIFAC, SE1.E1_LOJFAC, SE1.E1_CLIENTE, SE1.E1_LOJA, SA1.A1_NOME "
	cSql += "FROM "+ RetSqlName("SE1") + " SE1, "
	cSql += " " + RetSqlName("SA1") + " SA1 "
	cSql += "WHERE SE1.E1_SALDO <> 0 AND SE1.E1_TIPO <> 'PR ' AND "
	cSql += "SE1.E1_CLIENTE = SA1.A1_COD AND "
	cSql += "SE1.E1_LOJA = SA1.A1_LOJA AND "

	IF nFaixa==1
		cSql += "SE1.E1_VENCREA BETWEEN '" + DTOS(DDATABASE-5) + "' AND '" + DTOS(DDATABASE-1) + "' AND "
		cTitulo := "Ate 5 Dias"
	ELSEIF nFaixa==2
		cSql += "SE1.E1_VENCREA BETWEEN '" + DTOS(DDATABASE-10) + "' AND '" + DTOS(DDATABASE-6) + "' AND "
		cTitulo := "De 6 a 10 dias"
	ELSEIF nFaixa==3
		cSql += "SE1.E1_VENCREA BETWEEN '" + DTOS(DDATABASE-20) + "' AND '" + DTOS(DDATABASE-11) + "' AND "
		cTitulo := "De 11 a 20 dias"
	ELSEIF nFaixa==4
		cSql += "SE1.E1_VENCREA BETWEEN '" + DTOS(DDATABASE-30) + "' AND '" + DTOS(DDATABASE-21) + "' AND "
		cTitulo := "De 21 a 30 dias"
	ELSEIF nFaixa==5
		cSql += "SE1.E1_VENCREA BETWEEN '" + DTOS(DDATABASE-45) + "' AND '" + DTOS(DDATABASE-31) + "' AND "
		cTitulo := "De 31 a 45 dias"
	ELSEIF nFaixa==6
		cSql += "SE1.E1_VENCREA BETWEEN '" + DTOS(DDATABASE-60) + "' AND '" + DTOS(DDATABASE-46) + "' AND "
		cTitulo := "De 46 a 60 dias"
	ELSEIF nFaixa==7
		cSql += "SE1.E1_VENCREA BETWEEN '" + DTOS(DDATABASE-90) + "' AND '" + DTOS(DDATABASE-61) + "' AND "
		cTitulo := "De 61 a 90 dias"
	ELSEIF nFaixa==8
		cSql += "SE1.E1_VENCREA <  '" + DTOS(DDATABASE-90) + "' AND "
		cTitulo := "Acima de 90 dias"
	ENDIF
	cSql += "SE1.E1_FILIAL = '" + XFILIAL("SE1") + "' AND "
	cSql += "SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' AND "
	cSql += "SE1.D_E_L_E_T_ <> '*' AND "
	cSql += "SA1.D_E_L_E_T_ <> '*' "
	cSql += "ORDER BY E1_CLIFAC,E1_LOJFAC,E1_CLIENTE,E1_LOJA,E1_VENCREA"
	TCQUERY cSql NEW ALIAS "VIS"
	
	DbSelectArea("VIS")
	DbGoTop()
	cCli := ""
	aVetor  := {} // Vetor de exibicao
	nTotCli := 0  // Total do cliente
	nTotGer := 0  // Total Geral
	WHILE !EOF()
		
		IF cCli#VIS->E1_CLIFAC+VIS->E1_LOJFAC
			cLinha := "Fornecedor: " + POSICIONE("SA2",1,XFILIAL("SA2")+VIS->E1_CLIFAC+VIS->E1_LOJFAC,"A2_NOME")
			aadd(aVetor,cLinha)
			cCli := VIS->E1_CLIFAC+VIS->E1_LOJFAC
		ENDIF
		cLinha := VIS->E1_PREFIXO + "  " + VIS->E1_NUM + "   " + VIS->E1_PARCELA + "     " + VIS->E1_TIPO + "   " + DTOC(STOD(VIS->E1_VENCREA)) + "   " +;
		transform(VIS->E1_SALDO,"@E 9,999,999.99") + " " + str(DDATABASE-STOD(VIS->E1_VENCREA),4) + " " + VIS->A1_NOME
		aadd(aVetor,cLinha)
		nTotCli+=VIS->E1_SALDO
		DbSkip()
		IF cCli#VIS->E1_CLIFAC+VIS->E1_LOJFAC .or. eof()
			aadd(aVetor,"Sub-Total"+space(26)+transform(nTotCli,"@E 999,999,999.99"))
			aadd(aVetor," ") // SALTA LINHA
			nTotGer+=nTotCli
			nTotCli := 0
		ENDIF
	END
	
	DbSelectArea("VIS")
	DbCloseArea()
	
#ELSE
	
	
	aIntData := {{5,1,"De 6 a 10 dias"},{10,6,"De 6 a 10 dias"},{20,11,"De 11 a 20 dias"},;
	{30,21,"De 21 a 30 dias"},{31,45,"De 31 a 45 dias"},{60,46,"De 46 a 60 dias"},;
	{90,61,"De 61 a 90 dias"},{3600,90,"Acima de 90 dias"}}
	
	dDataDe  := dDataBase-aIntData[nFaixa,1]
	dDataAte := dDataBase-aIntData[nFaixa,2]
	cTitulo  := aIntData[nFaixa,3]
	
	
	DbSelectArea("SE1")
	DBOrderNickName("FACE102")  // STATUS+VENCREA
	DbSeek(xFilial("SE1")+"A"+DTOS(dDataDe),.T.)
	
	aTit := {}
	WHILE !EOF() .AND. E1_FILIAL==xFilial("SE1") .AND. E1_STATUS=="A" .AND. E1_VENCREA<=dDataAte
		aadd(aTit,{E1_CLIFAC,E1_LOJFAC,E1_CLIENTE,E1_LOJA,DTOS(E1_VENCREA),E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_SALDO})
		DbSkip()
	END
	asort(aTit,,,{|x,y| x[1]+x[2]+x[3]+x[4]+x[5] < y[1]+y[2]+y[3]+y[4]+y[5]}) // ORDENA
	
	cCli := ""
	aVetor  := {} // Vetor de exibicao
	nTotCli := 0  // Total do cliente
	nTotGer := 0  // Total Geral

	For k := 1 to len(aTit)
		
		IF cCli#aTit[k,1]+aTit[k,2]
			cCli := aTit[k,1]+aTit[k,2]
			cLinha := "Fornecedor: " + POSICIONE("SA2",1,XFILIAL("SA2")+cCli,"A2_NOME")
			aadd(aVetor,cLinha)
		ENDIF
		
		cLinha := aTit[k,6] + "  " + aTit[k,7] + "   " + aTit[k,8] + "     " + aTit[k,9] + "   " + DTOC(STOD(aTit[k,5])) + "   " +;
		transform(aTit[k,10],"@E 9,999,999.99") + " " + str(DDATABASE-STOD(aTit[k,5]),4) + " " + POSICIONE("SA1",1,XFILIAL("SA1")+aTit[k,3]+aTit[k,4],"A1_NOME")
		
		aadd(aVetor,cLinha)
		nTotCli+=aTit[k,10]
		
		if len(aTit)==k
			aadd(aVetor,"Sub-Total"+space(26)+transform(nTotCli,"@E 999,999,999.99"))
			aadd(aVetor," ") // SALTA LINHA
			nTotGer+=nTotCli
			nTotCli := 0
		ELSE
			IF cCli#aTit[k+1,1]+aTit[k+1,2]
				aadd(aVetor,"Sub-Total"+space(26)+transform(nTotCli,"@E 999,999,999.99"))
				aadd(aVetor," ") // SALTA LINHA
				nTotGer+=nTotCli
				nTotCli := 0
			ENDIF
		ENDIF
	NEXT
	
#ENDIF
aadd(aVetor,"Total    "+space(26)+transform(nTotGer,"@E 999,999,999.99"))



nOpca2 := 2
DEFINE MSDIALOG oDlg2 TITLE OemToAnsi("Titulos vencidos "+cTitulo) From 3,0 to 37,86 of oMainWnd
@ 020,005 LISTBOX oLbox FIELDS HEADER;
OemToAnsi("Pref Numero   Par   Tp   Vencimento         Valor Dias Sacado");
//COLOR SIZES 200 SIZE 330,240 OF oDlg2 FONT oFont PIXEL ON 


oLbox:SetArray(aVetor)
oLbox:bLine := { || { aVetor[oLbox:nAt] } }

ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2,{||nOpca2 := 1,oDlg2:End()},{||nOpca2 := 2,oDlg2:End() }) CENTER
oFont:End()

RETURN



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ EnFacc06 ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 15/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Coloca a Enchoicebar na Tela                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function EnFacc06(oDlg,bOk1,bCancel)
Local oBar, bSet6, bSet15, bSet24, lOk, oBtCan, oBtCotB, oBtImp, oBtVdaSim, oBtParc, oBtOK
Local lVolta :=.f.

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg

//DEFINE BUTTON RESOURCE "S4WB005N" OF oBar ACTION NaoDisp() TOOLTIP "Recortar"
//DEFINE BUTTON RESOURCE "S4WB006N" OF oBar ACTION NaoDisp() TOOLTIP "Copiar"
//DEFINE BUTTON RESOURCE "S4WB007N" OF oBar ACTION NaoDisp() TOOLTIP "Colar"
DEFINE BUTTON RESOURCE "S4WB008N" OF oBar GROUP ACTION Calculadora() TOOLTIP "Calculadora..."
//DEFINE BUTTON RESOURCE "S4WB009N" OF oBar ACTION Agenda() TOOLTIP "Agenda..."
//DEFINE BUTTON RESOURCE "S4WB010N" OF oBar ACTION OurSpool() TOOLTIP "Gerenciador de ImpressÆo..."
DEFINE BUTTON RESOURCE "S4WB016N" OF oBar GROUP ACTION HelProg() TOOLTIP "Help de Programa..."

DEFINE BUTTON oBtImp  RESOURCE "IMPRESSAO" OF oBar ACTION (nopca:=0,ImpFACC06())  TOOLTIP "Impressão da Posicao"
oBar:nGroups += 6

/*
DEFINE BUTTON oBtnOk RESOURCE "OK" OF oBar GROUP ;
              ACTION (lLoop:=lVolta,lOk:=EVAL(bOk1)) ;
              TOOLTIP "Ok - <Ctrl-O>"                 
*/            

//SETKEY(15,oBtnOK:bAction)

DEFINE BUTTON oBtnCan RESOURCE "CANCEL" OF oBar ;
       ACTION (lLoop:=.F.,EVAL(bCancel));
       TOOLTIP "Cancelar - <Ctrl-X>"

SETKEY(24,oBtnCan:bAction)

//oDlg:bSet15:=oBtnOk :bAction
oDlg:bSet24:=oBtnCan:bAction
oBar:bRClicked:={||AllwaysTrue()}

RETURN
Return nil


/*
Static Function ButtonOff(bSet15,bSet24,lOk)
DEFAULT lOk := .t.
IF lOk
	SetKey(15,bSet15)
	SetKey(24,bSet24)
Endif

Return .T.