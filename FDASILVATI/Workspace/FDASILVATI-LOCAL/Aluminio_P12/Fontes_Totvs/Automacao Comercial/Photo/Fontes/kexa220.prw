#INCLUDE "KEXA220.CH"
#Include "FiveWin.ch"
#Include "Font.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Kexa220	³ Autor ³ Kelly Christine Lopes ³ Data ³ 19/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferencia de dados entre filiais - Importacao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Kexa220(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja - Especifico Kodak								  ³±±
±±³    		 ³ Este Programa foi desenvolvido a partir do Proprio Fonte do³±±
±±³    		 ³ Protheus. O Programa Loja240.PRW foi copiado para  KEXA220.³±±
±±³    		 ³ PRW, e foram incluidos as Importacoes de Transferencias das³±±
±±³    		 ³ Bases de Dados Especificas da Kodak. 					  ³±±
±±³    		 ³ Portanto, este Programa e' responsavel pela Importacao dos ³±±
±±³    		 ³ Arquivos de Transferencia entre Filiais, tanto os proprios ³±±
±±³    		 ³ do Siga, quando os Especificos do Cliente Kodak.			  ³±±
±±³    		 ³                                                 			  ³±±
±±³Alteracao ³ Marcos Farinelli - 20/10/00                     			  ³±±
±±³    		 ³ Termino de Desenvolvimento.                     			  ³±±
±±³    		 ³                                                 			  ³±±
±±³Alteracao ³ Ronaldo Ricardo - 08/01/01                      			  ³±±
±±³			 ³ Inclusao da rotina para importar os cadastros para a       ³±±
±±³    		 ³                                                 			  ³±±
±±³Alteracao ³ Marcelo Luis Hruschka - 27/06/01							  ³±±
±±³			 ³ Inclusao da importacao do SFC/SFB/SF5/PA9/PB1/PB2/PB3	  ³±±
±±³    		 ³                                                 			  ³±±
±±³Alteracao ³ Marcelo Luis Hruschka - 03/08/01							  ³±±
±±³			 ³ Inclusao da importacao do SX6 - MV_DOCSEQ e MV_ULMES 	  ³±±
±±³    		 ³                                                 			  ³±±
±±³Alteracao ³ Sergio Morilo - 23/08/01                                   ³±±
±±³			 ³ Rotinas de exclusao de registros deletados na importacao.  ³±±
±±³    		 ³                                                 			  ³±±
±±³Alteracao ³ Fabio Fongaro - 16/04/2003                                 ³±±
±±³			 ³ Importacao do arquivo PD7 - Cadastro de Rolos              ³±±
±±³    		 ³                                                 			  ³±±
±±³Alteracao | Fabio Fongaro - 17/04/2003                                 ³±±
±±³          | - Quando for transferencia por disquete, controlar a leitu-³±±
±±³          ³ ra em mais de um disquete se necessario.                   ³±±
±±³    		 ³                                                 			  ³±±
±±³Alteracao | Fabio Fongaro - 15/05/2003                                 ³±±
±±³          | - Incluir a importacao do arquivo SBM. Ocorrencia encontra-³±±
±±³          ³ da pelo RPS Fotografias.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ KEXA220	³ Autor ³ Mario Angelo			³ Data ³ 27.12.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Recebimento de Arquivos Enviados por filiais				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KEXA220(void)											   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³F bio F.Pessoa³12/09/99³20057A³Na fun‡Æo K220SA1() colocar o campo      ³±±
±±³              ³        ³      ³A1_LOJA na chave de pesquisa.            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA220()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   oFont,oDataArq,oDlgReceb,oButton1,oButton2
Local   dDataArq := Msdate()

Private cAlias:=Alias()
Private cArq  :=""
Private _cCtrlFid := Upper(Alltrim(GetNewPar("MV_FIDLJMT","L")))  //Controle da Fidelidade pela Loja ou Matriz
Private _cMatriz  := KMatriz()  //verifica se esta Loja e a Matriz
Private cOrigem , cDestino

//Se nao existir o parametro sai do programa
If _cMatriz == "2"
	Return
EndIf

// Recepcao de Arquivos
DEFINE MSDIALOG oDlgReceb FROM 39,85 TO 230,340 TITLE OemToAnsi(STR0009)  PIXEL OF oMainWnd
DEFINE FONT oFont NAME "Ms Sans Serif" BOLD

// Objetivo do Programa
@ 7, 4 TO 60, 121 LABEL STR0010 OF oDlgReceb  PIXEL

//       Este programa consiste em recuperar
// jogos de arquivos que foram gerados pelas Filiais,
// incluindo-os no movimento geral da Matriz.
@ 19, 15 SAY OemToAnsi(STR0011 + STR0012 + STR0013 )		SIZE 100, 40 OF oDlgReceb PIXEL FONT oFont

// Data Base:
@ 65, 5	SAY STR0014 SIZE 48, 7 OF oDlgReceb PIXEL
@ 64, 37 MSGET oDataArq Var dDataArq SIZE 36, 8 OF oDlgReceb PIXEL

@ 80,37   	BUTTON  oButton1 Prompt OemToAnsi(STR0034)  Size 25,15 Pixel ;
Action (nOpcA := 1 ,K220Testa(oDlgReceb,dDataArq,1),oDlgReceb:End()) of oDlgReceb // Por Email
@ 80,67   	BUTTON  oButton2 Prompt OemToAnsi(STR0035)  Size 25,15 Pixel ;
Action (nOpcA := 2 ,K220Testa(oDlgReceb,dDataArq,2),oDlgReceb:End()) of oDlgReceb // Por Disquete
DEFINE SBUTTON FROM 80,97 TYPE 2 ENABLE OF oDlgReceb	ACTION (nOpcA := 3 ,oDlgReceb:End())

ACTIVATE MSDIALOG oDlgReceb CENTERED
oFont:End()

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220Testa ³ Autor ³Kelly Christine Lopes ³ Data ³ 19/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz testes nos arquivos de recepcao por Arquivo no Windows ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ K220Testa												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function K220Testa(oDlgReceb,dDataArq,cParam)

Local 	I
Local	lContinua := .T.
Local _cSX2Filtro := SX2->(DbFilter())

Private cDiret 	  := OemToAnsi(STR0039)    // \RECEBER\
Private cDiretBk  := OemToAnsi(STR0076)    // \RECEBER\BACKUP\"
Private	aDirect   := {}

//Limpa filtro do SX2
dbSelectArea("SX2")
Set Filter to

If cParam == 1 // Por Email
	
	aDirect := DIRECTORY(cDiret+"*.TR*")
	
Else // Por Disquete
	
	MsgInfo(OemToAnsi(STR0040),OemToAnsi(STR0037))		// "Insira o Disquete no Drive A: "
	
	aDirect := DIRECTORY("A:\*.TR*")
	If Len(aDirect) == 0
		MsgInfo(OemToAnsi(STR0038),OemToAnsi(STR0037))
		// "Nao Existem Arquivos com extensao .TRF ou .TRE a Serem Importados. Verifique."
	Else
		MontaDir(OemToAnsi(STR0041))	// "\RECEBER"
		// Verifica a necessidade de multi volumes
		WHILE .T.
			For I:= 1 To Len(aDirect)
				cOrigem  := "A:\"+aDirect[I,1]
				// cDestino := "\RECEBER\"+aDirect[I,1]
				cDestino := STR0039+aDirect[I,1]
				MsgRun(OemToAnsi(STR0102)+cOrigem+"...",OemToAnsi(STR0103),{|| __COPYFILE(cOrigem,cDestino) }) // "Copiando arquivo " "Leitura do Disco"
				
				If	!FILE(cDestino)
					MsgInfo(OemToAnsi(STR0042),OemToAnsi(STR0037)) // "Nao foi possivel copiar o Arquivo do Drive A:. Verifique."
					Return
				Endif
			Next
			
			// Verifica se tem continuacao de outro disco
			IF FILE("A:\KRMSENV.CON")
				MsgAlert(OemToAnsi(STR0104)) // "Por favor insira o proximo disco..."
				WHILE !FILE("A:\*.TR*")
					IF !MsgYesNo(OemToAnsi(STR0105),OemToAnsi(STR0106)) // "Insira um disco com dados validos..." "Verificacao do Disco"
						lContinua := .F.
						EXIT
					ENDIF
				ENDDO
				
				IF lContinua
					aDirect := DIRECTORY("A:\*.TR*")
				ENDIF
			ELSE
				EXIT
			ENDIF
		ENDDO
		
		cDiret 	:= OemToAnsi(STR0039)
	Endif
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria diretorio receber e backup            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CRIADIR()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro - Parametro que sera executado   ³
//³Mensagem de Tela - Enquando executa        |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// #define STR0079 "Aguarde executando rotina do parametro MV_IMPBAT"
MvRotina("MV_IMPBAT",OemToAnsi(STR0079))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida pela data solicitada                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDirect := DIRECTORY(cDiret+"*.TR*")
lContinua := (ASCAN(aDirect,{|x| SUBSTR(x[1],7,2) == STRZERO(DAY(dDataArq),2,0) }) <> 0)
If	! lContinua
	Help("",1,"NOTRANSFER")
	lRedigita := .F.
	Return
Endif

