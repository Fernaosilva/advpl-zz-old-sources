#Include "QMTXFUN.CH"
#Include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Fun‡…o	 ³ QMTXDecim³ Autor ³ Wanderley Goncalves Jr³ Data ³ 17.12.97   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna numero de casas decimais 					    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QMTXDecim(ExpN1)								    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Valor numerico							    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Geral 										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function QMTXDecim(nValor)

Local nDec := 0,;
		nPos := 0

nPos := at('.',alltrim(nValor))

If npos # 0
	nDec	:= len(alltrim(nValor)) - nPos
EndIf

Return(nDec)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ QMTXFRR	³ Autor ³ Wanderley Goncalves   ³ Data ³ 04.06.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime corpo da ficha de R&R 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QMTXFRR()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nXPar01 - No.Ensaiadores									  ³±±
±±³			 ³ nXPar02 - No.Ciclos (Medicoes)							  ³±±
±±³			 ³ nXPar03 - No.Pecas										  ³±±
±±³			 ³ cFicha  - Tipo de ficha - I-Individual P-Por Periodo		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QMTXFRR(nXPar01,nXPar02,nXPar03,cFicha)

Local nCntFor, nCntFor2,nCntFor3

	For nCntFor := 1 to nXPar01
		If ( li > 53 .and. nCntFor > 1 )
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
			@ li	,000 PSAY Repl("*",132)
			If cFicha == 'I'
				R230Cabec(.f.,nCOL,nCntFor)
			Else
				R240Cabec(.f.,nCOL,nCntFor)
			EndIf
		EndIf
		li+=2
		@ li	,nCOL PSAY repl('=',8*nXPar03+7)
		li++
		@ li	,nCOL PSAY '| ' + alltrim(OemToAnsi(STR0012))+' '+StrZero(nCntFor,2)+':' // 'Ensaiador'
		@ li	,nCOL+8*nXPar03+6 PSAY '|'
		li++
		@ li	,nCOL PSAY repl('-',8*nXPar03+7)
		li++
		@ li	,nCOL PSAY '|' + alltrim(OemToAnsi(STR0013))  // 'Med.'
		@ li	,nCol+6 PSAY '|'
		For nCntFor3 := 1 to nXPar03
			 @ li  ,pcol() PSAY subs(alltrim(OemToAnsi(STR0007)),1,4)+StrZero(nCntFor3,2)+' |' // 'PECA '
		Next
		li++
		@ li	,nCOL PSAY repl('-',8*nXPar03+7)
		For nCntFor2 := 1 to nXPar02
			If li > 53 .and. nCntFor2 < nXPar02
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
				@ li	,000 PSAY Repl("*",132)
				If cFicha == 'I'
					R230Cabec(.t.,nCOL,nCntFor)
				Else
					R240Cabec(.t.,nCOL,nCntFor)
				EndIf
			EndIf
			li++
			@ li	,nCOL PSAY '|  '+StrZero(nCntFor2,2) +' |'
			For nCntFor3 := 1 to nXPar03
				 @ li  ,pcol() PSAY '       |'
			Next
			li++
			@ li	,nCOL PSAY repl('-',8*nXPar03+7)
		 Next
	Next

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ QMTXSTAT ³ Autor ³ Wanderley Goncalves   ³ Data ³ 04.06.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se Status do Instrumento esta ativo 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QMTXSTAT()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ cStat -> Status atual do Instrumento (QM2->QM2_STATUS)	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QMTXSTAT(cStat)

LOCAL cRet := .t.
If QMP->(DbSeek(xFilial("QMP")+cStat))
	If QMP->QMP_ATUAL == 'S'  && Sim
		cRet := .t.
	Else
		cRet := .f.
	EndIf
Else
	cRet := .t. // Conforme GQCAL V.3.51 - Se nao achar, considerar como ativo
EndIf

Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ QmCalib	³ Autor ³ Alessandro B. Freire  ³ Data ³ 01.07.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o orgao calibrador do instrumento ‚ interno	  ³±±
±±³			 ³ ou externo. 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QmCalib(nTipo, cInterno, cExterno)						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTipo 	- 1 - Todos, 2-Externo, 3-Interno				  ³±±
±±³			 ³ cInterno - Orgao calibrador interno 						  ³±±
±±³			 ³ cExterno - Orgao calibrador externo 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ QMTR070													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ QMTR070													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Iuri Seto ³ 14/08/00 ³Consultar instr.+rev. no QMR ao inves do QMK.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QmCalib( nTipo, cInterno, cExterno )

Local cOldAlias	:= Alias()
Local lReturn		:= .F.

// Vai para a escala da revisao do instrumento
dbSelectArea( "QMR" )
dbSetOrder(1)
QMR->(dbSeek(xFilial()+QM2->QM2_INSTR+QM2->QM2_REVINS))
While !Eof() .AND. xFilial()+QM2->QM2_INSTR+QM2->QM2_REVINS == ;
		QMR->QMR_FILIAL+QMR->QMR_INSTR+QMR->QMR_REVINS

	// Vai para a ultima revisao da escala
	dbSelectArea( "QM9" )
	dbSetOrder(1)
	dbSeek( xFilial() + QMR->QMR_ESCALA )

	If QM9->QM9_ORGAFE == "I"
		If nTipo == 2
			lReturn := .F.
		Else
			If ! Empty( cInterno ) .And. ( cInterno != QM9->QM9_LABOR )
				lReturn := .F.
			Else
				lReturn := .T.
				Exit
			EndIf
		EndIf
	ElseIf QM9->QM9_ORGAFE == "E"
		If nTipo == 3
			lReturn := .F.
		Else
			If ! Empty( cExterno ) .And. ( cExterno != QM9->QM9_LABOR )
				lReturn := .F.
			Else
				lReturn := .T.
				Exit
			EndIf
		EndIf
	EndIf
    QMR->(DbSkip())
EndDo

DbSelectArea(cOldAlias)

Return( lReturn )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³AxGatRev	³ Autor ³ Wanderley Gon‡alves   ³ Data ³ 12.03.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gatilho para retornar ultima revisao							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AxGatRev()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gatilho do campo QM6_INSTR p/ QM6_REVINS						  ³±±
±±³			 ³ Gatilho do campo QME_INSTR p/ QME_REVINS						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AxGatRev(cInstr)

QM2->(DbSetOrder(1))
If QM2->(DbSeek(xFilial("QM2")+cInstr))            //M->QM6_INSTR))
	 Return(QM2->QM2_REVINS)
Else
	 Return('00')
EndIf

Return "00"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Calibrador³ Autor ³ Alessandro B. Freire  ³ Data ³ 01.07.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o orgao calibrador do instrumento ‚ interno	  ³±±
±±³			 ³ ou externo e se o mesmo est  dentro do range definido.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Calibrador( nTipo, cCalibIni, cCalibFim ) 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTipo 	- 0- Todos, 1-Interno, 2-Externo 				  ³±±
±±³			 ³ cCaliIni - Orgao calibrador inicial interno				  ³±±
±±³			 ³ cCaliFim - Orgao calibrador final interno 				  ³±±
±±³			 ³ cCaleIni - Orgao calibrador inicial externo				  ³±±
±±³			 ³ cCaleFim - Orgao calibrador final externo 				  ³±±
±±³			 ³ cInstrum - Instrumento a ser consultado					  ³±±
±±³			 ³ cRevi 	- Rev. do Instrumento a ser consultado			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ QMTR070													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ QMTR070													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Iuri Seto ³ 14/08/00 ³Consultar instr.+rev. no QMR ao inves do QMK.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Calibrador( nTipo, cCaliIni, cCaliFim, cCaleIni,cCaleFim,cInstrum,cRevi,lRange )

LOCAL cOldAlias	:= Alias()
LOCAL nRecAtu		:= Recno()
LOCAL nOldOrd		:= IndexOrd()
LOCAL lReturn		:= .F.

Default cInstrum	:= ""
Default cRevi		:= ""
Default lRange		:= .F.

If Empty(cInstrum)
	cInstrum := QM2->QM2_INSTR	
Endif

If Empty(cRevi)
   cRevi := QM2->QM2_REVINS	
Endif
// Vai para a escala da revisao do instrumento
dbSelectArea("QMR")
dbSetOrder(1)
dbGoTop()
dbSeek(xFilial("QMR")+cInstrum+cRevi)
While !Eof() .AND. xFilial("QMR")+cInstrum+cRevi ==;
	QMR->QMR_FILIAL+QMR->QMR_INSTR+QMR->QMR_REVINS

	// Vai para a ultima revisao da escala
	dbSelectArea("QM9")
	dbSetOrder(1)
	dbSeek(xFilial()+QMR->QMR_ESCALA)

	If QM9->QM9_ORGAFE == "I"
		If lRange
			// Orgao calibrador interno
			If nTipo == 1 .or. nTipo == 0 .or. nTipo == 3
				If &cCaliIni
					lReturn := .T.
				Else
					lReturn := .F.
					Exit
				EndIf
			EndIf
		Else
			// Orgao calibrador interno
			If nTipo == 1 .or. nTipo == 0 .or. nTipo == 3
				/*
				If AllTrim(QM9->QM9_DEPTO) < AllTrim(cCaliIni) .or. ;
				   AllTrim(QM9->QM9_DEPTO) > AllTrim(cCaliFim)
					lReturn := .F.
				Else
					lReturn := .T.
					Exit
				EndIf
				*/
				If AllTrim(QM9->QM9_DEPTO) >= AllTrim(cCaliIni) .AND.;
				   AllTrim(QM9->QM9_DEPTO) <= AllTrim(cCaliFim)
					lReturn := .T.
				Else
					lReturn := .F.
					Exit
				EndIf

			EndIf
		EndIf
	ElseIf QM9->QM9_ORGAFE == "E"
		If lRange
			// Orgao calibrador externo
			If nTipo == 2 .or. nTipo == 0
				If &cCaleIni
					lReturn := .T.
				Else
					lReturn := .F.
				EndIf
			Else
				lReturn := .F.
			EndIf
		Else
			// Orgao calibrador externo
			If nTipo == 2 .or. nTipo == 0
				/*If AllTrim(QM9->QM9_LABOR) < AllTrim(cCaleIni) .or. ;
	 			   AllTrim(QM9->QM9_LABOR) > AllTrim(cCaleFim)*/
	 		    If AllTrim(QM9->QM9_LABOR) >= AllTrim(cCaleIni) .AND.;
	 		       AllTrim(QM9->QM9_LABOR) <= AllTrim(cCaleFim)
					lReturn := .T.  //lReturn := .F.
				Else
					lReturn := .F.  //lReturn := .T.
				EndIf
			Else
				lReturn := .F.
			EndIf
		EndIf
	EndIf
	dbSelectArea("QMR")
	dbSkip()
EndDo
dbSelectArea(cOldAlias)
dbSetOrder(nOldOrd)
dbGoTo(nRecAtu)
Return(lReturn)


