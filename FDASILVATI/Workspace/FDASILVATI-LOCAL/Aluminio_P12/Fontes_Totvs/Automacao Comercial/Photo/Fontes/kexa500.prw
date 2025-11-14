#include "rwmake.ch"
#include "KEXA500.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXA500	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 30.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Importacao dos arquivos do Bisnet para o Siga		 	     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alteracao³ - Luiz Eduardo Fael                               28/05/01 ³±±
±±³          ³   Alteracao da rotina para implementacoa do tratamento     ³±±
±±³          ³   generico de localizacao para impostos.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alteracao³ - Luiz Eduardo Fael                               20/06/01 ³±±
±±³          ³   Alteracao da rotina para implementacoa de tratamento     ³±±
±±³          ³   especifico de cliente/fornecedor para o Mexico.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alteracao³ - Fabio Fongaro                                   14/07/03 ³±±
±±³          ³   Correcao: A pergunta "Base Normalizada" nao estava gra-  ³±±
±±³          ³   vando o codigo do cliente Bisnet como A1_COD.            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alteracao³ - Priscila Prado                                  10/12/04 ³±±
±±³          ³   Localizado para Nicaragua.                               ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA500()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao das variaveis									     	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oLeTxt
Private dImpor := GetMv("MV_GINT500")
Private nMoeda := 1
Private nDecs  := MsDecimais(nMoeda)		//variavel que sera utilizada para arredondamento
Private lNorm  := .F.

DbSelectArea("PD4")
DbGotop()
If LastRec() <= 0
   MsgBox(OemToAnsi(STR0009),OemToAnsi(STR0000))
   //"E necessario cadastrar a Tabela De/Para das Filiais antes de executar."+CHR(13)+;
   //		 "esta rotina !","Atencao!"
   Return		 
EndIf

DbSelectArea("SBM")
DbGoTop()
If LastRec() <= 0
   MsgBox(OemToAnsi(STR0010),OemToAnsi(STR0000))
   //"E necessario cadastrar os Grupos de Produtos antes de executar."+CHR(13)+;
   //		 "esta rotina !","Atencao!"
   Return		 
EndIf

If dDataBase >= dImpor .Or. Empty(dImpor)
   MsgBox(OemToAnsi(STR0011),OemToAnsi(STR0000))
   //"Limite para utilizacao desta rotina foi ultrapassado."+CHR(13)+;
   //		 "Esta rotina nao podera mais ser processada.","Atencao!")
   PutMv("MV_GINT500","01/01/01")   		 
	Return
EndIf

If MsgYesNo(OemToAnsi(STR0072),OemToAnsi(STR0000))		//"A base do cliente esta normalizada ?"
	lNorm  := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da tela de processamento.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 200,1 TO 400,410 DIALOG oLeTxt TITLE OemToAnsi(OemToAnsi(STR0012))  //"Integracao Bisnet -> Microsiga"

@ 10,005 Say OemToAnsi(STR0013) //" Este  programa  ira efetuar  a leitura de um arquivo de Texto Padrao , gerado a "
@ 18,005 Say OemToAnsi(STR0014) //" partir  da base  de dados  do sistema Bisnet e converte-lo em novos  registros "
@ 26,005 Say OemToAnsi(STR0015) //" do Microsiga.                                                               "
@ 34,005 Say OemToAnsi(STR0016) //" Na primeira execucao desta rotina serao importados uma unica vez os arquivos"
@ 42,005 Say OemToAnsi(STR0017) //" acumulados de Envelopes , Cheques pre-datados , Vendas diarias acumuladas ,"
@ 50,005 Say OemToAnsi(STR0018) //" e Transacoes de Inventario acumuladas, bem como os cadastros.     "
@ 58,005 Say OemToAnsi(STR0019) //" Apos a primeira importacao so serao importadas as movimentacoes diarias do "
@ 66,005 Say OemToAnsi(STR0020) //" Bisnet.                                                   "

@ 85,148 BMPBUTTON TYPE 01 ACTION OkLeTxt()
@ 85,178 BMPBUTTON TYPE 02 ACTION Close(oLeTxt)

Activate Dialog oLeTxt Centered

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ OkLeTxt	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 21.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao chamada pelo botao OK na tela inicial de proces-    ³±±
±±³			 ³ samento.													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OkLeTxt()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao das variaveis									        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCdxAxs,cArqSx2,cIndSx2,lRet
Local x,nZ
Local aArea := {}
Local _cSX2Filtro := SX2->(DbFilter())

Private cArqTxt
Private nHdlTxt
Private cEol
Private nTmLinha,nTamTot
Private nCont,nLidos
Private xBuffer
Private nRegSA1 := 0,nRegSA2 := 0,nRegSA3 := 0,nRegSAE := 0
Private nRegSB1 := 0,nRegSB0 := 0,nRegSB2 := 0,nRegSB9 := 0
Private nRegSD2 := 0,nRegSF2 := 0,nRegSD1 := 0,nRegSF1 := 0
Private nRegSD3 := 0,nRegPA1 := 0,nRegPA2 := 0,nRegSLK := 0
Private nRegSEF := 0,nRegSEF2:= 0,nRegSE1 := 0
Private nCodSA1 := 1,nCodSA2 := 1
Private cAntNF  := Space(10)
Private nTotSD2 := 0,nTotICM := 0,nTotIPI := 0, nTotDes := 0
Private nTotIP1 := 0,nTotIP2 := 0,nTotIP3 := 0,nTotIP4 := 0,nTotIP5 := 0,nTotIP6 := 0
Private nBasIP1 := 0,nBasIP2 := 0,nBasIP3 := 0,nBasIP4 := 0,nBasIP5 := 0,nBasIP6 := 0
Private nTotSD1 := 0
Private lOkDev  := .F.
Private cAntEnv := Space(6)
Private cAlias,nSeq
Private aArqs   := {},aLog := {}
Private cDir,cArquivo
Private lCanc   := .F.
Private cImpBis := GetMv("MV_IMPBIS")
Private oLeBrowse, nOpc := 1
Private nRegs   := 0, cMensagem := ""
Private cIcmEst := GetMv("MV_ESTICM")
Private cEstado := Upper(AllTrim(SM0->M0_ESTCOB))
Private nValIcm := 0
Private nAliqISS:= GetMv("MV_ALIQISS")
Private lAbortPrint:=.F.

nValIcm := Val(SubStr(cIcmEst,At(cEstado,cIcmEst)+2,2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tela para escolha do Browse						            		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 200,1 TO 350,300 DIALOG oLeBrowse TITLE OemToAnsi(OemToAnsi(STR0012))  //"Integracao Bisnet -> Microsiga"

@ 08,005 Say OemToAnsi(STR0021) //" Escolha o diretorio para onde foram copiados os "
@ 16,005 Say OemToAnsi(STR0022) //" arquivos gerados pelo Bisnet.                   "
@ 35,005 Get cDir   Size 100,8 When .F.

@ 35,118 BUTTON "BROWSE"   SIZE 30,10 ACTION (cDir := BuscaDir())
@ 60,088 BMPBUTTON TYPE 01 ACTION (IIF(!Empty(cDir),Close(OleBrowse),.F.))
@ 60,118 BMPBUTTON TYPE 02 ACTION (Close(oLeBrowse),Close(oLeTxt),nOpc := 2)

Activate Dialog oLeBrowse Centered

If nOpc == 2
	Return
EndIf

If !lCanc
	If !MsgYesNo(OemToAnsi(STR0023),OemToAnsi(STR0000)) 
	 	//"Confirma a importacao dos dados ?","Atencao!"
		Close(oLeTxt)
	   Return
	EndIf
Else
   Close(oLeTxt)
   Return
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Arquivos do Bisnet a serem importados                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aArqs, {"CUMST.TXT","SA1",1,STR0024})  //"Cadastro de Clientes"
Aadd(aArqs, {"VNMST.TXT","SA2",1,STR0025})  //"Cadastro de Fornecedores"
Aadd(aArqs, {"SMMST.TXT","SA3",1,STR0026})  //"Cadastro de Vendedores"
Aadd(aArqs, {"CCMST.TXT","SAE",1,STR0027})  //"Administradora de Cartoes"
Aadd(aArqs, {"INMST.TXT","SB1",1,STR0028})  //"Cadastro de Produtos"
If Upper(AllTrim(cImpBis)) == "S"
	Aadd(aArqs, {"ENVLJ.TXT","PA1",1,STR0029})  //"Cadastro de Envelopes"
	Aadd(aArqs, {"CPMST.TXT","SEF",1,STR0030})	 //"Cadastro de Cheques - Mestre"
	Aadd(aArqs, {"SAMEN.TXT","SD2",1,STR0031})	 //"Itens das NF de Saida - Acumuladas"
	Aadd(aArqs, {"SAMEN.TXT","SF2",1,IIF(cPaisLoc=="SAL",STR0080,STR0032)})	 //"Notas Fiscais de Saida - Acumuladas"
	Aadd(aArqs, {"SAMEN.TXT","SF1",3,IIF(cPaisLoc=="SAL",STR0081,STR0033)})  //"Notas de Devolucao - Acumuladas"
	Aadd(aArqs, {"INACU.TXT","SD1",1,STR0034})	 //"Itens das NF de Entrada e Movimentacao Interna- Acumuladas"
	Aadd(aArqs, {"INACU.TXT","SF1",1,IIF(cPaisLoc=="SAL",STR0082,STR0035)})  //"Notas de Entrada - Acumuladas"	
EndIf
Aadd(aArqs, {"ENTRN.TXT"  ,"PA1",2,STR0036})   //"Cadastro de Envelopes - Diarios"
Aadd(aArqs, {"LOJACHQ.TXT","SEF",2,STR0037})	 //"Cadastro de Cheques - Diarios"
Aadd(aArqs, {"SATRN.TXT"  ,"SD2",2,STR0038})   //"Itens das NF de Saida - Diarias"
Aadd(aArqs, {"SATRN.TXT"  ,"SF2",2,IIF(cPaisLoc=="SAL",STR0083,STR0039)})   //"Notas Fiscais de Saida - Diarias"
Aadd(aArqs, {"SATRN.TXT"  ,"SF1",3,IIF(cPaisLoc=="SAL",STR0084,STR0040)})   //"Notas de Devolucao - Diarias"
Aadd(aArqs, {"INTRN.TXT"  ,"SD1",2,STR0041})   //"Itens das NF de Entrada  e Movimentacao Interna - Diarias"
Aadd(aArqs, {"INTRN.TXT"  ,"SF1",2,STR0042})   //"Notas de Entrada - Diarias"
Aadd(aArqs, {"PMTRN.TXT"  ,"SE1",1,STR0043})   //"Transacoes de Pagamentos"

#IFDEF CDX
	lCdxAxs := .T.
#ELSE
	#IFDEF CDXAXS
		lCdxAxs := .T.
	#ENDIF
#ENDIF

dbSelectArea("SX2")
Set Filter to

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

      lRet := MsgYesNo(STR0001 + STR0002 + STR0003 +	STR0004 +;
					STR0005 + STR0006 + STR0007 +	STR0008,STR0000) 
					
		If !lRet			
			fClose(nHdlTxt)
			Close(oLeTxt)
			
			DbSelectArea("SX2")
			Set Filter to &(_cSX2Filtro)			
			
		   Return
		EndIf
		
		dBSelectArea("SX2")
		dBCloseArea()
	EndDo
	dbSetIndex( cIndSx2 )
#ENDIF

aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para leitura e gravacao dos arquivos a serem importados      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For x := 1 to Len(aArqs)

	cAlias := aArqs[x,2]
	nSeq   := aArqs[x,3]
  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre o arquivo texto                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqTxt := aArqs[x,1]
//	nHdlTxt := fOpen(cDir+cArqTxt,0)

   // ALTERACAO DE IMPORTACAO, TIRANDO A FUNCAO FOPEN E COLOCANDO EM DBF
   nHdlTxt := fOpen(cDir+cArqTxt,0) // verificar se o arquivo esta com 0 bytes
   If nHdlTxt <= 0
  	   If Len(aLog) < 4050
		   aAdd(aLog, {cAlias,STR0044+cArqTxt} )  //"Nao Foi possivel abrir o arquivo := "
		EndIf
		fclose(nHdlTxt)
	   Loop
	Endif

   fclose(nHdlTxt)

   _caliasAnt := Alias()
   _aTemp := {{"BUFFER","C",500,0}}
   _cArqTrab := CriaTrab(_aTemp,.T.)
   dbUseArea(.T.,,_cArqTrab,"KEX",.F.,.F.)
   DBSELECTAREA("KEX")
   Append From &(cDir+cArqTxt) SDF
   dbGotop()

//	If nHdlTxt <= 0  
	If Eof()
	   If Len(aLog) < 4050
		   aAdd(aLog, {cAlias,STR0044+cArqTxt} )  //"Nao Foi possivel abrir o arquivo := "
		EndIf   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ O arquivo texto deve ser fechado, bem como o dialogo criado na fun- ³
		//³  cao anterior.                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DBSELECTAREA("KEX")
		DBCLOSEAREA()
		FERASE(_cArqTrab+OrdBagExt())						
	   Loop
	Endif
   If Len(aLog) < 4050	
	   aAdd(aLog, {cAlias,STR0045+cArqTxt} )	//"Inicio da Importacao do arquivo := "
	EndIf   
/*
	cEOL    := CHR(13)+CHR(10)
	If Empty(cEOL)
	    cEOL := CHR(13)+CHR(10)
	Else
	    cEOL := AllTrim(cEOL)
	//    cEOL := &cEOL
	Endif
*/
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a regua de processamento                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|lEnd| RunCont(@lEnd)},STR0046+cAlias,STR0047,.T. )  
	                               //"Importando para arquivo - "  ,"Importando..."       
   cMensagem := STR0048+Str(nRegs)+STR0049+aArqs[x,4]
                 //"Foram Importados :"       " registros para "
   If Len(aLog) < 4050                 
	   aAdd(aLog, {cAlias,cMensagem} )	   
	EndIf   
   nRegs := 0
   
Next x

RestArea(aArea)

If Upper(AllTrim(cImpBis)) == "S"  .And. !lAbortPrint  //Atualiza parametro quando for a 1 Vez
   PutMv("MV_IMPBIS","N")
   PutMv("MV_ULMES",dDataBase)
EndIf

If !lAbortPrint
	For nZ := 1 to Len(aArqs)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Renomeia arquivos da importacao                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArquivo := SubStr( aArqs[nZ,1],1,At(".",aArqs[nZ,1]) )+"BKP"
		If File(cDir+aArqs[nZ,1])
			If File(cDir+cArquivo)
				Delete File (cDir+cArquivo)
				Rename (cDir+aArqs[nZ,1]) to (cDir+cArquivo)
			Else
				Rename (cDir+aArqs[nZ,1]) to (cDir+cArquivo)
			EndIf
		EndIf
	Next nZ
EndIf

GrvLog()  //Grava arquivo de Log

Close(oLeTxt)

LJAbreCom()   //Abre arquivos em modo compartilhado

RetIndex("SA1")
RetIndex("SA2")
RetIndex("SD2")
RetIndex("SF2")
RetIndex("SD1")
RetIndex("SD3")
RetIndex("SF1")
RetIndex("SE1")
RetIndex("SEF")
RetIndex("SBM")

MATA350()    //Saldo Atual para Final
Fina410()    //Atualiza saldo de clientes e fornecedores

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ RunCont	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 21.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  ³±±
±±³			 ³ monta a janela com a regua de processamento.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RunCont()

Private nTotRegs  := 0
/*
nTmLinha := Len(cEOL)

Do Case
   Case cAlias = "SA1"
      nTmLinha := nTmLinha + 320
   Case cAlias = "SA2"
      nTmLinha := nTmLinha + 221
   Case cAlias = "SA3"
      nTmLinha := nTmLinha + 101
   Case cAlias = "SAE"
      nTmLinha := nTmLinha + 110
   Case cAlias = "SB1"
      nTmLinha := nTmLinha + 493
   Case cAlias = "PA1" .And. nSeq == 1
      nTmLinha := nTmLinha + 200      
   Case cAlias = "PA1" .And. nSeq == 2
      nTmLinha := nTmLinha + 121      
   Case cAlias = "SEF" .And. nSeq == 1
      nTmLinha := nTmLinha + 179
   Case cAlias = "SEF" .And. nSeq == 2
      nTmLinha := nTmLinha + 144      
   Case cAlias = "SD2"
      nTmLinha := nTmLinha + 329
   Case cAlias = "SF2"
      nTmLinha := nTmLinha + 329   
   Case cAlias = "SF1" .And. nSeq == 3 .And. lOkDev //Grava notas de devolucao
      nTmLinha := nTmLinha + 329         
   Case cAlias = "SD1" .Or. cAlias = "SD3"
      nTmLinha := nTmLinha + 275
   Case cAlias = "SF1" 
      nTmLinha := nTmLinha + 275
   Case cAlias = "SE1"
   	nTmLinha := nTmLinha + 428   
EndCase

nTamTot   := fSeek( nHdlTxt, 0, 2 )
nLidos    := 1
nCont     := 0
nTotRegs  := nTamTot/nTmLinha
*/

nLidos    := 1
nCont     := 0
nTotRegs  := KEX->(LastRec())

ProcRegua(nTotRegs) // Numero de registros a processar

//fSeek( nHdlTxt, 0, 0 )

//While nLidos < nTamTot .And. !lEnd
While !(KEX->(Eof()))

   nCont := nCont + 1
//   xBuffer:=Space(nTmLinha)
//   fRead(nHdlTxt,@xBuffer,nTmLinha,1)  
   xBuffer := KEX->BUFFER
      
   If lAbortPrint
       Exit
   EndIf

   IncProc()   

   Do Case   
		Case cAlias == "SA1" 
             GravaSA1()
		Case cAlias == "SA2"
             GravaSA2()
		Case cAlias == "SA3"
             GravaSA3()
		Case cAlias == "SAE"
             GravaSAE()
		Case cAlias == "SB1"
             GravaSB1()
		Case cAlias == "PA1"	.And. nSeq == 1   
             GravaPA1()
		Case cAlias == "PA1"	.And. nSeq == 2   
             GrvS2PA1()
		Case cAlias == "SEF"	.And. nSeq == 1   
             GravaSEF()
		Case cAlias == "SEF"	.And. nSeq == 2   
             GrvS2SEF()
		Case cAlias == "SD2"
	   		 GravaSD2()   
	    Case cAlias == "SF2"
	      	 ItemSD2()	     
	    Case cAlias == "SF1" .And. nSeq == 3
             ItemSD1()
		Case cAlias == "SD1"
             GravaSD1()
		Case cAlias == "SF1"
             ItemSD1()
		Case cAlias == "SE1"
             GravaSE1()
	EndCase

//	nLidos := nLidos + nTmLinha
	nLidos := nLidos + 1	

	KEX->(dbSkip())
	
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O arquivo texto deve ser fechado, bem como o dialogo criado na fun- ³
//³  cao anterior.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//fClose(nHdlTxt)
DBSELECTAREA("KEX")
DBCLOSEAREA()
FERASE(_cArqTrab+OrdBagExt())

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ BuscaDir	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 22.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Esta rotina retorna o diretorio onde estao os dados do 	  ³±±
±±³			 ³ Bisnet a serem importados para o Microsiga. O diretorio    ³±±
±±³			 ³ deve estar abaixo do [SERVIDOR].                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BuscaDir()

Local cArq,cText,lVerDir := .T.

cDir := ""

While lVerDir     
   cText := STR0051    //"Arquivos TXT | TEXTOS.TXT"    
	cArq  := cGetFile(cText,OemToAnsi(STR0050))   //"Escolha do diretorio"
	cArq  := SubStr(cArq,1,RAT("\",cArq))  
	If Empty(cArq)
	   lVerDir := .F.
	   lCanc   := .T.
	ElseIf Left(cArq,1) <> "\"    
		MsgAlert(OemToAnsi(STR0052),OemToAnsi(STR0000))  //"O diretorio deve estar abaixo do [SERVIDOR]","Atencao!"
   	lVerDir := .T.   
   Else
      lVerDir := .F.
	EndIf
EndDo

Return(cArq)
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GravaSA1	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 02.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar os dados de clientes no SA1			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaSA1()

Local nDescSA1 := 0    , nLcSA1  := 0   , nSalSA1    := 0    , cCepSA1 := ""
Local cCgcSA1  := ""   , lOkCGC  := .F. , lAtuSA1    := .F. , lOkNCC := .F.
Local lOkTit   := .F.  , lAltSA1 := .F. , lGetSX8SA1 := .F.
Local _cAux    := ""

If SubStr(xBuffer,1,1) == "D"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0053+SubStr(xBuffer,02,10)+" - "+SubStr(xBuffer,12,40)} )
   						//"Nao serao apagados os dados do Cliente := "	
	EndIf   						
	Return
EndIf	
If Upper(AllTrim(cImpBis)) == "N" .And. SubStr(xBuffer,1,1) == "C"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0054+SubStr(xBuffer,02,10)+" - "+SubStr(xBuffer,12,40)} )
   							//"A Conversao ja foi efetuada. Somente podem ser importados registros com Alteracao := "
	EndIf   							
	Return
EndIf

