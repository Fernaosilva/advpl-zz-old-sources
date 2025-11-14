#include "protheus.ch"
#include "pms.ch"

// data da última atualização realizada
#define PMS_LAST_UPDATED 	"30/04/2015"
#define PMS_DATA_P11 		"07/11/2013"
#DEFINE X3_USADO_EMUSO 			"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€"     
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€°"   
#DEFINE X3_USADONAOOBRIG 		"‚À"   
#DEFINE X3_NAOOBRIGAT 			"Á€" 
#DEFINE X3_RESER 				"şÀ"  
#DEFINE X3_RESEROBRIG 			"ƒ€"  
#DEFINE X3_RESER_NUMERICO 		"øÇ" 
#DEFINE X3_RES					"€€"
#DEFINE X3_RES_NUM_TAMANHO		"š€"

Static lFWCodFil := FindFunction("FWCodFil")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMS       ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente para o SIGAPMS         ³±±
±±³          ³ configurando o SX2,SX3 e SX6.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PMS()
Local nOpca      := 0
Local aAreaSIX   := SIX->(GetArea())
Local aAreaSX1   := SX1->(GetArea())
Local aAreaSX2   := SX2->(GetArea())
Local aAreaSX3   := SX3->(GetArea())
Local aAreaSX5   := SX5->(GetArea())
Local aAreaSX6   := SX6->(GetArea())
Local aAreaSX7   := SX7->(GetArea())
Local aAreaSXA   := SXA->(GetArea())
Local aAreaSXB   := SXB->(GetArea())
Local aSM0		 := AdmAbreSM0()
Local cArqSx2    := "SX2" + aSM0[1][1] + "0"
Local cIndSx2    := cArqSx2
Local lExec		:= .F.

PRIVATE cMessage
PRIVATE aArqUpd  := {}
PRIVATE aREOPEN  := {}

BlockUpd12()

If lExec
	#IFDEF TOP
		TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
	#ENDIF
	
	cMens := STR0001 + CRLF + STR0002 + CRLF + ;
	STR0003 + CRLF + STR0004
	
	// continua apenas se conseguir abrir o SX2 como exclusivo
	If Aviso(STR0005 + " " + PMS_LAST_UPDATED, cMens, {STR0006, STR0007}, 3) == 1 .And. ;
		OpenSX2Excl(cArqSx2,cIndSx2)
		cMens := STR0008 + CRLF + STR0009 + CRLF + STR0010
		
		//  continua apenas se usuario autorizar criacao no SX3
		Processa({|lEnd| PMSProc(@lEnd)}, STR0011, STR0012, .F.)
	EndIf
	
	RestArea(aAreaSIX)
	RestArea(aAreaSX1)
	RestArea(aAreaSX2)
	RestArea(aAreaSX3)
	RestArea(aAreaSX5)
	RestArea(aAreaSX6)
	RestArea(aAreaSX7)
	RestArea(aAreaSXA)
	RestArea(aAreaSXB)
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSProc   ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSProc(lEnd)
Local cTexto	:= ''
Local cFile		:= ""
Local cMask		:= STR0013 + " (*.txt)|*.txt|"
Local cCodigo	:= "DM"
Local nRecno	:= 0
Local nX		:= 0
Local nRecAtu	:= 0
Local aAreaSM0	:= {}
Local nInc		:= 0
Local aSM0		:= AdmAbreSM0()
Local aFil			:= {}
Local cFileLogo 	:= ""

ProcRegua(1)
IncProc(STR0014)

For nInc := 1 To Len( aSM0 )
	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )
	
	RpcClearEnv()
	PMSOpenSm0(.F.)
Next

For nInc := 1 To Len( aSM0 )
	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )

	cTexto += Replicate("-", 128) + CRLF
	cTexto += STR0015 + ": " + aSM0[nInc][1] + " " + STR0016 + ": " + aSM0[nInc][2] + "-" + aSM0[nInc][6] + CRLF

	ProcRegua(10)

	// atualiza Grupo de Campos
	IncProc(STR0055)
	PMSAtuSXG() 	
	
	// atualiza o dicionario de dados
	IncProc(STR0019)
	cTexto += PMSAtuSX3()
	
	// atualiza os parametros
	IncProc(STR0020)
	PMSAtuSX5()
	

	// atualiza os gatilhos
	IncProc(STR0022)
	cTexto += PMSAtuSX7()
	
	// atualiza as configuracoes de schedule
	IncProc( STR0056 )
	PMSAtuSXD()

	__SetX31Mode(.F.)
	For nX := 1 To Len(aArqUpd)
		IncProc(STR0026 + CRLF + aArqUpd[nx])
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0001, STR0027 + ": " + aArqUpd[nx] + ". " + STR0028, {STR0029},2)
			cTexto += STR0030 + ": " + aArqUpd[nx] + CRLF
		EndIf
	Next nX
	
	// atualiza os indices
	ProcRegua(2)

	RpcClearEnv()
	PMSOpenSm0(.F.)
Next

RpcSetEnv( aSM0[1][1], aSM0[1][2],,,,, { "AE1" } )

cTexto := STR0032 + " - " + PMS_LAST_UPDATED + CRLF + cTexto
__cFileLog := MemoWrite(Criatrab(, .F.) + ".log", cTexto)
DEFINE FONT oFont NAME "Courier New" SIZE 8, 15
DEFINE MSDIALOG oDlg TITLE STR0033 From 3,0 to 340,417 PIXEL
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL READONLY
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTER

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX3 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX3()
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
//  X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
//  X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
//  X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

Local aSX3     := {}
Local aEstrut  := {}
Local i        := 0
Local j        := 0
Local lSX3     := .F.
Local cTexto   := ''
Local cAlias   := ''
Local cUltiOrde:= ""
Local nTamFilial:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 )
Local nTamTrf	:= getTamSXG( "014", 12 )[1]
Local nTamDoc	:= getTamSXG( "018", 09 )[1]
Local nTamFil	:= getTamSXG( "033", nTamFilial )[1]
Local nTamFco	:= getTamSXG( "051", 09 )[1]
local aAltersx3 := {}

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME"} 