/*/
antiga VlMov
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³qmtVlMov  ³ Autor ³ Alessandro B. Freire  ³ Data ³ 7/9/1998 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validar movimentacao de instrumentos 						  ³±±
±±³			 ³Se QM1_LOCAL == "S", NAO POSSO ALTERAR NENHUM DOS CAMPOS    ³±±
±±³			 ³DESCRITOS.												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³qmtVlMov     												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nenhum 													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³x3_when dos campos qm2_local	, qm2_resp e qm2_depto		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function qmtVlMov()

LOCAL cAlias  := Alias()
LOCAL nOrder  := IndexOrd()
LOCAL lReturn := .f.
LOCAL nRecQM1 := QM1->(Recno())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nas inclusoes nao e necessario validar						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Inclui ) .or. (M->QM2_STATUS) == "0"	// Status = Malha
	Return(.t.)
EndIf

dbSelectArea("QM1")
dbSetOrder(1)
dbSeek(cFilial + QM2->QM2_TIPO)

Do while ! Eof() .and. QM1->QM1_TIPO == QM2->QM2_TIPO

	If QM1->QM1_FILIAL != cFilial
		Exit
	EndIf

*	If QM1->QM1_DATREV <= QM2->QM2_DATREV
		If ( QM1->QM1_LOCAL == "S" )
			lReturn := .f.
			Exit
		Else
			lReturn := .t.
			Exit
		EndIf
*	EndIf

	dbSkip()

EndDo

dbGoto(nRecQM1)
dbSelectArea(cAlias)
dbSetOrder(nOrder)
Return(lReturn)


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ A140Recup³ Autor ³ Wanderley Goncalves   ³ Data ³ 24/04/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta getdados, recuperando dados gravados no QM7		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ QMTA140													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A140Recup()

Local nUsado := 0
Local nAcols := 0
Local nCntFor:= 0
Local aSavCol:= aClone(aCols)
Local lDuplica := .f.
Local nPosicao := 0
Local cPadrao
Local cChave, cEspec
Local cSoma
Local nCntFor2 := 1
Local nCntFor1 := 1

nMaxMed := 0

If ( !Empty(M->QM6_INSTR) .And. !Empty(M->QM6_REVINS) .And.;
	  !Empty(M->QM6_DATA) )

	dbSelectArea("QM2")
	dbSetOrder(1)
	dbSeek(xFilial()+M->QM6_INSTR+Inverte(M->QM6_REVINS),.f.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda data da validade da afericao para calcular a proxima  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dProxAfer := M->QM6_DATA		  //QM2->QM2_VALDAF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Aqui e'feito um loop no qm7 para verificar o maior numero de ³
	//³ colunas possiveis para montar o aheader (exceto para os tipos³
	//³ calibrador e calibrador completo). 								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QM7")
	dbSetOrder(1)

	If QM7->(dbSeek(xFilial()+M->QM6_INSTR+M->QM6_REVINS+DtoS(M->QM6_DATA)))

		DbSelectArea("QM9")
		DbSetOrder(1)
		DbSeek(xFilial()+QM7->QM7_ESCALA+Inverte(QM7->QM7_REVESC))
		If !QM7->(Eof()) .and. !(QM9_TIPAFE $ '4ù8')

			Do While ( !QM7->(Eof()) .And. M->QM6_INSTR+M->QM6_REVINS+DtoS(M->QM6_DATA) ==;
											QM7->QM7_INSTR+QM7->QM7_REVINS+DtoS(QM7->QM7_DATA))

				DbSelectArea("QM9")
				DbSetOrder(1)
				DbSeek(xFilial()+QM7->QM7_ESCALA+Inverte(QM7->QM7_REVESC))

				If !(QM9->QM9_TIPAFE == '5')
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Para tipos diferentes de calibrador,		 ³
					//³ calibrador completo e soma					 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lColIni := .f.
					lColFim := .f.
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Procura maior numero de colunas e tipo do padrao		 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea("QM3")
						DbSetOrder(1)
						DbSeek(xFilial()+QM7->QM7_PONTO+Inverte(QM7->QM7_REVPAD))
						DbSelectArea("QM9")
						DbSetOrder(1)
						DbSeek(xFilial()+QM7->QM7_ESCALA+Inverte(QM7->QM7_REVESC))

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Alimenta aColMed 												 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aadd(aColMed,{If(QM9->QM9_NROMED>0,QM9->QM9_NROMED,1),;
										  QM9->QM9_TIPAFE,QM3->QM3_TIPPAD,;
										  QM9->QM9_ORGAFE,QM9->QM9_INSUTI,QM9->QM9_LAUDO,;
										  QM3->QM3_TOLER, If(QM9->QM9_NROMED>0,"S","N"), 0, 0,;  //QM9_COLETA
										  QM9->QM9_REVESC,;
										  If (!QM9->QM9_TIPAFE $ '4,5,8',;
										  QM3->QM3_REVPAD,"  "), QM3->QM3_INCERT } )
						If QM9->QM9_TIPAFE == '3'
							aadd(aColMed,{If(QM9->QM9_NROMED>0,QM9->QM9_NROMED,1),;
											  QM9->QM9_TIPAFE,QM3->QM3_TIPPAD,;
											  QM9->QM9_ORGAFE,QM9->QM9_INSUTI,QM9->QM9_LAUDO,;
											  QM3->QM3_TOLER, If(QM9->QM9_NROMED>0,"S","N"), 0, 0,;  //QM9_COLETA
											  QM9->QM9_REVESC,;
											  If (!QM9->QM9_TIPAFE $ '4,5,8',;
											  QM3->QM3_REVPAD,"  "), QM3->QM3_INCERT } )
						EndIf
						If QM9->QM9_NROMED > 0    //COLETA == 'S' - Somente atualiza se coleta medicoes
							If QM9->QM9_NROMED > nMaxMed
								nMaxMed := QM9->QM9_NROMED
							EndIf
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica quais colunas deverao ser apresentadas, conforme	³
						//³ tipos das escalas.														³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

						If QM3->QM3_TIPPAD $ 'A'  // Coluna de Atributo
							lColAtr := .t.
						EndIf

						If !QM9->QM9_TIPAFE $ '7'  // Coluna de Valores Iniciais
							lColIni := .t.
						EndIf

						If QM9->QM9_TIPAFE $ '2ù3ù5ù6ù8' // Coluna de Valores Finais
							lColFim := .t.
						EndIf

						If QM9->QM9_TIPAFE $ '3' // Coluna de Subida/Descida (Pressao)
							lColTpm := .t.
						EndIf

				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Para tipo soma(5)												 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("QM9")
					DbSetOrder(1)
					DbSeek(xFilial()+QM7->QM7_ESCALA+Inverte(QM7->QM7_REVESC))
					Do while QM7->QM7_INSTR + QM7->QM7_REVINS ==;
								  M->QM6_INSTR +	 M->QM6_REVINS
						aadd(aColMed,{If(QM9->QM9_NROMED>0,QM9->QM9_NROMED,1),QM9->QM9_TIPAFE,"O",;
										  QM9->QM9_ORGAFE,QM9->QM9_INSUTI,QM9->QM9_LAUDO,;
										  QMA->QMA_TOLER, If(QM9->QM9_NROMED>0,"S","N"), 0, 0,; //QM9_COLETA
										  QM9->QM9_REVESC,;
										  If (!QM9->QM9_TIPAFE $ '4,5,8',;
										  QM3->QM3_REVPAD,"  "), 0  } ) // Incerteza sera calculada
						cSoma := QM7->QM7_PONTO 						  // mais adiante
						If QM9->QM9_NROMED > nMaxMed
							nMaxMed := QM9->QM9_NROMED
						EndIf
						QM7->(DbSkip())
					EndDo
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se for a £nica escala, garante a montagem da getdados		³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lColIni := .t. // Coluna de valores iniciais
					lColFim := .t. // Coluna de valores finais

				EndIf
				dbSelectArea("QM7")
				dbSkip()
			EndDo
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para tipos = calibrador e calibrador completo					  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QMG")
			dbSetOrder(1)
			dbSeek(xFilial() + M->QM6_INSTR + M->QM6_REVINS,.f.)

			lColIni := .t.
			lColFim := .f.
			lColAtr := .f.
			While ( !Eof() .And. M->QM6_INSTR	+ M->QM6_REVINS  == ;
										QMG->QMG_INSTR + QMG->QMG_REVINS )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Procura maior numero de colunas 									  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("QM9")
				DbSetOrder(1)
				DbSeek(xFilial()+QM7->QM7_ESCALA+Inverte(QM7->QM7_REVESC))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Alimenta aColMed 														  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aadd(aColMed,{If(QM9->QM9_NROMED>0,QM9->QM9_NROMED,1),QM9->QM9_TIPAFE,QMG->QMG_TIPCAL,;
								  QM9->QM9_ORGAFE,QM9->QM9_INSUTI,QM9->QM9_LAUDO,;
								  QM3->QM3_TOLER, If(QM9->QM9_NROMED>0,"S","N"), 0, 0,;  // QM9_COLETA
								  QM9->QM9_REVESC,;
								  If (!QM9->QM9_TIPAFE $ '4,5,8',;
								  QM3->QM3_REVPAD,"  "), 0 } )
				If QM9->QM9_NROMED > nMaxMed
					nMaxMed := QM9->QM9_NROMED
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica quais colunas deverao ser apresentadas, conforme ti-³
				//³ pos das escalas. 														  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				If QMG->QMG_TIPCAL $ 'A'  // Coluna de Atributo
					lColAtr := .t.
				EndIf

				If QM9->QM9_TIPAFE == '8' // Coluna de Valores Finais
					lColFim := .t.
				EndIf

				dbSelectArea("QMG")
				dbSkip()
			EndDo
			dbSelectArea("QM7")
			dbSkip()
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aqui e'montada o aheader com o numero correto de colunas e   ³
		//³ efetuado um loop no QM7 para preencher o acols 				  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("QM6")
		a140monta()
		aHeader := aHeaderQM8
		nUsado := Len(aHeader)
		aCols := aSize(aCols,0)
		dbSelectArea("QM7")
		dbSetOrder(1)
		If QM7->(dbSeek(xFilial("QM7")+M->QM6_INSTR+M->QM6_REVINS+DtoS(M->QM6_DATA)))
			DbSelectArea("QM9")
			DbSetOrder(1)
			DbSeek(xFilial()+QM7->QM7_ESCALA + Inverte(QM7->QM7_REVESC))
			If !Eof() .and. !(QM9_TIPAFE $ '4$8')

				Do While ( !QM7->(Eof()) .And. M->QM6_INSTR+M->QM6_REVINS+DtoS(M->QM6_DATA) ==;
											QM7->QM7_INSTR+QM7->QM7_REVINS+DtoS(QM7->QM7_DATA))

					DbSelectArea("QM9")
					DbSetOrder(1)
					DbSeek(xFilial()+QM7->QM7_ESCALA+Inverte(QM7->QM7_REVESC))

					If !QM9->QM9_TIPAFE == '5'

						DbSelectArea("QM9")
						DbSetOrder(1)
						DbSeek(xFilial()+QM7->QM7_ESCALA+Inverte(QM7->QM7_REVESC))
						While ( !QM7->(Eof()) .And.;
								  QM7->QM7_INSTR + QM7->QM7_REVINS + DtoS(QM7->QM7_DATA) ==;
								  M->QM6_INSTR + M->QM6_REVINS + DtoS(M->QM6_DATA))
							aadd(aCols,Array(nUsado))
							nAcols := Len(aCols)
							For nCntFor := 1 To nUsado
								If ( aHeader[nCntFor,2] $ "QM8_ESCALA" )
									aCols[nAcols,nCntFor] := QM7->QM7_ESCALA	//QMC->QMC_ESCALA
								ElseIf ( aHeader[nCntFor,2] $ "QM8_PADRAO" )
									aCols[nAcols,nCntFor] := QM7->QM7_PONTO  //QMC->QMC_PADRAO
									cPadrao := aCols[nAcols,nCntFor]
								ElseIf ( aHeader[nCntFor,2] $ "QM8_ESPEC " )

									If QM9->QM9_VALESP == "2"
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Se valor especificado for fixo, pega do QM3   ³
										//³ senao verifica se especificado foi digitado   ³
										//³ anteriormente. Se n„o, retorna original		  ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										aCols[nAcols,nCntFor] := QM7->QM7_ESPEC
									EndIf
									If empty(aCols[nAcols,nCntFor])
										QM3->(DbSetOrder(1))
										QM3->(DbSeek(xFilial("QM3")+cPadrao))
										aCols[nAcols,nCntFor] := QM3->QM3_ESPEC
									EndIf

								ElseIf ( aHeader[nCntFor,2] $ "QM8_TIPMED" )
									If aColMed[nAcols,2] == '3'
										aCols[nAcols,nCntFor] := QM7->QM7_TIPMED // "S"
										lDuplica := .t.
										nPosicao := nCntFor
									Else
										 aCols[nAcols,nCntFor] := "±"
									EndIf
								Else
									If ( aHeader[nCntFor,2] $ "QM8_VLRINI$QM8_VLRFIM" .and.;
										aColMed[nAcols,3]=='A') .or.; // Se atributo nao digita valor
										( aHeader[nCntFor,2] $ "QM8_ATRIB " .and.;
										aColMed[nAcols,3]<>'A') .or.;  // Se nao atributo digita valor
										( aHeader[nCntFor,2] $ "QM8_VLRFIM" .and.;
										aColMed[nAcols,2] $ '1ù4ù7') .or.;     // Se tipos Simples, Calibrador, Folga e Luz nÆo digita final
										Val(Right(aHeader[nCntFor,1],2)) > aColMed[nAcols,1] .or.; // Se coluna > num.max.medicoes desta escala
										( aHeader[nCntFor,2] $ "QM8_LABOR ùQM8_NRCERT" .and.;
										aColMed[nAcols,4] == "I") .or.; // Se medicao Interna nÆo precisa preencher estes campos
										(aHeader[nCntFor,2] $ "QM8_VLRINI$QM8_VLRFIM$QM8_ATRIB " .and.;
										aColMed[nAcols,4] == "E" .and.; // Se for medicao externa sem coleta
										aColMed[nAcols,8] == "N")       // de medicoes
										If aHeader[nCntFor,2] $ "QM8_ATRIB "
											aCols[nAcols,nCntFor] := "±"
										Else
											aCols[nAcols,nCntFor] := Repl("±",10)
										EndIf
									Else
										aCols[nAcols,nCntFor] := CriaVar(aHeader[nCntFor,2])
									EndIf
								EndIf
							Next nCntFor

							// nA RECUPERACAO, NAO PRECISA DUPLICAR, UMA VEZ QUE OS DADOS SAO CARREGADOS
							// A PARTIR DO REGISTRO (E ELE JA ESTA GRAVADO DUPLICADO.
							dbSelectArea("QM7")
							dbSkip()
						EndDo

					Else // Tipo = 5

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Monta Faixas para o tipo soma(5) e insere no acols			³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

						DbSelectArea("QM9")
						DbSetOrder(1)
						DbSeek(xFilial()+QM7->QM7_ESCALA+Inverte(QM7->QM7_REVESC))

						Do While !QM7->(EOF()) .and. QM9->QM9_ESCALA + QM9->QM9_REVESC + DtoS(M->QM6_DATA) ==;
															  QM7->QM7_ESCALA + QM7->QM7_REVESC + DtoS(QM7->QM7_DATA)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Carrega valores do tipo soma(5) para a acols		³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

							aadd(aCols,Array(nUsado))
							nAcols := Len(aCols)
							aColMed[nAcols,13] := QM7->QM7_INCERT
							For nCntFor := 1 To nUsado
								If ( aHeader[nCntFor,2] $ "QM8_ESCALA" )
									aCols[nAcols,nCntFor] := QM7->QM7_ESCALA
								ElseIf ( aHeader[nCntFor,2] $ "QM8_PADRAO" )
									aCols[nAcols,nCntFor] := QM7->QM7_PONTO
								ElseIf ( aHeader[nCntFor,2] $ "QM8_ESPEC " )
									If !empty(QM7->QM7_ESPEC)
										aCols[nAcols,nCntFor] := QM7->QM7_ESPEC
									Else
										aCols[nAcols,nCntFor] := OemToAnsi(STR0008) // 'Atributo'
									EndIf
								Else
									If ( aHeader[nCntFor,2] $ "QM8_VLRINI$QM8_VLRFIM" .and.;
										aColMed[nAcols,3]=='A') .or.; // Se atributo nao digita valor
										( aHeader[nCntFor,2] $ "QM8_ATRIB " .and.;
										aColMed[nAcols,3]<>'A') .or.;  // Se nao atributo digita valor
										( aHeader[nCntFor,2] $ "QM8_LABOR ùQM8_NRCERT" .and.;
										aColMed[nAcols,4] == "I")  // Se medicao Interna nÆo precisa preencher estes campos
										If aHeader[nCntFor,2] $ "QM8_ATRIB "
											aCols[nAcols,nCntFor] := "±"
										Else
											aCols[nAcols,nCntFor] := Repl("±",10)
										EndIf
									Else
										aCols[nAcols,nCntFor] := CriaVar(aHeader[nCntFor,2])
									EndIf
								EndIf
							Next nCntFor
							QM7->(DbSkip())
						EndDo
					EndIf
				EndDo

			Else

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Para tipos = calibrador e calibrador completo					  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("QMG")
				dbSetOrder(1)
				dbSeek(xFilial()+M->QM6_INSTR + M->QM6_REVINS,.f.)
				While ( !Eof() .And.   M->QM6_INSTR + M->QM6_REVINS == ;
											QMG->QMG_INSTR + QMG->QMG_REVINS )
					aadd(aCols,Array(nUsado))
					nAcols := Len(aCols)
					For nCntFor := 1 To nUsado
						If ( aHeader[nCntFor,2] $ "QM8_ESCALA" )
							aCols[nAcols,nCntFor] := QM7->QM7_ESCALA
						ElseIf ( aHeader[nCntFor,2] $ "QM8_PADRAO" )
							aCols[nAcols,nCntFor] := QMG->QMG_PONTO
						ElseIf ( aHeader[nCntFor,2] $ "QM8_ESPEC " )
							If QMG->QMG_TIPCAL == 'M'
								aCols[nAcols,nCntFor] := QMG->QMG_NOMIN
							Else
								aCols[nAcols,nCntFor] := OemToAnsi(STR0008) // 'Atributo'
							EndIf
						Else
							If ( aHeader[nCntFor,2] $ "QM8_VLRINI$QM8_VLRFIM" .and.;
								aColMed[nAcols,3]=='A') .or.; // Se atributo nao digita valor
								( aHeader[nCntFor,2] $ "QM8_ATRIB " .and.;
								aColMed[nAcols,3]<>'A') .or.;  // Se nao atributo digita valor
								( aHeader[nCntFor,2] $ "QM8_LABOR ùQM8_NRCERT" .and.;
								aColMed[nAcols,4] == "I") .or.; // Se medicao Interna nÆo precisa preencher estes campos
								(aHeader[nCntFor,2] $ "QM8_VLRINI$QM8_VLRFIM$QM8_ATRIB " .and.;
								aColMed[nAcols,4] == "E" .and.; // Se for medicao externa sem coleta
								aColMed[nAcols,8] == "N")       // de medicoes

									If aHeader[nCntFor,2] $ "QM8_ATRIB "
										aCols[nAcols,nCntFor] := "±"
									Else
										aCols[nAcols,nCntFor] := Repl("±",10)
									EndIf
							Else
								aCols[nAcols,nCntFor] := CriaVar(aHeader[nCntFor,2])
							EndIf
						EndIf
					Next nCntFor
					dbSelectArea("QMG")
					dbSkip()
				EndDo
			EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Guarda o posicao dos campos na getdados em variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A140PosCol()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega valores para Laboratorio e Nr.Certificado 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QM7->(DbSetOrder(1))
For nCntFor2 := 1 to len(aCols)
	If aColMed[nCntFor2,4] == "E" // Carrega se medicao for externa
		If QM7->(DbSeek(xFilial("QM7")+M->QM6_INSTR+M->QM6_REVINS+;
					DtoS(M->QM6_DATA)+aCols[nCntFor2,nPosEsc]+aColMed[nCntFor2,11]+;
					aCols[nCntFor2,nPosPad]+aColMed[nCntFor2,12]+;
					If(nPosTip > 0,If(aCols[nCntFor2,nPosTip]=="±" ," ",;
						aCols[nCntFor2,nPosTip])," ")))
			aCols[nCntFor2,nPosLab] := QM7->QM7_LABOR
			aCols[nCntFor2,nPosNrC] := QM7->QM7_NRCERT
		EndIf
	EndIf
Next nCntFor2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega justificativas 										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cEspec := "QMTA140L" // Justificativa por linha de medicao
QA3->(DbSetOrder(1))

For nCntFor2 := 1 to len(aCols)
	cChave := xFilial("QA3")+M->QM6_INSTR+M->QM6_REVINS+DtoS(M->QM6_DATA)+;
				 aCols[nCntFor2,nPosEsc]+aCols[nCntFor2,nPosPad]+;
				 If(nPosTip>0,If(aCols[nCntFor2,nPosTip]="±"," ",aCols[nCntFor2,nPosTip])," ")
	cChave := QA_CvKey(cChave)

	If QA3->(DbSeek(xFilial("QA3")+cEspec+cChave))
		aCols[nCntFor2,nPosJus] := QA3->QA3_TEXTO
	EndIf
Next nCntFor2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Instrumentos Utilizados - QMI p/ TMP1			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QMI->(DbSetOrder(1))
For nCntFor2 := 1 to len(aCols)
	If QMI->(DbSeek(xFilial("QMI")+M->QM6_INSTR+M->QM6_REVINS+;
				DtoS(M->QM6_DATA)+aCols[nCntFor2,nPosEsc]+;
				aCols[nCntFor2,nPosPad]+;
				If(nPosTip > 0,If(aCols[nCntFor2,nPosTip]=="±" ," ",;
					aCols[nCntFor2,nPosTip])," ")))
		Do while xFilial("QMI")+M->QM6_INSTR+M->QM6_REVINS+;
			DtoS(M->QM6_DATA)+aCols[nCntFor2,nPosEsc]+;
			aCols[nCntFor2,nPosPad]+;
			If(nPosTip > 0,If(aCols[nCntFor2,nPosTip]=="±" ," ",;
				aCols[nCntFor2,nPosTip])," ") ==;
				QMI->QMI_FILIAL+QMI->QMI_INSTR+QMI->QMI_REVINS+;
				DtoS(QMI->QMI_DATA)+QMI->QMI_ESCALA+QMI->QMI_PONTO+;
				QMI->QMI_TIPMED
				RecLock("TMP1",.t.)
				bCampo := &cCamp
				For nCntFor1 := 1 to fCount()-1
					TMP1->&(EVAL(bCampo,nCntFor1)) := QMI->&(EVAL(bCampo,nCntFor1))
				Next
			QMI->(DbSkip())
		EndDo
	EndIf
Next nCntFor2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Padroes Secundarios - QMS p/ TMP3				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

QMS->(DbSetOrder(1))
For nCntFor2 := 1 to len(aCols)
	If QMS->(DbSeek(xFilial("QMS")+M->QM6_INSTR+M->QM6_REVINS+;
				DtoS(M->QM6_DATA)+aCols[nCntFor2,nPosEsc]+;
				aCols[nCntFor2,nPosPad]+;
				If(nPosTip > 0,If(aCols[nCntFor2,nPosTip]=="±" ," ",;
					aCols[nCntFor2,nPosTip])," ")))
		Do while xFilial("QMS")+M->QM6_INSTR+M->QM6_REVINS+;
			DtoS(M->QM6_DATA)+aCols[nCntFor2,nPosEsc]+;
			aCols[nCntFor2,nPosPad]+;
			If(nPosTip > 0,If(aCols[nCntFor2,nPosTip]=="±" ," ",;
				aCols[nCntFor2,nPosTip])," ") ==;
				QMS->QMS_FILIAL+QMS->QMS_INSTR+QMS->QMS_REVINS+;
				DtoS(QMS->QMS_DATA)+QMS->QMS_ESCALA+QMS->QMS_PONTO+;
				QMS->QMS_TIPMED
				RecLock("TMP3",.t.)
				bCampo := &cCamp
				For nCntFor1 := 1 to fCount()-1
					TMP3->&(EVAL(bCampo,nCntFor1)) := QMS->&(EVAL(bCampo,nCntFor1))
				Next
			QMS->(DbSkip())
		EndDo
	EndIf
Next nCntFor2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Nao Conformidades - QMJ p/ TMP2					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QMJ->(DbSetOrder(1))
For nCntFor2 := 1 to len(aCols)
	If QMJ->(DbSeek(xFilial("QMJ")+M->QM6_INSTR+M->QM6_REVINS+;
				DtoS(M->QM6_DATA)+aCols[nCntFor2,nPosEsc]+;
				aCols[nCntFor2,nPosPad]+;
				If(nPosTip > 0,If(aCols[nCntFor2,nPosTip]=="±" ," ",;
					aCols[nCntFor2,nPosTip])," ")))
		Do while xFilial("QMJ")+M->QM6_INSTR+M->QM6_REVINS+;
			DtoS(M->QM6_DATA)+aCols[nCntFor2,nPosEsc]+;
			aCols[nCntFor2,nPosPad]+;
			If(nPosTip > 0,If(aCols[nCntFor2,nPosTip]=="±" ," ",;
				aCols[nCntFor2,nPosTip])," ") ==;
				QMJ->QMJ_FILIAL+QMJ->QMJ_INSTR+QMJ->QMJ_REVINS+;
				DtoS(QMJ->QMJ_DATA)+QMJ->QMJ_ESCALA+QMJ->QMJ_PONTO+;
				QMJ->QMJ_TIPMED
				RecLock("TMP2",.t.)
				bCampo := &cCamp
				For nCntFor1 := 1 to fCount()-1
					If !(EVAL(bCampo,nCntFor1) = "QMJ_DESC")
						TMP2->&(EVAL(bCampo,nCntFor1)) := QMJ->&(EVAL(bCampo,nCntFor1))
					Else
						SAG->(DbSetOrder(1))
						If SAG->(DbSeek(xFilial("SAG")+TMP2->QMJ_NAOCON))
							TMP2->QMJ_DESC := SAG->AG_DESCPO
						Else
							TMP2->QMJ_DESC := space(40)
						EndIf
					EndIf
				Next
			QMJ->(DbSkip())
		EndDo
	EndIf
Next nCntFor2

If (Empty(aCols))
	aCols := aClone(aSavCol)
EndIf

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³A140PosCol³ Autor ³ Wanderley Gon‡alves   ³ Data ³ 05.03.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Guarda o posicao dos campos na getdados em variaveis		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A140PosCol()															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ QMTA140																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A140PosCol()

nPosEsc := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_ESCALA" })
nPosPad := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_PADRAO" })
nPosNom := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_ESPEC" })
nPosTip := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_TIPMED" })
nPosIni := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_VLRINI" })
nPosFim := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_VLRFIM" })
nPosAtr := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_ATRIB" })
nPosLab := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_LABOR" })
nPosNrC := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_NRCERT" })
nPosJus := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_JUST" })
nPosPS  := ASCAN(aHeader,{|x| alltrim(X[2]) = "QM8_PADSEC" })
nPosIut := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_IU" })
nPosNCs := ASCAN(aHeader,{|x| alltrim(x[2]) = "QM8_NCS" })

Return(Nil)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ A140Montd³ Autor ³ Wanderley Goncalves   ³ Data ³ 12/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega valores para a GETDADOS									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ QMTA140																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A140MontD()
Local nCntFor2 := 0
Local nCntFor := 1

For nCntFor := 1 to Len(aCols)
	DbSelectArea("QM8")

	DbSeek(xFilial("QM8")+M->QM6_INSTR+M->QM6_REVINS+DtoS(M->QM6_DATA)+;
		aCols[nCntFor,nPosEsc] + aColMed[nCntFor,11] +; // Revisao de Escala
		aCols[nCntFor,nPosPad] + aColMed[nCntFor,12] +; // Revisao de Ponto
		If(nPosTip>0,;
					 If(aCols[nCntFor,nPosTip] == "±"," ",aCols[nCntFor,nPosTip])," "))

	Do while xFilial("QM8")+M->QM6_INSTR+M->QM6_REVINS+DtoS(M->QM6_DATA) +;
		aCols[nCntFor,nPosEsc] + aColMed[nCntFor,11] +;
		aCols[nCntFor,nPosPad] + aColMed[nCntFor,12] +;
		If(nPosTip>0,;
					 If(aCols[nCntFor,nPosTip] == "±"," ",aCols[nCntFor,nPosTip])," ") ==;
		QM8->QM8_FILIAL+QM8->QM8_INSTR+QM8->QM8_REVINS+DtoS(QM8->QM8_DATA)+;
		QM8->QM8_ESCALA + QM8->QM8_REVESC + ;
		QM8->QM8_PADRAO + QM8->QM8_REVPAD + QM8->QM8_TIPMED
		For nCntFor2 := 0 to If(nPosAtr > 0, ;
			 If(aCols[nCntFor,nPosAtr]$ 'AùR',0,aColMed[nCntFor,1]-1),aColMed[nCntFor,1]-1)
				If aCols[nCntFor,nPosIni+nCntFor2] <> "±"
				aCols[nCntFor,nPosIni+nCntFor2] := QM8->QM8_VLRINI
			EndIf
			If nPosFim > 0
				If aCols[nCntFor,nPosFim+nCntFor2] <> "±"
					aCols[nCntFor,nPosFim+nCntFor2] := QM8->QM8_VLRFIM
				EndIf
			EndIf
			If nPosAtr > 0
				If aCols[nCntFor,nPosAtr] <> "±"
					aCols[nCntFor,nPosAtr] := QM8->QM8_ATRIB
				EndIf
			EndIf
			QM8->(DbSkip())
		Next	nCntFor2
	EndDo
	DbSelectArea("QM7")
	DbSetOrder(1)
	If DbSeek(xFilial("QM7")+M->QM6_INSTR+M->QM6_REVINS+DtoS(M->QM6_DATA)+;
		aCols[nCntFor,nPosEsc] + aColMed[nCntFor,11] +;
		aCols[nCntFor,nPosPad] + aColMed[nCntFor,12] +;
		If(nPosTip>0,;
			If(aCols[nCntFor,nPosTip] == "±"," ",aCols[nCntFor,nPosTip])," "))
		If aColMed[nCntFor,4] == "E"
			aCols[nCntFor,nPosLab] := QM7_LABOR
			aCols[nCntFor,nPosNrC] := QM7_NRCERT
			If aColMed[nCntFor,8] == "N" //Nao coleta medicoes
				aColMed[nCntFor, 9] := QM7_ERSIST // Recupera Desvio
				aColMed[nCntFor,10] := QM7_INCERT // Recupera Incerteza
			EndIf
		EndIf
	EndIf

Next nCntFor

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³A140DesMonta³ Autor ³Wanderley Gon‡alves  ³ Data ³ 18.02.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Desmonta os arquivos temporarios e limpa arquivo de texto  ³±±
±±³			 ³ (QA2), em caso de inclusao e desistencia da digitacao 	  ³±±
±±³			 ³ de medicoes 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Void A140DesMonta 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOPCa (Se 0, mantem; 1, exclui texto no QA2) 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ QMTA140													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A140DesMonta( nOpca )
Local nCntFor := 1

lMontado := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Guarda o posicao dos campos na getdados em variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
a140PosCol()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga Observacao das medicoes por linha - QA2 so se for 	 ³
//³ desistencia na inclusao.									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Len(aCols) > 0 .And. nOpca != 0

	QM6->(DbSetOrder(1))
	If !(QM6->(DbSeek(xFilial("QM6")+M->QM6_INSTR+M->QM6_REVINS+DtoS(M->QM6_DATA))))

		cEspec := "QMTA140O" // Observacao por linha de medicao

		For nCntFor := 1 to len(aCols)
			cChave := xFilial("QA2")+M->QM6_INSTR+M->QM6_REVINS+DtoS(M->QM6_DATA)+;
						 aCols[nCntFor,nPosEsc]+aCols[nCntFor,nPosPad]+;
						 If(nPosTip>0,If(aCols[nCntFor,nPosTip]="±"," ",aCols[nCntFor,nPosTip])," ")
			Qa_DelTxt(cChave,cEspec)
		Next nCntFor
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desmonta arquivos temporarios										  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If ( Select("TMP1") != 0 )
	dbSelectArea("TMP1")
	dbCloseArea()
	FErase(cArqQMI+GetDBExtension())
	FErase(cArqQMI+OrdBagExt())
EndIf
If ( Select("TMP2") != 0 )
	dbSelectArea("TMP2")
	dbCloseArea()
	FErase(cArqQMJ+GetDBExtension())
	FErase(cArqQMJ+OrdBagExt())
EndIf
If ( Select("TMP3") != 0 )
	dbSelectArea("TMP3")
	dbCloseArea()
	FErase(cArqQMS+GetDBExtension())
	FErase(cArqQMS+OrdBagExt())
EndIf
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³a140Monta   ³ Autor ³Wanderley Gon‡alves  ³ Data ³ 18.02.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aHeader e acols dos arquivos Temporarios				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Void a140Monta(Void) 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ QMTA140																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function a140Monta()

Local nUsado	:= 0
Local aCampos	:= {}
Local nCntFor	:= 0
Local aCmpIni	:= {}
Local aCmpFim	:= {}
Local aCmpAtr	:= {}
Local aCmpTpm	:= {}
Local aCmpLab	:= {}
Local aCmpCer	:= {}
Local aCmpObs	:= {}
Local aCmpJus	:= {}
Local aCmpPS	:= {}
Local aCmpIUt	:= {}
Local aCmpNCs	:= {}
Local aCmpInc	:= {}
Local aCmpREs	:= {}

If lMontado
	Return( .T. )
EndIf

lMontado := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader do QM8 - Tabela de Medicoes						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader := Asize(aheader,0)
aCampos := {}
dbSelectArea("SX3")
dbSetOrder(1)
DbSeek("QM8")
nUsado := 0

While ( !Eof() .And. SX3->X3_ARQUIVO == "QM8" )

	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		If SX3->X3_CAMPO $ "QM8_ESCALA#QM8_PADRAO#QM8_ESPEC "
			AADD(aHeader,{ AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT } )
			nUsado++
		Else
			If ( SX3->X3_CAMPO $ "QM8_VLRINI" )
				aCmpIni := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_VLRFIM " )
				aCmpFim := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_ATRIB " )
				aCmpAtr := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_TIPMED" )
				aCmpTpm := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_LABOR " )
				aCmpLab := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_NRCERT" )
				aCmpCer := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_OBS   " )
				aCmpObs := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_JUST  " )
				aCmpJus := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_IU    " )
				aCmpIUt := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_PADSEC" )
				aCmpPS  := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_NCS   " )
				aCmpNCs := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_RESINI" )
				aCmpInc := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
			ElseIf ( SX3->X3_CAMPO $ "QM8_RESESC" )
				aCmpREs := { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT }
				EndIf
		EndIf
	Endif
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se positivo, acrescenta coluna de subida/descida				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lColTpm
	aadd(aHeader,aClone(aCmpTpm))
	nUsado++
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Repete nMaxMed vezes o numero de colunas para Valor Inicial  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lColIni
	For nCntFor := 1 To nMaxMed
		aadd(aHeader,aClone(aCmpIni))
		nUsado++
		aHeader[nUsado,1] += Space(1)+StrZero(nCntFor,2)
	Next nCntFor
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Repete nMaxMed vezes o numero de colunas para Valor Final	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lColFim
	For nCntFor := 1 To nMaxMed		// Retirar esta linha
		aadd(aHeader,aClone(aCmpFim))
		nUsado++
		aHeader[nUsado,1] += Space(1)+StrZero(nCntFor,2)
	Next nCntFor
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta campo Atributo para padroes deste tipo 			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lColAtr
	aadd(aHeader,aClone(aCmpAtr))
	nUsado++
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta campos Lab.Externo e Numero do Certificado		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aHeader,aClone(aCmpLab))
nUsado++
aadd(aHeader,aClone(aCmpCer))
nUsado++
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta campo Observa‡Æo da Medi‡Æo							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aHeader,aClone(aCmpObs))
nUsado++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta campo Justificativa										  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aHeader,aClone(aCmpJus))
nUsado++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta campo Padrao Secundario 								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aHeader,aClone(aCmpPS))
nUsado++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta campo Instrumento Utilizado							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aHeader,aClone(aCmpIUt))
nUsado++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta campo NÆo-Conformidades 								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aHeader,aClone(aCmpNCs))
nUsado++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta campo Resultado por Linha								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aHeader,aClone(aCmpInc))
nUsado++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta campo Resultado por Escala 							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aHeader,aClone(aCmpREs))
nUsado++

aHeaderQM8 := aClone(aHeader)

If ( nMaxMed != 0 )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta aHeader do QMI - Cadastro de Instrumentos Utilizados   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := {}
	aCampos := {}
	dbSelectArea("SX3")
	dbSetOrder(1)
	DbSeek("QMI")

	nUsado := 0
	While ( !Eof() .And. SX3->X3_ARQUIVO == "QMI" )
		If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
			AADD(aHeader,{ AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT } )
			nUsado++
		Endif
		aadd(aCampos,{ SX3->X3_CAMPO,;
							SX3->X3_TIPO,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL})
		dbSkip()
	EndDo
	AADD(aCampos,{ "QMI_FLAG","C",2,0 })

	dbSelectArea("QMI")
	dbSetOrder(1)
	cArqQMI := CriaTrab(aCampos,.t.)
	dbUseArea(.t.,,cArqQMI,"TMP1",.t.,.f.)
	IndRegua("TMP1",cArqQMI,QMI->(IndexKey()))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta aHeader do QMS - Cadastro de Padroes Secundarios		  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := {}
	aCampos := {}
	dbSelectArea("SX3")
	dbSetOrder(1)
	DbSeek("QMS")

	nUsado := 0
	While ( !Eof() .And. SX3->X3_ARQUIVO == "QMS" )
		If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
			AADD(aHeader,{ AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT } )
			nUsado++
		Endif
		aadd(aCampos,{ SX3->X3_CAMPO,;
							SX3->X3_TIPO,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL})
		dbSkip()
	EndDo
	AADD(aCampos,{ "QMS_FLAG","C",2,0 })

	dbSelectArea("QMS")
	dbSetOrder(1)
	cArqQMS := CriaTrab(aCampos,.t.)
	dbUseArea(.t.,,cArqQMS,"TMP3",.t.,.f.)
	IndRegua("TMP3",cArqQMS,QMS->(IndexKey()))


EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader do QMJ - Registro de Nao-conformidades 		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader := {}
aCampos := {}
dbSelectArea("SX3")
dbSetOrder(1)
DbSeek("QMJ")

nUsado := 0
While ( !Eof() .And. SX3->X3_ARQUIVO == "QMJ" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		AADD(aHeader,{ AllTrim(X3Titulo()),;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							SX3->X3_VALID,;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_ARQUIVO,;
							SX3->X3_CONTEXT } )
		nUsado++
	Endif
	aadd(aCampos,{ SX3->X3_CAMPO,;
						SX3->X3_TIPO,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL})
	dbSkip()
EndDo
AADD(aCampos,{ "QMJ_FLAG","C",2,0 })

dbSelectArea("QMJ")
dbSetOrder(1)

cArqQMJ := CriaTrab(aCampos,.t.)
dbUseArea(.t.,,cArqQMJ,"TMP2",.t.,.f.)
IndRegua("TMP2",cArqQMJ,QMJ->(IndexKey()))

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³QMT_RetNum³ Autor ³ Wanderley Gonçalves   ³ Data ³10/27/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna numero gravado no Celerina antigo com ponto como   ³±±
±±³          ³ separador de decimais com virgula                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Campo a ser convertido                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC2 = Valor convertido                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QMT_RetNum(cValor)

Local cNum := cValor

QA_VerNum(@cNum)

Return(cNum)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QMTNum    ³ Autor ³ Wanderley Goncalves Jr³ Data ³ 14.05.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se valor e numerico ou nao, retornando sempre nu- ³±±
±±³          ³ merico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QMTNum(xVal)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ nVal -> Valor a ser avaliado                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QMTR030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QMTNum(xVal)

Local nVal

If ValType(xVal) == "N"
	nVal := xVal
Else
	nVal := SuperVal(xVal)
EndIf

Return(nVal)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³RetSem    ³ Autor ³ Wanderley Goncalves   ³ Data ³21/06/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna Numero da Semana no ano									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Expd1 - Data a ser convertida            				        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ExpC1 - Semana / Ano                                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³A140GrvAll()                       								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetSem(dData)

Local nRet 
Local lMes := .F.
Local dData := STOD(DTOS(dData))

// Segundo padrão ISO8601:2000 Standard
nRet := INT((dData-stod(Strzero(Year(dData-Dow(dData-1)+4),4)+"0103")+Dow(stod(Strzero(Year(dData-Dow(dData-1)+4),4)+"0103"))+5)/7)
				
If nRet == 53 .or. nRet == 52
	If StrZero(Month(dData),2)== "01"
		dData1:= Year(dData)-1
		lMes := .T.
	EndIF
End	

cRet := "Semana:"+ALLTRIM(STR(Int(nRet)))+' Ano: '+IIF(lMes,cValtoChar(dData1),cValtoChar(Year(dData)))


Return(cRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³AltRevisao³ Autora³ Iuri Seto     	    ³ Data ³ 04/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa generico para alteracao com geracao de revisao.   ³±±
±±³          ³ Baseado na funcao AxAltera().                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpN1 := AltRevisao(ExpC1,ExpN2,ExpN3,ExpA1,ExpA2)		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao devolvida pela funcao 				  	      ³±±
±±³			 ³ ExpC1 = Alias do arquivo							  	      ³±±
±±³			 ³ ExpN2 = Numero do registro 						  	      ³±±
±±³			 ³ ExpN3 = Numero da opcao selecionada 				   		  ³±±
±±³			 ³ ExpA1 = Array contEndo campos a serem mostrados 			  ³±±
±±³			 ³ ExpA2 = Array limitando campos a serem aceitos com Get	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION AltRevisao(cAlias,nReg,nOpc,aAcho,aCpos,nColMens,cMensagem,cTudoOk,cTransact,cCamNRev)
Local bCampo,nOpcA:=0,cCpoFil,nSavReg,oDlg, aPosEnch
Local lX
Local i := 1

cCamNRev := If(cCamNRev == Nil, "", cCamNRev)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VerIfica se esta' alterando um registro da mesma filial               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT cTudoOk := ".t."

DbSelectArea(cAlias)
cCpofil := PrefixoCpo(cAlias)+"_FILIAL"
nSavReg := Recno()

If TYPE(cCpoFil) != "U"
	DbSeek(cFilial)
Else
	DbGoTop()
EndIf
If Eof()
	Help(" ",1,"A000FI")
	Return 3
EndIf
DbGoTo(nSavReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo						     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTELA[0][0],aGETS[0],aArrayQM2[0][0]

bCampo := {|nCPO| Field(nCPO) }

If !SoftLock(cAlias)
	Return 3
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados 		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FOR i := 1 TO FCount()
	M->&(EVAL(bCampo,i)) := FieldGet(i)
NEXT i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para campos Memos Virtuais		 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("aMemos")=="A"
	For i:=1 to Len(aMemos)
		cMemo := aMemos[i][2]
		If ExistIni(cMemo)
			&cMemo := InitPad(SX3->X3_RELACAO)
		Else
			&cMemo := ""
		EndIf
	Next i
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets				   	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// no protheus, a tela da enchoice ocupa toda a altura disponível.
// no advanced, a tela ocupa o espaço disponível na tela padrão (640x480)
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO TranslateBottom(.F.,28),80 OF oMainWnd

aPosEnch := {,,(oDlg:nClientHeight - 4)/2,}  // ocupa todo o  espaço da janela


nReg :=Iif(nReg==NIL,RecNo(),nReg)
If nColMens != nil
	nOpcA:=EnChoice( cAlias, nReg, nOpc, ,"CRA",oemtoansi(STR0014),aAcho,aPosEnch,aCpos,,nColMens,cMensagem,cTudoOk ) //"Quanto …s altera‡”es?"
Else
	nOpcA:=EnChoice( cAlias, nReg, nOpc, ,"CRA",oemtoansi(STR0014),aAcho,aPosEnch,aCpos,,,,cTudoOk) //"Quanto …s altera‡”es?"
EndIf

nOpca := 3            

aArrayQM2 := Aclone(aTela)  

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| QMARConf(@nOpca,cCamNRev,cTudoOk,oDlg,aArrayQM2) },{|| nOpca := 3,oDlg:End()}) 	// "Esta alteracao criara uma nova revisao. Confirma ?" ## "Confirma Alteracao ?" ## "Atencao"

DbGoTo(nReg)
If nOpcA == 1 .Or. nOpcA == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Flag para Rotina de Movimentacao de Instrumento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAlias == "QM2"
		RecLock(cAlias,.F.)		        
		Replace QM2->QM2_FLAG with "2" 
		MsUnlock()
	Endif	
	Begin Transaction ExtEnded
		If nOpcA == 4
			RecLock(cAlias,.T.)
		Else			
			RecLock(cAlias,.F.)
		EndIf			
		For i := 1 TO FCount()
			If Alltrim(FieldName(i)) == "QM2_FLAG"
               Replace QM2->QM2_FLAG with "1"
			Elseif Alltrim(FieldName(i)) == "QM9_REVESC"
				Replace QM9->QM9_REVESC with StrZero(Val(cUtRev)+1,2) //Integridade Referencial quando se gera uma revisao
			Elseif Alltrim(FieldName(i)) == "QM3_REVPAD"
				Replace QM3->QM3_REVPAD with StrZero(Val(M->QM3_REVPAD)+1,2) 
			Else
				FieldPut(i,M->&(EVAL(bCampo,i)))
			Endif	
		Next i
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os campos Memos Virtuais					  				  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Type("aMemos") == "A"
			For i := 1 to Len(aMemos)
				cVar := aMemos[i][2]
				cVar1:= aMemos[i][1]
				MSMM(&cVar1,TamSx3(aMemos[i][2])[1],,&cVar,1,,,cAlias,aMemos[i][1])
			Next i
		EndIf
		If cTransact != Nil
			If !("("$cTransact)
				cTransact+="()"
			EndIf
			lX := &cTransact
		EndIf
	End Transaction ExtEnded
EndIf
If nOpcA == 3
	MsUnLockAll()
EndIf

DbSelectArea(cAlias)
Return nOpcA


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³QMTGeraRev³ Autora³ Iuri Seto     	    ³ Data ³ 15/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gerar nova revisao.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³QMTGeraRev(ExpC1)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : campos que nao geram revisao						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION QMTGeraRev(cCamNRev)
Local lRet	:= .F.
Local i
Local bCampo

bCampo := {|nCPO| Field(nCPO) }
FOR i := 1 TO FCount()
    If M->&(EVAL(bCampo,i)) <> FieldGet(i) .And. !( EVAL(bCampo,i) $ cCamNRev )
		lRet := .T.
		Exit
	EndIf
NEXT i                
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³QMTMARConf³ Autora³ Iuri Seto     	    ³ Data ³ 15/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a alteracao esta OK.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³QMTMARConf()   											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QMARConf(nOpcA,cCamNRev,cTudoOk,oDlg,aArrayQM2)
Local lRet := .F.,lVer := .F.
Local nX := 1

nOpca := If(QMTGeraRev(cCamNRev),4,1) 

lRet := Obrigatorio(aGets,aTela)     

If lRet
	lRet := Eval({|| &cTudoOk. }) 
EndIf                         

If lRet                                                              
   If nOpca==4
      lRet := MsgYesNo(Oemtoansi(STR0016),Oemtoansi(STR0015))
   Endif
 
   If nOpca==1  //Verifica se foi alterado algo no cadastro
      For nX := 1 To Len(aTela)  
          If aTela[nX][2] != aArrayQM2[nX][2]
             lVer := .T.
          Endif
      Next nX
      If lVer
         lRet := MsgYesNo(Oemtoansi(STR0017),Oemtoansi(STR0015))
      Else
      	 lRet := .F.
      Endif
   Endif                 
EndIf                                                      

If lRet
	oDlg:End()
Else
	nOpca:=3
EndIF   

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³AxGatSeq	³ Autor ³ Denis Martins         ³ Data ³18/06/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gatilho para retornar ultima sequencia					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AxGatSeq()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gatilho do campo QM6_INSTR p/ QM6_REVINS					  ³±±
±±³			 ³ Gatilho do campo QME_INSTR p/ QME_REVINS					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AxGatSeq(cInstr,cRevIns,dMtData)
Local cSequ := ""      
Local aArea := GetArea()
Local lRet	:= .T.
//Garante todos os campos obrigatorios preenchidos
If Empty(cInstr) .or. Empty(cRevIns) .or. Empty(dMtData) 
	lRet := .F.
Endif

If lRet
	dbSelectArea("QM6")
	QM6->(DbSetOrder(1))
	
	If dbSeek(xFilial("QM6")+cInstr+cRevIns+DtoS(dMtData))
		While !QM6->(Eof()) .And. xFilial("QM6")+cInstr+cRevIns+DtoS(dMtData) ==;
			QM6->QM6_FILIAL+QM6->QM6_INSTR+QM6->QM6_REVINS+DTOS(QM6->QM6_DATA)
			cSequ := QM6->QM6_CSEQ
			cSequ := Str(Val(cSequ) + 1)
			If Val(Alltrim(cSequ)) <= 9
				cSequ := "0"+Alltrim(cSequ)
			Endif
			QM6->(dbSkip())
		Enddo
		M->QM6_CSEQ := cSequ
	Else
		M->QM6_CSEQ := "00"
	Endif
	RestArea(aArea)
	Return( M->QM6_CSEQ )
Else
	Return lRet
Endif

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QMTXFUN   ºAutor  ³Denis Martins       º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Na entrada do Modulo Metrologia, dispara e-mail alertando   º±±
±±º          ³sobre as pendencias dos instrumentos(validade de afericao). º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QMTA160,QMTA010,QMTA070                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QMTLOAD()          
local Aarea
Local aPesq := {}
Local nI
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄT¿
//³Tipos de Movimentação:                                                   ³
//³1 = Movimentação Tipo 1 (Movimentação entre Departamentos de uma Filial) ³
//³2 = Movimentação Tipo 2 (Movimentação de Instrumentos Entre Filiais)     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄTÙ
*/
Private cTpMov		:= GetMV("MV_QMTPMOV", .F., "1") // 1 = Mov Tipo 1 / 2 = Mov Tipo 2