cCgcSA1 := SubStr(xBuffer,136,20)
cCgcSA1 := StrTran(cCgcSA1,".","")
cCgcSA1 := StrTran(cCgcSA1,"-","")
cCgcSA1 := StrTran(cCgcSA1,"/","")
cCgcSA1 := StrTran(cCgcSA1,"\","")
cCgcSA1 := AllTrim(cCgcSA1)

If lNorm		//Verifica se a base esta Normalizada
	DbSelectArea("SA1")
//	DbsetOrder(7)
	DbOrderNickName("KEXSA12")			
	If !DbSeek(xFilial("SA1")+SubStr(xBuffer,02,10))
		lOkCGC := .T. 
		lAtuSA1 := .T.
	Else
		lAtuSA1 := .F.
	Endif
Else
	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
		If Empty(cCgcSA1)
			cCgcSA1 := "00000000000000"	
		Endif
		//Nao havera validacao do RUT
		If AllTrim(SubStr(xBuffer,02,10)) == "999999"
			lAtuSA1 := .T.
		ElseIf cCgcSA1 <> "00000000000000"	
			lOkCGC := .T.
			DbSelectArea("SA1")
			DbSetOrder(3)
			DbGoTop()
			If DbSeek(xFilial("SA1")+cCgcSA1) .And. SubStr(xBuffer,1,1) <> "A"
				lAtuSA1 := .F.      //Se encontrou o CGC despreza
			Else
				lAtuSA1 := .T.      //Se nao encontrou grava
			EndIf
		ElseIf cCgcSA1 == "00000000000000"
			lAtuSA1 := .T.
		Else
			lAtuSA1 := .T.
		EndIf
	Else
		If AllTrim(SubStr(xBuffer,02,10)) == "999999"
			lAtuSA1 := .T.
		ElseIf VerCGC(cCgcSA1) .And. cCgcSA1 <> "00000000000000"
			lOkCGC := .T.
			DbSelectArea("SA1")
			DbSetOrder(3)
			DbGoTop()
			If DbSeek(xFilial("SA1")+cCgcSA1) .And. SubStr(xBuffer,1,1) <> "A"
				lAtuSA1 := .F.      //Se encontrou o CGC despreza
			Else
				lAtuSA1 := .T.      //Se nao encontrou grava
			EndIf
		ElseIf cCgcSA1 == "00000000000000"
			lAtuSA1 := .T.
		Else
			lAtuSA1 := .T.
		EndIf
	EndIf
EndIf


If lAtuSA1
/*
   DbSelectArea("SA1")
   DbSetOrder(1)
   DbGoBottom()
	nCodSA1 := StrZero(Val(SA1->A1_COD) + 1,6)  //Guarda ultimo codigo cadastrado
*/
  	
	DbselectArea("SA1")
//	DbSetOrder(7)
	DbOrderNickName("KEXSA12")			
	DbGoTop()
	If DbSeek(xFilial("SA1")+SubStr(xBuffer,02,10))
	   nCodSA1 := SA1->A1_COD
		If SubStr(xBuffer,1,1) =="A"
		   lAltSA1 := .T.
		EndIf
		RecLock("SA1",.F.)		
/*		
	Else
		RecLock("SA1",.T.)
	EndIf
*/
	ElseIf AllTrim(SubStr(xBuffer,02,10)) = "999999"
		DbSetOrder(1)
		DbGoTop()
	   If DbSeek(xFilial("SA1")+"999999")
	   	RecLock("SA1",.F.)		
	   	nCodSA1 := "999999"
	   Else
	      RecLock("SA1",.T.)
			nCodSA1 := "999999"   			
	   EndIf
	Else
	   // Se a base estiver normalizada, utiliza o codigo do bisnet para o codigo do cliente
	   IF lNorm

	      _cAux := AllTrim(SubStr(xBuffer,02,10)) // Codigo do Bisnet
	      IF LEN(_cAux) > TamSX3("A1_COD")[1]                                                                  
	         lGetSX8SA1 := .T.
	         nCodSA1    := GetSX8Num("SA1","A1_COD")
	         nCodSA1    := AjustaCod(nCodSA1)
	         MsgAlert(OemToAnsi(STR0075)+ALLTRIM(SUBSTR(xBuffer,12,40))+OemToAnsi(STR0076)+_cAux+OemToAnsi(STR0077)+;
	                  nCodSA1+OemToAnsi(STR0078)) // "O cliente " // " teve seu codigo " // " substituido por " // " devido incompatibilidade no tamanho do campo."
	      ELSE
	         lGetSX8SA1 := .F.
	         nCodSA1    := STRZERO(VAL(_cAux),TamSX3("A1_COD")[1])
	      ENDIF

	   ELSE // Caso contrario, gera codigo sequencial pelo SXE 
   	   lGetSX8SA1 := .T.
		   nCodSA1 := GetSX8Num("SA1","A1_COD")
		   nCodSA1 := AjustaCod(nCodSA1)
	   ENDIF
	   
		RecLock("SA1",.T.)
	EndIf
	
	SA1->A1_CLIBIS  := SubStr(xBuffer,02,10)  
	SA1->A1_CGCBIS  := SubStr(xBuffer,136,20)
	SA1->A1_DIAFIXO := IIF(nCodSA1="999999","",SubStr(xBuffer,319,02))
	SA1->A1_FATBAT  := IIF(nCodSA1="999999","N",IIF(SubStr(xBuffer,311,01)="1","S","N"))
	SA1->A1_FILIAL  := xFilial("SA1")
	SA1->A1_COD     := nCodSA1 //Gravando numero sequencial
	SA1->A1_LOJA    := "01"
	SA1->A1_NOME    := IIF(Empty(SubStr(xBuffer,12,40)),".",SubStr(xBuffer,12,40))
	SA1->A1_NREDUZ  := IIF(Empty(SubStr(xBuffer,275,20)),SubStr(SA1->A1_NOME,1,20),SubStr(xBuffer,275,20)) 
	SA1->A1_ATIVIDA := "00001"
	
	If     cPaisLoc == "CHI"		    //Chile
		   SA1->A1_TIPO    := "A"			
	ElseIf cPaisLoc $ ("MEX|VEN|GUA|NIC") //Mexico - Venezuela - Guatemala - Nicaragua
		   SA1->A1_TIPO    := "1"						
	ElseIf cPaisLoc == "SAL"		    //El Salvador
			SA1->A1_TIPO    := "2"	   
	Else	                            //Brasil
		   SA1->A1_TIPO    := "F"			
	EndIf
			
	SA1->A1_END     := IIF(Empty(SubStr(xBuffer,61,25)),".",SubStr(xBuffer,61,25))  
	SA1->A1_MUN     := IIF(Empty(SubStr(xBuffer,111,15)),".",SubStr(xBuffer,111,15)) //CAMPO TRUNCADO
	SA1->A1_EST     := IIF(Empty(SubStr(xBuffer,303,02)),SM0->M0_ESTCOB,SubStr(xBuffer,303,02))
	SA1->A1_BAIRRO  := SubStr(xBuffer,86,25)  
	cCepSA1 := SubStr(xBuffer,52,9)
	cCepSA1 := AllTrim(StrTran(cCepSA1,"-","")) //Elimina "-" do CEP
	SA1->A1_CEP     := cCepSA1
	SA1->A1_TEL     := IIF(Val(SubStr(xBuffer,196,13))==0,"",AllTrim(SubStr(xBuffer,196,13)))
	SA1->A1_FAX     := IIF(Val(SubStr(xBuffer,196,13))==0,"",AllTrim(SubStr(xBuffer,196,13)))
	SA1->A1_ENDCOB  := SubStr(xBuffer,61,25)  
	SA1->A1_ENDENT  := SubStr(xBuffer,61,25)  
	SA1->A1_ENDREC  := SubStr(xBuffer,61,25)  
	SA1->A1_CGC     := IIF(lOkCGC,cCgcSA1,"")
	SA1->A1_INSCR   := AllTrim(SubStr(xBuffer,156,18))  
	SA1->A1_INSCRM  := AllTrim(SubStr(xBuffer,176,18))	 
	SA1->A1_TPFRET  := "F"
	nDescSA1 := Val(SubStr(xBuffer,256,01)+"1") * Val(SubStr(xBuffer,250,06))
	If nDescSA1 < 0    //Verifica se desconto esta negativo
	   nDescSA1 := 0
	ElseIf nDescSA1 >= 100.00   //Acerta para tamanho padrao do SIGA
	   nDescSA1 := 99
	EndIF   
	SA1->A1_RISCO   := "A"
	nLcSA1 := Val(SubStr(xBuffer,274,01)+"1") * Val(SubStr(xBuffer,260,14))  
	If nLcSA1 < 0
	   nLcSA1 := 0
	EndIf
	If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
		SA1->A1_DESC    := Round(nDescSA1,nDecs)
		SA1->A1_LC      := Round(nLcSA1	,nDecs)
	Else 			//Brasil
		SA1->A1_DESC    := nDescSA1 
		SA1->A1_LC      := nLcSA1	 		
	EndIf
	SA1->A1_CLASSE  := "A"
	If !lAltSA1
		SA1->A1_ULTCOM  := CtoD( SubStr(xBuffer,301,02)+"/"+SubStr(xBuffer,299,02)+"/"+SubStr(xBuffer,295,04) ) 
		nSalSA1 := (Val(SubStr(xBuffer,231,01)+"1") * Val(SubStr(xBuffer,214,17))) + (Val(SubStr(xBuffer,249,01)+"1") * Val(SubStr(xBuffer,232,17)))
		If nSalSA1 < 0
		   //Gerar NCC para o Cliente	   	   
		   lOkNCC := .T.
		ElseIf nSalSA1 > 0
		   //Gerar titulo a receber com base no A1_DIAFIXO
		   lOkTit := .T.
		EndIf
		If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
			SA1->A1_SALDUP  := Round(nSalSA1,nDecs)
		Else		//Brasil
			SA1->A1_SALDUP  := nSalSA1
		Endif
	EndIf
	SA1->A1_BAIRROC := SubStr(xBuffer,86,20)  //CAMPO TRUNCADO
	SA1->A1_CEPC    := cCepSA1
	SA1->A1_MUNC    := SubStr(xBuffer,111,15) //CAMPO TRUNCADO
	SA1->A1_ESTC    := SubStr(xBuffer,303,02)
	SA1->A1_BAIRROE := SubStr(xBuffer,86,20)  //CAMPO TRUNCADO
	SA1->A1_CEPE    := cCepSA1
	SA1->A1_MUNE    := SubStr(xBuffer,111,15) //CAMPO TRUNCADO
	SA1->A1_ESTE    := SubStr(xBuffer,303,02)
	SA1->A1_PAIS    := ""      
	SA1->A1_ROTA    := SubStr(xBuffer,305,03)
	MsUnlock()
	If lGetSX8SA1
		ConfirmSX8()
	EndIf
	nCodSA1 := Val(nCodSA1) + 1
	nRegSA1 := nRegSA1 + 1
EndIf

If lOkNCC .And. !lAltSA1 .And. SubStr(xBuffer,01,01) == "C"    //Gera NCC se nao for alteracao
   GravaNCC(Abs(SA1->A1_SALDUP))
ElseIf lOkTit .And. !lAltSA1 .And. SubStr(xBuffer,01,01) == "C" //Gera Titulo a receber se nao for alteracao
	GravaTit(SA1->A1_SALDUP)
EndIf 	   

nRegs := nRegSA1

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GravaSA2	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 02.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar os dados de fornecedores no SA2		  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaSA2()	

Local cCepSA2  := ""
Local cCgcSA2  := "", lOkCGC := .F., lAtuSA2 := .F., lGetSX8SA2 := .F.
Local _cAux    := "" 

If SubStr(xBuffer,1,1) == "D"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0055+SubStr(xBuffer,02,10)+" - "+SubStr(xBuffer,12,40)} )
   						  //"Nao serao apagados os dados do Fornecedor := "
	EndIf   						  
	Return
EndIf	
If Upper(AllTrim(cImpBis)) == "N" .And. SubStr(xBuffer,1,1) == "C"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0054+SubStr(xBuffer,02,10)+" - "+SubStr(xBuffer,12,40)} )
	EndIf	   
	Return
EndIf

cCgcSA2 := SubStr(xBuffer,162,20)
cCgcSA2 := StrTran(cCgcSA2,".","")
cCgcSA2 := StrTran(cCgcSA2,"-","")
cCgcSA2 := StrTran(cCgcSA2,"/","")
cCgcSA2 := StrTran(cCgcSA2,"\","")
cCgcSA2 := AllTrim(cCgcSA2)

If lNorm		//Verifica se a base esta Normalizada
	DbSelectArea("SA2")
//	DbsetOrder(6)
	DbOrderNickName("KEXSA21")			
	If !DbSeek(xFilial("SA2")+SubStr(xBuffer,2,10))
		lOkCGC := .T.
		lAtuSA2 := .T.
	Else
		lAtuSA2 := .F.
	Endif
Else
	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
		If Empty(cCgcSA2)
			cCgcSA2 := "00000000000000"
		Endif
		//Nao havera validacao do RUT
		If cCgcSA2 <> "00000000000000"
			lOkCGC := .T.
			DbSelectArea("SA2")
			DbSetOrder(3)
			DbGoTop()
			If DbSeek(xFilial("SA2")+cCgcSA2) .And. SubStr(xBuffer,1,1) <> "A"
				lAtuSA2 := .F.
			Else
				lAtuSA2 := .T.
			EndIf
		ElseIf cCgcSA2 == "00000000000000"
			lAtuSA2 := .T.
		Else
			lAtuSA2 := .T.
		EndIf
	Else    		//Brasil
		If VerCGC(cCgcSA2) .And. cCgcSA2 <> "00000000000000"
			lOkCGC := .T.
			DbSelectArea("SA2")
			DbSetOrder(3)
			DbGoTop()
			If DbSeek(xFilial("SA2")+cCgcSA2) .And. SubStr(xBuffer,1,1) <> "A"
				lAtuSA2 := .F.
			Else
				lAtuSA2 := .T.
			EndIf
		ElseIf cCgcSA2 == "00000000000000"
			lAtuSA2 := .T.
		Else
			lAtuSA2 := .T.
		EndIf
	Endif
Endif


If lAtuSA2
/*
   DbSelectArea("SA2")
   DbSetOrder(1)
   DbGoBottom()
	nCodSA2 := StrZero(Val(SA2->A2_COD) + 1,6)
*/	
	DbSelectArea("SA2")
//	DbSetOrder(6)
	DbOrderNickName("KEXSA21")			
	DbGoTop()
	If DbSeek(xFilial("SA2")+SubStr(xBuffer,2,10))
	   nCodSA2 := SA2->A2_COD
		RecLock("SA2",.F.)
	Else
		   // Verifica se a base esta normaliza e utiliza o proprio codigo do bisnet
	   IF lNorm

	      _cAux := ALLTRIM(SubStr(xBuffer,2,10))
	      IF LEN(_cAux) > TamSX3("A2_COD")[1]
				lGetSX8SA2 := .T.
			   nCodSA2 := GetSX8Num("SA2","A2_COD")
	         MsgAlert(OemToAnsi(STR0079)+ALLTRIM(SUBSTR(xBuffer,12,40))+OemToAnsi(STR0076)+_cAux+OemToAnsi(STR0077)+;
	                  nCodSA2+OemToAnsi(STR0078)) // "O fornecedor " // " teve seu codigo " // " substituido por " // " devido incompatibilidade no tamanho do campo."
	      ELSE
	         lGetSX8SA2 := .F.
	         nCodSA2 := STRZERO(VAL(_cAux),TamSX3("A2_COD")[1])
	      ENDIF
	      
	   ELSE            
		  lGetSX8SA2 := .T.
	      lnCodSA2 := GetSX8Num("SA2","A2_COD")
	   ENDIF
	    
		RecLock("SA2",.T.)
	EndIf	
	SA2->A2_FORBIS  := SubStr(xBuffer,2,10)
	SA2->A2_CGCBIS  := SubStr(xBuffer,162,20)
	SA2->A2_FILIAL  := xFilial("SA2")
	SA2->A2_COD     := nCodSA2 //Gravando numero sequencial
	SA2->A2_LOJA    := "01"
	SA2->A2_NOME    := IIF(Empty(SubStr(xBuffer,12,40)),".",SubStr(xBuffer,12,40))  
	SA2->A2_NREDUZ  := SubStr(SA2->A2_NOME,1,20)
	SA2->A2_END     := IIF(Empty(SubStr(xBuffer,52,25)),".",SubStr(xBuffer,52,25))  
	SA2->A2_BAIRRO  := SubStr(xBuffer,77,25)  		
	SA2->A2_MUN     := IIF(Empty(SubStr(xBuffer,102,15)),".",SubStr(xBuffer,102,15)) //CAMPO TRUNCADO
	SA2->A2_EST     := SM0->M0_ESTCOB   //NAO TEM NO BISNET		
	cCepSA2 := SubStr(xBuffer,127,09)
	cCepSA2 := AllTrim(StrTran(cCepSA2,"-",""))
	SA2->A2_CEP     := cCepSA2
	SA2->A2_CGC     := IIF(lOkCGC,cCgcSA2,"")	    
	If cPaisLoc == "BRA"              // Brasil
		SA2->A2_TIPO    := "J"
	ElseIf cPaisLoc == "CHI"          // Chile
		SA2->A2_TIPO    := "A"
	ElseIf cPaisLoc $ ("MEX|VEN|GUA|NIC") // Mexico - Venezuela - Guatemala - Nicaragua
		SA2->A2_TIPO    := "1"
	ElseIf cPaisLoc == "SAL"          // El Salvador
		SA2->A2_TIPO    := "1"
	EndIf		
	SA2->A2_TEL     := IIF(Val(SubStr(xBuffer,136,13))==0,"",AllTrim(SubStr(xBuffer,136,13)))
	SA2->A2_INSCR   := AllTrim(SubStr(xBuffer,182,18))		
	SA2->A2_INSCRM  := AllTrim(SubStr(xBuffer,202,18))		
	SA2->A2_RISCO   := "A"
	SA2->A2_ULTCOM  := CtoD( SubStr(xBuffer,160,02)+"/"+SubStr(xBuffer,158,02)+"/"+SubStr(xBuffer,154,04) ) 
	SA2->A2_TIPORUR := "J"
	SA2->A2_STATUS  := "1"
	SA2->A2_GRUPO   := "TER"
	SA2->A2_COMI_SO := "1"
	MsUnlock()	
	If lGetSX8SA2
		ConfirmSX8()
	EndIf
	nCodSA2 := Val(nCodSA2) + 1	
	nRegSA2 := nRegSA2 + 1
EndIf

nRegs := nRegSA2

Return		
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GravaSA3	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 02.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar os dados de vendedores no SA3		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaSA3()

Local nComisKC := 0,nComisKS := 0,nComisKP := 0

If SubStr(xBuffer,1,1) == "D"
	If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0056+SubStr(xBuffer,02,03)+" - "+SubStr(xBuffer,10,40)} )
   						//"Nao serao apagados os dados do Vendedor := "
	EndIf   						
	Return
EndIf	
If Upper(AllTrim(cImpBis)) == "N" .And. SubStr(xBuffer,1,1) == "C"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0054+SubStr(xBuffer,02,03)+" - "+SubStr(xBuffer,10,40)} )
	EndIf	   
	Return
EndIf

DbSelectArea("SA3")
DbSetOrder(1)
If DbSeek(xFilial("SA3")+SubStr(xBuffer,02,03))
	RecLock("SA3",.F.)
Else
	RecLock("SA3",.T.)
EndIf	
SA3->A3_FILIAL  := xFilial("SA3")
SA3->A3_COD     := SubStr(xBuffer,02,03)
SA3->A3_NOME    := IIF(Empty(SubStr(xBuffer,10,40)),".",SubStr(xBuffer,10,40))
SA3->A3_NREDUZ  := SubStr(SA3->A3_NOME,1,15)
SA3->A3_GERASE2 := "S"
SA3->A3_FRETE   := "N"
SA3->A3_ICM     := "N"
SA3->A3_IPI     := "N"
SA3->A3_ICMSRET := "S"
SA3->A3_ACREFIN := "N"
SA3->A3_TIPO    := "I"
SA3->A3_GEREN   := ""
SA3->A3_DDD     := "F"
nComisKC := Val(SubStr(xBuffer,70,01)+"1") * Val(SubStr(xBuffer,64,06))
If nComisKC < 0
	nComisKC := 0
ElseIf nComisKC >= 100.00
   nComisKC := 99.99
EndIf
nComisKS := Val(SubStr(xBuffer,63,01)+"1") * Val(SubStr(xBuffer,57,06))
If nComisKS < 0
	nComisKS := 0
ElseIf nComisKS >= 100.00
   nComisKS := 99.99
EndIf
nComisKP := Val(SubStr(xBuffer,56,01)+"1") * Val(SubStr(xBuffer,50,06))
If nComisKP < 0
	nComisKP := 0
ElseIf nComisKP >= 100.00
   nComisKP := 99.99
EndIf
SA3->A3_COMIS   := nComisKP
SA3->A3_COMISKC := nComisKC	  
SA3->A3_COMISKS := nComisKS	  
SA3->A3_COMISKP := nComisKP	  
MsUnlock()	
nRegSA3 := nRegSA3 + 1
nRegs := nRegSA3

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GravaSAE	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 02.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar os dados de cartoes de credito no SAE   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaSAE()

Local nTaxSAE := 0

If SubStr(xBuffer,1,1) == "D"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0057+SubStr(xBuffer,02,03)+" - "+SubStr(xBuffer,05,30)} )
   						//"Nao serao apagados os dados do Cartao de Credito := "
	EndIf   						
	Return
EndIf	
If Upper(AllTrim(cImpBis)) == "N" .And. SubStr(xBuffer,1,1) == "C"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0054+SubStr(xBuffer,02,03)+" - "+SubStr(xBuffer,05,30)} )
	EndIf	   
	Return
EndIf

DbSelectArea("SAE")
DbSetOrder(1)
If DbSeek(xFilial("SAE")+SubStr(xBuffer,02,03))
	RecLock("SAE",.F.)
Else
	RecLock("SAE",.T.)
EndIf
SAE->AE_FILIAL  := xFilial("SAE")
SAE->AE_COD     := SubStr(xBuffer,02,03)
SAE->AE_DESC    := IIF(Empty(SubStr(xBuffer,05,30)),".",SubStr(xBuffer,05,30))
nTaxSAE := Val(SubStr(xBuffer,72,01)+"1") * Val(SubStr(xBuffer,66,06))
If nTaxSAE < 0
	nTaxSAE := 0
