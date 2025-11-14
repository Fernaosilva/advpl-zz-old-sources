#include "protheus.ch"
#include "pms.ch"

// data da última atualização realizada
#define LAST_UPDATED "29/05/2014"

Static lFWCodFil := FindFunction("FWCodFil")


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMS002    ³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente para o SIGAPMS -       ³±±
±±³          ³ Consorcio Caraguatatuba                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PMS002()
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

PRIVATE cMessage
PRIVATE aArqUpd  := {}
PRIVATE aREOPEN  := {}

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

cMens := STR0001 + CRLF + STR0002 + CRLF + ;
STR0003 + CRLF + STR0004

// continua apenas se conseguir abrir o SX2 como exclusivo
If Aviso(STR0005 + " " + LAST_UPDATED, cMens, {STR0006, STR0007}, 3) == 1 .And. ;
	OpenSX2Excl(cArqSx2,cIndSx2)
	
	cMens := STR0008 + CRLF + STR0009 + CRLF + STR0010
	
	//  continua apenas se usuario autorizar criacao no SX3
	Processa({|lEnd| PMS002Proc(@lEnd)}, STR0011, STR0012, .F.)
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

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMS002Proc³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMS002Proc(lEnd)
Local cTexto   := ''
Local cFile    := ""
Local cMask    := STR0013 + " (*.txt)|*.txt|"
Local cCodigo  := "DM"
Local nRecno   := 0
Local nX       := 0

Local nRecAtu := 0
Local aAreaSM0 := {}

Local nInc		:= 0
Local aSM0		:= AdmAbreSM0()

ProcRegua(1)
IncProc(STR0014)

For nInc := 1 To Len( aSM0 )
	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )

	RpcClearEnv()
	PMS002OpenSm0(.F.)
Next

For nInc := 1 To Len( aSM0 )
	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )

	cTexto += Replicate("-", 128) + CRLF
	cTexto += STR0015 + ": " + aSM0[nInc][1] + " " + STR0016 + ": " + aSM0[nInc][2] + "-" + aSM0[nInc][6] + CRLF
	
	// atualiza as perguntes de relatorios
	ProcRegua(8)
	IncProc(STR0017)
	cTexto += PMSATUSX1()
	
	// atualiza o dicionario de arquivos
	IncProc(STR0018)
	cTexto += PMSATUSX2()
	
	// atualiza o dicionario de dados
	IncProc(STR0019)
	cTexto += PMSATUSX3()
	
	// atualiza os parametros
	IncProc(STR0020)
	PMSATUSX5() //Retorno Logico
	
	// atualiza os parametros
	IncProc(STR0021)
	cTexto += PMSATUSX6()
	
	// atualiza os gatilhos
	IncProc(STR0022)
	cTexto += PMSATUSX7()
	
	// atualiza os folder's de cadastro
	IncProc(STR0023)
	PMSATUSXA()
	
	// atualiza as consultas padroes
	IncProc(STR0024)
	PMSATUSXB()                     
	
	// atualiza Grupo de Campos
	//IncProc(STR0055)
	//PMSAtuSXG() 	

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
	ProcRegua( 2 )
	IncProc( STR0025 )
	cTexto += PMSAtuSIX()

	RpcClearEnv()
	PMS002OpenSm0( .F. )
Next

For nInc := 1 To Len( aSM0 )
	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )

	RpcClearEnv()
	PMS002OpenSm0(.F.)
Next

For nInc := 1 To Len( aSM0 )
	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2],,,,, { "AE1" })

	RpcClearEnv()
	PMS002OpenSm0(.F.)
Next

cTexto := STR0032 + " - " + LAST_UPDATED + CRLF + cTexto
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSIX   ³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local cTexto := ''
Local lSIX   := .F.
Local lNew   := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''

