#include "rwmake.ch"
#include "kexa090.ch"

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kexa090  ³ Autor ³ Marcos Quebralha      ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exportacao dos dados NF Transferencia                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Kelly Christine Lopes - 26/09/2000                         ³±±
±±³          ³ - Alteracao do Layout da Tela;                             ³±±
±±³          ³ - Inclusao dos Botoes (Email) e (Browse), que  identificam ³±±
±±³          ³   qual a forma de gravacao dos Arquivos de Exportacao (Fun-³±±
±±³          ³   cao ExpNF);                                              ³±±
±±³          ³ - Inclusao do Include KEXA090.CH e elaboracao do Mesmo;    ³±±
±±³          ³ - Acerto do Cabecalho do Relatorio (Funcao ImpDados);      ³±±
±±³          ³ - Elaboracao do Ponto de Entrada "NotaTXT". O  KEXA090  tb ³±±
±±³          ³   e' acionado no termino da Inclusao de uma Nota de  Saida ³±±
±±³          ³   de Materiais, trazendo automaticamente o Numero da  Nota ³±±
±±³          ³   Fiscal para Exportacao.                                  ³±±
±±³Alteracao ³ Kelly Christine Lopes - 17/10/2000                         ³±±
±±³          ³ - O Botao "Browse" foi Substituido pelo Botao  "Disquete", ³±±
±±³          ³   padronizando assim todas as Rotinas  de  Transferencias. ³±±
±±³          ³   Incluido Tratamento Especifico para Gravacao em Disquete.³±±
±±³Alteracao ³ Luiz Eduardo Fael - 25/05/2001                             ³±±
±±³          ³ - Unificacao e Alteracao do tratamento de impostos para    ³±±
±±³          ³   localizacoes fora do Brasil com a inclusao da funcao de  ³±±
±±³          ³   impostos TesImpInf()                                     ³±±
±±³Alteracao ³ Marcelo L. Hruschka - 08/10/2003                           ³±±
±±³          ³ - Envia arquivo .TXT por e-mail, de acordo com o cadastro  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA090(cPar1,cPar2,cProg,cPar3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPrvt("cnum,cTipo,cArq,nHdl,cFiltro,cTrabsd2,dIndexsd2")
SetPrvt("clin,cText,lImp,nOp,cParam,aDirect,cDiret,cArqEmail,cArqDisq,cSer")
SetPrvt("aImposTos")
Private aTipo	:= {}               
Private oCBX 
Private cFilOrig:= cFilAnt
Private nTipo	:= 1
aDirect 	:= {}
aImposTos   := {}
cNum		:= CriaVar("F2_DOC")		//SPACE(6)
cSer 		:= CriaVar("F2_SERIE")	//SPACE(3)
cTipo :=""
If	cProg == "NOTATXT"  // Acionado pelo Ponto de Entrada Notatxt
	cNum  := cPar1 		// Numero da Nota
	cSer  := cPar2		// Serie da Nota Fiscal
   	If ValType("cPar3")==NIL
		nTipo := cPar3
	EndIf	
Endif

AADD(aTipo,OemToAnsi(STR066))
AADD(aTipo,"2 - " + GetDescRem())

If !GetNewPar("MV_LJ920ON",.F.) .Or. cProg # "NOTATXT"
	//DEFINE MSDIALOG oDlg1 TITLE STR001  FROM  @ 0,0 TO 200,250 OF oBrowse  PIXEL   // Geracao Arquivo de Exportacao NFS	
	@ 0,0 TO 200,250 DIALOG oDlg1 TITLE STR001     // Geracao Arquivo de Exportacao NFS
	@ 005,010 Say OemToAnsi(STR026)	// Rotina de Geracao de Arquivo
	@ 015,010 Say OemToAnsi(IIF(cPaisLoc<>"BRA",STR059,STR027))	// Texto contendo uma Nota Fiscal
	@ 025,010 Say OemToAnsi(STR028)	// de Saida para Transf. Kodak
	@ 040,010 Say OemToAnsi(STR014) // Numero da Nota:
	@ 040,062 Get cNum SIZE 50,20
	@ 051,010 Say OemToAnsi(IIF(cPaisLoc<>"BRA",STR060,STR032)) //"Serie da Nota:"
	@ 051,062 Get cSer SIZE 30,20
	If cPaisLoc <> "BRA"
		@ 062,010 Say OemToAnsi(STR067)
   		@ 062,062 COMBOBOX cTipo  ITEMS aTipo   SIZE  50,20 // OF oDlg1 PIXEL When .F.
	EndIf
	@ 080,023 BUTTON  OemToAnsi(STR009) Size 25,15 Action ExpNF(1) // Por Email
	@ 080,057 BUTTON  OemToAnsi(STR029) Size 25,15 Action ExpNF(2) // Por Disquete
   	@ 080,085 BMPBUTTON TYPE 2 ACTION (ODLG1:End(),nOp := 3)
	ACTIVATE DIALOG oDlg1 CENTERED
Else
	// Rotina desenvolvida para efetuar a importação automatica em outra filial
	// quando o sistema estiver online
	LjMsgRun(OemToAnsi(IIF(cPaisLoc<>"BRA",STR062,STR039)),OemToAnsi(STR040),{||K920OnLine(cNum,cSer)})
	// "Gerando nota fiscal de entrada, aguarde..." # "Transferencia"
Endif
Return
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³  ExpNf   ³ Autor ³ Kelly Christine Lopes ³ Data ³ 26/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a Existencia da NF para Exportacao.                 ³±±
±±³          ³ Parametros: 1 - Por Email                                  ³±±
±±³          ³             2 - Por Browse                                 ³±±
±±³          ³                                                            ³±±
±±³          ³ Verifica como Sera a Gravacao dos Arquivos a Serem Exporta-³±±
±±³          ³ tador:Por Email - Vai Gravar o Arquivo.TXT na Pasta Enviar,³±±
±±³          ³ ou Via Browse, onde o Usuario seleciona em qual  Drive/Pas-³±±
±±³          ³ ta vai Gravar o Arquivo.TXT, e Efetua a Exportacao.        ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Kelly Christine Lopes - 17/10/2000                         ³±±
±±³          ³ O Botao "Browse" foi substituido por "Disquete", onde o ar-³±±
±±³          ³ quivo vai ser Gravado no Drive A:. O disquete  deve  estar ³±±
±±³          ³ Vazio!                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExpNf(cParam)

Local lFoundNF  := .F.
Local cTipodoc	:= CriaVar("F2_TIPODOC")	//SPACE(3)
If Empty(cNum)
	MsgInfo(OemToAnsi(IIF(cPaisLoc<> "BRA",STR058,STR012))) // Informe o Codigo da Nota Fiscal a ser Exportada
	Return(.F.)
Else
//	If Empty(cSer)	//NAO E OBRIGATORIO INFORMAR A SERIE DA NOTA JA QUE A MESMA PODE SER EM BRANCO
//		MsgInfo(OemToAnsi(IIF(cPaisLoc=="SAL",STR061,STR033)))	//"Informa a Serie da Nota Fiscal a ser Exportada"
//		Return(.F.)
//	Else
		If cPaisLoc != "BRA"
			cTipoDoc:=Iif(Subs(cTipo,1,1)=="1","01","50")
			dbSelectArea("SF2")
			dbSetOrder(1)
			If dbSeek(xFilial("SF2")+cNum+cSer)
				While !Eof() .And. xFilial("SF2") == SF2->F2_FILIAL .And. cSer+cNum == SF2->F2_SERIE+SF2->F2_DOC ;
					.And. !lFoundNF
					If SF2->F2_TIPODOC != cTipodoc
						DbSkip()
						Loop
					EndIf
					lFoundNF  := .T.
				End
			EndIf
			If !lFoundNF
				MsgInfo(OemToAnsi(IIF(cPaisLoc<> "BRA",STR057,STR011)))	// Nao existe Nota Fiscal com o Codigo Digitado. Verifique.
				Return(.F.)
			EndIf
		EndIf
		
		dbSelectArea("SD2")
		dbSetOrder(3)
		If !dbSeek(xFilial("SD2")+cNum+cSer)		   
		    //"Nao Existe Documento com o Codigo Digitado. Verifique."
		    //Nao existe Nota Fiscal com o Codigo Digitado. Verifique.
			MsgInfo(OemToAnsi(IIF(cPaisLoc<> "BRA",STR057,STR011)))  
			Return(.F.)
		ElseIf cPaisLoc != "BRA"
			lFoundNF  := .F.
			While !Eof() .And. xFilial("SD2") == SD2->D2_FILIAL .And. cSer+cNum == SD2->D2_SERIE+SD2->D2_DOC ;
				.And. !lFoundNF
				If SD2->D2_TIPODOC != cTipoDoc
					DbSkip()
					Loop
				EndIf
				
				lFoundNF  := .T.
			End
			If !lFoundNF
		        //"Nao Existe Documento com o Codigo Digitado. Verifique."
		        //Nao existe Nota Fiscal com o Codigo Digitado. Verifique.
				MsgInfo(OemToAnsi(IIF(cPaisLoc<> "BRA",STR057,STR011)))
				Return(.F.)
			EndIf
		Endif
//	EndIf
Endif

If cParam == 1 // Por Email
	nOp 	:= 1
	cDiret 	:= OemToAnsi(STR013)	// "\ENVIAR\"
	aDirect 	:= Directory("\*.","D")
	If AsCan(aDirect,OemToAnsi(STR015)) == 0 // Enviar
		MONTADIR(OemToAnsi(STR016)) // "\ENVIAR"
	Endif
Else // Por Disquete
	nOp	:= 2
	cDiret 	:= "A:\" 	// "\ENVIAR\"
	MsgInfo(OemToAnsi(STR030),OemToAnsi(STR000))		// "Insira o Disquete no Drive A: "
	If DiskSpace(1) <= 1440000
		MsgInfo(OemToAnsi(STR031),OemToAnsi(STR000)) // "Nao ha disquete no Drive A: ou o Disquete Nao Esta Vazio. Verifique")
		Return
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Fisicamente no Caminho Selecionado.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq 	:= AllTrim(cNum)+".TXT"
nHdl	:=	fCreate(cDiret+cArq)
xFim	:=	CHR(13)+CHR(10)       // Caracter(es) para final de linha

If nHdl==-1
	MsgAlert(STR003,STR000) 	//	O arquivo nao pode ser executado!, ATENCAO
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da pesquisa no arquivo de dados                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({|| ML_TXT1(cParam)},STR007+cArq+" ...")// Substituido pelo assistente de conversao do AP5 IDE em 18/07/00 ==>     Processa({|| Execute(ML_TXT1)},"Processando "+cArq+" ...")

Return
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ML_TXT1  ³ Autor ³ Marcos Quebralha      ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exportacao dos dados NF Transferencia                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ML_TXT1(cParam)

Local cAlq
Local cBas
Local cVal
Local cCpoValImp  := ""
Local nX
Local nMoeda    := IIf(cPaisLoc != "BRA",Max(SF2->F2_MOEDA,1),1)
Local nValImps  := 0
Local nTamDoc   := TamSX3("F2_DOC")[1]
Local cTipoDoc :=Iif(Subs(cTipo,1,1)=="1","01","50")
ProcRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD2") // Ja esta posicionado no SD2

Do While !Eof() .and. xFilial() == SD2->D2_FILIAL .AND. SD2->D2_DOC == cNum .And. SD2->D2_SERIE == cSer .And.;
	IIf(cPaisLoc != "BRA",SD2->D2_TIPODOC = cTipoDoc,.T.)  //Nota Fiscal
	
	IncProc()
	
	// Alteracao do Fael
	dbSelectArea("SF4")
	dbSetOrder(1)
	dbSeek(xFilial("SF4")+SD2->D2_TES)
	
	dbSelectArea("SD2")
	
	cLin:='"'+D2_FILIAL+'","'
	cLin:= cLin + D2_DOC     +'","'
	cLin:= cLin + D2_SERIE   +'","'
	cLin:= cLin + D2_COD     +'","'
	cLin:= cLin + D2_UM      +'",'
	cLin:= cLin + Strzero(D2_QUANT,12,2)   +","
	cLin:= cLin + Strzero(D2_PRCVEN,12,2)  +","
	cLin:= cLin + Strzero(D2_TOTAL,12,2)   +","
	If cPaisLoc == "BRA"
		cLin:= cLin + Strzero(D2_PICM,5,2)     +","
		cLin:= cLin + Strzero(D2_VALICM,14,2)  +","
	Else
		aImpostos  :=  TesImpInf(SD2->D2_TES)
		nValImps   := 0
		For nX := 1 to Len(aImpostos)
			cCpoValImp  := aImpostos[nX][2]
			nValImps    += &(cCpoValImp)
		Next nX
		cLin:= cLin + Strzero(nValImps,14,2)  +","
	Endif
	cLin:= cLin + Strzero(D2_DESC,14,2)    +","
	cLin:= cLin +'"' + D2_LOCAL + '","'
	cLin:= cLin + SM0->M0_CGC + '",'
	cLin:= cLin + Strzero(nMoeda,2)+","
	cLin:= cLin + '"'+cTipoDoc+'",'
	cLin:= cLin + '"'+cFilOrig +'"' + xFim
	
	If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
		If !MsgAlert(STR004,STR000)    //Ocorreu um erro na gravacao do arquivo:
			Exit
		Endif
	Endif
	dbSelectArea("SD2")
	dbSkip()
EndDo                            
fClose(nHdl)

If !GetNewPar("MV_LJ920ON",.F.)                    
   _lEnvMail := .F.
   If cParam == 1
      _lEnvMail := k553Mail("\ENVIAR\"+cArq,cNum,cSer)
   Endif
   If !_lEnvMail
      MsgInfo(STR006+Right(cArq,nTamDoc+4),STR000)     //O nome do arquivo gerado para importacao e :
   Endif
   If MsgYesNo(OemToAnsi(STR019))	                	// Deseja Imprimir o Dados Transferidos ?
	  ImpDados()
   EndIf
   If _lEnvMail
      kMoveArq("\ENVIAR\"+cArq,"\ENVIADOS\")
		AVISO(OemtoAnsi(STR055),OemtoAnsi(STR056),{"OK"})
		//"Envio de e-mail" ### "E-mail enviado com sucesso!"
   Endif
Endif

Close(ODLG1)
Return(nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpDados  º Autor ³ Ronaldo Ricardo    º Data ³  18/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Este programa imprime os dados exportados.	              º±±
±±º          ³						                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK		                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpDados()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   cString 	  := "SF1"
Local   aOrd 		  := {}
Local   cDesc1      := OemToAnsi(STR020) // Este programa tem como objetivo imprimir relatorio
Local   cDesc2      := OemToAnsi(STR021) // de acordo com os dados exportados.					       ")
Local   cDesc3      := OemToAnsi("")
Local   cPict       := ""
Local   titulo      := OemToAnsi(STR022) // Relatorio dos Dados Exportados
Local   nLin        := 80
Local   Cabec1      := ""
Local   Cabec2      := ""
Local   imprime     := .T.
Private CbTxt   	  := ""
Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 132
Private tamanho     := "G"
Private nomeprog    := "KR090" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { OemToAnsi(STR034), 1, OemToAnsi(STR035), 2, 2, 1, "", 1}  //"Zebrado", 1, "Administracao", 2, 2, 1, "", 1
Private nLastKey    := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 1
Private wnrel       := "KR090" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cEstrut := {}
Private cArqProd

AADD(cEstrut,{"FILIAL"  ,"C",002,0})
AADD(cEstrut,{"DOC"     ,"C",TamSX3("D2_DOC")[1],0})
AADD(cEstrut,{"SERIE"   ,"C",003,0})
AADD(cEstrut,{"PROD"    ,"C",015,0})
AADD(cEstrut,{"UM"      ,"C",002,0})
AADD(cEstrut,{"QUANT"   ,"N",012,2})
AADD(cEstrut,{"PRCVEN"  ,"N",017,2})
AADD(cEstrut,{"TOTAL"   ,"N",017,2})
If cPaisLoc = "BRA"
	AADD(cEstrut,{"PICM"    ,"N",005,2})
	AADD(cEstrut,{"VALICM"  ,"N",014,2})
Else
	AADD(cEstrut,{"IMPS"    ,"N",014,2})
EndIf // Localizacao

AADD(cEstrut,{"DESC"    ,"N",014,2})
AADD(cEstrut,{"LOCAL"   ,"C",002,0})
AADD(cEstrut,{"CGC"     ,"C",014,0})
If cPaisLoc != "BRA"
	AADD(cEstrut,{"MOEDA"    ,"N",002,0})
	AADD(cEstrut,{"TIPO"    ,"C",TamSX3("F2_TIPODOC")[1],0})
EndIf

cArqProd := CriaTrab(cEstrut,.t.)
dbUseArea(.t.,,cArqProd,"PROD",.T.)
dbSelectArea("PROD")
dbGotop()

If nOp == 1		// Por Email
	cArqEmail := cDiret + cArq
	Append from &cArqEmail DELIMITED
Else	// Por Disquete
	cArqDisq  := cDiret + cArq
	Append from &cArqDisq DELIMITED
Endif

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

If cPaisLoc == "BRA"
	//                   1         2         3         4         5         6         7         8         9        10        11        12        13
	//         01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//         FILIAL   NF                   SERIE     PRODUTO         UN.      QUANT        PRECO                  TOTAL   %ICM     VALOR ICM      DESCONTO   LOCAL      CGC
	//           XX        XXXXXXXXXX  XXX  XXXXXXXXXXXXXXX  XX  9.999.999,99 9.999.999,99 9.999.999,99 99,99 999.999.999,99 999.999.999,99  XX   XXXXXXXXXXXXXX
	Cabec1 := OemToAnsi(STR023) // "FILIAL   NF   SERIE     PRODUTO      UN.      QUANT        PRECO         TOTAL   %ICM     VALOR ICM      DESCONTO   LOCAL      CGC"
Else
	
	If     cPaisLoc $ "CHI|SAL"
		Cabec1 := OemToAnsi(STR036)    //" FIL  NF           SER  PRODUTO          UN         QUANT       PRECO           TOTAL       VLR IMPOSTO    DESCONTO   LOCAL. RUT             MOEDA "
	ElseIf cPaisLoc == "MEX"
		Cabec1 := OemToAnsi(STR037)    //" FIL  NF           SER  PRODUTO          UN         QUANT       PRECO           TOTAL       VLR IMPOSTO    DESCONTO   LOCAL. RFC             MOEDA "
	Elseif cPaisLoc $ "VEN|GUA"       // Venezuela / Guatemala
		Cabec1 := OemToAnsi(STR038)    //" FIL  NF           SER  PRODUTO          UN         QUANT       PRECIO          TOTAL       VLR IMPOSTO    DESCONTO   LOCAL. RIF             MOEDA "
	Elseif cPaisLoc == "NIC"       // Nicaragua
		Cabec1 := OemToAnsi(STR065)    //" FIL  NF           SER  PRODUTO          UN         QUANT       PRECIO          TOTAL       VLR IMPOSTO    DESCONTO   LOCAL. RUC             MOEDA "
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ          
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
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		@nLin,00 PSAY OemToAnsi(STR024)	// *** CANCELADO PELO OPERADOR ***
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
	//" FIL   NF      SER  PRODUTO          UN       QUANT        PRECO        TOTAL   %ICM     VALOR ICM       DESCONTO  LOCAL   CGC"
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
		nMoeda  := Max(PROD->MOEDA,1)
		
		@ nLin,002 PSAY PROD->FILIAL
		@ nLin,006 PSAY PROD->DOC
		@ nLin,019 PSAY PROD->SERIE
		@ nLin,024 PSAY PROD->PROD
		@ nLin,041 PSAY PROD->UM
		@ nLin,045 PSAY PROD->QUANT   Picture PesqPict("SD2","D2_QUANT",,nMoeda)  //"@E 9,999,999.99"
		@ nLin,058 PSAY PROD->PRCVEN  Picture PesqPict("SD2","D2_PRCVEN",,nMoeda) //"@E 9,999,999.99"
		
		DbSelectArea("PROD")
		@ nLin,071 PSAY PROD->TOTAL   Picture PesqPict("SD2","D2_TOTAL",,nMoeda)
		@ nLin,087 PSAY PROD->IMPS    Picture PesqPict("SD2","D2_VALIMP1",14,nMoeda)
		@ nLin,101 PSAY PROD->DESC    Picture PesqPict("SD2","D2_DESC",,nMoeda)
		@ nLin,119 PSAY PROD->LOCAL
		@ nLin,124 PSAY PROD->CGC
		@ nLin,141 PSAY GetMv("MV_MOEDA"+Str(PROD->MOEDA,1))
	    If cPaisLoc <>"BRA"
	    	@ nLin,160 PSAY Iif(PROD->TIPO = "01", STR066,GetDescRem())
	    EndIf	
	Endif
	
	nTotReg := nTotReg + 1
	nLin := nLin + 1 // Avanca a linha de impressao
	
	dbSkip() // Avanca o ponteiro do registro no arquivo
	
	IncRegua()
EndDo

If nTotReg > 0
	nLin := nLin + 1
	@ nLin , 000 PSAY OemToAnsi(STR025)	// Total de Registros Exportados
	@ nLin , 057 PSAY nTotReg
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

PROD->(dbCloseArea())
fErase(CARQPROD+".DBF")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³K920ONLINEº Autor ³ Marcelo Hruschka   º Data ³  09/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³Quando todas as filiais estao no mesmo servidor, ja faz a   º±±
±±º          ³entrada da nota fiscal de transferencia                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KEXA090                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function K920ONLINE(_cDoc,_cSerie)

// Salva areas do sistema
Local _aArea    := GetArea()
Local _aAreaSF2 := SF2->(GetArea())
Local _aAreaSD2 := SD2->(GetArea())
Local _aAreaSB2 := SA1->(GetArea())
Local _aAreaSA2 := SA2->(GetArea())
Local _aAreaSF1 := SF1->(GetArea())
Local _aAreaSD1 := SD1->(GetArea())
Local _aAreaSF4 := SF4->(GetArea())
Local _aAreaSB1 := SB1->(GetArea())
Local _aAreaSM0 := SM0->(GetArea())

// Variaveis locais
Local _cTES     := ""
Local _cFilDest := ""
Local _cFilBkp  := cFilAnt
Local _cFornece := ""
Local _cLojForn := ""
Local _cCGCFornec := SM0->M0_CGC

Local _aColsBkp   := ACLONE(aCols)

Local cTesDV	  := ""										// Tes utilizado para entrada
Local _nS , _nX , _nJ , _nK

Private lMsHelpAuto := .t.
Private lMsErroAuto := .f.

If CESPECIE <> "TRANS"
   Return
Endif

// Busca qual sera a filial de destino
DbSelectArea("SM0")
DbGoTop()
While !SM0->(Eof())
	If AllTrim(SF2->F2_CLIENTE+SF2->F2_LOJA) == AllTrim(SM0->M0_CODZOSE)
		_cFilDest := SM0->M0_CODFIL
		Exit
	Endif
	SM0->(DbSkip())
End

RestArea(_aAreaSM0)

If Empty(_cFilDest)
	ApMsgAlert(OemToAnsi(STR042)+" "+OemToAnsi(STR043)+" "+OemToAnsi(STR044),OemToAnsi(STR041))
//	"Sem Filial","Nao foi encontrada a filial de destino. Verifique o cadastro de empresas, pois o "
//	"codigo do cliente devera estar cadastrado na filial correspondente, no campo M0_CODZOSE. Em caso de "
//  "duvida, entre em contato com o help-desk!"
	Return
Endif


// Zera Variaveis aCab e aItem
_aCab      := {}
_aTotItens := {}
_aImpostos := {}
_aItem     := {}
_aProd     := {}

// Define o TES de entrada
_cTES := GetNewPar("MV_LJ920TE",GetMv("MV_TESENT"))
If ExistBlock("rLJ920TE")
	_cTES := ExecBlock("RLJ920TE",.F.,.F.)
Endif

// Valida se existe o TES de entrada
If !Empty(_cTES)
	DbSelectArea("SF4")
	DbSetOrder(1)
	If !DbSeek(xFilial("SF4")+_cTES) .Or. Empty(_cTES)
		ApMsgAlert(OemToAnsi(STR046)+" "+OemToAnsi(STR047),OemToAnsi(STR045))
		// "TES Incorreta"
		// "O TES de entrada para o produto esta incorreto, por favor, verifique o parametro "
		// "MV_LJ920TE ou MV_TESENT. Em caso de duvidas, utilize o help-desk.",{"OK"})
		Return
	Endif
EndIf

// Busca a nota de transferencia, gerando array para nota de entrada
DbSelectArea("SF2")
DbSetOrder(1)
If !DbSeek(xFilial("SF2")+_cDoc+_cSerie)
	ApMsgAlert(OemToAnsi(IIF(cPaisLoc=="SAL",STR064,STR049)) + " " + _cDoc + "/" + _cSerie,OemToAnsi(IIF(cPaisLoc=="SAL",STR063,STR048)))
	//"NF c/ Problemas"
	//"Nao foi encontrada a nota fiscal de transferencia:"
	Return
Endif

DbSelectArea("SA2")
DbSetOrder(3)
If !DbSeek(xFilial("SA2")+_cCGCFornec) .Or. Empty(_cCGCFornec)
	ApMsgAlert(OemToAnsi(STR051)+" "+OemToAnsi(STR052)+Chr(13)+OemToAnsi(STR053)+" "+_cCGCFornec,OemToAnsi(STR050))
	//"Fornecedor"
	//"Nao foi encontrado o fornecedor. Verifique o cadastro do mesmo, lembrando que devera"
	//"possuir o mesmo CGC que a loja de origem."
	//"CGC consultado:"
	Return
Endif

_cFornece := SA2->A2_COD
_cLojForn := SA2->A2_LOJA

// Busca itens da nota fiscal de transferencia
DbSelectArea("SD2")
DbSetOrder(12)  // Filial + Serie + Doc + Item
If !DbSeek(SF2->F2_FILIAL+SF2->F2_SERIE+SF2->F2_DOC)
	ApMsgAlert(OemToAnsi(IIF(cPaisLoc=="SAL",STR064,STR049)) + " " + _cDoc + "/" + _cSerie,OemToAnsi(IIF(cPaisLoc=="SAL",STR063,STR048)))
	// NF c/ Problemas"
	// "Nao foi encontrada a nota fiscal de transferencia:"
	Return
Endif
_cItem   := "01"
While !SD2->(Eof()) .And. SD2->D2_FILIAL == SF2->F2_FILIAL .And. ;
	SD2->D2_SERIE  == SF2->F2_SERIE  .And. ;
	SD2->D2_DOC    == SF2->F2_DOC
	
	DbSelectArea("SB1")
	DbSeek(xFilial("SB1")+SD2->D2_COD)
    
	If Empty(_cTes)
		cTesDV   := ""
		DbSelectArea("SF4")
		DbSetOrder(1)
		If MsSeek(xFilial("SF4") + SD2->D2_TES)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nao ha necessidade de validar se o TES informado³
			//³no campo F4_TESDV existe no SF4, pois o         ³
			//³preenchimento eh via F3.                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(SF4->F4_TESDV)
			    //"O produto "" esta com o TES para entrada vazio. Verifique o campo F4_TESDV do TES/saida deste produto."
			    MsgAlert(STR068 + AllTrim(SD2->D2_COD) + STR069)
				_aTotItens  := {}
				Exit
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posiciona novamente no SE4 para verificar o codigo ³
				//³fiscal do novo TES.                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cTesDV	:= SF4->F4_TESDV
				DbSelectArea("SF4")
				DbSetOrder(1)
				MsSeek(xFilial("SF4") + cTesDV)
			Endif
		EndIf
	Else
		cTesDV  := _cTes
	EndIf

	_aItem := {	{"D1_FILIAL"	,_cFilDest 			,NIL},;
				{"D1_ITEM"      ,_cItem				,NIL},;
				{"D1_COD"	    ,SD2->D2_COD  		,NIL},;
				{"D1_UM"		,SD2->D2_UM    		,NIL},;
				{"D1_LOCAL"     ,SB1->B1_LOCPAD		,NIL},;
				{"D1_QUANT"	    ,SD2->D2_QUANT		,NIL},;
				{"D1_VUNIT"	    ,SD2->D2_PRCVEN 	,NIL},;
				{"D1_TOTAL"	    ,SD2->D2_TOTAL  	,NIL},;
				{"D1_TES"	    ,cTesDV				,NIL},;
				{"D1_CF"		,SF4->F4_CF			,NIL}}
	AADD(_aTotItens,_aItem)
	// Grava Array de impostos para conferencia
	AADD(_aImpostos,{SD2->D2_COD+_cItem,SD2->D2_BASEICM,SD2->D2_VALICM,SD2->D2_PICM,SD2->D2_BRICMS,SD2->D2_ICMSRET})
	_cItem := Soma1(_cItem)
	AADD(_aProd,{SD2->D2_COD,SB1->B1_LOCPAD})
	SD2->(DbSkip())
End
// Gera array SF1
_aCab := {	{"F1_TIPO"   	,"N"   				,NIL},;
{"F1_FORMUL" 	,"N"         		,NIL},;
{"F1_DOC"    	,SF2->F2_DOC 		,NIL},;
{"F1_SERIE"  	,SF2->F2_SERIE   	,NIL},;
{"F1_EMISSAO"	,SF2->F2_EMISSAO 	,NIL},;
{"F1_FORNECE"	,_cFornece    		,NIL},;
{"F1_LOJA"  	,_cLojForn 			,NIL},;
{"F1_ESPECIE"	,"NFE"       		,NIL},;
{"F1_FILIAL" 	,_cFilDest   		,NIL},;
{"CTIPO"     	,"N"    			,NIL},;
{"F1_COND"   	,"001"		 		,NIL}}
// Processa a funcao de NF Entrada padrao
If Len(_aTotItens) > 0
	// Executa rotina automatica
	cFilAnt := _cFilDest
	// Verifica se existe saldo inicial para determinado produto
	For _nS := 1 To Len(_aProd)
		DbSelectArea("SB2")
		DbSetOrder(1)
		If !DbSeek(xFilial("SB2")+_aProd[_nS,1]+_aProd[_nS,2])
			If RecLock("SB2",.T.)
				Replace B2_FILIAL with xFilial("SB2") ,;
				B2_COD    with _aProd[_nS,1]  ,;
				B2_LOCAL  with _aProd[_nS,2]
				SB2->(MsUnlock())
			Endif
		Endif
	Next _nS
	// Acerta aCols com o Local correto
	_nPosProd  := ASCAN(aHeader,{|x| AllTrim(x[2])=="D2_COD"})
	_nPosLocal := ASCAN(aHeader,{|x| AllTrim(x[2])=="D2_LOCAL"})
	If _nPosProd > 0 .And. _nPosLocal > 0
		For _nX := 1 to Len(aCols)
			DbSelectArea("SB1")
			DbSeek(xFilial("SB1")+aCols[_nX,_nPosProd])
			aCols[_nX,_nPosLocal] := SB1->B1_LOCPAD
		Next _nX
	Endif
	MATA103(_aCab,_aTotItens,3)
	aCols := ACLONE(_aColsBkp)
	// Confere imposto dos itens gravados
	_aTotImp   := {}
	_lFlag     := .T.
	_nTtValIcm := 0
	_nTtIcmRet := 0
	_nTtBrIcms := 0
	_nTtBaIcms := 0
	For _nJ := 1 To Len(_aImpostos)
		DbSelectArea("SD1")
		If DbSeek(xFilial("SD1")+SF2->F2_DOC+SF2->F2_SERIE+_cFornece+_cLojForn+_aImpostos[_nJ,1])
			If RecLock("SD1",.F.)
				Replace D1_BASEICM with _aImpostos[_nJ,2]
				Replace D1_VALICM  with _aImpostos[_nJ,3]
				Replace D1_PICM    with _aImpostos[_nJ,4]
				Replace D1_BRICMS  with _aImpostos[_nJ,5]
				Replace D1_ICMSRET with _aImpostos[_nJ,6]
				Replace D1_DTDIGIT with dDataBase
				SD1->(MsUnlock())
			Endif
			_nImp := ASCAN(_aTotImp,{|aAux| Upper(AllTrim(aAux[1])) == SD1->D1_CF})
			If _nImp <= 0
				AADD(_aTotImp,{SD1->D1_CF,_aImpostos[_nJ,3],_aImpostos[_nJ,6],_aImpostos[_nJ,5],_aImpostos[_nJ,2]})
			Else
				_aTotImp[_nImp,2] += _aImpostos[_nJ,3]
				_aTotImp[_nImp,3] += _aImpostos[_nJ,6]
				_aTotImp[_nImp,4] += _aImpostos[_nJ,5]
				_aTotImp[_nImp,5] += _aImpostos[_nJ,2]
			Endif
			_nTtValIcm += _aImpostos[_nJ,3]
			_nTtIcmRet += _aImpostos[_nJ,6]
			_nTtBrIcms += _aImpostos[_nJ,5]
			_nTtBaIcms += _aImpostos[_nJ,2]
		Else
			_lFlag := .F.
		Endif
	Next _nJ
	// Grava SF1 e SF3 com valores corretos
	If _lFlag
		DbSelectArea("SF1")
		DbSetOrder(1)
		If DbSeek(xFilial("SF1")+SF2->F2_DOC+SF2->F2_SERIE+_cFornece+_cLojForn)
			If RecLock("SF1",.F.)
				Replace F1_BASEICM with _nTtBaIcms
				Replace F1_VALICM  with _nTtValIcm
				Replace F1_ICMSRET with _nTtIcmRet
				Replace F1_BRICMS  with _nTtBrIcms
				Replace F1_DTDIGIT with dDataBase
				Replace F1_RECBMTO with dDataBase
				If cPaisLoc <> "BRA" .AND. SF1->(FieldPos("F1_FILORIG")) > 0
					Replace F1_FILORIG with cFilOrig
				EndIf
				SF1->(MsUnlock())
			Endif
		Endif
		For _nK := 1 To Len(_aTotImp)
			DBSelectArea("SF3")
			DbSetOrder(1)
			If DbSeek(xFilial("SF3")+dtos(SF2->F2_EMISSAO)+SF2->F2_DOC+SF2->F2_SERIE+_cFornece+_cLojForn+_aTotImp[_nK,1])
				If RecLock("SF3",.F.)
					Replace F3_VALICM  with _aTotImp[_nK,2]
					Replace F3_ICMSRET with _aTotImp[_nK,3]
					Replace F3_BASERET with _aTotImp[_nK,4]
					Replace F3_BASEICM with _aTotImp[_nK,5]
					SF3->(MsUnlock())
				Endif
			EndIf
		Next _nK
	Endif
	DbCommitAll()
	If lMsErroAuto
		MostraErro()
		DisarmTransaction()
	Endif
Endif

// Volta a filial original
cFilAnt := _cFilBkp

// Restaura areas do sistema
RestArea(_aAreaSF2)
RestArea(_aAreaSD2)
RestArea(_aAreaSM0)
RestArea(_aAreaSA2)
RestArea(_aAreaSF1)
RestArea(_aAreaSD1)
RestArea(_aAreaSF4)
RestArea(_aAreaSB2)
RestArea(_aAreaSB1)
RestArea(_aArea)

Return