ElseIf nTaxSAE >= 100.00
   nTaxSAE := 99.99
EndIf
SAE->AE_TAXA    := nTaxSAE		  
SAE->AE_VENCTO  := 30
SAE->AE_TIPO    := "CC"
SAE->AE_FINPRO  := "N"
SAE->AE_DIAS    := 0
MsUnlock()
nRegSAE := nRegSAE + 1
nRegs := nRegSAE

//Grava a Administradora no cadastro de clientes
DbSelectArea("SA1")
DbSetOrder(1)
If !DbSeek(xFilial("SA1")+SubStr(xBuffer,02,03)+Space(3)+"01")
   RecLock("SA1",.T.)
   SA1->A1_COD    := SAE->AE_COD
   SA1->A1_LOJA   := "01"
   SA1->A1_NOME   := SAE->AE_DESC
   SA1->A1_NREDUZ := SubStr(SAE->AE_DESC,01,20)
	If cPaisLoc == "CHI"				     //Chile
		   SA1->A1_TIPO    := "A"
	ElseIf cPaisLoc $ ("MEX|VEN|GUA|NIC") //Mexico - Venezuela - Guatemala - Nicaragua
		   SA1->A1_TIPO    := "1"
	ElseIf cPaisLoc == "SAL"		    //El Salvador
			SA1->A1_TIPO    := "2"
	Else									    //Brasil
		   SA1->A1_TIPO    := "F"
	EndIf
   MsUnlock()
Else		//Se ja existir este codigo grava no arquivo de log
	If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0073+SubStr(xBuffer,02,03)+" - "+STR0074} )
   						//"Ja existe o codigo da administradora : "    ###      " no cadastro de clientes"
	EndIf   						
EndIf

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GravaSB1	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 02.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar os dados de estoque no SB1,SB0,SB2,SB9, ³±±
±±³		    ³ e codigo de barras SLK.											     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaSB1()

Local nPIcmSB1 := 0,nIpiSB1  := 0,nIssSB1  := 0,nPrv1SB1  := 0
Local nEminSB1 := 0,nUprcSB1 := 0,nPesoSB1 := 0,nLeSB1    := 0
Local nLmSB1   := 0,nComiSB1 := 0,nDesSB1  := 0,nPrTmpSB0 := 0
Local cCm1SB2  := 0,cB1Prod  := "",cGrupo := "     ",cDePara   := "  "
Local cLocPad  := "  "

If SubStr(xBuffer,1,1) == "D"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0058+SubStr(xBuffer,05,10)+" - "+SubStr(xBuffer,41,30)} )
   						//"Nao serao apagados os dados do Produto := "
	EndIf   						
	Return
EndIf	
If Upper(AllTrim(cImpBis)) == "N" .And. SubStr(xBuffer,1,1) == "C"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0054+SubStr(xBuffer,05,10)+" - "+SubStr(xBuffer,41,30)} )
	EndIf	   
	Return
EndIf

dbSelectArea("SA2")  //Posiciona cadastro de Fornecedores
//dbSetOrder(6)
DbOrderNickName("KEXSA21")			
dbGoTop()             
DbSeek(xFilial("SA2")+SubStr(xBuffer,134,10))

DbSelectArea("SBM")  //Posiciona no cadastro Grupo de Produtos
//DbSetOrder(3)
DbOrderNickName("KEXSBM1")			
DbGoTop()
If DbSeek(xFilial("SBM")+SubStr(xBuffer,15,05))
	cGrupo := SBM->BM_GRUPO
Else      //"Grupo nao cadastrado : "+SubStr(xBuffer,15,05)+" - no Produto : "
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0070+SubStr(xBuffer,15,05)+STR0071+SubStr(xBuffer,05,10)+" - "+SubStr(xBuffer,41,30)} )	
	EndIf	   
EndIf

DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("PD4")+SubStr(xBuffer,02,03))
   cDePara := PD4->PD4_EMPRES
   cLocPad := PD4->PD4_LOCPAD
EndIf

//Grava no cadastro de produtos
DbSelectArea("SB1")
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("SB1")+SubStr(xBuffer,05,10))
	RecLock("SB1",.F.)             
Else
	RecLock("SB1",.T.)             
EndIf
// A filial do SB1 sera compartilhada
SB1->B1_FILIAL  := xFilial("SB1")			
SB1->B1_COD     := SubStr(xBuffer,05,10)
SB1->B1_DESC    := SubStr(xBuffer,41,30)  //CAMPO TRUNCADO
SB1->B1_TIPO    := "PA"  						//DEFINIDO COM PA INICIALMENTE
SB1->B1_UM      := IIF(Empty(SubStr(xBuffer,81,02)),"UN",Upper(SubStr(xBuffer,81,02)))
SB1->B1_LOCPAD  := "01"
SB1->B1_GRUPO   := cGrupo     //Grava correspondente do SBM (Grupo de Produtos)
If cPaisLoc == "CHI"		//Chile
		If Upper(SubStr(xBuffer,493,01)) == "S"  //Servico
			SB1->B1_TS      := IIf(GetMV("MV_TESSAI")=="501","503","504")
			SB1->B1_TE      := IIf(GetMV("MV_TESENT")=="001","003","004")
		Else		                                //Produto
			SB1->B1_TS      := GetMV("MV_TESSAI")
			SB1->B1_TE      := GetMV("MV_TESENT")
		EndIf		
ElseIf	cPaisLoc == "MEX"		                 //Mexico
		If Upper(SubStr(xBuffer,493,01)) == "S"  //Servico
			SB1->B1_TS      := "509"
			SB1->B1_TE      := "002"		
		Else		                                //Produto
			SB1->B1_TS      := "508"
			SB1->B1_TE      := "001"		
		EndIf			
ElseIf   cPaisLoc $ ("VEN|SAL|GUA|NIC")		        //Venezuela - El Salvador - Guatemala - Nicaragua
		If Upper(SubStr(xBuffer,493,01)) == "S"  //Servico
			SB1->B1_TS      := "502"
			SB1->B1_TE      := "002"		
		Else		                                //Produto
			SB1->B1_TS      := "501"
			SB1->B1_TE      := "001"		
		EndIf					
Else	//Brasil
		If Upper(SubStr(xBuffer,493,01)) == "M"
			nPIcmSB1 := Val(SubStr(xBuffer,125,01)+"1") * Val(SubStr(xBuffer,119,06))
			If nPIcmSB1 < 0
				nPIcmSB1 := 0
			ElseIf nPIcmSB1 >= 100.00
				nPIcmSB1 := 99.99
			EndIf
			If nPIcmSB1 <> nValIcm    //Verifica se aliquota do produto e diferente do Estado
				SB1->B1_PICM    := nPIcmSB1	   //Se for grava no produto
			Else
				SB1->B1_PICM    := 0				//Se nao for grava 0.00
			EndIf
		EndIf
		nIpiSB1 := Val(SubStr(xBuffer,132,01)+"1") * Val(SubStr(xBuffer,126,06))
		If nIpiSB1 < 0
			nIpiSB1 := 0
		ElseIf nIpiSB1 >= 100.00
			nIpiSB1 := 99.99
		EndIf
		SB1->B1_IPI     := nIpiSB1
		If Upper(SubStr(xBuffer,493,01)) == "S"
			nIssSB1 := Val(SubStr(xBuffer,125,01)+"1") * Val(IIF(SubStr(xBuffer,493,01)=="S",SubStr(xBuffer,119,06),"0"))
			If nIssSB1 < 0
				nIssSB1 := 0
			ElseIf nIssSB1 >= 100
				nIssSB1 := 99
				//	Else
				//   nIssSB1 := Int(nIssSB1)   - ALterar campo do SB1
			EndIf
			
			SB1->B1_ALIQISS := nIssSB1
			/*     Precisa alterar a estrutura do SB1->B1_ALIQISS
			If nIssSB1 <> nAliqISS         //Verifica se aliquota do produto e diferente do Estado
			SB1->B1_ALIQISS := nIssSB1 	 //Se for grava no produto
			Else
			SB1->B1_ALIQISS := 0          //Se nao fro grava 0
			EndIf
			*/
		EndIf
		SB1->B1_CODISS  := ""
		
		If Upper(SubStr(xBuffer,493,01)) == "S"
			SB1->B1_TS      := "511"      
		Else
			SB1->B1_TS      := "512"
		EndIf
	
		SB1->B1_TE      := "001"		
EndIf		
SB1->B1_IMPZFRC := ""
SB1->B1_SEGUM   := ""
SB1->B1_TIPCONV := ""
nPrv1SB1 := Val(SubStr(xBuffer,182,01)+"1") * Val(SubStr(xBuffer,167,15))
If nPrv1SB1 < 0
	nPrv1SB1 := 0
EndIf
If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
	SB1->B1_PRV1    := Round(nPrv1SB1,nDecs)
Else		 //Brasil
	SB1->B1_PRV1    := nPrv1SB1	  
EndIf
nEminSB1 := Val(SubStr(xBuffer,349,01)+"1") * Val(SubStr(xBuffer,337,12))  
If nEminSB1 < 0
	nEminSB1 := 0
EndIf
SB1->B1_EMIN    := nEminSB1
nUprcSB1 := Val(SubStr(xBuffer,310,01)+"1") * Val(SubStr(xBuffer,298,12))
If nUprcSB1 < 0
	nUprcSB1 := 0
EndIf
SB1->B1_UPRC    := nUprcSB1 
SB1->B1_UCOM    := CtoD(SubStr(xBuffer,434,02)+"/"+SubStr(xBuffer,432,02)+"/"+SubStr(xBuffer,428,04) ) 
nPesoSB1 := Val(SubStr(xBuffer,118,01)+"1") * Val(SubStr(xBuffer,107,11))
If nPesoSB1 < 0
	nPesoSB1 := 0
EndIf
SB1->B1_PESO    := nPesoSB1	  
SB1->B1_TIPE    := "D"
nLeSB1 := Val(SubStr(xBuffer,375,01)+"1") * Val(SubStr(xBuffer,363,12)) 
If nLeSB1 < 0 
	nLeSB1 := 0
EndIf
SB1->B1_LE      := nLeSB1
nLmSB1 := Val(SubStr(xBuffer,375,01)+"1") * Val(SubStr(xBuffer,363,12)) 
If nLmSB1 < 0
	nLmSB1 := 0
EndIf
SB1->B1_LM      := nLmSB1
SB1->B1_PROC    := SA2->A2_COD  
SB1->B1_LOJPROC := "01"
SB1->B1_QB      := 01
nComiSB1 := Val(SubStr(xBuffer,256,01)+"1") * Val(SubStr(xBuffer,250,06))
If nComiSB1 < 0
	nComiSB1 := 0
ElseIf nComiSB1 >= 100.00
   nComiSB1 := 99.99
EndIf
SB1->B1_COMIS   := nComiSB1  
SB1->B1_ESPECIF := Upper(SubStr(xBuffer,133,01))
SB1->B1_PERMPRO := Upper(SubStr(xBuffer,164,1))
nDesSB1 := Val(SubStr(xBuffer,492,01)+"1") * Val(SubStr(xBuffer,486,06))
If nDesSB1 < 0
	nDesSB1 := 0
ElseIf nDesSB1 >= 100.00
   nDesSB1 := 99.99
EndIf
SB1->B1_DESCMAX := nDesSB1		  
SB1->B1_MARKUP  := Val(SubStr(xBuffer,249,01)+"1") * Val(SubStr(xBuffer,243,06)) 
cB1Prod := Upper(SubStr(xBuffer,133,01))
If cB1Prod == "T" .Or. cB1Prod == "O" .Or. cB1Prod == "A"
	cB1Prod := "S"
ElseIf cB1Prod == "K"
	cB1Prod := "P"
EndIf
SB1->B1_PROD    := cB1Prod
MsUnlock()
nRegSB1 := nRegSB1 + 1

//Grava no arquivo de codigo de barras
If !Empty(SubStr(xBuffer,20,13))
	DbSelectArea("SLK")
	DbSetOrder(1)
	DbGoTop()
	If DbSeek(xFilial("SLK")+SubStr(xBuffer,20,13))
		RecLock("SLK",.F.)
	Else
		RecLock("SLK",.T.)
	EndIf
	SLK->LK_FILIAL := xFilial("SLK")
	SLK->LK_CODBAR := SubStr(xBuffer,20,13)
	SLK->LK_CODIGO := SubStr(xBuffer,05,10)
	SLK->LK_QUANT  := 1
	MsUnlock()
	nRegSLK := nRegSLK + 1
EndIf

//Grava na tabela de precos
DbSelectArea("SB0")
DbSetOrder(1)
DbGoTop()
If DbSeek(cDePara+SubStr(xBuffer,05,10))
	RecLock("SB0",.F.)
Else
	RecLock("SB0",.T.)
EndIf	
SB0->B0_FILIAL  := cDePara  
SB0->B0_COD     := SubStr(xBuffer,05,10)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ No Chile o Preco 1 deve ser o preco com IVA e o Preco 2 com IVC,		³
//³ portanto no arquivo de importacao o preco deve seguir esta ordem.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SB0->B0_PRV1    := nPrv1SB1	 
nPrv2SB0 := Val(SubStr(xBuffer,200,01)+"1") * Val(SubStr(xBuffer,185,15))
If nPrv2SB0 < 0
	nPrv2SB0 := 0
EndIf
SB0->B0_PRV2    := nPrv2SB0		
nPrtmpSB0 := Val(SubStr(xBuffer,234,1)+"1") * Val(SubStr(xBuffer,220,14))
If nPrTmpSB0 < 0
	nPrTmpSB0 := 0
EndIf
SB0->B0_PRTMP1 := nPrTmpSB0	  
SB0->B0_DATMP1 := CtoD(SubStr(xBuffer,241,02)+"/"+SubStr(xBuffer,239,02)+"/"+SubStr(xBuffer,235,04) ) 
MsUnlock()
nRegSB0 := nRegSB0 + 1

//Grava nos saldos em estoque
DbSelectArea("SB2")
DbSetOrder(1)
DbGoTop()
If !DbSeek(cDePara+SubStr(xBuffer,05,10)+cLocPad)
	RecLock("SB2",.T.)
	SB2->B2_FILIAL  := cDePara 
	SB2->B2_COD     := SubStr(xBuffer,05,10)
//	SB2->B2_DPROD   := SubStr(xBuffer,41,30)  //CAMPO TRUNCADO	NAO CRIADO NO SIGALOJA
	SB2->B2_LOCAL   := cLocPad
	SB2->B2_QATU    := Val(SubStr(xBuffer,323,01)+"1") * Val(SubStr(xBuffer,311,12))
	nCm1SB2 := Val(SubStr(xBuffer,260,14))
	If nCm1SB2 < 0
		nCm1SB2 := 0
	EndIf
	SB2->B2_CM1     := nCm1SB2  
	SB2->B2_VATU1   := IIF(SB2->B2_QATU<0,0,SB2->B2_QATU * SB2->B2_CM1)
	SB2->B2_USAI    := CtoD(SubStr(xBuffer,426,02)+"/"+SubStr(xBuffer,424,02)+"/"+SubStr(xBuffer,420,04) ) 
	MsUnlock()
	nRegSB2 := nRegSB2 + 1
EndIf

//Grava no saldo inicial
DbSelectArea("SB9")
DbSetOrder(1)
DbGoTop()
If !DbSeek(cDePara+SubStr(xBuffer,05,10)+cLocPad)
	RecLock("SB9",.T.)
	SB9->B9_FILIAL  := cDePara  
	SB9->B9_COD     := SubStr(xBuffer,05,10)
	SB9->B9_LOCAL   := cLocPad 
	SB9->B9_DATA    := CTOD("")
	SB9->B9_QINI    := Val(SubStr(xBuffer,323,01)+"1") * Val(SubStr(xBuffer,311,12))
	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
		SB9->B9_VINI1   := Round(IIF(SB2->B2_QATU<0,0,SB2->B2_QATU * SB2->B2_CM1)	,nDecs)
	Else		//Brasil
		SB9->B9_VINI1   := IIF(SB2->B2_QATU<0,0,SB2->B2_QATU * SB2->B2_CM1)
	EndIf
	MsUnlock()
	nRegSB9 := nRegSB9 + 1
EndIf

nRegs := nRegSB1

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GravaPA1	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 02.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar os dados de envelopes no PA1 e PA2      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaPA1()

Local nVruniPA2 := 0, nSinalPA1  := 0   ,cStatus := ""
Local cDePara   := "  " ,cLocPad  := "  ",lOkPA1 := .F.
Local cCliEnv   := ""   , cTel    := ""  ,cStHisto := "",cVend := ""
Local dDatInc   := CtoD(SubStr(xBuffer,30,02)+"/"+SubStr(xBuffer,28,02)+"/"+SubStr(xBuffer,24,04) ) 
Local dDatPrev  := CtoD(SubStr(xBuffer,199,02)+"/"+SubStr(xBuffer,197,02)+"/"+SubStr(xBuffer,193,04) ) 
Private cEnvelo  := StrZero(Val(SubStr(xBuffer,18,06)),10)			//+"    "
Private cNotaPA2 := ""

If dDatInc = CtoD("00/00/00") .Or. dDatInc = CtoD("  /  /  ")
	dDatInc := dDataBase
EndIf

If dDatPrev = CtoD("00/00/00") .Or. dDatInc = CtoD("  /  /  ")
	dDatPrev := dDataBase
EndIf

dbSelectArea("SA1")  //Posiciona no cadastro de cliente
//dbSetOrder(7)
DbOrderNickName("KEXSA12")			
dbGoTop()             
If DbSeek(xFilial("SA1")+SubStr(xBuffer,08,10))  //Se nao encontrar o cliente utilizar o 999999
	If Empty(SubStr(xBuffer,50,14))
	   cTel := SA1->A1_TEL
	Else
		cTel := AllTrim(SubStr(xBuffer,50,14))
	EndIf
	cCliEnv := SA1->A1_COD
Else
	DbGoTop()
	DbSeek(xFilial("SA1")+"999999    ")
	cCliEnv := "999999"	
EndIf

DbSelectArea("SA3")  //Posiciona no cadastro de vendedores
DbSetOrder(1)
If DbSeek(xFilial("SA3")+SubStr(xBuffer,82,03)) //Se nao encontrar o vendedor utiliza 000001
	cVend := SA3->A3_COD
Else
	cVend := "000001"
EndIf

DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("PD4")+SubStr(xBuffer,05,03))
   cDePara := PD4->PD4_EMPRES
   cLocPad := PD4->PD4_LOCPAD
EndIf

DbSelectArea("PA2")
DbSetOrder(1)

If DbSeek(cDePara+cEnvelo+SA1->A1_COD+SA1->A1_LOJA)
	RecLock("PA2",.F.)
Else
	RecLock("PA2",.T.)
EndIf
PA2->PA2_FILIAL := cDePara 
PA2->PA2_ENVELO := StrZero(Val(SubStr(xBuffer,18,06)),10)
PA2->PA2_ITEM   := "01"
PA2->PA2_PRODUT := "SERVICO BISNET" 
PA2->PA2_QUANT  := 1
nVrUniPA2 := Val(SubStr(xBuffer,49,01)+"1") * Val(SubStr(xBuffer,37,12))
If nVrUniPA2 < 0
	nVrUniPA2 := 0
EndIf
PA2->PA2_QTDANT := 1
If cPaisLoc != "BRA"	
   PA2->PA2_VRUNIT := Round(nVrUniPA2 ,nDecs)
   cNotaPA2 := StrZero(Val(SubStr(xBuffer,131,08)),TamSX3("E1_NUM")[1])
Else
   PA2->PA2_VRUNIT := nVrUniPA2  
   cNotaPA2 := StrZero(Val(SubStr(xBuffer,131,06)),6)
EndIf
PA2->PA2_NOTA   := IIF(Val(cNotaPA2)=0,"",cNotaPA2)
PA2->PA2_SERIE  := IIF(Val(cNotaPA2)=0,"","UNI")
PA2->PA2_CLIENT := cCliEnv
PA2->PA2_LOJA   := "01"
MsUnlock()
nRegPA2  := nRegPA2 + 1

DbSelectArea("PA1")
DbSetOrder(1)

If DbSeek(cDePara+cEnvelo+SA1->A1_COD+SA1->A1_LOJA)
	RecLock("PA1",.F.)
	lOkPA1 := .T.
Else
	RecLock("PA1",.T.)
EndIf
PA1->PA1_FILIAL := cDePara
PA1->PA1_DTAINC := dDatInc
PA1->PA1_RESPON := SubStr(cUsuario,7,13)
PA1->PA1_DTAPRE := dDatPrev
PA1->PA1_VEND   := cVend
PA1->PA1_CODCLI := cCliEnv
PA1->PA1_LOJA   := "01"
PA1->PA1_NOMCLI := SA1->A1_NOME
PA1->PA1_TELCLI := IIF(Empty(cTel),"0",cTel)
PA1->PA1_ENVELO := StrZero(Val(SubStr(xBuffer,18,06)),10)
If SubStr(xBuffer,126,1) == "E"
   cStatus := "P"
   cStHisto := "I"
	PA1->PA1_DTPREC := dDataBase   
ElseIf SubStr(xBuffer,126,1) == "A"
   cStatus := "R" 
   cStHisto := "I"   
ElseIf SubStr(xBuffer,126,1) == "S"
	cStatus := "F" 
   cStHisto := "I"	
Else
   cStatus := SubStr(xBuffer,126,1)
   cStHisto := "I"
EndIf
PA1->PA1_FLGSTA := cStatus
nSinalPA1 := Val(SubStr(xBuffer,81,01)+"1") * Val(SubStr(xBuffer,67,14)) 
If nSinalPA1 < 0
	nSinalPA1 := 0
EndIf
If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
	PA1->PA1_SINAL  := Round(nSinalPA1,nDecs)		 
