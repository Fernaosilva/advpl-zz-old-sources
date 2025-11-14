#INCLUDE "Protheus.ch"
#INCLUDE "ATFA010A.CH"

// *******************************
// Controle de multiplas moedas  *
// *******************************
STATIC lMultMoed := FindFunction("AtfMoedas")
STATIC lAvpAtf	 := .F.
STATIC lAvpAtf2	 := NIL
STATIC aHeadAvp := {}		//Header da GetDados do AVP
STATIC aColsAvp := {}		//Acols da GetDados do AVP
STATIC __cGrupoFNG := ""

STATIC aHeadMrg := {}		//Header da GetDados da Margem Gerencial
STATIC aColsMrg := {}		//Acols da GetDados  da Margem Gerencial


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ADPAC ³ Autor ³ Totvs                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a deprecia‡„o Acumulada    para moedas 2,3,4 e 5.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ADPAC()
Local nValor := &(ReadVar())
Local cMoedaAtf := GetMV("MV_ATFMOEDA")
// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)
Local nPosModAtf:=Ascan( aHeader	, {|e| Alltrim(e[2]) = SubStr("N3_VRDACM1",1,10-Len(cMoedaAtf)) + Alltrim(cMoedaAtf)} )
Local aPosVOrigX:= If(lMultMoed,AtfMultPos(aHeader,"N3_VRDACM"),;
{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM1" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM2" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM3" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM4" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM5" } ) })
Local nX

For nX := 2 to __nQuantas
	If aPosVOrigX[nX] > 0
		aCols[n][aPosVOrigX[nX]] := nValor / RecMoeda(M->N1_AQUISIC,nX)
		If SN1->(FieldPos("N1_MOEDAQU")) > 0 .And. SN1->(FieldPos("N1_TXMOEDA")) > 0
			If Type("M->N1_MOEDAQU") == "N" .And. Type("M->N1_TXMOEDA") == "N"
				If nX == M->N1_MOEDAQU
					aCols[n][aPosVOrigX[nX]] := nValor / If(Empty(M->N1_TXMOEDA),RecMoeda(M->N1_AQUISIC,nX),M->N1_TXMOEDA)
				Endif
			Endif
		Endif
	Endif
Next

If nPosModAtf>0 .and. ExistBlock("A30EMBRA")
	aCols[n][nPosModAtf] := nValor / ExecBlock("A30EMBRA",.F.,.F.)
Endif

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ADPBL ³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a deprecia‡„o do balan‡o   para moedas 2,3,4 e 5.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ADPBL()
Local nValor := &(ReadVar())

// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)
Local aPosVOrigX:= If(lMultMoed,AtfMultPos(aHeader,"N3_VRDBAL"),;
{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDBAL1" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDBAL2" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDBAL3" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDBAL4" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDBAL5" } ) })
Local nX

For nX := 2 to __nQuantas
	If aPosVOrigX[nX] > 0
		aCols[n][aPosVOrigX[nX]] := nValor / RecMoeda(M->N1_AQUISIC,nX)
		If SN1->(FieldPos("N1_MOEDAQU")) > 0 .And. SN1->(FieldPos("N1_TXMOEDA")) > 0
			If Type("M->N1_MOEDAQU") == "N" .And. Type("M->N1_TXMOEDA") == "N"
				If nX == M->N1_MOEDAQU
					aCols[n][aPosVOrigX[nX]] := nValor / If(Empty(M->N1_TXMOEDA),RecMoeda(M->N1_AQUISIC,nX),M->N1_TXMOEDA)
				Endif
			Endif
		Endif
	Endif
Next

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ADPMS ³ Autor ³ TOTVS                 ³ Data ³ 10/08/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a deprecia‡„o do Mes       para moedas 2,3,4 e 5.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Last change:  VSB  15 Feb 96   11:48 am
*/
Function AF010ADPMS()
Local nValor := &(ReadVar())

// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)
Local aPosVOrigX:= If(lMultMoed,AtfMultPos(aHeader,"N3_VRDMES"),;
{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDMES1" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDMES2" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDMES3" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDMES4" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDMES5" } ) })
Local nX

For nX := 2 to __nQuantas
	If aPosVOrigX[nX-1] > 0
		aCols[n][aPosVOrigX[nX]] := nValor / RecMoeda(M->N1_AQUISIC,nX)
		If SN1->(FieldPos("N1_MOEDAQU")) > 0 .And. SN1->(FieldPos("N1_TXMOEDA")) > 0
			If Type("M->N1_MOEDAQU") == "N" .And. Type("M->N1_TXMOEDA") == "N"
				If (nX-1) == M->N1_MOEDAQU
					aCols[n][aPosVOrigX[nX-1]] := nValor / If(Empty(M->N1_TXMOEDA),RecMoeda(M->N1_AQUISIC,nX),M->N1_TXMOEDA)
				Endif
			Endif
		Endif
	Endif
Next
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ALREG ³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Duplica um registro usando como base o registro posicionado  ³±±
±±³          ³ pelo MBrowse. Ser  chamada pela inclus„o quando o sem foro   ³±±
±±³          ³ lCopia estiver ligado na rotina de inclus„o.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAATF                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AF010ALREG()
Local bCampo   := { |nCPO| Field(nCPO) }
Local nCnt     := 0
Local nBaixados:= 0
Local nLaco    := 0
Local aCloneCols
Local i
Local lRet     := .T.
Local nI := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Protecao ao novo parametro do grupo de perguntas - AFA010    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF Type("MV_PAR04") != "N"
	MV_PAR04 := 1
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Copia os campos do bem de referˆncia para a mem¢ria          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SN1")
FOR i := 1 TO FCount()
	M->&(EVAL(bCampo,i)) := FieldGet(i)
	nCampos++
NEXT i

// Copia o conteudo do campo virtual
If SN1->(FieldPos("N1_LOCAL")) > 0 .And. AliasInDic("SNL") .And. Type("M->N1_DLOCAL") == 'C'
	M->N1_DLOCAL := GetAdvFVal("SNL","NL_DESCRIC", xFilial("SNL") + M->N1_LOCAL)
EndIf

cAlias1 := "SN3"
dbSelectArea("SX2")
dbSeek( "SN3" )

bCampo   := { |nCPO| Field(nCPO) }

dbSelectArea("SN3")
dbSetOrder( 1 )

dbSeek(xFilial("SN3")+SN1->N1_CBASE+SN1->N1_ITEM)
nSavRegSN3 := Recno()
While xFilial("SN3")+SN3->N3_CBASE+SN3->N3_ITEM == SN1->N1_FILIAL+SN1->N1_CBASE+SN1->N1_ITEM
	IF Val( SN3->N3_BAIXA ) # 0
		nBaixados ++
	Else
		nCnt++
	End
	dbSkip()
End

nOriginal := 0

If nCnt == 0 .And. nBaixados == 0
	Help( " ",1,"AF010NITEM" )
	lRet := .F.
End

// Nao altera bem totalmente baixado
IF nCnt == 0 .And. nBaixados > 0
	Help(" ",1,"AF010JABAI")
	lRet := .F.
End

If lRet
	
	aCloneCols := aClone( aCols )
	
	For nLaco := 1 to (nCnt-1)
		If Len(aCOLS) < nUsado
			Aadd(aCloneCols,aCols[1])
		Endif
	Next nLaco
	
	aCols := { }
	aCols := aClone ( aCloneCols )
	
	dbSelectArea("SX3")
	DbSetOrder(1)
	dbSeek( "SN3" )
	nSavRegSX3 := Recno()
	
	dbSelectArea("SN3")
	dbSetOrder( 1 )
	dbSeek(xFilial("SN3")+SN1->N1_CBASE+SN1->N1_ITEM)
	nCnt := 0
	While xFilial("SN3")+SN3->N3_CBASE+SN3->N3_ITEM == SN1->N1_FILIAL+SN1->N1_CBASE+SN1->N1_ITEM
		// Baixas nao devem aparecer na tela
		IF Val( SN3->N3_BAIXA ) # 0
			dbSkip()
			Loop
		End
		nCnt++
		nUsado:=0
		
		For nI := 1 to Len(aHeader)
			nUsado++
			If !(Alltrim(aHeader[nI][2]) $ "N3_REC_WT|N3_ALI_WT|N3_RATEIO|N3_CODRAT" )
				If aHeader[nI][10] # "V"
					aCOLS[nCnt][nI] := &(cAlias1+"->"+ (aHeader[nI][2]))
				Else
					aCOLS[nCnt][nI] := CriaVar(AllTrim(aHeader[nI][2]))
				EndIf
			Else
				If aHeader[nI][2] == "N3_REC_WT"
					aCOLS[nCnt][nI] := SN3->(Recno())
				ElseIf aHeader[nI][2] == "N3_ALI_WT"
					aCOLS[nCnt][nI] :="SN3"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Zera configuracoes do rateio                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ElseIf aHeader[nI][2] == "N3_RATEIO"
					aCOLS[nCnt][nI] :="2"
				ElseIf aHeader[nI][2] == "N3_CODRAT"
					aCOLS[nCnt][nI] :=""
				EndIf
			Endif
			
			// *******************************
			// Controle de multiplas moedas  *
			// *******************************
			IF MV_PAR04 == 2 // Se na copia, desconsidera os valores acumulados
				If 		"N3_VRDAC" $ AllTrim(aHeader[nI][2])
					aCols[nCnt][nI] := 0
				ElseIf 	"N3_VRCAC" $ AllTrim(aHeader[nI][2])
					aCols[nCnt][nI] := 0
				ElseIf 	"N3_VRCBA" $ AllTrim(aHeader[nI][2])
					aCols[nCnt][nI] := 0
				ElseIf 	"N3_VRDBA" $ AllTrim(aHeader[nI][2])
					aCols[nCnt][nI] := 0
				ElseIf 	"N3_VRCME" $ AllTrim(aHeader[nI][2])
					aCols[nCnt][nI] := 0
				ElseIf 	"N3_VRDME" $ AllTrim(aHeader[nI][2])
					aCols[nCnt][nI] := 0
				Endif
			ENDIF
		Next
		
		aCOLS[nCnt][nUsado+1] := .F.
		dbSelectArea( "SN3" )
		dbSkip( )
	End
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ACOP ³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ativa o sem foro informado que, na inclus„o, ser  usado      ³±±
±±³          ³ o bem corrente como modelo para o bem novo.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAATF                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AF010ACOPY()
Local aArea   := { Alias(), IndexOrd(), Recno() }
Local nPosSN1 := aArea[3]
Local lOk     := .T.
//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)

Private aCols := {}

If xFilial("SN1") # SN1->N1_FILIAL .or. (SN1->(EOF()) .and. SN1->(BOF()))
	HELP(" ",1,"NORECS",,STR0090,3,1)
	lOk := .F.
Endif

//AVP2 
//Verifica se o bem foi gerado por AVP Parcela
If Alltrim(SN1->N1_ORIGEM) == 'ATFA460'
	Help(" ",1,"AF010A460C",,STR0050 ,1,0)  //'Este ativo foi gerado a partir do processo de constituição de provisão. Este tipo de ativo não poderá servir de base para cópia'
	lOk  := .F.
Endif		

//MRG 
//Verifica se o bem foi gerado por AVP Parcela
If lMargem .and. !Empty(SN1->N1_MARGEM)
	Help(" ",1,"AF010AMRGC",,STR0060 ,1,0)  //'Este ativo possui tratamento de margem gerencial. Este tipo de ativo não poderá servir de base para cópia'
	lOk  := .F.
Endif		

If lOk
	lCopia := .T.
	PERGUNTE("AFA010",.F.)
	//Carrega os paremetros passados pela execauto
	IF FindFunction("AF010PerAut")
		AF010PerAut()
	EndIf
	
	AF010Inclu("SN1",nPosSN1,3)
	
	dbSelectArea( aArea[1] )
	dbSetOrder( aArea[2] )
	lCopia := .F.
EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AFA010ANALT³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ N„o permite altera‡„o do valor caso esta altera‡„o ocorra    ³±±
±±³          ³ num registro que j  exista no SN1                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SX3                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AF010ANALT()
Local lOk
Local dDtInDep := LastDay(M->N1_AQUISIC)+1 //Pegar o primeiro dia do mês posterior da data de aquisição informada pelo usuário
Local nI := 1
Local nPosITem := aScan(aHeader,{|x| Alltrim(x[2]) == "N3_DINDEPR"})//Localizar a posição do campo N3_DINDEPR 
Local cTpDepr  := AllTrim(GetMV("MV_TIPDEPR")) //Resgatando o conteúdo do parâmetro MV_TIPDEPR

// Se for c¢pia de registro, autorizar estas altera‡”es
lOk := (lCopia .or. lClassifica)
If ! lOk
	If xFilial("SN1")+M->N1_CBASE+M->N1_ITEM == SN1->N1_FILIAL+SN1->N1_CBASE+SN1->N1_ITEM
		Help(" ",1,"AFA010NAOP")
		lOk := .F.
	Else
		lOk := .T.
	Endif
EndIf

If cTpDepr == '2' //Se o conteudo do parametro MV_TIPDEPR for 2
	If lOk
		For nI := 1 to Len(aCols)
			aCols [nI][nPosITem] := dDtInDep //Atualizar o campo N3_DINDEPR com o primeiro dia do mês posterior a data de aquisição
		Next
	EndIf
	
	If Type("oGet") == "O"
		oGet:oBrowse:Refresh()
	EndIf
EndIf

Return lOk

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010AVLR ³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ N„o permite altera‡„o do valor caso esta altera‡„o ocorra    ³±±
±±³          ³ numa linha que j  exista no SN3                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SX3                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AF010AVLR()
Static lZeraDepr

Local lRet := .T.
Local nPosVOrig
Local nPosDeprAc
Local aTotVOrig := {0,0,0,0,0} // Soma dos valores originais
Local aTotDepAc := {0,0,0,0,0} // Soma da depreciacao acumulada
Local aAreaSn3 := SN3->(GetArea())
Local nX
Local lNotBlind := !IsBlind()

// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)

// Se for c¢pia de registro, autorizar esta altera‡„o
If ! lCopia
	If lNotBlind .And. n <= nOriginal
		Help(" ",1,"AFA010NAOP")
		lRet := .F.
	Else
		If lZeraDepr == Nil
			lZeraDepr := GetNewPar("MV_ZRADEPR",.F.)
		Endif
		// Verifica tratamento para reavaliacoes, conforme parametro
		If aCols[n][1] $ "02/05" .And. lZeraDepr .And. "N3_VORIG1" $ ReadVar()
			SN3->(MsSeek(xFilial("SN3")+SN1->(N1_CBASE+N1_ITEM)))
			nI := 1
			// soma os valores originais e depreciacoes acumuladas
			While SN3->(!Eof()) .And.;
				SN3->(N3_CBASE+N3_ITEM) == SN1->(N1_CBASE+N1_ITEM) .And.;
				xFilial("SN3")==SN3->N3_FILIAL
				
				// *******************************
				// Controle de multiplas moedas  *
				// *******************************
				For nX := 1 To __nQuantas
					nPosVOrig	:= Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG"+AllTrim(Str(nX)) } )
					If nX>9
						nPosDeprAc 	:= Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDAC"+AllTrim(Str(nX)) } )
					Else
						nPosDeprAc 	:= Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM"+AllTrim(Str(nX)) } )
					EndIf
					// Baixas nao devem ser consideradas, pois nao aparecem na tela
					IF Val( SN3->N3_BAIXA ) == 0
						If nX == 1
							aTotVOrig[nX] += SN3->(N3_VORIG1 + N3_AMPLIA1)+If(SN1->N1_PATRIM # "C",SN3->N3_VRCACM1,0)
						ElseIf nX > 9
							aTotVOrig[nX] += SN3->&("N3_VORIG"+AllTrim(Str(nX)))+SN3->&("N3_AMPLI"+AllTrim(Str(nX)))
							aTotDepAc[nX] += SN3->&("N3_VRDAC"+AllTrim(Str(nX)))
							
							// Atualiza o valor original, subtraindo as depreciacoes acumuladas
							aCols[nI][nPosVorig]		:= (SN3->&("N3_VORIG"+AllTrim(Str(nX))) - SN3->&("N3_VRDAC"+AllTrim(Str(nX))))
						Else
							aTotVOrig[nX] += SN3->&("N3_VORIG"+AllTrim(Str(nX)))+SN3->&("N3_AMPLIA"+AllTrim(Str(nX)))
							aTotDepAc[nX] += SN3->&("N3_VRDACM"+AllTrim(Str(nX)))
							
							// Atualiza o valor original, subtraindo as depreciacoes acumuladas
							aCols[nI][nPosVorig]		:= (SN3->&("N3_VORIG"+AllTrim(Str(nX))) - SN3->&("N3_VRDACM"+AllTrim(Str(nX))))
						Endif
						
						// Zera depreciacoes acumuladas
						aCols[nI][nPosDeprAc]	:= 0
					Endif
				Next
				nI++
				SN3->(DbSkip())
			EndDo
			
			// *******************************
			// Controle de multiplas moedas  *
			// *******************************
			For nX := 2 To  __nQuantas
				nPosVOrig	:= Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG"+AllTrim(Str(nX)) } )
				aCols[n][nPosVOrig] 			:= ((&(ReadVar())/If(nX==1,nX,RecMoeda(dDataBase,nX))) - (aTotVOrig[nX]-aTotDepAc[nX]))
				If SN1->(FieldPos("N1_MOEDAQU")) > 0 .And. SN1->(FieldPos("N1_TXMOEDA")) > 0
					If Type("M->N1_MOEDAQU") == "N" .And. Type("M->N1_TXMOEDA") == "N"
						If nX == M->N1_MOEDAQU
							aCols[n][nPosVOrig] := ((&(ReadVar())/ If(Empty(M->N1_TXMOEDA),RecMoeda(dDtConv,nX),M->N1_TXMOEDA)))
						Endif
					Endif
				Endif
			Next
			SN3->(RestArea(aAreaSn3))
		Endif
		lRet := .T.
		If lNotBlind .And. (Type('lAtfAuto') == "U" .Or. ! lAtfAuto)
			If Dtos(M->N1_AQUISIC) <= "19951231" .And.;
				MsgYesNo(STR0007) //"Calcula valor atual do bem?"
				If "N3_VORIG1" $ Alltrim(ReadVar())
					Af010Calc()
					Af010Conv( )
				Else
					MsgAlert(STR0001) // "O valor atual somente será calculado se estiver informando o valor na moeda 1"
				Endif
			Endif
		Endif
	Endif
	
	// Atualiza objetos na tela, para ter acesso ao valor informado pelo usuario.
	If (Type('lAtfAuto') == "U" .Or. ! lAtfAuto) .And. Type("__oGet") == "O"
		__oGet:Refresh()
	EndIf
Endif

//Acrescentado por Fernando Radu Muscalu em 03/06/11
If lRet
	If FindFunction('AF010VLAEC')
		AF010VLAEC()
	Endif
Endif
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010AEXST³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula o valor da taxa de deprecia‡„o em fun‡ao da data     ³±±
±±³          ³ de exaust„o do bem.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AF010AEXST( )
Local dExaust := ctod("")
Local dInidepr := ctod("")
Local nTaxaExaust := 0
Local nx
Local lDtVazia, lRet := .T.

dExaust := &(ReadVar())

lDtVazia := Empty( dExaust )  // Se n„o houver data de exaust„o, retorna.

If ! lDtVazia
	For nx := 1 To Len(aHeader)
		If Trim( aHeader[nx][2] ) == "N3_DINDEPR"  // Inicio Deprecia‡„o
			dIniDepr := aCols[n][nx]
		ElseIf Trim( aHeader[nx][2] ) = "N3_VRDBAL"  // N„o usar ==
			If aCols[n][nx] > 0
				Help(" ",1, "AFA010EXA1" )
				lRet := .F.
			Endif
		End
	Next nx
	
	If lRet
		If dIniDepr >= dExaust
			Help(" ",1,"AFA010EXA2")
			lRet := .F.
		Endif
		
		If lRet
			// Multiplica-se por 12 porque a taxa ‚ anual e este valor
			// ‚ dividido por 12 para se obter a taxa do mes.
			If ! Empty(dExaust)
				nTaxaExaust := 12 * (100 / AtfMeses( dIniDepr , dExaust , 1 ))
				For nx := 1 To Len(aHeader)
					If Trim(aHeader[nx][2]) = "N3_TXDEPR" // Nao usar ==
						aCols[n][nx] := nTaxaExaust
					Endif
				Next nx
			Endif
		EndIf
	EndIf
Endif


Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010ACTA ³ Autor ³ Wagner Xavier         ³ Data ³ 27.07.94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica validade de uma determinada conta contabil.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³afa010Cta( )                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ACTA()
Local lRet   := .T.
Local cAlias := Alias( )
Local lNotBlind := !IsBlind()

If lNotBlind .And. (n <= nOriginal) .and. !lClassifica
	Help(" ",1,"AFA010NAOP")
	lRet := .F.
Endif

If lRet
	IF !Empty( &(ReadVar()) )
		lRet := Ctb105Cta()
		dbSelectArea( cAlias )
	EndIf
End

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010ATXT³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Recupera um texto do arquivo de descri‡”es extendidas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³af010Texto( )                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gen‚rico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ATXT(cChave,cTipo,cSN3Seq,cKeySn2)
Local cTexto    := ""
Local aArea		:= GetArea()

Default cTipo   := SN3->N3_TIPO
Default cSN3Seq := SN3->N3_SEQ
Default cKeySn2 := ""

//Colocada trativa abaixo para preencher a variável cSN3Seq ao utilizar outro índice de busca na rotina ATFA160 - Edicao de Descricao estendida
If Empty(cSN3Seq)
	DbSelectArea("SN3")
	DbSetOrder(1)
	If SN3->(DbSeek( cChave ))
		cSN3Seq := SN3->N3_SEQ
	EndIf
	RestArea(aArea)
EndIf

If IsIncallStack("AFA160VIS")

	While !Eof() .and. SN2->N2_FILIAL+SN2->N2_CBASE+SN2->N2_ITEM+SN2->N2_TIPO==cChave
		cSN3Seq := SN2->N2_SEQ
		DbSkip()
	EndDo	
	
	DbSelectArea("SN2")
	IF DbSeek(cChave)
		nAnterior:=0
		While !Eof() .and. SN2->N2_FILIAL+SN2->N2_CBASE+SN2->N2_ITEM+SN2->N2_TIPO+SN2->N2_SEQ==cChave
			If SN2->N2_SEQ = cSN3Seq
				cTexto += Iif(!Empty(SN2->N2_HISTOR),SN2->N2_HISTOR,"") + Chr(13) + Chr(10)
				nAnterior++
				DbSkip( )
				Loop
			Endif
			DbSkip()
		EndDo
	EndIf
	
Else

	While !Eof() .and. SN2->N2_FILIAL+SN2->N2_CBASE+SN2->N2_ITEM+SN2->N2_TIPO+SN2->N2_SEQ==cKeySn2
		cSN3Seq := SN2->N2_SEQ
		DbSkip()
	EndDo	
	
	DbSelectArea("SN2")
	DbSetOrder(2)
	IF DbSeek(cKeySn2)
		nAnterior:=0
		While !Eof() .and. SN2->N2_FILIAL+SN2->N2_CBASE+SN2->N2_ITEM+SN2->N2_TIPO+SN2->N2_SEQ==cKeySn2
			If SN2->N2_SEQ = cSN3Seq
				cTexto += Iif(!Empty(SN2->N2_HISTOR),SN2->N2_HISTOR,"") + Chr(13) + Chr(10)
				nAnterior++
				DbSkip( )
				Loop
			Endif
			DbSkip()
		EndDo
	EndIf
	
EndIf

Return cTexto

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010AAQUI³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se lei 8.200 e Reavali‡„o ‚ valida.                ³±±
±±³          ³Somente ser„o v lidas, se existir aquisi‡„o ou adiantamento.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010AAQUI()
Local lRet:=.T., nReg:=0,nx,n1
Local cAlias:=Alias( )
Local l01:=.F.
Local ny

cTipoSn3 := &(ReadVar())

If cTipoSn3 $ "02,04,07,08,09"
	dbSelectArea( "SN3" )
	Reg := Sn3->(RecNo( ))
	dbSetOrder( 1 )
	IF !dbSeek( xFilial("SN3") + m->n1_cbase+m->n1_item + "01" ) .AND. !dbSeek( xFilial("SN3") + m->n1_cbase+m->n1_item + "10" )
		For nx:=1 To Len(aCols)
			IF nx != n1
				For ny:=1 To Len(aHeader)
					If Trim(aHeader[ny][2]) == "N3_TIPO"
						Do Case
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verificar se eh a linha de edicao atual e aplicar validacao do que ³
							//³foi digitado atraves variavel do buffer.                           ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							Case nx == n //Verifico se eh a linha atual e aplico a validacao na memoria
								if cTipoSn3 $ "01*10" .and. ! aCols[nx][nUsado+1]
									l01 := .T.
								end
							Case aCols[nx][ny] == "01" .and. ! aCols[nx][nUsado+1]
								l01 := .T.
						EndCase
					End
				Next ny
			End
		Next nx
		IF !l01
			Help( " ", 1, "AF010AQUIS",, If(cTipoSn3$"07,08,09","","")  )
			lRet := .F.
		End
	End
	IF !Empty( N3_DTBAIXA ) .and. lRet
		Help( " ", 1, "AF010BAIXA" )
		lRet:=.F.
	End
	dbGoTo( nReg )
End

If cPaisLoc == "ANG"
	If !(cTipoSn3 $ "01/03/07")
		Help( " ", 1, "AF010ANG" )
		lRet:=.F.
	EndIf
EndIf

If cPaisLoc $ "ARG|BRA|COS"
	If lRet .And. cTipoSn3 $ "11" .and. !INCLUI //.and. !aCols[n][Len(aHeader)+1]
		Help(" ",1,"AF010TP11",,STR0030,1,0)		//"Tipo de ativo valido somente na inclusão de um ativo"
		lRet:= .F.
	EndIf
EndIf
dbSelectArea( cAlias )
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010ACHV ³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se ha' chave duplicada                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ACHV()
Local lRet := lOk := .T.
Local nPosTipo:=0
Local nLinhaTipo:=0
Local nLinha := n // Linha Atual do Acols
Local nX

cTipoSn3 := &(ReadVar())


If Type('aCols') # 'U' .and. Type('aHeader')#'U'
	nPosTipo:=aScan(aHeader,{|x|alltrim(x[2])=="N3_TIPO"})
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Permite mais de uma reavalia‡„o ³
//³ ou mais de um adiantamento.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( cTipoSn3 $ "02,05" ) .or. ( cTipoSn3 == "13" ) .Or. (cTipoSN3 == "10" ) .or. (cTipoSN3 == "11" .and. cPaisLoc $ "ARG|BRA|COS")
	lOk := .F.
Endif

If lOk
	dbSelectArea( "SN3" )
	dbSetOrder( 1 )//N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_SEQ
	
	IF SN3->(dbSeek( xFilial("SN3") + M->N1_CBASE+M->N1_ITEM + cTipoSn3+"0" )) // Verifica se existe tipos ativo
		If nPosTipo>0
			for nX := 1 to Len(aCols)
		    	if lRet .and. nX <> nLinha .and. !aCols[nX][(Len(aHeader))+1]
		    		if AllTrim(aCols[nX, nPosTipo]) == AllTrim(cTipoSn3)
						Help( " ",1,"A010JADIG" )
						lRet := .f.
					endif
				endif		
			next nX
		Else//mantendo compatibilidade caso a validação nao venha do acols.
			Help( " ",1,"A010JADIG" )
			lRet := .f.
		Endif
			
	Endif
EndIf
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ATAXA  ³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche Taxa deprecia‡„o para todas das moedas.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ATAXA(lGrupo)
Static lZeraDepr
Local nTaxa := 0, ny, aAreaSx3, uRet
local nI	:= 0
Local aPosTaxa	:= {}
Local alMoeda	:= {}
Local nX

Local lOk := .T.
Local aEntidade := {}
Local aHelpPor  := {}
Local aHelpSpa  := {}
Local aHelpEng  := {}
Local lRet := .T.
Local nPosSNG := 0
Local lClass := IIF(type("lClassifica")=="U",.F.,lClassifica)

// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)

// *******************************
// Controle da moeda Fiscal/PTG  *
// *******************************
Local cMoedaFisc := AllTrim(GetMV("MV_ATFMOEDA"))
Local cNomeTFSN3 := Subs("N3_TXDEPRn",1,10-len(cMoedaFisc) ) +cMoedaFisc
Local cNomeTFSNG := Subs("NG_TXDEPRn",1,10-len(cMoedaFisc) ) +cMoedaFisc
Local nTxMoedaGF := 0
Local nTxMoedaC  := 0
Local nPos       := 0
Local cNestaCOL  := ""
Local nInc		 := 0
Local lCcdp		 := GetMv("MV_ATFCCDP",.F.,.F.) // Se .T. e utilizar grupo de bens o conteudo do campo N3_CCCUSTO sera replicado para o campo N3_CCDESP
Local lSCdp 	 := GetMv("MV_ATFSCDP",.F.,.F.) // Se .T. e utilizar grupo de bens o conteudo do campo N3_SUBCTA sera replicado para o campo N3_SUBCDEP
Local lCVDP 	 := GetMv("MV_ATFCVDP",.F.,.F.) // Se .T. e utilizar grupo de bens o conteudo do campo N3_CLVL sera replicado para o campo N3_CLVLDEP
DEFAULT lGrupo   := .F.

//ÚÄÄÄÄÄÄ¿
//³HELP'S³
//ÀÄÄÄÄÄÄÙ
// Portugues
Aadd(aHelpPor,"As Entidades Contábeis do Grupo são" )
Aadd(aHelpPor,"diferentes das Entidades Contábeis"  )
Aadd(aHelpPor,"do Bem." 							)
Aadd(aHelpPor,"Alteração não permitida."			)
// Espanhol
Aadd(aHelpSpa,"Los Entes Contables del Grupo son"   )
Aadd(aHelpSpa,"diferentes de los Entes Contables"   )
Aadd(aHelpSpa,"del Bien." 							)
Aadd(aHelpSpa,"Modificación no permitida."			)
// Ingles
Aadd(aHelpEng,"The Group Accounting Entities are" 	)
Aadd(aHelpEng,"different from the Asset Accounting" )
Aadd(aHelpEng,"Entities." 							)
Aadd(aHelpEng,"Edition not allowed." 				)

PutHelp("PAF010GRP",aHelpPor,aHelpEng,aHelpSpa,.T.)

// *******************************
// Controle de multiplas moedas  *
// *******************************
aAdd( alMoeda , nil )
For nX:= 2 to __nQuantas
	aAdd( alMoeda , Empty(GETMV("MV_MOEDA" + ALLTRIM(Str(nX)))) )
Next

//Validação para verificar se o grupo contabil é igual da tabela SN3 quando for alteração
//Não se aplica quando for Classificação de Compras
If lGrupo .And. !Empty(M->N1_GRUPO) .And. ALTERA .And. FunName() != "ATFA240"
	// Cria array com os nomes dos campos do SNG (Cadastro de grupos)
	SX3->(MsSeek("SNG"))
	SX3->(DbEval( { || Aadd(aEntidade, SX3->X3_CAMPO ) }, , { || SX3->X3_ARQUIVO == "SNG" } ) )
	dbSelectArea("SN3")
	dbSeek(xFilial("SN3") + M->(N1_CBASE+N1_ITEM))
	dbSelectArea("SNG")
	dbSeek(xFilial("SNG") + M->N1_GRUPO)
	For nY := 1 To Len(aEntidade)
		If SN3->(FieldPos("N3_" + Subs(aEntidade[nY], 4))) <> 0 .And. aEntidade[nY] != "NG_FILIAL"
			lRet:= .T.
			If ExistBlock("ATLIBGRP")
				lRet:= ExecBlock("ATLIBGRP",.F.,.F.,{FunName()})
			EndIf
			If SN3->&("N3_" + Subs(aEntidade[nY], 4)) != &("SNG->NG_" + Subs(aEntidade[nY], 4)) .And. lRet
				Help(" ",1,"AF010GRP")
				Return .F.
			EndIf
		Endif
	Next
EndIf

If lGrupo .And. (Empty(M->N1_GRUPO) .Or. !(INCLUI .or. lClass))
	lOk := .F.
Endif

If lOk
	If lGrupo
		SNG->(DbSeek(xFilial("SNG") + M->N1_GRUPO))
	Endif
	If lZeraDepr == Nil
		lZeraDepr := GetNewPar("MV_ZRADEPR",.F.)
	Endif
	
	// Cria array com os nomes dos campos do SNG (Cadastro de grupos)
	IF Len(aEntidade) == 0
		SX3->(MsSeek("SNG"))
		SX3->(DbEval( { || Aadd(aEntidade, SX3->X3_CAMPO ) }, , { || SX3->X3_ARQUIVO == "SNG" } ) )
	ENDIF
	
	For ny:=1 To Len(aHeader)
		If lGrupo .And. "AF010GRUPO" $ Upper(aHeader[ny][11])
			If aAreaSx3 = Nil
				aAreaSx3 := SX3->(GetArea())
				SX3->(DbSetOrder(2))
			Endif
			SX3->(DbSeek(aHeader[ny][2]))
			uRet := CriaVar(aHeader[ny][2])
			If uRet <> Nil
				aCols[n][ny] := uRet
			Endif
		ElseIf Trim(aHeader[nY][2]) != "N3_FILIAL" .AND. aHeader[nY][8] == "C" .AND.; // SOMENTE CAMPOS CARACTER
			(nPosSNG := aScan(aEntidade,{|cEntidade| ALLTRIM(SUBSTR(cEntidade,4,10)) == ALLTRIM(SUBSTR(aHeader[nY][2],4,10))})) > 0
			If lGrupo .and. !EMPTY(&("SNG->"+ALLTRIM(aEntidade[nPosSNG])))
				aCols[n][ny] := &("SNG->"+aEntidade[nPosSNG])
			Endif
		EndIf
	Next ny
	
	// *******************************
	// Controle de multiplas moedas  *
	// *******************************
	aPosTaxa := If(lMultMoed,AtfMultPos(aHeader,"N3_TXDEPR"),;
		{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TXDEPR1" } ),;
		Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TXDEPR2" } ),;
		Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TXDEPR3" } ),;
		Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TXDEPR4" } ),;
		Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TXDEPR5" } ) })
	If !lGrupo
		aCols[n][aPosTaxa[1]] := &(ReadVar())
	Else
		aCols[n][aPosTaxa[1]] := SNG->NG_TXDEPR1
	Endif
	
	If lZeraDepr .and. !lGrupo
		nTaxa := &(ReadVar())
	EndIf
	
	// *******************************
	// Controle de multiplas moedas  *
	// *******************************
	For nX := 2 to __nQuantas
		If aPosTaxa[nX] <= 0
			Loop
		EndIf
		If alMoeda[nX]	/// Se não tem a moeda informada no parâmetro (Moeda em branco)
			If nX > 9
				If SNG->(FieldGet(FieldPos("NG_TXDEP" + Alltrim(Str(nX)) ))) > 0
					aCols[n][aPosTaxa[nX]] := 0
				Endif
			Else
				If SNG->(FieldGet(FieldPos("NG_TXDEPR" + Alltrim(Str(nX)) ))) > 0
					aCols[n][aPosTaxa[nX]] := 0
				Endif
			Endif
		Elseif !lGrupo
			aCols[n][aPosTaxa[nX]] :=&(ReadVar())
		Else
			If nX > 9
				If SNG->(FieldGet(FieldPos("NG_TXDEP" + Alltrim(Str(nX)) ))) > 0
					aCols[n][aPosTaxa[nX]] := SNG->(FieldGet(FieldPos("NG_TXDEP" + Alltrim(Str(nX)) )))
				Endif
			Else
				If SNG->(FieldGet(FieldPos("NG_TXDEPR" + Alltrim(Str(nX)) ))) > 0
					aCols[n][aPosTaxa[nX]] := SNG->(FieldGet(FieldPos("NG_TXDEPR" + Alltrim(Str(nX)) )))
				Endif
			EndIf
		EndIf
	Next
	
	If aAreaSx3 <> Nil
		SX3->(RestArea(aAreaSx3))
	Endif
	
	If lZeraDepr .and. !lGrupo .And. aCols[n][01] $ "02#05"
		// Assume a ultima taxa para todos os itens
		For nInc := 1 To Len( aCols )
			aEval( aPosTaxa, { |x| aCols[nInc][x] := nTaxa } )
		Next
	Endif
	
	// ************************************
	//*  Regra na moeda Fiscal /PORTUGAL  *
	//*  eh usado como gatilho no valor   *
	//*  inicial na taxa da moeda Fiscal  *
	//   Adilson Soeiro em 18/02/2010     *
	// ************************************
	If cPAISLOC == "PTG" .And. !Empty(cMoedaFisc)
		If M->N1_ART32 == "S"
			Af010Art32()
		Else
			cNestaCOL := ReadVar()
			If 'N3_TXDEPR1' $ cNestaCOL				// Moeda 1/Contabil
				nTxMoedaGF := &("SNG->"+cNomeTFSNG)	// Taxa do Grupo Fiscal
				nTxMoedaC  := &(ReadVar())			// Moeda 1/Contabil
				nPos := Ascan(aHeader, {|e| Alltrim(e[2]) == cNomeTFSN3 })	// Busca a posicao da Moeda Fiscal
				if nPos > 0
					If nTxMoedaC > nTxMoedaGF
						aCols[n][nPos] := nTxMoedaGF
					Else
						aCols[n][nPos] := &(ReadVar())
					Endif
				Endif
			Endif
		EndIf
	Endif
	  
	If lGrupo
		If SN1->(FieldPos("N1_DETPATR")) > 0 .And. SNG->(FieldPos("NG_DETPATR")) > 0
			M->N1_DETPATR := SNG->NG_DETPATR
		EndIf
	
		If SN1->(FieldPos("N1_UTIPATR")) > 0 .And. SNG->(FieldPos("NG_UTIPATR")) > 0
			M->N1_UTIPATR := SNG->NG_UTIPATR
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gatilho do campo N1_PRZDEPR³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "PTG" .And. lGrupo .And. SN1->(FieldPos("N1_PRZDEPR")) > 0 .And. SNG->(FieldPos("NG_PRZDEPR")) > 0
			M->N1_PRZDEPR := SNG->NG_PRZDEPR
		EndIf
	
		If lCcdp
			nPos  := Ascan(aHeader,{|e| Alltrim(e[2]) == "N3_CCDESP" })
			If nPos > 0
				aCols[1][nPos] := SNG->NG_CCUSTO
			Endif
		Endif
	
		If lSCdp
			nPos  := Ascan(aHeader,{|e| Alltrim(e[2]) == "N3_SUBCDEP" })
			If nPos > 0
				aCols[1][nPos] := SNG->NG_SUBCTA
			Endif
		Endif
	
		If lCVDP
			nPos  := Ascan(aHeader,{|e| Alltrim(e[2]) == "N3_CLVLDEP" })
			If nPos > 0
				aCols[1][nPos] := SNG->NG_CLVL
			Endif
		Endif
	
		If SN3->(FieldPos("N3_VMXDEPR")) > 0 .And. SNG->(FieldPos("NG_VMXDEPR")) > 0
			nPos  := Ascan(aHeader,{|e| Alltrim(e[2]) == "N3_VMXDEPR" })
			If nPos > 0
				aCols[1][nPos] := SNG->NG_VMXDEPR
			Endif
		Endif
	Endif
	
	If (Type('lAtfAuto') == "U" .Or. ! lAtfAuto) .And. Type("__oGet") == "O"
		__oGet:Refresh()
	EndIf
		
EndIf

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ACONV  ³ Autor ³ TOTVS SA              ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte Valor de aquisi‡„o moeda 1 para moedas 2,3,4 e 5.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ACONV(nValor, cCampo)
//Local nValor:=&(ReadVar())
//Local cCampo:=  ReadVar()
Local cMoedaAtf := GetMV("MV_ATFMOEDA")
// Data de conversao das moedas para reavaliacao sera a data base.
Local dDtConv := If( aCols[n][Ascan(aHeader, {|e| Alltrim(e[2]) = "N3_TIPO"})]="02", dDataBase, M->N1_AQUISIC)
Local nPosVOrigAtf := Ascan(aHeader	, {|e| Alltrim(e[2]) = "N3_VORIG"+cMoedaAtf} )

// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)
Local aPosVOrigX:= If(lMultMoed,AtfMultPos(aHeader,"N3_VORIG"),;
	{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG1" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG2" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG3" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG4" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG5" } ) })
Local nX
Local lRet := .T.
Local cMoedaErr :=""
Local nValorconv:= 0
Local lAutomato := IsBlind()

Default nValor := &(ReadVar())
Default cCampo := ReadVar()

// Nao converte as linhas de reavaliacao, pois ela ja foi convertida pela rotina Af010Valor
If !lAutomato .And. (! aCols[n][Ascan(aHeader, {|e| Alltrim(e[2]) = "N3_TIPO"})]$"02/05" .Or. !GetNewPar("MV_ZRADEPR",.F.))
	
	// *******************************
	// Controle de multiplas moedas  *
	// *******************************
	//Converte apenas com base na moeda 1, pois o valor do ativo na outra moeda não necessita ter base na cotação do dia.
	If "N3_VORIG1" $ cCampo
		For nX := 2 to __nQuantas	// Checa se os valores convertidos vão ultrapassar o tamanho de casas Inteiras
			If aPosVOrigX[nX] > 0
				nValorConv:= nValor / RecMoeda(dDtConv,nX)
				If Len(AllTrim(Str(int(nValorConv)))) > TamSX3(aHeader[aPosVOrigX[nX]][2])[1]-(TamSX3(aHeader[aPosVOrigX[nX]][2])[2]+1)
					cMoedaErr += aHeader[aPosVOrigX[nX]][1] + " ,"
					lRet := .F.
				Endif
			EndIf
		Next
		If !lRet
			Help( " ", 1, "AF010ESTVAL",, STR0086+cMoedaErr, 1, 0 ) // "A conversão do valor Original na Moeda 1 para as seguintes moedas, ultrapassara o tamanho maximo permitido: "
		Else
			For nX := 2 to __nQuantas
				If aPosVOrigX[nX] > 0
					aCols[n][aPosVOrigX[nX]] := nValor / RecMoeda(dDtConv,nX)
					&("M->N3_VORIG"+AllTrim(Str(nX))) := aCols[n][aPosVOrigX[nX]]
				
					If SN1->(FieldPos("N1_MOEDAQU")) > 0 .And. SN1->(FieldPos("N1_TXMOEDA")) > 0
						If Type("M->N1_MOEDAQU") == "N" .And. Type("M->N1_TXMOEDA") == "N"
							If nX == M->N1_MOEDAQU
								aCols[n][aPosVOrigX[nX]] := nValor / If(Empty(M->N1_TXMOEDA),RecMoeda(dDtConv,nX),M->N1_TXMOEDA)
								&("M->N3_VORIG"+AllTrim(Str(nX))) := aCols[n][aPosVOrigX[nX]]
							Endif
						Endif
					Endif
				EndIf
			Next
		EndIf
	EndIf
	
	If nPosVOrigAtf > 0 .And. ExistBlock("A30EMBRA")
		aCols[n][nPosVOrigAtf] := Iif(ExistBlock("A30EMBRA"),nValor/ExecBlock("A30EMBRA",.F.,.F.),nValor / RecMoeda(dDtConv,Val(cMoedaAtf)))
		&("M->N3_VORIG"+AllTrim(Str(Val(cMoedaAtf)))) := aCols[n][nPosVOrigAtf]
	Endif
Endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ATIPO  ³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consiste tipo do bem                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ATIPO( cTipo, nLinha, lLinOk )
Local lRet:= .T.
Local l01 := .F.
Local nx, ny,nw
Local nPosVOrig
Local nAscan
// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas 	:= If(lMultMoed,AtfMoedas(),5)
Local aTipos 		:= {}
// ***********************************************************
// Tipos de ativo que podem possuir multiplas cópias ativas  *
// ***********************************************************
Local aTiposMulti 	:= {"02","05","10","11","16","17"}
Local aTiposBase   	:= {"01","03","10","13","16","17"}
Local aTiposTrans	:= {"01","10","16","17"}
Local aTipoUnico	:= {}
Local nPosTipo		:= aScan(aHeader,{|x| Alltrim(x[2]) == "N3_TIPO"})
Local nPosTpDepr	:= aScan(aHeader,{|x| Alltrim(x[2]) == "N3_TPDEPR"})
Local nPosVMxDepr	:= aScan(aHeader,{|x| Alltrim(x[2]) == "N3_VMXDEPR"})
Local nPosVlSalv1	:= aScan(aHeader,{|x| Alltrim(x[2]) == "N3_VLSALV1"})
Local nPosViUtil	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PERDEPR"} )
Local nPosPrdMes	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODMES"} )
Local nPosPrdAno	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODANO"} )
Local nPosDtBaixa	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_DTBAIXA"} )
//AVP
Local cIdProcAvp := ''
Local aTipoADT   := {}

//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)
Local lNotBlind := !IsBlind()


DEFAULT cTipo := &(ReadVar())
DEFAULT nLinha := n
DEFAULT lLinOk := .F.

//AVP
//Verifica de o AVP esta implantado na base
lAvpAtf := If(FindFunction("AFAvpAtf"),AFAvpAtf(),.f.)

IF cPaisLoc == "COL"
	// Tipos de ativo liberados para uso na localização
	aTipos := {"01","02","03","05","07","10","12","50","51","52","53","54"}
ENDIF

If cPaisLoc == "COS"
	aTipos := {"01","02","03","04","05","06","07","10"}
EndIf


//Expressão removida da validação direta do campo para contemplar os novos tipos incluido no SX5->TABELA G1
//PERTENCE("01\02\03\04\05\06\07")
IF Len(aTipos) == 0
	SX5->(DbSetOrder(1))
	SX5->(DbSeek(xFilial("SX5")+"G1"))
	WHILE SX5->(!EOF()) .AND. SX5->X5_TABELA == "G1"
		AADD(aTipos,ALLTRIM(SX5->X5_CHAVE))
		SX5->(DbSkip())
	END
ENDIF

IF M->N1_PATRIM == "T" .AND. aScan(aTiposTrans,{|cTipos| cTipos == cTipo}) == 0 .And. !aCols[nLinha][Len(aHeader)+1]
	Help( " ", 1, "AF010NOTIPO",, STR0002 + STR0059, 1, 0 ) // "Não é permitido usar o tipo nesta operação!"
	lRet := .F.
EndIf

IF lRet .AND. aScan(aTipos,{|cTipos| cTipos == cTipo}) == 0 .And. !aCols[nLinha][Len(aHeader)+1]
	Help( " ", 1, "AF010NOTIPO",, STR0002, 1, 0 ) // "Não é permitido usar o tipo nesta operação!"
	lRet := .F.
ENDIF

If lNotBlind .And. !lLinOk .And. len(aCols) <= nOriginal .And. !aCols[nLinha][Len(aHeader)+1] // permite altera‡„o somente em linhas novas
	Help( " ", 1, "AF010NOALTERA",, STR0003, 1, 0 ) // "A linha não pode ser alterada!"
	lRet := .F.
Endif

//AVP
If lRet .And. !lLinOk .and. lAvpAtf .and. ( len(aCols) > nOriginal .or. !lCopia) .and. cTipo == "14" .And. !aCols[nLinha][Len(aHeader)+1]
	Help( " ", 1, "AF010NOT14",, STR0052, 1, 0 )	//"Não é permitida a inclusão manual de Tipo 14. Utilize o processo de AVP padrão."
	lRet := .F.
EndIf

//MRG
If lRet .And. !lLinOk .and. lAvpAtf .and. ( len(aCols) > nOriginal .or. !lCopia) .and. cTipo == "15" .And. !aCols[nLinha][Len(aHeader)+1]
	Help( " ", 1, "AF010NOT15",, STR0061, 1, 0 )	//"Não é permitida a inclusão manual de Tipo 15. Utilize o processo de Margem Gerencial padrão."
	lRet := .F.
EndIf

// *********************************************************************
// Valida os tipos de ativo que podem possuir multiplas cópias ativas  *
// *********************************************************************
If lRet .and.  !aCols[nLinha][Len(aHeader)+1]
	For nx:=1 To Len(aCols)
		IF nx != nLinha .And. !aCols[nX][Len(aHeader)+1]
			If aCols[nx][nPosTipo] == cTipo .And. (aScan(aTiposMulti,{|x| aCols[nx][nPosTipo] == x}) == 0)
				l01 := .T.
			Endif
		Endif
	Next nx
	
	IF l01
		If cTipo $ "01*10"
			Help( " ", 1, "AF010TIPO",, STR0004, 1, 0 ) //"É permitido a inclusão de apenas 1 aquisição por ativo!"
		Else
			Help( " ", 1, "A010JADIG",, STR0005, 1, 0 ) //"O tipo já foi informado!"
		Endif
		lRet := .F.
	End
Endif

If lRet
	For nx:=1 To Len(aCols)
		If aScan(aTipoUnico,{|x| aCols[nx][nPosTipo] == x}) > 0 .And. Len(aCols) > 1 .And. !aCols[nX][Len(aHeader)+1]
			lRet := .F.
			Help( " ", 1, "A010UNIC",, STR0038, 1, 0 )//"Caso o bem possua esse tipo, ele deve ser o único no cadastro"
			Exit
		Endif
	Next nx
EndIf

// ***************************************************************************************************
// Valida os tipos de bens base, ou seja bens que podem ser cadastrados independentes de outros tipos*
// ***************************************************************************************************
If lRet .AND. aScan(aTiposBase,{|x| cTipo == x}) == 0 .and. !Empty (cTipo)
	l01 := .F.
	For nx:=1 To Len(aCols)
		IF nx != nLinha .And. !aCols[nX][Len(aHeader)+1]
			If aScan(aTiposBase,{|x| aCols[nx][nPosTipo] == x}) != 0
				l01 := .T.
			Endif
		Endif
	Next nx
	IF !l01
		Help( " ",1,"AF010TIPO" )
		lRet := .F.
	EndIf
Endif

If lRet
	// Na reavaliacao ou depreciacao acelerada, copia os itens
	If cTipo $ "02,05,07,08,11" .And. Len(aCols) > 1 .And. !IsInCallStack("ATFA175") .And. !aCols[nLinha][Len(aHeader)+1]
		For ny:=1 To Len(aHeader)
			If cTipo $ "11" .And. Trim(aHeader[ny][2]) = "N3_TPDEPR"
				nAscan := Ascan(aCols,{|e| e[1] == "01"})
				If nAscan > 0 .and. nPosTpDepr > 0
					aCols[nLinha][nPosTpDepr] := aCols[nAscan][nPosTpDepr]
				Endif
				
			ElseIf Trim(aHeader[ny][2]) != "N3_TIPO" .And.;
				Trim(aHeader[ny][2]) != "N3_HISTOR" .and. Empty(aCols[n][ny])
				If !Empty(aCols[nLinha][ny]) .And. ValType(aCols[nLinha][ny]) != "N"
					aCols[nLinha][nY] := aCols[nLinha-1][ny]
				Else
					// Atribui ao valor original, o saldo remanescente para calculo da depreciacao acelerada
					If cTipo $ "07,08" .And. Trim(aHeader[ny][2]) = "N3_VORIG1"
						
						// *******************************
						// Controle de multiplas moedas  *
						// *******************************
						For nX := 1 To __nQuantas
							nPosVOrig	:= Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG"+AllTrim(Str(nX)) } )
							// Valor original do item de depreciacao acelerada sera o valor original do item 01
							nAscan := Ascan(aCols,{|e| e[1] == "01"})
							If nAscan > 0
								aCols[nLinha][nPosVOrig] := aCols[nAscan][nPosVOrig]
							Endif
						Next nX
					Endif
				End
			End
		Next ny
	Endif
EndIf

IF cPaisLoc == "COL"
	If lRet .And. nPosTipo > 0 .And. cTipo $ "50/51/52/53/54"
		For nX := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1] .And. nX != nLinha .And. aCols[nX][nPosTipo] $ "50/51/52/53/54"
				HELP("",1,"A010JADIG")
				lRet := .F.
				Exit
			EndIf
		Next nx
	EndIf
ENDIF

If lRet .And. cTipo $ "10/12/16/17" .And. !(nPosTpDepr>0 .And. nPosVMxDepr>0 .And. nPosVlSalv1>0 .And. nPosViUtil>0 .And. nPosPrdMes>0 .And. nPosPrdAno>0) .And. !aCols[nLinha][Len(aHeader)+1]
	Help( " ", 1, "AF010NOC10",, STR0026, 1, 0 ) //  "Campos para controle de tipos depreciação não encontrados, por favor execute a ultima versão do atualizador"
	lRet := .F.
EndIf

// Realiza a validação do tipo de ativo 03 ativo
If lRet .and. lLinOk
	aAdd(aTipoADT,{"03","03/13/15" })
	aAdd(aTipoADT,{"13","03/13/15" })
	For nY := 1 to Len(aTipoADT)
		cTpAux := aTipoADT[nY][1] 
		
		l03 := .F. 
		
		For nX := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1] .And. ( aCols[nX][nPosTipo] == cTpAux )
				l03 := .T. 
				Exit 
			EndIf
		Next nx
		
		If l03 
			For nX := 1 to Len(aCols)
				cTpAux := IIF( nX == nLinha , cTipo , aCols[nX][nPosTipo] ) 
				If !aCols[nX][Len(aHeader)+1 ] .And. !( cTpAux $ aTipoADT[nY][2] )
					Help( " ", 1, "AF010TPADT",, STR0079+ " " +aTipoADT[nY][2]+" " + STR0080+ " "  + aTipoADT[nY][1] , 1, 0 ) //apenas os tipos -- " podem ser cadastrados em conjunto com o tipo de ativo "
					lRet := .F.
					Exit
				EndIf
			Next nx
		EndIf
		
		If !lRet
			Exit
		EndIf 		
	Next nY
EndIf

if lRet .and. M->N1_PATRIM = 'E' .and. !cTipo $ "03/13/10" 
	Help( " ", 1, "AF010NOTIPO",, STR0081, 1, 0 ) //""Só permitidos os tipos 03 ou 13 quando o Bem for classificado como Custo de Emprestimo"
	lRet := .F.
endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010AGRV³ Autor ³ TOTVS SA              ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava todas informa‡”es nos arquivos SN1 e SN3             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010AGRV(cAlias,cAlias1,lProva,lCriaAuto,lUltReg,cCodAnt,lClassifica,cNovo, lMostra,cIdMov,aPadPCO,aRateio,aRecBaixa)
Static lZeraDepr
Local nx, nMaxArray, bCampo, nCntItem := 1, aAnterior := {}, nCntDel := 0
Local cContab,dAquisic
Local lGravaSn4:= .F.
Local cTipoImob:=""
Local cTipoCorr:=""
Local	nAcolsAtu := 0
Local	nAux := 1
Local cSeq := ""
Local cSeqReav := "  "
Local nMaior   := 0
Local lDeleta  := .T.
Local lAt010Grv:= IIf(ExistBlock("At010Grv"),.T.,.F.)
Local aOldCols := aClone(aCols)
Local nOldn    := n
Local ny
Local i
Local cChaveD1	:= ""
Local lGravaD1	:= .F.
Local lRet 		:= .T.
Local aRecAtf   := {}
Local lDigReav := .F.
Local nPosN3Tipo := Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TIPO" } )
Local nPosDInDepr := Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_DINDEPR" } )
Local nPosTpSaldo := Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TPSALDO" } )
Local nRECSN3Exc := -1 // Recno da linha do SN3 se estiver excluída , para excluir registros no MSdocument.
Local cTpSaldo	:= ""
Local lSN3Saldo := SN3->(FieldPos("N3_TPSALDO")) > 0
Local cOcorr 	:= ""
Local aDadosComp :={}
Local aValores   := {}
Local lUsaMnT 	 := SuperGetMv("MV_NGINTER",.F.,"N")=="S" 
Local lMATA240	:= FwIsInCallStack("MATA241") .Or. FwIsInCallStack("MATA240")
Local cTipoReav	:= "02/03/05/10/11/14" 
Local lVldLnc   := .F.
// *******************************
// Controle de multiplas moedas  *
// *******************************
Local aValorMoed
Local aPosVOrig
Local aPosDeprAc
Local nOpcao	:= 1
Local nPosnAt	:= 0
//APONTAMENTO DE PRODUCAO
Local lAtfctap	:= IIF(GetNewPar("MV_ATFCTAP","0")=="0",.F.,.T.)
Local cPadAnt	:= ""
Local lPadAnt
//Acrescentado por Fernando Radu Muscalu em 07/06/11
Local aValDepr	:= {}//AtfMultMoe(,,{|x| {|x| SN3->&( If( x > 9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)) )})

//AVP
Local nPosN3Vlr := Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG1" } )

// Verificação da classificação de Ativo se sofre depreciação
Local lAtClDepr := .F.

//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)
Local cChapa  := ""
Local nOrdSn1 := SN1->(IndexOrd())
Local cSavSeq := ""

lCprova := Iif(lCprova==NIl,.F.,lCprova)
DEFAULT lMostra:=IIF(mv_par01==1,.T.,.F.)
DEFAULT cNovo := "S"
DEFAULT cIdMov := ""
DEFAULT aPadPCO := {}
Default aRateio:={}
Default aRecBaixa	:={}

cMoedaAtf := GetMV("MV_ATFMOEDA")
bCampo := {|nCPO| Field(nCPO) }
lProva   := IIf(lProva   ==NIL,.T.,lProva)
lCriaAuto:= IIf(lCriaAuto==NIL,.F.,lCriaAuto)
lUltReg  := IIf(lUltReg  ==NIL,.T.,lUltReg)
lClassifica := IIf(lClassifica == Nil, .F., lClassifica)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o n£mero do Lote do m¢dulo Ativo Fixo               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLoteAtf := LoteCont("ATF")

//AVP2
//Verifica implementacao do AVP e AVP parcela
If lAvpAtf2 == NIL
	lAvpAtf2 := If(FindFunction("AFAvpAtf2"),AFAvpAtf2(),.F.)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o n£mero de itens de Ativo Imobilizado                           ³
//³ Dever  conter 1 item (SN1) e no m¡nimo mais 1 item (SN3)                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMaxArray := Len(aCols)
For ny := 1 to Len(aHeader)
	If Empty(aCols[nMaxArray][ny])
		If Trim(aHeader[ny][2]) == "N3_TIPO"
			nMaxArray--
			Exit
		End
	End
Next ny
IF nMaxArray < 1
	lRet := .F.
End

If lRet
	cCodigo := M->N1_CBASE+M->N1_ITEM
	cChapa 	:= M->N1_CHAPA
	
	IF Inclui
		
		SN1->(dbSetOrder(1))
		If Empty(cCodAnt)
			If SN1->( dbSeek(xFilial("SN1")+M->N1_CBASE+M->N1_ITEM))
				HELP( " ",1,"JAGRAVADO" )
				lRet := .F.
			Endif
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ BOPS 00000120962 - CENTRALIZACAO DA VALIDACAO DA CHAPA E P.E.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCopia .And. mv_par02 == 2 .And. lRet
			lRet := AF010CHAPA(M->N1_CHAPA,mv_par02 == 1)
		End
		
	Endif
	
	IF altera .And. lRet
		dbSelectArea("SN1")
		If nOrdSn1 == 2
			dbSeek(xFilial("SN1")+cChapa)
		Else
			dbSeek(xFilial("SN1")+cCodigo)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso seja altera‡„o, guarda valores anteriores               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea ( "SN3" )
		cContab  := SN3->N3_CCONTAB
		dAquisic := SN1->N1_AQUISIC
	End
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifico o tamanho do Acols sem as linhas deletadas p/ que so³
		//³gere lacto padrao qdo realmente existirem linhas novas.       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nAcolsAtu := 0
		nAux := 1
		While nAux <= Len(aCols)
			If !aCols[nAux][Len(aCols[nAux])] .or. lCopia
				nAcolsAtu++
			EndIf
			nAux++
		EndDo
	EndIf
EndIf

If lRet
	
	If FindFunction("AF010ADELR")
		If !Empty(aRateio)
			AF010ADELR(aRateio,nMaxArray)
		EndIf
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicio da Prote‡„o Via TTS                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Cadastro do CIAP                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( ALTERA ) .And. !lClassifica
		dbSelectArea("SF9")
		dbSetOrder(1)
		If ( Empty(M->N1_CODCIAP) .And. !Empty(SN1->N1_CODCIAP) )
			If ( dbSeek(xFilial("SF9")+SN1->N1_CODCIAP) )
				RecLock("SF9")
				SF9->F9_ICMIMOB -= SN1->N1_ICMSAPR
				RecLock("SN1")
				SN1->N1_CODCIAP := ""
				SN1->N1_ICMSAPR := 0
			EndIf
		ElseIf (!Empty(M->N1_CODCIAP) .And. Empty(SN1->N1_CODCIAP) )
			dbSelectArea("SF9")
			dbSetOrder(1)
			If ( dbSeek(xFilial("SF9")+M->N1_CODCIAP) )
				If ( SF9->F9_ICMIMOB+M->N1_ICMSAPR <= SF9->F9_VALICMS )
					RecLock("SF9")
					SF9->F9_ICMIMOB += M->N1_ICMSAPR
				Else
					RecLock("SN1")
					SN1->N1_CODCIAP := ""
					SN1->N1_ICMSAPR := 0
				Endif
			EndIf
		Else
			M->N1_ICMSAPR := SN1->N1_ICMSAPR
		EndIf
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento da gravacao do SF9 na Integridade Referencial            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF9->(FkCommit())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava arquivo SN1 (Ativos Imobilizados)             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAlias)
	If !Empty(cCodAnt)	// Classificacao
		dbSelectArea("SN1")
		SN1->(dbSetOrder(1))
		If dbSeek(xFilial("SN1")+cCodAnt)
			//////////////////////////////////////////////////////////////////////////////////////////////////
			/// TRATAMENTO PARA A CHAVE DE RELACIONAMENTO COM A NOTA DE ENTRADA QUANDO TIVER O CODIGO ALTERADO
			//////////////////////////////////////////////////////////////////////////////////////////////////
			If lClassifica .and. cCodAnt <> cCodigo /// SE FOR CLASSIFICACAO E TEVE O CODIGO BASE OU ITEM ALTERADOS
				If !Empty(M->N1_NFISCAL) .and. !Empty(M->N1_FORNEC)
					dbSelectArea("SD1")
					dbSetOrder(1)
					cChaveD1 := M->(N1_NFISCAL+N1_NSERIE+N1_FORNEC+N1_LOJA)
					If dBSeek(xFilial("SD1")+cChaveD1,.F.)
						While !Eof() .and. SD1->D1_FILIAL == xFilial("SD1") .and. cChaveD1 == SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)
							If ALLTRIM(SD1->D1_CBASEAF) == ALLTRIM(SN1->N1_CBASE+SN1->N1_ITEM)   /// SE LOCALIZAR O CODIGO GRAVADO ANTERIORMENTE NA NOTA
								lGravaD1 := .T.					  /// REGRAVA O ITEM DA NOTA COM O NOVO CODIGO
								Exit
							EndIf
							SD1->(dbSkip())
						EndDo
						If lGravaD1
							RecLock("SD1",.F.)
							SD1->D1_CBASEAF := ALLTRIM(M->N1_CBASE+M->N1_ITEM)
							SD1->(MsUnlock())
						EndIf
					EndIf
				EndIf
			EndIf
			dbSelectArea("SN1")
			RecLock(cAlias,.F.)
		Else
			RecLock(cAlias,.T.)
		EndIf
		cCodigo := cCodAnt
	Else
		RecLock(cAlias,IIF(inclui,.T.,.F.))
	EndIf
	
	For i := 1 TO FCount()
		If "FILIAL"$Field(i)
			FieldPut(i,xFilial(cAlias))
		Else
			FieldPut(i,M->&(EVAL(bCampo,i)))
		EndIf
	Next i
		If lClassifica
			SN1->N1_DTCLASS := dDataBase // Data de classificacao do Bem.
		Endif
	If !lMATA240
		If cNovo == 'S' .And. !lClassifica //Se não for classificação de bens não deve pegar variável de memória e sim colocar o bem em uso
			SN1->N1_STATUS  := M->N1_STATUS
		ElseIf lClassifica .Or. (!lCriaAuto .And. !Empty(cNovo))
			SN1->N1_STATUS  := "1"       // Colocação do bem em Uso.
		Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bloqueia ou desbloqueia o bem de acordo com o local informado.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(SN1->N1_LOCAL) .And. SN1->N1_STATUS != "0"
		dbSelectArea("SNL")
		SNL->(dbSetOrder(1))
		If SNL->(dbSeek( xFilial("SNL") + SN1->N1_LOCAL))
			If SNL->NL_BLOQ == "1"
				SN1->N1_STATUS := "3"
			ElseIf SNL->NL_BLOQ == "2"
				SN1->N1_STATUS := "1"
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento da gravacao do SN1 na Integridade Referencial            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SN1->(FkCommit())
	
	If !Empty(M->N1_GRUPO)
		AtfGrvCfg(M->N1_GRUPO, M->N1_CBASE)
	Endif
	
	//grava em array os recnos utilizados para integracao com PCO
	Pco_aRecno(aRecAtf, "SN1", 2)  //inclusao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Cadastro do CIAP                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( !Empty(SN1->N1_CODCIAP) .And. INCLUI .And. !lClassifica )
		dbSelectArea("SF9")
		dbSetOrder(1)
		If ( dbSeek(xFilial("SF9")+SN1->N1_CODCIAP) )
			If ( SF9->F9_ICMIMOB+SN1->N1_ICMSAPR <= SF9->F9_VALICMS )
				RecLock("SF9")
				SF9->F9_ICMIMOB += SN1->N1_ICMSAPR
			Else
				SN1->N1_CODCIAP := ""
				SN1->N1_ICMSAPR := 0.00
			Endif
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Rateio			                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Inclui
		nOpcao := 3
	Else
		nOpcao := 4
	EndIf
	
	If FindFunction("AF011GRV")
		AF011GRV(nOpcao, aRateio)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava arquivo SN3 (saldos / valores)                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAlias1)
	dbSetOrder(1)
	
	If dbSeek(xFilial(cAlias1)+cCodigo)
		While !Eof() .And. SN3->N3_FILIAL+SN3->N3_CBASE+SN3->N3_ITEM == xFilial(cAlias1)+cCodigo
			IF ( Val(SN3->N3_BAIXA) == 0 )  .and. !lCopia
				AADD(aAnterior,Recno())
			Elseif lCopia
				AADD(aAnterior,Recno())
			Endif
			dbSkip()
		EndDo
	EndIf
	
	For nx := 1 to nMaxArray
	
		#IFDEF TOP
			cQry := " SELECT" 
			cQry += " MAX(N3_SEQ) SEQ"
			cQry += " FROM "+RetSQlName("SN3")+ " N3 "
			cQry += " WHERE N3_FILIAL = '"+xFilial("SN3")+"' AND "
			cQry += " N3_CBASE = '" + SN3->N3_CBASE + "' AND "
			cQry += " N3_ITEM = '" + SN3->N3_ITEM + "' AND " 
			cQry += " D_E_L_E_T_ = ' ' "	
						
			cQry := ChangeQuery(cQry) 
						
			If Select("SN3SEQ") > 0
				SN3SEQ->(DbCloseArea())
			Endif
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry), "SN3SEQ", .T., .F.)	
			cSavSeq := Soma1(SN3SEQ->SEQ)
			SN3SEQ->(DbCloseArea())
		#ENDIF

		If IsInCallStack("ATFA155") .and. nx != nMaxArray .and. aCols[nx,nPosN3Tipo] != "01"
			Loop
		EndIf
		
		dbSelectArea("SN3")
		If Len(aAnterior) >= nx
			If AScan(aRecBaixa,aAnterior[nx]) == 0
				dbGoto(aAnterior[nx])
				dbSelectArea( cAlias1 )
				RecLock(cAlias1,.F.)
			Endif
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nao crio novo registro se a linha estiver deletada, exceto ³
			//³quando for copia.                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF !aCols[nx][Len(aCols[nx])] .Or. lCopia 
				RecLock(cAlias1,.T.)
				SN3->N3_NOVO := cNovo
			Else
				lDeleta := .F.
			EndIf
		EndIf
		
		If aCols[nx][Len(aCols[nx])] .And. lDeleta
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Excluo o valor do bem da conta do SN4.              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SN4")
			dbSetOrder(1)
			If dbSeek(xFilial("SN4")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO+DtoS(IIF(aCols[nx][nPosN3Tipo] $ "02/05", SN3->N3_DINDEPR,SN3->N3_AQUISIC))+IiF(ALLTRIM(SN3->N3_TIPO) == "11","09","05")+SN3->N3_SEQ)
				// Exclui todos os movimentos com o mesmo IDMOV
				If SN4->(FieldPos("N4_IDMOV")) > 0 .And. !Empty(SN4->(IndexKey(9)))
					AF10aExcId(SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_SEQREAV,SN3->N3_SEQ,SN4->N4_IDMOV,@aRecAtf)
				Else
					RecLock("SN4",.F.)
					dbDelete()
					FkCommit()
					msUnlock()
					//grava em array os recnos utilizados para integracao com PCO
					Pco_aRecno(aRecAtf, "SN4", 3)  //exclusao
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Excluo o valor da correcao do bem do SN4.           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If dbSeek(xFilial("SN4")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO+DtoS(IIF(aCols[nx][nPosN3Tipo] $ "02/05", SN3->N3_DINDEPR,SN3->N3_AQUISIC))+"07"+SN3->N3_SEQ)
				RecLock("SN4")
				dbDelete()
				FkCommit()
				msUnlock()
				
				//grava em array os recnos utilizados para integracao com PCO
				Pco_aRecno(aRecAtf, "SN4", 3)  //exclusao
				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Excluo o bem do SN5 se o bem excluido do SN3.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SN5")
			dbSetOrder(1)
			If dbSeek(xFilial("SN5")+SN3->N3_CCONTAB+DtoS(IIF(aCols[nx][nPosN3Tipo] $ "02/05", SN3->N3_DINDEPR,SN3->N3_AQUISIC))+IIF(aCols[nx][nPosN3Tipo] $ "02,05", "3", "1")) .And. ! aCols[nx][nPosN3Tipo] $ "07,08, 09" // Nao atualiza o saldo da conta para os tipos 07, 08 e 09
				// *******************************
				// Controle de multiplas moedas  *
				// *******************************
				If lMultMoed
					aValorMoed := If (lMultMoed,AtfMultMoe("SN3","N3_VORIG"),{0,0,0,0,0})
				EndIf
				ATFSaldo(SN3->N3_CCONTAB,IIF(aCols[nx][nPosN3Tipo] $ "02/05", SN3->N3_DINDEPR,SN3->N3_AQUISIC),;
				IIF(aCols[nx][nPosN3Tipo] $ "02,05", "3", "1"), SN3->N3_VORIG1,SN3->N3_VORIG2,SN3->N3_VORIG3,;
				SN3->N3_VORIG4,SN3->N3_VORIG5 ,"-",,SN3->N3_SUBCCON,,;
				SN3->N3_CLVLCON,SN3->N3_CUSTBEM,"1", aValorMoed,IIF(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
			Endif
			If	(dbSeek(xFilial("SN5")+SN3->N3_CCONTAB+DtoS(IIF(aCols[nx][nPosN3Tipo] $ "02/05", SN3->N3_DINDEPR,SN3->N3_AQUISIC))+"6") .or. dbSeek(xFilial("SN5")+SN3->N3_CCONTAB+DtoS(IIF(aCols[nx][nPosN3Tipo] $ "02/05", SN3->N3_DINDEPR,SN3->N3_AQUISIC))+"O")) .And. ! aCols[nx][nPosN3Tipo] $ "07,08, 09" // Nao atualiza o saldo da conta para os tipos 07, 08 e 09
				// *******************************
				// Controle de multiplas moedas  *
				// *******************************
				If lMultMoed
					aValorMoed := AtfMultMoe(,,{|x| IIF(x==1,SN3->N3_VRCACM1,0) })
				EndIf
				ATFSaldo(SN3->N3_CCONTAB,IIF(aCols[nx][nPosN3Tipo] $ "02/05", SN3->N3_DINDEPR,SN3->N3_AQUISIC),"",SN3->N3_VRCACM1,0,0,0,0,;
				"-",,SN3->N3_SUBCCON,,SN3->N3_CLVLCON,SN3->N3_CUSTBEM,"1", aValorMoed,IIF(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui apontamento de estimativa inicial de produção	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If AliasInDic("FNA")
				dbSelectArea("FNA")
				dbSetOrder(2)		//FNA_FILIAL+FNA_CBASE+FNA_ITEM+FNA_TIPO+FNA_SEQ+FNA_SEQREA+FNA_TPSALD+DTOS(FNA_DATA)
				dbGoTop()
				If FNA->(MsSeek(xFilial("FNA")+SN3->(N3_CBASE+N3_ITEM+N3_TIPO+N3_SEQ+N3_SEQREAV+N3_TPSALDO)))
					While FNA->(!EoF()) .And.;
						FNA->(FNA_FILIAL+FNA_CBASE+FNA_ITEM+FNA_TIPO+FNA_SEQ+FNA_SEQREA+FNA_TPSALD) == SN3->(N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_SEQ+N3_SEQREAV+N3_TPSALDO)
						RecLock("FNA",.F.)
						
						//Salva o LP anterior
						cPadAnt := cPadrao
						lPadAnt := lPadrao
						
						Do Case
							Case FNA->FNA_OCORR == "P0"
								cPadrao := "875"		//Estorno de apontamento de estimativa de produção
							Case FNA->FNA_OCORR == "P1"
								cPadrao := "876"		//Estorno de apontamento de revisão de estimativa de produção
							Case FNA->FNA_OCORR == "P2"
								cPadrao := "877"		//Estorno de apontamento de produção
							Case FNA->FNA_OCORR == "P3"
								cPadrao := "878"		//Estorno de apontamento de encerramento de produção
							Case FNA->FNA_OCORR == "P4"
								cPadrao := "879"		//Estorno de apontamento de complemento de produção
						EndCase
						
						lPadrao := VerPadrao(cPadrao)
						
						If ValType(nHdlPrv) != "N" .Or. nHdlPrv <= 0
							nHdlPrv := HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
						EndIf
						
						If lPadrao
							nTotal += DetProva(nHdlPrv,cPadrao,"ATFA010",cLoteAtf)
						EndIf
						
						//Restaura o LP anterior
						cPadrao := cPadAnt
						lPadrao := lPadAnt
						
						dbDelete()
						MsUnlock()
						FNA->(dbSkip())
					EndDo
				EndIf
			EndIf
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui a linha do SN3 se esta for deletada.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF aCols[nx][Len(aCols[nx])] .And. lDeleta
			RecLock(cAlias1,.F.,.T.)
			
			// Contabilizacao da Exclusao >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera‡„o de lan‡amentos cont beis conforme o tipo do ativo           ³
			//³ 01 - Aquisi‡„o        03 - Adiantamento                             ³
			//³ 02 - Reavalia‡„o      04 - Lei 8200                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cPadrao:=	AF010AQPAD(SN3->N3_TIPO , .T. ) 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe lan‡amento padr„o.                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lPadrao:= (!lZeraDepr .Or. lClassifica) .And. VerPadrao(cPadrao)
			
			IF lPadrao .and. lContabiliza
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Monta lan‡amento cont bil. No Cria Automatico, cria o     ³
				//³ HeadProva e o RodaProva uma unica vez.                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lCprova .and. lHeader
					If lProva   // Em Criar Automatico, e' .T., so na 1a vez
						// Na Inclusao simples e sempre .T.
						nHdlPrv:=HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
					EndIf
				EndIf
				lCprova := .T.
				lHeader := .T.
				If Type("nHdlPrv" )== "N" .And. nHdlPrv > 0
					nTotal += DetProva(nHdlPrv,cPadrao,"ATFA010",cLoteAtf)
				EndIf
			EndIf
			// Contabilizacao da Exclusao <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
			
			(cAlias1)->(dbDelete())
			(cAlias1)->(FkCommit())
			nRECSN3Exc := SN3->(RECNO()) // Recno da linha do SN3 se estiver excluída , para excluir registros no MSdocument.
			nCntDel++
			
			//grava em array os recnos utilizados para integracao com PCO
			Pco_aRecno(aRecAtf, "SN3", 3)  //exclusao
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui a amarracao com os conhecimentos SN3 - LAUDO          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MsDocument( "SN3", nRECSN3Exc, 2, , 3 )
			
		ElseIf !aCols[nx][Len(aCols[nx])] .or.lCopia
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza dados do SN3 (saldos/valores ) se linha Nao delet³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lZeraDepr == Nil
				lZeraDepr := GetNewPar("MV_ZRADEPR",.F.)
			Endif
			cPadrao := ""
			dDtLancto	:= IIF(aCols[nx][nPosN3Tipo] $ "02/05", SN3->N3_DINDEPR,SN3->N3_AQUISIC)
			lDigReav    := IIF(! ("MATA" $ Alltrim(FunName())) .And. aCols[n][nPosN3Tipo] $ "02/05",.T.,.F.)	/// SE O ULTIMO REGISTRO DIGITADO FOR DE REAVALIACAO
			If lDigReav 	/// Se estiver digitando uma reavaliacao
				dDtLancto	:= aCols[n][nPosDInDepr]		/// OBTEM A DATA DA REAVALIACAO DIGITADA
			EndIf
			
			For ny := 1 to Len(aHeader)
				If aHeader[ny][10] # "V"
					cATFVar := Trim(aHeader[ny][2])
					// Se houve alteracao do valor original ou da depreciacao acumulada
					// (Reavaliacao)
					If (cAtfVar == "N3_VORIG1" .Or. cAtfVar == "N3_VRDACM1") .And.aCols[nx][nPosN3Tipo]$"01,02,05,10" .And. lZeraDepr
						If Str(&("SN3->"+cATFVar),19,2) != Str(aCols[nx][ny],19,2)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Gera‡„o de lan‡amentos cont beis conforme o tipo do ativo           ³
							//³ 01 - Aquisicao 																		³
							//³ 02 - Reavalia‡„o      																³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							cPadrao :=	IIf(aCols[nx][nPosN3Tipo] $ "01,10,16,17", "801",;
							IIf(aCols[nx][nPosN3Tipo] $ "02,05","802",""))
							
							
							// *******************************
							// Controle de multiplas moedas  *
							// *******************************
							aPosVOrig	:= IIf(lMultMoed,AtfMultPos(aHeader,"N3_VORIG"),;
							{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG1" } ),;
							Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG2" } ),;
							Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG3" } ),;
							Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG4" } ),;
							Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG5" } ) })
							aPosDeprAc	:= IIf(lMultMoed,AtfMultPos(aHeader,"N3_VRDACM"),;
							{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM1" } ),;
							Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM2" } ),;
							Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM3" } ),;
							Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM4" } ),;
							Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM5" } ) })
							
							// Na alteracao, quando incluida uma nova linha no SN3, contabiliza apenas
							// o valor original
							
							If altera .And. nx > Len(aAnterior)
								VALOR  := aCols[nx][aPosVOrig[1]]	// Contabiliza valor original
								VALOR2 := 0					 			// Contabiliza Valor da depreciacao acumulada
							Else
								VALOR  := 0
								VALOR2 := SN3->N3_VRDACM1	// Contabiliza Valor da depreciacao acumulada
							Endif
							// Atualiza saldo da conta do bem
							If cAtfVar = "N3_VORIG" .And. nX != n
								// Atualiza saldo da conta do bem
								// *******************************
								// Controle de multiplas moedas  *
								// *******************************
								If lMultMoed
									aValorMoed := AtfMultMoe(,,{|x| SN3->&("N3_VORIG" + Alltrim(Str(x)) ) - aCols[nx][aPosVOrig[x]] })
								EndIf
								ATFSaldo(	SN3->N3_CCONTAB,dDtLancto,IIF(aCols[nx][nPosN3Tipo] $ "02,05", "3", "1"),;
								SN3->N3_VORIG1 - aCols[nx][aPosVOrig[1]],;
								SN3->N3_VORIG2 - aCols[nx][aPosVOrig[2]],;
								SN3->N3_VORIG3 - aCols[nx][aPosVOrig[3]],;
								SN3->N3_VORIG4 - aCols[nx][aPosVOrig[4]],;
								SN3->N3_VORIG5 - aCols[nx][aPosVOrig[5]],;
								"-",,SN3->N3_SUBCCON,,SN3->N3_CLVLCON,SN3->N3_CUSTBEM,"1", aValorMoed,IIF(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
							ElseIf cAtfVar = "N3_VRDACM" .And. nX != n
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Gera registro de baixa na conta de Depreciacao Acumulada, caso seja preciso refazer SN5³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								IF lZeraDepr .And. SN3->N3_VRDACM1 - aCols[nx][aPosDeprAc[1]] != 0
									cOcorr 	   := "01"
									aDadosComp := ATFXCompl( /*nTaxaMedia*/, &(IIF(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf), '08',/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
									aValorMoed := AtfMultMoe(,,{|x| SN3->&(IIF(x>9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)) ) - aCols[nx][aPosDeprAc[x]] })
									If lSN3Saldo
										cTpSaldo := SN3->N3_TPSALDO
									EndIf
									ATFXMOV(cFilAnt,@cIDMOV,dDtLancto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,"4",0,cTpSaldo,,aValorMoed,aDadosComp)
									// Atualiza saldo da conta de depreciacao acumulada
									// Atualiza saldo da conta de depreciacao acumulada com a diferenca do valor
									// antigo a o valor atual (Valor do estorno) - Gera registro de baixa no SN5
									// *******************************
									// Controle de multiplas moedas  *
									// *******************************
									If SN3->(FieldPos("N3_CRIDEPR")) > 0 .And. FindFunction("AFXVerRat") .And. AFXVerRat()
										If Alltrim(SN3->N3_CRIDEPR) == "03" .AND. SN3->N3_VRDACM1 > 0
											aAreaSN4 := SN4->(GetArea())
											ATFXMOV(cFilAnt,@cIDMOV,dDtLancto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,"3",0,cTpSaldo,,aValorMoed,aDadosComp)
											
											aValDepr := AtfMultMoe(,,{|x| SN3->&( IIF( x > 9,"N3_VRDAC","N3_VRDACM") + Alltrim( Str(x) ) ) })
											
											If Alltrim(SN3->N3_RATEIO) == "1" .and. !Empty(SN3->N3_CODRAT)
												
												If nHdlPrv == 0
													If lContabiliza .AND. VerPadrao("823") //CALCULO DE DEPRECIACAO: RATEIO DE DESPESAS
														nHdlPrv := 	HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
													Endif
												Endif
												
												ATFRTMOV(	SN3->N3_FILIAL,;
												SN3->N3_CBASE,;
												SN3->N3_ITEM,;
												SN3->N3_TIPO,;
												SN3->N3_SEQ,;
												SN4->N4_DATA,;
												cIDMOV,;
												aValDepr,;
												lContabiliza,;
												"1",;
												nHdlPrv,;
												cLoteATF,;
												@nTotal )
												
												If nTotal > 0
													lCprova := .T.
												Endif
											Endif
											RestArea(aAreaSN4)
										Endif
									Endif
									If lMultMoed
										aValorMoed := AtfMultMoe(,,{|x| SN3->&(IIF(x>9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)) ) - aCols[nx][aPosDeprAc[x]] })
									EndIf
									ATFSaldo(	SN3->N3_CCDEPR, dDtLancto/*SN3->N3_DINDEPR*/,"5",;
									SN3->N3_VRDACM1 - aCols[nx][aPosDeprAc[1]],;
									SN3->N3_VRDACM2 - aCols[nx][aPosDeprAc[2]],;
									SN3->N3_VRDACM3 - aCols[nx][aPosDeprAc[3]],;
									SN3->N3_VRDACM4 - aCols[nx][aPosDeprAc[4]],;
									SN3->N3_VRDACM5 - aCols[nx][aPosDeprAc[5]],;
									"+",,SN3->N3_SUBCCDE,,SN3->N3_CLVLCDE,SN3->N3_CUSTBEM,"4", aValorMoed ,IIF(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
								Else
									// Atualiza saldo da conta de depreciacao acumulada
									// Atualiza saldo da conta de depreciacao acumulada com a diferenca do valor
									// antigo a o valor atual (Valor do estorno)
									// *******************************
									// Controle de multiplas moedas  *
									// *******************************
									If lMultMoed
										aValorMoed := AtfMultMoe(,,{|x| SN3->&(IIF(x>9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)) ) - aCols[nx][aPosDeprAc[x]] })
									EndIf
									ATFSaldo(	SN3->N3_CCDEPR, dDtLancto/*SN3->N3_DINDEPR*/,"4",;
									SN3->N3_VRDACM1 - aCols[nx][aPosDeprAc[1]],;
									SN3->N3_VRDACM2 - aCols[nx][aPosDeprAc[2]],;
									SN3->N3_VRDACM3 - aCols[nx][aPosDeprAc[3]],;
									SN3->N3_VRDACM4 - aCols[nx][aPosDeprAc[4]],;
									SN3->N3_VRDACM5 - aCols[nx][aPosDeprAc[5]],;
									"-",,SN3->N3_SUBCCDE,,SN3->N3_CLVLCDE,SN3->N3_CUSTBEM,"4", aValorMoed,IIF(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
								EndIf
								
								//grava em array os recnos utilizados para integracao com PCO
								Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
								
							EndiF
						Endif
					Endif
					Replace &("SN3->"+cATFVar) With aCols[nx][ny]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava campos referente a Rateio da SN3		              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If FindFunction("AFXVerRat") .And. !IsIncallStack("AF040BAIX").And. AFXVerRat()
						If (nPosnAt := IiF(!Empty(aRateio), aScan(aRateio,{|x| x[4] == nx }),0)) > 0
							Replace SN3->N3_RATEIO With "1"
							Replace SN3->N3_CODRAT With aRateio[nPosnAt,1]
						EndIf
					Endif
				Endif
			Next ny
			
			// Na aquisicao, atualiza MNT, caso o parametro MV_NGMNTAT for igual a 1 ou 3.
			If aCols[nx][nPosN3Tipo] $ "01*10" .And. lUsaMnT.And.GetMv("MV_NGMNTAT") $ "1#3"
				AfGrvIntMnt(AfCposIntMnt(), SN1->(N1_CBASE+N1_ITEM))
			Endif
			If lZeraDepr
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe lan‡amento padr„o.                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lPadrao:= verPadrao(cPadrao)
				
				If lPadrao .and. lContabiliza
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Monta lan‡amento cont bil. No Cria Automatico, cria o     ³
					//³ HeadProva e o RodaProva uma unica vez.                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lCprova .and. lHeader
						If lProva   // Em Criar Automatico, e' .T., so na 1a vez
							// Na Inclusao simples e sempre .T.
							nHdlPrv:=HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
						EndIf
					EndIf
					lCprova := .T.
					lHeader := .T.
					If Type("nHdlPrv" )== "N" .And. nHdlPrv > 0
						nTotal+=DetProva(nHdlPrv,cPadrao,"ATFA010",cLoteAtf)
						lVldLnc := .T.
					Endif
					VALOR  := 0
					VALOR2 := 0
				EndIf
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza dados padr”es do SN3 (saldos / valores )         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(SN3->N3_SEQ) .Or. lCopia
				cSeq := cSavSeq
			Else
				cSeq := SN3->N3_SEQ
			Endif
			SN3->N3_FILIAL :=  xFilial("SN3")
			SN3->N3_CBASE  :=  SN1->N1_CBASE
			SN3->N3_ITEM   :=  SN1->N1_ITEM
			SN3->N3_BAIXA  :=  IIf(Empty(SN3->N3_BAIXA),"0",SN3->N3_BAIXA )
			SN3->N3_AQUISIC:=  IIf(Empty(SN3->N3_AQUISIC) .or. lCopia,SN1->N1_AQUISIC,SN3->N3_AQUISIC)
			SN3->N3_SEQ    :=  cSeq
			
			// se for uma reavaliacao, a data utilizada eh a data de inicio da depreciacao, se for
			// outro tipo a data eh a data de aquisicao, para nao gerar saldos e movimentos em datas incorretas
			dDtMovto := IIF(aCols[nx][nPosN3Tipo] $ "02/05", SN3->N3_DINDEPR,SN3->N3_AQUISIC)
			
			FKCOMMIT()
			
			//grava em array os recnos utilizados para integracao com PCO
			Pco_aRecno(aRecAtf, "SN3", 2)  //inclusao ou alteracao
			
			If Inclui
				AfAtuComple("SN3")
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso o tipo permita mais de um N3 gravo a sequencia de    ³
			//³ reavaliacao, ( N3_SEQREAV, N4_SEQREAV ). Esta sequencia   ³
			//³ permite a identificacao em casos de baixas parciais, qual ³
			//³ reavaliacao esta sendo baixada parcialmente.              ³
			//³ Incluido tipo 10 -  Depreciacao Gerencial	              ³
			//³ Incluido tipo 11 -  Ampliacao				              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosSn3 := SN3->(Recno())
			cSeqREav := "  "
			cChave := xFilial("SN3")+SN3->N3_CBASE+SN3->N3_ITEM+aCols[nx][nPosN3Tipo]
			If aCols[nx][nPosN3Tipo] $ cTipoReav .And. Inclui
				nMaior := 1
				SN3->(DbSeek(cChave))
				While cChave = SN3->N3_FILIAL+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO .And. ! SN3->(Eof())
					nMaior := IIf(!Empty(Val(SN3->N3_SEQREAV)), Val(SN3->N3_SEQREAV)+1, nMaior++ )
					SN3->(DbSkip())
				EndDo
				cSeqREav := StrZero(nMaior,2)
				SN3->(dbGoto(nPosSn3))
			Else
				If altera .And. nx > Len(aAnterior)
					If aCols[nx][nPosN3Tipo] $ cTipoReav
						SN3->(DbSeek(cChave))
						nMaior := 0
						While cChave = SN3->N3_FILIAL+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO .And. ! SN3->(Eof())
							nMaior := IIf(!Empty(Val(SN3->N3_SEQREAV)), Val(SN3->N3_SEQREAV)+1, nMaior++ )
							SN3->(DbSkip())
						EndDo
						If nMaior = 0
							nMaior := 1
						Endif
						cSeqREav := StrZero(nMaior,2)
					EndIf
				EndIf
				SN3->(dbGoto(nPosSn3))
			Endif
			SN3->N3_SEQREAV := IIf(Empty(SN3->N3_SEQREAV),cSeqReav,SN3->N3_SEQREAV)
			nCntItem++
			MsUnlock()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava apontamento de produção ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If AliasInDic("FNA") .And. FindFunction("AF110GrvAp") .And. SN3->(FieldPos("N3_TPDEPR")) > 0
				If SN3->N3_TPDEPR $ "4|5|8|9|"
					//Apontamento inicial de estimativa de produção - P0
					AF110GrvAp(nPosSn3,"P0")
					
					//Salva o LP anterior
					cPadAnt := cPadrao
					lPadAnt := lPadrao
					
					cPadrao := "870"		//Apontamento de estimativa de produção
					lPadrao := VerPadrao(cPadrao)
					
					If ValType(nHdlPrv) != "N" .Or. nHdlPrv <= 0
						nHdlPrv := HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
					EndIf
					
					If lPadrao
						nTotal += DetProva(nHdlPrv,cPadrao,"ATFA010",cLoteAtf)
					EndIf
					
					//Restaura o LP anterior
					cPadrao := cPadAnt
					lPadrao := lPadAnt
					
					If SN3->(FieldPos("N3_PRODACM")) > 0
						If (SN3->N3_PRODACM > 0) .And. (SN3->N3_VRDACM1 > 0)
							//Apontamento de produção acumulada - P5
							AF110GrvAp(nPosSn3,"P5")
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
		
		If !(aCols[nx][Len(aCols[nx])])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza Arquivo de Movimenta‡”es                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SN4")
			SN4->(DBSeek(xFilial("SN4") + M->N1_CBASE + M->N1_ITEM))
			If Altera
				If ! lClassifica
					If  ! (SN4->N4_OCORR == "04")
						If !(dbSeek(xFilial("SN4")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO+DtoS(dDtMovto)+IiF(ALLTRIM(SN3->N3_TIPO) == "11","09","05")+SN3->N3_SEQ))
							lGravaSN4 := .T.
						Endif
					Endif
				Else
					If !(dbSeek(xFilial("SN4")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO+DtoS(dDtMovto)+IiF(ALLTRIM(SN3->N3_TIPO) == "11","09","05")+SN3->N3_SEQ))
						lGravaSN4 := .T.
					EndIf
				EndIf
			Else
				lGravaSN4 := .T.
			EndIf
			IF Inclui .Or. lGravaSN4 .Or. Altera
				If ! SN3->N3_TIPO $ "07,08,09"
					nRecnoSN4 := 0
					If Empty(cCodAnt)
						If inclui .or. lGravaSn4
							nRecnoSN4 := 0
						Else
							nRecnoSN4 := SN4->(Recno())
						EndIf
					Else // Classificacao
						dbSelectArea("SN4")
						If dbSeek(xFilial("SN4")+cCodAnt)
							nRecnoSN4 := SN4->(Recno())
						Else
							nRecnoSN4 := 0
						EndIf
					EndIf
					
					If AF010VlGrM(Inclui,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,cSeq,SN3->N3_SEQREAV)
						cOcorr 	   := Iif(ALLTRIM(SN3->N3_TIPO) == "11","09","05")
						aDadosComp := ATFXCompl( /*nTaxaMedia*/, &(IIF(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,SN1->N1_NSERIE,SN1->N1_NFISCAL,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
						aValorMoed := AtfMultMoe(,,{|x| SN3->&("N3_VORIG" + Alltrim(Str(x)) ) })
						If lSN3Saldo
							cTpSaldo := SN3->N3_TPSALDO
						EndIf
						
						ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,cSeq,SN3->N3_SEQREAV,"1",SN1->N1_QUANTD,cTpSaldo,,aValorMoed,aDadosComp,nRecnoSN4,Inclui,,lClassifica)
						Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
					EndIf
					
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza arquivo movimenta‡„o (Corre‡„o)                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IF SN3->N3_VRCACM1 > 0
					nRecnoSN4 := 0
					
					If inclui .or. lGravaSn4
						nRecnoSN4 := 0
					Else
						nRecnoSN4 := SN4->(Recno())
					EndIf
					
					IF lGravaSN4 .Or. Inclui
						cOcorr 	   := "07"
						aDadosComp := ATFXCompl( /*nTaxaMedia*/, &(IIF(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
						aValorMoed   := IIF(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
						aValorMoed[1] := Round(SN3->N3_VRCACM1 , X3Decimal("N4_VLROC1") )
						If lSN3Saldo
							cTpSaldo := SN3->N3_TPSALDO
						EndIf
						ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,"1",0,cTpSaldo,,aValorMoed,aDadosComp,nRecnoSN4,Inclui)
						
						Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
					EndIf
				EndIF
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza arquivo movimenta‡„o (Corre‡„o)                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF SN3->N3_VRCACM1 > 0
				If altera
					If !dbSeek(xFilial("SN4")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO+;
						DtoS(dDtMovto)+"07"+SN3->N3_SEQ)   //dAquisic
						lGravaSN4 := .T.
					EndIf
				EndIf
				nRecnoSN4 := 0
				
				IF lGravaSN4 .And. Inclui
					cOcorr 	   := "07"
					aDadosComp := ATFXCompl( /*nTaxaMedia*/, &(IIF(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
					aValorMoed   := IIF(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
					aValorMoed[1] := Round(SN3->N3_VRCACM1 , X3Decimal("N4_VLROC1") )
					If lSN3Saldo
						cTpSaldo := SN3->N3_TPSALDO
					EndIf
					ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,cSeq,SN3->N3_SEQREAV,"2",0,cTpSaldo,,aValorMoed,aDadosComp,,Inclui)
					
					Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza arquivo Movimenta‡”es (Corre‡„o da Deprecia‡„o)               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF SN3->N3_VRCDA1 > 0
				lGravaSN4 := ! IIF(Altera,dbSeek(xFilial("SN4")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO+DtoS(dDtMovto)+"08"+SN3->N3_SEQ), .F.)   //dAquisic
				IF lGravaSN4 .And. Inclui
					cOcorr 	   := "08"
					aDadosComp := ATFXCompl( /*nTaxaMedia*/, &(IIF(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
					aValorMoed   := IIF(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
					aValorMoed[1] := Round(SN3->N3_VRCDA1 , X3Decimal("N4_VLROC1") )
					If lSN3Saldo
						cTpSaldo := SN3->N3_TPSALDO
					EndIf
					ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,cSeq,SN3->N3_SEQREAV,"5",0,cTpSaldo,,aValorMoed,aDadosComp,,Inclui)
					
					Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza arquivo Movimenta‡”es (Deprecia‡„o)                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF &('SN3->N3_VRDACM'+cMoedaAtf) > 0 //Se contém depreciação acumulada
				cOcorr 	   := IIF( SN3->N3_TIPO $ "10,12,14,16,17,50,51,52,53,54", "20", IIF(SN3->N3_TIPO == "07","10",IIF(SN3->N3_TIPO=="08","12",IIF(SN3->N3_TIPO == "09","11","06"))))
				
				If altera .And. !lClassifica //Se ao classificar o bem e o mesmo conter depreciação acumulada deverá gravar SN4 com N4_OCORR = '06'
					If dbSeek(xFilial("SN4")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO+DTOS(dDtMovto)+cOcorr+SN3->N3_SEQ)
						lGravaSN4 := .F.
					EndIf
				Else
					lGravaSN4 := .T.
				EndIf
				
				IF lGravaSN4 .And. (Inclui .or. altera)
					aDadosComp := ATFXCompl( SN3->N3_VRDACM1 / &(If(Val(cMoedaAtf)>9,'SN3->N3_VRDAC','SN3->N3_VRDACM')+cMoedaAtf) , &(If(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
					aValorMoed := AtfMultMoe(,,{|x| SN3->&(IIf(x>9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)) ) })
					If lSN3Saldo
						cTpSaldo := SN3->N3_TPSALDO
					EndIf
					ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,cSeq,SN3->N3_SEQREAV,"4",0,cTpSaldo,,aValorMoed,aDadosComp,,Inclui)
					//Acrescentado por Fernando Radu Muscalu em 07/06/11
					If SN3->(FieldPos("N3_CRIDEPR")) > 0 .And. FindFunction("AFXVerRat") .And. AFXVerRat()
						If Alltrim(SN3->N3_CRIDEPR) == "03"
							aAreaSN4 := SN4->(GetArea())
							
							ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,cSeq,SN3->N3_SEQREAV,"3",0,cTpSaldo,,aValorMoed,aDadosComp,,Inclui)
							
							If Alltrim(SN3->N3_RATEIO) == "1" .and. !Empty(SN3->N3_CODRAT)
								
								aValDepr := AtfMultMoe(,,{|x| SN3->&( IIF( x > 9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)) ) })
								
								If nHdlPrv == 0
									If lContabiliza .AND. VerPadrao("823") //CALCULO DE DEPRECIACAO: RATEIO DE DESPESAS
										nHdlPrv := 	HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
									Endif
								Endif
								
								ATFRTMOV(	SN3->N3_FILIAL,;
								SN3->N3_CBASE,;
								SN3->N3_ITEM,;
								SN3->N3_TIPO,;
								SN3->N3_SEQ,;
								SN4->N4_DATA,;
								cIDMOV,;
								aValDepr,;
								lContabiliza,;
								"1",;
								nHdlPrv,;
								cLoteATF,;
								@nTotal )
								
								If nTotal > 0
									lCprova := .T.
								Endif
							Endif
							RestArea(aAreaSN4)
						Endif
					Endif
					
					Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza arquivo Movimenta‡”es (Corre‡„o da Deprecia‡„o)               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF SN3->N3_VRCDA1 > 0
				lGravaSN4 := ! IIF(Altera,dbSeek(xFilial("SN4")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO+DtoS(dDtMovto)+"08"+SN3->N3_SEQ), .F.)   //dAquisic
				IF lGravaSN4 .And. Inclui
					cOcorr 	   := "08"
					aDadosComp := ATFXCompl( 0 , &(IIF(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
					aValorMoed := AtfMultMoe(,,{|x| SN3->&(IIf(x>9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)) ) })
					If lSN3Saldo
						cTpSaldo := SN3->N3_TPSALDO
					EndIf
					ATFXMOV(cFilAnt,@cIDMOV,dDtMovto,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,cSeq,SN3->N3_SEQREAV,"4",0,cTpSaldo,,aValorMoed,aDadosComp,,Inclui)
					
					Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se for opera‡„o de inclus„o verifica se vai gerar lancamento contabil  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Inclui .Or. (Altera .And. nx > Len(aAnterior) .And. !( SN3->N3_TIPO $ "01" ) ) .Or. lClassifica
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava no SN5 o tipo da Imobiliza‡„o.                    ³
				//³ Se for imobiliza‡„o normal             = 1              ³
				//³ Se                  Reavali‡„o         = 3              ³
				//³ Se                  Capital            = A              ³
				//³ Se                  Capital Prejuizo   = B              ³
				//³ Se Baixa Capital                       = C              ³
				//³ Se ""               Capital Prejuizo   = D              ³
				//³ Se ""               Correcao de Capital= P              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAtClDepr := Iif(FindFunction("AtClssVer"),AtClssVer(SN1->N1_PATRIM),SN1->N1_PATRIM $ "NID")
				IF lAtClDepr .OR. EMPTY(SN1->N1_PATRIM)
					cTipoImob := Iif(SN3->N3_TIPO$"02/05","3","1")
					cTipoCorr := "6"
				Elseif SN1->N1_PATRIM $ "CSA"
					cTipoImob := "A"
					cTipoCorr := "O"
				Else
					cTipoImob := "B"
					cTipoCorr := "6"
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se for capital social negativo, s¢ ir  gerar o registro ³
				//³ no SE5 referente a Impobiliza‡„o.                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nx > Len(aAnterior) .or. lClassifica
					If ! SN3->N3_TIPO $ "07,08,09"
						// *******************************
						// Controle de multiplas moedas  *
						// *******************************
						If lMultMoed
							aValorMoed := AtfMultMoe("SN3","N3_VORIG")
						EndIf
						ATFSaldo(	SN3->N3_CCONTAB,dDtMovto,cTipoImob,SN3->N3_VORIG1,SN3->N3_VORIG2,SN3->N3_VORIG3,;
						SN3->N3_VORIG4,SN3->N3_VORIG5,"+",,SN3->N3_SUBCCON,,SN3->N3_CLVLCON,SN3->N3_CUSTBEM,"1", aValorMoed,IIF(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
						// *******************************
						// Controle de multiplas moedas  *
						// *******************************
						If lMultMoed
							aValorMoed := AtfMultMoe(,,{|x| IIF(x=1,SN3->N3_VRCACM1,0) })
						EndIf
						ATFSaldo(	SN3->N3_CCONTAB,dDtMovto,cTipoCorr, SN3->N3_VRCACM1,0,0,0,0 ,;
						"+",,SN3->N3_SUBCCON,,SN3->N3_CLVLCON,SN3->N3_CUSTBEM,"1", aValorMoed ,IIF(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
					Endif
					// *******************************
					// Controle de multiplas moedas  *
					// *******************************
					If lMultMoed
						aValorMoed := AtfMultMoe(,,{|x| IIF(x=1,SN3->N3_VRCACM1,0) })
					EndIf
					ATFSaldo(	SN3->N3_CCORREC,dDtMovto,cTipoCorr, SN3->N3_VRCACM1,0,0,0,0 ,;
					"+",,SN3->N3_SUBCCOR,,SN3->N3_CLVLCOR,SN3->N3_CCCORR,"2", aValorMoed ,IIF(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
					lAtClDepr := Iif(FindFunction("AtClssVer"),AtClssVer(SN1->N1_PATRIM),SN1->N1_PATRIM $ "NID")
					IF lAtClDepr .OR. EMPTY(SN1->N1_PATRIM)
						
						cTipoImob := IIF( !SN3->N3_TIPO $ "08,09,10,12,14,16,17,50,51,52,53,54", "4", IIF(SN3->N3_TIPO $ "10,12,14,16,17,50,51,52,53,54","Y",IIF(SN3->N3_TIPO=="09","L","K")))
						// *******************************
						// Controle de multiplas moedas  *
						// *******************************
						If lMultMoed
							aValorMoed := AtfMultMoe("SN3","N3_VRDACM")
						EndIf
						ATFSaldo(	SN3->N3_CCDEPR ,dDtMovto,cTipoImob, SN3->N3_VRDACM1,SN3->N3_VRDACM2  ,;
						SN3->N3_VRDACM3,SN3->N3_VRDACM4,SN3->N3_VRDACM5 ,"+",,SN3->N3_SUBCCDE,,SN3->N3_CLVLCDE,SN3->N3_CCCDEP,"4", aValorMoed,IIF(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
						// *******************************
						// Controle de multiplas moedas  *
						// *******************************
						If lMultMoed
							aValorMoed := AtfMultMoe(,,{|x| IIF(x==1,SN3->N3_VRCDA1,0) })
						EndIf
						ATFSaldo(	SN3->N3_CCDEPR ,dDtMovto,"7", SN3->N3_VRCDA1,0,0,0,0 ,;
						"+",,SN3->N3_SUBCCDE,,SN3->N3_CLVLCDE,SN3->N3_CCCDEP,"4", aValorMoed ,IIf(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
						// *******************************
						// Controle de multiplas moedas  *
						// *******************************
						If lMultMoed
							aValorMoed := AtfMultMoe(,,{|x| IIf(x=1,SN3->N3_VRCDA1,0) })
						EndIf
						ATFSaldo(	SN3->N3_CDESP  ,dDtMovto,"7", SN3->N3_VRCDA1,0,0,0,0 ,;
						"+",,SN3->N3_SUBCDES,,SN3->N3_CLVLDES,SN3->N3_CCCDES,"5", aValorMoed ,IIf(nPosTpSaldo > 0,aCols[nx][nPosTpSaldo],"") )
					Endif
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera‡„o de lan‡amentos cont beis conforme o tipo do ativo           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cPadrao:=	AF010AQPAD(SN3->N3_TIPO , .F. ) 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe lan‡amento padr„o.                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lPadrao:= (!lZeraDepr .Or. lClassifica) .And. VerPadrao(cPadrao)
				
				IF lPadrao .And. lContabiliza .And. !lVldLnc 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Monta lan‡amento cont bil. No Cria Automatico, cria o     ³
					//³ HeadProva e o RodaProva uma unica vez.                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lCprova .and. lHeader
						If lProva .And. ( Type("nHdlPrv") != "N" .Or. (nHdlPrv == 0) )  // Em Criar Automatico, e' .T., so na 1a vez
							// Na Inclusao simples e sempre .T.
							nHdlPrv:=HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
						EndIf
					EndIf
					lCprova := .T.
					lHeader := .T.
					If Type("nHdlPrv" )== "N" .And. nHdlPrv > 0
						nTotal+=DetProva(nHdlPrv,cPadrao,"ATFA010",cLoteAtf)
					EndIf
				EndIf
				//--------------------------------------------------------
				//AVP
				//GRAVA AVP INCLUSAO - Constituicao
				If SN3->N3_TIPO == '14'
					// Confirma a taxa no SN1
					RecLock("SN1" , .F. )
					SN1->N1_TAXAVP := M->N1_TAXAVP
					MsUnLock()
					A010GrvAVP(lContabiliza,nTotal,nHdlPrv,cLoteAtf)
					
					lCprova := .T.
					lHeader := .T.
				Endif
			EndIf
		EndIf
	Next nx
	
	
	If lAt010Grv
		ExecBlock("At010Grv",.F.,.F.,{lClassifica})
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Final  da Prote‡„o Via TTS                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	End Transaction
	
	IF lCprova .and. lTrailler
		If lUltReg .And. nTotal > 0
			RodaProva(nHdlPrv,nTotal)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Envia para Lan‡amento Contabil                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			// Salva os parametros(mv_par..) antes da chamada da funcao, pois o botao Excel da tela de lancamentos os sobrepoe
			SaveInter()
			cA100Incl(cArquivo,nHdlPrv,3,cLoteAtf,lMostra,.F.)
			RestInter() //Restaura os parametros utilizados anteriormente
			lCprova := .F.
		EndIf
	EndIf
	
   	//AVP2 
	//Incluo o bem provisao referente ao valor da depreciacao acumulada informada na inclusao do
	//bem classificado como orcamento e AVP em parcelas
	If lAvpAtf2 .and. SN1->N1_TPAVP == '2' .AND. SN1->N1_PATRIM = 'O'
		lRet := AF010Provis(SN1->N1_CBASE , SN1->N1_ITEM)
   	Endif

	//integracao com modulo de planejamento e controle orcamentario
	If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"
		Atf_IntPco(aRecAtf,aPadPCO)
	EndIf
	
	dbSelectArea(cAlias)
	aCols := aClone(aOldCols)
	n := nOldn
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010ATDOK³ Autor ³ TOTVS SA              ³ Data ³10.08.10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia geral do Ativo Imobilizado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpN1 = A010TudOk                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Valor devolvido pela fun‡„o                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AF010ATDOK(o)
Local lRet 		:= .T.
Local nX, n_SaveLin
Local cMesCPis	:= ALLTRIM(GetMv('MV_ATFMAPR',.T.,'0/12/24/48'))
Local cCalcDep := GetMv('MV_CALCDEP',.F.,"0") // 0-Mensal / 1- Anual
Local nPosTipo	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_TIPO"} )
Local nPosSalv	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VLSALV1"} )
Local nPosViUtil:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PERDEPR"} )
Local nPosPrdMes:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODMES"} )
Local nPosPrdAno:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODANO"} )
Local nPosTpDepr:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_TPDEPR"} )
Local nPosValMax:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VMXDEPR"} )
Local nPosPrdAcm:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODACM"} )
Local nPosVrdAcm:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VRDACM1"} )
Local nPosDtBaixa	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_DTBAIXA"} )
Local nPosN3CdIn:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_CODIND"} )
Local lTemItem		:=.F.
Local nMValia
Local nAnoMValia
Local nValCorAcu
Local nValDepAcu
Local nCorrDepAcum
Local dFimDepr
Local nValOri
Local nValAmpl
// Controle de moedas Contabil, Fiscal e Grupo Fiscal
Local cMoedaFisc := AllTrim(GetMV("MV_ATFMOEDA"))
Local cNomeTFSN3 := Subs("N3_TXDEPRn",1,10-len(cMoedaFisc) ) +cMoedaFisc
Local cNomeTFSNG := Subs("NG_TXDEPRn",1,10-len(cMoedaFisc) ) +cMoedaFisc
Local nPosTxDepC := aScan(aHeader, {|x| AllTrim(x[2]) == "N3_TXDEPR1"} )
Local nPosTxDepF := aScan(aHeader, {|x| AllTrim(x[2]) ==  cNomeTFSN3 } )
Local nTxMoedaC  := 0
Local nTxMoedaF  := 0
Local nTxMoedaGF := 0
Local cQuery     := {}
Local cAliasSN1	:= "TRBSN1"

//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem 	:= If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)
Local lTp10ou13 := .F.

//Data de Bloqueio da Movimentação - MV_ATFBLQM
Local dDataBloq := GetNewPar("MV_ATFBLQM",CTOD(""))

//Ativo Custo/Provisao
Local lAtfCusPrv := If (FindFunction('AFXAtCsPrv'),AFXAtCsPrv(),.F.) 

If !Empty(dDataBloq) .AND. (M->N1_AQUISIC <= dDataBloq)
	HELP(" ",1,"AF010ABLQM",,STR0019 + DTOC(dDataBloq) ,1,0)    //"A data de aquisição do bem é igual ou menor que a data de bloqueio de movimentação : "
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validação da obrigatoriedade do preenchimento do campo N3_CODIND
// Quando a opcao do tipo de depreciacao for "A"    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. nPosN3CdIn > 0 .And. nPosTpDepr > 0
	If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTpDepr] == "A" .And.  Empty(aCols[n][nPosN3CdIn])
		Help("",1,"AF010CODIN")		//"Campo Ind.calculo (N3_CODIND) não preenchido."##"Para o tipo de depreciação cálculo por índice é necessário informar o código do índice (N3_CODIND)."
		lRet := .F.
	EndIf
EndIf 

If M->N1_QUANTD <= 0
	HELP(" ",1,"QTDEZERO",,STR0006,1,0)    //"Favor informar uma quantidade maior que zero."
	lRet := .F.
EndIf

If INCLUI .And. ! CheckSx3("N1_AQUISIC", M->N1_AQUISIC)	// Bops 59025
	lRet := .F.
Endif

IF lRet .AND. cPaisLoc == "BRA" .and. ! ( ALLTRIM(STR(M->N1_MESCPIS)) $ cMesCPis)
	Help(" ",1,"AF010MESPIS",,STR0008+CRLF+STR0009+CRLF+STR0010,1,0)//"É obrigatorio o preenchimento do campo [Meses"##" Cl.Pis] com um valor válido. Verifique o "##"parâmetro MV_ATFMAPR."
	lRet := .F.
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ¿
//³Validação das regras de informações por tipo de ativo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù
If lRet
	For nX := 1 to Len(aCols)
		If !AF010Tipo(aCols[nX][ nPosTipo], nX, .T.)
			lRet := .F.
			Exit
		EndIf
		If !aCols[nX][Len(aHeader)+1] .and. !lTemItem
			lTemItem:=.T.
		Endif
	Next nX
	If !lTemItem .and. lRet
		Help( " ", 1, "AF010LIN",,STR0082, 1, 0 ) //"O Cadastro do Bem deve possuir ao menos um item."
		lRet:=.f.
	Endif
EndIf

//MRG
// Valida se existe um tipo gerencial se o campo de Margem (N1_MARGEM) foi preenchido
If lRet .and. lMargem .and. !(Empty(M->N1_MARGEM))
	lTp10ou13 := .F.
	For nX:=1 To Len(aCols)
		IF !aCols[nX][Len(aHeader)+1] .and. aCols[nx][nPosTipo] $ "10#13"
			lTp10ou13 := .T.
			Exit
		Endif
	Next nx
	
	If !lTp10ou13
		Help( " ", 1, "AF010MARG",,STR0066, 1, 0 ) //"Para aplicação de Margem Gerencial na ficha de imobilizado é necessário que seja cadastrado um bem do tipo gerencial (Tipo 10 ou 13)"
		lRet := .F.
	Endif
Endif


If lRet .And. cPaisLoc $ "POR/EUA" .And. nPosTipo > 0 .And. nPosTpDepr > 0
	For nx := 1 to Len(aCols)
		If !aCols[nX][Len(aHeader)+1] .And. aCols[nX][nPosTipo] == "01" .And.  Empty(aCols[nX][nPosTpDepr])
			HELP("",1,"AF010TPDPR")
			lRet := .F.
			Exit
		EndIf
	Next nx
EndIf

#IFDEF TOP
	cQuery := "SELECT * FROM "
	cQuery += RetSqlName("SN1") + " SN1 "
	cQuery += " WHERE "                                    
	cQuery += "N1_FILIAL = '" + XFilial("SN1")+ "' AND "
	cQuery += "N1_CODCIAP ='" +M->N1_CODCIAP +"' AND "
	cQuery += "N1_CODCIAP != ' ' AND "
	If Altera
		cQuery += "N1_CBASE != '"	+ SN1->N1_CBASE		+ "' AND "
	EndIf
	cQuery += "SN1.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	cAliasSN1 	:= GetNextAlias()
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasSN1,.F.,.T.)

	If (cAliasSN1)->(!EOF()) .And. (cAliasSN1)->N1_CODCIAP == M->N1_CODCIAP    

		Help(" ",1,"AF010ACIAP",,STR0091,1,0)
		lRet := .F.
	EndIf 
	
	(cAliasSN1)->(DbCloseArea())								
#ELSE
	dbSelectArea("SN1")
	dbSetOrder(1)
	dbGoTop()
	While SN1->(EOF())
		If !Empty(M->N1_CODCIAP) .And. SN1->N1_CODCIAP == M->N1_CODCIAP
			Help(" ",1,"AF010ACIAP",,STR0091,1,0)
			lRet := .F.
			Exit
		EndIf
	EndDo
#ENDIF

IF lRet .And. cPaisLoc == "COL"
	
	IF EMPTY(M->N1_FORNEC) .OR. EMPTY(M->N1_LOJA)
		HELP("",1,"AF010FORNE")
		lRet := .F.
	ELSE
		SA2->(DbSetOrder(1))
		IF SA2->(DbSeek(xFilial("SA2")+M->N1_FORNEC+M->N1_LOJA))
			IF EMPTY(SA2->A2_CGC)
				HELP("",1,"AF010NONIT")
				lRet := .F.
			ENDIF
		ELSE
			HELP("",1,"AF010NOFORNEC")
			lRet := .F.
		ENDIF
	ENDIF
	
	If lRet .And. nPosTipo > 0 .And. aCols[n][nPosTipo] $ "12/16/17/50/51/52/53/54"
		For nx := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1] .And. nX != n .And. aCols[nX][nPosTipo] $ "12/16/17/50/51/52/53/54" .And. Empty(aCols[nx][nPosDtBaixa] )
				HELP("",1,"A010JADIG")
				lRet := .F.
				Exit
			EndIf
		Next nx
	EndIf
	
	If lRet .And. nPosTipo > 0 .And. nPosViUtil > 0
		For nx := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1] .And. aCols[nX][nPosTipo] == "51" .And. aCols[nX][nPosViUtil] == 0
				HELP("",1,"AF010VDUTI")
				lRet := .F.
				Exit
			EndIf
		Next nx
	EndIf
	
	If lRet .And. nPosTipo > 0 .And. nPosSalv > 0 .And. nPosViUtil > 0
		For nx := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1] .And. aCols[nX][nPosTipo] == "52" .And. aCols[nX][nPosViUtil] == 0
				HELP("",1,"AF010VDUTI")
				lRet := .F.
				Exit
			EndIf
		Next nX
	EndIf
ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄas
//³Validação do campo N3_TIPDEPR³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄas

IF lRet .And. cPaisLoc $ "ARG|BRA|COS"
	If lRet .And. nPosTpDepr > 0 .And. nPosViUtil > 0
		For nx := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1] .And. aCols[nX][nPosTpDepr] == "6" .And. aCols[nX][nPosViUtil] == 0
				HELP("",1,"AF010VDUTI") // " O campo de vida util é obrigatório para esse tipo de depreciação "
				lRet := .F.
				Exit
			EndIf
		Next nx
	EndIf
	
	If lRet .And. nPosTpDepr > 0 .And. nPosSalv > 0 .And. nPosViUtil > 0
		For nx := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1] .And. aCols[nX][nPosTpDepr] == "2" .And. (aCols[nX][nPosSalv] == 0 .Or. aCols[nX][nPosViUtil] == 0)
				HELP("",1,"AF010NOSAL")  // "Os campos de vida util do bem e valor de salvamento sao obrigatorios para esse tipo de depreciação"
				lRet := .F.
				Exit
			EndIf
		Next nx
	EndIf
	
	If lRet .And. nPosTpDepr > 0 .And. nPosViUtil > 0
		For nx := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1] .And. aCols[nX][nPosTpDepr] == "3" .And. aCols[nX][nPosViUtil] == 0
				HELP("",1,"AF010VDUTI")// " O campo de vida util é obrigatório para esse tipo de depreciação "
				lRet := .F.
				Exit
			EndIf
		Next nx
	EndIf
	
	If lRet .And. (nPosTpDepr > 0) .And. (nPosPrdMes > 0) .And. (nPosPrdAno > 0)
		For nx := 1 to Len(aCols)
			If cPaisLoc $ "ARG|BRA|COS"
				If !aCols[nX][Len(aHeader)+1] .And. (aCols[nX][nPosTpDepr] $ "4|5|8|9|") .And. (aCols[nX][nPosPrdAno] == 0)
					HELP("",1,"AF010FPROD")//Para calculo pelo método de produção de ativos é necessário informar o fator de produção.
					lRet := .F.
					Exit
				EndIf
				
				If  nPosPrdAcm > 0 .And. nPosVrdAcm > 0
					If !aCols[nX][Len(aHeader)+1] .And. ((aCols[nX][nPosPrdAcm] > 0) .And. (aCols[nX][nPosVrdAcm] == 0) .And. (aCols[nX][nPosTpDepr] $ "4|5|8|9|"))
						lRet := .F.
						Help("",1,"AF010PRACM")		//"O valor da depreciação acumulada não foi informado."##"Para bens com produção acumulada é necessário informar o valor da depreciação acumulada."
						Exit
					EndIf
					
					If !aCols[nX][Len(aHeader)+1] .And. ((aCols[nX][nPosVrdAcm] > 0) .And. (aCols[nX][nPosPrdAcm] == 0) .And. (aCols[nX][nPosTpDepr] $ "4|5|8|9|"))
						lRet := .F.
						Help("",1,"AF010VRACM")		//"A produção acumulada não foi informada."##"Para bens com depreciação acumulada é necessário informar a produção acumulada."
						Exit
					EndIf
				EndIf
			Else
				If !aCols[nX][Len(aHeader)+1] .And. aCols[nX][nPosTpDepr] $ "4/5" .And. (aCols[nX][nPosPrdMes] == 0 .OR.  aCols[nX][nPosPrdAno] == 0)
					HELP("",1,"AF010FPROD")//Para calculo pelo método de produção de ativos é necessário informar o fator de produção.
					lRet := .F.
					Exit
				EndIf
			EndIf
			If lRet .And. !aCols[nX][Len(aHeader)+1] .And. aCols[nX][nPosTpDepr] $ "4/5" .And. aCols[nX][nPosPrdMes] > aCols[nX][nPosPrdAno]
				Help( " ", 1, "AF010FPRA",, STR0028, 1, 0 ) //"Para calculo pelo método de produção de ativos a produção do periodo deve ser menor ou igual a produção prevista"
				lRet := .F.
			EndIf
		Next nx
	EndIf
	
	If lRet .And. nPosTpDepr > 0 .And. nPosValMax > 0
		For nx := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1] .And. aCols[nX][nPosTpDepr] == "7"
				If aCols[nX][nPosValMax] == 0
					HELP("",1,"AF010VMXD")//Para o calculo pelo método Linear com valor maximo de depreciacao é obrigatorio o valor maximo de depreciacao
					lRet := .F.
					Exit
				Else
					lRet := AF010VlMax(aCols[nX][nPosValMax])
					Exit
				Endif
			EndIf
		Next nx
	EndIf
	
	If lRet .And. nPosTpDepr > 0
		For nx := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1] .And. !AF010AVTIP(aCols[nX][nPosTpDepr],nX)
				lRet := .F.
				Exit
			EndIf
		Next nx
	EndIf
ENDIF

If lRet
	If !Empty(M->N1_GRUPO)
		If !AtfVldCpoCfg(M->N1_GRUPO, .T.)
			lRet := .F.
		Endif
	Endif
Endif

if lRet .and. M->N1_PATRIM = 'E' .and. aScan(aCols,{|x| !(x[nPosTipo] $ '03/13/10')}) > 0
	Help( " ", 1, "AF010NOTIPO",, STR0081+ " (E)", 1, 0 ) //""Só são permitidos os tipos 03 ou 13 quando o Bem for classificado como Custo de Empréstimo"                                                                                                                                                                                                                                                                                                                                                                                                                        
	lRet := .F.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validação das regras de tipo de ativo               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


If lRet .And. ExistBlock("AF010TOK")
	lRet := ExecBlock("AF010TOK",.F.,.F.)
Endif

If PcoBlqFim({{"000154","02"}})
	n_SaveLin := n
	For nX := 1 To Len(aCols)
		If !aCols[nX][Len(aCols[nX])]
			n := nX
			If lRet
				lRet	:=	PcoVldLan('000154','02','ATFA010',/*lUsaLote*/,/*lDeleta*/, .F./*lVldLinGrade*/)
				If !lRet
					Exit
				EndIf
			EndIf
		EndIf
	Next
	n := n_SaveLin
EndIf

If  cPAISLOC == "PTG" .And. SN1->(FieldPos("N1_ART32")) > 0 .And. !Empty(cMoedaFisc) .And. (Type('lAtfAuto') == "U" .Or. !lAtfAuto)
	If M->N1_Art32 <> "S"
		// ****************************************************
		// Consistencia de moedas: Contabil e Fiscal Portugal *
		// ****************************************************
		nTxMoedaC := aCols[n][nPosTxDepC]	// Taxa da Moeda 1/Contabil
		nTxMoedaF := aCols[n][nPosTxDepF]	// Taxa da Moeda 'n'/Fiscal
		nTxMoedaGF:= &("SNG->"+cNomeTFSNG)	// Taxa da Moeda 'n'/Grupo Fiscal
		
		Iif( nTxMoedaF >  nTxMoedaGF, Help(" ",1,"AFXATUM01"), "" )  // Taxa Fiscal maior da taxa do grupo
		Iif( nTxMoedaC >  nTxMoedaGF .AND. nTxMoedaF <> nTxMoedaGF, Help(" ",1,"AFXATUM02"), "" ) // Taxa Fiscal diferente da taxa do grupo
		Iif( nTxMoedaC <= nTxMoedaGF .AND. nTxMoedaF <> nTxMoedaC,  Help(" ",1,"AFXATUM03"), "" ) // Taxa Fiscal diferente da taxa da moeda Contabil
	Endif
Endif

//Ativos Custo/Provisao
//Valida se existe um tipo gerencial se o campo que classifica o bem como Custo/Provisao foi preenchido
If lRet .and. lAtfCusPrv .and. !(Empty(M->N1_PROVIS))
	
	For nX:=1 To Len(aCols)
		IF !aCols[nX][Len(aHeader)+1] .and. aCols[nX][nPosTipo] $ "10#13" .and. aCols[nX,GdFieldPos("N3_ATFCPR")] == '2'
			lRet := MsgYesNo (STR0076 + CRLF + STR0077, STR0078)  //'Existem ativos gerenciais de Custo/Provisão que não estão sendo considerados para os saldos de Custo/Provisão.'###'Deseja continuar assim mesmo?'###'Ativos de Custo/Provisão'  
			If !lRet
				Exit
			Endif
		Endif
	Next nx
	
Endif


//-- AVP
If lRet .and. lAvpAtf .and. !lCopia
	
	FA010VldAvp(M->N1_DTAVP,M->N1_INDAVP)
	//AVP2
	//Constituicao de provisao 
	lRet := AF010TPAVP()
	
	
Endif

//MRG
If lRet .and. lMargem .and. !lCopia
	FA010MrgVld(M->N1_MARGEM,M->N1_REVMRG)
Endif


Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o      ³ AF010ALNOK ³ Autor ³ TOTVS                 ³ Data ³        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o   ³ Consistencia para mudanca/inclusao de linhas de Ativo      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e   ³ ExpN1 = A010LinOk                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros  ³ ExpN1 = Valor devolvido pela fun‡„o                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Manutencao Efetuada                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Pedro P Lima³08/11/07³135196³ Foi feito um tratamento na validacao de    ³±±
±±³  TI6434    ³        ³ P10  ³ incluso de ativos, considerando tambem     ³±±
±±³            ³        ³      ³ o tipo do ativo e se a operacao e de       ³±±
±±³            ³        ³      ³ inclusao                                   ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ALNOK(o)
Local nValOri 		:= nVorigAtf := nValCorAcu := nValDepAcu := nDepAcmUfir := nCorrDepAcum := nValAmpl := 0
Local nI	  := 0
Local lRet	  :=.T.
Local lSaida  :=.F.
Local cCCdepr :=""
Local cDesp   :=""
Local cDeprec :=""
Local nDepr   := 0
Local dExaust := ctod("")  // Data de exaust„o
Local dDindepr := ctod("") // Inicio da deprecia‡„o
Local dN3_Aquisic := ctod("") // Aquisicao
Local nLaco   := 0
Local aDepAcm 	:= IIF(lMultMoed,AtfMultMoe(,,{|x| 0}),{0,0,0,0,0})
Local aVorig  	:= IIF(lMultMoed,AtfMultMoe(,,{|x| 0}),{0,0,0,0,0})
Local aValAmpl	:= IIF(lMultMoed,AtfMultMoe(,,{|x| 0}),{0,0,0,0,0})
Local cSeq	:= ""
Local lOk	:= .F.
Local cN1TipoNeg := Alltrim(SuperGetMv("MV_N1TPNEG",.F.,"")) // Tipos de N1_PATRIM que aceitam Valor originais negativos
Local cN3TipoNeg := Alltrim(SuperGetMv("MV_N3TPNEG",.F.,"")) // Tipos de N3_TIPO que aceitam Valor originais negativos
Local nk
Local cTipoDepr
Local nPosTipo	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_TIPO"} )
Local nPosSalv	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VLSALV1"} )
Local nPosViUtil:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PERDEPR"} )
Local nPosPrdMes:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODMES"} )
Local nPosPrdAno:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODANO"} )
Local nPosTpDepr:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_TPDEPR"} )
Local nPosValMax:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VMXDEPR"} )
Local nPosPrdAcm:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODACM"} )
Local nPosVrdAcm:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VRDACM1"} )
Local nPosTpSal	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_TPSALDO"} )
Local nPosN3TpDp:= aScan(aHeader, {|x| Alltrim(x[2]) == "N3_CRIDEPR"})
Local nPosN3CdIn:= aScan(aHeader, {|x| Alltrim(x[2]) == "N3_CODIND"})
Local cBase	:= IIF(Type("M->N1_CBASE") == "C", M->N1_CBASE, SN1->N1_CBASE)
Local cItem	:= IIF(Type("M->N1_ITEM" ) == "C", M->N1_ITEM, SN1->N1_ITEM)
Local cTipo	:= ATFXPAcols("N3_TIPO" ,"")
Local lMATA240:= FwIsInCallStack("MATA241") .Or. FwIsInCallStack("MATA240")

// ****************************
// Tipos de Ativos gerenciais *
// ****************************
Local cTpGerenc	:= Iif(FindFunction("ATFXTpBem"),ATFXTpBem(2) ,Alltrim(SuperGetMv("MV_ATFTGER",.F.,"")))
// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Forcar posicionamento no SX1              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Validação incluida para que as perguntas da rotina ATFA010
//não interfiram quando a função for chamado pela
//Classificação de compras(ATFA240)
If AllTrim(Upper(FunName())) <> "ATFA240"
	Pergunte("AFA010",.F.)
EndIf

//Carrega os paremetros passados pela execauto
IF FindFunction("AF010PerAut")
	AF010PerAut()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³N„o deixar excluir o tipo 10 caso exista o tipo 14 nem o tipo 14
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF aCols[n][nUsado+1] .and. aCols[n][nPosTipo] $ '10|14'
	If Ascan(aCols,{|x| alltrim(x[nPosTipo])=='14'}) > 0 //existe um tipo 14, não permitir
		Help(" ",1,"AFNODELT14",,STR0083+" " +STR0084+ " " +STR0085,1,0)//"Este item não pode ser excluído.""Itens de Tipo 10 só podem ser excluídos se não existirem itens de Tipo 14,""e itens de Tipo 14 não podem ser excluídos manualmente."
		lRet := .F.
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ¿
//³Validação das regras de informações por tipo de ativo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù
If lRet .and. !AF010Tipo(aCols[n][nPosTipo], n, .T.)
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validação para localizações POR / EUA            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. cPaisLoc $ "POR/EUA" .And. nPosTipo > 0 .And. nPosTpDepr > 0
	If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTipo] == "01" .And.  Empty(aCols[n][nPosTpDepr])
		HELP("",1,"AF010TPDPR")
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validação do preenchimento do campo N3_CODIND    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. nPosN3CdIn > 0 .And. nPosTpDepr > 0
	If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTpDepr] == "A" .And.  Empty(aCols[n][nPosN3CdIn])
		Help( ,1, "AF010CODIN")		//"Campo Ind.calculo (N3_CODIND) não preenchido."##"Para o tipo de depreciação cálculo por índice é necessário informar o código do índice (N3_CODIND)."
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validação para localização Colombia              ³
//³O tipo de redução de saldos deve ter cadastrados ³
//³o valor de salvamento e a vida util do bem       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "COL"
	
	If lRet .And. nPosTipo > 0 .And. aCols[n][nPosTipo] $ "50/51/52/53/54"
		For nK := 1 to Len(aCols)
			If !aCols[nK][Len(aHeader)+1] .And. nK != n .And. aCols[nK][nPosTipo] $ "50/51/52/53/54" .And. Empty(aCols[nx][nPosDtBaixa] )
				HELP("",1,"A010JADIG")
				lRet := .F.
				Exit
			EndIf
		Next nK
	EndIf
	
	If lRet .And. nPosTipo > 0 .And. nPosViUtil > 0
		If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTipo] == "51" .And. aCols[n][nPosViUtil] == 0
			HELP("",1,"AF010VDUTI")
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. nPosTipo > 0 .And. nPosSalv > 0 .And. nPosViUtil > 0
		If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTipo] == "52" .And. aCols[n][nPosViUtil] == 0
			HELP("",1,"AF010VDUTI")
			lRet := .F.
		EndIf
		
		If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTipo] == "52" .And. aCols[n][nPosSalv] == 0
			HELP("",1,"AF010NOSAL")
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. nPosTipo > 0 .And. nPosViUtil > 0
		If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTipo] == "53" .And. aCols[n][nPosViUtil] == 0
			HELP("",1,"AF010VDUTI")
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. nPosTipo > 0 .And. nPosPrdMes > 0 .And. nPosPrdAno > 0
		If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTipo] == "54" .And. (aCols[n][nPosPrdMes] == 0 .OR.  aCols[n][nPosPrdAno] == 0)
			HELP("",1,"AF010FPROD")
			lRet := .F.
		EndIf
		If lRet .and. nPosTpDepr > 0 .and. nPosPrdMes > 0 .and. nPosPrdAno >0
			If lRet .And. !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTpDepr] $ "4/5" .And. aCols[n][nPosPrdMes] > aCols[n][nPosPrdAno]
				Help( " ", 1, "AF010FPRA",, STR0028, 1, 0 ) //"Para calculo pelo método de produção de ativos a produção do periodo deve ser menor ou igual a produção prevista"
				lRet := .F.
			EndIf
		EndIf
	EndIf
	
EndIf

If cPaisLoc $ "BRA/DOM/ARG/COS"
	
	If lRet .And. nPosTpDepr > 0 .And. nPosViUtil > 0
		If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTpDepr] == "6" .And. aCols[n][nPosViUtil] == 0
			HELP("",1,"AF010VDUTI")
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. nPosTpDepr > 0 .And. nPosSalv > 0 .And. nPosViUtil > 0
		If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTpDepr] == "2" .And. (aCols[n][nPosSalv] == 0 .Or. aCols[n][nPosViUtil] == 0)
			HELP("",1,"AF010NOSAL")
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. nPosTpDepr > 0 .And. nPosViUtil > 0
		If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTpDepr] == "3" .And. aCols[n][nPosViUtil] == 0
			HELP("",1,"AF010VDUTI")
			lRet := .F.
		EndIf
	EndIf
	
	If cPaisLoc $ "ARG|BRA|COS"
		If lRet .And. nPosTpDepr > 0 .And. nPosPrdMes > 0 .And. nPosPrdAno > 0
			If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTpDepr] $ "4|5|8|9|" .And. (aCols[n][nPosPrdAno] == 0)
				HELP("",1,"AF010FPROD")		//Para calculo pelo método de produção de ativos é necessário informar o fator de produção.
				lRet := .F.
			EndIf
		EndIf
		
		If lRet .And. (nPosTpDepr > 0) .And. (nPosPrdAcm > 0) .And. (nPosVrdAcm > 0)
			If !aCols[n][Len(aHeader)+1] .And. ((aCols[n][nPosPrdAcm] > 0) .And. (aCols[n][nPosVrdAcm] == 0) .And. (aCols[n][nPosTpDepr] $ "4|5|8|9|"))
				lRet := .F.
				Help("",1,"AF010PRACM")		//"O valor da depreciação acumulada não foi informado."##"Para bens com produção acumulada é necessário informar o valor da depreciação acumulada."
			EndIf
			
			If !aCols[n][Len(aHeader)+1] .And. ((aCols[n][nPosVrdAcm] > 0) .And. (aCols[n][nPosPrdAcm] == 0) .And. (aCols[n][nPosTpDepr] $ "4|5|8|9|"))
				lRet := .F.
				Help("",1,"AF010VRACM")		//"A produção acumulada não foi informada."##"Para bens com depreciação acumulada é necessário informar a produção acumulada."
			EndIf
		EndIf
	Else
		If lRet .And. nPosTpDepr > 0 .And. nPosPrdMes > 0 .And. nPosPrdAno > 0
			If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTpDepr] $ "4/5" .And. (aCols[n][nPosPrdMes] == 0 .OR.  aCols[n][nPosPrdAno] == 0)
				HELP("",1,"AF010FPROD")
				lRet := .F.
			EndIf
			If lRet .And. !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTpDepr] $ "4/5" .And. aCols[n][nPosPrdMes] > aCols[n][nPosPrdAno]
				Help( " ", 1, "AF010FPRA",, STR0028, 1, 0 ) //"Para calculo pelo método de produção de ativos a produção do periodo deve ser menor ou igual a produção prevista"
				lRet := .F.
			EndIf
		EndIf
	EndIf
	
	If lRet .And. nPosTpDepr > 0 .And. nPosValMax > 0
		If !aCols[n][Len(aHeader)+1] .And. aCols[n][nPosTpDepr] == "7" .And. aCols[n][nPosValMax] == 0
			HELP("",1,"AF010VMXD")//Para o calculo pelo método Linear com valor maximo de depreciacao é obrigatorio o valor maximo de depreciacao
			lRet := .F.
		EndIf
	EndIf
	
EndIf


If lRet
	If !aCols[n][nUsado + 1] .And.;
		((Empty(ATFXPAcols("N3_TIPO","")) .And. n != Len(aCols)) .Or.;
		Empty(ATFXPAcols("N3_HISTOR"))) .And. !lMATA240
		Help(" ",1,"AF010VAZIO")
		lRet := .F.
	ElseIf !aCols[n][nUsado + 1] .And. Empty(ATFXPAcols("N3_CCONTAB","")) .And. !lMATA240
		Help(" ",1,"AF010CTVAZ")
		lRet := .F.
	ElseIf !aCols[n][nUsado + 1] .And. Empty(ATFXPAcols("N3_TIPO")) .AND. n == Len(aCols)
		lRet   := .T.
		lSaida := .T.
	Endif
	
	If lRet
		lRet := AtfVldCpoCfg(M->N1_GRUPO, .T., n)
	Endif
	
	If lRet
		nDepr     	:= ATFXPAcols( "N3_TXDEPR"+cMoedaAtf,0)
		cDesp   	 	:= ATFXPAcols( "N3_CDESP","")
		cCcDepr	 	:= ATFXPAcols( "N3_CCDEPR","")
		cDeprec	 	:= ATFXPAcols( "N3_CDEPREC","")
		nValOri		:= ATFXPAcols( "N3_VORIG1",0)
		nVorigAtf	:= ATFXPAcols( "N3_VORIG"+cMoedaAtf,0)
		nValAmpl		:= ATFXPAcols( "N3_AMPLIA1",0)
		
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aVorig  	:= AtfMultMoe(,,{|x| ATFXPAcols( "N3_VORIG" + Alltrim(Str(x)),0)  })
		Else
			aVorig[1]	:= ATFXPAcols( "N3_VORIG1",aVorig[1])
			aVorig[2]	:= ATFXPAcols( "N3_VORIG2",aVorig[2])
			aVorig[3]	:= ATFXPAcols( "N3_VORIG3",aVorig[3])
			aVorig[4]	:= ATFXPAcols( "N3_VORIG4",aVorig[4])
			aVorig[5]	:= ATFXPAcols( "N3_VORIG5",aVorig[5])
		Endif
		
		nValCorAcu	:= ATFXPAcols( "N3_VRCACM1",nValCorAcu)
		nValDepAcu	:= ATFXPAcols( "N3_VRDACM1",nValDepAcu)
		nDepAcmUfir := ATFXPAcols( "N3_VRDACM"+cMoedaAtf,nDepAcmUfir)
		
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aDepAcm  	:= AtfMultMoe(,,{|x| ATFXPAcols( If(x>9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)),0)  })
		Else
			aDepAcm[1]	:= ATFXPAcols( "N3_VRDACM1",aDepAcm[1])
			aDepAcm[2]	:= ATFXPAcols( "N3_VRDACM2",aDepAcm[2])
			aDepAcm[3]	:= ATFXPAcols( "N3_VRDACM3",aDepAcm[3])
			aDepAcm[4]	:= ATFXPAcols( "N3_VRDACM4",aDepAcm[4])
			aDepAcm[5]	:= ATFXPAcols( "N3_VRDACM5",aDepAcm[5])
		Endif
		
		nCorrDepAcum := ATFXPAcols( "N3_VRCDA1",nCorrDepAcum)
		dDindepr 	:= ATFXPAcols( "N3_DINDEPR",Ctod(""))
		
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValAmpl 	:= AtfMultMoe(,,{|x| ATFXPAcols( If(x>9,"N3_AMPLI","N3_AMPLIA") + Alltrim(Str(x)),0)  })
		Else
			aValAmpl[1]	:= ATFXPAcols( "N3_AMPLIA1",aValAmpl[1])
			aValAmpl[2]	:= ATFXPAcols( "N3_AMPLIA1",aValAmpl[2])
			aValAmpl[3]	:= ATFXPAcols( "N3_AMPLIA1",aValAmpl[3])
			aValAmpl[4]	:= ATFXPAcols( "N3_AMPLIA1",aValAmpl[4])
			aValAmpl[5]	:= ATFXPAcols( "N3_AMPLIA1",aValAmpl[5])
		Endif
		
		If !(cPaisLoc $ "ARG|BRA|COS")
			If !aCols[n][nUsado + 1] .And. dDindepr < M->N1_AQUISIC .And. !Empty(dDindepr)
				lRet := .F.
				Help(" ",1,"AF010DDEPR")
			EndIf
		Else
			If !aCols[n][nUsado + 1] .And. dDindepr < M->N1_AQUISIC .And. !Empty(dDindepr) .And.;
				(!SN1->(FieldPos("N1_CONSAB"))>0 .Or. (SN1->(FieldPos("N1_CONSAB"))>0 .And. M->N1_CONSAB <> "1"))
				lRet := .F.
				Help(" ",1,"AF010DDEPR")
			EndIf
		EndIf
		
		If lRet
			dExaust      := ATFXPAcols( "N3_DEXAUST",Ctod(""))
			dN3_Aquisic  := ATFXPAcols( "N3_AQUISIC",Ctod(""))
			
			If cPaisLoc$"URU|BOL" .And. ALTERA .And. aCols[n][nUsado + 1] .and.;
				Type('lAtfAuto') <> "U" .And. lAtfAuto
				
				SN4->(dbSetOrder(1))
				If SN4->(dbSeek(xFilial("SN3")+ cBase+cItem+"02"+DTOS(GetMV("MV_ULTDEPR"))))
					cSeq	:=  ATFXPAcols("N3_SEQ","")
					Do While SN4->N4_FILIAL+ SN4->N4_CBASE+ SN4->N4_ITEM == xFilial("SN3")+ cBase+cItem
						If SN4->N4_TIPO $ "02/41/42" .And. SN4->N4_OCORR == "06" .And. cSeq == SN4->N4_SEQ
							Help(" ",1, "AF010DEL")
							lRet := .F.
							Exit
						EndIf
						SN4->(dbSkip())
					EndDo
				EndIf
				
			ElseIf ALTERA .And. aCols[n][nUsado + 1] .And. ATFVDEPRAC(cBase,cItem,cTipo) // Verifica se existe movimentos do ativo exceto a inclusão
				Help(" ",1, "AF010DEL")
				lRet := .F.
			ElseIf aCols[n][nUsado + 1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso nao tenha depreciacao Linha deletada n„o precisa ser validada  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lOk := .T.
			Endif
			
			If lSaida .Or. lOk
				lRet := .T.
				
			ElseIf lRet
				
				If !empty( dExaust )
					If dDindepr > dExaust          // Inicio da deprecia‡„o n„o pode ser
						Help(" ",1,"AFA010EXA2")    // maior que a exaust„o do bem
					Endif
				Endif
				
				If ExistBlock("AF10VLR0")
					ExecBlock("AF10VLR0",.F.,.F.,{nValOri,nVorigAtf}) && Controlar Bens Valor Zerado - Inventario
				Else
					//Não permitir incluir ativo sem valor na moeda 1, independente do contepudo do parâmetro MV_ATFMOEDA 
					If nValOri == 0
						Help(" ",1,"ATFVALORUF",,STR0092,4,0)
						lRet := .F.
					EndIf
					
					If nVorigAtf == 0 .and. lRet //.and. !(ATFXPAcols("N3_TIPO","") $ cTpGerenc) // IFRS
						Help(" ",1,"ATFVALORUF",,STR0011+GetMV("MV_ATFMOEDA"),4,0) // "Moeda :"
						lRet := .F.
					EndIf
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ NÆo aceita deprecia‡Æo acumulada maior que ³
				//³ o valor original do bem.                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IF Round(((nValOri + nValCorAcu + nValAmpl) - nValDepAcu ),2) < 0.00  .and. lRet .And.;
					ACols[n][1] # "05" .and. !(M->N1_PATRIM $ cN1TipoNeg) .and. !(ACols[n][1] $ cN3TipoNeg)
					Help(" ",1,"AF010VALOR")
					lRet := .F.
				End
				If lRet
					// Procura inconsistˆncia em outras moedas
					If lRet .And. aCols[n][1] # "05" .and. !(M->N1_PATRIM $ cN1TipoNeg) .and. !(ACols[n][1] $ cN3TipoNeg)
						
						// *******************************
						// Controle de multiplas moedas  *
						// *******************************
						For nlaco := 2 to __nQuantas
							If aDepAcm[nLaco] > aVorig[nLaco]+ (nValCorAcu / &("SM2->M2_MOEDA" + AllTrim(STR(nLaco)))) + aValAmpl[nLaco]
								Help(" ",1,"AF010VALOR")
								lRet := .F.
								Exit
							Endif
						Next nLaco
					Endif
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Consiste a rela‡„o entre o valor do bem em moeda nacional e   ³
				//³ o valor do bem em moeda forte.                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lRet
					// Quando come‡ou a lei da ufir do mˆs seguinte
					If dDataBase >= ctod("01/09/94","ddmmyy")
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ AF10VLR0- Permite inclusao de bens com valor 0 (zero) ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistBlock("AF10VLR0")
							ExecBlock("AF10VLR0",.F.,.F.,{nValOri,nVorigAtf})
						Else
							If  ExistBlock("A30EMBRA")
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ A30EMBRA- Espec¡fico para EMBRAER ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If Abs((nValOri + nValCorAcu) / ExecBlock("A30EMBRA",.F.,.F.) - nVorigAtf ) > 1
									Help(" ",1,"AF010VORIG")
									lRet := .F.
								Endif
							EndIf
						EndIf
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Consistir a rela‡„o entre o valor da deprecia‡„o em moeda nacional e o  ³
				//³ valor da deprecia‡„o em moeda forte.                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				// Quando come‡ou a lei da ufir do mˆs seguinte
				If dDataBase >= ctod("01/09/94","ddmmyy") .And. lRet
					If Type("dDataAqui") != "D" .And. ExistBlock("A30EMBRA")
						If Abs((nValDepAcu + nCorrDepAcum) / (IIf(ExistBlock("A30EMBRA"),;
							ExecBlock("A30EMBRA",.F.,.F.),RecMoeda(dDataBase,cMoedaAtf))) -;
							nDepAcmUfir ) > 1
							Help(" ",1,"AF010DEPR")
							lRet := .F.
						Endif
					Endif
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se a data de in¡cio da deprecia‡„o for menor que a data         ³
				//³ do £ltimo c lculo, exigir a digita‡„o da deprecia‡„o acumulada. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				If Inclui .and. lRet .and. (dDindepr <= GetMv("MV_ULTDEPR") .And. nValDepAcu = 0 .And. nDepr # 0 .And.;
					! GetNewPar("MV_ZRADEPR",.F.))
					Help(" ",1,"AF010FALTD")
					lRet := .F.
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se a data de in¡cio da deprecia‡„o for menor que a data         ³
				//³ do £ltimo c lculo, quando o parametro MV_TIPDEPR for igual a 2, ³
				//³ o tipo do ativo for igual a "01" e for uma inclusao             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nk := 1 To Len(aHeader)
					If Trim(aHeader[nk][2]) == "N3_TIPO"
						cTipoDepr := aCols[n][nk]
					Endif
				Next nK
				If dDindepr < SuperGetMv("MV_ULTDEPR") .And. GetMv("MV_TIPDEPR") == "2" .And. cTipoDepr $ "01*10" .And. type("inclui") == "L" .And. inclui
					Help( " ", 1, "AF010DT10",, STR0012+DTOC(GetMV("MV_ULTDEPR")), 1, 0 ) //"A Data Inicial de Depreciação não pode ser menor que a data do último calculo = "
					lRet := .F.
				Endif
				If lRet
					If M->N1_PATRIM == "SAC"  // S=Patrimonio, A=Amortiza‡…o e C=Capital Social
						If !Empty( cDesp)     .or.  !Empty( cDeprec)  .or. ;
							!Empty( cCcdepr )  .or.  !Empty( nDepr )   .or. ;
							nValDepAcu # 0     .or.  nDepAcmUfir # 0   .or. ;
							nCorrDepAcum # 0
							Help(" ",1,"CTAPATRIM")
							lRet := .F.
						EndIf
					EndIf
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ BOPS 00000120962 - CENTRALIZACAO DA VALIDACAO DA CHAPA E P.E.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Inclui .and. mv_par02 == 2 .And. lRet
					lRet := AF010CHAPA(M->N1_CHAPA,MV_PAR02 == 1)
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao para tipos 10 e 13                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. nPosTpSal > 0  .And. nPosTipo > 0 .and. aCols[n,nPosTipo] $ "10|13|16|17"
	For nI := 1 To Len(aCols)
		If nI != n
			If (aCols[nI,nPosTipo] == aCols[n,nPosTipo]) .and. (aCols[nI,nPosTpSal] == aCols[n,nPosTpSal]) .and. !GDDeleted(nI,aHeader,aCols) .and. !GDDeleted(n,aHeader,aCols)
				Help( " ", 1, "AF010TP10",, STR0031, 1, 0 ) //"Tipo de Ativo e Tipo de Saldo duplicado"
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nI
EndIf

If lRet .and. nPosN3TpDp > 0 .and. nPosTipo > 0
	If Alltrim(aCols[n,nPosN3TpDp]) $ "03|04"
		If !(aCols[n,nPosTipo] $ "10|12|16|17")
			Help(" ",1,"VldDeprec",,STR0032,1,0)//"Critério de depreciação não é valido para o tipo de ativo em questão"
			lRet:= .F.
		EndIf
	EndIf
EndIf

If lRet .and. nPosTipo > 0 .and. nPosTpSal > 0 .and. FindFunction("ATFSALDEPR") .and. !aCols[n][Len(aHeader)+1]
	lRet:= ATFSALDEPR(aCols[n,nPosTipo],aCols[n,nPosTpSal])
EndIf

If lRet .and. ExistBlock("AF010LOK")
	lRet := ExecBlock("AF010LOK" ,.F.,.F.,aCols[N])
EndIf

If lRet .And. SuperGetMV("MV_PCOINTE",.F.,"2")=="1"  //se integra com pco
	lRet	:=	PcoVldLan('000154','02','ATFA010',/*lUsaLote*/,/*lDeleta*/, .T./*lVldLinGrade*/)
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ADEL ³ Autor ³ TOTVS SA              ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de exclusao de Ativos Imobilizados                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void AF010Delet(ExpC1,ExpN1)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                     ³±±
±±³          ³ ExpN1 = Numero do registro                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ADEL(cAlias,nReg,nOpc)
Local aArea := { Alias(), IndexOrd() }
Local nOpca := 0, nSavRegSX3
Local nBaixado  := 0
Local lMostra := IIF(mv_par01==1,.T.,.F.)
Local nSavRecSN3:= ""
Local nSaveSx8Len := GetSx8Len()
Local xRet		:= nOpca
Local lOk		:= .T.
Local nI 		:= 1
Local cFilSN1 	:= xFilial("SN1")
Local cFilSN3 	:= xFilial("SN3")
Local aRateio	:= {}
Local lAtfa460  := IsInCallStack("ATFA460") .or. IsInCallStack("F460DELPRV")
Local cQuery	:= ""
Local aCpoSND := {"ND_CODRESP","ND_NMRESP"} /// CAMPOS DE RESPONSAVEIS (TRBSND)
Local cNDCBASE := SND->ND_CBASE	
Local cNDITEM  := SND->ND_ITEM	

//Integração
Local lIntATFA10 		:= FindFunction("GETROTINTEG") .And. FindFunction("FwHasEAI") .And. FWHasEAI("ATFA010",.T.,,.T.)

//PRV - Verifica implementacao da Controle de Provisao
Local lProvis := If(FindFunction("AFPrvAtf"),AFPrvAtf(),.F.)
Local cChaveSNN := ""

Private cSavScrVT,cSavScrVP,cSavScrHT,cSavScrHP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTELA[0][0]
Private aGETS[0]
Private nUsado := 0, nCnt := 0

Private lTab   := .F.  //VERIFICAR NECESS WINDOWS

lCprova := .F.   //VERIFICAR NO WINDOWS SE JA COMECA COM.F.
bCampo := { |nCPO| Field(nCPO) }

//AVP
//Verifica se o AVP do ATF esta ativo
lAvpAtf := If(FindFunction("AFAvpAtf"),AFAvpAtf(),.f.)

//AVP2
//Verifica implementacao do AVP e AVP parcela
If lAvpAtf2 == NIL
	lAvpAtf2 := If(FindFunction("AFAvpAtf2"),AFAvpAtf2(),.F.)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)

IF Reccount() == 0
	lOk  := .F.
	xRet := .T.
End

If ExistBlock("AF010EXC")
	lOk:= ExecBlock("AF010EXC",.F.,.F.)
EndIf

//Não Altera bens Bloqueados
If SN1->(FieldPos("N1_STATUS")) > 0
	If SN1->N1_STATUS $ '2/3'
		Help(" ",1,"AF010BLOQ")
		lOk := .F.
	EndIf
EndIf

If FindFunction("ATFXVerPrj") .And. ATFXVerPrj(SN1->N1_CBASE,SN1->N1_ITEM, .T. ) .and. !lAtfa460 
	lOk := .F.
EndIf

//Não exclui bens relacionados a Planejamento de Aquisição.
dbSelectArea("SNN") 
cChaveSNN:=IndexKey(2)
If AllTrim(cChaveSNN) == "NN_FILIAL+NN_CODEFTV+NN_ITMEFTV+NN_CODIGO+NN_ITEM"
	dbSetOrder( 2 )
	If dbSeek(xFilial("SNN")+SN1->N1_CBASE+SN1->N1_ITEM)
		Help(" ",1,"AF010PLAT",,STR0087,1,0)	//"Este Ativo esta associado a um Planejamento de Aquisição e não pode ser excluido."
		lOk := .F.
	EndIf               
EndIf
dbSelectArea(cAlias)
//PRV
//Não exclui bens relacionados a controle de provisão
If lProvis .AND. !Empty(SN1->N1_PROVIS) .and. !lAtfa460
	Help(" ",1,"AF010PRV",,STR0072,1,0)	//'Este Ativo esta associado a controle de provisao e não pode ser excluido.'
	lOk := .F.
EndIf
     
//Não exclui bens relacionados a Base instalada (SIGATEC)
#IFDEF TOP
	If lOk .And. AliasInDic("AA3")
		cQuery := "SELECT COUNT(*) RECAA3 FROM "
		cQuery += RetSqlName("AA3") + " AA3 "
		cQuery += " WHERE "                                    
		cQuery += "AA3_FILIAL = '"+xFilial("AA3")+"' AND "
		cQuery += "AA3_CBASE = '" + SN1->N1_CBASE + "' AND "
		cQuery += "AA3.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery(cQuery)
	
		dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRBAA3",.F.,.T.)

		If TRBAA3->RECAA3 > 0
			lOk := .F.  
			Help(" ",1,"AF010BASE") // Este Ativo esta associado a base instalada, e não pode ser excluido.   
		Endif
		TRBAA3->(dbCloseArea())							
	EndIf        
#ENDIF   

If FindFunction("AFVCustEmp") .And. AFVCustEmp(SN1->N1_CBASE,SN1->N1_ITEM,.T.)
	lOk := .F.
EndIf

//-------------------------------------------------------------
// Não permite a exclusão de bens originados de transferência 
// entre filiais exceto por meio da rotina ATFA060
//-------------------------------------------------------------
If lOk .And. GetMV("MV_ATFCATR",.F.,'2') == '1'
	#IFDEF TOP
		cQuery := "SELECT * FROM "
		cQuery += RetSqlName("SN4") + " SN4 "
		cQuery += " WHERE "                                    
		cQuery += "N4_FILIAL = '"	+ XFilial("SN4")	+ "' AND "
		cQuery += "N4_CBASE = '"	+ SN1->N1_CBASE		+ "' AND "
		cQuery += "N4_ITEM = '"		+ SN1->N1_ITEM		+ "' AND "
		cQuery += "N4_OCORR = '04' AND "
		cQuery += "SN4.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery(cQuery)

		DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRBSN4",.F.,.T.)

		If TRBSN4->(!EOF()) .And. !IsInCallStack("ATFA060")
			lOk := .F.  
			Help(" ",1,"AF010ExcTra",,STR0089,1,0) //"Bem originado do processo de transferência. Na rotina de transferência, utilize a opção de cancelamento de transferência."
		Endif
		TRBSN4->(DbCloseArea())							
	#ENDIF
EndIf   

dbSelectArea("SF9")
dbSetOrder(1)
If lOk .AND. (!Empty(SN1->N1_CODCIAP) ) .AND. ( dbSeek(xFilial("SF9")+SN1->N1_CODCIAP) )
	lOk := MsgYesNo(STR0073 + SN1->N1_CODCIAP +STR0075  ,STR0074)//""O Bem possui um CIAP associado deseja Continuar a exclusão ?"
Endif

If lOk
	IF SN1->N1_FILIAL != xFilial("SN1")
		HELP(" ",1,"A000FI")
		lOk  := .F.
		xRet := .T.
	End
	
	If lOk

		If !IsInCallStack("AF060ExcAu")
			ST9->(dbSetOrder(1))
			IF ST9->(dbSeek(xFilial()+SN1->N1_CBASE))
				Help(" ",1,"AF010EXAMNT",,STR0013,1,0)//'Este Ativo esta associado a um bem cadastrado no SIGAMNT.'
			Endif
		EndIf
		
		//AVP
		//Verifica se o bem possui AVP apropriado
		//Neste caso, o bem não podera ser excluido, mas apenas baixado
		If lAvpAtf
			FNF->(dbSetOrder(4)) //FNF_FILIAL+FNF_CBASE+FNF_ITEM+FNF_TPMOV+FNF_STATUS
			IF FNF->(dbSeek(xFilial("FNF")+SN1->(N1_CBASE+N1_ITEM)+'2'+'1'))
				Help(" ",1,"AF010EXAVP",,STR0046,1,0)//'Este Ativo possui movimentos de aproppriação AVP e não poderá ser excluido.'
				lOk  := .F.
				xRet := .T.
			Endif
		Endif
		
		//AVP2 
		//Verifica se o bem foi gerado por constituição de provisão
		If Alltrim(SN1->N1_ORIGEM) == 'ATFA460' .and. !lAtfa460
			Help(" ",1,"AF010A460E",,STR0049 ,1,0) //'Este ativo foi gerado a partir do processo de constituição de provisão. Este tipo de ativo somente poderá ser cancelado a partir do processo que o gerou'
			lOk  := .F.
			xRet := .T.
		Endif		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a entrada de dados do arquivo                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Private aHeader[0],Continua
		Private CurLen, nPosAtu := 0, nPosAnt := 9999, nColAnt := 9999
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salva a integridade dos campos de Bancos de Dados            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea(cAlias)
		RegToMemory("SN1", .F.)
		
		cAlias1 := "SN3"
		
		dbSelectArea("SX2")
		dbSeek( cAlias1 )
		
		atfx3( cAlias1 , @aHeader)
		
		bCampo   := { |nCPO| Field(nCPO) }
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³       VERIFICA SE PODE SER EXCLUIDO                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Af010VldDel(cAlias1)
			While GetSx8Len() > nSaveSx8Len
				RollBackSX8()
			End
			lOk  := .F.
			xRet := nOpc
		EndIf
		
		If lOk
			dbSelectArea(cAlias1)
			nSavRecSN3 := Recno()
			If dbSeek(cFilSN1+SN1->N1_CBASE+SN1->N1_ITEM)
				nSavRecSN3 := Recno()
				While !Eof() .And. SN3->N3_FILIAL+SN3->N3_CBASE+SN3->N3_ITEM == cFilSN1+SN1->N1_CBASE+SN1->N1_ITEM
					IF Val( SN3->N3_BAIXA ) # 0
						nBaixado++
					EndIf
					nCnt++
					SN3->(dbSkip( ))
				EndDo
				dbGoto(nSavRecSn3)
			EndIf
			
			Private aCols[nCnt][Len(aHeader)+1]
			
			dbSelectArea("Sx3")
			DbSetOrder(1)
			dbSeek( cAlias1 )
			nSavRegSX3 := Recno()
			
			dbSelectArea(cAlias1)
			dbSetOrder(1)
			dbGoTo(nSavRecSN3)
			nCnt := 0
			While (cAlias1)->(!Eof()) .and. xFilial("SN3") == cFilSN3 .AND.;
				SN3->N3_FILIAL+SN3->N3_CBASE+SN3->N3_ITEM == ;
				SN1->N1_FILIAL+SN1->N1_CBASE+SN1->N1_ITEM
				
				nCnt++
				nUsado := 0
				
				For nI := 1 to Len(aHeader)
					nUsado++
					If !(Alltrim(aHeader[nI][2]) $ "N3_REC_WT|N3_ALI_WT" )
						If aHeader[nI][10] # "V"
							aCOLS[nCnt][nI] := &(cAlias1+"->"+ (aHeader[nI][2]))
						Else
							aCOLS[nCnt][nI] := CriaVar(AllTrim(aHeader[nI][2]))
						EndIf
					Else
						If aHeader[nI][2] == "N3_REC_WT"
							aCOLS[nCnt][nI] := SN3->(Recno())
						ElseIf aHeader[nI][2] == "N3_ALI_WT"
							aCOLS[nCnt][nI] :="SN3"
						EndIf
					Endif
				Next
				
				aCOLS[nCnt][nUsado+1] := .F.
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Funcao para preencher array de rateio                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If FindFunction("AFXVerRat") .And. AFXVerRat()
					If SN3->N3_RATEIO == "1" .and. !Empty(SN3->N3_CODRAT)
						AF010LoadR(aRateio,SN3->N3_CODRAT,nCnt)
					EndIf
				Endif
				dbSelectArea(cAlias1)
				dbSkip( )
			EndDo
			
			Curlen := 70-nUsado
			dbGoTo(nSavRecSN3)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³  Verifica se o registro n„o est  em uso por outra esta‡„o. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !SoftLock("SN1")
				While GetSx8Len() > nSaveSx8Len
					RollBackSX8()
				End
				lOk  := .F.
				xRet := .T.
			Endif
			If lOk
				
				PcoIniLan("000154")
				
				nOpca := AtfMod3(nReg,nOpc,,,,nSaveSx8Len)
				If nOpca == 1
					If FindFunction("AF10CanTer")
						AF10CanTer(nOpc)
					EndIf
					
					//Integração
					If lIntATFA10
						FwIntegDef("ATFA010")
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Implementada a exclusao do rateio						   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Af010DelAtu(cAlias1,,lMostra,.T.,,aRateio)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Este unlock libera o softlock instalado acima deste while. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cCadastro := STR0014  //"Atualiza‡„o de Ativos Imobilizados"
					dbSelectArea("SN1")
					MSUnlock()
				EndIf
				
				PcoFinLan("000154")
				
				Af190Trb(aCpoSND)
				Af190TrbLd(cNDCBASE,cNDITEM)
				
				If Select("TRBSND") >= 1								
					Af190GrvSND(nOpc,nOpca,cNDCBASE,cNDITEM)
				Endif
				
				xRet := nOpca
				
				dbSelectArea( aArea[1] )
				dbSetOrder( aArea[2] )
			EndIf
		EndIf
	EndIf
EndIf

Return xRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ADLAT Autor ³ TOTVS SA              ³ Data ³10.08.10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os arquivos apos a exclusao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void AF010AtuArq( )                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Af010Delet                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ADLAT(cAlias1, lCprova,lMostra,lContab,aCIAP,aRateio)
Local aArea := { Alias(), IndexOrd() }
Local cLoteAtf := LoteCont("ATF"), lPadrao := .F., cPadrao, nTotal := 0
Local nHdlPrv := 0, cArquivo
Local cTipoImob := ""
Local cTipoCorr := ""
Local aRecAtf  := {}

// *******************************
// Controle de multiplas moedas  *
// *******************************
Local aValorMoed
Local aValDepr	:= {}
Local cPadAnt	:= ""
Local lPadAnt

// Verificação da classificação de Ativo se sofre depreciação
Local lAtClDepr := .F.

//A Contabilizacao do Cancelamento da Transferencia e executado na rotina ATFA060
Local lCancTrans	:= IsInCallStack("AF060ExcAu")

Default aCIAP	:= {}
Default aRateio := {}

lCprova := IIf(lCprova == nil, .F. , lCprova)
lMostra := IIf(lMostra == nil, .F. , lMostra)
lContab := IIf(lContab == nil .Or. lCancTrans, .F. , lContab)

If  ExistBlock("AF010DEL")
	ExecBlock("AF010DEL",.F.,.F.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da Prote‡„o Via TTS                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction

dbSelectArea(cAlias1)
dbSeek( xFilial(cAlias1)+SN1->N1_CBASE+SN1->N1_ITEM )
While !EOF() .And. SN3->N3_FILIAL+SN3->N3_CBASE+SN3->N3_ITEM == xFilial(cAlias1)+SN1->N1_CBASE+SN1->N1_ITEM
	
	dbSelectArea(cAlias1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera‡„o de lancamentos Contabeis                          ³
	//³ Devera' ser gerado de acordo com o tipo de ativo cadastra-³
	//³ do.                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPadrao := AF010AQPAD(SN3->N3_TIPO,.T.)
		
	lPadrao := VerPadrao(cPadrao)
	
	If lContab
		IF lPadrao
			IF !lCprova
				lCprova := .T.
				nHdlPrv := HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
			EndIf
			nTotal += DetProva(nHdlPrv,cPadrao,"ATFA010",cLoteAtf)
		EndIf

	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Saldos do Ativo          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lAtClDepr := Iif(FindFunction("AtClssVer"), AtClssVer(SN1->N1_PATRIM), SN1->N1_PATRIM $ "NID")
	IF lAtClDepr .OR. EMPTY(SN1->N1_PATRIM)
		cTipoImob := Iif(SN3->N3_TIPO$"02,05","3","1")
		cTipoCorr := "6"
	Elseif SN1->N1_PATRIM $ "CSA"
		cTipoImob := "A"
		cTipoCorr := "O"
	Else
		cTipoImob := "B"
		cTipoCorr := "6"
	End
	
	dbSelectArea( "SN3" )
	// Pela implanta‡„o
	If ! SN3->N3_TIPO $ "07, 08, 09"
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValorMoed := AtfMultMoe("SN3","N3_VORIG")
		EndIf
		ATFSaldo(	SN3->N3_CCONTAB,SN1->N1_AQUISIC,cTipoImob, SN3->N3_VORIG1,SN3->N3_VORIG2,SN3->N3_VORIG3 ,;
		SN3->N3_VORIG4,SN3->N3_VORIG5 ,"-",,SN3->N3_SUBCCON,,SN3->N3_CLVLCON,SN3->N3_CUSTBEM,"1", aValorMoed )
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValorMoed := AtfMultMoe(,,{|x| If(x=1,SN3->N3_VRCACM1,0) })
		EndIf
		ATFSaldo(	SN3->N3_CCONTAB,SN1->N1_AQUISIC,cTipoCorr, SN3->N3_VRCACM1,0,0,0,0 ,;
		"-",,SN3->N3_SUBCCON,,SN3->N3_CLVLCON,SN3->N3_CUSTBEM,"1", aValorMoed )
	Endif
	// Pelo calculo mensal
	// *******************************
	// Controle de multiplas moedas  *
	// *******************************
	If lMultMoed
		aValorMoed := AtfMultMoe(,,{|x| If(x=1,SN3->N3_VRCACM1,0) })
	EndIf
	ATFSaldo(	SN3->N3_CCORREC,SN1->N1_AQUISIC,cTipoCorr, SN3->N3_VRCACM1,0,0,0,0 ,;
	"-",,SN3->N3_SUBCCOR,,SN3->N3_CLVLCOR,SN3->N3_CCCORR,"2", aValorMoed )
	
	lAtClDepr := Iif(FindFunction("AtClssVer"), AtClssVer(SN1->N1_PATRIM), SN1->N1_PATRIM $ "NID")
	IF lAtClDepr .OR. EMPTY(SN1->N1_PATRIM)
		// Pelo calculo mensal
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for conta de Capital social, nÆo lan‡a contra-partida da corre‡Æo monet ria. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValorMoed := AtfMultMoe("SN3","N3_VRDACM")
		EndIf
		cTipoImob := If( !SN3->N3_TIPO $ "08,09,10,12,14,16,17,50,51,52,53,54", "4", If(SN3->N3_TIPO $ "10,12,14,16,17,50,51,52,53,54","Y",If(SN3->N3_TIPO=="09","L","K")))
		ATFSaldo(	SN3->N3_CCDEPR ,SN1->N1_AQUISIC,cTipoImob, SN3->N3_VRDACM1,SN3->N3_VRDACM2,SN3->N3_VRDACM3 ,;
		SN3->N3_VRDACM4,SN3->N3_VRDACM5 ,"-",,SN3->N3_SUBCCDE,,SN3->N3_CLVLCDE,SN3->N3_CCCDEP,"4", aValorMoed )
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValorMoed := AtfMultMoe(,,{|x| if(x=1,SN3->N3_VRCDA1,0) })
		EndIf
		ATFSaldo(	SN3->N3_CDESP  ,SN1->N1_AQUISIC,"7", SN3->N3_VRCDA1,0,0,0,0 ,;
		"-",,SN3->N3_SUBCDES,,SN3->N3_CLVLDES,SN3->N3_CCCDES,"5", aValorMoed )
		// *******************************
		// Controle de multiplas moedas  *
		// *******************************
		If lMultMoed
			aValorMoed := AtfMultMoe(,,{|x| if(x=1,SN3->N3_VRCDA1,0) })
		EndIf
		ATFSaldo(	SN3->N3_CCDEPR ,SN1->N1_AQUISIC,"7", SN3->N3_VRCDA1,0,0,0,0 ,;
		"-",,SN3->N3_SUBCCDE,,SN3->N3_CLVLCDE,SN3->N3_CCCDEP,"4", aValorMoed )     
		
	End
	//Acrescentado Por Fernando Radu Muscalu em 08/06/11
	If SN3->(FieldPos("N3_CRIDEPR")) > 0 .And. FindFunction("AFXVerRat") .And. AFXVerRat()
		
		If Alltrim(SN3->N3_CRIDEPR) == "03" .AND. Alltrim(SN3->N3_RATEIO) == "1" .AND. !Empty(SN3->N3_CODRAT)
			
			aValDepr := AtfMultMoe(,,{|x| SN3->&( If( x > 9,"N3_VRDAC","N3_VRDACM") + Alltrim(Str(x)) ) })
			
			If nHdlPrv == 0
				If lContabiliza .AND. VerPadrao("828") //ESTORNO CALCULO DE DEPRECIACAO: RATEIO DE DESPESAS
					nHdlPrv := 	HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
				Endif
			Endif
			
			ATFRTMOV(	SN3->N3_FILIAL,;
			SN3->N3_CBASE,;
			SN3->N3_ITEM,;
			SN3->N3_TIPO,;
			SN3->N3_SEQ,;
			SN4->N4_DATA,;
			SN4->N4_IDMOV,;
			aValDepr,;
			lContabiliza,;
			"2",;
			nHdlPrv,;
			cLoteATF,;
			@nTotal )
			
			If nTotal > 0
				lCprova := .T.
			Endif
			
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta Registro Movimenta‡„o      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SN4")
	SN4->(DbSetOrder(1))
	dbSeek(xFilial("SN4")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO)
	cChave := xFilial("SN4")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO
	While !Eof() .And. SN4->N4_FILIAL+SN4->N4_CBASE+SN4->N4_ITEM+SN4->N4_TIPO == cChave
	
		If SN4->N4_OCORR == "09"
	        nRecno := SN4->(Recno())
			Af251DelSn4(xFilial("SN4")+SN4->N4_CBASE+SN4->N4_ITEM+SN4->N4_TIPO+DtoS(SN4->N4_DATA), SN4->N4_CODBAIX,, { "09", "", "" },.T.)
        	DbGoTo(nRecno)
   		Else
			Reclock("SN4",.F.,.T.)
			dbDelete()
			FkCommit()
   		EndIf
		
		//grava em array os recnos utilizados para integracao com PCO
		Pco_aRecno(aRecAtf, "SN4", 3)  //exclusao		
		dbSkip()
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta Descricoes Analiticas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SN2")
	dbSeek( xFilial("SN2")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO )
	cChave := xFilial("SN2")+SN3->N3_CBASE+SN3->N3_ITEM+SN3->N3_TIPO
	While !Eof() .and. SN2->N2_FILIAL+SN2->N2_CBASE+SN2->N2_ITEM+SN2->N2_TIPO == cChave
		Reclock("SN2" ,.F.,.T.)
		dbDelete()
		FkCommit()
		dbSkip()
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui apontamento de estimativa inicial de produção	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc $ "ARG|BRA|COS"
		If AliasInDic("FNA")
			dbSelectArea("FNA")
			dbSetOrder(2)		//FNA_FILIAL+FNA_CBASE+FNA_ITEM+FNA_TIPO+FNA_SEQ+FNA_SEQREA+FNA_TPSALD+DTOS(FNA_DATA)
			dbGoTop()
			If FNA->(MsSeek(xFilial("FNA")+SN3->(N3_CBASE+N3_ITEM+N3_TIPO+N3_SEQ+N3_SEQREAV+N3_TPSALDO)))
				While FNA->(!EoF()) .And.;
					FNA->(FNA_FILIAL+FNA_CBASE+FNA_ITEM+FNA_TIPO+FNA_SEQ+FNA_SEQREA+FNA_TPSALD) == SN3->(N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_SEQ+N3_SEQREAV+N3_TPSALDO)
					RecLock("FNA",.F.)
					
					//Salva o LP anterior
					cPadAnt := cPadrao
					lPadAnt := lPadrao
					
					Do Case
						Case FNA->FNA_OCORR == "P0"
							cPadrao := "875"		//Estorno de apontamento de estimativa de produção
						Case FNA->FNA_OCORR == "P1"
							cPadrao := "876"		//Estorno de apontamento de revisão de estimativa de produção
						Case FNA->FNA_OCORR == "P2"
							cPadrao := "877"		//Estorno de apontamento de produção
						Case FNA->FNA_OCORR == "P3"
							cPadrao := "878"		//Estorno de apontamento de encerramento de produção
						Case FNA->FNA_OCORR == "P4"
							cPadrao := "879"		//Estorno de apontamento de complemento de produção
					EndCase
					
					lPadrao := VerPadrao(cPadrao)
					
					If ValType(nHdlPrv) != "N" .Or. nHdlPrv <= 0
						nHdlPrv := HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
					EndIf
					
					If lPadrao
						nTotal += DetProva(nHdlPrv,cPadrao,"ATFA010",cLoteAtf)
					EndIf
					
					//Restaura o LP anterior
					cPadrao := cPadAnt
					lPadrao := lPadAnt
					
					dbDelete()
					MsUnlock()
					FNA->(dbSkip())
				EndDo
			EndIf
		EndIf
	EndIf
	
	If FindFunction("AFXVerRat") .And. AFXVerRat()
		If SN3->N3_RATEIO == "1"
			//alterado por Fernando Radu Muscalu em 01/11/2011
			//Estava gerando duplicidades de rateios no array aRateio
			If aScan(aRateio,{|x| alltrim(x[1]) == alltrim(SN3->N3_CODRAT) }) == 0
				aAdd(aRateio,{SN3->N3_CODRAT})
			Endif
		Endif
	EndIf
	//AVP
	//Verifica se o bem possui AVP constituido
	//Neste caso, o bem podera ser excluido
	If lAvpAtf .and. SN3->N3_TIPO == '14'
		FNF->(DbSetOrder(4)) //FNF_FILIAL+FNF_CBASE+FNF_ITEM+FNF_TPMOV+FNF_STATUS
		If FNF->(DbSeek(XFilial("FNF")+SN1->(N1_CBASE+N1_ITEM)+'1'))

			While !(FNF->(EOF())) .AND. FNF->(FNF_FILIAL+FNF_CBASE+FNF_ITEM) == ;
				XFilial("FNF")+SN1->(N1_CBASE+N1_ITEM)

				If FNF->FNF_TPMOV == '1' //Exclusao de Constituicao
					RecLock("FNF",.F.)
					//Movimento de constituicao ativo e contabilizado
					If FNF->FNF_STATUS == '1' .and. !Empty(FNF->FNF_DTCONT)

						//Salva o LP anterior
						cPadAnt := cPadrao
						lPadAnt := lPadrao

						cPadrao	:= "867" //Estorno de constituição de AVP
						lPadrao 	:= VerPadrao(cPadrao)

						If ValType(nHdlPrv) != "N" .Or. nHdlPrv <= 0
							nHdlPrv := HeadProva(cLoteAtf,"ATFA010",Substr(cUsername,1,6),@cArquivo)
							lCprova := .T.
							lHeader := .T.
						EndIf

						If lPadrao
							nTotal += DetProva(nHdlPrv,cPadrao,"ATFA010",cLoteAtf)
						EndIf

						//Restaura o LP anterior
						cPadrao := cPadAnt
						lPadrao := lPadAnt

					Endif

					cBaseAVP    := FNF->FNF_CBASE
					cItemAVP    := FNF->FNF_ITEM
					cTpSLDAVP   := FNF->FNF_TPSALD

					//Excluo o registro
					FNF->(dbDelete())
					FNF->(MsUnlock())

					AFGrvPrjAvp(cBaseAVP,cItemAVP,'10',cTpSLDAVP)

				ElseIf FNF->FNF_TPMOV $ '9|A' //Exclusao de Ajuste de AVP por Revisão
					RecLock("FNF",.F.)
					FNF->(DbDelete())
					FNF->(MsUnlock())
				EndIf

			FNF->(DbSkip())
			EndDo
		Endif
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta Ativos Imobilizados        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SN3" )
	RecLock( "SN3" ,.F.,.T.)
	dbDelete()
	FkCommit()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui a amarracao com os conhecimentos SN3 - LAUDO          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsDocument( Alias(), RecNo(), 2, , 3 )
	
	//grava em array os recnos utilizados para integracao com PCO
	Pco_aRecno(aRecAtf, "SN3", 3)  //inclusao
	
	dbSeek( xFilial("SN1")+SN1->N1_CBASE+SN1->N1_ITEM )
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta Rateio			          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc $ "ARG|BRA|COS" .AND. FindFunction("AF011DEL") .and. len(aRateio) > 0
	If !AF011DEL(aRateio,.T.)//AF011GRAVA(5, aRateio) //mudar para a chamada da funcao - AF011DEL(aRateio,.t.)
		Help(" ",1,"AF010AEEXR",,STR0062,1,0) //"Erro ao excluir rateio"
	EndIf
	
	aRateio := {}
Endif
IF lCProva .And. lContab .And. nTotal > 0
	RodaProva(nHdlPrv,nTotal)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lancamento Contabil                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cA100Incl(cArquivo,nHdlPrv,3,cLoteAtf,lMostra,.F.)
End

//	IF nCnt != 0
// ****************** CIAP *********************
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Cadastro do CIAP                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( !Empty(SN1->N1_CODCIAP) )
	dbSelectArea("SF9")
	dbSetOrder(1)
	If ( dbSeek(xFilial("SF9")+SN1->N1_CODCIAP) )
		RecLock("SF9")
		SF9->F9_ICMIMOB -= SN1->N1_ICMSAPR
	EndIf
EndIf
AADD(aCIAP,{SN1->N1_CODCIAP})
// ****************** CIAP *********************

//AVP2
//Excluo os bens de provisao relacionados ao bem de orcamento com AVP parcela
dbSelectArea( "SN1" )
If Type("lAvpAtf2")=="L" .and. lAvpAtf2 .and. SN1->N1_TPAVP == '2' .AND. SN1->N1_PATRIM = 'O'
	AF010CANPrv(SN1->N1_CBASE,SN1->N1_ITEM)
Endif

dbSelectArea( "SN1" )
RecLock( "SN1", .F., .T.)
dbDelete( )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exclui a amarracao com os conhecimentos SN1                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsDocument( Alias(), RecNo(), 2, , 3 )

//grava em array os recnos utilizados para integracao com PCO
Pco_aRecno(aRecAtf, "SN1", 3)  //exclusao

//	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Final  da Prote‡„o Via TTS                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
End Transaction

//integracao com modulo de planejamento e controle orcamentario
If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"
	Atf_IntPco(aRecAtf)
EndIf

dbSelectArea( aArea[1] )
dbSetOrder( aArea[2] )
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010AVLDL³ Autor ³ Alice Y Yamamoto      ³ Data ³26.01.99  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o Ativo pode ser excluido                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void AF010Delet() / Mata100 -> Intergracao com compras       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Af010Delet ()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010AVLDL(cAlias1, lCompra)
Local aArea := { Alias(), IndexOrd() }
Local lREt := .T.
Local nCont := 0
Local nBaixado := 0
Local nSavRecSN3
Local lOk := .F.
Local aAreaSN4 := SN4->(GetArea())
Local lTemDeprec :=  .F.
//Data de Bloqueio da Movimentação - MV_ATFBLQM
Local dDataBloq := GetNewPar("MV_ATFBLQM",CTOD(""))

If ExistBlock("F010VldDel")
	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Este PE sera executado em substituicao a rotina de validacao³
	//³da exclusao do ativo. Devera retornar .T. para prosseguir a ³
	//³exclusao, ou .F. caso contrario.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	lRet := ExecBlock("F010VldDel",.F.,.F.,{cAlias1, lCompra})
	
Else
	If FindFunction("NGINTIMOBIL") .And. !IsInCallStack("AF060CaTra")
		lRet := NGINTIMOBIL(SN1->N1_CBASE,SN1->N1_ITEM,.T.) // INTEGRACAO NG - VERIFICA SE EXISTE O REGISTRO NAS TABELAS DA NG
	Endif
	If lRet
		lCompra := IIf(lCompra = Nil,.F.,lCompra)
		dbSelectArea(cAlias1)
		dbSetOrder( 1 )
		
		If dbSeek(xFilial("SN1")+SN1->N1_CBASE+SN1->N1_ITEM)
			nSavRecSN3 := Recno()
			// Se houver depreciacao acumulada ou
			// o bem estiver baixado, nao permite a exclusao.
			lTemDeprec := !Empty( SN1->N1_BAIXA) .Or. IIf(SN3->N3_VRDACM1 != 0,ATFVDEPRAC(SN3->N3_CBASE, SN3->N3_ITEM),.F.)
			//---------------------------------------------------------------------------------------------------------------
			// Caso seja a rotina de cancelamento de transferência, permite, pois a query avalia se o bem já veio depreciado
			// e nao sofreu depreciações na filial destino, permitindo a exclusão e retorno pra filial origem
			//----------------------------------------------------------------------------------------------------------------
			If lTemDeprec .And. !IsInCallStack("AF060CaTra")
				Help(" ",1, "AF010DEL")
				lRet := .F.
			EndIf
			If !Empty(dDataBloq) .AND. (SN1->N1_AQUISIC <= dDataBloq)
				Help(" ",1,"AF010ABLQM",,STR0019 + DTOC(dDataBloq) ,1,0) //"A data de aquisição do bem é igual ou menor que a data de bloqueio de movimentação : "
				lRet := .F.
			EndIf
			If lRet
				While !Eof() .And. XFILIAL("SN3")+SN3->N3_CBASE+SN3->N3_ITEM == XFILIAL("SN1")+SN1->N1_CBASE+SN1->N1_ITEM
					IF Val( SN3->N3_BAIXA ) # 0
						nBaixado++
					EndIf
					nCont++
					SN3->(dbSkip( ))
				EndDo
				SN3->(dbGoto(nSavRecSN3))
				If nCont == 0
					HELP(" ",1,"AF010NITEM")
					lRet := .F.
				EndIf
				If lRet
					If lCompra .And. !Empty(SN3->N3_CCONTAB)
						Help("  ",1,"AF240CLASS")
						lRet := .F.
						lOk  := .T.
					EndIf		
					dbSelectArea(cAlias1)
					dbSetOrder(1)
					dbGoto(nSavRecSn3)
				EndIf
			EndIf
		EndIf
		If lRet .Or. lOk
			dbSelectArea( aArea[1] )
			dbSetOrder( aArea[2] )
		EndIf
	EndIf
EndIf
//Não Excluir Bem Efetivado pela Rotina ATFA310 se o campo N1_ORIGEM igual "ATFA310" e N1_STATUS = '0' e Rotina que chamou se for diferente de "A310GRVATF"
If lRet .And. SN1->(FieldPos("N1_STATUS")) > 0 .And.  SN1->N1_STATUS = '0'
	If Alltrim(SN1->N1_ORIGEM) == 'ATFA310' 
	    If !IsInCallStack("A310GRVATF") 
			Help(" ",1,"AF010EPA",,STR0029,1,0)	//'Bem planejado somente poderá ser excluido através do estorno da efetivação na rotina de planejamento de ativo (ATFA310)'
			lRet := .F.
		Endif
	EndIf
EndIf
RestArea(aAreaSN4)
Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010AGRP ³ Autor ³ TOTVS SA              ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche entidades contabeis no bem de acordo com grupo [SNG]³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010AGRP(cEntidade)

Local cRetorno := ""
Local lErr	:= .F.
Local lSemIndice
Local nOrdem
Local lAtfa240 := Alltrim(FunName()) == "ATFA240"

If Type("M->N1_GRUPO") <> "U"
	lSemIndice := Upper( SubStr(SN3->(IndexKey()),1,26) ) <> "N3_FILIAL+N3_CBASE+N3_ITEM"
	If lSemIndice
		nOrdem := SN3->( IndexOrd() )
		SN3->( DbSetOrder(1) )
	EndIf
	If lAtfa240
		// Na rotina de classificacao, pesquisa o SN3 pelos dados do SN1, pois se o codigo foi alterado em tela,
		// este ainda nao foi gravado na tabela SN3 e consequentemente o registro nao eh encontrado
		SN3->(MsSeek(xFilial("SN3")+SN1->(N1_CBASE+N1_ITEM)))
	Else
		SN3->(MsSeek(xFilial("SN3")+M->(N1_CBASE+N1_ITEM)))
	Endif
	If ! Empty(M->N1_GRUPO)
		If SNG->NG_GRUPO <> M->N1_GRUPO
			SNG->(DbSeek(xFilial("SNG") + M->N1_GRUPO))
		Endif
		If SNG->(FieldPos("NG_" + Subs(cEntidade, 4))) > 0
			If Empty(&("SN3->N3_" + Subs(cEntidade, 4))) .OR. lCopia
				cRetorno := &("SNG->NG_" + Subs(cEntidade, 4))
			Else
				cRetorno := &("SN3->N3_" + Subs(cEntidade, 4))
			Endif
		Else
			lErr := .T.
		Endif
	else
		If cEntidade <> nil .and. TamSX3(cEntidade)[3] == "N"
			cRetorno := 0
		EndIf
	Endif
	If lSemIndice
		SN3->( DbSetOrder(nOrdem) )
	EndIf
Else
	If SNG->(FieldPos("NG_" + Subs(cEntidade, 4))) <> 0
		cRetorno := &("SN3->" + cEntidade)
	Else
		lErr := .T.
	Endif
	
   If cEntidade  == "N3_VMXDEPR" // Ajuste para evitar error log ao preencher o campo NG_VMXDEPR
		cRetorno := .T.
	EndIf  
Endif

// Alterado, caso nao exista o campo, o gatilho irá retornar em branco 

Return cRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010ACALC  ³ Autor ³ TOTVS SA              ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula o valor atual do bem adquirido antes de 01/01/96     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ACALC()
Local aFator := {}
Local cDbf  := "ATFCOE"+GetDBExtension()
Local nIndice := 1
Local nX
Local aStru

If !File(cDbf)
	// 01/01/1938 A 31/12/1977
	AAdd(aFator,	{Ctod("31/12/1938"),  0.0693 });AAdd(aFator, {Ctod("31/12/1939"),  0.0732 })
	AAdd(aFator,	{Ctod("31/12/1940"),  0.0777 });AAdd(aFator, {Ctod("31/12/1941"),  0.0854 })
	AAdd(aFator,	{Ctod("31/12/1942"),  0.1053 });AAdd(aFator, {Ctod("31/12/1943"),  0.1220 })
	AAdd(aFator,	{Ctod("31/12/1944"),  0.1398 });AAdd(aFator, {Ctod("31/12/1945"),  0.1636 })
	AAdd(aFator,	{Ctod("31/12/1946"),  0.1876 });AAdd(aFator, {Ctod("31/12/1947"),  0.2024 })
	AAdd(aFator,	{Ctod("31/12/1948"),  0.2136 });AAdd(aFator, {Ctod("31/12/1949"),  0.2331 })
	AAdd(aFator,	{Ctod("31/12/1950"),  0.2652 });AAdd(aFator, {Ctod("31/12/1951"),  0.3204 })
	AAdd(aFator,	{Ctod("31/12/1952"),  0.3495 });AAdd(aFator, {Ctod("31/12/1953"),  0.4046 })
	AAdd(aFator,	{Ctod("31/12/1954"),  0.5124 });AAdd(aFator, {Ctod("31/12/1955"),  0.5916 })
	AAdd(aFator,	{Ctod("31/12/1956"),  0.6990 });AAdd(aFator, {Ctod("31/12/1957"),  0.7688 })
	AAdd(aFator,	{Ctod("31/12/1958"),  0.9046 });AAdd(aFator, {Ctod("31/12/1959"),  1.2407 })
	AAdd(aFator,	{Ctod("31/12/1960"),  1.6349 });AAdd(aFator, {Ctod("31/12/1961"),  2.2616 })
	AAdd(aFator,	{Ctod("31/12/1962"),  3.4965 });AAdd(aFator, {Ctod("31/12/1963"),  7.7040 })
	AAdd(aFator,	{Ctod("31/12/1964"), 13.3872 });AAdd(aFator, {Ctod("31/12/1965"), 16.3000 })
	AAdd(aFator,	{Ctod("31/12/1966"), 22.6900 });AAdd(aFator, {Ctod("31/12/1967"), 27.9600 })
	AAdd(aFator,	{Ctod("31/12/1968"), 34.9500 });AAdd(aFator, {Ctod("31/12/1969"), 41.4200 })
	AAdd(aFator,	{Ctod("31/12/1970"), 49.5400 });AAdd(aFator, {Ctod("31/12/1971"), 60.7700 })
	AAdd(aFator,	{Ctod("31/12/1972"), 70.0700 });AAdd(aFator, {Ctod("31/12/1973"), 79.0700 })
	AAdd(aFator,	{Ctod("31/12/1974"),105.4100 });AAdd(aFator, {Ctod("31/12/1975"),130.9300 })
	AAdd(aFator,	{Ctod("31/12/1976"),179.6800 });AAdd(aFator, {Ctod("31/03/1977"),187.0000 })
	AAdd(aFator,	{Ctod("30/06/1977"),200.7300 });AAdd(aFator, {Ctod("30/09/1977"),219.1100 })
	AAdd(aFator,	{Ctod("31/12/1977"),230.4000 })
	
	// 01/01/1978 a 31/01/1989
	AAdd(aFator,	{Ctod("31/01/1978"),238.3200 });AAdd(aFator, {Ctod("28/02/1978"),243.3500 })
	AAdd(aFator,	{Ctod("31/03/1978"),248.9900 });AAdd(aFator, {Ctod("30/04/1978"),255.4100 })
	AAdd(aFator,	{Ctod("31/05/1978"),262.8700 });AAdd(aFator, {Ctod("30/06/1978"),270.8800 })
	AAdd(aFator,	{Ctod("31/07/1978"),279.0400 });AAdd(aFator, {Ctod("31/08/1978"),287.5800 })
	AAdd(aFator,	{Ctod("30/09/1978"),295.5700 });AAdd(aFator, {Ctod("31/10/1978"),303.2900 })
	AAdd(aFator,	{Ctod("30/11/1978"),310.4900 });AAdd(aFator, {Ctod("31/12/1978"),318.4400 })
	AAdd(aFator,	{Ctod("31/01/1979"),326.8200 });AAdd(aFator, {Ctod("28/02/1979"),334.2000 })
	AAdd(aFator,	{Ctod("31/03/1979"),341.9700 });AAdd(aFator, {Ctod("30/04/1979"),350.5100 })
	AAdd(aFator,	{Ctod("31/05/1979"),363.6400 });AAdd(aFator, {Ctod("30/06/1979"),377.5400 })
	AAdd(aFator,	{Ctod("31/07/1979"),390.1000 });AAdd(aFator, {Ctod("31/08/1979"),400.7100 })
	AAdd(aFator,	{Ctod("30/09/1979"),412.2400 });AAdd(aFator, {Ctod("31/10/1979"),428.8000 })
	AAdd(aFator,	{Ctod("30/11/1979"),448.4700 });AAdd(aFator, {Ctod("31/12/1979"),468.7100 })
	AAdd(aFator,	{Ctod("31/01/1980"),487.8300 });AAdd(aFator, {Ctod("29/02/1980"),508.3300 })
	AAdd(aFator,	{Ctod("31/03/1980"),527.1400 });AAdd(aFator, {Ctod("30/04/1980"),549.6400 })
	AAdd(aFator,	{Ctod("31/05/1980"),566.8600 });AAdd(aFator, {Ctod("30/06/1980"),586.1300 })
	AAdd(aFator,	{Ctod("31/07/1980"),604.8900 });AAdd(aFator, {Ctod("31/08/1980"),624.2500 })
	AAdd(aFator,	{Ctod("30/09/1980"),644.2300 });AAdd(aFator, {Ctod("31/10/1980"),663.5600 })
	AAdd(aFator,	{Ctod("30/11/1980"),684.7900 });AAdd(aFator, {Ctod("31/12/1980"),706.7000 })
	AAdd(aFator,	{Ctod("31/01/1981"),738.5000 });AAdd(aFator, {Ctod("28/02/1981"),775.4300 })
	AAdd(aFator,	{Ctod("31/03/1981"),825.8300 });AAdd(aFator, {Ctod("30/04/1981"),877.8600 })
	AAdd(aFator,	{Ctod("31/05/1981"),930.5600 });AAdd(aFator, {Ctod("30/06/1981"),986.3600 })
	AAdd(aFator,	{Ctod("31/07/1981"),1045.5400});AAdd(aFator, {Ctod("31/08/1981"),1108.2700})
	AAdd(aFator,	{Ctod("30/09/1981"),1172.5500});AAdd(aFator, {Ctod("31/10/1981"),1239.3900})
	AAdd(aFator,	{Ctod("30/11/1981"),1310.0400});AAdd(aFator, {Ctod("31/12/1981"),1382.0900})
	AAdd(aFator,	{Ctod("31/01/1982"),1453.9600});AAdd(aFator, {Ctod("28/02/1982"),1526.6600})
	AAdd(aFator,	{Ctod("31/03/1982"),1602.9900});AAdd(aFator, {Ctod("30/04/1982"),1683.1400})
	AAdd(aFator,	{Ctod("31/05/1982"),1775.7100});AAdd(aFator, {Ctod("30/06/1982"),1873.3700})
	AAdd(aFator,	{Ctod("31/07/1982"),1976.4100});AAdd(aFator, {Ctod("31/08/1982"),2094.9900})
	AAdd(aFator,	{Ctod("30/09/1982"),2241.6400});AAdd(aFator, {Ctod("31/10/1982"),2398.5500})
	AAdd(aFator,	{Ctod("30/11/1982"),2566.4500});AAdd(aFator, {Ctod("31/12/1982"),2733.2700})
	AAdd(aFator,	{Ctod("31/01/1983"),2910.9300});AAdd(aFator, {Ctod("28/02/1983"),3085.5900})
	AAdd(aFator,	{Ctod("31/03/1983"),3292.3200});AAdd(aFator, {Ctod("30/04/1983"),3588.6300})
	AAdd(aFator,	{Ctod("31/05/1983"),3911.6100});AAdd(aFator, {Ctod("30/06/1983"),4224.5400})
	AAdd(aFator,	{Ctod("31/07/1983"),4554.0500});AAdd(aFator, {Ctod("31/08/1983"),4963.9100})
	AAdd(aFator,	{Ctod("30/09/1983"),5385.8400});AAdd(aFator, {Ctod("31/10/1983"),5897.4900})
	AAdd(aFator,	{Ctod("30/11/1983"),6469.5500});AAdd(aFator, {Ctod("31/12/1983"),7012.9900})
	AAdd(aFator,	{Ctod("31/01/1984"),7545.9800});AAdd(aFator, {Ctod("29/02/1984"),8285.4900})
	AAdd(aFator,	{Ctod("31/03/1984"),9304.6100});AAdd(aFator, {Ctod("30/04/1984"),10235.0700})
	AAdd(aFator,	{Ctod("31/05/1984"),11145.9900});AAdd(aFator, {Ctod("30/06/1984"),12137.9800})
	AAdd(aFator,	{Ctod("31/07/1984"),13254.6700});AAdd(aFator, {Ctod("31/08/1984"),14619.9000})
	AAdd(aFator,	{Ctod("30/09/1984"),16619.6100});AAdd(aFator, {Ctod("31/10/1984"),17867.0000})
	AAdd(aFator,	{Ctod("30/11/1984"),20118.7100});AAdd(aFator, {Ctod("31/12/1984"),22110.4600})
	AAdd(aFator,	{Ctod("31/01/1985"),24432.0600});AAdd(aFator, {Ctod("28/02/1985"),27510.5000})
	AAdd(aFator,	{Ctod("31/03/1985"),30316.5700});AAdd(aFator, {Ctod("30/04/1985"),34166.7700})
	AAdd(aFator,	{Ctod("31/05/1985"),38208.4600});AAdd(aFator, {Ctod("30/06/1985"),42031.5600})
	AAdd(aFator,	{Ctod("31/07/1985"),45901.9100});AAdd(aFator, {Ctod("31/08/1985"),49396.8800})
	AAdd(aFator,	{Ctod("30/09/1985"),53437.4000});AAdd(aFator, {Ctod("31/10/1985"),58300.2000})
	AAdd(aFator,	{Ctod("30/11/1985"),63547.2200});AAdd(aFator, {Ctod("31/12/1985"),70613.6700})
	AAdd(aFator,	{Ctod("31/01/1986"),80047.6600});AAdd(aFator, {Ctod("28/02/1986"),93039.4000})
	AAdd(aFator,	{Ctod("31/03/1986"),   99.3900});AAdd(aFator, {Ctod("30/04/1986"),  100.1600})
	AAdd(aFator,	{Ctod("31/05/1986"),  101.5700});AAdd(aFator, {Ctod("30/06/1986"),  102.8600})
	AAdd(aFator,	{Ctod("31/07/1986"),  104.0800});AAdd(aFator, {Ctod("31/08/1986"),  105.8300})
	AAdd(aFator,	{Ctod("30/09/1985"),  107.6500});AAdd(aFator, {Ctod("31/10/1986"),  109.7000})
	AAdd(aFator,	{Ctod("30/11/1986"),  113.3000});AAdd(aFator, {Ctod("31/12/1986"),  119.4900})
	AAdd(aFator,	{Ctod("31/01/1987"),  129.8700});AAdd(aFator, {Ctod("28/02/1987"),  151.8200})
	AAdd(aFator,	{Ctod("31/03/1987"),  181.6100});AAdd(aFator, {Ctod("30/04/1987"),  207.9700})
	AAdd(aFator,	{Ctod("31/05/1987"),  251.5600});AAdd(aFator, {Ctod("30/06/1987"),  310.5300})
	AAdd(aFator,	{Ctod("31/07/1987"),  366.4900});AAdd(aFator, {Ctod("31/08/1987"),  377.6700})
	AAdd(aFator,	{Ctod("30/09/1987"),  401.6900});AAdd(aFator, {Ctod("31/10/1987"),  424.5100})
	AAdd(aFator,	{Ctod("30/11/1987"),  463.4800});AAdd(aFator, {Ctod("31/12/1987"),  522.9900})
	AAdd(aFator,	{Ctod("31/01/1988"),  596.9400});AAdd(aFator, {Ctod("29/02/1988"),  695.5000})
	AAdd(aFator,	{Ctod("31/03/1988"),  820.4200});AAdd(aFator, {Ctod("30/04/1988"),  951.7700})
	AAdd(aFator,	{Ctod("31/05/1988"), 1135.2700});AAdd(aFator, {Ctod("30/06/1988"), 1137.1200})
	AAdd(aFator,	{Ctod("31/07/1988"), 1598.2600});AAdd(aFator, {Ctod("31/08/1988"), 1982.4800})
	AAdd(aFator,	{Ctod("30/09/1988"), 2392.0600});AAdd(aFator, {Ctod("31/10/1988"), 2966.3900})
	AAdd(aFator,	{Ctod("30/11/1988"), 3774.7300});AAdd(aFator, {Ctod("31/12/1988"), 4790.8900})
	// Jan. a Jul/1989
	AAdd(aFator,	{Ctod("31/01/1989"), 6170.1900});AAdd(aFator, {Ctod("28/02/1989"),    1.0000})
	AAdd(aFator,	{Ctod("31/03/1989"),    1.0360});AAdd(aFator, {Ctod("30/04/1989"),    1.0991})
	AAdd(aFator,	{Ctod("31/05/1989"),    1.1794});AAdd(aFator, {Ctod("30/06/1989"),    1.2966})
	
	// Jul/1989 a 31/01/1991
	Aadd(aFator,{Ctod("03/07/89"),1.618600});    Aadd(aFator,{Ctod("04/07/89"),1.635800})
	Aadd(aFator,{Ctod("05/07/89"),1.653200});    Aadd(aFator,{Ctod("06/07/89"),1.670700})
	Aadd(aFator,{Ctod("07/07/89"),1.688500});    Aadd(aFator,{Ctod("10/07/89"),1.707700})
	Aadd(aFator,{Ctod("11/07/89"),1.727200});    Aadd(aFator,{Ctod("12/07/89"),1.746900})
	Aadd(aFator,{Ctod("13/07/89"),1.767800});    Aadd(aFator,{Ctod("14/07/89"),1.789000})
	Aadd(aFator,{Ctod("17/07/89"),1.810400});    Aadd(aFator,{Ctod("18/07/89"),1.832100})
	Aadd(aFator,{Ctod("19/07/89"),1.854100});    Aadd(aFator,{Ctod("20/07/89"),1.876300})
	Aadd(aFator,{Ctod("21/07/89"),1.898700});    Aadd(aFator,{Ctod("24/07/89"),1.921500})
	Aadd(aFator,{Ctod("25/07/89"),1.944500});    Aadd(aFator,{Ctod("26/07/89"),1.970900})
	Aadd(aFator,{Ctod("27/07/89"),1.997600});    Aadd(aFator,{Ctod("28/07/89"),2.024700})
	Aadd(aFator,{Ctod("31/07/89"),2.054100});    Aadd(aFator,{Ctod("01/08/89"),2.084200})
	Aadd(aFator,{Ctod("02/08/89"),2.106300});    Aadd(aFator,{Ctod("03/08/89"),2.128700})
	Aadd(aFator,{Ctod("04/08/89"),2.151300});    Aadd(aFator,{Ctod("07/08/89"),2.174100})
	Aadd(aFator,{Ctod("08/08/89"),2.197200});    Aadd(aFator,{Ctod("09/08/89"),2.220500})
	Aadd(aFator,{Ctod("10/08/89"),2.244100});    Aadd(aFator,{Ctod("11/08/89"),2.267900})
	Aadd(aFator,{Ctod("14/08/89"),2.293600});    Aadd(aFator,{Ctod("15/08/89"),2.319500})
	Aadd(aFator,{Ctod("16/08/89"),2.345700});    Aadd(aFator,{Ctod("17/08/89"),2.372200})
	Aadd(aFator,{Ctod("18/08/89"),2.399000});    Aadd(aFator,{Ctod("21/08/89"),2.426900})
	Aadd(aFator,{Ctod("22/08/89"),2.455100});    Aadd(aFator,{Ctod("23/08/89"),2.483600})
	Aadd(aFator,{Ctod("24/08/89"),2.512500});    Aadd(aFator,{Ctod("25/08/89"),2.541600})
	Aadd(aFator,{Ctod("28/08/89"),2.570000});    Aadd(aFator,{Ctod("29/08/89"),2.598600})
	Aadd(aFator,{Ctod("30/08/89"),2.627600});    Aadd(aFator,{Ctod("31/08/89"),2.661400})
	Aadd(aFator,{Ctod("01/09/89"),2.695600});    Aadd(aFator,{Ctod("04/09/89"),2.730500})
	Aadd(aFator,{Ctod("05/09/89"),2.767800});    Aadd(aFator,{Ctod("06/09/89"),2.805500})
	Aadd(aFator,{Ctod("08/09/89"),2.845000});    Aadd(aFator,{Ctod("11/09/89"),2.885000})
	Aadd(aFator,{Ctod("12/09/89"),2.925700});    Aadd(aFator,{Ctod("13/09/89"),2.966900})
	Aadd(aFator,{Ctod("14/09/89"),3.008600});    Aadd(aFator,{Ctod("15/09/89"),3.053300})
	Aadd(aFator,{Ctod("18/09/89"),3.098500});    Aadd(aFator,{Ctod("19/09/89"),3.144500})
	Aadd(aFator,{Ctod("20/09/89"),3.191100});    Aadd(aFator,{Ctod("21/09/89"),3.238500})
	Aadd(aFator,{Ctod("22/09/89"),3.286500});    Aadd(aFator,{Ctod("25/09/89"),3.342800})
	Aadd(aFator,{Ctod("26/09/89"),3.400100});    Aadd(aFator,{Ctod("27/09/89"),3.458300})
	Aadd(aFator,{Ctod("28/09/89"),3.517600});    Aadd(aFator,{Ctod("29/09/89"),3.584500})
	Aadd(aFator,{Ctod("02/10/89"),3.664700});    Aadd(aFator,{Ctod("03/10/89"),3.718700})
	Aadd(aFator,{Ctod("04/10/89"),3.773500});    Aadd(aFator,{Ctod("05/10/89"),3.829800})
	Aadd(aFator,{Ctod("06/10/89"),3.887000});    Aadd(aFator,{Ctod("10/10/89"),3.945000})
	Aadd(aFator,{Ctod("11/10/89"),4.003900});    Aadd(aFator,{Ctod("12/10/89"),4.063600})
	Aadd(aFator,{Ctod("13/10/89"),4.125000});    Aadd(aFator,{Ctod("16/10/89"),4.185500})
	Aadd(aFator,{Ctod("17/10/89"),4.246900});    Aadd(aFator,{Ctod("18/10/89"),4.309100})
	Aadd(aFator,{Ctod("19/10/89"),4.372300});    Aadd(aFator,{Ctod("20/10/89"),4.436300})
	Aadd(aFator,{Ctod("23/10/89"),4.501400});    Aadd(aFator,{Ctod("24/10/89"),4.573600})
	Aadd(aFator,{Ctod("25/10/89"),4.646900});    Aadd(aFator,{Ctod("26/10/89"),4.721400})
	Aadd(aFator,{Ctod("27/10/89"),4.797200});    Aadd(aFator,{Ctod("30/10/89"),4.878800})
	Aadd(aFator,{Ctod("31/10/89"),4.961900});    Aadd(aFator,{Ctod("01/11/89"),5.043400})
	Aadd(aFator,{Ctod("03/11/89"),5.124600});    Aadd(aFator,{Ctod("06/11/89"),5.207100})
	Aadd(aFator,{Ctod("07/11/89"),5.291700});    Aadd(aFator,{Ctod("08/11/89"),5.377700})
	Aadd(aFator,{Ctod("09/11/89"),5.465000});    Aadd(aFator,{Ctod("10/11/89"),5.556500})
	Aadd(aFator,{Ctod("13/11/89"),5.649500});    Aadd(aFator,{Ctod("14/11/89"),5.744100})
	Aadd(aFator,{Ctod("16/11/89"),5.840300});    Aadd(aFator,{Ctod("17/11/89"),5.940000})
	Aadd(aFator,{Ctod("20/11/89"),6.041400});    Aadd(aFator,{Ctod("21/11/89"),6.144500})
	Aadd(aFator,{Ctod("22/11/89"),6.249400});    Aadd(aFator,{Ctod("23/11/89"),6.356100})
	Aadd(aFator,{Ctod("24/11/89"),6.464600});    Aadd(aFator,{Ctod("27/11/89"),6.584300})
	Aadd(aFator,{Ctod("28/11/89"),6.706300});    Aadd(aFator,{Ctod("29/11/89"),6.830600})
	Aadd(aFator,{Ctod("30/11/89"),6.957100});    Aadd(aFator,{Ctod("01/12/89"),7.132400})
	Aadd(aFator,{Ctod("04/12/89"),7.259800});    Aadd(aFator,{Ctod("05/12/89"),7.389500})
	Aadd(aFator,{Ctod("06/12/89"),7.521500});    Aadd(aFator,{Ctod("07/12/89"),7.655900})
	Aadd(aFator,{Ctod("08/12/89"),7.792700});    Aadd(aFator,{Ctod("11/12/89"),7.931900})
	Aadd(aFator,{Ctod("12/12/89"),8.083700});    Aadd(aFator,{Ctod("13/12/89"),8.251300})
	Aadd(aFator,{Ctod("14/12/89"),8.422400});    Aadd(aFator,{Ctod("15/12/89"),8.597100})
	Aadd(aFator,{Ctod("18/12/89"),8.775400});    Aadd(aFator,{Ctod("19/12/89"),8.957400})
	Aadd(aFator,{Ctod("20/12/89"),9.143100});    Aadd(aFator,{Ctod("21/12/89"),9.368400})
	Aadd(aFator,{Ctod("22/12/89"),9.620100});    Aadd(aFator,{Ctod("26/12/89"),9.878600})
	Aadd(aFator,{Ctod("27/12/89"),10.14400});    Aadd(aFator,{Ctod("28/12/89"),10.40750})
	Aadd(aFator,{Ctod("29/12/89"),10.67620});    Aadd(aFator,{Ctod("02/01/90"),10.95180})
	Aadd(aFator,{Ctod("03/01/90"),11.16740});    Aadd(aFator,{Ctod("04/01/90"),11.38720})
	Aadd(aFator,{Ctod("05/01/90"),11.60360});    Aadd(aFator,{Ctod("08/01/90"),11.82400})
	Aadd(aFator,{Ctod("09/01/90"),12.04870});    Aadd(aFator,{Ctod("10/01/90"),12.27760})
	Aadd(aFator,{Ctod("11/01/90"),12.51090});    Aadd(aFator,{Ctod("12/01/90"),12.74860})
	Aadd(aFator,{Ctod("15/01/90"),12.99080});    Aadd(aFator,{Ctod("16/01/90"),13.23760})
	Aadd(aFator,{Ctod("17/01/90"),13.48910});    Aadd(aFator,{Ctod("18/01/90"),13.74540})
	Aadd(aFator,{Ctod("19/01/90"),14.00660});    Aadd(aFator,{Ctod("22/01/90"),14.27270})
	Aadd(aFator,{Ctod("23/01/90"),14.58540});    Aadd(aFator,{Ctod("24/01/90"),14.90510})
	Aadd(aFator,{Ctod("25/01/90"),15.23170});    Aadd(aFator,{Ctod("26/01/90"),15.56540})
	Aadd(aFator,{Ctod("29/01/90"),15.91930});    Aadd(aFator,{Ctod("30/01/90"),16.28130})
	Aadd(aFator,{Ctod("31/01/90"),16.68410});    Aadd(aFator,{Ctod("01/02/90"),17.09680})
	Aadd(aFator,{Ctod("02/02/90"),17.52510});    Aadd(aFator,{Ctod("05/02/90"),17.96420})
	Aadd(aFator,{Ctod("06/02/90"),18.49200});    Aadd(aFator,{Ctod("07/02/90"),19.03530})
	Aadd(aFator,{Ctod("08/02/90"),19.59460});    Aadd(aFator,{Ctod("09/02/90"),20.17030})
	Aadd(aFator,{Ctod("12/02/90"),20.76300});    Aadd(aFator,{Ctod("13/02/90"),21.43040})
	Aadd(aFator,{Ctod("14/02/90"),22.11940});    Aadd(aFator,{Ctod("15/02/90"),22.83040})
	Aadd(aFator,{Ctod("16/02/90"),23.56430});    Aadd(aFator,{Ctod("19/02/90"),24.34200})
	Aadd(aFator,{Ctod("20/02/90"),25.14530});    Aadd(aFator,{Ctod("21/02/90"),25.98710})
	Aadd(aFator,{Ctod("22/02/90"),26.85710});    Aadd(aFator,{Ctod("23/02/90"),27.75630})
	Aadd(aFator,{Ctod("28/02/90"),28.68550});    Aadd(aFator,{Ctod("01/03/90"),29.53990})
	Aadd(aFator,{Ctod("02/03/90"),30.28330});    Aadd(aFator,{Ctod("05/03/90"),31.04550})
	Aadd(aFator,{Ctod("06/03/90"),31.82690});    Aadd(aFator,{Ctod("07/03/90"),32.62790})
	Aadd(aFator,{Ctod("08/03/90"),33.44910});    Aadd(aFator,{Ctod("09/03/90"),34.31090})
	Aadd(aFator,{Ctod("12/03/90"),35.19500});    Aadd(aFator,{Ctod("13/03/90"),36.10180})
	Aadd(aFator,{Ctod("14/03/90"),37.03200});    Aadd(aFator,{Ctod("15/03/90"),37.98620})
	Aadd(aFator,{Ctod("16/03/90"),38.96490});    Aadd(aFator,{Ctod("19/03/90"),39.96890})
	Aadd(aFator,{Ctod("20/03/90"),40.14200});    Aadd(aFator,{Ctod("21/03/90"),40.31580})
	Aadd(aFator,{Ctod("22/03/90"),40.49040});    Aadd(aFator,{Ctod("23/03/90"),40.66580})
	Aadd(aFator,{Ctod("26/03/90"),40.84190});    Aadd(aFator,{Ctod("27/03/90"),41.01880})
	Aadd(aFator,{Ctod("28/03/90"),41.19650});    Aadd(aFator,{Ctod("29/03/90"),41.37490})
	Aadd(aFator,{Ctod("30/03/90"),41.55410});    Aadd(aFator,{Ctod("02/04/90"),41.73400})
	Aadd(aFator,{Ctod("03/04/90"),41.73400});    Aadd(aFator,{Ctod("04/04/90"),41.73400})
	Aadd(aFator,{Ctod("05/04/90"),41.73400});    Aadd(aFator,{Ctod("06/04/90"),41.73400})
	Aadd(aFator,{Ctod("09/04/90"),41.73400});    Aadd(aFator,{Ctod("10/04/90"),41.73400})
	Aadd(aFator,{Ctod("11/04/90"),41.73400});    Aadd(aFator,{Ctod("16/04/90"),41.73400})
	Aadd(aFator,{Ctod("17/04/90"),41.73400});    Aadd(aFator,{Ctod("18/04/90"),41.73400})
	Aadd(aFator,{Ctod("19/04/90"),41.73400});    Aadd(aFator,{Ctod("20/04/90"),41.73400})
	Aadd(aFator,{Ctod("23/04/90"),41.73400});    Aadd(aFator,{Ctod("24/04/90"),41.73400})
	Aadd(aFator,{Ctod("25/04/90"),41.73400});    Aadd(aFator,{Ctod("26/04/90"),41.73400})
	Aadd(aFator,{Ctod("27/04/90"),41.73400});    Aadd(aFator,{Ctod("30/04/90"),41.73400})
	Aadd(aFator,{Ctod("02/05/90"),41.73400});    Aadd(aFator,{Ctod("03/05/90"),41.74930})
	Aadd(aFator,{Ctod("04/05/90"),41.76470});    Aadd(aFator,{Ctod("07/05/90"),41.78000})
	Aadd(aFator,{Ctod("08/05/90"),41.79530});    Aadd(aFator,{Ctod("09/05/90"),41.81060})
	Aadd(aFator,{Ctod("10/05/90"),41.82600});    Aadd(aFator,{Ctod("11/05/90"),41.84130})
	Aadd(aFator,{Ctod("14/05/90"),41.88940});    Aadd(aFator,{Ctod("15/05/90"),41.93760})
	Aadd(aFator,{Ctod("16/05/90"),41.98580});    Aadd(aFator,{Ctod("17/05/90"),42.05120})
	Aadd(aFator,{Ctod("18/05/90"),42.13530});    Aadd(aFator,{Ctod("21/05/90"),42.21960})
	Aadd(aFator,{Ctod("22/05/90"),42.30410});    Aadd(aFator,{Ctod("23/05/90"),42.38880})
	Aadd(aFator,{Ctod("24/05/90"),42.47360});    Aadd(aFator,{Ctod("25/05/90"),42.55860})
	Aadd(aFator,{Ctod("28/05/90"),42.64370});    Aadd(aFator,{Ctod("29/05/90"),42.83240})
	Aadd(aFator,{Ctod("30/05/90"),43.02190});    Aadd(aFator,{Ctod("31/05/90"),43.49800})
	Aadd(aFator,{Ctod("01/06/90"),43.97930});    Aadd(aFator,{Ctod("04/06/90"),44.07620})
	Aadd(aFator,{Ctod("05/06/90"),44.17330});    Aadd(aFator,{Ctod("06/06/90"),44.27070})
	Aadd(aFator,{Ctod("07/06/90"),44.36820});    Aadd(aFator,{Ctod("08/06/90"),44.46600})
	Aadd(aFator,{Ctod("11/06/90"),44.56390});    Aadd(aFator,{Ctod("12/06/90"),44.70760})
	Aadd(aFator,{Ctod("13/06/90"),44.85170});    Aadd(aFator,{Ctod("15/06/90"),44.99640})
	Aadd(aFator,{Ctod("18/06/90"),45.18000});    Aadd(aFator,{Ctod("19/06/90"),45.36430})
	Aadd(aFator,{Ctod("20/06/90"),45.54950});    Aadd(aFator,{Ctod("21/06/90"),45.78860})
	Aadd(aFator,{Ctod("22/06/90"),46.02890});    Aadd(aFator,{Ctod("25/06/90"),46.27050})
	Aadd(aFator,{Ctod("26/06/90"),46.51340});    Aadd(aFator,{Ctod("27/06/90"),46.86540})
	Aadd(aFator,{Ctod("28/06/90"),47.30650});    Aadd(aFator,{Ctod("29/06/90"),47.75400})
	Aadd(aFator,{Ctod("02/07/90"),48.20570});    Aadd(aFator,{Ctod("03/07/90"),48.40720})
	Aadd(aFator,{Ctod("04/07/90"),48.60950});    Aadd(aFator,{Ctod("05/07/90"),48.81270})
	Aadd(aFator,{Ctod("06/07/90"),49.01670});    Aadd(aFator,{Ctod("09/07/90"),49.22160})
	Aadd(aFator,{Ctod("10/07/90"),49.42730});    Aadd(aFator,{Ctod("11/07/90"),49.63390})
	Aadd(aFator,{Ctod("12/07/90"),49.84140});    Aadd(aFator,{Ctod("13/07/90"),50.04970})
	Aadd(aFator,{Ctod("16/07/90"),50.25880});    Aadd(aFator,{Ctod("17/07/90"),50.46890})
	Aadd(aFator,{Ctod("18/07/90"),50.67980});    Aadd(aFator,{Ctod("19/07/90"),50.95580})
	Aadd(aFator,{Ctod("20/07/90"),51.23330});    Aadd(aFator,{Ctod("23/07/90"),51.51230})
	Aadd(aFator,{Ctod("24/07/90"),51.79290});    Aadd(aFator,{Ctod("25/07/90"),52.07490})
	Aadd(aFator,{Ctod("26/07/90"),52.35850});    Aadd(aFator,{Ctod("27/07/90"),52.66730})
	Aadd(aFator,{Ctod("30/07/90"),52.97800});    Aadd(aFator,{Ctod("31/07/90"),53.19210})
	Aadd(aFator,{Ctod("01/08/90"),53.40710});    Aadd(aFator,{Ctod("02/08/90"),53.59690})
	Aadd(aFator,{Ctod("03/08/90"),53.78740});    Aadd(aFator,{Ctod("06/08/90"),53.97850})
	Aadd(aFator,{Ctod("07/08/90"),54.17030});    Aadd(aFator,{Ctod("08/08/90"),54.36280})
	Aadd(aFator,{Ctod("09/08/90"),54.55590});    Aadd(aFator,{Ctod("10/08/90"),54.74980})
	Aadd(aFator,{Ctod("13/08/90"),54.94430});    Aadd(aFator,{Ctod("14/08/90"),55.13950})
	Aadd(aFator,{Ctod("15/08/90"),55.33550});    Aadd(aFator,{Ctod("16/08/90"),55.53210})
	Aadd(aFator,{Ctod("17/08/90"),55.72940});    Aadd(aFator,{Ctod("20/08/90"),55.92740})
	Aadd(aFator,{Ctod("21/08/90"),56.12620});    Aadd(aFator,{Ctod("22/08/90"),56.32560})
	Aadd(aFator,{Ctod("23/08/90"),56.52570});    Aadd(aFator,{Ctod("24/08/90"),56.76380})
	Aadd(aFator,{Ctod("27/08/90"),57.00300});    Aadd(aFator,{Ctod("28/08/90"),57.29550})
	Aadd(aFator,{Ctod("29/08/90"),57.58960});    Aadd(aFator,{Ctod("30/08/90"),57.88510})
	Aadd(aFator,{Ctod("31/08/90"),58.39440});    Aadd(aFator,{Ctod("03/09/90"),59.05760})
	Aadd(aFator,{Ctod("04/09/90"),59.37110});    Aadd(aFator,{Ctod("05/09/90"),59.68610})
	Aadd(aFator,{Ctod("06/09/90"),60.00290});    Aadd(aFator,{Ctod("10/09/90"),60.32130})
	Aadd(aFator,{Ctod("11/09/90"),60.64150});    Aadd(aFator,{Ctod("12/09/90"),60.96330})
	Aadd(aFator,{Ctod("13/09/90"),61.28690});    Aadd(aFator,{Ctod("14/09/90"),61.61210})
	Aadd(aFator,{Ctod("17/09/90"),61.93910});    Aadd(aFator,{Ctod("18/09/90"),62.26780})
	Aadd(aFator,{Ctod("19/09/90"),62.59830});    Aadd(aFator,{Ctod("20/09/90"),62.93050})
	Aadd(aFator,{Ctod("21/09/90"),63.29880});    Aadd(aFator,{Ctod("24/09/90"),63.66920})
	Aadd(aFator,{Ctod("25/09/90"),64.04170});    Aadd(aFator,{Ctod("26/09/90"),64.48890})
	Aadd(aFator,{Ctod("27/09/90"),64.93920});    Aadd(aFator,{Ctod("28/09/90"),65.68520})
	Aadd(aFator,{Ctod("01/10/90"),66.64650});    Aadd(aFator,{Ctod("02/10/90"),67.00720})
	Aadd(aFator,{Ctod("04/10/90"),67.36980});    Aadd(aFator,{Ctod("05/10/90"),67.73430})
	Aadd(aFator,{Ctod("09/10/90"),68.10080});    Aadd(aFator,{Ctod("10/10/90"),68.46930})
	Aadd(aFator,{Ctod("11/10/90"),68.83980});    Aadd(aFator,{Ctod("12/10/90"),69.21230})
	Aadd(aFator,{Ctod("15/10/90"),69.58690});    Aadd(aFator,{Ctod("16/10/90"),69.96340})
	Aadd(aFator,{Ctod("17/10/90"),70.34200});    Aadd(aFator,{Ctod("18/10/90"),70.72260})
	Aadd(aFator,{Ctod("19/10/90"),71.10530});    Aadd(aFator,{Ctod("22/10/90"),71.49010})
	Aadd(aFator,{Ctod("23/10/90"),71.87690});    Aadd(aFator,{Ctod("24/10/90"),72.26590})
	Aadd(aFator,{Ctod("25/10/90"),72.76460});    Aadd(aFator,{Ctod("26/10/90"),73.26680})
	Aadd(aFator,{Ctod("29/10/90"),73.85400});    Aadd(aFator,{Ctod("30/10/90"),74.44580})
	Aadd(aFator,{Ctod("31/10/90"),75.11180});    Aadd(aFator,{Ctod("01/11/90"),75.78370})
	Aadd(aFator,{Ctod("05/11/90"),76.24820});    Aadd(aFator,{Ctod("06/11/90"),76.71560})
	Aadd(aFator,{Ctod("07/11/90"),77.18580});    Aadd(aFator,{Ctod("08/11/90"),77.65890})
	Aadd(aFator,{Ctod("09/11/90"),78.17800});    Aadd(aFator,{Ctod("12/11/90"),78.70050})
	Aadd(aFator,{Ctod("13/11/90"),79.22650});    Aadd(aFator,{Ctod("14/11/90"),79.78290})
	Aadd(aFator,{Ctod("16/11/90"),80.34320});    Aadd(aFator,{Ctod("19/11/90"),80.90750})
	Aadd(aFator,{Ctod("20/11/90"),81.47560});    Aadd(aFator,{Ctod("21/11/90"),82.04780})
	Aadd(aFator,{Ctod("22/11/90"),82.66900});    Aadd(aFator,{Ctod("23/11/90"),83.29500})
	Aadd(aFator,{Ctod("26/11/90"),83.98630});    Aadd(aFator,{Ctod("27/11/90"),84.68340})
	Aadd(aFator,{Ctod("28/11/90"),85.38630});    Aadd(aFator,{Ctod("29/11/90"),86.21910})
	Aadd(aFator,{Ctod("30/11/90"),87.29980});    Aadd(aFator,{Ctod("03/12/90"),88.39410})
	Aadd(aFator,{Ctod("04/12/90"),89.01400});    Aadd(aFator,{Ctod("05/12/90"),89.63820})
	Aadd(aFator,{Ctod("06/12/90"),90.26680});    Aadd(aFator,{Ctod("07/12/90"),90.89980})
	Aadd(aFator,{Ctod("10/12/90"),91.53720});    Aadd(aFator,{Ctod("11/12/90"),92.17910})
	Aadd(aFator,{Ctod("12/12/90"),92.82550});    Aadd(aFator,{Ctod("13/12/90"),93.47650})
	Aadd(aFator,{Ctod("14/12/90"),94.13200});    Aadd(aFator,{Ctod("17/12/90"),94.79210})
	Aadd(aFator,{Ctod("18/12/90"),95.45680});    Aadd(aFator,{Ctod("19/12/90"),96.17260})
	Aadd(aFator,{Ctod("20/12/90"),96.89370});    Aadd(aFator,{Ctod("21/12/90"),97.62020})
	Aadd(aFator,{Ctod("24/12/90"),98.42300});    Aadd(aFator,{Ctod("26/12/90"),99.23240})
	Aadd(aFator,{Ctod("27/12/90"),100.3704});    Aadd(aFator,{Ctod("28/12/90"),101.5214})
	Aadd(aFator,{Ctod("31/12/90"),103.5081});    Aadd(aFator,{Ctod("02/01/91"),105.5337})
	Aadd(aFator,{Ctod("03/01/91"),106.2481});    Aadd(aFator,{Ctod("04/01/91"),106.9673})
	Aadd(aFator,{Ctod("07/01/91"),107.6914});    Aadd(aFator,{Ctod("08/01/91"),108.4203})
	Aadd(aFator,{Ctod("09/01/91"),109.1543});    Aadd(aFator,{Ctod("10/01/91"),109.8931})
	Aadd(aFator,{Ctod("11/01/91"),110.6370});    Aadd(aFator,{Ctod("14/01/91"),111.3860})
	Aadd(aFator,{Ctod("15/01/91"),112.1399});    Aadd(aFator,{Ctod("16/01/91"),112.8990})
	Aadd(aFator,{Ctod("17/01/91"),113.6633});    Aadd(aFator,{Ctod("18/01/91"),114.4327})
	Aadd(aFator,{Ctod("21/01/91"),115.2073});    Aadd(aFator,{Ctod("22/01/91"),115.9872})
	Aadd(aFator,{Ctod("23/01/91"),116.7723});    Aadd(aFator,{Ctod("24/01/91"),117.7787})
	Aadd(aFator,{Ctod("25/01/91"),118.7938});    Aadd(aFator,{Ctod("28/01/91"),119.8177})
	Aadd(aFator,{Ctod("29/01/91"),120.8504});	 Aadd(aFator,{Ctod("30/01/91"),121.8919})
	Aadd(aFator,{Ctod("31/01/91"),123.9844})
	
	// Fev. a Dez/1991
	AAdd(aFator, {Ctod("28/02/1991"),  152.4881});AAdd(aFator, {Ctod("31/03/1991"),  170.4666})
	AAdd(aFator, {Ctod("30/04/1991"),  179.0070});AAdd(aFator, {Ctod("31/05/1991"),  190.9647})
	AAdd(aFator, {Ctod("30/06/1991"),  211.6462});AAdd(aFator, {Ctod("31/07/1991"),  237.3400})
	AAdd(aFator, {Ctod("31/08/1991"),  274.4125});AAdd(aFator, {Ctod("30/09/1991"),  317.2757})
	AAdd(aFator, {Ctod("31/10/1991"),  384.1574});AAdd(aFator, {Ctod("30/11/1991"),  481.5797})
	AAdd(aFator, {Ctod("31/12/1991"),  597.0600})
	// Set. a Dez/1994
	AAdd(aFator, {Ctod("30/09/1994"),    0.6207});AAdd(aFator, {Ctod("31/10/1994"),    0.6308})
	AAdd(aFator, {Ctod("30/11/1994"),    0.6428});AAdd(aFator, {Ctod("31/12/1994"),    0.6618})
	// 1o. ao 4o. trimestre de 1995
	AAdd(aFator, {Ctod("31/03/1995"),    0.6767});AAdd(aFator, {Ctod("30/06/1995"),    0.7061})
	AAdd(aFator, {Ctod("30/09/1995"),    0.7564});AAdd(aFator, {Ctod("31/12/1995"),    0.7952})
	aStru := {	{"DtFinal","D",08,0},;
	{"Fator"	 ,"N",15,7},;
	{"Indice" ,"N",12,3}}
	dbCreate(cDbf,aStru)
	dbUseArea(.T.,,cDbf,"ATFCOE",.F.,.F.)
	IndRegua("ATFCOE",SubStr(cDbf,1,At(".",cDbf)-1)+OrdBagExt(),"Dtos(DtFinal)")
	For nX := 1 To Len(aFator)
		RecLock("ATFCOE",.T.)
		AtfCoe->DtFinal := aFator[nX][1]
		AtfCoe->Fator	 := aFator[nX][2]
		If aFator[nX][1] <= Ctod("31/01/1989")
			nIndice := 6.92
		Else
			nIndice := 1
		Endif
		AtfCoe->Indice	:= nIndice
	Next
Else
	// Abre o arquivo se ele nao estiver aberto
	If Select("ATFCOE") <= 0
		dbUseArea(.T.,,cDbf,"ATFCOE",.T.,.T.)
		dbSetIndex("ATFCOE"+OrdBagExt())
	Endif
Endif

// Calcula o valor atualizado do bem
AtfCoe->(MsSeek(Dtos(M->N1_AQUISIC),.T.))
If AtfCoe->(!Eof()) .And. AtfCoe->DtFinal >= M->N1_AQUISIC
	M->N3_VORIG1 := Round((Round((M->N3_VORIG1 / AtfCoe->Fator),4) * AtfCoe->Indice) * 0.8287,4)
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ACHCCºAutor  ³TOTVS SA            º Data ³  10/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do campo N3_CCUSTO, de forma que o Centro de     º±±
±±º          ³ de despesa de depreciacao tenha o mesmo valor.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATF010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ACHCC()

Local nI
Local nPosCCDesp	:= aScan(aHeader, {|x| x[2]=="N3_CCDESP"})
Local cCCusto := &(ReadVar())

If nPosCCDesp>0
	For nI := 1 to Len(aCols)
		aCols[nI][nPosCCDesp] := cCCusto
	Next nI
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ACVCLºAutor  ³TOTVS SA            º Data ³  10/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza as operaçãoes de conversao de tipos para localiza  º±±
±±º          ³ ção da colombia                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATFA010                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ACVCL(cAlias,nReg,nOpc)
Local lRet 		:= .T.

If nOpc == 1 // Converter
	lRet := MsgYesNo(STR0015)//"Deseja converter o bem ? "
	If lRet
		MsgRun(STR0016,"",{|| AF010CvDpr() })//"Convertendo Bem Aguarde"
	EndIf
Else // Cancelar a conversão
	lRet := MsgYesNo(STR0017) //"Deseja cancelar a conversão do bem ?"
	If lRet
		MsgRun(STR0018,"",{|| AF010ACNDP() })// "Cancelando a conversão do bem Aguarde"
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ACVDPºAutor  ³Alvaro Camillo Neto º Data ³  10/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a conversao dos tipos 52 para 50 para localizacao  º±±
±±º          ³ de Colombia                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ACVDP()
Local nTaxa			:= 0
Local nPeriodo 		:= 1
Local aStru			:= {}
Local dUltDepr		:= GetMV("MV_ULTDEPR")+1
Local cCalcDep		:= SuperGetMv("MV_CALCDEP",.F.,"")
Local i				:= 0
Local nI			:= 0
Local aDados		:= {}
Local aArea			:= GetArea()
Local aAreaSN3		:= SN3->(GetArea())
Local lRet			:= .T.
Local nQtdOrig 		:= IIF(SN1->N1_QUANTD == 0,1,SN1->N1_QUANTD)
Local nHdlPrv		:= 0
Local nTotal		:= 0
Local cFunBaixa	 	:= GetNewPar("MV_ATFRTBX", "ATFA030" )
Local __nQuantas	:= If(lMultMoed,AtfMoedas(),5)
Local cMoed			:= ""
Local aRecAtf 		:= {}
Local cIDMOV	:= ""
Local cTpSaldo	:= ""
Local lSN3Saldo := SN3->(FieldPos("N3_TPSALDO")) > 0
Local cOcorr 	:= ""
Local aDadosComp :={}
Local aValores   := {}

Private	dBaixa030	:= dDataBase
Private nValCorr	:= 0
Private aVlrAtual	:= If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aVlResid 	:= If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aValBaixa	:= If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aValDepr 	:= If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private aDepr 		:= If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Private dDindepr
Private lUmaVez		:= .T.
Private lAuto		:= .T.
Private nValCorDep	:= 0
Private lSN7      	:= .F.
Private lUsaMntAt	:= .F.
Private cMotivo		:= "08"
Private nPercBaixa	:= 100
Private lQuant		:= .F.
Private lPrim		:= .T.
Private cLoteAtf 	:= LoteCont("ATF")

//AVP2
//Verifica implementacao do AVP e AVP parcela
If lAvpAtf2 == NIL
	lAvpAtf2 := If(FindFunction("AFAvpAtf2"),AFAvpAtf2(),.F.)
Endif

aStru := SN3->(dbStruct())
dbSelectArea("SN3")
dbSetOrder( 1 )

If SN3->(dbSeek( xFilial("SN3") + SN1->N1_CBASE + SN1->N1_ITEM + "52" ))
	
	dDinDepr := SN3->N3_DINDEPR
	cSeq	 := SN3->N3_SEQ
	If (cCalcDep == "0" .and. !(dDataBase >= dUltDepr .and. dDataBase <= LastDay(dUltDepr))) .OR.;
		(cCalcDep == "1" .and. !(Year(dDataBase) == Year(dUltDepr)))
		Help("  ",1,"AF010CVDT") //"Periodo para conversao invalido."
		lRet := .F.
	Endif
	
	If lRet .And. (SN3->N3_VRDACM1+SN3->N3_VLSALV1) >= (SN3->N3_VORIG1)
		Help("  ",1,"AF010CVBI") //"Este bem ja esta totalmente depreciado"
		lRet := .F.
	Endif
	
	If lRet
		For i := 1 to Len(aStru)
			AAdd(aDados,{ aStru[i,1] , SN3->&(aStru[i,1]) })
		Next
		
		For i:= 1 to __nQuantas
			cMoed := Alltrim(Str(i))
			aValBaixa[i] := Abs(SN3->&("N3_VORIG"+cMoed))
			aVlrAtual[i] := aValBaixa[i]
		Next
		
		nPeriodo += ((Year(dDataBase)*12+Month(dDataBase)) - (Year(dDinDepr)*12+Month(dDinDepr)))
		
		nTaxa := Round(100/((SN3->N3_PERDEPR-nPeriodo)/12),X3Decimal("N3_TXDEPR1"))
		
		lRet := AF030DtBx(dDataBase)
		
		If lRet
			If ALLTRIM(cFunBaixa) == "ATFA030"
				Af030Calc("SN3", "", "", .F.,0,nQtdOrig,.T.)
			Else
				Af035Grava("SN3", "", "", .F.,0,nQtdOrig,.T.)
			EndIf
			
			Reclock("SN3",.T.)
			For nI := 1 to Len(aDados)
				SN3->(&(aDados[nI][1])) := aDados[nI][2]
			Next nX
			
			SN3->N3_TIPO 	:= "50"
			SN3->N3_DINDEPR	:= dUltDepr
			If SN3->(FieldPos("N3_VLSALV1")) > 0
				SN3->N3_VLSALV1 := 0
			EndIf
			If SN3->(FieldPos("N3_PERDEPR")) > 0
				SN3->N3_PERDEPR := 0
			EndIf
			SN3->N3_SEQ		:= Soma1(cSeq)
			
			For i:= 1 to __nQuantas
				cMoed := Alltrim(Str(i))
				SN3->&("N3_VORIG" +cMoed)	:= SN3->&("N3_VORIG"+cMoed)+SN3->&("N3_AMPLIA"+cMoed)-SN3->&("N3_VRDACM"+cMoed)
				SN3->&("N3_TXDEPR"+cMoed)	:= nTaxa
				SN3->&("N3_VRDMES"+cMoed)	:= 0
				SN3->&("N3_VRDACM"+cMoed)	:= 0
				SN3->&("N3_VRDBAL"+cMoed)	:= 0
			Next
			
			MsUnlock()
			
			cOcorr 	   := "05"
			aDadosComp := ATFXCompl( 0 , &(If(Val(cMoedaAtf)>9,'SN3->N3_TXDEP','SN3->N3_TXDEPR')+cMoedaAtf),/*cMotivo*/,/*cCodBaix*/,/*cFilOrig*/,/*cSerie*/,/*cNota*/,/*nVenda*/,/*cLocal*/, IIf(SN3->(FieldPos("N3_PRODMES"))>0,SN3->N3_PRODMES,0) )
			aValorMoed := AtfMultMoe(,,{|x| SN3->&("N3_VORIG" + Alltrim(Str(x)) ) })
			If lSN3Saldo
				cTpSaldo := SN3->N3_TPSALDO
			EndIf
			ATFXMOV(cFilAnt,@cIDMOV,dDataBase,cOcorr,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_BAIXA,cSeq,SN3->N3_SEQREAV,"1",SN1->N1_QUANTD,cTpSaldo,,aValorMoed,aDadosComp,,.T.)
			
			Pco_aRecno(aRecAtf, "SN4", 2)  //inclusao ou alteracao
			
			ATFSaldo(SN3->N3_CCONTAB,dDataBase,"1",SN3->N3_VORIG1,SN3->N3_VORIG2,SN3->N3_VORIG3,;
			SN3->N3_VORIG4,SN3->N3_VORIG5,"+",,SN3->N3_SUBCCON,,SN3->N3_CLVLCON,SN3->N3_CUSTBEM,"1", aValBaixa )
			
			If VerPadrao("80A")
				nHdlPrv := HeadProva(cLoteAtf,AllTrim(cFunBaixa),Substr(cUsername,1,6),@cArquivo)
				nTotal += DetProva(nHdlPrv,"80A",AllTrim(cFunBaixa),cLoteAtf)
				
				If nHdlPrv > 0 .And. ( nTotal > 0 )
					RodaProva(nHdlPrv, nTotal)
					cA100Incl(cArquivo,nHdlPrv,3,cLoteAtf,.T.,.F.)
				Endif
			Endif
		EndIf
	Endif
Else
	Help("  ",1,"AF010CVNI") //"Este bem nao possui depreciacao por Reducao de Saldos"
EndIf

RestArea(aAreaSN3)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ACNDPºAutor  ³Alvaro Camillo Neto º Data ³  05/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza o cancelamento da conversao dos tipos da localiza  º±±
±±º          ³ ção da Colombia                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010ACNDP()
Local aArea			:= GetArea()
Local aAreaSN3		:= SN3->(GetArea())
Local lRet			:= .F.
Local cFunBaixa	 	:= GetNewPar("MV_ATFRTBX", "ATFA030" )
Local dMVUltDepr	:= GetMV("MV_ULTDEPR")

Private cMoedaAtf := GetMV("MV_ATFMOEDA")
Private cMoeda
Private lPrimlPad := .T.
Private nTotal := 0
Private nHdlPrv := 0
Private LUSAMNTAT  := .F.
Private lAuto		:= .T.

dbSelectArea("SN3")
dbSetOrder( 1 )

// Realiza o cancelamento da baixa do tipo 52
If SN3->(dbSeek( xFilial("SN3") + SN1->N1_CBASE + SN1->N1_ITEM + "50" )) .And. SN3->N3_BAIXA = '0'
	
	// Realiza o cancelamento da baixa do tipo 52
	If SN3->(dbSeek( xFilial("SN3") + SN1->N1_CBASE + SN1->N1_ITEM + "52" )) .And. SN3->N3_BAIXA >= '1'
		If SN3->N3_DTBAIXA > dMVUltDepr
			If ALLTRIM(cFunBaixa) == "ATFA030"
				lRet := AF030Cance("SN3",SN3->(Recno()),,,.T.)
			Else
				lRet := AF035Cance("SN3",SN3->(Recno()),,,.T.)
			EndIf
		Else
			Help("  ",1,"AF010CVNBA") //"Operacao invalida. Existe calculo de depreciacao posterior a baixa."
		EndIf
	Else
		Help("  ",1,"AF010CVNB") //"Este bem nao possui um item de depreciacao por Reducao de Saldos baixado."
	EndIf
	
	// Apaga e contabiliza a exclusão do tipo 50
	If lRet .And. SN3->(dbSeek( xFilial("SN3") + SN1->N1_CBASE + SN1->N1_ITEM + "50" ))
		If VerPadrao('80B')
			nHdlPrv := HeadProva(cLoteAtf,AllTrim(cFunBaixa),Substr(cUsername,1,6),@cArquivo)
			nTotal += DetProva(nHdlPrv,'80B',AllTrim(cFunBaixa),cLoteAtf)
			If nHdlPrv > 0 .And. ( nTotal > 0 )
				RodaProva(nHdlPrv, nTotal)
				cA100Incl(cArquivo,nHdlPrv,3,cLoteAtf,.T.,.F.)
			Endif
		Endif
		RecLock("SN3",.F.)
		SN3->(dbDelete())
		MsUnlock()
	EndIf
	
Else
	Help("  ",1,"AF010CVNC") //"Este bem nao possui um item depreciacao por Método Linear para cancelamento."
EndIf


RestArea(aAreaSN3)
RestArea(aArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010AAT32 ³ Autor ³ Alvaro Camillo Neto   ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche Taxa deprecia‡„o para todas das moedas.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Af010Art32                                                   ³±±
±±³          ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010AAT32()
Local aPosTaxa	:= {}
Local nX
Local lRet := .T.

// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)

// *******************************
// Controle de multiplas moedas  *
// *******************************
aPosTaxa := If(lMultMoed,AtfMultPos(aHeader,"N3_TXDEPR"),;
{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TXDEPR1" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TXDEPR2" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TXDEPR3" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TXDEPR4" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TXDEPR5" } ) })


// *******************************
// Controle de multiplas moedas  *
// *******************************
If Alltrim(M->N1_ART32) == "S"
	For nX := 1 to __nQuantas
		aCols[n][aPosTaxa[nX]] := (100 / (13 - Month(M->N1_AQUISIC) ) ) * 12
	Next
EndIf

If (Type('lAtfAuto') == "U" .Or. ! lAtfAuto) .And. Type("__oGet") == "O"
	__oGet:Refresh()
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010ACHAP³ Autor ³ TOTVS                 ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a chapa informada ja existe e se pode repetila ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ af010Chapa(cChapa, lRepChapa)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Criacao Automatica de bens.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION AF010ACHAP(cChapa,lRepChapa)

Local aArea 		:= GetArea()
Local aAreaSN1  	:= SN1->(GetArea())
Local lRet			:= .T.
Local cRotina		:= Alltrim(FunName())

Default cChapa 		:= M->N1_CHAPA
Default lRepChapa 	:= Nil

If lRepChapa == Nil
	IF cRotina == "ATFA010" .or. cRotina == "ATFA040" .or. cRotina == "ATFA040"
		lRepChapa := MV_PAR02 == 1
	ElseIF cRotina == "ATFA250" .or. cRotina == "ATFA251"
		lRepChapa := MV_PAR03 == 1
	Else 
		lRepChapa := MV_PAR02 == 1
	EndIf
EndIf
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BOPS 00000120962 - CENTRALIZACAO DA VALIDACAO DA CHAPA E P.E.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF ExistBlock("AF010CHP")
	
	lRet := ExecBlock("AF010CHP",.F.,.F.,{cChapa,lRepChapa})
	lRet := IIF(ValType(lRet) == "L",lRet,.F.)
	
ELSE
	
	IF !lRepChapa
		IF Empty(cChapa)
			HELP( " ",1,"AFA010JAEX" )	// Criar Help (Este campo nao pode ficar em branco)
			lRet := .F.
		ELSE
			dbSelectArea("SN1")
			dbSetOrder(2)
			IF dbSeek(xFilial("SN1")+cChapa)
				HELP( " ",1,"AFA010CHAP" )		/// Criar Help (Esta chapa ja existe.)
				lRet := .F.
			ENDIF
		ENDIF
	ENDIF
	
ENDIF

RestArea(aAreaSN1)
RestArea(aArea)
RETURN lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AF010ACIAP ³ Autor ³ TOTVS SA              ³ Data ³ 10.08.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o codigo CIAP e valido.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ af010Ciap()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AF010ACIAP()

Local lRetorno := .T.
Local cCampo   := ReadVar()

dbSelectArea("SF9")
dbSetOrder(1)
If ( dbSeek(xFilial("SF9")+M->N1_CODCIAP) )
	If ( SF9->F9_VLESTOR != 0 .And. SF9->F9_VALICMS-SF9->F9_ICMIMOB==0 )
		Help(" ",1,"AF010CIAP1")
		lRetorno := .F.
	EndIf
EndIf
If ( "N1_ICMSAPR"$AllTrim(cCampo) .And. SF9->(Found()) )
	If ( SF9->F9_VALICMS-SF9->F9_ICMIMOB < M->N1_ICMSAPR )
		Help(" ",1,"AF010CIAP2")
		lRetorno := .F.
	EndIf
	If ( ALTERA .And. lRetorno )
		If ( !Empty(SN1->N1_CODCIAP) .And. SN1->N1_ICMSAPR!=M->N1_ICMSAPR )
			Help(" ",1,"AF010CIAP3")
			lRetorno := .F.
		EndIf
	EndIf
EndIf
Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ATFVDEPRAC³ Autor ³ Rodrigo Gimenes ³      Data ³19.10.2010³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função que verifica se o N4_IDMOV da depreciação é o mesmo  ±±
±± que o da inclusão, ou se houve depreciação após a inclusão.             ++
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. ou .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Código do bem e C´ódigo do Item                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ATFVDEPRAC(cCodigoBem,cCdgItem,cTipo,cTipoSld,cOcorAquis)
Local lRetorno := .T.
Local aSaveArea:= GetArea()
Local aAreaSn4 := SN4->(GetArea())
Local lIdMovCpo := SN4->(FieldPos("N4_IDMOV")) > 0
Local bWhile	:= {|| }
Local cIdAquisic:= ""

Default cTipo    := ""
Default cTipoSld := ""
Default cOcorAquis := "05" // 05- Aquisicao ou 16 - Aquisicao por transf 

dbSelectArea("SN4")
SN4->(dbSetOrder(4)) //N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO+N4_OCORR+DTOS(N4_DATA)

If lIdMovCpo
	If Empty(cTipo)
		SN4->(MsSeek(xFilial("SN4") + cCodigoBem + cCdgItem ))
		While !SN4->( EOF() ) .and.	AllTrim(cCodigoBem + cCdgItem) == AllTrim(SN4->(N4_CBASE + N4_ITEM))
			If SN4->N4_OCORR == cOcorAquis
				cIdAquisic := AllTrim(SN4->N4_IDMOV)
				Exit
			EndIf
			SN4->(dbSkip())
		EndDo
	Else
		SN4->(MsSeek(xFilial("SN4") + cCodigoBem + cCdgItem + cTipo + cOcorAquis ))
		If Empty(cTipoSld) .Or. SN4->(FieldPos("N4_TPSALDO")) <= 0
			cIdAquisic := AllTrim(SN4->N4_IDMOV)
		Else
			While !SN4->( EOF() ) .and.	AllTrim(cCodigoBem + cCdgItem + cTipo + cOcorAquis) == AllTrim(SN4->(N4_CBASE + N4_ITEM + N4_TIPO + N4_OCORR ))
				If  Alltrim(SN4->N4_TPSALDO) == Alltrim(cTipoSld)
					cIdAquisic := AllTrim(SN4->N4_IDMOV)
				EndIf
				SN4->(dbSkip())
			EndDo
		EndIf
	EndIf
	
	If !Empty(cIdAquisic)
		If Empty(cTipo)
			bWhile := {|| !SN4->( EOF() ) .and.	AllTrim(cCodigoBem + cCdgItem) == AllTrim(SN4->(N4_CBASE + N4_ITEM)) }
		Else
			bWhile := {|| !SN4->( EOF() ) .and.	AllTrim(cCodigoBem + cCdgItem + cTipo ) == AllTrim(SN4->(N4_CBASE + N4_ITEM + N4_TIPO )) }
		EndIf
		
		SN4->(dbSetOrder(1)) //N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO+DTOS(N4_DATA)+N4_OCORR
		SN4->(MsSeek(xFilial("SN4") + cCodigoBem + cCdgItem + cTipo ,.T.))
		lRetorno := .F.
		While Eval(bWhile)
			// verifico se tem algum movimento de baixa ou depreciacao,
			// desconsidero movimentos de trasnferencia, implantacao e implantacao
			If AllTrim(cIdAquisic) != AllTrim(SN4->N4_IDMOV) .And. ! AllTrim(SN4->N4_OCORR) $ "03/04/05/16"
				lRetorno := .T.
				Exit
			EndIf
			SN4->( DBSkip() )
		EndDo
	EndIf
EndIf



RestArea(aAreaSn4)
RestArea(aSaveArea)


Return(lRetorno)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtfVldCpoCfg³ Autor ³ Claudio Donizete Souza³ Data ³ 29.07.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se o campo eh obrigatorio, conforme configuracao do   ³±±
±±³          ³ grupo de campos                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtfVldCpoCfg(cGrupo, lHelp, nLinAtu)
Local lRet := .T.
Local lVazio := .F.
Local nX
Local cEOL	:= CHR(13)+CHR(10)

Default nLinAtu := 1

If AliasInDic("SNK").And. SNK->(MsSeek(xFilial("SNK")+cGrupo))
	// Verifica todos os campos configurado para o grupo informado
	While SNK->NK_FILIAL == xFilial("SNK") .And.;
		SNK->NK_GRUPO == cGrupo
		// Se o campo estiver em memoria
		If Type("M->" + SNK->NK_CAMPO) # "U" .Or. "N3_" $ SNK->NK_CAMPO
			// Verifica se eh um campo da tabela SN1 e testa se esta vazio
			If "N1_" $ SNK->NK_CAMPO
				lVazio := Empty(&("M->" + SNK->NK_CAMPO))
			Else
				// Se for um campo da tabela SN3, verifica o aCols em busca do campo vazio e nao permite a inclusao
				If Type("aCols") == "A"
					nLen := Len(aCols)
					For nX := nLinAtu To nLen
						lVazio := !GdDeleted(nX,aHeader,aCols) .And. Empty(GdFieldGet(SNK->NK_CAMPO,nX,,aHeader,aCols))
						If lVazio
							Exit
						Endif
					Next
				Endif
			Endif
			If lVazio
				lRet := .F.
				If lHelp
					SX3->(DbSetOrder(2))
					SX3->(DbSeek(SNK->NK_CAMPO))
					Help("",1,"ATFCPOOBG",,STR0020+X3Titulo()+"("+SNK->NK_CAMPO+")",1,0)
				Endif
				Exit
			Endif
		Endif
		SNK->(DbSkip())
	End
Endif

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtfVldCpoCfg³ Autor ³ Claudio Donizete Souza³ Data ³ 29.07.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se o campo eh obrigatorio, conforme configuracao do   ³±±
±±³          ³ grupo de campos                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtfGrvCfg(cGrupo, cBase)
Local lAtualiza := .T.

If AliasInDic("SNK").And. SNK->(MsSeek(xFilial("SNK")+cGrupo))
	If "EXECBLOCK" $ Upper(SNK->NK_CBASE) .Or. "U_" $ Upper(SNK->NK_CBASE)
		lAtualiza := .F.
	Endif
	While SNK->NK_FILIAL == xFilial("SNK") .And.;
		SNK->NK_GRUPO == cGrupo
		RecLock("SNK",.F.)
		SNK->NK_UCBASE := cBase
		If lAtualiza
			SNK->NK_CBASE := '"'+Soma1(Alltrim(cBase))+'"'
		Endif
		MsUnlock()
		SNK->(DbSkip())
	End
Endif

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AtfGatilho  ³ Autor ³ Claudio D. de Souza   ³ Data ³ 25/07/10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gatilho de campos do Config. de Grupos de Campos               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cDom, cContraDom                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AtfGatilho(cDom, cContraDom)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ATFA275 										   							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AtfGatilho(cDom, cContraDom)
Local cRet := ""
Local nLencBase := Len(SN1->N1_CBASE)
Local aAreaSn1 := SN1->(GetArea())

If cDom # "N1_GRUPO"
	SX3->(DbSetOrder(2))
	SX3->(MsSeek(M->&cDom))
Endif

If cContraDom == "NK_TITULO"
	cRet := If(__LANGUAGE=="SPANISH",SX3->X3_TITSPA, If(__LANGUAGE== "ENGLISH",SX3->X3_TITENG, SX3->X3_TITULO))
ElseIf cContraDom == "NK_DESCRIC"
	cRet := If(__LANGUAGE=="SPANISH",SX3->X3_DESCSPA, If(__LANGUAGE== "ENGLISH",SX3->X3_DESCENG, SX3->X3_DESCRIC))
ElseIf cDom == "N1_GRUPO"
	If Empty(M->N1_CBASE)
		If SNK->(MsSeek(xFilial("SNK") + M->&cDom))
			//cRet := &(SNK->NK_CBASE)
			If !Empty(SNK->NK_CBASE)
				cRet := &(SNK->NK_CBASE)
				cRet := SubStr(cRet,1,TamSX3("N1_CBASE")[1])
				SN1->(DbSetOrder(1))
				While SN1->(MsSeek(xFilial("SN1")+cRet))
					cRet := Soma1(cRet,nLencBase)
				EndDo
				SN1->(RestArea(aAreaSn1))
			EndIf
		Endif
	Else
		cRet := M->N1_CBASE
	EndIf
Endif

Return cRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AtfIniPad   ³ Autor ³ Claudio D. de Souza   ³ Data ³ 25/07/10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Inicializador padrao de campos do Config. de Grupos de Campos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AtfIniPad(cCampo)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ATFA275 										   							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AtfIniPad(cCampo)
Local cRet
Local lVazio := .F.

If Type("aCols") == "A" .And. Type("n") == "N" .And. !Empty(aCols)
	If n+1 > Len(aCols)
		n := 0
	Endif
	lVazio := Empty(GdFieldGet("NK_CAMPO",n+1))
Endif
Do Case
	Case cCampo == "NK_DGRUPO"
		cRet := If(!INCLUI .And. !lVazio,Posicione("SNG",1,xFilial("SNG")+SNK->NK_GRUPO,"NG_DESCRIC"),"")
	Case cCampo == "NK_TITULO"
		cRet := If(!INCLUI .And. !lVazio,Posicione("SX3",2,SNK->NK_CAMPO,"If(__LANGUAGE=='SPANISH',SX3->X3_TITSPA, If(__LANGUAGE=='ENGLISH',SX3->X3_TITENG, SX3->X3_TITULO))"),"")
	Case cCampo == "NK_DESCRIC"
		cRet := If(!INCLUI .And. !lVazio,Posicione("SX3",2,SNK->NK_CAMPO,"If(__LANGUAGE=='SPANISH',SX3->X3_DESCSPA, If(__LANGUAGE=='ENGLISH',SX3->X3_DESCENG, SX3->X3_DESCRIC))"),"")
EndCase

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010AVTIPºAutor  ³Alvaro Camillo Neto º Data ³  31/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação do campo When do campo N3_TIPDEPR                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010AVTIP(cTpDepr,nLinha)
Local lRet 			:= .F.
Local nPosN3Tipo 	:= Ascan(aHeader, {|e| Alltrim(e[2]) == "N3_TIPO" } )
Local nPosN3TpDp 	:= Ascan(aHeader, {|e| Alltrim(e[2]) == "N3_TPDEPR" } )
Local aPosN3TxDp	:= If(lMultMoed, AtfMultPos(aHeader,"N3_TXDEPR")				,;
{	Ascan(aHeader, {|e| Alltrim(e[2]) == "N3_TXDEPR1" } )	,;
Ascan(aHeader, {|e| Alltrim(e[2]) == "N3_TXDEPR2" } )	,;
Ascan(aHeader, {|e| Alltrim(e[2]) == "N3_TXDEPR3" } )	,;
Ascan(aHeader, {|e| Alltrim(e[2]) == "N3_TXDEPR4" } )	,;
Ascan(aHeader, {|e| Alltrim(e[2]) == "N3_TXDEPR5" } ) 	})
Local cTipoGer   	:= ''
Local aArea			:= {}
Local aAreaSN0		:= {}
Local nPosTp01		:= 0
Local nI			:= 0

DEFAULT cTpDepr := IIf(nPosN3TpDp>0, aCols[n][nPosN3TpDp], '')
DEFAULT nLinha := n

If nPosN3Tipo>0 .And. nPosN3TpDp>0
	If FindFunction("ATFSALDEPR") .and. !(aCols[nLinha][nPosN3Tipo] $ '|11')
		lRet := ATFSALDEPR(aCols[nLinha][nPosN3Tipo],,IiF("N3_TPDEPR" $ ReadVar(),&(ReadVar()),aCols[nLinha][nPosN3TpDp]))
	Else
		If aCols[nLinha][nPosN3Tipo] $ '01,02'
			cTipoGer := '1,7,8,9'
			If !(cPaisLoc $ "ARG|BRA|COS")
				If nLinha == 1
					aCols[nLinha][nPosN3TpDp] := '1'
					cTpDepr := '1'
				Endif
			EndIf
		ElseIf aCols[nLinha][nPosN3Tipo] $ '10/12/16/17'
			aArea := GetArea()
			aAreaSN0 := SN0->(GetArea())
			
			dbSelectArea("SN0")
			
			SN0->(dbSetOrder(1))
			SN0->( MsSeek( xFilial("SN0") + '04' ) )
			
			Do While !SN0->(Eof()) .And. xFilial("SN0") + '04' == SN0->N0_FILIAL + SN0->N0_TABELA
				cTipoGer += IIf(empty(cTipoGer),'',',') + SN0->N0_CHAVE
				SN0->(dbSkip())
			EndDo
			
			RestArea(aAreaSN0)
			RestArea(aArea)
		ElseIf aCols[nLinha][nPosN3Tipo] $ '|11'
			nPosTp01	:= aScan(aCols,{|aX| aX[nPosN3Tipo] $ "01"})
			If nPosTp01 > 0
				cTipoGer	:= aCols[nPosTp01][nPosN3TpDp]
			EndIf
		Else
			cTipoGer := '1'
		EndIf
		lRet := cTpDepr $ cTipoGer
		If !lRet
			If aCols[nLinha][nPosN3Tipo] == '11'
				Help(" ",1,"AF010AVTIP",,I18N(STR0088,{AllTrim(RetTitle("N3_TPDEPR"))}),1,0) //'A alteração do campo "#1[Tipo deprec.]#" da ampliação deve ocorrer por meio do tipo de ativo "Depreciação Fiscal".'
			Else
				Help( " ", 1, "AF010TIPDEP",, STR0024, 1, 0 ) // "Esse método de depreciação não é válido para esse tipo de ativo."
			EndIf
		EndIf
	EndIf
EndIf

If lRet .and. aCols[nLinha][nPosN3Tipo] == '01'
	For nI := 1 To Len(aCols)
		If aCols[nI,nPosN3Tipo] == "11"
			aCols[nI,nPosN3TpDp]	:= cTpDepr
		EndIf
	Next nI
	If (Type('lAtfAuto') == "U" .Or. ! lAtfAuto) .And. Type("__oGet") == "O"
		__oGet:Refresh()
	EndIf
EndIf

If lRet .And. (aCols[nLinha][nPosN3Tipo] == '10') .And. (cTpDepr == 'A')
	For nI := 1 To Len(aPosN3TxDp)
		aCols[nLinha,aPosN3TxDp[nI]] := 0
	Next nI
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010AVLGRºAutor  ³Marcelo Akama       º Data ³  04/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação dos campos dos metodos de depreciacao gerencial   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010AVlGr(cField)
Local lRet 			:= .F.
Local nPosTpDepr 	:= Ascan(aHeader, {|x| Alltrim(x[2]) == "N3_TPDEPR" } )
Local nPosVlSalv1	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VLSALV1"} )
Local nPosPerDepr	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PERDEPR"} )
Local nPosProdMes	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODMES"} )
Local nPosProdAno	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_PRODANO"} )
Local nPosVMxDepr	:= aScan(aHeader, {|x| AllTrim(x[2]) == "N3_VMXDEPR"} )
Local nPosCodInd    := aScan(aHeader, {|x| AllTrim(x[2]) == "N3_CODIND"} )
Local lAtfctap		:= IIF(GetNewPar("MV_ATFCTAP","0")=="0",.F.,.T.)

DEFAULT cField := ReadVar()

If At("->",cField)>0
	cField := SubStr(cField,At("->",cField)+2,len(cField))
EndIf

If nPosTpDepr>0 .And. !Empty(&(ReadVar()))
	Do Case
		Case aCols[n][nPosTpDepr]=='2'
			lRet := cField $ "N3_PERDEPR,N3_VLSALV1"
		Case aCols[n][nPosTpDepr]=='3'
			lRet := cField $ "N3_PERDEPR"
		Case aCols[n][nPosTpDepr]=='4'
			If lAtfctap
				lRet := cField $ "N3_PRODANO"
			Else
				lRet := cField $ "N3_PRODMES,N3_PRODANO"
			EndIf
		Case aCols[n][nPosTpDepr]=='5'
			If lAtfctap
				lRet := cField $ "N3_PRODANO"
			Else
				lRet := cField $ "N3_PRODMES,N3_PRODANO"
			EndIf
		Case aCols[n][nPosTpDepr]=='6'
			lRet := cField $ "N3_PERDEPR"
		Case aCols[n][nPosTpDepr]=='7'
			lRet := cField $ "N3_VMXDEPR"
		Case aCols[n][nPosTpDepr]=='8'
			lRet := cField $ "N3_PRODANO"
		Case aCols[n][nPosTpDepr]=='9'
			lRet := cField $ "N3_PRODANO"
		Otherwise // =='1'
			lRet := .F.
	EndCase
	If !lRet .And. !IsBlind()
		Help( " ", 1, "AF010FDNTUS",, STR0025, 1, 0 ) // "Esse campo não é utilizado pelo método de depreciação selecionado, o valor informado não será considerado."
	EndIf
EndIf

//Acrescentado por Fernando Radu Muscalu em 03/06/11
If FindFunction('AF010VLAEC')
	AF010VLAEC()
Endif
/*
1-Linea	2-RedSl	3-SAnos	4-UnPrd	5-HrPrd	6-SDigi	7-LVlMx	8-ExLin	9-ExSld
N3_PERDEPR			   X	   X					   X
N3_VLSALV1			   X
N3_PRODMES							   X	   X
N3_PRODANO							   X	   X						X		X
N3_VMXDEPR													   X
*/
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010VlMaxºAutor  ³Microsiga           º Data ³  02/22/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação do valor máximo da depreciação                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010VlMax(nVlMaxDepr)
Local lRet := .T.
Local nMoedaVMax := Iif(Val(GetMv("MV_ATFMDMX",.F.," "))>0, Val(GetMv("MV_ATFMDMX")), Val(cMoedaAtf))
Local cCpoOrig   := "N3_VORIG"+cValToChar(nMoedaVMax)
Local nPosVMOrig := Ascan(aHeader, {|x| Alltrim(x[2]) == Alltrim(cCpoOrig) } )

Default nVlMaxDepr := M->N3_VMXDEPR

If nVlMaxDepr > aCols[n][nPosVMOrig]
	Help( " ", 1, "AF010VMXDEPR",,STR0027, 1, 0 ) // "Valor Máximo de Deprecição não pode ser maior que o valor original na moeda configurada no parametro MV_ATFMDMX "
	lRet := .F.
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010AFNG ºAutor  ³Microsiga           º Data ³  04/07/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao para campo N1_GRUPO captura dados da FNG 		  º±±
±±º          ³ e preenche aCols		                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010AFNG()
Local aArea := GetArea()
Local aArea2:= {}
Local lCont	:= .T.
Local nLin	:= 0
Local lRet	:= .T.
Local lAtfCusPrv := If (FindFunction('AFXAtCsPrv'),AFXAtCsPrv(),.F.)
Local nVOrig1 := 0 //variavel para salvar valor original moeda 1 e restaurar quando muda de grupo
Local lVlrSlv := .F. //variavel para verificar se salva valor original moeda 1 e restaurar quando muda de grupo
Local l010AltGr := ExistBlock("A010ALTG")  //BLOCO PARA SALVAR ACOLS/AHEADER
Local l010aCols := ExistBlock("A010RCOL")  //BLOCO PARA MANIPULAR ACOLS APOS MUDAR GRUPO

lClassifica := IIf(lClassifica == Nil, .F., lClassifica)

If !IsBlind() .and. (IsInCallStack("ATFA010") .Or. IsInCallStack("ATFA240"))
	If AliasInDic("FNG") .and. INCLUI .And. Type("__oGet") == "O"
		nLin := __oGet:obrowse:nAt
		aArea2:=FNG->(GetArea())
		FNG->(DbSetOrder(1))
		If FNG->(DbSeek(xFilial("FNG")+M->N1_GRUPO))
			
			If !Empty(aCols[1,GdFieldPos("N3_TIPO")]) .And. !Empty(__cGrupoFNG)
				If __cGrupoFNG != M->N1_GRUPO
					If !IsBlind() .AND. MsgYesNo(STR0047) //"Essa alteração implicará na perda dos dados digitados, deseja continuar?"

						If lClassifica
							nVOrig1 := aCols[1, GdFieldPos("N3_VORIG1")] //variavel para salvar valor original moeda 1 e restaurar quando muda de grupo
							lVlrSlv := .T.
						EndIf
		
						If l010AltGr		
							//PONTO DE ENTRADA PARA GUARDAR AHEADER / ACOLS ATUAL
							ExecBlock("A010ALTG",.F.,.F.,{aHeader, aCols})
						EndIf
						
						aCols := {}
						__oGet:AddLine(.T.)
						nLin := __oGet:obrowse:nAt
					Else
						lCont  := .F.
						lRet   := .F.
					EndIf
				Else
					lCont:= .F.
					lRet   := .T.
				EndIf
			Else
				__cGrupoFNG := M->N1_GRUPO
			EndIf
			
			If lCont
				
				//Posiciona a SNG para obter o valor maximo de depreciacao
				SNG->(dbSetOrder(1))
				SNG->(MsSeek(xFilial("SNG")+M->N1_GRUPO))
				
				While FNG->(!EOF()) .and. M->N1_GRUPO == FNG->FNG_GRUPO .AND. FNG->FNG_FILIAL == xFilial("FNG")
					aCols[nLin,GdFieldPos("N3_TIPO")]		:= FNG->FNG_TIPO
					aCols[nLin,GdFieldPos("N3_HISTOR")]		:= FNG->FNG_HISTOR
					aCols[nLin,GdFieldPos("N3_TPSALDO")]	:= IiF(!Empty(FNG->FNG_TPSALD)	,FNG->FNG_TPSALD,aCols[nLin,GdFieldPos("N3_TPSALDO")])
					aCols[nLin,GdFieldPos("N3_TPDEPR")]		:= IiF(!Empty(FNG->FNG_TPDEPR)	,FNG->FNG_TPDEPR,aCols[nLin,GdFieldPos("N3_TPDEPR")])
					aCols[nLin,GdFieldPos("N3_TXDEPR1")]	:= IiF(FNG->FNG_TXDEP1 != 0 	,FNG->FNG_TXDEP1,aCols[nLin,GdFieldPos("N3_TXDEPR1")])
					aCols[nLin,GdFieldPos("N3_TXDEPR2")]	:= IiF(FNG->FNG_TXDEP2 != 0 	,FNG->FNG_TXDEP2,aCols[nLin,GdFieldPos("N3_TXDEPR2")])
					aCols[nLin,GdFieldPos("N3_TXDEPR3")]	:= IiF(FNG->FNG_TXDEP3 != 0 	,FNG->FNG_TXDEP3,aCols[nLin,GdFieldPos("N3_TXDEPR3")])
					aCols[nLin,GdFieldPos("N3_TXDEPR4")]	:= IiF(FNG->FNG_TXDEP4 != 0 	,FNG->FNG_TXDEP4,aCols[nLin,GdFieldPos("N3_TXDEPR4")])
					aCols[nLin,GdFieldPos("N3_TXDEPR5")]	:= IiF(FNG->FNG_TXDEP5 != 0 	,FNG->FNG_TXDEP5,aCols[nLin,GdFieldPos("N3_TXDEPR5")])

					If GdFieldPos("N3_CRIDEPR") > 0 .And. GdFieldPos("N3_CALDEPR") > 0
					   aCols[nLin,GdFieldPos("N3_CRIDEPR")]	:= FNG->FNG_CRIDEP//IiF(!Empty(FNG->FNG_TIPDEP) ,FNG->FNG_TIPDEP,aCols[nLin,GdFieldPos("N3_TIPDEPR")])
					   aCols[nLin,GdFieldPos("N3_CALDEPR")]	:= FNG->FNG_CALDEP//IiF(!Empty(FNG->FNG_CALDEP) ,FNG->FNG_CALDEP,aCols[nLin,GdFieldPos("N3_CALDEPR")])
					EndIf

					//Ativos Custo/provisao
					If lAtfCusPrv
						aCols[nLin,GdFieldPos("N3_ATFCPR")]	:= FNG->FNG_ATFCPR
					Endif					

					If lClassifica .And. lVlrSlv
						aCols[1, GdFieldPos("N3_VORIG1")]  := nVOrig1 //salvar valor original moeda 1 e restaurar quando muda de grupo
						AF010ACONV(nVOrig1, "N3_VORIG1")
 					EndIf
 					
					aCols[nLin,GdFieldPos("N3_VMXDEPR")]	:= IiF(FNG->FNG_TPDEPR == '7' 	,SNG->NG_VMXDEPR,0)
					FNG->(DbSkip())
					If FNG->(!EOF()) .and. M->N1_GRUPO == FNG->FNG_GRUPO .AND. FNG->FNG_FILIAL == xFilial("FNG")
						__oGet:AddLine(.T.)
						nLin := __oGet:obrowse:nAt
					EndIf
					
				EndDo
				__cGrupoFNG := M->N1_GRUPO
				
				If l010aCols
					//PONTO DE ENTRADA PARA MANIPULAR ACOLS APOS CARGA DA FNG
					ExecBlock("A010RCOL",.F.,.F.,{aHeader, aCols})
				EndIf
				
			EndIf
		EndIf
		FNG->(RestArea(aArea2))
	EndIf
	RestArea(aArea)
	If (Type('lAtfAuto') == "U" .Or. ! lAtfAuto) .And. Type("__oGet") == "O"
		//Posiciona na primeira linha
		__oGet:GoTo(1)
		__oGet:Refresh()
	EndIf
EndIf
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ADELRºAutor  ³Jair Ribeiro        º Data ³  04/26/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Prepara array de rateio para exclusao                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGATAF                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010ADELR(aRateio,nMaxArray)
Local nx := 0

For nx := 1 to nMaxArray
	If aCols[nx][Len(aCols[nx])]
		If (nPosnAt := IiF(!Empty(aRateio), aScan(aRateio,{|x| x[4] == nx }),0)) > 0
			aRateio[nPosnAt,6] := .T.
		EndIf
	EndIf
Next nx
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AF010VLAEC³ Rev.  ³Fernando Radu Muscalu  ³ Data ³08.06.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao executa os calculos de depreciacao de acordo com os  ³±±
±±³			 ³metodos e o criterio de Exercicio Completo ("03")	para      ³±±
±±³			 ³acumular os valores e retorna-los aos campos relacionados.  ³±±
±±³			 ³Ex: N3_VRDACM1										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AF010VLAEC(nLinha)				 		    			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nLinha - Numeric: Posicao da linha do aCols         		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³True									    				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³X3_VALID dos campos:										  ³±±
±±³          ³N3_TXDEPR1												  ³±±
±±³          ³N3_TXDEPR2												  ³±±
±±³          ³N3_TXDEPR3												  ³±±
±±³          ³N3_TXDEPR4												  ³±±
±±³          ³N3_TXDEPR5 												  ³±±
±±³          ³N3_TPDEPR 												  ³±±
±±³          ³N3_CALDEPR 												  ³±±
±±³          ³N3_CRIDEPR		 										  ³±±
±±³          ³					 										  ³±±
±±³          ³Nas funcoes do rdmake ATFA010A.PRW						  ³±±
±±³          ³AF010AVLR(...)	 										  ³±±
±±³          ³AF010AVlGr(...)	 										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010VLAEC(nLinha)

Local cFldAcum := ""
Local cFldAmpl := ""
Local cFldCAcm := ""

Local nQtdMo	:= 0
Local nI		:= 0
Local nValRet	:= 0
Local nMeses		:= 0
Local nApontMedio   := 0
Local nPosAcum	:= 0
Local nPosAmpl	:= 0
Local nPosValor	:= 0
Local nPosTaxa	:= 0
Local nPosVar	:= 0
Local nPosCAcm	:= 0
Local nPosVrcda	:= 0
Local nPCriDepr	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_CRIDEPR"})
Local nPCalDepr	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_CALDEPR"})
Local nPAquisic	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_AQUISIC"})
Local nPTpDepr	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_TPDEPR"})
Local nPVmxDepr	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_VMXDEPR"})
Local nPPerDepr	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_PERDEPR"})
Local nPVlSalv1	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_VLSALV1"})
Local nPProdMes	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_PRODMES"})
Local nPProdAcm	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_PRODACM"})
Local nPProdAno	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_PRODANO"})
Local nPFimDepr	:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_FIMDEPR"})
Local nPDInDepr		:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_DINDEPR"})

Local aPeriodo	:= {}
Local aVlrAcum	:= {}
Local aVlrAmpl	:= {}
Local aVlrOrig	:= {}
Local aVlrCAcm	:= {}
Local aVlrCda	:= {}
Local aTaxaMes	:= {}
Local aTaxaAux	:= {}
Local aColsClon	:= {}
Local aParamN3	:= Array(9)
Local aCotaM	:= AtfMultMoe(,,{|x| 0})
Local aValores	:= {}

Local dDataCalc	:= stod("")

Local lRet		:= .T.
Local lResidual	:= .F.

Default nLinha := n // linha do acols para a MSGEtDados

If !(cPaisLoc $ "ARG|BRA|COS") .AND. (SN3->(FieldPos("N3_CRIDEPR")) == 0 .OR. SN3->(FieldPos("N3_CALDEPR")) == 0)
	Return(lRet)
Endif

If nPCriDepr == 0 .or. nPCalDepr == 0
	Return(lRet)
Endif

dDataCalc := M->N1_AQUISIC//dDataBase

aColsClon := aClone(aCols)

nPosVar := aScan(aHeader,{|x| alltrim(x[2]) == Alltrim(substr(ReadVar(),4)) })

If nPosVar > 0
	aColsClon[nLinha,nPosVar] := &(ReadVar())
Endif


If alltrim(aColsClon[nLinha,nPCriDepr]) == "03"
	
	If ( Alltrim(aColsClon[nLinha,nPTpDepr]) <> "8" .and. !Empty(aColsClon[nLinha,nPCalDepr]) ) .or. Alltrim(aColsClon[nLinha,nPTpDepr]) == "8"
		
		nQtdMo := AtfMoedas()
		
		For nI := 1 to nQtdMo
			
			If nI <= 9
				cFldAcum := "N3_VRDACM" + ALLTRIM(Str(nI))
				cFldAmpl := "N3_AMPLIA" + ALLTRIM(Str(nI))
				cFldCAcm := "N3_VRCACM" + ALLTRIM(Str(nI))
			Else
				cFldAcum := "N3_VRDAC" + ALLTRIM(Str(nI))
				cFldAmpl := "N3_AMPLI" + ALLTRIM(Str(nI))
				cFldCAcm := "N3_VRCAC" + ALLTRIM(Str(nI))
			Endif
			
			nPosAcum 	:= aScan(aHeader, {|x| alltrim(x[2]) == cFldAcum } )
			nPosAmpl	:= aScan(aHeader, {|x| alltrim(x[2]) == cFldAmpl } )
			nPosCAcm	:= aScan(aHeader, {|x| alltrim(x[2]) == cFldCAcm } )
			
			nPosVrcda	:= aScan(aHeader, {|x| alltrim(x[2]) == "N3_VRCDA" + Alltrim(Str(nI)) } )
			nPosValor	:= aScan(aHeader, {|x| alltrim(x[2]) == "N3_VORIG" + Alltrim(Str(nI)) } )
			nPosTaxa	:= aScan(aHeader, {|x| alltrim(x[2]) == "N3_TXDEPR" + Alltrim(Str(nI))})
			
			If nPosAcum > 0
				Iif(aColsClon[nLinha,nPosAcum] == nil,aColsClon[nLinha,nPosAcum] := CriaVar(cFldAcum), nil )
				
				//se houver valor acumulado, nao efetua nenhum calculo
				//If aColsClon[n,nPosAcum] > 0
				//	Return(.t.)
				//Endif
				
				aAdd(aVlrAcum,0)
			Endif
			
			If nPosAmpl > 0
				Iif(aColsClon[nLinha,nPosAmpl] == nil,aColsClon[nLinha,nPosAmpl] := CriaVar(cFldAmpl), nil )
				aAdd(aVlrAmpl,aColsClon[nLinha,nPosAmpl])
			Endif
			
			If nPosValor > 0
				Iif(aColsClon[nLinha,nPosValor] == nil,aColsClon[nLinha,nPosValor] := CriaVar("N3_VORIG" + ALLTRIM(Str(nI))), nil)
				aAdd(aVlrOrig,{aColsClon[nLinha,nPosValor],X3Decimal("N3_VORIG" + ALLTRIM(Str(nI)))})
			Endif
			
			If nPosTaxa > 0
				Iif(aColsClon[nLinha,nPosTaxa] == nil,aColsClon[nLinha,nPosTaxa] := CriaVar("N3_TXDEPR" + ALLTRIM(Str(nI))), nil)
				aAdd(aTaxaMes,aColsClon[nLinha,nPosTaxa])
			Endif
			
			If nPosCAcm > 0
				Iif(aColsClon[nLinha,nPosCAcm] == nil,aColsClon[nLinha,nPosCAcm] := CriaVar(cFldCAcm), nil)
				aAdd(aVlrCAcm, aColsClon[nLinha,nPosCAcm])
			Endif
			
			If nPosVrcda > 0
				Iif(aColsClon[nLinha,nPosVrcda] == nil,aColsClon[nLinha,nPosVrcda] := CriaVar("N3_VRCDA" + Alltrim(Str(nI))), nil)
				aAdd(aVlrCda, aColsClon[nLinha,nPosVrcda])
			Endif
			
		Next nI
		
		aPeriodo := AtfXPerCal(dDataCalc,aColsClon[nLinha,nPCriDepr],aColsClon[nLinha,nPCalDepr])
		
		//aPeriodo := IIf (Valtype(aPeriodo) == "L",{},aPeriodo)
		
		If ValType(aPeriodo) == "A"
			
			If dDataCalc >= aPeriodo[1] .and. dDataCalc <= aPeriodo[2]
				
				nMesAnt := Month(dDataCalc) - 1
				
				If nMesAnt == 0
					nMesAnt	:= 12
					nAno 	:= Year(dDataCalc)-1
				Else
					nAno	:= Year(dDataCalc)
				Endif
				
				dLastDepr	:= LastDay( stod(Alltrim(Str(nAno)) + StrZero(nMesAnt,2) + "01") )
				dDataDepr	:= LastDay(aPeriodo[1])
				
				aParamN3[1]	:= aVlrOrig[1,1]
				aParamN3[3]	:= 	Iif(nPTpDepr  > 0,aColsClon[nLinha,nPTpDepr] ,0)
				aParamN3[4]	:= 	Iif(nPvmxDepr > 0,aColsClon[nLinha,nPVmxDepr],0)
				aParamN3[5]	:= 	Iif(nPPerDepr > 0,aColsClon[nLinha,nPPerDepr],0)
				aParamN3[6]	:=	Iif(nPVlSalv1 > 0,aColsClon[nLinha,nPVlSalv1],0)
				aParamN3[7]	:=	Iif(nPProdMes > 0,aColsClon[nLinha,nPProdMes],0)
				aParamN3[8]	:=	Iif(nPProdAno > 0,aColsClon[nLinha,nPProdAno],0)
				aParamN3[9] :=	Iif(nPFimDepr > 0,aColsClon[nLinha,nPFimDepr],0)
				
				If Alltrim(aParamN3[3]) <> "8"
					
					If Alltrim(aParamN3[3]) == "9"
						If nPProdAcm > 0
							nMeses := DateDiffMonth(dLastDepr,dDataDepr) + 1
							aParamN3[7] := aColsClon[nLinha,nPProdAcm] / nMeses //Af010MedProd(aColsClon[n,nPProdAcm],dLastDepr,dDataDepr)
							//lResidual := .t.
						Endif
					Endif
					
					While dDataDepr <= dLastDepr
						
						aParamN3[2]	:= aVlrAcum[1]
						
						aTaxaAux := aClone(aTaxaMes)
						
						aTaxaMes := AFatorCalc(aTaxaMes,aPeriodo[1],dDataDepr,,,,aParamN3)
						
						aValores := {	aVlrOrig,;
						aVlrAcum,;
						aVlrAmpl,;
						aVlrCAcm,;
						aVlrCda }
						
						Af010CotaDepr(aTaxaMes,aCotaM,aParamN3,aValores,dDataDepr,,lResidual,nLinha)
						
						If !lResidual
							lResidual := ( Alltrim(aParamN3[3]) == "9" )
						Endif
						
						For nI := 1 to len(aCotaM)
							
							aVlrAcum[nI] += aCotaM[nI]
							
						Next nI
						
						aTaxaMes := aClone(aTaxaAux)
						
						dDataDepr := LastDay(LastDay(dDataDepr)+1)
					EndDo
				Else
					If nPProdAcm > 0
						
						ATFCalcVR(aColsClon[nLinha,nPProdAcm], aColsClon[nLinha,nPProdAno], @aTaxaMes)
						
						For nI := 1 to len(aVlrAcum)
							aVlrAcum[nI] := Round(aTaxaMes[nI] * aVlrOrig[nI,1],aVlrOrig[nI,2])
						Next nI
					Endif
				Endif
			Endif
		Else
			lRet := aPeriodo
		Endif
	Endif
	
	If lRet
		If Len(aVlrAcum) > 0
			For nI := 1 to len(aVlrAcum)
				
				If nI <= 9
					cFldAcum := "N3_VRDACM" + Alltrim(Str(nI))
				Else
					cFldAcum := "N3_VRDAC" + Alltrim(Str(nI))
				Endif
				
				If ( nPosAcum := aScan(aHeader, {|x| alltrim(x[2]) == cFldAcum } ) ) > 0
					aCols[nLinha,nPosAcum] := aVlrAcum[nI]
				Endif
			Next nI
		Endif
		
		If nPDInDepr > 0
			aCols[nLinha,nPDInDepr] := FirstDay(dDataCalc)
		Endif
		
	Endif
	
ElseIf alltrim(aColsClon[nLinha,nPCriDepr]) == "04"
	
	If nPDInDepr > 0
		
		aPeriodo := AtfXPerCal(dDataCalc,aColsClon[nLinha,nPCriDepr],aColsClon[nLinha,nPCalDepr])
		
		If ValType(aPeriodo) == "A"
			aCols[nLinha,nPDInDepr] := aPeriodo[1]
		Else
			lRet := aPeriodo
		Endif
	Endif
	
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Af010CotaDepr³ Rev.  ³Fernando Radu Muscalu  ³ Data ³08.06.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao executa os calculos de depreciacao de acordo com os     ³±±
±±³			 ³metodos e o criterio de Exercicio Completo ("03")	para         ³±±
±±³			 ³acumular os valores e retorna-los aos campos relacionados.  	 ³±±
±±³			 ³Ex: N3_VRDACM1										      	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Af010CotaDepr(aTaxaRef,aCotaM,aParam,aValores,dInDepr,	     ³±±
±±³			 ³				nMoedaVMax)	 								     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aTaxaRef	- Array: Taxa de depreciacao mensal por moeda   	 ³±±
±±³          ³aCotaM	- Array: Valor da Cota depreciada por moeda		   	 ³±±
±±³          ³aParam	- Array: Parametros referente aos campos do SN3   	 ³±±
±±³          ³	aParam[1] - Numeric: Valor Original na Moeda 1			   	 ³±±
±±³          ³	aParam[2] - Numeric: Valor Depreciacao Acumulada na Moeda 1	 ³±±
±±³          ³	aParam[3] - Char: Metodo de Depreciacao						 ³±±
±±³          ³				"1" - Linear									 ³±±
±±³          ³				"2" - Reducao de Saldos							 ³±±
±±³          ³				"3" -                							 ³±±
±±³          ³				"4" - Unidades Produzidas   					 ³±±
±±³          ³				"5" - Horas trabalhadas       					 ³±±
±±³          ³				"6" - Soma dos Digitos       					 ³±±
±±³          ³				"7" - Linear com Valor Maximo de Depreciacao     ³±±
±±³          ³				"8" - Exaustao Linear						     ³±±
±±³          ³				"9" - Exaustao Valor Residual				     ³±±
±±³          ³	aParam[4] - Numeric: Valor Maximo de Depreciacao			 ³±±
±±³          ³	aParam[5] - Numeric: Periodo de Depreciacao      			 ³±±
±±³          ³	aParam[6] - Numeric: Valor de Salvamento	      			 ³±±
±±³          ³	aParam[7] - Numeric: Producao Mensal		      			 ³±±
±±³          ³	aParam[8] - Numeric: Producao Prevista		      			 ³±±
±±³          ³	aParam[9] - N3_FIMDEPR						      			 ³±±
±±³          ³aValores	- Array: Valores Originais por moedas			   	 ³±±
±±³          ³dInDepr	- Data: Inicio de Depreciacao					   	 ³±±
±±³          ³nMoedaVMax- Numeric: Moeda para o Valor Maximo de Depreciacao	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil	    								    				 ³±±
±±³		     ³Por Referencia: aCotaM					    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³AF010VLAEC()			    									 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Af010CotaDepr(aTaxaRef,aCotaM,aParam,aValores,dInDepr,nMoedaVMax,lResid,nLinha)

Local aVlrOrig		:= aClone(aValores[1])
Local aVlrAcum		:= aClone(aValores[2])
Local aVlrAmpl		:= aClone(aValores[3])
Local aVlrCAcm		:= aClone(aValores[4])
Local aVlrCda		:= aClone(aValores[5])

Local cMoedaAtf 	:= GetMV("MV_ATFMOED")
Local cTCalcAF		:= GetMV("MV_TCALCAF",.F.,"0")`

Local nDiferenca	:= 0				// Auxiliar na verificacao de saldo residual.
Local nCusto		:= 0				// Auxiliar Custo de Aquisição
Local nDecimal		:= 0				// Auxiliar número de decimais
Local nI			:= 0				// Auxiliar Contador
Local nMFiscal		:= 0
Local nDecTax		:= 0
Local nPropBase		:= 0
Local nVlrOriSal	:= 0

Local lVlrMxDp		:= .F.
Local lVlrSalv		:= .F.

//Local aCotaDepr	:= If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} ) // Array com as posicoes relativas as cotas de depreciacao nas moedas.

//Default aCotaM 		:= AtfMultMoe(,,{|x| 0})
Default nMoedaVMax  := Iif(Val(GetMv("MV_ATFMDMX",.F.," ")) > 0, Val(GetMv("MV_ATFMDMX")), Val(cMoedaAtf))
Default aParam		:= {}
Default lResid		:= .f.


//³Mapeamento do conteudo de aParam					  ³
//³aParam[1] - N3_VORIG1							  ³
//³aParam[2] - N3_VRDACM1							  ³
//³aParam[3] - N3_TPDEPR							  ³
//³aParam[4] - N3_VMXDEPR							  ³
//³aParam[5] - N3_PERDEPR							  ³
//³aParam[6] - N3_VLSALV1							  ³
//³aParam[7] - N3_PRODMES							  ³
//³aParam[8] - N3_PRODANO							  ³
//³aParam[9] - N3_FIMDEPR							  ³

/*

N3_VRCDA1	- Corr Depr Acumulada
N3_VRCACM1  - Correcao Acumulada Moeda1

*/

nMFiscal := if(SN3->(FieldPos("N3_VLACTXP"))> 0 .And. SN3->(FieldPos("N3_TPDEPR"))> 0, Val(cMoedaAtf), 0) // O vlr zero exclui a condicao da moeda fiscal

lVlrSalv := SN3->(FieldPos("N3_VLSALV1")) > 0 .And. SN3->(FieldPos("N3_TPDEPR")) > 0 .And. aParam[3] == "2" //SN3->N3_TPDEPR == '2'

/*Verificacao do tratamento de valor maximo de depreciacao*/
lVlrMxDp := SN3->(FieldPos("N3_VMXDEPR"))> 0 .AND. nMoedaVMax > 0 .AND. aParam[4] > 0//SN3->N3_VMXDEPR > 0

/*Define regra de proporcionalizacao para outras moedas*/
If lVlrMxDp
	nPropBase 	:= aParam[4] / aVlrOrig[nMoedaVMax,1] + aVlrAmpl[nMoedaVMax]	//SN3->N3_VMXDEPR /(&("N3_VORIG"  + Str(nMoedaVMax,1)) + &("N3_AMPLI" + Str(nMoedaVMax,1)))
ElseIf lVlrSalv
	nPropBase 	:= aParam[6] / (aVlrOrig[1,1] + aVlrAmpl[1])					//SN3->N3_VLSALV1 / SN3->(N3_VORIG1+N3_AMPLIA1)
Endif

/*Implementation*/
If dInDepr <= dDataBase
	
	For nI := 1 to Len( aCotaM )
		
		nDecimal := aVlrOrig[nI,2]	//X3Decimal( "N3_VORIG" + AllTrim(Str(nI)) )
		
		If aTaxaRef[ nI ] # 0
			
			
			nDecTax		:= aVlrOrig[nI,2]	//TAMSX3("N3_VORIG"  + AllTrim(Str(nI)))[2]
			nDeprAcum	:= aVlrAcum[nI]	+ Af010GetSldAcel( Str(nI,1), nLinha )	//&("N3_VRDACM" + Str(nI,1)) + GetSldAcel( Str(nI,1) )
			nCusto		:= aVlrOrig[nI,1] + aVlrAmpl[nI]					//&("N3_VORIG"  + Str(nI,1)) + &("N3_AMPLIA" + Str(nI,1))
			
			// Tratamento da correção Monetária
			If nI == 1
				nDeprAcum	+= aVlrCda[1]	//N3_VRCDA1	// Round( N3_VRCDA1 / RecMoeda( dDataBase, i ), nDecimal )
				nCusto		+= aVlrCAcm[1]	//N3_VRCACM1	// Round( N3_VRCACM1 / RecMoeda( dDataBase, i ), nDecimal )
			Endif
			
			If  nI == nMoedaVMax .And. lVlrMxDp
				//habilita o "Valor maximo de depreciação" no calculo de depreciação na moeda definida
				nCusto	:=	iif(Empty(aParam[4]),nCusto, aParam[4])	//iif(Empty(SN3->N3_VMXDEPR),nCusto, SN3->N3_VMXDEPR)
			ElseIf nI != nMoedaVMax .And. lVlrMxDp
				// Proporcionaliza a base para as outras moedas
				nCusto := ROUND(NOROUND(nCusto * Round(NoRound(nPropBase,nDecTax+1),nDecTax),nDecTax+1),nDecTax)
			Endif
			
			If lVlrSalv .And. nI == 1
				nVlrOriSal := nCusto - aParam[6]	//SN3->N3_VLSALV1
				nCusto := Abs(nCusto - nDeprAcum)
			ElseIf lVlrSalv .And. nI >= 2
				nVlrOriSal := nCusto - ROUND(NOROUND(nCusto * Round(NoRound(nPropBase,nDecTax+1),nDecTax),nDecTax+1),nDecTax)
				nCusto := Abs(nCusto - nDeprAcum)
			EndIf
			
			// Se possuir valor residual, efetua o calculo da cota.
			If  ( !lVlrSalv .And. Abs( nDeprAcum ) <= Abs( nCusto ) ) .Or. ( lVlrSalv .And. Abs( nDeprAcum ) <= Abs( nVlrOriSal ) )
				
				aCotaM[nI] := If( Empty( aParam[9] ),Round( nCusto * aTaxaRef[nI], nDecimal ), 0 )
				
				// Verifica se o valor da cota eh maior do que o valor residual.
				If lVlrSalv
					nDiferenca := Abs(nVlrOriSal) - ( Abs(aCotaM[nI]) + Abs(nDeprAcum) )
				Else
					nDiferenca := Abs(nCusto) - ( Abs(aCotaM[nI]) + Abs(nDeprAcum) )
				EndIf
				
				// Residuo inferior a 1 (uma) unidade monetaria sera adicionado a cota atual.
				If !lVlrSalv .And. Round( nDiferenca, nDecimal ) <= 0.99
					aCotaM[nI] := nCusto - nDeprAcum
				ElseIf lVlrSalv .And. Round( nDiferenca, nDecimal ) <= 0.99
					aCotaM[nI] := nVlrOriSal - nDeprAcum
				ElseIf lResid
					aCotaM[nI] := Round( (nCusto - nDeprAcum) * aTaxaRef[nI],nDecimal )		//Round(nDiferenca * aTaxaRef[nI],nDecimal)
				Endif
			Endif
		Endif
	Next nI
Endif

//a funcao abaixo precisa ser analisada pois nao tem efeito os calculos que sao realizados por ela
If cTCalcAF == "1"	// Saldos Decrescentes
	Degressiva( cMoedaATF, cPerRegres, nMesRegres, aCotaM, aValores, nLinha )
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFA010A  ºAutor  ³Microsiga           º Data ³  02/28/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Degressiva(cMoedaATF, cPeriodo, nMes, aCotaM, aValores, nLinha )

Local aVlrOrig		:= aClone(aValores[1])
Local aVlrAcum		:= aClone(aValores[2])
Local aVlrAmpl		:= aClone(aValores[3])
Local aVlrCAcm		:= aClone(aValores[4])
Local aVlrCda		:= aClone(aValores[5])
Local aVlDepr		:= If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Local aCotas		:= AF010CDegres(cMoedaATF, cPeriodo, nMes)

Local nI			:= 0						//Contador - Auxiliar
Local nVlAtivo		:= 0
Local nDeprAcum		:= 0
Local nDif			:= 0
Local __nQuantas 	:= If(lMultMoed,AtfMoedas(),5)

Local cPos			:= 0						//Posição de Campo - Auxiliar

For nI := 1 to __nQuantas
	
	//Saldo de depreciação acumulada na moeda i --------------------
	
	nDeprAcum := aVlrAcum[nI]	//SN3->( FieldGet( FieldPos(If(i>9,'N3_VRDAC','N3_VRDACM') + cPos ) ) )
	nDeprAcum += Af010GetSldAcel( Alltrim(Str(nI)), nLinha )
	
	If nI == 1
		//Este campo é tratado apenas na moeda 1
		nDeprAcum += aVlrCda[1] //SN3->( FieldGet( FieldPos('N3_VRCDA' + cPos ) ) )
	Endif
	
	//--------------------------------------------------------------
	
	//Valor Total do Ativo na moeda i ------------------------------
	
	nVlAtivo := aVlrOrig[nI,1]	//SN3->( FieldGet( FieldPos('N3_VORIG' + cPos ) ) )
	nVlAtivo += aVlrAmpl[nI]	//SN3->( FieldGet( FieldPos(If(i>9,'N3_AMPLI','N3_AMPLIA') + cPos ) ) )
	
	If nI == 1
		//Este campo é tratado apenas na moeda 1
		nVlAtivo += aVlrCAcm[1]	//SN3->( FieldGet( FieldPos(If(i>9,'N3_VRCAC','N3_VRCACM') + cPos ) ) )
	Endif
	
	//--------------------------------------------------------------
	
	If Abs( nDeprAcum ) < Abs( nVlAtivo )
		
		aVlDepr[nI] := Round( aCotas[nI], aVlrOrig[nI,2] )
		
		nDif := Abs( nVlAtivo ) - ( Abs( aValDepr[2] ) + Abs( nDeprAcum ) )
		
		If Round( nDif, aVlrOrig[nI,2] ) <= 0
			aVlDepr[nI] := nVlAtivo - nDeprAcum
		Endif
	Endif
	
next nI

If lMultMoed
	AtfMultMoe(,, {|x| aCotaM[x] := aCotaDepr[x] })
Else
	aCotaM[1] := aCotaDepr[1]
	aCotaM[2] := aCotaDepr[2]
	aCotaM[3] := aCotaDepr[3]
	aCotaM[4] := aCotaDepr[4]
	aCotaM[5] := aCotaDepr[5]
EndIf

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFA010A  ºAutor  ³Microsiga           º Data ³  02/28/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Af010GetSldAcel( cMoedaATF, nLinha )

Local cFieldAcum	:= 	IIf( val(cMoedaATF) > 9, "N3_VRDAC", "N3_VRDACM" ) + cMoedaAtf

Local nLinCols		:= nLinha
Local nPTipo		:= aScan(aHeader,{|x| alltrim(x[2]) == "N3_TIPO"})
Local nPVlrAcum		:= aScan(aHeader,{|x| alltrim(x[2]) == cFieldAcum})
Local nResult 		:= 0.00

If nPTipo > 0 .and. nPVlrAcum > 0
	
	If Alltrim(aCols[nLinCols,nPTipo]) == "07"
		
		nLinha := aScan(aCols,{|x| Alltrim(x[nPTipo]) $ "01|10"})
		
		If nLinha > 0
			nResult += aCols[nLinha,nPVlrAcum]
		Endif
		
	Endif
	
	If Alltrim(aCols[nLinCols,nPTipo]) $ "01|10"
		
		nLinha := aScan(aCols,{|x| Alltrim(x[nPTipo]) == "07"})
		
		If nLinha > 0
			nResult += aCols[nLinha,nPVlrAcum]
		Endif
		
	Endif
	
Endif

nLinha := nLinCols

Return(nResult)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFA010A  ºAutor  ³Microsiga           º Data ³  02/28/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010CDegres(cMoedaATF,cPeriodo,nMes)

Local aResult		:= If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )					//Valor de Retorno
Local aLiquido		:= If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )					//Valor Liquido - Auxiliar
Local nAnosDecor	:= 0							//Tempo Decorrido em anos desde o início dos cálculos.
Local nAnosRest		:= 0		  					//Tempo restante em anos para o término dos cálculos.
Local aTaxaMax		:= If(lMultMoed, AtfMultMoe(,,{|x| 0}) , {0,0,0,0,0} )
Local i, j			:= 0							//Contador - Auxiliar
Local lUsaCoefic	:= .T.							//Coeficiente aplicado sobre a Taxa de Depreciação

// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)

aTaxaMax   := MaxTxDegr( lUsaCoefic )
nAnosDecor := 1 + ( Year( dDataBase ) - Year( SN3->( N3_DINDEPR ) ) )
nAnosRest  := PrzTotPrev(cMoedaATF) - nAnosDecor

for i := 1 to __nQuantas
	aLiquido[ i ] := SN3->&('N3_VORIG' + Alltrim(Str(i)) )
	for j := 1 to nAnosDecor
		//Regra: Quando a Cota Anual (VlLiquido * Taxa) FOR MENOR QUE (VlLiquido/Anos Restantes)
		//de vida util, considerar (VlLiquido/Anos Restantes).
		if (aLiquido[ i ] * ( aTaxaMax[ i ] / 100 )) < ( aLiquido[ i ] / nAnosRest )
			aResult[ i ] := aLiquido[ i ] / nAnosRest
			aLiquido[ i ] -= aResult[ i ]
		else
			aResult[ i ] := ( aLiquido[ i ] * ( aTaxaMax[ i ] / 100 ) )
			aLiquido[ i ] -= aResult[ i ]
		endif
	next j
	if cPeriodo == 'M'
		aResult[ i ] /= 12
	endif
next i

Return aResult
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010MOEDºAutor  ³Totvs           º Data ³  27/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação do valor máximo da depreciação                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010MOED()
Local cCpo			:= ""
Local dDtConv		:= Ctod("//")
Local nValor		:= 0
Local nDPAcum		:= 0
Local nDPAcBl		:= 0
Local nDPAcMe		:= 0
Local nX			:= 0
Local nPosVOrig		:= 0
Local nLenAcols		:= 0
Local nLAcols		:= 0
Local nPosTipo		:= 0
Local __nQuantas	:= If(lMultMoed,AtfMoedas(),5)
Local aPosVOrig		:= {}
Local aPosVAcum		:= {}
Local aPosVAcBl		:= {}
Local aPosVAcMe		:= {}

cCpo := ReadVar()
If cCpo $ "M->N1_MOEDAQU|M->N1_TXMOEDA"
	aPosVOrig:= If(lMultMoed,AtfMultPos(aHeader,"N3_VORIG"),;
	{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG1" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG2" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG3" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG4" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG5" } ) })
	aPosVAcum:= If(lMultMoed,AtfMultPos(aHeader,"N3_VRDACM"),;
	{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM1" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM2" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM3" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM4" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM5" } ) })
	aPosVAcBl:= If(lMultMoed,AtfMultPos(aHeader,"N3_VRDBAL"),;
	{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDBAL1" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDBAL2" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDBAL3" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDBAL4" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDBAL5" } ) })
	aPosVAcMe:= If(lMultMoed,AtfMultPos(aHeader,"N3_VRDMES"),;
	{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDMES1" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDMES2" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDMES3" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDMES4" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDMES5" } ) })
	nLenAcols := Len(aCols)
	nPosTipo := Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_TIPO" } )
	For nLAcols := 1 To nLenAcols
		dDtConv := If( aCols[nLAcols][nPosTipo] == "02", dDataBase, M->N1_AQUISIC)
		nValor := aCols[nLAcols,aPosVOrig[1]]
		nDPAcum := aCols[nLAcols,aPosVAcum[1]]
		nDPAcBal := aCols[nLAcols,aPosVAcBl[1]]
		For nX := 2 To  __nQuantas
			If aPosVOrig[1] > 0
				If nX == M->N1_MOEDAQU
					aCols[nLAcols,aPosVOrig[nX]] := nValor / If(Empty(M->N1_TXMOEDA),RecMoeda(M->N1_AQUISIC,nX),M->N1_TXMOEDA)
					aCols[nLAcols][aPosVAcum[nX]] := nValor / If(Empty(M->N1_TXMOEDA),RecMoeda(M->N1_AQUISIC,nX),M->N1_TXMOEDA)
				Else
					aCols[nLAcols,aPosVOrig[nX]] := nValor / RecMoeda(dDtConv,nX)
					aCols[nLAcols,aPosVAcum[nX]] := nValor / RecMoeda(M->N1_AQUISIC,nX)
				Endif
			Endif
			If aPosVAcum[1] > 0
				If nX == M->N1_MOEDAQU
					aCols[nLAcols][aPosVAcum[nX]] := nDPAcum / If(Empty(M->N1_TXMOEDA),RecMoeda(M->N1_AQUISIC,nX),M->N1_TXMOEDA)
				Else
					aCols[nLAcols,aPosVAcum[nX]] := nDPAcum / RecMoeda(M->N1_AQUISIC,nX)
				Endif
			Endif
			If aPosVAcBl[1] > 0
				If nX == M->N1_MOEDAQU
					aCols[nLAcols][aPosVAcBl[nX]] := nDPAcBl / If(Empty(M->N1_TXMOEDA),RecMoeda(M->N1_AQUISIC,nX),M->N1_TXMOEDA)
				Else
					aCols[nLAcols,aPosVAcBl[nX]] := nDPAcBl / RecMoeda(M->N1_AQUISIC,nX)
				Endif
			Endif
			If aPosVAcMe[1] > 0
				If nX == M->N1_MOEDAQU
					aCols[nLAcols][aPosVAcMe[nX]] := nDPAcMe / If(Empty(M->N1_TXMOEDA),RecMoeda(M->N1_AQUISIC,nX),M->N1_TXMOEDA)
				Else
					aCols[nLAcols,aPosVAcMe[nX]] := nDPAcMe / RecMoeda(M->N1_AQUISIC,nX)
				Endif
			Endif
		Next
	Next
	If Valtype(oGet) != "U"
		oGet:oBrowse:Refresh()
	EndIf
Endif
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010PERDPºAutor  ³Microsiga           º Data ³  08/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gatilhos para os campos N3_TXDEPR1 e N3_PERDEPR            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                             	          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010PERDP(nLinha)
Local lCalcMes	:= (ALLTRIM(GetMv("MV_CALCDEP",,"1")) == "0")	//Verifica a formula de calculo de depreciacao
Local cVar 		:= ReadVar()
Local nTxVal	:= &(ReadVar())
Local nVal		:= 0

Default nLinha := n // linha do acols para a MSGEtDados

If "N3_TXDEPR" $ cVar
	If nTxVal > 0
		nVal	:= (100/nTxVal)
		nVal 	:= Round(IiF(lCalcMes,(nVal*12),nVal),0)
	ElseIf IsBlind() .And. Type("M->N3_PERDEPR") <> "U"
		nVal	:= M->N3_PERDEPR
	EndIf

ElseIf "N3_PERDEPR" $ cVar

	If nTxVal > 0
		nVal := If(lCalcMes,(nTxVal/12),nTxVal)
		nVal := (100/nVal)
	EndIf

	If IsBlind() .And. nTxVal == 0 .And. Type("M->N3_TXDEPR1") <> "U" //Tratamento para rotina automática
		nVal := M->N3_TXDEPR1
	ElseIf AllTrim(aCols[nLinha,5]) $ "1|7"	     
		AF010TXDP(nVal)
	Else
		nVal := 0
		AF010TXDP(nVal)
	Endif
EndIf

Return nVal

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010PERDPºAutor  ³Microsiga           º Data ³  11/01/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gatilhos para os campos N3_TXDEPR2...5                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                             	          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010TXDP(nTxDep,nLinha)
Local cVar 		:= ReadVar()
Local nQtdMo    := AtfMoedas()
Local nI        := 0  
Local nPosTaxa  := 0

Default nTxDep	:= 0
Default nLinha	:= n //linha do acols para a MSGEtDados

If "N3_PERDEPR" $ cVar
	For nI := 1 To nQtdMo
		nPosTaxa := aScan(aHeader, {|x| AllTrim(x[2]) == "N3_TXDEPR" + Alltrim(Str(nI))})
		If nPosTaxa > 0
			aCols[nLinha,nPosTaxa] := nTxDep
		EndIf
	Next nI
Endif

Return

//--------------------------------------------------------------------------------
//AVP
//--------------------------------------------------------------------------------
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AFAvpAtf   ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 11/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida existencia das informacoes necessarias para AVP na    ³±±
±±³          ³ base Ativo Fixo							 								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ AFAvpAtf(lHelp)					                               ³±±
±±³Parametros³ lHelp -> Mostra Help       			                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AFAvpAtf(lHelp)

Local lRet := .F.

DEFAULT lHelp := .F.

If AliasIndic("FNF") .and. AliasIndic("FNF") .and. ;
	!Empty( SN1->( FieldPos( "N1_DTAVP" ) ) ) .And. ;
	!Empty( SN1->( FieldPos( "N1_INDAVP" ) ) ) .And.;
	FindFunction("AFCalcAVP") .and. ;
	FindFunction("ATFA450") .and. ;
	FindFunction("ATFA440")
	
	lRet := .T.
	
Endif

If !lRet .and. lHelp
	Help("  ",1,"NOAVPATF",,STR0035,1,1) //"Processo de AVP para o módulo não está completamente implementado. Verifique documentação."
Endif

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AFAvpAtf2  ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 11/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida existencia das informacoes necessarias para AVP na    ³±±
±±³          ³ base Ativo Fixo (AVP PARCELA)			 	                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ AFAvpAtf2(lHelp)					                            ³±±
±±³Parametros³ lHelp -> Mostra Help       			                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AFAvpAtf2(lHelp)

Local lRet := .F.

lAvpAtf := If(FindFunction("AFAvpAtf"),AFAvpAtf(),.f.)

DEFAULT lHelp := .F.

If lAvpAtf .and. AliasIndic("FNF") .and. AliasIndic("FNN") .and. AliasIndic("FNO") .and. ;
	!Empty( SN1->( FieldPos( "N1_DTAVP" ) ) ) .And. ;
	!Empty( SN1->( FieldPos( "N1_INDAVP" ) ) ) .And.;
	!Empty( SN1->( FieldPos( "N1_TPAVP" ) ) ) .And. ;
	FindFunction("AFCalcAVP") 

	lRet := .T.

Endif

If !lRet .and. lHelp
	Help("  ",1,"NOAVPATF",,STR0053,1,1)		//"Processo de AVP para o módulo não está completamente implementado. Verifique documentação."
Endif

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FA010VldAvp³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 11/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida preenchimento dos campos necessarios para AVP         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ FA010VldAvp(dDataAVP,cIndAVP)                                ³±±
±±³Parametros³ dDataAvP -> Data de realizacao do bem                        ³±±
±±³          ³ cIndAvp  -> Codigo do indice financeiro utilizado p/ calcular³±±
±±³          ³             o valor presente do vem 								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA010VldAvp(dDataAVP,cIndAVP)
Local lRet		:= .F.
Local lRet14	:= .F.
Local cVar		:= ReadVar()
Local aReg14	:= {}  //Acols auxiliar da AcolsAVP em tempo de inclusao
Local nPosVlr	:= 0
Local nX        := 0
Local nY        := 0
Local nUsado	:= 0
Local nCntFor	:= 0
Local nQtdEntid:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
Local cCampos	:= "N3_TIPO/N3_HISTOR/N3_TPSALDO/N3_VORIG1/N3_CCONTAB/N3_CUSTBEM/N3_SUBCCON/N3_CLVLCON"
Local __nQuantas := AtfMoedas()
Local nAVPMan   := 0

DEFAULT dDataAVP	:= Ctod("//")
DEFAULT cIndAVP	:= ""

//Alimento aHeader da tela APV
If Len(aHeadAVP) == 0

	For nX := 2 to __nQuantas
		cCampos += "/N3_VORIG" + cValtoChar(nX)
	Next nX

	//novas entidades contaveis
	For nX := 5 to nQtdEntid
		cCampos += "/N3_EC"+StrZero(nX, 2)+"DB"
	Next

	//Monta aHeader do AVP
	AtfX3AVP( "SN3", cCampos , Type('lAtfAuto')== "L" .And. lAtfAuto )

Endif

nPosTpSld := aScan( aHeadAvp, { |x| AllTrim( x[2] ) == "N3_TPSALDO" } )

//AVP
//Verifica de o AVP esta implantado na base
lAvpAtf := If(FindFunction("AFAvpAtf"),AFAvpAtf(),.f.)

//Se os campos referente a AVP estiverem em branco
//devo validar como OK mas sem calculos ou geracao do Tipo 14
If !lAvpAtf .or. lCopia
	lRet := .T.
ElseIf (cVar == "M->N1_INDAVP" .And. Empty(cIndAVP)) .Or. (cVar == "M->N1_DTAVP")
	lRet := .T.	
Else
	If cVar == "M->N1_INDAVP" .And. !Empty(cIndAVP)
		FIT->(dbSetOrder(1))
		If !(FIT->(MsSeek(xFilial("FIT")+M->N1_INDAVP)))
			Help("  ",1,"NOINDAVP",,STR0054,1,1)  //"Código de indice financeiro não cadastrado."
		Else
			lRet := .T.
		Endif
	ElseIf !Empty(cIndAVP) .And. !Empty(dDataAVP)
		lRet := .T.
	Endif

	If lRet
		//Pego Indice - Ultimo valor
		cCodInd  := M->N1_INDAVP
		cPeriodo := GetAdvFVal("FIT","FIT_PERIOD", xFilial("FIT") + M->N1_INDAVP)
		nTaxa		:= AtfRetInd(cCodInd,M->N1_INIAVP /*dDataProc*/)
		nValVP	:= 0
		nValAVP	:= 0
		nRecno	:= 1
		//Atualiza a taxa em tela
		M->N1_TAXAVP := nTaxa

		//Gera movimento tipo 14 para cada Tipo 10 existente no detalhe da ficha de ativo
		lRet14 := AF010Ger14(aReg14)

		//Se foi criado algum retistro Tipo 14, atualizo aCols
		If lRet14
			For nX := 1 to Len(aReg14)
				For nY := 1 to __nQuantas
					nPosVlr  := aScan( aHeadAvp, { |x| AllTrim( x[2] ) == "N3_VORIG" + cValToChar(nY) } )
					nAVPMan  := Ascan( aHeadAvp , {|e| Alltrim(e[2])   == "N3AVPPLAN" } )
					If nPosVlr > 0
						nValItem := aReg14[nX][nPosVlr]
						If Alltrim(M->N1_TPAVP) != '2'
							If nValItem > 0 .And. nAVPMan > 0 .And. aReg14[nX][nAVPMan] > 0 .And. nY == 1
								nValAVP      := aReg14[nX][nAVPMan]
								nTaxa        := AFCalcTx(cCodInd,nValItem,nValAVP,M->N1_INIAVP,M->N1_DTAVP)
								M->N1_TAXAVP := nTaxa
							Else
								AFCalcAVP("C",nTaxa,cCodInd,nValItem,cPeriodo,M->N1_INIAVP,@nValVP,@nValAVP,M->N1_DTAVP)
							EndIf

							//Atualizo o valor no aColsAVP
							If nValAVP > 0
								aReg14[nX][nPosVlr] := nValAVp

								nPos	:= aScan( aColsAvp, { |x| AllTrim( x[nPosTpSld] ) == aReg14[nX][nPosTpSld] } )

								If nPos == 0
									AADD(aColsAvp, aReg14[nX])
								Else
									aColsAvp[nPos][nPosVlr] := aReg14[nX][nPosVlr]
								Endif
							Endif
						EndIf
					EndIf
				Next nY
			Next nX
		Endif
	Endif

Endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AF010Ger14 ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 11/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera registro 14 - Inclusao (tela AVP)					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ AF010Ger14(aReg14)			                                  ³±±
±±³Parametros³ aReg14 - > array com a estrutura dos campos a serem apresenta³±±
±±³          ³             dos na tela de AVP. Esta tela eh acionada atraves³±±
±±³          ³             do botao AVP presente na tela de inclusao do AVP ³±±
±±³          ³             Passado como referencia para ser atualizado      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010Ger14(aReg14)
Local lRet      := .F.
Local nInc      := 1
Local nX        := 0
Local nPos      := 0
Local nLinha    := 0
Local nUsado2	  := 0
Local nPosDado  := 0
Local nPosTpSal := 0
Local nPosTipo  := 0
Local nPosSald  := 0

DEFAULT aReg14 := {}  //Acols auxiliar da AcolsAVP em tempo de inclusao

nPosTpSal  := aScan( aHeadAVP, { |x| AllTrim( x[2] ) == "N3_TPSALDO"  } )
nPosTpMov  := aScan( aHeadAVP, { |x| AllTrim( x[2] ) == "N3_TIPO"        } )
nPosTipo   := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_TIPO"     } )
nPosSald   := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_TPSALDO"  } )

For nInc := 1 To Len( aCols )
	//Busca os tipos 10 para gerar os tipos 14
	If aCols[nInc][nPosTipo] $ "10"

		//Verifico se tenho registro do tipo 14 para o Tipo 10 + Tipo Saldo
		nPos := aScan( aReg14, { |x| AllTrim( x[nPosSald] ) == Alltrim(aCols[nInc][nPosTpSal]) } )

		//Caso nao exista registro do tipo 14 para o Tipo 10 + Tipo Saldo
		//Incluo um registro tipo 14 + Tipo Saldo
		If nPos == 0
			nUsado2 := Len(aHeadAvp)+1
			nLinha  := Len(aReg14)+1
			AADD(aReg14,Array( nUsado2 ))
			aReg14[nLinha][nUsado2] := .F.

			For nX := 1 to Len(aHeadAvp)
				nPosDado	:= aScan( aHeader, { |x| AllTrim( x[2] ) == AllTrim(aHeadAvp[nX][2])  } )
				aReg14[nLinha][nX] := aCols[nInc,nPosDado]
			Next
			aReg14[nLinha][nPosTpMov] := '14'
		Endif

		lRet := .T.

	Endif
Next


Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Af010Avp   ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 11/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao chamada do botao AVP na tela da ficha do ativo        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Af010Avp()

Local lEnchBar		:= .T.									// Se a janela de diálogo possuirá enchoicebar (.T.)
Local lPadrao		:= .F.									// Se a janela deve respeitar as medidas padrões do Protheus (.T.) ou usar o máximo disponível (.F.)
Local nMinY			:= 400									// Altura mínima da janela
Local aSize			:= MsAdvSize(lEnchBar, lPadrao, nMinY)
Local cCadastro		:= STR0048  //"Calculo AVP"
Local cLinhaOk		:= "AllwaysTrue"						// Funcao executada para validar o contexto da linha atual do aCols (Localizada no Fonte GS1008)
Local cTudoOk		:= "AllwaysTrue"						// Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
Local cIniCpos		:= ""									// Nome dos campos do tipo caracter que utilizarao incremento automatico.
Local nFreeze		:= 000									// Campos estaticos na GetDados.
Local aAlter		:= {}									// Campos a serem alterados pelo usuario
Local cFieldOk		:= "AllwaysTrue"						// Funcao executada na validacao do campo
Local cSuperDel		:= "AllwaysTrue"						// Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
Local cDelOk		:= "AllwaysTrue"						// Funcao executada para validar a exclusao de uma linha do aCols
Local nX			:= 0
Local lContinua		:= .F.

//AVP2
//Verifica implementacao do AVP e AVP parcela
If lAvpAtf2 == NIL
	lAvpAtf2 := If(FindFunction("AFAvpAtf2"),AFAvpAtf2(.T.),.F.)
Endif


If AF010TPAVP()	//Valida se o tipo de AVP e valido

	//Para classificação patrimonial 'Orçamento de Provisão de despesas' que possua Tipo de AVP por parcela, 
	//o cálculo do AVP será realizado posteriormente através da rotina de apuração de provisões.
	If !(lAvpAtf2 .and. M->N1_TPAVP == '2' .AND. M->N1_PATRIM = 'O')
	
		FA010VldAvp(M->N1_DTAVP,M->N1_INDAVP)
		
		//Monta tela do AVP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definiçãod dos Objetos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlgAVP TITLE cCadastro From aSize[7],aSize[2] to aSize[6],aSize[5] of oMainWnd PIXEL
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Estrutura de Panels³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPanelAvp			:= TPanel():New(0,0,'',oDlgAVP,, .T., .T.,, ,100,100,.T.,.T. )
		oPanelAvp:Align 	:= CONTROL_ALIGN_ALLCLIENT
		
		If Len(aHeadAvp) > 0
			For nX := 1 to Len(aHeadAvp)
				If AllTrim( aHeadAvp[nX][2] ) $ "N3_HISTOR/N3_CCONTAB/N3_CUSTBEM/N3_SUBCCON/N3_CLVLCON"		
					AADD(aAlter, aHeadAvp[nX][2])
				Endif
			Next
		Endif	
		
		oGetAvp	:= MsNewGetDados():New(0,0,100,100,GD_UPDATE,cLinhaOk,cTudoOk,cIniCpos,aAlter,nFreeze,Len(aColsAVP),cFieldOk,cSuperDel,cDelOk,oPanelAvp,aHeadAvp,aColsAvp)
		oGetAvp:oBrowse:Align:= CONTROL_ALIGN_ALLCLIENT
		
		ACTIVATE MSDIALOG oDlgAvp ON INIT EnchoiceBar(oDlgAvp,{||nOpca:=1,If(MsgYesNo(STR0036,STR0037),(aColsAVP := aClone(oGetAvp:aCols),oDlgAvp:End()),nOpca:=0)},{||oDlgAvp:End()}) CENTERED	//"Confirma Alteracao?"###"Atenção"
	Else
		Help( " ", 1, "AF010NOAVP",, STR0055, 1, 0 )  //"Para classificação patrimonial 'Orçamento de Provisão de despesas' que possua Tipo de AVP por parcela, o cálculo do AVP será realizado posteriormente através da rotina de apuração de provisões."
	Endif	
Endif

Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AF010Grv14 ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 11/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera registro 14 no Acols (SN3) para Gravacao do SN3         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ AF010Grv14(aCols14)			                                  ³±±
±±³Parametros³ aCols14 - > array com a estrutura do SN3 Tipo 10 a partir do ³±±
±±³          ³             qual sera gerado o regitro Tipo 14 (AVP)         ³±±
±±³          ³             Passado como referencia para ser atualizado      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010Grv14(aCols14)
Local lRet       := .F.
Local nInc       := 1
Local nX         := 0
Local nPos       := 0
Local nLinha     := 0
Local nUsado2    := 0
Local nPosDado   := 0
Local nPosTpSal  := 0
Local nPosTipo   := 0
Local nPosSald   := 0
Local nPosVMax   := 0
Local nPosVSav   := 0
Local nVlrTp10   := 0
Local nVlrMax    := 0
Local nVlrSav    := 0
Local nProp      := 0
Local nMoedaAtf  := Val(GetMV("MV_ATFMOED"))
Local nMoedaVMax := Iif(Val(GetMv("MV_ATFMDMX",.F.," ")) > 0, Val(GetMv("MV_ATFMDMX")), nMoedaAtf )

// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)
Local aPosVOrigX:= If(lMultMoed,AtfMultPos(aHeader,"N3_VORIG"),;
	{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG1" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG2" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG3" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG4" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG5" } ) })

Local aPosVDep:= If(lMultMoed,AtfMultPos(aHeader,"N3_VRDACM"),;
	{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM1" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM2" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM3" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM4" } ),;
	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM5" } ) })

DEFAULT aCols14 := {}    //Acols auxiliar da Acols em tempo de gravacao


//AVP2
//Verifica implementacao do AVP e AVP parcela
If lAvpAtf2 == NIL
	lAvpAtf2 := If(FindFunction("AFAvpAtf2"),AFAvpAtf2(.T.),.F.)
Endif

//Para classificação patrimonial 'Orçamento de Provisão de despesas' que possua Tipo de AVP por parcela
//o cálculo do AVP será realizado posteriormente através da rotina de apuração de provisões.
If !(lAvpAtf2 .and. M->N1_TPAVP == '2' .and. M->N1_PATRIM == 'O')

	//Arrays utilizados nesta rotina
	//aCols = aCols da GetDados do SN3 da inclusao do imobilizado (PRIVATE)
	//aCols14 = array contendo copia do registro SN3 tipo 10 e depois atualizado com os dados do AVP (LOCAL POR REFERENCIA)
	//aColsAVP = aCols da Getdados da tela de AVP (STATIC)
	
	//Valida os dados do AVP
	FA010VldAvp(M->N1_DTAVP,M->N1_INDAVP)

	nPosTpSal := aScan( aHeadAVP, { |x| AllTrim( x[2] ) == "N3_TPSALDO"  } )
	nPosTipo  := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_TIPO"  } )
	nPosSald  := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_TPSALDO"  } )
	nPosVlr01 := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_VORIG1"  } )
	nPosVMax  := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_VMXDEPR" } )
	nPosVSav  := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_VLSALV1" } )


	For nInc := 1 To Len( aCols )
		//Busca os tipos 10 para gerar os tipos 14
		If aCols[nInc][nPosTipo] $ "10"

			//Verifico se tenho registro do tipo 14 para o Tipo 10 + Tipo Saldo
			nPos := aScan( aColsAVP, { |x| AllTrim( x[nPosTpSal] ) == Alltrim(aCols[nInc][nPosSald]) } )

			//Caso exista registro do tipo 14 para o Tipo 10 + Tipo Saldo
			//Incluo um registro tipo 14 + Tipo Saldo no aCols14
			If nPos > 0
				nUsado2 := Len(aHeader)+1
				AADD(aCols14,aClone(aCols[nInc])) //Copio a linha do tipo 10
				nLinha  := Len(aCols14)

				//Se a linha nao esta deletada, vou gravar no array aCols14
				//Que posteriormente sera incluido no aCols do SN3 antes de gravar a tabela
				If !aCols14[nLinha][nUsado2]
					For nX := 1 to Len(aHeadAVP)
						nPosDado	:= aScan( aHeader, { |x| AllTrim( x[2] ) == AllTrim(aHeadAvp[nX][2])  } )
						aCols14[nLinha][nPosDado] := aColsAvp[nPos,nX]
					Next
				Endif

				For nX := 1 to __nQuantas
					//Acerto o valor maximo de depreciacao e valor de salvamento
					//Acho a proporcao entre o valor do Tipo 10 liquido e Bruto
					//Esse proporcao sera aplicada ao valor maximo de depreciacao e de salvamento
					nVlrTp10 := aCols[nInc][aPosVOrigX[nX]] - aCols14[nLinha][aPosVOrigX[nX]]
					nProp 	:= (nVlrTp10 / aCols[nInc][aPosVOrigX[nX]])

					If nX == nMoedaVMax
						nVlrMax  := aCols[nInc][nPosVMax]
						aCols[nInc][nPosVMax]     := nVlrMax * nProp
						aCols14[nLinha][nPosVMax] := nVlrMax - aCols[nInc][nPosVMax]
					EndIf

					If nX == 1
						nVlrSav                   := aCols[nInc][nPosVSav]
						aCols[nInc][nPosVSav]     := nVlrSav * nProp
						aCols14[nLinha][nPosVSav] := nVlrSav - aCols[nInc][nPosVSav]
					EndIf

					//Calcula a Depreciação Acumulada
					aCols[nInc][aPosVDep[nX]]  		:= aCols[nInc][aPosVDep[nX]] * nProp
					aCols14[nLinha][aPosVDep[nX]]   -= aCols[nInc][aPosVDep[nX]]
					//Atualizo os valores da linha do tipo 10 diminuindo o valor de AVP Constituicao
					aCols[nInc][aPosVOrigX[nX]] -= aCols14[nLinha][aPosVOrigX[nX]]
				Next nX
			Endif
			
			lRet := .T.
			
		Endif
	Next
EndIf

Return lRet



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AtfX3AVP   ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 11/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le a estrutura do arquivo SX3                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ atfx3avp(cAlias1,cCampos)                                    ³±±
±±³Parametros³ cAlias1 - > Tabela referente aos campos							 ³±±
±±³          ³ cCampos - > String contendo nome dos campos a serem lidos SX3³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AtfX3AVP( cAlias1, cCampos ,lAuto )

Local nOrdSx3	:= SX3->(IndexOrd())
Local cUsado	:= ""
Local aCampos	:= {}
Local nX			:= 0
Local nTamCpo	:= SX3->(Len(X3_CAMPO))

DEFAULT cAlias1 := ""
DEFAULT cCampos := ""
DEFAULT lAuto   := .F.

aCampos := STRTOKARR(cCampos,"/")

For nX := 1 to Len(aCampos)

	dbSelectArea("SX3")
	dbSetOrder(2)
	If SX3->(MsSeek( Padr(aCampos[nX],nTamCpo )))
		IF X3USO(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL

			cUsado := SX3->X3_USADO
			
			//Transformo em string o conteudo de SX3->X3_CBOX
			//Este tratamento eh feito pois a MsNewGetDados nao trata como combo
			// se SX3->X3_CBOX for igual a #Function()
			cCombo := SX3->X3_CBOX
			If Substr(cCombo,1,1) == "#"
				cCombo := &(Alltrim(Substr(cCombo,2)))
			Endif
			
			aAdd( aHeadAvp ,{ AllTrim(X3Titulo()) ,SX3->X3_CAMPO ;
				,SX3->X3_PICTURE ,SX3->X3_TAMANHO ;
				,SX3->X3_DECIMAL ,SX3->X3_VALID ;
				,SX3->X3_USADO ,SX3->X3_TIPO ;
				,SX3->X3_F3 ,SX3->X3_CONTEXT ;
				,cCombo ,SX3->X3_RELACAO})
		EndIf
	EndIf
Next


If lAuto
	AADD( aHeadAvp, { "N3AVPPLAN","N3AVPPLAN", "", TamSX3("N3_VORIG1")[1], TamSX3("N3_VORIG1")[2],, cUsado, "N", cAlias1, "V", ""} )
	AADD( aHeadAvp, { "N3AVPREAL","N3AVPREAL", "", TamSX3("N3_VORIG1")[1], TamSX3("N3_VORIG1")[2],, cUsado, "N", cAlias1, "V", ""} )
EndIf

SX3->(dbSetOrder(nOrdSx3))


return .t.



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AFStartAvp ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 11/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Reinicia o aCols e aHeader do AVP						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AFStartAvp()

aColsAvp := {}
aHeadAvp := {}

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AF010AVCLS³ Autor ³Alvaro Camillo Neto    ³ Data ³ 30/09/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o preenchimento do campo N1_PATRIM em função das    ³±±
±±³ 		 ³ opções disponíveis na tabela auxiliar do ativo SN0 07.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAATF                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AF010AVCLS()
Local lRet 		:= .T.
Local aArea 	:= GetArea()
Local cPatrim  := M->N1_PATRIM

SN0->(dbSetOrder(1)) //N0_FILIAL+N0_TABELA+N0_CHAVE
If SN0->(!MsSeek( xFilial("SN0") + "07" + cPatrim))
	Help( " ", 1, "AF010AVCLS",,STR0034, 1, 0 ) // "Classificação do ativo incorreta , verifique a tabela 07 dos dados auxiliares do ativo"
	lRet := .F.
EndIf

RestArea(aArea)
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Atf010x3tituloºAutor³Fernando Radu Muscaluº Data ³ 02/12/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o titulo do campo no dic SX3.						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                             	          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Atf010x3titulo(cCampo)

Local cRet		:= ""

Local aAreaSX3	:= SX3->(GetArea())

Default cCampo := ReadVar()

If Valtype(cCampo) == "C"
	SX3->(DbSetOrder(2))
	SX3->(DbSeek(cCampo))
	cRet := SX3->(X3TITULO())
Endif

RestArea(aAreaSX3)
Return(cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ATXDP  ºAutor  ³Renan Guedes      º Data ³  12/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função utilizada como WHEN dos campos de taxa da depreciaçãoº±±
±±º          ³N3_TXDEPR                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ATXDP(nLinha)

Local lRet			:= .T.
Local nPosN3TpDp 	:= Ascan(aHeader, {|e| Alltrim(e[2]) == "N3_TPDEPR" } )
Local cTpDepr 		:= ""

Default nLinha 		:= n

cTpDepr := IIf(nPosN3TpDp > 0, aCols[nLinha][nPosN3TpDp], '')

If cTpDepr == "A"
	lRet := .F.
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A010VInAVPºAutor  ³Alvaro Camillo Neto º Data ³  13/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação do campo de inicio de AVP                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010VInAVP()
Local lRet := .T.

If M->N1_INIAVP < M->N1_AQUISIC
	Help( " ", 1, "AF010INIAVP",,STR0044, 1, 0 ) // "Data de Inicio do AVP deve ser maior ou igual que a data de aquisição do ativo"
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010TPAVPºAutor  ³Mauricio Pequim Jr. º Data ³  15/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação do campo de tipo de AVP                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AF010TPAVP()
Local lRet := .T.

//AVP2
//Verifica implementacao do AVP e AVP parcela
If lAvpAtf2 == NIL
	lAvpAtf2 := If(FindFunction("AFAvpAtf2"),AFAvpAtf2(.T.),.F.)
Endif

//Para classificação patrimonial 'Orçamento de Provisão de despesas' que possua Tipo de AVP por parcela
//o cálculo do AVP será realizado posteriormente através da rotina de apuração de provisões.
If lAvpAtf2
	If M->N1_TPAVP == '2' .and. M->N1_PATRIM != 'O'
		Help( " ", 1, "AF010TPAVP",,STR0051, 1, 0 ) //'O tipo de AVP por parcela somente pode ser utilizada para classificação patrimonial "Orçamento de Provisão de despesas". Para as demais classificações, utilizar tipo AVP igual a Total.'
		lRet := .F.
	Endif
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010VlGrMºAutor  ³Alvaro Camillo Neto º Data ³  13/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o movimento de implantação pode ser gravado     º±±
±±º          ³ protegendo a alteracao do registro de movimentacao         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010VlGrM(lInclui,cBase,cItem,cTipo,cSeq,cSeqReav)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaSN4 := SN4->(GetArea())

If !lInclui
	// Caso o indice exista, busca pelo indice para o tratamento de multiplos tipos de saldo
	If !Empty(SN4->(IndexKey(9)))
		SN4->(dbSetOrder(9)) //N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO+N4_SEQREAV+N4_SEQ+DTOS(N4_DATA)+N4_OCORR
		If SN4->(MsSeek(xFilial("SN4") +cBase+cItem+cTipo+cSeqReav+cSeq ))
			lRet := .F.
		EndIf
	Else // Caso contrario, busca no indice antigo
		SN4->(dbSetOrder(1)) //N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO+DTOS(N4_DATA)+N4_OCORR
		If SN4->(MsSeek(xFilial("SN4") +cBase+cItem+cTipo ))
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aAreaSN4)
RestArea(aArea)
Return  lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010VLocºAutor  ³Alvaro Camillo Neto º Data ³  15/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função de validação do campo N1_LOCAL                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010VLoc()
Local lRet    := .T.
Local cDescri := ""                                               
Local nX      := 1
Local nPosLoc := 0

lRet := Vazio() .Or. ExistCpo( "SNL", M->N1_LOCAL )


If IsInCallStack("AtfMod3")
	nPosLoc := aScan(aHeader,{|x| AllTrim(x[2]) == "N3_LOCAL"})
	If nPosLoc > 0
		While nx <=Len(aCols)
			aCols[nx][nPosLoc]:= M->N1_LOCAL
			nx++
		Enddo	
	EndIf
EndIf

If lRet
	cDescri := GetAdvFVal("SNL","NL_DESCRIC", xFilial("SNL") + M->N1_LOCAL)
EndIf 
	
M->N1_DLOCAL := cDescri

If Type("oGet") == "O"
	oGet:oBrowse:Refresh()
EndIf 

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF10aExcId ºAutor ³Microsiga           º Data ³  02/29/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a exclusao dos movimentos do SN4 do bem quando      º±±
±±º          ³com o mesmo ID                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF10aExcId(cBase,cItem,cTipo,cSeqReav,cSeq,cIdMov,aRecAtf)
Local aArea    := GetArea()
Local aAreaSN4 := SN4->(GetArea())

SN4->(dbSetOrder(9))//N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO+N4_SEQREAV+N4_SEQ+DTOS(N4_DATA)+N4_OCORR

If SN4->(MsSeek(xFilial("SN4") + cBase + cItem + cTipo + cSeqReav + cSeq ))
	While SN4->(!EOF()) .And. SN4->(N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO+N4_SEQREAV+N4_SEQ) == xFilial("SN4") + cBase + cItem + cTipo + cSeqReav + cSeq
		If Alltrim(SN4->N4_IDMOV) == Alltrim(cIdMov)
			RecLock("SN4",.F.)
			dbDelete()
			FkCommit()
			msUnlock()
			//grava em array os recnos utilizados para integracao com PCO
			Pco_aRecno(aRecAtf, "SN4", 3)  //exclusao
		EndIf
		SN4->(dbSkip())
	EndDo
EndIf

RestArea(aAreaSN4)
RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AFXLGrp   ºAutor  ³Alvaro Camillo Neto º Data ³  03/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Limpa a variavel de grupo de bens                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AFXLGrp()
	__cGrupoFNG := ""
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ATPSALºAutor ³TOTVS				 º Data ³  22/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função de validação do campo N3_TPSALD                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ATPSAL()
Local lRet := .T.

If FunName() == "ATFA010" // Validacao valida apenas para a rotina ATFA010

	If n <= nOriginal
		Help(" ",1,"AFA010NAOP")
		lRet := .F.
	Endif 

Endif

Return lRet

//AVP2
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ProvisºAutor³Microsiga           º Data ³  05/30/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gero os provisorios caso o bem de orcamento                º±±
±±º          ³ possua depreciacao acumulada                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010Provis(cBase,cItem)
Local aArea    := GetArea()
Local aAreaSN4 := SN4->(GetArea())
Local aAreaSN1 := SN1->(GetArea())
Local aAVPMan  := {}
Local lRet     := .T.

If Type('lAtfAuto')== "L" .And. lAtfAuto .And. Type('aAutoItens')== "A" 
	aAVPMan := aClone(aAutoItens) 
Else
	aAVPMan := {}	
EndIf

//Posiciono no SN4
SN4->(DBSETORDER(1))
SN1->(DBSETORDER(1))

If SN1->(MsSeek(xFilial("SN1") + cBase + cItem ))
	If SN4->(MsSeek(xFilial("SN4")+SN1->(N1_CBASE+N1_ITEM)+'01'+Dtos(dDatabase)+'06')) .Or. SN4->(MsSeek(xFilial("SN4")+SN1->(N1_CBASE+N1_ITEM)+'10'+Dtos(dDatabase)+'20'))
		//Incluo os novo bens (se houve depreciacao)
		lAvpAtf2 := If(FindFunction("AFAvpAtf2"),AFAvpAtf2(),.f.)
		If lAvpAtf2
			//Se o bem for classificado como Orcamento e o AVP deste for por parcela
			//Verifico se ouve depreciacao e gero o ativo de provisao
			If SN1->N1_PATRIM == 'O' .and. SN1->N1_TPAVP == '2'
				MsgRun(STR0057,"",{|| lRet := AF460Apur(.T.,SN1->N1_GRUPO,SN4->N4_IDMOV,dDatabase,aAVPMan) })//"Convertendo Bem Aguarde"
				Pergunte("AFA010",.F.)
			Endif
		Endif
	EndIf
EndIf

RestArea(aAreaSN1)
RestArea(aAreaSN4)
RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010CANPrvºAutor  ³Microsiga           º Data ³  05/30/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Excluo os provisorios relacionados ao bem                  º±±
±±º          ³ de orcamento em exclusao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF010CANPrv(cBaseSup,cItemSup)

Local lRet := .T.
Local aArea := GetArea()
Local aRecFNO := {}

DEFAULT cBaseSup := ""
DEFAULT cItemSup := ""

If Empty(cBaseSup) .or. Empty(cItemSup)
	lRet := .F.
Endif

//Posiciono no SN4
//Incluo os novo bens (se houve depreciacao)
If lRet .and. (lAvpAtf2 := If(FindFunction("AFAvpAtf2"),AFAvpAtf2(),.f.))

	dbSelectArea("FNO")
	FNO->(dbSetOrder(3)) //Filial + BaseSup + ItemSup
	If FNO->(MsSeek(xFilial("FNO")+cBaseSup+cItemSup))

		//Enquanto for o mesmo ATIVO SUPERIOR
		While !( FNO->(Eof()) ) .AND. xFilial("FNO")+cBaseSup+cItemSup == FNO->(FNO_FILIAL+FNO_BASESP+FNO_ITEMSP)

			SN1->(dbSetOrder(1))
			If SN1->(MsSeek(xFilial("SN1")+FNO->(FNO_CBASE+FNO_ITEM)))
				//Obtenho os recnos dos filhos para posterior exclusao
				aadd(aRecFNO,{ FNO->(Recno()) } )
			Endif				
			FNO->(dbSkip())		
		Enddo
	Endif
	
	//Estorno o provisorio
	If Len(aRecFNO) > 0
		MsgRun(STR0058,"",{|| AF460EstPrv(aRecFNO,1,.T.) })//"Convertendo Bem Aguarde"
	Endif

	Pergunte("AFA010",.F.)
	
Endif

RestArea(aArea)

Return lRet


//BPI - Baixa de Provisao de Imobilizado
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010UPRJ  ³Autor  ³Mauricio Pequim Jr     ³ Data ³ 24/07/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o When do campo N1_PROJETO a partir da implementacao  ³±±
±±³          ³ da Baixa de Provisao de Imobilizados                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AF010UPRJ()

Local lRet := .F.

//Verifico se a Baixa de Provisao de Imobilizado esta implantada
Local lBpiAtf := If(FindFunction("AFVldBpi"),AFVldBpi(),.F.)

//Apenas bens que nao tenham sido geradas por projeto poderao ter acesso ao campo N1_PROJETO
If Alltrim(M->N1_ORIGEM) != "ATFA430"
	If lBpiAtf
		//Se processo de Inclusao
		If Inclui
			lRet := .T.
		//Se processo de Alteracao
		ElseIf Altera 
			If Empty( M->N1_PROJETO ) 
				lRet := .T.
			//Verifica se esse bem NAO possui relacionamento de execuao com projeto
			ElseIf !(FaVRelPrj(3,xFilial("FNJ")+M->N1_PROJETO+M->N1_CBASE+M->N1_ITEM))
				lRet := .T.
			Endif					
		Endif
	Endif
Endif

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010VLPRJ ³Autor  ³Mauricio Pequim Jr     ³ Data ³ 26/07/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao dos campos N1_PROJETO e N1_PROJREV a partir da     ³±±
±±³          ³ implementacao da Baixa de Provisao de Imobilizados           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AF010VLPRJ()

Local lRet := .T.                           

//Verifico se a Baixa de Provisao de Imobilizado esta implantada
If FindFunction("AFVldBpi") .and. AFVldBpi()
	lRet := Vazio().Or.ExistCpo('FNB',M->N1_PROJETO,,,,.F.)
Endif

Return lRet	

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AF010AQPAD ³Autor  ³Alvaro Camillo Neto     ³ Data ³ 04/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Função para determinar qual o códido do lançamento padrão     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ATFA010                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function AF010AQPAD(cTipoATF,lEstorno)
Local cPadrao := ""

Default lEstorno := .F. 

If lEstorno
	If cTipoATF $ "01*10"
		cPadrao := "805"
	ElseIf cTipoATF $ "02,05"
		cPadrao := "806"
	ElseIf cTipoATF $ "03*13"
	    cPadrao := "807"
	ElseIf cTipoATF == "04"
		cPadrao := "808" 
	ElseIf cTipoATF == "11"
		cPadrao := "822"
	Else
		cPadrao := "80B"
	EndIf
Else
	If cTipoATF $ "01*10"
		cPadrao := "801"
	ElseIf cTipoATF $ "02,05"
		cPadrao := "802"
	ElseIf cTipoATF $ "03*13"
	    cPadrao := "803"
	ElseIf cTipoATF == "04"
		cPadrao := "804" 
	ElseIf cTipoATF == "11"
		cPadrao := "821"
	Else
		cPadrao := "80A"
	EndIf
EndIf

Return cPadrao






//MRG
//-- MARGEM GERENCIAL (TIPO 15) -----

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Af010Margem ³ Autor ³ Mauricio Pequim Jr   ³ Data ³ 10/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao chamada do botao Margem na tela da ficha do ativo     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Af010Margem()

Local lEnchBar		:= .T.									// Se a janela de diálogo possuirá enchoicebar (.T.)
Local lPadrao		:= .F.									// Se a janela deve respeitar as medidas padrões do Protheus (.T.) ou usar o máximo disponível (.F.)
Local nMinY			:= 400									// Altura mínima da janela
Local aSize			:= MsAdvSize(lEnchBar, lPadrao, nMinY)
Local cCadastro		:= "Margem Gerencial"
Local cLinhaOk		:= "AllwaysTrue"						// Funcao executada para validar o contexto da linha atual do aCols (Localizada no Fonte GS1008)
Local cTudoOk		:= "AllwaysTrue"						// Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
Local cIniCpos		:= ""									// Nome dos campos do tipo caracter que utilizarao incremento automatico.
Local nFreeze		:= 000									// Campos estaticos na GetDados.
Local aAlter		:= {}									// Campos a serem alterados pelo usuario
Local cFieldOk		:= "AllwaysTrue"						// Funcao executada na validacao do campo
Local cSuperDel		:= "AllwaysTrue"						// Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
Local cDelOk		:= "AllwaysTrue"						// Funcao executada para validar a exclusao de uma linha do aCols
Local nX			:= 0
Local lContinua		:= .F.
//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)

//Para classificação patrimonial 'Orçamento de Provisão de despesas' que possua Tipo de AVP por parcela, 
//o cálculo do AVP será realizado posteriormente através da rotina de apuração de provisões.
If lMargem .and. !Empty(M->N1_MARGEM) .and. !Empty(M->N1_REVMRG)

	If FA010MrgVld(M->N1_MARGEM,M->N1_REVMRG)
		
		//Monta tela da Margem Gerencial
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definiçãod dos Objetos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlgMrg TITLE cCadastro From aSize[7],aSize[2] to aSize[6],aSize[5] of oMainWnd PIXEL
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Estrutura de Panels³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPanelMrg			:= TPanel():New(0,0,'',oDlgMrg,, .T., .T.,, ,100,100,.T.,.T. )
		oPanelMrg:Align 	:= CONTROL_ALIGN_ALLCLIENT
		
		If Len(aHeadMrg) > 0
			For nX := 1 to Len(aHeadMrg)
				If AllTrim( aHeadMrg[nX][2] ) $ "N3_HISTOR/N3_CCONTAB/N3_CUSTBEM/N3_SUBCCON/N3_CLVLCON"		
					AADD(aAlter, aHeadMrg[nX][2])
				Endif
			Next
		Endif	
		
		oGetMrg	:= MsNewGetDados():New(0,0,100,100,GD_UPDATE,cLinhaOk,cTudoOk,cIniCpos,aAlter,nFreeze,Len(aColsMrg),cFieldOk,cSuperDel,cDelOk,oPanelMrg,aHeadMrg,aColsMrg)
		oGetMrg:oBrowse:Align:= CONTROL_ALIGN_ALLCLIENT
		
		ACTIVATE MSDIALOG oDlgMrg ON INIT EnchoiceBar(oDlgMrg,{||nOpca:=1,If(MsgYesNo(STR0036,STR0037),(aColsMrg := aClone(oGetMrg:aCols),oDlgMrg:End()),nOpca:=0)},{||oDlgMrg:End()}) CENTERED	//"Confirma Alteracao?"###"Atenção"
	Endif	
Endif	


Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AF010Grv15 ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 10/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera registro 15 no Acols (SN3) para Gravacao do SN3         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ AF010Grv15(aCols15)			                                ³±±
±±³Parametros³ aCols15 - > array com a estrutura do SN3 Tipo 10 a partir do ³±±
±±³          ³             qual sera gerado o regitro Tipo 15 (Margem)      ³±±
±±³          ³             Passado como referencia para ser atualizado      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010Grv15(aCols15)
Local lRet       := .F.
Local nInc       := 1
Local nX         := 0
Local nPos       := 0
Local nLinha     := 0
Local nUsado2    := 0
Local nPosDado   := 0
Local nPosTpSal  := 0
Local nPosTipo   := 0
Local nPosSald   := 0
Local nPosVMax   := 0
Local nPosVSav   := 0
Local nVlrTp10   := 0
Local nVlrMax    := 0
Local nVlrSav    := 0
Local nProp      := 0
Local nMoedaAtf  := Val(GetMV("MV_ATFMOED"))
Local nMoedaVMax := Iif(Val(GetMv("MV_ATFMDMX",.F.," ")) > 0, Val(GetMv("MV_ATFMDMX")), nMoedaAtf )

// *******************************
// Controle de multiplas moedas  *
// *******************************
Local __nQuantas := If(lMultMoed,AtfMoedas(),5)
Local aPosVOrigX:= If(lMultMoed,AtfMultPos(aHeader,"N3_VORIG"),;
{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG1" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG2" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG3" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG4" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VORIG5" } ) })

Local aPosVDep:= If(lMultMoed,AtfMultPos(aHeader,"N3_VRDACM"),;
{ 	Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM1" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM2" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM3" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM4" } ),;
Ascan(aHeader	, {|e| Alltrim(e[2]) == "N3_VRDACM5" } ) })

//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem	:= If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)
Local aColsAlt	:= aClone(aCols)
Local nPos15	:= 0

DEFAULT aCols15 := {}    //Acols auxiliar da Acols em tempo de gravacao

//Arrays utilizados nesta rotina
//aCols = aCols da GetDados do SN3 da inclusao do imobilizado (PRIVATE)
//aCols15 = array contendo copia do registro SN3 tipo 10 e depois atualizado com os dados da Margem Gerencial (LOCAL POR REFERENCIA)
//aColsMRG = aCols da Getdados da tela de Margem Gerencial (STATIC)
If lMargem .and. !Empty(M->N1_MARGEM) .and. !Empty(M->N1_REVMRG)

	nPosTpSal := aScan( aHeadMrg, { |x| AllTrim( x[2] ) == "N3_TPSALDO"  } )
	nPosTipo  := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_TIPO"     } )
	nPosSald  := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_TPSALDO"  } )
	nPosVlr01 := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_VORIG1"   } )
	nPosVMax  := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_VMXDEPR"  } )
	nPosVSav  := aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_VLSALV1"  } )
	
	
	For nInc := 1 To Len( aCols )
		//Busca os tipos 10 para gerar os tipos 15
		If aCols[nInc][nPosTipo] $ "10#13"
			
			//Verifico se tenho registro do tipo 15 para o Tipo 10 + Tipo Saldo preexistente
			nPos15 := aScan( aColsAlt , { |x| AllTrim( x[nPosTipo] ) + AllTrim( x[nPosSald] ) == "15" + Alltrim(aCols[nInc][nPosSald]) } )

//			nPos15 := aScan( aColsAlt , { |x| AllTrim( x[1] ) + AllTrim( x[2] )  ==  AllTrim( cEtpFND ) + AllTrim( cItmFND ) } ) 
			If nPos15 == 0

				//Verifico se tenho registro do tipo 15 para o Tipo 10 + Tipo Saldo
				nPos := aScan( aColsMRG, { |x| AllTrim( x[nPosTpSal] ) == Alltrim(aCols[nInc][nPosSald]) } )
				
				//Caso exista registro do tipo 15 para o Tipo 10 + Tipo Saldo
				//Incluo um registro tipo 15 + Tipo Saldo no aCols15
				If nPos > 0
	
					nUsado2 := Len(aHeader)+1
					AADD(aCols15,aClone(aCols[nInc])) //Copio a linha do tipo 10/13
					nLinha  := Len(aCols15)
					
					//Se a linha nao esta deletada, vou gravar no array aCols14
					//Que posteriormente sera incluido no aCols do SN3 antes de gravar a tabela
					If !aCols15[nLinha][nUsado2]
						For nX := 1 to Len(aHeadMRG)
							nPosDado	:= aScan( aHeader, { |x| AllTrim( x[2] ) == AllTrim(aHeadMRG[nX][2])  } )
							aCols15[nLinha][nPosDado] := aColsmRG[nPos,nX]
						Next
					Endif
					
					For nX := 1 to __nQuantas
						//Acerto o valor maximo de depreciacao e valor de salvamento
						//Acho a proporcao entre o valor do Tipo 10 liquido e Bruto
						//Esse proporcao sera aplicada ao valor maximo de depreciacao e de salvamento
						nProp 	:= (aCols15[nLinha][aPosVOrigX[nX]] / aCols[nInc][aPosVOrigX[nX]])
						
						If nX == nMoedaVMax
							nVlrMax                   := aCols[nInc][nPosVMax]
							aCols[nInc][nPosVMax]     := nVlrMax * nProp
							aCols15[nLinha][nPosVMax] := nVlrMax - aCols[nInc][nPosVMax]
						EndIf
						
						If nX == 1
							nVlrSav                   := aCols[nInc][nPosVSav]
							aCols[nInc][nPosVSav]     := nVlrSav * nProp
							aCols15[nLinha][nPosVSav] := nVlrSav - aCols[nInc][nPosVSav]
						EndIf
						
						//Calcula a Depreciação Acumulada
						aCols[nInc][aPosVDep[nX]]  		:= aCols[nInc][aPosVDep[nX]] * nProp
						aCols15[nLinha][aPosVDep[nX]]   -= aCols[nInc][aPosVDep[nX]]
	 
 					Next nX
				Endif
			
				lRet := .T.
			Endif
			
		Endif
	Next
EndIf

Return lRet



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AtfX3MRG   ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 10/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le a estrutura do arquivo SX3                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ atfx3MRG(cAlias1,cCampos)                                    ³±±
±±³Parametros³ cAlias1 - > Tabela referente aos campos					    ³±±
±±³          ³ cCampos - > String contendo nome dos campos a serem lidos SX3³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AtfX3MRG( cAlias1, cCampos )

Local nOrdSx3	:= SX3->(IndexOrd())
Local cUsado	:= ""
Local aCampos	:= {}
Local nX			:= 0
Local nTamCpo	:= SX3->(Len(X3_CAMPO))

DEFAULT cAlias1 := ""
DEFAULT cCampos := ""

aCampos := STRTOKARR(cCampos,"/")

For nX := 1 to Len(aCampos)
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	If SX3->(MsSeek( Padr(aCampos[nX],nTamCpo )))
		IF X3USO(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
			
			cUsado := SX3->X3_USADO
			
			//Transformo em string o conteudo de SX3->X3_CBOX
			//Este tratamento eh feito pois a MsNewGetDados nao trata como combo
			// se SX3->X3_CBOX for igual a #Function()
			cCombo := SX3->X3_CBOX
			If Substr(cCombo,1,1) == "#"
				cCombo := &(Alltrim(Substr(cCombo,2)))
			Endif
			
			aAdd( aHeadMRG ,{ AllTrim(X3Titulo()) ,SX3->X3_CAMPO ;
							,SX3->X3_PICTURE ,SX3->X3_TAMANHO ;
							,SX3->X3_DECIMAL ,SX3->X3_VALID ;
							,SX3->X3_USADO ,SX3->X3_TIPO ;
							,SX3->X3_F3 ,SX3->X3_CONTEXT ;
							,cCombo ,SX3->X3_RELACAO})
		EndIf
	EndIf
Next

SX3->(dbSetOrder(nOrdSx3))

return .t.



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AFStartMrg ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 10/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Reinicia o aCols e aHeader da Margem gerencial               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AFStartMrg()

aColsMrg := {}
aHeadMrg := {}

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FA010MrgVld³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 10/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida preenchimento dos campos necessarios para AVP         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ FA010MrgVld(cMargem,cRevMrg)                                 ³±±
±±³Parametros³ cMargem -> Código da regra de margem gerencial               ³±±
±±³          ³ cRevMrg -> código da revisao da regra de margem gerencial    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA010MrgVld(cMargem,cRevMrg)

Local lRet		:= .F.
Local lRet15	:= .F.
Local aReg15	:= {}  //Acols auxiliar da AcolsMRG em tempo de inclusao
Local nPosVlr	:= 0
Local nX        := 0
Local nY        := 0
Local nProp		:= 1
Local nQtdEntid:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
Local cCampos	:= "N3_TIPO/N3_HISTOR/N3_TPSALDO/N3_VORIG1/N3_CCONTAB/N3_CUSTBEM/N3_SUBCCON/N3_CLVLCON"
Local __nQuantas := AtfMoedas()
//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)
Local nValM1	:= 0

DEFAULT cMargem := ""
DEFAULT cRevMrg	:= ""

//Alimento aHeader da tela Margem Gerencial
If Len(aHeadMrg) == 0
	
	For nX := 2 to __nQuantas
		cCampos += "/N3_VORIG" + cValtoChar(nX)
	Next nX
	
	//novas entidades contaveis
	For nX := 5 to nQtdEntid
		cCampos += "/N3_EC"+StrZero(nX, 2)+"DB"
	Next
	
	//Monta aHeader da Margem Gerencial
	AtfX3Mrg( "SN3", cCampos )
	
Endif

nPosTpSld := aScan( aHeadMrg, { |x| AllTrim( x[2] ) == "N3_TPSALDO" } )

//Se os campos referente a AVP estiverem em branco
//devo validar como OK mas sem calculos ou geracao do Tipo 15
If !lMargem .or. Empty(cMargem) 
	
	//Caso o codigo de margem tenha sido zerado, limpo o campo de 
	If lMargem .and. Empty(cMargem)
		M->N1_REVMRG := ""
	Endif

	lRet := .T.
Else
	If Empty(cRevMrg)
		cRevMrg := IIf(FindFunction("AF470GetRev"),AF470GetRev(cMargem),"")	
	Endif	

	FNQ->(dbSetOrder(1))
	If !(FNQ->(MsSeek(xFilial("FNQ")+cMargem+cRevMrg)))
		Help("  ",1,"NOMARGEM",,STR0063,1,1)    //"Regra de Margem Gerencial não cadastrada"
		lRet := .F.
	ElseIf FNQ->FNQ_STATUS == "2"  //Revisado 
		Help("  ",1,"MARGEMREV",,STR0064,1,1)	//"Regra de Margem Gerencial possui revisão posterior. Utilize a ultima revisão ativa da regra de margem gerencial"
		lRet := .F.
	ElseIf FNQ->FNQ_MSBLQL == "1"  //Bloqueado
		Help("  ",1,"MARGEMBLQ",,STR0065,1,1)	//"Regra de Margem Gerencial bloqueada para uso. Utilize outra regra cadastrada"
		lRet := .F.
	Else	
		lRet := .T.
	Endif
	
	If lRet
		//Pego Indice - Ultimo valor
		cTipo  		:= FNQ->FNQ_TIPO
		nValTaxa  	:= If(cTipo == "1", FNQ->FNQ_PERCEN, FNQ->FNQ_VLRFIX)
		nRecno	:= 1
		
		//Carrego o codigo da revisao ativa
		M->N1_REVMRG := FNQ->FNQ_REV
				
		//Gera movimento tipo 15 para cada Tipo 10 existente no detalhe da ficha de ativo
		lRet15 := AF010Ger15(aReg15)
		
		//Se foi criado algum retistro Tipo 14, atualizo aCols
		If lRet15
			For nX := 1 to Len(aReg15)
				For nY := 1 to __nQuantas
					nPosVlr	 := aScan( aHeadMrg, { |x| AllTrim( x[2] ) == "N3_VORIG" + cValToChar(nY) } )
					If nPosVlr > 0
						nValItem := aReg15[nX][nPosVlr]

						//Atualizo o valor no aColsAVP
						If nValTaxa > 0
							If cTipo == "1"		//Percenual
								aReg15[nX][nPosVlr] := aReg15[nX][nPosVlr] * (nValTaxa/100)
							Else				//Falor Fizo
								aReg15[nX][nPosVlr] := nValTaxa
							Endif

							nPos := aScan( aColsMrg, { |x| AllTrim( x[nPosTpSld] ) == aReg15[nX][nPosTpSld] } )
							
							If nPos == 0
								AADD(aColsMrg, aReg15[nX])
							Else
								aColsMrg[nPos][nPosVlr] := aReg15[nX][nPosVlr]
							Endif
						Endif
					EndIf
				Next nY
			Next nX
		Endif
	Endif
	
Endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AF010Ger15 ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 10/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera registro 15 - Inclusao (tela Margem Gerencial)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ AF010Ger15(aReg15)			                                ³±±
±±³Parametros³ aReg15 - > array com a estrutura dos campos a serem apresenta³±±
±±³          ³             dos na tela de Margem. Esta tela eh acionada     ³±±
±±³          ³             atraves do botao Margem presente na tela de      ³±±
±±³          ³             inclusao da margem Gerencial						³±±
±±³          ³             Passado como referencia para ser atualizado      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010Ger15(aReg15)

Local lRet		:= .F.
Local nInc		:= 1
Local nX			:= 0
Local nPos		:= 0
Local nLinha	:= 0
Local nUsado2	:= 0
Local nPosDado := 0
Local nPosTpSal:= 0
Local nPosTipo	:= 0
Local nPosSald := 0

DEFAULT aReg15 := {}  //Acols auxiliar da AcolsAVP em tempo de inclusao

nPosTpSal	:= aScan( aHeadMrg, { |x| AllTrim( x[2] ) == "N3_TPSALDO"  } )
nPosTpMov	:= aScan( aHeadMrg, { |x| AllTrim( x[2] ) == "N3_TIPO"  } )
nPosTipo	:= aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_TIPO"  } )
nPosSald	:= aScan( aHeader , { |x| AllTrim( x[2] ) == "N3_TPSALDO"  } )

For nInc := 1 To Len( aCols )
	//Busca os tipos 10 para gerar os tipos 15
	If aCols[nInc][nPosTipo] $ "10#13"
		
		//Verifico se tenho registro do tipo 15 para o Tipo 10 + Tipo Saldo
		nPos := aScan( aReg15, { |x| AllTrim( x[nPosSald] ) == Alltrim(aCols[nInc][nPosTpSal]) } )
		
		//Caso nao exista registro do tipo 15 para o Tipo 10 + Tipo Saldo
		//Incluo um registro tipo 15 + Tipo Saldo
		If nPos == 0
			nUsado2 := Len(aHeadMrg)+1
			nLinha  := Len(aReg15)+1
			AADD(aReg15,Array( nUsado2 ))
			aReg15[nLinha][nUsado2] := .F.
			
			For nX := 1 to Len(aHeadMrg)
				nPosDado	:= aScan( aHeader, { |x| AllTrim( x[2] ) == AllTrim(aHeadMrg[nX][2])  } )
				aReg15[nLinha][nX] := aCols[nInc,nPosDado]
			Next
			aReg15[nLinha][nPosTpMov] := '15'
		Endif
		
		lRet := .T.
		
	Endif
Next

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A010MrgWhen³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 10/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ When do campo N1_MARGEM                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Permitir ou nao a digitacao do campo N1_MARGEM               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010MrgWhen()

Local lRet := .T.
Local aArea := GetArea()
Local aAreaSN3 := SN3->(GetArea())

//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)

//PRV
//Verifica implementacao da Controle de Provisao
Local lProvis := If(FindFunction("AFPrvAtf"),AFPrvAtf(),.F.)


//Se o tratamento de Margem Gerencial nao estiver implementado, nao posso alterar o campo N1_MARGEM
If !lMargem
	lRet := .F.
Endif

//PRV
//Se o tratamento de controle de provisao estiver preenchido, nao se aplica esse controle
If lProvis .and. lRet .and. !Empty(M->N1_PROVIS)
	lRet := .F.
Endif

//Bens ligados a projeto nao tem margem gerencial
//Bens que possuam AVP nao podem ter margem gerencial
If lRet .and. (!Empty(M->N1_PROJETO) .or. !Empty(M->N1_INDAVP))
	lRet := .F.
Endif
	
//Se a ficha de imobilizado ja possuir bem do tipo 15, nao posso alterar o campo N1_MARGEM
If lRet
	SN3->(dbSetOrder(1))  //N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_SEQ
	If SN3->(MsSeek(xFilial("SN3")+M->N1_CBASE+M->N1_ITEM+"15"))  //Ja existe regra de margem gerencial
		lRet := .F.
	Endif
Endif

RestArea(aAreaSN3)
RestArea(aArea)
	     
Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A010AvpWhen³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 10/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ When do campo N1_INDAVP                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Permitir ou nao a digitacao do campo N1_INDAVP               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010AVPWhen()

Local lRet := .T.
Local aArea := GetArea()

//MRG
//Verifica implementacao da Margem Gerencial
Local lMargem := If(FindFunction("AFMrgAtf"),AFMrgAtf(),.F.)

//PRV
//Verifica implementacao da Controle de Provisao
Local lProvis := If(FindFunction("AFPrvAtf"),AFPrvAtf(),.F.)

//Se o tratamento de Margem Gerencial nao estiver implementado, nao se aplica esse controle
If lMargem .and. !Empty(M->N1_MARGEM)
	lRet := .F.
Endif
	
//PRV
//Se o tratamento de controle de provisao estiver preenchido, nao se aplica esse controle
If lProvis .and. lRet .and. !Empty(M->N1_PROVIS)
	lRet := .F.
Endif

RestArea(aArea)
	     
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A010PrvWhen³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 04/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ When do campo N1_PROVIS                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Permitir ou nao a digitacao do campo N1_PROVIS               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//PRV
Function A010PrvWhen()

Local lRet := .T.
Local aArea := GetArea()
Local aAreaSN3 := SN3->(GetArea())

//PRV
//Verifica implementacao da Controle de Provisao
Local lProvis := If(FindFunction("AFPrvAtf"),AFPrvAtf(),.F.)

//Se o tratamento de Controle de Provisao estiver implementado, nao posso alterar o campo N1_MARGEM
If !lProvis
	lRet := .F.
Endif

//Bens ligados a projeto nao podem ser relacionados a um controle de provisão
//Bens que possuam AVP nao podem ser relacionados a um controle de provisão
//Bens que possuam margem gerencial nao podem ser relacionados a um controle de provisão
If lRet .and. (!Empty(M->N1_PROJETO) .or. !Empty(M->N1_INDAVP) .or. !Empty(M->N1_MARGEM))
	lRet := .F.
Endif
	
//Se a ficha de imobilizado ja estiver relacionada a um controle de provisão, nao posso alterar o campo N1_PROVIS
If lRet .and. !Empty(SN1->N1_PROVIS)
	FNX->(dbSetOrder(2))  //FNX_FILIAL+FNX_CBASE+FNX_ITEM+FNX_TIPO+FNX_TPSALD
	If FNX->(MsSeek(xFilial("FNX")+M->N1_CBASE+M->N1_ITEM))  //Ja existe regra de margem gerencial
		lRet := .F.
	Endif
Endif	

RestArea(aAreaSN3)
RestArea(aArea)
	     
Return lRet


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FA010PrvVld³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 08/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida preenchimento dos campos necessarios para Provisao    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ FA010PrvVld(cProvis)			                                ³±±
±±³Parametros³ cMargem -> Código da regra de margem gerencial               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA010PrvVld(cProvis)

Local lRet		:= .F.
Local cRevPrv	:= ""

//PRV
//Verifica implementacao do controle de provisao
Local lProvis := If(FindFunction("AFPrvAtf"),AFPrvAtf(),.F.)

DEFAULT cProvis := ""

//Se os campos referente a Provisao estiverem em branco
If !lProvis .or. Empty(cProvis) 
	lRet := .T.
Else
	cRevPrv := IIf(FindFunction("AF490GetRev"),AF490GetRev(cProvis,.F.),"")	

	FNU->(dbSetOrder(1))
	If !(FNU->(MsSeek(xFilial("FNU")+cProvis+cRevPrv)))
		Help("  ",1,"NOPROVIS",,STR0067,1,1)	//"Controle de Provisão não cadastrado"
		lRet := .F.
	ElseIf FNU->FNU_MSBLQL == "1"  //Bloqueado
		Help("  ",1,"PROVISBLQ",,STR0069,1,1)		//"Controle de provisão bloqueado para uso. Utilize outro controle de provisão"
		lRet := .F.
	ElseIf (FNU->FNU_STATUS $ "0/3")  //1 = Ativo; A = Pendente Realizacao
		Help("  ",1,"PROVISATV",,STR0068,1,1)		//"Controle de provisão possui status que não permite relacionamento de bens de execução. Apenas controles de provisão com status Ativo ou Pendente Realização podem ser relacionadas a um imobilizado."
		lRet := .F.
	Else	
		lRet := .T.
	Endif
Endif

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A010GrvAVP³ Autor ³ Alvaro Camillo Neto    ³ Data ³ 22/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A010GrvAVP(lContabiliza,nTotal,nHdlPrv,cLoteAtf)
Local cIdProcAVP := ""
Local cTipoSLD     := SN3->N3_TPSALDO
Local aRet       := {0,0}
Local nPosAVP    := 0
Local nPosTipo   := 0
Local nPosTipSld := 0
Local nX         := 0
Local aAux       := {}
Local nValRlz    := 0

//Obtenho o ID de processo
cIdProcAVP	:= GetSxeNum('FNF','FNF_IDPROC','FNF_IDPROC'+cEmpAnt,3)
//Gravo o movimento de constituicao do AVP pela inclusao do bem
AfGrvAvp(cFilAnt,"1",SN1->N1_INIAVP,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_TPSALDO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,SN3->N3_VORIG1,lContabiliza,@nTotal,@nHdlPrv,cLoteAtf,SN3->(RECNO()),cIdProcAVP,/*aRecCtb*/,/*lBxTotal*/,SN4->N4_IDMOV)


If Type('lAtfAuto')== "L" .And. lAtfAuto .And. Type('aAutoItens')== "A"
	aAVPMan := aClone(aAutoItens)

	For nX := 1 to Len(aAVPMan)
		aAux       := aAVPMan[nX]
		nPosTipSld := ascan(aAux,{|x| Alltrim(x[1]) == 'N3_TPSALDO'})
		nPosTipo   := ascan(aAux,{|x| Alltrim(x[1]) == 'N3_TIPO'})
		nPosAVPRZ  := ascan(aAux,{|x| Alltrim(x[1]) == 'N3AVPREAL'})
		If nPosTipSld > 0 .And. nPosAVPRZ > 0
			If Alltrim(aAux[nPosTipSld][2]) == Alltrim(cTipoSLD) .And. Alltrim(aAux[nPosTipo][2]) == "10"
				nValRlz := aAux[nPosAVPRZ][2]
				Exit
			EndIf
		EndIf
	Next nX
	
	If nValRlz > 0
		//Gravo o movimento de realização do AVP pela inclusao do bem
		//a taxa será zero, pois o valor foi informado
		AfGrvAvp(cFilAnt,"2",SN1->N1_INIAVP,SN3->N3_CBASE,SN3->N3_ITEM,SN3->N3_TIPO,SN3->N3_TPSALDO,SN3->N3_BAIXA,SN3->N3_SEQ,SN3->N3_SEQREAV,nValRlz,lContabiliza,@nTotal,@nHdlPrv,cLoteAtf,SN3->(RECNO()),cIdProcAVP,/*aRecCtb*/,/*lBxTotal*/,SN4->N4_IDMOV,/*nValPres*/,/*cRotina*/,/*cArquivo*/,/*nRecFNF*/,/*lCvMtdDpr*/,/*cIndAvp*/,/*cPerInd*/,0.0,/*dDtExecAVP*/)

	EndIf
EndIf

//Confirmo o ID do processo nas tabelas de controle
ConfirmSX8()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFA010A  ºAutor  ³Microsiga           º Data ³  02/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ACHSC( cFieldTarget )

Local nI		:= 0
Local nPosField	:= aScan( aHeader, {|x| x[2] == cFieldTarget} )
Local cItem		:= &(ReadVar())

If nPosField > 0
	For nI := 1 to Len( aCols )
			aCols[nI][nPosField] := cItem
	Next nI
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFA010A  ºAutor  ³Microsiga           º Data ³  02/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ACHCV( cFieldTarget )

Local nI		:= 0
Local nPosField	:= aScan( aHeader, {|x| x[2] == cFieldTarget} )
Local ccLASSE	:= &(ReadVar())

If nPosField > 0
	For nI := 1 to Len( aCols )
			aCols[nI][nPosField] := cClasse
	Next nI
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ATpBm ºAutor  ³Microsiga           º Data ³  02/03/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação do Tipo de Bem                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ATpBm()

Local cTab := ""
Local lRet := .T.

If !Empty(M->N1_TPBEM)
	If Empty(M->N1_TPCUSTD)
		cTab := 'GF'
	Else
		cTab := 'GE'
	EndIf
	
	lRet := ExistCpo("SX5",cTab+M->N1_TPBEM)
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF010ACMntºAutor  ³Microsiga           º Data ³  27/06/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação da digitação do código do bem                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010ACMnt()

Local lRet := .T.

If !Empty(M->N1_CODBEM)
	dbSelectArea("ST9")
	ST9->(dbSetOrder(1))
	ST9->(dbGoTop())
	
	If !ST9->(dbSeek(xFilial("ST9")+M->N1_CODBEM))
		lRet := .F.
		Help(" ",1,"REGNOIS")		
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFA010A  ºAutor  ³Microsiga           º Data ³  02/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF010AApol()

Local lRet := .T.

If !Empty(M->N1_APOLICE)
	dbSelectArea("SNB")
	SNB->(dbSetOrder(1))
	SNB->(dbGoTop())
	
	If !SNB->(dbSeek(xFilial("SNB")+M->N1_APOLICE))
		lRet := .F.
		Help(" ",1,"REGNOIS")		
	EndIf
EndIf

Return lRet
