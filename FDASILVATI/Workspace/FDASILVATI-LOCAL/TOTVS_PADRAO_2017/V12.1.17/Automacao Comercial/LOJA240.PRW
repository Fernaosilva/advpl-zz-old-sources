#INCLUDE "LOJA240.CH"
#Include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Loja240	³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Recebimento de Arquivos Enviados por filiais 				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Loja240(void)															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 																   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³F bio F.Pessoa³12/09/99³20057A³Na fun‡Æo Lj240SA1() colocar o campo     ³±±
±±³              ³        ³      ³A1_LOJA na chave de pesquisa.            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Loja240()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFNDEF TOP
Local cArqSx2,cIndSx2
#ENDIF
Local lCdxAxs := .F.
Local oFont
Local lCheck1 := .F.
Local lCheck2 := .F.
Local lCheck3 := .F.
Local lCheck4 := .F.
Local lCheck5 := .F.
Local lCheck6 := .F.
Local lCheck7 := .F.
Local lCheck8 := .F.
Local lCheck9 := .F.
Local lCheck10:= .F.
Local lCheck11:= .F.
Local lCheck12:= .F.
Local oDataArq
Local dDataArq := Msdate()
Private nFile	:= 0
Private nMeter := 0
Private nOpcoes:=0
Private oMeter
Private aTrans:={},aFiles:={},cSufixo,aArquivos,nRegs:=0,cAlias:=Alias(),cArq
Private lFilial,nE,aNomFil:={}
Private lAbort := .T.
Private lLoja240 := ExistBlock("LOJA240")

#IFDEF CDX
	lCdxAxs := .T.
#ELSE
	#IFDEF CDXAXS
		lCdxAxs := .T.
	#ENDIF
#ENDIF

#IFNDEF TOP
	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³ Aguarda Liberacao de Arquivos por outras estacoes para abrir SX2 Exclusivo  ³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dBSelectArea("SX2")
	dBCloseArea()

	cArqSx2 := "SX2" + SM0->M0_CODIGO + "0"
	cIndSx2 := cArqSx2
	IF !lCdxAxs
		cIndSx2 += "1"
	ENDIF
	dbUseArea( .T.,,cArqSX2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )
	While !Used()
		dbUseArea( .T.,,cArqSx2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )
		If Used()
			Exit
		Endif
		dbUseArea( .T.,,("SX2"+SM0->M0_CODIGO+"0"), "SX2", If(.F. .OR. .T., !.F., NIL), .F. )

		// A  T  E  N  C  A  O "
		// Para Atualizar a  Base de Dados , o
		//	sistema n„o poder  estar em uso por
		//	outras esta‡”es. Neste momento est 
		//	sendo aguardada a libera‡†o dos ar-
		//	quivos. Tecle <Enter>  qdo todas as
		//	esta‡”es j  estiverem fora do  sis-
		//	tema p/ prosseguir c/ a atualiza‡†o.

		If !MsgYesNo( STR0001 + STR0002 + STR0003 +	STR0004 +;
					STR0005 + STR0006 + STR0007 +	STR0008 )
			LJAbreCom()
			Return
		EndIf
		
		dBSelectArea("SX2")
		dBCloseArea()
	EndDo
	dbSetIndex( cIndSx2 )
#ENDIF

// Recupera‡„o de Arquivos
DEFINE MSDIALOG oDlgReceb FROM 39,85 TO 230,340 TITLE ;
	OemToAnsi(STR0009)  PIXEL OF oMainWnd

	DEFINE FONT oFont NAME "Ms Sans Serif" BOLD

	// Objetivo do Programa
	@ 7, 4 TO 60, 121 LABEL STR0010 OF oDlgReceb  PIXEL
	//       Este programa consiste em recuperar
	// jogos de arquivos que foram gerados pelas Filiais,
	// incluindo-os no movimento geral da Matriz.
	@ 19, 15 SAY OemToAnsi(STR0011 + STR0012 + STR0013 );
			SIZE 100, 40 OF oDlgReceb PIXEL FONT oFont

	// Data Base:
	@ 65, 5	SAY STR0014 SIZE 48, 7 OF oDlgReceb PIXEL
	@ 64, 37 MSGET oDataArq Var dDataArq SIZE 36, 8 OF oDlgReceb PIXEL

	DEFINE SBUTTON FROM 80,65 TYPE 1 ENABLE OF oDlgReceb;
		ACTION ( nOpcA := 1 ,Lj240Testa(lCheck1,lCheck2,lCheck3,;
			lCheck4,lCheck5,lCheck6,lCheck7,lCheck8,lCheck9,lCheck10,lCheck11,lCheck12,;
			oDlgReceb,dDataArq))
			
	DEFINE SBUTTON FROM 80,94 TYPE 2 ENABLE OF oDlgReceb;
		ACTION ( nOpcA := 2 , oDlgReceb:End() )

