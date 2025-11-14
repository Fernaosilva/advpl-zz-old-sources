#INCLUDE "cona176.ch"
#Include "Protheus.Ch"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ConA176  ³ Autor ³ Bruno Sobieski        ³ Data ³ 15/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estorno do calculo de "Ajuste por inflacao"                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void ConA176(void)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ConA176()
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Define vari veis ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca := 0
Local aSays := {}, aButtons := {}
PRIVATE cCadastro := OemToAnsi(STR0001)    //"Estorno de calculo de Ajuste por inflacion"
#IFDEF TOP
	TCInternal(5,"*OFF")   // Desliga Refresh no Lock do Top
#ENDIF
AADD(aSays,OemToAnsi( STR0002 ) ) //"Esta rotina tem como objetivo estornar o ultimo calculo"
AADD(aSays,OemToAnsi( STR0003 ) ) //" de ajuste por inflacao"

AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	DbSelectArea('SIE')
	DbCloseArea()
	If ChkFile("SIE",.T.)
		Processa({|lEnd| Ca176Proc()})
		DbSelectArea('SIE')
		DbCloseArea()
		ChkFile("SIE")          
	Else
		HELP(" ",1,"ArqEmUso",,'SIE',3,4)
	Endif	
EndIf
DbSelectArea('SIE')
DbSetOrder(1)
Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ca176Proc ³ Autor ³ Bruno Sobieski        ³ Data ³ 29/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento da rotina                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ca176Proc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ca176Proc()
Local cSequencia	:=	""
Local dDataIni		:=	Ctod('')
Local dDataFim		:=	Ctod('')
Local dDataLAju	:=	Ctod('')
Local nX 		:= 1                                        
Local lRet		:=	.T.
Local aRecnos	:=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procurar a ultima secuencia³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea('SIE')
DbSetOrder(2)
MsSeek(xFilial()+'9999999999',.T.)
DbSkip(-1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificar o ultimo ajuste para pegar  ³
//³a sequencia correta.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !BOF() .And. xFilial() == IE_FILIAL .And. !Empty(IE_SEQ)
	cSequencia	:=	IE_SEQ
	dDataFim		:=	Ctod('01/'+StrZero(Month(IE_DTAJUS),2)+'/'+Str(Year(IE_DTAJUS),4)) - 1
	dDataLAju	:=	IE_DTAJUS
Else
	MsgAlert(STR0004) //"Nao foi achado nenhum periodo ajustado para este exercicio"
	lRet	:=	.F.
Endif
If lRet
	MsSeek(xFilial()+cSequencia)
	DbSkip(-1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificar  ajuste anterior para informar ao usuario³
	//³o periodo ajustado sendo cancelado.                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !BOF() .And. xFilial() == IE_FILIAL .And. !Empty(IE_SEQ)
		dDataIni		:=	Ctod('01/'+StrZero(Month(IE_DTAJUS),2)+'/'+Str(Year(IE_DTAJUS),4))
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificar se a data do ultimo ajuste  ³
	//³pertence ao exercicio atual.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dDataFim < SuperGetMV('MV_DATADE') 
		MsgAlert(STR0004) //"Nao foi achado nenhum periodo ajustado para este exercicio"
		lRet		:=	.F.
	Endif
Endif

If !lRet	
	Return .F.
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificar se e o unico ajuste do      ³
	//³ exercicio atual.                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dDataIni < SuperGetMV('MV_DATADE')
		dDataIni	:=	SuperGetMV('MV_DATADE')
	Endif
	If !MsgYesNo(STR0005 +cSequencia +STR0006+DTOC(dDataIni)+STR0007+DTOC(dDataFim),STR0008) //"Sera cancelado a sequencia de ajuste "###" que compreende os lancamentos entre as datas "###" e "###"Periodo a cancelar"
		Return
	Endif	
Endif
Begin Transaction

DbSelectArea('SI2')
DbSetOrder(7)
DbSeek(xFilial()+cSequencia)
While !EOF() .And. Alltrim(cSequencia) == Alltrim(I2_ORIGEM)
	Ca176Desc()
	RecLock('SI2',.F.)
	DbDelete()
	MsUnLock()
	DbSkip()
Enddo	


//Limpa o SIE
DbSelectArea('SIE')
DbSetOrder(2)
MsSeek(xFilial()+cSequencia)
While !Eof() .And. xFilial()+cSequencia == IE_FILIAL+IE_SEQ
	Aadd(aRecnos,SIE->(RECNO()))
	DbSkip()
Enddo

For nX:=1 To Len(aRecnos)
	MsGoto(aRecnos[nX])
	RecLock('SIE',.F.)
	Replace IE_SEQ	With ''
	Replace IE_DTAJUS	With Ctod('')
	MsUnLock()
Next


End Transaction		
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ca176Desc ³ Autor ³ Bruno Sobieski        ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua o 'descalculo' do                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ca176Proc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ca176desc()
LOCAL nValDeb	:=	nValCred	:=	nTotDig := 0
Local cCusto 	:= ""
Local cPerLp 	:= Periodo(SI2->I2_DATA,1)
Local cMes		:=	''

nTotDig := SI2->I2_VALOR * (IIf(I2_DC== 'X',2,IIf(I2_DC $ 'DC',1,0) ) ) 
DataMoeda(1,@cMes,SI2->I2_DATA)
IF SI2->I2_DC $ "DX" .And. SubStr(SI2->I2_MOEDAS,1,1)=="S"
	dbSelectArea("SI1")
	dbSeek(cFilial+SI2->I2_DEBITO)
	RecLock( "SI1",.F. )
	&("SI1->I1_DEBM"+cMes) -= SI2->I2_VALOR					
	If cPerLp == SI1->I1_PERLP
		Replace I1_VLRLPD With I1_VLRLPD - SI2->I2_VALOR
		If I1_VLRLPD < 0
			Replace I1_VLRLPD With 0
		Endif
		If I1_VLRLPD + I1_VLRLPC = 0
			Replace I1_PERLP  With Space(4)
		Endif
	EndIf
	MsUnlock()
	nValDeb	:=	SI2->I2_VALOR
EndIF
IF SI2->I2_DC $ "CX" .And. SubStr(SI2->I2_MOEDAS,1,1)=="S"
	dbSelectArea("SI1")
	dbSeek(cFilial+SI2->I2_CREDITO)
	RecLock("SI1")
	&("SI1->I1_CRDM"+cMes) -= SI2->I2_VALOR
	Replace I1_VLRLPC With I1_VLRLPC - SI2->I2_VALOR
	If cPerLp == SI1->I1_PERLP
		If I1_VLRLPC < 0
			Replace I1_VLRLPC With 0
		Endif
		If I1_VLRLPD + I1_VLRLPC = 0
			Replace I1_PERLP  With Space(4)
		Endif
	Endif
	MsUnlock()
	nValCred	:=	SI2->I2_VALOR
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Centro de Custo Debito     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(SI2->I2_CCD)
	dbSelectArea("SI3")
	dbSetOrder(1)
	If dbSeek(cFilial+SI2->I2_CCD+SI2->I2_DEBITO+"1")
		Reclock("SI3")
		nVal := &('SI3->I3_DEB'+cMes) - SI2->I2_VALOR
		Replace I3_DEB&cMes With Iif(nVal>0, nVal, 0)
		If cPerLp == SI3->I3_PERLP
			Replace I3_VLRLPD With I3_VLRLPD - SI2->I2_VALOR
			If I3_VLRLPD < 0
				Replace I3_VLRLPD With 0
			Endif
			If I3_VLRLPD + I3_VLRLPC = 0
				Replace I3_PERLP  With Space(4)
			Endif
		EndIf
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Centro de Custo	Credito   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(SI2->I2_CCC)
	dbSelectArea("SI3")
	dbSetOrder(1)
	If dbSeek(cFilial+SI2->I2_CCC+SI2->I2_CREDITO+"1")
		Reclock("SI3")
		nVal := &('SI3->I3_CRE'+cMes) - SI2->I2_VALOR
		Replace I3_CRE&cMes With Iif(nVal>0, nVal, 0)
		If cPerLp == SI3->I3_PERLP
			Replace I3_VLRLPC With I3_VLRLPC - nValor 
			If I3_VLRLPC < 0
				Replace I3_VLRLPC With 0
			Endif
			If I3_VLRLPD + I3_VLRLPC = 0
				Replace I3_PERLP  With Space(4)
			Endif
		EndIf
	Endif
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Itens Contabeis Debito     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(SI2->I2_ITEMD)
	dbSelectArea("SI4")
	dbSetOrder(1)
	If !Empty(SI2->I2_CCD)
		dbSeek(cFilial+SI2->I2_DEBITO+SI2_I2_ITEMD+SI2_I2CCD+"1")
	Else
		cCusto := CriaVar("I3_CUSTO")
		dbSeek(cFilial+SI2->I2_DEBITO+SI2_I2_ITEMD+cCusto+"1")
	EndIf
	If Found()
		RecLock("SI4")
		nVal := &('SI4->I4_DEBM'+cMes) - SI2->I2_VALOR
		Replace I4_DEBM&cMes With Iif(nVal>0, nVal, 0)
		If cPerLp == SI4->I4_PERLP
			Replace I4_VLRLPD With I4_VLRLPD - SI2->I2_VALOR
			If I4_VLRLPD < 0
				Replace I4_VLRLPD With 0
			Endif
			If I4_VLRLPD + I4_VLRLPC = 0
				Replace I4_PERLP  With Space(4)
			Endif
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Itens Contabeis credito    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(SI2->I2_ITEMC)
	dbSelectArea("SI4")
	If !Empty(SI2->I2_CCC)
		dbSeek(cFilial+SI2->I2_CREDITO+SI2->I2_ITEMC+SI2->I2_CCC+"1")
	Else
		cCusto := CriaVar("I3_CUSTO")
		dbSeek(cFilial+SI2->I2_CREDITO+SI2->I2_ITEMC+cCusto+"1")
	EndIf
	If Found()
		RecLock("SI4")
		nVal := &('SI4->I4_CRDM'+cMes) - SI2->I2_VALOR
		Replace I4_CRDM&cMes With Iif(nVal>0, nVal, 0)
		If cPerLp == SI4->I4_PERLP
			Replace I4_VLRLPC With I4_VLRLPC - SI2->I2_VALOR
			If I4_VLRLPC < 0
				Replace I4_VLRLPC With 0
			Endif
			If I4_VLRLPD + I4_VLRLPC = 0
				Replace I4_PERLP  With Space(4)
			Endif
		EndIf
	EndIf
Endif	
dbSelectArea("SI6")
If GetMv("MV_CTRLSI6") == "M"
	dbSetOrder(1)
	dbSeek(cFilial+SI2->I2_LOTE+cPerLP)
Else	
	dbSetOrder(2)
	dbSeek(cFilial+SI2->I2_LOTE+DTOS(SI2->I2_DATA))
EndIf	

If !Eof()
	Reclock("SI6",.F.)
	Replace I6_DIG With Iif(nTotDig>0,I6_DIG - nTotDig,0)
	Replace I6_DEB With Iif(nValDeb>0,I6_DEB - nValDeb,0)
	Replace I6_CRD With Iif(nValCred>0,I6_CRD - nValCred,0)
	If I6_DEB == 0 .and. I6_CRD == 0 .And. I6_LAST == 1
		RecLock("SI6",.F.,.T.)
		dbDelete()
	End
Endif
Return(.t.)