If (cPaisLoc == "BRA")
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
Else
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/
/*
2009.10.19 - Inicio
*/
//AEB
Aadd(aSIX,{"AEB" ,"1" ,"AEB_FILIAL+AEB_PROJET+AEB_REVISA","Projeto+Versao","Projeto+Versao","Projeto+Versao","S","",""})
//AEC
Aadd(aSIX,{"AEC" ,"1" ,"AEC_FILIAL+AEC_PROJET+AEC_REVISA+AEC_PRODUT+AEC_RECURS+DTOS(AEC_DATREF)","Projeto+Versao+Produto+Recurso+Data Ref.","Projeto+Versao+Produto+Recurso+Data Ref.","Projeto+Versao+Produto+Recurso+Data Ref.","S","",""})
Aadd(aSIX,{"AEC" ,"2" ,"AEC_FILIAL+AEC_PROJET+AEC_REVISA+AEC_RECURS+AEC_PRODUT+DTOS(AEC_DATREF)","Projeto+Versao+Recurso+Produto+Data Ref.","Projeto+Versao+Recurso+Produto+Data Ref.","Projeto+Versao+Recurso+Produto+Data Ref.","S","",""})
//AEE
Aadd(aSIX,{"AEE" ,"1" ,"AEE_FILIAL+AEE_PROJET+AEE_REVISA+AEE_PRODUT+AEE_RECURS","Projeto+Versao+Produto+Recurso","Projeto+Versao+Produto+Recurso","Projeto+Versao+Produto+Recurso","S","",""})
Aadd(aSIX,{"AEE" ,"2" ,"AEE_FILIAL+AEE_PROJET+AEE_REVISA+AEE_RECURS+AEE_PRODUT","Projeto+Versao+Recurso+Produto","Projeto+Versao+Recurso+Produto","Projeto+Versao+Recurso+Produto","S","",""})
//AEF
Aadd(aSIX,{"AEF" ,"1" ,"AEF_FILIAL+AEF_PROJET+AEF_REVISA+AEF_TAREFA+AEF_ITEM+AEF_PRODUT+AEF_RECURS+DTOS(AEF_DATREF)","Projeto+Versao+Tarefa+Item+Produto+Recurso+Data Ref.","Projeto+Versao+Tarefa+Item+Produto+Recurso+Data Ref.","Projeto+Versao+Tarefa+Item+Produto+Recurso+Data Ref.","S","",""})
Aadd(aSIX,{"AEF" ,"2" ,"AEF_FILIAL+AEF_PROJET+AEF_REVISA+AEF_TAREFA+AEF_ITEM+AEF_RECURS+AEF_PRODUT+DTOS(AEF_DATREF)","Projeto+Versao+Tarefa+Item+Recurso+Produto+Data Ref.","Projeto+Versao+Tarefa+Item+Recurso+Produto+Data Ref.","Projeto+Versao+Tarefa+Item+Recurso+Produto+Data Ref.","S","",""})
/*
2009.10.29 - FIM
*/

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		
		If lNew.Or.!(UPPER(Alltrim(aSIX[i,3]))==UPPER(AllTrim(SIX->CHAVE)))
			aAdd(aArqUpd,aSIX[i,1])
			lSIX := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			
			RecLock("SIX",lNew)
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
		IncProc(STR0034)
	EndIf
Next i
IncProc(STR0035)
cTabOk	:= ""
For i := 1 To Len(aArqUpd)
	
	If !(aArqUpd[i] $ cTabOk ) .And. SX2->( DbSeek( aArqUpd[i] ) )
		cTabOk	+=	aArqUpd[i]+"/"
		cArquivo := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)
		// Abrindo as tabelas em modo Exclusivo
		If Select( aArqUpd[i]) > 0
			(aArqUpd[i])->( DbCloseArea() )
		EndIf
		ChkFile( aArqUpd[i],.T.,aArqUpd[i] )
		dbSelectArea(aArqUpd[i])
		X31IndErase(aArqUpd[i], cArquivo, __cRdd)
		DbCloseArea()
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

If lSIX
	cTexto += STR0036 + cAlias + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSATUSX1   ³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS - Consorcio Caraguatatuba                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSATUSX1()