ACTIVATE MSDIALOG oDlgReceb CENTERED
oFont:End()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o SX2 compartilhado	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjAbreCom()
If lLoja240
	ExecBlock("LOJA240",.F.,.F.)
EndIf
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240Testa³ Autor ³ Aline C.Vale 		  ³ Data ³ 03.10.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz testes nos arquivos de recepcao por Arquivo no Windows ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lj240Testa																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj240Testa ( lCheck1,lCheck2,lCheck3,lCheck4,lCheck5,lCheck6,;
							 lCheck7,lCheck8,lCheck9,lCheck10,lCheck11,lCheck12,oDlgReceb,dDataArq )

Local lOk:=.F., nA, nI
Local oUso
Local oOk := LoadBitmap( GetResources(), "LBTIK" )
Local oNo := LoadBitmap( GetResources(), "LBNO" )
Local aArqAnterior
Local aTemp:={}
Local nDataCerta:=0
aTrans:={}

lRedigita:=.T.
While lRedigita
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Array de Arquivos a serem Recebidos						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSufixo:="??"+SM0->M0_CODIGO+"??"+StrZero(Day(dDataArq),2,0)+".TRF"
	aArquivos:=Directory(cSufixo)

	For nA:=1 to Len(aArquivos)
		If aArquivos[nA][3] == dDataArq
			nDatacerta+=1		 // Verifica se existe dados na data digitada
		EndIf
	Next nA

	If nDataCerta == 0
		Help("",1,"NOTRANSFER")
		lRedigita := .F.
		If lLoja240
			ExecBlock("LOJA240",.F.,.F.)
		EndIf
		Return
	EndIf

// Verifica se o arquivo encontrado
// e da filial ativa,
// se for deleta do Array.
	For nA:=1 to Len(aArquivos)
		If !(aArquivos[nA] == NIL)
			AADD(aTemp,{aArquivos[nA][1],aArquivos[nA][2],aArquivos[nA][3],;
			aArquivos[nA][4],aArquivos[nA][5]})
		EndIf
	Next nA

	aArquivos:={}
	aArquivos:=AClone(aTemp)
	aTemp:={}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Rotina para escolha da Filial Geradora dos arquivos de Transferencia  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SM0")
	dbSetOrder(1)
	cOrd	:=IndexOrd()
	cAlias2 :=Alias()
	nRegist :=Recno()
	If Empty(aArquivos)
		Help("",1,"NOTRANSFER")
		lRedigita := .F.
		If lLoja240
			ExecBlock("LOJA240",.F.,.F.)
		EndIf
		Return
	EndIf
	dbSeek(Substr(aArquivos[1][1],3,2)+Substr(aArquivos[1][1],5,2))
	If !Found()
		Loop
	EndIf
	aCodFil:={}
	aNomFil:={}
	For nI:=1 to Len(aArquivos)
		If dbSeek(Substr(aArquivos[nI][1],3,2)+Substr(aArquivos[nI][1],5,2))
			cCodFil:=FWGETCODFILIAL
			cNomFil:=SM0->M0_NOME+"/"+SM0->M0_FILIAL
			If Ascan(aCodFil,cCodFil) == 0
				Aadd(aNomFil,{.T.,cNomFil})
				Aadd(aCodFil,cCodFil)
			EndIf
		EndIf
	Next

	If Len(aCodFil) > 1
		aArqAnterior := aClone(aNomFil)

		// Selecione os Arquivos
		DEFINE MSDIALOG oDlgFil FROM	153,5 TO 328,361 ;
		TITLE OemToAnsi(STR0015) OF oDlgReceb PIXEL

		@ 6, 5 LISTBOX oUso FIELDS HEADER "","" SIZE 130,75 ON DBLCLICK;
		(aNomFil[oUso:nAt,1] := !aNomFil[oUso:nAt,1],oUso:Refresh(.f.)) OF oDlgFil PIXEL

		oUso:SetArray(aNomFil)
		oUso:bLine := { || {if(aNomFil[oUso:nAt,1],oOk,oNo),aNomFil[oUso:nAt,2] }}

		DEFINE SBUTTON FROM 10, 145 TYPE 1 ENABLE OF oDlgFil ACTION ( lOk := .T., oDlgFil:End() )
		DEFINE SBUTTON FROM 23, 145 TYPE 2 ENABLE OF oDlgFil ACTION ( aNomFil:=aClone(aArqAnterior),oDlgFil:End() )

		ACTIVATE MSDIALOG oDlgFil CENTERED

		DeleteObject(oOk)
		DeleteObject(oNo)

		lFilial:=.T.
		* escolha da Filial
	EndIf

	For nI:=1 to Len(aNomFil)
		// Se Estiver marcado
		If aNomFil[nI][1]
			Aadd(aTrans,aCodFil[nI])
		EndIf
	Next
	IndexOrd()
	dbSelectArea(cAlias2)
	dbGoTo(nRegist)
	lRedigita := .F.
EndDo

