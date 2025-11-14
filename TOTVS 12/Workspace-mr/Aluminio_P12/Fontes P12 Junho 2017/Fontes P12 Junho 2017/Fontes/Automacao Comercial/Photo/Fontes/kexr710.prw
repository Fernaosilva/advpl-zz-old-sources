#INCLUDE "KEXR710.CH"
#include "FiveWin.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ KEXR710	³ Autor ³ Ronaldo               ³ Data ³ 09.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da carta de credito da Fidelidade					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KEXR710(void)															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Kodak - Copia do LOJR060   										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL. 					 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³	MOTIVO DA ALTERACAO					 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 				  ³		  ³	   ³													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR710()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 										     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local _cCtrlFid := Upper(Alltrim(GetNewPar("MV_FIDLJMT","L")))		//Controle da Fidelidade pela Loja ou Matriz
Local CbTxt
Local oTexto, oDlgCarta
Local oGrava, oApaga
LOCAL aBancos:={},nCDC,aCarta:={}
Local nCont  :=0, lErro:=.F.
Local Titulo := STR0001		//"Emissao de Carta de Credito da Fidelidade"
Local cDesc1 := STR0002		//"Este programa ir  imprimir a Carta de Credito da Fidelidade"
Local cDesc2 := STR0003		//"de acordo com o codigo do cliente informado."
Local cDesc3 := ""
Local aArea  := GetArea() // salva a situacao atual
Local cString:="SA1"
Local aRegs  := {}
Local lCli   := .F.

Private nHdlt   :=0
Private aReturn := { STR0005, 1, STR0006, 2, 2, 1, "",1 }		//"Zebrado"	### "Administracao"
Private nomeprog:="KEXR710"
Private aLinha  := { } ,cNomeArq:=Space(8)
Private cPerg	 :="KER710"
Private wnrel	 :="KEXR710"
Private lGrava  :=.F.
Private nCria   :=0
Private cTexto
Private nArqPrin:=1
Private nArq    := 0
Private m_pag   := 1
Private _cMatriz := KMatriz()  //verifica se esta Loja e a Matriz

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o controle e da Matriz ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _cCtrlFid # "M"  //verifica se o controle e da Matriz
	MsgAlert(STR0007+CHR(13)+STR0008)
		//	"O parametro de controle da Fidelidade esta habilitado"
		//	"para trabalhar com a Loja, nao sendo possivel emitir a Carta de Credito!"
	Return(.F.)
ElseIf _cMatriz == "2"
	Return(.F.)
