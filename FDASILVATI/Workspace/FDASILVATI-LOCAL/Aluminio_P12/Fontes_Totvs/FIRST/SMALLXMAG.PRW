#INCLUDE "PROTHEUS.CH"
#Include "APWIZARD.CH"
#Include "smallxmag.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                     
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMALLXMAG³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 01/09/08	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcoes utilizadas na geracao dos arquivos magneticos     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³SMALLXMAG                                                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MatFilCalc(lMostratela,aListaFil)
Local aFilsCalc:={}
// Variaveis utilizadas na selecao de categorias
Local oChkQual,lQual,oQual,cVarQ
// Carrega bitmaps
Local oOk       := LoadBitmap( GetResources(), "LBOK")
Local oNo       := LoadBitmap( GetResources(), "LBNO")
// Variaveis utilizadas para lista de filiais
Local nx        := 0
Local nAchou    := 0
Local aRetPE	:= {}

Default lMostraTela :=.F.
Default aListaFil:={{.T., cFilAnt}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega filiais da empresa corrente                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("XX2")
dbSetOrder(1)   
dbGoTop()		

While !Eof()
	Aadd(aFilsCalc,{.F.,XX2->(XX2_GRUPO + XX2_CODFIL),XX2->XX2_DSCFIL,XX2->XX2_CNPJ})
	XX2->(dbSkip())
EndDo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tela para selecao de filiais                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMostraTela
		DEFINE MSDIALOG oDlg TITLE OemToAnsi("Seleção de Filiais") STYLE DS_MODALFRAME From 145,0 To 445,628 OF oMainWnd PIXEL
		oDlg:lEscClose := .F.
		@ 05,15 TO 125,300 LABEL OemToAnsi("Marque as Filiais a serem consideradas no processamento") OF oDlg  PIXEL
		@ 15,20 CHECKBOX oChkQual VAR lQual PROMPT OemToAnsi("Inverte Seleção") SIZE 50, 10 OF oDlg PIXEL ON CLICK (AEval(aFilsCalc, {|z| z[1] := If(z[1]==.T.,.F.,.T.)}), oQual:Refresh(.F.))
		@ 30,20 LISTBOX oQual VAR cVarQ Fields HEADER "",OemToAnsi("Filial"),OemToAnsi("Descrição") SIZE 273,090 ON DBLCLICK (aFilsCalc:=MtFClTroca(oQual:nAt,aFilsCalc),oQual:Refresh()) NoScroll OF oDlg PIXEL
		oQual:SetArray(aFilsCalc)
		oQual:bLine := { || {If(aFilsCalc[oQual:nAt,1],oOk,oNo),aFilsCalc[oQual:nAt,2],aFilsCalc[oQual:nAt,3]}}
		DEFINE SBUTTON FROM 134,240 TYPE 1 ACTION If(MtFCalOk(aFilsCalc,.T.,.T.),oDlg:End(),) ENABLE OF oDlg
		DEFINE SBUTTON FROM 134,270 TYPE 2 ACTION If(MtFCalOk(aFilsCalc,.F.,.T.),oDlg:End(),) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTERED
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida lista de filiais passada como parametro               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else
	// Checa parametros enviados
	For nx:=1 to Len(aListaFil)
		nAchou:=ASCAN(aFilsCalc,{|x| x[2] == aListaFil[nx,2]})
		If nAchou > 0
			aFilsCalc[nAchou,1]:=.T.
		EndIf
	Next nx
	// Valida e assume somente filial corrente em caso de problema
	If !MtFCalOk(aFilsCalc,.T.,.F.)
		For nx:=1 to Len(aFilsCalc)
			// Adiciona filial corrente
			aFilsCalc[nx,1]:=(aFilsCalc[nx,2]==cFilAnt)
		Next nx
	EndIf
EndIf
RETURN aFilsCalc


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ MtFClTroca(Original CA330Troca)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Microsiga Software S/A                   ³ Data ³ 12/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Troca marcador entre x e branco                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpN1 = Linha onde o click do mouse ocorreu                ³±±
±±³           ³ ExpA2 = Array com as opcoes para selecao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ Protheus 8.11                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MtFClTroca(nIt,aArray)
aArray[nIt,1] := !aArray[nIt,1]
Return aArray


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ MtFCalOk (Original MA330FOk)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Microsiga Software S/A                   ³ Data ³ 22/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Checa marcacao das filiais para calculo por empresa        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpA1 = Array com a selecao das filiais                    ³±±
±±³           ³ ExpL1 = Valida array de filiais (.t. se ok e .f. se cancel)³±±
±±³           ³ ExpL2 = Mostra tela de aviso no caso de inconsistencia     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MtFCalOk(aFilsCalc,lValidaArray,lMostraTela)
Local lRet:=.F.
Local nx:=0

Default lMostraTela := .T.

If !lValidaArray
	aFilsCalc := {}
	lRet := .T.
Else
	// Checa marcacoes efetuadas
	For nx:=1 To Len(aFilsCalc)
		If aFilsCalc[nx,1]
			lRet:=.T.
		EndIf
	Next nx
	// Checa se existe alguma filial marcada na confirmacao
	If !lRet
		If lMostraTela
			Aviso(OemToAnsi("ATENÇÃO"),OemToAnsi("Marque pelo menos uma filial"),{"Ok"})
		EndIf
	EndIf
EndIf

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³xMagWizard³ Autor ³Gustavo G. Rueda       ³ Data ³29.10.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gravo os dados inseridos nos objetos no txt (.WIZ).         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet (.T.)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC -> Nome do arquivo a ser importado para um array.      ³±±
±±³          ³ExpA -> Array contendo o conteudo da importacao do TXT.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function xMagWizard (aTxtApre, aPaineis, cNomeWizard)
	Local 	aArea 		:=	GetArea()
	Local	nInd  		:=	0
	Local	nInd2 		:=	0
	Local	cTexto		:=	""
	//
	Local	oFont
	Local	oWizard
	Local	cObjVar		:=	""
	Local	cVar		:=	""
	Local 	aVarPaineis	:=	{}
	Local	nLinha		:=	0
	Local	nColuna		:=	10
	Local	nTamCmpDlg	:=	115
	Local	lMarkCB		:=	.F.
	Local	aIniWiz		:=	{}
	Local	lIniWiz		:=	xMagLeWiz (cNomeWizard, @aIniWiz)
	Local	lFim		:=	.F.
	Local	nObject		:=	0
	Local	lRet		:=	.T.
	Local	lGetRdOnly	:=	.F.
	Local	cGet1		:=	""
	Local	bProcura	:=	{||}
	Local	cAlsF3		:=	""
	//
	Define FONT oFont NAME "Arial" SIZE 0, -11 BOLD
	//
	Define WIZARD oWizard ;
		TITLE SubStr (aTxtApre[1], 1, 80);
		HEADER SubStr (aTxtApre[2], 1, 80);
		MESSAGE SubStr (aTxtApre[3], 1, 80);
		TEXT aTxtApre[4];
		NEXT {|| .T.};
		FINISH {|| .T.}
	//
	For nInd := 1 To Len (aPaineis)
		CREATE PANEL oWizard  ;
			HEADER aPaineis[nInd][1];
			MESSAGE aPaineis[nInd][2];
			BACK {||.T.} ;
			NEXT {|| .T.}; 
			FINISH {|| lFim := .T.}
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Esta array aVarPaineis contem as variaveis objetos dos componentes de cada painel . Sua estrutura e a seguinte:³
		//³1-{<conteudo atribuido ao componente atraves da dialog>,<variavel do objeto componente>}                       ³
		//³2-...                                                                                                          ³
		//³3-...                                                                                                          ³
		//³.                                                                                                              ³
		//³.                                                                                                              ³
		//³OBS: As linhas do array indicam cada componente do respectivo painel.                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
		aAdd (aVarPaineis, {})
		//
		nLinha	:=	0
		nColuna	:=	10
		nObject	:=	0
		//
		For nInd2 := 1 To Len (aPaineis[nInd][3])
			If (nInd2%2==0)
				nColuna	:=	nTamCmpDlg+20
			Else
				nColuna	:=	10
				nLinha	+=	10
			EndIf
			//
            nTpObj		:=	Iif (aPaineis[nInd][3][nInd2][1]==Nil, 0, aPaineis[nInd][3][nInd2][1])					//Tipo do objeto = 1=SAY, 2=MSGET, 3=COMBOBOX, 4=CHECKBOX, 5=LISTBOX, 6=RADIO       (OBRIGATORIO)
            cTitObj		:=	Iif (aPaineis[nInd][3][nInd2][2]==Nil, "", OemToAnsi (aPaineis[nInd][3][nInd2][2]))	//Titulo do objeto, quando tiver. Ex: SAY(Caption), CHECKBOX.						(G=OPCIONAL, E=OBRIGATORIO)
            cPctObj		:=	Iif (aPaineis[nInd][3][nInd2][3]==Nil, "", aPaineis[nInd][3][nInd2][3])					//Picture quando for necessario. Ex: MSGET.											(G=OPCIONAL, E=OBRIGATORIO)
            cTpContObj	:=	Iif (aPaineis[nInd][3][nInd2][4]==Nil, "", aPaineis[nInd][3][nInd2][4])					//Tipo de conteudo do objeto. Ex: 1=Caracter, 2=Numerico, 3=Data.					(G=OPCIONAL, E=OBRIGATORIO)
            nDecObj		:=	Iif (aPaineis[nInd][3][nInd2][5]==Nil, 0, aPaineis[nInd][3][nInd2][5])					//Numero de casas decimais do objeto MSGET caso seja numerico.						(G=OPCIONAL, E=OBRIGATORIO)
            aItObj		:=	Iif (aPaineis[nInd][3][nInd2][6]==Nil, {}, aPaineis[nInd][3][nInd2][6])					//Itens de selecao dos objetos. Ex: COMBOBOX, LISTBOX, RADIO.					    (G=OPCIONAL, E=OBRIGATORIO)
            lMarkCB		:=	Iif (aPaineis[nInd][3][nInd2][7]==Nil, .F., aPaineis[nInd][3][nInd2][7])				//Opcao de selecao do item quando CHECKBOX. Determina se iniciara marcado ou nao.	(G=OPCIONAL, E=OBRIGATORIO)
            nNumIntObj	:=	Iif (aPaineis[nInd][3][nInd2][8]==Nil, 0, aPaineis[nInd][3][nInd2][8])					//Numero de casas inteiras quando o conteudo do objeto MSGET for numerico.			(G=OPCIONAL, E=OBRIGATORIO)
            //
            If (Len (aPaineis[nInd][3][nInd2])>=9) .And. !aPaineis[nInd][3][nInd2][9]==Nil
	            lGetRdOnly	:=	aPaineis[nInd][3][nInd2][9][1]
            	cTitObj		:=	aPaineis[nInd][3][nInd2][9][2]
            Else
	            lGetRdOnly	:=	.F.
            EndIf

            If (Len (aPaineis[nInd][3][nInd2])>=10) .And. !aPaineis[nInd][3][nInd2][10]==Nil
				lGetFile	:=	aPaineis[nInd][3][nInd2][10]
			Else
				lGetFile	:=	.F.
			EndIf
			
			If (Len (aPaineis[nInd][3][nInd2])>=11) .And. !aPaineis[nInd][3][nInd2][11]==Nil
				cAlsF3	:=	aPaineis[nInd][3][nInd2][11]
			Else
				cAlsF3	:=	""
			EndIf
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se ja exisitir um .WIZ criado anteriormente carrego-o para exibicao e alteracao conforma necessidade.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/
            If (lIniWiz) .And. (nTpObj>=2 .And. nTpObj<=6)	//Somente objetos que geram txt.
            	//Contador somente dos objetos que irao gerar o txt para que se possa recupera-lo na ordem de exibicao dos objetos de cada painel.
	            nObject++
	            //No caso de CHECKBOX nao posso armazenar "" e sim logico.
	            If (nTpObj==4)
		            aAdd (aVarPaineis[nInd], {Iif (nTpObj==4, lMarkCB, ""),})
	           	Else
		           	aAdd (aVarPaineis[nInd], {"",})
	  			EndIf
				//Contem somente o conteudo que sera atribuido em cada objeto. Sem o clausula {OBJ???} que eh gerado no txt.
				If( Len( aIniWiz )>=nInd )
					If (Len (aIniWiz[nInd])>=nObject)
			            cStrIniWiz	:=	SubStr (aIniWiz[nInd][nObject], 13)
			  		Else
				  		cStrIniWiz	:=	""
				  	EndIf
		  		Else
			  		cStrIniWiz	:=	""
			  	EndIf
			  	//
			  	//Caso venha conteudo a ser utilizado pelo wizard devo desconsiderar os valores de antes e assumir sempre o default passado como parametro
	            If (lGetRdOnly) .And. !(Empty (cTitObj)) .And. nTpObj==2
					cStrIniWiz	:=	cTitObj
				EndIf
	     	ElseIf	(lIniWiz) .And. (nTpObj>=0 .And. nTpObj<=1)	//Somente objetos que NAO geram txt.
		     	aAdd (aVarPaineis[nInd], {"",})
		     	
		    ElseIf !(lIniWiz) .And. (nTpObj>=0 .And. nTpObj<=6)	//Caso nao tenha um .WIZ anterior, carrego os objetos normalmente e no padrao. (Branco ou logicos).

	            If (lGetRdOnly) .And. !(Empty (cTitObj)) .And. nTpObj==2
					cStrIniWiz	:=	cTitObj
				EndIf
				aAdd (aVarPaineis[nInd], {Iif (nTpObj==4, lMarkCB, ""),})
            EndIf
			//
			//Quando o tipo de objeto for SAY, devo tratar comente como informativo, ou seja, somente para exibicao na dialog.
			If (nTpObj==1)
				aVarPaineis[nInd][nInd2][2]	:=	TSay ():New (nLinha, nColuna, &("{ | u | If( PCount() == 0, aVarPaineis["+Str (nInd)+"]["+ Str (nInd2)+"][1], aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1] := u ) }"), oWizard:oMPanel[nInd+1],,,.F.,.F.,.F., .T., CLR_BLUE,, nTamCmpDlg, 10, .F., .F., .F., .F., .F.)
					aVarPaineis[nInd][nInd2][2]:cCaption	:=	cTitObj
			
			//Quando o tipo de objeto for tipo MSGET devo tratar os casos de terem conteudo como Caracter, Numerico ou Data.
			ElseIf (nTpObj==2)
				If (cTpContObj==1)	//Caracter
					If (lIniWiz)
						aVarPaineis[nInd][nInd2][1]	:=	cStrIniWiz + IIf(nNumIntObj > Len(cStrIniWiz),Space(nNumIntObj - Len(cStrIniWiz)),"")
					Else
						aVarPaineis[nInd][nInd2][1]	:=	Iif (!Empty (cTitObj), cTitObj, Space (nNumIntObj))
					EndIf
                
				ElseIf (cTpContObj==2)	//Numerico
					If (lIniWiz)
						aVarPaineis[nInd][nInd2][1]	:=	Val (cStrIniWiz)
					ElseIf (nDecObj==0)
						aVarPaineis[nInd][nInd2][1]	:=	Val (Replicate ("0", nNumIntObj))					
					Else
						aVarPaineis[nInd][nInd2][1]	:=	Val (Replicate ("0", nNumIntObj)+"."+Replicate ("0", nDecObj))
					EndIf
				
				ElseIf (cTpContObj==3)	//Data
					If (lIniWiz)
						aVarPaineis[nInd][nInd2][1]	:=	SToD (cStrIniWiz)
					Else
						aVarPaineis[nInd][nInd2][1]	:=	CToD ("  /  /  ")
					EndIf
					
				EndIf                                 
				
				aVarPaineis[nInd][nInd2][2]	:=	TGet ():New (nLinha, nColuna, &("{ | u | If( PCount() == 0, aVarPaineis["+Str (nInd)+"]["+ Str (nInd2)+"][1], aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1] := u ) }"), oWizard:oMPanel[nInd+1], nTamCmpDlg-Iif (lGetFile, 30, 0), 9, cPctObj,,,,,,, .T.,,,,,,,lGetRdOnly,,cAlsF3)
				If lGetFile
					bProcura	:=	&('{|| aVarPaineis['+Str (nInd)+']['+str(nInd2)+'][1] := cGetFile ("", OemToAnsi ("Procurar"),,,.T.), Iif (Empty (aVarPaineis['+Str (nInd)+']['+str(nInd2)+'][1]), aVarPaineis['+Str (nInd)+']['+str(nInd2)+'][1] := Space (115), Nil)}')
					TButton ():New (nLinha, nColuna+nTamCmpDlg-30, OemToAnsi ("Procurar"), oWizard:oMPanel[nInd+1], bProcura, 30, 12,,, .F., .T., .F.,, .F.,,, .F.)
				EndIf

			ElseIf (nTpObj==3)		//Quando o objeto for do tipo COMBOBOX 
				If (lIniWiz)
					aVarPaineis[nInd][nInd2][1]	:=	cStrIniWiz
				EndIf
				aVarPaineis[nInd][nInd2][2]	:=	TCombobox ():New (nLinha, nColuna, &("{ | u | If( PCount() == 0, aVarPaineis["+Str (nInd)+"]["+ Str (nInd2)+"][1], aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1] := u ) }"), aItObj, nTamCmpDlg, 10, oWizard:oMPanel[nInd+1],,,,,,.T.)
			
			ElseIf (nTpObj==4)		//Quando o objetvo for do tipo CHECKBOX devo converter caso exista um .WIZ para booleano. 
				If (lIniWiz)
					If ("T"$cStrIniWiz)
						aVarPaineis[nInd][nInd2][1]		:=	.T.
					Else
						aVarPaineis[nInd][nInd2][1]		:=	.F.
					EndIf
				EndIf
		  		//
			 	aVarPaineis[nInd][nInd2][2]	:=	TCheckBox ():New (nLinha, nColuna, cTitObj, &("{ | u | If( PCount() == 0, aVarPaineis["+Str (nInd)+"]["+Str (nInd2)+"][1], aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1] := u ) }"), oWizard:oMPanel[nInd+1], nTamCmpDlg, 10,,,,, CLR_BLUE,,,.T.)
/*
			ElseIf (nTpObj==5)			
				@nInd2*10, 010 LISTBOX aVarPaineis[nInd2][2] Var aVarPaineis[nInd2][1] ITEMS aItObj SIZE 050, 10 PIXEL OF oWizard:oMPanel[nInd+1]
				aVarPaineis[nInd2][2]:SetArray (aItObj)
*/
			ElseIf (nTpObj==6)
				If (lIniWiz)
					aVarPaineis[nInd][nInd2][1]	:=	Val (cStrIniWiz)
				EndIf
				aVarPaineis[nInd][nInd2][2]	:=	TRadMenu ():New (nLinha, nColuna, aItObj, &("{ | u | If( PCount() == 0, aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1], aVarPaineis["+Str (nInd)+"]["+str(nInd2)+"][1] := u ) }"), oWizard:oMPanel[nInd+1],,,,,,,, nTamCmpDlg, 10,,,, .T.)
			EndIf	
		Next (nInd2)
	Next (nInd)
	//
	Activate WIZARD oWizard Centered
	//
	//lFim indica se o botao fim foi pressionado. .T.=Sim ou .F.=Nao.
	If (lFim)
		If !(lRet := GravaWizard (cNomeWizard, aVarPaineis, aPaineis))
			HELP(2,"GRVWIZARD", STR0123, STR0124) //"Não foi possível salvar os parâmetros informados!","Tente novamente"
		EndIf
	Else
		lRet	:=	.F.
	EndIf
	//
	RestArea(aArea)
Return (lRet)




Function xMagLeWiz (cArqIni, aIniWiz, lSubStr)
	Local 		cIni		:=	cArqIni+".CFP"
	Local 		nI			:=	0
	Local 		nJ			:=	0
	Local		lRet		:=	.T.
	Local		nPadR		:=	0
	//
	Default	lSubStr	:=	.F.
	//
	If !File (cIni)
		lRet	:=	.F.
	ElseIf (lRet := (FT_FUse(cIni) > 0))
		FT_FGoTop()
		While ( !FT_FEof() )
			cLinha := FT_FReadLn()
			If ("PAINEL"$cLinha)
				aAdd (aIniWiz, {})
			Else
				aAdd (aIniWiz[Len (aIniWiz)], cLinha)
			EndIf
			FT_FSkip()
		Enddo		
		FT_FUse()	
	Endif
	//
	If (lSubStr)
		For nJ := 1 To Len (aIniWiz)
			For nI := 1 To Len (aIniWiz[nJ])			
				If (SubStr (aIniWiz[nJ][nI], 8, 1)==";")
					nPadR	:=	Val (SubStr (aIniWiz[nJ][nI], 9, 3))
					aIniWiz[nJ][nI]	:=	SubStr (aIniWiz[nJ][nI], 13, nPadR)
				Else
					aIniWiz[nJ][nI]	:=	SubStr (aIniWiz[nJ][nI], 9)
				EndIf
			Next (nI)
		Next (nJ)
	EndIf
Return (lRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GravaWizar³ Autor ³Gustavo G. Rueda       ³ Data ³29.10.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gravo os dados inseridos nos objetos no txt (.WIZ).         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet (.T.)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC -> Nome do arquivo a ser importado para um array.      ³±±
±±³          ³ExpA -> Array contendo o conteudo da importacao do TXT.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaWizard (cNomeWizard, aVarPaineis, aPaineis)
Local	lRet			:=	.T.
Local	cConteudo		:=	""
Local	cFile			:=	cNomeWizard+".CFP"
Local	cArqBkp			:=	StrTran	(cFile,	".CFP",	".#FP")
Local	nInd			:=	0
Local	nInd2			:=	0
Local	nQtdCasasInt	:=	0
Local	nQtdCasasDec	:=	0
Local	nTipObj			:=	0
Local	nCtdObj			:=	1
Local	nPadR			:=	0
//
If (File (cFile))
	If File (cArqBkp)
		FErase (cArqBkp)
	Endif
	If (lRet := !File (cArqBkp))
		FRename (cFile, cArqBkp)
		lRet := File (cArqBkp)
	EndIf
Endif

If lRet
	nHandle	:=	MsFCreate (cFile)
	lRet := (nHandle > 0)
EndIf
//
If lRet
	For nInd := 1 To Len (aVarPaineis)
		//
		nCtdObj		:=	1
		cConteudo	:=	"{PAINEL"+StrZero (nInd, 3)+"}"+Chr (13)+Chr (10)
		FWrite (nHandle, cConteudo, Len (cConteudo))
		//
		For nInd2 := 1 To Len (aVarPaineis[nInd])
			nQtdCasasInt	:=	aPaineis[nInd][3][nInd2][8]
			nQtdCasasDec	:=	aPaineis[nInd][3][nInd2][5]
			nTipObj			:=	aPaineis[nInd][3][nInd2][1]
			//
			//Tratamento para gravacao de objetos com retorno logigos, tipo CHECKBOX
			If (ValType (aVarPaineis[nInd][nInd2][1])=="L")
				If (aVarPaineis[nInd][nInd2][1])
					cConteudo	:=	"T"+Chr (13)+Chr (10)
				Else
					cConteudo	:=	"F"+Chr (13)+Chr (10)
				EndIf
				nPadR	:=	1
				
			//Tratamento da gravacao do objeto GET com conteudo do tipo DATA
			ElseIf (ValType (aVarPaineis[nInd][nInd2][1])=="D")
				
				cConteudo	:=	DToS (aVarPaineis[nInd][nInd2][1])+Chr (13)+Chr (10)
				nPadR		:=	8
				
			//tratamento da gravacao do objeto GET com conteudo NUMERICO+CASAS DECIMAIS.
			ElseIf (ValType (aVarPaineis[nInd][nInd2][1])=="N")
				If nTipObj==6
					cConteudo	:=	StrZero (aVarPaineis[nInd][nInd2][1], 3, 0)+Chr (13)+Chr (10)
					nPadR	:=	3
				ElseIf (nQtdCasasDec==0)
					cConteudo	:=	StrZero (aVarPaineis[nInd][nInd2][1], nQtdCasasInt, 0)+Chr (13)+Chr (10)
					nPadR	:=	nQtdCasasInt
				Else
					cConteudo	:=	StrZero (aVarPaineis[nInd][nInd2][1], nQtdCasasInt+nQtdCasasDec+1, nQtdCasasDec)+Chr (13)+Chr (10)	//O 1 eh por causa do ponto Ex: 99.99
					nPadR	:=	nQtdCasasInt+nQtdCasasDec+1
				EndIf
								
			Else
				//Tratamento do objeto GET para conteudos CARACTER onde devera menter a quantidade de casas na gravacao para que nao
				//	ocasione problema de truncagem no momendo da recuperacao das informacoes para exibicao no CFP.
				If (nQtdCasasInt<>Nil .And. nQtdCasasInt>0)
					cConteudo	:=	SubStr (aVarPaineis[nInd][nInd2][1], 1, nQtdCasasInt)+Chr (13)+Chr (10)
					nPadR		:=	nQtdCasasInt
				Else
					cConteudo	:=	aVarPaineis[nInd][nInd2][1]+Chr (13)+Chr (10)
					nPadR		:=	Len (aVarPaineis[nInd][nInd2][1])
				EndIf

			EndIf
			//
			If (nTipObj>1)
				cConteudo	:=	"{OBJ"+StrZero (nCtdObj++, 3)+";"+AllTrim (StrZero (nPadR, 3))+"}"+cConteudo
				FWrite (nHandle, cConteudo, Len (cConteudo))
			EndIf
		Next (nInd2)
	Next (nInd)
	//
	FClose (nHandle)
EndIf


Return (lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³xMagHelpFis Autor ³ Gustavo G. Rueda      ³ Data ³ 22/11/00	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcoes utilizadas para exibicao de nao conformidades no di- |±±
±±³          ³  cionario de dados. Apresenta o problema e a solucao que deve|±±
±±³          ³  ser passado por parametros para a funcao montar a DIALOG.   |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ xMagHelpFis (cTitBarra, cProblema, cSolucao)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cTitBarra -> Titulo da barra da janela.                       ³±±
±±³          ³cProblema -> Descricao do problema a ser apresentado.         ³±±
±±³          ³cSolucao -> Descricao da solucao para o problema.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function xMagHelpFis (cTitBarra, cProblema, cSolucao)
	Local	oDlgHelp
	Local	oBtOk
	Local	oBtCanc
	Local	oSayProb
	Local	oSaySolu
	Local	oGetProb
	Local	oGetSolu
	Local	lRet		:=	.T.
	Local	oFont		:=	TFont ():New ("Arial",, 15,, .F.)
	Local	oFontB		:=	TFont ():New ("Arial",, 15,, .T.)
	//
	Default	cTitBarra	:=	""
	Default	cProblema	:=	""
	Default	cSolucao	:=	""
	//	
	DEFINE MSDIALOG oDlgHelp FROM 000,000 TO 325, 416 TITLE cTitBarra PIXEL
	//
	@005, 005 SAY oSayProb VAR STR0100 SIZE 205, 010 FONT oFontB OF oDlgHelp PIXEL COLOR CLR_RED
		@015, 005 GET oGetProb VAR cProblema OF oDlgHelp MEMO SIZE 199, 055 FONT oFont PIXEL READONLY //NOBORDER
	//
	@075, 005 SAY oSaySolu VAR STR0101 SIZE 205, 010 FONT oFontB OF oDlgHelp PIXEL COLOR CLR_RED
		@085, 005 GET oGetSolu VAR cSolucao OF oDlgHelp MEMO SIZE 199, 055 FONT oFont PIXEL READONLY //NOBORDER
	//
	DEFINE SBUTTON oBtOk FROM 145, 180 TYPE 1 ACTION (lRet := .T., oDlgHelp:End ()) ENABLE OF oDlgHelp
	//
	ACTIVATE MSDIALOG oDlgHelp CENTERED
Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} xMagChkID
Funcao que valida Informacoes de Identificacao do Contribuinte
(Mesmo tratamento do SpedXFun)

@param  cInsc	->	Inscricao
		lContr	->	Indica se retorna a palavra ISENTO
		lIsent	->	Indica tratamento para Isento
		
@return cRet	-> String convertida
			
@author Luccas Curcio
@since 02/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xMagChkID(cInsc,lContr,lIsent)
Local		cRet	:=	""
Local		nI		:=	1
Default		lContr	:=	.T.
Default		lIsent	:=	.T.

For nI := 1 To Len(cInsc)
	
	If Isdigit(Subs(cInsc,nI,1)) .Or. IsAlpha(Subs(cInsc,nI,1))
		cRet	+=	Subs(cInsc,nI,1)
	Endif

Next

cRet	:=	AllTrim(cRet)

If lIsent
	
	If "ISENT" $ Upper(cRet)
		cRet := ""
	EndIf
	
	If !(lContr) .And. !Empty(cRet)
		cRet := "ISENTA"
	EndIf

EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} xMagConType
Funcao que converte e formata string (copiada do NFeSefaz)

@param  xValor	->	Conteudo a ser convertido
		nTam	->	Tamanho a ser retornado
		
@return cRet	-> String convertida
			
@author Luccas Curcio
@since 02/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xMagConType(xValor,nTam)
Local	cRet	:=	""

If nTam==Nil
	xValor := AllTrim(xValor)
EndIf

Default	nTam	:= 60

cRet := AllTrim(EnCodeUtf8(NoAcento(SubStr(xValor,1,nTam))))

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} xMagLeReg

Funcao que le o registro e retorna o conteudo do campo desejado conforme
parametros informados

@param	cReg	->	Registro que sera lido
		nCampo	->	Campo que deseja retornar o conteudo
		lSepar	->	Separador de campos do registro

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xMagLeReg(cReg,nCampo,lSepar)
Local	nPosCmp	:=	0
Local	nY		:=	0
Local	nX		:=	0
Local	nCont	:=	1
Local	cRet	:=	""
Local	cAlpha	:=	""
Default	lSepar	:=	"|"

For nY := 1 To Len(cReg)

	If (cAlpha := Substr(cReg,nY,1) ) == lSepar
		nCont	+=	1
	Endif
	
	If nCont == nCampo
		nPosCmp	:=	nY + 1
		
		For nX := nPosCmp To Len(cReg)
			If (cAlpha := Substr(cReg,nX,1) ) == lSepar
				Exit
			Endif
			cRet += cAlpha
		Next nX
		Exit
	Endif
Next nY

Return cRet