Else			//Brasil
	PA1->PA1_SINAL  := nSinalPA1		 
EndIf
MsUnlock()
nRegPA1 := nRegPA1 + 1

If nSinalPA1 > 0 .And. !lOkPA1   //Se no envelope tiver sinal e for um novo registro grava NCC
	//Para Chile e Mexico nao e gerada NCC pois o registro do campo PA1_SINAL e lancado negativo na venda.
	If cPaisLoc == "BRA"		//Chile - Mexico - Venezuela
	   GravaNCC(nSinalPA1)
	EndIf   
EndIf

//GrvAudito(dDataBase,PA1->PA1_ENVELO,cStHisto,PA1->PA1_RESPON,PA1->PA1_CODCLI,PA1->PA1_LOJA,PA1->PA1_FILIAL)
GravaPA5(dDataBase,PA1->PA1_ENVELO,cStHisto,PA1->PA1_RESPON,PA1->PA1_CODCLI,PA1->PA1_LOJA,PA1->PA1_FILIAL,Time())

nRegs := nRegPA1

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GrvS2PA1	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 07.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar os dados de envelopes no PA1 e PA2      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrvS2PA1()

Local nVrUniPA2 := 0, nSinalPA1 := 0 ,cStatus := ""
Local cDePara   := "  " , cLocPad   := "  ",lOkPA1 := .F.
Local cCliEnv   := ""   , cTel    := ""  ,cStHisto := "",cVend := ""
Local dDatInc   := CtoD(SubStr(xBuffer,54,02)+"/"+SubStr(xBuffer,52,02)+"/"+SubStr(xBuffer,48,04) ) 
Local dDatPrev  := CtoD(SubStr(xBuffer,120,02)+"/"+SubStr(xBuffer,118,02)+"/"+SubStr(xBuffer,114,04) ) 
Private cEnvelo := StrZero(Val(SubStr(xBuffer,42,06)),10)		//+"    "
Private cNotaPA2 := ""

If dDatInc = CtoD("00/00/00") .Or. dDatInc = CtoD("  /  /  ")
	dDatInc := dDataBase
EndIf

If dDatPrev = CtoD("00/00/00") .Or. dDatInc = CtoD("  /  /  ")
	dDatPrev := dDataBase
EndIf

dbSelectArea("SA1")  //Posiciona no cadastro de clientes
//dbSetOrder(7)
DbOrderNickName("KEXSA12")			
dbGoTop()             
If DbSeek(xFilial("SA1")+SubStr(xBuffer,32,10))  //Se nao encontrar o cliente utilizar o 999999
	If Empty(SubStr(xBuffer,92,14))
	   cTel := SA1->A1_TEL
	Else
	   cTel := AllTrim(SubStr(xBuffer,92,14))
	EndIf
	cCliEnv := SA1->A1_COD
Else
	DbGoTop()
	DbSeek(xFilial("SA1")+"999999    ")
	cCliEnv := "999999"	
EndIf

DbSelectArea("SA3")  //Posiciona no cadastro de vendedores
DbSetOrder(1)
If DbSeek(xFilial("SA3")+SubStr(xBuffer,89,03)) //Se nao encontrar o vendedor utiliza 000001
	cVend := SA3->A3_COD
Else
	cVend := "000001"
EndIf

DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("PD4")+SubStr(xBuffer,29,03))
   cDePara := PD4->PD4_EMPRES
   cLocPad := PD4->PD4_LOCPAD
EndIf

DbSelectArea("PA2")
DbSetOrder(1)

If DbSeek(cDePara+cEnvelo+SA1->A1_COD+SA1->A1_LOJA)
	RecLock("PA2",.F.)
Else
	RecLock("PA2",.T.)
EndIf
If SubStr(xBuffer,02,1) == "A"  
   nVrUniPA2 := 0
   nSinalPA1 := Val(SubStr(xBuffer,73,01)+"1") * Val(SubStr(xBuffer,61,12))
Else
   nVrUniPA2 := Val(SubStr(xBuffer,73,01)+"1") * Val(SubStr(xBuffer,61,12))
   nSinalPA1 := 0
EndIf
PA2->PA2_FILIAL := cDePara 
PA2->PA2_ENVELO := StrZero(Val(SubStr(xBuffer,42,06)),10)
PA2->PA2_ITEM   := "01"
PA2->PA2_PRODUT := "SERVICO BISNET" 
PA2->PA2_QUANT  := 1
If nVrUniPA2 < 0
	nVrUniPA2 := 0
EndIf
PA2->PA2_QTDANT := 1
If cPaisLoc != "BRA"		
   PA2->PA2_VRUNIT := Round(nVrUniPA2 ,nDecs)
   cNotaPA2 := StrZero(Val(SubStr(xBuffer,08,08)),TamSX3("E1_NUM")[1])	
Else
   PA2->PA2_VRUNIT := nVrUniPA2  
   cNotaPA2 := StrZero(Val(SubStr(xBuffer,08,06)),6)	
EndIf
PA2->PA2_NOTA   := IIF(Val(cNotaPA2)=0,"",cNotaPA2)
PA2->PA2_SERIE  := IIF(Val(cNotaPA2)=0,"","UNI")
PA2->PA2_CLIENT := cCliEnv
PA2->PA2_LOJA   := SA1->A1_LOJA
MsUnlock()
nRegPA2  := nRegPA2 + 1

DbSelectArea("PA1")
DbSetOrder(1)

If DbSeek(cDePara+cEnvelo+SA1->A1_COD+SA1->A1_LOJA)
	RecLock("PA1",.F.)
	lOkPA1 := .T.
Else
	RecLock("PA1",.T.)
EndIf
PA1->PA1_FILIAL := cDePara
PA1->PA1_DTAINC := dDatInc
PA1->PA1_RESPON := SubStr(cUsuario,7,13)
PA1->PA1_DTAPRE := dDatPrev
PA1->PA1_VEND   := cVend
PA1->PA1_CODCLI := cCliEnv
PA1->PA1_LOJA   := "01"
PA1->PA1_NOMCLI := SA1->A1_NOME
PA1->PA1_TELCLI := IIF(Empty(cTel),"0",cTel)
PA1->PA1_ENVELO := StrZero(Val(SubStr(xBuffer,42,06)),10)
If SubStr(xBuffer,02,1) == "E"
   cStatus := "P"
	PA1->PA1_DTPREC := dDataBase      
ElseIf SubStr(xBuffer,02,1) == "A"
   cStatus := "R"
ElseIf SubStr(xBuffer,02,1) == "S"
	cStatus := "F"
Else
   cStatus := SubStr(xBuffer,02,1)
EndIf
If SubStr(xBuffer,03,1) = "1"
	cStatus := "C"
EndIf
PA1->PA1_FLGSTA := cStatus
If nSinalPA1 < 0
	nSinalPA1 := 0
EndIf
If !Empty(nSinalPA1)
	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
		PA1->PA1_SINAL  := Round(nSinalPA1,nDecs)
	Else		//Brasil
		PA1->PA1_SINAL  := nSinalPA1		 
	EndIf
EndIf	
MsUnlock()
nRegPA1 := nRegPA1 + 1

If nSinalPA1 > 0 .And. !lOkPA1  //Se no envelope tiver sinal e for um novo registro grava NCC
	//Para Chile e Mexico nao e gerada NCC pois o registro do campo PA1_SINAL e lancado negativo na venda.
	If cPaisLoc == "BRA"		//Chile - Mexico - Venezuela
	   GravaNCC(nSinalPA1)
	EndIf
EndIf                                

If cStatus == "F"   //Se o envelope for Faturado baixar NCC e gerar SE5
	//Para Chile e Mexico nao e gerada NCC pois o registro do campo PA1_SINAL e lancado negativo na venda.
	If cPaisLoc == "BRA"		//Chile - Mexico - Venezuela
		BaixaNCC(StrZero(Val(SubStr(xBuffer,42,06)),10),SA1->A1_COD,SA1->A1_LOJA)      
	EndIf
EndIf

If !lOkPA1
	cStHisto	:= "I"
Else
	cStHisto := cStatus
EndIf

//GrvAudito(dDataBase,PA1->PA1_ENVELO,cStHisto,PA1->PA1_RESPON,PA1->PA1_CODCLI,PA1->PA1_LOJA,PA1->PA1_FILIAL)
GravaPA5(dDataBase,PA1->PA1_ENVELO,cStHisto,PA1->PA1_RESPON,PA1->PA1_CODCLI,PA1->PA1_LOJA,PA1->PA1_FILIAL,Time())

nRegs := nRegPA1

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GravaSEF ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 04.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar o financeiro dos cheques pre-datados	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         
Static Function GravaSEF()

Local cParcela, cNumBis, cChqBis, cDePara   := "  ",cLocPad  := "  "
Local nLocDecs

If SubStr(xBuffer,1,1) == "D"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0059+SubStr(xBuffer,23,10)} )
   						//"Nao serao apagados os dados do Cheque := "
	EndIf   						
	Return
EndIf	
If Upper(AllTrim(cImpBis)) == "N" .And. SubStr(xBuffer,1,1) == "C"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0054+SubStr(xBuffer,23,10)} )
	EndIf	   
	Return
EndIf
If !SubStr(xBuffer,02,01) = " " .Or. Upper(SubStr(xBuffer,02,01)) = "D"
   If Len(aLog) < 4050
	   aAdd(aLog, {cAlias,STR0060+SubStr(xBuffer,23,10)} )
   						//"So serao importados Cheques com Status em Branco e Devolvido(D) := "
	EndIf   						
   Return
EndIf

DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("PD4")+SubStr(xBuffer,77,03))
   cDePara := PD4->PD4_EMPRES
   cLocPad := PD4->PD4_LOCPAD
EndIf

nRegSEF := nRegSEF + 1
nRegs   := nRegSEF

dbSelectArea("SA1")
//dbSetOrder(7)
DbOrderNickName("KEXSA12")			
dbGoTop()             
DbSeek(xFilial("SA1")+SubStr(xBuffer,94,10))  //Codigo do Cliente

If Upper(SubStr(xBuffer,02,01)) = "D"   //Se o cheque for devolvido e existir no Microsiga
   DbSelectArea("SE1")
//   DbSetOrder(19)  //Verifica ordem por transacao   
	DbOrderNickName("KEXSE15")			
   If DbSeek(xFilial("SE1")+SubStr(xBuffer,81,10)+cDePara+"U")   //Numero da Transacao
	   RecLock("SE1",.F.)
	   DbDelete()				//Apaga dados do cheque no SE1
	   MsUnlock()
   EndIf
	DbSelectArea("SEF")
//	DbSetOrder(6)
	DbOrderNickName("KEXSEF2")
	If DbSeek(xFilial("SEF")+SubStr(xBuffer,81,10)+cDePara+"U")		//Numero da Transacao
		RecLock("SEF",.F.)
		DbDelete()			//Apaga dados do cheque no SEF
		MsUnlock()
	EndIf
	Return   
EndIf

DbSelectArea("SE1")
//DbSetOrder(19)  //Verifica ordem por transacao
DbOrderNickName("KEXSE15")			
If DbSeek(xFilial("SE1")+SubStr(xBuffer,81,10)+cDePara+"U")   //Numero da Transacao
   cNumBis := SE1->E1_NUMBIS
   cChqBis := SE1->E1_CHQBIS
   While !Eof() .And. SE1->E1_NUMBIS = cNumBis .And. SE1->E1_FILIAL = xFilial("SE1") //.And. SE1->E1_CHQBIS = cChqBis
      cParcela := SE1->E1_PARCELA
      DbSkip()
   End
   cParcela := AllTrim(Str(Val(cParcela)+1))
   Reclock("SE1",.T.)
Else
	cParcela := "1"
	Reclock("SE1",.T.)
EndIf   

SE1->E1_NUMBIS   := SubStr(xBuffer,81,10)   //Numero da Transacao do Bisnet
SE1->E1_CHQBIS   := SubStr(xBuffer,23,10)   //Numero do cheque
SE1->E1_FILIAL   := xFilial("SE1")		//A filial do SE1 sera compartilhada
SE1->E1_PREFIXO  := cDePara+"U"		//"UNI"
SE1->E1_SERIE    := "UNI"
SE1->E1_MOEDA    := 1	
If cPaisLoc != "BRA"		
   nLocDecs := MsDecimais(SE1->E1_MOEDA)	
   SE1->E1_NUM      := StrZero(Val(SubStr(xBuffer,83,08)),TamSX3("E1_NUM")[1])
   SE1->E1_VALOR    := Round(Val(SubStr(xBuffer,35,17)),nLocDecs)	
   SE1->E1_SALDO    := Round(SE1->E1_VALOR,nLocDecs)		
Else
   SE1->E1_NUM      := StrZero(Val(SubStr(xBuffer,85,06)),6)
   SE1->E1_VALOR    := Val(SubStr(xBuffer,35,17))	
   SE1->E1_SALDO    := SE1->E1_VALOR		
EndIf
SE1->E1_PARCELA  := cParcela   
SE1->E1_NATUREZ  := "2103"
SE1->E1_PORTADO  := ""
SE1->E1_AGEDEP   := ""
SE1->E1_CONTA    := ""
SE1->E1_TIPO     := "CH"
SE1->E1_EMISSAO  := CtoD(SubStr(xBuffer,68,02)+"/"+SubStr(xBuffer,65,02)+"/"+SubStr(xBuffer,61,04) ) 
SE1->E1_VENCTO   := CtoD(SubStr(xBuffer,59,02)+"/"+SubStr(xBuffer,57,02)+"/"+SubStr(xBuffer,53,04) ) 
SE1->E1_VENCORI  := SE1->E1_VENCTO
SE1->E1_VENCREA  := DataValida(SE1->E1_VENCTO,.T.)
SE1->E1_EMIS1    := SE1->E1_EMISSAO
SE1->E1_CLIENTE  := SA1->A1_COD
SE1->E1_LOJA     := SA1->A1_LOJA
SE1->E1_NOMCLI   := SA1->A1_NREDUZ
SE1->E1_VLCRUZ   := xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,SE1->E1_EMISSAO)     // Padrao
SE1->E1_STATUS   := Iif(SE1->E1_SALDO>0.01,"A","B")
SE1->E1_SITUACA  := "0"
SE1->E1_ORIGEM   := "KEXA500"                    // Programa de Origem
MsUnlock()

//Gera SEF dos cheques
dbSelectArea("SEF")
Reclock("SEF",.T.)
SEF->EF_NUMBIS  := SubStr(xBuffer,81,10)   //Numero da Transacao do Bisnet
SEF->EF_FILIAL  := xFilial("SEF")		//A filial do SEF sera compartilhada
SEF->EF_PREFIXO := cDePara+"U"		//"UNI"
SEF->EF_TITULO  := SE1->E1_NUM    
SEF->EF_PARCELA := cParcela
SEF->EF_TIPO    := "CH"
SEF->EF_NUM     := SubStr(xBuffer,23,10)   //Numero do cheque
SEF->EF_BANCO   := SubStr(xBuffer,03,03) 
SEF->EF_AGENCIA := SubStr(xBuffer,06,05)
SEF->EF_CONTA   := SubStr(xBuffer,11,10)  //campo menor no siga
If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
	SEF->EF_VALOR   := Round(SE1->E1_VALOR,nLocDecs)
Else		//Brasil
	SEF->EF_VALOR   := SE1->E1_VALOR
EndIf
SEF->EF_DATA    := SE1->E1_EMISSAO
SEF->EF_CART    := "R"
SEF->EF_RG      := SA1->A1_RG
SEF->EF_TEL     := SA1->A1_TEL
SEF->EF_VENCTO  := DataValida(SE1->E1_VENCTO,.T.)
SEF->EF_TERCEIR := .F.
MsUnlock()

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GrvS2SEF ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 04.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar o financeiro dos cheques pre-datados	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                 		     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         
Static Function GrvS2SEF()

Local cParcela,cChave,cNumBis,cChqBis,dEmissao
Local lAltSEF := .F., lIncSEF := .F., cDePara   := "  ",cLocPad  := "  "
Local nLocDecs

nRegSEF2 := nRegSEF2 + 1
nRegs    := nRegSEF2

DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("PD4")+SubStr(xBuffer,01,03))
   cDePara := PD4->PD4_EMPRES
   cLocPad := PD4->PD4_LOCPAD
EndIf

DbSelectArea("SE1")
//DbSetOrder(19)  
DbOrderNickName("KEXSE15")			
If DbSeek(xFilial("SE1")+SubStr(xBuffer,12,10)+cDePara+"U"+SubStr(xBuffer,23,10))   //Numero da Transacao+Nr. Cheque
   cChave := SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CHQBIS
   If SubStr(xBuffer,60,01) = "-"  //Apagar dados do SE1 e do SEF
      RecLock("SE1",.F.)
      DbDelete() 
      MsUnlock()
      DbSelectArea("SEF")
      DbSetOrder(3)
      If DbSeek(xFilial("SEF")+cChave)
         RecLock("SEF",.F.)
         DbDelete()
         MsUnlock()
      EndIf
   Else   //para alterar dados
   	  dEmissao := SE1->E1_EMISSAO
      cParcela := SE1->E1_PARCELA
      lAltSEF := .T.     
   EndIf
Else
   If SubStr(xBuffer,60,01) = "-"  //Despreza
      Return 		
   Else				//Inclui novo
	   cNumBis := SE1->E1_NUMBIS
	   cChqBis := SE1->E1_CHQBIS
       lIncSEF := .T.    
   EndIf	
EndIf

If lIncSEF    //Para incluir um novo registro

	dbSelectArea("SA1")
//	dbSetOrder(7)
	DbOrderNickName("KEXSA12")			
	dbGoTop()             
	DbSeek(xFilial("SA1")+SubStr(xBuffer,61,10))  //Codigo do Cliente

	DbSelectArea("SE1")
//	DbSetOrder(19)  //Verifica ordem por transacao
	DbOrderNickName("KEXSE15")			
	If DbSeek(xFilial("SE1")+SubStr(xBuffer,81,10)+cDepara+"U")   //Numero da Transacao

	 	While !Eof() .And. SE1->E1_NUMBIS = cNumBis  .And. SE1_>E1_FILIAL = xFilial("SE1")
	      cParcela := SE1->E1_PARCELA
	      DbSkip()
	   End
	   cParcela := AllTrim(Str(Val(cParcela)+1))
	   Reclock("SE1",.T.)	   
	Else
		cParcela := "1"
		Reclock("SE1",.T.)
	EndIf   
   
	SE1->E1_NUMBIS   := SubStr(xBuffer,12,10)   //Numero da Transacao do Bisnet
	SE1->E1_CHQBIS   := SubStr(xBuffer,23,10)   //Numero do cheque
	SE1->E1_FILIAL   := xFilial("SE1")			//A filial do SE1 sera compartilhada
	SE1->E1_PREFIXO  := cDePara+"U"		//"UNI"
	SE1->E1_SERIE    := "UNI"
	SE1->E1_MOEDA    := 1	
	If cPaisLoc !=	"BRA"
       nLocDecs := MsDecimais(SE1->E1_MOEDA)		
	   SE1->E1_NUM      := StrZero(Val(SubStr(xBuffer,14,08)),TamSX3("E1_NUM")[1])	
	   SE1->E1_VALOR    := Round(Val(SubStr(xBuffer,43,17)),nLocDecs)
	   SE1->E1_SALDO    := Round(SE1->E1_VALOR,nLocDecs)		
	Else   
	   SE1->E1_NUM      := StrZero(Val(SubStr(xBuffer,16,06)),6)
	   SE1->E1_VALOR    := Val(SubStr(xBuffer,43,17))		
	   SE1->E1_SALDO    := SE1->E1_VALOR				
	EndIf
	SE1->E1_PARCELA  := cParcela 
    SE1->E1_NATUREZ  := "2103"
	SE1->E1_PORTADO  := ""
	SE1->E1_AGEDEP   := ""
	SE1->E1_CONTA    := ""
	SE1->E1_TIPO     := "CH"
	SE1->E1_EMISSAO  := CtoD(SubStr(xBuffer,10,02)+"/"+SubStr(xBuffer,08,02)+"/"+SubStr(xBuffer,04,04) ) 
	SE1->E1_VENCTO   := CtoD(SubStr(xBuffer,41,02)+"/"+SubStr(xBuffer,39,02)+"/"+SubStr(xBuffer,35,04) ) 
	SE1->E1_VENCORI  := SE1->E1_VENCTO
	SE1->E1_VENCREA  := DataValida(SE1->E1_VENCTO,.T.)
	SE1->E1_EMIS1    := SE1->E1_EMISSAO
	SE1->E1_CLIENTE  := SA1->A1_COD
	SE1->E1_LOJA     := SA1->A1_LOJA
	SE1->E1_NOMCLI   := SA1->A1_NREDUZ
	SE1->E1_VLCRUZ   := xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,SE1->E1_EMISSAO)     // Padrao
	SE1->E1_STATUS   := Iif(SE1->E1_SALDO>0.01,"A","B")
	SE1->E1_SITUACA  := "0"
	SE1->E1_ORIGEM   := "KEXA500"                    // Programa de Origem
	MsUnlock()

	//Gera SEF dos cheques
	dbSelectArea("SEF")
	Reclock("SEF",.T.)
	SEF->EF_NUMBIS  := SubStr(xBuffer,12,10)   //Numero da Transacao do Bisnet
	SEF->EF_FILIAL  := xFilial("SEF")		//A filial do SEF sera compartilhada
	SEF->EF_PREFIXO := cDePara+"U"		//"UNI"
	SEF->EF_TITULO  := SE1->E1_NUM    
	SEF->EF_PARCELA := cParcela
	SEF->EF_TIPO    := "CH"
	SEF->EF_NUM     := SubStr(xBuffer,23,10)   //Numero do cheque
	SEF->EF_BANCO   := SubStr(xBuffer,71,03) 
	SEF->EF_AGENCIA := SubStr(xBuffer,74,05)
	SEF->EF_CONTA   := SubStr(xBuffer,79,10)  //campo menor no siga
	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
		SEF->EF_VALOR   := Round(SE1->E1_VALOR,nLocDecs)
	Else			//Brasil
		SEF->EF_VALOR   := SE1->E1_VALOR
	Endif
	SEF->EF_DATA    := SE1->E1_EMISSAO
	SEF->EF_CART    := "R"
	SEF->EF_RG      := SA1->A1_RG
	SEF->EF_TEL     := SA1->A1_TEL
	SEF->EF_VENCTO  := DataValida(SE1->E1_VENCTO,.T.)
	SEF->EF_TERCEIR := .F.
	MsUnlock()
