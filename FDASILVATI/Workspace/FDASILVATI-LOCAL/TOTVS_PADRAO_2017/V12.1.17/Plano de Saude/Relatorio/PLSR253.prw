
#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR253   º Autor ³ Paulo Carnelossi   º Data ³  21/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Imprime declaracao de Imposto de Renda para Usuario        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSR253()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aOrd := {}
Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := ""
Local cPict          := ""
Local titulo       	:= "Declaracao de Imposto de Renda para Usuario"
Local nLin         	:= 80
Local Cabec1       	:= ""
Local Cabec2       	:= ""

Private cString 		:= "SE1"
Private CbTxt        := ""
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "PLSR253" 
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
//Private cbtxt 			:= Space(10)
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01

Private wnrel      	:= "PLSR253" 
Private cPerg      	:= "PLR253"            

Private cTipReg 		:= ""
Private lTipReg 		:= .F. 

dbSelectArea("SE1")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

PERGUNTE(cPerg,.F.)
cAno  :=mv_par01 ; cMat  :=mv_par02    ; cCPF  :=mv_par03  ; cNome :=mv_par04
nQtd  :=mv_par05 ; cTipReg := mv_par06 ; cEmp := AllTrim(mv_par07)
cLoc  := AllTrim(mv_par08)

lTipReg := !Empty(cTipReg)
 
SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP5 IDE            º Data ³  21/03/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

//Local nOrdem
Local nValor := 0, aValCob
Local cMesIni, cMesFim
Local nSE1REC, nSE1ORD
Local J := 0
Local cMvPLCDTGP := GETMV("MV_PLCDTGP")

dbSelectArea("SE1")
SE1->(dbSetOrder(14))

If ! SE1->(dbSeek(xFilial("SE1")+Left(cMat, 14)+cAno))
   MsgStop("Nao foi encontrado nenhum titulo para esta matricula")
   Return
Endif   

cMesIni := SE1->E1_MESBASE
While SE1->(! Eof()  .AND. E1_ANOBASE = cAno .AND. E1_CODINT+SE1->E1_CODEMP+SE1->E1_MATRIC = Left(cMat, 14) )
   If SE1->E1_SALDO == 0
		nValor := nValor + SE1->E1_VALOR
	EndIf	
	DbSkip()
EndDO
DbSkip(-1)
cMesFim := SE1->E1_MESBASE

if lTipReg
	nSE1REC := SE1->(Recno())
	nSE1ORD := SE1->(IndexOrd())
	aValCob := ValCob(Left(cMat, 16),Val(cAno+'01'),Val(cAno+'12'),AllTrim(cTipReg))
	nValor := aValCob[1]
	SE1->(dbSetOrder(nSE1ORD))
	SE1->(DbGoto(nSE1REC))
Endif

For j:= 1 to nQtd

	nLin := 15
	@nLin,30 PSAY " D  E  C  L  A  R  A  C  A  O "
	nLin := nLin +3
	@nLin,03 PSAY " Declaramos  para  os  devidos  fins  ter  recebido  do(a)  Sr(a). "
	nLin ++
	if AllTrim(cNome) > " "
		@nLin,03 PSAY cNome + " a quantia de R$ "+Transform(nValor,"@E 999,999.99")+" (" + Substr(Extenso(nValor),1,22)
	Else
		@nLin,03 PSAY SE1->E1_NOMCLI + " a quantia de R$ "+Transform(nValor,"@E 999,999.99")+" (" + Substr(Extenso(nValor),1,22)
	endif
	nLin ++
	@nLin,03 PSAY Substr(Extenso(nValor),23)+")"
	nLin ++
	@nLin,03 PSAY "referente ao pagamento das parcelas do mes de "+MesExtenso(Val(cMesIni))+" a "+MesExtenso(Val(cMesFim))+" de "+cAno+","
	nLin ++
	@nLin,03 PSAY "do plano "+cEmp+"."
	nLin := nLin + 4
	@nLin,05 PSAY "Matricula: "+Substr(cMat,1,4)+"."+Substr(cMat,5,4)+"."+Substr(cMat,9,8)
	nLin ++

	BA1->(dbSetOrder(2))
	IF BA1->(dbSeek(xFilial("BA1")+Left(cMat,14)))
		@nLin,05 PSAY "Dependentes: "
		nLin ++
		While BA1->(! Eof() .AND. BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC == xFilial("BA1")+Left(cMat, 14) )
			if lTipReg
				if BA1->BA1_TIPREG $ cTipReg
					@nLin,20 PSAY BA1->BA1_NOMUSR
					nLin ++
				Endif
			Else
				If BA1->BA1_TIPREG <> cMvPLCDTGP
					@nLin,20 PSAY BA1->BA1_NOMUSR
					nLin ++
				EndIf	
			Endif
			BA1->(DBSKIP())
		EndDo
	ENDIF
	
	SA1->(dbSetOrder(1))
	IF SA1->(dbSeek(xFilial("SA1")+SE1->E1_CLIENTE))
		if AllTrim(cCPF) > " "
			@nLin,05 PSAY "CPF: "+cCPF
		else
			@nLin,05 PSAY "CPF: "+SA1->A1_CGC
		endif
	ENDIF
	nLin := nLin + 2
	
	SE1->(dbSetOrder(14))
	SE1->(dbSeek(xFilial("SE1")+Left(cMat, 14)+cAno))
	@nLin,20 PSAY "MES"
	@nLin,45 PSAY "VALOR"
	nLin ++
	While SE1->(! Eof() .And. E1_CODINT+E1_CODEMP+E1_MATRIC = Left(cMat, 14) .And. E1_ANOBASE = cAno )
	
	 	If SE1->E1_SALDO == 0
			@nLin,20 PSAY MesExtenso(SE1->E1_MESBASE)
			if !lTipReg
				@nLin,40 PSAY Transform(SE1->E1_VALOR,"@E 999,999.99")
			Else
				nSE1REC   := SE1->(Recno())
				nSE1ORD := SE1->(IndexOrd())
				aValCob := ValCob(Left(cMat, 16),Val(SE1->E1_ANOBASE+SE1->E1_MESBASE),Val(SE1->E1_ANOBASE+SE1->E1_MESBASE),AllTrim(cTipReg))
				SE1->(dbSetOrder(nSE1ORD))
				SE1->(DbGoto(nSE1REC))
				@nLin,40 PSAY Transform(aValCob[1],"@E 999,999.99")
			Endif
			nLin ++
		EndIF	
	
		SE1->(DBSkip())
	
	EndDo
	
	@nLin,20 PSAY "TOTAL: "
	@nLin,40 PSAY Transform(nValor,"@E 999,999.99")
	nLin += 4
	@nLin,05 PSAY cLoc + ","+Substr(dtoc(dDataBase),1,2)+" de "+MesExtenso(Month(dDataBase))+" de 20"+ Substr(dtoc(dDataBase),7,4)
	nLin++
	@ nLin, 000 Psay ""
	nLin++
