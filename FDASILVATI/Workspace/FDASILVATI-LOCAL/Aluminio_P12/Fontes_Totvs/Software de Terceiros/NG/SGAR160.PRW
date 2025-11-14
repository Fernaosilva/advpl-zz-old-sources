#INCLUDE "SGAR160.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 04
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SGAR160  ³ Autor ³ Felipe Nathan Welter  ³ Data ³ 09/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio das Ordens dos Planos de Simulacao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SigaSGA                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SGAR160()     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Local cString := "TBN"
Local cDesc1  := STR0001 //"Relatorio das Ordens dos Planos de Simulação."
Local cDesc2  := STR0002 //"Atraves dos parametros o usuario podera efetuar a selecao desejada."
Local cDesc3  := ""
Local wnRel   := "SGAR160"

Private aReturn  := { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey := 0
Private cPerg    := "SGR160"+Space(Len(SX1->X1_GRUPO)-6) 
Private Titulo   := STR0005 //"Relatorio das Ordens de Simulação"
Private Tamanho  := "M"
Private aPerg :={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros      ³
//³ MV_PAR01     // De Plano Simulacao ?      ³
//³ MV_PAR02     // Ate Plano Simulacao ?     ³
//³ MV_PAR03     // De Data Prev. ?           ³
//³ MV_PAR04     // Ate Data Prev. ?          ³
//³ MV_PAR05     // Ordens Terminadas ?       ³
//³ MV_PAR06     // Situacao ?                ³
//³ MV_PAR07     // Mostrar CheckLists ?      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SgaRecStr()

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnRel := SetPrint(cString,wnRel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,"")

If nLastKey = 27
	Set Filter To
	dbSelectArea("TBN")
	NGRETURNPRM(aNGBEGINPRM)
	Return
EndIf

SetDefault(aReturn,cString)

RptStatus({|lEnd| R160Imp(@lEnd,wnRel,Titulo,Tamanho)},Titulo)

dbSelectArea("TBN")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R160Imp  ³ Autor ³ Felipe Nathan Welter  ³ Data ³ 09/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada do Relatorio.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaSGA                                                    ³±±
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
Static Function R160Imp(lEnd,wnRel,Titulo,Tamanho)
Local cRodaTxt := ""
Local nCntImpr := 0

Local cCodPla := ""
Local cCodChk := ""
Local lPrint  := .F.

Private li := 80 ,m_pag := 1
Private NomeProg := "SGAR160"
Private Cabec1   := " "
Private Cabec2   := " "               
Private Inclui   := .T.   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve comprimir ou nao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIf(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Cabecalhos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//          1         2         3         4         5         6         7         8         9         0         1         2         3
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//
//Plano de Simulação: XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//    Data........:  99/99/9999      Situacao: XXXXXXXXXX      Terminado: XXX
//        Data Inicial:  99/99/9999      Plano Inicial: XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//        Data Final..:  99/99/9999      Plano Final..: XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//
//        Ordem XXXXXX
//           Data Prev.:   99/99/9999       Data Real.:   99/99/9999       Data Final.:  99/99/9999
//           
//           CheckList: XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//              XXXXXXXXXXXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   Informar   Resposta: XXX
//              XXXXXXXXXXXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   Marcar
//              XXXXXXXXXXXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   Informar   Resposta: XXX
//
//           CheckList: XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//              XXXXXXXXXXXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   Informar   Resposta: XXX
//

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o indice de leitura do arquivo de Ordens de Simulacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TBN")
dbSetOrder(02)
dbSeek(xFilial("TBN")+MV_PAR01,.T.)
SetRegua(LastRec())

While TBN->(!Eof()) .And. TBN->TBN_CODPLA <= MV_PAR02
	
	If lEnd
		@ Prow()+1,001 PSay STR0027 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	IncRegua()
	
	
	If TBN->TBN_DATINP < MV_PAR03 .Or. TBN->TBN_DATINP > MV_PAR04
		dbSelectArea("TBN")
		dbSkip()
		Loop
	EndIf
	
	If MV_PAR05 != 1 .And. Val(TBN->TBN_TERMIN) == 1
		dbSelectArea("TBN")
		dbSkip()
		Loop
	EndIf
	
	If MV_PAR06 != 4 .And. Val(TBN->TBN_SITUAC) != MV_PAR06
		dbSelectArea("TBN")
		dbSkip()
		Loop
	EndIf
	
	
	dbSelectArea("TBM")
	dbSetOrder(01)
	If dbSeek(xFilial("TBM")+TBN->TBN_CODPLA)
		
		If TBN->TBN_CODPLA != cCodPla
			
			lPrint := .T.
			
			SomaLinha()
			@ Li,000 PSay STR0028+": "+TBN->TBN_CODPLA //"Plano de Simulação"
			@ Li,027 PSay "- "+TBM->TBM_DESPLA
			cCodPla := TBN->TBN_CODPLA
			
			SomaLinha()
			@ Li,004 PSay STR0029+Replicate(".",12-Len(STR0029))+": "+DTOC(TBM->TBM_DATPLA) //"Data"###"Data"
			@ Li,035 PSay STR0030+": "+NGRETSX3BOX('TBM_SITUAC',TBM->TBM_SITUAC) //"Situacao"
			@ Li,061 PSay STR0031+": "+NGRETSX3BOX('TBM_TERMI',TBM->TBM_SITUAC) //"Terminado"
			
			SomaLinha()
			@ Li,004 PSay STR0032+Replicate(".",12-Len(STR0032))+": "+DTOC(TBM->TBM_DATINI) //"Data Inicial"###"Data Inicial"
			@ Li,035 PSay STR0033+Replicate(".",13-Len(STR0033))+": "+TBM->TBM_PLAINI //"Plano Inicial"###"Plano Inicial"
			@ Li,061 PSay "- "+SubStr(NGSEEK("TBB",TBM->TBM_PLAINI,1,"TBB_DESPLA"),1,40)
			
			SomaLinha()
			@ Li,004 PSay STR0034+Replicate(".",12-Len(STR0034))+": "+DTOC(TBM->TBM_DATFIM) //"Data Cancel."###"Data Cancel."
			@ Li,035 PSay STR0035+Replicate(".",13-Len(STR0035))+": "+TBM->TBM_PLAFIM //"Plano Final"###"Plano Final"
			@ Li,061 PSay "- "+SubStr(NGSEEK("TBB",TBM->TBM_PLAFIM,1,"TBB_DESPLA"),1,40)
			
			SomaLinha()
		EndIf
		
		SomaLinha()
		@ Li,008 PSay STR0036+Space(01)+TBN->TBN_CODORD //"Ordem"
		
		SomaLinha()
		@ Li,008 PSay AllTrim(NGRETTITULO("TBN_DATINP"))+":"
		@ Li,022 PSay TBN->TBN_DATINP Picture '99/99/9999'
		@ Li,039 PSay AllTrim(NGRETTITULO("TBN_DATINR"))+":"
		@ Li,053 PSay TBN->TBN_DATINR Picture '99/99/9999'
		@ Li,070 PSay AllTrim(NGRETTITULO("TBN_DATFIN"))+":"
		@ Li,084 PSay TBN->TBN_DATFIN Picture '99/99/9999'
		
		SomaLinha()
		//Impressao dos CheckList's
		If MV_PAR07 == 1
			dbSelectArea("TBQ")
			dbSetOrder(01)
			dbSeek(xFilial("TBQ")+TBN->TBN_CODORD+TBN->TBN_CODPLA,.T.)
			While TBQ->(!Eof()) .And. TBQ->TBQ_FILIAL == xFilial("TBQ") .And.;
					TBQ->TBQ_ORDEM == TBN->TBN_CODORD .And. TBQ->TBQ_PLANO == TBN->TBN_CODPLA
				
				cCodChk := ""
				dbSelectArea("TBR")
				dbSetOrder(01)
				dbSeek(xFilial("TBR")+TBQ->TBQ_ORDEM+TBQ->TBQ_PLANO+TBQ->TBQ_CHKLIS,.T.)
				While TBR->(!Eof()) .And. TBR->TBR_FILIAL == xFilial("TBR") .And.;
						TBR->TBR_ORDEM == TBQ->TBQ_ORDEM .And. TBR->TBR_PLANO == TBQ->TBQ_PLANO .And. TBR->TBR_CHKLIS == TBQ->TBQ_CHKLIS
					
					If TBR->TBR_CHKLIS != cCodChk
						SomaLinha()
						@ Li,011 PSay STR0037+": "+TBR->TBR_CHKLIS+" - "+SubStr(NGSEEK("TBD",TBR->TBR_CHKLIS,1,"TBD_DESCHK"),1,60) //"CheckList"
						cCodChk := TBR->TBR_CHKLIS
					EndIf
					
					SomaLinha()
					dbSelectArea("TBE")
					dbSetOrder(01)
					If dbSeek(xFilial("TBE")+TBR->TBR_CHKLIS+TBR->TBR_OPCAO)
						@ Li,014 PSay TBR->TBR_OPCAO+" - "+SubStr(TBE->TBE_DESOPC,1,40)
						@ Li,075 PSay NGRETSX3BOX("TBE_TIPRES",TBE->TBE_TIPRES)
						If TBE->TBE_TIPRES == "2"
							@ Li,086 PSay STR0038+": "+TBR->TBR_RESPOS //"Resposta"
						EndIf
					EndIf
					
					dbSelectArea("TBR")
					dbSkip()
				EndDo
				
				If !Empty(cCodChk)
					SomaLinha()
				EndIf
				
				dbSelectArea("TBQ")
				dbSkip()
			EndDo
		EndIf
		
	EndIf
	
	dbSelectArea("TBN")
	dbSkip()
End

Roda(nCntImpr,cRodaTxt,Tamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("TBN")
Set Filter To

If !lPrint
	MsgInfo(STR0039) //"Não há nada para imprimir no relatório."
	Return .F.
Endif

Set device to Screen 

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
EndIf

MS_FLUSH()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SomaLinha ³ Autor ³ Felipe Nathan Welter  ³ Data ³ 09/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Incrementa Linha e Controla Salto de Pagina                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SGAR160                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SomaLinha()
Local nVerif := If(nTIPO==15,75,58)
Li++
If Li > nVerif .And. Li <> 81
	Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Somalinha()
EndIf 
If Li == 81
	Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
EndIf     
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} SgaRecStr

Cria/Altera perguntas
 
@author Juliani Schlickmann Damasceno
@since 27/11/2014
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function SgaRecStr()

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek(cPerg+"01")
	aPerg := {}
	aAdd(aPerg, {STR0006 ,"C",06,0,"If(Empty(MV_PAR01),.T., ExistCpo('TBM',MV_PAR01))","TBM","G"}) //"De Plano Simulacao ?"
	aAdd(aPerg, {STR0007 ,"C",06,0,"If(AteCodigo('TBM',MV_PAR01,MV_PAR02),.T.,.F.)","TBM","G"}) //"Ate Plano Simulacao ?"
	aAdd(aPerg, {STR0008 ,"D",08,0,"NaoVazio()","","G"}) //"De Data Prev. ?"
	aAdd(aPerg, {STR0009 ,"D",08,0,"(MV_PAR04 >= MV_PAR03)","","G"}) //"Ate Data Prev. ?"
	aAdd(aPerg, {STR0010 ,"N",01,0,"NaoVazio()","","C",STR0011,STR0012}) //"Ordens Terminadas ?"###"Sim"###"Nao"
	aAdd(aPerg, {STR0013 ,"N",01,0,"NaoVazio()","","C",STR0014,STR0015,STR0016,STR0017}) //"Situacao ?"###"Canceladas"###"Pendentes"###"Liberadas"###"Todas"
	aAdd(aPerg, {STR0018 ,"N",01,0,"NaoVazio()","","C",STR0011,STR0012}) //"Mostrar CheckLists ?"###"Sim"###"Nao"
	NGChkSX1(cPerg,aPerg)
	
	NgHelp('.'+AllTrim(cPerg)+"01"+'.',STR0019) //"Informe a partir de qual Plano de Simulação deseja visualizar as Ordens de Simulação."
	NgHelp('.'+AllTrim(cPerg)+"02"+'.',STR0020+Replicate("Z",6)+STR0021) //"Informe até qual Plano de Simulação deseja visualizar as Ordens de Simulação. Pressione a tecla [F3] para selecionar um Plano ou digite "###" neste campo e deixe o campo acima em branco para considerar todos os Planos."
	NgHelp("."+AllTrim(cPerg)+"03"+".",STR0022) //"Informe a partir de qual data prevista deseja visualizar as Ordens de Simuação."
	NgHelp("."+AllTrim(cPerg)+"04"+".",STR0023) //"Informe até qual data prevista deseja visualizar as Ordens de Simulação."
	NgHelp("."+AllTrim(cPerg)+"05"+".",STR0024) //"Informe se deseja apresentar Ordens de Simulação terminadas."
	NgHelp("."+AllTrim(cPerg)+"06"+".",STR0025) //"Informe qual situação das Ordens de Simulação deseja apresentar no relatório."
	NgHelp("."+AllTrim(cPerg)+"07"+".",STR0026) //"Informe se deseja apresentar os checklists das Ordens de Simulação."

Else
	If dbSeek(cPerg + "01") .And. SX1->X1_PERGUNT <> "De Plano Simulação ?"
		RecLock("SX1", .F.)
		SX1->X1_PERGUNT	:= STR0006
		SX1->X1_PERSPA	:= STR0006
		SX1->X1_PERENG	:= STR0006
		MsUnLock("SX1")
	Endif
	
	// MV_PAR02
	If dbSeek(cPerg + "02") .And. SX1->X1_PERGUNT <> "Até Plano Simulação ?"
		RecLock("SX1", .F.)
		SX1->X1_PERGUNT	:= STR0007
		SX1->X1_PERSPA	:= STR0007
		SX1->X1_PERENG	:= STR0007
		MsUnLock("SX1")
	Endif
	
	// MV_PAR03
	If dbSeek(cPerg + "03") .And. SX1->X1_PERGUNT <> "De Data Prev. ?"
		RecLock("SX1", .F.)
		SX1->X1_PERGUNT	:= STR0008
		SX1->X1_PERSPA	:= STR0008
		SX1->X1_PERENG	:= STR0008
		MsUnLock("SX1")
	Endif
	
	// MV_PAR04
	If dbSeek(cPerg + "04") .And. SX1->X1_PERGUNT <> "Até Data Prev. ?"
		RecLock("SX1", .F.)
		SX1->X1_PERGUNT	:= STR0009
		SX1->X1_PERSPA	:= STR0009
		SX1->X1_PERENG	:= STR0009
		MsUnLock("SX1")
	Endif
	
	// MV_PAR05
	If dbSeek(cPerg + "05") .And. SX1->X1_PERGUNT <> "Ordens Terminadas ?" 
		RecLock("SX1", .F.)
		SX1->X1_PERGUNT	:= STR0010
		SX1->X1_PERSPA	:= STR0010
		SX1->X1_PERENG	:= STR0010
		SX1->X1_DEF01		:= STR0011
		SX1->X1_DEFSPA1	:= STR0011
		SX1->X1_DEFENG1	:= STR0011
		SX1->X1_DEF02		:= STR0012
		SX1->X1_DEFSPA2	:= STR0012
		SX1->X1_DEFENG2	:= STR0012
		MsUnLock("SX1")
	Endif
	
	// MV_PAR06
	If dbSeek(cPerg + "06") .And. SX1->X1_PERGUNT <> "Situação ?"
		RecLock("SX1", .F.)
		SX1->X1_PERGUNT	:= STR0013
		SX1->X1_PERSPA	:= STR0013
		SX1->X1_PERENG	:= STR0013
		SX1->X1_DEF01		:= STR0014
		SX1->X1_DEFSPA1	:= STR0014
		SX1->X1_DEFENG1	:= STR0014 
		SX1->X1_DEF02		:= STR0015
		SX1->X1_DEFSPA2	:= STR0015
		SX1->X1_DEFENG2	:= STR0015 
		SX1->X1_DEF03		:= STR0016
		SX1->X1_DEFSPA3	:= STR0016
		SX1->X1_DEFENG3	:= STR0016 
		SX1->X1_DEF04		:= STR0017
		SX1->X1_DEFSPA4	:= STR0017
		SX1->X1_DEFENG4	:= STR0017
		MsUnLock("SX1")
	Endif
	
	// MV_PAR07
	If dbSeek(cPerg + "07") .And. SX1->X1_PERGUNT <> "Mostrar CheckLists ?"
		RecLock("SX1", .F.)
		SX1->X1_PERGUNT	:= STR0018
		SX1->X1_PERSPA	:= STR0018
		SX1->X1_PERENG	:= STR0018
		SX1->X1_DEF01		:= STR0011
		SX1->X1_DEFSPA1	:= STR0011
		SX1->X1_DEFENG1	:= STR0011
		SX1->X1_DEF02		:= STR0012
		SX1->X1_DEFSPA2	:= STR0012
		SX1->X1_DEFENG2	:= STR0012
		MsUnLock("SX1")
	Endif
EndIf



Return