EndIf

If lAltSEF
   RecLock("SE1",.F.)
	SE1->E1_NUMBIS   := SubStr(xBuffer,12,10)   //Numero da Transacao do Bisnet
	SE1->E1_CHQBIS   := SubStr(xBuffer,23,10)   //Numero do cheque
	SE1->E1_FILIAL   := xFilial("SE1")		//A filial do SE1 sera compartilhada
	SE1->E1_PREFIXO  := cDePara+"U"		//"UNI"
	SE1->E1_SERIE    := "UNI"
	SE1->E1_MOEDA    := 1	
	If cPaisLoc != "BRA"
	   nLocDecs := MsDecimais(SE1->E1_MOEDA)		
	   SE1->E1_NUM      := StrZero(Val(SubStr(xBuffer,14,08)),TamSX3("E1_NUM")[1])	
	   SE1->E1_VALOR    := Round(Val(SubStr(xBuffer,43,17)),nLocDecs)
	   SE1->E1_SALDO    := Round(SE1->E1_VALOR,nLocDecs)				
	Else
	   SE1->E1_NUM      := StrZero(Val(SubStr(xBuffer,16,06)),6)
	   SE1->E1_VALOR    := Val(SubStr(xBuffer,43,17))		
	   SE1->E1_SALDO    := SE1->E1_VALOR				
	EndIf
	SE1->E1_PARCELA  := cParcela 
	SE1->E1_NATUREZ  := "2103"
	SE1->E1_PORTADO  := ""
	SE1->E1_AGEDEP   := ""
	SE1->E1_CONTA    := ""
	SE1->E1_TIPO     := "CH"
	SE1->E1_EMISSAO  := CtoD(SubStr(xBuffer,10,02)+"/"+SubStr(xBuffer,08,02)+"/"+SubStr(xBuffer,04,04) ) 
	SE1->E1_VENCTO   := CtoD(SubStr(xBuffer,41,02)+"/"+SubStr(xBuffer,39,02)+"/"+SubStr(xBuffer,35,04) ) 
	SE1->E1_VENCORI  := SE1->E1_VENCTO
	SE1->E1_VENCREA  := DataValida(SE1->E1_VENCTO,.T.)
	SE1->E1_EMIS1    := SE1->E1_EMISSAO
	SE1->E1_CLIENTE  := SA1->A1_COD
	SE1->E1_LOJA     := SA1->A1_LOJA
	SE1->E1_NOMCLI   := SA1->A1_NREDUZ
	SE1->E1_VLCRUZ   := xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,SE1->E1_EMISSAO)     // Padrao
	SE1->E1_STATUS   := Iif(SE1->E1_SALDO>0.01,"A","B")
	SE1->E1_SITUACA  := "0"
	SE1->E1_ORIGEM   := "KEXA500"                    // Programa de Origem
	MsUnlock()

	DbSelectArea("SEF")
	DbSetOrder(3)
	If DbSeek(xFilial("SEF")+cChave)
		RecLock("SEF",.F.)
		SEF->EF_NUMBIS  := SubStr(xBuffer,12,10)   //Numero da Transacao do Bisnet		
		SEF->EF_FILIAL  := xFilial("SEF")		////A filial do SEF sera compartilhada
		SEF->EF_PREFIXO := cDePara+"U"		//"UNI"
		SEF->EF_TITULO  := SE1->E1_NUM    
		SEF->EF_PARCELA := cParcela
		SEF->EF_TIPO    := "CH"
		SEF->EF_NUM     := SubStr(xBuffer,23,10)   //Numero do cheque
		SEF->EF_BANCO   := SubStr(xBuffer,71,03) 
		SEF->EF_AGENCIA := SubStr(xBuffer,74,05)
		SEF->EF_CONTA   := SubStr(xBuffer,79,10)  //campo menor no siga
		If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
			SEF->EF_VALOR   := Round(SE1->E1_VALOR,nLocDecs)
		Else			//Brasil
			SEF->EF_VALOR   := SE1->E1_VALOR
		Endif
		SEF->EF_DATA    := SE1->E1_EMISSAO
		SEF->EF_CART    := "R"
		SEF->EF_RG      := SA1->A1_RG
		SEF->EF_TEL     := SA1->A1_TEL
		SEF->EF_VENCTO  := DataValida(SE1->E1_VENCTO,.T.)
		SEF->EF_TERCEIR := .F.
		MsUnlock()		
	EndIf		
EndIf

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GravaSD2	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 02.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar os dados no SF2, SD2                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                 			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaSD2()

Local nIpiSD2  := 0,nIcmSD2 := 0,cDePara := "  ",cLocPad := "  "
Local nQuanSD2 := 0,cGrupo  := "     ",cTes
Local cNota   
Local i		   := 0

If !(cPaisLoc $ "BRA|MEX")
   cNota    := StrZero(Val(SubStr(xBuffer,48,08)),TamSX3("F2_DOC")[1])	
Else
   cNota    := StrZero(Val(SubStr(xBuffer,50,06)),6)	
EndIf

dbSelectArea("SA1")
//dbSetOrder(7)
DbOrderNickName("KEXSA12")			
dbGoTop()             
If DbSeek(xFilial("SA1")+SubStr(xBuffer,06,10))
Else
   DbGoTop()
   DbSeek(xFilial("SA1")+"999999",.T.)
EndIf

DbSelectArea("SB1")
DbSetOrder(1)
dbGotop()
DbSeek(xFilial("SB1")+SubStr(xBuffer,57,10))

DbSelectArea("SF4")
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("SF4")+SB1->B1_TS)
	cTes := SF4->F4_CF
Else
	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
		cTes := "511"
	Else			//Brasil
		cTes := IIF(SB1->B1_TS == "511","599","512")		
	Endif	
Endif

DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("PD4")+SubStr(xBuffer,03,03))
   cDePara := PD4->PD4_EMPRES
   cLocPad := PD4->PD4_LOCPAD
EndIf

DbSelectArea("SBM")  //Posiciona no cadastro Grupo de Produtos
//DbSetOrder(3)
DbOrderNickName("KEXSBM1")			
DbGoTop()
If DbSeek(xFilial("SBM")+SubStr(xBuffer,67,05))
	cGrupo := SBM->BM_GRUPO
EndIf

nQuanSD2 := Val(SubStr(xBuffer,84,01)+"1") * Val(SubStr(xBuffer,73,11))   
If nQuanSD2 > 0   //GERAR NOTA DE SAIDA

	DbSelectArea("SF2")       //Caso exista a nota despreza o registro
	DbSetOrder(1)
	If DbSeek( cDePara+cNota+SubStr(xBuffer,257,02) )
	   If Len(aLog) < 4050	
		   aAdd(aLog, {cAlias,STR0061+cNota+SubStr(xBuffer,257,02)} )	
	   						//"Esta nota de saida ja foi importada para o sistema := "
		EndIf	   						
	   Return           
	EndIf
    If cPaisLoc != "BRA"		//Chile - Mexico - Venezuela
	
       aImpostos := {}	       
       dbSelectArea("SF4")
	   dbSetOrder(1)
	   dbSeek(xFilial("SF4")+SB1->B1_TS)  //TES

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
	   //³ item 															   ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
	   aImpostos:= TesImpInf(SB1->B1_TS)	   
	EndIf   	

	DbSelectArea("SD2")
	RecLock("SD2",.T.)
	SD2->D2_DOCBIS  := SubStr(xBuffer,46,10)
	SD2->D2_FILIAL  := cDePara //VER DE/PARA
	SD2->D2_DOC     := cNota			//StrZero(Val(SubStr(xBuffer,50,06)),6)
	SD2->D2_SERIE   := SubStr(xBuffer,257,02) 	
	SD2->D2_COD     := SubStr(xBuffer,57,10)
	SD2->D2_UM      := SB1->B1_UM
	SD2->D2_QUANT   := Val(SubStr(xBuffer,73,11))
	SD2->D2_QTDEDEV := IIF(SubStr(xBuffer,84,1)=="-",Val(SubStr(xBuffer,73,11)),0)	
	nIcmSD2          := Val(SubStr(xBuffer,232,06))
	If nIcmSD2 >= 100.00
		nIcmSD2 := 99.99
	EndIf	
	nIpiSD2 := Val(SubStr(xBuffer,261,06))
	If nIpiSD2 >= 100.00
		nIpiSD2 := 99.99
	EndIf		
    If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
	   SD2->D2_PRCVEN  := Val(SubStr(xBuffer,102,01)+"1") * Round(Val(SubStr(xBuffer,88,14)),nDecs)	
	   SD2->D2_TOTAL   := Round(SD2->D2_QUANT * SD2->D2_PRCVEN,nDecs)		
	   SD2->D2_PRUNIT  := Round(IIF(SD2->D2_TOTAL>0,SD2->D2_TOTAL/SD2->D2_QUANT,0),nDecs)  //Val(SubStr(xBuffer,83,14)) 			
	   SD2->D2_CUSTO1  := Round(SD2->D2_QUANT * Val(SubStr(xBuffer,160,14)),nDecs)		
	   SD2->D2_VALDEV  := Round(IIF(SD2->D2_QTDEDEV<0,SD2->D2_QTDEDEV * SD2->D2_PRCVEN,0)	,nDecs)	
	Else
	   SD2->D2_PRCVEN  := Val(SubStr(xBuffer,88,14))	
	   SD2->D2_TOTAL   := SD2->D2_QUANT * SD2->D2_PRCVEN	
	   SD2->D2_PRUNIT  := IIF(SD2->D2_TOTAL>0,SD2->D2_TOTAL/SD2->D2_QUANT,0)  //Val(SubStr(xBuffer,83,14)) 			
	   SD2->D2_CUSTO1  := SD2->D2_QUANT * Val(SubStr(xBuffer,160,14))		
	   SD2->D2_VALDEV  := IIF(SD2->D2_QTDEDEV<0,SD2->D2_QTDEDEV * SD2->D2_PRCVEN,0)		
	EndIf      

	If cPaisLoc <> "BRA" .And. Len(aImpostos) > 0		//Chile - Mexico - Venezuela
	     For i:=1 to Len(aImpostos)
	         cCampo := "D2_ALQIMP"+Substr(aImpostos[i][2],10,1)  //Aliquota do Imposto
	         aTam:=TamSX3(cCampo)
	         cCampo1 := cCampo // "SD2->"+cCampo
	           
	         cCampo := aImpostos[i][7]  // Base do Imposto
	         aTam:=TamSX3(cCampo)
	         cCampo2 := "SD2->"+cCampo
	           
	         cCampo := aImpostos[i][2]  // Valor do Imposto
	         aTam:=TamSX3(cCampo)    
   	         cCampo3 := "SD2->"+cCampo
   			 &(cCampo1):= nIcmSD2
			 &(cCampo2):= Round(SD2->D2_QUANT * SD2->D2_PRCVEN,nDecs)
			 &(cCampo3):= Val(SubStr(xBuffer,256,01)+"1") * Round(Val(SubStr(xBuffer,242,14)),nDecs)		
          Next i   
    Else		//Brasil
			SD2->D2_VALIPI  := Val(SubStr(xBuffer,271,14))
			SD2->D2_VALICM  := Val(SubStr(xBuffer,242,14))
			SD2->D2_IPI     := nIpiSD2  
			SD2->D2_PICM    := nIcmSD2  		
			SD2->D2_CODISS  := SB1->B1_CODISS		
			SD2->D2_BASEORI := SD2->D2_QUANT * SD2->D2_PRCVEN
			SD2->D2_BASEICM := SD2->D2_QUANT * SD2->D2_PRCVEN		
	EndIf
	SD2->D2_DESCON  := Val(SubStr(xBuffer,144,12))			
	SD2->D2_TES     := SB1->B1_TS    
	SD2->D2_CF      := cTes
	SD2->D2_CLIENTE := SA1->A1_COD
	SD2->D2_LOJA    := SA1->A1_LOJA
	SD2->D2_VEND1   := SubStr(xBuffer,37,03)
	SD2->D2_LOCAL   := cLocPad
	SD2->D2_EMISSAO := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) ) //AAAAMMDD 
	SD2->D2_GRUPO   := cGrupo
	SD2->D2_TP      := SB1->B1_TIPO
	SD2->D2_EST     := SA1->A1_EST
	SD2->D2_TIPO    := SubStr(xBuffer,287,01)  
	SD2->D2_ITEM    := ""
	SD2->D2_NUMSEQ  := ProxNum()
	MsUnlock()
	nRegSD2  := nRegSD2 + 1
	If nSeq == 2 
		BxEsto(cDePara,SD2->D2_COD,cLocPad,-SD2->D2_QUANT)
	EndIf
Else   //Gerar Nota de Devolucao
   DbSelectArea("SF1")  //Caso ja exista a nota de devolucao despreza o registro
   DbSetOrder(1)
   If DbSeek(cDePara+cNota+SubStr(xBuffer,257,02)+SA1->A1_COD+SA1->A1_LOJA )
	   If Len(aLog) < 4050   
		   aAdd(aLog, {cAlias,STR0062+cNota+SubStr(xBuffer,257,02)} )	   
	   						//"Esta nota de devolucao ja foi importada para o sistema := "
		EndIf	   						
	   Return
   EndIf
   GrvDev(cDePara,cLocPad,cGrupo) 
   lOkDev := .T.
EndIf

nRegs := nRegSD2

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ ItemSD2  ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 04.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar o campo D2_ITEM das Notas Fiscais		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Kodak                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ItemSD2()

Local nItemSD2 := 0, cDePara := "  ",cLocPad := "  "
Local cNota

If !(cPaisLoc $ "BRA|MEX")
   cNota  := StrZero(Val(SubStr(xBuffer,48,08)),TamSX3("F2_DOC")[1])	
Else     
   cNota  := StrZero(Val(SubStr(xBuffer,50,06)),6)	
EndIf

Private cDocSD2:= SubStr(xBuffer,46,10)
Private cSerSD2:= SubStr(xBuffer,257,02)

nTotICM := 0
nTotIPI := 0
nTotDes := 0
nTotSD2 := 0
nTotIP1 := 0
nTotIP2 := 0
nTotIP3 := 0
nTotIP4 := 0
nTotIP5 := 0
nTotIP6 := 0
nBasIP1 := 0
nBasIP2 := 0
nBasIP3 := 0
nBasIP4 := 0
nBasIP5 := 0
nBasIP6 := 0

DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("PD4")+SubStr(xBuffer,03,03))
   cDePara := PD4->PD4_EMPRES
   cLocPad := PD4->PD4_LOCPAD
EndIf

DbSelectArea("SF2")  //Caso exista a nota despreza o registro
DbSetOrder(1)
If DbSeek( cDePara+cNota+SubStr(xBuffer,257,02) )
   Return
EndIf

DbSelectArea("SD2")
//DbSetOrder(10)
DbOrderNickName("KEXSD22")			
DbGotop()
If DbSeek(cDePara+cDocSD2+cSerSD2)
	While !Eof() .And.  SD2->D2_FILIAL = cDePara ;
			.And. SD2->D2_DOCBIS = cDocSD2 .And. AllTrim(SD2->D2_SERIE) = AllTrim(cSerSD2)
		RecLock("SD2",.F.)
		nItemSD2 := nItemSD2 + 1
		SD2->D2_ITEM := StrZero(nItemSD2,2) 
		MsUnlock()
		If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
		   nTotIP1 := nTotIP1 + SD2->D2_VALIMP1
		   nTotIP2 := nTotIP2 + SD2->D2_VALIMP2
		   nTotIP3 := nTotIP3 + SD2->D2_VALIMP3
  		   nTotIP4 := nTotIP4 + SD2->D2_VALIMP4
 		   nTotIP5 := nTotIP5 + SD2->D2_VALIMP5
		   nTotIP6 := nTotIP6 + SD2->D2_VALIMP6
           nBasIP1 := nBasIP1 + SD2->D2_BASIMP1
           nBasIP2 := nBasIP2 + SD2->D2_BASIMP2
           nBasIP3 := nBasIP3 + SD2->D2_BASIMP3
           nBasIP4 := nBasIP4 + SD2->D2_BASIMP4
           nBasIP5 := nBasIP5 + SD2->D2_BASIMP5
           nBasIP6 := nBasIP6 + SD2->D2_BASIMP6
		Else
	       nTotICM  := nTotICM + SD2->D2_VALICM
	       nTotIPI  := nTotIPI + SD2->D2_VALIPI
	    EndIf
	    nTotSD2  := nTotSD2 + SD2->D2_TOTAL   
        nTotDes  := nTotDes + SD2->D2_DESCON
		DbSelectArea("SD2")	
		DbSkip()	
	End
	DbSkip(-1)	
	DbSelectArea("SF2")
	DbSetOrder(1)
   If !DbSeek(cDePara+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
		GravaSF2()	
	EndIf	
	DbSelectArea("SD2")
	DbSkip()
EndIf	

Return
***************************
Static Function GravaSF2()

DbSelectArea("SA1")
dbSetOrder(1)
DbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA)
   
DbSelectArea("SF2")
RecLock("SF2",.T.)
SF2->F2_DOCBIS  := SD2->D2_DOCBIS
SF2->F2_FILIAL  := SD2->D2_FILIAL    //VER DE/PARA
SF2->F2_DOC     := SD2->D2_DOC
SF2->F2_SERIE   := SD2->D2_SERIE
SF2->F2_CLIENTE := SA1->A1_COD
SF2->F2_LOJA    := SA1->A1_LOJA
SF2->F2_COND    := "001"
SF2->F2_DUPL    := SD2->D2_DOC
SF2->F2_EMISSAO := SD2->D2_EMISSAO
SF2->F2_EST     := SA1->A1_EST
SF2->F2_TIPOCLI := SA1->A1_TIPO
If  cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
		SF2->F2_VALBRUT := Round(nTotSD2,nDecs)   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
		SF2->F2_VALMERC := Round(nTotSD2,nDecs)   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
		SF2->F2_VALFAT  := Round(nTotSD2,nDecs)    //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO	
		SF2->F2_BASIMP1 := Round(nBasIP1,nDecs)
		SF2->F2_VALIMP1 := Round(nTotIP1,nDecs)
		SF2->F2_BASIMP2 := Round(nBasIP2,nDecs)
		SF2->F2_VALIMP2 := Round(nTotIP2,nDecs)
		SF2->F2_BASIMP3 := Round(nBasIP3,nDecs)
		SF2->F2_VALIMP3 := Round(nTotIP3,nDecs)
		SF2->F2_BASIMP4 := Round(nBasIP4,nDecs)
		SF2->F2_VALIMP4 := Round(nTotIP4,nDecs)
		SF2->F2_BASIMP5 := Round(nBasIP5,nDecs)
		SF2->F2_VALIMP5 := Round(nTotIP5,nDecs)
		SF2->F2_BASIMP6 := Round(nBasIP6,nDecs)
		SF2->F2_VALIMP6 := Round(nTotIP6,nDecs)
Else     // Brasil
		SF2->F2_VALBRUT := nTotSD2   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
		SF2->F2_VALICM  := nTotICM  
		SF2->F2_BASEICM := nTotSD2   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
		SF2->F2_VALIPI  := nTotIPI  
		SF2->F2_BASEIPI := nTotSD2   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
		SF2->F2_VALMERC := nTotSD2   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
		SF2->F2_BASEISS := nTotSD2    //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
		SF2->F2_VALISS  := nTotICM  
		SF2->F2_VALFAT  := nTotSD2    //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO		
EndIf
SF2->F2_DESCONT := nTotDes  
SF2->F2_TIPO    := "N" 
SF2->F2_VEND1   := SubStr(xBuffer,37,03)
SF2->F2_VEND2   := SubStr(xBuffer,299,03)
SF2->F2_DTLANC  := SD2->D2_EMISSAO
SF2->F2_DTBASE0 := SD2->D2_EMISSAO
SF2->F2_DTBASE1 := SD2->D2_EMISSAO
SF2->F2_ESPECIE := "NF"
SF2->F2_PREFIXO := SD2->D2_SERIE
SF2->F2_HORA    := SubStr(xBuffer,29,05)
MsUnlock()
nRegSF2  := nRegSF2 + 1

If nSeq == 2
	GrvSE1(SF2->F2_FILIAL)
EndIf

nRegs := nRegSF2

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GrvDev	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 09.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar os dados SF1, SD1 e SD3	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrvDev(cFil,cLoc,cGrp)

//Local cFil,cLoc,cGrp
Local cNota 
Local i      := 0

If !(cPaisLoc $ "BRA|MEX")
   cNota := StrZero(Val(SubStr(xBuffer,48,08) ),TamSX3("F2_DOC")[1])	
Else   
   cNota := StrZero(Val(SubStr(xBuffer,50,06) ),6)	
EndIf

    DbSelectArea("SA2")