//For I:= 1 To Len(aDirect)
//	If	Subst(aDirect[I,1],7,2) <> StrZero(Day(dDataArq),2,0)
//		Help("",1,"NOTRANSFER")
//		Return(.F.)
//	Endif
//Next


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³1)Verifica se ha informacoes a serem       ³
//³  exportadas                               |
//³2)Faz BACKUP                               |
//³3)Limpa o BACKUP do diretorio atual        |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !IMPDIR()
	Return(.f.)                    // Nao ha arq. a serem importados
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tenta Travar o SX2 Para a Manutencao       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ReclockX2()
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa Rotina de Importacao               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDirect := DIRECTORY(cDiret+"*.TR*")
Regua220(aDirect,dDataArq)

//Reabilita filtro do SX2
DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre SX2 - Compartilhado                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjAbreCom()

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Regua220  ³ Autor ³ Aline C.Vale 		  ³ Data ³ 03.10.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Regua de Importacao                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Regua220 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Regua220(aDirect,dDataArq)

Private oAliasTrf
Private cAliasTrf := ""
Private nFile	:= 0
Private lAbort := .T.
Private nMeter := 0
Private oDlgRegua,oBtnParar,oMeter,oAliasTrf
Private nRegs := 0

DEFINE DIALOG oDlgRegua FROM 0,0 TO 7, 40 STYLE nOr( DS_MODALFRAME, WS_POPUP )
@	2,	1  Say STR0030 OF oDlgRegua PIXEL			//"Transferindo "
@	2, 35  Say oAliasTrf Var cAliasTrf SIZE 190, 20 OF oDlgRegua PIXEL

@ 1.9, 1		METER oMeter VAR nFile TOTAL len(aDirect) SIZE 150, 10 OF oDlgRegua;
BARCOLOR GetSysColor(13),GetSysColor()

DEFINE SBUTTON oBtnParar FROM  40,127 TYPE 2 ENABLE OF oDlgRegua;
ACTION ( lAbort := .f. , oDlgRegua:End() )
SetKey(27, oBtnParar:bAction)

nWidth := oDlgRegua:nRight - oDlgRegua:nLeft

oDlgRegua:bStart := {|| CursorWait(),K220Receb(lAbort,aDirect,dDataArq),CursorArrow(),oDlgRegua:End()}

ACTIVATE DIALOG oDlgRegua CENTER

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³K220Receb ³ Autor ³ Aline C. Vale 		  ³ Data ³ 08/10/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chama func”es de Recep‡„o de Arquivos exibindo DIALOG Regua ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³K220Receb()   															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220Receb(lAbort,aDirect,dDataArq)

Local	I

