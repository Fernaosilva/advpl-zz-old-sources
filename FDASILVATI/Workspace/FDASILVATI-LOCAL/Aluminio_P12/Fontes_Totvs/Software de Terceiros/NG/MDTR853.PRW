#INCLUDE "MDTR853.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 6 //Versao do fonte

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTR853  ³ Autor ³ Felipe Nathan Welter  ³ Data ³ 26/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Ficha de Reconhecimento dos Ambientes de Trabalho³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR853()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Private lSigaMdtPS := SuperGetMv("MV_MDTPS",.F.,"N") == "S"
Private cCliMdtPs  := " "
Private cCTTSI3 := If(CtbInUse(), "CTT", "SI3")

MDTREL853()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTREL853³ Autor ³ Felipe Nathan Welter  ³ Data ³ 26/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Montagem do relatorio                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTR853                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTREL853()

Local wnrel   := "MDTR853"
Local limite  := 132
Local cString := "TO0"
Local cDesc1 := STR0001 //"FICHA DE RECONHECIMENTO DOS AMBIENTES DE TRABALHO"
Local cDesc2  := STR0002 //"Através dos parâmetros selecionar os itens que devem ser considerados"
Local cDesc3  := STR0003 //"no relatório."

Private nomeprog := "MDTR853"
Private tamanho  := "M"
Private aReturn  := { STR0004, 1,STR0005, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private ntipo    := 0
Private nLastKey := 0
Private cabec1, cabec2
Private titulo   := Capital(STR0001) //"Ficha de Reconhecimento dos Ambientes de Trabalho"
Private cPerg    := PADR( "MDT853" , Len(SX1->X1_GRUPO) )
Private cPerg2   := PADR( "MDT8532" , Len(SX1->X1_GRUPO) )

MDT853SX1(cPerg , cPerg2)

MDT853Help(cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,"")

If nLastKey == 27
	Set Filter to
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter to
	Return
Endif

RptStatus({|lEnd| R853Grf(@lEnd,wnRel,titulo,tamanho)},titulo)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R853Grf  ³ Autor ³ Felipe Nathan Welter  ³ Data ³ 26/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio Grafico                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTREL853                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R853Grf(lEnd,wnRel,titulo,tamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nX, nY //Contadores de FOR
Local cTxtMemo := "" //termo descritivo e medidas de controle
Local aLumRui := {{/*Luminosidade*/},{/*Ruido*/}} //armazena luminosidade/ruido selecionados
Local lMedCon := NGCADICBASE("TN0_MEDCON","A","TN0",.F.)
Local lRiscMed:= NGCADICBASE("TJF_NUMRIS","A","TJF",.F.)
Local lDepto  := NGCADICBASE("TN0_DEPTO" ,"A","TN0",.F.) .And. !lSigaMDTPS

Private lImpLUM := lImpRUI := .F.  //Imprime luminosidade/ruido?

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de objetos tipo fonte utilizados                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oFont08  := TFont():New("Verdana",08,08,,.F.,,,,.F.,.F.)
Private oFont10b := TFont():New("Verdana",10,10,,.T.,,,,.F.,.F.)
Private oFont10  := TFont():New("Verdana",10,10,,.F.,,,,.F.,.F.)
Private oFont10o := TFont():New("Courier New",10,10,,.F.,,,,.F.,.F.) //observacoes
Private oFont14s := TFont():New("Verdana",14,14,,.F.,,,,.F.,.T.)
Private oFont16b := TFont():New("Verdana",16,16,,.T.,,,,.F.,.F.)

oPrint := TMSPrinter():New(OemToAnsi(titulo))
oPrint:Setup()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lin := 9999 ,m_pag := 1
Private nPaginaG := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve comprimir ou nao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

cabec1 := " "
cabec2 := " "


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a impressao de luminosidade/ruido                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSigaMdtPs
	lImpLUM := (MV_PAR05 == 1)
	lImpRUI := (MV_PAR06 == 1)
Else
	lImpLUM := (MV_PAR03 == 1)
	lImpRUI := (MV_PAR04 == 1)
EndIf

If lImpLUM .Or. lImpRUI
	aLumRui := aClone(fR853LR())  //monta tela para selecao
	If Empty(aLumRui[1]) .And. Empty(aLumRui[2])
		Return .F.
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a selecao das informacoes para impressao              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Inicia nova pagina
SomaLinha()

//posiciona Laudo Ambiental e empresa
If lSigaMdtPs
	cCliMdtps := MV_PAR01+MV_PAR02
	
	dbSelectArea("SA1")
	dbSetOrder(01)
	dbSeek(xFilial("SA1")+cCliMdtps)
	
	dbSelectArea("TO0")
	dbSetOrder(06)  //cli + loj + laudo
	dbSeek(xFilial("TO0")+cCliMdtps+MV_PAR03)
	
	cEmp_Nome := SA1->A1_NOME
Else
	dbSelectArea("TO0")
	dbSetOrder(01)
	dbSeek(xFilial("TO0")+MV_PAR01)
	
	dbSelectArea("SM0")
	dbSetOrder(01)
	dbSeek(cNumEmp)
	
	cEmp_Nome := SM0->M0_NOMECOM
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de armazenamento para impressao do relatorio: ³
//³ - aCC    : [n] - centro de custo                             ³
//³ - aTN0[x]: [1] - centro de custo                             ³
//³            [2] - risco                                       ³
//³            [3] - grupo                                       ³
//³            [4] - descricao                                   ³
//³            [5] - fonte geradora                              ³
//³            [6] [1] - agente (luminosidade)                   ³
//³                [2] - quantidade                              ³
//³            [6] [3] - agente (ruido)                          ³
//³                [4] - quantidade                              ³
//³ - aSRJ[x]: [1] - centro de custo                             ³
//³            [2] - funcao                                      ³
//³            [3] - descricao                                   ³
//³            [4] - qtd. masculino                              ³
//³            [5] - qtd. feminino                               ³
//³- aMedCon[]: [1] - codigo med. controle                       ³
//³             [2] - nome med. controle                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

aCC := {}  //Armazena centros de custo para impressao (por pagina)
aTN0 := {}  //Riscos detectados (por CC)
aSRJ := {}  //Funcoes existentes
aMedCon := {} //Medidas de Controle

//Com base no laudo selecionado no parametro SX1, encontra os riscos relacionados e define os centros de custo
//que serao apresentados no relatorio em aCC[], e os riscos por centro de custo aTN0[].

If lSigaMdtPs
	nIndTO1 := 03
	cKeyTO1 := "xFilial('TO1') + cCliMdtPs + TO0->TO0_LAUDO"
	cWhiTO1 := "TO1->(!Eof()) .And. xFilial('TO1')+TO0->TO0_LAUDO == TO1->TO1_FILIAL+TO1->TO1_LAUDO .and. cCliMdtPs == TO1->TO1_CLIENT+TO1->TO1_LOJA"
	
	nIndTJF := 02
	cKeyTJF := "xFilial( 'TJF' ) + cCliMdtPs + TN0->TN0_NUMRIS"
	cWhiTJF := "xFilial( 'TJF' ) == TJF->TJF_FILIAL .And. cCliMdtPs == TJF->(TJF_CLIENT+TJF_LOJA) .And. TN0->TN0_NUMRIS == TJF->TJF_NUMRIS"
Else
	nIndTO1 := 01
	cKeyTO1 := "xFilial('TO1') + TO0->TO0_LAUDO"
	cWhiTO1 := "TO1->(!Eof()) .And. TO1->TO1_FILIAL == xFilial('TO1') .And. TO1->TO1_LAUDO == TO0->TO0_LAUDO"
	
	nIndTJF := 01
	cKeyTJF := "xFilial( 'TJF' ) + TN0->TN0_NUMRIS"
	cWhiTJF := "xFilial( 'TJF' ) == TJF->TJF_FILIAL .And. TN0->TN0_NUMRIS == TJF->TJF_NUMRIS"

EndIf

dbSelectArea("TO1")
dbSetOrder(nIndTO1)
dbSeek(&(cKeyTO1),.T.)
ProcRegua(TO1->(RecCount()))
While &(cWhiTO1)
	
	IncProc()
	
	If lSigaMdtPs
		nIndTN0 := 08
		cKeyTN0 := "xFilial('TN0')+cCliMdtps+TO1->TO1_NUMRIS"
	Else
		nIndTN0 := 01
		cKeyTN0 := "xFilial('TN0')+TO1->TO1_NUMRIS"
	EndIf
	
	//Riscos
	dbSelectArea("TN0")
	dbSetOrder(nIndTN0)
	If dbSeek(&(cKeyTN0))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Laudos x Riscos                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If TN0->TN0_CC <> '*'  //Adiciona centro de custo do risco
			If aSCan(aCC,{|x| x == TN0->TN0_CC}) == 0 
				aAdd(aCC,TN0->TN0_CC)
			EndIf
			If aSCan(aTN0,{|x| x[1] == TN0->TN0_CC .And. x[2] == TN0->TN0_NUMRIS}) == 0
				aNewTN0 := {TN0->TN0_CC,TN0->TN0_NUMRIS,Nil,Nil,Nil,{'',0,'',0}}
				aNewTN0 := aClone(fChkLumRui(aLumRui,aNewTN0,TN0->TN0_AGENTE,TN0->TN0_QTAGEN))
				aAdd(aTN0,aNewTN0)  //adiciona risco ao centro de custo
			EndIf
		Else  //Pesquisa por codigo funcao
	 		If TN0->TN0_CODFUN <> '*'  //Adiciona centro de custo da funcao
	 		
	 			If lSigaMdtPs
		 		   nIndSRA1 := 02
		 		   cKeySRA1 := "xFilial('SRA')+cCliMdtPs"
		 		   cWhiSRA1 := "SRA->(!Eof()) .and. xFilial('SRA') == SRA->RA_FILIAL .AND. cCliMdtPs == Substr(SRA->RA_CC,1,nSizeCli+nSizeLoj)"
		 		   cIfSRA1  := "SRA->RA_CODFUNC == TN0->TN0_CODFUN .And. !(SRA->RA_SITFOLH $ 'D/T')"
	 		 	Else
		 		   nIndSRA1 := 07
		 		   cKeySRA1 := "xFilial('SRA')+TN0->TN0_CODFUN"
		 		   cWhiSRA1 := "SRA->(!Eof()) .And. SRA->RA_FILIAL == xFilial('SRA') .And. SRA->RA_CODFUNC == TN0->TN0_CODFUN"
		 		   cIfSRA1  := "!(SRA->RA_SITFOLH $ 'D/T')"
	 		 	EndIf
	 		
				dbSelectArea("SRA")
				dbSetOrder(nIndSRA1)
				dbSeek(&(cKeySRA1),.T.)
				While &(cWhiSRA1)
					If &(cIfSRA1)
						If aSCan(aCC,{|x| x = SRA->RA_CC}) == 0
							aAdd(aCC,SRA->RA_CC)
						EndIf
						If aSCan(aTN0,{|x| x[1] == SRA->RA_CC .And. x[2] == TN0->TN0_NUMRIS}) == 0
							aNewTN0 := {SRA->RA_CC,TN0->TN0_NUMRIS,Nil,Nil,Nil,{'',0,'',0}}
							aNewTN0 := aClone(fChkLumRui(aLumRui,aNewTN0,TN0->TN0_AGENTE,TN0->TN0_QTAGEN))
							aAdd(aTN0,aNewTN0)  //adiciona risco ao centro de custo
						EndIf
					EndIf
					dbSelectArea("SRA")
					dbSkip()
				EndDo
			Else //Pesquisa por Departamento 
				If lDepto .And. TN0->TN0_DEPTO <> '*'
		 		   nIndSRA1 := 21
		 		   cKeySRA1 := "xFilial('SRA')+TN0->TN0_DEPTO"
		 		   cWhiSRA1 := "SRA->(!Eof()) .And. SRA->RA_FILIAL == xFilial('SRA') .And. SRA->RA_DEPTO == TN0->TN0_DEPTO"
		 		   cIfSRA1  := "!(SRA->RA_SITFOLH $ 'D/T')"
		 		
					dbSelectArea("SRA")
					dbSetOrder(nIndSRA1)
					dbSeek(&(cKeySRA1),.T.)
					While &(cWhiSRA1)
						If &(cIfSRA1)
							If aSCan(aCC,{|x| x = SRA->RA_CC}) == 0
								aAdd(aCC,SRA->RA_CC)
							EndIf
							If aSCan(aTN0,{|x| x[1] == SRA->RA_CC .And. x[2] == TN0->TN0_NUMRIS}) == 0
								aNewTN0 := {SRA->RA_CC,TN0->TN0_NUMRIS,Nil,Nil,Nil,{'',0,'',0}}
								aNewTN0 := aClone(fChkLumRui(aLumRui,aNewTN0,TN0->TN0_AGENTE,TN0->TN0_QTAGEN))
								aAdd(aTN0,aNewTN0)  //adiciona risco ao centro de custo
							EndIf
						EndIf
						dbSelectArea("SRA")
						dbSkip()
					EndDo				
			Else  //Pesquisa por tarefa
				If TN0->TN0_CODTAR <> '*'  //Adiciona centro de custo da tarefa
				
				If lSigaMdtPs
					nIndTN61 := 03 
					cKeyTN61 := "xFilial('TN6')+cCliMdtps+TN0->TN0_CODTAR"
					cWhiTN61 := "TN6->(!Eof()) .and. xFilial('TN6') == TN6->TN6_FILIAL .and. TN6->TN6_CODTAR == TN0->TN0_CODTAR .AND. cCliMdtps == TN6->(TN6_CLIENT+TN6_LOJA)"
				Else
					nIndTN61 := 01
					cKeyTN61 := "xFilial('TN6')+TN0->TN0_CODTAR"
					cWhiTN61 := "TN6->(!Eof()) .And. TN6->TN6_FILIAL == xFilial('TN6') .And. TN6->TN6_CODTAR == TN0->TN0_CODTAR"
				EndIf
					
					dbSelectArea("TN6")
					dbSetOrder(nIndTN61)
					dbSeek(&(cKeyTN61),.T.)
					While &(cWhiTN61)
						dbSelectArea("SRA")
						dbSetOrder(01)
						If dbSeek(xFilial("SRA")+TN6->TN6_MAT) .And. !(SRA->RA_SITFOLH $ 'D/T')
							If aSCan(aCC,{|x| x = SRA->RA_CC}) == 0
								aAdd(aCC,SRA->RA_CC)
							EndIf
							If aSCan(aTN0,{|x| x[1] == SRA->RA_CC .And. x[2] == TN0->TN0_NUMRIS}) == 0
								aNewTN0 := {SRA->RA_CC,TN0->TN0_NUMRIS,Nil,Nil,Nil,{'',0,'',0}}
								aNewTN0 := aClone(fChkLumRui(aLumRui,aNewTN0,TN0->TN0_AGENTE,TN0->TN0_QTAGEN))
								aAdd(aTN0,aNewTN0)  //adiciona risco ao centro de custo
							EndIf
						EndIf
						dbSelectArea("TN6")
						dbSkip()
					EndDo
				//Else //Descarta Risco
				EndIf
			EndIf
		EndIf
		EndIf
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcoes                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Em cima do risco, pesquisa pela funcao relacionada e adiciona ao centro de custo em aSRJ[].
		If TN0->TN0_CC <> '*'
			If TN0->TN0_CODFUN <> '*'
				If aSCan(aSRJ,{|x| x[1] = TN0->TN0_CC .And. x[2] == TN0->TN0_CODFUN}) == 0
					aAdd(aSRJ,{TN0->TN0_CC,TN0->TN0_CODFUN,NGSEEK('SRJ',TN0->TN0_CODFUN,1,'RJ_DESC'),0,0})
				EndIf
			Else
				If TN0->TN0_CODTAR <> '*'
					
					If lSigaMdtPs
						nIndTN62 := 03
						cKeyTN62 := "xFilial('TN6')+cCliMdtps+TN0->TN0_CODTAR"
						cWhiTN62 := "TN6->(!Eof()) .And. xFilial('TN6') == TN6->TN6_FILIAL .And. TN6->TN6_CODTAR == TN0->TN0_CODTAR .And. cCliMdtps == TN6->(TN6_CLIENT+TN6_LOJA)"
					Else
						nIndTN62 := 01
						cKeyTN62 := "xFilial('TN6')+TN0->TN0_CODTAR"
						cWhiTN62 := "TN6->(!Eof()) .And. TN6->TN6_FILIAL == xFilial('TN6') .And. TN6->TN6_CODTAR == TN0->TN0_CODTAR"
					EndIf
					
					dbSelectArea("TN6")
					dbSetOrder(nIndTN62)
					dbSeek(&(cKeyTN62),.T.)
					While &(cWhiTN62)
						dbSelectArea("SRA")
						dbSetOrder(01)
						If dbSeek(xFilial("SRA")+TN6->TN6_MAT) .And. !(SRA->RA_SITFOLH $ 'D/T')
							If aSCan(aSRJ,{|x| x[1] = SRA->RA_CC .And. x[2] == SRA->RA_CODFUNC}) == 0
								aAdd(aSRJ,{SRA->RA_CC,SRA->RA_CODFUNC,NGSEEK('SRJ',SRA->RA_CODFUNC,1,'RJ_DESC'),0,0})
							EndIf
						EndIf
						dbSelectArea("TN6")
						dbSkip()
					EndDo
				Else
					If lDepto .And. TN0->TN0_DEPTO <> '*'
						nIndSRA2 := 21
						cKeySRA2 := "xFilial('SRA')+TN0->TN0_DEPTO"
						cWhiSRA2 := "SRA->(!Eof()) .And. SRA->RA_FILIAL == xFilial('SRA') .And. SRA->RA_DEPTO == TN0->TN0_DEPTO"
						cIfSRA2  := "!(SRA->RA_SITFOLH $ 'D/T')"
						
					dbSelectArea("SRA")
						dbSetOrder(nIndSRA2)
						dbSeek(&(cKeySRA2),.T.)
						While &(cWhiSRA2)
							If &(cIfSRA2)
								If aSCan(aSRJ,{|x| x[1] = SRA->RA_CC .And. x[2] == SRA->RA_CODFUNC}) == 0
									aAdd(aSRJ,{SRA->RA_CC,SRA->RA_CODFUNC,NGSEEK('SRJ',SRA->RA_CODFUNC,1,'RJ_DESC'),0,0})
								EndIf
							EndIf
							dbSelectArea("SRA")
							dbSkip()
						EndDo
					Else
						dbSelectArea("SRA")
					dbSetOrder(02)
					dbSeek(xFilial("SRA")+TN0->TN0_CC,.T.)
					While SRA->(!Eof()) .And. xFilial("SRA") == SRA->RA_FILIAL .AND. TN0->TN0_CC == SRA->RA_CC
						If !(SRA->RA_SITFOLH $ 'D/T')
							If aSCan(aSRJ,{|x| x[1] = TN0->TN0_CC .And. x[2] == SRA->RA_CODFUNC}) == 0
								aAdd(aSRJ,{TN0->TN0_CC,SRA->RA_CODFUNC,NGSEEK('SRJ',SRA->RA_CODFUNC,1,'RJ_DESC'),0,0})
							EndIf
						EndIf
						dbSelectArea("SRA")
						dbSkip()
					EndDo					
				EndIf
			EndIf 
			EndIf 
		Else
			If TN0->TN0_CODFUN <> '*'
				
				If lSigaMdtPs
					nIndSRA2 := 02
					cKeySRA2 := "xFilial('SRA')+cCliMdtPs"
					cWhiSRA2 := "SRA->(!Eof()) .and. xFilial('SRA') == SRA->RA_FILIAL .AND. cCliMdtPs == Substr(SRA->RA_CC,1,nSizeCli+nSizeLoj)"
					cIfSRA2  := "SRA->RA_CODFUNC == TN0->TN0_CODFUN .And. !(SRA->RA_SITFOLH $ 'D/T')"
				Else
					nIndSRA2 := 07
					cKeySRA2 := "xFilial('SRA')+TN0->TN0_CODFUN"
					cWhiSRA2 := "SRA->(!Eof()) .And. SRA->RA_FILIAL == xFilial('SRA') .And. SRA->RA_CODFUNC == TN0->TN0_CODFUN"
					cIfSRA2  := "!(SRA->RA_SITFOLH $ 'D/T')"
				EndIf
				
				dbSelectArea("SRA")
				dbSetOrder(nIndSRA2)
				dbSeek(&(cKeySRA2),.T.)
				While &(cWhiSRA2)
					If &(cIfSRA2)
						If aSCan(aSRJ,{|x| x[1] = SRA->RA_CC .And. x[2] == SRA->RA_CODFUNC}) == 0
							aAdd(aSRJ,{SRA->RA_CC,SRA->RA_CODFUNC,NGSEEK('SRJ',SRA->RA_CODFUNC,1,'RJ_DESC'),0,0})
						EndIf
					EndIf
					dbSelectArea("SRA")
					dbSkip()
				EndDo
			Else //Departamento
				If lDepto .And. TN0->TN0_DEPTO <> '*'
					nIndSRA2 := 21
					cKeySRA2 := "xFilial('SRA')+TN0->TN0_DEPTO"
					cWhiSRA2 := "SRA->(!Eof()) .And. SRA->RA_FILIAL == xFilial('SRA') .And. SRA->RA_DEPTO == TN0->TN0_DEPTO"
					cIfSRA2  := "!(SRA->RA_SITFOLH $ 'D/T')"
					
					dbSelectArea("SRA")
					dbSetOrder(nIndSRA2)
					dbSeek(&(cKeySRA2),.T.)
					While &(cWhiSRA2)
						If &(cIfSRA2)
							If aSCan(aSRJ,{|x| x[1] = SRA->RA_CC .And. x[2] == SRA->RA_CODFUNC}) == 0
								aAdd(aSRJ,{SRA->RA_CC,SRA->RA_CODFUNC,NGSEEK('SRJ',SRA->RA_CODFUNC,1,'RJ_DESC'),0,0})
							EndIf
						EndIf
						dbSelectArea("SRA")
						dbSkip()
					EndDo
			Else
				If TN0->TN0_CODTAR <> '*'
				
					If lSigaMdtPs
						nIndTN63 := 03
						cKeyTN63 := "xFilial('TN6')+cCliMdtps+TN0->TN0_CODTAR"
						cWhiTN63 := "TN6->(!Eof()) .and. xFilial('TN6') == TN6->TN6_FILIAL .and. TN6->TN6_CODTAR == TN0->TN0_CODTAR .AND. cCliMdtps == TN6->(TN6_CLIENT+TN6_LOJA)"
					Else
						nIndTN63 := 01
						cKeyTN63 := "xFilial('TN6')+TN0->TN0_CODTAR"
						cWhiTN63 := "TN6->(!Eof()) .And. TN6->TN6_FILIAL == xFilial('TN6') .And. TN6->TN6_CODTAR == TN0->TN0_CODTAR"
					EndIf
					
					dbSelectArea("TN6")
					dbSetOrder(nIndTN63)
					dbSeek(&(cKeyTN63),.T.)
					While &(cWhiTN63)
						dbSelectArea("SRA")
						dbSetOrder(01)
						If dbSeek(xFilial("SRA")+TN6->TN6_MAT) .And. !(SRA->RA_SITFOLH $ 'D/T')
							If aSCan(aSRJ,{|x| x[1] = SRA->RA_CC .And. x[2] == SRA->RA_CODFUNC}) == 0
								aAdd(aSRJ,{SRA->RA_CC,SRA->RA_CODFUNC,NGSEEK('SRJ',SRA->RA_CODFUNC,1,'RJ_DESC'),0,0})
							EndIf
						EndIf
						dbSelectArea("TN6")
						dbSkip()
					EndDo
				//Else //Descarta
					EndIf
				EndIf
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Medidas de Controle             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMedCon
			If lRiscMed
				dbSelectArea( "TJF" )
				dbSetOrder( nIndTJF )
				dbSeek(&cKeyTJF)
				While &(cWhiTJF)
				
					If aSCan( aMedCon , { | x | x[ 1 ] == TJF->TJF_MEDCON } ) == 0
						aAdd(aMedCon , { TJF->TJF_MEDCON , AllTrim( NGSEEK( "TO4" , TJF->TJF_MEDCON , 1 , "TO4_NOMCTR" ) ) } )
					EndIf
				
					dbSelectArea("TJF")
					dbSkip()
				
				EndDo
			Else
				//Verificado se há registro pelo motivo da verificação do aScan retornar 0 mesmo quando o registro esta vazio
				If !Empty(TN0->TN0_MEDCON) .And. aSCan( aMedCon , { |x| x[ 1 ] == TN0->TN0_MEDCON } ) == 0 
					aAdd( aMedCon , { TN0->TN0_MEDCON , AllTrim( NGSEEK( "TO4" , TN0->TN0_MEDCON , 1 , "TO4_NOMCTR" ) ) } )
				EndIf
			EndIf
		EndIf
		
	EndIf
	
	

	dbSelectArea("TO1")
	TO1->(dbSkip())
	
EndDo


aSort(aTN0,,,{|x,y| x[2] < y[2] })  //ordena por risco

//Grava 'Grupo','Descricao' e 'Fonte Geradora' para cada risco
For nX := 1 To Len(aTN0)

	dbSelectArea("TN0")
	dbSetOrder(01)
	dbSeek(xFilial("TN0")+aTN0[nX,2])
	
	dbSelectArea("TMA")
	dbSetOrder(01)
	If dbSeek(xFilial("TMA")+TN0->TN0_AGENTE)
		
		aTN0[nX,3] := TMA->TMA_GRISCO
		aTN0[nX,4] := TMA->TMA_NOMAGE
		aTN0[nX,5] := NGSEEK('TN7',TN0->TN0_FONTE,1,'TN7_NOMFON')
		
		While nX < Len(aTN0) .And. aTN0[nX,2] == aTN0[nX+1,2]
			nX++
			aTN0[nX,3] := TMA->TMA_GRISCO
			aTN0[nX,4] := TMA->TMA_NOMAGE
			aTN0[nX,5] := NGSEEK('TN7',TN0->TN0_FONTE,1,'TN7_NOMFON')
		EndDo
	EndIf
Next nX


//Termos descritivos
cTxtMemo := " "
dbSelectArea("TMZ")
dbSetOrder(01)
If dbSeek(xFilial("TMZ")+If(lSigaMdtPs,MV_PAR04,MV_PAR02))
	cTxtMemo := TMZ->TMZ_DESCRI
EndIf


//Funcoes e Trabalhadores
//  grava quantidade de trabalhadores para cada funcao selecionada para o centro de custo
cAlias := GetNextAlias()
cQuery := " SELECT SRA.RA_CODFUNC, SRA.RA_CC, SRA.RA_SEXO, COUNT(*) AS TOTAL"
cQuery += " FROM "+RetSqlName("SRA")+" SRA "
cQuery += " WHERE SRA.RA_SITFOLH <> 'D'"
cQuery += 		" AND SRA.RA_SITFOLH <> 'T'"
cQuery += 		" AND SRA.D_E_L_E_T_ <> '*'"
cQuery += 		" AND SRA.RA_FILIAL = '"+xFilial("SRA")+"'"
cQuery += " GROUP BY SRA.RA_CODFUNC, SRA.RA_CC, SRA.RA_SEXO"
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)

(cAlias)->(dbGoTop())
While (cAlias)->(!Eof())
	If (nPos := aSCan(aSRJ,{|x| x[1] = (cAlias)->RA_CC .And. x[2] == (cAlias)->RA_CODFUNC})) > 0
		aSRJ[nPos,If((cAlias)->RA_SEXO == 'M',4,5)] := (cAlias)->TOTAL
	EndIf
	dbSkip()
EndDo




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia a impressao do relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aSort(aTN0,,,{|x,y| x[1] < y[1] })  //ordena por centro de custo
aSort(aSRJ,,,{|x,y| x[1] < y[1] })  //ordena por centro de custo


//imprime nome da empresa e titulo do relatorio
oPrint:Say(210,200,Capital(cEmp_Nome),oFont16b)
oPrint:Line(275,180,275,2300)
oPrint:Line(279,180,279,2300)

oPrint:Say(325,200,Upper(titulo),oFont14s)

For nX := 1 To Len(aCC) //quebra por centro de custo
	
	//---------------------------------------------------------
	
	SomaLinha(150)
	oPrint:Box(lin,150,lin+120,1500)
	oPrint:Line(lin,1000,lin+120,1000)
	nBoxCol := 1500
	If lImpLUM
		oPrint:Box(lin,nBoxCol,lin+120,nBoxCol+400)
		nBoxCol += 400
	EndIf
	If lImpRUI
		oPrint:Box(lin,nBoxCol,lin+120,nBoxCol+400)
		nBoxCol += 400
	EndIf
	
	SomaLinha(10)
	oPrint:Say(lin,200,STR0022+":",oFont10b) //"Centro de Custo"
	oPrint:Say(lin,1050,STR0023+":",oFont10b) //"Data Lev."
	nBoxCol := 1500
	If lImpLUM
		oPrint:Say(lin,nBoxCol+50,STR0020+":",oFont10b) //"Luminosidade"
		nBoxCol += 400
	EndIf
	If lImpRUI
		oPrint:Say(lin,nBoxCol+50,STR0024+":",oFont10b) //"Ruído"
		nBoxCol += 400
	EndIf
	
	SomaLinha()
	oPrint:Say(lin,200,SubStr(NGSEEK(cCTTSI3,aCC[nX],1,If(cCTTSI3=="CTT","CTT_DESC01","I3_DESC")),1,25),oFont10)
	oPrint:Say(lin,1050,NGSEEK('TO0',TO0->TO0_LAUDO,1,'DTOC(TO0_DTINIC)'),oFont10)
	nBoxCol := 1500
	If lImpLUM
		nMAX := 0
		aEval(aTN0,{|x|If(x[6,2] > nMAX,nMAX := x[6,2],Nil)})  
		oPrint:Say(lin,nBoxCol+50,cValToChar(Transform(nMAX,"@E 99,999.999")),oFont10)
		nBoxCol += 400
	EndIf
	If lImpRUI
		nMAX := 0
		aEval(aTN0,{|x|If(x[6,4] > nMAX,nMAX := x[6,4],Nil)})  
		oPrint:Say(lin,nBoxCol+50,cValToChar(Transform(nMAX,"@E 99,999.999")),oFont10)
		nBoxCol += 400
	EndIf
	
	//---------------------------------------------------------
	
	//Cabecalho - Observacoes / Riscos detectados
	SomaLinha(120)
	oPrint:Box(lin,150,lin+70,2300)
	oPrint:Line(lin,1550,lin+70,1550)
	SomaLinha(10)
	
	oPrint:Say(lin,700,STR0025,oFont10b) //"Observações"
	oPrint:Say(lin,1750,STR0026,oFont10b) //"Riscos Detectados"
	
	SomaLinha(10)
	nLinR := 0
	While !Empty(cTxtMemo) .Or. nLinR < 5
		nLinR++		
		SomaLinha()
		
		oPrint:Line(lin-10,0150,lin+60,0150)
		oPrint:Line(lin-10,1550,lin+60,1550)
		oPrint:Line(lin-10,2300,lin+60,2300)
		
		//Observacoes
		oPrint:Say(lin,160,SubStr(cTxtMemo,1,63),oFont10o)
		cTxtMemo := SubStr(cTxtMemo,64,Len(cTxtMemo))
		
		//Riscos detectados
		If nLinR == 1
			oPrint:Say(lin,1800,If(aSCan(aTN0,{|x|x[1]==aCC[nX] .And. x[3]=='1'})>0,"- (X)","- ( )")+" "+STR0027,oFont10) //"Físico"
		ElseIf nLinR == 2
			oPrint:Say(lin,1800,If(aSCan(aTN0,{|x|x[1]==aCC[nX] .And. x[3]=='2'})>0,"- (X)","- ( )")+" "+STR0028,oFont10) //"Ecológico"
		ElseIf nLinR == 3
			oPrint:Say(lin,1800,If(aSCan(aTN0,{|x|x[1]==aCC[nX] .And. x[3]=='3'})>0,"- (X)","- ( )")+" "+STR0029,oFont10) //"Biológico"
		ElseIf nLinR == 4
			oPrint:Say(lin,1800,If(aSCan(aTN0,{|x|x[1]==aCC[nX] .And. x[3]=='4'})>0,"- (X)","- ( )")+" "+STR0030,oFont10) //"Ergonômico"
		ElseIf nLinR == 5
			oPrint:Say(lin,1800,If(aSCan(aTN0,{|x|x[1]==aCC[nX] .And. x[3]=='5'})>0,"- (X)","- ( )")+" "+STR0031,oFont10) //"Acidente"
		EndIf
		
	EndDo
	SomaLinha()
	oPrint:Line(lin,150,lin,2300)
	
	//---------------------------------------------------------
	
	//Cabecalho - Descricao dos Riscos / Fontes Geradoras
	SomaLinha(120)
	oPrint:Box(lin,150,lin+70,2300)
	oPrint:Line(lin,1225,lin+70,1225)
	SomaLinha(10)
	
	oPrint:Say(lin,475,STR0032,oFont10b) //"Descrição dos Riscos"
	oPrint:Say(lin,1550,STR0033,oFont10b) //"Fontes Geradoras"
	
	SomaLinha(10)
	
	For nY := 1 To 5

		If nY == 1
			cTxtRI := Upper(STR0027)+": " //"FÍSICO"
		ElseIf nY == 2
			cTxtRI := Upper(STR0034)+": " //"QUÍMICOS"
		ElseIf nY == 3
			cTxtRI := Upper(STR0035)+": " //"BIOLÓGICOS"
		ElseIf nY == 4
			cTxtRI := Upper(STR0036)+": " //"ERGONÔMICOS"
		ElseIf nY == 5
			cTxtRI := Upper(STR0031)+": " //"ACIDENTE"
		EndIf
		cTxtFG := ""
		
		//Alimenta riscos e fontes geradoras
		nPos := aSCan(aTN0,{|x| x[1] == aCC[nX] .And. Val(x[3]) == nY})
		While nPos > 0 .And. nPos <= Len(aTN0) .And. ((aTN0[nPos,1] == aCC[nX] .And. Val(aTN0[nPos,3]) == nY))
			If At( AllTrim(aTN0[nPos,4])+", " , cTxtRI ) == 0
				cTxtRI += AllTrim(aTN0[nPos,4])+", "
			EndIf
			If At( AllTrim(aTN0[nPos,5])+", " , cTxtFG ) == 0
				cTxtFG += AllTrim(aTN0[nPos,5])+", "
			EndIf
			nPos++
		EndDo
		If nPos > 0
			cTxtRI := SubStr(cTxtRI,1,Len(cTxtRI)-2)  //retira ultima virgula
			cTxtFG := SubStr(cTxtFG,1,Len(cTxtFG)-2)  //retira ultima virgula
		EndIf
		
		While !Empty(cTxtRI) .Or. !Empty(cTxtFG)
			SomaLinha()
			
			oPrint:Line(lin-10,0150,lin+60,0150)
			oPrint:Line(lin-10,1225,lin+60,1225)
			oPrint:Line(lin-10,2300,lin+60,2300)
			
			//Descricao dos riscos
			If !Empty(cTxtRI)
				oPrint:Say(lin,160,SubStr(cTxtRI,1,55),oFont08)
				cTxtRI := SubStr(cTxtRI,56,Len(cTxtRI))
			EndIf
			
			//Descricao das fontes geradoras
			If !Empty(cTxtFG)
				oPrint:Say(lin,1235,SubStr(cTxtFG,1,55),oFont08)
				cTxtFG := SubStr(cTxtFG,56,Len(cTxtFG))
			EndIf
			
		EndDo
		If nY == 5
			oPrint:Line(lin+60,150,lin+60,2300)
		Else
			oPrint:Line(lin+50,150,lin+50,2300)  //-10+60
		EndIf
	Next nX
	SomaLinha()
		
	//---------------------------------------------------------
		
	//Cabecalho - Descricao das Funcoes Existentes / Trabalhadores
	SomaLinha(120)
	oPrint:Box(lin,150,lin+70,2300)
	oPrint:Line(lin,1650,lin+70,1650)
	SomaLinha(10)
	
	oPrint:Say(lin,500,STR0037,oFont10b) //"Funções Existentes"
	oPrint:Say(lin,1840,STR0038,oFont10b) //"Trabalhadores"
	
	SomaLinha(10)
	nLinR := 0
	
	cTxt := ""
	nQtdH := 0
	nQtdF := 0
	
	//Alimenta funcoes existentes
	nPos := aSCan(aSRJ,{|x| x[1] == aCC[nX]})
	While nPos > 0 .And. nPos <= Len(aSRJ) .And. ((aSRJ[nPos,1] == aCC[nX]))
		cTxt += AllTrim(aSRJ[nPos,3])+", "
		nQtdH += aSRJ[nPos,4]
		nQtdF += aSRJ[nPos,5]
		nPos++
	EndDo
	cTxt := SubStr(cTxt,1,Len(cTxt)-2)  //retira ultima virgula
	
	While !Empty(cTxt) .Or. nLinR < 2
		nLinR++
		SomaLinha()
		
		oPrint:Line(lin-10,0150,lin+60,0150)
		oPrint:Line(lin-10,1650,lin+60,1650)
		oPrint:Line(lin-10,2300,lin+60,2300)
		
		//Descricao dos riscos
		If !Empty(cTxt)
			oPrint:Say(lin,160,SubStr(cTxt,1,84),oFont08)
			cTxt := SubStr(cTxt,85,Len(cTxt))
		EndIf
		
		If nLinR == 1
			oPrint:Say(lin,1700,"- ("+StrZero(nQtdH,3)+") "+STR0039,oFont08) //"Masculino"
		ElseIf nLinR == 2
			oPrint:Say(lin,1700,"- ("+StrZero(nQtdF,3)+") "+STR0040,oFont08)		 //"Feminino"
		EndIf
		
	EndDo
	SomaLinha()
	oPrint:Line(lin,150,lin,2300)
	
	//---------------------------------------------------------
	
	//Cabecalho - Medidas de Controle
	If Len(aMedCon) > 0
		SomaLinha(120)
		oPrint:Box(lin,150,lin+70,2300)
		SomaLinha(10)
		
		oPrint:Say(lin,750,STR0041,oFont10b) //"Medidas de Controle Existentes no Local de Trabalho"
		
		SomaLinha(10)
		For nY := 1 To Len(aMedCon)
			SomaLinha()
			
			oPrint:Line(lin-10,0150,lin+60,0150)
			oPrint:Line(lin-10,2300,lin+60,2300)
			oPrint:Say(lin,160,"- "+aMedCon[nY,2],oFont08)
		Next nY
		SomaLinha()
		oPrint:Line(lin,150,lin,2300)
	EndIf
	
	//---------------------------------------------------------
	
	lin := 9999 //forca a quebra de pagina
	
Next nX



If aReturn[5] == 1
	oPrint:Preview()
Else
	oPrint:Print()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("TO0")
Set Filter To
(cAlias)->(dbCloseArea())

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fChkLumRui³ Autor ³ Felipe Nathan Welter  ³ Data ³ 27/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Encontra, entre os agentes luminosidade/ruido selecionados,³±±
±±³          ³ o que possui maior quantidade e atualiza array             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1. aLumRui - Array que contem lum./ruid. selecionados      ³±±
±±³          ³ 2. aNewTN0 - Array para adicionar no vetor aTN0            ³±±
±±³          ³ 3. cAgente - Agente do risco                               ³±±
±±³          ³ 4. nQtAgen - Quantidade do agente                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aArray - contem na posicao [1] array de luminosidade       ³±±
±±³          ³                            [2] array de ruido              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTR853                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fChkLumRui(aLumRui,aNewTN0,cAgente,nQtAgen)
	//Verifica Luminosidade
	If aSCan(aLumRui[1],{|x| x == cAgente}) > 0
		If aNewTN0[6,2] < nQtAgen
			aNewTN0[6,2] := nQtAgen
			aNewTN0[6,1] := cAgente
		EndIf
	EndIf
	//Verifica Ruido
	If aSCan(aLumRui[2],{|x| x == cAgente}) > 0
		If aNewTN0[6,4] < nQtAgen
			aNewTN0[6,4] := nQtAgen
			aNewTN0[6,3] := cAgente
		EndIf
	EndIf
Return aNewTN0

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fR853LR  ³ Autor ³ Felipe Nathan Welter  ³ Data ³ 27/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apresenta tela para selecao de agentes validos como lumino-³±±
±±³          ³ sidade e/ou ruido para a impressao do relatorio;           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aArray - contem na posicao [1] array de luminosidade       ³±±
±±³          ³                            [2] array de ruido              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTR853                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fR853LR()

Local aDBFL,aCpL,aDBFR,aCpR  //definicao de arquivos temporarios
Local oDlg,oSplitter,oPnlL,oPnlR  //objetos da tela
Local aArray := {{/*Luminosidade*/},{/*Ruido*/}}
Local cQryINL := cQryINR := ""
Local lRet := .F.
Local nX := 0
Local aColor	:= NGCOLOR()

//variaveis para markbrowse
Private cMarca := GetMark()
Private oMarkL,oMarkR

//---------------------------------------------------------
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela temporaria - Luminosidade ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImpLUM
	aDBFL := {{"OK"    ,"C",02,0},;
				 {"CODIGO","C",06,0},;
				 {"DESCRI","C",40,0}}
	
	aCpL  := {{"OK"    ,NIL,"",""},;
				 {"CODIGO",NIL,STR0042,"@!"},; //"Agente"
				 {"DESCRI",NIL,STR0043,"@!"}} //"Descrição"
	
	cArqLUM := CriaTrab(aDBFL)
	cAliLUM := GetNextAlias()
	dbUseArea(.T.,,cArqLUM,(cAliLUM),.F.)
	cIndL1 := Left(cArqLUM,7)+"A"
	cIndL2 := Left(cArqLUM,7)+"B"
	
	IndRegua(cAliLUM,cIndL1,"DESCRI",,,STR0044) //"Selecionando Registros..."
	IndRegua(cAliLUM,cIndL2,"OK",,,STR0044) //"Selecionando Registros..."
	
	dbClearIndex()
	dbSetIndex(cIndL1 + OrdBagExt())
	dbSetIndex(cIndL2 + OrdBagExt())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela temporaria - Ruido        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImpRUI
	aDBFR := {{"OK"    ,"C",02,0},;
				 {"CODIGO","C",06,0},;
				 {"DESCRI","C",40,0}}
	
	aCpR  := {{"OK"    ,NIL,"",""},;
				 {"CODIGO",NIL,STR0042,"@!"},; //"Agente"
				 {"DESCRI",NIL,STR0043,"@!"}} //"Descrição"
	
	cArqRUI := CriaTrab(aDBFR)
	cAliRUI := GetNextAlias()
	dbUseArea(.T.,,cArqRUI,(cAliRUI),.F.)
	cIndR1 := Left(cArqRUI,7)+"A"
	cIndR2 := Left(cArqRUI,7)+"B"
	
	IndRegua(cAliRUI,cIndR1,"DESCRI",,,STR0044) //"Selecionando Registros..."
	IndRegua(cAliRUI,cIndR2,"OK",,,STR0044) //"Selecionando Registros..."
	
	dbClearIndex()
	dbSetIndex(cIndR1 + OrdBagExt())
	dbSetIndex(cIndR2 + OrdBagExt())
EndIf
//---------------------------------------------------------
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Selecao de registros - Luminosidade         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImpLUM
	//leitura de itens pre-selecionados em SX1 secundario
	dbSelectArea("SX1")
	dbSetOrder(01)
	If dbSeek(cPerg2+"01")
		cQryINL := SX1->(X1_CNT01+X1_CNT02+X1_CNT03+X1_CNT04+X1_CNT05)
	EndIf
	
	cQuery := " SELECT '' AS OK, TMA.TMA_AGENTE AS CODIGO, TMA.TMA_NOMAGE AS DESCRI"
	cQuery += " FROM "+RetSqlName("TMA")+" TMA"
	cQuery += " WHERE TMA.TMA_GRISCO = '1'"  //Fisico
	cQuery += "       AND TMA_FILIAL = '"+ xFilial("TMA")+"'"+" AND TMA.D_E_L_E_T_ <> '*'"
	
	SqlToTrb(cQuery,aDBFL,cAliLUM)
	
	dbSelectArea(cAliLUM)
	dbSetOrder(01)
	dbGoTop()
	While !Eof()
		If (cAliLUM)->CODIGO $ cQryINL
			RecLock((cAliLUM),.F.)
			(cAliLUM)->OK := cMarca
			MsUnLock(cAliLUM)
		EndIf
		(cAliLUM)->(dbSkip())
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Selecao de registros - Ruido                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImpRUI
	//leitura de itens pre-selecionados em SX1 secundario
	dbSelectArea("SX1")
	dbSetOrder(01)
	If dbSeek(cPerg2+"02")
		cQryINR := SX1->(X1_CNT01+X1_CNT02+X1_CNT03+X1_CNT04+X1_CNT05)
	EndIf
	
	cQuery := " SELECT '' AS OK, TMA.TMA_AGENTE AS CODIGO, TMA.TMA_NOMAGE AS DESCRI"
	cQuery += " FROM "+RetSqlName("TMA")+" TMA"
	cQuery += " WHERE TMA.TMA_GRISCO = '1'"  //Fisico
	cQuery += "       AND TMA_FILIAL = '"+ xFilial("TMA")+"'"+" AND TMA.D_E_L_E_T_ <> '*'"
	
	SqlToTrb(cQuery,aDBFR,cAliRUI)
	
	dbSelectArea(cAliRUI)
	dbSetOrder(01)
	dbGoTop()
	While !Eof()
		If (cAliRUI)->CODIGO $ cQryINR
			RecLock((cAliRUI),.F.)
			(cAliRUI)->OK := cMarca
			MsUnLock(cAliRUI)
		EndIf
		(cAliRUI)->(dbSkip())
	EndDo
EndIf

//---------------------------------------------------------

Define MsDialog oDlg Title OemToAnsi(STR0045) From 0,0 To 400,650 Of oMainWnd Color CLR_BLACK,RGB(225,225,225) Pixel //"Luminosidade/Ruido"
	
	oDlg:lEscClose := .F.
	
	oPnl1 := tPanel():New(00,00,,oDlg,,,,CLR_BLACK,CLR_WHITE,00,15,.F.,.F.)
			oPnl1:Align := CONTROL_ALIGN_TOP
	
		@ 004,006 Say STR0046+If(lImpLUM,If(lImpRUI,STR0047,STR0020),STR0024)+":"; //"Selecione Agentes válidos como "###"Luminosidade/Ruído"###"Luminosidade"###"Ruído"
					 Pixel Of oPnl1 Color aColor[ 1 ]
	
	oPnl2 := tPanel():New(00,00,,oDlg,,,,CLR_BLACK,CLR_WHITE,00,20,.F.,.F.)
			oPnl2:Align := CONTROL_ALIGN_BOTTOM
			
		Define sButton From 5,250 Type 1 Enable Of oPnl2 Action EVAL({|| lRet := fVldLumRui(),If(lRet,oDlg:End(),Nil) })
		Define sButton From 5,280 Type 2 Enable Of oPnl2 Action EVAL({|| lRet := .F.,oDlg:End() })
	
	oSplitter := tSplitter():New( 0,0,oDlg,100,100,0 ) 
		oSplitter:Align := CONTROL_ALIGN_ALLCLIENT
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Painel para selecao - Luminosidade          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lImpLUM
		oPnlL := tPanel():New(00,00,,oSplitter,,,,,,80,00,.F.,.F.)
			oPnlL:Align := CONTROL_ALIGN_LEFT
			
			oPnlL1 := tPanel():New(00,00,,oPnlL,,,,,aColor[ 2 ],00,12,.F.,.F.)
					oPnlL1:Align := CONTROL_ALIGN_TOP
					
					@ 003,006 Say STR0020 Pixel Of oPnlL1 Color aColor[ 1 ] //"Luminosidade"
				
				dbSelectArea(cAliLUM)
				dbSetOrder(01)
				dbGoTop()
				oMarkL := MsSelect():New(cAliLUM,"OK",,aCpL,,@cMarca,{0,0,0,0},,,oPnlL)
				oMarkL:oBrowse:bLDblClick := { || f853MarkOne((cAliLUM)) }
				oMarkL:oBrowse:bAllMark := {||f853MarkAll(cAliLUM) }
				oMarkL:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
				If (cAliLUM)->(RecCount()) == 0
					oMarkL:oBrowse:Disable()
				EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Painel para selecao - Ruido                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lImpRUI
		oPnlR := tPanel():New(00,00,,oSplitter,,,,,,80,00,.F.,.F.)
			oPnlR:Align := CONTROL_ALIGN_RIGHT
				
			oPnlR1 := tPanel():New(00,00,,oPnlR,,,,,aColor[ 2 ],00,12,.F.,.F.)
					oPnlR1:Align := CONTROL_ALIGN_TOP
					
					@ 003,006 Say STR0024 Pixel Of oPnlR1 Color aColor[ 1 ] //"Ruído"
				
				dbSelectArea(cAliRUI)
				dbSetOrder(01)
				dbGoTop()
				oMarkR := MsSelect():New(cAliRUI,"OK",,aCpR,,@cMarca,{0,0,0,0},,,oPnlR)
				oMarkR:oBrowse:bLDblClick := { || f853MarkOne((cAliRUI)) }
				oMarkR:oBrowse:bAllMark := {||f853MarkAll(cAliRUI) }
				oMarkR:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
				If (cAliRUI)->(RecCount()) == 0
					oMarkR:oBrowse:Disable()
				EndIf
	EndIf
	
Activate MsDialog oDlg Centered

//---------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava SX1 secundario - Luminosidade         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImpLUM .And. lRet
	cQryINL := ""
	dbSelectArea(cAliLUM)
	dbSetOrder(02)
	dbSeek(cMarca,.T.)
	While (cAliLUM)->(!Eof()) .And. (cAliLUM)->OK == cMarca
		cQryINL += (cAliLUM)->CODIGO+"/"
		aAdd(aArray[1],(cAliLUM)->CODIGO)  //adiciona no retorno
		dbSelectArea(cAliLUM)
		dbSkip()
	EndDo
	cQryINL := SubStr(cQryINL,1,Len(cQryINL)-1)
	
	dbSelectArea("SX1")
	dbSetOrder(01)
	If dbSeek(cPerg2+"01")
		RecLock("SX1",.F.)
		For nX := 1 To 5
			&("SX1->X1_CNT"+StrZero(nX,2)) := Left(cQryINL,60)
			cQryINL := SubStr(cQryINL,61,Len(cQryINL))
		Next nX
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava SX1 secundario - Ruido                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImpRUI .And. lRet
	cQryINR := ""
	dbSelectArea(cAliRUI)
	dbSetOrder(02)
	dbSeek(cMarca,.T.)
	While (cAliRUI)->(!Eof()) .And. (cAliRUI)->OK == cMarca
		cQryINR += (cAliRUI)->CODIGO+"/"
		aAdd(aArray[2],(cAliRUI)->CODIGO)  //adiciona no retorno
		dbSelectArea(cAliRUI)
		dbSkip()
	EndDo
	cQryINR := SubStr(cQryINR,1,Len(cQryINR)-1)
	
	dbSelectArea("SX1")
	dbSetOrder(01)
	If dbSeek(cPerg2+"02")
		RecLock("SX1",.F.)
		For nX := 1 To 5
			&("SX1->X1_CNT"+StrZero(nX,2)) := Left(cQryINR,60)
			cQryINR := SubStr(cQryINR,61,Len(cQryINR))
		Next nX
	EndIf
EndIf

If lImpLUM
	dbSelectArea(cAliLUM)
	USE
	FErase(cArqLUM + GetDbExtension())
	FErase(cIndL1 + OrdBagExt())
	FErase(cIndL2 + OrdBagExt())
EndIf

If lImpRUI
	dbSelectArea(cAliRUI)
	USE
	FErase(cArqRUI + GetDbExtension())
	FErase(cIndR1 + OrdBagExt())
	FErase(cIndR2 + OrdBagExt())
EndIf

Return aArray

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³f853MarkOne³ Autor ³Felipe Nathan Welter  ³ Data ³ 12/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao chamada no duplo clique em um elemento no markbrowse ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³fR853LR                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function f853MarkOne(cAlias)

dbSelectArea(cAlias)
dbSetOrder(01)
RecLock((cAlias),.F.)
(cAlias)->OK := If(IsMark('OK',cMarca),"  ",cMarca)
MsUnLock(cAlias)

If lImpLUM
	oMarkL:oBrowse:Refresh()
EndIf
If lImpRUI
	oMarkR:oBrowse:Refresh()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³f853MarkAll³ Autor ³Felipe Nathan Welter  ³ Data ³ 12/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava marca em todos os registros no markbrowse (inverte)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³fR853LR                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function f853MarkAll(cAlias)

dbSelectArea(cAlias)
dbSetOrder(01)
dbGoTop()
While (cAlias)->(!Eof())
   RecLock((cAlias),.F.)
   (cAlias)->OK := If(IsMark('OK',cMarca),"  ",cMarca)
   MsUnLock(cAlias)
   dbSkip()
End
dbGoTop()
MsUnLock(cAlias)

If lImpLUM
	oMarkL:oBrowse:Refresh()
EndIf
If lImpRUI
	oMarkR:oBrowse:Refresh()
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fVldLumRui ³ Autor ³Felipe Nathan Welter  ³ Data ³ 12/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se foram selecionados ao menos uma luminosidade/ruido³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³fR853LR                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fVldLumRui()

Local aArea := GetArea()

Local lRet := .T.
Local cMsg := ""

If lImpLUM
	aAreaLUM := (cAliLUM)->(GetArea())
	dbSelectArea(cAliLUM)
	dbSetOrder(02)
	If !dbSeek(cMarca)
		cMsg += STR0020 //"Luminosidade"
	EndIf
	RestArea(aAreaLUM)
EndIf

If lImpRUI
	aAreaRUI := (cAliRUI)->(GetArea())
	dbSelectArea(cAliRUI)
	dbSetOrder(02)
	If !dbSeek(cMarca)
		cMsg += If(!Empty(cMsg),"/","") +STR0024 //"Ruído"
	EndIf
	RestArea(aAreaRUI)
EndIf

If !Empty(cMsg)
	Help(" ",1,STR0048,,STR0049+CRLF+cMsg+".",4,5) //"ATENÇÃO"###"Deve ser selecionado ao menos um agente"
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SomaLinha³ Autor ³ Felipe Nathan Welter  ³ Data ³ 26/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Incrementa Linha e Controla Salto de Pagina                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Somalinha(nLin__)
	If ValType(nLin__) == "N"
	    Lin += nLin__
	Else
		Lin += 60
	Endif
    If Lin > 3000
	    Lin := 300
	    If nPaginaG > 0
		    oPrint:EndPage()
		EndIf
		oPrint:StartPage()
		nPaginaG++
		If nPaginaG != 1
			oPrint:Say(100,2320,Alltrim(Str(nPaginaG,10)),oFont08)
		EndIf
	EndIf
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT853Help

Cria Help

@Parametro cPerg indica o grupo de perguntas.
@author Felipe Helio dos Santos
@since 08/06/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MDT853Help(cPerg)
 
dbSelectArea("SX1")
dbSetOrder(01)

 If lSigaMdtPS
 	If DbSeek(cPerg+"01")
 		NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01"+".",STR0014,.T.) //"Informe o código do cliente para impressão da Ficha de Reconhecimento dos Ambientes de Trabalho."
 	EndIf
 	If DbSeek(cPerg+"02")
		NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"02"+".",STR0015,.T.) //"Informe a loja relacionada ao cliente para impressão da Ficha de Reconhecimento dos Ambientes de Trabalho."
	EndIf 	
 	If DbSeek(cPerg+"03")
		NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"03"+".",STR0016,.T.) //"Informe o laudo a ser considerado na impressão."
 	EndIf
 	If DbSeek(cPerg+"04")
		NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"04"+".",STR0017,.T.) //"Informe o código do termo descritivo a ser utilizado como observação na impressão."
 	EndIf
 	If DbSeek(cPerg+"05")
		NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"05"+".",STR0018,.T.) //"Indique se deseja imprimir a quantidade de agente para riscos luminosidade."	
 	EndIf
 	If DbSeek(cPerg+"06")
		NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"06"+".",STR0019,.T.) //"Indique se deseja imprimir a quantidade de agente para riscos ruído."
 	EndIf