If GetNewPar("MV_RMCOLIG",0) > 0 
			
	aAdd( aSX3 ,{"SCP" ,ProxSX3('SCP','CP_MSIDENT') ,"CP_MSIDENT" ,"C" ,10 ,0 ,;
				"Ident.Reg." ,"Ident.Reg." ,"Ident.Reg." ,"Ident. Registros"   ,"Ident. Registros"   ,"Ident. Registros"   ,;
				""                ,""                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,9 ,""   ,"" ,""  ,"L" ,"N" ,;
				"V"  ,"R"  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
				"" ,""    ,"" ,""}) 
	aAdd(aAlterSX3,{"SCP" ,ProxSX3('SCP','CP_MSIDENT') ,"CP_MSIDENT" ,"C" ,10 ,0 ,;
				"Ident.Reg." ,"Ident.Reg." ,"Ident.Reg." ,"Ident. Registros"   ,"Ident. Registros"   ,"Ident. Registros"   ,;
				""                ,""                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,9 ,""   ,"" ,""  ,"L" ,"N" ,;
				"V"  ,"R"  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
				"" ,""    ,"" ,""}) 
EndIf

If PMSX3Field("AFB_DMT", "X3_VISUAL", "V" )
	lSX3 := .T.
	cAlias += "/AFB"
	aAdd(aArqUpd, "AFB")
EndIf

PMSX3Field("AF9_PRODFA", "X3_FOLDER","5")
PMSX3Field("AF9_PRODUC", "X3_ORDEM","78")
PMSX3Field("AF9_QTDEQP", "X3_ORDEM","79")
PMSX3Field("AF9_PRODUN", "X3_ORDEM","80")
PMSX3Field("AF9_TIPO  ", "X3_ORDEM","81")
PMSX3Field("AF9_ESPECI", "X3_ORDEM","82")
PMSX3Field("AF9_UNIT  ", "X3_ORDEM","83")
PMSX3Field("AF9_FIX   ", "X3_ORDEM","84")
PMSX3Field("AF9_TRTSEC", "X3_ORDEM","85")
PMSX3Field("AF9_BCOMPO", "X3_ORDEM","86")
PMSX3Field("AF9_TPPRDE", "X3_ORDEM","87")
PMSX3Field("AF9_UNIBDI", "X3_ORDEM","88")
PMSX3Field("AF9_TPQUAN", "X3_ORDEM","89")
PMSX3Field("AF9_TPQUAN", "X3_WHEN","AF8ComAJT(AF8->AF8_PROJET)")
PMSX3Field("AF9_TPQUAN", "X3_RELACAO",'"2"')
PMSX3Field("AF9_FERRAM", "X3_VALID" ,"Positivo() .AND. ExecTemplate('CCTAF9Calc',.F.,.F.,{ 1 })") // CCTAF9Calc()
PMSX3Field("AF9_FERRAM", "X3_FOLDER","1")
PMSX3Field("AF9_VALFER", "X3_FOLDER","1")

//22.11.2013 - FIM
ProcRegua(Len(aSX3))

For i:= 1 To Len(aAlterSX3)
	If !Empty(aAlterSX3[i][1])
		If dbSeek(aAlterSX3[i,3])
			lSX3	:= .T.
			If !(aAlterSX3[i,1]$cAlias)
				cAlias += aAlterSX3[i,1]+"/"
				aAdd(aArqUpd,aAlterSX3[i,1])
			EndIf
			RecLock("SX3",.F.)
			For j:=1 To Len(aAlterSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aAlterSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0040)
		Endif
	EndIf
Next i

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0040)
		Endif
	EndIf
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX5 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX5()
//  "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"

Local aSX5   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.

If (cPaisLoc == "BRA")
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Else
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
			lSX5	:= .T.
			RecLock("SX5",.T.)
			
			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0042)
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX7 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX7()
//  X7_CAMPO X7_SEQUENC X7_REGRA X7_CDOMIN X7_TIPO X7_SEEK X7_ALIAS X7_ORDEM X7_CHAVE X7_PROPRI X7_CONDIC

Local aSX7    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local cAlias  := ""
Local cTexto  := ""
Local nTamSX7 := 0

If (cPaisLoc == "BRA")
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
Else
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
EndIf

//2009.10.12
Aadd(aSX7,{"AFB_CONSUM", "002","M->AFB_DMT * M->AFB_CUSTO * M->AFB_CONSUM","AFB_VALOR","P","N","",0,"","","T"})
Aadd(aSX7,{"AFB_CONSUM", "003","A203GDCalcCust()","AF9_CUSTO","P","N","",0,"","","T"})
Aadd(aSX7,{"AFB_CUSTO" , "002","M->AFB_DMT * M->AFB_CUSTO * M->AFB_CONSUM" ,"AFB_VALOR","P","N","",0,"","","T"})
Aadd(aSX7,{"AFB_CUSTO" , "003","A203GDCalcCust()","AF9_CUSTO","P","N","",0,"","","T"})

Aadd(aSX7,{"AFB_DMTP", "003","M->AFB_DMT * M->AFB_CUSTO * M->AFB_CONSUM","AFB_VALOR","P","N","",0,"","","T"})
Aadd(aSX7,{"AFB_DMTP", "004","A203GDCalcCust()","AF9_CUSTO","P","N","",0,"","","T"})
Aadd(aSX7,{"AFB_DMTT", "003","M->AFB_DMT * M->AFB_CUSTO * M->AFB_CONSUM","AFB_VALOR","P","N","",0,"","","T"})
Aadd(aSX7,{"AFB_DMTT", "004","A203GDCalcCust()","AF9_CUSTO","P","N","",0,"","","T"})

