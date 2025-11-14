#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 18/07/00
#include "kexa095.ch"
#include "VKEY.CH"                                                                 

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kexa095  ³ Autor ³ Marcos Quebralha      ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Importacao dos dados NF Transferencia                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Kelly Christine Lopes - 26/09/2000                         ³±±
±±³          ³ - Alteracao do Layout da Tela;                             ³±±
±±³          ³ - Inclusao dos Botoes (Email) e (Browse), que  identificam ³±±
±±³          ³   qual a forma de Importacao dos Arquivos (Funcao ImpNF  e ³±±
±±³          ³   Funcao VerArq);                                          ³±±
±±³          ³ - Atualizacao do Include KEXA090.CH;                       ³±±
±±³          ³ - Acerto do Cabecalho do Relatorio (Funcao ImpDados).      ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Kelly Christine Lopes - 17/10/2000                         ³±±
±±³          ³ - O Botao "Browse" foi Substituido por "Disquete", padroni-³±±
±±³          ³ zando a Tela com os demais Programas de Importacao disponi-³±±
±±³          ³ veis.                                                      ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Luiz Eduardo Fael     - 25/05/2001                         ³±±
±±³          ³ - Alteração do tratamento de impostos para fora do brasil  ³±±
±±³          ³ tornando o tratamento generico com a utilizacao da funcao  ³±±
±±³          ³ TESIMPINF().                                               ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Luiz Eduardo Fael     - 04/06/2001                         ³±±
±±³          ³ - Alteração do tratamento da funcao de nota fiscal confor- ³±±
±±³          ³ me solicitacao do Machima, usar a funcao MATA103() para o  ³±±
±±³          ³ Brasil e MATA01() para fora do Brasil.                     ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Marcelo Luis Hruschka - 12/06/2001                         ³±±
±±³          ³ - Alteracao da gravacao da filial para o arquivo SCM       ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Marcelo Luis Hruschka - 19/07/2001                         ³±±
±±³          ³ - Inclusao da pergunta do TES de entrada. E se este esti-  ³±±
±±³          ³ ver para atualizar o estoque, SB2; este sera feito.        ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Fabio Fongaro - 28/12/2001                                 ³±±
±±³          ³ - Quando gerar o SCM, atualizar no SB2 alem do B2_QATU,    ³±±
±±³          ³   o campo B2_VATU1,B2_VATU2... pois o saldo total sera     ³±±
±±³          ³   alterado em virtude do acrescimo na quantidade do pro-   ³±±
±±³          ³   duto                                                     ³±±
±±³          ³ - Gravar no SCM os campos:                                 ³±±
±±³          ³   CM_VUnit  => Custo Atual do SB2 (B2_CM1)                 ³±±
±±³          ³   CM_Total  => CM_QUANT * CM_VUNIT                         ³±±
±±³          ³   CM_CUSTO1 => CM_Total                                    ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Ronaldo Ricardo - 22/01/2002                               ³±±
±±³          ³ - Alterado a busca no SCM para incluir o fornecedor+loja   ³±±
±±³          ³   conforme solicitacao do Mexico ( indice 5 do SCM ).      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA095()        // incluido pelo assistente de conversao do AP5 IDE em 18/07/00

Private aArea    := GetAllArea()
Private cA2CGC   := SPACE(14)
Private cArquivo := Space(20)
Private cItem    := ""
Private cForn    := ""
Private cLoja    := ""
Private cArq     := ""
Private cArquivo := ""
Private cEstrut  := ""
Private cCGC     := ""
Private cProd    := ""
Private cMens    := ""
Private cMensagem:= ""
Private cArqprod := ""
Private cChave   := ""
Private cParam   := ""
Private cDiret   := ""
Private cArqEmail:= ""
Private cArqDisq := ""
Private nMoeda   := 1
Private oDlg2,oDlg1,oLoja
Private cTes	 := ""


@ 0,0 TO 200,250 DIALOG oDlg1 TITLE STR001      // Importacao Arquivo NFS
@ 005,010 Say OemToAnsi(STR028)		// Rotina de Importacao de Arquivo
@ 015,010 Say OemToAnsi(IIF(cPaisLoc=="SAL",STR062,STR029))		// Texto contendo  uma Nota Fiscal
@ 025,010 Say OemToAnsi(STR030)		// de Saida de Transf. Kodak.
@ 045,010 Say STR002  SIZE 302,10 	// Deseja importar os dados?
@ 080,023 BUTTON  OemToAnsi(STR031) Size 25,15 Action ImpNf(1,.F.,"") // Por Email
@ 080,057 BUTTON  OemToAnsi(STR041) Size 25,15 Action ImpNf(2,.F.,"") // Por Browse
@ 080,085 BMPBUTTON TYPE 2 ACTION (Close(ODLG1))
ACTIVATE DIALOG oDlg1 CENTERED


GetAllArea(aArea)