//				X1_GRUPO   X1_ORDEM   X1_PERGUNT X1_PERSPA X1_PERENG  X1_VARIAVL X1_TIPO    X1_TAMANHO X1_DECIMAL X1_PRESEL
//				X1_GSC     X1_VALID   X1_VAR01   X1_DEF01  X1_DEFSPA1 X1_DEFENG1 X1_CNT01   X1_VAR02   X1_DEF02
//				X1_DEFSPA2 X1_DEFENG2 X1_CNT02   X1_VAR03  X1_DEF03   X1_DEFSPA3 X1_DEFENG3 X1_CNT03   X1_VAR04   X1_DEF04
// 			X1_DEFSPA4 X1_DEFENG4 X1_CNT04   X1_VAR05  X1_DEF05   X1_DEFSPA5 X1_DEFENG5 X1_CNT05   X1_F3      X1_GRPSXG X1_PYME
Local aSX1   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''


If (cPaisLoc == "BRA")
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}
Else
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(aSX1[i,1]+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
			
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0037)
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

If lSX1
	cTexto += STR0038 + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSATUSX2   ³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS - Consorcio Caraguatatuba                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSATUSX2()
//X2_CHAVE X2_PATH X2_ARQUIVOC,X2_NOME,X2_NOMESPAC X2_NOMEENGC X2_DELET X2_MODO X2_TTS X2_ROTINA
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''

