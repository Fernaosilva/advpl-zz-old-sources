#Include "Kexa121B.ch"
#Include "FiveWin.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Kexa121B ³ Autor ³ Ronaldo					  ³ Data ³ 29.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de restore do archiving   							     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Kexa121B(void)										            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja - Especifico Kodak								        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Funcionamento: Esta rotina ira restaurar os registros deletados pela  ³±±
±±³ 	 rotina de archiving/limpeza.													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alteracao³ Sigaloja 												              ³±±
±±³  DATA    ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 			 ³      ³		  ³ 														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA121B()

Local nOpca	:= 0
Local oDlg

Private lAbortPrint := .F.
Private cExt    := ".ARQ"
Private dKxArq  := PD1->PD1_DTARQ
Private dKxExec := PD1->PD1_DTEXE
Private cSufixo := SM0->M0_CODFIL+StrZero(Day(PD1->PD1_DTARQ),2)

//Lista de arquivos que serao restaurados
Private aCopyDbf := {"PA1","PA2","PA3","PA4","PA5","PA6","PA8","PB6","PB8","PC3","SB7","SB9","SC1","SC5","SC6","SC7",;
"SC9","SD1","SD2","SD3","SE1","SE2","SE3","SE5","SEF","SF1","SF2","SL1","SL2","SL4","PE4"}
Private aDbf := {}

//Verifica se o arquivo nao esta vazio
If xFilial("PD1") # PD1->PD1_FILIAL .Or. (PD1->(Eof()) .and. PD1->(Bof()))
	Help(" ",1,"ARQVAZIO")
	Return(.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o nivel do usuario, so permitindo se o nivel for 9   ³
//³ou com senha do Administrador ou do superior						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cNivel <> 9
	If MsgYesNo(OemToAnsi(STR001+CHR(13)+STR002),OemToAnsi(STR000))
		//	#DEFINE STR001 "E necessario que o usuario tenha nivel 9 para utilizar esta rotina."
		//	#DEFINE STR002 "Deseja informar a senha do superior ou do Administrador ?"
		//	#DEFINE STR000 "Atenção"
		IF !KSENHAU(STR003,.F.)
			//"Para liberar a utilizacao desta rotina, a senha dever ser do Superior ou do Administrador"
			Return
		EndIf
	Else
		Return
	EndIf
EndIf

If PD1->PD1_OKREST == 'S'
	MsgInfo(OemToAnsi(STR004))		//"Arquivos ja restaurados"
	Return nil
EndIf

DEFINE MSDIALOG oDlg FROM  91,65 TO 230,480 TITLE OemToAnsi(STR005) PIXEL		//"Restaurar Registros"

@ 0.5,	5 TO 45, 204 PIXEL OF oDlg

@ 08, 008 SAY OemToAnsi(STR006) SIZE 190, 7 OF oDlg PIXEL		//"Esta rotina ira restaurar os registros para suas respectivas"
@ 18, 008 SAY OemToAnsi(STR007) SIZE 190, 7 OF oDlg PIXEL		//"tabelas. Para evitar duplicidade, a rotina validara o "
@ 28, 008 SAY OemToAnsi(STR008) SIZE 190, 7 OF oDlg PIXEL		//"registro a ser incluido, em funcao do 1o. indice da tabela."

DEFINE SBUTTON FROM 50, 146 TYPE 1 ENABLE OF oDlg ACTION (nOpca:=1,oDlg:End())
DEFINE SBUTTON FROM 50, 174 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTERED

IF  nOpca == 1
	
	If MsgYesNo(OemToAnsi(STR010+DTOC(PD1->PD1_DTARQ)+" ?"))	
		//	#DEFINE STR010 "Confirma execucao da restauracao do "+CHR(13)+"diretorio "+PD1->PD1_DIRARQ+" do dia "
		Processa( {|lEnd| KX121Rest() } ,OemToAnsi(STR011),,.T. )	//"Aguarde restaurando..."
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fecha todos os arquivos e reabre-os de modo compartilahado   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbCloseAll()
		OpenFile(SubStr(cNumEmp,1,2))
		
	EndIf
	
Endif

Return nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121Rest  ³ Autor ³ Ronaldo             ³ Data ³29.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicio do processo de restore				                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KX121Arq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121Rest()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nCont
Local cCampo
Local nPos

Local cDir := "ARQ\"+AllTrim(PD1->PD1_DIRARQ)
Local cArq
Local cDbf
Local nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta matriz com os arquivos encontrados no diretorio de arquivamento   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aCopyDbf)
   If File(Alltrim(cDir)+"\"+aCopyDbf[nI]+cSufixo+cExt)
   	cDbf := aCopyDbf[nI]
		AADD(aDbf,cDbf)
	EndIf
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar se existem arquivos no diretorio  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aDbf) == 0
	MsgInfo(OemToAnsi(STR017+PD1->PD1_DIRARQ+CHR(13)+STR018),OemToAnsi(STR000))
	//		#DEFINE STR017 "Nao existem arquivos no diretorio : "
	//		#DEFINE STR018 "A restauracao nao podera ser executada!	
	Return nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha Arquivos a serem processados e abre-os exclusivo 	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aDbf))
for nI:=1 to len(aDbf)
	IncProc( OemToAnsi(STR012+aDbf[nI]+STR013) )		//"Abrindo arquivo " ### " exclusivo"
	&(aDbf[nI]+'->(dbCloseArea())')
	while !Chkfile(aDbf[nI],.T.)
		If !MsgYesNo(aDbf[nI]+' '+OemToAnsi(STR014))	//"Em uso por outra estacao, tentar novamente ?"
			Return nil
		EndIf
	End
	cArq := aDbf[nI] + cSufixo
	cArqDir := AllTrim(cDir)+"\"+cArq+cExt
	If File(cArqDir)
		Use &cArqDir Alias &cArq New Exclusive
	EndIf		
Next nI

for nI:=1 to Len(aDbf)

	cArq := aDbf[nI] + cSufixo
	
	//Pegando a 1a. chave de cada tabela para verificar duplicidade de registro, antes da gravacao
	dbSelectArea('SIX')
	dbseek(aDbf[nI])
	cChave:=SIX->CHAVE
	
	dbSelectArea(cArq)
	ProcRegua(RecCount())
	While !eof()
		IncProc( OemToAnsi(STR015)+' '+ aDbf[nI])		//"Restaurando a tabela..."
		cVal:=&cChave
		dbSelectArea(aDbf[nI])
		dbSetOrder(1)
		If !dbseek(cVal)
			RecLock(aDbf[nI],.T.)
			For nCont := 1 To Fcount()
				dbSelectArea(cArq)
				cCampo	  := FieldName(nCont)
				cVal 	  := FieldGet(FieldPos(cCampo))
				dbSelectArea(aDbf[nI])
				if (nPos:=FieldPos(cCampo))>0
					FieldPut(nPos,cVal)
				EndIf
			Next nCont
			MsUnlock()
		EndIf
		If lAbortPrint
			If MsgYesNo(OemToAnsi(STR016),OemToAnsi(STR000)) //"Tem certeza que deseja cancelar ?" ### "Atenção"
				Exit
			Else
				lAbortPrint := .F.
			EndIf
		EndIf
		dbSelectArea(cArq)
		dbSkip()
	End
	If lAbortPrint
		exit
	EndIf
Next nI

KX121PD1("R",IIF(lAbortPrint,.F.,.T.),dKxArq,dKxExec,)

Return NIL