Return
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ImpNf    ³ Autor ³ Kelly Christine Lopes ³ Data ³ 27/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica qual tipo de Importacao ira ser Realizada.        ³±±
±±³          ³ Se for "Por Email", o arquivo sera buscado na Pasta "RECE- ³±±
±±³          ³ BER", se for "Por Browse", o usuario deve indicar o  Local ³±±
±±³          ³ do Arquivo.                                                ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Kelly Christine Lopes - 17/10/2000                         ³±±
±±³          ³ - O Botao "Browse" foi Substituido por "Disquete", padroni-³±±
±±³          ³ zando a Tela com os demais Programas de Importacao disponi-³±±
±±³          ³ veis.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ImpNf(cParam,_lJob2,_cArq)

Local cKDir556  := KAjustaDir(SuperGetMv("MV_KDIR556")) //Conteudo do parametro

Private _lJob := _lJob2

If _lJob
	cArquivo := LEFT(_cArq,Len(_cArq)-4)
	VerArq(cParam)
Else
	If cParam == 1 // Por Email
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se estiver o parametro MV_KDIR556 nao efetua importa³
		//³cao de arquivos por email                           ³
		//³                                                    ³
		//³02/12/2005 - Fabio Fongaro                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cKDir556)
			//MV_KDIR556: Buscando arquivos do diretorio 
			ConOut(STR065+cKDir556)
			K556Dir()
		EndIf

		aDirect := Directory("\*.","D")
		If ASCAN(aDirect,{|x| ALLTRIM(x[1]) == OemToAnsi(STR033)}) == 0 // "RECEBER"
			MsgInfo(OemToAnsi(STR034))
			// A Pasta \AP5\RECEBER nao foi encontrada. Nao e possivel efetuar a Importacao via Email. Verifique.
			Return
		Else
			If cPaisloc <> "BRA"	//Chile - Mexico - Venezuela
				cArquivo     := SPACE(20)
				cFornece     := SPACE(6)
				cLoja        := SPACE(2)
				cTes 		 := SPACE(3)
				@ 0,0 TO 150,340 DIALOG oDlg2 TITLE STR035      // Arquivo a ser Importado
				@ 015,010 Say OemToAnsi(STR036) // Nome do Arquivo:
				@ 015,100 Say OemToAnsi(STR050) // Tes
				@ 035,010 Say OemToAnsi(STR049) // "Fornecedor    :"
				@ 035,100 Say OemToAnsi(STR047) // "Loja :"
				@ 015,060 Get cArquivo
				@ 015,130 Get cTes         Picture "@!" F3 "SF4" Valid ExistCpo("SF4") .and. cTes < "500"
				@ 035,060 Get cFornece     Picture "@!" F3 "SA2" Valid VerFornec(cFornece)
				@ 035,130 Get cLoja        Picture "@!"          Valid VerFornec(cFornece+cLoja) object oLoja
				@ 055,055 BMPBUTTON TYPE 1 ACTION VerArq(cParam)
				@ 055,085 BMPBUTTON TYPE 2 ACTION Close(ODLG2)
			Else
				cArquivo := SPACE(20)
				@ 0,0 TO 100,240 DIALOG oDlg2 TITLE STR035      // Arquivo a ser Importado
				@ 015,010 Say OemToAnsi(STR036)	// Nome do Arquivo:
				@ 015,060 Get cArquivo
				@ 035,055 BMPBUTTON TYPE 1 ACTION VerArq(cParam)
				@ 035,085 BMPBUTTON TYPE 2 ACTION Close(ODLG2)
			EndIf
			ACTIVATE DIALOG oDlg2 CENTERED
			Return
		Endif
	Else // Por Disquete
		MsgInfo(OemToAnsi(STR039),OemToAnsi(STR000))		// "Insira o Disquete no Drive A: "
		If DiskSpace(1) <= 0
			MsgInfo(OemToAnsi(STR042),OemToAnsi(STR000)) 	// "Nao ha disquete no Drive A:. Verifique")
			Return
		Endif
		If cPaisloc <> "BRA"		//Chile - Mexico - Venezuela
			cArquivo     := SPACE(20)
			cFornece     := SPACE(6)
			cLoja        := SPACE(2)
			cTes 		 := SPACE(3)
			@ 0,0 TO 150,340 DIALOG oDlg2 TITLE STR035      // Arquivo a ser Importado
			@ 015,010 Say OemToAnsi(STR036) // Nome do Arquivo:
			@ 015,100 Say OemToAnsi(STR050) // Tes
			@ 035,010 Say OemToAnsi(STR049) // "Fornecedor    :"
			@ 035,100 Say OemToAnsi(STR047) // "Loja :"
			@ 015,060 Get cArquivo
			@ 015,130 Get cTes         Picture "@!" F3 "SF4" Valid ExistCpo("SF4") .and. cTes < "500"
			@ 035,060 Get cFornece     Picture "@!" F3 "SA2" Valid VerFornec(cFornece)
			@ 035,130 Get cLoja        Picture "@!"          Valid VerFornec(cFornece+cLoja) object oLoja
			@ 055,055 BMPBUTTON TYPE 1 ACTION VerArq(cParam)
			@ 055,085 BMPBUTTON TYPE 2 ACTION Close(ODLG2)
		Else
			cArquivo := SPACE(20)
			@ 0,0 TO 100,240 DIALOG oDlg2 TITLE STR035      // Arquivo a ser Importado
			@ 015,010 Say OemToAnsi(STR036) // Nome do Arquivo:
			@ 015,060 Get cArquivo
			@ 035,055 BMPBUTTON TYPE 1 ACTION VerArq(cParam)
			@ 035,085 BMPBUTTON TYPE 2 ACTION Close(ODLG2)
		EndIf
		ACTIVATE DIALOG oDlg2 CENTERED
		Return
		
	Endif
