#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATA913.CH"
/*/                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MATA913   ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³SIMPLES FEDERAL - Sistema Integrado de Pagamento de Impostos³±±
±±³          ³e Contribuicoes das ME e EPP                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MATA913()

Local cCadastro := STR0028 //"Apuracao do Simples Federal"
Local aSays		:= {}
Local aButtons	:= {}
Local nOpc	 	:= 0
Local cPerg		:= "MTA913"
Local cTitulo1	:= STR0029 //"Este programa faz a Apura‡„o do Simples Federal, das ME - Microempresas e    "
Local cTitulo2	:= STR0030 //"EPP - Empresas de Pequeno Porte, conforme parƒmetros informados pelo usu rio."
Local cFile		:= "SFCONFIG.CFG"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta Parametro                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX6()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera Temporario                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A913Temp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa grupo de perguntas        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Janela Principal                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSays,OemToAnsi( cTitulo1 ) )
AADD(aSays,OemToAnsi( cTitulo2 ) )
AADD(aButtons, { 4,.T.,{|o| nOpc:=2,o:oWnd:End()} } )		//Inclusao da tabela temporaria
AADD(aButtons, { 1,.T.,{|o| nOpc:=1,o:oWnd:End()} } )
AADD(aButtons, { 2,.T.,{|o| nOpc:=3,o:oWnd:End()} } )
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T.)} } )
FormBatch( cCadastro, aSays, aButtons )
	
Do Case
	Case nOpc == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o Arquivo de Configuracao       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Processa({||A913Proc()})
						
	Case nOpc == 2
		Processa({||A913Cfg()})
	
EndCase

dbSelectArea("TMP")
dbCloseArea()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³A913Proc   ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Processa Simples Federal                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A913Proc()

Local aConfApur	:= {}
Local cLPadSim	:= AllTrim(GetNewPar("MV_LPADSIM",""))
Local cLcPadTit	:= Substr(cLPadSim,1,3)
Local cLcPadExt	:= Substr(cLPadSim,5,3)
Local cImp		:= "SI"		// Simples
Local cImposto	:= "SPF"
Local cNrLivro	:= ""                                      
Local cArqApur 	:= ""
Local cProgram	:= "MATA913"
Local dDtIni	:= Ctod("")
Local dDtFim	:= Ctod("")               
Local dDtVenc	:= Ctod("")
Local lTitulo	:= .F.
Local lLancCont	:= .F.
Local lApur		:= .F.
Local nTotalRB	:= 0		//Total da Receita Bruta Acumulada
Local nRBMensal	:= 0		//Total da Receita Bruta Mensal
Local nVlrDev	:= 0
Local nRegTrib	:= 1
Local nMoeda	:= 0    
Local nAno		:= 0
Local nMes		:= 0           
Local nApuracao	:= 0                          
Local nPeriodo	:= 0

Private aDadIC	:= {}
Private aGetApur:= {}
Private nAte	:= 13		//Total de faixas do Simples Federal ( ME e EPP )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros:                                                  ³
//³ mv_par01 - Regime Tributario: 1=ME ou 2=EPP                  ³
//³ mv_par02 - Data Inicial de processamento                     ³
//³ mv_par03 - Data Final de processamento                       ³
//³ mv_par04 - Imprime o relatorio separado por Regime Tributario³
//³ mv_par05 - Gera Titulo ( Sim/Nao )                           ³
//³ mv_par06 - Moeda do Titulo                                   ³
//³ mv_par07 - Gera guia de Recolhimento ( Sim/Nao )             ³
//³ mv_par08 - Exibir Lancamento Contabil( Sim/Nao )             ³
//³ mv_par09 - Orgao Arrecadador                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cNrLivro	:= "*"
cOrgArrec	:= mv_par09
	
dDtIni		:= mv_par02
dDtFim		:= mv_par03
dDtVenc		:= DataValida(dDtFim+1,.T.)                     

lTitulo		:= (mv_par05==1)
lGuiaRec	:= (mv_par07==1)
lLancCont	:= (mv_par08==1)

nRegTrib	:= mv_par01
nMoeda		:= If(AllTrim(Str(mv_par06))$"12345",mv_par06,1)
nMes		:= Month(dDtIni)
nAno		:= Year(dDtIni)
nApuracao	:= 3			// Mensal        
nPeriodo	:= 1 			// Primeiro Periodo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Vetor com as descricoes a serem apresentadas no arquivo de apuracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aGetApur(cImp)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nome do arquivo texto que recebera a apuracao do Simples³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqApur := NmArqApur(cImp,nAno,nMes,nApuracao,nPeriodo,cNrLivro)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ja existe apuracao no periodo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lApur := CheckApur(cImp,nAno,nMes,nApuracao,nPeriodo,cNrLivro,cImposto,aDadIC,nMoeda,cLcPadExt,cArqApur,{},cProgram,,lTitulo)

If lApur

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o Total de Receita Bruta                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotalRB := CalcRB(dDtIni,dDtFim,@nRBMensal)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o Valor Devido (Valor a ser pago mensalmente)        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrDev := CalcVD(nRegTrib,nTotalRB,nRBMensal)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Array com as informacoes da apuracao para gravacao e geracao dos titulos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aConfApur := {lTitulo,nVlrDev,cImposto,cImp,cLcPadTit,dDtIni,dDtFim,dDtVenc,nMoeda,nMes,nAno,cProgram,lLancCont,nApuracao,nPeriodo,cNrLivro,cOrgArrec,lGuiaRec,nVlrDev}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizando os valores do array aGetApur para gravar no arquivo texto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Mta913Atu(nTotalRB,nRBMensal,nVlrDev)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apresentacao das Informacoes na Tela                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Tela(nRegTrib,dDtIni,dDtFim,nTotalRB,nVlrDev,nRBMensal,@aConfApur) 

Endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CalcVD     ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Calcula o Valor Devido (Valor a ser pago mensalmente)        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CalcVD(nRegTrib,nTotalRB,nRBMensal)

Local nX		:= 0
Local nVlrDev	:= 0												//Valor Devido
Local aLimitME	:= &(GetNewPar("MV_LIMITME","{240000,5.4}"))	 	//Limite de ME
Local aLimitEPP	:= &(GetNewPar("MV_LIMITPP","{2400000,15.12}"))	//Limite de EPP
Local nVlrIni	:= 0
Local nVlrFim	:= 0
Local nAliq		:= 0
Local nAliqME	:= 0
Local nAliqEPP	:= 0
Local nTotal1	:= 0
Local nTotal2	:= 0
Local nTotal3	:= 0
Local nTotal4	:= 0
Local nTotal5	:= 0
Local aFaixa	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela de Percentuais Aplicaveis       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFaixa := A913LeCfg()

If Len(aFaixa) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limite EPP                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ( nTotalRB > aLimitEPP[1] )
		nVlrDev := ( ( nRBMensal * aLimitEPP[2] ) / 100 )
	Else
		For nX := 1 To Len(aFaixa)
			If nRegTrib == 2 .And. aFaixa[nX][1]=="ME"
				Loop
			Endif
			nVlrFim	:= aFaixa[nX][3]
			nAliq	:= aFaixa[nX][4]

			If ( nTotalRB <= nVlrFim )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Limite ME                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( nRegTrib == 1 .And. nTotalRB > aLimitME[1] .And. ( (nTotalRB - nRBMensal) <= aLimitME[1] ))
					nAliqME		:= aLimitME[2]	//Aliquota da ultima faixa da ME
					nAliqEPP	:= nAliq		//Aliquota da faixa da EPP
					nTotal1		:= ( nTotalRB - nRBMensal )
					nTotal2		:= ( aLimitME[1] - nTotal1 )
					nTotal3		:= ( ( nTotal2 * nAliqME ) / 100 )		//Valor Devido da Ultima faixa da ME
					nTotal4		:= Abs( nRBMensal - nTotal2 )
					nTotal5		:= ( ( nTotal4 * nAliqEPP ) / 100 )	//Valor Devido da 1a. faixa da EPP
					nVlrDev		:= ( nTotal3 + nTotal5 )
					Exit
		         Else
					nVlrDev := ( ( nRBMensal * nAliq ) / 100 )
					Exit
				Endif
			Endif
		Next	
	Endif
Endif
			
Return( nVlrDev )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Tela       ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Apresenta as informacoes na Tela                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Tela(nRegTrib,dDataIni,dDataFim,nTotalRB,nVlrDev,nRBMensal,aConfApur)

Local oDlg, oFont, oFont2

DEFINE FONT oFont NAME "Arial" SIZE 0, -11 BOLD
DEFINE FONT oFont2 NAME "Arial" SIZE 0, -11

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0001) OF oMainWnd PIXEL FROM 0,0 TO 320,500		//Simples Federal

@ 003, 005 TO 27, 246 OF oDlg PIXEL
@ 007, 010 SAY OemToAnsi (STR0005) FONT oFont  SIZE 180, 8 OF oDlg PIXEL		//Razao Social
@ 017, 010 SAY OemToAnsi (Upper (AllTrim (SM0->M0_NOMECOM))) FONT oFont2 SIZE 180, 8 OF oDlg PIXEL
@ 030, 005 TO 54, 246 OF oDlg PIXEL
@ 034, 010 SAY OemToAnsi (STR0006) FONT oFont SIZE 180, 8 OF oDlg PIXEL		//Regime Tributario
@ 044, 010 SAY OemToAnsi (IIf(nRegTrib==1,STR0008,STR0009)) FONT oFont2 SIZE 180, 8 OF oDlg PIXEL	//1=ME ou 2=EPP
@ 057, 005 TO 81, 246 OF oDlg PIXEL
@ 061, 010 SAY OemToAnsi (STR0010) FONT oFont SIZE 180, 8 OF oDlg PIXEL		//Periodo
@ 071, 010 SAY DtoC(dDataIni) + OemToAnsi(STR0011) + DtoC(dDataFim) FONT oFont2 SIZE 180, 8 OF oDlg PIXEL
@ 084, 005 TO 108, 246 OF oDlg PIXEL
@ 088, 010 SAY OemToAnsi (STR0007) FONT oFont SIZE 180, 8 OF oDlg PIXEL		//Receita Bruta Acumulada
@ 088, 092 SAY OemToAnsi (STR0026) FONT oFont SIZE 180, 8 OF oDlg PIXEL		//Receita Bruta Mensal
@ 098, 044 SAY Transform(nTotalRB,"@E 99999,999,999.99") FONT oFont2 SIZE 180, 8 OF oDlg PIXEL
@ 098, 117 SAY Transform(nRBMensal,"@E 99999,999,999.99") FONT oFont2 SIZE 180, 8 OF oDlg PIXEL
@ 111, 005 TO 135, 246 OF oDlg PIXEL
@ 115, 010 SAY OemToAnsi (STR0012) FONT oFont SIZE 180, 8 OF oDlg PIXEL		//Valor Devido
@ 125, 014 SAY Transform(nVlrDev,"@E 99999,999,999.99") FONT oFont2 SIZE 180, 8 OF oDlg PIXEL

DEFINE SBUTTON FROM 145, 130 TYPE 1 ACTION (ConfApur(aConfApur),oDlg:End()) ENABLE OF oDlg PIXEL
DEFINE SBUTTON FROM 145, 160 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg PIXEL
DEFINE SBUTTON FROM 145, 190 TYPE 5 ACTION (Pergunte ("MTA913", .T.), Atualiza(@nTotalRB,@nVlrDev,@nRegTrib,@dDataIni,@dDataFim,@nRBMensal,@aConfApur)) ENABLE OF oDlg PIXEL
DEFINE SBUTTON FROM 145, 220 TYPE 6 ACTION (ImpTela (nTotalRB,nVlrDev,nRegTrib,dDataIni,dDataFim,nRBMensal)) ENABLE OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Atualiza   ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza os calculos do Simples Federal                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Atualiza(nTotalRB,nVlrDev,nRegTrib,dDataIni,dDataFim,nRBMensal,aConfApur)
                                   
nRegTrib	:= mv_par01		//Regime de Tributacao: 1=ME ou 2=EPP
dDataIni	:= mv_par02		//Data Inicial
dDataFim	:= mv_par03		//Data Final

//ÚÄÄÄÄÄÄÄÄÄ¿
//³Recalculo³
//ÀÄÄÄÄÄÄÄÄÄÙ
nTotalRB	:= CalcRB(dDataIni,dDataFim,@nRBMensal)
nVlrDev		:= CalcVD(nRegTrib,nTotalRB,nRBMensal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizando os valores do array aGetApur para gravar no arquivo texto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Mta913Atu(nTotalRB,nRBMensal,nVlrDev)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizando valores da apuracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aConfApur[02] := nVlrDev                                         
aConfApur[19] := nVlrDev                                         

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ImpTela    ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Imprime as informacoes do Simples Federal                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpTela(nTotalRB,nVlrDev,nRegTrib,dDataIni,dDataFim,nRBMensal)

Local cTitulo	:= STR0013				// Impressao das informacoes do Simples Federal"
Local lDic     	:= .F. 					// Habilita/Desabilita Dicionario      
Local lComp    	:= .T. 					// Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro  	:= .T. 					// Habilita/Desabilita o Filtro
Local wnrel    	:= "MATA913"  			// Nome do Arquivo utilizado no Spool
Local nomeprog 	:= "MATA913"  			// nome do programa
Local cString	:= "SF2"

Private Tamanho := "P"					// P/M/G
Private Limite  := 80  	   				// 80/132/220
Private aOrdem  := {}  					// Ordem do Relatorio
Private aReturn := {"Zebrado",1,"Adminis",1,2,1,"",1}	

Private lEnd    := .F.					// Controle de cancelamento do relatorio
Private m_pag   := 1  					// Contador de Paginas
Private nLastKey:= 0  					// Controla o cancelamento da SetPrint e SetDefault

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Envia para a SetPrint                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,"",@cTitulo,"","","",lDic,aOrdem,lComp,,lFiltro)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter()
	Return
Endif
SetDefault(aReturn,cString)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter()
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime o relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| ImpDet(nTotalRB,nVlrDev,nRegTrib,dDataIni,dDataFim,nRBMensal)},cTitulo)

dbSelectArea(cString)
dbClearFilter()
Set Device To Screen
Set Printer To

If (aReturn[5] = 1)
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return .T. 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ImpDet     ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Impressao detalhes do relatorio                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpDet(nTotalRB,nVlrDev,nRegTrib,dDataIni,dDataFim,nRBMensal)

Local nLinha	:= Cabec(OemToAnsi(STR0001),"","","MATA913","P",18) + 1
Local aLay		:= RetLayOut()
Local lSepara	:= (mv_par04==2)	//Separa por Regime de Tributacao
Local nX		:= 0
Local aFaixa	:= {}
Local cRet		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela de Percentuais Aplicaveis       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFaixa := A913LeCfg()

FmtLin({},aLay[01],,,@nLinha)
FmtLin({},aLay[02],,,@nLinha)
FmtLin({AllTrim(SM0->M0_NOMECOM)},aLay[03],,,@nLinha)                              

FmtLin({},aLay[01],,,@nLinha)
FmtLin({},aLay[04],,,@nLinha)                              
FmtLin({OemToAnsi(IIf(nRegTrib==1,STR0008,STR0009))},aLay[05],,,@nLinha)

FmtLin({},aLay[01],,,@nLinha)
FmtLin({},aLay[06],,,@nLinha)
FmtLin({DtoC(dDataIni) + " à " + DtoC(dDataFim)},aLay[07],,,@nLinha)

FmtLin({},aLay[01],,,@nLinha)
FmtLin({},aLay[08],,,@nLinha)                              
FmtLin({TransForm(nTotalRB,"@E 99999,999,999.99"),TransForm(nRBMensal,"@E 99999,999,999.99")},aLay[09],,,@nLinha)

FmtLin({},aLay[01],,,@nLinha)
FmtLin({},aLay[10],,,@nLinha)
FmtLin({TransForm(nVlrDev,"@E 9,999,999.99")},aLay[11],,,@nLinha)
FmtLin({},aLay[01],,,@nLinha)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime os Percentuais Aplicaveis                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLinha++
FmtLin({OemToAnsi(STR0025)},aLay[12],,,@nLinha)
nLinha++

For nX := 1 To Len(aFaixa)
	If lSepara
		If nRegTrib == 1	//ME
			If Alltrim(aFaixa[nX][1])=="EPP"
				Loop
			Endif
		Else
			If Alltrim(aFaixa[nX][1])=="ME"
				Loop
			Endif		
		Endif
	Endif 
	cRet := "- " + Transform(aFaixa[nX][2],"@E 999,999,999.99") + " - " + Transform(aFaixa[nX][3],"@E 999,999,999.99") + " - " + Transform(aFaixa[nX][4],"@E 99.99") + "%"
	FmtLin({cRet},aLay[12],,,@nLinha)	
Next

Return Nil
                                                                                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetLayOut | Autor ³ Sergio S. Fuzinaka    ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o LayOut a ser impresso                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetLayOut()

Local aLay := Array(12)
                                     
aLay[01] := OemToAnsi(STR0002) // "+-----------------------------------------------------------------------------+"
aLay[02] := OemToAnsi(STR0014) // "| Razao Social:                                                               |"
aLay[03] := OemToAnsi(STR0015) // "| ########################################################################### |"
aLay[04] := OemToAnsi(STR0016) // "| Regime de Tributacao:                                                       |"
aLay[05] := OemToAnsi(STR0017) // "| ########################################################################### |"
aLay[06] := OemToAnsi(STR0018) // "| Periodo:                                                                    |"
aLay[07] := OemToAnsi(STR0019) // "| ###################                                                         |"
aLay[08] := OemToAnsi(STR0020) // "| Receita Bruta Acumulada:       Receita Bruta Mensal:                        |"
aLay[09] := OemToAnsi(STR0021) // "|        ################            ################                         |"
aLay[10] := OemToAnsi(STR0022) // "| Valor Devido:                                                               |"
aLay[11] := OemToAnsi(STR0023) // "| ############                                                                |"
aLay[12] := OemToAnsi(STR0024) // "  #############################################################################"

Return(aLay)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ConfApur   ³ Autor ³Mary C. Hergert        ³ Data ³ 03.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Efetua a gravacao da apuracao/titulo/lancto. contabil        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfApur(aConfApur) 

Local aGnre		:= {}

Local cImposto	:= aConfApur[03]
Local cImp		:= aConfApur[04]
Local cLcPadTit	:= aConfApur[05]
Local cProgram	:= aConfApur[12]
Local cNrLivro	:= aConfApur[16]                                
Local cOrgArrec	:= aConfApur[17] 
Local cNumero	:= ""

Local dDtIni	:= aConfApur[06]
Local dDtFim	:= aConfApur[07]
Local dDtVenc	:= aConfApur[08]

Local lTitulo	:= aConfApur[01]
Local lLancCont	:= aConfApur[13]                   
Local lGuiaRec	:= aConfApur[18]

Local nVlrDev	:= aConfApur[02]
Local nMoeda	:= aConfApur[09]
Local nMes		:= aConfApur[10]
Local nAno		:= aConfApur[11]
Local nApuracao	:= aConfApur[14]
Local nPeriodo	:= aConfApur[15]
Local nValICMS	:= aConfApur[19]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera o titulo a pagar com o valor devido calculado pelo SIMPLES.            ³
//³Para gerar o lancamento contabil, foram gerados os seguintes codigos padrão:³
//³760 - para a apuracao do Simples Federal                                    ³
//³761 - para o estorno da apuracao do Simples Federal                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTitulo .And. nVlrDev > 0
	GravaTit(lTitulo,nVlrDev,cImposto,cImp,cLcPadTit,dDtIni,dDtFim,dDtVenc,nMoeda,lGuiaRec,nMes,nAno,nValICMS,0,cProgram,lLancCont,@cNumero,@aGnre)
	AADD(aGetApur,{"TIT",cNumero+" "+Dtoc(dDtVenc)+" "+cOrgArrec,nVlrDev})
Endif
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o arquivo de apuracao gerado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GravaApu(cImp,nAno,nMes,nApuracao,nPeriodo,cNrLivro,dDtIni,dDtFim,nMoeda)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Mta913Atu  ³ Autor ³Mary C. Hergert        ³ Data ³ 04.01.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza valores que serao gravados no arquivo texto.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Mta913Atu(nTotalRB,nRBMensal,nVlrDev)

// Receita Bruta Acumulada 
aGetApur[1,3] := nTotalRB
// Receita Bruta Mensal 
aGetApur[2,3] := nRBMensal
// Valor Devido
aGetApur[3,3] := nVlrDev

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³A913LeCfg  ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 08.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Le o arquivo de configuracao SFCONFIG.CFG                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A913LeCfg()

Local aRet 		:= {}
Local cFile		:= "SFCONFIG.CFG"
Local cLinha	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Arquivo de Configuracao dos Percentuais Aplicaveis           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cFile)
	FT_FUSE(cFile)
	FT_FGotop()
	While ( !FT_FEof() )
		cLinha := AllTrim(UPPER(FT_FREADLN()))
		If !Empty(cLinha) .And. Left(cLinha,1)=="{" .And. Right(cLinha,1)=="}" .And. ;
			Len(&cLinha)==4 .And. ("ME"$cLinha .Or. "EPP"$cLinha)
			AADD(aRet,&cLinha)
		Endif
		FT_FSKIP()
	EndDo
	FT_FUse()
Endif

Return( aRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³A913Cfg    ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Tela de configuracao da tabela de percentuais aplicaveis     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A913Cfg()

Local oDlg
Local nOpca		:= 0
Local aAltera	:= {"ORDEM","REGTRIB","FXINI","FXFIM","ALIQ"}
Local cFile		:= "SFCONFIG.CFG"
Local cArqBkp	:= "SFCONFIG.#FG"	//Backup
Local cDados	:= ""
Local nHandle	:= 0
Local nX		:= 0
Local cSeek		:= ""

Private aHeader	:= {}
Private aRotina := {	{"Pesquisar"	,"AxPesqui"	,0,1},;
                    	{"Visualizar"	,"AxVisual"	,0,2},;
                    	{"Incluir"		,"AxInclui"	,0,3},;
                    	{"Alterar"		,"AxAltera"	,0,4},;
                    	{"Excluir"		,"AxDeleta"	,0,5} }

dbSelectArea("TMP")
dbSetOrder(0)
dbGoTop()

AADD(aHeader,{ "Regime Tributário","REGTRIB","@!",03,0,"","","C","TMP","" } )
AADD(aHeader,{ "Valor Inicial","FXINI","@E 999,999,999,999.99",15,2,"","","N","TMP","" } )
AADD(aHeader,{ "Valor Final","FXFIM","@E 999,999,999,999.99",15,2,"","","N","TMP","" } )
AADD(aHeader,{ "Aliquota","ALIQ","@E 99.99",05,2,"","","N","TMP","" } )   

aSize		:= MsAdvSize()
aObjects	:= {} 

AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj	:= MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0027) From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
oGetDb := MsGetDB():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],4,"Allwaystrue","Allwaystrue",,.T.,aAltera,,.T.,,"TMP")
ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||oDlg:End()})

If nOpcA == 1
	If (File(cFile))
		If File(cArqBkp)
			FErase (cArqBkp)
		Endif
		FRename(cFile,cArqBkp)
	Endif
	nHandle	:=	MsFCreate(cFile)
	dbSelectArea("TMP")
	dbSetOrder(1)
	For nX := 1 To 2
		cSeek := IIf(nX==1,"ME","EPP")
		If dbSeek(cSeek)
			While !Eof() .And. RTRIM(TMP->REGTRIB) == cSeek
				If !(TMP->_FLAG)
					cDados	:=	'{"'+RTRIM(TMP->REGTRIB)+'",'+LTRIM(STR(TMP->FXINI,15,2))+','+LTRIM(STR(TMP->FXFIM,15,2))+','+LTRIM(STR(TMP->ALIQ,5,2))+'}'+Chr(13)+Chr(10)
					FWrite(nHandle,cDados,Len(cDados))
				Endif
				dbSkip()
			Enddo
		Endif
	Next
	If nHandle >= 0
		FClose(nHandle)
	Endif
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³A913Temp   ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 08.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gera arquivo temporario                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A913Temp()

Local aStru		:= {}
Local cArq		:= ""
Local aFaixa	:= {}
Local nX		:= 0

AADD(aStru,{"REGTRIB"	,"C",003,0})	//ME ou EPP
AADD(aStru,{"FXINI"		,"N",015,2})	//Faixa Inicial
AADD(aStru,{"FXFIM"		,"N",015,2})	//Faixa Final
AADD(aStru,{"ALIQ"		,"N",005,2})	//Percentual Aplicavel
AADD(aStru,{"_FLAG"		,"L",001,0})	//Flag de Controle

cArq := CriaTrab(aStru)
dbUseArea(.T.,__LocalDriver,cArq,"TMP")
IndRegua("TMP",cArq,"REGTRIB+STR(FXINI,15,2)")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimentando a tabela temporaria      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFaixa := A913LeCfg()
dbSelectArea("TMP")
If Len(aFaixa) > 0
	For nX := 1 To Len(aFaixa)
		RecLock("TMP",.T.)
		REGTRIB := aFaixa[nX][1]
		FXINI	:= aFaixa[nX][2]
		FXFIM	:= aFaixa[nX][3]
		ALIQ	:= aFaixa[nX][4]
		MsUnlock()
	Next
Else
	RecLock("TMP",.T.)
	MsUnlock()
Endif

dbSelectArea("TMP")
dbGoTop()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1  ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta Grupo de Perguntas (SX1)                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()    

Local aHelpP  := {}
Local aHelpE  := {}
Local aHelpS  := {}  

// mv_par01 - Regime Tributario
Aadd( aHelpP, "Informe o Regime Tributario:            " )
Aadd( aHelpP, "- ME  - MicroEmpresa                    " )
Aadd( aHelpP, "- EPP - Empresa de Pequeno Porte        " )
Aadd( aHelpE, "Informe o Regime Tributario:            " )
Aadd( aHelpE, "- ME  - MicroEmpresa                    " )
Aadd( aHelpE, "- EPP - Empresa de Pequeno Porte        " )
Aadd( aHelpS, "Informe o Regime Tributario:            " )
Aadd( aHelpS, "- ME  - MicroEmpresa                    " )
Aadd( aHelpS, "- EPP - Empresa de Pequeno Porte        " )
PutSX1("MTA913","01","Regime Tributario ?","Regime Tributario ?","Regime Tributario ?","mv_ch1","N",1,0,0,"C","","","","","mv_par01","ME","ME","ME","","EPP","EPP","EPP","",""," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

// mv_par02 - Data Inicial
aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
Aadd( aHelpP, "Informe a Data Inicial para o cálculo da" )
Aadd( aHelpP, "Receita Bruta Mensal                    " )
Aadd( aHelpE, "Informe a Data Inicial para o cálculo de" )
Aadd( aHelpE, "Receita Bruta Mensal                    " )
Aadd( aHelpS, "Informe a Data Inicial para o cálculo de" )
Aadd( aHelpS, "Receita Bruta Mensal                    " )
PutSX1("MTA913","02","Data Inicial ?","Data Inicial ?","Data Inicial ?","mv_ch2","D",8,0,0,"G",,,,,"mv_par02",,,,,,,,,,,,,,,,,aHelpP,aHelpE,aHelpS) 

// mv_par03 - Data Final
aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
Aadd( aHelpP, "Informe a Data Final para o cálculo da  " )
Aadd( aHelpP, "Receita Bruta Mensal                    " )
Aadd( aHelpE, "Informe a Data Final para o cálculo de  " )
Aadd( aHelpE, "Receita Bruta Mensal                    " )
Aadd( aHelpS, "Informe a Data Final para o cálculo de  " )
Aadd( aHelpS, "Receita Bruta Mensal                    " )
PutSX1("MTA913","03","Data Final ?","Data Final ?","Data Final ?","mv_ch3","D",8,0,0,"G",,,,,"mv_par03",,,,,,,,,,,,,,,,,aHelpP,aHelpE,aHelpS) 

// mv_par04 - Imprime Separado
aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
Aadd( aHelpP, "Imprime o relatorio separado por Regime " )
Aadd( aHelpP, "Tributario                              " )
Aadd( aHelpE, "Imprime o Relatorio separado por Regime " )
Aadd( aHelpE, "Tributario                              " )
Aadd( aHelpS, "Imprime o Relatorio separado por Regime " )
Aadd( aHelpS, "Tributario                              " )
PutSX1("MTA913","04","Imprime Separado  ?","Imprime Separado  ?","Imprime Separado  ?","mv_ch4","N",1,0,0,"C","","","","","mv_par04","Nao","Nao","Nao","","Sim","Sim","Sim","",""," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

// mv_par05 - Gera Titulo ( Sim/Nao )
aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
Aadd( aHelpP, "Informe se deverá ser gerado o título a " )
Aadd( aHelpP, "pagar com o valor devido apurado pelo   " )
Aadd( aHelpP, "Simples Federal no período.             " )
Aadd( aHelpE, "Informe se deverá ser gerado o título a " )
Aadd( aHelpE, "pagar com o valor devido apurado pelo   " )
Aadd( aHelpE, "Simples Federal no período.             " )
Aadd( aHelpS, "Informe se deverá ser gerado o título a " )
Aadd( aHelpS, "pagar com o valor devido apurado pelo   " )
Aadd( aHelpS, "Simples Federal no período.             " )
PutSX1("MTA913","05","Gera Título ?","Gera Título ?","Gera Título ?","mv_ch5","N",1,0,0,"C","","","","","mv_par05","Sim","Sim","Sim","","Não","Não","Não"," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

// mv_par06 - Moeda do Título
aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
Aadd( aHelpP, "Informe em qual moeda o título a pagar  " )
Aadd( aHelpP, "com o valor devido apurado deverá ser   " )
Aadd( aHelpP, "gerado.                                 " )
Aadd( aHelpE, "Informe em qual moeda o título a pagar  " )
Aadd( aHelpE, "com o valor devido apurado deverá ser   " )
Aadd( aHelpE, "gerado.                                 " )
Aadd( aHelpS, "Informe em qual moeda o título a pagar  " )
Aadd( aHelpS, "com o valor devido apurado deverá ser   " )
Aadd( aHelpS, "gerado.                                 " )
PutSX1("MTA913","06","Moeda do Título ?","Moeda do Título ?","Moeda do Título ?","mv_ch6","N",1,0,0,"G","","","","","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

// mv_par07 - Gera Guia de Rec.( Sim/Nao )                        ³
aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
Aadd( aHelpP, "Informe se deverá ser gerado a guia de  " )
Aadd( aHelpP, "recolhimento com o valor devido apurado " )
Aadd( aHelpP, "pelo Simples Federal no período.        " )
Aadd( aHelpE, "Informe se deverá ser gerado a guia de  " )
Aadd( aHelpE, "recolhimento com o valor devido apurado " )
Aadd( aHelpE, "pelo Simples Federal no período.        " )
Aadd( aHelpS, "Informe se deverá ser gerado a guia de  " )
Aadd( aHelpS, "recolhimento com o valor devido apurado " )
Aadd( aHelpS, "pelo Simples Federal no período.        " )
PutSX1("MTA913","07","Gera Guia de Rec. ?","Gera Guia de Rec.","Gera Guia de Rec.","mv_ch7","N",1,0,0,"C","","","","","mv_par07","Sim","Sim","Sim","","Não","Não","Não"," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

// mv_par08 - Exibir Lancamento Contabil( Sim/Nao )
aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
Aadd( aHelpP, "Informe se deverá ser efetuado o        " )
Aadd( aHelpP, "lançamento contábil, com a geração do   " )
Aadd( aHelpP, "título a pagar do valor devido.         " )
Aadd( aHelpE, "Informe se deverá ser efetuado o        " )
Aadd( aHelpE, "lançamento contábil, com a geração do   " )
Aadd( aHelpE, "título a pagar do valor devido.         " )
Aadd( aHelpS, "Informe se deverá ser efetuado o        " )
Aadd( aHelpS, "lançamento contábil, com a geração do   " )
Aadd( aHelpS, "título a pagar do valor devido.         " )
PutSX1("MTA913","08","Exibe Lançamento Contábil ?","Exibe Lançamento Contábil ?","Exibe Lançamento Contábil ?","mv_ch8","N",1,0,0,"C","","","","","mv_par08","Sim","Sim","Sim","","Não","Não","Não"," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

// mv_par09 - Órgão Arrecadador
aHelpP  := {}
aHelpE  := {}
aHelpS  := {}  
Aadd( aHelpP, "Informe o órgão arrecadador para a      " )
Aadd( aHelpP, "geração do título financeiro do valor   " )
Aadd( aHelpP, "devido, caso exista.                    " )
Aadd( aHelpE, "Informe o órgão arrecadador para a      " )
Aadd( aHelpE, "geração do título financeiro do valor   " )
Aadd( aHelpE, "devido, caso exista.                    " )
Aadd( aHelpS, "Informe o órgão arrecadador para a      " )
Aadd( aHelpS, "geração do título financeiro do valor   " )
Aadd( aHelpS, "devido, caso exista.                    " )
PutSX1("MTA913","09","Órgão Arrecadador ?","Órgão Arrecadador ?","Órgão Arrecadador ?","mv_ch9","C",30,0,0,"G","","","","","mv_par09"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX6  ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 20.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta Parametros                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX6()    

dbSelectArea("SX6")
dbSetOrder(1)
If dbSeek(xFilial("SX6")+"MV_LIMITME")
	If SX6->X6_TIPO == "N"
		RecLock("SX6",.F.)
		dbDelete()
		MsUnlock()
	Endif
Endif

Return Nil