AjustaSX1()
AjustaHelp()



//Realiza travamento do usuario...
QA_TRAVUSR()
If cTpMov == "2" 
    If ChkFile("QN5")
	    If (QN5->(FieldPos("QN5_INSTR"))<> 0 .and. QN5->(FieldPos("QN5_FILOBR")) <> 0 .and. QN5->(FieldPos("QN5_RESOBR"))<> 0 .and. QN5->(FieldPos("QN5_DEPOBR"))<> 0)
		QMTINVEN()
	    Endif    
    Endif 
EndIf
If GetMV("MV_QMETODE",.T.,.T.)  //Envia E-mail das pendencias aos usuarios...
	QmtEMailInst()
	QMT160EMP()
	QMT160DVOL()
	QMT070Email() 
	If GetMV("MV_QEEINST",.T.,"2") == "1" //Envia e-mail para responsaveis (instrumento emprestados) e nao devolvidos na data de retorno 
		QMT160AVI()
	Endif
Endif	

If GetMv("MV_QALOGIX") == "1" //Caso haja integracao com o Logix - verifica se tem inconsistencias nos WebServices
	If ChkFile("QNB")
		If GetMV("MV_QMLOGIX",.T.,"1") == "1" //Define se mostra a tela de inconsistencia 
		QXMSLOGIX()                                                                  
		Endif
	Endif	