For I:= 1 To Len(aDirect)
	// se nao for do dia, pula
	IF SUBSTR(aDirect[I,1],7,2) != STRZERO(DAY(dDataArq),2,0)
		LOOP
	ENDIF
	
	// SET DELETE OFF
	SET(11,"OFF")
	
	If lAbort  // nao cancelou
		If	Left(aDirect[I,1],2) == "B1" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SB1","B1_FILIAL+B1_COD",1)
		ElseIf	Left(aDirect[I,1],2) == "B0" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SB0","B0_FILIAL+B0_COD",1)
		ElseIf	Left(aDirect[I,1],2) == "BM" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SBM","BM_FILIAL+BM_GRUPO",1)
		ElseIf	Left(aDirect[I,1],2) == "A1" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SA1","A1_FILIAL+A1_COD+A1_LOJA",1)
		ElseIf	Left(aDirect[I,1],2) == "A2" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SA2","A2_FILIAL+A2_COD+A2_LOJA",1)
		ElseIf	Left(aDirect[I,1],2) == "E2" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SE2","E2_MSFIL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA","KEXSE21",.T.)
		ElseIf	Left(aDirect[I,1],2) == "E1" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SE1","E1_MSFIL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO","KEXSE110",.T.)
		ElseIf	Left(aDirect[I,1],2) == "EF" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SEF","EF_MSFIL+EF_BANCO+EF_AGENCIA+EF_CONTA+EF_NUM","KEXSEF3",.T.)
		ElseIf	Left(aDirect[I,1],2) == "F1" .AND. Right(aDirect[I,1],3) == "TRF"
			K220SF1(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "D1" .AND. Right(aDirect[I,1],3) == "TRF"
			K220SD1(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "L1" .AND. Right(aDirect[I,1],3) == "TRF"
			K220SL1(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "R1" .AND. Right(aDirect[I,1],3) == "TRF"	//Cabecalho do Remito de Saida
			K220SF2(aDirect[I,1],.T.)
		ElseIf	Left(aDirect[I,1],2) == "R2" .AND. Right(aDirect[I,1],3) == "TRF"  //Itens do Remito de Saida
			K220SD2(aDirect[I,1],.T.)
		ElseIf	Left(aDirect[I,1],2) == "R3" .AND. Right(aDirect[I,1],3) == "TRF"  //Cabecalho do Remito de Entrada
			K220SF1(aDirect[I,1],.T.)
		ElseIf	Left(aDirect[I,1],2) == "R4" .AND. Right(aDirect[I,1],3) == "TRF"	 //Itens do Remito de Entrada
			K220SD1(aDirect[I,1],.T.)
		ElseIf	Left(aDirect[I,1],2) == "L2" .AND. Right(aDirect[I,1],3) == "TRF"
			K220SL2(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "L4" .AND. Right(aDirect[I,1],3) == "TRF"
			K220SL4(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "F2" .AND. Right(aDirect[I,1],3) == "TRF"
			K220SF2(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "D2" .AND. Right(aDirect[I,1],3) == "TRF"
			K220SD2(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "E5" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SE5","E5_MSFIL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ",10)
		ElseIf	Left(aDirect[I,1],2) == "E3" .AND. Right(aDirect[I,1],3) == "TRF"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³K220TRB(oDlgRegua,aDirect[I,1],"SE3","E3_FILIAL+E3_PREFIXO+E3_NUM+E3_PARCELA+E3_SEQ",1)              ³
			//³==> Alterado por Marcelo Luis Hruschka em 15/08/2003, para considerar o vendedor na busca de comissao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			K220TRB(aDirect[I,1],"SE3","E3_FILIAL+E3_VEND+E3_PREFIXO+E3_NUM+E3_PARCELA+E3_SEQ",2)
			
		ElseIf	Left(aDirect[I,1],2) == "D3" .AND. Right(aDirect[I,1],3) == "TRF"
			K220SD3(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "G1" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SG1","G1_FILIAL+G1_COD+G1_COMP+G1_TRT",1)
		ElseIf	Left(aDirect[I,1],2) == "A1" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PA1","PA1_FILIAL+PA1_ENVELO+PA1_CODCLI+PA1_LOJA",1)
		ElseIf	Left(aDirect[I,1],2) == "A2" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PA2","PA2_FILIAL+PA2_ENVELO+PA2_CLIENT+PA2_LOJA+PA2_ITEM",1)
		ElseIf	Left(aDirect[I,1],2) == "A3" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PA3","PA3_FILIAL+PA3_GUIA",1)
		ElseIf	Left(aDirect[I,1],2) == "A4" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PA4","PA4_FILIAL+PA4_GUIA+PA4_ENVELO+PA4_CODCLI+PA4_LOJA",1)
		ElseIf	Left(aDirect[I,1],2) == "A5" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PA5","PA5_FILIAL+PA5_ENVELO+PA5_CLIENT+PA5_LOJA+DTOS(PA5_DATA)+PA5_HORA",3)
		ElseIf	Left(aDirect[I,1],2) == "A6" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PA6","PA6_FILIAL+DTOS(PA6_DATA)+PA6_ENVELO",3)
		ElseIf	Left(aDirect[I,1],2) == "LK" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SLK","LK_FILIAL+LK_CODBAR",1)
		ElseIf	Left(aDirect[I,1],2) == "B2" .AND. Right(aDirect[I,1],3) == "TRF"
			K220SB2(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "A8" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PA8","PA8_FILIAL+DTOS(PA8_DATA)+PA8_PRODUT",1)
		ElseIf	Left(aDirect[I,1],2) == "B5" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PB5","PB5_FILIAL+PB5_CODKIT+PB5_CODPRO",1)
		ElseIf	Left(aDirect[I,1],2) == "B6" .AND. Right(aDirect[I,1],3) == "TRE"
			K220PB6(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "B7" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PB7","PB7_FILIAL+PB7_NUMMAQ",1)
		ElseIf	Left(aDirect[I,1],2) == "B8" .AND. Right(aDirect[I,1],3) == "TRE"
			K220PB8(aDirect[I,1])
		ElseIf	Left(aDirect[I,1],2) == "C3" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PC3","PC3_FILIAL+PC3_ENVELO+PC3_CODCLI+PC3_LOJA",1)
		ElseIf	Left(aDirect[I,1],2) == "C4" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PC4","PC4_FILIAL+PC4_PRODUT+PC4_UM+PC4_SEGUM",1)
		ElseIf	Left(aDirect[I,1],2) == "C5" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PC5","PC5_FILIAL+PC5_COD",1)
		ElseIf	Left(aDirect[I,1],2) == "C6" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PC6","PC6_FILIAL+PC6_STATUS",1)
		ElseIf	Left(aDirect[I,1],2) == "C7" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PC7","PC7_FILIAL+PC7_COD",1)
		ElseIf	Left(aDirect[I,1],2) == "D2" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PD2","PD2_FILIAL+PD2_CODIGO",1)
		ElseIf	Left(aDirect[I,1],2) == "D3" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PD3","PD3_FILIAL+PD3_COD",1)
		ElseIf	Left(aDirect[I,1],2) == "D5" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PD5","PD5_FILIAL+PD5_TIPO",1)
		ElseIf	Left(aDirect[I,1],2) == "D6" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PD6","PD6_FILIAL+PD6_MARCA",1)
		ElseIf	Left(aDirect[I,1],2) == "A3" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SA3","A3_FILIAL+A3_COD",1)
		ElseIf	Left(aDirect[I,1],2) == "A6" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SA6","A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON",1)
		ElseIf	Left(aDirect[I,1],2) == "LF" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SLF","LF_FILIAL+LF_COD",1)
		ElseIf	Left(aDirect[I,1],2) == "B9" .AND. Right(aDirect[I,1],3) == "TRF"
			//				K220SB9(aDirect[I,1])
			K220TRB(aDirect[I,1],"SB9","B9_FILIAL+B9_COD+B9_LOCAL+DTOS(B9_DATA)",1)
		ElseIf	Left(aDirect[I,1],2) == "C1" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SC1","C1_FILIAL+C1_NUM+C1_ITEM",1)
		ElseIf	Left(aDirect[I,1],2) == "C7" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SC7","C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN",1)
		ElseIf	Left(aDirect[I,1],2) == "C5" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SC5","C5_FILIAL+C5_NUM",1)
		ElseIf	Left(aDirect[I,1],2) == "C6" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SC6","C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO",1)
		ElseIf	Left(aDirect[I,1],2) == "C9" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SC9","C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO",1)
		ElseIf	Left(aDirect[I,1],2) == "F4" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SF4","F4_FILIAL+F4_CODIGO",1)
		ElseIf	Left(aDirect[I,1],2) == "E4" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SE4","E4_FILIAL+E4_CODIGO",1)
		ElseIf	Left(aDirect[I,1],2) == "FC" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SFC","FC_FILIAL+FC_TES+FC_SEQ+FC_IMPOSTO",1)
		ElseIf	Left(aDirect[I,1],2) == "FB" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SFB","FB_FILIAL+FB_CODIGO",1)
		ElseIf	Left(aDirect[I,1],2) == "F5" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SF5","F5_FILIAL+F5_CODIGO",1)
		ElseIf	Left(aDirect[I,1],2) == "A9" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PA9","PA9_FILIAL+PA9_PROMO",1)
		ElseIf	Left(aDirect[I,1],2) == "B1" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PB1","PB1_FILIAL+PB1_PROMO+PB1_CLI+PB1_LOJA",1)
		ElseIf	Left(aDirect[I,1],2) == "B2" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PB2","PB2_FILIAL+PB2_PROMO+PB2_PROD",1)
		ElseIf	Left(aDirect[I,1],2) == "B3" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PB3","PB3_FILIAL+PB3_PROMO+PB3_PRODPR",1)
		ElseIf	Left(aDirect[I,1],2) == "D7" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PD7","PD7_FILIAL+PD7_NUMERO+PD7_CODIGO",1)
		ElseIf	Left(aDirect[I,1],2) == "X6" .AND. Right(aDirect[I,1],3) == "TRF"
			K220SX6(aDirect[I,1],"SX6","cArq->X6_FIL+cArq->X6_VAR")
		ElseIf	Left(aDirect[I,1],2) == "E1" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PE1","PE1_FILIAL+PE1_CODIGO",1)
		ElseIf	Left(aDirect[I,1],2) == "E2" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PE2","PE2_FILIAL",1)
		ElseIf	Left(aDirect[I,1],2) == "E4" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PE4","PE4_MSFIL+DTOS(PE4_DATA)+PE4_HORA",2)	//Alterado para buscar ordem por MSFIL+DATA+HORA
		ElseIf	Left(aDirect[I,1],2) == "E5" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PE5","PE5_FILIAL+PE5_MESANO",1)
		ElseIf	Left(aDirect[I,1],2) == "E6" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PE6","PE6_FILIAL+PE6_MESANO+PE6_CODIGO",1)
		ElseIf	Left(aDirect[I,1],2) == "E7" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PE7","PE7_FILIAL+PE7_MESANO+PE7_ITEM",1)
		ElseIf	Left(aDirect[I,1],2) == "E8" .AND. Right(aDirect[I,1],3) == "TRE"
			K220TRB(aDirect[I,1],"PE8","PE8_FILIAL+PE8_PROGRA",1)
		ElseIf	Left(aDirect[I,1],2) == "ES" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SES","ES_FILIAL+ES_TIPO+ES_CARTEIR",1)
		ElseIf	Left(aDirect[I,1],2) == "EL" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SEL","EL_FILIAL+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO",1)
		ElseIf	Left(aDirect[I,1],2) == "EK" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SEK","EK_FILIAL+EK_ORDPAGO+EK_TIPODOC+EK_PREFIXO+EK_NUM+EK_PARCELA+EK_TIPO+EK_SEQ",1)
		ElseIf	Left(aDirect[I,1],2) == "AE" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SAE","AE_FILIAL+AE_COD",1)
		ElseIf	Left(aDirect[I,1],2) == "LU" .AND. Right(aDirect[I,1],3) == "TRF"
			K220TRB(aDirect[I,1],"SLU","LU_FILIAL+LU_REGFISC",1)
		EndIf
	EndIf
	
	// SET DELETE ON
	SET(11,"ON")
Next

//If	lAbort
//	MsgInfo(OemToAnsi(STR0028))	// "Recepcao Conclu¡da"
//Else
//	MsgInfo(OemToAnsi(STR0029))	// "Recepcao Interrompida"
//Endif

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220SD3  ³ Autor ³ F bio Rog‚rio Pereira ³ Data ³ 13.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do D3<FILIAL><DDMM> no SD3.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220SD3(cArq)

Local nPos, cCampo, cVal
Local nCont			:= 0
Local nRegAtual 	:= 0
Local nTotalRegs 	:= 1

//Private nRegs:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SD3						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SA1								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD3")
K220Regua(.T.,,,)
nTotalRegs:= Reccount()
nRegAtual := 0

While ! cArq->(Eof())
	
	* Verifica se Ja Existe as Movimentacoes Internas
	dbSelectArea("SD3")
	cAlias:=Alias()
	dbSetOrder(3)
	dbSeek(cArq->D3_FILIAL+cArq->D3_COD+cArq->D3_LOCAL+cArq->D3_NUMSEQ)
	
	*  Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SD3",.T.)
		nRegs++
	Else
		RecLock("SD3",.F.)
		IF cArq->(DELETED()) // Se o registro veio deletado, apaga
			DBDELETE()
		ELSEIF SD3->(DELETED())
			DBRECALL()
		ENDIF
	End
	
	KNovoReg("cArq","SD3")
	
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo
dbSelectArea("SD3")
dbSetOrder(1)

* Executa Funcao de Fechamento de rotina
K220Registros(cArq)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220SF1  ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do arquivo SF1,SD1								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220SF1(cArq,lRemito)

Local nPos, cCampo, cVal, cDoc, cSerie, cFornece, nNumReg
Local nCont		 := 0
Local nRegAtual  := 0
Local lFoundDoc  := .F.
Local lDocRem    := .F.  //Verifica se o documento eh um Remito
Local cTipoDoc   := ""
//Local lK220D1 	:= ExistBlock("K220D1")

DEFAULT lRemito  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SF1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SF1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF1")
K220Regua(.T.,,,lRemito)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())
	
	//Verifica se Existe o registro
	dbSelectArea("SF1")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(cArq->F1_FILIAL+cArq->F1_DOC+cArq->F1_SERIE+cArq->F1_FORNECE+cArq->F1_LOJA)
	
	If cPaisLoc != "BRA"
		
		If lRemito
			If !(AllTrim(cArq->F1_ESPECIE) $ "RCN|RCD|RCB")
				dbSelectArea("cArq")
				dbSkip()
				Loop
			EndIf
		EndIf
		
		lFoundDoc   := .F.
		cTipoDoc    := cArq->F1_TIPODOC
		While !Eof() .And. cArq->F1_FILIAL == SF1->F1_FILIAL .And. cArq->F1_DOC+cArq->F1_SERIE+cArq->F1_FORNECE+cArq->F1_LOJA == ;
			SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA .And. !lFoundDoc
			
			If SF1->F1_TIPODOC != cTipoDoc
				DbSkip()
				Loop
			EndIf
			
			lDocRem   := (AllTrim(SF1->F1_ESPECIE) $ "RCN|RCD|RCB")
			
			If IIf(lRemito,!lDocRem,lDocRem)
				DbSkip()
				Loop
			EndIf
			
			lFoundDoc  := .T.
			
		End
	EndIf
	
	//Se Nao Encontrou Cria Registro, Senao repassa dados
	If IIf(cPaisLoc == "BRA",!Found(),!lFoundDoc)
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SF1",.T.)
		nRegs++
	Else
		RecLock("SF1",.F.)
		IF cArq->(DELETED()) // Se o registro veio deletado, apaga
			DBDELETE()
		ELSEIF SF1->(DELETED())
			DBRECALL()
		ENDIF
	EndIf
	
	KNovoReg("cArq","SF1")
	nRegAtual++
	
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
End

* Executa Funcao de Fechamento de Rotina
K220Registros(cArq)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220SD1  ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do arquivo SD1									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220SD1(cArq,lRemito)

Local nPos, cCampo, cVal, cDoc, cSerie, cFornece, nNumReg , cFili , cLoja , cCod , cItem
Local nCont		 := 0
Local nRegAtual  := 0
Local lFoundDoc  := .F.
Local lDocRem    := .F.  //Verifica se o documento eh um Remito
Local cTipoDoc   := ""

DEFAULT lRemito  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SD1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cArq:= K220Arq("D1","TRF")   // Retorna o nome do arquivo correspondente - M Farineli
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
	nRegAtual := 0
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SD1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD1")
K220Regua(.T.,,,lRemito)
nTotalRegs := Reccount()
nRegAtual := 0

nNumReg := 1

DBSELECTAREA("SD1")
DBSETORDER(1)
DBSELECTAREA("cArq")
DBGOTOP()
WHILE !cArq->(EOF())
	
	cFili    := cArq->D1_FILIAL
	cDoc	   := cArq->D1_DOC
	cSerie	:= cArq->D1_SERIE
	cFornece := cArq->D1_FORNECE
	cLoja    := cArq->D1_LOJA
	cCod     := cArq->D1_COD
	cItem    := cArq->D1_ITEM
	
	//Verifica se Existe o registro
	dbSelectArea("SD1")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(cFili+cDoc+cSerie+cFornece+cLoja+cCod+cItem)
	
	If cPaisLoc != "BRA"
		
		If lRemito
			If !(AllTrim(cArq->D1_ESPECIE) $ "RCN|RCD|RCB")
				dbSelectArea("cArq")
				dbSkip()
				Loop
			EndIf
		EndIf
		
		lFoundDoc   := .F.
		cTipoDoc    := cArq->D1_TIPODOC
		While !Eof() .And. cArq->D1_FILIAL == SD1->D1_FILIAL .And. cArq->D1_DOC+cArq->D1_SERIE+cArq->D1_FORNECE+cArq->D1_LOJA == ;
			SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA .And. !lFoundDoc
			
			If SD1->D1_TIPODOC != cTipoDoc
				DbSkip()
				Loop
			EndIf
			
			lDocRem   := (AllTrim(SD1->D1_ESPECIE) $ "RCN|RCD|RCB")
			
			If IIf(lRemito,!lDocRem,lDocRem)
				DbSkip()
				Loop
			EndIf
			
			lFoundDoc  := .T.
			
		End
	EndIf
	
	//Se Nao Encontrou Cria Registro, Senao repassa dados
	If IIf(cPaisLoc == "BRA",!Found(),!lFoundDoc)
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SD1",.T.)
		nRegs++
	Else
		RecLock("SD1",.F.)
		IF cArq->(DELETED()) // Se o registro veio deletado, apaga
			DBDELETE()
		ELSEIF SD1->(DELETED())
			DBRECALL()
		ENDIF
	EndIf
	
	KNovoReg("cArq","SD1")
	nRegAtual++
	
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
ENDDO

* Executa Rotina de Fechamento da Rotina
K220Registros(cArq)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220SL1  ³ Autor ³ Mario Angelo			  ³ Data ³ 02.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do SL1												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220SL1(cArq)

Local nPos, cCampo, cVal, cIndex, cChave, nIndex
Local nCont			:=0
Local nRegAtual 	:= 0
Local nTotalRegs	:= 1
//Local lK220D2 		:= ExistBlock("K220D2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre arquivo Transferencia - SL1									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SL1")
K220Regua(.T.,,,)
nTotalRegs:= Reccount()

While ! cArq->(Eof())
	
	* Verifica se Existe o Registro
	dbSelectArea("SL1")
	cAlias:=Alias()
	dbSetOrder(2)
	dbSeek(cArq->L1_FILIAL+cArq->L1_SERIE+cArq->L1_DOC+cArq->L1_PDV)
	
	* Se Nao Encotrou Cria Registro, Senao repassa Dados
	If !Found()
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SL1",.T.)
		nRegs++
	Else
		RecLock("SL1",.F.)
		
		// Se veio registro deletado, apaga
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF SL1->(DELETED())
			DBRECALL()
		ENDIF
	End
	
	KNOVOREG("cArq","SL1")
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo
* Executa funcao de fechamento de rotina
K220Registros(cArq)

Return

***************************
Static Function K220SL2(cArq)

Local nPos, cCampo, cVal, cIndex, cChave, nIndex
Local nCont			:=0
Local nRegAtual 	:= 0
Local nTotalRegs	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SL2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cArq:= K220Arq("L2","TRF")   // Retorna o nome do arquivo correspondente - M Farineli
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SL2")
K220Regua(.T.,,,)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())
	
	* Verifica se Ja Existe o Registro em SL2
	dbSelectArea("SL2")
	cAlias:=Alias()
	
	dbSetOrder(1)
	dbSeek(cArq->L2_FILIAL+cArq->L2_NUM+cArq->L2_ITEM+cArq->L2_PRODUTO)
	
	* Se Nao Encontrou Cria Registro, Senao repassa Dados
	If !Found()
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SL2",.T.)
		nRegs++
	Else
		RecLock("SL2",.F.)
		// Se veio registro deletado, apaga
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF SL2->(DELETED())
			DBRECALL()
		ENDIF
	End
	
	KNOVOREG("cArq","SL2")
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

* Executa funcao de Fechamento da Rotina
K220Registros(cArq)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K220SL4   ºAutor  ³ Fabio Fongaro      º Data ³  11-05-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION K220SL4(cArq)
Local nPos, cCampo, cVal, cIndex, cChave, nIndex , cFil , cNum
Local nCont			:=0
Local nRegAtual 	:= 0
Local nTotalRegs	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SL4                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
	cIndex := CriaTrab(nil,.f.)
	cChave := "L4_FILIAL+L4_NUM"
	IndRegua("cArq",cIndex,cChave,,,STR0032)		//"Selecionando Registros..."
	#IFNDEF TOP
		dbSetIndex(cIndex+ordBagExt())
	#ENDIF
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SL4")
K220Regua(.T.,,,)
nTotalRegs := Reccount()
nRegAtual := 0

cArq->(DBGOTOP())
WHILE !cArq->(Eof())
	
	cFil := cArq->L4_FILIAL
	cNum := cArq->L4_NUM
	
	// Exclui os dados anteriores
	DBSELECTAREA("SL4")
	DBSEEK(cFil + cNum)
	WHILE !SL4->(EOF()) .AND. SL4->L4_FILIAL==cFil .AND. SL4->L4_NUM==cNum
		RECLOCK("SL4",.F.)
		DBDELETE()
		SL4->(DBSKIP())
	ENDDO
	
	// Acrescenta os dados novos
	WHILE !cArq->(EOF()) .AND. cArq->L4_FILIAL==cFil .AND. cArq->L4_NUM==cNum
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		
		DBSELECTAREA("SL4")
		RECLOCK("SL4",.T.)
		KNOVOREG("cArq","SL4")
		nRegAtual++
		MsUnlock()
		DBSELECTAREA("cArq")
		DBSKIP()
	ENDDO
ENDDO

// Exclui o arquivo de indice
IF !EMPTY(cIndex)
	DBSELECTAREA("cArq")
	DBCLEARINDEX()
	FERASE(cIndex+OrdBagExt())
ENDIF

DBSELECTAREA("SL4")

* Executa funcao de Fechamento da Rotina
K220Registros(cArq)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220SF2  ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do arquivo SF2									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220SF2(cArq,lRemito)

Local nPos, cCampo, cVal, cIndex, cChave, nIndex
Local nCont			:=0
Local nRegAtual 	:= 0
Local nTotalRegs	:= 1
Local lFoundDoc     := .F.
Local lDocRem       := .F.  //Verifica se o documento eh um Remito
Local cTipoDoc      := ""

DEFAULT lRemito  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SF2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cArq:= K220Arq("F2","TRF")   // Retorna o nome do arquivo correspondente - M Farineli
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
	nRegAtual := 0
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF2")
K220Regua(.T.,,,lRemito)
nTotalRegs := Reccount()
nRegAtual  := 0
lDelete    := .F.

While ! cArq->(Eof())
	
	* Verifica se o Registro Ja Existe
	dbSelectArea("SF2")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(cArq->F2_FILIAL+cArq->F2_DOC+cArq->F2_SERIE)
	
	If cPaisLoc != "BRA"
		If lRemito
			If !(AllTrim(cArq->F2_ESPECIE) $ "RFN|RFD|RFB")
				dbSelectArea("cArq")
				dbSkip()
				Loop
			EndIf
		EndIf
		
		lFoundDoc   := .F.
		cTipoDoc    := cArq->F2_TIPODOC
		While !Eof() .And. cArq->F2_FILIAL == SF2->F2_FILIAL .And. cArq->F2_DOC+cArq->F2_SERIE == ;
			SF2->F2_DOC+SF2->F2_SERIE .And. !lFoundDoc
			
			If SF2->F2_TIPODOC != cTipoDoc
				DbSkip()
				Loop
			EndIf
			
			lDocRem   := (AllTrim(SF2->F2_ESPECIE) $ "RFN|RFD|RFB")
			
			If IIf(lRemito,!lDocRem,lDocRem)
				DbSkip()
				Loop
			EndIf
			
			lFoundDoc  := .T.
			
		End
	EndIf
	
	* Se Nao Encotrou Cria Registro, Senao repassa Dados
	If IIf(cPaisLoc == "BRA",!Found(),!lFoundDoc)
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SF2",.T.)
		nRegs++
	Else
		RecLock("SF2",.F.)
		// Verifica se tem registro deletado e apaga
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF SF2->(DELETED())
			DBRECALL()
		ENDIF
	End
	
	KNOVOREG("cArq","SF2")
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

* Executa Funcao de Fechamento de Rotina
K220Registros(cArq)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220SD2  ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do arquivo SD2									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220SD2(cArq,lRemito)

Local nPos, cCampo, cVal, cIndex, cChave, nIndex
Local nCont			:=0
Local nRegAtual 	:= 0
Local nTotalRegs	:= 1
Local lFoundDoc     := .F.
Local lDocRem       := .F.  //Verifica se o documento eh um Remito
Local cTipoDoc      := ""

DEFAULT lRemito  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SD2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cArq:= K220Arq("D2","TRF")   // Retorna o nome do arquivo correspondente - M Farineli
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
	nRegAtual := 0
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SD2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD2")
K220Regua(.T.,,,lRemito)
nTotalRegs:= Reccount()
nRegAtual := 0

/* SUBSTITUIDO - UTILIZAREMOS O INDICE 12 - D2_FILIAL+D2_SERIE+D2_DOC+D2_ITEM
cIndex := CriaTrab(nil,.f.)
cChave := "D2_FILIAL+D2_DOC+D2_SERIE+D2_ITEM"
IndRegua("SD2",cIndex,cChave,,,STR0032)		//"Selecionando Registros..."
nIndex := RetIndex("SD2")
#IFNDEF TOP
dbSetIndex(cIndex+ordBagExt())
#ENDIF
dbSetOrder(nIndex+1)
*/

lDelete := .F.

While ! cArq->(Eof()) .Or. RecCount() == 0
	
	* Verifica se Ja Existe o Registro
	dbSelectArea("SD2")
	cAlias:=Alias()
	DbOrderNickName("KEXSD24")
	//	dbSeek(cArq->D2_FILIAL+cArq->D2_DOC+cArq->D2_SERIE+cArq->D2_ITEM) - USADO INDICE 12
	dbSeek(cArq->D2_FILIAL+cArq->D2_SERIE+cArq->D2_DOC+cArq->D2_ITEM) //FILIAL+SERIE+DOC+ITEM
	
	If cPaisLoc != "BRA"
		If lRemito
			If !(AllTrim(cArq->D2_ESPECIE) $ "RFN|RFD|RFB")
				dbSelectArea("cArq")
				dbSkip()
				Loop
			EndIf
		EndIf
		
		lFoundDoc   := .F.
		cTipoDoc    := cArq->D2_TIPODOC
		While !Eof() .And. cArq->D2_FILIAL == SD2->D2_FILIAL .And. cArq->D2_DOC+cArq->D2_SERIE == ;
			SD2->D2_DOC+SD2->D2_SERIE .And. !lFoundDoc
			
			If SD2->D2_TIPODOC != cTipoDoc
				DbSkip()
				Loop
			EndIf
			
			lDocRem   := (AllTrim(SD2->D2_ESPECIE) $ "RFN|RFD|RFB")
			
			If IIf(lRemito,!lDocRem,lDocRem)
				DbSkip()
				Loop
			EndIf
			
			lFoundDoc  := .T.
			
		End
	EndIf
	
	//Se Nao Encontrou Cria Registro, Senao repassa dados
	If IIf(cPaisLoc == "BRA",!Found(),!lFoundDoc)
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SD2",.T.)
		nRegs++
	Else
		RecLock("SD2",.F.)
		// Verifica se tem registro deletado e apaga
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF SD2->(DELETED())
			DBRECALL()
		ENDIF
	End
	
	KNOVOREG("cArq","SD2")
	nRegAtual++
	MsUnlock()
	//
	//	If lK220D2
	//		 ExecBlock("K220D2",.F.,.F.)
	//	EndIf
	dbSelectArea("cArq")
	dbSkip()
EndDo

* Executa Funcao de Fechamento de Rotina
K220Registros(cArq)

/* RETIRADO PORQUE NAO USA MAIS INDREGUA
dbSelectArea("SD2")
dbSetOrder(1)
If !Empty(cIndex)
Ferase(cIndex+OrdBagExt())
EndIf
*/

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³K220Regua ³ Autor ³ Aline C.Vale			  ³ Data ³04.10.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz a Montagem da Regua de processamento						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220Regua(lProcessa,nTotalRegs,nRegAtual,lRemito)

Local   cDesc:=Space(10)
Private nOpcoes:=0

DEFAULT lRemito  := .F.

If lProcessa
	If Alias() == "SB1"
		cDesc:=STR0016
		//			nMeter++
	ElseIf Alias() == "SA1"
		cDesc:=STR0017
		//			nMeter++
	ElseIf Alias() == "SA2"
		cDesc:= STR0018
		//			nMeter++
	ElseIf Alias() == "SE2"
		cDesc:= STR0019
		//			nMeter++
	ElseIf Alias() == "SE1"
		cDesc:= STR0020
		//			nMeter++
	ElseIf Alias() == "SEF"
		cDesc:= STR0021
		//			nMeter++
	ElseIf Alias() == "SF1"  .or. Alias() == "SD1"
		If lRemito
			cDesc:= GetDescRem()
		Else
			cDesc:= STR0022  //"Compras"
		EndIf
		//			nMeter++
	ElseIf Alias() == "SL1"  .or. Alias() == "SL2" .or. Alias() == "SF2" .or. Alias() == "SD2"
		If lRemito
			cDesc  := GetDescRem()
		Else
			cDesc  := STR0023  //"Vendas"
		EndIf
		//			nMeter++
	ElseIf Alias() == "SE5"
		cDesc:=STR0024
		//			nMeter++
	ElseIf Alias() == "SE3"
		cDesc:= STR0025
		//			nMeter++
	ElseIf Alias() == "SD3"
		cDesc:= STR0026
		//			nMeter++
	ElseIf Alias() == "SB1"
		cDesc:= STR0033
		//			nMeter++
	ElseIf Alias() == "PA1" .or. Alias() == "PA2" .or. Alias() == "PD7"
		cDesc:= STR0043
		//			nMeter++
	ElseIf Alias() == "PA3" .or. Alias() == "PA4"
		cDesc:= STR0044
		//			nMeter++
	ElseIf Alias() == "PA5"
		cDesc:= STR0045
		//			nMeter++
	ElseIf Alias() == "PA6"
		cDesc:= STR0046
		//			nMeter++
	ElseIf Alias() == "SLK"
		cDesc:= STR0048
		//			nMeter++
	ElseIf Alias() == "SB2"
		cDesc:= STR0048
		//			nMeter++
	ElseIf Alias() == "PA8"
		cDesc:= STR0049  //"Cadastro de Perdas"
		//			nMeter++
	ElseIf Alias() == "PB5"
		cDesc:= STR0050  //"Cadastro de Kits"
		//			nMeter++
	ElseIf Alias() == "PB6"
		cDesc:= STR0051  //"Batimento de Caixa"
		//			nMeter++
	ElseIf Alias() == "PB7"
		cDesc:= STR0052  //"Cadastro de Maquinas"
		//			nMeter++
	ElseIf Alias() == "PB8"
		cDesc:= STR0053  //"Contadores do Minilab"
		//			nMeter++
	ElseIf Alias() == "PC3"
		cDesc:= STR0054  //"Impressao de Envelopes"
		//			nMeter++
	ElseIf Alias() == "PC4"
		cDesc:= STR0055  //"Conversao de Unidade"
		//			nMeter++
	ElseIf Alias() == "PC5"
		cDesc:= STR0056  //"Grupo de Vendedores"
		//			nMeter++
	ElseIf Alias() == "PC6"
		cDesc:= STR0057  //"Situacao de Envelope"
		//			nMeter++
	ElseIf Alias() == "PC7"
		cDesc:= STR0058  //"Especie de Produto"
		//			nMeter++
	ElseIf Alias() == "PD2"
		cDesc:= STR0059  //"Cadastro de Rotas"
		//			nMeter++
	ElseIf Alias() == "PD3"
		cDesc:= IIf(cPaisLoc == "SAL",STR0119,STR0060)  //"Ramo de Atividade"
		//			nMeter++
	ElseIf Alias() == "PD5"
		cDesc:= STR0061  //"Tipo do Filme"
		//			nMeter++
	ElseIf Alias() == "PD6"
		cDesc:= STR0062  //"Marca do Filme"
		//			nMeter++
	ElseIf Alias() == "SA3"
		cDesc:= STR0063  //"Cadastro de Vendedores"
		//			nMeter++
	ElseIf Alias() == "SA6"
		cDesc:= STR0064  //"Cadastro de Bancos"
		//			nMeter++
	ElseIf Alias() == "SLF"
		cDesc:= STR0065  //"Cadastro de Caixas"
		//			nMeter++
	ElseIf Alias() == "SB9"
		cDesc:= STR0066  //"Saldos Inicias"
		//			nMeter++
	ElseIf Alias() == "SB0"
		cDesc:= STR0067  //"Tabela de Precos"
		//			nMeter++
	ElseIf Alias() == "SG1"
		cDesc:= STR0068  //"Estrutura dos Produtos"
		//			nMeter++
	ElseIf Alias() == "SC1"
		cDesc:= STR0069	//"Solicitacoes de Compras"
		//			nMeter++
	ElseIf Alias() == "SC7"
		cDesc:= STR0070	//"Pedido de Compra"
		//			nMeter++
	ElseIf Alias() == "SC5"  .Or. Alias() == "SC6" .Or. Alias() == "SC9"
		cDesc:= STR0071	//"Pedido de Venda"
		//			nMeter++
	ElseIf Alias() == "SF4"
		cDesc:= STR0072	//"Cadastro de TES"
		//			nMeter++
	ElseIf Alias() == "SE4"
		cDesc:= STR0073	//"Condicoes de Pagto"
		//			nMeter++
	ElseIf Alias() == "SFC"
		cDesc:= STR0072	//"Condicoes de Pagto"
		//			nMeter++
	ElseIf Alias() == "SFB"
		cDesc:= STR0072	//"Condicoes de Pagto"
		//			nMeter++
	ElseIf Alias() == "SF5"
		cDesc:= STR0074	//"Condicoes de Pagto"
		//			nMeter++
	ElseIf Alias() == "PA9"
		cDesc:= STR0075	//"Condicoes de Pagto"
		//			nMeter++
	ElseIf Alias() == "PB1"
		cDesc:= STR0075	//"Condicoes de Pagto"
		//			nMeter++
	ElseIf Alias() == "PB2"
		cDesc:= STR0075	//"Condicoes de Pagto"
		//			nMeter++
	ElseIf Alias() == "PB3"
		cDesc:= STR0075	//"Condicoes de Pagto"
		//			nMeter++
	ElseIf Alias() == "SCN"
		cDesc:= STR0093  //"Arquivo de Remitos de Vendas"
		//			nMeter++
	ElseIf Alias() == "SCM"
		cDesc:= STR0094  //"Arquivo de Remitos de Compras"
		//			nMeter++
	ElseIf Alias() == "PE1"
		cDesc:= STR0095	//"Premiacao da Fidelidade"
		//			nMeter++
	ElseIf Alias() == "PE2"
		cDesc:= STR0096	//"Fidelidade por Total"
		//			nMeter++
	ElseIf Alias() == "PE4"
		cDesc:= STR0097	//"Historico da Fidelidade"
		//			nMeter++
	ElseIf Alias() == "PE5"
		cDesc:= STR0098	//"Metas por Loja"
		//			nMeter++
	ElseIf Alias() == "PE6"
		cDesc:= STR0099	//"Metas por Vendedor"
		//			nMeter++
	ElseIf Alias() == "PE7"
		cDesc:= STR0100		//"Premio por Metas"
		//			nMeter++
	ElseIf Alias() == "PE8"
		cDesc:= IIF(cPaisLoc=="SAL",STR0118,STR0101)		//"Modelo NF por programa"
		//			nMeter++
	ElseIf Alias() == "SES"
		cDesc:= STR0114		//"Tipos de Titulos"
		//		nMeter++
	ElseIf Alias() == "SEL"
		cDesc:= STR0115		//"Recibo"
		//		nMeter++
	ElseIf Alias() == "SEK"
		cDesc:= STR0116		//"Ordem de Pago"
		//		nMeter++
	ElseIf Alias() == "SAE"
		cDesc:= STR0117    //"Cadastro de Administradoras"
		//			nMeter++
	ElseIf Alias() == "SLU"
		cDesc:= STR0120    //"Registro Fiscal"
	EndIf
	
	nMeter ++ // Exibe o progresso real - Farineli
	
	cAliasTrf := Alias() + " - " +cDesc
	oAliasTrf:Refresh()
	
	nOpcoes := len(aDirect)
	nFile:= nMeter    // (nMeter / nOpcoes) *100
	oMeter:Set(nFile)
	SysRefresh()
EndIf

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³K220Regis ³ Autor ³ Mario Angelo			  ³ Data ³26.12.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa o Fehamento de Arquivos de Trabalho e Restaura Telas³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220Registros(cArq)

Local cArquivo := ""

nRegs:=0
dbSelectArea("cArq")
dbCloseArea()
If Right(cArq,3) == "TRF"
	cArquivo := (Substr(cArq,1,9)+"BKF")
Else
	cArquivo := (Substr(cArq,1,9)+"BKE")
EndIf
If File(cDiret+cArq)
	If File(cDiret+cArquivo)
		Delete File (cDiret+cArquivo)
		Rename (cDiret+cArq) to (cDiret+cArquivo)
	Else
		Rename (cDiret+cArq) to (cDiret+cArquivo)
	EndIf
EndIf

dbSelectArea(cAlias)

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ k220SB2  ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 25.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do B2<FILIAL><DDMM> no SB2.				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 															  				  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function k220SB2(cArq)

Local nPos, cCampo, cVal
Local nCont 		:= 0
Local nRegAtual  	:= 0
Local nTotalRegs 	:= 1
Local lSB2Exis   	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SB2                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SB2                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB2")
k220Regua(.T.,,,)
nTotalRegs := Reccount()
nRegAtual  := 0

While ! cArq->(Eof())
	//	* Verifica se Ja Existe
	dbSelectArea("SB2")
	cAlias := Alias()
	dbSetOrder(1)
	dbSeek(cArq->B2_FILIAL+cArq->(B2_COD)+cArq->(B2_LOCAL))
	
	//	 *  Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SB2",.T.)
		nRegs++
	Else
		RecLock("SB2",.F.)
		// Se tem registor deleteado, apaga
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF SB2->(DELETED())
			DBRECALL()
		ENDIF
		lSB2Exis := .T.
	End
	
	KNOVOREG("cArq","SB2")
	lSB2Exis := .F.
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

// * Executa Funcao de Fechamento de rotina
k220Registros(cArq)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K220Arq() ºAutor  ³Marcos Farineli     º Data ³  20/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o nome do arquivo para importacao                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KEXA220 - KODAK EXPRESS                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function K220Arq(cPrefArq,cSufArq)

Local i
Local cRetArq := ""

For I:= 1 To Len(aDirect)
	If	Left(aDirect[I,1],2) == cPrefArq .AND. Right(aDirect[I,1],3) == cSufArq
		cRetArq := aDirect[I,1]
	EndIf
Next

Return(cRetArq)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ k220PB6  ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 08.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do A8<FILIAL><DDMM> no PB6.				  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 															  				  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function k220PB6(cArq)

Local nPos, cCampo, cVal
Local nCont 		:= 0
Local nRegAtual  	:= 0
Local nTotalRegs 	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do PB6                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o PB6                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PB6")
k220Regua(.T.,,,)
nTotalRegs := Reccount()
nRegAtual  := 0

While ! cArq->(Eof())
	//	* Verifica se Ja Existe
	dbSelectArea("PB6")
	cAlias := Alias()
	dbSetOrder(1)
	dbSeek(cArq->PB6_FILIAL+cArq->(PB6_COD)+cArq->(DTOS(PB6_DTFECH))+cArq->(PB6_FORMA) )
	
	//	 *  Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("PB6",.T.)
		nRegs++
	Else
		RecLock("PB6",.F.)
		// Verifica se veio o registro deletado e apaga
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF PB6->(DELETED())
			DBRECALL()
		ENDIF
	End
	
	KNOVOREG("cArq","PB6")
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

// * Executa Funcao de Fechamento de rotina
k220Registros(cArq)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ k220PB8  ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 08.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do A8<FILIAL><DDMM> no PB8.				  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 															  				  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function k220PB8(cArq)

Local nPos, cCampo, cVal
Local nCont 		:= 0
Local nRegAtual  	:= 0
Local nTotalRegs 	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do PB8                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o PB8                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PB8")
k220Regua(.T.,,,)
nTotalRegs := Reccount()
nRegAtual  := 0

While ! cArq->(Eof())
	//	* Verifica se Ja Existe
	dbSelectArea("PB8")
	cAlias := Alias()
	dbSetOrder(1)
	dbSeek(cArq->PB8_FILIAL+cArq->(DTOS(PB8_DATA))+cArq->(PB8_NUMMAQ) )
	
	//	 *  Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("PB8",.T.)
		nRegs++
	Else
		RecLock("PB8",.F.)
		// Verifica se veio o registro deletado e apaga
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF PB8->(DELETED())
			DBRECALL()
		ENDIF
	End
	
	KNOVOREG("cArq","PB8")
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

// * Executa Funcao de Fechamento de rotina
k220Registros(cArq)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ k220SB9  ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 08.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do B9<FILIAL><DDMM> no SB9.				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 															  				  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function k220SB9(cArq)

Local nPos, cCampo, cVal
Local nCont 		:= 0
Local nRegAtual  	:= 0
Local nTotalRegs 	:= 1
Local lSB9Exis   	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SB9                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SB9                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB9")
k220Regua(.T.,,,)
nTotalRegs := Reccount()
nRegAtual  := 0

While ! cArq->(Eof())
	//	* Verifica se Ja Existe
	dbSelectArea("SB9")
	cAlias := Alias()
	dbSetOrder(1)
	dbSeek(cArq->B9_FILIAL+cArq->(B9_COD)+cArq->(B9_LOCAL)+cArq->(DTOS(B9_DATA)))
	
	//	 *  Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SB9",.T.)
		nRegs++
	Else
		RecLock("SB9",.F.)
		// Verifica se veio registro deletado e apaga
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF SB9->(DELETED())
			DBRECALL()
		ENDIF
		lSB9Exis := .T.
	End
	
	KNOVOREG("cArq","SB9")
	lSB9Exis := .F.
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

// * Executa Funcao de Fechamento de rotina
k220Registros(cArq)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220TRB  ³ Autor ³ Ronaldo Ricardo		  ³ Data ³ 08.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do <alias><FILIAL><DDMM> no arquivo 		  ³±±
±±³          ³ correspondente.											   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220TRB(cArq,cNomAlias,cChave,nOrdem,_lNickName)

Local nPos, cCampo, cVal, cFil
Local nRegAtual  := 0
Local nTotalRegs := 1
Local lDelete    := .F., lNaoInclui := .F.
Local cInd, cSeek
Local nReg        := 0
Local lDeletado   := .F.   
Local cLoopPrc    := ""
Local aAreaPA2    := {}
Local aArea       := {}
Local _cArqIndex2 := ""


If _lNickName == Nil
	_lNickName := .F.
Endif

cAlias := cNomAlias

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Transferencia    						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a chave de pesquisa.		      				    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeek := "cArq"+"->("+cChave+")"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso o parametro nOrdem seja Nil e criado um indice temporario.		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOrdem == Nil
	
	cInd := CriaTrab(NIL,.F.)
	DbSelectArea(cAlias)
	DbSetorder(1)
	IndRegua(cAlias,cInd,cChave,,, STR0032)		//"Selecionando Registros......"
	dbSelectArea(cAlias)
	#IFNDEF TOP
		dbSetIndex(cInd+OrdBagExt())
	#ENDIF
	
EndIf

// mauricio - 23/11/04  - BOPS 74448 - Cria indice temporario
If cAlias == "PA2"
	_cArqIndex2 := CriaTrab(Nil,.F.)
	DbCreateIndex(_cArqIndex2,"PA2_FILIAL+PA2_ENVELO+PA2_CLIENTE+PA2_LOJA")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o   								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
K220Regua(.T.,,,)

nTotalRegs:= Reccount()

nRegAtual := 0

While ! cArq->(Eof())

	// Mauricio - 23/11/04     
	// Quando o arquivo origem possuir algum registro deletado apaga todos registros do destino
	// para evitar duplicações - BOPS 74448 	
	If cAlias == "PA2"
		aArea     := GetArea()
		nReg      := cArq->(Recno())
		lDeletado := .F.   // Flag para sair do loop quando ja houver deletado os regs. de um envelope
		cLoopPrc  := cArq->PA2_FILIAL+cArq->PA2_ENVELO+cArq->PA2_CLIENTE+cArq->PA2_LOJA
		
		// Loop principal - varre todos os itens do envelope procurando algum deletado
		While !cArq->(Eof()) .and. !lDeletado .and. ;
			cLoopPrc == cArq->PA2_FILIAL+cArq->PA2_ENVELO+cArq->PA2_CLIENTE+cArq->PA2_LOJA
			
			If cArq->(Deleted()) // registro deletado
				
				DbSelectArea("PA2")
				aAreaPA2 := PA2->(GetArea())
				PA2->(DbSetOrder(1))
				
				If PA2->(DbSeek( cLoopPrc ))  // deleta todos registros do envelope do arquivo destino
					
					While !PA2->(Eof()) .and.;
						cLoopPrc == PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENTE+PA2->PA2_LOJA
						
						RecLock("PA2", .F.)
						PA2->(DbDelete())
						PA2->(MsUnLock())
						
						PA2->(DbSkip())
						lDeletado := .T.	 // força a saida do loop principal
					End
					
				Endif
				
				RestArea(aAreaPA2)
			Endif
			
			cArq->(DbSkip())
		End
		
		RestArea(aArea)
		cArq->(DbGoTo(nReg))// reposiciona arquivo origem		
	Endif
	
	* Verifica se Ja Existe
	dbSelectArea(cAlias)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o parametro nOrdem NAO seja Nil e utilizado o indice informado em nOrdem.	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(nOrdem == Nil)
		If !_lNickName
			dbSetOrder(nOrdem)
		Else	//Aqui utiliza o NickName. Exemplo : KEXSEF1
			DbOrderNickName(nOrdem)
		EndIf
	EndIf
	SET(11,"ON") // SET DELETED ON
	dbSeek( &cSeek )
	
	*  Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		IF cArq->(DELETED())
			lNaoInclui := .T.
		Else
			RecLock(cAlias,.T.)
			nRegs++
		EndIf
	Else
		RecLock(cAlias,.F.)
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF (cAlias)->(DELETED())
			DBRECALL()
		ENDIF
	End
	
	SET(11,"OFF") // SET DELETED OFF
	
	If !lNaoInclui
		KNOVOREG("cArq",cAlias)
		nRegAtual++
		MsUnlock()
	EndIf
	
	lNaoInclui := .F.
	dbSelectArea("cArq")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso o parametro nOrdem seja Nil fecha o arquivo de indice temporario.				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOrdem == Nil
	
	RetIndex(cAlias)
	Set Filter To
	dbGoTop()
	Ferase(cInd+OrdBagExt())
	
EndIf

* Executa Funcao de Fechamento de rotina
K220Registros(cArq)

// mauricio 23/11/04 - BOPS 74448 - Apaga indice temporario
If File(_cArqIndex2+".CDX")
	FERASE(_cArqIndex2+".CDX")
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220SX6  ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 03.08.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do <alias><FILIAL><DDMM> no arquivo 		  ³±±
±±³          ³ correspondente, somente do MV_DOCSEQ e MV_ULMES            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXA220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220SX6(cArq,cNomAlias,cChave)

Local nPos, cCampo, cVal, cFil
Local nRegAtual 	:= 0
Local nTotalRegs 	:= 1
Local lDelete := .F., lNaoInclui := .F.

cAlias := cNomAlias

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Transferencia    						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o   								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
K220Regua(.T.,,,)

nTotalRegs:= Reccount()

nRegAtual := 0

* Verifica se Ja Existe

DbSelectArea("cArq")
DbGoTop()
While !Eof()
	
	dbSelectArea(cAlias)
	dbSetOrder(1)
	If dbSeek(&cChave)
		RecLock(cAlias,.F.)
	Else
		RecLock(cAlias,.T.)
		// Verifica se veio deletado e apaga
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF (cAlias)->(DELETED())
			DBRECALL()
		ENDIF
	Endif
	
	/*
	Esta condicao foi incluida, para evitar que quando a MATRIZ gere arquivos para as filiais,
	nao altere os parametros MV_DOCSEQ e MV_ULMES com informacoes desatualizadas.
	Fabio - 19/12/2002
	*/
	IF "MV_DOCSEQ" $ cArq->X6_VAR .OR. "MV_ULMES" $ cArq->X6_VAR
		IF VAL(cArq->X6_CONTEUD) < VAL(X6_CONTEUD)
			MSUNLOCK()
			DbSelectArea("cArq")
			DBSKIP()
			LOOP
		ENDIF
	ENDIF
	
	KNOVOREG("cArq",cAlias)
	DbSelectArea("cArq")
	DbSkip()
End

* Executa Funcao de Fechamento de rotina
K220Registros(cArq)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CRIADIR   ³ Autor ³ Almeida              ³ Data ³ 19/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa validacoes para importacao de um diretorio         ³±±
±±³          ³ Retorna .T. ou .F.                                         ³±±
±±³          ³ Neste novo modelo os diretorios estao definidos em 2 str's ³±±
±±³          ³ str0039 e str0076                                          ³±±
±±³          ³ STR0039 - Diretorio estao os arquivos que seram importdos  ³±±
±±³          ³ STR0076 - Diretorio onde fica o Backup                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CRIADIR   	    										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CRIADIR()

Local 	I
Local	lContinua  := .T.

Local   cDiret 	   := OemToAnsi(STR0039)    // \RECEBER\
Local   cDiretBk   := OemToAnsi(STR0076)    // \RECEBER\BACKUP\"

Local   _cDiret    := ""
Local   _cDiretBk  := ""
Local   _nTam      := 0

_nTam     := LEN(cDiret)
_cDiret   := Substr(cDiret,1,_nTam-1)
_nTam     := LEN(cDiretBk)
_cDiretBk := Substr(cDiretBK,1,_nTam-1)

aDirect := DIRECTORY(STR0039+"*.*","D")   // Busca os sub diretorios   // \RECEBER\
If  ASCAN(aDirect,{|x| ALLTRIM(x[1]) == SubStr(_cDiret,2)}) == 0  // \RECEBER
	
	MONTADIR(_cDiret)           	// "\RECEBER"
	
	MONTADIR(_cDiretBk)          	// "\RECEBER\BACKUP"
	
ElseIf  ASCAN(aDirect,{|x| ALLTRIM(x[1]) == SubStr(_cDiretBk,2)}) == 0  // \RECEBER\BACKUP
	
	MONTADIR(_cDiretBk) 	        // "\RECEBER\BACKUP"
	
endif

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ IMPDIR    ³ Autor ³ Almeida              ³ Data ³ 19/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a dados a serem exportados caso afirmativo     ³±±
±±³          ³ atualiza a pasta backup e deleta os atuais backup,s        ³±±
±±³          ³ para que o sistema posssa gerar novos becakups             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ IMPDIR   	    										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IMPDIR()

Local 	I
Local	lContinua  := .T.

Local   cDiret 	   := OemToAnsi(STR0039)    // \RECEBER\
Local   cDiretBk   := OemToAnsi(STR0076)    // \RECEBER\BACKUP\"

Local   _cDiret    := ""
Local   _cDiretBk  := ""
Local   _nTam      := 0

_nTam     := LEN(cDiret)
_cDiret   := Substr(cDiret,1,_nTam-1)
_nTam     := LEN(cDiretBk)
_cDiretBk := Substr(cDiretBK,1,_nTam-1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se tem arquivos a serem Importados              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDirect := DIRECTORY(cDiret+"*.TR*")
If Len(aDirect) == 0
	Return(.F.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Copia todos os arquivos para o diretorio \receber\backup\³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta todos arquivos de Backup deste diretorio          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDirect := DIRECTORY(cDiret+"*.BKF")
For I := 1 to Len(aDirect)
	_CopyFile(cDiret+aDirect[I,1],cDiretBk+aDirect[I,1])
	Delete File (cDiret+aDirect[I,1])
Next
aDirect := DIRECTORY(cDiret+"*.BKE")
For I := 1 to Len(aDirect)
	_CopyFile(cDiret+aDirect[I,1],cDiretBk+aDirect[I,1])
	Delete File (cDiret+aDirect[I,1])
Next


Return (.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220SCN  ³ Autor ³ Mario Angelo			  ³ Data ³ 02.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do SCN												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220SCN(oDlgRegua,cArq)

Local nPos, cCampo, cVal, cIndex, cChave, nIndex
Local nCont			:=0
Local nRegAtual 	:= 0
Local nTotalRegs	:= 1
//Local lK220D2 		:= ExistBlock("K220D2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre arquivo Transferencia - SCN									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SCN")
K220Regua(.T.,,,oDlgRegua)
nTotalRegs:= Reccount()

While ! cArq->(Eof())
	
	* Verifica se Existe o Registro
	dbSelectArea("SCN")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(cArq->CN_FILIAL+cArq->CN_REMITO+cArq->CN_ITEM+cArq->CN_TIPOREM)
	
	* Se Nao Encotrou Cria Registro, Senao repassa Dados
	If !Found()
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SCN",.T.)
		nRegs++
	Else
		RecLock("SCN",.F.)
		// Verifica se veio apagado e deleta
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF SCN->(DELETED())
			DBRECALL()
		ENDIF
	End
	
	KNOVOREG("cArq","SCN")
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

* Executa funcao de fechamento de rotina
K220Registros(cArq)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K220SCM  ³ Autor ³ Mario Angelo			  ³ Data ³ 02.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do SCM												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEXA220																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K220SCM(oDlgRegua,cArq)

Local nPos, cCampo, cVal, cIndex, cChave, nIndex
Local nCont			:=0
Local nRegAtual 	:= 0
Local nTotalRegs	:= 1
//Local lK220D2 		:= ExistBlock("K220D2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre arquivo Transferencia - SCM									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SCM")
K220Regua(.T.,,,oDlgRegua)
nTotalRegs:= Reccount()

While ! cArq->(Eof())
	
	* Verifica se Existe o Registro
	dbSelectArea("SCM")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(cArq->CM_FILIAL+cArq->CM_REMITO+cArq->CM_ITEM)
	
	* Se Nao Encotrou Cria Registro, Senao repassa Dados
	If !Found()
		// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
		IF cArq->(DELETED())
			DBSELECTAREA("cArq")
			DBSKIP()
			LOOP
		ENDIF
		RecLock("SCM",.T.)
		nRegs++
	Else
		RecLock("SCM",.F.)
		// Verifica se veio apagado e deleta
		IF cArq->(DELETED())
			DBDELETE()
		ELSEIF SCM->(DELETED())
			DBRECALL()
		ENDIF
	End
	
	KNOVOREG("cArq","SCM")
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

* Executa funcao de fechamento de rotina
K220Registros(cArq)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ k220PE4  ³ Autor ³ Pedro Marques         ³ Data ³ 10.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do A1<FILIAL><DDMM> no PE4.				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 															  				  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function k220PE4(cArq)

Local nPos, cCampo, cVal
Local nCont 		:= 0
Local nRegAtual  	:= 0
Local nTotalRegs 	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do PE4                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o PE4                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PE4")
k220Regua(.T.,,,)
nTotalRegs := Reccount()
nRegAtual  := 0

While ! cArq->(Eof())
	// Se nao existia e veio deletado, nem precisa importar - Fabio 19/12/02
	IF DELETED()
		DBSKIP()
		LOOP
	ENDIF
	
	dbSelectArea("PE4")
	cAlias := Alias()
	dbSetOrder(1)
	
	RecLock("PE4",.T.)
	KNOVOREG("cArq","PE4")
	
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

// * Executa Funcao de Fechamento de rotina
k220Registros(cArq)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ k220APP  ³ Autor ³ Pedro Marques         ³ Data ³ 10.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do A1<FILIAL><DDMM> no PE4.				     ³±±
±±³			 ³ Esta rotina grava os dados nos arquivos sem pesquisar se   ³±±
±±³			 ³ os registros existem na base. Deve ser utilizada para      ³±±
±±³			 ³ gravar movimentos de historicos (como PE4).     			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 															  				  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function k220APP(cArq,cNomAlias)

Local nPos, cCampo, cVal
Local nCont 		:= 0
Local nRegAtual  	:= 0
Local nTotalRegs 	:= 1

cAlias := cNomAlias

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do PE4                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDiret+cArq)
	DbUseArea(.T.,,cDiret+cArq,"cArq",.F.,.F.) // Use &cArq Alias "cArq" New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o PE4                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
k220Regua(.T.,,,)
nTotalRegs := Reccount()
nRegAtual  := 0

While ! cArq->(Eof())
	if DELETED()
		DBSKIP()
		LOOP
	endif
	
	dbSelectArea(cAlias)
	cAlias := Alias()
	dbSetOrder(1)
	
	RecLock(cAlias,.T.)
	KNOVOREG("cArq",cAlias)
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

// * Executa Funcao de Fechamento de rotina
k220Registros(cArq)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KNOVOREG  ºAutor  ³Fabio Fongaro       º Data ³  10-23-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Copias os dados de um ALIAS origem para outro destino.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KNOVOREG(_cOrigem,_cDestino)
LOCAL _nCont     := 0
LOCAL _cCampo    := ""
LOCAL _cVal      := ""
LOCAL _nPos      := 0
LOCAL _nFCount   := 0
LOCAL _cOldAlias := ALIAS() // grava o alias atual

// Apenas se foram informados os alias
IF !EMPTY(_cOrigem) .AND. !EMPTY(_cDestino)
	
	// Verifica qual fcount e o menor, porque podem existir diferencas nas bases de dados
	// dependendo das datas de instalacao e da versao do CD
	DBSELECTAREA(_cOrigem)
	_nFCount := FCOUNT()
	DBSELECTAREA(_cDestino)
	_nFCount := IIF( FCOUNT()>_nFCount,_nFCount,FCOUNT())
	
	FOR _nCont := 1 TO _nFCount
		// Pega os dados do campo selecionado
		DBSELECTAREA(_cOrigem)
		_cCampo	 := FIELDNAME(_nCont)
		_cVal	    := FIELDGET(FIELDPOS(_cCampo))
		
		// Se o campo for _MSIDENT nao necessita gravar porque o RECLOCK ja gera a informacao
		IF "_MSIDEN" $ _cCampo
			LOOP
		ENDIF
		
		// Atualiza o campo de controle de importacao
		IF "_MSIMP" $ _cCampo
			_cVal := DTOS(dDataBase)
		ENDIF
		
		// Grava os dados do campo selecionado
		DBSELECTAREA(_cDestino)
		_nPos	  := FIELDPOS(_cCampo)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica campos da Fidelidade no cadastro de clientes SA1,  ³
		//³para nao alterar estes campos quando a Fidelidade for		  ³
		//³controlada pela loja. Caso seja controlada pela Matriz		  ³
		//³apenas somo os pontos recebidos das lojas.						  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If _cDestino == "SA1" .And. _cCampo $ ("A1_PARTIFI|A1_PTATUFI|A1_DTVALFI|A1_PTUTIFI|A1_DTULTFI|A1_DOCTOFI")
			If _cCampo == "A1_PTATUFI" .And. _cCtrlFid == "M" .And. _cMatriz == "0"
				_cVal := _cVal + &_cCampo
			Else
				_cVal := &_cCampo
			EndIf
		EndIf
		
		FIELDPUT(_nPos,_cVal)
	NEXT _nCont
	MSUNLOCK()
ENDIF

DBSELECTAREA(_cOldAlias) // restaura o alias atual
RETURN