//    DbSetOrder(6)
	 DbOrderNickName("KEXSA21")			
    DbGoTop()

    If DbSeek(xFilial("SA2")+SubStr(xBuffer,06,10))
    
    Else
       DbGoTop()
       DbSeek(xFilial("SA2")+"1",.T.)
    EndIf

    If cPaisLoc != "BRA"		//Chile - Mexico - Venezuela
	
       aImpostos := {}	       
       dbSelectArea("SF4")
	   dbSetOrder(1)
	   dbSeek(xFilial("SF4")+"132")  //TES

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
	   //³ item 															   ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
	   aImpostos:= TesImpInf("132")	   
    EndIf   
   
    DbSelectArea("SD1")
    RecLock("SD1",.T.)
    SD1->D1_DOCBIS  := SubStr(xBuffer,46,10)
    SD1->D1_FILIAL  := cFil	//VER DE/PARA
    SD1->D1_COD     := SubStr(xBuffer,57,10) 
    SD1->D1_UM      := SB1->B1_UM
    SD1->D1_QUANT   := Val(SubStr(xBuffer,73,11))
    SD1->D1_VUNIT   := Val(SubStr(xBuffer,124,14))
    SD1->D1_DOC     := cNota
    
    nPIcmSD1 := Val(SubStr(xBuffer,232,06))
    
    If nPIcmSD1 >= 100.00
    	nPIcmSD1 := 99.99
    EndIf   

	SD1->D1_TOTAL   := Round(SD1->D1_QUANT * SD1->D1_VUNIT,nDecs)
	
	If cPaisLoc <> "BRA" .And. Len(aImpostos) > 0		//Chile - Mexico - Venezuela
	   For i:=1 to Len(aImpostos)

           cCampo := "D1_ALQIMP"+Substr(aImpostos[i][2],10,1) //Aliquota do Imposto
	       aTam:=TamSX3(cCampo)
	       cCampo1 := "SD1->"+cCampo
	           
	       cCampo := aImpostos[i][7]  // Base do Imposto
	       aTam:=TamSX3(cCampo)
	       cCampo2 := "SD1->"+cCampo
	           
	       cCampo := aImpostos[i][2]  // Valor do Imposto
	       aTam:=TamSX3(cCampo)    
   	       cCampo3 := "SD1->"+cCampo
	
  		   &(cCampo1):= nPIcmSD1  	
		   &(cCampo2):= Round(SD1->D1_TOTAL,nDecs)
		   &(cCampo3):= Round(IIF(nPIcmSD1>0,SD1->D1_TOTAL*(nPIcmSD1/100),0),nDecs)		
       Next i   
    Else		//Brasil
	       SD1->D1_TOTAL   := SD1->D1_QUANT * SD1->D1_VUNIT
	       SD1->D1_VALIPI  := Val(SubStr(xBuffer,271,14))
	       SD1->D1_PICM    := nPIcmSD1  	
	       SD1->D1_VALICM  := IIF(nPIcmSD1>0,SD1->D1_TOTAL*(nPIcmSD1/100),0)	
	       SD1->D1_BASEICM := SD1->D1_TOTAL
	       SD1->D1_BASEIPI := IIF(SD1->D1_VALIPI>0,SD1->D1_TOTAL,0)	
    EndIf
    SD1->D1_CUSTO   := SD1->D1_TOTAL      //Val(SubStr(xBuffer,160,14))
    SD1->D1_TES     := "132"
    SD1->D1_CF      := "199"
    SD1->D1_VALDESC := Val(SubStr(xBuffer,144,12))
    nDesSD1 := SD1->D1_VALDESC/SD1->D1_TOTAL * 100
    If nDesSD1 >= 100.00
       nDesSD1 := 99.99
    EndIf
    SD1->D1_DESC    := nDesSD1  
    SD1->D1_FORNECE := SA2->A2_COD
    SD1->D1_LOJA    := SA2->A2_LOJA
    SD1->D1_LOCAL   := cLoc
    SD1->D1_EMISSAO := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) )
    SD1->D1_DTDIGIT := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) )
    SD1->D1_GRUPO   := cGrp
    SD1->D1_TIPO    := "N"
    SD1->D1_SERIE   := SubStr(xBuffer,257,02) 
    SD1->D1_TP      := "PA"
    SD1->D1_DATACUS := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) )
    SD1->D1_ITEM    := ""
    SD1->D1_FORMUL  := "N"
    SD1->D1_TIPO_NF := "N"
    SD1->D1_NUMSEQ  := ProxNum()
    MsUnlock()
    nRegSD1  := nRegSD1 + 1

    If nSeq == 2    	
       BxEsto(cFil,SD1->D1_COD,cLoc,SD1->D1_QUANT)
    EndIf	

    nRegs := nRegSD1

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GravaSD1	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 02.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar os dados SF1, SD1 e SD3	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaSD1()

Local cCodTrans := SubStr(xBuffer,2,1)
Local nDesSD1   := 0,nPIcmSD1 := 0, cGrupo := "     "
Local cDePara   := "  ",cLocPad := "  "
Local cCf 		:= "", cTm := ""   ,cTes
Local cForn 	:= SubStr(xBuffer,130,10)
Local cNota 
Local i			:= 0 

If !(cPaisLoc $ "BRA|MEX")
   cNota := StrZero(Val(SubStr(xBuffer,74,08)),TamSX3("F2_DOC")[1])	
Else
   cNota := StrZero(Val(SubStr(xBuffer,76,06)),6)	
EndIf

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+SubStr(xBuffer,06,10))

DbSelectArea("SF4")
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("SF4")+SB1->B1_TE)
	cTes := SF4->F4_CF
Else
	cTes := "112"
Endif

DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("PD4")+SubStr(xBuffer,03,03))
   cDePara := PD4->PD4_EMPRES
   cLocPad := PD4->PD4_LOCPAD
EndIf

DbSelectArea("SBM")  //Posiciona no cadastro Grupo de Produtos
//DbSetOrder(3)
DbOrderNickName("KEXSBM1")			
DbGoTop()
If DbSeek(xFilial("SBM")+SubStr(xBuffer,16,05))
	cGrupo := SBM->BM_GRUPO
EndIf

If cCodTrans == "R"    //Nota de Compras
    DbSelectArea("SA2")
//    DbSetOrder(6)
 	 DbOrderNickName("KEXSA21")			
    DbGoTop()
    If DbSeek(xFilial("SA2")+cForn)
   
    Else
       DbGoTop()
   	   DbSeek(xFilial("SA2")+"1",.T.)	
    EndIf
   
	DbSelectArea("SF1")       //Caso exista a nota despreza o registro
	DbSetOrder(1)
	If DbSeek( cDePara+cNota+SubStr(xBuffer,83,02)+SA2->A2_COD+SA2->A2_LOJA )
	   If Len(aLog) < 4050	
		   aAdd(aLog, {cAlias,STR0063+cNota+SubStr(xBuffer,83,02)} )	
	   						//"Esta nota de entrada ja foi importada para o sistema := "
		EndIf	   						
	   Return
	EndIf                                      

	If cPaisLoc != "BRA"		//Chile - Mexico - Venezuela
	
       aImpostos := {}	       
       dbSelectArea("SF4")
	   dbSetOrder(1)
	   dbSeek(xFilial("SF4")+SB1->B1_TE)  //TES

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
	   //³ item 															   ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
	   aImpostos:= TesImpInf(SB1->B1_TE)	   
	EndIf   
   
	DbSelectArea("SD1")
	RecLock("SD1",.T.)
	SD1->D1_DOCBIS  := SubStr(xBuffer,72,10)
	SD1->D1_FILIAL  := cDePara	//VER DE/PARA
	SD1->D1_COD     := SubStr(xBuffer,06,10)
	SD1->D1_UM      := SB1->B1_UM
	SD1->D1_QUANT   := Val(SubStr(xBuffer,100,11)) 
	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
		SD1->D1_TOTAL   := Round(Val(SubStr(xBuffer,115,14)),nDecs) 	
	Else			//Brasil
		SD1->D1_TOTAL   := Val(SubStr(xBuffer,115,14)) 
	EndIf	
	SD1->D1_CUSTO   := SD1->D1_TOTAL     //Val(SubStr(xBuffer,143,14))	
	SD1->D1_VUNIT   := SD1->D1_TOTAL/SD1->D1_QUANT 
	nPIcmSD1 := Val(SubStr(xBuffer,165,06))
	If nPIcmSD1 >= 100.00
		nPIcmSD1 := 99.99
	EndIf	 
	If cPaisLoc <> "BRA" .And. Len(aImpostos) > 0   //Chile - Mexico - Venezuela
	   For i:=1 to Len(aImpostos)
           cCampo := "D1_ALQIMP"+Substr(aImpostos[i][2],10,1)   //Aliquota do Imposto
	       aTam:=TamSX3(cCampo)
	       cCampo1 := "SD1->"+cCampo
	           
	       cCampo := aImpostos[i][7]  // Base do Imposto
	       aTam:=TamSX3(cCampo)
	       cCampo2 := "SD1->"+cCampo
	           
	       cCampo := aImpostos[i][2]  // Valor do Imposto
	       aTam:=TamSX3(cCampo)    
   	       cCampo3 := "SD1->"+cCampo
	
	       &(cCampo1):= nPIcmSD1  	
		   &(cCampo2):= Round(SD1->D1_TOTAL,nDecs)
	   	   &(cCampo3):= Round(IIF(nPIcmSD1>0,SD1->D1_TOTAL*(nPIcmSD1/100),0),nDecs)
       Next i   
	Else	//Brasil
			SD1->D1_VALIPI  := Val(SubStr(xBuffer,175,14)) 
			SD1->D1_PICM    := nPIcmSD1  	
			SD1->D1_VALICM  := IIF(nPIcmSD1>0,SD1->D1_TOTAL*(nPIcmSD1/100),0)
			SD1->D1_BASEICM := SD1->D1_TOTAL
			SD1->D1_BASEIPI := IIF(SD1->D1_VALIPI>0,SD1->D1_TOTAL,0)		
	EndIf
	
	SD1->D1_TES     := SB1->B1_TE    
	SD1->D1_CF      := cTes		
    nDesSD1 := Val(SubStr(xBuffer,158,06))
    If nDesSD1 >= 100.00
    	nDesSD1 := 99.99
    EndIf
	SD1->D1_DESC    := nDesSD1  
    SD1->D1_VALDESC := SD1->D1_TOTAL * SD1->D1_DESC/100
	SD1->D1_FORNECE := SA2->A2_COD
	SD1->D1_LOJA    := SA2->A2_LOJA
	SD1->D1_LOCAL   := cLocPad
	SD1->D1_DOC     := cNota			//StrZero(Val(SubStr(xBuffer,76,06)),6)
	SD1->D1_EMISSAO := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) )
	SD1->D1_DTDIGIT := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) )
	SD1->D1_GRUPO   := cGrupo
	SD1->D1_TIPO    := "N"
	SD1->D1_SERIE   := SubStr(xBuffer,83,02)
	SD1->D1_TP      := "PA"
	SD1->D1_DATACUS := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) ) //AAAAMMDD 
	SD1->D1_ITEM    := ""
	SD1->D1_FORMUL  := "N"
	SD1->D1_TIPO_NF := "N"
	SD1->D1_NUMSEQ  := ProxNum()
	MsUnlock()
	nRegSD1 := nRegSD1 + 1
	If nSeq == 2    	
		BxEsto(cDePara,SD1->D1_COD,cLocPad,SD1->D1_QUANT)
	EndIf	
EndIf

If cCodTrans == "T" .Or. cCodTrans == "E"  //Monta Nota de Entrada da Transferencia
   //QUANDO FOR T MUDAR ORIGEM E FORNECEDOR
   If cCodTrans == "T"
		DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
		DbSetOrder(1)
		DbGoTop()
		If DbSeek(xFilial("PD4")+SubStr(xBuffer,85,03))
		   cDePara := PD4->PD4_EMPRES
		   cLocPad := PD4->PD4_LOCPAD
		EndIf
		cForn := SB1->B1_PROC
   EndIf
   DbSelectArea("SA2")
//   DbSetOrder(6)
	DbOrderNickName("KEXSA21")			
   DbGoTop()
   DbSeek(xFilial("SA2")+"1")
   
	DbSelectArea("SF1")       //Caso exista a nota despreza o registro
	DbSetOrder(1)
	If DbSeek( cDePara+cNota+SubStr(xBuffer,83,02)+SA2->A2_COD+SA2->A2_LOJA )
	   If Len(aLog) < 4050	
		   aAdd(aLog, {cAlias,STR0063+cNota+SubStr(xBuffer,83,02)} )	
	   						//"Esta nota de entrada ja foi importada para o sistema := "
		EndIf	   						
	   Return
	EndIf   
	         
	If cPaisLoc != "BRA"		//Chile - Mexico - Venezuela
	
       aImpostos := {}	       
       dbSelectArea("SF4")
	   dbSetOrder(1)
	   dbSeek(xFilial("SF4")+SB1->B1_TE)  //TES

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
	   //³ item 															   ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
	   aImpostos:= TesImpInf(SB1->B1_TE)	   
	EndIf   	
   
	DbSelectArea("SD1")
	RecLock("SD1",.T.)
	SD1->D1_DOCBIS  := SubStr(xBuffer,72,10)
	SD1->D1_FILIAL  := cDePara	//VER DE/PARA
	SD1->D1_COD     := SubStr(xBuffer,06,10)
	SD1->D1_UM      := SB1->B1_UM
	SD1->D1_QUANT   := Val(SubStr(xBuffer,100,11)) 
	If cPaisLoc <> "BRA"				//Chile - Mexico - Venezuela
		SD1->D1_TOTAL   := Round(Val(SubStr(xBuffer,115,14)),nDecs) 	
	Else			//Brasil
		SD1->D1_TOTAL   := Val(SubStr(xBuffer,115,14)) 
	EndIf
	SD1->D1_CUSTO   := SD1->D1_TOTAL
	SD1->D1_VUNIT   := SD1->D1_TOTAL/SD1->D1_QUANT 
	nPIcmSD1 := Val(SubStr(xBuffer,141,06))
	If nPIcmSD1 >= 100.00
		nPIcmSD1 := 99.99
	EndIf	

    If cPaisLoc <> "BRA" .And. Len(aImpostos) > 0		//Chile - Mexico - Venezuela
	   For i:=1 to Len(aImpostos)
	       cCampo := "D1_ALQIMP"+Substr(aImpostos[i][2],10,1)  //Aliquota do Imposto
	       aTam:=TamSX3(cCampo)
	       cCampo1 := "SD1->"+cCampo
	           
	       cCampo := aImpostos[i][7]  // Base do Imposto
	       aTam:=TamSX3(cCampo)
	       cCampo2 := "SD1->"+cCampo
	           
	       cCampo := aImpostos[i][2]  // Valor do Imposto
	       aTam:=TamSX3(cCampo)    
   	       cCampo3 := "SD1->"+cCampo

   		   &(cCampo1):= nPIcmSD1  	
		   &(cCampo2):= Round(SD1->D1_TOTAL,nDecs)
		   &(cCampo3):= Round(IIF(nPIcmSD1>0,SD1->D1_TOTAL*(nPIcmSD1/100),0),nDecs)		
       Next i   
	Else	//Brasil
		   SD1->D1_VALIPI  := Val(SubStr(xBuffer,132,06)) 	
		   SD1->D1_PICM    := nPIcmSD1  	
		   SD1->D1_VALICM  := IIF(nPIcmSD1>0,SD1->D1_TOTAL*(nPIcmSD1/100),0)
		   SD1->D1_BASEICM := SD1->D1_TOTAL
		   SD1->D1_BASEIPI := IIF(SD1->D1_VALIPI>0,SD1->D1_TOTAL,0)		
	EndIf
	SD1->D1_TES     := SB1->B1_TE    
	SD1->D1_CF      := cTes		
	SD1->D1_FORNECE := SA2->A2_COD
	SD1->D1_LOJA    := SA2->A2_LOJA
	SD1->D1_LOCAL   := cLocPad
	SD1->D1_DOC     := cNota			//StrZero(Val(SubStr(xBuffer,76,06)),6)
	SD1->D1_EMISSAO := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) )
	SD1->D1_DTDIGIT := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) )
	SD1->D1_GRUPO   := cGrupo
	SD1->D1_TIPO    := "N"
	SD1->D1_SERIE   := SubStr(xBuffer,83,02)
	SD1->D1_TP      := "PA"
	SD1->D1_DATACUS := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) ) //AAAAMMDD 
	SD1->D1_ITEM    := ""
	SD1->D1_FORMUL  := "N"
	SD1->D1_TIPO_NF := "N"
	SD1->D1_NUMSEQ  := ProxNum()
	MsUnlock()
	nRegSD1 := nRegSD1 + 1
	If nSeq == 2    	
		BxEsto(cDePara,SD1->D1_COD,cLocPad,SD1->D1_QUANT)
	EndIf	
	   
EndIf

If cCodTrans == "T" .Or. cCodTrans == "S"  //Monta Nota de Saida da Transferencia
    DbSelectArea("SA1")
//    DbSetOrder(7)
	DbOrderNickName("KEXSA12")			
    DbGoTop()
    DbSeek(xFilial("SA1")+"999999    ")

	DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
	DbSetOrder(1)
	DbGoTop()
	If DbSeek(xFilial("PD4")+SubStr(xBuffer,03,03))
	   cDePara := PD4->PD4_EMPRES
	   cLocPad := PD4->PD4_LOCPAD
	EndIf

	DbSelectArea("SF2")       //Caso exista a nota despreza o registro
	DbSetOrder(1)
	If DbSeek( cDePara+cNota+SubStr(xBuffer,83,02) )
	   If Len(aLog) < 4050	
		   aAdd(aLog, {cAlias,STR0061+cNota+SubStr(xBuffer,83,02)} )	
	   						//"Esta nota de saida ja foi importada para o sistema := "
		EndIf	   						
	   Return
	EndIf

	Do Case 
		Case cPaisLoc == "BRA"
			__TES     := "521"
		OtherWise		//Chile - Mexico - Venezuela
			__TES     := "599"
	EndCase
	
    If cPaisLoc != "BRA"		//Chile - Mexico - Venezuela
	
       aImpostos := {}	       
       dbSelectArea("SF4")
	   dbSetOrder(1)
	   dbSeek(xFilial("SF4")+__TES)  //TES

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
	   //³ item 															   ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
	   aImpostos:= TesImpInf(__TES)	   
	EndIf   	
	
	DbSelectArea("SD2")
	RecLock("SD2",.T.)
	SD2->D2_DOCBIS  := SubStr(xBuffer,72,10)
	SD2->D2_FILIAL  := cDePara //VER DE/PARA
	SD2->D2_DOC     := cNota			//StrZero(Val(SubStr(xBuffer,76,06) ),6)
	SD2->D2_COD     := SubStr(xBuffer,06,10)
	SD2->D2_UM      := SB1->B1_UM
	SD2->D2_QUANT   := Val(SubStr(xBuffer,100,11)) 	
	nIcmSD2 := Val(SubStr(xBuffer,141,06))
	If nIcmSD2 >= 100.00
		nIcmSD2 := 99.99
	EndIf		          
	
	If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
	   SD2->D2_TOTAL   := Round(Val(SubStr(xBuffer,115,14)),nDecs) 
	   SD2->D2_CUSTO1  := Round(SD2->D2_TOTAL,nDecs)
	   SD2->D2_PRCVEN  := Round(SD2->D2_TOTAL/SD2->D2_QUANT,nDecs) 
       SD2->D2_PRUNIT  := Round(IIF(SD2->D2_TOTAL>0,SD2->D2_TOTAL/SD2->D2_QUANT,0),nDecs)  //Val(SubStr(xBuffer,83,14)) 		
    Else
       SD2->D2_TOTAL   := Val(SubStr(xBuffer,115,14)) 
	   SD2->D2_CUSTO1  := SD2->D2_TOTAL
	   SD2->D2_PRCVEN  := SD2->D2_TOTAL/SD2->D2_QUANT 
	   SD2->D2_PRUNIT  := IIF(SD2->D2_TOTAL>0,SD2->D2_TOTAL/SD2->D2_QUANT,0)  //Val(SubStr(xBuffer,83,14)) 		
    EndIf	   
      
    If cPaisLoc <> "BRA" .And. Len(aImpostos) > 0		//Chile - Mexico - Venezuela
	   For i:=1 to Len(aImpostos)
	       cCampo := "D2_ALQIMP"+Substr(aImpostos[i][2],10,1)//Aliquota do Imposto
	       aTam:=TamSX3(cCampo)
	       cCampo1 := "SD2->"+cCampo
	           
	       cCampo := aImpostos[i][7]  // Base do Imposto
	       aTam:=TamSX3(cCampo)
	       cCampo2 := "SD2->"+cCampo
	           
	       cCampo := aImpostos[i][2]  // Valor do Imposto
	       aTam:=TamSX3(cCampo)    
   	       cCampo3 := "SD2->"+cCampo
	   
   		   &(cCampo1):= nIcmSD2  
		   &(cCampo2):= Round(SD2->D2_QUANT * SD2->D2_PRCVEN,nDecs)
		   &(cCampo3):= Round(IIF(nIcmSD2>0,SD2->D2_TOTAL*(nIcmSD2/100),0),nDecs)		
       Next i   	
	Else		//Brasil
			SD2->D2_PICM    := nIcmSD2  
			SD2->D2_VALICM  := IIF(nIcmSD2>0,SD2->D2_TOTAL*(nIcmSD2/100),0)
			SD2->D2_BASEORI := SD2->D2_QUANT * SD2->D2_PRCVEN
			SD2->D2_BASEICM := SD2->D2_QUANT * SD2->D2_PRCVEN			
	EndIf
	If cPaisLoc == "BRA"
			SD2->D2_TES     := "521"
			SD2->D2_CF      := "522"
	Else		//Chile - Mexico - Venezuela
			SD2->D2_TES     := "599"
			SD2->D2_CF      := "522"
	EndIf
	SD2->D2_CLIENTE := SA1->A1_COD
	SD2->D2_LOJA    := SA1->A1_LOJA
	SD2->D2_LOCAL   := cLocPad
	SD2->D2_EMISSAO := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) ) //AAAAMMDD 
	SD2->D2_GRUPO   := cGrupo
	SD2->D2_TP      := SB1->B1_TIPO
	SD2->D2_SERIE   := SubStr(xBuffer,83,02)
	SD2->D2_EST     := SA1->A1_EST
	SD2->D2_ITEM    := ""
	SD2->D2_CODISS  := ""  	//CONFORME CADASTRO DE PRODUTO
	SD2->D2_NUMSEQ  := ProxNum()
	MsUnlock()
	nRegSD2  := nRegSD2 + 1
	If nSeq == 2 
		BxEsto(cDePara,SD2->D2_COD,cLocPad,-SD2->D2_QUANT)
	EndIf