Endif	

AjustaSXB()

// Ajuste para preenchimento da tolerancia apos a importação das medicoes
aAreaSX3 := SX3->(GetArea())
SX3->(dbSetOrder(2))
If SX3->(dbSeek("QMU_TOLER"))
	If ALLTRIM(SX3->X3_WHEN) == "INCLUI"
		Reclock("SX3",.F.)
		SX3->X3_WHEN := "Qmt180HTol()" 
		SX3->X3_RESERV:="„€"
		MsUnlock() 			
	EndIf
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QM6_NOME")
	If Alltrim(SX3->X3_RELACAO) == "QA_NUSR(QM6->QM6_FILRES,QM6->QM6_RESP,.F.)"
		RecLock("SX3",.F.)            
		SX3->X3_RELACAO   := " "
		MsUnlock()                                      			
	Endif	
Endif

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If SX3->(DbSeek("QM2_DEPTO"))
	If Empty(SX3->X3_F3) .Or. SX3->X3_F3 <> "QAD"  // Garantir consulta padrão
		RecLock("SX3",.F.)            
		SX3->X3_F3   := "QAD"
		SX3->(MsUnlock())                                      			
	Endif	
Endif

RestArea(aAreaSX3)        

aArea := GetArea()

dbSelectArea("SXB")
dbSetOrder(1)
If (SXB->(DbSeek("QEE   " + "6")))
	If Alltrim(Upper(SXB->XB_CONTEM)) == 'QAXIDIOMA("QEE->QEE_DESCPO","QEE->QEE_DESCIN","QEE->QEE_DESCES")' 
		RecLock("SXB",.F.)
		Dbdelete()
		Msunlock()
	Endif	
