#Include "Cona381.Ch"
#Include "FIVEWIN.Ch"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cona381  ³ Autor ³ Denis Martins         ³ Data ³ 24/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do Ajuste x Inflacao...                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico Colombia                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Cona381 ()
Local  nOpca := 0
Local aSays := {}, aButtons := {}
PRIVATE cCadastro := OemToAnsi(STR0001)  //"C lculo de Ajustes x Inflacion
#IFDEF TOP
	TCInternal(5,"*OFF")   // Desliga Refresh no Lock do Top
#ENDIF
PRIVATE aMoeda    := {}, nLi := 100, nDocum := 0
PRIVATE nCalc01 := 1, nContador := 0, nTotales := 0
PRIVATE nCrit01  := 1,nSaldoDb := 0,nSaldoCr := 0, nDebito := 0, nCredito := 0
PRIVATE cNumDocum := "000001",cLinha := "00"
PRIVATE nTotAxIDeb :=0, nTotAxICred := 0,nNumDoc := 1
PRIVATE lVerCrDb := .T. 
PRIVATE cPerg := "CON381"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                           ³
//³ mv_par01 // De Conta           ?                               ³
//³ mv_par02 // Ate Conta          ?                               ³
//³ mv_par03 // Fecha de Referencia?                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.f.) //Verificar nome de pergunta - Denis

AADD(aSays,OemToAnsi( STR0013 ) ) //Para que los saldos queden correctos se debe ejecutar la rutina de Actualizacion de las Sintecas
AADD(aSays,OemToAnsi( STR0014 ) ) //(Miscelanea + Actualizaciones + Actual.Sinteticas)
AADD(aSays,OemToAnsi( STR0005 ) ) // El Objetivo del programa es calcular el Ajuste x Inflacion
AADD(aSays,OemToAnsi( STR0006 ) ) // La taxa a usar en el calculo es: La taxa mensual
AADD(aSays,OemToAnsi( STR0007 ) ) // Despues de ejecutar la rutina Ajuste x Inflacion
AADD(aSays,OemToAnsi( STR0011 ) ) // debera ser ejecutada la rutina de Reprocesamiento con

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )//Verificar nome de pergunta
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )
           
PRIVATE dData := CTOD("01"+Substr(DTOC(mv_par03),3))-1

If nOpca == 1
	Processa({|lEnd| Ca170Proc()})
EndIf
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ca070Proc ³ Autor ³ Wagner Xavier         ³ Data ³ 01.12.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizacao de Sinteticas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ca070Proc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ca170Proc()
Local lCtavmC 	:= .F.
Local lFirst := .F.
Local nC := 0

Private cContaRed := "", nTaxa1
Private cMesAxI := Space(02), cMes
Private nVarAxI  := 0, nMoeda := 1, nVarAxIDeb := 0, nVarAxICred := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se descricao em outra lingua 		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("I1_CTAVMC")
If X3USO(X3_USADO)
	lCtaVmC := .T.
EndIf
dbSetOrder(1)

// Obtencao da taxa para o ajuste por inflacao
DbSelectArea("SX5")
DbSetOrder(1)
If DbSeek(xfilial()+"96"+Substr(DTOC(mv_par03),4))
   nTaxa1 := Val(SX5->X5_DESCRI)
Else
   MsgStop(OemToAnsi(STR0008)) //("Taxa aun no cadastrada, cadastre en el SX5 - Tabla 96")
   Return
Endif

dbSelectArea("SI1")
dbSetOrder(1)
dbSeek(cFilial)
nVariacao := 0
ProcRegua(RecCount(),24,00)

// Identifica a coluna que contem o saldo do mes a calcular
aTabela22 	:= DataTabela()
cMesAxI		:= "01"
For nc := 1 TO Len(aTabela22)
	If Month(aTabela22[nc][1]) = Month(dData)
		cMesAxI := StrZero(nc,2)
		Exit
	EndIf
Next        

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Localiza conta inicial                                             ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SI1")
dbSetOrder(1)
dbSeek(cFilial+mv_par01,.T.)

While SI1->I1_FILIAL == cFilial .and. SI1->I1_CODIGO <= mv_par02 .and. ! Eof()
	IncProc(24,00)

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Desconsidera as contas sem varia‡„o monet ria  ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(SI1->I1_CTAVM) .Or. Empty(SI1->I1_CTARED)
		SI1->(dbSkip())
		Loop
	End

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Decide se existe conta de reducao ou se usa a conta contabil      ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lFirst := .T.

	cContaRed := SI1->I1_CODIGO
	cCtaRedVM := SI1->I1_CTARED
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Calcula o Ajuste x Inflacao         ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nMoeda := 1                              

	If nMoeda = 1