Else 
	If DbSeek(cPerg+"01")
		NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01"+".",STR0016,.T.) //"Informe o laudo a ser considerado na impressão."
	EndIf
	If DbSeek(cPerg+"02")	
		NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"02"+".",STR0017,.T.) //"Informe o código do termo descritivo a ser utilizado como observação na impressão."
	EndIf
	If DbSeek(cPerg+"03")	
		NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"03"+".",STR0018,.T.) //"Indique se deseja imprimir a quantidade de agente para riscos luminosidade."  
	EndIf
	If DbSeek(cPerg+"04")	
		NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"04"+".",STR0019,.T.) //"Indique se deseja imprimir a quantidade de agente para riscos ruído."
	EndIf
EndIf

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MDT853SX1

Cria SX1 no MDT853 e MDT8532;

@Parametro cPerg indica o grupo de perguntas.
@author Guilherme Benkendorf
@since 04/12/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MDT853SX1( cPerg , cPerg2 )
Local aPerg := {}
Local aPerg2:= {}
Local lDepto  := NGCADICBASE("TN0_DEPTO" ,"A","TN0",.F.)

lSigaMdtPS := If(Type("lSigaMdtPS") == "L", lSigaMdtPs, If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .T. , .F. ) )

dbSelectArea("SX1")
dbSetOrder(01)
If dbSeek(cPerg+"01")
	If AllTrim(SX1->X1_PERGUNT) <> STR0008  //"Laudo ?"
		While !Eof() .And. SX1->X1_GRUPO == cPerg
			RecLock("SX1",.F.)
			dbDelete()
			MsUnLock("SX1")
			dbSkip()
		EndDo
	EndIf