nE:=1
While nE >= 1 .and. nE <= Len(aTrans)
	For nI:=1 to Len(aArquivos)
		If Substr(aArquivos[nI][1],1,2)=="B1" .and. aArquivos[nI][3] == dDataArq;
			.and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,STR0016,1}) // Produtos
		ElseIf Substr(aArquivos[nI][1],1,2)=="A1" .and. aArquivos[nI][3] ==;
		  dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,STR0017,2}) // Clientes
		ElseIf Substr(aArquivos[nI][1],1,2)=="A2" .and. aArquivos[nI][3] ==;
		 dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,STR0018,3}) // Fornecedores
		ElseIf Substr(aArquivos[nI][1],1,2)=="E2" .and. aArquivos[nI][3] ==;
		 dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,STR0019,4}) // "Contas a Pagar"
		ElseIf Substr(aArquivos[nI][1],1,2)=="E1" .and. aArquivos[nI][3] ==;
		 dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,STR0020,5}) // Contas a Receber
		ElseIf Substr(aArquivos[nI][1],1,2)=="EF" .and. aArquivos[nI][3] ==;
		 dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,STR0021,6}) // Cadastro de Cheques
		ElseIf Substr(aArquivos[nI][1],1,2)=="F1" .and. aArquivos[nI][3] ==;
		 dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,STR0022,7}) // Compras
		ElseIf Substr(aArquivos[nI][1],1,2)=="L1" .and. aArquivos[nI][3] ==;
		 dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,STR0023,8}) // Vendas
		ElseIf Substr(aArquivos[nI][1],1,2)=="E5" .and. aArquivos[nI][3] ==;
		 dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,OemToAnsi(STR0024),9}) // Movimenta‡”es Banc rias
		ElseIf Substr(aArquivos[nI][1],1,2)=="E3" .and. aArquivos[nI][3] ==;
		 dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,OemToAnsi(STR0025),10})  // Comiss”es de Vendas
		ElseIf Substr(aArquivos[nI][1],1,2)=="D3" .and. aArquivos[nI][3] ==;
		 dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,OemToAnsi(STR0026),11})  // Movimenta‡”es Internas
		ElseIf Substr(aArquivos[nI][1],1,2)=="G1" .and. aArquivos[nI][3] ==;
		 dDataArq .and. Substr(aArquivos[nI][1],5,2) == aTrans[nE]
			Aadd(aFiles,{.T.,OemToAnsi(STR0033),12})  // Estrutura dos Produtos
		Endif
	Next

	lFilial:=.F.
	// Filial de Origem -->
	DEFINE MSDIALOG oDlgFil FROM	153,5 TO 328,361 TITLE;
	OemToAnsi(STR0027+Substr(aNomFil[nE,2],17,13)) OF oDlgReceb PIXEL

	@ 6, 5 LISTBOX oUso FIELDS HEADER "","" SIZE 130,75 ON DBLCLICK;
	(aFiles[oUso:nAt,1] := !aFiles[oUso:nAt,1],oUso:Refresh(.f.)) OF oDlgFil PIXEL

	oUso:SetArray(aFiles)
	oUso:bLine := { || {if(aFiles[oUso:nAt,1],oOk,oNo),aFiles[oUso:nAt,2] }}

	DEFINE SBUTTON FROM 10, 145 TYPE 1 ENABLE OF oDlgFil;
		ACTION ( nOpca := 1, Regua240(), oDlgFil:End()) 
		
	DEFINE SBUTTON FROM 23, 145 TYPE 2 ENABLE OF oDlgFil;
		ACTION ( nOpca := 2, aFiles:={},oDlgFil:End() )
		
	ACTIVATE MSDIALOG oDlgFil CENTERED

	DeleteObject(oOk)
	DeleteObject(oNo)

	If nOpcA == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre o SX2 compartilhado	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LjAbreCom()
		If lLoja240
			ExecBlock("LOJA240",.F.,.F.)
		EndIf
		Return
	EndIf

	// mostra regua

	aFiles:={}
	If nE <= Len(aTrans)
		nE++
	EndIf
EndDo
If !lFilial
	If lAbort
		// Recep‡„o Conclu¡da
		MsgInfo(OemToAnsi(STR0028))
	Else
	  // Recep‡„o Interrompida
		MsgInfo(OemToAnsi(STR0029))
	EndIf
	lAbort := .T.
EndIf                          

oDlgReceb:End()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o SX2 compartilhado	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjAbreCom()
If lLoja240
	ExecBlock("LOJA240",.F.,.F.)
EndIf
Return Nil



Function Regua240(oDlgRegua)
Local oBtnParar
DEFINE DIALOG oDlgRegua ;
	FROM 0,0 TO 7, 40 ;
	STYLE nOr( DS_MODALFRAME, WS_POPUP )

	@	 2,	1	SAY "Transferindo " OF oDlgRegua PIXEL