//       nDebito  := FieldGet(FieldPos("I1_DEBM"+cMesAxI))
//       nCredito := FieldGet(FieldPos("I1_CRDM"+cMesAxI))     
//       nTotales := nDebito - nCredito
       nTotales := CalcSaldo(Val(cMesAxI), nMoeda)
       lVerCrDb := .T.
       If nTotales < 0
          nTotales := Abs(nTotales)
          lVerCrDb := .F.
       Endif
       //Chama funcao que calcula o Ajuste por Inflacao somente se houver saldo
       If nTotales > 0   
		  CalcAxI()
	   EndIf
	Endif                              
	dbSelectArea("SI1")
	dbSkip()
Enddo

// Grava total de lote se foram feitos lancamentos
If nTotAxIDeb > 0 .or. nTotAxIDeb > 0
	dbSelectArea("SI6")
	dbGoBottom()
	RecLock("SI6",.T.)
	Replace I6_FILIAL    With xFilial("SI6"),;
    	    I6_NUM       With "8800",;
	        I6_DIG       With nTotAxIDeb + nTotAxICred,;
	        I6_DATA      With mv_par03,;
	        I6_INF       With 0.00,;
	        I6_CRD       With nTotAxIDeb,;
	        I6_DEB       With nTotAxICred,;
	        I6_LAST      With Val(cNumDocum),;
	        I6_PREDIG    With 0.00,;
	        I6_MES       With Periodo(mv_par03,nMoeda)
Else
	MsgStop(OemToAnsi(STR0012)) //"No hay movimiento con esos datos. Por favor, comprobe."
EndIf        
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CalcAxI  ³ Autor ³ Denis Martins         ³ Data ³ 16.10.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula o saldo de uma determinada conta do periodo especi ³±±
±±³          ³ ficado.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CalcAxI  (ExpN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Numero do Periodo, Moeda                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CalcAxI()
Local cContaDB, cContaCR
nMoeda:=Iif(nMoeda==NIL,1,nMoeda)
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ MOEDA 1 //Nao realiza-se Ajuste x Inflacao em Outras Moedas       ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cData := DtoC(mv_par03)        //Transformo para posicionar no SX5
//cData := Substr(cData,4,8)  //Retorna Mes/Ano
//cMes  := Substr(cData,1,2)  //Retorna Mes

dbSelectArea("SI2")      
dbGoBottom()                            
                                           
nVarTotAxI := (nTotales * nTaxa1) / 100 //Calculo da Base x Taxa
If SI1->I1_NORMAL == "D"
	If lVerCrDb
		cContaDb := SI1->I1_CTAVM	
		cContaCr := SI1->I1_CTARED	
	Else
		cContaCr := SI1->I1_CTAVM	
		cContaDb := SI1->I1_CTARED	
	EndIf
ElseIf SI1->I1_NORMAL == "C"
	If lVerCrDb
		cContaDb := SI1->I1_CTAVM	
		cContaCr := SI1->I1_CTARED	
	Else
		cContaCr := SI1->I1_CTAVM	
		cContaDb := SI1->I1_CTARED	
	EndIf
EndIf

If nTotales > 0                
   nTotAxICred := nTotAxICred + nVarTotAxI 
   nTotAxIDeb  := nTotAxIDeb  + nVarTotAxI 
   nContador++

   RecLock("SI2", .T.)
   Replace I2_FILIAL        With cFilial,;
           I2_CREDITO		With cContaCr, ;
           I2_DEBITO 		With cContaDb, ;
           I2_DATA          With IIF(!Empty(mv_par03),mv_par03,dDataBase),;
           I2_DTVENC        With dDataBase,;
           I2_ROTINA        With "CONA381",;
           I2_HIST          With "LCTO. AJUSTE X INFLACION",;
           I2_PERIODO       With Periodo(mv_par03,nMoeda),; // Grava o periodo de acordo com a data informada
           I2_VALOR         With nVarTotAxI,;
           I2_DC            With "X"  //Grava Debito
   If nContador > 20                  
      cLinha    := "00"
      cNumDocum := Strzero(Val(cNumDocum) + 1,6) 
      cLinha    := StrZero(Val(cLinha) + 1,2)
      nContador := 0
   Else
      cNumDocum := StrZero(Val(cNumDocum),6)
      cLinha    := StrZero(Val(cLinha) + 1,2)
   Endif 

   Replace I2_NUM     With "8800"+cNumDocum,;
           I2_LINHA   With cLinha,;
           I2_FILORIG With xFilial("SI2"),;
           I2_DOC     With cNumDocum,;
           I2_EMPORIG With Substr(cNumEmp,1,2),;
           I2_MOEDAS  With "SNNNN",;
           I2_CRITER  With "M",;
           I2_LOTE    With "8800"
	MsUnlock()           
Endif   
Return 