EndIf

//If cCodTrans == "A" .Or. cCodTrans == "T" .Or. cCodTrans == "S" .Or. cCodTrans == "E"
If cCodTrans == "A"

   DbSelectArea("SD3")
//   DbSetOrder(12)		//D3_FILIAL+D3_DOCBIS+D3_COD
	DbOrderNickName("KEXSD31")			
   If DbSeek(cDePara+SubStr(xBuffer,72,10)+SubStr(xBuffer,06,10))   //Caso ja exista o registro despreza
	   If Len(aLog) < 4050   
		   aAdd(aLog, {cAlias,STR0064+SubStr(xBuffer,72,10)} )	   
	   						//"Esta movimentacao ja foi importada para o sistema := "
		EndIf	   						
	   Return
   EndIf

/*   
   If cCodTrans == "S"
      cCf := "RE4"  
      cTm := "501"
   ElseIf cCodTrans == "E"
      cCf := "DE4"
      cTm := "001"
   ElseIf cCodTrans == "A"
*/   
      If SubStr(xBuffer,111,01) == "-"
         cCf := "RE4"
         cTm := "501"
      Else
      	cCf := "DE4"
      	cTm := "001"
      EndIf
/*      
   ElseIf cCodTrans == "T"
   	cCf := "RE4"
   	cTm := "501"
   EndIf        
*/   
	DbSelectArea("SD3")
	RecLock("SD3",.T.)
	SD3->D3_DOCBIS  := SubStr(xBuffer,72,10)
	SD3->D3_FILIAL  := cDePara  //VER DE/PARA
	SD3->D3_TM      := cTm  
	SD3->D3_CF      := cCf   
	SD3->D3_COD     := SubStr(xBuffer,06,10)
	SD3->D3_UM      := SB1->B1_UM
	SD3->D3_QUANT   := Val(SubStr(xBuffer,100,11))
	SD3->D3_CUSTO1  := Val(SubStr(xBuffer,115,14))
	SD3->D3_LOCAL   := cLocPad
	SD3->D3_DOC     := cNota			//StrZero(Val(SubStr(xBuffer,76,06)),6)
	SD3->D3_EMISSAO := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) )
	SD3->D3_GRUPO   := cGrupo
	SD3->D3_PARCTOT := "T"
	SD3->D3_NUMSEQ  := ProxNum()
	SD3->D3_TIPO    := SB1->B1_TIPO
	SD3->D3_USUARIO := SubStr(cUsuario,7,13)
	MsUnlock()
	nRegSD3 := nRegSD3 + 1
/*	
	If cCodTrans == "T"
     	cCf := "DE4"
     	cTm := "001"
		DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
		DbSetOrder(1)
		DbGoTop()
		If DbSeek(xFilial()+SubStr(xBuffer,85,03))
		   cDePara := PD4->PD4_EMPRES
		   cLocPad := PD4->PD4_LOCPAD
		EndIf
		
		DbSelectArea("SD3")
		RecLock("SD3",.T.)
		SD3->D3_DOCBIS  := SubStr(xBuffer,72,10)
		SD3->D3_FILIAL  := cDePara  //VER DE/PARA
		SD3->D3_TM      := cTm  
		SD3->D3_CF      := cCf  
		SD3->D3_COD     := SubStr(xBuffer,06,10)
		SD3->D3_UM      := SB1->B1_UM
		SD3->D3_QUANT   := Val(SubStr(xBuffer,100,11))
		SD3->D3_CUSTO1  := Val(SubStr(xBuffer,115,14))		
		SD3->D3_LOCAL   := cLocPad
		SD3->D3_DOC     := cNota		//SubStr(xBuffer,76,06)
		SD3->D3_EMISSAO := CtoD(SubStr(xBuffer,27,02)+"/"+SubStr(xBuffer,25,02)+"/"+SubStr(xBuffer,21,04) )
		SD3->D3_GRUPO   := cGrupo
		SD3->D3_PARCTOT := "T"
		SD3->D3_NUMSEQ  := ProxNum()
		SD3->D3_TIPO    := SB1->B1_TIPO
		SD3->D3_USUARIO := SubStr(cUsuario,7,13)
		MsUnlock()
	EndIf
*/	
EndIf	

nRegs := nRegSD1 + nRegSD3

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ ItemSD1  ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 04.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para gravar o campo D2_ITEM das Notas Fiscais		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					               	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         
Static Function ItemSD1()

Local nItemSD1 := 0, cDePara := "  ",cLocPad := "  ",nItemSD2 := 0
Local cCodTrans := SubStr(xBuffer,2,1)
Local cNota
Private cDocSD1    
Private cSerSD1    

If nSeq == 3
	cDocSD1 := SubStr(xBuffer,46,10)
	cSerSD1 := SubStr(xBuffer,257,02) 
Else
	cDocSD1 := SubStr(xBuffer,72,10)
	cSerSD1 := SubStr(xBuffer,83,02) 
EndIf
If !(cPaisLoc $ "BRA|MEX")
   cNota := StrZero(Val(Right(cDocSD1,8)),TamSX3("F2_DOC")[1])	
Else
   cNota := StrZero(Val(Right(cDocSD1,6)),6)	
EndIf

If nSeq == 3 .And. !SubStr(xBuffer,84,01) == "-"  //Quando for arquivo de entrada e
	Return                                         //nao for devolucao despreza
EndIf

nTotSD1 := 0
nTotICM := 0
nTotIPI := 0
nTotDes := 0
nTotIP1 := 0
nTotIP2 := 0
nTotIP3 := 0
nTotIP4 := 0
nTotIP5 := 0
nTotIP6 := 0
nBasIP1 := 0
nBasIP2 := 0
nBasIP3 := 0
nBasIP4 := 0
nBasIP5 := 0
nBasIP6 := 0

DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("PD4")+SubStr(xBuffer,03,03))
   cDePara := PD4->PD4_EMPRES
   cLocPad := PD4->PD4_LOCPAD
EndIf

If cCodTrans == "T"  //Caso seja nota de Transferencia
   //QUANDO FOR T MUDAR ORIGEM
	DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
	DbSetOrder(1)
	DbGoTop()
	If DbSeek(xFilial("PD4")+SubStr(xBuffer,85,03))
	   cDePara := PD4->PD4_EMPRES
	   cLocPad := PD4->PD4_LOCPAD
	EndIf
EndIf

If cCodTrans == "T" .Or. cCodTrans == "E" .Or. cCodTrans == "R"  .Or. cCodTrans == "O"//Monta dados da entrada ou transferencia
	DbSelectArea("SF1")       //Caso exista a nota despreza o registro
	DbSetOrder(1)
	If DbSeek( cDePara+cNota+Right(cSerSD1,6) )
	   Return
	EndIf

	DbSelectArea("SD1")
//	DbSetOrder(10)   
	DbOrderNickName("KEXSD11")
	DbGotop()
	If DbSeek(cDePara+cDocSD1+cSerSD1)
		While !Eof() .And. SD1->D1_FILIAL = cDePara ;
				.And. SD1->D1_DOCBIS = cDocSD1 .And. AllTrim(SD1->D1_SERIE) = AllTrim(cSerSD1)
			RecLock("SD1",.F.)
			nItemSD1 := nItemSD1 + 1
			SD1->D1_ITEM := StrZero(nItemSD1,2)
			MsUnlock()       
			If cPaisLoc <> "BRA" 		//Chile - Mexico - Venezuela
		       nTotIP1 := nTotIP1 + SD1->D1_VALIMP1
		   	   nTotIP2 := nTotIP2 + SD1->D1_VALIMP2
		       nTotIP3 := nTotIP3 + SD1->D1_VALIMP3
  		       nTotIP4 := nTotIP4 + SD1->D1_VALIMP4
 		       nTotIP5 := nTotIP5 + SD1->D1_VALIMP5
		       nTotIP6 := nTotIP6 + SD1->D1_VALIMP6
               nBasIP1 := nBasIP1 + SD1->D1_BASIMP1
               nBasIP2 := nBasIP2 + SD1->D1_BASIMP2
               nBasIP3 := nBasIP3 + SD1->D1_BASIMP3
               nBasIP4 := nBasIP4 + SD1->D1_BASIMP4
               nBasIP5 := nBasIP5 + SD1->D1_BASIMP5
               nBasIP6 := nBasIP6 + SD1->D1_BASIMP6
			Else
		       nTotICM  := nTotICM + SD1->D1_VALICM
		       nTotIPI  := nTotIPI + SD1->D1_VALIPI
		    EndIf   
		    nTotSD1  := nTotSD1 + (SD1->D1_QUANT * SD1->D1_VUNIT)  	
  	        nTotDes  := nTotDes + SD1->D1_VALDESC
			DbSelectArea("SD1")
			DbSkip()	
		End
		DbSkip(-1)	
		DbSelectArea("SF1")
		DbSetOrder(1)
	    If !DbSeek(cDePara+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)
			GravaSF1()	
		EndIf	
		DbSelectArea("SD1")
		DbSkip()	
	EndIf
EndIf

If cCodTrans == "T" .Or. cCodTrans == "S"  //Monta dados da Saida de Transferencia
    nTotIcm := 0
	nTotIPI := 0
	nTotDes := 0
	nTotIP1 := 0
	nTotIP2 := 0
	nTotIP3 := 0
	nTotIP4 := 0
	nTotIP5 := 0
	nTotIP6 := 0
	nBasIP1 := 0
	nBasIP2 := 0
	nBasIP3 := 0
	nBasIP4 := 0
	nBasIP5 := 0
	nBasIP6 := 0

	DbSelectArea("PD4")  //Posiciona no De/Para das Filiais
	DbSetOrder(1)
	DbGoTop()
	If DbSeek(xFilial("PD4")+SubStr(xBuffer,03,03))
	   cDePara := PD4->PD4_EMPRES
	   cLocPad := PD4->PD4_LOCPAD
	EndIf
	
	DbSelectArea("SF2")  //Caso exista a nota despreza o registro
	DbSetOrder(1)
	If DbSeek( cDePara+StrZero(Val(SubStr(xBuffer,50,06)),6)+SubStr(xBuffer,257,02) )
	   Return
	EndIf
           
	DbSelectArea("SD2")
//	DbSetOrder(10)
	DbOrderNickName("KEXSD22")			
	DbGotop()
	If DbSeek(cDePara+cDocSD1+cSerSD1)
		While !Eof() .And.  SD2->D2_FILIAL = cDePara ;
				.And. SD2->D2_DOCBIS = cDocSD1 .And. AllTrim(SD2->D2_SERIE) = AllTrim(cSerSD1)
			
			RecLock("SD2",.F.)
			nItemSD2 := nItemSD2 + 1
			SD2->D2_ITEM := StrZero(nItemSD2,2) 
			MsUnlock()
		    
			If cPaisLoc <> "BRA" 		//Chile - Mexico - Venezuela
		       nTotIP1 := nTotIP1 + SD2->D2_VALIMP1
		   	   nTotIP2 := nTotIP2 + SD2->D2_VALIMP2
		       nTotIP3 := nTotIP3 + SD2->D2_VALIMP3
  		       nTotIP4 := nTotIP4 + SD2->D2_VALIMP4
 		       nTotIP5 := nTotIP5 + SD2->D2_VALIMP5
		       nTotIP6 := nTotIP6 + SD2->D2_VALIMP6
               nBasIP1 := nBasIP1 + SD2->D2_BASIMP1
               nBasIP2 := nBasIP2 + SD2->D2_BASIMP2
               nBasIP3 := nBasIP3 + SD2->D2_BASIMP3
               nBasIP4 := nBasIP4 + SD2->D2_BASIMP4
               nBasIP5 := nBasIP5 + SD2->D2_BASIMP5
               nBasIP6 := nBasIP6 + SD2->D2_BASIMP6
			Else
		       nTotICM  := nTotICM + SD2->D2_VALICM
		       nTotIPI  := nTotIPI + SD2->D2_VALIPI
		    EndIf
    		nTotSD2  := nTotSD2 + SD2->D2_TOTAL		    
	        nTotDes  := nTotDes + SD2->D2_DESCON
			DbSelectArea("SD2")	
			DbSkip()	
		End
		DbSkip(-1)	
		DbSelectArea("SF2")
		DbSetOrder(1)
		
	   If !DbSeek(cDePara+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)  //Grava Cabecalho da nota de saida de Transferencia
			DbSelectArea("SA1")
			dbSetOrder(1)
			DbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA)
  
			DbSelectArea("SF2")
			RecLock("SF2",.T.)
			SF2->F2_DOCBIS  := SD2->D2_DOCBIS
			SF2->F2_FILIAL  := SD2->D2_FILIAL    //VER DE/PARA
			SF2->F2_DOC     := SD2->D2_DOC
			SF2->F2_SERIE   := SD2->D2_SERIE
			SF2->F2_CLIENTE := SA1->A1_COD
			SF2->F2_LOJA    := SA1->A1_LOJA
			SF2->F2_COND    := "001"
			SF2->F2_DUPL    := SD2->D2_DOC
			SF2->F2_EMISSAO := SD2->D2_EMISSAO
			SF2->F2_EST     := SA1->A1_EST
			SF2->F2_TIPOCLI := SA1->A1_TIPO
			                      
			If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
  			   SF2->F2_VALBRUT := Round(nTotSD2,nDecs)   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
			   SF2->F2_VALMERC := Round(nTotSD2,nDecs)   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO				
			   SF2->F2_VALFAT  := Round(nTotSD2,nDecs)    //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO				
			Else
  			   SF2->F2_VALBRUT := nTotSD2   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
			   SF2->F2_VALMERC := nTotSD2   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO				
			   SF2->F2_VALFAT  := nTotSD2    //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUT			   
			EndIf   
			
			If cPaisLoc <> "BRA" 		//Chile - Mexico - Venezuela
		       SF2->F2_VALIMP1  := nTotIP1
		   	   SF2->F2_VALIMP2  := nTotIP2
		       SF2->F2_VALIMP3  := nTotIP3
  		       SF2->F2_VALIMP4  := nTotIP4
 		       SF2->F2_VALIMP5  := nTotIP5
		       SF2->F2_VALIMP6  := nTotIP6
               SF2->F2_BASIMP1  := nBasIP1
               SF2->F2_BASIMP2  := nBasIP2
               SF2->F2_BASIMP3  := nBasIP3
               SF2->F2_BASIMP4  := nBasIP4
               SF2->F2_BASIMP5  := nBasIP5
               SF2->F2_BASIMP6  := nBasIP6
			Else
			   SF2->F2_VALICM  := nTotICM  
			   SF2->F2_BASEICM := nTotSD2   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
			   SF2->F2_VALIPI  := nTotIPI  
			   SF2->F2_BASEIPI := nTotSD2   //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
			   SF2->F2_BASEISS := nTotSD2    //SOMAR PRODUTO ( QTPROD * PRPROD )  DE CADA PRODUTO
			   SF2->F2_VALISS  := nTotICM  				
			EndIf
			SF2->F2_DESCONT := nTotDes  
			SF2->F2_TIPO    := "N" 
			SF2->F2_VEND1   := ""
			SF2->F2_VEND2   := ""
			SF2->F2_DTLANC  := SD2->D2_EMISSAO
			SF2->F2_DTBASE0 := SD2->D2_EMISSAO
			SF2->F2_DTBASE1 := SD2->D2_EMISSAO
			SF2->F2_ESPECIE := "NF"
			SF2->F2_PREFIXO := SD2->D2_SERIE
			SF2->F2_HORA    := SubStr(xBuffer,29,05)
			MsUnlock()
		EndIf	
		DbSelectArea("SD2")
		DbSkip()
	EndIf	
EndIf

Return
*******************************
Static Function GravaSF1()

DbSelectArea("SA2")
dbSetOrder(1)
DbSeek(xFilial("SA2")+SD1->D1_FORNECE+SD1->D1_LOJA)

DbSelectArea("SF1")
RecLock("SF1",.T.)
SF1->F1_DOCBIS  := SD1->D1_DOCBIS
SF1->F1_FILIAL  := SD1->D1_FILIAL  //VER DE/PARA
SF1->F1_DOC     := SD1->D1_DOC
SF1->F1_SERIE   := SD1->D1_SERIE
SF1->F1_FORNECE := SD1->D1_FORNECE
SF1->F1_LOJA    := SD1->D1_LOJA
SF1->F1_DUPL    := SD1->D1_DOC
SF1->F1_EMISSAO := SD1->D1_EMISSAO
SF1->F1_EST     := SA2->A2_EST
SF1->F1_VALMERC := nTotSD1
SF1->F1_VALBRUT := nTotSD1
If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
   SF1->F1_VALIMP1  := Round(nTotIP1,nDecs)
   SF1->F1_VALIMP2  := Round(nTotIP2,nDecs)
   SF1->F1_VALIMP3  := Round(nTotIP3,nDecs)
   SF1->F1_VALIMP4  := Round(nTotIP4,nDecs)
   SF1->F1_VALIMP5  := Round(nTotIP5,nDecs)
   SF1->F1_VALIMP6  := Round(nTotIP6,nDecs)
   SF1->F1_BASIMP1  := Round(nBasIP1,nDecs)
   SF1->F1_BASIMP2  := Round(nBasIP2,nDecs)
   SF1->F1_BASIMP3  := Round(nBasIP3,nDecs)
   SF1->F1_BASIMP4  := Round(nBasIP4,nDecs)
   SF1->F1_BASIMP5  := Round(nBasIP5,nDecs)
   SF1->F1_BASIMP6  := Round(nBasIP6,nDecs)
Else			//Brasil
	SF1->F1_BASEICM := nTotSD1
	SF1->F1_VALICM  := nTotICM
	SF1->F1_BASEIPI := nTotSD1
	SF1->F1_VALIPI  := nTotIPI
	SF1->F1_ICMS    := nTotICM	
EndIf
SF1->F1_TIPO    := "N"
SF1->F1_DESCONT := nTotDes
SF1->F1_DTDIGIT := SD1->D1_EMISSAO
SF1->F1_DTLANC  := SD1->D1_EMISSAO
SF1->F1_ESPECIE := "NF"
MsUnlock()
nRegSF1 := nRegSF1 + 1
nRegs := nRegSF1

If nSeq = 3
	DbSelectArea("SA1")
//	DbSetOrder(7)
	DbOrderNickName("KEXSA12")			
	DbGoTop()
	If DbSeek(xFilial("SA1")+SubStr(xBuffer,06,10))
    Else
		DbGoTop()
		DbSeek(xFilial("SA1")+"999999")
	EndIf
	//Grava NCC da devolucao e a baixa	da mesma	
   GrvNCCBx(SF1->F1_VALBRUT,SF1->F1_FILIAL)
EndIf

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ GravaSE1 ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 16.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao para processar o arquivo de pagamentos	   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         
Static Function GravaSE1()

Local nValor

nValor := Val(SubStr(xBuffer,188,17))

DbselectArea("SA1")
//DbSetOrder(7)
DbOrderNickName("KEXSA12")			
DbGoTop()
If DbSeek(xFilial("SA1")+SubStr(xBuffer,06,10))
Else
	DbGoTop()
	DbSeek(xFilial("SA1")+"999999")
EndIf

If SubStr(xBuffer,205,01) == "-"
   BaixaTit(nValor)    //Baixa titulo de conta corrente
Else
   GravaTit(nValor)    //Grava titulo a receber com base dias fixo
EndIf

nRegSE1 := nRegSE1 + 1
nRegs   := nRegSE1

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GravaNCC ºAutor  ³Ronaldo Ricardo     º Data ³  30/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Grava NCC caso exista saldo negativo no A1_SALDUP	  	  º±±
±±º          ³ 															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaNCC(nVal)

Local cNumTit := GetSx8Num("SE1","E1_NUM")
//Local nVal    :=0
Local aArea   := GetArea()
                                          
DbSelectArea("SE1")
Reclock("SE1",.T.)
SE1->E1_FILIAL   := xFilial("SE1")
SE1->E1_PREFIXO  := "UNI"
SE1->E1_SERIE    := "UNI"
SE1->E1_NUM      := cNumTit
SE1->E1_PARCELA  := "1"
SE1->E1_NATUREZ  := "2101"
SE1->E1_PORTADO  := ""
SE1->E1_AGEDEP   := ""
SE1->E1_CONTA    := ""
SE1->E1_TIPO     := "NCC"
SE1->E1_EMISSAO  := dDataBase
If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
	SE1->E1_VALOR    := Round(nVal,nDecs)
	SE1->E1_SALDO    := Round(nVal,nDecs)
Else			//Brasil
	SE1->E1_VALOR    := nVal
	SE1->E1_SALDO    := nVal
EndIf
SE1->E1_VENCREA  := DataValida(dDataBase,.T.)
SE1->E1_VENCTO   := dDataBase
SE1->E1_VENCORI  := dDataBase
SE1->E1_EMIS1    := dDataBase
SE1->E1_CLIENTE  := SA1->A1_COD
SE1->E1_LOJA     := SA1->A1_LOJA
SE1->E1_NOMCLI   := SA1->A1_NREDUZ
SE1->E1_MOEDA    := 1
SE1->E1_VLCRUZ   := xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)     // Padrao
SE1->E1_STATUS   := Iif(SE1->E1_SALDO>0.01,"A","B")
SE1->E1_SITUACA  := "0"
SE1->E1_ORIGEM   := "KEXA500"                    // Programa de Origem
If cAlias == "PA1" .Or. cAlias == "PA2"
	SE1->E1_ENVELO   := cEnvelo