//	@	11,	1	SAY "Registro     " OF oDlgRegua PIXEL
	@ 1.9, 0.5	METER oMeter VAR nFile TOTAL 100 SIZE 150, 10 OF oDlgRegua;
		BARCOLOR GetSysColor(13),GetSysColor()
	DEFINE SBUTTON oBtnParar FROM  40,127 TYPE 2 ENABLE OF oDlgRegua;
		ACTION ( lAbort := .f. , oDlgRegua:End() )
	SetKey(27, oBtnParar:bAction)

	nWidth := oDlgRegua:nRight - oDlgRegua:nLeft

	oDlgRegua:bStart := {|| CursorWait(),Lj240Receb(oDlgRegua,lAbort),CursorArrow(),oDlgRegua:End()}
	ACTIVATE DIALOG oDlgRegua CENTER

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Lj240Receb³ Autor ³ Aline C. Vale 		  ³ Data ³ 08/10/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chama func”es de Recep‡„o de Arquivos exibindo DIALOG Regua ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³Lj240Receb() 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Function Lj240Receb(oDlgRegua)
Local nA
For nA:=1 to Len(aFiles)
	If aFiles[nA,1]  // esta selecionada para executar
		nOpcoes++
	Endif
Next 
For nA:=1 to Len(aFiles)
	If aFiles[nA,1]  // esta selecionada para executar
		If lAbort  // nao cancelou
			If aFiles[nA,3]		== 1
				Lj240SB1(oDlgRegua)
			ElseIf aFiles[nA,3] == 2
				Lj240SA1(oDlgRegua)
			ElseIf aFiles[nA,3] == 3
				Lj240SA2(oDlgRegua)
			ElseIf aFiles[nA,3] == 4
				Lj240SE2(oDlgRegua)
			ElseIf aFiles[nA,3] == 5
				Lj240SE1(oDlgRegua)
			ElseIf aFiles[nA,3] == 6
				Lj240SEF(oDlgRegua)
			ElseIf aFiles[nA,3] == 7
				Lj240SF1(oDlgRegua)
			ElseIf aFiles[nA,3] == 8
				Lj240SL1(oDlgRegua)
			ElseIf aFiles[nA,3] == 9
				Lj240SE5(oDlgRegua)
			ElseIf aFiles[nA,3] == 10
				Lj240SE3(oDlgRegua)
			ElseIf aFiles[nA,3] == 11
				Lj240SD3(oDlgRegua)
			ElseIf aFiles[nA,3] == 12
				Lj240SG1(oDlgRegua)
			EndIf
		EndIf
	EndIf
Next
Return Nil
************************ Inicio das Funcoes especificas *********************

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SB1 ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Registros do B1<FILIAL><DDMM> no SB1.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SB1(oDlgRegua)
Local cCampo             
Local nCont:=0
Local cVal
Local nPos
Local nRegAtual := 0
Local nTotalRegs := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SB1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="B1"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	Use &cArq Alias cArq New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SB1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1")
Lj240Regua(.t.,,,oDlgRegua)
nTotalRegs := Reccount()
While !cArq->(Eof())
	* Monta Regua de Processamento
	* Verifica se Ja Existe o Produto no SB1
	dbSelectArea("SB1")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+cArq->B1_COD)

	* Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SB1",.T.)
		nRegs++
	Else
		Reclock("SB1",.F.)
	EndIf

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SB1")
		If "_FILIAL"$cCampo
		  cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
End
* Executa Funcao de Fechamento de Rotina
Lj240Registros()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SB0								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="B0"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	 Use &cArq Alias cArq New Exclusive
	 nRegAtual := 0
Else
	 Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SB0								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB0")
Lj240Regua0(.T.,,,oDlgRegua)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica se Ja Existe o Produto no SB0
	dbSelectArea("SB0")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial("SB0")+cArq->B0_COD)

	* Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
	  RecLock("SB0",.T.)
	  nRegs++
	Else
	  Reclock("SB0",.F.)
	End

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SB0")
		If "_FILIAL"$cCampo
		  cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++

	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
End
* Executa Funcao de fechamento de rotina
Lj240Registros()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SA1 ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do A1<FILIAL><DDMM> no SA1.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SA1(oDlgRegua)
Local nPos
Local nCont:=0
Local cCampo
Local cVal
Local nRegAtual := 0
Local nTotalRegs := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SA1						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="A1"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	 Use &cArq Alias cArq New Exclusive
Else
	 Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SA1								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA1")
Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs:= Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica se Ja Existe o Cliente
	dbSelectArea("SA1")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial()+cArq->A1_COD+cArq->A1_LOJA)

	 *  Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SA1",.T.)
		nRegs++
	Else
		RecLock("SA1",.F.)
	End

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo:= FieldName(nCont)
		cVal	:= FieldGet(FieldPos(cCampo))
		dbSelectArea("SA1")
		If "_FILIAL"$cCampo
			cVal:=xFilial()
		Endif
		nPos	:= FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo
* Executa Funcao de Fechamento de rotina
Lj240Registros()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SA2 ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do A2<FILIAL><DDMM> no SA2.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SA2(oDlgRegua)
Local nPos
Local nCont:=0
Local cCampo
Local cVal
Local nRegAtual := 0
Local nTotalRegs:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SA2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="A2"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	 Use &cArq Alias cArq New Exclusive
Else
	 Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SA2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA2")
Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica se Ja Existe o Fornecedor no SA2
	dbSelectArea("SA2")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial()+cArq->A2_COD)

	*	Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SA2",.T.)
		nRegs++
	Else
		RecLock("SA2",.F.)
	End

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo	:= FieldName(nCont)
		cVal	:= FieldGet(FieldPos(cCampo))
		dbSelectArea("SA2")
		If "_FILIAL"$cCampo
			cVal:=xFilial()
		Endif
		nPos	:= FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
End
* Executa Funcao de fechamento de rotina
Lj240Registros()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SD3 ³ Autor ³ F bio Rog‚rio Pereira ³ Data ³ 13.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do D3<FILIAL><DDMM> no SD3.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SD3(oDlgRegua)
Local nPos
Local nCont:=0
Local cCampo
Local cVal
Local nRegAtual := 0
Local nTotalRegs := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SD3						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="D3"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	 Use &cArq Alias cArq New Exclusive
Else
	 Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SA1								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("Sd3")
Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs:= Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica se Ja Existe as Movimentacoes Internas
	dbSelectArea("SD3")
	cAlias:=Alias()
	dbSetOrder(3)
	dbSeek(xFilial()+cArq->D3_COD+cArq->D3_LOCAL+cArq->D3_NUMSEQ)

	 *  Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SD3",.T.)
		nRegs++
	Else
		RecLock("SD3",.F.)
	End

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo:= FieldName(nCont)
		cVal	:= FieldGet(FieldPos(cCampo))
		dbSelectArea("SD3")
		If "_FILIAL"$cCampo
			cVal:=xFilial()
		Endif
		nPos	:= FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo
dbSelectArea("SD3")
dbSetOrder(1)
* Executa Funcao de Fechamento de rotina
Lj240Registros()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SE2 ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do E2<FILIAL><DDMM> no arquivo SE2.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SE2(oDlgRegua)
Local nPos
Local nCont:=0
Local cCampo
Local cVal
Local nRegAtual := 0
Local nTotalRegs := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o Arquivo de Transferencia do SE2							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cArq:="E2"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	 Use &cArq Alias cArq New Exclusive
Else
	 Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SE2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE2")
Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica se Ja Existe o Registro
	dbSelectArea("SE2")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial()+cArq->E2_PREFIXO+cArq->E2_NUM+cArq->E2_PARCELA+cArq->E2_TIPO+cArq->E2_FORNECE)

	* Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SE2",.T.)
		nRegs++
	Else
		RecLock("SE2",.F.)
	Endif

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SE2")
		If "_FILIAL"$cCampo
			cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
End
* Executa Funcao de Fechamento da Rotina
Lj240Registros()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SE1 ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do arquivo E1<FILIAL><DDMM> no SE1.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SE1(oDlgRegua)
Local nPos
Local nCont:=0
Local cCampo
Local cVal
Local nRegAtual := 0
Local nTotalRegs:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia SE1									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="E1"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	 Use &cArq Alias cArq New Exclusive
Else
	 Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SE1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")
Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica Se Ja Existe o registro
	dbSelectArea("SE1")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial()+cArq->E1_PREFIXO+cArq->E1_NUM+cArq->E1_PARCELA+cArq->E1_TIPO)

	* Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SE1",.T.)
		nRegs++
	Else
		RecLock("SE1",.F.)
	End

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SE1")
		If "_FILIAL"$cCampo
		  cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo
* Executa funcao de Fechamento de rotina
Lj240Registros()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SE5 ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no registros do E5<FILIAL><DDMM> no SE5.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Fina400																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SE5(oDlgRegua)
Local nPos
Local nCont:=0
Local cCampo
Local cVal
Local nRegAtual := 0
Local nTotalRegs:= 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SE5								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="E5"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	Use &cArq Alias cArq New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SE5								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotregs:=Reccount()
dbSelectArea("SE5")
Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica se Ja Existe o registro
	dbSelectArea("SE5")
	cAlias:=Alias()
	dbSetOrder(2)
	dbSeek(xFilial()+cArq->E5_TIPODOC+cArq->E5_PREFIXO+cArq->E5_NUMERO+cArq->E5_PARCELA+cArq->E5_TIPO)  //+cArq->DtoS(E5_DATA))	//+cArq->E5_CLIFOR+cArq->E5_LOJA+cArq->E5_SEQ)

	* Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SE5",.T.)
		nRegs++
	Else
		Reclock("SE5",.F.)
	EndIf

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SE5")
		If "_FILIAL"$cCampo
			cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo
dbSelectArea("SE5")
dbSetOrder(1)
* Excuta Funcao de fechjamento de Rotina
Lj240Registros()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SEF ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no arquivo EF<FILIAL><DDMM> registros do SEF.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SEF(oDlgRegua)
Local nPos
Local nCont:=0
Local cCampo
Local cVal
Local nRegAtual := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SEF								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="EF"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	Use &cArq Alias cArq New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SEF								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SEF")
Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica se Ja Existe o registro
	dbSelectArea("SEF")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial()+cArq->EF_BANCO+cArq->EF_AGENCIA+cArq->EF_CONTA+cArq->EF_NUM)

	* Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SEF",.T.)
		nRegs++
	Else
	  RecLock("SEF",.F.)
	End

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SEF")
		If "_FILIAL"$cCampo
		  cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
End
* Executa Funcao de Fechamento de Rotina
Lj240Registros()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SF1 ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do arquivo SF1,SD1								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SF1(oDlgRegua)
Local nPos,nCont:=0,cCampo,cVal
Local cDoc
Local cSerie
Local cFornece
Local nNumReg
Local nRegAtual := 0
Local lLj240D1 := ExistBlock("LJ240D1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SF1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="F1"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	Use &cArq Alias cArq New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SF1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF1")
Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica se Existe o registro
	dbSelectArea("SF1")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial()+cArq->F1_DOC+cArq->F1_SERIE+cArq->F1_FORNECE+cArq->F1_LOJA)

	* Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SF1",.T.)
		nRegs++
	Else
		RecLock("SF1",.F.)
	EndIf

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SF1")
		If "_FILIAL"$cCampo
		  cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++

	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
End
* Executa Funcao de Fechamento de Rotina
Lj240Registros()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SD1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="D1"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	Use &cArq Alias cArq New Exclusive
	nRegAtual := 0
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SD1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD1")
//Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs := Reccount()
nRegAtual := 0

nNumReg := 1

While .T.
	dbSelectArea("cArq")
	dbGoto(nNumReg)
	dbSelectArea("SD1")
	dbSetOrder(1)
	If !(dbSeek(xFilial()+cArq->D1_DOC+cArq->D1_SERIE+cArq->D1_FORNECE+cArq->D1_LOJA+cArq->D1_COD))
		cDoc	  := cArq->D1_DOC
		cSerie	:= cArq->D1_SERIE
		cFornece := cArq->D1_FORNECE
		dbSelectArea("cArq")
		While !Eof() .And. cArq->D1_DOC == cDOC .And. cArq->D1_SERIE == cSerie ;
						.And. cArq->D1_FORNECE == cFornece

			RecLock("SD1",.T.)
			nRegs++

			For nCont := 1 To Fcount()
				dbSelectArea("cArq")
				cCampo  := FieldName(nCont)
				cVal	  := FieldGet(FieldPos(cCampo))
				dbSelectArea("SD1")
				If "_FILIAL"$cCampo
					cVal:=xFilial()
				Endif
				nPos	  := FieldPos(cCampo)
				FieldPut(nPos,cVal)
			Next nCont
			nRegAtual++
			MsUnlock()
			If lLJ240D1
				ExecBlock("LJ240D1",.F.,.F.)
			EndIf 		  
			dbSelectArea("cArq")
			dbSkip()
			nNumReg := Recno()
		EndDo
		If eof()
			Exit
		EndIf
	Else
		dbSelectArea("cArq")
		dbSkip()
		nNumReg := Recno()
		If eof()
			Exit
		EndIf
	EndIf
EndDo
* Executa Rotina de Fechamento da Rotina
Lj240Registros()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SL1 ³ Autor ³ Mario Angelo			  ³ Data ³ 02.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do SL1,SL2,SF2,SD2								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SL1(oDlgRegua)
Local nPos
Local nCont:=0
Local cCampo
Local cVal
Local nRegAtual := 0
Local nTotalRegs:= 1
Local cIndex
Local cChave
Local nIndex
Local lLj240D2 := ExistBlock("LJ240D2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre arquivo Transferencia - SL1									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="L1"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	Use &cArq Alias cArq New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SL1")
Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs:= Reccount()

While ! cArq->(Eof())

	* Verifica se Existe o Registro
	dbSelectArea("SL1")
	cAlias:=Alias()
	dbSetOrder(2)
	dbSeek(xFilial()+cArq->L1_SERIE+cArq->L1_DOC+cArq->L1_PDV)

	* Se Nao Encotrou Cria Registro, Senao repassa Dados
	If !Found()
		RecLock("SL1",.T.)
		nRegs++
	Else
		RecLock("SL1",.F.)
	End

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo	:= FieldName(nCont)
		cVal	:= FieldGet(FieldPos(cCampo))
		dbSelectArea("SL1")
		If "_FILIAL"$cCampo
			cVal:=xFilial()
		Endif
		nPos	:= FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo
* Executa funcao de fechamento de rotina
Lj240Registros()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SL2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="L2"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	Use &cArq Alias cArq New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SL2")
//Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica se Ja Existe o Registro em SL2
	dbSelectArea("SL2")
	cAlias:=Alias()

	dbSetOrder(1)
	dbSeek(xFilial()+cArq->L2_NUM+cArq->L2_ITEM+cArq->L2_PRODUTO)

	* Se Nao Encontrou Cria Registro, Senao repassa Dados
	If !Found()
		RecLock("SL2",.T.)
		nRegs++
	Else
		RecLock("SL2",.F.)
	End
	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo	:= FieldName(nCont)
		cVal	:= FieldGet(FieldPos(cCampo))
		dbSelectArea("SL2")
		If "_FILIAL"$cCampo
			cVal:=xFilial()
		Endif
		nPos	:= FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo

* Executa funcao de Fechamento da Rotina
Lj240Registros()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SF2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="F2"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	Use &cArq Alias cArq New Exclusive
	nRegAtual := 0
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("Sf2")
//Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs:= Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica se o Registro Ja Existe
	dbSelectArea("SF2")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial()+cArq->F2_DOC+cArq->F2_SERIE)

	* Se Nao Encotrou Cria Registro, Senao repassa Dados
	If !Found()
		RecLock("SF2",.T.)
		nRegs++
	Else
		RecLock("SF2",.F.)
	End

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SF2")
		If "_FILIAL"$cCampo
		  cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo
* Executa Funcao de Fechamento de Rotina
Lj240Registros()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SD2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="D2"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	Use &cArq Alias cArq New Exclusive
	nRegAtual := 0
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SD2								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD2")
//Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs:= Reccount()
nRegAtual := 0

cIndex := CriaTrab(nil,.f.)
cChave := "D2_FILIAL+D2_DOC+D2_SERIE+D2_ITEM"
IndRegua("SD2",cIndex,cChave,,,"Selecionando Registros...")
nIndex := RetIndex("SD2")
#IFNDEF TOP
   dbSetIndex(cIndex+ordBagExt())
#ENDIF
dbSetOrder(nIndex+1)

While ! cArq->(Eof()) .Or. RecCount() == 0

	* Verifica se Ja Existe o Registro
	dbSelectArea("SD2")
	cAlias:=Alias()
	dbSeek(xFilial()+cArq->D2_DOC+cArq->D2_SERIE+cArq->D2_ITEM)

	* Se Nao Encotrou Cria Registro, Senao repassa Dados
	If !Found()
	  RecLock("SD2",.T.)
	  nRegs++
	Else
	  RecLock("SD2",.F.)
	End

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SD2")
		If "_FILIAL"$cCampo
		  cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	If lLJ240D2
		 ExecBlock("LJ240D2",.F.,.F.)
	EndIf 		  
	dbSelectArea("cArq")
	dbSkip()
EndDo
* Executa Funcao de Fechamento de Rotina
Lj240Registros()

dbSelectArea("SD2")
dbSetOrder(1)
If !Empty(cIndex)
	Ferase(cIndex+OrdBagExt())
EndIf
Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Lj240Regua³ Autor ³ Aline C.Vale			  ³ Data ³04.10.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz a Montagem da Regua de processamento						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240Regua(lProcessa,nTotalRegs,nRegAtual,oDlgRegua)
Local cDesc:=Space(10)
If lProcessa
		If Alias() == "SB1"
			cDesc:=STR0016
			nMeter++
		ElseIf Alias() == "SA1"
			cDesc:=STR0017
			nMeter++		
		ElseIf Alias() == "SA2"
			cDesc:= STR0018
			nMeter++
		ElseIf Alias() == "SE2" 
			cDesc:= STR0019
			nMeter++
		ElseIf Alias() == "SE1"
			cDesc:= STR0020
			nMeter++
		ElseIf Alias() == "SEF"
			cDesc:= STR0021
			nMeter++
		ElseIf Alias() == "SF1" 
			cDesc:= STR0022
			nMeter++
		ElseIf Alias() == "SL1" 
			cDesc:=STR0023
			nMeter++
		ElseIf Alias() == "SE5"
			cDesc:=STR0024
			nMeter++
		ElseIf Alias() == "SE3"
			cDesc:= STR0025
			nMeter++
		ElseIf Alias() == "SD3"
			cDesc:= STR0026
			nMeter++
		ElseIf Alias() == "SB1"
			cDesc:= STR0033
			nMeter++
		EndIf

		@ 2, 35 Say Alias() + " - " +cDesc  SIZE 180, 20 OF oDlgRegua PIXEL
			
		nFile:= (nMeter / nOpcoes) *100
		oMeter:Set(nFile)
		SysRefresh()
EndIf
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Lj240Regis³ Autor ³ Mario Angelo			  ³ Data ³26.12.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa o Fehamento de Arquivos de Trabalho e Restaura Telas³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240Registros()

Local cArquivo

nRegs:=0
dbSelectArea("cArq")
dbCloseArea()