Endif

Return


/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VerFornec³ Autor ³ Luiz Edurdo Fael      ³ Data ³ 20/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a Existencia do Fornecedor por codigo e loja.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1- Codigo do Fornecedor 2 - Loja                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerFornec(cFornece)

dbSelectArea("SA2")
dbSetorder(1)
dbSeek(xFilial("SA2")+cFornece)

If !found()
	MsgInfo(STR053)  //"Fornecedor nao cadastrado"
	Return(.F.)
Else
	cLoja  :=SA2->A2_LOJA
	cA2CGC :=SA2->A2_CGC
	oLoja  :Refresh()
Endif

Return(.T.)


/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VerArq   ³ Autor ³ Kelly Christine Lopes ³ Data ³ 27/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a Existencia do Arquivo a Importar via Email.     ³±±
±±³          ³ Parametros: 1 - Por Email                                  ³±±
±±³          ³             2 - Por Disquete                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerArq(cParam)

Local lRet := .F.

If !_lJob
	If	cParam 	== 1
		cDiret   := OemToAnsi(STR037) // "\RECEBER\"
		If !File(cDiret+ALLTRIM(cArquivo)+".TXT")
			MsgInfo(OemToAnsi(STR038))
			// Arquivo Nao Encontrado. Informe somente o Nome do Arquivo, a Extensao .TXT. e' atribuida automaticamente.
			Return(.F.)
		Endif
	Else
		cDiret	:= "A:\"
		If !File(cDiret+ALLTRIM(cArquivo)+".TXT")
			MsgInfo(OemToAnsi(STR040))
			// Arquivo Nao Encontrado. Informe somente o Nome do Arquivo, a Extensao .TXT. e' atribuida automaticamente.
			Return(.F.)
		Endif
	Endif
Else
	cDiret   := OemToAnsi(STR037) // "\RECEBER\"
Endif

//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera arquivo temporario para pegar os dados do arquivo Texto     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cEstrut := {}

AADD(cEstrut,{"FILIAL"  ,"C",002,0})
AADD(cEstrut,{"DOC"     ,"C",TamSX3("F1_DOC")[1],0})
AADD(cEstrut,{"SERIE"   ,"C",003,0})
AADD(cEstrut,{"PROD"    ,"C",015,0})
AADD(cEstrut,{"UM"      ,"C",002,0})
AADD(cEstrut,{"QUANT"   ,"N",012,2})
if cPaisLoc != "BRA"
	AADD(cEstrut,{"PRCVEN"  ,"N",017,2})
	AADD(cEstrut,{"TOTAL"   ,"N",017,2})
Else
	AADD(cEstrut,{"PRCVEN"  ,"N",012,2})
	AADD(cEstrut,{"TOTAL","N",012,2})
Endif
If cPaisLoc == "BRA"
	AADD(cEstrut,{"PICM"    ,"N",005,2})
	AADD(cEstrut,{"VALICM"  ,"N",014,2})
Else
	AADD(cEstrut,{"IMPS"  ,"N",014,2})
Endif
AADD(cEstrut,{"DESC"    ,"N",014,2})
AADD(cEstrut,{"LOCAL"   ,"C",002,0})
AADD(cEstrut,{"CGC"     ,"C",014,0})
If cPaisLoc != "BRA"
	AADD(cEstrut,{"MOEDA"  ,"N",002,0})
	AADD(cEstrut,{"TIPO"  ,"C",TamSX3("F1_TIPODOC")[1],0})
    If SF1->(FieldPos("F1_FILORIG")) > 0
		AADD(cEstrut,{"FILOR"  ,"C",TamSX3("F1_FILORIG")[1],0})
	EndIf	
EndIf

cArqProd := CriaTrab(cEstrut,.t.)
dbUseArea(.t.,,cArqProd,"PROD",.T.)

lRet := ValidImp(cParam)
If lRet
	If !_lJob
		Processa({|| MIGRACAO()},STR004,OemToAnsi(STR005),.F.)// "Importacao de Dados",Aguarde
		If MsgYesNo(OemToAnsi(STR010))  //"Deseja Imprimir os Dados Importados ?"
			ImpDados(.T.,"")             // .T. Indica que os arquivos forma importados
		EndIf
	Else
		ConOut(STR054 + cArquivo)	//"--> Iniciando a importacao do arquivo: "
		MIGRACAO()
	Endif