EndIf

If lSigaMdtPs
	cPerg := "MDT853PS  "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg+"01")
		nTa1 := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
		nTa1L := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))
	
		aAdd(aPerg, {STR0006 ,"C",nTa1 ,0,"MDT005VL01(1) .And. MDT930CLI()","SA1","G"}) //"Cliente ?"
		aAdd(aPerg, {STR0007 ,"C",nTa1L,0,"MDT005VL01(2) .And. MDT930CLI()"," ","G"}) //"Loja"
		aAdd(aPerg, {STR0008 ,"C",12   ,0,"ExistCpo('TO0',mv_par01+mv_par02+Mv_par03,6)","TO0CLI","G"}) //"Laudo ?"
		aAdd(aPerg, {STR0009 ,"C",06   ,0,"ExistCpo('TMZ',mv_par04)","TMZ","G"}) //"Observações ?"
		aAdd(aPerg, {STR0010 ,"N",01   ,0,"naovazio()","","C",STR0011,STR0012}) //"Imp. Luminosidade ?"###"Sim"###"Nao"
		aAdd(aPerg, {STR0013 ,"N",01   ,0,"naovazio()","","C",STR0011,STR0012}) //"Imp. Ruido ?"###"Sim"###"Nao"
		
		NGCHKSX1(cPerg,aPerg)
	Endif