If (cPaisLoc == "BRA")
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_MODULO","X2_DISPLAY","X2_UNICO"}
Else
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_MODULO","X2_DISPLAY","X2_UNICO"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/
////2009.10.20
aAdd(aSX2 ,{"AEB" ,"\DATA\" ,"AEB" + cEmpAnt + "0","Cotacao - Periodos" 				,"Cotacao - Periodos" 				,"Cotacao - Periodos" 				,0,"E","N",""})
aAdd(aSX2 ,{"AEC" ,"\DATA\" ,"AEC" + cEmpAnt + "0","Cotacao - Produtos" 				,"Cotacao - Produtos" 				,"Cotacao - Produtos" 				,0,"E","N",""})
aAdd(aSX2 ,{"AEE" ,"\DATA\" ,"AEE" + cEmpAnt + "0","Cotacao - Reajuste" 				,"Cotacao - Reajuste" 				,"Cotacao - Reajuste" 				,0,"E","N",""})

aAdd(aSX2 ,{"AEF" ,"\DATA\" ,"AEF" + cEmpAnt + "0","Cronog. Prev. Consumo Produto" 	,"Cronog. Prev. Consumo Produto" ,"Cronog. Prev. Consumo Produto" ,0,"E","N",""})

ProcRegua(Len(aSX2))

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !SX2->(dbSeek(aSX2[i,1]))
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0039)
		EndIf
	EndIf
Next i

/*****************************************************
alteracoes nos campos dos registros na tabela
*****************************************************/
If lSX2
	cTexto += STR0042 + cAlias + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSATUSX3   ³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS - Consorcio Caraguatatuba                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSATUSX3()
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
// X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
// X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
// X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

Local aSX3     := {}
Local aEstrut  := {}
Local i        := 0
Local j        := 0
Local lSX3     := .F.
Local cTexto   := ''
Local cAlias   := ''
Local nTamFilial:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 )

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME"}

//2009.10.20 - Inicio
//AEB
Aadd(aSX3,{"AEB" ,"01" ,"AEB_FILIAL" ,"C" ,nTamFilial ,0 ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial do Sistema"    ,"Sucursal del Sistema" ,"System Branch"         ,"@!"                ,""                                                                                 ,"€€€€€€€€€€€€€€€" ," "        ," "   ,1 ,"‚À" ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
Aadd(aSX3,{"AEB" ,"02" ,"AEB_PROJET" ,"C" ,10 ,0 ,"Projeto     " ,"Proyect     " ,"Project     " ,"Codigo do Projeto"    ,"Cod.Proyect"          ,"Code Project"          ,"@!"                ,'ExistChav("AEB").AND.ExistCpo("AF8",,1)'                                          ,"€€€€€€€€€€€€€€°" ," "        ,"AF8" ,1 ,"ƒ€" ,"" ,"S" ,""  ,"S" ,"A" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1" ,"N" })
Aadd(aSX3,{"AEB" ,"03" ,"AEB_REVISA" ,"C" ,04 ,0 ,"Versao      " ,"Version     " ,"Version     " ,"Versao do Projeto"    ,"Version del Proyecto" ,"Project Version"       ,"@!"                ,""                                                                                 ,"€€€€€€€€€€€€€€°" ," "        ," "   ,1 ,"‚À" ,"" ,""  ,""  ,"S" ,"V" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1" ,"N" })
Aadd(aSX3,{"AEB" ,"04" ,"AEB_TIPPER" ,"C" ,01 ,2 ,"Tp.Periodo"   ,"Tp.Periodo"   ,"Tp.Periodo"   ,"Tipo dos Periodos"    ,"Tipo dos Periodos"    ,"Tipo dos Periodos"     ,"@!"                ,"Pertence('1234')"                                                                 ,"€€€€€€€€€€€€€€ " ," "        ," "   ,1 ,"ƒ€"  ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"" ,"1=Diario;2=Semanal;3=Quinzenal;4=Mensal" ,"1=Diario;2=Semanal;3=Quincenal;4=Mensual" ,"1=Daily;2=Weekly;3=Fortnight;4=Monthly" ,"" ,"" ,"" ,"" ,"1","N"})
Aadd(aSX3,{"AEB" ,"05" ,"AEB_INIPER" ,"D" ,08 ,0 ,"Ini.Periodos" ,"Ini.Periodos" ,"Ini.Periodos" ,"Data Inicio Periodos" ,"Data Inicio Periodos" ,"Data Inicio Periodos"  ,"@D"                ,""                                                                                 ,"€€€€€€€€€€€€€€ " ,'STOD("")' ," "   ,1 ,"ƒ€"  ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
Aadd(aSX3,{"AEB" ,"06" ,"AEB_FIMPER" ,"D" ,08 ,0 ,"Fim.Periodos" ,"Fim.Periodos" ,"Fim.Periodos" ,"Data Fim Periodos"    ,"Data Fim Periodos"    ,"Data Fim Periodos"     ,"@D"                ,"M->AEB_INIPER<=M->AEB_FIMPER"                                                     ,"€€€€€€€€€€€€€€ " ,'STOD("")' ," "   ,1 ,"ƒ€"  ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})

//AEC                                                                                                                                                                                                                                                                                              
aAdd(aSX3,{"AEC" ,"01" ,"AEC_FILIAL"  ,"C" ,nTamFilial ,0 ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial do Sistema"    ,"Sucursal del Sistema" ,"System Branch"        ,"@!"                ,""                ,"€€€€€€€€€€€€€€€" ," "        ,""    ,1 ,"‚€" ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEC" ,"02" ,"AEC_PROJET"  ,"C" ,10 ,0 ,"Projeto     " ,"Proyect     " ,"Project     " ,"Codigo do Projeto"    ,"Cod.Proyect"          ,"Code Project"         ,"@!"                ,""                ,"€€€€€€€€€€€€€€€" ," "        ,""    ,1 ," "  ,"" ,"S" ,""  ,"S" ,"A" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1" ,"N" })
aAdd(aSX3,{"AEC" ,"03" ,"AEC_REVISA"  ,"C" ,04 ,0 ,"Versao      " ,"Version     " ,"Version     " ,"Versao do Projeto"    ,"Version del Proyecto" ,"Project Version"      ,"@!"                ,""                ,"€€€€€€€€€€€€€€€" ," "        ,""    ,1 ," "  ,"" ,""  ,""  ,"S" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1" ,"N" })
aAdd(aSX3,{"AEC" ,"04" ,"AEC_PRODUT"  ,"C" ,15 ,0 ,"Cod.Produto"  ,"Cod.Produto"  ,"Cod.Produto"  ,"Codigo do Produto"    ,"Codigo do Produto"    ,"Codigo do Produto"    ,"@!"                ,'ExistCpo("SB1")' ,"€€€€€€€€€€€€€€€" ," "        ,"SB1" ,1 ,"ƒ€" ,"" ,""  ,""  ,"N" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEC" ,"05" ,"AEC_RECURS"  ,"C" ,15 ,0 ,"Cod.Recurso"  ,"Cod.Recurso"  ,"Cod.Recurso"  ,"Codigo do Recurso"    ,"Codigo do Recurso"    ,"Codigo do Recurso"    ,"@!"                ,'ExistCpo("AE8")' ,"€€€€€€€€€€€€€€€" ," "        ,"AE8" ,1 ," "  ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEC" ,"06" ,"AEC_DATREF"  ,"D" ,08 ,0 ,"Data de Ref"  ,"Data de Ref"  ,"Data de Ref"  ,"Data de Referencia"   ,"Data de Referencia"   ,"Data de Referencia"   ,"@D"                ,""                ,"€€€€€€€€€€€€€€°" ,'STOD("")' ,""    ,1 ," "  ,"" ,""  ,""  ,"N" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEC" ,"07" ,"AEC_PERC"    ,"N" ,06 ,2 ,"Percentual"   ,"Percentual"   ,"Percentual"   ,"Percentual Previsto"  ,"Percentual Previsto"  ,"Percentual Previsto"  ,"@E 999.99"         ,""                ,"€€€€€€€€€€€€€€ " ,""         ,""    ,1 ," "  ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEC" ,"08" ,"AEC_CUSTD"   ,"N" ,12 ,2 ,"Custo"        ,"Custo"        ,"Custo"        ,"Custo"                ,"Custo"                ,"Custo"                ,"@E 999,999,999.99" ,""                ,"€€€€€€€€€€€€€€ " ,""         ,""    ,1 ," "  ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})

//AEE
aAdd(aSX3,{"AEE" ,"01" ,"AEE_FILIAL"  ,"C" ,nTamFilial ,0 ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial do Sistema"    ,"Sucursal del Sistema" ,"System Branch"        ,"@!"                ,""                ,"€€€€€€€€€€€€€€€" ," "        ,""    ,1 ,"‚€" ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEE" ,"02" ,"AEE_PROJET"  ,"C" ,10 ,0 ,"Projeto     " ,"Proyect     " ,"Project     " ,"Codigo do Projeto"    ,"Cod.Proyect"          ,"Code Project"         ,"@!"                ,""                ,"€€€€€€€€€€€€€€€" ," "        ,""    ,1 ," "  ,"" ,"S" ,""  ,"S" ,"A" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1" ,"N" })
aAdd(aSX3,{"AEE" ,"03" ,"AEE_REVISA"  ,"C" ,04 ,0 ,"Versao      " ,"Version     " ,"Version     " ,"Versao do Projeto"    ,"Version del Proyecto" ,"Project Version"      ,"@!"                ,""                ,"€€€€€€€€€€€€€€€" ," "        ,""    ,1 ," "  ,"" ,""  ,""  ,"S" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1" ,"N" })
aAdd(aSX3,{"AEE" ,"04" ,"AEE_PRODUT"  ,"C" ,15 ,0 ,"Cod.Produto"  ,"Cod.Produto"  ,"Cod.Produto"  ,"Codigo do Produto"    ,"Codigo do Produto"    ,"Codigo do Produto"    ,"@!"                ,'ExistCpo("SB1")' ,"€€€€€€€€€€€€€€°" ," "        ,"SB1" ,1 ," "  ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEE" ,"05" ,"AEE_RECURS"  ,"C" ,15 ,0 ,"Cod.Recurso"  ,"Cod.Recurso"  ,"Cod.Recurso"  ,"Codigo do Recurso"    ,"Codigo do Recurso"    ,"Codigo do Recurso"    ,"@!"                ,'ExistCpo("AE8")' ,"€€€€€€€€€€€€€€°" ," "        ,"AE8" ,1 ," "  ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEE" ,"06" ,"AEE_DATSTD"  ,"D" ,08 ,0 ,"Dat.Cust.Std" ,"Dat.Cust.Std" ,"Dat.Cust.Std" ,"Data Custo Standard"  ,"Data Custo Standard"  ,"Data Custo Standard"  ,"@D"                ,""                ,"€€€€€€€€€€€€€€ " ,'STOD("")' ,""    ,1 ," "  ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEE" ,"07" ,"AEE_CUSTD"   ,"N" ,12 ,2 ,"Custo Stand." ,"Custo Stand." ,"Custo Stand." ,"Custo Standard"       ,"Custo Standard"       ,"Custo Standard"       ,"@E 999,999,999.99" ,""                ,"€€€€€€€€€€€€€€ " ," "        ,""    ,1 ,Chr(254) + Chr(192)  ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
//aAdd(aSX3,{"AEE" ,"07" ,"AEE_DATCOT"  ,"D" ,08 ,0 ,"Data Cotac."  ,"Data Cotac."  ,"Data Cotac."  ,"Data de Cotação"      ,"Data de Cotação"      ,"Data de Cotação"      ,"@D"                ,""                ,"€€€€€€€€€€€€€€ " ,'STOD("")' ,""    ,1 ," "  ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1"})
//aAdd(aSX3,{"AEE" ,"08" ,"AEE_CUSTCO"  ,"N" ,12 ,2 ,"Custo Cotac." ,"Custo Cotac." ,"Custo Cotac." ,"Custo de Cotação"     ,"Custo de Cotação"     ,"Custo de Cotação"     ,"@E 999,999,999.99" ,""                ,"€€€€€€€€€€€€€€ " ," "        ,""    ,1 ," "  ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1"})

//AEF
aAdd(aSX3,{"AEF" ,"01" ,"AEF_FILIAL"  ,"C" ,nTamFilial ,0 ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial do Sistema"    ,"Sucursal del Sistema" ,"System Branch"        ,"@!"                ,""                ,"€€€€€€€€€€€€€€€" ," "        ,""    ,1 ,"‚€" ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEF" ,"02" ,"AEF_PROJET"  ,"C" ,10 ,0 ,"Projeto     " ,"Proyect     " ,"Project     " ,"Codigo do Projeto"    ,"Cod.Proyect"          ,"Code Project"         ,"@!"                ,""                ,"€€€€€€€€€€€€€€€" ," "        ,""    ,1 ," "  ,"" ,"S" ,""  ,"S" ,"A" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1" ,"N"})
aAdd(aSX3,{"AEF" ,"03" ,"AEF_REVISA"  ,"C" ,04 ,0 ,"Versao      " ,"Version     " ,"Version     " ,"Versao do Projeto"    ,"Version del Proyecto" ,"Project Version"      ,"@!"                ,""                ,"€€€€€€€€€€€€€€€" ," "        ,""    ,1 ," "  ,"" ,""  ,""  ,"S" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1" ,"N"})
aAdd(aSX3,{"AEF" ,"04" ,"AEF_TAREFA"  ,"C" ,12 ,0 ,"Tarefa      " ,"Tarefa      " ,"Tarefa      " ,"Código da Tarefa"     ,"Código da Tarefa"     ,"Código da Tarefa"     ,"@!"                ,""                ,"€€€€€€€€€€€€€€€" ," "        ,""    ,1 ,Chr(254) + Chr(192)  ,"" ,""  ,""  ,"S" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1" ,"N"})
aAdd(aSX3,{"AEF" ,"05" ,"AEF_ITEM"    ,"C" ,02 ,0 ,"Item        " ,"Item        " ,"Item        " ,"Item        "         ,"Item        "         ,"Item        "         ,"@!"                ,""                ,"€€€€€€€€€€€€€€ " ," "        ,""    ,1 ," "  ,"" ,""  ,""  ,"S" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1" ,"N"})
aAdd(aSX3,{"AEF" ,"06" ,"AEF_PRODUT"  ,"C" ,15 ,0 ,"Cod.Produto"  ,"Cod.Produto"  ,"Cod.Produto"  ,"Codigo do Produto"    ,"Codigo do Produto"    ,"Codigo do Produto"    ,"@!"                ,'ExistCpo("SB1")' ,"€€€€€€€€€€€€€€ " ," "        ,"SB1" ,1 ," "  ,"" ,""  ,""  ,"N" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEF" ,"07" ,"AEF_RECURS"  ,"C" ,15 ,0 ,"Cod.Recurso"  ,"Cod.Recurso"  ,"Cod.Recurso"  ,"Codigo do Recurso"    ,"Codigo do Recurso"    ,"Codigo do Recurso"    ,"@!"                ,'ExistCpo("AE8")' ,"€€€€€€€€€€€€€€ " ," "        ,"AE8" ,1 ," "  ,"" ,""  ,""  ,"N" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEF" ,"08" ,"AEF_DATREF"  ,"D" ,08 ,0 ,"Data de Ref"  ,"Data de Ref"  ,"Data de Ref"  ,"Data de Referencia"   ,"Data de Referencia"   ,"Data de Referencia"   ,"@D"                ,""                ,"€€€€€€€€€€€€€€°" ,'STOD("")' ,""    ,1 ," "  ,"" ,""  ,""  ,"N" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})
aAdd(aSX3,{"AEF" ,"09" ,"AEF_QUANT"   ,"N" ,12 ,4 ,"Quantidade"  ,"Quant"        ,"Quantidade"    ,"Porcentagem Prevista" ,"Porcentagem Prevista" ,"Porcentagem Prevista" ,"@E 999.99"         ,""                ,"€€€€€€€€€€€€€€ " ,""         ,""    ,1 ,Chr(254) + Chr(192)  ,"",""  ,"" ,"N","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"1","N"})

//AF8
Aadd(aSX3,{"AF8" ,"49" ,"AF8_AJCUST"  ,"C" ,01 ,0 ,"Custo Ajust." ,"Costo ajust." ,"Adjust. Cost." ,"Ajusta Custo Cotado"  ,"Ajusta Costo Cotizado"  ,"Adjust quoted Cost"  ,""                  ,'Pertence("012")' ,"€€€€€€€€€€€€€€ " ,"'0'"      ,""    ,0 ,""   ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"" ,"0=Nao;1=Ajusta ate data base;2=Ajusta ate final","0=No;1=Ajusta hasta fecha base;2=Ajusta hasta final","0=No;1=Adjust until base date;2=Adjust until final date","","" ,"" ,"" ,"1","N"})
//2009.10.20 - Fim

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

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
		EndIf
	EndIf
Next i

// atualização para o campo AFA_ACUMUL considerar o Cronograma por Consumo
PMSX3Field("AFA_ACUMUL", "X3_VALID"	 , 'Pertence("1234567")')
PMSX3Field("AFA_ACUMUL", "X3_CBOX"	 , '1=50%/50%;2=0%/100%;3=Rateado;4=Necessidade;5=Apropriacao;6=Rateio Aprop.;7=Cron.Consumo')
PMSX3Field("AFA_ACUMUL", "X3_CBOXSPA", '1=50%/50%;2=0%/100%;3=Prorrateado;4=Necesidad;5=Atribucion;6=Pror. Atribucion;7=Cron.Consumo')
PMSX3Field("AFA_ACUMUL", "X3_CBOXENG", '1=50%/50%;2=0%/100%;3=Prorated;4=Necessity;5=Apportion;6=Apportion Prorated;7=Cron.Consumo')  

PMSX3Field("AEF_FILIAL", "X3_USADO"	 , '€€€€€€€€€€€€€€€')
PMSX3Field("AEF_PROJET", "X3_USADO"	 , '€€€€€€€€€€€€€€€')
PMSX3Field("AEF_REVISA", "X3_USADO"	 , '€€€€€€€€€€€€€€€')
PMSX3Field("AEF_TAREFA", "X3_USADO"	 , '€€€€€€€€€€€€€€€')
PMSX3Field("AEF_ITEM  ", "X3_USADO"	 , '€€€€€€€€€€€€€€ ')
PMSX3Field("AEF_PRODUT", "X3_USADO"	 , '€€€€€€€€€€€€€€ ')
PMSX3Field("AEF_RECURS", "X3_USADO"	 , '€€€€€€€€€€€€€€ ')
PMSX3Field("AEF_DATREF", "X3_USADO"	 , '€€€€€€€€€€€€€€°')
PMSX3Field("AEF_QUANT" , "X3_USADO"	 , '€€€€€€€€€€€€€€ ')

PMSX3Field("AF8_AJCUST", "X3_CBOXSPA", "0=No;1=Ajusta hasta fecha base;2=Ajusta hasta final")
PMSX3Field("AF8_AJCUST", "X3_CBOXENG", "0=No;1=Adjust until base date;2=Adjust until final date")

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

If lSX3
	cTexto := STR0041 + " " + cAlias + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSATUSX5   ³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS  - Consorcio Caraguatatuba                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSATUSX5()
//"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSATUSX6   ³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS - Consorcio Caraguatatuba                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSATUSX6()
//  X6_FIL   X6_VAR     X6_TIPO    X6_DESCRIC X6_DSCSPA  X6_DSCENG  X6_DESC1 X6_DSCSPA1 X6_DSCENG1
//  X6_DESC2 X6_DSCSPA2 X6_DSCENG2 X6_CONTEUD X6_CONTSPA X6_CONTENG X6_PROPRI X6_PYME

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

If (cPaisLoc == "BRA")
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
Else
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0043)
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

If lSX6
	cTexto := STR0044 + " " + cAlias + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSATUSX7   ³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS - Consorcio Caraguatatuba                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSATUSX7()
//  X7_CAMPO X7_SEQUENC X7_REGRA X7_CDOMIN X7_TIPO X7_SEEK X7_ALIAS X7_ORDEM X7_CHAVE X7_PROPRI X7_CONDIC
Local aSX7    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local cAlias  := ""
Local cTexto  := ""
//Local nTamSX7 := 0

If (cPaisLoc == "BRA")
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
Else
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
EndIf

//2009.10.20 - Inicio
Aadd(aSX7,{"AEB_PROJET","001","AF8->AF8_REVISA","AEB_REVISA","P","S","AF8",1,'xFilial("AF8")+M->AEB_PROJET',"S",""})
//Aadd(aSX7,{"AEC_PRODUT","001","SB1->B1_MCUSTD" ,"AEC_DATSUG","P","S","SB1",1,'xFilial("SB1")+M->AEC_PRODUT',"S",""})
//Aadd(aSX7,{"AEC_PRODUT","002","SB1->B1_CUSTD"  ,"AEC_CUSTSU","P","S","SB1",1,'xFilial("SB1")+M->AEC_PRODUT',"S",""})
//2009.10.20 - Fim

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

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

If !Empty(cAlias)
	cTexto := STR0046 + "  " + cAlias + CRLF
EndIf

Return( cTexto )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSATUSXA   ³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSATUSXA()
//"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"

Local aSXA   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

If (cPaisLoc == "BRA")
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
Else
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/

ProcRegua(Len(aSXA))

dbSelectArea("SXA")
dbSetOrder(1)
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1])
		If !dbSeek(aSXA[i,1]+aSXA[i,2])
			RecLock("SXA",.T.)
			For j:=1 To Len(aSXA[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0047)
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSATUSXB   ³ Autor ³Pedro Pereira Lima     ³ Data ³20/10/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS - Consorcio Caraguatatuba                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSATUSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM

Local aSXB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

If (cPaisLoc == "BRA")
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Else
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			RecLock("SXB",.T.)
			
			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0048)
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMS001		³ Autor ³ Pedro Pereira Lima    ³ Data ³ 20.10.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibilizador do PMS                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS - Consorcio Caraguatatuba                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMS001()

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

Pms002OpenSM0(.T.)
SM0->(DbGoTop())

lHistorico 	:= MsgYesNo(STR0049 + "v. " + LAST_UPDATED + "? " + STR0050, STR0001)
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0051

ACTIVATE 	WINDOW oMainWnd ICONIZED ;
ON INIT If(lHistorico,(Processa({|lEnd| PMS002Proc(@lEnd)}, STR0052, STR0053, .F.), oMainWnd:End()), oMainWnd:End())

Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Pms002OpenSM0³ Autor ³Pedro Pereira Lima    ³ Data ³20/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PMS                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pms002OpenSM0(lShared)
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

//********************************************//
//********************************************//
//Criacao da User Function do Compatibilizador//
//********************************************//
//********************************************//
User Function PMS001()
PMS001()
Return
//********************************************//
//********************************************//
//Chamada da User Function do Compatibilizador//
//********************************************//
//********************************************//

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
