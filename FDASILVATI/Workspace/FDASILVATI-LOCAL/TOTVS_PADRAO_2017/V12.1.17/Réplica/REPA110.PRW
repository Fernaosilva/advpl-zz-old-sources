#Include "Protheus.ch"
#include "TBICONN.ch"               
#Include "Prconst.ch" 
#Include "Repa110.ch" 

// Defines referentes ao aArquivos    Cada Arquivo de cada transacao

#Define ScCodTrans 1
#Define ScArqPai   2
#Define ScChavePai 3
#Define ScAlias    4
#Define ScIndice   5
#Define ScModo     6
#Define SlEnvMat   7
#Define SlAllFil   8
#Define ScControle 9
#Define SlAltFil   10
#Define SlAltRes   11

// Difines do array aAlias

#Define AcCodTrans 1
#Define AcAlias    2
#Define AcNumInd   3
#Define AnCampos   4

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³REPA110   ³ Autor ³ Guilherme C. Leal     ³ Data ³ 20020523 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Importacao de dados por transacao.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function REPA110(cCodEmp,cCodFil,cHoraStart)
Local cArquivo := Space(30)
Local cType    := ""
Local cDir     := ""
Local cSelec   := ""
Local nX
Local lRep110Auto := Iif(cCodEmp==NIL,.F.,.T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina automatica de importacao, se os parametros de codigo da empresa e da fi- ³
//³ lial estiverem preenchidos, significa que sera rodado a importacao automatica.  ³
//³ Comando do atalho:                                                              ³
//³ C:\Protheus507\BIN\AP5RMT.EXE -P="REPA110" -Q -M -A="99" -A="01" -E=REPLICA     ³
//³ Onde: -P=nome da funcao, -Q=para nao apresentar tela, -M=para permitir criar    ³
//³       mais de um remote, -A=parametro -E=environment                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRep110Auto
	cCodFil := Iif(cCodFil==Nil,"01",cCodFil)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Comando para executar automaticamente a abertura de arquivos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFil MODULO "REP" TABLES "OZ1", "OZ2", "OZ4", "OZ5", "OZ6", "SID"

	cSelec := "*."+SM0->M0_CODFIL + ";*.ALL"
	cDir := AllTrim(GetMv("MV_DIRIMP"))
	cDir := cDir + Iif(Right(cDir,1)=="\","","/")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta array com arquivo extensao .ALL e com cod. da filial.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDir := Directory(cDir+"*."+SM0->M0_CODFIL)
	aDir1 := Directory(cDir+"*.ALL")
	For nX := 1 To Len(aDir1)
		Aadd(aDir,aDir1[nX])
	Next

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Informa o diretorio antes do nome do arquivo.                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aDir)
		aDir[nX][1] := cDir + aDir[nX][1]
	Next

Else                                       
	cSelec := "*."+SM0->M0_CODFIL + "; *.ALL; *.*"
	cDir := GetMv("MV_DIRIMP")              
	cType    := OemToansi(STR0001) + SM0->M0_CODFIL + OemtoAnsi(STR0002) + OemtoAnsi(STR0003)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Comando para selecionar um arquivo.                          ³
	//³ Parametro: GETF_LOCALFLOPPY - Inclui o floppy drive local.   ³
	//³            GETF_LOCALHARD - Inclui o Harddisk local.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArquivo := cGetFile(cType, OemToAnsi(STR0004+cSelec ),0, cDir, .T., GETF_LOCALHARD+GETF_LOCALFLOPPY )
	aDir := { { cArquivo } }
EndIf

If !ChkCfgTpl()
	Return .F.
EndIf

If !EMPTY( cHoraStart )
	WHILE !KillApp()
		If LEFT( Time(), 5 ) == cHoraStart
			ConOut( STR0022 + Time() )
			A110ImpFi(aDir,lRep110Auto)
			ConOut( STR0023 + Time())
			Sleep(60000)
		EndIf
		Sleep(5000)
	ENDDO
Else
	A110ImpFi(aDir,lRep110Auto)
EndIf

If Existblock("R110Fim",.T.)
	ExecBlock("R110Fim",.F.,.F.)
Endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A110ImpFi ³ Autor ³ Marcelo Custodio      ³ Data ³ 20060512 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa importacao do array aDir                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A110ImpFi(aDir,lRep110Auto)
Local nDir
Local cArquivo
Local nOpca
Local cArqOri
Local cArqDest

For nDir := 1 To Len(aDir)
	cArquivo := aDir[nDir][1]
	
	If !Empty(cArquivo)
		If File(cArquivo)
			nOpca := 1
		Else
			If lRep110Auto
				ConOut(OemToAnsi(STR0005) + cArquivo)
			Else
				MsgAlert(OemToAnsi(STR0005) + cArquivo)
			EndIf
			Return .F.
		EndIf
	Else
		If lRep110Auto
			ConOut(OemToAnsi(STR0006) + cArquivo)
		EndIf
		Return .F.
	EndIf
   //Inclusao da funcao UPPER para comparar filiais com caracteres em minusculo
	If Upper(Right(AllTrim(cArquivo),2)) != UPPER(SM0->M0_CODFIL) .And. ;
		Upper(Right(AllTrim(cArquivo),3)) != "ALL" .And. ;
		Upper(Right(AllTrim(cArquivo),3)) != "MAT"
	
		If lRep110Auto
			ConOut(OemToAnsi(STR0007))
		Else
			MsgAlert(OemToAnsi(STR0007))
		EndIf
		Return .F.
	Endif

	If nOpca == 1
		If MsDecomp(cArquivo,Left(cArquivo,Rat("\",cArquivo)))
		    cArqOri := Left(cArquivo,Rat(".",cArquivo)) + "_" + Substr(cArquivo,Rat(".",cArquivo)+1,2)
			Processa({|lEnd| A110Import(cArqOri)},OemToAnsi(STR0008),OemToAnsi(STR0013),.F.)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Move o arquivo importado para o diretorio do MV_DIRBACK.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqDest := GetMv("MV_DIRBACK") + IIf(Right(GetMv("MV_DIRBACK"),1)=="\","","\") + Substr(cArquivo,Rat("\",cArquivo)+1)
			
			COPY FILE &cArquivo To &cArqDest
			FErase(cArquivo)
		Else
			If lRep110Auto
				ConOut(OemToAnsi(STR0010))
			Else
				MsgAlert(OemToAnsi(STR0010))
			EndIf
			Return .F.
		EndIf
	Endif
Next
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³REPA110   ³ Autor ³ Guilherme C. Leal     ³ Data ³ 20020523 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Importacao de dados por transacao.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function A110Import(cArquivo)
Local lRet      := .T.
Local nCheckSum := 0
Local nHdlArq   := 0
Local nTotal    := 0
Local nTamLinha := 22
Local nLinTot   := 22
Local nCampos   := 0
Local nTotReg   := 0
Local nX        := 0
Local nI        := 0
Local nTotCampo := 0
Local nTmLinAux := 0
Local xBuffer   := Space(22)

Local cTipo     := "" 
Local cNumInd   := ""
Local cTrans    := ""

Local cArqImp   := ""

Local cIDFile   := ""
Private aTransacao := {}
Private aArquivos  := {}
Private aAlias	   := {}
Private aHeadArq   := {}
Private aColsArq   := {}

Private nHdlLog    := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abri o arquivo a ser Importado                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nHdlArq := FOpen(cArquivo)
If Ferror() != 0
	Help(1,"","PROBCOMARQ")
	lRet := .F.
EndIf

DbSelectArea("OZ3")
DbSetOrder(1)
cArqImp := Substr(cArquivo,RAt("\",cArquivo)+1)
If MsSeek(xFilial("OZ3")+cArqImp)
	MsgAlert(OemToAnsi(STR0009))
	Return .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o tamanho total do arquivo                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotal := FSeek(nHdlArq,0,2)

If nTotal == 0
   lRet := .F.
Endif   

ProcRegua(Int(nTotal/nTamLinha),STR0014 + cArquivo) //"Lendo Registros do Arquivo: "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona o arquivo no inicio                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FSeek(nHdlArq,0,0)
lNroCpos  := .F.   // Verifica se o nro de campos lidos e igual ao do cabecalho

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o ID do arquivo                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FRead(nHdlArq,@xBuffer,15)
cIDFile := Subst(xBuffer,5, 6 )

While nLinTot < nTotal
	IncProc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Determina o tamanho de cada linha                            ³
	//³ nTamLinha = 22 na primeira vez                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	FRead(nHdlArq,@xBuffer,nTamLinha)

	Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a 2a. posicao e' branco, se sim, o arquivo nao   ³
		//³ trouxe todos os campos informados no header.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case Subst(xBuffer,1,1) == " " .Or. Substr(xBuffer,1,2) == "X "
		Exit
		
	Case Subst(xBuffer,1,1) == "H"
		nTamLinha := 22
		nLinTot   += 22
		nTmLinAux := Val(Subs(xBuffer,5,4))
		nCampos   := Val(Subs(xBuffer,13,3))
		cNumInd   := Substr(xBuffer,17,1)
        cTrans    := Substr(xBuffer,18,3)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta arrays com estruturas da Transacao/Alias/Headers/Acols.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aScan(aTransacao,cTrans) == 0
			AAdd(aTransacao,cTrans)
			RetArqTran(cTrans,@aArquivos)
		EndIf
		AAdd(aAlias,{cTrans,Substr(xBuffer,2,3),cNumInd,nCampos})
		AAdd(aHeadArq,{})
		AAdd(aColsArq,{})

		xBuffer   := Space(nTamlinha)
		lNroCpos  := .F.
		
		Loop
		
	Case Subst(xBuffer,1,1) == "X"
		nTotCampo := nTotCampo + 1
		SX3->(DbSetOrder(2))
		If SX3->(MsSeek(Substr(xBuffer,2,10)))
			cTipo := SX3->X3_TIPO
		Else
			cTipo := "C"
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualia Array com headers dos campos.                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AAdd(aHeadArq[Len(aHeadArq)],{Substr(xBuffer,2,10),Val(Substr(xBuffer,12,3)),Val(Substr(xBuffer,15,6)),cTipo})
		xBuffer   := Substr(xBuffer,1,1) +  Space(nTamlinha -1)
		nLinTot += nTamLinha
		
	Case Subst(xBuffer,1,1) $ "AD"
		nTotReg   := nTotReg + 1
		nCheckSum := 0
		nLinTot += nTamLinha
		
		For nX := 1 to (Len(xBuffer) - 5)
			nCheckSum = nCheckSum + Asc(Subst(xBuffer,nX,1))
		Next nX
		
		nCheckSum := nCheckSum - (Int(nCheckSum / 255) * 255 )
		nCheckArq := Val(Left(Right(xBuffer,5),3))
		If nCheckArq != nCheckSum
			lRet := .F.
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ As linhas abaixo montam um array com o registro que foi grav ³
		//³ ado, como se fosse um aCols, de acordo com os campos do arqu ³
		//³ ivo que esta sendo importado.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
        AAdd(aColsArq[Len(aColsArq)],Array(Len(aHeadArq[Len(aHeadArq)])+1))
		AEval(aHeadArq[Len(aHeadArq)],{|x,y| aColsArq[Len(aColsArq)][Len(aColsArq[Len(aColsArq)])][y]:= A110Cont(Substr(xBuffer,x[3],x[2]),x[4])})
		If Subst(xBuffer,1,1) == "D"
			aColsArq[Len(aColsArq)][Len(aColsArq[Len(aColsArq)])][Len(aHeadArq[Len(aHeadArq)])+1] := .T.
		Else	
			aColsArq[Len(aColsArq)][Len(aColsArq[Len(aColsArq)])][Len(aHeadArq[Len(aHeadArq)])+1] := .F.
		EndIf
		xBuffer   := Space(nTamlinha)
	
	Case Subst(xBuffer,1,1) == "F"
		nLinTot += nTamLinha
		nTamLinha := 22
		xBuffer   := Space(nTamlinha)
		nTotReg   := 0
		If !lNroCpos
			lRet := .F.
			Exit
		Endif
		Loop
	EndCase
	
	If nTotCampo > 0
		If Subst(xBuffer,1,1) != "X"
			nTamLinha := nTmLinAux
			nTotCampo := 0
			xBuffer   := Space(nTmLinAux)
		ElseIf nTotCampo == nCampos
			nTamLinha := nTmLinAux
			xBuffer   := Space(nTmLinAux)
			lNroCpos  := .T.
		EndIf
	EndIf
	
	If !lRet 
		Exit
	EndIf
//	DbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a variavel nTotcampo informar que possui campos e esta    ³
//³ for diferente do informado no Header, significa que o arq.   ³
//³ esta incompleto.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTotCampo > 0 .And. nTotCampo != nCampos
	lRet := .F.
EndIf

ASort(aArquivos,,,{|x,y| x[ScCodTrans]+x[ScArqPai] < y[ScCodTrans]+y[ScArqPai]})


FClose(nHdlArq)

If !lRet
	MsgAlert(OemToAnsi(STR0010) + cArquivo )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Neste momento temos todos os registros que foram importados  ³
//³ separados em arrays, como se fossem os Arquivos originais, e ³
//³ agora sera feita leitura destes arrays para verificar as tra ³
//³ nsacoes e fazer a adicao dos registros na base.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aColsArq)
	nPosLink := aAlias[nI][AnCampos] -1
 	ASort(aColsArq[nI],,,{|x,y| x[nPosLink]<y[nPosLink] })
Next nI

If lRet
	For nI := 1 to Len(aTransacao)
		A110Regs(aTransacao[nI],)	
	Next nI
EndIf

If lRet
	dbSelectArea("OZ3")
	RecLock("OZ3",.T.)
	Replace OZ3_FILIAL With xFilial("OZ3")
	Replace OZ3_ARQUIV With Substr(cArqImp,RAt("\",cArqImp)+1)
    If Type("OZ3_DATIMP") <> "U"
       Replace OZ3_DATIMP With dDataBase                                             
    Endif
	MsUnLock()

	FErase(cArquivo)
EndIf

If nHdlLog > 0
	If MsgYesNo(STR0015) //"Nesta importacao haviam registros inválidos, deseja ver o relatório agora?"
		RepRelLog(nHdlLog)
	EndIf
EndIf
FCLose(nHdlLog)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³A110Cont  ³ Autor ³ Guilherme C. Leal     ³ Data ³ 20020523 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna variavel no formato informado.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A110Cont(cText,cTipo)
Local xCont
Do Case
	Case cTipo == "N"
		xCont := Val(cText)
	Case cTipo == "L"
		xCont := IIf(cText=="F",.F.,.T.)
	Case cTipo == "D"
		xCont := CTOD(cText)
	OtherWise
		xCont := cText
EndCase
Return xCont

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RetArqTran  ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna todos os arquivos envolvidos na transacao.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RetArqTran(cTransacao,aArquivos)
Local cModo    := ""
If OZ5->(MsSeek(xFilial("OZ5")+cTransacao))
	OZ6->(MsSeek(xFilial("OZ6")+cTransacao))
	While !OZ6->(EOF()) .And. OZ6->OZ6_CODTRA==cTransacao
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o SINDEX p/ obter a Chave de Pesquisa.              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SIX->(MsSeek(OZ6->OZ6_ALIAS + OZ6->OZ6_NUMCHA))
				If !Empty(OZ6->OZ6_NICKN) .And. SIX->NICKNAME != OZ6->OZ6_NICKN
			  		SIX->(DbGotop())
			  		SIX->(dbSeek(OZ6->OZ6_ALIAS,.T.))
					Do While SIX->(!Eof()) .And. SIX->INDICE == OZ6->OZ6_ALIAS
			      		If SIX->NICKNAME == OZ6->OZ6_NICKN 
			        		Exit
			      		Endif
			      		SIX->(Dbskip())
			   		Enddo
			     Endif
			EndIf
			
			SX2->(MsSeek(OZ6->OZ6_ALIAS))
			cModo := SX2->X2_MODO
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Adiciona o arquivo no Array, com suas caracteristicas.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AAdd(aArquivos,{OZ6->OZ6_CODTRA,OZ6->OZ6_ARQPAI,OZ6->OZ6_CHAVE,OZ6->OZ6_ALIAS,SIX->ORDEM,cModo,OZ6->OZ6_ENVMAT=="S",OZ5->OZ5_ALLFIL=="S",OZ6->OZ6_CONTRO,OZ6->OZ6_ALTFIL == "S",OZ6->OZ6_ALTRES=="S"})
		OZ6->(DbSkip())
	EndDo
EndIf

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A110Regs    ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava e Valida registros a serem adicionados na base.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A110Regs(cTransacao,cAlias,cLinkPai,aRegTran)
Local nPosDep    := 0
Local nPosAlias  := 0
Local nJ         := 0
Local nX         := 0
Local bFunVldTra := {|| .T. }  // Funcao de validacao da transacao
Local bFunVldReg := {|| .T. }  // Funcao de validacao de cada arquivo da Transacao
Local nPosLink   := 0
Local lRet       := .T.
Local nPosChave  := 0
Local cPrefixo   := ""
Local nRegAtu    := 0
Local lFirst     := .F.
Local lAtuImp    := (GetNewPar("MV_REP_DTI","N") == "N")
Local dExp
Local lAltImp    := Existblock("R110Imp",.T.)

Default cAlias   := Space(3)
Default cLinkPai := ""

If aRegTran=NIL
	lFirst := .T.
EndIf
Default aRegTran := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca para ver se o arquivo tem algum dependente.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosDep := AScan(aArquivos,{|x,y| x[ScCodTrans] + x[ScArqPai] == cTransacao + cAlias  })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se não encontra o Alias, sai da rotina.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPosDep <= 0
	Return .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre cada Dependente buscando seus registros de acordo com a chave. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := nPosDep
While nX <= Len(aArquivos) .And. aArquivos[nX][ScCodTrans] + aArquivos[nX][ScArqPai] == cTransacao + cAlias
	nPosAlias := AScan(aAlias,{|x| x[AcAlias]==aArquivos[nX][ScAlias]})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mesmo que o pai nao tenha sido enviado, verifica os filhos.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPosAlias <= 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busca para ver se o arquivo tem algum dependente.                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosDep := AScan(aArquivos,{|x,y| x[ScCodTrans] + x[ScArqPai] == cTransacao + aArquivos[nX][ScAlias]  })
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se encontra algum filho executa a rotina como se o filho fosse o primeiro nivel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPosDep > 0
			A110Regs(cTransacao,aArquivos[nX][ScAlias],cLinkPai,@aRegTran)
		EndIf
		++nX
		Loop
	EndIf

	ProcRegua(Len(aColsArq[nPosAlias]))

	nPosChave:= aAlias[nPosAlias][AnCampos]
	nPosLink := aAlias[nPosAlias][AnCampos] -1
	
	If Empty(cLinkPai)
		nPosIni := 1
	Else
		nPosIni := AScan(aColsArq[nPosAlias],{|x| cLinkPai == Left(x[nPosLink],Len(cLinkPai)) })
	EndIf
	BEGIN TRANSACTION
	For nJ := Max(nPosIni,1) To Len(aColsArq[nPosAlias])
		If cLinkPai != Left(aColsArq[nPosAlias][nJ][nPosLink],Len(cLinkPai))
			Exit
		EndIf
		IncProc( STR0017 + aArquivos[nX][ScAlias] + " - " + aColsArq[nPosAlias][nJ][nPosLink]) //"Gravando registros : "
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz primeiro a gravação dos filhos, se tudo ok, grava o pai.         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
		If A110Regs(cTransacao,aAlias[nPosAlias][AcAlias],aColsArq[nPosAlias][nJ][nPosLink],@aRegTran)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz primeiro a gravação dos filhos, se tudo ok, grava o pai.         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea(aAlias[nPosAlias][AcAlias])
			DbSetOrder(Val(RetAsc(aAlias[nPosAlias][AcNumInd],2,.F.)))
			cPrefixo := PrefixoCpo(aAlias[nPosAlias][AcAlias])
			If MsSeek(aColsArq[nPosAlias][nJ][nPosChave])
				If !lAtuImp
					dExp := CTOD(&(cPrefixo+"_MSEXP"))
				EndIf
				RecLock(aAlias[nPosAlias][AcAlias],.F.)
			Else
				If !lAtuImp
					dExp := dDataBase
				EndIf
				RecLock(aAlias[nPosAlias][AcAlias],.T.)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Retorna data de exportacao quando o parametro MV_REP_DTI = "S", pois ³
			//³ de acordo com o processo do usuario em algumas situacoes o registro  ³
			//³ importado nao deve ser considerado como atualizacao - BOPS 101119    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lAtuImp .Or. lAltImp
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se o ponto de entrada R110Imp se encontra ativo, quando       ³
				//³ positivo executa o ponto enviando a data que sera preenchida no arquivo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lAltImp
					If lAtuImp//Verifica se o parametro MV_REP_DTI se encontra ativo
						dExp := CTOD("  /  /  ")
					EndIf
					//Recebe a data alterada no ponto de entrada
					dExp := ExecBlock("R110Imp",.F.,.F.,{dExp})
				EndIf
				&(cPrefixo+"_MSEXP") := DTOC(dExp)
			EndIf

			AEval(aHeadArq[nPosAlias],{|x,y| If(FieldPos(x[1])>0,FieldPut(FieldPos(x[1]),aColsArq[nPosAlias][nJ][y]),) },,Len(aHeadArq[nPosAlias])-2)
			
			If FieldPos((cPrefixo+"_MSIMP")) > 0
				&(cPrefixo+"_MSIMP") := DTOC(dDataBase)
			EndIf
			
			If aArquivos[nX][SlAltFil]
				&(cPrefixo+"_FILIAL") := xFilial(aAlias[nPosAlias][AcAlias])
			EndIf
			
			If aColsArq[nPosAlias][nJ][aAlias[nPosAlias][AnCampos]+1]    // Esta deletado
				DbDelete()
			EndIf
			MsUnlock()

			AAdd(aRegTran,  {cTransacao,aAlias[nPosAlias][AcAlias],Recno(),aColsArq[nPosAlias][nJ][nPosLink]})
			nRegAtu := Recno()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe uma funcao de validacao do arquivo, se sim, executa.    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			OZ6->(MsSeek(xFilial("OZ6") + aArquivos[nX][ScCodTrans] + aArquivos[nX][ScArqPai] + aArquivos[nX][ScAlias],.F.))
			If !Empty(OZ6->OZ6_VALIDA)
				bFunVldReg := &("{|aReg| " + Alltrim(OZ6->OZ6_VALIDA) + "(aReg) }")
				aRet := Eval(bFunVldReg,aRegTran[Len(aRegTran)])
				If ValType(aRet) == "L"
					aRet := {aRet,}
				EndIf
				If ValType(aRet) == "U"
					aRet := {.T.,}
				EndIf
				If !aRet[1]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se a posicao 1 do retorno for .F. grava no arquivo de LOG a Msg retornada. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					A110PutLog(1,aRet[2])
					DisarmTran()
					lRet := .F.
					Exit
				EndIf
	       	DbSelectArea(aArquivos[nX][ScAlias])
				DbSetOrder(Val(RetAsc(aArquivos[nX][ScIndice],2,.F.)))
				MsGoto(nRegAtu)
			EndIf

			If lRet
			
				// Posiciona OZ5
				OZ5->(dbSetOrder(1))
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe uma funcao de validacao da Transacao, se sim, executa.  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lFirst .And. OZ5->(MsSeek(xFilial("OZ5")+cTransacao)) .And. !Empty(OZ5->OZ5_VALIDA)
					bFunVldTra := &("{|aReg| " + Alltrim(OZ5->OZ5_VALIDA) + "(aReg) }")
					aRet := Eval(bFunVldTra,aRegTran)
					If ValType(aRet) == "L"
						aRet := {aRet,}
					EndIf
					If ValType(aRet) == "U"
						aRet := {.T.,}
					EndIf
					If !aRet[1]
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se a posicao 1 do retorno for .F. grava no arquivo de LOG a Msg retornada. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						A110PutLog(2,aRet[2])
						DisarmTran()
						lRet := .F.
						Exit
					EndIf
					aRegTran := {}
			        DbSelectArea(aArquivos[nX][ScAlias])
					DbSetOrder(Val(RetAsc(aArquivos[nX][ScIndice],2,.F.)))
					MsGoto(nRegAtu)
				EndIf
			EndIf
		
		Else
			DisarmTran()
			If !lFirst
				lRet := .F.
				Exit
			EndIf
		EndIf            
	Next nJ
	END TRANSACTION	
	If !lRet
		Exit
	EndIf
	++nX
EndDo

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A110PutLog  ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o CheckSum da linhas.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A110PutLog(nTipo,cMsg)
Local cArqLog  := GetMv("MV_DIRIMP") + cFilAnt + StrZero(Day(dDataBase),2) + StrZero(Month(dDataBase),2) + "IM.LOG"

If nHdlLog = 0
	nHdlLog  := FCreate(cArqLog)
EndIf

If Empty(cMsg)
	If nTipo == 1
		cMsg := STR0018 + AllTrim(Str(Recno())) + STR0019 + Alias() + STR0020 + &(IndexKey()) //"O registro "###" do arquivo "###" está inválido. Chave = "
	ElseIf nTipo == 2
		cMsg := STR0021 + AllTrim(OZ5->OZ5_DESCR) + "." //"Ouve uma iconsistência durante gravação da transacao "
	EndIf
EndIf

cMsg += Chr(13)+Chr(10)

cMsg := StrZero(Len(cMsg),4) + cMsg

FWrite(nHdlLog,cMsg,Len(cMsg))

Return