Else
	dbSelectArea("SX1")
	dbSetOrder(01) 
	If !dbSeek(cPerg+"01")
		aAdd(aPerg, {STR0008 ,"C",12,0,"ExistCpo('TO0',mv_par01)","TO0","G"}) //"Laudo ?"
		aAdd(aPerg, {STR0009 ,"C",06,0,"ExistCpo('TMZ',mv_par02)","TMZ","G"}) //"Observações ?"
		aAdd(aPerg, {STR0010 ,"N",01,0,"naovazio()","","C",STR0011,STR0012}) //"Imp. Luminosidade ?"###"Sim"###"Nao"
		aAdd(aPerg, {STR0013 ,"N",01,0,"naovazio()","","C",STR0011,STR0012}) //"Imp. Ruido ?"###"Sim"###"Nao"
	
		NgHelp("."+AllTrim(cPerg)+"01"+".",STR0016,.T.) //"Informe o laudo a ser considerado na impressão."
		NgHelp("."+AllTrim(cPerg)+"02"+".",STR0017,.T.) //"Informe o código do termo descritivo a ser utilizado como observação na impressão."
		NgHelp("."+AllTrim(cPerg)+"03"+".",STR0018,.T.) //"Indique se deseja imprimir a quantidade de agente para riscos luminosidade."
		NgHelp("."+AllTrim(cPerg)+"04"+".",STR0019,.T.) //"Indique se deseja imprimir a quantidade de agente para riscos ruído."
		NGCHKSX1(cPerg,aPerg)
	EndIf