ElseIf _cMatriz == "1"	
	MsgAlert(STR0036) //"Esta loja nao e a Matriz! A Carta de Credito nao pode"+CHR(13)+"ser emitida."
	Return(.F.)	         
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aRegs,{cPerg,"01",STR0009,STR0009,STR0009,"MV_CH1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AAdd(aRegs,{cPerg,"02",STR0010,STR0010,STR0010,"MV_CH2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros   ³
//³ mv_par01	  // Cliente	   		   ?³
//³ mv_par02	  // Loja			         ?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ValidPerg(aRegs,"KER710")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt 	:= SPACE(10)
cbcont	:= 0
li 		:= 80
m_pag 	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array de bancos e tabela de campos 					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCDC:=Directory("*.CDC")
AEval(aCDC,{|x| Aadd(aCarta,PadR(Upper(Substr(x[1],1,At(".",x[1])-1)),8)) })
Aadd(aCarta,STR0011)		//"Novo"

If Len(aCarta) == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica codigo do cliente	  	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("KER710",.T.)
	
	If !VerCli()
		Return(.F.)
	EndIf
	
	lCli   := .T.	  //Confirma que posicionou no cliente
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta texto padrao	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTexto := TxtPadrao()
	
	cNomeArq:="SEM_NOME.CDC"
	/*
	// Verifica Qual Arquivo ir  ser utilizado
	nArqPrin := SelArqMala() //Seleciona o Arquivo a Imprimir Cliente/Fornec.
	If nArqPrin == 0
	Return .F.
	EndIf
	*/
Else
	
	SetArquivo(aCarta)  //escolha cartas gravadas em disco retorna nArq
	
	If nArq==0
		Return .F.
	Endif
	
	If nArq==Len(aCarta)  //Novo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica codigo do cliente	  	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Pergunte("KER710",.T.)
		
		If !VerCli()
			Return(.F.)
		EndIf
		
		lCli   := .T.	  //Confirma que posicionou no cliente
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta texto padrao	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTexto := TxtPadrao()
		
		cNomeArq:="SEM_NOME.CDC"
		/*
		// Verifica Qual Arquivo ser  utilizado
		nArqPrin := SelArqMala() //Seleciona o Arquivo a Imprimir Cliente/Fornec.
		If nArqPrin == 0
		Return .F.
		EndIf
		*/
		
	Else
		
		cNomeArq:=Trim(aCarta[nArq])+".CDC"
		nHdlt :=FOPEN(cNomeArq,2)
		cTexto:=SPACE(FSEEK(nHdlt,0,2))
		FSEEK(nHdlt,0,0)
		FREAD(nHdlt,@cTexto,LEN(cTexto))
		//		nArqPrin := IIf(At("#A1_",upper(cTexto))>0,1,2)
		FCLOSE(nHdlt)
		
	Endif
	
EndIf

DEFINE MSDIALOG oDlgCarta FROM 39,85 TO 370,640 TITLE;
OemToAnsi(STR0012) PIXEL OF oMainWnd		//"Edicao da Carta de Credito para Fidelidade"

@	15, 10 TO 165, 221 LABEL STR0013 OF oDlgCarta PIXEL		//"Texto"

/*
If nArqPrin == 1
cPerg  :="LJR060"
Pergunte("LJR060",.F.)
cString:="SA1"
DbSelectArea("SA1")
ElseIf nArqPrin == 2  //Fornecedores
cPerg  :="LJR061"
Pergunte("LJR061",.F.)
cString:="SA2"
DbSelectArea("SA2")
EndIf
*/

@ 25, 15 GET oTexto VAR cTexto SIZE 200, 135 OF oDlgCarta MEMO PIXEL
@	4, 10 SAY STR0014 SIZE 48,7 OF oDlgCarta PIXEL		//"Nome do Arquivo:"
@	3, 55 MSGET oNome VAR cNomeArq OF oDlgCarta PIXEL

DEFINE SBUTTON FROM 18,235 TYPE 6 ENABLE OF oDlgCarta;
	ACTION ( oDlgCarta:End(),TesteImp(cDesc1,cDesc2,cDesc3,Titulo,cString,lCli))

DEFINE SBUTTON FROM 32,235 TYPE 2 ENABLE OF oDlgCarta;
	ACTION ( oDlgCarta:End() )

DEFINE SBUTTON oGrava FROM 47, 235 TYPE 13 ENABLE OF oDlgCarta;
	ACTION ( lGrava := .T., R710_Arq(cNomeArq) )

DEFINE SBUTTON oApaga FROM 62, 235 TYPE 3 ENABLE OF oDlgCarta;
	ACTION ( lGrava := .F., R710_Arq(cNomeArq) , lGrava := .T. )

ACTIVATE MSDIALOG oDlgCarta CENTERED

RestArea(aArea) // Restaura a situacao anterior

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³SetArquivo³ Autor ³ Jorge Queiroz 		  ³ Data ³			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seleciona o Arquivo a Consultar									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SetArquivo(aBancos, oDlgCarta)

Local oDlgArqs, oList

If aBancos != Nil

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a tela de Bancos de Dados 									  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nArq := 1

	DEFINE MSDIALOG oDlgArqs FROM 1,10 TO 100,167 TITLE;
	OemToAnsi(STR0015) OF oDlgCarta PIXEL		//"Arquivos Prontos"
	
	@ 5,5 LISTBOX oList VAR nArq ITEMS aBANCOS PIXEL
	
	DEFINE SBUTTON FROM	5, 50 TYPE 1 ENABLE OF oDlgArqs;
		ACTION ( oDlgArqs:End() )
		
	DEFINE SBUTTON FROM 18, 50 TYPE 2 ENABLE OF oDlgArqs;
		ACTION ( nArq := 0 ,oDlgArqs:End() )

	ACTIVATE MSDIALOG oDlgArqs CENTERED
	
EndIf

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³R710_Arq	³ Autor ³ Ronaldo					  ³ Data ³ 09.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava / Apaga no arquivo em disco 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³KEXR710																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R710_Arq(cNomeArq)

Local ncont:=0

IF lGrava  // inclusao

   IF !KSENHAU(STR0016,.F.)		//"Para gravar a Carta de Credito a senha dever ser do Superior ou do Administrador"
   	Return(.F.)
   EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona controle dos pontos.										  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	cTexto := cTexto + CHR(13)
	cTexto := cTexto + CHR(13)
	cTexto := cTexto + CHR(13)
	cTexto := cTexto + CHR(13)	
	cTexto := cTexto + STR0017+Alltrim(Str(SA1->A1_PTATUFI,,2))+STR0018		//"Controle :  "	###	" Pontos"
	
	cNomeArq:=NomeCarta(Iif(cNomeArq=="SEM_NOME.CDC",".CDC",cNomeArq))
	
	IF !FILE(cNomeArq) .or. cNomeArq == "SEM_NOME.CDC"
	
		* - Manutencao: Fri	03-01-1996	16:33:49
		*	Verifica Nome de Arquivo
		nHdlt:=FCREATE(cNomeArq,0)
		
		If nHdlt < 0 .or. At(" ",cNomeArq) > 0
			Help(" ",1,"NAOVALID")
			FERASE(cNomeArq)
		EndIf
		
	ElseIf File(cNomeArq)
	
		MsgInfo(OemtoAnsi(STR0019))		//"Arquivo de carta de credito j  existe !!!"
		
		IF MsgYesNo(OemToAnsi(STR0020),OemToAnsi(STR0021))	//"Sobrepoe Arquivo?" ###  "Atencao!"
			FClose(nHdlt)
			FErase(cNomeArq)
			nHdlt:=FCREATE(cNomeArq,0)
		Else
			Return .F.
		EndIF
		
	EndIF
	
	If File(cNomeArq)
		FWrite(nHdlt,cTexto,Len(cTexto))
        FClose(nHdlt)
	EndIf
	
Else	// Exclusao

	IF !FILE(cNomeArq) .or. cNomeArq == "SEM_NOME.CDC"
	
		Help(" ",1,"NAOVALID")
		Return .F.
		
	Else
	
	   IF !KSENHAU(STR0022,.F.)	//"Para excluir a Carta de Credito a senha dever ser do Superior ou do Administrador"
	   	Return(.F.)
	   EndIf	
	   
		If MsgYesNo(OemToAnsi(STR0023),OemToAnsi(STR0021))	//"Exclui Arquivo?" ### "Atencao!"
			FClose(nHdlt)
			FErase(cNomeArq)
		Endif
		
	EndIf
	
EndIF

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³NomeCarta ³ Autor ³ Ronaldo					  ³ Data ³ 09.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pede o nome da carta a ser gravada/impressa					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³KEXR710																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function NomeCarta(cNomeArq)

cNomeArq:=PadR(cNomeArq,8)

If At(".",cNomeArq) > 0
	cNomeArq := Subs(cNomeArq,1,At(".",cNomeArq)-1)
EndIf

Return Trim(cNomeArq)+".CDC"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³TesteImp  ³ Autor ³ Ronaldo			 		  ³ Data ³ 09.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a Carta de Credito										     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TesteImp(cDesc1,cDesc2,cDesc3,Titulo,cString,lCli)

If cTexto == ""
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica codigo do cliente	  	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lCli
	Pergunte("KER710",.T.)	
	
	If !VerCli()
		Return(.F.)
	EndIf
EndIf

If !MsgYesNo(STR0033+CHR(13)+STR0034)	//"Confirma Impressao ?"  ###  "Os pontos do cliente serao zerados!"
	Return(.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,,@Titulo,cDesc1,cDesc2,cDesc3,.F.)

SetDefault(aReturn,cString)

If nLastkey = 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. ImpCarta monta janela com a regua de processamento.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| ImpCarta(@lEnd,cString)},Titulo)

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ImpCarta ³ Autor ³ Antonio Maniero Jr.   ³ Data ³ 27.12.94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impress„o da Carta escolhida										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ImpCarta(Texto,Linha Inicial,Lin. Final,Coluna Inicial,Tipo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpCarta(lEnd,cString)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLinIni := 5
Local nColIni := 5
Local cAcentos:="€ú‡úŽúú…ú†ú úúˆúŠú‚ú¡ú“ú”ú•ú¢ú£ú"
Local cAcSubst:="C,c,A~A'a`a~a'E'e^e`e'i'o^o~o`o'U'"
Local cImpCar :=""
Local nLin,cLine2,cTexto2,cFimLinha,cLine,nTotLin,lTemMacro:=.F.
Local nReg
Local wFilial
Local cabec1:=""
Local cabec2:=""
Local Cbcont
Local tamanho:=" "
Local limite := 132
Local nQuebra:=0,dData,aCampos
Local j  ,  i 

Private cCod
Private cLoja
Private nCop:=1

If !lGrava
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona controle dos pontos.										  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	cTexto := cTexto + CHR(13)
	cTexto := cTexto + CHR(13)
	cTexto := cTexto + CHR(13)
	cTexto := cTexto + CHR(13)	
	cTexto := cTexto + STR0017+Alltrim(Str(SA1->A1_PTATUFI,,2))+STR0018	//"Controle :  " ### " Pontos"
EndIf

lTemMacro:=VerArquivo(cTexto)

dbSelectArea( cString )
SetRegua(Reccount())
dbSeek( xFilial(cString) + mv_par01 + mv_par02 , .T.)

/*
If !lTemMacro
	dbGoBottom()
	dbSkip()
EndIf
*/

If nLastkey==27
	Return .F.
EndIf

wFilial := IIF(nArqPrin==1,A1_FILIAL,A2_FILIAL)

While !Eof()

	IncRegua()	// implementa regua
	
	If xFilial(cString)+SA1->A1_COD+SA1->A1_LOJA != wFilial+mv_par01+mv_par02
		Exit
	EndIf

	nReg := RecNo( )
	cCod := IIF(nArqPrin==1,SA1->A1_COD,A2_COD)
	cLoja:= IIF(nArqPrin==1,SA1->A1_LOJA,A2_LOJA)
	nCop := 1
	
/*
	If nArqPrin == 1
		cCond := 'A1_COD + A1_LOJA == cCod + cLoja .and. nCop <= mv_par03 ' 	+;
		 	'.and. A1_COD >="'+ mv_par01 +'" .and. A1_COD <= "' + mv_par02 +'"'
	Else
		cCond := 'A2_COD + A2_LOJA == cCod + cLoja .and. nCop <= mv_par03 ' +;
				'.and. A2_COD >="'+ mv_par01 +'" .and. A2_COD <= "' + mv_par02 +'"'
	EndIf
*/ 

	While !Eof() .and. SA1->A1_FILIAL+SA1->A1_COD+SA1->A1_LOJA == xFilial(cString)+mv_par01+mv_par02	.And.;
			nCop < 2		//&cCond

		nCop++
		nLin:=nLinIni+4
		cImpLin:=""
		
		For j:=1 TO LEN(cTexto)
			cImpCar:=SubStr(cTexto,j,1)
			If cImpCar==Chr(9)
				cImpCar:="    "
			EndIf
			If cImpCar=="#"
				cImpCar:=LR710Form(Substr(cTexto,j+1,At("#",Substr(cTexto,j+1))-1))
				If Valtype(cImpCar) != "C"
					Return .F.
				EndIf
				j+=At("#",Substr(cTexto,j+1))
			EndIf
			cImpLin+=cImpCar
		Next j
		
		cLine2:=cImpLin
		cImpLin:=""
		nTotLin:=Len(cLine2)/70
		
		For i:=1 To nTotLin
			cLine:=Substr(cLine2,1,70)
			cFimLinha:=Substr(cLine2,70,2)
			cLine2:=Substr(cLine2,71)
			If " " $ cFimLinha .or. Chr(141) $ cFimLinha .or. Chr(10) $ cFimLinha .or. Chr(13) $ cFimLinha
				cImpLin+=cLine
			Else
				cImpLin+=Substr(cLine,1,Rat(" ",cLine))
				cLine2:=Substr(cLine,Rat(" ",cLine)+1)+cLine2
			EndIf
		Next i
		
		cTexto2:=cImpLin+cLine2
		
		For i:=1 To MLCOUNT(cTexto2,70)
			cLine:=MEMOLINE(cTexto2,70,i)
			cImpLin:=""
			
			For j:=1 TO LEN(cLine)
				cImpCar:=SubStr(cLine,j,1)
				If AT(cImpCar,cAcentos)>0
					cImpCar:=SubStr(cAcSubst,AT(cImpCar,cAcentos),1)+CHR(8)+SUBSTR(cAcSubSt,AT(cImpCar,cAcentos)+1,1)
					If Valtype(cImpCar) != "C"
						Return .F.
					EndIf
				EndIf
				cImpLin:=cImpLin+cImpCar
			Next j
			
			@nLin++,nColIni PSay cImpLin
		Next i
		
	EndDo
	
	dbSelectArea( cString )
	dbGoto( nReg )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava historico da Fidelidade    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   	
	dbSelectArea("PE4")
	RecLock("PE4",.T.)
	PE4_FILIAL := xFilial("PE4")
	PE4_COD    := SA1->A1_COD
	PE4_LOJA   := SA1->A1_LOJA
	PE4_DATA   := dDataBase 
	PE4_RESPON := Subs(ALLTRIM(cUsuario),7,13)
	PE4_SLDANT := SA1->A1_PTATUFI
	PE4_PONTOS := SA1->A1_PTATUFI
	PE4_TIPO   := "D"
	PE4_ORIGEM := "KEXR710"
	PE4_MSFIL  := SM0->M0_CODFIL
	PE4_MOTIVO := STR0035	//"Baixa por Carta de Credito"
	MsUnlock()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera os pontos do cliente		    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   		
	DbSelectArea(cString)
	RecLock(cString,.F.)
	SA1->A1_PTATUFI := 0
	MsUnlock()
	
	dbSkip( )
	
EndDo

Set Device to Screen

If aReturn[5] = 1
   dbCommitAll()	
	Set Printer To
	ourspool(wnrel)
EndIf

If !lGrava .and. nCria==1
	FErase(cNomeArq)
EndIf

MS_FLUSH()

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VerArquivo³ Autor ³ Antonio Maniero Jr.   ³ Data ³ 28/12/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica qual e' o arquivo usado na carta                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³LOJR060																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerArquivo(cTexto)

Local cTexto3,lTemMacro:=.F.,lMacro:=.F., cString2

cTexto += If(At(chr(13),cTexto)>0,"",chr(13))
cTexto3:=cTexto
lMacro:=( At("#",cTexto3)!=0 .And. At("_",cTexto3)!=0)
lMacro:=( At("#",Subs(cTexto3,At("#",cTexto)+1))!=0 .And. lMacro)

While (!lTemMacro .or. cTexto3=="") .and. lMacro

	cString2:=Substr(cTexto3,At("#",cTexto3)+1)
	cString2:=Substr(cString2,1,At("#",cString2)-1)
	lTemMacro:=(At("#",cTexto3)!=0 .and. At("_",cString2)!=0)
	cTexto3:=Substr(cTexto3,At("#",cTexto3)+1)
	cTexto3:=Substr(cTexto3,At("#",cTexto3)+1)
	
EndDo

cString2:=IIF(!lTemMacro,IIF(nArqPrin==1,"SA1","SA2"),"S"+Upper(Substr(cString2,At("_",cString2)-2,2)))

dbSelectArea(cString2)

Return lTemMacro
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LR710Form ³ Autor ³ Antonio Maniero Jr.   ³ Data ³ 28/12/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina verificadora da formula digitada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³LOJR060																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LR710Form(cForm)

Local xResult
Local bBlock:=ErrorBlock(),bErro := ErrorBlock( { |e| ChecErro(e) } )

Private lRet:=.T.

BEGIN SEQUENCE
	xResult := &cForm
	If Valtype(xResult) == "N"
		xResult:=Val(xResult)
	ElseIf Valtype(xResult) == "L"
		xResult:=IIF(xResult=="x",.T.,.F.)
	ElseIf Valtype(xResult) == "D"
		xResult:=Ctod(xResult) // A data ‚ digitada pelo usu rio, portanto j  estar  no formato do pa¡s vigente.
	EndIf
END SEQUENCE

ErrorBlock(bBlock)

Return IIF(lRet,xResult,lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VerCli    ³ Autor ³ Ronaldo			 		  ³ Data ³ 09.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se cliente participa da Fidelidade.				     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerCli()

DbSelectArea("SA1")
DbsetOrder(1)
DbSeek(xFilial("SA1")+mv_par01+mv_par02)
If !Found() 
	MsgAlert(STR0024)	//"Cliente nao cadastrado!"
	Return(.F.)
ElseIf SA1->A1_PARTIFI # "1"
	MsgAlert(STR0025)	//"Cliente nao participa de Fidelidade!"
	Return(.F.)	
ElseIf SA1->A1_PTATUFI <= 0
	MsgAlert(STR0026)	//"Cliente nao possui pontos para emitir Carta de Credito!"
	Return(.F.)
EndIf
	
Return(.T.)	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³TxtPadrao ³ Autor ³ Ronaldo			 		  ³ Data ³ 09.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta texto padrai da Carta de Credito							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TxtPadrao()

Local cTxt := ""

cTxt := Alltrim(SM0->M0_CIDCOB)+", "+Alltrim(Str(Day(dDatabase)))+STR0032+Alltrim(MesExtenso(Month(dDataBase)))+STR0032+Alltrim(Str(Year(dDataBase)))+CHR(13)	 //" de "
cTxt := cTxt + CHR(13)		
cTxt := cTxt + CHR(13)		
cTxt := cTxt + STR0027+Alltrim(SA1->A1_NOME)+STR0028+Alltrim(Str(SA1->A1_PTATUFI,,2))+" ("+Extenso(SA1->A1_PTATUFI,.T.)+")"+CHR(13)		//"O Sr(a) " ### " tem um credito de "
cTxt := cTxt + STR0029+CHR(13)		//"Este credito podera ser utilizada em nossa loja, conforme a premiacao disponivel para esta pontuacao."
cTxt := cTxt + CHR(13)		
cTxt := cTxt + CHR(13)		
cTxt := cTxt + STR0030+Dtoc(SA1->A1_DTVALFI)+CHR(13)		//"Estes pontos tem validade ate o dia : "
cTxt := cTxt + CHR(13)		
cTxt := cTxt + CHR(13)		
cTxt := cTxt + CHR(13)		
cTxt := cTxt + STR0031+CHR(13)		//"Atenciosamente,"
cTxt := cTxt + CHR(13)		
cTxt := cTxt + CHR(13)		
cTxt := cTxt + CHR(13)		
cTxt := cTxt + CHR(13)		
cTxt := cTxt + CHR(13)		
cTxt := cTxt + CHR(13)		

Return(cTxt)