EndIf	
If cAlias == "SA1" .Or. cAlias == "SE1"		//Se for titulo ou saldo de conta corrente
	SE1->E1_CORRENT := "C"
EndIf
MsUnlock()
ConfirmSx8()

RestArea(aArea)
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BaixaNCC ºAutor  ³Ronaldo Ricardo     º Data ³  30/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Baixa NCC caso o envelope seja Faturado.					  º±±
±±º          ³ 															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BaixaNCC(cEnv,cCli,cLoj)

//Local cEnv,cCli,cLoj,aArea := GetArea()
Local aArea := GetArea()

DbSelectArea("SE1")
//DbSetOrder(17)
DbOrderNickName("KEXSE13")			
If DbSeek(xFilial("SE1")+cEnv)
	While !Eof() .And. SE1->E1_ENVELO = cEnv .And. SE1->E1_FILIAL = xFilial("SE1")
	   If SE1->E1_CLIENTE = cCli .And. SE1->E1_LOJA = cLoj .And. SE1->E1_ENVELO = cEnv
			Reclock("SE1",.F.)
			SE1->E1_SALDO    := 0
			SE1->E1_BAIXA    := dDataBase
			SE1->E1_STATUS   := Iif(SE1->E1_SALDO>0.01,"A","B")
			MsUnlock()
			/*  Nao serao gravadas as baixas dos titulos no SE5
			DbSelectArea("SE5")
	 	    DbSetOrder(7)
			If DbSeek(xFilial("SE5")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA)
				RecLock("SE5",.F.)
			Else
				RecLock("SE5",.T.)
			EndIf	
			//Gravar baixa no SE5
		 	SE5->E5_FILIAL  := xFilial("SE5")
			SE5->E5_DATA    := dDataBase
			SE5->E5_TIPO    := "NCC"	
			SE5->E5_VALOR   := SE1->E1_VALOR
		    SE5->E5_NATUREZ := "2102"
			SE5->E5_BANCO   := "C00"
			SE5->E5_AGENCIA := "."
			SE5->E5_CONTA   := "."
			SE5->E5_DOCUMEN := SE1->E1_NUM+" "+SE1->E1_TIPO
			SE5->E5_RECPAG  := "R"
			SE5->E5_HISTOR  := "COMPENSACAO NCC NR. : "+SE1->E1_NUM
			SE5->E5_TIPODOC := "BA"
			SE5->E5_PREFIXO := SE1->E1_PREFIXO
			SE5->E5_NUMERO  := SE1->E1_NUM
			SE5->E5_PARCELA := SE1->E1_PARCELA
			SE5->E5_CLIFOR  := SE1->E1_CLIENTE
			SE5->E5_LOJA    := SE1->E1_LOJA
			SE5->E5_DTDIGIT := dDataBase
			SE5->E5_MOTBX   := "CMP"
		    SE5->E5_SEQ     := "01"
		 	SE5->E5_DTDISPO := dDataBase
		 	MsUnlock()
		    AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTDISPO,SE5->E5_VALOR,"+")
		    */
		EndIf	
	   DbSelectArea("SE1")
		DbSkip()
	End
EndIf			

RestArea(aArea)
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GrvNCCBx ºAutor  ³Ronaldo Ricardo     º Data ³  06/11/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Grava NCC da devolucao e a baixa	da mesma				  º±±
±±º          ³ 															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrvNCCBx(nVal,cSF1Filial)

Local cNTit := StrZero(Val(SubStr(xBuffer,50,06)),6)
Local aArea := GetArea()

DbSelectArea("SE1")
Reclock("SE1",.T.)
SE1->E1_FILIAL   := xFilial("SE1")
SE1->E1_PREFIXO  := cSF1Filial+SF1->F1_SERIE		//"UNI"
SE1->E1_SERIE    := "UNI"
SE1->E1_NUM      := cNTit
SE1->E1_NUMBIS   := SubStr(xBuffer,46,10)
SE1->E1_PARCELA  := "1"
SE1->E1_NATUREZ  := "2101"
SE1->E1_PORTADO  := ""
SE1->E1_AGEDEP   := ""
SE1->E1_CONTA    := ""
SE1->E1_TIPO     := "NCC"
SE1->E1_EMISSAO  := dDataBase
If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
	SE1->E1_VALOR    := Round(nVal,nDecs)
Else			//Brasil
	SE1->E1_VALOR    := nVal
Endif
SE1->E1_SALDO    := 0	
SE1->E1_VENCREA  := DataValida(dDataBase,.T.)
SE1->E1_BAIXA    := dDataBase
SE1->E1_VENCTO   := dDataBase
SE1->E1_VENCORI  := dDataBase
SE1->E1_EMIS1    := dDataBase
SE1->E1_CLIENTE  := SA1->A1_COD
SE1->E1_LOJA     := SA1->A1_LOJA
SE1->E1_NOMCLI   := SA1->A1_NREDUZ
SE1->E1_MOEDA    := 1
SE1->E1_VLCRUZ   := xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)     // Padrao
SE1->E1_STATUS   := Iif(SE1->E1_SALDO>0.01,"A","B")
SE1->E1_SITUACA  := "0"
SE1->E1_ORIGEM   := "KEXA500"                    // Programa de Origem
MsUnlock()
ConfirmSx8()
/*    Nao serao gravadas as baixas dos titulos no SE5
DbSelectArea("SE5")
DbSetOrder(7)
If DbSeek(xFilial("SE5")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA)
	RecLock("SE5",.F.)
Else
	RecLock("SE5",.T.)
EndIf	
//Gravar baixa no SE5
SE5->E5_FILIAL  := xFilial("SE5")
SE5->E5_DATA    := dDataBase
SE5->E5_TIPO    := "NCC"	
SE5->E5_VALOR   := SE1->E1_VALOR
SE5->E5_NATUREZ := "2102"
SE5->E5_BANCO   := "C00"
SE5->E5_AGENCIA := "."
SE5->E5_CONTA   := "."
SE5->E5_DOCUMEN := SE1->E1_NUM+" "+SE1->E1_TIPO
SE5->E5_RECPAG  := "R"
SE5->E5_HISTOR  := "COMPENSACAO NCC NR. : "+SE1->E1_NUM
SE5->E5_TIPODOC := "BA"
SE5->E5_PREFIXO := SE1->E1_PREFIXO
SE5->E5_NUMERO  := SE1->E1_NUM
SE5->E5_PARCELA := SE1->E1_PARCELA
SE5->E5_CLIFOR  := SE1->E1_CLIENTE
SE5->E5_LOJA    := SE1->E1_LOJA
SE5->E5_DTDIGIT := dDataBase
SE5->E5_MOTBX   := "CMP"
SE5->E5_SEQ     := "01"
SE5->E5_DTDISPO := dDataBase
MsUnlock()

AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTDISPO,SE5->E5_VALOR,"+")
*/
RestArea(aArea)
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GravaTit ºAutor  ³Ronaldo Ricardo     º Data ³  30/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Grava titulo a receber caso exista saldo no A1_SALDUP	  º±±
±±º          ³ ou uma nova entrada de conta corrente a receber. 		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaTit(nVal)

Local cNumTit := GetSx8Num("SE1","E1_NUM"), aArea := GetArea()
Local nDia, dDatVen, dData

nDia := Val(SA1->A1_DIAFIXO)
If nDia > Day(dDatabase)
   dDatVen := CtoD(Str(nDia)+"/"+Str(Month(dDataBase))+"/"+Str(Year(dDataBase)))
Else
   dData   := LastDay(dDatabase) + 1
   dDatVen := CtoD(Str(nDia)+"/"+Str(Month(dData))+"/"+Str(Year(dData)))
EndIf

DbSelectArea("SE1")
Reclock("SE1",.T.)
SE1->E1_FILIAL   := xFilial("SE1")
SE1->E1_PREFIXO  := "UNI"
SE1->E1_SERIE    := "UNI"
SE1->E1_NUM      := cNumTit
SE1->E1_PARCELA  := "1"
SE1->E1_NATUREZ  := "2102"
SE1->E1_PORTADO  := ""
SE1->E1_AGEDEP   := ""
SE1->E1_CONTA    := ""
SE1->E1_TIPO     := "DP"
SE1->E1_EMISSAO  := dDataBase
If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
	SE1->E1_VALOR    := Round(nVal,nDecs)
	SE1->E1_SALDO    := Round(nVal,nDecs)	
Else			//Brasil
	SE1->E1_VALOR    := nVal
	SE1->E1_SALDO    := nVal	
EndIf
SE1->E1_VENCREA  := DataValida(dDatVen,.T.)
SE1->E1_VENCTO   := dDatVen
SE1->E1_VENCORI  := dDatVen
SE1->E1_EMIS1    := dDataBase
SE1->E1_CLIENTE  := SA1->A1_COD
SE1->E1_LOJA     := SA1->A1_LOJA
SE1->E1_NOMCLI   := SA1->A1_NREDUZ
SE1->E1_MOEDA    := 1
SE1->E1_VLCRUZ   := xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)     // Padrao
SE1->E1_STATUS   := Iif(SE1->E1_SALDO>0.01,"A","B")
SE1->E1_SITUACA  := "0"
SE1->E1_ORIGEM   := "KEXA500"                    // Programa de Origem
SE1->E1_CORRENT  := "S"
MsUnlock()
ConfirmSx8()

RestArea(aArea)
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BaixaTit ºAutor  ³Ronaldo Ricardo     º Data ³  16/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Baixa titulo a receber das contas correntes		   		  º±±
±±º          ³ 															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BaixaTit(nValBx)

Local nSaldo

DbSelectArea("SE1")
//DbSetOrder(21)
DbOrderNickName("KEXSE17")			
If DbSeek(xFilial("SE1")+SA1->A1_COD)
   While !Eof() .And. SE1->E1_CLIENTE = SA1->A1_COD  .And. nValBx > 0 .And. SE1->E1_FILIAL = xFilial("SE1")
   
   	If SE1->E1_STATUS = "B"		 //Se ja estiver baixado despreza
   	   DbSKip()
   	   Loop
   	EndiF
   	If SE1->E1_TIPO <> "DP"    //Se nao for de conta corrente despreza
   	   DbSKip()
   	   Loop
   	EndIf
   	
   	nSalTit:= SE1->E1_SALDO
      nSaldo := SE1->E1_SALDO - nValBx
      
		Reclock("SE1",.F.)
		If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
			SE1->E1_SALDO    := Round(IIf(nSaldo>=0,nSaldo,0),nDecs)		
		Else			//Brasil
			SE1->E1_SALDO    := IIf(nSaldo>=0,nSaldo,0)
		Endif
		SE1->E1_BAIXA    := dDataBase		
		SE1->E1_STATUS   := Iif(SE1->E1_SALDO>0.01,"A","B")
		MsUnlock()      

	   nValBx := nValBx - nSalTit
	   
	   DbSelectArea("SE1")
		DbSkip()
		
   End
EndIf

If nValBx > 0   //Se sobrou saldo a baixar grava NCC
	GravaNCC(nValBx)   
EndIf   

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ cgc		³ Autor ³ Wagner Xavier     	³ Data ³	  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o criterio de validacao dos campos			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpL1:=cgc(ExpC1) 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 		  	  ³±±
±±³			 ³ ExpC1 = Numero do CGC									  ³±±
±±³			 ³ ExpC2 = Variavel de Memoria a ser retornada 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³ Aline 22/03/99 Inclusao do parametro cVar 		  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function VerCGC(cCGC,cVar)

LOCAL nCnt
LOCAL i
LOCAL j
LOCAL cDVC
LOCAL nSum
LOCAL nDIG
LOCAL cDIG:=""
LOCAL cSavAlias
LOCAL nSavRec
LOCAL nSavOrd

cCGC  := IIF(cCgc  == Nil,&(ReadVar()),cCGC)
cVar  := If(ValType(cVar) = "U", "M->A1_CGC", cVar)

If cCgc == "00000000000000"
		Return .T.
Endif

nTamanho:=Len(AllTrim(cCGC))
cDVC:=SubStr(cCGC,13,2)
cCGC:=SubStr(cCGC,1,12)
FOR j := 12 TO 13
	nCnt := 1
	nSum := 0
	FOR i := j TO 1 Step -1
		nCnt++
		IF nCnt>9;nCnt:=2;EndIf
		nSum += (Val(SubStr(cCGC,i,1))*nCnt)
	Next i
	nDIG := IIF((nSum%11)<2,0,11-(nSum%11))
	cCGC := cCGC+STR(nDIG,1)
	cDIG := cDIG+STR(nDIG,1)
Next j
lRet:=IIF(cDIG==cDVC,.T.,.F.)
IF !lRet
	IF nTamanho < 14
		cDVC:=SubStr(cCGC,10,2)
		cCPF:=SubStr(cCGC,1,9)
		cDIG:=""
		FOR j := 10 TO 11
			nCnt := j
			nSum := 0
			For i:= 1 To Len(Trim(cCPF))
				nSum += (Val(SubStr(cCPF,i,1))*nCnt)
				nCnt--
			Next i
			nDIG:=IIF((nSum%11)<2,0,11-(nSum%11))
			cCPF:=cCPF+STR(nDIG,1)
			cDIG:=cDIG+STR(nDIG,1)
		Next j
//		IF cDIG != cDVC
//			HELP(" ",1,"CGC")
//		Endif
		lRet:=IIF(cDIG==cDVC,.T.,.F.)
		IF lRet;&cVar:=cCPF+Space(3);EndIF
//	Else
//		HELP(" ",1,"CGC")
	EndIF
EndIF
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GrvAuditoº Autor ³ Ronaldo Ricardo    º Data ³  01/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Grava alteracao da Situacao do Envelope no arquivo do 	  º±±
±±º          ³ Historico do Envelope (PA5).                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GrvAudito(dDatAd,cEnvAd,cStAd,cRespAd,cCliAd,cLojAd,cFilAd)

//Local dDatAd,cEnvAd,cStAd,cRespAd,cCliAd,cLojAd,cFilAd
Local aArea := GetArea()
 
dbSelectArea("PA5")
RecLock("PA5",.T.)
Replace PA5_FILIAL  With  cFilAd
Replace PA5_DATA    With  dDatAd
Replace PA5_ENVELO  With  cEnvAd
Replace PA5_STATUS  With  cStAd
Replace PA5_RESPON  With  cRespAd
Replace PA5_CLIENT  With  cCliAd
Replace PA5_LOJA    With  cLojAd
MsUnlock()

RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GrvSE1   ºAutor  ³Ronaldo Ricardo     º Data ³  08/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Grava titulo a receber das notas fiscais diarias		     º±±
±±º          ³ 															 				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrvSE1(cNFilial)

Local aArea := GetArea(), cParcela := 0
Local nVal  := nTotSD2, cNumBis := SubStr(xBuffer,46,10)
Local cNumtit := ""

If !(cPaisLoc $ "BRA|MEX")
   cNumtit := StrZero(Val(SubStr(xBuffer,48,08)),TamSX3("E1_NUM")[1])	
Else
   cNumtit := StrZero(Val(SubStr(xBuffer,50,06)),6)	
EndIf

DbSelectArea("SE1")
//DbSetOrder(19)
DbOrderNickName("KEXSE15")			
If DbSeek(xFilial("SE1")+cNumBis+cNFilial+"U")
   While !Eof() .And. SE1->E1_NUMBIS = cNumBis .And. SE1->E1_FILIAL = xFilial("SE1")
      nVal := nVal - SE1->E1_VALOR
      cParcela := cParcela + 1
      DbSkip()
   End
EndIf

cParcela := AllTrim(Str(cParcela+1))

If nVal > 0
	DbSelectArea("SE1")
	Reclock("SE1",.T.)
	SE1->E1_FILIAL   := xFilial("SE1")		//A filial do SE1 sera compartilhada
	SE1->E1_PREFIXO  := cNFilial+LEFT(SF2->F2_SERIE,1)	//"UNI"
	SE1->E1_SERIE    := SF2->F2_SERIE		//"UNI"
	SE1->E1_NUM      := cNumTit
	SE1->E1_PARCELA  := cParcela
	SE1->E1_NATUREZ  := "2101"
	SE1->E1_PORTADO  := "C00"
	SE1->E1_AGEDEP   := "."
	SE1->E1_CONTA    := "."
	SE1->E1_TIPO     := GetMv("MV_SIMB1")
	SE1->E1_EMISSAO  := SF2->F2_EMISSAO
	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
		SE1->E1_VALOR    := Round(nVal,nDecs)	
	Else			//Brasil
		SE1->E1_VALOR    := nVal
	Endif
	SE1->E1_SALDO    := 0   //Gravar titulo baixado	
	SE1->E1_VENCREA  := DataValida(SF2->F2_EMISSAO,.T.)
	SE1->E1_BAIXA    := SE1->E1_VENCREA
	SE1->E1_VENCTO   := SF2->F2_EMISSAO
	SE1->E1_VENCORI  := SF2->F2_EMISSAO
	SE1->E1_EMIS1    := SF2->F2_EMISSAO
	SE1->E1_CLIENTE  := SA1->A1_COD
	SE1->E1_LOJA     := SA1->A1_LOJA
	SE1->E1_NOMCLI   := SA1->A1_NREDUZ
	SE1->E1_MOEDA    := 1
	SE1->E1_VLCRUZ   := xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)  
	SE1->E1_STATUS   := Iif(SE1->E1_SALDO>0.01,"A","B")
	SE1->E1_SITUACA  := "0"
	SE1->E1_ORIGEM   := "KEXA500"                    
	MsUnlock()
EndIf

RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BxEsto   ºAutor  ³Ronaldo Ricardo     º Data ³  08/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para baixa do estoque							 			  º±±
±±º          ³ 															  				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BxEsto(cFil,cProd,cLoc,nQuan)

//Local cFil,cLoc,cProd,nQuan
Local aArea := GetArea()

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+cProd)		//A Filial do SB1 sera compartilhada

DbSelectArea("SB2")
DbSetOrder(1)
If DbSeek(cFil+cProd+cLoc)
	RecLock("SB2",.F.)
	SB2->B2_QATU  := SB2->B2_QATU + nQuan
	SB2->B2_VATU1 := (SB2->B2_CM1 * nQuan) + SB2->B2_VATU1
	MsUnlock()
Else	
	CriaSB2(cProd,cLoc)
	DbSelectArea("SB2")
	DbSetOrder(1)
	DbGoTop()
	If DbSeek(cFil+cProd+cLoc)
		RecLock("SB2",.F.)
		SB2->B2_QATU  := SB2->B2_QATU + nQuan
		SB2->B2_VATU1 := (SB2->B2_CM1 * nQuan) + SB2->B2_VATU1
		MsUnlock()
    EndIf
EndIf

RestArea(aArea)

Return		
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ GrvLog   º Autor ³Ronaldo Ricardo     º Data ³  10/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao para gravar o arquivo de log gerado pela importacao º±±
±±º          ³ dos dados do Bisnet para o Microsiga.                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GrvLog()

Local  z   := 0
Private xFim,nHdl,cLin,cArq,cNomArq

cNomArq := "IMPORT"
cArq 	  := "\relato\IMPORT.##R"

nHdl:=fCreate(cArq)
xFim:=CHR(13)+CHR(10)       // Caracter(es) para final de linha
If nHdl==-1
   MsgAlert(OemToAnsi(STR0065))  //"O arquivo nao pode ser executado!","Atencao!"
   Return
Endif

cLin := 			 STR0066+xFim    //"SIGA /KEXA500/v.5.08                                                         Log das Importacoes                                                                     "
cLin := cLin + "*********************************************************************************************************************************************************************"+xFim

If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
   If !MsgAlert(OemToAnsi(STR0067)+cArq,OemToAnsi(STR0000))
		   		//"Ocorreu um erro na gravacao do arquivo de LOG : ","Atencao!"
      Return
   Endif
Endif


For z := 1 to Len(aLog)

   cLin := aLog[z,2] + xFim

   If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
      If !MsgAlert(OemToAnsi(STR0067)+cArq,OemToAnsi(STR0000))
			         //"Ocorreu um erro na gravacao do arquivo de LOG : ","Atencao!"
         Exit
      Endif
   Endif
   
Next
MsgAlert(OemToAnsi(STR0068)+Right(cArq,10),OemToAnsi(STR0000))
			//"Foi gerado o arquivo : ", "Atencao!"
fClose(nHdl)

If MsgYesNo(OemToAnsi(STR0069))  ////"Deseja Visualizar o Arquivo de LOG ?"
	Set Printer TO
	dbCommitAll()
	ourspool(cNomArq)
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³LjAbreCom ³ Autor ³ Pedro Marques         ³ Data ³10.08.00  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Finaliza o Programa e abre os arquivos compartilhados		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³KEXA220													 				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LJAbreCom()

Local cIndSx2,lCdxAxs := .F.
Local nI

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
±±³Fun‡„o	 ³AjustaCod ³ Autor ³ Fabio Fongaro         ³ Data ³24.04.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao para retornar o codigo correto do cliente.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³KEXA500													 				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION AjustaCod(cValor)

LOCAL cPrimeiro := SUBS( cValor , 1 , 1)
LOCAL nResto    := VAL(SUBS( cValor , 2 , 5 )) + 1
LOCAL cMatriz   := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
LOCAL nPrimeiro := AT( cPrimeiro , cMatriz )-1
LOCAL cResp 

cValor    := IIF(cValor=="999999","A00001",cValor)

IF nPrimeiro < 1
  cResp := "0" + STRZERO( nResto, 5)
ELSE
  cResp := SUBS( cMatriz , nPrimeiro , 1 ) + STRZERO( nResto , 5 )
ENDIF  

Return(cResp)  