EndIf

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek(cPerg2+"01")
	aPerg2 := {}
	aAdd(aPerg2, {STR0020,"C",60,0,"","","G"}) //"Luminosidade"
	aAdd(aPerg2, {STR0021       ,"C",60,0,"","","G"}) //"Ruido"
	NGCHKSX1(cPerg2,aPerg2)
EndIf

dbSelectArea("SX1")
dbSetOrder( 1 )
//Observações
If dbSeek(cPerg+"02") .And. SX1->X1_PERGUNT <> STR0009
	RecLock("SX1", .F.)
	SX1->X1_PERGUNT := STR0009//"Observações ?"
	SX1->X1_PERSPA  := STR0009
	SX1->X1_PERENG  := STR0009
	MsUnLock("SX1")
EndIf
//Imp. Luminosidade ?
If dbSeek(cPerg+"03") .And. SX1->X1_DEF02 <> STR0012
	RecLock("SX1", .F.)
	SX1->X1_DEF02   := STR0012//Não
	SX1->X1_DEFSPA2 := STR0012
	SX1->X1_DEFENG2 := STR0012
	MsUnLock("SX1")
EndIf
//Imp. Ruido ?
If dbSeek(cPerg+"04") .And. SX1->X1_DEF02 <> STR0012
	RecLock("SX1", .F.)
	SX1->X1_DEF02   := STR0012//Não
	SX1->X1_DEFSPA2 := STR0012
	SX1->X1_DEFENG2 := STR0012
	MsUnLock("SX1")
EndIf

Return