Endif


DbselectArea("PROD")
PROD->(dbCloseArea())
FErase(CARQPROD+".DBF")

DbSelectArea("SF4")

If lRet		//Se importou move o arquivo para a pasta RECEBIDOS
	KMoveArq("\RECEBER\"+Alltrim(cArquivo)+".TXT","\RECEBIDOS\")
Else		//Se Nao importou move o arquivo para a pasta NAORECEB
	KMoveArq("\RECEBER\"+Alltrim(cArquivo)+".TXT","\NAORECEB\")
EndIf

Return(.T.)


/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ValidImp ³ Autor ³ Marcos Quebralha      ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria Arquivo para Importacao dos dados NF Transferencia    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidImp(cParam)

Local cTitleCGC  := AllTrim(RetTitle("A2_CGC"))
Local lFoundNF   := .F.

dbSelectArea("PROD")
dbGotop()

If cParam == 1 // Por Email
	cArqEmail := cDiret+ALLTRIM(cArquivo)+".TXT"
	Append From &cArqEmail DELIMITED
Else // Por Disquete
	cArqDisq	 := cDiret+ALLTRIM(cArquivo)+".TXT"
	Append From &cArqDisq DELIMITED
Endif

PROD->(dbGotop())

While !PROD->(Eof())  // valida cada item da NF a ser importada
	cProd := PROD->PROD 	
	
	If Empty(cProd)  // no append vai um registro em branco e foi necessaria essa validacao para ignora-lo
	   PROD->(DbSkip())
	   Loop
	Endif
	
	If _lJob  // rodando via job
		dbSelectarea("SB1")
		dbSetorder(1)
		If !dbSeek(xFilial("SB1")+cProd)
			ConOut(STR055 + AllTrim(cProd) + STR056)	//"--> ERRO: Produto " ### " nao existe!"
			Return(.F.)
		Endif
		// Valida fornecedor
		cCGC:= PROD->CGC
		Dbselectarea("SA2")
		Dbsetorder(3)
		If !Dbseek(xFilial("SA2")+cCGC)
			ConOut(STR057 + cCGC + STR058)	//"--> ERRO: Fornecedor " ### " nao existe!"
			GrvLog(STR020,cParam)
			Return(.F.)
		Endif
		cForn := SA2->A2_COD
		cLoja := SA2->A2_LOJA
		// Verifica se ja existe a nota no arquivo
		cChave := xFilial("SD1")+PROD->DOC+PROD->SERIE+cForn+cLoja
		dbSelectarea("SD1")
		dbSetorder(1)
		dbSeek(cChave)
		If cPaisLoc != "BRA"
			While !Eof() .And. xFilial("SD1") == SD1->D1_FILIAL .And. SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == ;
				PROD->DOC+PROD->SERIE+cForn+cLoja .And. !lFoundNF
			    If SD1->D1_TIPODOC != "60"
					DbSkip()
					Loop
				EndIf
				lFoundNF  := .T.
			End
		EndIf
		If IIf(cPaisLoc == "BRA",Found(),lFoundNF)
			ConOut(IIF(cPaisLoc=="SAL",STR063,STR059) + cChave + STR060)	//"--> ERRO: Nota fiscal " ### " ja existe!"
			GrvLog(IIF(cPaisLoc=="SAL",STR061,STR021),cParam) //"Nota Fiscal ja existe"
			Return(.F.)
		EndIf
	Else  // rodando via menu
		// Verifica se existe o produto e abre o cadastro
		Dbselectarea("SB1")
		Dbsetorder(1)
		Dbseek(XFILIAL("SB1")+cProd)
		IF !Found()
			MsgAlert(STR043+cProd,STR000)   // "Nao existe o produto "
			Loja110()
		Endif
		// Verifica se existe o produto apos a inclusao
		dbSelectarea("SB1")
		dbSetorder(1)
		dbSeek(XFILIAL("SB1")+cProd)
		IF !Found()
			MsgAlert(STR043+cProd,STR000)   // "Nao existe o produto "
			GrvLog(STR043,cParam)  //"Nao existe o produto "
			Return(.F.)
		Endif
		If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
			/*	cCGC:= StrTran(PROD->CGC,"-","")
			If cA2CGC<>cCGC  //Mexico
			MsgInfo(cTitleCGC+STR048)		//"CGC do Fornecedor Errado"ø
			GrvLog(cTitleCGC+STR048,cParam) // "CGC do Fornecedor Errado"
			Return(.f.)
			EndIf
			*/
			//Verifica se existe o TES apos a inclusao
			dbSelectarea("SF4")
			dbSetorder(1)
			dbSeek(xFilial("SF4")+cTes)
			If !Found()
				MsgAlert(STR052+cTes,STR000)   //"Nao existe o TES "
				GrvLog(STR052,cParam)  //"Nao existe o TES "
				Return(.F.)
			Endif
		Else
			cCGC:= PROD->CGC
			// Verifica se existe o fornecedor e abre o cadastro
			Dbselectarea("SA2")
			Dbsetorder(3)
			Dbseek(XFILIAL("SA2")+cCGC)
			IF !Found()
				MsgAlert(STR008+cCGC,STR000)   // Fornecedor nao existe
				Mata020()
			Endif
			// Verifica se existe o fornecedor apos a inclusao
			dbSelectarea("SA2")
			dbSetorder(3)
			dbSeek(XFILIAL("SA2")+cCGC)
			IF !Found()
				MsgAlert(STR009+cCGC,STR000)  //Fornecedor nao existe
				GrvLog(STR020,cParam)  //"Fornecedor nao existe"
				Return(.F.)
			Endif
		EndIf
		cForn:= SA2->A2_COD
		cLoja:= SA2->A2_LOJA
		// Verifica se ja existe a nota no arquivo
		cChave := xFilial("SD1")+PROD->DOC+PROD->SERIE+cForn+cLoja
		dbSelectarea("SD1")
		dbSetorder(1)
		dbSeek(cChave)
		If cPaisLoc != "BRA"
			While !Eof() .And. xFilial("SD1") == SD1->D1_FILIAL .And. SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == ;
				PROD->DOC+PROD->SERIE+cForn+cLoja .And. !lFoundNF
				
			    If SD1->D1_TIPODOC != "60"
					DbSkip()
					Loop
				EndIf
				
				lFoundNF  := .T.
			End
		EndIf
		If IIf(cPaisLoc == "BRA",Found(),lFoundNF)
		    MsgAlert(IIF(cPaisLoc<>"BRA",STR061,STR003)+ALLTRIM(D1_DOC) +" "+D1_SERIE,STR000) //Nota Fiscal ja existe:  "
		    GrvLog(IIF(cPaisLoc<>"BRA",STR061,STR021),cParam) //"Nota Fiscal ja existe"
			Return(.F.)
		EndIf
	Endif
	
	PROD->(DbSkip())
End

Return(.T.)




/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Migracao ³ Autor ³ Marcos Quebralha      ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Importacao dos dados NF Transferencia                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION MIGRACAO()

Local aCusto  := {}            

dbSelectArea("PROD")
dbGotop()

ProcRegua(LastRec())
dbGoTop()

dbSelectarea("PROD")
dbGotop()
dbSelectarea("SF1")
RecLock("SF1",.T.)
SF1->F1_FILIAL  := xFilial("SF1")
SF1->F1_DOC     := PROD->DOC
SF1->F1_SERIE   := PROD->SERIE
SF1->F1_FORNECE := IIF(!_lJob,cForn,SA2->A2_COD)
SF1->F1_LOJA    := IIF(!_lJob,cloja,SA2->A2_LOJA)
SF1->F1_TIPO    := "N"
SF1->F1_FORMUL  := "N"
SF1->F1_EMISSAO := dDatabase
SF1->F1_DTDIGIT := dDatabase
SF1->F1_ESPECIE := "NF"
If cPaisLoc != "BRA"                                            
	SF1->F1_ESPECIE := "RCN"   
	SF1->F1_TIPODOC := "60"
	SF1->F1_MOEDA   := Max(PROD->MOEDA,1)
	If SF1->(FieldPos("F1_FILORIG")) > 0
		SF1->F1_FILORIG   := PROD->FILOR
	EndIf
EndIf
MsUnlock()

dbSelectarea("PROD")
dbGotop()
cItem:=1
While !EOF()
	dbSelectarea("SD1")
	RecLock("SD1",.T.)
	SD1->D1_FILIAL := xFilial("SD1")
	SD1->D1_DOC    := PROD->DOC
	SD1->D1_SERIE  := PROD->SERIE
	SD1->D1_COD    := PROD->PROD
	SD1->D1_QUANT  := PROD->QUANT
	SD1->D1_UM     := PROD->UM
	SD1->D1_VUNIT  := PROD->PRCVEN
	SD1->D1_TOTAL  := PROD->TOTAL
	SD1->D1_GRUPO  := SB1->B1_GRUPO
	SD1->D1_TP	   := SB1->B1_TIPO
	SD1->D1_FORNECE:= IIF(!_lJob,cForn,SA2->A2_COD)
	SD1->D1_LOJA   := IIF(!_lJob,cloja,SA2->A2_LOJA)
	SD1->D1_LOCAL  := PROD->LOCAL
	SD1->D1_ITEM   := STRZERO(cItem,4)
	SD1->D1_DESC   := PROD->DESC
	SD1->D1_TIPO   := "N"
	SD1->D1_EMISSAO:= dDatabase
	SD1->D1_DTDIGIT:= dDatabase
	SD1->D1_NUMSEQ := ProxNum()
	SD1->D1_FORMUL := "N"
	If cPaisLoc == "BRA"
		SD1->D1_VALICM := PROD->VALICM
		SD1->D1_PICM   := PROD->PICM
	Else
		SD1->D1_TES     := cTes
		SD1->D1_CF      := SF4->F4_CF
		SD1->D1_ESPECIE := "RCN"		    //Remito
		SD1->D1_TIPODOC := "60"
		SD1->D1_QTDACLA := SD1->D1_QUANT
		SD1->D1_CUSTO   := xMoeda(SD1->D1_TOTAL,SF1->F1_MOEDA,1,dDatabase)
		SD1->D1_CUSTO2  := xMoeda(SD1->D1_TOTAL,SF1->F1_MOEDA,2,dDatabase)
		SD1->D1_CUSTO3  := xMoeda(SD1->D1_TOTAL,SF1->F1_MOEDA,3,dDatabase)
		SD1->D1_CUSTO4  := xMoeda(SD1->D1_TOTAL,SF1->F1_MOEDA,4,dDatabase)
		SD1->D1_CUSTO5  := xMoeda(SD1->D1_TOTAL,SF1->F1_MOEDA,5,dDatabase)
	EndIf
	MsUnlock()
	If cPaisLoc != "BRA"
		B2AtuComD1(1)
	EndIf
	cItem++
	IncProc()
	dbSelectarea("PROD")
	dbSkip()
End


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³USAR LocxNF() PARA FORA DO BRASIL E MATA103() BRASIL ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !_lJob
	If cPaisLoc == "BRA"
		MATA103()
	Else
		LocxNf(60)	  //Remito de Compras
	EndIf
Endif

Return(.t.)

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpDados  º Autor ³ Ronaldo Ricardo    º Data ³  18/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Este programa imprime os dados importados                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpDados(lImpDados,cMens)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local   cString     := "SF1"
Local   aOrd        := {}
Local   cDesc1      := OemToAnsi(STR011)  //"Este programa tem como objetivo imprimir relatorio   "
Local   cDesc2      := OemToAnsi(STR012)  //"de acordo com os dados importados.					     "
Local   cDesc3      := OemToAnsi(STR013)  //""
Local   cPict       := ""
Local   titulo      := OemToAnsi(STR014)  //"Relatorio dos Dados Importados"
Local   nLin        := 80
Local   Cabec1      := ""
Local   Cabec2      := ""
Local   imprime     := .T.
Private CbTxt       := ""
Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 132
Private tamanho     := "G"
Private nomeprog    := "KR095" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { STR015, 1, STR016, 2, 2, 1, "", 1}  //"Zebrado", 1, "Administracao", 2, 2, 1, "", 1
Private nLastKey    := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 1
Private wnrel       := "KR095" // Coloque aqui o nome do arquivo usado para impressao em disco
//DbSelectArea("PROD")
//DbGoTop()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)
//                   1         2         3         4         5         6         7         8         9        10        11        12        13
//         01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//         FILIAL   NF          SERIE     PRODUTO      UN.      QUANT        PRECO         TOTAL   %ICM     VALOR ICM      DESCONTO   LOCAL      CGC
//           XX   XXXXXXXXX  XXX  XXXXXXXXXXXXXXX  XX  9.999.999,99 9.999.999,99 9.999.999,99 99,99 999.999.999,99 999.999.999,99  XX   XXXXXXXXXXXXXX

If      cPaisLoc == "BRA"
	Cabec1 := STR017  //"FILIAL   NF             SERIE     PRODUTO      UN.      QUANT        PRECO         TOTAL   %ICM     VALOR ICM      DESCONTO   LOCAL      CGC"
ElseIf  cPaisLoc $ "CHI|SAL"
	Cabec1 := STR044 //" FIL  NF           SER  PRODUTO          UN        QUANT         PRECO            TOTAL         VLR IMPOSTO    DESCONTO   LOCAL  RUT             MOEDA     "
ElseIf  cPaisLoc == "MEX"
	Cabec1 := STR045 //" FIL  NF           SER  PRODUTO          UN        QUANT         PRECO            TOTAL         VLR IMPOSTO    DESCONTO   LOCAL  RFC             MOEDA     "
ElseIf  cPaisLoc $ "VEN|GUA"
	Cabec1 := STR046 //" FIL  NF           SER  PRODUTO          UN        QUANT         PRECO            TOTAL         VLR IMPOSTO    DESCONTO   LOCAL  RIF             MOEDA     "
ElseIf  cPaisLoc $ "NIC"
	Cabec1 := STR064 //" FIL  NF           SER  PRODUTO          UN        QUANT         PRECO            TOTAL         VLR IMPOSTO    DESCONTO   LOCAL  RIF             MOEDA     "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin,lImpDados,cMens) },Titulo)

Return
/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP5 IDE            º Data ³  18/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,lImpDados,cMens)
Local nOrdem
Local nTotReg := 0
Local nMoeda := 1


dbSelectArea("PROD")
DbGoTop()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(PROD->(RecCount()))

While !PROD->(EOF()) 
	If Empty(PROD->PROD)  // no append vai um registro em branco e foi necessaria essa validacao para ignora-lo
	   PROD->(DbSkip())
	   Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		@nLin,00 PSAY OemToAnsi(STR018)   //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
	
	//           1         2         3         4         5         6         7         8         9        10        11        12        13
	// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//" FIL   NF      SER  PRODUTO          UN        QUANT        PRECO        TOTAL   %ICM     VALOR ICM       DESCONTO  LOCAL    CGC"
	//   XX  XXXXXX   XXX  XXXXXXXXXXXXXXX  XX  9.999.999,99 9.999.999,99 9.999.999,99 99,99 999.999.999,99 999.999.999,99  XX   XXXXXXXXXXXXXX
	
	If cPaisLoc == "BRA"
		
		@ nLin,002 PSAY PROD->FILIAL
		@ nLin,006 PSAY PROD->DOC
		@ nLin,015 PSAY PROD->SERIE
		@ nLin,020 PSAY PROD->PROD
		@ nLin,037 PSAY PROD->UM
		@ nLin,041 PSAY PROD->QUANT   Picture "@E 9,999,999.99"
		@ nLin,054 PSAY PROD->PRCVEN  Picture "@E 9,999,999.99"
		@ nLin,067 PSAY PROD->TOTAL   Picture "@E 9,999,999.99"
		
		@ nLin,080 PSAY PROD->PICM    Picture "@E 99.99%"
		@ nLin,086 PSAY PROD->VALICM  Picture "@E 999,999,999.99"
		@ nLin,101 PSAY PROD->DESC    Picture "@E 999,999,999.99"
		@ nLin,117 PSAY PROD->LOCAL
		@ nLin,122 PSAY PROD->CGC
	Else
		
		@ nLin,002 PSAY PROD->FILIAL
		@ nLin,006 PSAY PROD->DOC
		@ nLin,019 PSAY PROD->SERIE
		@ nLin,024 PSAY PROD->PROD
		@ nLin,041 PSAY PROD->UM
		@ nLin,045 PSAY PROD->QUANT   Picture PesqPict("SD1","D1_QUANT")
		@ nLin,055 PSAY PROD->PRCVEN  Picture PesqPict("SD1","D1_VUNIT")
		@ nLin,072 PSAY PROD->TOTAL   Picture PesqPict("SD1","D1_TOTAL")
		@ nLin,088 PSAY PROD->IMPS    Picture PesqPict("SD1","D1_VALIMP1")		  //Impostos variaveis
		@ nLin,113 PSAY PROD->DESC    Picture PesqPict("SD1","D1_DESC")
		@ nLin,122 PSAY PROD->LOCAL
		@ nLin,128 PSAY PROD->CGC
		@ nLin,144 PSAY GetMv("MV_MOEDA"+Str(PROD->MOEDA,1)) 
		If cPaisLoc <>"BRA"
	    	@ nLin,160 PSAY GetDescRem()
	    EndIf	
	Endif
	
	nTotReg := nTotReg + 1
	nLin := nLin + 1 // Avanca a linha de impressao
	
	dbSkip() // Avanca o ponteiro do registro no arquivo
	
	IncRegua()
EndDo

If nTotReg > 0
	nLin := nLin + 1
	If lImpDados
		@ nLin , 000 PSAY OemToAnsi(STR019) //"Total de Registros Importados "
		@ nLin , 037 PSAY nTotReg
	Else
		@ nLin , 000 PSAY OemToAnsi(STR022) //"***** Registros nao Importados *****"
		nLin := nLin + 1
		@ nLin , 000 PSAY OemToAnsi(STR023)  //"Motivo : "
		@ nLin , 015 PSAY cMens
	EndIf
	nLin := nLin + 2
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return




/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ GrvLog   º Autor ³ AP5 IDE            º Data ³  18/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GrvLog(cMensagem,cParam)

//Local   cMensagem
Private xFim,nHdl,cLin

cArq := (cDiret+ALLTRIM(cArquivo)+".LOG")

nHdl:=fCreate(cArq)
xFim:=CHR(13)+CHR(10)       // Caracter(es) para final de linha
If nHdl==-1
	MsgAlert(STR024,STR000) //"O arquivo nao pode ser executado!","ATENCAO!"
	Return
Endif

dbSelectArea("PROD")
dbGotop()
While !Prod->(Eof())
	
	cLin:='"'+FILIAL+'","'
	cLin:= cLin + DOC     +'","'
	cLin:= cLin + SERIE   +'","'
	cLin:= cLin + PROD     +'","'
	cLin:= cLin + UM      +'",'
	cLin:= cLin + Strzero(QUANT,12,2)   +","
	If cPaisLoc == "BRA"
		cLin:= cLin + Strzero(PRCVEN,12,2)  +","
		cLin:= cLin + Strzero(TOTAL,12,2)   +","
		cLin:= cLin + Strzero(PICM,5,2)     +","
		cLin:= cLin + Strzero(VALICM,14,2)  +","
	Else
		cLin +=  Strzero(PRCVEN,17,2)   +","
		cLin +=  Strzero(TOTAL,17,2)    +","
	Endif
	cLin:= cLin + Strzero(DESC,14,2)    +","
	cLin:= cLin +'"' + LOCAL + '","'
	cLin:= cLin + CGC + '",'
	cLin:= cLin +'"' + cMensagem + '"' + xFim
	
	If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
		If !MsgAlert(STR025+cArq,STR000)
			//"Ocorreu um erro na gravacao do arquivo de LOG : ","Atencao"
			Exit
		Endif
	Endif
	PROD->(DbSkip())
	
End
If !_lJob
	MsgAlert(OemToAnsi(STR026)+Right(cArq,10),OemToAnsi(STR000))
	//"Foi gerado o arquivo : ", "Atencao!"
	FClose(nHdl)
	
	If MsgYesNo(OemToAnsi(STR027))  //"Deseja Imprimir o Arquivo de LOG ?"
		ImpDados(.F.,cMensagem)      // .F. Indica que os arquivos nao foram importados.
	EndIf
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuComCM  ³ Autor ³ Fabio Fongaro         ³ Data ³ 02/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o saldo atual do SB2 (VATU) baseado no SCM        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AtuComCM()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para recalcular o custo na rotina KEXA095                  ³±±
±±³          ³ Obs: Baseada na rotina B2AtuComD1 do padrao                ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuComCM

LOCAL nV,nX,aVAtu[5],aCM[5]
LOCAL cHelp:=""
LOCAL cValue:=""
LOCAL nDec:=Set(3,8)
LOCAL lSeekSB1:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel usada para identificar se usuario permite que o ³
//³ estoque fique negativo. Se permitir, a variavel vale .T. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL lEstNeg:=IF(GETMV("MV_ESTNEG")=="S",.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no produto a ser atualizado                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1")
dbSetOrder(1)
lSeekSB1:=dbSeek(xFilial("SB1")+SCM->CM_PRODUTO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no local a ser atualizado                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB2")
If !MsSeek(xFilial("SB2")+SCM->CM_PRODUTO+SCM->CM_LOCAL, .F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao existir , ele cria                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CriaSB2(SCM->CM_PRODUTO,SCM->CM_LOCAL)
Else
	RecLock("SB2",.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o custo do campo e soma o custo da entrada       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aVAtu[01] := B2_VATU1 + SCM->CM_CUSTO1
aVAtu[02] := B2_VATU2 + SCM->CM_CUSTO2
aVAtu[03] := B2_VATU3 + SCM->CM_CUSTO3
aVAtu[04] := B2_VATU4 + SCM->CM_CUSTO4
aVAtu[05] := B2_VATU5 + SCM->CM_CUSTO5

If (B2_QATU+SCM->CM_QUANT) < 0
	If !lEstNeg
		cValue:=Transform((B2_QATU+SCM->CM_QUANT),PesqPictQt("B2_QATU",14))
		cHelp:=SPACE(1)+AllTrim(B2_COD)+"/"+B2_LOCAL + OemToAnsi(STR051) + ALLTRIM(cValue)+")."	//", Saldo: " ou ", Balance: "
		Help ( " ", 1, "MVESTNEG",,cHelp,3,1)
	EndIf
EndIf

Replace	B2_QATU    With B2_QATU + SCM->CM_QUANT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava campo referente a 2a. Unidade de Medida          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SB2",.F.)
If Empty(SB1->B1_CONV) .And. !Empty(SCM->CM_QTSEGUM)
	Replace	B2_QTSEGUM With B2_QTSEGUM + SCM->CM_QTSEGUM
ElseIf !Empty(SB1->B1_CONV)
	Replace  B2_QTSEGUM With B2_QTSEGUM + ConvUm(SB1->B1_COD,SCM->CM_QUANT,SCM->CM_QTSEGUM,2)
EndIf
Replace	B2_VATU1   With aVAtu[01] ,B2_VATU2  With aVAtu[02],;
B2_VATU3   With aVAtu[03] ,B2_VATU4  With aVAtu[04],;
B2_VATU5   With aVAtu[05]

aCM[01] := B2_CM1
aCM[02] := B2_CM2
aCM[03] := B2_CM3
aCM[04] := B2_CM4
aCM[05] := B2_CM5

For nX := 1 to 5
	If B2_QATU > 0 .And. aVAtu[nX] > 0
		aCM[nX] := aVAtu[nX]/B2_QATU
	EndIf
Next nX

Replace	B2_CM1 With aCM[01],B2_CM2 With aCM[02],;
B2_CM3 With aCM[03],B2_CM4 With aCM[04],;
B2_CM5 With aCM[05]

MsUnlock()

Set(3,nDec)

Return