EndIf

If !(SXB->(DbSeek("QA5   ")))	// Mudança solicitada internamente para padronizar com o nome da tabela
	If (SXB->(DbSeek("CAL   ")))
		While SXB->(!EOF()) .and. SXB->XB_ALIAS == "CAL   "
			Aadd(aPesq,{"QA5   ",SXB->XB_TIPO ,SXB->XB_SEQ ,SXB->XB_COLUNA,SXB->XB_DESCRI,SXB->XB_DESCSPA,SXB->XB_DESCENG,SXB->XB_CONTEM})
			SXB->(Dbskip())
		EndDo
	
		For nI := 1 To Len(aPesq)
			RecLock("SXB",.T.)
			SXB->XB_ALIAS		:= aPesq[nI,1]
			SXB->XB_TIPO 		:= aPesq[nI,2]
			SXB->XB_SEQ    	:= aPesq[nI,3]
			SXB->XB_COLUNA 	:= aPesq[nI,4]
			SXB->XB_DESCRI	:= aPesq[nI,5]
			SXB->XB_DESCSPA	:= aPesq[nI,6]
			SXB->XB_DESCENG 	:= aPesq[nI,7]
			SXB->XB_CONTEM	:= aPesq[nI,8]
			MsUnlock()
		Next
		//muda consulta nos campos
		DbSelectArea("SX3")
		SX3->(DbSetOrder(2))	
		If SX3->(DbSeek("QM1_PROCAL")) .and. SX3->X3_F3 <> 'QA5' 
			RecLock("SX3",.F.)            
			SX3->X3_F3   := "QA5"
			SX3->(MsUnlock())                                      			
		Endif
	Endif	
	If (SXB->(DbSeek("CAL   ")))
		While SXB->(!EOF()) .and. SXB->XB_ALIAS == "CAL   "
			Reclock("SXB",.F.)
			SXB->(Dbdelete())
			SXB->(Dbskip())
		EndDo		
	Endif
Endif

RestArea(aArea) 
QADAJCPO() // Função para ajuste do uso dos campos da tabela QUB

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QMTrUltQM6ºAutor  ³Denis Martins       º Data ³  01/28/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Traz a ultima calibracao do instrumento+revisao considerandoº±±
±±º          ³o status e flag do instrumento e validade de afericao.      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SXB - QXD(Metrologia)                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QMTrUltQM6(lSeek,cInstt,cRevo)
Local aArea := GetArea()
Local lRet 	:= .T.
Default lSeek	:= .T.
Default cInstt	:= QM2->QM2_INSTR
Default cRevo	:= QM2->QM2_REVINS
                                     
If lSeek
	dbSelectArea("QM2")
	dbSetOrder(1)
	If !dbSeek(xFilial("QM2")+cInstt+Inverte(cRevo))
		Help(" ",1,"A010NAOINS") //Codigo/Revisao do instrumento nao cadastrado
		lRet := .F.
	Endif
Endif
If lRet
	If QM2->QM2_FLAG == "1" .and. QMTXSTAT(QM2->QM2_STATUS) .and. (QM2->QM2_VALDAF >= dDataBase)
		dbSelectArea("QM6")
		dbSetOrder(2)
		If dbSeek(xFilial("QM6")+QM2->QM2_INSTR+QM2->QM2_REVINS)
			lRet := .T.
		Endif		
	Endif	
Endif	
RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FQMTANEXO  ³ Autor ³ Cicero Odilio Cruz  ³ Data ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta Tela com os Anexos da Calibracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FQMTANEXO()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQNC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FQMTANEXO(nOpct,aColAnx) 


Local oDlgDC
Local aButtons	:= {}
Local aAlter  	:= {}
Local lAlter  	:= .F.
Local nOpcao  	:= 0
Local lRet		:= .T.     
Local lRoda     := .T.
Local aAreaSX3  := " " 
Local lEmpty    := .F. 
Local bCondicao := ""

Default nOpct	:= 4

Private oGetDC        
   
// Verifica se o botao GERA ja foi apertado
If !lJaMontTre
	return
EndIf 

If empty(M->QM6_INSTR)  
	return
EndIf 

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Verifica a existencia dos campos principais a serem utiliza- ³
// ³ dos.  														 ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAreaSX3 := SX3->(GetArea())
SX3->(dbSetOrder(2))
lRoda := SX3->(dbSeek("QN7_ANEXO"))
RestArea(aAreaSX3)
If !lRoda
    MsgInfo(STR0018)	//"Tabela QN7 requerida!"
	Return
EndIf

// Garante  dados  principais
dData    := Iif(Empty(dData),M->QM6_DATA,Iif(dData==M->QM6_DATA,dData,M->QM6_DATA))

Private aHeader   := {}
Private aCols     := {}
Private nAcolsAtu := 0
Private nUsado    := 0
Private cAliasAnex:= "QN7"
Private nPosFil   := 0
Private nPosMat   := 0
Default aColAnx	  := {}