If SX7->(dbSeek("AFB_DMTP  002"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf
If SX7->(dbSeek("AFB_DMTP  003"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf
If SX7->(dbSeek("AFB_DMTT  002"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf
If SX7->(dbSeek("AFB_DMTT  003"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf
         
// 14.11.2013
aAdd(aSX7,{"AF3_PRODUT","007",'GetMv("MV_SIMB"+RetFldProd(SB1->B1_COD,"B1_MCUSTD"))',"AF3_SIMBMO","P","S","SB1",1,'xFilial("SB1")+M->AF3_PRODUT',"","S"})
// 14.11.2013
ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(PadR(aSX7[i,1],Len(SX7->X7_CAMPO))+PadR(aSX7[i,2],Len(SX7->X7_SEQUENC)))
			RecLock("SX7",.T.)
			
			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Gatilhos...") //
		EndIf
	EndIf
Next i

If !Empty(cAlias)
	cTexto := STR0046 + "  " + cAlias + CRLF
EndIf

Return( cTexto )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSIGAPMS³ Autor ³ Wagner Mobile Costa   ³ Data ³ 31.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Refaz a sequencia de lancamentos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UpdSeqLan - Para execucao a partir do Ap6Rmt               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function UpdSIGAPMS()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
Private __lPyme  := .F.

BlockUpd12()


Return

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

PmsOpenSM0(.T.)
DbGoTop()

lHistorico 	:= MsgYesNo(STR0049 + "v. " + PMS_LAST_UPDATED + "? " + STR0050, STR0001)
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0051

ACTIVATE 	WINDOW oMainWnd ICONIZED ;
ON INIT If(lHistorico,(Processa({|lEnd| PMSProc(@lEnd)}, STR0052, STR0053, .F.), oMainWnd:End()), oMainWnd:End())

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSX3FIELD³ Autor ³ Adriano Ueda          ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo do SX3                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cField      - campo do Protheus a ser atualizado           ³±±
±±           ³ cSX3Field   - campo do SX3 a ser atualizado                ³±±
±±           ³ uNewValue   - novo valor a ser gravado                     ³±±
±±           ³ uTestValue  - valor de teste                               ³±±
±±           ³ bBlockValue - bloco de teste (opcional - nao implementado) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPms                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSX3Field(cField, cSX3Field, uNewValue, uTestValue, bBlockValue)
Return PMSUpdField("SX3", 2, cField, cSX3Field, uNewValue, uTestValue, bBlockValue)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSXFIELD ³ Autor ³ Adriano Ueda          ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada             ³±±
±±           ³ cIndexKey   - índice de pesquisa utilizado                 ³±±
±±           ³ cField      - campo a ser atualizado                       ³±±
±±           ³ uNewValue   - novo valor a ser gravado                     ³±±
±±           ³ uTestValue  - valor de teste                               ³±±
±±           ³ bBlockValue - bloco de teste (opcional - nao implementado) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                        ³±±
±±³          ³ .F., caso contrário                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPms                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSXField(cAlias, cIndexKey, cField, uNewValue, uTestValue, bBlockValue)
Return PMSUpdField(cAlias, 1, cIndexKey, cField, uNewValue, uTestValue, bBlockValue)

Function PMSUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue, bBlockValue)
Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

dbSelectArea(cAlias)
(cAlias)->(dbSetOrder(nOrder))

// verifica se o registro existe no alias
If !(cAlias)->(dbSeek(cIndexKey))
	RestArea(aArea)
	Return lRet
EndIf

// verificar se o campo existe no alias
nFieldPos := (cAlias)->(FieldPos(cField))

If nFieldPos == 0
	RestArea(aArea)
	Return lRet
EndIf

aStruct := (cAlias)->(dbStruct())
nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
uValueField := (cAlias)->(FieldGet(nFieldPos))

If bBlockValue == Nil
	
	// teste por valor
	If uTestValue == Nil
		
		If nPosFIELD >0
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(uValueField)
				uTestValue  := AllTrim(uNewValue)
			EndIf
		EndIf
		
		// Somente atualiza se o valor gravado no campo (uValueField) for diferente do novo valor (uNewValue)
		lRet := !(uValueField == uTestValue)
		
		If lRet
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()
		EndIf
		
		RestArea(aArea)
		
	Else
		
		If nPosFIELD >0
			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf
		
		// se o teste existe, testa e altera o valor
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()
			
			RestArea(aArea)
			lRet := .T.
		EndIf
	EndIf
Else
	// teste por bloco - nao implementado
EndIf

RestArea(aArea)
Return lRet

User Function UPDPMS()
UPDSIGAPMS()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PmsOpenSM0 ³ Autor ³Adriano Ueda          ³ Data ³20/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PmsOpenSM0(lShared)
Local lOpen := .F.
Local i := 0

For i := 1 To 20
	
	dbUseArea(.T. ,,"SIGAMAT.EMP" ,"SM0" ,lShared ,.F.)
	
	If !Empty(Select("SM0"))
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep(500)
Next i

Return lOpen

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdAFUAFI ºAutor  ³Reynaldo Miyashita  º Data ³  14.05.2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdAFUAFI()
Local aArea     := GetArea()
Local aAreaSM0  := {}
Local aCampos   := { "$SD3_RECNO" ,"$AFU_RECNO" ,"$AFI_RECNO" ,"D3_PROJPMS" ,"D3_TASKPMS" ,"D3_LOCAL" ,"D3_COD" ,"D3_EMISSAO" ,"D3_NUMSEQ" }
Local aCab      := {}
Local nInc		:= 0
Local aSM0		:= AdmAbreSM0()

PRIVATE __cFileLog := ""
PRIVATE nOutfile   := 0

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
Private __lPyme  := .F.

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

PmsOpenSM0(.T.)
DbGoTop()

lHistorico 	:= MsgYesNo("Esta rotina tem a finalidade de excluir a amarracao de movimentacao financeira com o projeto quanto este foi gerado através de um apontamento de recursos." , "BOPS: 00000125337/P10")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0051

ACTIVATE 	WINDOW oMainWnd ICONIZED ;
ON INIT oMainWnd:End()

// continua apenas se conseguir abrir o SX2 como exclusivo
If lHistorico
	__cFileLog	:= Criatrab( , .f. ) + ".LOG"
	nOutfile	:= FCreate( __cFileLog, 0 )

	For nInc := 1 To Len( aSM0 )
		RpcSetType(3)
		RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )

		aCab := LoadCab( aCampos )
		Processa( { || AFUxAFI( aSM0[nInc][1], aSM0[nInc][2], aCab ) }, "Processando..." )
	Next

	//
	fClose(nOutfile)
EndIf

Alert("Atualização efetuada!" +CRLF+ "Gerado o arquivo de log:" + __cFileLog )

RestArea(aArea)

Return .T.

Static Function AFUxAFI(cCodigo ,cFilial1 ,aCab)
Local aArea  := GetArea()
Local aItens := {}

Processa( {||aItens := LoadTable()} ,"Analisando registro das tabelas SD3 x AFU x AFI")

If !Empty(aItens)
	cMensagem := "Foram encontrados: " + str(Len(aItens) ,12 ,0)
Else
	cMensagem := "Não foi encontrado registros nas tabelas SD3, AFI e AFU"
EndIf

Processa( {||GravaTexto( cCodigo ,cFilial1, aCab ,aItens ,cMensagem )} ,"Gravando em arquivo texto")
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO4     ºAutor  ³Microsiga           º Data ³  04/25/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LoadTable()
Local aArea := GetArea()
Local aAreaAFU := AFU->(GetArea())
Local aAreaAFI := AFI->(GetArea())
Local aItens := {}
Local nCntRegua := 0
Local aItem := {}
Local cRevisa := ""

ProcRegua(100)
dbSelectArea("SD3")
dbSetOrder(1) // D3_FILIAL+D3_OP+D3_COD+D3_LOCAL
dbSeek(xFilial())
While SD3->(!Eof()) .AND. SD3->D3_FILIAL == xFilial("SD3")
	aItem := {}
	IncProc("Processando: " + SD3->D3_COD + " " + Dtoc(SD3->D3_EMISSAO) + " " + SD3->D3_NUMSEQ )
	If ++nCntRegua > 100
		nCntRegua := 0
		ProcRegua(100)
	EndIf
	
	aAdd(aItem ,SD3->(Recno()))
	dbSelectArea("AFU")
	dbSetOrder(2) // AFU_FILIAL+AFU_CTRRVS+AFU_COD+AFU_LOCAL+DTOS(AFU_DATA)+AFU_NUMSEQ
	If dbSeek(xFilial()+"1"+SD3->(D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)+D3_NUMSEQ))
		aAdd(aItem ,AFU->(Recno()))
	Else
		aAdd(aItem ," ")
	EndIf
	
	cRevisa := Posicione("AF8",1,xFilial("AF8")+SD3->D3_PROJPMS,"AF8_REVISA") // revisao atual
	dbSelectArea("AFI")
	dbSetOrder(2) // AFI_FILIAL+AFI_COD+AFI_LOCAL+DTOS(AFI_EMISSA)+AFI_NUMSEQ+AFI_PROJET+AFI_REVISA+AFI_TAREFA
	If dbSeek(xFilial()+SD3->(D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)+D3_NUMSEQ+D3_PROJPMS+cRevisa+D3_TASKPMS))
		aAdd(aItem ,AFI->(Recno()))
	Else
		aAdd(aItem ," ")
	EndIf
	
	aAdd(aItem ,SD3->D3_PROJPMS)
	aAdd(aItem ,SD3->D3_TASKPMS)
	aAdd(aItem ,SD3->D3_COD)
	aAdd(aItem ,SD3->D3_EMISSAO)
	aAdd(aItem ,SD3->D3_NUMSEQ)
	aAdd(aItem ,SD3->D3_TM)
	aAdd(aItem ,SD3->D3_UM)
	aAdd(aItem ,SD3->D3_QUANT)
	aAdd(aItem ,SD3->D3_CUSTO1)
	
	aAdd(aItens ,aItem)
	
	dbSelectArea("SD3")
	dbSkip()
EndDo
restArea(aAreaAFI)
restArea(aAreaAFU)
restArea(aArea)
aSort(aItens ,,,{|x,y| x[4]+x[5]+x[6]+Dtos(x[7])<y[4]+y[5]+y[6]+dtos(Y[7])})
Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO4     ºAutor  ³Microsiga           º Data ³  04/25/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LoadCab( aCampos )
Local aArea    := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local aTitulos := {}
Local nCount := 0

For nCount := 1 to Len(aCampos)
	If Left(aCampos[nCount],1) == "$"
		aAdd( aTitulos ,SubStr(aCampos[nCount],2,len(aCampos[nCount])-1))
	Else
		dbSelectArea("SX3")
		dbSetOrder(2)
		If dbSeek(aCampos[nCount])
			aAdd( aTitulos ,X3Titulo())
		Else
			aAdd( aTitulos ,aCampos[nCount] )
		EndIf
	EndIf
Next nCount

RestArea(aAreaSX3)
RestArea(aArea)
Return aTitulos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO4     ºAutor  ³Microsiga           º Data ³  04/25/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaTexto( cCodigo ,cFilial1 ,aCabec ,aItens ,cMensagem )
Local aArea := GetArea()
Local cTexto   := ""
Local nCount := 0
Local nField := 0

cTexto := "Empresa: " + cCodigo + " Filial: " + cFilial1 + CRLF
nBytesRead := len(cTexto)
If FWRITE(nOutfile, cTexto, nBytesRead) < nBytesRead
	conout("Write fault: " + FERROR())
EndIf

If !Empty( cMensagem )
	cTexto := cMensagem  + CRLF
	nBytesRead := len(cTexto)
	If fWrite(nOutfile, cTexto, nBytesRead) < nBytesRead
		conout("Write fault: " + FERROR())
	EndIf
EndIf

If len(aCabec)>0 .and. Len(aItens) >0
	cTexto := ""
	For nField := 1 to len(aCabec)
		cTexto += aCabec[nField] +";"
	Next nField
	cTexto := Left(cTexto ,len(cTexto)-1) + CRLF
	nBytesRead := len(cTexto)
	If FWRITE(nOutfile, cTexto, nBytesRead) < nBytesRead
		conout("Write fault: " + FERROR())
	EndIf
	
	ProcRegua(Len(aItens))
	
	For nCount := 1 to len(aItens)
		IncProc()
		dbGoto( Val(aItens[nCount ,09]))
		cTexto := ""
		For nField := 1 to len(aItens[nCount])
			If ValType(aItens[nCount ,nField])=="D"
				cTexto += dtoc(aItens[nCount ,nField]) +";"
			ElseIf ValType(aItens[nCount ,nField])=="N"
				If aItens[nCount ,nField] == int(aItens[nCount ,nField])
					cTexto += str(aItens[nCount ,nField]) +";"
				Else
					cTexto += str(aItens[nCount ,nField],18,6) +";"
				EndIf
			Else
				cTexto += aItens[nCount ,nField] +";"
			EndIF
			
		Next nField
		cTexto := Left(cTexto ,len(cTexto)-1) + CRLF
		nBytesRead := len(cTexto)
		
		If FWRITE(nOutfile, cTexto, nBytesRead) < nBytesRead
			conout("Write fault: "+ FERROR())
		EndIf
	Next nCount
EndIf

RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSXG ³ Autor ³Clovis Magenta Cunha   ³ Data ³20/05/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXG                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSXG()

Local aSX3	 := {}
Local i,j,nX := 0

Aadd(aSX3,{"QAC_FUNCAO","051"})
Aadd(aSX3,{"QAC_NIVSUP","051"})

dbSelectArea("SX3")
dbSetOrder(2)
For nx := 1 to Len(aSX3)
	If dbSeek(aSX3[nx][1])
		RecLock("SX3",.F.)
		SX3->X3_GRPSXG := aSX3[nx][2]
		MsUnlock()
	EndIf
Next

Return(.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  UPDPMS001  ºAutor  ³Clovis Magenta      º Data ³  20/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Abaixo, funcoes para compatibilizar o dicionario para re-  º±±
±±º          ³ ceber a nova funcionalidade do PMS na Versão 11 - ESFORÇO  º±±
±±º          ³ e RESTRIÇOES                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ U_UPDP11PMS                                  	           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPMS001()

UPDP11VERSION()

Return

/*
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Função de questionamento sobre execução do compatibilizador           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
*/
Static Function UPDP11VERSION()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
Private __lPyme  := .F.

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

PmsOpenSM0(.T.)
DbGoTop()

lHistorico 	:= MsgYesNo(STR0049 + "v. " + PMS_DATA_P11 + "? " + STR0050, STR0001)
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0051

ACTIVATE 	WINDOW oMainWnd ICONIZED ;
ON INIT If(lHistorico,(Processa({|lEnd| PMSP11(@lEnd)}, STR0052, STR0053, .F.), oMainWnd:End()), oMainWnd:End())

Return           

/*
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Função de Aplicação das alterações nos dicionários                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
*/
Static Function PMSP11(lEnd)
Local cTexto	:= ''
Local cFile		:= ""
Local cMask		:= STR0013 + " (*.txt)|*.txt|"
Local cCodigo	:= "DM"
Local nRecno	:= 0
Local nX		:= 0

Local nRecAtu	:= 0
Local aAreaSM0	:= {}

Local nInc		:= 0
Local aSM0		:= AdmAbreSM0()

PRIVATE aArqUpd:= {}
ProcRegua(1)
IncProc(STR0014)

For nInc := 1 To Len( aSM0 )
	RpcSetType( 3 )
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )
	
	RpcClearEnv()
	PMSOpenSm0(.F.)
Next

For nInc := 1 To Len( aSM0 )
	RpcSetType( 3 )
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )
	
	cTexto += Replicate("-", 128) + CRLF
	cTexto += STR0015 + ": " + aSM0[nInc][1] + " " + STR0016 + ": " + aSM0[nInc][2] + "-" + aSM0[nInc][6] + CRLF
	
	__SetX31Mode(.F.)
	For nX := 1 To Len(aArqUpd)
		IncProc(STR0026 + CRLF + aArqUpd[nx])
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0001, STR0027 + ": " + aArqUpd[nx] + ". " + STR0028, {STR0029},2)
			cTexto += STR0030 + ": " + aArqUpd[nx] + CRLF
		EndIf
	Next nX

	RpcClearEnv()
	PMSOpenSm0(.F.)
Next

RpcSetEnv( aSM0[1][1], aSM0[1][2],,,,, { "AE1" })

cTexto := STR0032 + " - " + PMS_DATA_P11 + CRLF + cTexto
__cFileLog := MemoWrite(Criatrab(, .F.) + ".log", cTexto)
DEFINE FONT oFont NAME "Courier New" SIZE 8, 15
DEFINE MSDIALOG oDlg TITLE STR0033 From 3,0 to 340,417 PIXEL
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL READONLY
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTER

Return(.T.)
      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AdmAbreSM0³ Autor ³ Orizio                ³ Data ³ 22/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array com as informacoes das filias das empresas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AdmAbreSM0()
	Local aArea			:= SM0->( GetArea() )
	Local aAux			:= {}
	Local aRetSM0		:= {}
	Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
	Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

	If lFWLoadSM0
		aRetSM0	:= FWLoadSM0()
	Else
		DbSelectArea( "SM0" )
		SM0->( DbGoTop() )
		While SM0->( !Eof() )
			aAux := { 	SM0->M0_CODIGO,;
						IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
						"",;
						"",;
						"",;
						SM0->M0_NOME,;
						SM0->M0_FILIAL }

			aAdd( aRetSM0, aClone( aAux ) )
			SM0->( DbSkip() )
		End
	EndIf

	RestArea( aArea )
Return aRetSM0









////////////////////////////////////////////////////////////////////////////////////////
// Funcao UPDPMS Comentada pelo fato da inutilização da mesma no momento.
//
// M a n t e r   f u n c o e s   p a r a   d e s e n v o l v i m e n t o   f u t u r o.
// ------------------------------------------------------------------------------------
//    

/*  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDPMS    ³Autor³ Clovis Magenta          ³Data  ³ 12.11.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao de dicionario de dados                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Function UpdPMS()      
Local aRet := {{},{},{},{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SX5                                    ³
//³ aRet[05] - Array com os dados SX7                                    ³
//³ aRet[06] - Array com os dados SXA                                    ³
//³ aRet[07] - Array com os dados SXB                                    ³
//³ aRet[08] - Funcao especifica para ser executada durante o Update     ³
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[1] := {'SX2', 1, AtuSX2()}
aRet[3] := {'SX3', 2, AtuSX3()}
aRet[5] := {'SX7', 1, AtuSX7()}
aRet[9] := {'SX6', 1, AtuSX6()}
aRet[10] := {'', 0,{}}
Return(aRet)


STATIC FUNCTION AtuSX2()
Local aRetX2 := {}
Local aAreaSX2 := SX2->(GetArea())

AAdd(aRetX2, {	{'X2_CHAVE'		, "AFM" },	{'X2_UNICO'	, 'AFM_FILIAL+AFM_PROJET+AFM_REVISA+AFM_TAREFA+AFM_NUMOP+AFM_ITEMOP+AFM_SEQOP+AFM_TRT'  } })
AAdd(aRetX2, {	{'X2_CHAVE'		, "AFG" },	{'X2_UNICO'	, 'AFG_FILIAL+AFG_PROJET+AFG_REVISA+AFG_TAREFA+AFG_NUMSC+AFG_ITEMSC+AFG_AFAITE+AFG_TRT' } })

RestArea(aAreaSX2)

Return aRetX2
                  

STATIC FUNCTION AtuSx3()
Local asx3 := {}
Local aAreaSX3 := SX3->(GetArea())

AAdd( asx3 , {{ 'X3_ARQUIVO','AJK'},{ 'X3_ORDEM','14'},{ 'X3_CAMPO','AJK_OBS'};
,{ 'X3_TIPO','M'},{ 'X3_TAMANHO',80},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Observações'},{ 'X3_TITSPA','Observac.'},{ 'X3_TITENG','Notes'};
,{ 'X3_DESCRIC','Observações'},{ 'X3_DESCSPA','Observaciones'},{ 'X3_DESCENG','Notes'};
,{ 'X3_PICTURE',''},{ 'X3_VALID',''},{ 'X3_USADO','€€€€€€€€€€€€€€ '};
,{ 'X3_RELACAO','P701MSMM(AJK_CODMEM)'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV','†À'},{ 'X3_CHECK',''},{ 'X3_TRIGGER',''};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','N'},{ 'X3_VISUAL','A'};
,{ 'X3_CONTEXT','V'},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN',''},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER',''},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV','N'};
,{ 'X3_ORTOGRA','N'},{ 'X3_IDXFLD','N'},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AE8'},{ 'X3_ORDEM','40'},{ 'X3_CAMPO','AE8_CODRD0'};
,{ 'X3_TIPO','C'},{ 'X3_TAMANHO',6},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Participante'},{ 'X3_TITSPA','Participante'},{ 'X3_TITENG','Participante'};
,{ 'X3_DESCRIC','Codigo do Participante'},{ 'X3_DESCSPA','Codigo do Participante'},{ 'X3_DESCENG','Codigo do Participante'};
,{ 'X3_PICTURE','@!'},{ 'X3_VALID','Vazio().OR.ExistCpo("RD0")'},{ 'X3_USADO','€€€€€€€€€€€€€€ '};
,{ 'X3_RELACAO',''},{ 'X3_F3','RD0'},{ 'X3_NIVEL',1};
,{ 'X3_RESERV','–€'},{ 'X3_CHECK',''},{ 'X3_TRIGGER',''};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','S'},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN','PMRD0WHEN()'},{ 'X3_INIBRW','PMRD0WHEN()'};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','1'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_ORDEM','87'},{ 'X3_CAMPO','AF9_HESF'};
,{ 'X3_TIPO','N'},{ 'X3_TAMANHO',12},{ 'X3_DECIMAL',2};
,{ 'X3_TITULO','Esforço Hrs.'},{ 'X3_TITSPA','Esforço Hrs.'},{ 'X3_TITENG','Esforço Hrs.'};
,{ 'X3_DESCRIC','Esforço da Tarefa em Hrs.'},{ 'X3_DESCSPA','Esforço da Tarefa em Hrs.'},{ 'X3_DESCENG','Esforço da Tarefa em Hrs.'};
,{ 'X3_PICTURE','@E 999999999.99'},{ 'X3_VALID',''},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO',''},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER','S'};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','S'},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN',''},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_ORDEM','88'},{ 'X3_CAMPO','AF9_TPTRF'};
,{ 'X3_TIPO','C'},{ 'X3_TAMANHO',1},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Tipo Tarefa'},{ 'X3_TITSPA','Tipo Tarefa'},{ 'X3_TITENG','Tipo Tarefa'};
,{ 'X3_DESCRIC','Tipo de Tarefa'},{ 'X3_DESCSPA','Tipo de Tarefa'},{ 'X3_DESCENG','Tipo de Tarefa'};
,{ 'X3_PICTURE','@!'},{ 'X3_VALID','Pertence("123")'},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO','"1"'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER',''};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','S'},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX','1=Duração Fixa;2=Esforço Fixo;3=Unidade Fixa'},{ 'X3_CBOXSPA','1=Duração Fixa;2=Esforço Fixo;3=Unidade Fixa'},{ 'X3_CBOXENG','1=Duração Fixa;2=Esforço Fixo;3=Unidade Fixa'};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN',''},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_ORDEM','89'},{ 'X3_CAMPO','AF9_AGCRTL'};
,{ 'X3_TIPO','C'},{ 'X3_TAMANHO',1},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Agendamento'},{ 'X3_TITSPA','Agendamento'},{ 'X3_TITENG','Agendamento'};
,{ 'X3_DESCRIC','Agendamento de Controle'},{ 'X3_DESCSPA','Agendamento de Controle'},{ 'X3_DESCENG','Agendamento de Controle'};
,{ 'X3_PICTURE','@!'},{ 'X3_VALID','Pertence("12")'},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO','"2"'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER',''};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','S'},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX','1=Sim;2=Não'},{ 'X3_CBOXSPA','1=Sim;2=Não'},{ 'X3_CBOXENG','1=Sim;2=Não'};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN','PMSAltAgend()'},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )                               
           
AAdd( asx3 , {{ 'X3_ARQUIVO','AFC'},{ 'X3_ORDEM','33'},{ 'X3_CAMPO','AFC_HESF'};
,{ 'X3_TIPO','N'},{ 'X3_TAMANHO',12},{ 'X3_DECIMAL',2};
,{ 'X3_TITULO','Esforço Hrs.'},{ 'X3_TITSPA','Esforço Hrs.'},{ 'X3_TITENG','Esforço Hrs.'};
,{ 'X3_DESCRIC','Horas de esforço'},{ 'X3_DESCSPA','Horas de esforço'},{ 'X3_DESCENG','Horas de esforço'};
,{ 'X3_PICTURE','@E 999999999.99'},{ 'X3_VALID',''},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO',''},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER',''};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','S'},{ 'X3_VISUAL','V'};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN',''},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AFC'},{ 'X3_ORDEM','34'},{ 'X3_CAMPO','AFC_RESTRI'};
,{ 'X3_TIPO','C'},{ 'X3_TAMANHO',1},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Tp.Restrição'},{ 'X3_TITSPA','Tp.Restricao'},{ 'X3_TITENG','Tp.Restricao'};
,{ 'X3_DESCRIC','Tipo de Restrição'},{ 'X3_DESCSPA','Tipo de Restrição'},{ 'X3_DESCENG','Tipo de Restrição'};
,{ 'X3_PICTURE',''},{ 'X3_VALID','Pertence("123")'},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO','"3"'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER','S'};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE',''},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX','1=Não iniciar antes;2=Não terminar depois;3=O mais breve possível'},{ 'X3_CBOXSPA','1=Não iniciar antes;2=Não terminar depois;3=O mais breve possível'},{ 'X3_CBOXENG','1=Não iniciar antes;2=Não terminar depois;3=O mais breve possível'};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN',''},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AFC'},{ 'X3_ORDEM','35'},{ 'X3_CAMPO','AFC_DTREST'};
,{ 'X3_TIPO','D'},{ 'X3_TAMANHO',8},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Dt.Restrição'},{ 'X3_TITSPA','Dt.Restricao'},{ 'X3_TITENG','Dt.Restricao'};
,{ 'X3_DESCRIC','Data Restrição'},{ 'X3_DESCSPA','Data Restrição'},{ 'X3_DESCENG','Data Restrição'};
,{ 'X3_PICTURE',''},{ 'X3_VALID','NaoVazio()'},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO','CTOD("  /  /  ")'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER','S'};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE',''},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN','M->AFC_RESTRI$"12"'},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AFC'},{ 'X3_ORDEM','36'},{ 'X3_CAMPO','AFC_HRREST'};
,{ 'X3_TIPO','C'},{ 'X3_TAMANHO',5},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Hr.Restrição'},{ 'X3_TITSPA','Hr.Restricao'},{ 'X3_TITENG','Hr.Restricao'};
,{ 'X3_DESCRIC','Hora Restrição'},{ 'X3_DESCSPA','Hora Restrição'},{ 'X3_DESCENG','Hora Restrição'};
,{ 'X3_PICTURE','99:99'},{ 'X3_VALID','ATVldHora(M->AFC_DTREST)'},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO','"  :  "'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER','S'};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE',''},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN','M->AFC_RESTRI$"12"'},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AFC'},{ 'X3_CAMPO','AFC_ORDEM'}	,{ 'X3_RESERV',Chr(146) + Chr(192)} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFK'},{ 'X3_CAMPO','AFK_TRFDE'}	,{ 'X3_GRPSXG','014'} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFK'},{ 'X3_CAMPO','AFK_TRFATE'}	,{ 'X3_GRPSXG','014'} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AFM'},{ 'X3_CAMPO','AFM_TAREFA'}	,{ 'X3_TRIGGER','S'} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFM'},{ 'X3_CAMPO','AFM_PLANEJ'}	,{ 'X3_USADO'	,'€€€€€€€€€€€€€€ '} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFM'},{ 'X3_CAMPO','AFM_TRT'}		,{ 'X3_TRIGGER','S'} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFG'},{ 'X3_CAMPO','AFG_TAREFA'}	,{ 'X3_TRIGGER','S'} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFG'},{ 'X3_CAMPO','AFG_PLANEJ'}	,{ 'X3_USADO'	,'€€€€€€€€€€€€€€ '} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFG'},{ 'X3_CAMPO','AFG_TRT'}		,{ 'X3_USADO'	,'€€€€€€€€€€€€€€ '} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_CAMPO','AF9_ORDEM'}	,{ 'X3_RESERV'	, Chr(146) + Chr(192)} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AJK'},{ 'X3_CAMPO','AJK_HORAF'}	,{ "X3_VALID"	, "(AtVldHora(M->AJK_HORAF) .And. Pms700HrF(M->AJK_HORAF))"} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AJK'},{ 'X3_CAMPO','AJK_HQUANT'}	,{ "X3_WHEN" 	, '.F.'} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFG'},{ 'X3_CAMPO','AFG_TRT'}		,{ 'X3_USADO'	,'€€€€€€€€€€€€€€ '} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFG'},{ 'X3_CAMPO','AFG_TRT'}		,{ 'X3_USADO'	,'€€€€€€€€€€€€€€ '} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AFA'},{ 'X3_CAMPO','AFA_RECURS'}	,{ 'X3_VALID'	,'Vazio() .OR. (ExistCPO("AE8",,1) .And. PMS203Aloc()) .and. PmsVldRDZ()'} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_CAMPO','AF9_FNC'}		,{ 'X3_TAMANHO'	,15} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_CAMPO','AF9_ACAO'}	,{ 'X3_TAMANHO'	,15} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_CAMPO','AF9_RESTRI'}	,{ 'X3_VALID'	, 'Pertence("12345678") .AND. Iif(M->AF9_RESTRI=="8",PA203Tarde(M->AF9_PROJET, M->AF9_REVISA, M->AF9_TAREFA), .T.)'} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AJK'},{ 'X3_CAMPO','AJK_OBS'}		,{ 'X3_RELACAO', 'P701MSMM(AJK_CODMEM)' } })
AAdd( asx3 , {{ 'X3_ARQUIVO','AJK'},{ 'X3_CAMPO','AJK_SLDHR'}	,{ 'X3_INIBRW'	, '' } })

AAdd( asx3 , {{ 'X3_ARQUIVO','AF8'},{ 'X3_CAMPO','AF8_CUSOP'}	,{ 'X3_CBOX'  	, '1=Movimentos de Requisicao;2=Movimento de Producao' } })
           

RestArea(aAreaSX3)
Return asx3


STATIC FUNCTION AtuSX6()
Local asx6 := {}
Local aAreaSX6 := SX6->(GetArea())
                 
aAdd( asx6 , {{ 'X6_FIL',''},{ 'X6_VAR','MV_PMSOPSC'},{ 'X6_TIPO','C'};
,{ 'X6_DESCRIC','Verifica se apaga ou nao os empenhos da OP ou SC'},{ 'X6_DSCSPA','Alli se borra o no los esfuerzos de la OP/SC'},{ 'X6_DSCENG','There is erased or not the efforts of the OP/SC'};
,{ 'X6_DESC1','sendo essa OP gerada via planejamento do PMS.'},{ 'X6_DSCSPA1','excluidos, que se genera por la planificacion de'},{ 'X6_DSCENG1','excluded, which is generated by OP planning PMS.'};
,{ 'X6_DESC2','1 - Apaga; 2 - Nao apaga'},{ 'X6_DSCSPA2','OP PMS. 1 - Si; 2 - No'},{ 'X6_DSCENG2','1 - Yes; 2 - No'};
,{ 'X6_CONTEUD','1'},{ 'X6_CONTSPA','1'},{ 'X6_CONTENG','1'};
,{ 'X6_PROPRI','S'},{ 'X6_PYME','S'},{ 'X6_VALID',''};
,{ 'X6_INIT',''},{ 'X6_DEFPOR',''},{ 'X6_DEFSPA',''};
,{ 'X6_DEFENG',''}} )

RestArea(aAreaSX6)
Return asx6


STATIC FUNCTION AtuSX7()
Local asx7 := {}
Local aAreaSX7 := SX7->(GetArea())

AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','001'}	,{ 'X7_REGRA'	, 'PA203DtCedo()' } }) 
AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','001'}	,{ 'X7_CDOMIN'	, 'AF9_DTREST' } }) 
AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','001'}	,{ 'X7_CONDIC'	, 'M->AF9_RESTRI$"7"' } }) 

AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','002'}	,{ 'X7_REGRA'	, 'PA203HrCedo()' } }) 
AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','002'}	,{ 'X7_CDOMIN'	, 'AF9_HRREST' } }) 
AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','002'}	,{ 'X7_CONDIC'	, 'M->AF9_RESTRI$"7"' } }) 
                 
AAdd( asx7 , {{ 'X7_CAMPO','AF9_TPTRF'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PMSSelecAge()'};
,{ 'X7_CDOMIN','AF9_AGCRTL'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

AAdd( asx7 , {{ 'X7_CAMPO','AF9_HESF'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PMSEsfTrf()'};
,{ 'X7_CDOMIN','AF9_TPTRF'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_DTREST'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PA203AtuDts("1")'};
,{ 'X7_CDOMIN','AF9_DTREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_HRREST'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PA203AtuDts("2")'};
,{ 'X7_CDOMIN','AF9_HRREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','003'},{ 'X7_REGRA','M->AF9_START'};
,{ 'X7_CDOMIN','AF9_DTREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK',''};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AF9_RESTRI$"134"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','004'},{ 'X7_REGRA','M->AF9_HORAI'};
,{ 'X7_CDOMIN','AF9_HRREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK',''};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AF9_RESTRI$"134"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','005'},{ 'X7_REGRA','M->AF9_FINISH'};
,{ 'X7_CDOMIN','AF9_DTREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK',''};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AF9_RESTRI$"256"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','006'},{ 'X7_REGRA','M->AF9_HORAF'};
,{ 'X7_CDOMIN','AF9_HRREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK',''};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AF9_RESTRI$"256"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AFC_RESTRI'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','M->AFC_START'};
,{ 'X7_CDOMIN','AFC_DTREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AFC_RESTRI=="1"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AFC_RESTRI'},{ 'X7_SEQUENC','002'},{ 'X7_REGRA','M->AFC_HORAI'};
,{ 'X7_CDOMIN','AFC_HRREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AFC_RESTRI=="1"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AFC_RESTRI'},{ 'X7_SEQUENC','003'},{ 'X7_REGRA','M->AFC_FINISH'};
,{ 'X7_CDOMIN','AFC_DTREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AFC_RESTRI=="2"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AFC_RESTRI'},{ 'X7_SEQUENC','004'},{ 'X7_REGRA','M->AFC_HORAF'};
,{ 'X7_CDOMIN','AFC_HRREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AFC_RESTRI=="2"'},{ 'X7_PROPRI','S'}} )
                                                          
aAdd( asx7 , {{ 'X7_CAMPO','AFM_TAREFA'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PMSAvalEmp("AFM")'};
,{ 'X7_CDOMIN','AFM_TRT'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AFG_TAREFA'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PMSAvalEmp("AFG")'};
,{ 'X7_CDOMIN','AFG_TRT'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

RestArea(aAreaSX7)
Return asx7

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³getTamSXG ³ Autor ³ Totvs                 ³ Data ³ 28/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o tamanho do grupo de campo 033 	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao FIN                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function getTamSXG( cGrupo, nTamPad )
Local aRet

DbSelectArea( "SXG" )
SXG->( DbSetOrder( 1 ) )
If SXG->( DbSeek( cGrupo ) )
	nTamPad	:= SXG->XG_SIZE
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
Else
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
EndIf

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSXD ³ Autor ³ --------------------- ³ Data ³ 18/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXD                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAPMS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSXD()
Local aSXD   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXD   := .F.

aEstrut:= { "XD_TIPO","XD_FUNCAO","XD_PERGUNT","XD_ORDBRZ","XD_ORDSPA","XD_ORDENG",;
			"XD_PROPRI","XD_TITBRZ","XD_TITSPA","XD_TITENG","XD_DESCBRZ","XD_DESCSPA",;
			"XD_DESCSPE"}

AADD(aSXD,{"P","PMSA400","PMA400","","","",;
		   "S",;
		   "Recalculo Custo de Recursos",;
		   "Recalculo del costo de los Recursos",;
		   "Recalculation of resources cost",;
		   "",;
		   "",;
		   ""})

AADD(aSXD,{"P","PA200SCHED","PMA200SCHE","","","",;
		   "S",;
		   "Atualizacao de Acumulados de datas e progressos",;
		   "Atualizacao de Acumulados de datas e progressos",;
		   "Atualizacao de Acumulados de datas e progressos",;
		   "",;
		   "",;
		   ""})

ProcRegua(Len(aSXD))

dbSelectArea("SXD")
dbSetOrder(1) // FUNCAO
For i:= 1 To Len(aSXD)
	If !Empty(aSXD[i][1])
		If !MsSeek(Padr(aSXD[i,2], Len(SXD->XD_FUNCAO)))
			lSXD := .T.
			If !(aSXD[i,2]$cAlias)
				cAlias += aSXD[i,2]+"/"
			EndIf
			
			RecLock("SXD",.T.)
			
			For j:=1 To Len(aSXD[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXD[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc( "Atualizando Configuração de Schedule..." ) //"Atualizando configuracao do Scheduler."
		EndIf
	EndIf
Next i

If lSXD
	cTexto := "Configuracoes do Schedule atualizadas: " + cAlias + CRLF //"Configuracoes do Schedule atualizadas: "
EndIf

Return cTexto   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProxSX3  ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())
Local nOrdem	:= 0
Local nPosOrdem	:= 0  
Local cEmpresa	:= SM0->M0_CODIGO
Local cFilAtu	:= SM0->M0_CODFIL

Static aOrdem	:= {}

Default cCpo	:= ""

IF !Empty(cCpo)
	SX3->(DbSetOrder(2))
	IF SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	ENDIF
ENDIF

IF Empty(cCpo) .OR. nOrdem == 0

	IF (nPosOrdem := aScan(aOrdem, {|aLinha|	aLinha[1] == cAlias		.And.;
												aLinha[3] == cEmpresa	.And.;
												aLinha[4] == cFilAtu })) == 0
		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		END	
		nOrdem++
		AADD(aOrdem,{cAlias,nOrdem,cEmpresa,cFilAtu})
	
	ELSE
    	aOrdem[nPosOrdem][2]++
		nOrdem := aOrdem[nPosOrdem][2]

    ENDIF

ENDIF

RestArea(aAreaSX3)
RestArea(aArea)
Return RetAsc(Str(nOrdem),2,.T.)