cArquivo := (Substr(cArq,1,9)+"BKP")
If File(cArq)
	If File(cArquivo)
		Delete File (cArquivo)
		Rename (cArq) to (cArquivo)
	Else
		Rename (cArq) to (cArquivo)
	EndIf
EndIf

dbSelectArea(cAlias)
Return Nil

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Finaliza o programa														 ³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function LJAbreCom()
#IFNDEF TOP
Local cIndSx2
#ENDIF
Local lCdxAxs := .F.
#IFDEF CDX
	lCdxAxs := .T.
#ELSE
	#IFDEF CDXAXS
		lCdxAxs := .T.
	#ENDIF
#ENDIF

#IFNDEF TOP
	dbSelectArea("SX2")  // Fecha Arquivo Em Modo Exclusivo
	dbCloseArea()
	cIndSx2 := "SX2"+SM0->M0_CODIGO+"0"
	IF !lCdxAxs
		cIndSx2 := cIndSx2+"1"
	ENDIF
								// Abre Arquivo em Modo Compartilhado
	dbUseArea( .T.,,("SX2"+SM0->M0_CODIGO+"0"), "SX2", If(.F. .OR. .T., !.F., NIL), .F. )
	dbSetIndex( cIndSx2 + RetIndExt() )
#ENDIF
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SE3 ³ Autor ³ Mario Angelo			  ³ Data ³ 27.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava registros do arquivo E3<FILIAL><DDMM> no SE3.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SE3(oDlgRegua)
Local nPos
Local nCont:=0
Local cCampo
Local cVal
Local nRegAtual := 0
Local nTotalRegs:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia SE3									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="E3"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	 Use &cArq Alias cArq New Exclusive
Else
	 Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SE3								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE3")
Lj240Regua(.T.,,,oDlgRegua)
nTotalRegs := Reccount()
nRegAtual := 0

While ! cArq->(Eof())

	* Verifica Se Ja Existe o registro
	dbSelectArea("SE3")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial("SE3")+cArq->E3_PREFIXO+cArq->E3_NUM+cArq->E3_PARCELA+cArq->E3_SEQ)

	* Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SE3",.T.)
		nRegs++
	Else
		RecLock("SE3",.F.)
	End

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SE3")
		If "_FILIAL"$cCampo
		  cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
EndDo
* Executa funcao de Fechamento de rotina
Lj240Registros()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Lj240SG1 ³ Autor ³ Cesar Eduardo Valadao ³ Data ³29/03/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Registros do G1<FILIAL><DDMM> no SG1.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJA240																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj240SG1(oDlgRegua)
Local cCampo
Local nCont:=0
Local cVal
Local nPos
Local nRegAtual := 0
Local nTotalRegs := 1
Local cIndex
Local cChave

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo Transferencia do SG1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq:="G1"+Substr(cSufixo,3,2)+aTrans[nE]+Substr(cSufixo,7,6)
If File(cArq)
	Use &cArq Alias cArq New Exclusive
Else
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o SG1								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SG1")
Lj240Regua(.t.,,,oDlgRegua)
nTotalRegs := Reccount()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Registros Nao Existentes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !cArq->(Eof())
	dbSelectArea("SG1")
	cAlias:=Alias()
	dbSetOrder(1)
	dbSeek(xFilial("SG1")+cArq->G1_COD+cArq->G1_COMP+cArq->G1_TRT)

	// Se Nao Encontrou Cria Registro, Senao repassa dados
	If !Found()
		RecLock("SG1",.T.)
		nRegs++
	Else
		Reclock("SG1",.F.)
	EndIf

	For nCont := 1 To Fcount()
		dbSelectArea("cArq")
		cCampo  := FieldName(nCont)
		cVal	  := FieldGet(FieldPos(cCampo))
		dbSelectArea("SG1")
		If "_FILIAL"$cCampo
		  cVal:=xFilial()
		Endif
		nPos	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	nRegAtual++
	MsUnlock()
	dbSelectArea("cArq")
	dbSkip()
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha cursor para movimenta‡„o cArq								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("cArq")
cIndex := CriaTrab(nil,.f.)
cChave := "G1_FILIAL+G1_COD+G1_COMP+G1_TRT"
IndRegua("cArq",cIndex,cChave,,,"Selecionando Registros...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Registros Deletados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SG1")
dbSetOrder(1)
MsSeek(xFilial("SG1"))
While !EOF()
	dbSelectArea("cArq")
	dbSeek(xFilial("SG1")+SG1->G1_COD+SG1->G1_COMP+SG1->G1_TRT)

	// Se Nao Encontrou no cArq, Este Registro Foi Deletado
	// e Deleta-o Tambem.
	If !Found()
		dbSelectArea("SG1")
		RecLock("SG1",.F.)
		dbDelete()
		MsUnlock()
	EndIf

	dbSelectArea("SG1")
	dbSkip()
End

// Executa Funcao de Fechamento de Rotina
Lj240Registros()
If !Empty(cIndex)
	Ferase(cIndex+OrdBagExt())
EndIf

Return