n:= 1
Aadd(aAlter,"QN7_DESCR" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se pode ser Alterado / Deletado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpct == 3 .Or. nOpct == 4    
	nOpct := 4 
	lAlter:= .T.
EndIf


DEFINE MSDIALOG oDlgDC TITLE OemToAnsi(STR0019) FROM 000,000 TO 315,625 OF oMainWnd PIXEL // "Documento Anexo"

dbSelectArea("QN7")
dbSetOrder(1) 
If lGHist
	lEmpty := IIf(dbSeek(xFilial("QN7")+M->QM6_INSTR+M->QM6_REVINS),.F.,.T.)
Else
	lEmpty := IIf(dbSeek(xFilial("QN7")+M->QM6_INSTR+M->QM6_REVINS+DTOS(M->QM6_DATA)+M->QM6_CSEQ),.F.,.T.)
EndIf

IF lGHist
	cSeek  := QN7->QN7_FILIAL+QN7->QN7_INSTR+QN7->QN7_REV
	cWhile := "QN7->QN7_FILIAL+QN7->QN7_INSTR+QN7->QN7_REV"
Else
	cSeek  := QN7->QN7_FILIAL+QN7->QN7_INSTR+QN7->QN7_REV+Dtos(QN7->QN7_DATA)+QN7->QN7_SEQINS
	cWhile := "QN7->QN7_FILIAL+QN7->QN7_INSTR+QN7->QN7_REV+Dtos(QN7->QN7_DATA)+QN7->QN7_SEQINS"
	bCondicao := {|| If( (M->QM6_INSTR == QN7->QN7_INSTR .AND. M->QM6_REVINS == QN7->QN7_REV .AND. M->QM6_CSEQ == QN7->QN7_SEQINS .AND. M->QM6_DATA == QN7->QN7_DATA) , .T. , .F. ) }
EndIf

If !lEmpty .Or. Len(aColAnx) != 0
	FillGetDados(nOpct,cAliasAnex,1,cSeek ,{|| &cWhile},          ,         ,          ,        ,      ,        ,       ,          ,        ,          ,           ,            ,)
  //FillGetDados(nOpct,Alias     ,nOrdem,cSeek  ,bSeekWhile  ,uSeekFor ,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty ,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry
Else
	FillGetDados(nOpct,cAliasAnex,1     ,      ,             ,bCondicao ,         ,          ,        ,      ,        , lEmpty,          ,        ,          ,           ,            ,)
  //FillGetDados(nOpct,Alias     ,nOrdem,cSeek  ,bSeekWhile   ,uSeekFor ,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty ,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry
EndIf

nUsado := Len(aHeader)
If Len(aColAnx) > 0
	aCols := aClone(aColAnx)
	aHeadAnx := aClone(aHeader)
Else
	aColAnx := aClone(aCols)
	aHeadAnx := aClone(aHeader) 
EndIf

oGetDC := MSGetDados():New(015,002,155,312  ,nOpct,"QMTALinOk()" ,," ",lAlter,aAlter,,,,,,,If(lAlter,"QMTVdRAnex",),oDlgDC)
oGetDC:oBrowse:Refresh()
oGetDC:Refresh()

aAdd(aButtons,{"SDUPROP", {|| lRet:=QMTVRFAnexo(nOpct) }, OemToAnsi(STR0019),OemToAnsi(STR0020) } )  //"Documento Anexo"###"Doc.Anexo"

ACTIVATE MSDIALOG oDlgDC ON INIT EnchoiceBar(oDlgDC,{|| IF(QMTATudOk(lAlter),(nOpcao:=1,oDlgDC:End()),"") },{|| oDlgDC:End()},,aButtons) CENTERED

IF nOpcao == 1 .And. lRet
   aColAnx:=Aclone(aCols)
Endif         

Return(aColAnx)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QMTALinOk  ³ Autor ³ Cicero Odilio Cruz  ³ Data ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  Consistencia para mudanca/inclusao de linhas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QMTALinOk                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQMT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QMTALinOk()
Local lRet   := .T.
Local nPos01 := Ascan(aHeader,{ |X| Upper( Alltrim( X[ 2 ] ) ) = "QN7_DESCR" })
Local nPos02 := Ascan(aHeader,{ |X| Upper( Alltrim( X[ 2 ] ) ) = "QN7_ANEXO" })
If aCols[n,nUsado+1] == .F.
	If nPos01 <> 0 .Or. nPos02 <> 0
		If Empty(Acols[n,nPos01]) .Or. Empty(Acols[n,nPos02])
			Help(" ",1,"QDOBRIG") // "Existem campos obrigatorios nao preenchidos"
		   	lRet:= .F.
		EndIf
	EndIf
EndIf
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QMTATudOk  ³ Autor ³ Cicero Odilio Cruz  ³ Data ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia para mudanca/inclusao de linhas               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QMTATudOk(lAlter)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQMT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QMTATudOk(lAlter)
Local lRet   := .T.
Local nPos01 := Ascan(aHeader,{ |X| Upper( Alltrim( X[ 2 ] ) ) = "QN7_DESCR" })
Local nPos02 := Ascan(aHeader,{ |X| Upper( Alltrim( X[ 2 ] ) ) = "QN7_ANEXO" })
Local nIc	 := 0

IF lAlter
	For nIc:=1 To Len(aCols)
   		If aCols[nIc,nUsado+1] == .F.
	 		If nPos01 <> 0 .Or. nPos02 <> 0
				If Empty(Acols[n,nPos01]) .Or. Empty(Acols[n,nPos02])
					Help(" ",1,"QDOBRIG") // "Existem campos obrigatorios nao preenchidos"
				   	lRet:= .F.
				EndIf
			EndIf
		EndIf
	Next	
Endif
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QMTVRFAnexo³ Autor ³ Cicero Odilio Cruz  ³ Data ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui / Visualiza Documento Anexo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QMTVRFAnexo(nOpc)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQMT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QMTVRFAnexo(nOpc)
Local nPosSeq  := Ascan(aHeader,{ |X| UPPER(ALLTRIM(X[2])) == "QN7_SEQ" })
Local nPos1    := Ascan(aHeader,{ |X| UPPER(ALLTRIM(X[2])) == "QN7_ANEXO" })
Local cArqAnexo:= ""   
Local cFileTrm := ""
Local lRet     :=.F. 

cMtSeq := Iif(Empty(cMtSeq),Iif(Empty(M->QM6_CSEQ),"00",M->QM6_CSEQ),cMtSeq)
//__INSTRUMENTO___ __ SEQ SQ_DATA_
//XXXXXXXXXXXXXXXXPXXP999P99YYMMDD.CEL
//123456789012345678901234567890123456789
cArqAnexo:= AllTrim(cMtInstr) + "P" + cMtRevIns + "P" + SubStr(Acols[n,nPosSeq],1,3)+ "P" + cMtSeq + RIGHT(Dtos(dData),6) + ".cal"
cFileTrm:= aCols[n,nPos1]
lRet:=FQMTDRIVE(nOpc,@cFileTrm,cArqAnexo)

If lRet
	aCols[n,nPos1]:= cFileTrm
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QMTVRFAnexo³ Autor ³ Cicero Odilio Cruz  ³ Data ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se Usuario pode alterar / deletar Doctos Anexos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QMTVRFAnexo(nOpc)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQMT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QMTVdRAnex()  
Local lRet :=.T.
//Valida Anexo
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FQMTDrive  ³ Autor ³ Aldo Marini Junior   ³ Data ³ 29/01/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa generico para Selecionar diretorio do Documento   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FQMTDrive(nOpc)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Expn1 - Opcao do Cadastro                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FQMTDrive(nOpc,cFileTrm,cArqAnexo)

Local cFile		:= ""
Local cFileTmp := ""
Local nTrm     := 0
Local cQPathQMT:= GETMV("MV_QMTPATH",.T.,"\SYSTEM\DOCS\")
Local aQPath   := QDOPATH()
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

aHelpPor := {	{"Nome do documento maior que o tamanho"," do campo."},;
				{"Selecione um documento com o nome igual"," ou menor ao tamanho do campo."}}
aHelpEng := {	{"Name of the document larger than the"," size of the field."},;
                {"Select a document with the name equal"," to or smaller than the size of"," the field."}}	                
aHelpSpa := {	{"Nombre del documento mayor que el"," tamaño del campo."},;
				{"Seleccione un documento con el nombre"," igual o menor al tamaño del campo."}}
	
PutHelp("PQMT140TAMDOC",aHelpPor[1],aHelpEng[1],aHelpSpa[1],.F.) //Problema
PutHelp("SQMT140TAMDOC",aHelpPor[2],aHelpEng[2],aHelpSpa[2],.F.) //Solucao

Private cQPathTrm := aQPath[3]

If At("/",cArqAnexo) > 0
	cArqAnexo := StrTran(cArqAnexo,"/","")
EndIf

If !Right( cQPathQMT,1 ) == "\"
	cQPathQMT := cQPathQMT + "\"
Endif
If !Right( cQPathTrm,1 ) == "\"
	cQPathTrm := cQPathTrm + "\"
Endif

IF Empty(cFileTrm)

	If nOpc == 2	// Visualizar - Opcao Cadastro
		MsgAlert(OemToAnsi(STR0021),OemToAnsi(STR0015))	     		//"Nao existe nenhum documento anexo a esta Calibracao" ### "Aten‡ao" 
	Else
		cFile := Trim(cGetFile(STR0037+"|*.DOC|"+;		// "Documentos Anexos(*.Doc)"
						   PADR(STR0038,27)+"|*.TXT|"+;    // "Arquivos Texto(*.Txt)"
						   PADR(STR0039,27)+"|*.*|" ,;     // "Todos Arquivos(*.*)"
						   STR0040,0,,.T.,;			// "Selecione Diretorio e Arquivo"
						   49))

		If !Empty(cFile)

         	cQPathQMT 	:= StrTran(cQPathQMT,"SERVIDOR","")
         	cArqAnexo	:= Left(cArqAnexo, Len(cArqAnexo) - 3) + Right(cFile, (LEN(CFILE)-RAt(".",cFile)))		// Uso a extensao selecionada

			If AT(":",cFile) > 0
				__CopyFile(cFile,cQPathTrm + cArqAnexo)
				If !File(cQPathTrm + cArqAnexo)
					Help(" ",1,"QNAOCOP")
					Return
				Endif				
  	  		Else
				If !CpyS2T(cFile,cQPathTrm,.T.)
					Help(" ",1,"QNAOCOP")
					Return
				Endif

				cFileTmp := ""
				For nTrm:= Len(cFile) to 1 STEP -1
					If SubStr(cFile,nTrm,1) == "\"
						Exit
					Endif
					cFileTmp := SubStr(cFile,nTrm,1)+cFileTmp
				Next

				__CopyFile(cQPathTrm+cFileTmp,cQPathTrm + cArqAnexo)
				If File(cQPathTrm+cFileTmp)
					FErase(cQPathTrm+cFileTmp)				
				Endif
	  		Endif

			cFileTrm := cArqAnexo
			
			If Len(cFileTrm) > TamSX3('QN7_ANEXO')[1]
				HELP(" ",1,"QMT140TAMDOC")
				Return .F.
			Endif
			
			If File(cQPathTrm+cFileTrm).And. ;
				MsgYesNo(OemToAnsi(STR0022),OemToAnsi(STR0015))	     	//"Deseja Visualizar o Documento Agora?" ### "Aten‡ao" 
				FQMTOPENDOC(cFileTrm)
			Endif
		Endif
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Visualiza Documento Anexo. 			   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !File(cQPathTrm+AllTrim(cFileTrm))
		If !CpyS2T(cQPathQMT+AllTrim(cFileTrm),cQPathTrm,.T.)
			If !File(cQPathTrm+AllTrim(cFileTrm))
				Help(" ",1,"QNAOCOP")
				Return
			Endif
		Endif
	EndIf     

	If File(cQPathTrm+cFileTrm)
		FQMTOPENDOC(cFileTrm)
	Endif	
Endif

Return(!Empty(cFileTrm))

/*/  // 172.16.90.130
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FQMTOPENDOC³ Autor ³ Aldo Marini Junior   ³ Data ³ 29/01/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa generico para Visualizar o Documento              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FQMTOPENDOC(cFile)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Nome do Arquivo anexo                              ³±±
±±³          ³ ExpO1 - Objeto do arquivo Word                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FQMTOPENDOC(cFile)

Local cQPathTxt  := GetPvProfString( GetEnvServer(), "StartPath", "ERROR", GetADV97() )
Local cRootPath  := GetPvProfString( GetEnvServer(), "RootPath", "ERROR", GetADV97() )

cQPathTxt += IIF( RIGHT(cQPathTxt,1) != "\", "\", "" )
cRootPath := IIF( RIGHT(cRootPath,1) == "\",SubStr(cRootPath,1,Len(cRootPath)-1), cRootPath)

QNC050ANEXO(cFile)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QMTGAnexo³ Autor ³ Cicero Odilio Cruz    ³ Data ³ 27/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Anexos                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QMTGAnexo(ExpN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao do Browse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQMT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QMTGAnexo(nOpc)

Local lRecLock:= .F.
Local nCnt    := 0
Local nCpo    := 0
Local nPosDel := Len(aHeader) + 1
Local nPosSeq := Ascan(aHeader,{ |X| UPPER(ALLTRIM(X[2])) == "QN7_SEQ"}) 
Local nPosArq := Ascan(aHeader,{ |X| UPPER(ALLTRIM(X[2])) == "QN7_ANEXO"}) 
Local cFilAnex := ""
Local cCodAnex := ""
Local cRevAnex := "" 
Local cSeqAnex := ""
Local cComp := ""
Local cQPathQMT:= GETMV("MV_QMTPATH",.T.,"\SYSTEM\DOCS\")
Local aQPath   := QDOPATH()

Private cQPathTrm := aQPath[3]

If !Right( cQPathQMT,1 ) == "\"
	cQPathQMT := cQPathQMT + "\"
Endif
If !Right( cQPathTrm,1 ) == "\"
	cQPathTrm := cQPathTrm + "\"
Endif


If nOpc == 3
	lRecLock:= .T.
EndIf

cFilAnex := M->QM6_FILIAL
If Empty (cFilAnex)
   cFilAnex := xFilial(cAliasAnex)
Endif 
cCodAnex := M->QM6_INSTR
cRevAnex := M->QM6_REVINS
cSeqAnex := Iif(Empty(M->QM6_CSEQ),"00",M->QM6_CSEQ) // Garanto o preenchimento da Sequencia


Begin Transaction
	DbSelectArea(cAliasAnex)
	DbSetOrder(1)
	For nCnt:= 1 To Len(aCols)
		IF lGHist
			cComp  := cFilAnex+cCodAnex+cRevAnex+SubStr(Acols[nCnt,nPosSeq],1,3)
		Else
			cComp  := cFilAnex+cCodAnex+cRevAnex+Dtos(dData)+cSeqAnex+SubStr(Acols[nCnt,nPosSeq],1,3)
		EndIf

		If !aCols[nCnt, nPosDel] // Verifica se o item foi deletado
 			If DbSeek(cComp)
				lRecLock := .F.
			Else
				lRecLock := .T.
			Endif

			RecLock(cAliasAnex,lRecLock)
			
			For nCpo := 1 To Len(aHeader)
				If aHeader[nCpo, 10] <> "V"
					FieldPut(FieldPos(Trim(aHeader[nCpo,2])),aCols[nCnt,nCpo])
				EndIf
			Next nCpo
			If lRecLock
				QN7->QN7_FILIAL := cFilAnex
				QN7->QN7_INSTR  := cCodAnex
				QN7->QN7_REV    := cRevAnex
				QN7->QN7_SEQINS := cSeqAnex  
				QN7->QN7_DATA   := dData
				QN7->QN7_SEQ    := aCols[nCnt,nPosSeq]
			EndIf
			

		    MsUnlock()   
			
			__CopyFile(cQPathTrm+ALLTRIM(aCols[nCnt,nPosArq]), cQPathQMT+ALLTRIM(aCols[nCnt,nPosArq]) )
			If !File(cQPathQMT+ALLTRIM(aCols[nCnt,nPosArq]))
				Help(" ",1,"QNAOCOP")
				Return
			Else
				FErase(cQPathTrm+ALLTRIM(aCols[nCnt,nPosArq]))
			Endif
		Else
			If DbSeek(cComp)
				cFileTrm:= Acols[nCnt,nPosSeq]
				If File(cQPathQMT+cFileTrm)
					FErase(cQPathQMT+cFileTrm)	
				Endif

				RecLock(cAliasAnex,.F.)
				DbDelete()
				MsUnlock()
			Endif
		Endif
	Next nCnt
End Transaction

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ATUXQMT        ³Autor³Cicero                ³Data³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o Modulo SIGAQMT			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ATUXQMT ()									              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATUXQMT()
Local cSavNumEmp := cNumEmp
Local cSavEmpAnt := cEmpAnt
Local cSavFilAnt := cFilAnt
Local cPath      := " "
Local aAreaSX2   := " "              


aAreaSX2 := SX2->(GetArea())
SX2->(dbSetOrder(1))
SX2->(dbSeek("QM6"))
cPath := AllTrim(SX2->X2_PATH)
RestArea(aAreaSX2)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia dos campos principais a serem utiliza- ³
//³ dos.  														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAreaSX3 := SX3->(GetArea())
SX3->(dbSetOrder(2))
lRoda := (SX3->(dbSeek("QN7_INSTR"))  .And. SX3->(dbSeek("QN7_REV")) .And. SX3->(dbSeek("QN7_SEQ")) .And. SX3->(dbSeek("QN7_DESCR")) .And. SX3->(dbSeek("QN7_ANEXO"))) 
RestArea(aAreaSX3)

AjustaSX3()
If lRoda
	Return(NIL)
EndIf

If !ApMsgNoYes(STR0022+chr(13)+;	// "ANTES DA ATUALIZACAO DEVE SER FEITO UM BACKUP DOS DICIONARIOS"
             STR0023+CHR(13)+CHR(13)+;	// "E BASE DE DADOS."
			 STR0024+chr(13)+;	// "Implementacao de melhorias, no modulo de Metrologia para tanto, e necessaria"
             STR0025+chr(13)+;	// "a atualizacao das tabelas de dados envolvidas. Esse procedimento - "
             STR0026+chr(13)+;	// "compatibilizacao das tabelas - deve ser executado com acesso exclusivo,"
             STR0027+chr(13)+;	// "isto e, o sistema nao pode estar em uso por outro usuario."
             STR0028+chr(13)+;	// "Se houver um grande volume de dados, o tempo de processamento para"
             STR0029+chr(13)+;	// "atualizacao podera ser demorado, portanto, e recomendavel que esta"
             STR0030+chr(13)+; //"atualizacao seja executada durante o periodo em que o sistema nao seja utilizado."
		     chr(13)+;	            
			 STR0031,STR0032)	// "Deseja iniciar a compatibilizacao das Tabelas ?" ### "Atencao"
	Final(STR0033)	// "Atualizacao do modulo Gestão de Riscos sera necessaria!"
Endif

dbCloseAll() //Fecha todos os arquivos na area corrente

//Abre o SIGAMAT.EMP em modo exclusivo
If !QlyOpenSM0()
	__Quit()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de dados compatibilizando a base de da ³
//³ para todas as empresas criadas.							     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AtuDicQMT(cPath)

dbCloseAll() //Fecha os arquivos abertos na area corrente                        

//Abre o SIGAMAT.EMP
OpenSm0()
dbGoTop()
While !SM0->(Eof())           
    
	//Salva a empresa+filial selecionada anteriormente
	cEmpAnt := SM0->M0_CODIGO
	cFilAnt := SM0->M0_CODFIL
       
//	RpcSetType(3)
//	RpcSetEnv(SM0->M0_CODIGO,SM0->M0_CODFIL,,,,,{"SX5"})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Compatibiliza os arquivos de dados para utilizacao do SigaQMT³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//	MsgRun(STR0013+SM0->M0_CODIGO,,{||CursorWait(),ICEAtuxSX5(),CursorArrow()}) //"Aguarde!!! Atualizando Tabelas utilizadas no modulo Gestao de Riscos na Empresa : " 
	
	SM0->(dbSeek(Soma1(SM0->M0_CODIGO),.T.))
	nRecno := SM0->(Recno())
	RpcClearEnv()

	//Fecha os arquivos da empresa atualizada	
	dbCloseAll()
	
	//Abre novamente o SIGAMAT.EMP e posiciona no proximo registro
	OpenSm0()
	SM0->(dbGoTo(nRecno))
	                     
	//Ajusta as Ordens do SX3
	///AjustaOrdSX() ajustar funcao
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a abertura da empresa acessada pelo usuario.		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbCloseAll()                             
__CInternet  := NIL
LMSFINALAUTO := .F.

//Restaura as variaveis utilizadas na manipulacao da empresa+filial
cNumEmp := cSavNumEmp 
cEmpAnt := cSavEmpAnt 
cFilAnt := cSavFilAnt
   
Final(STR0036)       

Return(NIL)
                      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AtuDicQMT    ³Autor³Cicero                ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o dicionario de dados							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AtuDicQMT()    											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AtuDicQMT(cPath)
Local aSX2     := {} 
Local aSIX     := {}
Local aSX3     := {}
Local aSXB     := {}
Local aSX7     := {}
Local cLastEmp := " "
Local aAreaSX2   := " "                
                  
//Estrutura do SX2 a ser atualizada
Aadd(aSX2,{"QN7",cPath,"DOCUMENTOS CALIBRACAO"," "," ","C"," "})

//Estrutura do SINDEX a ser atualizada
Aadd(aSIX,{"QN7","1","QN7_FILIAL+QN7_INSTR+QN7_REV+DTOS(QN7_DATA)+QN7_SEQINS+QN7_SEQ"                    ,"Instrumento+Revisao+Seq Instr+Sequencia"," "," ","S"," "})
Aadd(aSIX,{"QN7","2","QN7_FILIAL+QN7_INSTR+QN7_REV+QN7_SEQ"                                              ,"Instrumento+Revisao+Sequencia"          ," "," ","S"," "})

//Estrutura do SX3 a ser atualizada    
Aadd(aSX3,{"QN7","01","QN7_FILIAL","C",02,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal"                 ,"Branch of the System"     ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"şÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "           ," "," "," ","N"," "," "})
Aadd(aSX3,{"QN7","02","QN7_INSTR" ,"C",16,0,"Instrumento" ,"Instrumento" ,"Instrumento" ,"Instrumento"              ,"Instrumento"              ,"Instrumento"              ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"şÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "           ," "," "," ","N"," "," "})
Aadd(aSX3,{"QN7","03","QN7_REV"   ,"C",02,0,"Revisao"     ,"Revisao"     ,"Revisao"     ,"Revisao do Instrumento"   ,"Revisao do Instrumento"   ,"Revisao do Instrumento"   ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"şÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "           ," "," "," ","N"," "," "})
Aadd(aSX3,{"QN7","04","QN7_SEQINS","C",02,0,"Seq. Instr." ,"Seq. Instr." ,"Seq. Instr." ,"Sequencia Instrumento"    ,"Sequencia Instrumento"    ,"Sequencia Instrumento"    ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"şÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "           ," "," "," ","N"," "," "})
Aadd(aSX3,{"QN7","05","QN7_SEQ"   ,"C",03,0,"Sequencia"   ,"Sequencia"   ,"Sequencia"   ,"Sequencia"                ,"Sequencia"                ,"Sequencia"                ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€","FQMT140SEQ()"                                 ,""   ,  1,"şÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "           ," "," "," ","N"," "," "})
Aadd(aSX3,{"QN7","06","QN7_DESCR" ,"C",30,0,"Descr Docum" ,"Descr Docum" ,"Descr Docum" ,"Descricao do Documento"   ,"Descricao do Documento"   ,"Descricao do Documento"   ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"×€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," ","QMTVdRAnex()"," "," "," ","N"," "," "})
Aadd(aSX3,{"QN7","07","QN7_ANEXO" ,"C",36,0,"Anexo"       ,"Anexo"       ,"Anexo"       ,"Nome do Anexo"            ,"Nome do Anexo"            ,"Nome do Anexo"            ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"şÀ"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," ",".F."         ," "," "," ","N"," "," "})
Aadd(aSX3,{"QN7","08","QN7_DATA"  ,"D",08,0,"Data"        ,"Fecha"       ,"Date"        ,"Data da Medicao"          ,"Fecha de la Medida"       ,"Measurement Date"         ,""              ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"şÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "           ," "," "," ","N"," "," "})

//Varre todas as empresas
dbSelectArea("SM0")
ProcRegua(LastRec())
dbGoTop()
While !Eof()   
	//Realiza a atualizacao do dicionario e base de dados
	If cLastEmp <> SM0->M0_CODIGO
		MsgRun(STR0035+SM0->M0_CODIGO,,{||CursorWait(),UpDateSXS(aSX2,aSIX,aSX3,aSXB,aSX7,.F.),CursorArrow()})    //"Aguarde!!! Atualizando ambiente Metrologia na Empresa : "
		cLastEmp := SM0->M0_CODIGO
	EndIf	
	dbSelectArea("SM0")
	dbSkip()
EndDo

Return(NIL)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AjustaSX3 ³ Autor ³Adalberto Mendes Neto  ³      ³02/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Corrige o campo Revisao de Instrumento, retirando a PICT 99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QMT                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³126670³Retirar a PICT 99 e deixar em branco      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustaSX3()

Local aArea 	:= GetArea()
Local cAlias 	:= "SX3"

DBSelectArea(cAlias)
DBSetOrder(2)
If DBSeek("QM2_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF
Endif
	
If DBSeek("QM4_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QM5_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF   
Endif
	           
If DBSeek("QM6_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QM7_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QM8_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QMD_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QME_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QMG_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QMI_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
IF DBSeek("QMJ_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QML_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QMM_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QMR_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QMS_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QMT_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QMU_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QMX_REVINS")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QM2_REVINV")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF             
Endif
	
If DBSeek("QM6_REVINV")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF             
Endif 
	
If DBSeek("QM4_REVINV")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF             
Endif
	
If DBSeek("QM9_REVINV")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
	
If DBSeek("QM5_REVINV")
	If X3_PICTURE <> "@!"
		RecLock(cAlias, .F.)	
		SX3->X3_PICTURE := "@!"
		MsUnlock()		
	EndIF      
Endif
                                                                
If DBSeek("QMU_VARTOT")
	If DBSeek("QMU_ERRMSA")
		If X3_WHEN <> 'M->QMU_TPMSA $ "2|3"' 
			RecLock(cAlias, .F.)	
			SX3->X3_WHEN := 'M->QMU_TPMSA $ "2|3"'
			MsUnlock()		   
		EndIF      
	Endif  
EndIf
	        
DbSetOrder(2)
If !DbSeek("QML_DESCR")
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO 	:= "QML"
	SX3->X3_ORDEM 		:= "21"
	SX3->X3_CAMPO		:= "QML_DESCR"
	SX3->X3_TIPO		:= "C"
	SX3->X3_TAMANHO		:= 30
	SX3->X3_DECIMAL		:= 0
	SX3->X3_TITULO		:= "Desc. Instr."
	SX3->X3_TITSPA		:= "Desc. Instr."
	SX3->X3_TITENG		:= "Inst. Name"
	SX3->X3_DESCRIC		:= "Descr. Instrum."
	SX3->X3_DESCSPA		:= "Descr. Instrum."
	SX3->X3_DESCENG		:= "Instr. Name"
	SX3->X3_USADO		:= "€€€€€€€€€€€€€€€"
	SX3->X3_BROWSE		:= "S"
	SX3->X3_PYME		:= "S"
	SX3->X3_NIVEL		:= 1
	SX3->X3_IDXSRV		:= "N"
	SX3->X3_ORTOGRA		:= "N"
	SX3->X3_IDXFLD		:= "N" 
	SX3->X3_RESERV		:= "†A"
	MsUnlock()
	X31UpdTable ("QML")    
Endif	

If DBSeek("QM2_DESCR")
	If X3_BROWSE <> "S"
	    RecLock(cAlias, .F.)	
	    X3_BROWSE := "S"
    	MsUnlock()		   
	Endif  
EndIf

RestArea(aArea)

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASXB º Autor ³Iolanda Vilanova   º  Data ³ 26/08/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria consulta especifica de CheckList	                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QMTA140                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSXB()
Local aArea := GetArea()
Local aPesq := {}
Local nI    := 0

dbSelectArea("SXB")
dbSetOrder(1)

If !(SXB->(DbSeek("QMO1  ")))

Aadd(aPesq,{"QMO1  ", "1", "01", "DB", "Laboratórios Ext."    ,"Laboratorios Ext"   ,"Ext. Laboratories"    ,"QMO" })
Aadd(aPesq,{"QMO1  ", "2", "01", "02", "Empresa"              ,"Empresa"     		,"Company"              ,""   })
Aadd(aPesq,{"QMO1  ", "3", "01", "01", "Cadastra Novo"        ,"Incluye Nuevo"      ,"Add New"              ,"01" })
Aadd(aPesq,{"QMO1  ", "4", "01", "01", "Código Lab."          ,"Laboratorio"        ,"Lab.Code"             ,"QMO_COD"})
Aadd(aPesq,{"QMO1  ", "4", "01", "02", "Empresa"              ,"Empresa" 			,"Company"              ,"QMO_EMPR"})
Aadd(aPesq,{"QMO1  ", "5", "01", " " , " "   				  ," "   		        ," "                    ,"QMO->QMO_EMPR"})
		
	For nI := 1 To Len(aPesq)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aPesq[nI,1]
		SXB->XB_TIPO 	:= aPesq[nI,2]
		SXB->XB_SEQ    	:= aPesq[nI,3]
		SXB->XB_COLUNA  := aPesq[nI,4]
		SXB->XB_DESCRI	:= aPesq[nI,5]
		SXB->XB_DESCSPA	:= aPesq[nI,6]
		SXB->XB_DESCENG := aPesq[nI,7]
		SXB->XB_CONTEM	:= aPesq[nI,8]
		MsUnlock()
	Next
EndIf

If SXB->(dbSeek("QM3   40103"))
	If "SUPERVAL" $ Upper(SXB->XB_CONTEM) .And. "QM3_ESPEC" $ Upper(SXB->XB_CONTEM)
		RecLock("SXB",.F.)
		SXB->XB_CONTEM	:= 'PADL(ALLTRIM(QM3->QM3_ESPEC),TAMSX3("QM3_ESPEC")[1])'
		MsUnLock()
	Endif
Endif
If SXB->(dbSeek("QM3   40104"))
	If "SUPERVAL" $ Upper(SXB->XB_CONTEM) .And. "QM3_TOLER" $ Upper(SXB->XB_CONTEM)
		RecLock("SXB",.F.)
		SXB->XB_CONTEM	:= 'PADL(ALLTRIM(QM3->QM3_TOLER),TAMSX3("QM3_TOLER")[1])'
		MsUnLock()
	Endif
Endif

If SXB->(dbSeek("QMV   30101"))
	RecLock("SXB",.F.)
	SXB->(dbDelete())
	MsUnLock()
Endif

RestArea(aArea)  

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³QMTAtuIDis³ Autora³ Renata Cavalcante     ³ Data ³ 11/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza cadastro de Instrumentos Disponiveis para         ³±±
±±³          ³ Movimentação entre departamentos e filais                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QMTAtuIDis(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6,ExpC7)	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Instrumento  	 				  	      ³±±
±±³			 ³ ExpC2 = Revisão do Instrumento					  	      ³±±
±±³			 ³ ExpC3 = Codigo do Usuario Responsavel.			  	      ³±±
±±³			 ³ ExpC4 = Filial do Usuario Responsavel			  	      ³±±
±±³			 ³ ExpC5 = Departamento do Usuario Responsavel.		  	      ³±±
±±³			 ³ ExpC6 = Familia                                  	      ³±±
±±³			 ³ ExpC7 = Tipo de ADM da tabela (I/E)                 	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Function QMTAtuIDis(cInst,cRevIns,cResp,cFilRes,cDepRes,cTipo,cTipAdm)

Local aArea := GetArea()

If cTipAdm == "I"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusao do Instrumento no cadastro de Instrumentos Liberados para uso.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QN5")
	dbSetOrder(1)
	If !dbSeek(xFilial("QN5")+cInst+cRevIns+SM0->M0_CODFIL)
		RecLock("QN5", .T. )
		QN5->QN5_FILIAL  := xFilial("QN5")
		QN5->QN5_INSTR   := cInst
		QN5->QN5_REVINS  := cRevIns
		QN5->QN5_FILINS  := SM0->M0_CODFIL
		QN5->QN5_TIPO    := cTipo
	Else
		RecLock("QN5", .F. )
	EndIf
	QN5->QN5_STATUS := "1"
	MsUnlock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusao do Instrumento no cadastro de Movimentacao dos Instrumentos.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QN4")
	dbSetOrder(1)
	If !dbSeek(xFilial("QN4")+cInst+cRevIns+SM0->M0_CODFIL)
		RecLock("QN4", .T. )
		QN4->QN4_FILIAL  := xFilial("QN4")
		QN4->QN4_INSTR   := cInst
		QN4->QN4_REVINS  := cRevIns
		QN4->QN4_TIPO    := cTipo
		QN4->QN4_FILINS  := SM0->M0_CODFIL
	Else
		RecLock("QN4", .F. )
	EndIf
	
	QN4->QN4_DTASAI := dDataBase
	QN4->QN4_HORSAI	:= Time()
	QN4->QN4_RESSAI	:= cResp
	QN4->QN4_FILRSA := cFilRes
	QN4->QN4_DEPRSA	:= cDepRes
	QN4->QN4_DTAENT	:= dDataBase
	QN4->QN4_HORENT	:= Time()
	QN4->QN4_RESENT	:= cResp
	QN4->QN4_FILREN := cFilRes
	QN4->QN4_DEPREN	:= cDepRes
	QN4->QN4_TPMOV	 := "1"
	QN4->QN4_TPDEV	 := "2"
	QN4->QN4_DTADEV	:= CTOD("  /  /  ")
	QN4->QN4_ULTMOV	:= "S"
	QN4->QN4_SEQUEN := StrZero(1,10)
	MsUnlock()
	
Else   
	dbSelectArea("QN5")
	dbSetOrder(1)
	If dbSeek(xFilial("QN5")+cInst+cRevIns+SM0->M0_CODFIL)
		RecLock("QN5",.F.)
		dbDelete()     
		MsUnlock()
	EndIf
EndIF
                        
RestArea(aArea)

Return		

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ TrataPar ³ Autor ³ Cicero Odilio Cruz    ³ Data ³ 31.05.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata parametros do tipo Range salvando o ADVPL do Range   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QMTR010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TrataPar(cPerg, aParRange, oReport, lQuery)
Local nI := 0
   //Faco backup dos parametros
   For nI := 1 to Len(aParRange)
		&("advMV_"+aParRange[nI]+" := MV_PAR"+aParRange[nI])
   Next
		
   MakeAdvplExpr(cPerg)
 
   For nI := 1 to Len(aParRange)
   		uAux     := &("advMV_"+aParRange[nI])
		&("advMV_"+aParRange[nI]+" := MV_PAR"+aParRange[nI])
   		//advMV_01 := MV_PAR01
   		&("MV_PAR"+aParRange[nI]) := uAux
   Next
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Transforma parametros Range em expressao                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lQuery
	   MakeSqlExpr(oReport:uParam) 
   Else 
	   MakeAdvplExpr(oReport:uParam) // Para mantermos a compatibilidade com os  parametros
   EndIf

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ AjustaSX1³ Autor ³ Jesus Silva Jr.       ³ Data ³ 31.08.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  	    												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TODOS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
 
Static Function AjustaSX1()

Local aPerguntas := {}
Local nX         := 0
Local aArea := GetArea()
dbSelectArea("SX1")
dbSetOrder(1) 

//Corrige a ordem dos parametros do relatorio QMTR120
If (SX1->(DbSeek("QMR120    "+"07")))
	If AllTrim(SX1->X1_DEF02) == "Externo"
		RecLock("SX1",.F.)  
	  		SX1->X1_DEF01   := "Todos"
	  		SX1->X1_DEFSPA1 := "Todos"
	  		SX1->X1_DEFENG1 := "All"
	  		SX1->X1_DEF02   := "interno"
	  		SX1->X1_DEFSPA2 := "Interno"
	  		SX1->X1_DEFENG2 := "Internal"
	  		SX1->X1_DEF03   := "Externo"
	  		SX1->X1_DEFSPA3 := "Externo"
	  		SX1->X1_DEFENG3 := "External"
		MsUnlock()         
    EndIf
EndIf   


// Corrige Pergunte do Relatório QMTR310 // Movimentaçao de instrumentos entre filiais
Dbselectarea("SX1")
SX1->(dbSetOrder(1))
Dbgotop()
If SX1->(dbSeek("QMT310    "+"01"))
	IF SX1->X1_F3 <> 'SM0'
	While SX1 -> (!EOF()) .AND. SX1->X1_GRUPO = "QMT310    "
		RecLock("SX1",.F.)
		DbDelete()
		Dbskip()
	EndDo
	MsUnlock()
     Endif
Endif

	Aadd(aPerguntas,{"QMT310    ","01","Filial De          ?","Filial De          ?", "Filial De          ?","mv_ch1","C",2 ,0,"G","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	Aadd(aPerguntas,{"QMT310    ","02","Filial Ate         ?","Filial Ate         ?", "Filial Ate         ?","mv_ch2","C",2 ,0,"G","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	Aadd(aPerguntas,{"QMT310    ","03","Familia De         ?","Familia De         ?", "Familia De         ?","mv_ch3","C",16,0,"G","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","TPI"})
	Aadd(aPerguntas,{"QMT310    ","04","Familia Ate        ?","Familia Ate        ?", "Familia Ate        ?","mv_ch4","C",16,0,"G","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","TPI"})
	Aadd(aPerguntas,{"QMT310    ","05","Impr.Legenda Depto ?","Impr.Legenda Depto ?","Impr.Legenda Depto ?" ,"mv_ch5","N",1,0,"C","mv_par05","Sim","Si", "Yes","Nao","No","No","","","","","", "","","",""})                    
	                    
	For nX := 1 to Len(aPerguntas)
	
		SX1->(dbSetOrder(1))
		If SX1->(!dbSeek(aPerguntas[nX,1]+aPerguntas[nX,2]))
			RecLock("SX1",.T.)
			SX1->X1_GRUPO   := aPerguntas[nX,01]
			SX1->X1_ORDEM   := aPerguntas[nX,02]
			SX1->X1_PERGUNT := aPerguntas[nX,03]
			SX1->X1_PERSPA  := aPerguntas[nX,04]
			SX1->X1_PERENG  := aPerguntas[nX,05]
			SX1->X1_VARIAVL := aPerguntas[nX,06]
			SX1->X1_TIPO    := aPerguntas[nX,07]
			SX1->X1_TAMANHO := aPerguntas[nX,08]
			SX1->X1_DECIMAL := aPerguntas[nX,09]
			SX1->X1_GSC     := aPerguntas[nX,10]
			SX1->X1_VAR01   := aPerguntas[nX,11]
			SX1->X1_DEF01   := aPerguntas[nX,12]
			SX1->X1_DEFSPA1 := aPerguntas[nX,13]
			SX1->X1_DEFENG1 := aPerguntas[nX,14]
			SX1->X1_DEF02   := aPerguntas[nX,15]
			SX1->X1_DEFSPA2 := aPerguntas[nX,16]
			SX1->X1_DEFENG2 := aPerguntas[nX,17]
			SX1->X1_F3	 := aPerguntas[nX,Len(aPerguntas[nx])]
			MsUnlock()       
		EndIf		
	Next nX 

//Corrige Pergunte do Relatório QMTR320 //Movimentação de instrumentos entre Filiais
aPerguntas := {}
nX         := 0

   
Dbselectarea("SX1")
SX1->(dbSetOrder(1))
Dbgotop()
If SX1->(dbSeek("QMT320    "+"01"))
	IF SX1->X1_F3 <> 'SM0'
	While SX1 -> (!EOF()) .AND. SX1->X1_GRUPO = "QMT320    "
		RecLock("SX1",.F.)
		DbDelete()
		Dbskip()
	EndDo
	MsUnlock()
     Endif
Endif


Aadd(aPerguntas,{"QMT320    ","01","Filial Entrada De     ?","Filial De          ?", "Filial De          ?","mv_ch1","C",2 ,0,"G","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aPerguntas,{"QMT320    ","02","Filial Entrada Ate    ?","Filial Ate         ?", "Filial Ate         ?","mv_ch2","C",2 ,0,"G","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aPerguntas,{"QMT320    ","03","Familia De            ?","Familia De         ?", "Familia De         ?","mv_ch3","C",16,0,"G","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","TPI"})
Aadd(aPerguntas,{"QMT320    ","04","Familia Ate           ?","Familia Ate        ?", "Familia Ate        ?","mv_ch4","C",16,0,"G","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","TPI"})
Aadd(aPerguntas,{"QMT320    ","05","Data Entrada De       ?","Data Entrada De    ?", "Data Entrada De    ?","mv_ch5","D",8 ,0,"G","mv_par05","","","","","","","","",""})
Aadd(aPerguntas,{"QMT320    ","06","Data Entrada Ate      ?","Data Entrada Ate   ?", "Data Entrada Ate   ?","mv_ch6","D",8 ,0,"G","mv_par06","","","","","","","","",""})
Aadd(aPerguntas,{"QMT320    ","07","Tipo Movimentacao     ?","Tipo Movimentacao  ?", "Tipo Movimentacao  ?","mv_ch7","N",1 ,0,"C","mv_par07","Emprestimo","Emprestimo","Emprestimo","Calibracao","Calibracao","Calibracao","Todos","Todos","Todos"})
Aadd(aPerguntas,{"QMT320    ","08","Imprime Justificativa ?","Imprime Justificat.?", "Imprime Justificat.?","mv_ch8","N",1 ,0,"C","mv_par08","Sim","Sim","Sim","Nao","Nao","Nao","","",""})
Aadd(aPerguntas,{"QMT320    ","09","Imprime Legenda ?      ","Imprime Legenda ?   ", "Imprime Legenda ?   ","mv_ch9","N",1 ,0,"C","mv_par09","Sim","Sim","Sim","Nao","Nao","Nao","","",""})
                    
For nX := 1 to Len(aPerguntas)

	SX1->(dbSetOrder(1))
	If SX1->(!dbSeek(aPerguntas[nX,1]+aPerguntas[nX,2]))
		RecLock("SX1",.T.)
		SX1->X1_GRUPO   := aPerguntas[nX,01]
		SX1->X1_ORDEM   := aPerguntas[nX,02]
		SX1->X1_PERGUNT := aPerguntas[nX,03]
		SX1->X1_PERSPA  := aPerguntas[nX,04]
		SX1->X1_PERENG  := aPerguntas[nX,05]
		SX1->X1_VARIAVL := aPerguntas[nX,06]
		SX1->X1_TIPO    := aPerguntas[nX,07]
		SX1->X1_TAMANHO := aPerguntas[nX,08]
		SX1->X1_DECIMAL := aPerguntas[nX,09]
		SX1->X1_GSC     := aPerguntas[nX,10]
		SX1->X1_VAR01   := aPerguntas[nX,11]
		SX1->X1_DEF01   := aPerguntas[nX,12]
		SX1->X1_DEFSPA1 := aPerguntas[nX,13]
		SX1->X1_DEFENG1 := aPerguntas[nX,14]
		SX1->X1_DEF02   := aPerguntas[nX,15]
		SX1->X1_DEFSPA2 := aPerguntas[nX,16]
		SX1->X1_DEFENG2 := aPerguntas[nX,17]
		SX1->X1_DEF03   := aPerguntas[nX,18]
		SX1->X1_DEFSPA3 := aPerguntas[nX,19]
		SX1->X1_DEFENG3 := aPerguntas[nX,20]
		SX1->X1_F3	 := aPerguntas[nX,Len(aPerguntas[nX])]
		MsUnlock()       
	EndIf		
Next nX 

If SX1->(DbSeek(PadR("QMR010R",10)+"04")) .And. Empty(SX1->X1_DEF03)
	RecLock("SX1",.F.)
	SX1->X1_VAR03	:= ""
	SX1->X1_DEF03   := "Externo"
	SX1->X1_DEFSPA3 := "Externo"
	SX1->X1_DEFENG3 := "External"
	MsUnlock()
EndIf

If SX1->(!dbSeek(PadR("QMR020",10)+"23"))
     aPerguntas := {}
     Aadd(aPerguntas,{PadR("QMR020",10),"23","Considera Venc. Calibracao ?","¿Considera Venc. calibración ?", "Considers calibration due?","mv_chn","N",1 ,0,"C","mv_par23","Sim","Si","Yes","Nao","No","No","","",""})
     
     For nX := 1 to Len(aPerguntas)
     	SX1->(dbSetOrder(1))
		If SX1->(!dbSeek(aPerguntas[nX,1]+aPerguntas[nX,2]))
			RecLock("SX1",.T.)
			SX1->X1_GRUPO   := aPerguntas[nX,01]
			SX1->X1_ORDEM   := aPerguntas[nX,02]
			SX1->X1_PERGUNT := aPerguntas[nX,03]
			SX1->X1_PERSPA  := aPerguntas[nX,04]
			SX1->X1_PERENG  := aPerguntas[nX,05]
			SX1->X1_VARIAVL := aPerguntas[nX,06]
			SX1->X1_TIPO    := aPerguntas[nX,07]
			SX1->X1_TAMANHO := aPerguntas[nX,08]
			SX1->X1_DECIMAL := aPerguntas[nX,09]
			SX1->X1_GSC     := aPerguntas[nX,10]
			SX1->X1_VAR01   := aPerguntas[nX,11]
			SX1->X1_DEF01   := aPerguntas[nX,12]
			SX1->X1_DEFSPA1 := aPerguntas[nX,13]
			SX1->X1_DEFENG1 := aPerguntas[nX,14]
			SX1->X1_DEF02   := aPerguntas[nX,15]
			SX1->X1_DEFSPA2 := aPerguntas[nX,16]
			SX1->X1_DEFENG2 := aPerguntas[nX,17]
			SX1->X1_DEF03   := aPerguntas[nX,18]
			SX1->X1_DEFSPA3 := aPerguntas[nX,19]
			SX1->X1_DEFENG3 := aPerguntas[nX,20]
			SX1->X1_F3	 	:= aPerguntas[nX,Len(aPerguntas[nX])]
			MsUnlock()       
		EndIf		
	Next nX
	
Endif

RestArea(aArea)
Return	

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ AjustaHelp³ Autor ³ Equipe Quality       ³ Data ³ 06.04.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  	    												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TODOS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjustaHelp()
Local aArea		:= GetArea()

Local aQHelpPor := {	{"Não foi possivel copiar o Documento"," Anexo."},; 
						{"Verifique a configuração do parametro"," MV_QMTPATH","validando a existencia do Path/Diretorio."}} 
Local aQHelpEng := {	{"It was not possible to copy the DocumentAttached"},; 
						{"Check the setup of the parameters MV_QMTPATH","validating the Path/Directory existence."}}
Local aQHelpSpa := {	{"No se pudo copiar el Documento Adjunto"},; 
						{"Verifique la configuracion de los para- metros MV_QMTPATH","validando la existencia del Path/Directorio"}}

PutHelp("PQNAOCOP",aQHelpPor[1],aQHelpEng[1],aQHelpSpa[1],.T.) //Problema
PutHelp("SQNAOCOP",aQHelpPor[2],aQHelpEng[2],aQHelpSpa[2],.T.) //Solucao


RestArea(aArea)

Return