Next J

Set Device TO Screen

dbSelectArea("BA1")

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


//--------------------------------------------------------------------------//
Static Function ValCob(Matric,cAnoMesIni,cAnoMesFim,cTipReg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Esta funcao Divide a Cobranca dentro de um Vetor                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local ValCon := {0,0,0,0,0,.F.}
Local aTipReg := {}
Local aRet := {}
Local lBaixa := .F.
Local aNomes := {}
Local  I := 0, J := 0

cTip := ""
For I := 1 to Len(cTipReg)
	if Substr(cTipReg,I,1)>= "0" .And. Substr(cTipReg,I,1)<= "9"
		cTip += Substr(cTipReg,I,1)
	Else
		if cTip > ""
			AADD(aTipReg,cTip)
		Endif
		cTip:= ""
	Endif
Next I
if !Empty(cTip)
	AADD(aTipReg,cTip)
Endif

For I := 1 to Len(aTipReg)
	cTipReg := AllTrim(aTipReg[I])
	aadd(aNomes,Substr(Posicione("BA1",2,xFilial("BA1")+Left(Matric,14)+cTipReg,"BA1_NOMUSR"),1,30))
Next I

For J := cAnoMesIni to cAnoMesFim
	
    aRet := PLSVLRFAM(Matric,Substr(StrZero(J,6),1,4),Substr(StrZero(J,6),5,2))[1]
	
	If aRet[1]
       aRet := aRet[2]
    Else   
       aRet := {}
    Endif

	if VerBaixa(Left(Matric,14),Substr(StrZero(J,6),1,4),Substr(StrZero(J,6),5,2))
		lBaixa := .T.
		For I = 1 to Len(aRet)
			if aRet[I][1] == "1"  //debito
				ValCon[2] := ValCon[2] + aRet[I][2] // Valor Total
			Else
				ValCon[2] := ValCon[2] - aRet[I][2] // Valor Total
			Endif
			if aScan( aNomes, {|x| x == Substr(aRet[I][8],1,30)} )  >  0 
				if aRet[I][1] == "1"  // debito
					ValCon[1] := ValCon[1] + aRet[I][2]
				Else
					ValCon[1] := ValCon[1] - aRet[I][2]
				Endif
			Endif
			if aRet[I][9] .And. (aScan(aNomes, {|x| x == Substr(aRet[I][8],1,30)}) > 0 )
				if aRet[I][1] == "1"  //debito
					ValCon[4] := ValCon[4] + aRet[I][2]
				Else
					ValCon[4] := ValCon[4] - aRet[I][2]
				Endif
			Endif
		Next
	Endif
	
	if J == cAnoMesFim
		For I = 1 to Len(aRet)
			if aScan(aNomes, {|x| x == Substr(aRet[I][8],1,30)}) > 0 
				if aRet[I][1] == "1"  // debito
					ValCon[3] := ValCon[3] + aRet[I][2]
				Else
					ValCon[3] := ValCon[3] - aRet[I][2]
				Endif
			Endif
			if aRet[I][1] == "1"  //debito
				ValCon[5] := ValCon[5] + aRet[I][2]
			Else
				ValCon[5] := ValCon[5] - aRet[I][2]
			Endif
		Next
	Endif
	
	if Val(Substr(StrZero(J,6),5,2)) == 12
		J := J + 88
	Endif
	
Next J

if ValCon[2] > 0 .And. lBaixa .And. ValCon[4] == 0
	nQtdUsr := PLSQTDUSR(Matric)
	if nQtdUsr  > 0
		ValCon[1] := ValCon[2] / Len(aNomes)
		ValCon[3] := ValCon[5] / Len(aNomes)
		ValCon[6] := .T.
	Endif
Endif

Return(ValCon)

//---------------------------------------------------------------------------//
Static Function VerBaixa(cMatric,cAno,cMes)
Local lRet := .F.
Local nRecno := SE1->(Recno())

If SE1->(dbSeek(xFilial("SE1")+cMatric+cAno+cMes))
	if SE1->E1_SALDO == 0
		lRet := .T.
	Endif
Endif

SE1->(DbGoto(nRecno))

Return(lRet)

