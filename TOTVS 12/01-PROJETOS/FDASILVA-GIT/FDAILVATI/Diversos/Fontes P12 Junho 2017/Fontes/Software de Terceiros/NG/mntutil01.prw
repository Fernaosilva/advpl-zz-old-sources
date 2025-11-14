#Include "PROTHEUS.CH"
#Include "TOPCONN.CH"
#Include "RWMAKE.CH"
#Include "Fileio.ch"
#Include "tbiconn.ch"
#Include "DBINFO.CH"
#Include "MSGRAPHI.CH"
#Include "MNTUTIL01.CH"

#Define _nVersao 2 //Versão do fonte

Static __lSemServer
Static __LCLEANED

Function MntUtil1F9()
	NGVersao("MNTUTIL01", _nVersao)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³PROCALEND ³ Autor ³ In cio Luiz Kolling   ³ Data ³ 18/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Procura o calendario                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ProCalend(cCodBem, cServico, cSeq)

	Local cCalenda := Space( TamSX3('T9_CALENDA')[1] )
	Local cSequenc := IIf( ValType(cSeq) == "C", cSeq, Str(cSeq, 3) )

	dbSelectArea("ST9")
	dbSetOrder(1)
	If dbSeek(xFilial("ST9") + cCodBem)

		cCalenda := ST9->T9_CALENDA

		dbSelectArea("STF")
		dbSetOrder(1)
		If dbSeek(xFilial("STF") + cCodBem + cServico + cSequenc)
			cCalenda := STF->TF_CALENDA
		Endif
	EndIf

Return cCalenda

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NG_H7    ³ Autor ³ NG INFORMATICA        ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta uma matriz do os dados do calendario                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCod -> Codigo do Calendario                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NG_H7(cCod)
Local aDIA := {}, Hor, Qtd, Pos := 1, INI, FIM, Dia, Tot,x,i
Local aOCI := {}, lSIMULT := .t.

SH7->(DbSetOrder(1))
SH7->(DbSeek(xFilial('SH7')))
If !SH7->(DbSeek(xFilial('SH7') + cCod))
   Return aDIA
EndIf

aDia := {}
Hor  := sh7->h7_aloc
Qtd  := Len(Hor)/7
If SX1->(DbSeek("MTA780"+Space(4)+"01"))
   lSIMULT := (sx1->x1_presel == 1)
Endif
Rep := SubStr(Hor,pos,qtd)
For i := 1 to 7
    Dia := SubStr(Hor,pos,qtd)
    Tot := 0
    Ini := 999
    Fim := 0
    pos+= qtd
    aOCI:= {}
    nOI := 999
    nOF := 0
    If (i < 6) .and. lSIMULT
       Dia := Rep
    Endif
    For x := 1 to Len(Dia)
        If !Empty(SubStr(DIa,x,1))
           Tot += (1440/Len(Dia))
           Fim := ( (1440/Len(Dia)) * x )
           Ini := If(Ini == 999,(Fim - (1440/Len(Dia))),Ini)
           If nOI != 999
              AAdd(aOCI,{nOI, nOF})
              nOI := 999
              nOF := 0
           EndIf
        Else
           nOF := ( (1440/Len(Dia)) * x )
           nOI := If(nOI == 999,(nOF - (1440/Len(Dia))),nOI)
        Endif
    Next
    If nOI != 999
       AAdd(aOCI,{nOI, nOF})
       nOI := 999
       nOF := 0
    EndIf
    Ini := If(Ini == 999,0,Ini)
    AAdd(aDia,{MtoH(INI),MtoH(FIM),MtoH(TOT),aOCI})
Next
Return aDIA

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  NGCHKFLUT   ³ Autor ³ Rafael Diogo Richter  ³ Data ³31/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para validar se esta sendo utilizado o turno flutuante ou³±±
±±³          ³nao, caso sim, o campo STL->TL_USACALE fica desabilitado.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCHKFLUT()

//Trata o calendario flutuante
If Alltrim(superGetMv("MV_NGFLUT",.F.,"N")) == "S"
	Return .F.
EndIf

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGCALEINTD  ³ Autor ³Inacio Luiz Kolling    ³ Data ³30/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula a quantidade de horas no intervalo de datas e horas   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICA                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCALEINTD(dDTIV,hHIVV,dDTFV,hHFVV,cCALEV)
If lCALE
   nQTDF := NGCALENHORA(dDTIV,hHIVV,dDTFV,hHFVV,cCALEV)
ElseIf GETMV("MV_NGUNIDT") = "D"
   nQTDF := NGCALCH100(dDTIV,hHIVV,dDTFV,hHFVV)
Else
   nQTDF := NGCALCH060(dDTIV,hHIVV,dDTFV,hHFVV)
Endif

NGCALECARV(dDTIV,hHIVV,dDTFV,hHFVV,nQTDF)

Return .t.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGCALDTHO ³ Autor ³Inacio Luiz Kolling    ³ Data ³30/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula a data e hora inicio a partir de uma data e hora fim³±±
±±³          ³e quantidade ou vise-versa. Dependendo utiliza calend rio   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICA                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCALDTHO()
Local lCHKQTD := .T.
Local lIntEsto := GetNewPar("MV_NGMNTES","N") == "S"
Local nTIPO	 := aScan(aHeader,{|x| Trim(Upper(x[2])) == "TL_TIPOREG"})
Local lMNTA401 := IsInCallStack( "MNTA401" )

If IsInCallStack( "NG400FIM" ) //Se executado pela rotina de Retorno.
	If aCols[n,nTIPO] == "P" //Se o Tipo de Registro for igual a 'Produto'.
		Return .T.
	EndIf
Else
	If type("M->TL_TIPOREG") = "C"
		If M->TL_TIPOREG = "P"
			Return .T.
		EndIf
	EndIf
EndIf


lGETACH  := .T.
If type("aHeader") = "A"
	If nTIPO > 0
		If aCols[n,nTIPO] = "P"
			Return .t.
		EndIf
		lGETACH := .F.
	ElseIf lMNTA401
		lGETACH := .F.
	EndIf
EndIf

cREADVAR := Readvar()

If type("lPREVIS") = "L"
	If lPREVIS
		lCHKQTD := .F.
	EndIf
EndIf
If lCHKQTD
	If !lGETACH
		nTIPR := aScan(aHeader,{|x| Trim(Upper(x[2])) == "TL_TIPOREG"})
		nUSAC := aScan(aHeader,{|x| Trim(Upper(x[2])) == "TL_USACALE"})
		nDTIN := aScan(aHeader,{|x| Trim(Upper(x[2])) == "TL_DTINICI"})
		nHOIN := aScan(aHeader,{|x| Trim(Upper(x[2])) == "TL_HOINICI"})
		nDTFI := aScan(aHeader,{|x| Trim(Upper(x[2])) == "TL_DTFIM"})
		nHOFI := aScan(aHeader,{|x| Trim(Upper(x[2])) == "TL_HOFIM"})
		nQUTD := aScan(aHeader,{|x| Trim(Upper(x[2])) == "TL_QUANTID"})
		nCODI := aScan(aHeader,{|x| Trim(Upper(x[2])) == "TL_CODIGO"})
		nUNDA := aScan(aHeader,{|x| Trim(Upper(x[2])) == "TL_UNIDADE"})
		If nUSAC > 0 .And. nDTIN > 0 .And. nHOIN > 0 .And. nDTFI > 0 .And.;
			nHOFI > 0 .And. nQUTD > 0 .And. (nCODI > 0 .Or. lMNTA401 ).And. nUNDA > 0
			If lMNTA401
				cTIPR := SubStr(cTipoIns,1,1)
			Else
				cTIPR := aCols[n,nTIPR]
			EndIf
         	cTIPO := aCols[n,nUSAC]
         	dDTI  := aCols[n,nDTIN]
         	hHI   := aCols[n,nHOIN]
         	dDTF  := aCols[n,nDTFI]
         	hHF   := aCols[n,nHOFI]
         	nQTD  := aCols[n,nQUTD]
         	If cREADVAR = "M->TL_HOINICI" .And. cTIPR <> "P" .And.;
            	!Empty(dDTI) .And. !Empty(dDTF) .And. !Empty(hHF)
          		If dDTI = dDTF .And. M->TL_HOINICI > hHF
            		If lMNTA401 .And. (!Empty(aCols[n][nHORAF]) .And. Alltrim(aCols[n][nHORAF]) <> ":") 
            			MsgInfo(STR0001,STR0002)
              			Return .f.
              		Else
              			MsgInfo(STR0001,STR0002)
              			Return .f.
              		EndIf
				EndIf
			ElseIf cREADVAR = "M->TL_HOFIM" .And. cTIPR <> "P" .And.;
            	!Empty(dDTI) .And. !Empty(dDTF) .And. !Empty(hHI)
            	If dDTI = dDTF .And. M->TL_HOFIM < hHI
					MsgInfo(STR0003,STR0002)
					Return .f.
				EndIf
			ElseIf cREADVAR = "M->TL_DTINICI" .And. cTIPR <> "P" .And.;
            	!Empty(dDTF)
				If M->TL_DTINICI > dDTF
					MsgInfo(STR0004,STR0002)
					Return .f.
				EndIf
			ElseIf cREADVAR = "M->TL_DTFIM" .And. cTIPR <> "P" .And.;
            	!Empty(dDTI)
            	If M->TL_DTFIM < dDTI
					MsgInfo(STR0005,STR0002)
					Return .f.
				EndIf
			EndIf
		Else
			MsgInfo(STR0006+chr(13)+STR0007,STR0002)
			Return .f.
		EndIf

		If lMNTA401
			cCODF := M->TL_CODIGO
		Else
			cCODF := If(cREADVAR = "M->TL_CODIGO",M->TL_CODIGO,aCols[n,nCODI])
		EndIf

		If cREADVAR = "M->TL_USACALE"
			cTIPO := M->TL_USACALE
		ElseIf cREADVAR = "M->TL_DTINICI"
			dDTI  := M->TL_DTINICI
		ElseIf cREADVAR = "M->TL_HOINICI"
			hHI   := M->TL_HOINICI
		ElseIf cREADVAR = "M->TL_DTFIM"
			dDTF  := M->TL_DTFIM
		ElseIf cREADVAR = "M->TL_HOFIM"
			hHF   := M->TL_HOFIM
		ElseIf cREADVAR = "M->TL_QUANTID"
			nQTD  := M->TL_QUANTID
		EndIf
	Else
		cTIPO := M->TL_USACALE
		dDTI  := M->TL_DTINICI
		hHI   := M->TL_HOINICI
		dDTF  := M->TL_DTFIM
		hHF   := M->TL_HOFIM
		nQTD  := M->TL_QUANTID
		cCODF := M->TL_CODIGO
		cTIPR := M->TL_TIPOREG

		If cREADVAR = "M->TL_HOINICI" .And. cTIPR <> "P" .And.;
			!Empty(dDTI) .And. !Empty(dDTF) .And. !Empty(hHF)
			If dDTI = dDTF .And. M->TL_HOINICI > hHF
				MsgInfo(STR0001,STR0002)
				Return .f.
			EndIf
		ElseIf cREADVAR = "M->TL_HOFIM" .And. cTIPR <> "P" .And.;
        	!Empty(dDTI) .And. !Empty(dDTF) .And. !Empty(hHI)
			If dDTI = dDTF .And. M->TL_HOFIM < hHI
				MsgInfo(STR0003,STR0002)
				Return .f.
			EndIf
		ElseIf cREADVAR = "M->TL_DTINICI" .And. cTIPR <> "P" .And.;
        	!Empty(dDTF)
            If M->TL_DTINICI > dDTF
				MsgInfo(STR0004,STR0002)
				Return .f.
			EndIf
		ElseIf cREADVAR = "M->TL_DTFIM" .And. cTIPR <> "P" .And.;
        	!Empty(dDTI)
            If M->TL_DTFIM < dDTI
				MsgInfo(STR0005,STR0002)
				Return .f.
			EndIf
		EndIf
	EndIf

	hHIV  := If(Alltrim(hHI) = ":",Space(5),hHI)
	hHFV  := If(Alltrim(hHF) = ":",Space(5),hHF)
	nQTDF := 0.00
	lCALE := .F.
	cCALE := ST1->T1_TURNO

	If cTIPO == "S" //Se o funcionário utiliza calendário.
		lCALE := .T.
		If FunName() $ "MNTA990" //Em execução rotina: 'Programação de O.S.'.
			If GetNewPar( "MV_NGFLUT","N" ) == "S" //Se o parâmetro de Turno Flutuante estiver habilitado.
				cCALE := MNTCALFLU( aCols[n,nCODI],aCols[n,nDTIN],aCols[n,nDTIN] ) //Realiza o cálculo conforme turno flutuante.
				If Empty( cCALE ) // Se o funcionário da manutenção não estiver relacionado à uma equipe.
					cCALE := ST1->T1_TURNO //Turno do funcionário da manutenção.
				EndIf
			Else
				cCALE := ST1->T1_TURNO //Turno do funcionário da manutenção.
			EndIf
		Else
			If GetNewPar( "MV_NGFLUT","N" ) == "S" .And. !Empty( M->TL_DTFIM ) //Se utiliza Turno Flut. e a Hora Fim estiver preenchida.
				cCALE := MNTCALFLU( M->TL_CODIGO,M->TL_DTFIM,M->TL_DTFIM ) //Realiza o cálculo conforme turno flutuante.
				If Empty( cCALE ) //Se o fucnionário da manutenção não estiver relaciodado è uma equipe.
					cCALE := ST1->T1_TURNO //Turno do funcionário da manutenção.
				EndIf
			Else
				cCALE := ST1->T1_TURNO //Turno do funcionário da manutenção.
			EndIf
		EndIf
	Else
		cCALE := ST1->T1_TURNO //Turno do funcionário da manutenção.
	EndIf

	// TROCOU O TIPO
	If cREADVAR = "M->TL_USACALE"
		If !Empty(dDTI) .And. !Empty(hHIV) .And. (Empty(dDTF) .Or. Empty(hHFV)) .And. !Empty(nQTD)
			If !NGCALEDTFIM(dDTI,hHIV,nQTD,cCALE)
				Return .F.
			EndIf
		ElseIf !Empty(dDTI) .And. !Empty(hHIV) .And. !Empty(dDTF) .And. !Empty(hHFV)
			NGCALEINTD(dDTI,hHIV,dDTF,hHFV,cCALE)
		ElseIf (!Empty(dDTI) .Or. !Empty(hHIV)) .And. !Empty(dDTF) .And. !Empty(hHFV) .And. !Empty(nQTD)
			NGCALEDTINI(dDTF,hHFV,nQTD,cCALE)
		EndIf

	// DATA E HORA INICIO
	ElseIf cREADVAR = "M->TL_DTINICI" .Or. cREADVAR = "M->TL_HOINICI"
		If !Empty( dDTI ) .And. !Empty( hHIV ) .And. !Empty( dDTF ) .And. !Empty( hHFV )
			If !COMPDATA( dDTI , hHIV, dDTF, hHFV )
				Return .F.
			EndIf
		EndIf
		If cREADVAR = "M->TL_DTINICI"
			// LENDO A DATA INICIO
			If !Empty(dDTI)
				If !Empty(hHIV)
					If !Empty(dDTF) .And. !Empty(hHFV)
						NGCALEINTD(dDTI,hHIV,dDTF,hHFV,cCALE)
					ElseIf !Empty(nQTD)
						If !NGCALEDTFIM(dDTI,hHIV,nQTD,cCALE)
							Return .F.
					EndIf
				EndIf
			Else
				If !Empty(dDTF) .And. !Empty(hHFV) .And. !Empty(nQTD)
					NGCALEDTINI(dDTF,hHFV,nQTD,cCALE)
				EndIf
			EndIf
		Else
			If !Empty(dDTF) .And. !Empty(hHFV) .And. !Empty(nQTD)
				NGCALEDTINI(dDTF,hHFV,nQTD,cCALE)
			EndIf
		EndIf

	Else
    	// LENDO A HORA INICIO
		If !Empty(hHIV)
			If !Empty(dDTI)
				If !Empty(dDTF) .And. !Empty(hHFV)
					NGCALEINTD(dDTI,hHIV,dDTF,hHFV,cCALE)
				ElseIf !Empty(nQTD)
					If !NGCALEDTFIM(dDTI,hHIV,nQTD,cCALE)
						Return .F.
					EndIf
				EndIf
			ElseIf !Empty(dDTF) .And. !Empty(hHFV) .And. !Empty(nQTD)
				NGCALEDTINI(dDTF,hHFV,nQTD,cCALE)
			Endif
		Else
			If !Empty(dDTF) .And. !Empty(hHFV) .And. !Empty(nQTD)
				NGCALEDTINI(dDTF,hHFV,nQTD,cCALE)
			Endif
		Endif

	EndIf

	// DATA E HORA FIM
	ElseIf cREADVAR = "M->TL_DTFIM" .Or. cREADVAR = "M->TL_HOFIM"
		If !Empty( dDTI ) .And. !Empty( hHIV ) .And. !Empty( dDTF ) .And. !Empty( hHFV )
			If !COMPDATA( dDTI , hHIV, dDTF, hHFV )
				Return .F.
			EndIf
		EndIf
		// LENDO A DATA FIM
		If cREADVAR = "M->TL_HOFIM"
			If !Empty(dDTF)
				If !Empty(hHFV)
					If dDTF == dDataBase .And. hHFV > substr(Time(),1,5)
						MsgStop(STR0008)
						Return .F.
					EndIf
				If !Empty(dDTI) .And. !Empty(hHIV)
					NGCALEINTD(dDTI,hHIV,dDTF,hHFV,cCALE)
				ElseIf !Empty(nQTD)
					NGCALEDTINI(dDTF,hHFV,nQTD,cCALE)
				EndIf
			Else
				If !Empty(dDTI) .And. !Empty(hHIV) .And. !Empty(nQTD)
					If !NGCALEDTFIM(dDTI,hHIV,nQTD,cCALE)
						Return .F.
					EndIf
				EndIf
			EndIf
		Else
        	If !Empty(dDTI) .And. !Empty(hHIV) .And. !Empty(nQTD)
            	If !NGCALEDTFIM(dDTI,hHIV,nQTD,cCALE)
                	Return .F.
				EndIf
			EndIf
		EndIf

	Else
    	// LENDO A HORA FIM
		If !Empty(hHFV)
        	If !Empty(dDTF)
				If dDTF == dDataBase .And. hHFV > substr(Time(),1,5)
             		MsgStop(STR0008)
					Return .F.
				EndIf
				If !Empty(dDTI) .And. !Empty(hHIV)
					NGCALEINTD(dDTI,hHIV,dDTF,hHFV,cCALE)
				ElseIf !Empty(nQTD)
                	NGCALEDTINI(dDTF,hHFV,nQTD,cCALE)
					//  NGCALEDTFIM(dDTI,hHIV,nQTD,cCALE)
				EndIf
			ElseIf !Empty(dDTI) .And. !Empty(hHIV) .And. !Empty(nQTD)
				NGCALEDTINI(dDTF,hHFV,nQTD,cCALE)
			EndIf
		Else
			If !Empty(dDTI) .And. !Empty(hHIV) .And. !Empty(nQTD)
				If !NGCALEDTFIM(dDTI,hHIV,nQTD,cCALE)
					Return .F.
				EndIf
			EndIf
		EndIf
	EndIf

	ElseIf cREADVAR = "M->TL_QUANTID" .Or. IsInCallStack("MNTA435")
    	// OK
		If !Empty(nQTD)
			If !Empty(dDTI) .And. !Empty(hHIV)
				If !NGCALEDTFIM(dDTI,hHIV,nQTD,cCALE)
					Return .F.
				EndIf
			Else
				If (Empty(dDTI) .Or. Empty(hHIV)) .And. (!Empty(dDTF) .And. !Empty(hHFV))
					NGCALEDTINI(dDTF,hHFV,nQTD,cCALE)
				EndIf
			EndIf
		Else
			If !Empty(dDTI) .And. !Empty(hHIV) .And. !Empty(dDTF) .And. !Empty(hHFV)
				NGCALEINTD(dDTI,hHIV,dDTF,hHFV,cCALE)
			EndIf
		EndIf
	EndIf
	//Atualiza a variavel de quantidade
	If lGETACH
   		nQTD  := M->TL_QUANTID
	EndIf
   
	If lMNTA401
		If dDataBase <= aCols[n][nDATAF] .And. !Empty(aCols[n][nHORAF]) .And. !Empty(aCols[n][nHORAI]) .And. HTOM(aCols[n][nHORAF]) > HTOM(Substr(Time(),1,5))
			MsgStop(STR0186) //"A quantidade informada excede o cálculo da hora fim, não podendo ser maior que a hora atual."
			aCols[n][nHORAF] := M->TL_HOFIM
			aCols[n][nDATAF] := M->TL_DTFIM
			Return .F.
		ElseIf aCols[n][nDATGD] < aCols[n][nDATAF] .And. !Empty(M->TL_HOFIM) .And. !Empty(aCols[n][nHORAI]) .And. aCols[n][nDATAF] > dDataBase  
			MsgStop(STR0187) //"A quantidade informada excede o cálculo da data fim, não podendo ser maior que a data atual."
			aCols[n][nHORAF] := M->TL_HOFIM
			aCols[n][nDATAF] := M->TL_DTFIM
			Return .F.
		EndIf
	EndIf

	If lGETACH
		//Verificar se o insumo é do tipo terceiro e se não utilizar integração nao faz o calculo do custo
		If lIntEsto
			//Atribui custo para o insumo
			M->TL_CUSTO := Round( NGCALCUSTI( cCODF , cTIPR , nQTD , , , , , 0 , "1" ) , 2 )//Atribui o custo ja tratado, passando sempre ele como 'realizado'
		EndIf
	Else
		//Atribui custo para o insumo
		M->TL_CUSTO := Round( NGCALCUSTI( cCODF , cTIPR , nQTD , , , , , 0 , "1" ) , 2 )//Atribui o custo ja tratado, passando sempre ele como 'realizado'
	EndIf
EndIf
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} NGCALEDTFIM
Calcula a quantidade de horas no intervalo de datas e horas

@author	 Inacio Luiz Kolling
@since	 30/09/2005
@version MP11
@return .T.
/*/
//---------------------------------------------------------------------
Function NGCALEDTFIM( dDTIV,hHIVV,nQTDV,cCALEV )

	vVETDTRET := If( !lCALE,NGDTHORFIM(dDTIV,hHIVV,nQTDV),NGDTHORFCALE(dDTIV,hHIVV,nQTDV,cCALEV) )

	If IsInCallStack( "MNTA231" ) .Or. IsInCallStack( "MNTA232" )
		If vVETDTRET[1] = dDatabase
			If vVETDTRET[2] > SubStr(Time(),1,5)
				MsgStop(STR0009)
				Return .F.
			EndIf
		ElseIf vVETDTRET[1] > dDatabase
			MsgStop(STR0010)
			Return .F.
		EndIf
	EndIf

	NGCALECARV( dDTIV,hHIVV,vVETDTRET[1],vVETDTRET[2],nQTDV )

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGCALEDTINI ³ Autor ³Inacio Luiz Kolling    ³ Data ³30/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula a quantidade de horas no intervalo de datas e horas   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICA                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCALEDTINI(dDTFV,hHFVV,nQTDV,cCALEV)
vVETDTRET := If(!lCALE,NGDTHORINI(dDTF,hHFV,nQTD),;
                       NGDTHORICALE(dDTF,hHFV,nQTD,cCALEV))
NGCALECARV(vVETDTRET[1],vVETDTRET[2],dDTFV,hHFVV,nQTDV)
Return .t.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGCALECARV  ³ Autor ³Inacio Luiz Kolling    ³ Data ³30/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula a quantidae de horas no intervalo de datas e horas    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICA                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCALECARV(vDTIF,vHIF,dDTFF,hHFF,nQTDF)
Local nDTI1,nHOI1,nDTF2,nHOF2,nQUT1,nUND1,lTemA := .f.

Store 0 To nDTI1,nHOI1,nDTF2,nHOF2,nQUT1,nUND1
If type("aHeader") = "A"
   nDTI1 := GDFIELDPOS("TL_DTINICI",aHEADER)
   nHOI1 := GDFIELDPOS("TL_HOINICI",aHEADER)
   nDTF2 := GDFIELDPOS("TL_DTFIM"  ,aHEADER)
   nHOF2 := GDFIELDPOS("TL_HOFIM"  ,aHEADER)
   nQUT1 := GDFIELDPOS("TL_QUANTID",aHEADER)
   nUND1 := GDFIELDPOS("TL_UNIDADE",aHEADER)
   lTemA := .t.
Endif

If !lGETACH
   aCols[n,nDTIN] := vDTIF
   aCols[n,nHOIN] := vHIF
   aCols[n,nDTFI] := dDTFF
   aCols[n,nHOFI] := hHFF
   aCols[n,nQUTD] := nQTDF
   aCols[n,nUNDA] := "H"
Else
	If FunName() == "MNTA992"
	   M->TTL_DTINI  := vDTIF
	   M->TTL_HRINI  := vHIF
	   M->TTL_DTFIM  := dDTFF
	   M->TTL_HRFIM  := hHFF
	   M->TTL_QUANTI := nQTDF
	Else
	   M->TL_DTINICI := vDTIF
	   M->TL_HOINICI := vHIF
	   M->TL_DTFIM   := dDTFF
	   M->TL_HOFIM   := hHFF
	   M->TL_QUANTID := nQTDF
	   M->TL_UNIDADE := "H"
	   If lTemA
	      If nDTI1 > 0
	         aCols[n,nHOI1] := vHIF
	      Endif
	      If nDTF2 > 0
	         aCols[n,nDTF2] := dDTFF
	      Endif

	      If nHOF2 > 0
	         aCols[n,nHOF2] := hHFF
	      Endif

	      If nQUT1 > 0
	         aCols[n,nQUT1] := nQTDF
	      Endif

	      If nUND1 > 0
	         aCols[n,nUND1] := "H"
	      Endif
	   Endif
Endif
Endif
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COMPDATA ³ Autor ³ NG INFORMATICA        ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia de data e hora                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Parametros -> cHora -> Horas em 99:99                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION COMPDATA(dINI,hINI,dFIM,hFIM)
LOCAL lRET := .T.
hINI := HtoM(hINI)
hFIM := HtoM(hFIM)
IF (dINI > dFIM)
   lRET := .F.
ENDIF
IF (dINI == dFIM)
   lRET := (hINI <= hFIM)
ENDIF
IF !lRET
  If 	IsInCallStack("MNTA150") .Or. IsInCallStack("MNTA160")			
		ShowHelpDlg( "NGATENCAO", { STR0192 }, 5,;	//"A hora final do bloqueio não pode ser inferior ou igual à hora inicial."
								{ STR0193 }, 5)	//"Alterar o campo Hora Final."
	Else 	
		HELP(" ",1,"HORAINVALI")
	EndIf
ENDIF
RETURN lRET

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TIMEWORK ³ Autor ³ NG INFORMATICA        ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula do tempo entre duas data,hora e calendario         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dINI       -> Data Inicio                                  ³±±
±±³          ³ hINI       -> Hora Inicio                                  ³±±
±±³          ³ dFIM       -> Data Fim                                     ³±±
±±³          ³ hFIM       -> Hora Fim                                     ³±±
±±³          ³ cCOD       -> Codigo do Calendario                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION TIMEWORK(dINI,hINI,dFIM,hFIM,cCOD)
Local aDIA := {},Pos := 1,xx,ii,nHORA := 0.00,dAtu

aDIA := NG_H7(cCOD)
If Len(aDIA) == 0
   Help(" ",1,"CALENDINEX")
   Return -1.00
Endif
dAtu := dINI
nINI := HtoM(hINI)
For ii := 1 to ((dFIM - dINI)+1)
    Pos := If(DOW(dATU)==1,7,DOW(dATU)-1)
    If ii > 1
        nINI := HtoM(aDIA[Pos][1])
    Endif
    If dFIM == dAtu
       nFim  := HtoM(hFIM)
       nHORA += (nFIM - nINI)
    Else
       nHORA += HtoM(aDIA[Pos][2]) - nINI
       nFim  := HtoM(aDIA[Pos][2])
    Endif
    For xx := 1 to Len(aDIA[Pos][4])
        If (nINI < aDIA[Pos][4][xx][1]) .and. (nFIM > aDIA[Pos][4][xx][2])
           nHORA -= (aDIA[pos][4][xx][2] - aDIA[pos][4][xx][1])
        Endif
    Next xx
    dAtu++
Next ii
Return nHORA/60

//---------------------------------------------------------------------
/*{Protheus.doc} NgTraNtoH
Função que ajusta o parâmetro recebido "nHora" para o formato correto de hora.
Exemplo: 0.10 -> 00:10

@return cHoral

@param nHora - Valor que será convertido para o formato de hora.

@author Elynton Fellipe Bazzo
@since 02/08/2013
@version 1.0
//---------------------------------------------------------------------
*/
Function NgTraNtoH(nHora)

    //Varáveis utilizadas na função
	Local cHoral := cValToChar(nHora)
	Local cHR 	 := ""
	Local cMin	 := ""
	Local nPos

	If nHora == 0 // Se o valor que vier como parâmetro estiver vazio ou igual a zero.
		cHoral :=  '00:00'
		Return cHoral //Retorna o formato em ZERO de horas: '00:00'
	EndIf

	nPos := At('.',cHoral) //Retorna a posição da string passada como parâmetro até o ponto ('.').

	If nPos == 0 // Se o valor de horas não vier em formato de horas, Ex: '01:00'
		xHora := Val( cHoral )
		cHoral := MToH( xHora * 60 ) // Chama a função que converte minutos em horas.
	EndIf

	If nPos > 0  // Busca a parte da frente referente a Horas.
		If Len(SubStr(cHoral,1,nPos-1)) < 2 // Tratamento parte da frente de horas quando menor que 1 para add numero de zero.
			cHR := '0'+ SubStr(cHoral,1,nPos-1)
		Else
			cHR := SubStr(cHoral,1,nPos-1)
		EndIf
	EndIf

	If nPos > 0 // Busca a parte de tras referente a Minutos, (após o ponto).
		If Len(SubStr(cHoral,nPos+1,Len(cHoral))) < 2  // Tratamento parte de tras de horas quando menor que 1 para add numero de zero.
			cMin := SubStr(SubStr(cHoral,1,nPos-1) +'.'+ SubStr(cHoral,nPos+1,Len(cHoral)) + '0',nPos+1,Len(cHoral))
		Else
			cMin := SubStr(cHoral,nPos+1,Len(cHoral))
		EndIf
	EndIf

	If nPos <> 0
	cHoral := cHR + ':' + cMin // Retorna o formato em hora
	EndIf

Return cHoral
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGCALCH060³ Autor ³In cio Luiz Kolling    ³ Data ³10/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula a quantidade de horas entre datas e horas em 60     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dDTAINI  - Data inicial                    - Obrigat¢rio   ³±±
±±³          ³ hHORINI  - Hora inicial                    - Obrigat¢rio   ³±±
±±³          ³ dDTAFIM  - Data final                      - Obrigat¢rio   ³±±
±±³          ³ hHORFIM  - Hora final                      - Obrigat¢rio   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³nHORETO   - Quantidade de horas em valor numerico           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCALCH060(dDTAINI,hHORINI,dDTAFIM,hHORFIM)
Local nQTDH060 := 0

If dDTAINI = dDTAFIM
   nQTDH060 := Htom(hHORFIM)-Htom(hHORINI)
Else
   nQDIAS := (dDTAFIM - dDTAINI)+1
   nLDIAS := 1
   dLDATA := dDTAINI
   While nLDIAS <= nQDIAS
      If dLDATA = dDTAINI
         nQTDH060 := Htom('24:00')-Htom(hHORINI)
      Elseif dLDATA = dDTAFIM
         nQTDH060 := nQTDH060+Htom(hHORFIM)
      Else
         nQTDH060 := nQTDH060+Htom('24:00')
      Endif
      dLDATA += 1
      nLDIAS += 1
   End
Endif

cHORA060 := Alltrim(Mtoh(nQTDH060))
nPOS060  := AT(":",cHORA060)

If nPOS060 > 0
   nHORA060 := Substr(cHORA060,1,(nPOS060-1))
   nMIN060  := Substr(cHORA060,(nPOS060+1))
   nQTDH060 := Val(nHORA060+"."+nMIN060)
Endif
Return nQTDH060

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGDTHORFIM³ Autor ³Inacio Luiz Kolling    ³ Data ³04/08/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula a data e hora fim a partir de uma data e hora       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICA                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGDTHORFIM(dVDATI,cVHORI,nQTDHO,cUniDt)
Local cIni  := HTOM(cVHORI)
Local cDat  := dVDATI
Local nHint := Int(nQTDHO)
Local nRest := (nQTDHO - nHint) * 100
Local nSoma := 0
Local cFim

// Caso a parametro cUniDt (funcao) esteja definido, prioriza o mesmo perante o parametro MV_NGUNIDT (SX6)
Default cUniDt := SuperGetMV("MV_NGUNIDT", .F., "")

cFim := cIni + If( cUniDt == "D", (nQTDHO * 60), ( (nHint * 60) + nRest) )

// Verifica a quantidade de dias a serem somados, conforme a quantidade de horas repassada
While cFim >= 1440
   nSoma++
   cFim -= 1440
End

// Define retorno (Data Final e Hora final)
dDATF  := cDat + nSoma
cHORAF := MTOH(cFim)

Return {dDATF,cHORAF}

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGDTHORINI³ Autor ³Inacio Luiz Kolling    ³ Data ³30/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula a data e hora inicio a partir de uma data e hora fim³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICA                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGDTHORINI(dVDATF,cVHORF,nQTDHO)
Local cINI  := HTOM(cVHORF),cDAT := dVDATF
Local nSOMA := 0
Local cFIM  := nQTDHO * 60
While cFIM > 1440
   nSOMA++
   cFIM -= 1440
End
If nSOMA = 0
   nTTH := nQTDHO * 60
   nDIF := cINI - nTTH
   If nDIF < 0
      dDATF  := cDAT-1
      cHORAF := MTOH(1440 - (nTTH - cINI))
   Else
      dDATF  := cDAT
      cHORAF := MTOH(cINI-nTTH)
   Endif
Else
   dDATF := cDAT-nSOMA
   nDIF  := cFIM - 1440
   If nDIF < 0 .or. nDIF = 0
      dDATF  := dDATF - 1
      cHORAF := If(nDIF = 0,MTOH(cINI),MTOH(1440 - cFIM))
   Else
      nDIF   := 1440 - cFIM
      cHORAF := MTOH(nDIF)
   Endif
Endif
Return {dDATF,cHORAF}

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGDTHORFCALE³ Autor ³Inacio Luiz Kolling    ³ Data ³30/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula a data e hora fim usando calenedario                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICA                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGDTHORFCALE(dVDTI,hVHI,nVQTD,cVCALE)
Local nDIAS  := Dow(dVDTI)
Local nSOMH  := 0.00
Local nSOMAH := Round((NGCONVERHORA(nVQTD,"S","D") * 60),0)
Local hHFC   := "  :  "
Local lPRIMX ,lSAIR
Local nSODIA,iX,iY,nFcal := 0
Local lCALE := .F.

Store 0 To nSODIA,iX,iY
Store .f. To lPRIMX,lSAIR

If type('aMATCA') == "A"
Else
   aMATCA := NGCALENDAH(cVCALE)
   lCALE  := .T.
Endif

While !lSAIR
   For iX := nDIAS To 7
      For iY := 1 To Len(aMATCA[iX,2])
         If !lPRIMX
            If (hVHI >= aMATCA[iX,2,iY,1] .And. hVHI < aMATCA[iX,2,iY,2])
               lPRIMX := .t.
               nHOARF := Htom(aMATCA[iX,2,iY,2])
               nHOARI := Htom(hVHI)
               nSOMH  := nHOARF - nHOARI
               If nSOMH >= nSOMAH
                  If nSOMH > nSOMAH
                     hHFC := Mtoh(nHOARF - (nSOMH - nSOMAH))
                  Else
                     hHFC := Mtoh(nHOARF)
                  Endif
                  lSAIR := .t.
                  Exit
               Endif
            ElseIf ( hVHI >= aMATCA[iX,2,iY,1] .And. hVHI == aMATCA[iX,2,iY,2] )
            	lPRIMX := .T.
            Endif
         Else
            nHOARI := Htom(aMATCA[iX,2,iY,1])
            nHOARF := Htom(aMATCA[iX,2,iY,2])
            nSOMIN := nHOARF - nHOARI
            nSOMH  += nSOMIN
            If nSOMH >= nSOMAH
               If nSOMH > nSOMAH
                  hHFC := Mtoh(nHOARF-(nSOMH - nSOMAH))
               Else
                  hHFC := Mtoh(nHOARF)
               Endif
               lSAIR := .t.
               Exit
            Endif
         Endif
      Next iY
      If lSAIR
         Exit
      Else
         nSODIA := nSODIA + 1
      Endif
   Next iX

   If lSAIR
      Exit
   Else
      nDIAS := 1
   Endif

   nFcal ++
   If nFcal > 2 .And. !lPRIMX
      Exit
   Endif
End
If hHFC == "24:00"
	hHFC := "00:00"
	nSODIA := nSODIA + 1
Endif
Return {dVDTI+nSODIA,hHFC}

//---------------------------------------------------------------------
/*/{Protheus.doc} NGDtHrCale
Verifica se a Data e Hora iniciais são válidas de acordo com um
determinado calendário.
Caso sejam inválidas a data e a horas iniciais passadas como parâmetro
da função, será retornada a próxima data/hora possível de acordo com
o calendário.

@author Wagner Sobral de Lacerda
@since 17/10/2012

@param dDtIni
	Data Inicial * Obrigatório
@param cHrIni
	Hora Inicial * Obrigatório
@param cCalend
	Código do Calendário * Obrigatório

@return aDtHrCale
/*/
//---------------------------------------------------------------------
Function NGDtHrCale(dDtIni, cHrIni, cCalend)

	// Variável do Retorno
	Local aDtHrCale := {dDtIni, cHrIni}

	// Variáveis do Calendário
	Local aCalend := {}
	Local lCalendOK := .F.

	Local dDtCalend := dDtIni
	Local cHrCalend := ""

	Local nDiaSemana := 0

	Local aTurno := {}
	Local nTurno := 0

	Local lFirst := .T.

	//----------
	// Executa
	//----------
	//-- Busca o Calendário
	aCalend := NGCALENDAH(cCalend)
	If Len(aCalend) > 0
		While !lCalendOK
			// Recebe o Dia da Semana (Day Of Week)
			nDiaSemana := DOW(dDtCalend)

			// Verifica se o Calendário é válido
			If HTON(aCalend[nDiaSemana][1]) > 0 .And. Len(aCalend[nDiaSemana][2]) > 0
				// Procura Data e Hora válidas no Turno
				aTurno := aClone( aCalend[nDiaSemana][2] )
				For nTurno := 1 To Len(aTurno)
					// Se for o primeiro registro, verifica se a hora passada como parâmetro é válida no turno
					If lFirst
						// Se a Hora Inicial for menor que a Hora Final do Turno, então o registro é válido
						If cHrIni < aTurno[nTurno][2]
							cHrCalend := cHrIni
							lCalendOK := .T.
						EndIf
					Else // Recebe o próximo turno válido
						// Se for um dia posterior, o turno é válido
						If dDtCalend > dDtIni
							cHrCalend := aTurno[nTurno][1]
							lCalendOK := .T.
						Else // Senão, o turno só será válido se a Hora Inicial for menor que a Final do turno
							If cHrIni < aTurno[nTurno][2]
								cHrCalend := aTurno[nTurno][1]
								lCalendOK := .T.
							EndIf
						EndIf
					EndIf

					// Se já encontrou a Hora válida, encerra a busca
					If lCalendOK
						Exit
					EndIf

					// Se for o primeiro, indica que não é mais o primeiro turno sendo verificado, o que permite que o próximo turno válido seja recebido
					If lFirst
						lFirst := .F.
					EndIf
				Next nTurno
			EndIf

			// Se já encontrou a Hora válida, encerra a busca
			If lCalendOK
				Exit
			EndIf

			// Se não for, recebe o próximo
			dDtCalend++
		End
	EndIf

	//-- Define o Retorno
	aDtHrCale := {dDtCalend, cHrCalend}

Return aDtHrCale

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGSOMAHNUM³ Autor ³ Elisangela Costa      ³ Data ³ 07/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Soma horas em numerico em uma variavel                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nHORACONS = Quantidade de horas              -obrigatorio   ³±±
±±³          ³nSOMAPARA = Quantidade ja somada             -obrigatorio   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³nSOMAHOTO = Soma total das horas                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGSOMAHNUM(nHORACONS,nSOMAPARA)

nPARTINTS := Int(nSOMAPARA)
nMINISRES := nSOMAPARA-nPARTINTS
cMINISRES := Alltrim(Str(nMINISRES,10,2))
nPOSPONTS := At(".",cMINISRES)
cPARSRESS := Alltrim(Substr(cMINISRES,nPOSPONTS+1,Len(cMINISRES)))
nPARSRESS := Val(cPARSRESS)

nPARTINTH := Int(nHORACONS)
nMINISREH := nHORACONS-nPARTINTH
cMINISREH := Alltrim(Str(nMINISREH,10,2))
nPOSPONTH := At(".",cMINISREH)
cPARSRESH := Alltrim(Substr(cMINISREH,nPOSPONTH+1,Len(cMINISREH)))
nPARSRESH := Val(cPARSRESH)

nSOMAMINU := nPARSRESS + nPARSRESH

If nSOMAMINU > 59
   cPARTINTS := Alltrim(Str(nPARTINTS + 1,10))
   cMINISRES := "00"
   nPARSRESF := nSOMAMINU - 60

   cHORAINTS := cPARTINTS+"."+cMINISRES
   If nPARSRESF < 10
      cHORAINTH := Alltrim(Str(nPARTINTH))+".0"+Alltrim(Str(nPARSRESF))
   Else
      cHORAINTH := Alltrim(Str(nPARTINTH))+"."+Alltrim(Str(nPARSRESF))
   EndIf

   nSOMAHOTO := Val(cHORAINTS)+Val(cHORAINTH)

Else
   nSOMAHOTO := nSOMAPARA + nHORACONS
Endif

Return nSOMAHOTO

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGCALCDHM ³ Autor ³Inacio Luiz Kolling    ³ Data ³24/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Calcula a quantidade de dias,horas e minuitos entre duas    ³±±
±±³          ³datas e horas                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³dDTI  - Data inicio                           - Obrigatorio ³±±
±±³          ³hHI   - Hora inicio                           - Obrigatorio ³±±
±±³          ³dDTF  - Data fim                              - Obrigatorio ³±±
±±³          ³hHF   - Hora fim                              - Obrigatorio ³±±
±±³          ³cCALE - Codigo do calendario                  - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³Funcao funcional. Considera 24 horas ao dia, quando nao for ³±±
±±³          ³informado o codigo do calendario. Quando for informado a    ³±±
±±³          ³quantidade de dias,horas e minutos sÆo considerado as horas ³±±
±±³          ³validas informadas no periodo do calendario.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³Vetor - [1] - Qdte dias, [2] Qdte horas, [3] Qdte minutos.  ³±±
±±³          ³        {2,5,15}                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCALCDHM(dDTI,hHI,dDTF,hHF,cCALE)
Local nHORT,nDIAF,nRESD,nHORF,nMINF,XH,nQTDHCAL,nDIASE,aCALENH
Local nHORF1,nMINF1,nHORF2,nMINF2,nHORFX,nMINUX,nTOTHO,lPRIMH,lTERMI
Private cSOMAH := Space(12)

Store 0 To nHORT,nDIAF,nRESD,nHORF,nMINF,XH,nQTDHCAL,nDIASE
Store 0 To nHORF1,nMINF1,nHORF2,nMINF2,nHORFX,nMINUX,nTOTHO

If cCALE = Nil .Or. Empty(cCALE)
   nHORT := Htom(NGCALCHCAR(dDTI,hHI,dDTF,hHF))
   nDIAF := Int(nHORT/1440)
   nRESD := nHORT - (nDIAF * 1440)
   nHORF := Int(nRESD/60)
   nMINF := nRESD - (nHORF * 60)
Else
   DbSelectArea("SH7")
   DbSetorder(1)
   If DbSeek(xFilial("SH7")+cCALE)
      aCALENH := NGCALENDAH(cCALE)
      If dDTI = dDTF
         Store .F. To lPRIMH,lTERMI
         nDIASE := Dow(dDTI)
         If Len(aCALENH[nDIASE,2]) > 0
            If hHI <= aCALENH[nDIASE,2,1,1] .And. hHF >= aCALENH[nDIASE,2,Len(aCALENH[nDIASE,2]),2]
               nDIAF := 1
            Else
               For XH := 1 To Len(aCALENH[nDIASE,2])
                  If hHI >= aCALENH[nDIASE,2,XH,1] .And. hHI < aCALENH[nDIASE,2,XH,2]
                     If !lPRIMH
                        cHORAIN := hHI
                        lPRIMH  := .t.
                     Else
                        cHORAIN := aCALENH[nDIASE,2,XH,1]
                     Endif

                     If aCALENH[nDIASE,2,XH,2] >= hHF
                        cHORAFI := hHF
                        lTERMI  := .T.
                     Else
                        cHORAFI := aCALENH[nDIASE,2,XH,2]
                     Endif
                     nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)

                     If lTERMI
                        Exit
                     Endif
                  Else
                     If aCALENH[nDIASE,2,XH,1] >= hHI .And. aCALENH[nDIASE,2,XH,2] >= hHI
                        cHORAIN := aCALENH[nDIASE,2,XH,1]
                        cHORAFI := If (aCALENH[nDIASE,2,XH,2] >= hHF,hHF,;
                                   aCALENH[nDIASE,2,XH,2])

                        nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)

                        If cHORAFI >= hHF
                           Exit
                        Endif
                     Endif
                  Endif

                  If lPRIMH
                     If XH < len(aCALENH[nDIASE,2])
                        hHI := aCALENH[nDIASE,2,XH+1,1]
                     Endif
                  Endif
                  If hHI > hHF
                     Exit
                  Endif

               Next XH
               cHORACAR := Alltrim(Mtoh(nQTDHCAL))
               nPOS2PON := AT(":",cHORACAR)

               If nPOS2PON > 0
                  nHORF := Val(Substr(cHORACAR,1,(nPOS2PON-1)))
                  nMINF := Val(Substr(cHORACAR,(nPOS2PON+1)))
               Endif

            Endif
         Endif
      Else
         nQDIAS := (dDTF - dDTI)+1
         nLDIAS := 1
         dLDATA := dDTI
         While nLDIAS <= nQDIAS
            nDIASE := Dow(dLDATA)
            nTOTHO += Htom(aCALENH[Dow(dLDATA),1])
            If dLDATA = dDTI
               Store .F. To lPRIMH,lTERMI
               If Len(aCALENH[nDIASE,2]) > 0
                  If hHI <= aCALENH[nDIASE,2,1,1] .And. hHF >= aCALENH[nDIASE,2,Len(aCALENH[nDIASE,2]),2]
                     nDIAF := 1
                  Else
                     For XH := 1 To Len(aCALENH[nDIASE,2])
                        If hHI >= aCALENH[nDIASE,2,XH,1] .And. hHI < aCALENH[nDIASE,2,XH,2]
                           If !lPRIMH
                              lPRIMH  := .t.
                           Endif
                           cHORAIN  := hHI
                           cHORAFI  := aCALENH[nDIASE,2,XH,2]
                           nHORASF1 := Htom(cHORAFI)
                           nHORASI1 := Htom(cHORAIN)
                           nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)
                        Else
                           If aCALENH[nDIASE,2,XH,1] >= hHI .And. aCALENH[nDIASE,2,XH,2] >= hHI
                              If !lPRIMH
                                 lPRIMH  := .t.
                              Endif
                              cHORAIN  := aCALENH[nDIASE,2,XH,1]
                              cHORAFI  := aCALENH[nDIASE,2,XH,2]
                              nHORASF1 := Htom(cHORAFI)
                              nHORASI1 := Htom(cHORAIN)
                              nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)
                           Endif
                        Endif

                        If lPRIMH
                           If XH < len(aCALENH[nDIASE,2])
                              hHI := aCALENH[nDIASE,2,XH+1,1]
                           Endif
                        Endif
                        If hHI > hHF .And. dLDATA = dDTF
                           Exit
                        Endif
                     Next XH

                     cHORACAR := Alltrim(Mtoh(nQTDHCAL))

                     If cHORACAR = aCALENH[Dow(dLDATA),1]
                        nDIAF += 1
                     Else
                        If Empty(cSOMAH)
                           cSOMAH := cHORACAR
                        Else
                           cSOMAH := NGSOMAHCAR(cSOMAH,cHORACAR)
                        Endif
                     Endif

                  Endif
               Endif
            Elseif dLDATA = dDTF
               Store .F. To lPRIMH,lTERMI
               nQTDHCAL := 0

               If Len(aCALENH[nDIASE,2]) > 0
                  If hHF >= aCALENH[nDIASE,2,Len(aCALENH[nDIASE,2]),2]
                     nDIAF += 1
                  Else
                     For XH := 1 To Len(aCALENH[nDIASE,2])
                        If hHF >= aCALENH[nDIASE,2,XH,1] .And. hHF <= aCALENH[nDIASE,2,XH,2]
                           cHORAIN  := aCALENH[nDIASE,2,XH,1]
                           cHORAFI  := hHF
                           nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)
                           Exit
                        Else
                           cHORAIN  := aCALENH[nDIASE,2,XH,1]
                           cHORAFI  := aCALENH[nDIASE,2,XH,2]
                           nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)
                        Endif
                     Next XH

                     cHORACAR := Alltrim(Mtoh(nQTDHCAL))
                     If cHORACAR = aCALENH[Dow(dLDATA),1]
                        nDIAF += 1
                     Else
                        If Empty(cSOMAH)
                           cSOMAH := cHORACAR
                        Else
                           cSOMAH := NGSOMAHCAR(cSOMAH,cHORACAR)
                        Endif
                     Endif
                  Endif
               Endif
            Else
               If Htom(aCALENH[nDIASE,1]) > 0
                  nDIAF += 1
               Endif
            Endif
            dLDATA += 1
            nLDIAS += 1
         End

         If !Empty(cSOMAH)
            nHORAH := Htom(cSOMAH)
            nMEDIA := Int(nTOTHO / nDIAF)
            If nHORAH >= nMEDIA
               nDIAF  += Int(nHORAH / nMEDIA)
            Endif
            nRESDO := nHORAH - (InT(nHORAH / NMEDIA) * 60)
            nHORF  := Int(nRESDO/60)
            nMINF  := nRESDO - (nHORF * 60)
            If nMINF >= 60
               nHORF += nHOMI
               nHOMI := Int(nMINF / 60)
               nMINF := nMINF - (nHOMI * 60)
            Endif
         Endif

      Endif
   Endif
Endif
Return {nDIAF,nHORF,nMINF}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCPDIAATU ³ Autor ³Inacio Luiz Kolling   ³ Data ³28/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Compara uma data com a data atual ou com a do sistema       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³dDataP - Data a ser comparada                 - Obrigatorio ³±±
±±³          ³cCondP - Condicao a comparar                  - Obrigatorio ³±±
±±³          ³lDtbas - Compara com data base (dDataBase)    - Nao Obrigat.³±±
±±³          ³lInvMe - Inverte a afirmacao da mens. de ret. - Nao Obrigat.³±±
±±³          ³lMostM - Mostrar mensagem na tela             - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Exemplos  ³NGCPDIAATU(dDta,">",.t.,.t.,.t.)                            ³±±
±±³de chamada³NGCPDIAATU(dDta,"=",.f.,.f.,.t.)                            ³±±
±±³          ³NGCPDIAATU(dDta,">=",,.t.)                                  ³±±
±±³          ³.......                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCPDIAATU(dDataP,cCondP,lDtbas,lInvMe,lMostM)
Local lMenM   := If(lMostM = Nil,.f.,lMostM),nPosS := 0
Local lDtcom  := If(lDtbas = Nil,.t.,lDtbas)
Local lInRMe  := If(lInvMe = Nil,.t.,lInvMe)
Local cCondIf := Dtos(dDataP)+" "+cCondP+" "+Dtos(Date())
Local aCondIf := {{">" ,STR0015},;
                  {"<" ,STR0016},;
                  {">=",STR0017},;
                  {"<=",STR0018},;
                  {"=" ,STR0019},;
                  {"<>",STR0020}}
Local cDesDt  := If(lDtcom,STR0021,STR0022)
Local dDtmos  := If(lDtcom,Dtoc(dDataBase),Dtoc(Date()))
Local cMensa  := Space(1)

nPosS := Ascan(aCondIf,{|x| (Alltrim(x[1])) == Alltrim(cCondP)})
If nPosS > 0
   If &cCondIf
   Else   	
   	If IsInCallStack("MNTA150")
   		ShowHelpDlg( "NGATENCAO", { STR0191 }, 5,;	//"A data inicial do bloqueio não pode ser inferior à data atual."
								{ STR0194 }, 5)	//"Alterar o campo DT Inicial."
		Return .F.
	ElseIf IsInCallStack("MNTA160")
   		ShowHelpDlg( "NGATENCAO", { STR0191 }, 5,;	//"A data inicial do bloqueio não pode ser inferior à data atual."
								{ STR0195 }, 5)	//"Alterar o campo Dt. Bloqueio."
		Return .F.
     ElseIf lInRMe
         cMensa := STR0023+" "+STR0024+" "+aCondIf[nPosS,2]+" "+STR0025+" "+cDesDt
      Else
         cMensa := STR0023+" "+Dtoc(dDataP)+" "+STR0026+" "+;
                   aCondIf[nPosS,2]+" "+STR0025+" "+cDesDt+"  "+dDtmos
      Endif
   Endif
Else
   cMensa := STR0027
Endif
If !Empty(cMensa) .And. lMenM
   MsgInfo(cMensa,STR0002)
Endif

Return If(Empty(cMensa),.t.,.f.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCPHORAATU³ Autor ³Inacio Luiz Kolling   ³ Data ³28/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Compara uma hora com a hora atual                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cHoraP - Hora a ser comparada                 - Obrigatorio ³±±
±±³          ³cCondP - Condicao a comparar                  - Obrigatorio ³±±
±±³          ³lInvMe - Inverte a afirmacao da mens. de ret. - Nao Obrigat.³±±
±±³          ³lMostM - Mostrar mensagem na tela             - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Exemplos  ³NGCPHORAATU(cHora,">",.t.,.t.)                              ³±±
±±³Exemplos  ³NGCPHORAATU(cHora,">",.f.,.f.)                              ³±±
±±³de chamada³NGCPHORAATU(cHora,"=")                                      ³±±
±±³          ³.......                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCPHORAATU(cHoraP,cCondP,lInvMe,lMostM)
Local lMenM   := If(lMostM = Nil,.f.,lMostM),nPosS := 0
Local lInRMe  := If(lInvMe = Nil,.t.,lInvMe)
Local cHoraC  := Substr(Time(),1,5)
Local cCondIf := "'"+cHoraP+"' "+cCondP+" '"+cHoraC+"'"
Local aCondIf := {{">" ,STR0015},;
                  {"<" ,STR0016},;
                  {">=",STR0017},;
                  {"<=",STR0018},;
                  {"=" ,STR0019},;
                  {"<>",STR0020} }
Local cMensa  := Space(1)

nPosS := Ascan(aCondIf,{|x| (Alltrim(x[1])) == Alltrim(cCondP)})

If nPosS > 0
   If &cCondIf
   Else
      If lInRMe
         cMensa := STR0028+" "+STR0024+" "+aCondIf[nPosS,2]+" "+STR0029
      Else
         cMensa := STR0028+"  "+cHoraP+"  "+STR0026+"  "+aCondIf[nPosS,2]+" "+STR0029+"  "+cHoraC
      Endif
   Endif
Else
   cMensa := STR0128
Endif
If !Empty(cMensa) .And. lMenM
   MsgInfo(cMensa,STR0002)
Endif

Return If(Empty(cMensa),.t.,.f.)

//---------------------------------------------------------------------
/*/{Protheus.doc} NGFRHAFAST
Consiste se o funcionario possui afastamento em determinado
periodo de data

@author	 Elisangela Costa
@since	 17/11/2006

@param  cCodFunc - Codigo do funcinario (Obrigatório)
@param	dDataIn - Data inicio de utilizacao do func. (Obrigatório)
@param	dDataFim - Data fim de utilizacao do func. (Obrigatório)
@param	lMenTela - Indica se a saida por via tela
@param	lDemit - Considera apenas func. demitidos

@version MP11
@return .T.,.F.
/*/
//---------------------------------------------------------------------
Function NGFRHAFAST(cCodFun,dDataIn,dDataFim,lMenTela,lDemit)

	Local aAreaAtua	:= GetArea()

	Local lSait		:= IIf(lMenTela = Nil, .F., lMenTela)
	Local lRetor	:= .T.
	Local lAfastPer	:= .F.
	Local cTipoSR8	:= ""
	Local cDescSX5	:= ""
	Local cNGInter	:= AllTrim( GetNewPar("MV_NGINTER","N") )
	Local cCodFunRH	:= SubStr(cCodFun, 1, TamSX3('T1_CODFUNC')[1] )
	
	Local dDtIniSR8	:= CToD("  /  / ")
	Local dDtFimSR8	:= CToD("  /  / ") 

	Local cOrdemBkp //Variavel utilizada para integração RM

	Default lDemit := .T.
	
	If AllTrim( SuperGetMv("MV_NGMNTRH") ) $ "SX"
		
		If cNGInter == "N"
			dbSelectArea("SRA")
			dbSetOrder(01)
			If dbSeek(xFilial("SRA") + cCodFunRH)
				
				If (lDemit .And. SRA->RA_SITFOLH <> "D") .Or. !lDemit
	
					dbSelectArea("SR8")
					dbSetOrder(01)
					If dbSeek(xFilial("SR8") + cCodFunRH)
						
						While !EoF() .And. SR8->R8_FILIAL == xFilial("SR8") .And.;
								SR8->R8_MAT == cCodFunRH .And. !lAfastPer
	
							If dDataFim < SR8->R8_DATAFIM
								
								lAfastPer := dDataFim = SR8->R8_DATAINI .Or. dDataIn > SR8->R8_DATAINI .Or. dDataFim > SR8->R8_DATAINI
	
							ElseIf dDataFim > SR8->R8_DATAFIM
								
								lAfastPer := dDataIn = SR8->R8_DATAFIM .Or. dDataIn < SR8->R8_DATAFIM
									
							ElseIf dDataIn > SR8->R8_DATAINI
								
								lAfastPer := dDataFim = SR8->R8_DATAFIM .And. dDataIn = SR8->R8_DATAFIM

							EndIf
	
							If !lAfastPer
								If dDataIn < SR8->R8_DATAINI
									
									lAfastPer := dDataFim = SR8->R8_DATAINI .Or. dDataFim = SR8->R8_DATAFIM
									
								ElseIf dDataIn > SR8->R8_DATAINI
									
									lAfastPer := dDataIn <> SR8->R8_DATAFIM .And. dDataFim = SR8->R8_DATAFIM
								
								ElseIf dDataIn = SR8->R8_DATAINI
								
									lAfastPer := dDataFim < SR8->R8_DATAFIM

								EndIf
		
								If !lAfastPer
									lAfastPer := dDataIn = SR8->R8_DATAINI .And. dDataFim = SR8->R8_DATAFIM
								EndIf
							EndIf
	
							If lAfastPer
								dDtIniSR8 := SR8->R8_DATAINI
								dDtFimSR8 := SR8->R8_DATAFIM
								cTipoSR8  := SR8->R8_TIPO
							EndIf
							
							dbSelectArea("SR8")
							dbSkip()
						EndDo
						
						If lAfastPer
							If lSait
								dbSelectArea("SX5")
								dbSetOrder(01)
								If dbSeek(xFilial("SX5")+"30"+cTIPOSR8)
									cDescSX5 := X5Descri()
								EndIf
	
								MsgInfo( STR0141 + Chr(13) + Chr(13)+; //"O funcionario possui registro de afastamento dentro do periodo no RH."
											STR0142 + Chr(13) + Chr(13) +; //"Informacoes do afastamento: "
											STR0143 + SubStr(cDescSX5, 1, 35) + Chr(13) +; //"Tipo do afastamento: "
											STR0146 + cCodFunRH + Chr(13)+; //"Funcionario: "
											STR0144 + DToC( dDtIniSR8 ) + Chr(13) +;  //"Data Inicio: "
											STR0145 + DToC( dDtFimSR8 ), STR0053) //"Data Fim...: " #"NAO CONFORMIDADE"
							Endif
							
							lRetor := .F.
						EndIf
					EndIf
				EndIf
			EndIf
		ElseIf cNGInter == "M"
			dbSelectArea("SRA")
			dbSetOrder(01)
			If dbSeek(xFilial("SRA") + cCodFun)			
				//Itegração com RH do RM - GetEmployeeSituation
				cOrdemBkp := If( Type( "cOrdem" ) <> "C", "", cOrdem )
				lRetor	:= NGMUGetSit( cCodFun, dDataIn, dDataFim, xFilial("SRA"))
				cOrdem	:= cOrdemBkp
			EndIf
		EndIf
	EndIf
	
	RestArea(aAreaAtua)
	
Return lRetor

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCALDATF ³ Autor ³ Elisangela Costa      ³ Data ³17/11/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a data/hora fim corrida com base na unidade de medi-³±±
±±³          ³da(D=Dia,S=Semana,M=Mes,H=Hora) e quantidade.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cDTINIC = Data Inicio  -Obrigatorio                         ³±±
±±³          ³cHOINIC = Hora Inicio  -Obrigatorio                         ³±±
±±³          ³cQUANTI = Quantidade   -Obrigatorio                         ³±±
±±³          ³cUNIDAD = Quantidade   -Obrigatorio                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ vDATHOR: [1]-Data Incio                                    ³±±
±±³          ³          [2]-Hora Incio                                    ³±±
±±³          ³          [3]-Data Fim                                      ³±±
±±³          ³          [4]-Hora Fim                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCALDATF(cDTINIC,cHOINIC,cQUANTI,cUNIDAD)

Local dDATAFIM := CTOD("  /  /  /")
Local cHORAFIM := "  :  "
Local nDIA,nMES,nAno,nSOMA
Local nTEMPO := HTOM(cHOINIC)

If Alltrim(cUNIDAD) == "D"
   dDATAFIM := cDTINIC + cQUANTI
   cHORAFIM := cHOINIC
ElseIf Alltrim(cUNIDAD) == "S"
   dDATAFIM := cDTINIC + (cQUANTI * 7)
   cHORAFIM := cHOINIC
ElseIf Alltrim(cUNIDAD) == "M"
   nAno := Year(cDTINIC)
   nMES := Month(cDTINIC)
   nDIA := Day(cDTINIC)
   nMES := nMES + cQUANTI

   While nMES > 12
      nMES := nMES - 12
      nANO := nANO + 01
   End

   nDIA := Strzero(nDIA,2)
   nMES := Strzero(nMES,2)
   nANO := Alltrim( Strzero(nANO,4) )

   dDATAFIM := CtoD(nDIA + '/' + nMES + '/' + nANO)

   While Empty(dDATAFIM)
      nDIA := Val(nDIA)-1
      nDIA := Strzero(nDIA,2)
      dDATAFIM := CtoD(nDIA + '/' + nMES + '/' + nANO)
   End
   cHORAFIM := cHOINIC
Else
   nTEMPO := nTEMPO + (cQUANTI * 60)
   nSOMA  := 0

   While nTEMPO > 1440
      nSOMA  := nSOMA + 1
      nTEMPO := nTEMPO - 1440
   End

   dDATAFIM := cDTINIC + nSOMA
   cHORAFIM := MtoH(nTEMPO)
EndIf

Return {cDTINIC,cHOINIC,dDATAFIM,cHORAFIM}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄ¿±±
±±³Funcao    ³NGRETDSANO  ³ Autor³Inacio Luiz Kolling ³ Data ³09/11/2007³09:00³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os dias inicio de cada semana do ano  [1.. 52]          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nVAno - Ano de referencia                         - Obrigatorio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Chamadas  ³vRetX := NGRETDSANO(2007)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³vRetDs - Vetor com os dias inicio de cada semana                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGRETDSANO(nVAno)
Local cAnoC  := Alltrim(Str(nVAno,4)),n,nSemA,vRetDs := {}
Local  dDia  := Ctod('01/01/'+If(Len(cAnoC) = 4,SubStr(cAnoC,3,2),cAnoC))
Local nTDiaA := If(Mod(nVAno,4) = 0,366,365)
Store 0 To n,nSemA

For n := 1 To nTDiaA
   nSem := NGSEMANANO(dDia)
   If nSem <> nSemA
      Aadd(vRetDs,dDia)
      nSemA := nSem
   Endif
   dDia ++
Next n
Return vRetDs
//---------------------------------------------------------------------
/*/{Protheus.doc} NG_H9
Verifica exceção de calendário

@author NG Informática
@since   /  /
@param 	dData -> Data da exceção do calendário

@return array -> [1] Horário Inicial
                   [2] Horário Final
                   [3] Total carga Horário
@use SIGAMNT
/*/
//---------------------------------------------------------------------
Function NG_H9(dDat)
Local aDIA := {}, Hor,INI, FIM, Dia, Tot
Local aOCI := {},X

SH9->(DbSetOrder(2))
SH9->(DbSeek(xFilial('SH9')))
If !SH9->(DbSeek(xFilial('SH9') + "E" + DTOS(dDAT) ))
   SH9->(DbSetOrder(1))
   Return aDIA
EndIf

aDia := {}
Hor  := sh9->h9_aloc
Dia  := Hor

Tot  := 0
Ini  := 999
Fim  := 0

aOCI := {}
nOI  := 999
nOF  := 0

Tot  := 0
x := 0
For x := 1 to Len(Dia)
   If !Empty(SubStr(DIa,x,1))
      Tot += (1440/Len(Dia))
      Fim := ( (1440/Len(Dia)) * x )
      Ini := If(Ini == 999,(Fim - (1440/Len(Dia))),Ini)

      If nOI != 999
         AAdd(aOCI,{nOI, nOF})
         nOI := 999
         nOF := 0
      EndIf
   Else
      nOF := ( (1440/Len(Dia)) * x )
      nOI := If(nOI == 999,(nOF - (1440/Len(Dia))),nOI)
   Endif
Next

If nOI != 999
   AAdd(aOCI,{nOI, nOF})
   nOI := 999
   nOF := 0
EndIf

Ini := If(Ini == 999,0,Ini)

aDia := { MtoH(INI), MtoH(FIM), MtoH(TOT), aOCI }

Return aDIA

//---------------------------------------------------------------------
/*/{Protheus.doc} INTERVALO
Numero de Minutos

@author NG Informática
@since   /  /
@param 	HINI -> Hora Início
	    HFIM -> Hora Fim
	    nDia -> Qtde Dias

@return _hora -> Numérico

@use SIGAMNT
/*/
//---------------------------------------------------------------------
Function INTERVALO(HINI,HFIM,nDIA)
Local _hora := 0, x1,x2,y1,y2,i
For i := 1 to Len(aDIAMAN[nDIA][4])
   x1 := aDIAMAN[nDIA][4][i][1]
   x2 := aDIAMAN[nDIA][4][i][2]

   y1 := HtoM(hINI)
   y2 := HtoM(hFIM)

   If x1 > y1 .and. x2 <= y2
      _hora += (x2 - x1)
   ElseIf y2 > x1 .and. y2 <= x2
     _hora += (x2-x1)
   ElseIf y1 >= x1 .and. y1 < x2
     _hora += (x2 - y1)
   Endif
Next
Return _hora

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QTDHOR    ³ Autor ³ Paulo Pego           ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula a quantidade de horas de corrida segundo o calenda-³±±
±±³          ³ rio da manutencao                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QTDHOR(nQTD,dINI,hINI,dFIM,hFIM,cUND,cCod)
Local nTempo, nSem, nFol,i

cUND    := Trim(cUND)
nSem    := If(DOW(dINI)==1,7,DOW(dINI)-1)
aDIAMAN := NG_H7(cCOD)

If cUND == "H"
   Return nQTD
EndIf

If cUND == "S"
   nFol   := (nQTD *  7)
   nTempo := 0

ElseIf cUND == "M"
   nFol   := (nQTD *  30)
   nTempo := 0

Else
   nFol   := nQTD
   nTempo := 0
EndIf

dFaz   := dINI
FimS   := 0

For i := 1 To nFOL
   nSem   := If(DOW(dFaz)==1,7,DOW(dFaz)-1)

   If i == nFOL
      nTempo += ( (HtoM(hFIM) - HtoM(aDIAMAN[nSem][1])) - Intervalo(aDIAMAN[nSem][1], hFIM, nSem))
   Else
      nTempo += HtoM( aDIAMAN[nSem][3] )
   EndIf
   dFaz++
Next

Return (nTEMPO/60)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGSubtAno ³ Autor ³ Andre E. Perez Alvarez³ Data ³30/11/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula a nova data somando a quantidade de anos informada  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ dData = Data  -Obrigatorio                                 ³±±
±±³          ³ nQtAno = Quantidade de anos a serem somados -Obrigatorio   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ dData                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGSubtAno(dData, nQtAno)
Local nDia := Day(dData)
Local nMes := Month(dData)
Local nAno := Year(dData)
Local nAnoNew := nAno - nQtAno

nDIA := Strzero(nDIA,2)
nMes := Strzero(nMes,2)
nAnoNew := Alltrim( Strzero(nAnoNew,4) )

dData := CtoD(nDia + '/' + nMes + '/' + nAnoNew)

While Empty(dData)
	nDia := Val(nDia) - 1
	nDia := Strzero(nDia,2)
	dData := CtoD(nDia + '/' + nMes + '/' + nAnoNew)
End
Return dData
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGSOMAHORAS ³ Autor ³ In cio Luiz Kolling ³ Data ³30/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Soma quantidades de horas (100->60  / 60->100)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nVQDHORAS - Quantidade de horas                - Obrigatorio³±±
±±³          ³cVTIPOHOR - Tipo da hora (D = 100,<> 60)       - Obrigatorio³±±
±±³          ³cVARSOMAH - Nome da variavel que sera somada   - Obrigatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGSOMAHORAS(nVQDHORAS,cVTIPOHOR,cVARSOMAH)
Local cPARATPHO := Alltrim(GetMv("MV_NGUNIDT"))
Local nSOMAHOTO := 0.00
Local nHORACONS := nVQDHORAS
Local nSOMAPARA := &(cVARSOMAH)

If cVTIPOHOR <> cPARATPHO
	nHORACONS := NGCONVERHORA(nVQDHORAS,cVTIPOHOR)
Endif

If cPARATPHO <> "D"

	nPARTINTS := Int(nSOMAPARA)
	nMINISRES := nSOMAPARA-nPARTINTS
	cMINISRES := Alltrim(Str(nMINISRES,10,2))
	nPOSPONTS := At(".",cMINISRES)
	cPARSRESS := Alltrim(Substr(cMINISRES,nPOSPONTS+1,Len(cMINISRES)))
	nPARSRESS := Val(cPARSRESS)

	nPARTINTH := Int(nHORACONS)
	nMINISREH := nHORACONS-nPARTINTH
	cMINISREH := Alltrim(Str(nMINISREH,10,2))
	nPOSPONTH := At(".",cMINISREH)
	cPARSRESH := Alltrim(Substr(cMINISREH,nPOSPONTH+1,Len(cMINISREH)))
	nPARSRESH := Val(cPARSRESH)

	nSOMAMINU := nPARSRESS + nPARSRESH

	If nSOMAMINU > 59
		cPARTINTS := Alltrim(Str(nPARTINTS + 1,10))
		cMINISRES := "00"
		nPARSRESF := nSOMAMINU - 60

		cHORAINTS := cPARTINTS+"."+cMINISRES
		cHORAINTH := Alltrim(Str(nPARTINTH))+"."+Alltrim(Str(nPARSRESF))
		nSOMAHOTO := Val(cHORAINTS)+Val(cHORAINTH)
	Else
		nSOMAHOTO := &(cVARSOMAH) + nHORACONS
	Endif
Else
	nSOMAHOTO := &(cVARSOMAH) + nHORACONS
Endif

&(cVARSOMAH) := nSOMAHOTO

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGRETHORDDH³ Autor ³Elisangela Costa       ³ Data ³30/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Converte o valor de hora que esta em numerico em formato de  ³±±
±±³          |horas sexagesimal e em centesimal                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³nHORADEC = Hora em decimal                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ vVETHODH [1] = Valor de hora em Sexagesimal(1,30 em 01:30)  ³±±
±±³          ³          [2] = Valor de hora em centesimal (1,30 em 1,50)   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGRETHORDDH(nHORADEC)
Local cHORADEC, cPARTEIN, cHORACON, cRESTINT
Local nPOSDEC, nQTDHORAS

cHORADEC := Alltrim(Str(nHORADEC,10,2))
nPOSDEC  := At(".",cHORADEC)
cPARTEIN := SubStr(cHORADEC,1,nPOSDEC-1)
cRESTINT := SubStr(cHORADEC,nPOSDEC+1,2)
cPARTEIN := If(Len(cPARTEIN) = 1,"0"+cPARTEIN,cPARTEIN)
cHORACON := cPARTEIN + ":" + cRESTINT

nQTDHORAS := HTON(cHORACON)

Return {cHORACON,nQTDHORAS}

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NGHORPARAPR³ Autor ³In cio Luiz Kolling    ³ Data ³14/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Calcula a quantidade de horas de parada prevista e real com  ³±±
±±³          ³nas datas e horas e o calendario                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³vRetHor    [1] - Qtde prevista.. [2] - Qtde real             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function NGHORPARAPR(cBEM,dDTPPINI,cHOPPINI, dDTMPINI,cHOMPINI,dDTPPFIM,;
                     cHOPPFIM,dDTMPFIM,cHOMPFIM,dDTPRINI,cHOPRINI,dDTMRINI,;
                     cHOMRINI,dDTPRFIM,cHOPRFIM,dDTMRFIM,cHOMRFIM)
Local vRetHor := {},aAreaP := GetArea()

dINIP := If(!EMPTY(dDTPPINI),dDTPPINI,dDTMPINI)
hINIP := If(!EMPTY(dDTPPINI),cHOPPINI,cHOMPINI)
dFIMP := If(!EMPTY(dDTPPFIM),dDTPPFIM,dDTMPFIM)
hFIMP := If(!EMPTY(dDTPPFIM),cHOPPFIM,cHOMPFIM)

nPREP := NGCALEBEM(dINIP,hINIP,dFIMP,hFIMP,cBEM)
nPREP := HtoM(nPREP)/60
nPREP := If(nPREP < 0.00,0.00,nPREP)

dINIR := If(!EMPTY(dDTPRINI),dDTPRINI,dDTMRINI)
hINIR := If(!EMPTY(dDTPRINI),cHOPRINI,cHOMRINI)
dFIMR := If(!EMPTY(dDTPRFIM),dDTPRFIM,dDTMRFIM)
hFIMR := If(!EMPTY(dDTPRFIM),cHOPRFIM,cHOMRFIM)

nREAR := NGCALEBEM(dINIR,hINIR,dFIMR,hFIMR,cBEM)
nREAR := HTOM(nREAR)/60
nREAR := If(nREAR < 0.00,0.00,nREAR)

Aadd(vRetHor,nPREP)
Aadd(vRetHor,nREAR)

RestArea(aAreaP)
Return vRetHor

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGVARDIA  ³ Autor ³ Inacio Luiz Kolling   ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula a variacao dia de um determinado bem                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCODBEM   - Codigo do Bem                                  ³±±
±±³          ³ dDATALEI  - Data de Leitura                                ³±±
±±³          ³ nCONTADOR - Posicao do Contador                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³ O Parametro MV_VARDIA contem o numero maximo de leituras   ³±±
±±³          ³ para calculo do da variacao dia                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT -                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGVARDIA(cCODBEM,dDATALEI,nCONTADOR)
Local nVARDIA := 0, aVARDIA := {}, NL, lHIST := .t.
Local nDIAS   := 0
If SuperGetMv("MV_VARDIA",.F.,"-1") <> "-1"
	If SX6->X6_TIPO != "N"
		RecLock("SX6",.F.)
		SX6->X6_TIPO := "N"
        SX6->(MsUnlock())
	EndIf
EndIf

nMAX    := GETMV("MV_VARDIA")

dMIN    := CtoD("31/12/2099")
dMAX    := CtoD("01/01/1980")

nMIN    := 0

nOLDVAR := 0

nPRI    := 0
dPRI    := CtoD("01/01/1980")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica no arquivo de ORDENS SERVICO ACOMPANHAMENTO (STP) os movi- ³
//³mentos gerados                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('STP')
DbSetOrder(5)
Dbseek(xFilial('STP')+cCODBEM+DTOS(dMIN),.t.)

If Eof() .Or. STP->TP_CODBEM <> ST9->T9_CODBEM
	DbSkip(-1)
EndIf

Do While !Bof() .and. STP->TP_CODBEM == cCODBEM .and. nMAX > 0
   If !Empty(STP->TP_DTLEITU)
      aadd(aVARDIA,{STP->TP_DTLEITU,STP->TP_ACUMCON})

      dPRI := STP->TP_DTULTAC
      nPRI := STP->TP_ACUMCON
      nMAX--
   EndIf
   DbSkip(-1)
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica no arquivo de HISTORICO DE   ACOMPANHAMENTO (STW) os movi- ³
//³mentos gerados                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea('STW')
DbSetOrder(5)
Dbseek(xfilial('STW')+cCODBEM+DTOS(dMIN),.t.)
If Eof() .Or. STW->TW_CODBEM <> ST9->T9_CODBEM
	DbSkip(-1)
EndIf

Do While !Bof() .And. STW->TW_CODBEM == cCODBEM .And. nMAX > 0
	If !Empty(STW->TW_DTLEITU)
		aadd(aVARDIA ,{STW->TW_DTLEITU,STW->TW_POSCONT})

		dPRI := STW->TW_DTULTAC
		nPRI := STW->TW_ACUMCON
		nMAX--
	EndIf
	DbSkip(-1)
End

DbSelectArea('ST9')
DbSetOrder(1)
If Dbseek(xFilial('ST9')+cCODBEM)
	If Empty(aVARDIA)
		AAdd(aVARDIA,{ST9->T9_DTULTAC,ST9->T9_CONTACU})
		lHIST := .F.
	Else
		AAdd(aVARDIA,{dPRI,nPRI})
	EndIf
	nOLDVAR := ST9->T9_VARDIA
EndIf

AAdd(aVARDIA,{dDATALEI,nCONTADOR})

For NL := 1 To Len(aVARDIA)

	If aVARDIA[NL][01] < dMIN
		dMIN := aVARDIA[NL][01]
		nMIN := aVARDIA[NL][02]
	EndIf

	If aVARDIA[NL][01] > dMAX
		dMAX := aVARDIA[NL][01]
		nMAX := aVARDIA[NL][02]
	EndIf

	If aVARDIA[NL][01] == dMIN
		nMIN := MIN(aVARDIA[NL][02], nMIN)
	EndIf

	If aVARDIA[NL][01] == dMAX
		nMAX := MAX(aVARDIA[NL][02], nMAX)
	EndIf
Next

nDIF  := NGFILHOPAR(cCODBEM, dMIN, dMAX)
nDIAS := (dMAX - dMIN) - nDIF

If nDIAS > 0
	If lHIST
		nVARDIA := Round( ( nMAX - nMIN) / nDIAS ,0)
	Else
		nVARDIA := Round( ( nMAX - nMIN) / nDIAS ,0)

		If nOLDVAR > 0
			nVARDIA := ( (nVARDIA + nOLDVAR) / 2)
		EndIf
	EndIf
Else
	nVARDIA := 0
EndIf

If nVARDIA == 0
	nVARDIA := nOLDVAR
EndIf

Return nVARDIA

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGMOTIVO  ³ Autor ³ In cio Luiz Kolling   ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistˆncia do motivo do rodizio                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGMOTIVO(cVMOTIVO)
lMOSTRE := .T.
cNOMCAU := Space(Len(st8->t8_nome))
lRefresh := .t.
If !ExistCpo('ST8',cVMOTIVO)
	Return .f.
Endif
Dbselectarea("ST8")
Dbsetorder(1)
Dbseek(XFILIAL("ST8")+cVMOTIVO)
If ST8->T8_TIPO <> 'C'
	MsgInfo(STR0036,STR0037) //"Motivo devera ser do tipo CAUSA"###"ATENCAO"
	Return .f.
Endif
cNOMCAU  := st8->t8_nome
lRefresh := .t.
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGSD1STLCOMP³ Autor ³In cio Luiz Kolling  ³ Data ³14/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava os campos complementares do SD1 para STL              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGSD1STLCOMP()
Local nVP      := 0
Local vVETCAMN := {"_FILIAL","_NUMSEQ","_ORDEM"}
Local aESTRUT  := {}

DbSelectArea("STL")
aESTRUT := DbStruct()

RecLock("STL",.F.)
DbSelectArea("SD1")
For nVP := 1 To Fcount()
   ny := Fieldname(nVP)
   nc := "STL->TL"+Alltrim(Substr(ny,3,Len(ny)))
   cCAMPP := Alltrim(Substr(ny,3,Len(ny)))
   If Ascan(vVETCAMN, {|x| x == Alltrim(Substr(ny,3,Len(ny)))}) = 0
      If Ascan(aESTRUT, {|x| Alltrim(Substr(x[1],3,Len(x[1]))) == cCAMPP}) > 0
         nx   := "SD1->"+Fieldname(nVP)
         &nc. := &nx.
      Endif
   Endif
Next
STL->(MsUnLock())
Return .t.

//---------------------------------------------------------------------
/*/{Protheus.doc} NGMNTATFIN
Consiste se o bem integrado com o Manutencao da Ativo pode ser baixado -
chamado em AFVLBXIntMnt do fonte ATFXATU

cCodBemMNT - Codigo do bem (SN1->N1_CODBEM)
dDataBaixa - Data da baixa (SN1->N1_BAIXA)
cRotina    - Rotina de baixa (ATFA030 / ATFA035)

@author ARNALDO R. JUNIOR
@since 14/07/2008
@funcao trazida por Guiherme Benkendorf
@Data 11/02/2013
@version MP11
@return
/*/
//---------------------------------------------------------------------
Function NGMNTATFIN(cCodBemMNT,dDataBaixa,cRotina)

Local aArea 	:= GetArea()
Local cMensagem := SPACE(01)

Default dDataBaixa := dDataBase

If !Empty(cCodBemMNT)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a existencia do bem na estrutura                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("STC")
	DbSetOrder(01)
	If DbSeek(xFilial("STC")+cCodBemMNT)
		cMensagem := STR0038+CRLF+STC->TC_COMPONE+" / "+STC->TC_CODBEM //"Bem faz parte da estrutura."
	Else
		DbSelectArea("STC")
		DbSetOrder(03)
		If DbSeek(xFilial("STC")+cCodBemMNT)
			cMensagem := STR0038+CRLF+STC->TC_COMPONE+" / "+STC->TC_CODBEM //"Bem faz parte da estrutura."
		EndIf
	EndIf

	If Empty(cMensagem)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a existencia do bem nas ordens de servico        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("STJ")
		DbSetOrder(12)
		If DbSeek(xFilial("STJ")+"B"+cCodBemMNT+"N")
			While !Eof() .And. STJ->TJ_FILIAL = Xfilial("STJ") .And.;
				STJ->TJ_TIPOOS = "B" .And. STJ->TJ_CODBEM = cCodBemMNT .And.;
				STJ->TJ_TERMINO = "N"
				If STJ->TJ_SITUACA = 'L'
					cMensagem := STR0039+CRLF+STJ->TJ_ORDEM+" / "+STJ->TJ_PLANO+" / "+STJ->TJ_TIPOOS  //"Existe ordem de serviço em aberto para o bem."
					Exit
				Endif
				DbSkip()
			End
		Endif

	Endif

	If !Empty(cMensagem)
		Help(cRotina,1,"HELP","MV_NGMNTAT",cMensagem,1,0)
	Endif

Endif

RestArea(aArea)
Return Empty(cMensagem)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NG103LINOK³Autor  ³ Marcos Wagner Junior  ³ Data ³24/11/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de validacao da LinhaOk (p/ o modulo de Manutencao)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. se a Validacao esta OK e .F. caso nao estiveja          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA103                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NG103LINOK()
Local aOldArea := GetArea(), aOldTJArea := STJ->(GetArea()), lRet := .t., lTemInsumo := .f.
Local nPosNFOri  := aScan(aHeader,{|x| AllTrim(x[2])=="D1_NFORI"})
Local nPosSerOri := aScan(aHeader,{|x| AllTrim(x[2])=="D1_SERIORI"})
Local nPosOrdem  := aScan(aHeader,{|x| AllTrim(x[2])=="D1_ORDEM"})
Local nPosCod    := aScan(aHeader,{|x| AllTrim(x[2])=="D1_COD"})
Local nPosQuant  := aScan(aHeader,{|x| AllTrim(x[2])=="D1_QUANT"})

If cTipo == 'D'
	If !Empty(aCols[n][nPosOrdem]) .AND. (Empty(aCols[n][nPosNFOri]) .OR. Empty(aCols[n][nPosSerOri]))
		MsgAlert(STR0040+"'"+AllTrim(NGRETTITULO("D1_NFORI"))+"', '"+AllTrim(NGRETTITULO("D1_SERIORI"))+"'!") //"Deverão ser informados os campos: "
		lRet := .f.
	ElseIf !Empty(aCols[n][nPosOrdem]) .AND. !Empty(aCols[n][nPosNFOri]) .AND. !Empty(aCols[n][nPosSerOri])
		dbSelectArea("STL")
		dbSetOrder(01)
		dbSeek(xFilial("STL")+aCols[n][nPosOrdem])
		While !Eof() .AND. STL->TL_FILIAL == xFilial("STL") .AND. STL->TL_ORDEM == aCols[n][nPosOrdem]
			If STL->TL_TIPOREG == 'P' .AND.;
				STL->TL_CODIGO  == aCols[n][nPosCod] .AND.;
				STL->TL_ORIGNFE == 'SD1' .AND.;
				STL->TL_NOTFIS  == aCols[n][nPosNFOri] .AND.;
				STL->TL_SERIE   == aCols[n][nPosSerOri] .AND.;
				STL->TL_FORNEC  == cA100For .AND.;
				STL->TL_LOJA    == cLoja
				lTemInsumo := .t.
				Exit
			Endif
			dbSkip()
		End
		If !lTemInsumo
			MsgAlert(STR0041+; //"Nenhum insumo da O.S. informada tem como origem a NF/Serie Origem informada: "
						AllTrim(aCols[n][nPosNFOri])+"/"+AllTrim(aCols[n][nPosSerOri]))
			lRet := .f.
		Endif
	Endif
/*ElseIf !Empty(aCols[n][nPosOrdem]) .AND. (!NGCADICBASE("TL_NOTFIS","A","STL",.F.) .OR. !NGCADICBASE("TL_SERIE","A","STL",.F.))
	NGINCOMPDIC("UPDMNT21","00000000000/2011")
	lRet := .f.*/
ElseIf !Empty(aCols[n][nPosOrdem])
	NGIFDBSEEK('STJ',aCols[n][nPosOrdem],1)
	If !NGCHKLIMP(STJ->TJ_CODBEM,aCols[n][nPosCod],aCols[n][nPosQuant])
		lRet := .f.
	EndIf
Endif

RestArea(aOldArea)
RestArea(aOldTJArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGPRIMDHCALE³ Autor ³ Inacio Luiz Kolling   ³ Data ³13/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Procura a primeira data e hora disponivel para o calendario   ³±±
±±³          ³apartir de uma data inicial                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³dtini   - Data inicio                           - OBRIGATORIO ³±±
±±³          ³cCalend - Calendario                            - OBRIGATORIO ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³vVetR -> {dDinV,cHorCI} <- {dia,hora}                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obsevacao ³Na duvida consistir o retorno na chamada da funcao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGPRIMDHCALE(dtini,cCalend)
Local dDinV := dtini,aCalenC := NGCALENDAH(cCalend)
Local vVetR := {Ctod("  /   /   "),Space(5)}
If !Empty(aCalenC)
   While .t.
      If aCalenC[Dow(dDinV),1] <> "00:00"
          vVetR := {dDinV,aCalenC[Dow(dDinV),2,1,1]}
          Exit
      EndIf
      dDinV ++
   End
EndIf
Return vVetR

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGCONGARAN³ Autor ³ Vitor Emanuel Batista ³ Data ³10/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consiste garantia do produto por Tempo e Contador          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodBem  -> C¢digo do Bem                     -Obrigatorio ³±±
±±³          ³ cProduto -> C¢digo do Produto                 -Obrigatorio ³±±
±±³          ³ cLocaliz -> C¢digo da localizacao do produto               ³±±
±±³          ³ nContGar -> Tipo de contador da garantia                   ³±±
±±³          ³ nPosCont -> Posicao do contador na O.S                     ³±±
±±³          ³ lMostra  -> Mensagem de produto em garantia   -Default .t. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³  lRet - .t. se esta em garantia / .f. se nao esta          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCONGARAN(cCodBem,cProduto,cLocaliz,nContGar,nPosCont,lMostra)
Local cUni1,dIniGar,cOrd, cQuery, nQtde, cPlan
Local cAliasQry := GetNextAlias()
Local lRet := .f.
Local aArea := GetArea()
lMostra := If(lMostra == Nil,.t.,lMostra)
lCont   := If(nContGar == Nil .Or. nContGar == 0 .Or. nPosCont == Nil .Or. nPosCont == 0,.f.,.t.)

cQuery := " SELECT TPZ_ORDEM, TPZ_PLANO, TPZ_DTGARA, TPZ_QTDGAR, TPZ_UNIGAR, TPZ_CONGAR"
If NGCADICBASE("TPZ_QTDCON","A","TPZ",.F.)
	cQuery += ", TPZ_QTDCON FROM "+RetSqlName("TPZ")
Else
	cQuery += " FROM "+RetSqlName("TPZ")
EndIf
cQuery += " WHERE TPZ_CODBEM = '"+cCodBem+"' AND TPZ_CODIGO = '"+cProduto+"' "
cQuery += " AND TPZ_LOCGAR = '"+cLocaliz+"'"
cQuery += " AND TPZ_FILIAL = '"+xFilial("TPZ")+"' AND D_E_L_E_T_<>'*'"
cQuery += " ORDER BY TPZ_DTGARA DESC"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

If !Eof()
	dIniGar := StoD( (cAliasQry)->TPZ_DTGARA )
	cOrd    := (cAliasQry)->TPZ_ORDEM
	cPlan   := (cAliasQry)->TPZ_PLANO
    cUni1   := (cAliasQry)->TPZ_UNIGAR
    nQtde   := (cAliasQry)->TPZ_QTDGAR

	If !Empty(nQtde) .And. !Empty(cUni1)
		If cUni1 == "D"
			dDtVal := dIniGar + nQtde
		ElseIf cUni1 == "S"
			dDtVal := dIniGar + (nQtde * 7)
		ElseIf cUni1 == "M"
			dDtVal := dIniGar + (nQtde * 30)
		EndIf

		If dDtVal > dDataBase
			If lMostra
				dFimGar := dDtVal
				MsgAlert(STR0042+CHR(13); //"Insumo substituido no prazo de Garantia"
						+STR0043+AllTrim(Str(Day(dIniGar)))+"/"+AllTrim(Str(Month(dIniGar)))+"/"+AllTrim(Str(Year(dIniGar)))+If(Empty(cOrd),"","    O.S.:"+cOrd)+CHR(13); //"Data de Inicio de uso :"
						+STR0126+AllTrim(Str(Day(dFimGar))+"/"+AllTrim(Str(Month(dFimGar)))+"/"+AllTrim(Str(Year(dFimGar))))+CHR(13); //"Garantia Ate..............:"
						+If(Empty(cLocaliz)," ",STR0127+cLocaliz),STR0037) //"Na Localização: "
			EndIf
			lRet := .t.
		EndIf

	EndIf

	If lCont
		dbSelectArea(cAliasQry)
        cTipContL := If(ValType(nContGar) = "N",Str(nContGar,1),nContGar)
		While !Eof()
            If (cAliasQry)->TPZ_CONGAR == cTipContL
    			dbSelectArea("STJ")
    			dbSetOrder(1)
    			If dbSeek(xFilial("STJ")+(cAliasQry)->TPZ_ORDEM+(cAliasQry)->TPZ_PLANO)
                    If cTipContL == "1"
    					nPosCon := STJ->TJ_POSCONT
    				Else
    					nPosCon := STJ->TJ_POSCON2
    				EndIf

    				If !Empty(nPosCon) .And. NGCADICBASE("TPZ_QTDCON","A","TPZ",.F.)
    					If (nPosCon + (cAliasQry)->TPZ_QTDCON) > nPosCont
    						If lMostra
								MsgAlert(STR0046+CHR(13)+CHR(13); //"Insumo substituido no prazo de Garantia"
										+STR0047+AllTrim(Str(nPoscont))+CHR(13);
										+"O.S.                                     : "+(cAliasQry)->TPZ_ORDEM+CHR(13);
										+STR0048+AllTrim(Str(nPosCon))+CHR(13); //"Contador atual                     : "
										+STR0049+AllTrim(Str(nPosCon + (cAliasQry)->TPZ_QTDCON) )) //"Garantia Ate                         : "
    						EndIf
    						lRet := .t.
    					EndIf
    				EndIf
    			EndIf
    			dbSelectArea(cAliasQry)
    			dbSkip()
    		EndIf
		EndDo
	EndIf
EndIf

(cAliasQry)->(dbCloseArea())
RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGTPZGARAN³ Autor ³Vitor Emanuel Batista  ³ Data ³10/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao da Garantia para tipo de insumo igual a Produto    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cORDEM  -> Ordem de Servico                 -Obrigatorio   ³±±
±±³          ³ cPRODUTO-> C¢digo do Produto                -Obrigatorio   ³±±
±±³          ³ cLOCALIZ-> C¢digo da localizacao do produto                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³aGarant [1] - Codigo do Bem                                 ³±±
±±³          ³        [2] - Codigo do Insumo                              ³±±
±±³          ³        [3] - Tipo de Insumo                                ³±±
±±³          ³        [4] - Localizacao do Produto                        ³±±
±±³          ³        [5] - Codigo da O.S                                 ³±±
±±³          ³        [6] - Plano da O.S                                  ³±±
±±³          ³        [7] - Quantidade de Garantia por Tempo              ³±±
±±³          ³        [8] - Unidade da Garantia por Tempo                 ³±±
±±³          ³        [9] - Quantidade de Garantia por Contador           ³±±
±±³          ³        [10]- Tipo de Contador                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGTPZGARAN(cOrdem,cProd,cLocal)
Local oDlg
Local nOpc    := 0
Local aUni    := {" ",STR0050,STR0051,STR0052} //"Dia" ## "Semana" ## "Mes"
Local aCont   := {" ",STR0053,STR0054} //"Contador 1" ## "Contador 2"
Local aGarant := {}

Private cCont    := " "
Private cUni     := " "
Private nQtde    := 0
Private nQtdeC   := 0
Private cProduto := cProd
Private cLocaliz := cLocal
Private cCodBem, cPlano, cNomLoc
Private nPosCon, nPosCon2

dbSelectArea("STJ")
dbSetOrder(1)
If dbSeek(xFilial("STJ")+cOrdem)
	cCodBem  := STJ->TJ_CODBEM
	cOrdem   := STJ->TJ_ORDEM
	cPlano   := STJ->TJ_PLANO
	nPosCon  := STJ->TJ_POSCONT
	nPosCon2 := STJ->TJ_POSCON2
	cLocaliz := If(cLocaliz == Nil,"",cLocaliz)
	lTemCG1 := If(NGSEEK("ST9",cCODBEM,1,"T9_TEMCONT") <> "N",.T.,.F.)
   lTemCG2 := If(NGIFDBSEEK("TPE",cCODBEM,1,.F.),.t.,.f.)

	dbSelectArea("TPY")
	dbSetOrder(1)
	If dbSeek(xFilial("TPY")+cCodBem+cProduto+cLocaliz)
		cLocaliz := TPY->TPY_LOCGAR
		nQtde    := TPY->TPY_QTDGAR
		cUni1    := TPY->TPY_UNIGAR
		nQtdeC   := TPY->TPY_QTDCON

		If cUni1 == "D"
			cUni := aUni[2] //"Dia"
		ElseIf cUni1 == "S"
			cUni := aUni[3] //"Semana"
		Else
			cUni := aUni[4] //"Mes"
		EndIf

		If !Empty(TPY->TPY_CONGAR)
			If TPY->TPY_CONGAR == '1'
				cCont := aCont[2] //"Contador 1"
			Else
				cCont := aCont[1] //"Contador 2"
			EndIf
		EndIf
	EndIf

   If !Empty(aMntGarant) .And. Len(aMntGarant[1]) >= 11 //n .And. Len(aMntGarant[n]) >= 11 .And. !Empty(aMntGarant[n,11])
       nLS := Ascan(aMntGarant,{|x| x[11] = n })
       If nLS  > 0
          cLocaliz := aMntGarant[nLS,4]
          cNomLoc  := NGSEEK("TPS",cLocaliz,1,"TPS_NOME")
          nQtde    := aMntGarant[nLS,7]
          nIU := If(!Empty(aMntGarant[nLs,8]),If(aMntGarant[nLS,8] = "D",2,If(aMntGarant[nLS,8] = "S",3,4)),1)
          cUni     := aUni[nIU]
          nQtdeC   := aMntGarant[nLS,9]
          cCont    := If(!Empty(aMntGarant[nLS,10]),If(aMntGarant[nLS,10] = '1',aCont[2],aCont[3]),"           ")
       EndIf
   EndIf

	cLocaliz := If(Empty(cLocaliz),Space(Len(TPY->TPY_LOCGAR)),cLocaliz)

	Define Msdialog oDlg From  000,000 To 280,550 Title STR0055 Pixel //"Garantia"

	@ 1.5,.5 To 3.5,34 LABEL STR0056 OF oDlg //"Localização"

	@ 30,008 Say Oemtoansi(STR0057) Size 47,07 Of oDlg Pixel //"Local"
	@ 30,040 MsGet cLocaliz Picture "@!" Valid NGLOCGAR(cLocaliz) F3 "TPS" Size 38,08 Of oDlg Pixel HASBUTTON
	@ 30,100 MsGet oNomLoc Var cNomLoc Of oDlg Pixel Picture '@!' When .F. Size 90,08

	@ 4.0,.5 To 6.0,34 LABEL STR0058 OF oDlg //"Garantia por Tempo"

	@ 65,008 Say Oemtoansi(STR0059) Size 47,07 Of oDlg Pixel //"Quantidade"
	@ 65,040 MsGet nQtde Size 38,08 Of oDlg Pixel Valid positivo(nQtde) Picture '@E 999,999,999'

	@ 65,100 Say Oemtoansi(STR0060) Size 47,07 Of oDlg Pixel //"Unidade"
	@ 65,132 Combobox cUni Items aUni Size 40,50 OF oDlg Pixel Valid If(!Empty(nQtde),NG400CON(cUni,cCont,1,nQtde),.t.)

	@ 6.5,.5 To 8.5,34 LABEL STR0061 OF oDlg //"Garantia por Contador"

	@ 100,008 Say Oemtoansi(STR0059) Size 47,07 Of oDlg Pixel //"Quantidade"
	@ 100,040 MsGet nQtdeC Size 38,08 Of oDlg Pixel Valid positivo(nQtdeC) Picture '@E 999,999,999' When lTemCG1 .Or. lTemCG2

	@ 100,100 say OemtoAnSi(STR0062) Size 47,07 Of oDlg Pixel //"Tp Contador"
	@ 100,132 Combobox cCont Items aCont Size 40,50 Of oDlg Pixel Valid If(!Empty(nQtdeC),NG400CON(cUni,cCont,2,nQtdeC),.t.) When lTemCG1 .Or. lTemCG2

	Activate Msdialog oDlg On Init EnchoiceBar(oDlg,{||nOpc:=2,If(ValGarant(),oDlg:End(),nOpc:=0)},{||nOpc:=1,oDlg:End()}) Centered
EndIf

If nOpc == 2

	If cUni = STR0050 //"Dia"
	   cUni := "D"
	ElseIf cUni = STR0051 //"Semana"
	   cUni := "S"
	ElseIf cUni = STR0052 //"Mes"
	   cUni := "M"
	Else
	   cUni := " "
	EndIf

	If cCont == STR0053 //"Contador 1"
		cCont := "1"
	ElseIf cCont == STR0054 //"Contador 2"
		cCont := "2"
	Else
		cCont := " "
	EndIf

	cTIPOREG := If(NGPRODESP(cProduto,.F.,"T"), "P", "T")
	nPox     := If (Type("n") = "U",1,n)
    aGarant :=  {   cCodBem  ,; //TPZ_CODBEM
					cProduto ,; //TPZ_CODIGO
					cTipoReg ,; //TPZ_TIPORE
					cLocaliz ,; //TPZ_LOCGAR
					cOrdem   ,; //TPZ_ORDEM
					cPlano   ,; //TPZ_PLANO
					nQtde    ,; //TPZ_QTDGAR
					cUni     ,; //TPZ_UNIGAR
					nQtdeC   ,; //TPZ_QTDCON
                    cCont    ,; //TPZ_CONGAR
                    nPox  }  //Linha do aCOLS
Else
EndIf

Return aGarant

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGD3GARANT³ Autor ³Vitor Emanuel Batista  ³ Data ³10/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Integracao de garantia de insumo em Movimentos Internos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAEST                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs.      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGD3GARANT()
Local aArea := GetArea()
Local lRet  := NGCADICBASE("D3_GARANTI","A","SD3",.F.)
RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³NGPRODALTER³ Autor ³Vitor Emanuel Batista ³ Data ³09/01/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se ha o produto em estoque.Se nao houver, pega    ³±±
±±³          ³ produto alternativo.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cCODBEM - Codigo do Bem da O.S                - obrigatorio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Obs      ³ Ao entrar na funcao, os insumos deverao ja estar no banco. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGPRODALTER(cCODBEM)
Local xv,yv,ip
Local aProdAlter := {}, aSTL := {}, aALTER := {}
Local lProdAlter := NGCADICBASE("TPY_ALTER","D","TPY",.F.)
Local cTAREFA := aBLO[4][nPRO][1]
Local cORDEM  := aBLO[4][nPRO][8]
Local cPLANO  := aBLO[4][nPRO][9]

Local lMMoeda     := NGCADICBASE("TL_MOEDA","A","STL",.F.) // Multi-Moeda
Local aCstMoeda   := {}

If ((nSALDODIS - nQTDCOMP) < 0) .And. lProdAlter
	cTAREFA := cTAREFA+Space(Len(STL->TL_TAREFA)-Len(cTAREFA))
	If NGIFDBSEEK("TPY",cCODBEM+cCODPRO,1) .And. TPY->TPY_ALTER == "1"
			cALTPROD	:= cCODPRO
			nSaldoAlt		:= nSALDODIS
			aALTER		:= {}
			nProdFalt		:= nQTDCOMP

			If nSALDODIS > 0
				nProdFalt -= nSALDODIS
				aProdAlter := {{cCODPRO,nSALDODIS}}
			Else
		  		aProdAlter := {{cCODPRO,0} }
			EndIf

			While .T.
				aAdd(aALTER,cALTPROD)
				If NGIFDBSEEK("SB1",cALTPROD,1) .And.  !Empty(SB1->B1_ALTER)
					cALTPROD := SB1->B1_ALTER
					If aScan(aALTER,{|x| Trim(x) == Trim(cALTPROD)}) == 0
						If NGIFDBSEEK('SB2',cALTPROD+cLOCSTL,1)
//							nSaldoAlt := SaldoSB2(.F.,.T.,dDataBase+3650,.F.)+SB2->B2_SALPEDI+SB2->B2_QACLASS-SB2->B2_QEMPN+AvalQtdPre("SB2",2)
							nSaldoAlt := If(GetNewPar("MV_NGINTER","") == "M",; 			// Integracao por Mensagem Unica
										NGMUStoLvl(cCodPro, cLOCSTL,.T.),;		  		// Atualiza tabela
										SaldoSB2(.F.,.T.,dDataBase+3650,.F.))		// Atualiza tabela SB2
							nSaldoAlt += SB2->B2_SALPEDI+SB2->B2_QACLASS-SB2->B2_QEMPN+AvalQtdPre("SB2",2)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Se produto ja foi bloqueado ou saldo insuficiente             ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nAlt := aScan(aBLO[4],{|x| Trim(x[1])+Trim(x[2]) == Trim(cTAREFA)+Trim(cALTPROD)})+1
							If ( nAlt < nPRO ) .Or. (nSaldoAlt <= 0)
								Loop
							EndIf

							nProdFalt -= nSaldoAlt

							If nProdFalt > 0
								aAdd(aProdAlter,{cALTPROD,nSaldoAlt } )
								Loop
							EndIf

							aAdd(aProdAlter,{cALTPROD,(nSaldoAlt + nProdFalt) } )

							lGETINS := .F.
							If !NGIFDBSEEK("STL",cORDEM+cPLANO+cTAREFA+"P"+cCODPRO,1)
								If cPrograma == "MNTA420" .And. !INCLUI
									lGETINS := .T.
								Else
									Return
								EndIf
							EndIf

							NGIFDICIONA("SX3","STL",1,.F.)
							While !Eof() .And. SX3->X3_ARQUIVO == "STL"
								If (AllTrim(SX3->X3_CONTEXT) <> "V") .And. (Alltrim(SX3->X3_CAMPO) <> "TL_CODIGO")
									If !lGETINS
										aAdd(aSTL, {("STL->"+SX3->X3_CAMPO), &("STL->"+SX3->X3_CAMPO) } )
									EndIf
								EndIf
								NGDBSELSKIP("SX3")
							End

							For ip := 1 to Len(aProdAlter)
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Se quantidade no estoque for  <= 0 pega proximo produto       ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If aProdAlter[ip][2] <= 0
									If (nPOS := aScan(aBLO[4],{|x| Trim(x[1])+Trim(x[2]) == Trim(cTAREFA)+Trim(aProdAlter[ip][1]) } ) ) > 0

									   	If !lGETINS
										   	RecLock("STL",.F.)
										   	STL->TL_CODIGO  := aProdAlter[ip+1][1]
										   	STL->TL_QUANTID := aProdAlter[ip+1][2]

										   	If lMMoeda .And. FindFunction("NGCALCUSMD")
													aCstMoeda     := NGCALCUSMD(aProdAlter[ip+1][1],STL->TL_TIPOREG,;
						                                    											  aProdAlter[ip+1][2],STL->TL_LOCAL,STL->TL_TIPOHOR)
													STL->TL_CUSTO := aCstMoeda[1]
										   		STL->TL_MOEDA := aCstMoeda[2]
										   	Else
										   		STL->TL_CUSTO := NGCALCUSTI(aProdAlter[ip+1][1],STL->TL_TIPOREG,;
						                                    											  aProdAlter[ip+1][2],STL->TL_LOCAL,STL->TL_TIPOHOR)
										     		If lMMoeda
										     			STL->TL_MOEDA := "1"
										     		Endif
										   	Endif

										   	MsUnLock("STL")
									   	Else
 												nTLCOD := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_CODIGO"})
												nTLTAR := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_TAREFA"})
												nTLQUA := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_QUANTID"})
												nTLCUS := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_CUSTO"})
												nMOEDA := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_MOEDA"  })

												If nTLTAR > 0
													nINS   := aScan(aGETINS,{|x| Trim(x[nTLCOD])+Trim(x[nTLTAR]) == Trim(aProdAlter[ip][1])+Trim(cTAREFA) } )
												Else
													nINS   := aScan(aGETINS,{|x| Trim(x[nTLCOD]) == Trim(aProdAlter[ip][1]) } )
												EndIf

												aGETINS[nINS][nTLCOD] := aProdAlter[ip+1][1]
												aGETINS[nINS][nTLQUA] := aProdAlter[ip+1][2]
												If nTLCUS > 0

													If lMMoeda .And. nMOEDA > 0 .And. FindFunction("NGCALCUSMD")
														aCstMoeda := NGCALCUSMD(aProdAlter[ip+1][1],STL->TL_TIPOREG,;
																																		aProdAlter[ip+1][2],STL->TL_LOCAL,STL->TL_TIPOHOR)
														aGETINS[nINS][nTLCUS] := aCstMoeda[1]
											   		aGETINS[nINS][nMOEDA] := aCstMoeda[2]
											   	Else
											   		aGETINS[nINS][nTLCUS] := NGCALCUSTI(aProdAlter[ip+1][1],STL->TL_TIPOREG,;
																																		aProdAlter[ip+1][2],STL->TL_LOCAL,STL->TL_TIPOHOR)
											     		If lMMoeda .And. nMOEDA > 0
											     			aGETINS[nINS][nMOEDA] := "1"
											     		Endif
											   	Endif

												EndIf

									   	EndIf
									   	aBLO[4][nPOS][2] := aProdAlter[ip+1][1] //Codigo
									   	aBLO[4][nPOS][3] := aProdAlter[ip+1][2] //Quantidade
											If nPOS == nPRO //Posicao Atual
												cCODPRO   := cALTPROD
												nSALDODIS := nSaldoAlt
											EndIf
											ip++
									EndIf

								Else
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Se ja existe produto alternativo no STL, altera a quantidade. ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If NGIFDSEEK("STL",cORDEM+cPLANO+cTAREFA+"P"+aProdAlter[ip][1],1)
										If (nPOS := aScan(aBLO[4],{|x| Trim(x[1])+Trim(x[2]) == Trim(cTAREFA)+Trim(aProdAlter[ip][1]) } ))  > 0
											RecLock("STL",.F.)
											STL->TL_QUANTID += aProdAlter[ip][2]


											If lMMoeda .And. FindFunction("NGCALCUSMD")
												aCstMoeda     := NGCALCUSMD(aProdAlter[ip][1],STL->TL_TIPOREG,aProdAlter[ip][2],STL->TL_LOCAL,STL->TL_TIPOHOR)
												STL->TL_CUSTO := aCstMoeda[1]
												STL->TL_MOEDA := aCstMoeda[2]
											Else
												STL->TL_CUSTO := NGCALCUSTI(aProdAlter[ip][1],STL->TL_TIPOREG,aProdAlter[ip][2],STL->TL_LOCAL,STL->TL_TIPOHOR)
												If lMMoeda
													STL->TL_MOEDA := "1"
												Endif
											Endif

											MsUnLock("STL")
											aBLO[4][nPOS][3] += aProdAlter[ip][2]
										EndIf
									Else

									 	If (nPOS := aScan(aBLO[4],{|x| Trim(x[1])+Trim(x[2]) == Trim(cTAREFA)+Trim(aProdAlter[ip][1]) }))   == 0
										 	aAdd(aBLO[4],{})
										 	For yv := 1 to Len(aBLO[4][nPRO])
										 		aAdd(aBLO[4][Len(aBLO[4])], aBLO[4][nPRO][yv])
										 	Next

										 	nPOS := Len(aBLO[4])
										EndIf

										aBLO[4][nPOS][2] := aProdAlter[ip][1] //Codigo
									 	aBLO[4][nPOS][3] := aProdAlter[ip][2] //Quantidade

										If !lGETINS
											RecLock("STL",.T.)
											For xv := 1 to Len(aSTL)
												&(aSTL[xv][1]) := aSTL[xv][2]
											Next

											STL->TL_CODIGO  := aProdAlter[ip][1]
											STL->TL_QUANTID := aProdAlter[ip][2]

											If lMMoeda .And. FindFunction("NGCALCUSMD")
												aCstMoeda     := NGCALCUSMD(aProdAlter[ip][1],STL->TL_TIPOREG,aProdAlter[ip][2],STL->TL_LOCAL,STL->TL_TIPOHOR)
												STL->TL_CUSTO := aCstMoeda[1]
												STL->TL_MOEDA := aCstMoeda[2]
											Else
												STL->TL_CUSTO := NGCALCUSTI(aProdAlter[ip][1],STL->TL_TIPOREG,aProdAlter[ip][2],STL->TL_LOCAL,STL->TL_TIPOHOR)
												If lMMoeda
													STL->TL_MOEDA := "1"
												Endif
											Endif

											MsUnLock("STL")
										Else
											nTLCOD := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_CODIGO"})
											nTLTAR := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_TAREFA"})
											nTLQUA := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_QUANTID"})
											nTLCUS := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_CUSTO"})
											nTLLOC := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_LOCAL"})
											nTLTHR := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_TIPOHOR"})
											nMOEDA := aScan(aHeaIns,{|x| Trim(Upper(x[2])) == "TL_MOEDA"  })
											If nTLTAR > 0
												nINS   := aScan(aGETINS,{|x| Trim(x[nTLCOD])+Trim(x[nTLTAR]) == Trim(aProdAlter[ip][1])+Trim(cTAREFA) } )
											Else
												nINS   := aScan(aGETINS,{|x| Trim(x[nTLCOD]) == Trim(aProdAlter[ip][1]) } )
											EndIf

											If nINS == 0

												If nTLTAR > 0
													nINS   := aScan(aGETINS,{|x| Trim(x[nTLCOD])+Trim(x[nTLTAR]) == Trim(cCODPRO)+Trim(cTAREFA) } )
												Else
													nINS   := aScan(aGETINS,{|x| Trim(x[nTLCOD]) == Trim(cCODPRO) } )
												EndIf

											 	aAdd(aGETINS,{})
											 	For yv := 1 to Len(aGETINS[nINS])
											 		aAdd(aGETINS[Len(aGETINS)], aGETINS[nINS][yv])
											 	Next

											 	nINS := Len(aGETINS)
											EndIf
											aGETINS[nINS][nTLCOD] := aProdAlter[ip][1]
											aGETINS[nINS][nTLQUA] := aProdAlter[ip][2]
											If nTLCUS > 0

												If lMMoeda .And. nMOEDA > 0 .And. FindFunction("NGCALCUSMD")
													aCstMoeda := NGCALCUSMD(aProdAlter[ip][1],"P",aProdAlter[ip][2],;
																					aGETINS[nINS][nTLLOC],aGETINS[nINS][nTLTHR])
													aGETINS[nINS][nTLCUS] := aCstMoeda[1]
										   		aGETINS[nINS][nMOEDA] := aCstMoeda[2]
										   	Else
										   		aGETINS[nINS][nTLCUS] := NGCALCUSTI(aProdAlter[ip][1],"P",aProdAlter[ip][2],;
																					aGETINS[nINS][nTLLOC],aGETINS[nINS][nTLTHR])
										     		If lMMoeda .And. nMOEDA > 0
										     			aGETINS[nINS][nMOEDA] := "1"
										     		Endif
										   	Endif

											EndIf
											NG420CALDF()
										EndIf
									EndIf
								EndIf
							Next
				  		EndIf
					EndIf
				EndIf
				Exit
			End
		EndIf
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValGarant ³ Autor ³Vitor Emanuel Batista  ³ Data ³10/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida dados da janela de Garantia                          |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NGTPZGARAN                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValGarant()
Local nCont,nPosCont

If (Empty(nQtde) .And. !Empty(cUni)) .Or. (Empty(nQtdeC) .And. !Empty(cCont))
	MsgStop(STR0063,STR0037) //"Informe a quantidade da garantia"
	Return .F.
ElseIf (!Empty(nQtde) .And. Empty(cUni)) .Or. (!Empty(nQtdeC) .And. Empty(cCont))
	MsgStop(STR0064,STR0037)//"Informe a unidade da garantia"
	Return .F.
ElseIf (Empty(nQtde) .And. Empty(cUni)) .And. (Empty(nQtdeC) .And. Empty(cCont))
	MsgStop(STR0065,STR0037) //"Informe o tipo de garantia"
	Return .F.
EndIf

If !Empty(nQtdeC) .And. !lTemCG2 .And. cCont = STR0054
   MsgStop(STR0066+" "+Alltrim(STJ->TJ_CODBEM)+" "+STR0067+" "+STR0054,STR0037)
   Return .F.
Endif

If cCont == STR0053 //"Contador 1"
	nCont := 1
	nPosCont := nPosCon
ElseIf cCont == STR0054 //"Contador 2"
	nCont := 2
	nPosCont := nPosCon2
EndIf

NGCONGARAN(cCodBem,cProduto,cLocaliz,nCont,nPosCont)

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGRETESTMOV ³ Autor ³Inacio Luiz Kolling  ³ Data ³29/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Navegacao na estrutura do bem                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGRETCOMPEST                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGRETESTMOV(cCOD)
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGGRVGARAN³ Autor ³ Vitor Emanuel Batista ³ Data ³11/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava a garantia de acordo com a Array em parametro        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aGarant  -> NGTPZGARAN()                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³  Nil                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGGRVGARAN(aGarant,x,cSeqR)
Local cCodBem, cProduto, cTipoReg ,cLocaliz, cOrdem, cPlano, nQtde, cUni, nQtdeC, cCont
cCodBem  := aGarant[x][1]  //TPZ_CODBEM
cProduto := aGarant[x][2]  //TPZ_CODIGO
cTipoReg := aGarant[x][3]  //TPZ_TIPORE
cLocaliz := aGarant[x][4]  //TPZ_LOCGAR
cOrdem   := aGarant[x][5]  //TPZ_ORDEM
cPlano   := aGarant[x][6]  //TPZ_PLANO
nQtde    := aGarant[x][7]  //TPZ_QTDGAR
cUni     := aGarant[x][8]  //TPZ_UNIGAR
nQtdeC   := aGarant[x][9]  //TPZ_QTDCON
cCont    := aGarant[x][10] //TPZ_CONGAR

If !NGIFDBSEEK("TPZ",cCodBem+cTipoReg+cProduto+cLocaliz+cOrdem+cPlano+cSeqR,1,.F.)
	RecLock("TPZ",.t.)
	TPZ->TPZ_FILIAL := xFilial("TPZ")
	TPZ->TPZ_CODBEM := cCodBem
	TPZ->TPZ_TIPORE := cTipoReg
	TPZ->TPZ_CODIGO := cProduto
	TPZ->TPZ_LOCGAR := cLocaliz
	TPZ->TPZ_ORDEM  := cOrdem
	TPZ->TPZ_PLANO  := cPlano
	TPZ->TPZ_SEQREL := cSeqR
	TPZ->TPZ_QTDGAR := nQtde
	TPZ->TPZ_UNIGAR := cUni
	TPZ->TPZ_DTGARA := SD3->D3_EMISSAO
	TPZ->TPZ_CONGAR := cCont
	If NGCADICBASE("TPZ_QTDCON","A","TPZ",.F.)
		TPZ->TPZ_QTDCON := nQtdeC
	EndIf
	MsUnLock("TPZ")
EndIf
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³NGRetSulcoºAutor  ³Wagner S. de Lacerdaº Data ³  03/01/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o sulco do pneu.                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cPneu -> Obrigatorio;                                      º±±
±±º          ³          Indica o pneu a verificar.                        º±±
±±º          ³ dData -> Obrigatorio;                                      º±±
±±º          ³          Indica a data para buscar o sulco.                º±±
±±º          ³          (formato data sistema - DD/MM/AA ou DD/MM/AAAA)   º±±
±±º          ³ cHora -> Obrigatorio;                                      º±±
±±º          ³          Indica a hora para buscar o sulco.                º±±
±±º          ³ lHist -> Opcional;                                         º±±
±±º          ³          Indica se retornara o historico ou o sulco.       º±±
±±º          ³          .T. -> Retorna historico.                         º±±
±±º          ³          .F. -> Retorno o sulco. (Default)                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aSulco -> Vetor com historico de sulcos.                   º±±
±±º          ³ nSulco -> Sulco atual de acordo com a Data e a Hora.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObservacao³ Para utilizar a barra de carregamento, deve-se chamar esta º±±
±±º          ³ funcao atraves de uma outra funcao: Processa().            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ³ xx/xx/xxxx ³                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGRetSulco(cPneu, dData, cHora, lHist)

Local aSulco := {}
Local nSulco := 0, nCont := 0
Local lElse  := .T.
Local uRet

Default lHist := .F.

dbSelectArea("TQS")
dbSetOrder(1)
If dbSeek(xFilial("TQS")+cPneu)
	If DTOS(dData) == DTOS(TQS->TQS_DTMEAT) .And. cHora >= TQS->TQS_HRMEAT
		ProcRegua(1)
		nSulco := TQS->TQS_SULCAT
		lElse  := .F.
		IncProc("Carregando...")
	EndIf
EndIf

If lElse
	dbSelectArea("TQV")
	dbSetOrder(1)
	If dbSeek(xFilial("TQV")+cPneu)
		ProcRegua(LastRec())
		While !Eof() .And. TQV->TQV_FILIAL == xFilial("TQV") .And. TQV->TQV_CODBEM == cPneu
			IncProc("Carregando...")

			aAdd(aSulco, {cPneu, TQV->TQV_DTMEDI, TQV->TQV_HRMEDI, TQV->TQV_SULCO})

			dbSelectArea("TQV")
			dbSkip()
		End
		If Len(aSulco) > 0
			aSort(aSulco, , , {|x,y| DTOS(x[2])+x[3]+cValToChar(x[4]) < DTOS(y[2])+y[3]+cValToChar(y[4]) })

			If !lHist
				ProcRegua(Len(aSulco))
				For nCont := 1 To Len(aSulco)
					IncProc("Calculando...")
					If dData < aSulco[nCont][2]
						Exit
					Else
						If cHora >= aSulco[nCont][3]
							nSulco := aSulco[nCont][4]
						EndIf
					EndIf
				Next nCont
				IncProc("Calculando...")
			EndIf
		EndIf
	EndIf
EndIf

If lHist
	uRet := aClone(aSulco)
Else
	uRet := nSulco
EndIf

Return uRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGTIPSER  ³ Autor ³ Inacio Luiz Kolling   ³ Data ³10/09/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o Tipo do Servico                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGTIPSER(cSERVICO,cTIPO)
Local OldAli  := Alias()
Local nOLDKEY := INDEXORD()
Local cMENSAN := Space(10)
Local lRET    := .T.

If cTIPO == Nil
	cTIPO := 'P'
EndIf

DbSelectArea('ST4')
DbSetOrder(1)
If !DbSeek(xFilial('ST4')+cSERVICO)
	cMENSAN := "SERVNAOEXI"
	lRET    := .F.
Else
    If NGFUNCRPO("NGSERVBLOQ",.F.)
       vRetSer := NGSERVBLOQ(cSERVICO,.F.)
       If !vRetSer[1]
          cMENSAN := "REGBLOQ"
          lRET    := .F.
       EndIf
    EndIf
    If lRET
       DbSelectArea('STE')
       DbSetOrder(1)
       If !DbSeek(xFilial('STE') + ST4->T4_TIPOMAN)
           cMENSAN := "TPSERVNEXI"
           lRET    := .F.
       Else
           If STE->TE_CARACTE <> cTIPO
               If cTIPO = "C" .AND. STE->TE_CARACTE = 'P'
                   cMENSAN := "SERVNAOCOR"
               Else
                   If cTIPO = "P" .AND. STE->TE_CARACTE = 'C'
                       cMENSAN := "NSERVPREVE"
                   EndIf
               EndIf
               lRET    := .F.
               If cTIPO = "C" .AND. STE->TE_CARACTE = 'O'
                   lRET    := .T.
               EndIf
           EndIf
       EndIf
    EndIf
EndIf

If !lRET
	Help(" ",1,cMENSAN)
EndIf
DbSelectArea(OldAli)
DbSetOrder(nOLDKEY)

Return lRET

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGDATHORIF  ³ Autor ³ In cio Luiz Kolling ³ Data ³19/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao de campos data inicio/fim e hora inicio/fim       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGESTVITOB                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGDATHORIF(dVDATAI,cVHORAI,dVDATAF,cVHORAF,nVITEM)
If Empty(dVDATAI) .Or. Empty(dVDATAF) .Or. Empty(cVHORAI) .Or.;
	Alltrim(cVHORAI) = ":" .Or. Empty(cVHORAF) .Or. Alltrim(cVHORAf) = ":"
	MsgInfo(STR0068+chr(13)+STR0069+" "+str(nVITEM,3)+" "+STR0070,STR0002)
	Return .F.
Endif
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} NGATUATF
Atualiza o Centro de Custo do bem no ativo fixo se estiver integrado com
o ativo fixo. Só vai atualizar se o parametro MV_NGMNTAT estiver = 2 ou 3

@param String cCODIMOB: Código do Imobilizado
@param String cCCUSTO: Centro de Custo

@author Elisangela Costa
@since 25/11/2005
@version P11
@return Boolean lRet: ever true
/*/
//---------------------------------------------------------------------
Function NGATUATF(cCODIMOB,cCCUSTO)

	Local lRet       := .T.
	Local dTransf    := CTOD( "  /  /    " )
	Local cBaseATF   := ""
	Local aDadosAuto := {}		// Array com os dados a serem enviados pela MsExecAuto() para gravacao automatica


	Private lMsHelpAuto := .F.	// Determina se as mensagens de help devem ser direcionadas para o arq. de log
	Private lMsErroAuto := .F.	// Determina se houve alguma inconsistência na execucao da rotina

	If GetMv("MV_NGMNTAT") $ "2#3" .And. !Empty(cCODIMOB)

	DbSelectArea("SN1")
	DbSetOrder( 01 ) // N1_FILIAL+N1_CBASE+N1_ITEM
	If DbSeek( xFilial( "SN1" ) + cCODIMOB )

		If SN1->N1_QUANTD == 1

			DbSelectArea("SN3")
			DbSetOrder( 01 ) // N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_SEQ
			If DbSeek( xFilial( "SN3" ) + cCODIMOB)

				//----------------------------------------
				// Processa transferência no Ativo Fixo
				//----------------------------------------

				If AllTrim( SN3->N3_CCUSTO ) != AllTrim( cCCUSTO ) .Or. AllTrim( SN3->N3_CUSTBEM ) != AllTrim( cCCUSTO )

					dTransf  := If ( IsInCallStack( "MNTA470" ),M->TPN_DTINIC,dDataBase ) // Data da Transferência
					cBaseATF := SubStr( AllTrim( cCODIMOB ),1,Len(  cCODIMOB  ) - TamSX3("N3_ITEM")[1] )

					aDadosAuto:= {	{ "N3_FILIAL"  ,xFilial( "SN3" ) ,Nil },;	// Codigo base do ativo
									{ "N3_CBASE"   ,cBaseATF         ,Nil },;	// Codigo base do ativo
									{ "N3_ITEM"    ,SN3->N3_ITEM     ,Nil },;	// Item sequencials do codigo bas do ativo
									{ "N4_DATA"    ,dTransf          ,Nil },;	// Data de aquisicao do ativo
									{ "N3_CCUSTO"  ,cCCUSTO		     ,Nil },;	// Centro de Custo de Despesa
									{ "N3_CUSTBEM" ,cCCUSTO		     ,Nil },;	// Centro de Custo da Conta do Bem
									{ "N3_CCCORR"  ,cCCUSTO		     ,Nil },;	// Centro Custo Correcao Monetaria
									{ "N3_CCDESP"  ,cCCUSTO		     ,Nil },;	// Centro Custo Despesa Depreciacao
									{ "N3_CCCDEP"  ,cCCUSTO		     ,Nil },;	// Centro Custo Despesa Acumulada
									{ "N3_CCCDES"  ,cCCUSTO		     ,Nil },; // Centro Custo Correcao Depreciacao
									{ "N1_GRUPO"   ,SN1->N1_GRUPO    ,Nil },; // Código do Grupo do Bem
									{ "N1_LOCAL"   ,SN1->N1_LOCAL    ,Nil },; // Numero da NF
									{ "N1_TAXAPAD" ,SN1->N1_TAXAPAD  ,Nil },; // Codigo da Taxa Padrao
									{ "N3_CCORREC" ,SN3->N3_CCORREC  ,Nil },;
									{ "N3_CDESP"   ,SN3->N3_CDESP    ,Nil },;
									{ "N3_CDEPREC" ,SN3->N3_CDEPREC  ,Nil },;
									{ "N3_SUBCTA"  ,SN3->N3_SUBCTA   ,Nil },;
									{ "N3_SUBCCON" ,SN3->N3_SUBCCON  ,Nil },;
									{ "N3_SUBCDEP" ,SN3->N3_SUBCDEP  ,Nil },;
									{ "N3_SUBCCDE" ,SN3->N3_SUBCCDE  ,Nil },;
									{ "N3_SUBCDES" ,SN3->N3_SUBCDES  ,Nil },;
									{ "N3_SUBCCOR" ,SN3->N3_SUBCCOR  ,Nil },;
									{ "N3_CLVL"    ,SN3->N3_CLVL     ,Nil },;
									{ "N3_CLVLCON" ,SN3->N3_CLVLCON  ,Nil },;
									{ "N3_CLVLDEP" ,SN3->N3_CLVLDEP  ,Nil },;
									{ "N3_CLVLCDE" ,SN3->N3_CLVLCDE  ,Nil },;
									{ "N3_CLVLDES" ,SN3->N3_CLVLDES  ,Nil },;
									{ "N3_CLVLCOR" ,SN3->N3_CLVLCOR  ,Nil } }

						If !Empty(SN1->N1_TAXAPAD)
							aAdd(aDadosAuto,{ "N1_TAXAPAD" ,SN1->N1_TAXAPAD  ,Nil })
						EndIf

						MSExecAuto( { |x,y,z| AtfA060( x,y,z ) },aDadosAuto,4 )

						If lMsErroAuto //Se ocorrer inconsistência junto a transferência do C.C e C.T.
							MostraErro() //Executa o log do erro.
							lRet := .F. //Retorna Falso.
						EndIf

					EndIf

				EndIf
			EndIf
		EndIf

	EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNTANCOP  ³ Autor ³Inacio Luiz Kolling    ³ Data ³05/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta e/ou refaz o getdados                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTACOP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTANCOP(oGet)
Local xn := 0, aColOd := Aclone(aCOLS)
aCols  := {}

If nCopias <=0
   MsgInfo(STR0071,STR0002)  //"Informe o numero de copias." # "NAO CONFORMIDADE"
   Return .F.
EndIf

For xn := 1 To nCopias
   If xn <= Len(aColOd)
      Aadd(aCols,{xn,aColOd[xn,nDaHe],aColOd[xn,Len(aColOd[xn])]})
   Else
      Aadd(aCols,{xn,stj->tj_dtmpini,.f.})
   EndIf
Next xn
oGet:FORCEREFRE()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ShowF4MNT³ Autor ³ Elisangela Costa      ³ Data ³ 11/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada da funcao F4LOTE                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ShowF4MNT()
Local cCampo:=AllTrim(Upper(ReadVar()))

If cCampo == "M->TL_LOCALIZ" .Or. cCampo == "M->TL_NUMSERI"
	F4MNTLOCAL()
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGSERBLOQ   ³ Autor ³ Inacio Luiz Kolling   ³ Data ³24/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o registro do servico esta bloqueado para uso     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCampo - Campo                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³DICIONARIO DE DADOS                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGSERVBLOQ(cServi,lSaida)
Local vMenBlq := {.T.,Space(1)}, lTela := If(lSaida = Nil,.t.,lSaida)
If NGCADICBASE("T4_MSBLQL","D","ST4",.F.)
   If NGIFDBSEEK("ST4",cServi,1) .And. ST4->T4_MSBLQL = "1"
      If lTela
         Help(" ",1,"REGBLOQ",,STR0078,3,1)
      EndIf
      vMenBlq := {.F.,"REGBLOQ"}
   EndIf
EndIf
Return If(lTela,vMenBlq[1],vMenBlq)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGX3PV      ³ Autor ³ Inacio Luiz Kolling   ³ Data ³24/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Formatacao da picture do campo. A principio CNPJ/CPF          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCampo - Campo                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³DICIONARIO DE DADOS                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGX3PV(cCampo)
Local aOldArea := GetArea()
Local cRetPict := NGSEEKDIC("SX3",cCampo,2,'X3_PICTURE')
If cCampo = "TQF_CNPJ" .Or. cCampo = "TQN_CNPJ"
   If cCampo = "TQF_CNPJ"
      cChaveAP := M->TQF_CODIGO+M->TQF_LOJA
   ElseIf cCampo = "TQN_CNPJ"
      cChaveAP := M->TQN_POSTO+M->TQN_LOJA
   EndIf
   NGIFDBSEEK("SA2",cChaveAP,1)
   cRetPict := Picpes(SA2->A2_TIPO)
EndIf
RestArea(aOldArea)
Return cRetPict

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGRESPETAEX³ Autor ³ Inacio Luiz Kolling   ³ Data ³05/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica obriga a resposta das etapas e executante           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cNumOrde - Numero da ordem de servico          - Obrigatorio ³±±
±±³          ³lTipoSai - Tipo de saida returno               - Nao Obrig.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.f.,.t.  - Para lTipoSai = .t. <> Vetor {.t. ou .f.,Mensa}   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGRESPETAEX(cNumOrde,lTipoSai)
LocaL vRet := {.t.,"   "},lSait := If(lTipoSai = Nil,.t.,lTipoSai)
Local aArA := GetArea()
If NGIFDBSEEK("SX6","MV_NGETAEX",1)
   If NGRETPARSX6("MV_NGETAEX","1")
      If NGIFDBSEEK("STQ",cNumOrde,1)
         While !Eof() .And. stq->tq_filial = Xfilial("STQ") .And.;
            stq->tq_ordem = cNumOrde
            If Empty(stq->tq_ok) .Or. (!Empty(stq->tq_ok) .And. Empty(stq->tq_codfunc))
               vRet := {.f.,STR0079}
               Exit
            Endif
            Dbskip()
         End
         If lSait .And. !vRet[1]
            MsgInfo(vRet[2]+" "+cNumOrde,STR0002)
         Endif
      Endif
   Endif
Endif
RestArea(aArA)

Return If(lSait,vRet[1],vRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NOMINSBRW ³ Autor ³ Inacio Luiz Kolling   ³ Data ³ 29/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra o nome do insumo no BROWSE                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NOMINSBRW(cTIPREG, cCODIGO)
Local cOLDALI := ALIAS(), cRet := Space(20)

If cTIPREG == 'E'      // especialista
   ST0->(DbSeek(xFilial("ST0")+Trim(cCODIGO)))
   cRET := st0->t0_nome
Elseif cTIPREG == 'M'  // funcionario
   ST1->(DbSeek(xFilial("ST1")+Trim(cCODIGO)))
   cRET := st1->t1_nome
Elseif cTIPREG == 'P' // produto
   SB1->(DbSeek(xFilial("SB1")+Trim(cCODIGO)))
   cRET := sb1->b1_desc
Elseif cTIPREG == 'F' // ferramenta
   SH4->(DbSeek(xFilial("SH4")+Trim(cCODIGO)))
   cRET := sh4->h4_descri
Elseif cTIPREG == 'T' // terceiro
   SA2->(DbSeek(xFilial("SA2")+Trim(cCODIGO)))
   cRET := sa2->a2_nome
Endif
dbSelectArea(cOLDALI)
return cRET




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGINTESTORG³ Autor ³In cio Luiz Kolling    ³ Data ³30/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se tem estrutura organizacional (Bem/Localizacao)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.T. ou .F.                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGINTESTORG()
Local lTEMINTO := .F. ,nQTDREG := 0
DbSelectArea("TAF")
Dbsetorder(6)
If Dbseek(xFILIAL("TAF")+"X")
   While !Eof() .And. taf->taf_filial = xFILIAL("TAF");
      .And. taf->taf_modmnt = "X"
      If taf->taf_indcon $"12"
         nQTDREG += 1
         If nQTDREG >= 2
            lTEMINTO := .T.
            Exit
         Endif
      Endif
      Dbskip()
   End
Endif
Return lTEMINTO

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCHKCODORG³ Autor ³In cio Luiz Kolling    ³ Data ³30/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o codigo do retorna e valido (Bem/Localizacao)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVCHAVEOG - Chave primaria do est.org. (TAF) - Obrigat¢rio   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.T. ou .F.                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCHKCODORG(cVCHAVEOG)
Local lRETOROG := .T.
DbSelectArea("TAF")
Dbsetorder(2)
If Dbseek(xFILIAL("TAF")+cVCHAVEOG)
   If taf->taf_indcon $"12"

      If cARQUISAI = "STJ"
         M->TJ_TIPOOS := If(taf->taf_indcon = "2","L","B")
      ElseIf cARQUISAI = "TQB"
         M->TQB_TIPOSS := If(taf->taf_indcon = "2","L","B")
      ElseIf cARQUISAI = "XXX"
         cTIPOSS  := If(taf->taf_indcon = "2","L","B")
      Endif

   Else
      MsgInfo(STR0080+chr(13)+chr(10)+STR0081+STR0082,STR0002)
      lRETOROG := .F.
   Endif
Endif
Return lRETOROG

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGTAFMNT    ³ Autor ³ Inacio Luiz Kolling   ³ Data ³17/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia de consulta especial (F3) estrutura organizacio- ³±±
±±³          ³nal                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION NGTAFMNT(cCAMLEI, lSkipF11)
Local cAlias := Alias()
Local nITEM := 0
Local aAreaTa := GetArea()
Private lTEMFACI  := NGINTESTORG()
vCAMPOS := Space(16)

If Type("cARQUISAI") = "U"
   cARQUISAI := "STJ"
EndIf

If Type("oEnchoice") = "U" .And. Type("oEncSS") != "U"
   oEnchoice := oEncSS
EndIf

If Readvar() = cCAMLEI
   If !lTEMFACI
      MsgInfo(STR0083+" SIGAMNT",STR0002)
   Else
      lAHEADER := .F.
      If type("aHeader") = "A"
         aHAEDOLD := Aclone(aHeader)
         lAHEADER := .T.
      Endif

      aINTESOG := SGESTMOD(4)

      If Len(aINTESOG) = 0
         If lAHEADER
            aHeader := Aclone(aHAEDOLD)
         Endif
         RestArea(aAreaTa)
         Return .f.
      Endif

      If aINTESOG[1,1]
         If INCLUI .Or. ALTERA
            If !NGCHKCODORG(aINTESOG[1,2])
               If lAHEADER
                  aHeader := Aclone(aHAEDOLD)
               Endif
               RestArea(aAreaTa)
               Return .f.
            Endif
            If cARQUISAI = "STJ"
               M->TJ_CODBEM := If(taf->taf_indcon = "2",taf->taf_codniv+Space(16-3),taf->taf_codcon)
               M->TJ_TIPOOS := If(taf->taf_indcon = "2","L","B")
               vCAMPOS := M->TJ_CODBEM
               nITEM := Ascan(oENCHOICE:aGETS,{|X| "TJ_SERVICO" $X})
            ElseIf cARQUISAI = "TQB"
               M->TQB_CODBEM := If(taf->taf_indcon = "2",taf->taf_codniv+Space(16-3),taf->taf_codcon)
               M->TQB_TIPOSS := If(taf->taf_indcon = "2","L","B")
               vCAMPOS :=  M->TQB_CODBEM
               nITEM := Ascan(oENCHOICE:aGETS,{|X| "TQB_CCUSTO" $X})

               If !NG280BEMLOC(M->TQB_TIPOSS)
                  If lAHEADER
                     aHeader := Aclone(aHAEDOLD)
                  Endif
                  RestArea(aAreaTa)
                  Return .f.
               Endif
            ElseIf cARQUISAI = "XXX"
               cBEMSOLI := If(taf->taf_indcon = "2",taf->taf_codniv+Space(16-3),taf->taf_codcon)
               cTIPOSS  := If(taf->taf_indcon = "2","L","B")
               vCAMPOS  := cBEMSOLI
               oDLGA:SETFOCUS(oSERVICO)
               If !NG290BEMLOC(cTIPOSS)
                  If lAHEADER
                     aHeader := Aclone(aHAEDOLD)
                  Endif
                  RestArea(aAreaTa)
                  Return .f.
               Endif
            Endif
            If nITEM > 0
               oOBSTJ := oENCHOICE:aENTRYCTRLS[nITEM]
               oOBSTJ:SETFOCUS(oOBSTJ)
            Endif
         Endif
      Endif
      If lAHEADER
         aHeader := Aclone(aHAEDOLD)
      Endif
   Endif
Else
	If lSkipF11 = .T.
		Return
	EndiF

	//Validacao de MultiEmpresa para F3 nao se perder
	If cAlias = "STJ" .And. M->TJ_TIPOOS = "M"
		&(ReadVar()) := Space(Len(ReadVar()))
	EndIf

   lCONDP := CONPAD1(NIL,NIL,NIL,"ST9",NIL,NIL,.F.)
   If lCONDP
      If cARQUISAI = "STJ"
         M->TJ_CODBEM := st9->t9_codbem
         vCAMPOS :=  M->TJ_CODBEM
         M->TJ_TIPOOS := "B"
      Else
         M->TQB_CODBEM := st9->t9_codbem
         M->TQB_TIPOSS := "B"
         vCAMPOS :=  M->TQB_CODBEM

         Dbselectarea("ST9")
         Dbsetorder(1)
         Dbseek(xFILIAL("ST9")+M->TQB_CODBEM)
         M->TQB_NOMBEM  := ST9->T9_NOME
         M->TQB_CCUSTO  := ST9->T9_CCUSTO
         M->TQB_NOMCUS  := NGSEEK("CTT",M->TQB_CCUSTO,1,"CTT_DESC01")
         M->TQB_LOCALI  := ST9->T9_LOCAL
         M->TQB_NOMLOC  := NGSEEK("TPS",M->TQB_LOCALI,1,"TPS_NOME")
         M->TQB_CENTRA  := ST9->T9_CENTRAB
         M->TQB_NOMCTR  := NGSEEK("SHB",M->TQB_CENTRA,1,"HB_NOME")

         If Type("cPROGRAMA") <> "U"
            If cPROGRAMA <> "MNTA290" .And. cPROGRAMA <> "MNTA295"
               nITEM := Ascan(oENCHOICE:aGETS,{|X| "TQB_CCUSTO" $X})
               If nITEM > 0
                  oOBSTJ := oENCHOICE:aENTRYCTRLS[nITEM]
                  oOBSTJ:SETFOCUS(oOBSTJ)
               Endif
            EndIf
         Else
            nITEM := Ascan(oENCHOICE:aGETS,{|X| "TQB_CCUSTO" $X})
            If nITEM > 0
               oOBSTJ := oENCHOICE:aENTRYCTRLS[nITEM]
               oOBSTJ:SETFOCUS(oOBSTJ)
            Endif
         EndIf

      Endif
      lREFRESH := .T.
   Endif
Endif
RestArea(aAreaTa)
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGEMPUSFRT³ Autor ³ Felipe N. Welter      ³ Data ³  30/03/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a empresa informada utiliza frotas                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³1.cEmp - Empresa para verificar                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T./.F. - Se a empresa utiliza Gestao de Frotas ou nao        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGEMPUSFRT(cEmp)

Local lRet := .F.

If cEMP <> NIL
	If NGABRESX("SX6",cEmp) .And. NGABRESX("SIX",cEmp) .And. NGABRESX("SX2",cEmp) .And. NGABRESX("SX3",cEmp)
		lRet := NGVERUTFR()
		NGABRESX("SX6",cEmpAnt) //NGRETPARSX6
		NGABRESX("SIX",cEmpAnt) //NGCADICBASE e NGRETORDEM
		NGABRESX("SX2",cEmpAnt) //NGCADICBASE
		NGABRESX("SX3",cEmpAnt) //NGCADICBASE
	EndIf
Else
	lRet := NGVERUTFR()
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ NGCOROSLENGBAutor ³Inácio Luiz Kolling  ³ Data ³ 17/03/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Define a cor da legenda da ordem de servico                 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cChaveA  -> Chave de acesso Nao obrigatório                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³vRetCor  - Vetor com a cor da legenda                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCOROSLENG(cChaveA)
Local aAreaCT := GetArea() ,vRetCor := {0,"BR_PRETO"}
If cChaveA <> Nil
   NGIFDBSEEK("STJ",cChaveA,1,.F.)
EndIf
If !Empty(STJ->TJ_TIPORET) .and. STJ->TJ_DTMPFIM >= dDataBase
   vRetCor := {1,"BR_VERDE"}
ElseIf Empty(STJ->TJ_TIPORET) .and. STJ->TJ_DTMPFIM >= dDataBase
   vRetCor := {2,"BR_VERMELHO"}
ElseIf Empty(STJ->TJ_TIPORET) .and. STJ->TJ_DTMPFIM < dDataBase
	vRetCor := {3,"BR_AMARELO"}
ElseIf !Empty(STJ->TJ_TIPORET) .and. STJ->TJ_DTMPFIM < dDataBase
	vRetCor := {4,"BR_AZUL"}
Endif
RestArea(aAreaCT)
Return vRetCor

//---------------------------------------------------------------------
/*{Protheus.doc} NgEmailWF
Função generica para verificar os e-mails cadastrado na tabela TKS
para enviar o workflow

@return cEmails

@param cTipWf - Tipo do Wokflow	1 = Oficina
									2 = Pneus
									3 = Multas
									4 = Sinistros
									5 = Documentos
									6 = Todos

@author Tainã Alberto Cardoso
@since 18/03/2014
@version 1.0
//---------------------------------------------------------------------
*/
Function NgEmailWF(cTipWf,cProgWf)

	Local aArea := GetArea()
	Local cEmails := ""

	Default cTipWf := "6"

	dbSelectArea("TSK")
	dbSetOrder(2) //TSK_FILMS+TSK_PROCES
	If dbSeek(xFilial("TSK")+cTipWf) .Or. dbSeek(xFilial("ST1")+cTipWf)
		While !Eof() .And. (xFilial("TSK") == TSK->TSK_FILMS .Or. xFilial("ST1") == TSK->TSK_FILMS) .And. cTipWf == TSK->TSK_PROCES
			//Verifica se o Workflow esta contido para enviar para o usuario
			If !Empty(Alltrim(TSK->TSK_EMAIL)) .And. !(Alltrim(TSK->TSK_EMAIL) $ cEmails)  
				If cProgWf $ MSMM(TSK->TSK_LISTWF,,,,3)
					cEmails += Lower(AllTrim(TSK->TSK_EMAIL)) + ";" //Este campo é virtual, não sendo possível utilizar o mesmo
				EndIf
			Else
				dbSelectArea("ST1")
				dbSetOrder(01)
				//Verifica se o funcionário está cadastrado
				If Dbseek(xfilial("ST1")+TSK->TSK_CODFUN)
					//Seleciona o E-mail do funcionário
					If !Empty(Alltrim(ST1->T1_EMAIL)) .And. !(Alltrim(ST1->T1_EMAIL) $ cEmails)
						If cProgWf $ MSMM(TSK->TSK_LISTWF,,,,3)
							cEmails += Lower(AllTrim(ST1->T1_EMAIL)) + ";" 
						EndIf
					EndIf
				EndIf
			EndIf

			dbSelectArea("TSK")
			dbSkip()
		End
	EndIf

	//Verifica todos os e-mail que estão no grupo Todos
	dbSelectArea("TSK")
	dbSetOrder(2) //TSK_FILMS+TSK_PROCES
	If dbSeek(xFilial("TSK")+"6") .Or. dbSeek(xFilial("ST1")+"6")
		While !Eof() .And. (xFilial("TSK") == TSK->TSK_FILMS .Or. xFilial("ST1") == TSK->TSK_FILMS) .And. "6" == TSK->TSK_PROCES
			//Verifica se o Workflow esta contido para enviar para o usuario
			If !Empty(Alltrim(TSK->TSK_EMAIL)) .And. !(Alltrim(TSK->TSK_EMAIL) $ cEmails) 
				If cProgWf $ MSMM(TSK->TSK_LISTWF,,,,3)
					cEmails += Lower(Alltrim(TSK->TSK_EMAIL)) + ";" //Este campo é virtual, não sendo possível utilizar o mesmo
				EndIf
			Else
				DbSelectArea("ST1")
				DbSetOrder(01)
				//Verifica se o funcionário está cadastrado
				If Dbseek(xfilial("ST1")+TSK->TSK_CODFUN)
					//Seleciona o E-mail do funcionário
					If !Empty(Alltrim(ST1->T1_EMAIL)) .And. !(Alltrim(ST1->T1_EMAIL) $ cEmails)
						If cProgWf $ MSMM(TSK->TSK_LISTWF,,,,3)
							cEmails += Lower(AllTrim(ST1->T1_EMAIL)) + ";" 
						EndIf
					EndIf
				EndIf
			EndIf

	
			dbSelectArea("TSK")
			dbSkip()
		End
	EndIf
	RestArea(aArea)

Return cEmails

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGVALPLACA³ Autor ³Inacio Luiz Kolling    ³ Data ³11/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consistencia da placa do veiculo                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cPlaca  - Codigo da placa                      - Obrigatorio³±±
±±³          ³lMost   - Mostar mensagem na tela              - Nao Obrig. ³±±
±±³          ³cFilRet - Retorno da filial do Bem             - Nao Obrig. ³±±
±±³          ³cBemRet - Retorno do codigo do Bem             - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO e DICIONARIO                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGVALPLACA(cPlaca,lMosR,cFilRet,cBemRet)
Local lRetPl  := .T.,lAtivo := .F.,cMensaP := Space(1)
Local aAreaPl := GetArea(),lMosT := If(lMosR = Nil,.t.,lMosR)
Local lMultEmp:= (GetNewPar("MV_NGMULEM","N") == "S")
Local cEmpTTM := "", cOldEmp := cEmpAnt

If lMultEmp
	cEmpTTM := NGFILEMPRO(,cPlaca)[1]//Empresa que o bem esta cadastrado
	If !Empty(cEmpTTM)
		NGPrepTBL({{"ST9",01}},cEmpTTM)
	Endif
Endif

DbSelectArea("ST9")
DbSetOrder(14)
If !DbSeek(cPlaca)
   cMensaP := STR0084
Else
   While !Eof() .and. ST9->T9_PLACA == cPlaca
      If ST9->T9_SITBEM = 'A'
         lATIVO := .T.
         If cFilRet <> Nil
            &cFilRet := ST9->T9_FILIAL
         Endif
         If cBemRet <> Nil
            &cBemRet := ST9->T9_CODBEM
         Endif
         Exit
      EndIf
      DbSkip()
   End
Endif

If Empty(cMensaP)
   If !lATIVO
      cMensaP := STR0085
   EndIf
EndIf

If !Empty(cMensaP) .And. lMosT
   MsgInfo(cMensaP,STR0002)
   lRetPl := .f.
Endif

If lMultEmp .and. !Empty(cEmpTTM)
	NGPrepTBL({{"ST9",01}},cOldEmp)
Endif

RestArea(aAreaPl)
Return lRetPl

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGPROXABAST³ Autor ³Inacio Luiz Kolling    ³ Data ³25/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Proxima numeracao do abastecimento da filial                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cFilPar - Codigo da filial                 - Nao Obrigatorio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³cProxAb - Numero do proximo abastecimento da filial          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGPROXABAST(cFilPar)
Local aAreaPA := GetArea()
Local cFilAbs := NGTROCAFILI("TQN",cFilPar)
Local cProxAb := Replicate('0',Len(TQN->TQN_NABAST))
Local cMaxMAb := Replicate('Z',Len(TQN->TQN_NABAST))

DbSelectArea('TQN')
DbSetOrder(4)
DbSeeK(cFilAbs+cMaxMAb,.T.)
If Eof()
   DbSkip(-1)
   If !Bof() .And. TQN->TQN_FILIAL = cFilAbs
      cProxAb := TQN->TQN_NABAST
   Endif
Else
   If TQN->TQN_FILIAL = cFilAbs
      cProxAb := TQN->TQN_NABAST
   Else
      DbSkip(-1)
      If !Bof() .And. TQN->TQN_FILIAL = cFilAbs
         cProxAb := TQN->TQN_NABAST
      Endif
   Endif
EndIf

RestArea(aAreaPA)
Return cProxAb

//----------------------------------------------------------------
/*/{Protheus.doc} GetSXENG()
Obtem número sequencial do arquivo de semáforo

@author Thiago Olis Machado
@since	23/03/2007
/*/
//----------------------------------------------------------------
Function GetSXENG(cAlias, cCpoSx8, cAliasSX8, nOrdem, cFilSXE)

	Local cRet, nSize, lFound, nExist, nHdl, aCampos

	Local cSavAlias	:= Alias()

	Local nRegX6		:= SX6->( Recno() )

	Local lNetErr		:= .T.

	Local nTrys		:= 0
	Local nTimes		:= 0
	Local nSizeFil	:= 2

	If __lSemServer == Nil
		If GetCountLicense()
			__lSemServer :=  ( LS_GetLicense(10000) >= 0)
		Else
			__lSemServer := .F.
		Endif
	Endif

	If __lSemServer
		If !__lCleaned

			fErase("SXE.DBF")
			fErase("SXF.DBF")

			__lCleaned := .T.
		EndIf

		Return GetLSNum(cAlias, cCpoSx8, cAliasSX8, nOrdem)
	Endif

	//Atualiza o conteúdo da filial
	If FindFunction("FWSizeFilial")
		nSizeFil := FWSizeFilial()
	EndIf

	Default __lFirstXE := .T.

	If __lFirstXE

		__lFirstXE := .F.

		If !File("SXE" + GetDBExtension()) .Or. ! File( "SXF" + GetDBExtension() )
			nTrys := 0

			While !LockByName("SOEUSXE")

				Inkey(5)

				nTrys++

				If nTrys > 20
					Final("Probs.Criacao SOEUSXE")
				EndIf
			EndDo

			If ! File( 'SXE' + GetDBExtension() )
				aCampos := {}

				aAdd(aCampos, {"XE_FILIAL", "C",48 + nSizeFil, 0})
				aAdd(aCampos, {"XE_ALIAS", "C", 3, 0})
				aAdd(aCampos, {"XE_TAMANHO", "N", 2, 0})
				aAdd(aCampos, {"XE_NUMERO", "C", 20, 0})

				dbCreate("SXE", aCampos, __LocalDriver)

				If NetErr()
					Final("Probs.Criacao SXE")
				EndIf
			EndIf

			If !File( 'SXF' + GetDBExtension() )
				aCampos := {}

				aAdd(aCampos,{"XF_FILIAL", "C", 48 + nSizeFil, 0})
				aAdd(aCampos,{"XF_ALIAS", "C", 3, 0})
				aAdd(aCampos,{"XF_TAMANHO", "N", 2, 0})
				aAdd(aCampos,{"XF_NUMERO", "C", 20, 0})

				dbCreate("SXF", aCampos, __LocalDriver)

				If NetErr()
					Final("Probs.Criacao SXF")
				EndIf
			EndIf

			UnLockByName("SOEUSXE")
			dbCommitAll()
		EndIf
	EndIf

	If Select("SXE") <= 0
		USE SXE ALIAS SXE SHARED NEW VIA __LocalDriver
		If NetErr()
			Final("Probs.Abertura SXE")
		EndIf

		USE SXF ALIAS SXF SHARED NEW VIA __LocalDriver
		If NetErr()
			Final("Probs.Abertura SXF")
		EndIf
	EndIf

	nOrdem := IIf(nOrdem == Nil, 1, nOrdem)

	If cAliasSX8 == Nil
		cAliasSx8  :=   PadR(cFilSXE + x2path(cAlias), 48 + nSizeFil)
	Else
		cAliasSx8  :=   PadR(cAliasSx8, 48 + nSizeFil)
	EndIf

	dbSelectArea("SXF") //Olhar as Sobras
	dbGoTop()
	lFound := .F.
	While !EoF()  //.and. (X8_FILIAL+X8_ALIAS+X8_STATUS) == (cAliasSx8+cAlias+"0")
		If XF_FILIAL + XF_ALIAS != cAliasSX8 + cAlias
			dbSkip()
			Loop
		EndIf

		IF aScan(aSx8, {|x| x[1] == SXF->( Recno() )}) > 0
			dbSkip()
			Loop
		Endif

		If MSRLock( Recno() )

			dbCommit()
			dbGoto( Recno() )
			If MsRLock( Recno() )     //Nao Mexer Wilson
				dbGoTo( Recno() )       //Nao Mexer Wilson
				If !Deleted()
					lFound  := .T.
					cRet            := SubStr(XF_NUMERO, 1, XF_TAMANHO)
					Exit
				Else
					MSRUnlock( Recno() )
				EndIf
			Else
				MsRUnlock( Recno() )
			Endif
		EndIf

		dbSelectArea("SXF")
		dbSkip()
	EndDo

	If !lFound
		dbSelectArea("SXE") //Olhar o Proximo
		dbGoTop()
		While !Eof()
			If XE_FILIAL + XE_ALIAS == cAliasSX8 + cAlias
				Exit
			EndIf

			dbSelectArea("SXE")
			dbSkip()
		EndDo

		If EoF()
			CriaSXE(cAlias, cCpoSx8, cAliasSx8, nOrdem)
			dbSelectArea("SXE")
			dbCommit()
		EndIf

		nTrys := 0

		While .T.
			dbGoTo( Recno() )

			If MSRLock(Recno())
				dbCommit()
				dbGoTo( Recno() )

				If MsRLock(RecNo())   //Nao Mexer (Wilson)
					Exit
				EndIf
			EndIf

			nTrys++

			Sleep(15 * nTrys)

			If nTrys > 50
				Final("Nao Consegui SXE")
			EndIf
		EndDo

		cRet	:= SubStr(XE_NUMERO, 1, XE_TAMANHO)
		nSize	:= XE_TAMANHO

		If ( cAlias == 'CPR' ) .And. ( cRet == 'ZZZZ' )
			Replace XE_NUMERO WITH '0001'
		Else
			Replace XE_NUMERO WITH SOMA1( Substr(XE_NUMERO, 1, XE_TAMANHO) )
		EndIf

		dbCommit()

		MsRUnLock( Recno() )

		dbCommit()

		While lNetErr

			dbSelectArea("SXF")

			Set DELE OFF

			dbGoTop()
			While !Eof()
				If Deleted()
					Exit
				EndIf

				dbSelectArea("SXF")
				dbSkip()
			EndDo

			If Eof()
				dbAppEnd(.F.)
				lNetErr := NetErr()
			Else
				If ( MsrLock(RecNo()) )
					dbCommit()
					dbGoto(Recno())
					IF MsRLock(Recno())
						If !Deleted()
							MsRUnlock(RecNo())
							Loop
						EndIf
					Else
						MsRUnLock(Recno())
						Loop
					Endif
				Else
					Loop
				EndIf

				lNetErr := .F.
			EndIf

			Set DELE ON

			nTimes ++

			If nTimes > 20
				If NetCancel()
					Final( OemToAnsi("PROBS.GRV.SXF") ) //"Problema de GRAVACAO NO SX8"
				Else
					nTimes := 0
				EndIf
			EndIf

			If ( lNetErr )
				Inkey( nTimes/24 )
			EndIf
		EndDo

		dbSelectArea("SXF")
		MSRLock( Recno() )
		dbReCall()

		Replace XF_FILIAL		With cAliasSx8
		Replace XF_ALIAS		With cAlias
		Replace XF_TAMANHO	With nSize
		Replace XF_NUMERO		With cRet

		dbCommit()
	EndIf

	__lSX8 := .t.

	aAdd(aSx8, {SXF->(Recno()), "E", cCpoSX8, cAlias})

	If !Empty(cSavAlias)
		dbSelectArea(cSavAlias)
	EndIf

Return cRet

//----------------------------------------------------------------
/*/{Protheus.doc} GetLSNum()
Função não definida.

@author Anonymous
@since	XX/XX/XXXX
/*/
//----------------------------------------------------------------
Static Function GetLSNum(cAlias, cCpoSx8, cAliasSX8, nOrdem, cFilSXE)

	Local cRet, nRet
	Local nSizeFil := 2

	Local __SpecialKey	:= IIf (Type("SpecialKey") == Nil, Upper(GetSrvProfString("SpecialKey")), "")
	Local __aKeys		:= {}

	nOrdem := IIf(nOrdem == Nil, 1, nOrdem)

	//Atualiza o conteúdo da filial
	If FindFunction("FWSizeFilial")
		nSizeFil := FWSizeFilial()
	EndIf

	If cAliasSX8 == Nil
		cAliasSx8  :=   PadR(cFilSXE + Upper( X2Path(cAlias) ),48 + nSizeFil)
	Else
		cAliasSx8  :=   Upper( Padr(cAliasSx8, 48 + nSizeFil) )
	EndIf

	cRet := LS_GetNum(__SpecialKey + cAliasSX8 + cAlias)

	If ( Empty(cRet) )
		cRet := CriaSXE(cAlias, cCpoSX8, cAliasSX8, nOrdem, .T.)
		nRet := LS_CreateNum(__SpecialKey + cAliasSx8 + cAlias, cRet)

		If nRet < 0 .And. nRet != -12    // Chave Duplicada é -12
			UserException(" Error On LS_CreateNum : " + Str(nRet, 4, 0))
		Endif

		cRet := LS_GetNum(__SpecialKey + cAliasSX8 + cAlias)

		IF Empty(cRet)
			UserException(" Error On GetLSNUM : Empty")
		Endif
	EndIf

	aAdd(__aKeys, { __SpecialKey + cAliasSX8 + cAlias, cRet, cAlias, cCpoSX8})

	__lSX8 := .T.

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGPRIABAS ³ Autor ³ Evaldo Cevinscki Jr. ³ Data ³25/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se abastecimento passado no parametro eh o 1a      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para os relatorios que fazem o calculo de Km rodado e media³±±
±±³			 ³ se for o 1a abastecimento nao faz esse calculo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGPRIABAS(cBem,cDtAbas,cHrAbas)
Local lPrimAbas := .f.

cQry := GetNextAlias()
cQuery := " SELECT MIN(TQN_DTABAS||TQN_HRABAS) AS PRIMABAS"
cQuery += " FROM " + RetSQLName("TQN")
cQuery += " WHERE TQN_FROTA = '"+cBem+"' "
cQuery += " AND D_E_L_E_T_<>'*'"
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cQry, .F., .T.)

While !EOF()
   If (cQry)->PRIMABAS == cDtAbas+cHrAbas
   	lPrimAbas := .t.
   EndIf
	DbSelectArea(cQry)
	DbSkip()
End
(cQry)->( dbCloseArea() )

Return lPrimAbas

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGFILEMPRO³ Autor ³ Marcos Wagner Junior  ³ Data ³05/03/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna a Empresa/Filial Proprietaria do Veiculo            ³±±
±±³          ³cBemPar   -> Obrigatorio                                    ³±±
±±³          |cPlacaPar -> Nao Obrigatorio                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGFILEMPRO(cBemPar,cPlacaPar)
Local aAreaOld  := GetArea()
Local aRetTTM := {'','','','','',''}
Local cAliasQry, nIndiceTTM, cChaveTTM
Default cBemPar := Space(TAMSX3("T9_CODBEM")[1])
Default cPlacaPar := Space(TAMSX3("TTM_PLACA")[1])

If !Empty(cPlacaPar)
	cChaveTTM := Padr(cPlacaPar,TAMSX3("TTM_PLACA")[1])
	nIndiceTTM := 2
Else
	cChaveTTM := Padr(cBemPar,TAMSX3("T9_CODBEM")[1])
	nIndiceTTM := 1
Endif

If NGIFDBSEEK('TTM',cChaveTTM, nIndiceTTM)

	cAliasQry := GetNextAlias()
	cQuery := " SELECT ST9.T9_SITBEM, ST9.T9_TEMCONT, ST9.T9_LIMICON "
	cQuery += " FROM  ST9" + TTM->TTM_EMPROP+'0' +" ST9 "
	cQuery += " WHERE ST9.T9_FILIAL = '" + xFilial("ST9",TTM->TTM_FILPRO) + "'"
	If !Empty(cPlacaPar)
		cQuery += " AND   ST9.T9_PLACA  = '"+cPlacaPar+"'"
	Else
		cQuery += " AND   ST9.T9_CODBEM = '"+cBemPar+"'"
	Endif
	cQuery += " AND   ST9.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	aRetTTM := { TTM->TTM_EMPROP, TTM->TTM_FILPRO,;
					(cAliasQry)->T9_SITBEM, TTM->TTM_PLACA, NGSeek('ST9', cBemPar, 1, 'ST9->T9_NOME', TTM->TTM_FILPRO, TTM->TTM_EMPROP),;
					(cAliasQry)->T9_TEMCONT, (cAliasQry)->T9_LIMICON }

	(cAliasQry)->(dbCloseArea())
Endif

RestArea(aAreaOld)

Return aRetTTM

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NG2IMPMEMO³ Autor ³ Roger Rodrigues       ³ Data ³ 14/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime campo MEMO(Utilizado principalmente para o campo   ³±±
±±³          ³ TJ_OBSERVA quando O.S. MultiEmpresa                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cDESCRIC   - Campo MEMO para ser impresso                  ³±±
±±³          ³ nTAM       - Tamanho da linha a ser impresso               ³±±
±±³          ³ nCOL       - Posi‡Æo em que come‡a a ser impresso          ³±±
±±³          ³ cTITULO    - T¡tulo que precede a primeira linha de impres.³±±
±±³          ³ lPRIMEIRO  - Indica se ser  impresso o t¡tulo              ³±±
±±³          ³ lSOMALINHA - Indica se ser  somado a linha antes de impri- ³±±
±±³          ³              mir o t¡tulo com a primeira linha da cDESCRIC ³±±
±±³          ³ cSOMALI    - Nome da fun‡Æo que imprime o cabe‡alho especi-³±±
±±³          ³              para o programa em questÆo                    ³±±
±±³          ³ Ex: NG2IMPMEMO(ST9->T9_DESCRIC,56,0,"Descricao..:",.F.,.F.,³±±
±±³          ³               "NGCABEC1()"                                 ³±±
±±³          ³ Ex: NG2IMPMEMO(TPA->TPA_DESCRI,56,0,,.F.,.F.)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NG2IMPMEMO(cDESCRIC,nTAM,nCOL,cTITULO,lPRIMEIRO,lSOMALINHA,cSOMALI)
Local nIni,nAt,nCOLuna,cLine
Default lSOMALINHA := .F., lPRIMEIRO  := .T.
Default cTITULO := "", cDESCRIC := ""
Default nTAM := 50, nCOL := 0
//Verifica se não existem quebras de linha
If (nAt:= AT(CHR(13),cDESCRIC)) > 0
	//Verifica se deve pular linha antes de imprimir
	If lSOMALINHA
		If cSOMALI <> Nil
			EVAL({|A| &(cSOMALI)})
		Else
			NGSOMALI(58)
		EndIf
	EndIf
	If !lPRIMEIRO
		@ Li,nCOL PSay cTITULO
		lPRIMEIRO := .T.
		If !Empty(cTITULO)
			nCOL := nCOL + Len(cTITULO)
		EndIf
	EndIf
	nIni:= 1
	//Verifica se ainda existem quebras
	While AT(CHR(13),SubStr(cDESCRIC,nIni)) > 0
		While nIni < nAT
			//Verifica se existem 2 quebras seguidas
			If(AT(CHR(10),Substr(cDESCRIC,nIni,1)) > 0,nIni += 1,)
			//Verifica o pedaco a ser impresso
			If (nAT-nIni) < nTAM
				cLine := Substr(cDESCRIC,nIni,nAT-nIni)
			Else
				cLine := Substr(cDESCRIC,nIni,nTAM)
			Endif
			//Imprime da ultima quebra até a próxima e pula de linha
			If nAT > 0 .and. AllTrim(Substr(cDESCRIC,nIni,(nAT-1)-nIni)) <> CHR(10)
				@ li,nCOL Psay cLine
			Endif
			nIni += nTAM
			//Pula Linha
			If cSOMALI <> Nil
				EVAL({|A| &(cSOMALI)})
			Else
				NGSOMALI(58)
			EndIf
		End
		nIni:= nAt+1
		nAt:= nAt + AT(CHR(13),SubStr(cDESCRIC,nIni))
	End
	If(AT(CHR(10),Substr(cDESCRIC,nIni,1)) > 0,nIni += 1,)
	If nIni <= Len(cDESCRIC)
		If Substr(cDESCRIC,nIni) <> CHR(10)
			@ li,nCOL Psay Substr(cDESCRIC,nIni)
		Endif
	Endif
	//Pula Linha
	If cSOMALI <> Nil
		EVAL({|A| &(cSOMALI)})
	Else
		NGSOMALI(58)
	EndIf
Else
	//Se não existir quebras de linha
	NGIMPMEMO(cDESCRIC,nTAM,nCOL,cTITULO,lPRIMEIRO,lSOMALINHA,cSOMALI)
Endif
Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MAKEGETR ³ Autor ³ NG INFORMATICA        ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta o aCOLS com itens da base de dados                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Arg1- Alias do arquivo                                     ³±±
±±³          ³ Arg2- Chave de Pesquisa                                    ³±±
±±³          ³ Arg3- Array com o Cabecalho da GETDADOS (aHEADER)          ³±±
±±³          ³ Arg4- Expressao contendo o parametro "WHILE" fim de arquivo³±±
±±³          ³ Arg5- Prefixo do arquivo de busca dos dados                ³±±
±±³          ³ Arg6- Indica se utiliza WakeTrue, .T. = Sim, .F. = Nao     ³±±
±±³          ³       nao obrigatorio                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION MAKEGETR(cALI,cKEY,aVETOR,cWHILE,cPREF,lWalkThru)
LOCAL i,aRET := {},cOLD := ALIAS(), xx, nv:=1
LOCAL lWalkT := NGWALKTHRU(lWalkThru)
LOCAL nConWalt := If(lWalkT,2,0)
DBSELECTAREA(cALI)
DBGOTOP()
DBSEEK(cKEY)

DO WHILE !EOF() .AND. &cWHILE.
         AADD(aRET, {})
         FOR i := 1 TO LEN(aVETOR)-nConWalt
             IF aVETOR[i][10] == "V"
                AADD(aRET[nv],CriaVar(AllTrim(aVETOR[i][2])) )
             ELSE
                xx   :=  aVETOR[i][2]
                nPOS := at("_",aVETOR[i][2])
                yy   := cPREF+"_"+SUBSTR(aVETOR[i][2],NPOS+1,7)
                AADD(aRET[nv], &yy.)
             ENDIF
		 Next
		 If lWalkT
		    Aadd(aRET[nv],cAli)
		    Aadd(aRET[nv],(cALI)->(Recno()))
            AADD(aRET[nv],.F.)
         EndIf
         DBSKIP()
         nv++
ENDDO
DBSELECTAREA(cOLD)
RETURN aRET

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MOSTVIRTU³ Autor ³ Inacio Luiz Kolling   ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Campos virtuais para descricao do codigos dos cadastros    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aVARR vetor que contem os nomes para serem mostrados       ³±±
±±³          ³ aTAM  vetor com o tamanho dos nomes para serem mostrados   ³±±
±±³          ³ * Se aTAM[X] == 0 tamanho dos nomes = tamanho do arquivo   ³±±
±±³          ³     Senao         tamanho dos nomes = aTAM[X]              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MOSTVIRTU(aVARR,vTAM)
Local k,y

For k := 1 to Len(aGETS)
   For y := 1 to Len(aVARR)
      If ALLTRIM(SUBSTR(aGETS[k],9,10)) == aVARR[y]
         t := Val( SubStr(aGETS[k],1,2) )
         p := Val( SubStr(aGETS[k],3,1) ) * 2
         z := aVARR[y]
         aTELA[t][p] := &z.
         if vTAM[y] > 0
            aTELA[t][p] := substr(aTELA[t][p],1,vTAM[y])
         endif
      EndIf
   Next
Next
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ngparce   ³ Autor ³ Paulo Pego            ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que retorna parte de uma string delimitada por      ³±±
±±³          ³ virgula ajustando o restante da string                     ³±±
±±³          ³ Parcelas                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cVal  - > String com delimitador                           ³±±
±±³          ³ cDel  - > Delimitador                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ cRet - Valor excluso da string                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ngparce(cVal,cDel)
Local cRet := " ", nPos

If Empty(cVal)
   Return cVAL
Endif
nPos := AT(cDel, cVal)
If nPos > 0
   cRet := SubStr(cVal,1,nPos-1)
   cVal := SubStr(cVal,nPos+1)
Else
   cRet := Trim(cVal)
   cVal := NIL
Endif
cRet := If(cRet == NIL, " ", cRet)
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NGX3USO   ºAutor  ³Bruno Lobo          º Data ³  03/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica X3_USADO                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  Generico                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGX3USO(aHeader)
Local aHeaderAux := {}
Local aNao := {}
Local nInd, nCpo

Default aHeader := {}

aHeaderAux := aClone(aHeader)

// Verifica existencia do campo, assim como seu Uso (X3_USADO)
dbSelectArea("SX3")
dbSetOrder(2)
For nInd := 1 to Len(aHeaderAux)
	If !dbSeek(aHeaderAux[nInd]) .Or. !X3USO(SX3->X3_USADO)
		aAdd(aNao,aHeaderAux[nInd])
	Endif
Next nInd

// Deleta do array os campos a serem desconsiderados tanto pela sua inexistencia,
// assim como pelo seu desuso (X3_USADO)
For nInd := 1 to Len(aNao)
    If (nCpo := aSCAN(aHeaderAux,{|x| x == aNao[nInd] })) > 0
		aDel(aHeaderAux,nCpo)
		aSize(aHeaderAux,Len(aHeaderAux)-1)
	EndIf
Next nInd

Return aHeaderAux

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGGVALPATGR³ Autor ³In cio Luiz Kolling    ³ Data ³25/06/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³V lida a montagem do gr fico ( arquivos,parƒmetro...)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.T. ou .F.                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGGVALPATGR(cARQU1,cARQU2,cARQU3)
Local cPARGRAF  := "C:\GRAFING\",xa
Local dTGRAEXE  := Ctod("05/04/04"),dTEXEST := Ctod("  /  /  "),dTEXETA := dTEXEST
Local cARQUIV1  := cARQU1+".DBF",cARQUIV2 := cARQU2+".DBF", cARQUIV3 := cARQU3+".DBF"
Local vARQEXE   := {"GRAFING.EXE","CHART2FX.VBX","BIVBX10.DLL","CTL3D.DLL"}
Local cROOTPATH := Alltrim(GetSrvProfString("RootPath","\") )
Local cSTARPATH := AllTrim(GetSrvProfString("StartPath","\" ) )
Local cDIREXETH := cROOTPATH+cSTARPATH
Local cROOTPAT2 := If(Substr(cROOTPATH,Len(cROOTPATH),1) <> "\",;
                      cROOTPATH+"\",cROOTPATH)
Local vRETGRVAL := {.T.,cPARGRAF}
Local cDIREXE   := Space(40)

cDIREXETH := Strtran(cDIREXETH,"\\","\")
cDIRCRIAR := If(Substr(cPARGRAF,Len(cPARGRAF),1) = "\",;
                Substr(cPARGRAF,1,Len(cPARGRAF)-1),cPARGRAF)

cROOTPAT2 := If(Substr(cROOTPAT2,Len(cROOTPAT2),1) <> "\",;
                       cROOTPAT2+"\",cROOTPAT2)
cSTARPATH := If(Substr(cSTARPATH,Len(cSTARPATH),1) <> "\",;
                       cSTARPATH+"\",cSTARPATH)
cDIREXETH := If(Substr(cDIREXETH,Len(cDIREXETH),1) <> "\",;
                       cDIREXETH+"\",cDIREXETH)

If file(cROOTPAT2+vARQEXE[1])
   cDIREXE := cROOTPAT2
ElseIf file(cSTARPATH+vARQEXE[1])
   cDIREXE := cSTARPATH
ElseIf file(cDIREXETH+vARQEXE[1])
   cDIREXE := cDIREXETH
Endif

If Empty(cDIREXE)
   MsgInfo(STR0103+vARQEXE[1]+" "+STR0104+chr(13)+chr(13);
          +STR0105+chr(13)+STR0106,STR0002)
   Return {.F.,Space(10)}
Endif

aEXEATRIS := Directory(cDIREXE+vARQEXE[1])
If Len(aEXEATRIS) > 0
   dTEXEST := aEXEATRIS[1,3]
Endif

If dTEXEST < dTGRAEXE
   MsgInfo(vARQEXE[1]+" "+STR0107+chr(13)+chr(13);
          +STR0105+chr(13)+STR0108+" "+vARQEXE[1]+".",STR0002)
   Return {.F.,Space(10)}
Endif

MAKEDIR(cDIRCRIAR)

For xa := 1 To Len(vARQEXE)
   If file(cROOTPAT2+vARQEXE[xa])
      __copyfile(cROOTPAT2+vARQEXE[xa],cPARGRAF+vARQEXE[xa])
   ElseIf file(cSTARPATH+vARQEXE[xa])
      __copyfile(cSTARPATH+vARQEXE[xa],cPARGRAF+vARQEXE[xa])
   ElseIf file(cDIREXETH+vARQEXE[xa])
      __copyfile(cDIREXETH+vARQEXE[xa],cPARGRAF+vARQEXE[xa])
   Else
      MsgInfo(STR0103+vARQEXE[xa]+" "+STR0104+chr(13)+chr(13);
          +STR0105+chr(13)+STR0106,STR0002)
      Return {.F.,Space(10)}
   Endif
Next xa

aEXEATRIA := Directory(cPARGRAF+vARQEXE[1])
If Len(aEXEATRIA) > 0
   dTEXETA := aEXEATRIA[1,3]
   If dTEXEST < dTEXETA
      fErase(cPARGRAF+vARQEXE[1])
      __copyfile(cDIREXE+vARQEXE[1],cPARGRAF+vARQEXE[1])
   Endif
Endif

__copyfile(cARQUIV1,cPARGRAF+cARQUIV1)
__copyfile(cARQUIV2,cPARGRAF+cARQUIV2)
__copyfile(cARQUIV3,cPARGRAF+cARQUIV3)

Return vRETGRVAL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NgRestMemoryºAutor  ³Taina A. Cardoso    º Data ³  15/03/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o conteudo dos campos da memoria da tabela.        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ aArray-> Array com o conteudo da memoria da tabela         ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NgRestMemory(aArray)

Local nField

For nField := 1 to Len(aArray)
	&(aArray[nField,1]) := aArray[nField,2]
Next nField

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NGGetMemoryºAutor  ³Taina A. Cardoso    º Data ³  15/03/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Guarda em um array os campos da memoria da tabela.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ cAlias-> Alias da tabela                                   ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGGetMemory(cAlias)
Local aArea := GetArea()
Local aMemory := {}

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek(cAlias)
While !Eof() .and. SX3->X3_ARQUIVO == cAlias
	If Type("M->"+Trim(SX3->X3_CAMPO)) <> "U"
		aAdd(aMemory,{"M->"+Trim(SX3->X3_CAMPO),&("M->"+Trim(SX3->X3_CAMPO))})
	EndIf
	dbSelectArea("SX3")
	dbSkip()
End

RestArea(aArea)
Return aMemory

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGRODAIMP   ³ Autor ³ Inacio Luiz Kolling   ³ Data ³21/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Roda impressão do relatório                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nCntlV  - nCntImpr                               - Obrigatorio³±±
±±³          ³ cRodaTV - cRodaTXT                               - Obrigatório³±±
±±³          ³ TamV    - Tamanho                                - Obrigatório³±±
±±³          ³ wnrelV  - Nome do relatório                      - Obrigatório³±±
±±³          ³ vRetI   - Alias para refazer os índices          - Obrigatório³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Relatórios                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Functio NGRODAIMP(nCntIV,cRodaTV,TamV,wnrelV,vRetI)
Local nFl := 0
Roda(nCntIV,cRodaTV,TamV)
For nFl := 1 To Len(vRetI)
   RetIndex(vRetI[nFl])
Next nFl
Set Filter To
Set device to Screen
If aReturn[5] = 1
   Set Printer To
   dbCommitAll()
   OurSpool(wnrelV)
EndIf
MS_FLUSH()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGCANCELAIMP³ Autor ³ Inacio Luiz Kolling   ³ Data ³16/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cancelamento da impressão do relatório                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nLast  - Tecla precionada                        - Obrigatorio³±±
±±³          ³ cAliasV - Alias de retorno                       - Obrigatório³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ .t.,.f.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGCANCELAIMP(nLasT,cAliasV)
If nLast = 27
   Set Filter To
   dbSelectArea(cAliasV)
EndIf
Return If(nLast = 27,.t.,.f.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGEXISTCHAV³ Autor ³In cio Luiz Kolling    ³ Data ³27/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia de chave                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cvAli - Alias do arquivo/tabela                 - Obrigatorio³±±
±±³          ³cvCha - Chave de acesso                         - Obrigatorio³±±
±±³          ³nvInd - Indice de acesso                        - Obrigatorio³±±
±±³          ³cvFil - Filial de acesso                        - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.t. - Achou , .f. - Nao achou                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³Usar esta funcao com a indicacao do(S) campo(s) (INDICE )    ³±±
±±³          ³configurados como chave primaria de gravacao (INCLUSAO).     ³±±
±±³          ³                                                             ³±±
±±³          ³Para outros fins manter os criterios de sua funcionalidade.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGEXISTCHAV(cvAli,cvCha,nvInd,cvFil)
Local lRetCv := .t., cFilcH := NGTROCAFILI(cvAli,cvFil),aAreaCH := GetArea()
If Type("INCLUI") = 'U'
   INCLUI := .T.  // Considera que e uma inclusao e chave de gravacao
Endif
If INCLUI
   vRetCv := NGEXISTEREG(cvAli,cvCha,nvInd,.f.,cFilcH)
   If vRetCv[1] = .t.
      HELP(" ",1,"JAGRAVADO",,STR0127+" ->"+" "+cvAli+Space(5)+STR0128+" ->"+" "+Str(nvInd,2)+;
                              CRLF+STR0129+CRLF+cvCha,3)
      lRetCv := .F.
   Endif
Endif
RestArea(aAreaCH)
Return lRetCv



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGSEEKCPO ³ Autor ³Inacio Luiz Kolling   ³ Data ³28/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia da existencia do registro pela chave primaria  ³±±
±±³          ³Ou uma outra chave                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVALIAS - Alias do arquivo                    - Obrigatorio ³±±
±±³          ³cVCHAV  - Chave de acesso                     - Obrigatorio ³±±
±±³          ³nIndAc  - Indice de acesso                    - Nao Obrigat.³±±
±±³          ³cFilTr  - Filial                              - Nao Obrigat.³±±
±±³          ³lSaidT  - Saida via tela                      - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³Funcao funcional.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGSEEKCPO(cVALIAS,cVCHAV,nVIndAc,cFilTr,lSaidT)
Local aAreaSe := GetArea()
Local cFilArq := xFilial(cVALIAS)
Local vINDSIX := {}, XN := 0,nIndAc := 0
Local lSViaTe := If(lSaidT = Nil,.t.,lSaidT),lProInd := .f.
Local lVeioIn := If(nVIndAc <> Nil,.t.,.f.) ,lRETCPO := .T.
Local cIndAc  := If(nVIndAc <> Nil,Alltrim(STR(nVIndAc,10)),' ')

If lVeioIn
   For XN := 49 To 57
      Aadd(vINDSIX,chr(XN))
   Next XN
   For XN := 65 To 90
      Aadd(vINDSIX,chr(XN))
   Next XN

   lProInd := If(nVIndAc > Len(vINDSIX),.T.,.F.)
   If !lProInd
      cIndAc := vINDSIX[nVIndAc]
      DbSelectArea("SIX")
      DbSetOrder(1)
      If !Dbseek(cVALIAS+cIndAc)
         If lSViaTe
            lProInd := .t.
         Endif
      Endif
   Endif

   If lProInd
      MsgInfo(STR0128+" "+STR0104+". ( SIX -> "+cVALIAS+"  "+STR0128+" "+cIndAc+" )";
              +chr(13)+chr(13)+STR0130+" NGSEEKCPO .",STR0002)
      lRETCPO := .F.
   Endif

   nIndAc := nVIndAc
Else
   nIndAc := 1
Endif

If lRETCPO
   cFilArq := NGTROCAFILI(cVALIAS,cFilTr)
   DbSelectArea(cVALIAS)
   DbSetOrder(nIndAc)
   If !DbSeek(cFilArq+cVCHAV)
      If lSViaTe
         HELP(" ",1,"REGNOIS")
      Endif
      lRETCPO := .F.
   Endif
Endif
RestArea(aAreaSe)
Return lRETCPO



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGFUNCRH  ³ Autor ³Inacio Luiz Kolling   ³ Data ³05/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia do funcionario demitido qdo ha integracao RH   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCodFunc - Codigo do funcinario               - Obrigatorio ³±±
±±³          ³lMenTela - Indica se a saida por via tela     - Nao Obrigat.³±±
±±³          ³dDtFim   - Data Fim Insumo, para checar disp. - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.t.,.f.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGFUNCRH(cCodFunV,lMenTela,dDtFIM,lValidaRH)
Local aAreaAtua := GetArea(),lRetor := .t.,lDtDem
Local lSait     := If(lMenTela = Nil,.f.,lMenTela)
Local cDESCSX5  := Len(sx5->x5_descri)
Local cCodFunRH := SubStr(cCodFunV,1,Len(ST1->T1_CODFUNC))
Local cNgMntRh  := AllTrim(GetMv("MV_NGMNTRH"))

Default lValidaRH := .t.

//Ponto de entrada para fazer validação específica do funcionário
If ExistBlock("NGUTILVF")
	lRetor := ExecBlock("NGUTILVF",.F.,.F.,{cCodFunV,lMenTela,dDtFIM,lValidaRH})
	If (ValType(lRetor) == "L")
		Return(lRetor)
	EndIf
EndIf

DbSelectArea("ST1")
DbSetOrder(01)
If DbSeek(xFilial("ST1")+cCodFunRH)

	If cNgMntRh $ "SX"
   	DbSelectArea("SRA")
      DbSetOrder(01)
      If DbSeek(xFilial("SRA")+cCodFunRH)
      	lDtDem := If(dDtFIM == Nil,.T.,.F.)
         If !lDtDem //Se for informada a data fim do insumo, será verificado se a demissão foi antes desta data
         	If SRA->RA_DEMISSA < dDtFIM
         		lDtDem := .t.
         	Endif
         Endif
         If SRA->RA_SITFOLH == "D" .and. lDtDem .and. lValidaRH
         	If lSait
            	 DbSelectArea("SX5")
               DbSetOrder(01)
               If DbSeek(xFilial("SX5")+"31"+SRA->RA_SITFOLH)
               	cDESCSX5 := Alltrim(sx5->x5_descri)
                  #IFDEF SPANISH
                  	cDESCSX5 := Alltrim(sx5->x5_descspa)
                  #ELSE
                  	#IFDEF ENGLISH
                     	cDESCSX5 := Alltrim(sx5->x5_desceng)
                   	#ENDIF
                  #ENDIF
               Endif
               Help(" ",1,STR0002,,STR0131+Chr(13)+STR0132+Chr(13)+cDESCSX5,4,5)
            Endif
            	lRetor := .f.
			Endif
		Else
			If lSait	.And. cNgMntRh == "S"
			   	Help(" ",1,STR0002,,STR0133,4,5)
				lRetor := .f.
			Endif
		Endif
	Endif
   //Checa campo T1_DTFIMDI de fim da disponibilidade
   If lRetor .And. NGCADICBASE("T1_DTFIMDI","A","ST1",.F.) .And. dDtFIM <> Nil
   	If !Empty(ST1->T1_DTFIMDI) .And. ST1->T1_DTFIMDI < dDtFIM
   		If lSait
		   	Help(" ",1,STR0002,,STR0133,4,5)
		   Endif
		   lRetor := .f.
   	EndIf
   EndIf

   If lRetor .And. st1->t1_disponi = "N" .And. dDtFIM == Nil
      If lSait
         Help(" ",1,STR0002,,STR0133,4,5)
      Endif
      lRetor := .f.
   Endif
Else
   If lSait
      HELP(" ",1,"REGNOIS")
      lRetor := .f.
   Endif
Endif
RestArea(aAreaAtua)
Return lRetor

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGCPFCGC   ³ Autor ³Inacio Luiz Kolling    ³ Data ³28/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consistencia do C.P.F. ou C.G.C.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cCPFCGC - Codigo do C.P.F. ou C.G.C.           - Obrigatorio ³±±
±±³          ³cRefere - Consistir C.P.F. ou C.G.C. (F,J)     - Nao Obrigat.³±±
±±³          ³          Onde "F" - C.P.F. (Pessoa Fisica)                  ³±±
±±³          ³               "J" - C.G.C. (Pessoa Juridica)                ³±±
±±³          ³          OBS Nao informado assume "F" (Pessoa Fisica)       ³±±
±±³          ³                                                             ³±±
±±³          ³lMostM - Indica saida via tela                 - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³lRCPFCGC ou vVRCPFCGC  Se lMostM = .t. Retorna .t. / .f.     ³±±
±±³          ³                       Se lMostM = .f. Retorna vVRCPFCGC     ³±±
±±³          ³                           Onde vVRCPFCGC[1] = .t. / .f.     ³±±
±±³          ³                                vVRCPFCGC[2] = Mensagem      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGCPFCGC(cCPFCGC,cRefere,lMostM)
Local lMTela   := If(lMostM = Nil,.f.,lMostM),lRCPFCGC := .f.
Local cMenCPCG := Space(1), vVRCPFCGC := {.t.,Space(40)}
Local cRefAux  := If(cRefere = Nil,"F",cRefere)
Local nConI,Ic,Jc,nSoma,nDigt,cCPF := "",cDvc := "",cDig := ""

If cRefAux = "F"
   If Len(cCPFCGC) < 11 .Or. Len(cCPFCGC) > 11
      cMenCPCG := STR0134
   Endif
Else
   If Len(cCPFCGC) < 14 .Or. Len(cCPFCGC) > 14
      cMenCPCG := STR0135
   Endif
Endif

If Empty(cMenCPCG)
   cDvc    := SubStr(cCPFCGC,13,02)
   cCPFCGC := SubStr(cCPFCGC,01,12)

   If cRefAux = "F"
      cDvc := SubStr(cCPFCGC,10,2)
      cCPF := SubStr(cCPFCGC,01,9)
      cDig := ""

      For Jc := 10 to 11
         nConI := Jc
         nSoma := 0
         For Ic:= 1 to len(trim(cCPF))
            nSoma += (Val(SubStr(cCPF,Ic,1)) * nConI)
            nConI--
         Next Ic
         nDigt := If((nSoma % 11) < 2,0,11 - (nSoma % 11))
         cCPF  := cCPF + Str(nDigt,1)
         cDig  := cDig + Str(nDigt,1)
      Next Jc

      lRCPFCGC := cDig == cDvc
      If !lRCPFCGC
         cMenCPCG := STR0134
      Endif
   Else
      For Jc := 12 to 13
         nConI := 1
         nSoma := 0
         For Ic := Jc to 1 Step -1
            nConI++
            If nConI > 9
               nConI := 2
            Endif
            nSoma += (val(substr(cCPFCGC,Ic,1)) * nConI)
         Next Ic
         nDigt   := If((nSoma % 11) < 2,0,11 - (nSoma % 11))
         cCPFCGC := cCPFCGC + Str(nDigt,1)
         cDig    := cDig + Str(nDigt,1)
      Next Jc

      lRCPFCGC := cDig == cDvc
      If !lRCPFCGC
         cMenCPCG := STR0135
      Endif
   Endif
Endif

If lMTela
   If !Empty(cMenCPCG)
      MsgInfo(cMenCPCG,STR0037)
      lRCPFCGC := .f.
   Endif
Else
   If !Empty(cMenCPCG)
      vVRCPFCGC[1] := .f.
      vVRCPFCGC[2] := cMenCPCG
   Endif
Endif

Return If(lMTela,lRCPFCGC,vVRCPFCGC)





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGALINVARP³ Autor ³ Inacio Luiz Kolling  ³ Data ³10/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posiciona em um determidado registro e alimenta variaveis  ³±±
±±³          ³                                                 (Privatas) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cALIAS   - Alias do arquivo/tabela a ser acessada          ³±±
±±³          ³ cKEY     - Chave de acesso                                 ³±±
±±³          ³ nORD     - Ordem de acesso                                 ³±±
±±³          ³ aARVAR   - Array com as variaveis de retorna e dados       ³±±
±±³          ³ cFilTroc - Filial                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Exemplo de³ NGALINVARP("ST1",cCodF,1,{{"cNomFu","T1_NOME"},;           ³±±
±±³chamada   ³                           {"cCodCc","T1_CCUSTO"},;         ³±±
±±³          ³                           {"cCodTu","T1_TURNO"}})          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.t.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGALINVARP(cALIAS,cKEY,nORD,aARVAR,cFilTroc)
Local aAreaAV := GetArea(),nx := 0
Local cFilArq := NGTROCAFILI(cALIAS,cFilTroc)
dbSelectArea(cALIAS)
dbSetOrder(nORD)
If dbSeek(cFilArq+cKey)
   For nx := 1 To Len(aARVAR)
      If ValType(aArvar[nx,1]) <> 'U'
         If FieldPos(aARVAR[nx,2]) > 0
            &(aArvar[nx,1]) := &(&("'"+cALIAS+"->"+aARVAR[nx,2]+"'"))
         Endif
      Endif
   Next nx
   lREFRESH := .T.
Endif
RestArea(aAreaAV)
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGDELETAREG³ Autor ³Inacio Luiz Kolling   ³ Data ³04/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Deleta um determinado registro                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVAlias - Alias do arquivo                    - Obrigatorio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³Funcional e devera estar sobre o registro a ser deletado    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGDELETAREG(cVAlias)
RecLock(cVAlias,.F.)
DBDelete()
(cVAlias)->(MsUnLock())
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGDELETAWRE³ Autor ³Inacio Luiz Kolling   ³ Data ³04/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Deleta o(s) registro(s) de um arquivo/tabela conforme condi-³±±
±±³          ³cao                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVAlias - Alias do arquivo                    - Obrigatorio ³±±
±±³          ³cWondS  - Condicao While                      - Obrigatorio ³±±
±±³          ³cWondV  - Condicao a comparar = Chave S/filial- Obrigatorio ³±±
±±³          ³cIndic  - Indice de acesso                    - Obrigatorio ³±±
±±³          ³cIndIf  - Condicao no While                   - Nao Obrigat.³±±
±±³          ³cFilV   - Filial                              - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³Funcional                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Exemplo   ³CWondS := "'STJ->TJ_ORDEM'"       // "'STJ->TJ_PLANO'"      ³±±
±±³          ³CWondV := '000391'                // '000001'               ³±±
±±³          ³nIndic := 1                       // 3                      ³±±
±±³          ³CondIf := 'STJ->TJ_SITUACA = "C"' // 'STJ->TJ_SITUACA = "C"'³±±
±±³          ³                                                            ³±±
±±³          ³NGDELARQ('STJ',CWondS,CWondV,nIndic,CondIf)                 ³±±
±±³          ³                                                            ³±±
±±³          ³NGDELARQ('STJ',CWondS,CWondV,nIndic)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGDELETAWRE(cVAlias,cWondS,cWondV,nIndic,condIf,cFilV)
Local cFilDe := NGTROCAFILI(cVAlias,cFilV), aAreaWre := GetArea()
Local nPos_  := At('_',cWondS), nPosM  := At('>',cWondS)
Local cPref  := SubStr(cWondS,nPosM+1,(nPos_-1)-nPosM)
Local cFilW  := '"'+cVALIAS+'->'+cPref+'_FILIAL"'

DbSelectArea(cVAlias)
DbSetOrder(nIndic)
If DbSeek(cFilDe+cWondV)
   While !Eof() .And. (&(&(cFilW)) = cFilDe) .And. (&(cWondS) = cWondV)
     If CondIf <> Nil
        If &CondIf
           NGDELETAREG(cVAlias)
        Endif
     Else
        NGDELETAREG(cVAlias)
     Endif
     DbSkip(1)
   End
EndIf
RestArea(aAreaWre)
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCRIAHEADER³ Autor³Inacio Luiz Kolling ³ Data ³27/12/2007³09:00³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria um cabecalho do getdados (Header)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVHeader - Nome da array do HEADER                - Obrigatorio ³±±
±±³          ³aACampos - Matriz com os campos do HEADER         - Obrigatorio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Chamadas  ³NGCRIAHEADER("aHeader",{"T9_CODBEM",{}}...)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGCRIAHEADER(cVHeader,aACampos)
Local nFc := 0,nFx := 0,vAliaT := {},nPost := 0,cSufi,cAliC,cTitSX3
For nFc := 1 To Len(aACampos)
   nPosT := At("_",aACampos[nFc,1])
   cSufi := SubStr(aACampos[nFc,1],1,nPosT-1)
   cAliC := If(Len(cSufi) = 2,"S"+cSufi,cSufi)
   If Ascan(vAliaT,{|x| x = cAliC}) = 0
      DbSelectArea(cAliC)
      DbGobottom()
      Dbskip()
      Aadd(vAliaT,cAliC)
   Endif
   If NGIFDICIONA("SX3",aACampos[nFC,1],2)
      cTitSX3 := Trim(x3_titulo)
      #IFDEF SPANISH
         cTitSX3 := Trim(x3_titspa)
      #ELSE
         #IFDEF ENGLISH
            cTitSX3 := Trim(x3_titeng)
         #ENDIF
      #ENDIF
      Aadd(&(cVHeader),{cTitSX3,x3_campo,x3_picture,x3_tamanho,;
                        x3_decimal,x3_valid,x3_usado,x3_tipo,;
                        x3_arquivo,x3_context,x3_f3,x3_when})

      If !Empty(aACampos[nFc,2])
         For nFx := 1 To 12
            If nFx <= Len(aACampos[nFc,2])
               If !Empty(aACampos[nFc,2,nFx])
                  &(cVHeader)[Len(&(cVHeader)),nFx] := aACampos[nFc,2,nFx]
               EndIf
            EndIf
         Next nFx
      EndIf
   Endif
Next nFc
DbSelectArea("SX3")
DbSetOrder(1)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGALTSX2UNI³ Autor ³In cio Luiz Kolling    ³ Data ³28/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Altera a chave unica no SX2                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cvAli - Alias do arquivo/tabela                 - Obrigatorio³±±
±±³          ³ccCon - Conteudo da chave unica                 - Obrigatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.t. - Alterou , .f. - Nao alterou                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGALTSX2UNI(cvAli,ccCon)
Local lRetCv := .t.,aAreaCHU := GetArea(),nFN := 0
Local aEstrA := {}, cvConT := Alltrim(ccCon)
Local cNovaU := StrTran(ccCon,'DTOS(','')
While .t.
   cCart := Space(1)
   nPosN := At(',',cNovaU)
   If nPosN = 0
      Exit
   Else
      For nFN := nPosN To Len(cNovaU)
         cCart += SubStr(cNovaU,nFN,1)
         If SubStr(cNovaU,nFN,1) = ')'
            Exit
         Endif
      Next
      If !Empty(cCart)
         cNovaU := StrTran(cNovaU,Alltrim(cCart),'')
      Endif
   Endif
End

cNovaU := StrTran(cNovaU,'STR(','')
cNovaU := StrTran(cNovaU,')','')

DbselectArea(cvAli)
aEstra := DbStruct()

While !Empty(cNovaU)
   nPosM := At("+",cNovau)
   If nPosM > 0
      cCamp := Substr(cNovaU,1,nPosM-1)
   Else
      cCamp := Substr(cNovaU,1,Len(cNovaU))
   Endif

   If Ascan(aEstrA,{|x| x[1] == cCamp}) = 0
      lRetCv := .f.
      Exit
   Endif
   cNovaU := If(nPosM > 0,SubStr(cNovaU,nPosM+1,Len(cNovaU)),' ')
End

If lRetCv
   DbSelectArea("SX2")
   DbsetOrder(1)
   If Dbseek(cvAli)
      cX2UNICO := Alltrim(SX2->X2_UNICO)
      If cX2UNICO <> cvConT .Or. cvConT <> cX2UNICO
         RecLock("SX2",.f.)
         SX2->X2_UNICO := ccCon
         SX2->(MSUNLOCK())
      Endif
   Endif
Endif
RestArea(aAreaCHU)
Return lRetCv
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGEXISTEREG³ Autor ³Inacio Luiz Kolling   ³ Data ³04/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se existe um determinado registro                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVAlias - Alias do arquivo                    - Obrigatorio ³±±
±±³          ³cVChave - Chave de acesso (Sem a filial)      - Obrigatorio ³±±
±±³          ³nIndice - Indice                              - Obrigatorio ³±±
±±³          ³lSaiTel - Indica se mostra mensagem           - Obrigatorio ³±±
±±³          ³cFilAce - Filial                              - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³Funcao funcional.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGEXISTEREG(cVAlias, cVChave, nIndice, lSaiTel, cFilAce)

	Local aAreaTemF	:= GetArea()
	Local aVetRef		:= {.T., ' '}

	Local cMenSi, cFilArq := NGTrocaFili(cVAlias, cFilAce)

	Local lRetFu	:= .T.
	Local lMosTel := IIf( lSaiTel == Nil, .T., lSaiTel )

	dbSelectArea(cVALIAS)
	dbSetOrder(nIndice)
	If !MsSeek(cFilArq + cVChave)

		cMenSi := STR0136 + Chr(13) + Chr(13) +;
					STR0127 + "...: " + cVAlias + Chr(13) +;
					STR0137 + "..: " + cVChave + Chr(13) +;
					STR0128 + "..: " + Str(nIndice, 2) + Chr(13) +;
					STR0138 + "....: " + cFilArq

		If lMosTel
			MsgInfo(cMenSi, STR0002)
			lRetFu := .F.
		Else
			aVetRef := {.F., cMenSi}
		Endif
	Endif

	RestArea(aAreaTemF)

Return IIf(lMosTel, lRetFu, aVetRef)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄ¿±±
±±³Funcao    ³NGCONTEMCAR³ Autor ³In cio Luiz Kolling ³ Data ³08/05/2008³09:30³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄ´±±
±±³Descricao ³Verifica se um conteudo esta contido em uma string e/ou tamb‚m  ³±±
±±³          ³em que posicao inicial                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cConteu - Conteudo a ser pesquisado               - Obrigatorio ³±±
±±³          ³cString - String                                  - Obrigatorio ³±±
±±³          ³lPosica - Indica se retorna a posicao inicial na String         ³±±
±±³          ³                                                  - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Exemplos  ³If NGCONTEMCAR("AB","TESTE AB").. If NGCONTEMCAR(cV,cS,.f.) ... ³±±
±±³          ³If NGCONTEMCAR("AB","TESTE AB",.t.) > 0                         ³±±
±±³          ³   ....                                                         ³±±
±±³          ³nRet := NGCONTEMCAR("AB","TESTE AB DA",t.)                      ³±±
±±³          ³If nRet > 0                                                     ³±±
±±³          ³   ....                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³Se lPosica = Nil ou .f. -> .T.,.F. Senao -> 0 ou > 0            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGCONTEMCAR(cConte,cString,lPosica)
Local lPosic := If(lPosica = Nil,.f.,lPosica),nPosic := 0
If lPosic
   nPosic := AT(cConte,cString)
   Return nPosic
Else
   Return If(cConte $ cString,.t.,.f.)
Endif

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGALORDSX3³ Autor ³ Inacio Luiz Kolling   ³ Data ³15/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera a ordem do campo no SX3                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ vAlias  - Alias do compo para a alteracao          - Obrig. ³±±
±±³          ³ cOrdTr  - Ordem do campo a ser trocado             - Obrig. ³±±
±±³          ³ cOrdLp  - Ordem do campo a ser inserido(logo apos) - Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ lRetT   - .T.,.F.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGALORDSX3(vAlias,cOrdTr,cOrdLp)
Local aAreaSX3 := GetArea(),cRetC1 := Space(1),cRetC2 := cRetC1
Local lRetT := .f.,vNomC := {},nFx := 0

If cOrdTr <> '01' .And. cOrdLp <> cOrdTr
   cRetC1 := NGSEEKDIC("SX3",vAlias+cOrdTr,1,'X3_CAMPO')
   If !Empty(cRetC1)
      cRetC2 := NGSEEKDIC("SX3",vAlias+cOrdLp,1,'X3_CAMPO')
      If !Empty(cRetC2)
         lRetT  := .t.
         If cOrdTr > cOrdLp
            NGIFDICIONA("SX3",cRetC1,2,.F.)
            Aadd(vNomC,sx3->x3_campo)
            Dbseek(cRetC2)
            cChavSx3 := sx3->x3_arquivo+sx3->x3_ordem
            NGIFDICIONA("SX3",cChavSx3,1,.F.)
            Dbskip()
            If !Eof() .And. SX3->X3_ARQUIVO = vAlias
               cOrdX := sx3->x3_ordem
               While !Eof() .And. SX3->X3_ARQUIVO = vAlias
                  If Alltrim(sx3->x3_campo) <> Alltrim(vNomC[1])
                     Aadd(vNomC,sx3->x3_campo)
                  Endif
                  Dbskip()
               End
               For nFx := 1 To Len(vNomC)
                  If NGIFDICIONA("SX3",vNomC[nFx],2)
                     RecLock("SX3",.F.)
                     SX3->X3_ORDEM := cOrdX
                     SX3->(MsUnlock())
                     cOrdX := Soma1(cOrdX)
                  Endif
               Next nFx
            Endif
         Else
            NGIFDICIONA("SX3",vAlias+cOrdTr,1)
            Dbskip(-1)
            If !Bof() .And. SX3->X3_ARQUIVO = vAlias
               While !Eof() .And. SX3->X3_ARQUIVO = vAlias
                  If sx3->x3_ordem <> cOrdTr .Or. sx3->x3_ordem = cOrdLp
                     If sx3->x3_ordem = cOrdLp
                        Aadd(vNomC,sx3->x3_campo)
                        Aadd(vNomC,cRetC1)
                     Else
                        Aadd(vNomC,sx3->x3_campo)
                     Endif
                  Endif
                  Dbskip()
               End
               For nFx := 1 To Len(vNomC)
                  If NGIFDICIONA("SX3",vNomC[nFx],2)
                     If nFx = 1
                        cOrdX := sx3->x3_ordem
                     Else
                        RecLock("SX3",.F.)
                        SX3->X3_ORDEM := cOrdX
                        SX3->(MsUnlock())
                     Endif
                     cOrdX := Soma1(cOrdX)
                  Endif
               Next nFx
            Endif
         Endif
         DbsetOrder(1)
      Endif
   Endif
Endif
RestArea(aAreaSX3)
Return lRetT
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGTRAVAROT  ³ Autor ³ Inacio Luiz Kolling   ³ Data ³24/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Travamento da rotina para acesso unico de um usuario          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cFuncao - Nome da funcao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGTRAVAROT(cFuncao)
Local nTentativas := 0
If NGFUNCRPO(cFuncao)
   // Trava arquivo para somente este usuario utilizar rotina
   While !LockByName(cFuncao+cEmpAnt,.T.,.T.,.T.) .And. nTentativas <= 50
       nTentativas ++
       Sleep(5000)
   End
   // Se apos 50 tentativas nao conseguir travar chave aborta sistema
   If nTentativas >= 50
      MsgInfo(STR0139+" LOCKBYNAME "+STR0140+" "+cFuncao,STR0037)
      Return .f.
   EndIf
EndIf
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGDETRAVAROT³ Autor ³ Inacio Luiz Kolling   ³ Data ³24/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Destravamento da rotina para acesso unico de um usuario       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cFuncao - Nome da funcao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGDETRAVAROT(cFuncao)
If NGFUNCRPO(cFuncao)
   UnLockByName(cFuncao+cEmpAnt,.T.,.T.,.T.)
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGTGRUPSX1  ³ Autor ³ Inacio Luiz Kolling   ³ Data ³23/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a variavel + o tamanho do grupo de pergunta           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPergX1 - Conteudo da pergunta (X1_GRUPO)        - Obrigatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ cPergEx - Conteudo exato do grupo (X1_GRUPO)                  ³±±
±±³          ³            OBS: Na duvida testar o retorno, Se for vazio ha   ³±±
±±³          ³                 problema na passagem do parametro (TAMANHO)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGTGRUPSX1(cPergX1)
Local cPergEx := Space(Len(sx1->x1_grupo)),cPergRet := cPergX1
If Len(cPergX1) < Len(cPergEx)
   cPergRet := Alltrim(cPergX1)+Space(Len(sx1->x1_grupo)-Len(Alltrim(cPergX1)))
Endif
Return cPergRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGCRIASIX ³ Autor ³ Inacio Luiz Kolling ³Data³09/06/08 11:30³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria indice no SIX                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlI   - Alias do arquivo/tabela               - Obrigatorio³±±
±±³          ³aDados - Array com os dados do(s) indice(s)    - Obrigatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±±
±±³OBSERVACAO³Ser muito criterioso ao usar esta funcao                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCRIASIX(cAlI,aDados)
Local lGravou := .f.,nF := 0,cOrdI := '1',cOrdIX := '1'
For nF := 1 To Len(aDados)
   If NGRETORDEM(cAlI,aDados[nF,1],.T.) = 0
      cOrdIX := '1'
      If NGIFDICIONA("SIX",cAlI,1)
         While !Eof() .And. SIX->INDICE = cAlI
            cOrdI := SIX->ORDEM
            DbSkip()
         End
         cOrdIX := If(FindFunction("Soma1Old"),Soma1Old(cOrdI),Soma1(cOrdI))
      Endif
      If !Dbseek(cAlI+cOrdIX)
         RecLock("SIX",.T.)
         SIX->INDICE    := cAlI
         SIX->ORDEM     := cOrdIx
         SIX->CHAVE     := aDados[nF,1]
         SIX->DESCRICAO := aDados[nF,2]
         SIX->DESCSPA   := aDados[nF,2]
         SIX->DESCENG   := aDados[nF,2]
         If Len(aDados[nF]) > 2 .And. aDados[nF,3] <> Nil
            SIX->DESCSPA := aDados[nF,3]
         Endif
         If Len(aDados[nF]) > 3 .And. aDados[nF,4] <> Nil
            SIX->DESCENG := aDados[nF,4]
         Endif

         If Len(aDados[nF]) > 4 .And. aDados[nF,5] <> Nil
            SIX->PROPRI := aDados[nF,5]
         Else
            SIX->PROPRI := "S"
         Endif

         If Len(aDados[nF]) > 5 .And. aDados[nF,6] <> Nil
            SIX->SHOWPESQ := aDados[nF,6]
         Else
            SIX->SHOWPESQ := "N"
         Endif
         MsUnLock("SIX")
         lGravou := .t.
      EndIf
   EndIf
Next
If lGravou
   Final(OemToAnsi(STR0143))
Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGINICIAVAR³ Autor ³ Inacio Luiz Kolling   ³ Data ³21/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inicializa uma variavel   pelo SX3 ou pela base de dados     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVar   - Nome da variavel (Campo)              - Obrigatorio ³±±
±±³          ³lSX3   - Campo do SX3                          - Nao Obrig.  ³±±
±±³          ³cAliaI - Campo da base                         - Nao Obrig.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³lSX3 - Vazio inicializa em relacao a base de dados           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³cContV - Conteudo inicializado                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGINICIAVAR(cVar,lSX3,cAliaI)
Local cContV,cTipV := Space(1),nTamV := 0,nDecV := 0,lPSX3 := If(lSX3 = Nil,.T.,lSX3)
If lPSX3
   If NGIFDICIONA("SX3",cVar,2)
      cTipV := SX3->X3_TIPO
      nTamV := SX3->X3_TAMANHO
      nDecV := SX3->X3_DECIMAL
   EndIf
Else
   DbSelectArea(cAliaI)
   aEstru := Dbstruct()
   nPosEs := Ascan(aEstru,{|x| x[1] == cVar})
   If nPosEs > 0
      cTipV := aEstru[nPosEs,2]
      nTamV := aEstru[nPosEs,3]
      nDecV := aEstru[nPosEs,4]
   EndIf
EndIf
If !Empty(cTipV)
   If  cTipV $ "CM"
      cContV := Space(nTamV)
   ElseIf cTipV = "N"
      cContV := If(nDecv = 0,0,0.00)
   ElseIf cTipV = "D"
      cContV := Ctod("  /  /  ")
   ElseIf cTipV = "L"
      cContV := .f.
   EndIf
EndIf
Return cContV
//---------------------------------------------------------------------
/*/{Protheus.doc} NGIntMULog

@param cMensagem
@param cOperacao
@param cXml
@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 14/11/2012
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Function NGIntMULog(cMensagem,cOperacao,cXml)

	/*If Select('NGINTMU') == 0
		fNGIntMU()
	EndIf

	dbSelectArea('NGINTMU')
	RecLock('NGINTMU',.T.)
	NGINTMU->DTMSG   := dDataBase
	NGINTMU->HRMSG   := Time()
	NGINTMU->MENSAGEM  := cMensagem
	NGINTMU->OPERACAO  := cOperacao
	NGINTMU->XML       := cXml
	MsUnLock()*/

Return .T.//Nil
/*
//---------------------------------------------------------------------
//{Protheus.doc} fNGIntMU
//Cria e abre tabela para controle do Balloon

@protected
@author Vitor Emanuel Batista
@since 22/12/2011
@version MP10
@return Nil
//
//---------------------------------------------------------------------
Static Function fNGIntMU()
	Local cAliasTemp
	Local oTempTable
	Local cTRB  := "NGINTMU"+GetDbExtension()
	Local aDBF  := {{"DTMSG"   , "D", 08, 0},;
					{"HRMSG"   , "C", 08, 0},;
					{"MENSAGEM", "C", 25, 0},;
					{"OPERACAO", "C", 25, 0},;
					{"XML"     , "M", 10, 0}}
	Private aVETINR := {}
	If !File(cTRB)
			cAliasTemp := GetNextAlias()
			
			// Cria arquivos temporarios
			oTempTable := NGFwTmpTbl(cAliasTemp, aDBF, {{"DTMSG","HRMSG","MENSAGEM"}})
			dbSelectArea(cAliasTemp)
			Copy To NGINTMU
			
			// Deleta arquivos temporarios
			oTempTable:Delete()
	Endif

	If Select("NGINTMU") == 0
		USE &cTRB ALIAS NGINTMU NEW SHARED
		If !File("NGINTMU.CDX")
			INDEX ON DTOS(DTMSG)+HRMSG+MENSAGEM TO NGINTMU
		Else
			//Set Index To NGUPDS
			MsOpenIdx("NGINTMU.CDX","DTOS(DTMSG)+HRMSG+MENSAGEM",.T.,,,"NGINTMU.CDX")
			dbSetIndex("NGINTMU.CDX")
		Endif
	EndIf

	dbSelectArea("NGINTMU")

Return*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGRETAUMVPA³ Autor ³In cio Luiz Kolling   ³ Data ³16/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Restaura as variaveis (MV_PAR..)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³vVetR - Vetor com o conteudo dos MV_PAR        - Obrigatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³Usar esta funcao em conjunto com a funcao NGSALVAMVPA       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGRETAUMVPA(vVetR)
Local nF := 0
For nF := 1 To 59
   If ValType(vVetR[nF]) = "C"
      &("MV_PAR"+StrZero(nF,2)) := Space(Len(vVetR[nF]))
   ElseIf ValType(vVetR[nF]) = "N"
      &("MV_PAR"+StrZero(nF,2)) := 0
   ElseIf ValType(vVetR[nF]) = "D"
      &("MV_PAR"+StrZero(nF,2)) := Ctod('  /  /  ')
   Endif
   &("MV_PAR"+StrZero(nF,2)) := vVetR[nF]
Next nF
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGSALVAMVPA³ Autor ³In cio Luiz Kolling   ³ Data ³16/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Salva o conteudo das variaveis (MV_PAR..)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGSALVAMVPA()
Local vVetMvPar := {},nF := 0
For nF := 1 To 59
   Aadd(vVetMvPar,&("MV_PAR"+StrZero(nF,2)))
Next nF
Return vVetMvPar

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGMVPARSX1 ³ Autor ³In cio Luiz Kolling   ³ Data ³14/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega as variaveis das perguntas a partir do SX1 e Altera ³±±
±±³          ³os conteudos                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cvPerg - Grupo das perguntas                   - Obrigatorio³±±
±±³          ³aMatX1 - Matriz com as perguntas para alterar  - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGMVPARSX1(cvPerg,aMatX1)
Local aAreaAp := GetArea(),cPergC := Alltrim(cvPerg)+Space(len(sx1->x1_grupo)-Len(Alltrim(cvPerg)))
If NGIFDICIONA("SX1",cPergC,1,.f.)
   While !Eof() .And. sx1->x1_grupo = cPergC
      nAscan := 0
      If aMatX1 <> Nil
        If !Empty(aMatX1)
           nAscan := aSCAN(aMatX1,{|x| x[1] = sx1->x1_ordem})
        Endif
      Endif
      If nAscan > 0
         If ValType(aMatX1[nAscan,2]) = "C"
            cContX1 := SubStr(aMatX1[nAscan,2],1,SX1->X1_TAMANHO)
         Else
            cContX1 := aMatX1[nAscan,2]
         Endif
      Else
         If sx1->x1_tipo = "C"
            cContX1 := SubStr(SX1->X1_CNT01,1,SX1->X1_TAMANHO)
         ElseIf sx1->x1_Tipo = "N"
            cContX1 := If(sx1->x1_GSC = "C",SX1->X1_PRESEL,Val(SX1->X1_CNT01))
         ElseIf sx1->x1_Tipo = "D"
            cContX1 := Ctod(SX1->X1_CNT01)
         Endif
      Endif
      &("MV_PAR"+SX1->X1_ORDEM) := cContX1
      Dbskip()
   End
Endif
RestArea(aAreaAp)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGCABECEMP ³ Autor ³In cio Luiz Kolling   ³ Data ³28/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao grafica do cabecalho do relatorio                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³No bloco de codigo da funcao chamada pela passagem como pa- ³±±
±±³          ³rametro na funcao NGIMPRGRAFI  (bProcesso)                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCABECEMP()
Local cDetCab := "",nEspaco := 0,nFc := 0,cStartPath := GetSrvProfString("Startpath","")

Li += 40
If Li >= nLinMax
   oPrint:EndPage()    // Finaliza a pagina
   oPrint:StartPage()  // Inicia uma nova pagina
   Li := 0
   //-- Carrega Logotipo para impressao
   cLogo := cStartPath + "LGRL"+SM0->M0_CODIGO+SM0->M0_CODFIL+".BMP"   // Empresa+Filial //NGLOCLOGO() - substituir por isso//
   If !File( cLogo )
      cLogo := cStartPath + "LGRL"+SM0->M0_CODIGO+".BMP"              // Empresa
   Endif
   Li += 20
   // Nome da Empresa / Pagina  / Logotipo
   oPrint:Line(li,30,li,nColMax)
   If File(cLogo)
      li += 50
      oPrint:SayBitmap(li,30, cLogo,400,090)
   Endif
   cDetCab := RptFolha +" " + TRANSFORM(m_pag,'999999')
   li      += 75
   oPrint:say(li,nColMax-300,cDetCab,oCouNew10)

   // Versão
   cDetCab := "SIGA /"+cNomPro+"/v."+cVersao+"  "
   li      += 50
   oPrint:say(li ,30 ,cDetCab,oCouNew10)

   //-- Titulo
   cDetCab := If(lLandScape,Trim(cTitulo),Left(Trim(cTitulo),48))
   nEspaco := (nColMax - Len(AllTrim(cTitulo)) *100 / 6 ) / 2
   oPrint:say(li,nEspaco,cDetCab,oArial12N)

   cDetCab := RptDtRef +" "+ DTOC(dDataBase)
   oPrint:say(li,nColMax-300,cDetCab,oCouNew10)

   // Hora da emissão / Data Emissao
   cDetCab := RptHora+" "+time()
   li      += 50
   oPrint:say(li,30,cDetCab,oCouNew10)

   cDetCab := RptEmiss+" "+DToC(MsDate())
   oPrint:say(li,nColMax-300,cDetCab,oCouNew10)
   li += 50
   oPrint:Line(li,50,li,nColMax)
   oPrint:Box(li,30,nLinMax+50,nColMax)

   If Valtype(cCabec1) = 'A'
      If Len(cCabec1) > 0
         If Valtype(cCabec1) = 'A'
            For nFC := 1 To Len(cCabec1)
               nColP := cCabec1[nFC,2]
               cDesC := cCabec1[nFC,1]
               oPrint:say(Li,nColP,cDesC,oCouNew10N)
            Next nFC
            If Valtype(cCabec2) = 'A'
               If Len(cCabec2) > 0
                  Li += 50
                  oPrint:say(Li,50,cCabec2[nFC,2],cCabec2[nFC,2],oCouNew10N)
               EndIf
            EndIf
         Endif
      Endif
      Li += 50
      oPrint:Line(Li,50-20,Li,nColMax)
   Else
      If Len(Trim(cCabec1)) > 0
         oPrint:say(Li,50,cCabec1,oCouNew10N)
         If Len(Trim(cCabec2)) != 0
            Li += 50
            oPrint:say(Li,50,cCabec2,oCouNew10N)
         EndIf
         Li += 50
         oPrint:Line(Li,50-20,Li,nColMax)
      Endif
   EndIf
   m_pag++
Endif
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGIMPRGRAFI³ Autor ³In cio Luiz Kolling   ³ Data ³28/08/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao grafica                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³bProcesso - Bloco de codigo (funcao)          - Obrigatorio ³±±
±±³          ³lPaisgem  - Tipo do relatorio                 - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGIMPRGRAFI(bProcesso,lPaisagem)
Private lLandScape := If(lPaisagem = Nil,.f.,lPaisagem)
Private nLinMax    := 0, nColMax := 0,Li := 4000,m_pag := 1
Private oCouNew07  := TFont():New("Courier New",07,07,,.F.,,,,.T.,.F.) //-- Modo Normal
Private oCouNew07N := TFont():New("Courier New",07,07,,.T.,,,,.T.,.F.) //-- Modo Negrito(5o parametro New() )
Private oCouNew08  := TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)
Private oCouNew08N := TFont():New("Courier New",08,08,,.T.,,,,.T.,.F.)
Private oCouNew10  := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
Private oCouNew10N := TFont():New("Courier New",10,10,,.T.,,,,.T.,.F.)
Private oCouNew12  := TFont():New("Courier New",12,12,,.F.,,,,.T.,.F.)
Private oCouNew12N := TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)
Private oCouNew15  := TFont():New("Courier New",15,15,,.F.,,,,.T.,.F.)
Private oCouNew15N := TFont():New("Courier New",15,15,,.T.,,,,.T.,.F.)
Private oCouNew21  := TFont():New("Courier New",21,21,,.F.,,,,.T.,.T.)
Private oCouNew21N := TFont():New("Courier New",21,21,,.T.,,,,.T.,.T.)
Private oArial08   := TFont():New("Arial"      ,08,08,,.F.,,,,.T.,.F.)
Private oArial08N  := TFont():New("Arial"      ,08,08,,.T.,,,,.T.,.F.)
Private oArial12   := TFont():New("Arial"      ,12,12,,.F.,,,,.T.,.F.)
Private oArial12N  := TFont():New("Arial"      ,12,12,,.T.,,,,.T.,.F.)
Private oArial16   := TFont():New("Arial"      ,16,16,,.F.,,,,.T.,.F.)
Private oArial16N  := TFont():New("Arial"      ,16,16,,.T.,,,,.T.,.F.)

_SetOwnerPrvt("oPrint",)

//-- Objeto para Impressao grafica
oPrint := TMSPrinter():New(cTitulo)

If lLandScape
   oPrint:SetLandScape() //Modo paisagem
Else
   oPrint:SetPortrait()  //Modo retrato
Endif

nLinMax := If(lLandScape,2300,3100)
nColMax := If(lLandScape,3285,2350)

If bProcesso != NIL
   eval(bProcesso)
   oPrint:EndPage()  // Finaliza a pagina
   oPrint:Preview()  // Visualiza antes de imprimir
Endif
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGPICTESP   ³ Autor ³In cio Luiz Kolling   ³ Data ³20/04/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna a Picture conforme campo da estrutura (Base de Dados)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nCamp - Indicador do campo                     - Obrigatorio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGVISUESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGPICTESP(nCamp)
Local cPicR := "@!",cDeci,cInte,cPicI,cPicF,nCont,YX
If aEstr[nCamp,2] = "N"
   cPicR := Replicate("9",aEstr[nCamp,3])
   If aEstr[nCamp,4] <> 0
      cDeci := "."+Replicate("9",aEstr[nCamp,4])
      cInte := Replicate("9",aEstr[nCamp,3]-(aEstr[nCamp,4]+1))
      cPicI := ""
      cPicF := ""
      nCont := 0
      For YX := Len(cInte) to 1 Step -1
        cPicI += SubStr(cInte,YX,1)
        nCont ++
        If nCont = 3
           If YX <> 1
              cPicF += ","+cPicI
           Else
              cPicF := cPicI+cPicF
           Endif
           nCont := 0
           cPicI := ""
        Endif
      Next YX
      If !Empty(cPicI)
         cPicF := cPicI+cPicF
      Endif
      cPicR  := '@E '+cPicF+cDeci
   Endif
ElseIf aEstr[nCamp,2] = "D"
   cPicR := "99/99/99"
Endif
Return cPicR

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGVISUESP   ³ Autor ³In cio Luiz Kolling   ³ Data ³17/04/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Visualizacao com base na estrutura do arquivo (Base de Dados)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cValias - Alias do arquivo                 - Nao Obrigatorio ³±±
±±³          ³cChav   - Chave de acesso                  - Nao Obrigatorio ³±±
±±³          ³nInd    - Indice de acesso                 - Nao Obrigatorio ³±±
±±³          ³cTit    - Titulo da janela                 - Nao Obrigatorio ³±±
±±³          ³vVCamp  - Vetor com os nome dos campos     - Nao Obrigatorio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³cValias <> Nil, cChav,nInd                 - Obrigatorios    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Exemplo em³NGSX6PAR.PRX                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGVISUESP(cValias,cChav,nInd,cTit,vVCamp)
Local nOpca := 0,cCampo, nX, nY, cCaption, cPict, cValid, cF3,nIn := 1
Local cWhen, nLargSay, nLargGet, oSay, oGet,oBar,lOk,oScroll
Local cBlkGet,cBlkWhen,cBlkVld,nOpcx := 3,oGets := {},aC := {},aSay := {}
Local XX,YX,XP,nCL,aAreaAt := GetArea(),nCOL := 50,l11 := 10,nIntP := 1
Local cTitA := If(cTit = Nil,STR0144,cTit)+" "+If(cValias = Nil,Alias(),cValias)
Local cPicA,lPula,cTitT,cAliAt := If(cValias = Nil,Alias(),cValias)
Private bSet15,bSet24

cTitT := NGSX2NOME(cAliAt)
cTitT := If(!Empty(cTitT),cTitT,cTitA)
cTitT += " - "+STR0145

If cValias <> Nil
   DbselectArea(cValias)
   DbsetOrder(nInd)
   DbSeek(cChav)
Endif

aEstr := Dbstruct()
If vVCamp <> Nil .And. Empty(vVCamp[1])
   nIn := 2
Endif

For xx := nIn to Fcount()
   cPicA := NGPICTESP(xx)
   lPula := .f.
   If nIntP = 1
      nCOL  := 50
      nIntP := 2
   Else
      nCOL := 250+(aEstr[xx,3] * 4)
      If nCOL < 500
         nCOL := 250
         nIntP := 1
         lPula := .t.
      ElseIf nCOL > 500
         nCOL  := 50
         l11 += 13
         nIntP := 2
         nIntP := 1

         If nCOL < 500
            lPula := .t.
            nIntP := 1
         Endif
      Else
         lPula := .t.
      Endif
   Endif

   Aadd(aC,{FieldName(xx),{l11,nCOL},&(FieldName(xx)),cPicA,,,,aEstr[xx,3]*4,CLR_BLUE})
   Aadd(aSay,{l11+2,nCOL-45})

   If nIntP = 2
      If (aEstr[xx,3] * 4)+50 > 200
         lPula := .t.
         nIntP := 1
      Endif
   Endif
    If lPula
      l11 += 13
   Endif
Next xx

DEFINE MSDIALOG odlge TITLE OemToAnsi(cTitT) FROM 0,0 To 450,794 Pixel
   oDlgE:lEscClose := .F.
   oScrollBox := TScrollBox():new(odlge,05,00,221,397,.T.,.T.,.T.)
   For XP := 1 to Len(aC)
      cCampo   := aC[XP,1]
      cCaption := Iif(Empty(aC[XP,3])," ",aC[XP,3])
      cValid   := Iif(Empty(aC[XP,5]),".t.",aC[XP,5])
      cWhen    := Iif(aC[XP,7]==NIL,".t.",Iif(aC[XP,7],".t.",".f."))
      cWhen    := Iif(!(Str(nOpcx,1,0)$"346"),".f.",cWhen)
      cBlkGet  := "{ | u | If( PCount() == 0, "+cCampo+","+cCampo+":= u ) }"
      cBlKVld  := "{|| "+cValid+"}"
      cBlKWhen := "{|| NGWHENESPVI()}"
      oGet     := TGet():New(aC[XP,2,1],aC[XP,2,2],&cBlKGet,oScrollBox,aC[XP,8],,aC[XP,4],&(cBlkVld),,,,.F.,,.T.,,.F.,&(cBlkWhen),.F.,.F.,,.F.,.F.,aC[XP,6],(aC[XP,1]))
      Aadd(oGets,oGet)
   Next XP

   For nCL := nIn To Fcount()
      cCaption := If (vVCamp <> Nil .And. Len(vVCamp) > 0 .And. nCL <= Len(vVCamp),vVCamp[nCL],FieldName(nCL))
      cBlKSay1 := "{|| OemToAnsi('"+cCaption+"')}"
      oSay     := TSay():New(aSay[If(nIn = 2,nCL-1,nCL),1],aSay[If(nIn = 2,nCL-1,nCL),2],&cBlkSay1,oScrollBox,,, .F., .F., .F., .T.,CLR_BLACK,,,, .F., .F., .F., .F., .F. )
      nLargSay := GetTextWidth(0,cCaption) // 2
      cCaption := oSay:cCaption
   Next nCL
Activate Msdialog oDlge Centered On Init EnchoiceBar(oDlge,{||nOpce := 1,oDlge:End()},{||oDlge:End()})
RestArea(aAreaAt)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGRETFUNESP³ Autor ³In cio Luiz Kolling ³ Data ³24/04/2009³09:30³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica os funcionarios que tem a especialidade                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCodEsp - Codigo da especialidade                  - Obrigatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³vArEspR - Vetor com as especialidades                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGRETFUNESP(cCodEsp)
Local aAreaAt := GetArea(),vArEspR := {}
NGIFDBSEEK("ST2",cCodEsp,2)
While !Eof() .And. st2->t2_filial = xFilial("ST2") .And. st2->t2_especia = cCodEsp
   Aadd(vArEspR,st2->t2_codfunc)
   NGDBSELSKIP("ST2")
End
RestArea(aAreaAt)
Return vArEspR

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGFECHATRB ³ Autor ³In cio Luiz Kolling ³ Data ³24/04/2009³09:30³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se tem arquivo para click da direita                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAliTRB  - Alias do arquivo temporario             - Obrigatorio³±±
±±³          ³cArqTRB  - Nome do arquivo temporario              - Nao Obrig. ³±±
±±³          ³lTemFPT  - Tem arquivo memo para cArqTRB           - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³Nil                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGFECHATRB(cAliTRB,cArqTRB,lTemFPT)
dbSelectArea(cAliTRB)
USE
If cArqTRB <> Nil
   FErase(cArqTRB+GetDbExtension())
Endif
If lTemFPt
   ArqTemFPT := cArqTRB + ".FPT"
   If File(ArqTemFPT)
      FErase(ArqTemFPT)
   Endif
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGIFFILSEEK³ Autor ³In cio Luiz Kolling ³ Data ³22/04/2009³09:30³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o registro existe (somente pela filial)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias  - Alias do arquivo                        - Obrigatorio ³±±
±±³          ³cChave  - Chave de acesso  (Somente a filial)     - Obrigatorio ³±±
±±³          ³nIndic  - Indice de acesso                        - Obrigatorio ³±±
±±³          ³lMostr  - Indica se mostra mensagem               - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.T.,.F. - .T. Achou,  .F. Nao achou o registro                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGIFFILSEEK(cAlias,cChave,nIndic,lMostr)
Local lMostT := If(lMostr = Nil,.f.,lMostr),lRetF := .f.

If NGFILNACHAVE(cAlias,nIndic)
   NGDBAREAORDE(cAlias,nIndic)
   lRetF := If(Dbseek(cChave),.t.,.f.)
Endif

If !lRetF .And. lMostT
   MsgInfo(STR0146+NGFINALLINHA(2)+STR0127+"....: "+cAlias+NGFINALLINHA();
          +STR0129+"...: "+cChave+NGFINALLINHA()+STR0128+"...: "+Str(nIndic,2),;
           STR0002)
Endif
Return lRetF

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGIFTRBSEEK³ Autor ³In cio Luiz Kolling ³ Data ³22/04/2009³09:30³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o registro existe (arquivo temporario)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias  - Alias do arquivo                        - Obrigatorio ³±±
±±³          ³cChave  - Chave de acesso                         - Obrigatorio ³±±
±±³          ³nIndic  - Indice de acesso                        - Obrigatorio ³±±
±±³          ³lMostr  - Indica se mostra mensagem               - Nao Obrigat.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³.T.,.F. - .T. Achou,  .F. Nao achou o registro                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico (posiciona e permanece no alias)                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGIFTRBSEEK(cAlias,cChave,nIndic,lMostr)
Local lMostT := If(lMostr = Nil,.f.,lMostr)
NGDBAREAORDE(cAlias,nIndic)
lRetk := If(Dbseek(cChave),.t.,.f.)
If !lRetk .And. lMostT
   MsgInfo(STR0101+NGFINALLINHA(2)+STR0127+"....: "+cAlias+NGFINALLINHA();
          +STR0137+"...: "+cChave+NGFINALLINHA()+STR0128+"...: "+Str(nIndic,2),;
           STR0022)
Endif
Return lRetk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGDICGRASEQ ³ Autor ³ Inacio Luiz Kolling   ³ Data ³27/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Altera o conteudo de campo(s) do dicionario                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias  - Alias do arquivo/tabela               - Obrigatorio³±±
±±³          ³ cChav   - Chave de acesso                       - Obrigatorio³±±
±±³          ³ nInd    - Numero do indice                      - Obrigatorio³±±
±±³          ³ aArCD   - Matriz com os campo e dados           - Obrigatorio³±±
±±³          ³ lTraD   - Trava e destrava registro             - Obrigatorio³±±
±±³          ³ lSeek   - Posicionar antes de gravar            - Nao Obrit. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ .t.     - Alterou , .f. Nao alterou                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³ Ser muito criterioso na utilizacao da funcao.   FUNCIONAL    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGDICGRASEQ(cAlias,cChav,nInd,aArCD,lTraD,lSeek)
Local aAreaAt := GetArea(),lRet := .f.,lTipI := .f.,nFa := 0
Local lSeekLo := If(lSeek = Nil,.f.,lSeek),lGravaA := .T.
If lSeekLo
   lGravaA := NGIFDICIONA(cAlias,cChav,nInd,.f.)
Endif
If lGravaA
   If lTraD
      RecLock(cAlias,.f.)
   Endif
   aEstrD := DbStruct()
   For nFa := 1 To Len(aArCD)
      If Ascan(aEstrD,{|x| x[1] == aArCD[nFa,1]}) > 0
         cCa1 := cAlias+"->"+aArCD[nFa,1]
         If type(cCa1) = Valtype(aArCD[nFa,2])
            lTipI := .t.
         ElseIf type(cCa1) = 'M' .And. Valtype(aArCD[nFa,2]) = 'C'
            lTipI := .t.
         Endif
         If lTipI
            If &(cCa1) <> aArCD[nFa,2]
               &(cCa1) := aArCD[nFa,2]
               lRet := .t.
            Endif
         Endif
      Endif
  Next nFa
  If lTraD
     (cAlias)->(MSUNLOCK())
  Endif
Endif
RestArea(aAreaAt)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGGRAVSEQBAS³ Autor ³ Inacio Luiz Kolling   ³ Data ³27/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Altera o conteudo de campo(s) da base de dados                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias  - Alias do arquivo/tabela               - Obrigatorio³±±
±±³          ³ cChav   - Chave de acesso                       - Obrigatorio³±±
±±³          ³ nInd    - Numero do indice                      - Obrigatorio³±±
±±³          ³ aArCD   - Matriz com os campo e dados           - Obrigatorio³±±
±±³          ³ lTraD   - Trava e destrava registro             - Obrigatorio³±±
±±³          ³ lSeek   - Posicionar antes de gravar            - Nao Obrit. ³±±
±±³          ³ cFili   - Codigo da filial                      - Nao Obrit. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ .t.     - Alterou , .f. Nao alterou                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³ Ser muito criterioso na utilizacao da funcao.   FUNCIONAL    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGGRAVSEQBAS(cAlias,cChav,nInd,aArCD,lTraD,lSeek,cFili)
Local aAreaAt := GetArea(),lRet := .f.,lTipI := .f.,nFa := 0
Local lSeekLo := If(lSeek = Nil,.f.,lSeek),lGravaA := .T.
If lSeekLo
   lGravaA := NGIFDBSEEK(cAlias,cChav,nInd,.f.,cFili)
Endif
If lGravaA
   If lTraD
      RecLock(cAlias,.f.)
   Endif
   aEstrD := DbStruct()
   For nFa := 1 To Len(aArCD)
      If Ascan(aEstrD,{|x| x[1] == aArCD[nFa,1]}) > 0
         cCa1 := cAlias+"->"+aArCD[nFa,1]
         If type(cCa1) = Valtype(aArCD[nFa,2])
            lTipI := .t.
         ElseIf type(cCa1) = 'M' .And. Valtype(aArCD[nFa,2]) = 'C'
            lTipI := .t.
         Endif
         If lTipI
            If &(cCa1) <> aArCD[nFa,2]
               &(cCa1) := aArCD[nFa,2]
               lRet := .t.
            Endif
         Endif
      Endif
  Next nFa
  If lTraD
     (cAlias)->(MSUNLOCK())
  Endif
Endif
RestArea(aAreaAt)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGDELSC1PR ³ Autor ³ In cio Luiz Kolling   ³ Data ³02/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de exclusao de ITEM sc1 atu. SB2 e SD4             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void NGDELETSC1(cvORDEM,cvITEM,cvPROD,CLOCAL)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cvORDEM = ORDEM                                             ³±±
±±³          ³ cvITEM  = ITEM                                              ³±±
±±³          ³ cvPROD  = PRODUTO                                           ³±±
±±³          ³ nQtdPr  = Quantidade                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGDELSC1PR(cvORDEM,cvITEM,cvPROD,cLOCAL,nQtdPr,lDelSD4)
Local cCODOP1 := cvORDEM+cvITEM,nFs := 0,lEstp := .f.,aEstP := {}
Local cCODOP2 := cCODOP1+Space(Len(sc1->c1_op)-Len(cCODOP1))
Local cLocSC1 := If(cLOCAL = NIL,Space(2),cLOCAL),nQtDSC1 := 0

Default lDelSD4 := .T.

If NGIFDBSEEK("SG1",cvPROD,1)
   aEstP := NGESTRUPROD(cvPROD)
   lEstp := .t.
   Aadd(aEstP,{" "," ",cvPROD})
Else
   Aadd(aEstP,{" "," ",cvPROD})
Endif

For nFs := 1 To Len(aEstP)
   cvProdSC := aEstP[nFs,3]
   If lEstp
      cLocSC1 := NGSEEK("SB1",cvProdSC,1,"B1_LOCPAD")
   Endif
   If NGIFDBSEEK("SC1",cvORDEM+cvITEM,4)
      While !eof() .and. sc1->c1_filial == xfilial("SC1") .And. sc1->c1_op == cCODOP2
         If sc1->c1_produto == cvProdSC .and.;
            sc1->c1_tpop == 'F' .And. sc1->c1_local = cLocSC1 .and. Empty(sc1->c1_pedido) .And. Empty(sc1->c1_cotacao)

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Remove o Numero e Item da SC do Pedido de Compra.              ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If NGIFDBSEEK("SC7",SC1->C1_PRODUTO,2)
               While !Eof() .And. xFilial('SC7')+SC1->C1_PRODUTO==SC7->C7_FILIAL+SC7->C7_PRODUTO
                  If SC1->C1_Num+SC1->C1_ITEM == SC7->C7_NUMSC+SC7->C7_ITEMSC
                     RecLock("SC7",.F.)
                     SC7->C7_NUMSC  := Space(Len(SC7->C7_NUMSC))
                     SC7->C7_ITEMSC := Space(Len(SC7->C7_ITEMSC))
                     SC7->(MsUnlock())
                  EndIf
                  NGDBSELSKIP("SC7")
               End
            EndIf
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Subtrai a qtde do Item da SC no arquivo de entrada de estoque  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If NGIFDBSEEK("SB2",cvProdSC+SC1->C1_LOCAL,1)
                RecLock("SB2",.F.)
                SB2->B2_SALPEDI -= (SC1->C1_QUANT-SC1->C1_QUJE)
                SB2->(MsUnlock())
                nQtDSC1 += (SC1->C1_QUANT-SC1->C1_QUJE)
            EndIf
            NGAtuErp("SC1","DELETE")
            NGDELETAREG("SC1")
            Exit
         Endif
         NGDBSELSKIP("SC1")
      End
   Endif

   If lDelSD4 .And. NGIFDBSEEK("SD4",cCODOP2+cvProdSC+If(lEstp,cLocSC1,cLOCAL),2) //.And. lDelSC1
      nQTPD4 := SD4->D4_QTDEORI
      
      If SB1->(Dbseek(xFilial('SB1')+SD4->D4_COD))
			If SB1->B1_LOCALIZ == "S"
				//Verifica lote/endereço
				dbSelectArea("SDC")
				dbSetOrder(2) //DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_OP+DC_TRT+DC_LOTECTL+DC_NUMLOTE+DC_LOCALIZ+DC_NUMSERI
				If dbSeek( xFilial("SDC") + SD4->D4_COD + SD4->D4_LOCAL + SD4->D4_OP )
					RecLock("SDC",.F.)
					dbDelete()
					MsUnlock("SDC")
				EndIf
				
				//Retira o saldo empenhado da tabela SBF
				dbSelectArea("SBF")
				dbSetOrder(02)
				If dbSeek( xFilial("SBF") + SD4->D4_COD + SD4->D4_LOCAL)
					RecLock("SBF",.F.)
					SBF->BF_EMPENHO -= SD4->D4_QUANT
					MsUnlock("SBF")
				EndIf
			EndIf
		EndIf
      
      NGAtuErp("SD4","DELETE")
      NGDELETAREG("SD4")
   Endif
Next nFs

If lEstp
   cLocSC1 := NGSEEK("SB1",cvPROD,1,"B1_LOCPAD")
   If NGIFDBSEEK("SB2",cvProd+cLocSC1,1)
      RecLock("SB2",.F.)
      SB2->B2_SALPEDI -= nQtdPr
      If SB2->B2_SALPEDI < 0
         SB2->B2_SALPEDI := 0
      Endif
      SB2->(MsUnlock())
   EndIf
EndIf

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGALTCAMBAS ³ Autor ³ Inacio Luiz Kolling   ³ Data ³12/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Altera o conteudo de um campo da base de dados                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias  - Alias do arquivo/tabela               - Obrigatorio³±±
±±³          ³ cChav   - Chave de acesso                       - Obrigatorio³±±
±±³          ³ nInd    - Numero do indice                      - Obrigatorio³±±
±±³          ³ cCamp   - Nome do campo                         - Obrigatorio³±±
±±³          ³ cCont   - Conteudo                              - Obrigatorio³±±
±±³          ³ cFili   - Codigo da filial                      - Nao Obrit. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ .t.     - Alterou , .f. Nao alterou                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBSERVACAO³ Ser muito criterioso na utilizacao da funcao.   FUNCIONAL    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGALTCAMBAS(cAlias,cChav,nInd,cCamp,cCont,cFili)
Local aAreaAt := GetArea(),lRet := .f.,lTipI := .f.
If NGIFDBSEEK(cAlias,cChav,nInd,.f.,cFili)
   aEstrD := DbStruct()
   If Ascan(aEstrD,{|x| x[1] == cCamp}) > 0
      cCa1 := cAlias+"->"+cCamp
      If type(cCa1) = Valtype(cCont)
         lTipI := .t.
      ElseIf type(cCa1) = 'M' .And. Valtype(cCont) = 'C'
         lTipI := .t.
      Endif
      If lTipI
         If &(cCa1) <> cCont
            RecLock(cAlias,.f.)
            &(cCa1) := cCont
            (cAlias)->(MSUNLOCK())
            lRet := .t.
         Endif
      Endif
   Endif
Endif
RestArea(aAreaAt)
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGPONTOENTR ³ Autor ³In cio Luiz Kolling   ³ Data ³12/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se existe o ponto de entrada e executa              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cNomPto - Nome do ponto de entrada                Obrigatorio³±±
±±³          ³lTemRet - Tem retorno                             Nao Obrig. ³±±
±±³          ³vVetPar - Parametros                              Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGPONTOENTR(cNomPto,lTemRet,vVetPar)
Local cNomePr := Alltrim(cNomPto)
If NGFUNCRPO("U_"+cNomePr,.f.)
   If lTemRet <> Nil
      If vVetPar <> Nil
         lRetP := ExecBlock(cNomePr,.F.,.F.,vVetPar)
      Else
         lRetP := ExecBlock(cNomePr,.F.,.F.)
      Endif
      Return lRetP
   Else
      If vVetPar <> Nil
         ExecBlock(cNomePr,.F.,.F.,vVetPar)
      Else
         ExecBlock(cNomePr,.F.,.F.)
      Endif
   Endif
Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGEXISTVARIA³ Autor ³In cio Luiz Kolling   ³ Data ³10/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se existe uma variavel e o tipo(opcionol)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cNomV - Nome da variavel                          Obrigatorio³±±
±±³          ³cTipV - Tipo da variavel                          Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³lRetV - .t.,.f.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGEXISTVARIA(cNomV,cTipV)
Return If(cTipV <> Nil,If(Type(cNomV) = cTipV,.t.,.f.),;
                       If(Type(cNomV) <> "U",.t.,.f.))

                       /*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGVERMNTCP ³ Autor ³In cio Luiz Kolling    ³ Data ³06/10/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica o parametros MV_NGMNTCP - Compra pelo padrao MS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICA                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGVERMNTCP()

Local nSizeFil	:= If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(SX6->X6_FIL))

If SuperGetMv('MV_NGMNTCP',.F.,"-1",Space(nSizeFil)) == "-1"
	NGCRIASX6({{'MV_NGMNTCP','C',STR0151,STR0151,STR0151,;
                STR0152,STR0152,STR0152,STR0153,STR0153,STR0153,'N',' ',' ','S'}})
Endif
Return SX6->X6_CONTEUD

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGSAIENC ³ Autor ³ Deivys Joenck         ³ Data ³ 14/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Guarda aTela e aGets na saida do foco na enchoice          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION NGSAIENC(cALIAS,x)
LOCAL lRETURN := .T.

IF nOPCAO == 3 .OR. nOPCAO == 4
   IF !OBRIGATORIO(aGETS,aTELA)
      lRETURN := .F.
   ENDIF
ENDIF
aSVATELA := aCLONE(aTELA)
aSVAGETS := aCLONE(aGETS)
DBSELECTAREA(cALIAS)
RETURN(lRETURN)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGSAIGET  ³Autor ³ Deivys Joenck         ³ Data ³ 14/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Guarda aCols e aHeader quando se sai da GETDADOS           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION NGSAIGET(nG)
If Len(aSVHEADER) >= nG .And. Len(aSVCOLS) >= nG
	aSVHEADER[nG] := aCLONE(aHEADER)
	aSVCOLS[nG]   := aCLONE(aCOLS)
	n             := LEN(aCOLS)
EndIf
RETURN

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGVISUESPE³ Autor ³In cio Luiz Kolling    ³ Data ³29/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Posiciona e visualisa o cadastro                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGVISUESPE(cARQ,cCHAVE)
Local cALIASOV  := Alias()
Local nORDIOLV  := IndexOrd()
Local nRECGARV  := Recno()
Local cCADAOLV  := If(Type("cCADASTRO") = 'A',cCADASTRO,' ')
Local aROTIOLV  := If(Type("aRotina") = 'A',Aclone(aROTINA),{})
Local aAPOS     := If(Type("aPOS") = 'A',Aclone(aPOS),{})
Private aPOS1   := {15,1,95,315}
Private aROTINA := {{STR0154,"AxPesqui" , 0, 1},; //"Pesquisar"
                    {STR0155,"AxVisual", 0, 2}}   //"Visualizar"
If Select(cARQ) > 0
   If NGIFDICIONA("SX2",cARQ,1)
      cCADASTRO := SX2->X2_NOME+" - "+STR0144
      NGDBAREAORDE(cARQ,1)
      Dbseek(xFILIAL(cARQ)+cCHAVE)
      AxVisual(cARQ,RECNO(),2)
   Endif
Endif

DbselectArea(cALIASOV)
cCADASTRO := cCADAOLV
aRotina   := Aclone(aROTIOLV)
aPOS      := Aclone(aAPOS)
NGDBAREAORDE(cALIASOV,nORDIOLV)
Dbgoto(nRECGARV)
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGSOCARACTER³ Autor ³In cio Luiz Kolling   ³ Data ³22/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consistencia do conteudo de uma variavel somente tipo        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cVARIAVEL - Conteudo da variavel                - Obrigatorio³±±
±±³          ³cTIPOCARA - Tipo de caracter (D-Digito,L-Letra) - Nao Obrig. ³±±
±±³          ³cSAIDATEL - Saida via tela                      - Nao Obrig. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GENERICA                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGSOCARACTER(cVARIAVEL,cTIPOCARA,cSAIDATEL)
Local nf := 0,cMENSAF := Space(1), vVetRet := {.t.,Space(1)}
Local lTELA := If(cSAIDATEL = Nil,.T.,cSAIDATEL),lProbV := .f.
Local cTIPO := If(cTIPOCARA = Nil,"L",cTIPOCARA)
If VALTYPE(cVARIAVEL) $ "CM"
   For nf := 1 To Len(Alltrim(cVARIAVEL))
      cCARACV := SubS(cVARIAVEL,nf,1)
      If cTIPO = "D"
         If !Isdigit(cCARACV)
            cMENSAF := STR0156
            Exit
         EndIf
      Else
         If Isdigit(cCARACV)
            cMENSAF := STR0157
            Exit
         EndIf
      EndIf
   Next nf
Else
   lProbV  := .t.
   cMENSAF := STR0158
EndIf

If !Empty(cMENSAF)
   If lTELA
      MsgInfo(If(lProbV,cMENSAF,STR0159+" "+cMENSAF+" - "+Alltrim(cVARIAVEL)),STR0002)
      vVetRet[1] := .f.
   Else
      vVetRet := {.f.,If(lProbV,cMENSAF,STR0159+" "+cMENSAF+" - "+Alltrim(cVARIAVEL))}
   EndIf
Endif
Return If(lTELA,vVetRet[1],vVetRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³NGIMPCAD  ºAutor  ³Wagner S. de Lacerdaº Data ³  25/07/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime o Cadastro (registro) com os campos do dicionario  º±±
±±º          ³ e os dados da tabela.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T. -> Impressao realizada com sucesso.                    º±±
±±º          ³ .F. -> Nao foi possivel realizar a impressao.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cAliasImp -> Obrigatorio;                                  º±±
±±º          ³              Alias (tabela) utilizada para impressao.      º±±
±±º          ³              Utilizado na funcao de Impressao.             º±±
±±º          ³ aChaveImp -> Obrigatorio;                                  º±±
±±º          ³              Array contendo as chaves de pesquisa para os  º±±
±±º          ³              Utilizado na funcao de Impressao.             º±±
±±º          ³ nIndImp ---> Opcional;                                     º±±
±±º          ³              Define o Indice (ordem) da pesquisa dos dados.º±±
±±º          ³              Utilizado na funcao de Impressao.             º±±
±±º          ³ lBreakImp -> Opcional;                                     º±±
±±º          ³              Define se o relatorio deve quebrar as paginas º±±
±±º          ³              a cada registro impresso.                     º±±
±±º          ³              Utilizado na funcao de Impressao.             º±±
±±º          ³              Default: .T. - Quebra por registro.           º±±
±±º          ³ aTitsImp --> Opcional;                                     º±±
±±º          ³              Array contendo os titulos para cada Cadastro. º±±
±±º          ³              Utilizado na funcao de Impressao.             º±±
±±º          ³              Default: {} - vazio.                          º±±
±±º          ³ aNaoImp ---> Opcional;                                     º±±
±±º          ³              Array contendo os campos do dicionario (SX3)  º±±
±±º          ³              que nao devem constar na impressao.           º±±
±±º          ³              Utilizado na funcao de Busca.                 º±±
±±º          ³              Default: {} - vazio.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ³ xx/xx/xxxx ³                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGIMPCAD(cAliasImp, aChaveImp, nIndImp, lBreakImp, aTitsImp, aNaoImp)

Local aAreaOLD := GetArea()

Local nX := {}

Local cField := cDescField := ""
Local uValor := Nil

Default cAliasImp := ""
Default aChaveImp := {}
Default nIndImp   := 1
Default lBreakImp := .T.
Default aTitsImp  := {}
Default aNaoImp   := {}

/* Variaveis para definicao da Impressao */
Private cNomeProg := "NGIMPCAD"
Private nLimite   := 220
Private cTamanho  := "G"
Private aReturn   := {STR0160,1,STR0161,1,2,1,"",1} //"Zebrado"###"Administração"
Private nTipo     := 0
Private nLastKey  := 0
Private cTitulo   := OemToAnsi(STR0162) //"Relatório de Impressão do Cadastro"
Private cDesc1    := OemToAnsi(STR0163+" ") //"Imprime as informações do cadastro de acordo com os campos do dicionário"
Private cDesc2    := OemToAnsi(STR0164) //"e os dados registrados na tabela."
Private cDesc3    := ""
Private cString   := cAliasImp
/**/

/* Variaveis que devem ser PRIVATE para controle do Relatorio */
Private cAliasCAD := cAliasImp
Private aChaveCAD := aChaveImp
Private nIndCAD   := nIndImp
Private lBreakCAD := lBreakImp
Private aTitsCAD  := aTitsImp
Private aNaoCAD   := aNaoImp

Private cNomTblCAD := ""
/**/

If Empty(cAliasCAD) .Or. Len(aChaveCAD) == 0
	MsgInfo(STR0165,STR0037) //"Não foi possível montar o relatório."###"Atenção"
	Return .F.
EndIf

//Nome da Tabela
dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek(cAliasCAD)
	cNomTblCAD := Upper(AllTrim( X2Nome() ))
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Imprime o Cadastro              º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
If FindFunction("TRepInUse") .And. TRepInUse()
	NGIMPCAD02()
Else
	Private cWnRel  := cNomeProg
	Private cCabec1 := ""
	Private cCabec2 := ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWnRel := SetPrint(cString, cWnRel, , cTitulo, cDesc1, cDesc2, cDesc3, .F., "")
	If nLastKey == 27
		Return .F.
	EndIf

	nTipo := If(aReturn[4] == 1, 15, 18)

	SetDefault(aReturn, cString)
	RptStatus({|lEnd| NGIMPCAD01(@lEnd)}, OemToAnsi(STR0166+"...")) //"Imprimindo Relatório" //Modelo 01 - Padrao
EndIf

RestArea(aAreaOLD)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³NGBUSCACADºAutor  ³Wagner S. de Lacerdaº Data ³  25/07/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca os dados do Cadastro.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aBuscaCAD -> Array com os dados do cadastro.               º±±
±±º          ³ .F. -> Nao foi possivel buscar os dados.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObservacao³ Chamar esta funcao atraves de um Processa(...) para poder  º±±
±±º          ³ mostrar a barra de progresso.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ³ xx/xx/xxxx ³                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGBUSCACAD()

Local aAreaOLD := GetArea()

Local aBuscaCAD := aBuscaTemp := {}
Local nX := 0, nLimpa := 0, nPosNao := 0

Local cField := cDescField := ""
Local uValor := Nil

Local aMemo
Local nMemo
Local nLinhasMemo

If Empty(cAliasCAD) .Or. Len(aChaveCAD) == 0
	Return .F.
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Busca os Dados do Cadastro      º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aBuscaCAD  := {}
aBuscaTemp := {}

ProcRegua(Len(aChaveCAD))
For nX := 1 To Len(aChaveCAD)
	IncProc(STR0167+"...") //"Buscando Dados"

	dbSelectArea(cAliasCAD)
	dbSetOrder(nIndCAD)
	If dbSeek(aChaveCAD[nX])
		aBuscaTemp := {}

		RegToMemory(cAliasCAD,.F.)

		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek(cAliasCAD)
		While !Eof() .And. SX3->X3_ARQUIVO == cAliasCAD

			cField := SX3->X3_CAMPO
			cDescField := AllTrim(X3Descric())

			If Len(aNaoCAD) > 0 //Campos do dicionario SX3 que nao devem constar no relatorio
				nPosNao := aScan(aNaoCAD, {|x| AllTrim(x) == AllTrim(cField) })
				If nPosNao > 0
					dbSelectArea("SX3")
					dbSkip()
					Loop
				EndIf
			EndIf

			If SX3->X3_TIPO == "M" .And. Type("oReport") == "O" //No relatorio personalizavel, os campos Memo nao serao impressos
				dbSelectArea("SX3")
				dbSkip()
				Loop
			EndIf

			//Retira os enters
			cDescField := StrTran(cDescField, Chr(13), "")
			cDescField := StrTran(cDescField, Chr(10), "")

			If SX3->X3_CONTEXT <> "V" .Or. SX3->X3_TIPO == "M"
				If SX3->X3_TIPO == "M"
					uValor := cAliasCAD+"->"+cField
				Else
					uValor := &(cAliasCAD+"->"+cField)
				EndIf
				aMemo := {}

				If SX3->X3_TIPO == "D"
					uValor := DTOC(uValor)
				ElseIf SX3->X3_TIPO == "N"
					uValor := Transform(uValor, AllTrim(SX3->X3_PICTURE))
				ElseIf SX3->X3_TIPO == "M"
					nLinhasMemo := MLCOUNT(&(uValor),60)
					If nLinhasMemo > 0
						For nMemo := 1 To nLinhasMemo
							aAdd(aMemo, MemoLine(&(uValor),60,nMemo))
						Next nMemo
					Else
						uValor := " "
					EndIf
				Else
					uValor := AllTrim(uValor)
				EndIf

				If Len(aMemo) == 0
					aAdd(aBuscaTemp, {cDescField, uValor})
				Else
					aAdd(aBuscaTemp, {cDescField, aMemo })
				EndIf
			ElseIf SX3->X3_CONTEXT == "V"
				uValor := CriaVar(cField,.T.)
				aAdd(aBuscaTemp, {cDescField, uValor})
			EndIf

			dbSelectArea("SX3")
			dbSkip()
		End

		//--- Limpa o conteudo do array, porque campos vazios devem possuir Espaco em Branco
		For nLimpa := 1 To Len(aBuscaTemp)
			If Empty(aBuscaTemp[nLimpa][2]) .And. ValType(aBuscaTemp[nLimpa][2]) <> "N"
				aBuscaTemp[nLimpa][2] := Space(1)
			EndIf
		Next nLimpa

		aAdd(aBuscaCAD, aBuscaTemp)
	EndIf
Next nX

RestArea(aAreaOLD)

Return aBuscaCAD

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³NGIMPCAD01ºAutor  ³Wagner S. de Lacerdaº Data ³  25/07/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a impressao do Cadastro no Modelo 01 - Padrao.     º±±
±±º          ³ (Imprime o Relatorio Padrao)                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T. -> Impressao realizada com sucesso.                    º±±
±±º          ³ .F. -> Nao foi possivel realizar a impressao.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ lEnd ------> Obrigatorio;                                  º±±
±±º          ³              Controla o Cancelamento do Relatorio pelo     º±±
±±º          ³              usuario.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObservacao³ Chamar esta funcao atraves de um RptStatus(...) para poder º±±
±±º          ³ mostrar a barra de progresso.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ³ xx/xx/xxxx ³                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGIMPCAD01(lEnd)

Local aAreaOLD := GetArea()

Local aImprime := {}
Local nRegs := 0
Local nColuna := 001
Local nCAD := 0, nDados := 0, nMemo := 0

Local nTamDesc := SX3->(Len(SX3->X3_DESCRIC))

Local cRodaTxt := "" //Variavel para controle do Relatorio
Local nCntImpr := 0 //Variavel para controle do Relatorio

Private Li := 80, m_pag := 1 //Variaveis para controle do Relatorio

Private aImpCAD01  := {}
Private cTitPagina := "" //Variavel para o Titulo da Pagina

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Busca os Dados para a Impressao º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
Processa({|| aImpCAD01 := aClone( NGBUSCACAD() ) }, OemToAnsi(STR0168+"...")) //"Processando Relatório"

If Len(aImpCAD01) == 0
	MsgInfo(STR0169,STR0037) //"Não há dados para imprimir o relatório."###"Atenção"
	Return .F.
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Realiza a Impressao do Cadastro º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
SetRegua(Len(aImpCAD01))

For nCAD := 1 To Len(aImpCAD01)

	IncRegua()

	If lEnd
		MsgStop(STR0170+"!",STR0037) //"Relatório cancelado pelo usuário"###"Atenção"
		Return .F.
	EndIf

	//Recebe o Titulo da Pagina
	If Len(aTitsCAD) == Len(aImpCAD01)
		cTitPagina := aTitsCAD[nCAD]
	Else
		cTitPagina := ""
	EndIf

	//Quebra a Pagina
	If nCAD == 1 //Primeiro Cadastro
		NGIMPCADLI(80)
	ElseIf nCAD > 1
		If lBreakCAD //Quebra por Cadastro
			NGIMPCADLI(80)
		Else
			NGIMPCADLI(2,.T.)
		EndIf
	EndIf

	//Imprime os Dados Cadastrais
	aImprime := aClone( aImpCAD01[nCAD] )
	nRegs    := 1
	nColuna  := 001

	For nDados := 1 To Len(aImprime)
		If lEnd
			MsgStop(STR0170+"!",STR0037) //"Relatório cancelado pelo usuário"###"Atenção"
			Return .F.
		EndIf

		If nRegs > 2
			nRegs := 1

			NGIMPCADLI()
			nColuna := 001
		ElseIf nRegs == 2
			nColuna := 100
		EndIf

		@ Li,nColuna PSAY OemToAnsi(AllTrim(aImprime[nDados][1])) + Replicate(".",(nTamDesc - Len(AllTrim(aImprime[nDados][1])))) + ":"

		nColuna += 31

		If ValType(aImprime[nDados][2]) <> "A"
			@ Li,nColuna PSAY OemToAnsi(aImprime[nDados][2])
		Else
			For nMemo := 1 To Len(aImprime[nDados][2])
				If nMemo > 1
					NGIMPCADLI()
				EndIf
				@ Li,nColuna PSAY OemToAnsi(aImprime[nDados][2][nMemo])
			Next nMemo
		EndIf

		nRegs++
	Next nDados
Next nCAD

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Finaliza a Impressao            º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
Roda(nCntImpr, cRodaTxt, cTamanho)

Set Device To Screen
If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(cWnRel)
EndIf
MS_FLUSH()

RestArea(aAreaOLD)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³NGIMPCAD02ºAutor  ³Wagner S. de Lacerdaº Data ³  25/07/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a impressao do Cadastro no Modelo 02 - Personali-  º±±
±±º          ³ zavel. (Imprime o Relatorio Personalizavel)                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T. -> Impressao realizada com sucesso.                    º±±
±±º          ³ .F. -> Nao foi possivel realizar a impressao.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ³ xx/xx/xxxx ³                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGIMPCAD02()

Local aAreaOLD := GetArea()

Private aImpCAD02 := {}
Private oReport, oSection0
Private nATU, nPROC

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Realiza a Impressao do Cadastro º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
oReport := fCAD02Def()
oReport:SetLandscape() //Default Paisagem
oReport:PrintDialog()

RestArea(aAreaOLD)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fCAD02Def ºAutor  ³Wagner S. de Lacerdaº Data ³  25/07/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define relatorio personalizavel.                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T. -> Sucesso.                                            º±±
±±º          ³ .F. -> Ocorreram erros.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ NGIMPCAD02                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ³ xx/xx/xxxx ³                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fCAD02Def()

Local oCell

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New(cNomeProg, cTitulo, , {|oReport| fCAD02Prnt()}, cDesc1+cDesc2+cDesc3)

Pergunte(oReport:uParam,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Section 0 - Cadastro            º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
oSection0 := TRSection():New(oReport, cNomTblCAD, {cAliasCAD} )
	oCell := TRCell():New(oSection0, "CAMPO1"  , "" , STR0171, ""  , 30, .T./*lPixel*/, {|| fCAD02Trat(nATU, nPROC-1,1) }/*code-block de impressao*/ ) //"Campo"
	oCell := TRCell():New(oSection0, "CONTEUD1", "" , STR0172, "@!", 50, .T./*lPixel*/, {|| fCAD02Trat(nATU, nPROC-1,2) }/*code-block de impressao*/ ) //"Conteúdo"
	oCell := TRCell():New(oSection0, "CAMPO2"  , "" , STR0171, ""  , 30, .T./*lPixel*/, {|| fCAD02Trat(nATU, nPROC,1)   }/*code-block de impressao*/ ) //"Campo"
	oCell := TRCell():New(oSection0, "CONTEUD2", "" , STR0172, "@!", 50, .T./*lPixel*/, {|| fCAD02Trat(nATU, nPROC,2)   }/*code-block de impressao*/ ) //"Conteúdo"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fCAD02PrntºAutor  ³Wagner S. de Lacerdaº Data ³  25/07/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime o relatorio personalizavel.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T. -> Sucesso.                                            º±±
±±º          ³ .F. -> Ocorreram erros.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ NGIMPCAD02                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ³ xx/xx/xxxx ³                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fCAD02Prnt()

Local aImprime := {}
Local nCAD, nDados

Private oTitFont := Nil
Private nTitCol  := 030

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Busca os Dados para a Impressao º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
Processa({|| aImpCAD02 := aClone( NGBUSCACAD() ) }, OemToAnsi(STR0158+"...")) //"Processando Relatório"

If Len(aImpCAD02) == 0
	MsgInfo(STR0174,STR0037) //"Não há dados para imprimir o relatório."###"Atenção"
	Return .F.
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Realiza a Impressao do Cadastro º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
oReport:SetMeter(Len(aImpCAD02))

For nCAD := 1 To Len(aImpCAD02)
	oReport:IncMeter()

	aImprime := aClone( aImpCAD02[nCAD] )
	nATU   := nCAD
	nDados := 0

	If oReport:Cancel()
		MsgStop(STR0170+"!",STR0037) //"Relatório cancelado pelo usuário"###"Atenção"
		Return .F.
	EndIf

	//Recebe o Titulo da Pagina
	If Len(aTitsCAD) == Len(aImpCAD02)
		cTitPagina := aTitsCAD[nCAD]
	Else
		cTitPagina := ""
	EndIf

	//Quebra a Pagina
	If nCAD == 1 //Primeiro Cadastro
		oReport:StartPage()
		oTitFont := oReport:oPrint:oFont
	ElseIf nCAD > 1 .And. lBreakCAD //Quebra por Cadastro
		oReport:EndPage()
		oReport:StartPage()
	EndIf
	NGIMPCADLI(80)

	oSection0:Init()
	While nDados <= Len(aImprime)
		nDados += 2

		nPROC := nDados
		oSection0:PrintLine()
	End
	oSection0:Finish()
Next nCAD

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fCAD02TratºAutor  ³Wagner S. de Lacerdaº Data ³  25/07/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Trata a impressao dos Dados do dicionario.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ uRet -> Retorno do campo.                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nAtual -> Obrigatorio;                                     º±±
±±º          ³           Indica o Cadastro que esta sendo impresso.       º±±
±±º          ³ nCont --> Obrigatorio;                                     º±±
±±º          ³           Indica posicao do array na impressao.            º±±
±±º          ³ nPos ---> Obrigatorio;                                     º±±
±±º          ³           Indica qual a informacao a ser impressa.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MNTC755                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ³ xx/xx/xxxx ³                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fCAD02Trat(nAtual, nCont, nPos)

Local aTemp := {}
Local uRet := " "

Local nTamDesc := SX3->(Len(SX3->X3_DESCRIC))

aTemp := aClone(aImpCAD02[nAtual])

If Len(aTemp) >= nCont
	uRet := aTemp[nCont][nPos]
	If nPos == 1
		uRet += Replicate(".",(nTamDesc - Len(uRet))) + ":"
	EndIf
EndIf

Return uRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³NGIMPCADLIºAutor  ³Wagner S. de Lacerdaº Data ³  25/07/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Soma a linha do relatorio de Impressao do Cadastro.        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T.                                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nLinhas ---> Opcional;                                     º±±
±±º          ³              Indica a quantidade de linhas a acrescentar.  º±±
±±º          ³              Default: 1.                                   º±±
±±º          ³ lImpCabec -> Opcional;                                     º±±
±±º          ³              Indica se deve forcar a impressao do titulo   º±±
±±º          ³              (cabecalho).                                  º±±
±±º          ³               .T. - Forca a impressao                      º±±
±±º          ³               .F. - Nao forca a impressao                  º±±
±±º          ³              Default: .F.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ³ xx/xx/xxxx ³                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGIMPCADLI(nLinhas, lImpCabec)

Default nLinhas := 1
Default lImpCabec := .F.

If Type("oReport") <> "O"
	Li += nLinhas

	If Li > 58
		Cabec(cTitulo, cCabec1, cCabec2, cNomeProg, cTamanho, nTipo, , .F.) //Nao imprime parametros

		lImpCabec := .T.
	EndIf

	If lImpCabec
		If !Empty(cTitPagina)
			@ Li,001 PSAY OemToAnsi(Upper(cTitPagina))
			NGIMPCADLI()
			@ Li,000 PSAY Replicate("-",nLimite)
		EndIf
		NGIMPCADLI(2)
	EndIf
Else
	If !Empty(cTitPagina)
		oReport:Say(oReport:Row(), nTitCol, OemToAnsi(Upper(cTitPagina)), oTitFont, oSection0:nCLRBACK, oSection0:nCLRFORE)
		oReport:SkipLine()
		oReport:FatLine()
		oReport:SkipLine()
	EndIf
EndIf

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} NGNextNum
Traz o proximo numero sequencia de uma tabela contando com numeros deletados junto
cTabela - Tabela que deseja retornar o conteudo
cCampo  - Campo da tabela que deseja retornar o conteudo
@author Tainã Alberto Cardoso
@since 24/01/2014
@version MP11
@return
/*/
//---------------------------------------------------------------------
Function NGNextNum(cTabela,cCampo)
	Local cAliasQry, cQuery
	Local cNumero := ""
	Local cFilQuery := If(SubStr(cTabela,1,1) == "S",SubStr(cTabela,2),cTabela)
	If FindFunction("NGCONVINDICE")
	   cDesInd := Alltrim(NGSEEKDIC("SIX",cTabela+NGCONVINDICE(1,"N"),1,'CHAVE'))
	   nPosTra := At("_",cDesInd)
	   If nPosTra > 0
	      nPosMai := At("+",cDesInd)
	      cFilInc := If(nPosMai > 0,SubStr(cDesInd,nPosTra+1,(nPosMai-1)-nPosTra),;
	                                SubStr(cDesInd,nPosTra+1,Len(cDesInd)-nPosTra))
	      lTemFilI := 'FILIAL' $ cFilInc
	   Endif
	Endif
	cAliasQry := GetNextAlias()
	cQuery := " SELECT MAX("+cCampo+") AS NUMERO "
	cQuery += " FROM "+RetSqlName(cTabela)+" "
	cQuery += " WHERE "+cFilQuery+"_FILIAL='"+xFilial(cTabela)+"'"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	If !Eof()
		cNumero := (cAliasQry)->NUMERO
	Else
		cNumero := STRZero(1,Len(cCampo))
	End
Return Soma1(cNumero,Len(cCampo))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³NGLegenda ºAutor  ³Inacio Luiz Kolling º Data ³  23/06/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta uma tela de Legenda.                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T.                                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cTitulo --> Obrigatorio;                                   º±±
±±º          ³             Define o Titulo da Janela.                     º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³ cLegenda -> Obrigatorio;                                   º±±
±±º          ³             Define o Subtitulo da Janela.                  º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³ aLegenda -> Obrigatorio;                                   º±±
±±º          ³             Define o array (matriz) com a legenda,         º±±
±±º          ³             seguindo o formato:                            º±±
±±º          ³                [x][1] - Imagem no Repositorio              º±±
±±º          ³                [x][2] - Descricao/Legenda da imagem        º±±
±±º          ³ nModelo --> Opcional;                                      º±±
±±º          ³             Indica o Modelo da janela da legenda.          º±±
±±º          ³                1 - Modelo padrao do Protheus               º±±
±±º          ³                2 - Janela Personalizada da NG              º±±
±±º          ³             Default: 1                                     º±±
±±º          ³ aModelo --> Opcional;                                      º±±
±±º          ³             Indica as informacoes necessarias para montar  º±±
±±º          ³             a janela personalizada:                        º±±
±±º          ³                [1] - Altura da Imagem                      º±±
±±º          ³                [2] - Largura da Imagem                     º±±
±±º          ³                [3] - Largura do Texto                      º±±
±±º          ³                [4] - Quantidade de Secoes (colunas)        º±±
±±º          ³             (este parametro e' obrigatorio caso o modelo   º±±
±±º          ³              'nModelo' seja 2; caso nao venha definido, o  º±±
±±º          ³              modelo 1 sera setado automaticamente)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºWagner S. L.³ 27/12/2012 ³ - Implementada uma tela personalizada para  º±±
±±º            ³            ³ a Legenda.                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NGLegenda(cTitulo, cLegenda, aLegenda, nModelo, aModelo)

Local oDlgPai    := If(Type("oMainWnd") == "O", oMainWnd, GetWndDefault())
Local oDlgLgnd   := Nil
Local oPnlLgnd   := Nil, oPnlTop := Nil, oPnlAll := Nil
Local oObjScroll := Nil
Local oLgndFont  := TFont():New(, , 16, .T., .T.)

Local nDlgHeight := 0, nMaxHeight := 400
Local nDlgWidth  := 0, nMaxWidth  := 600
Local nTamPnlTop := 030

Local nTopIni    := 05 //Posicao Real ao Topo em que a legenda esta
Local nTopPos    := 0 //Posicao Real ao Topo em que a legenda esta
Local nLeftIni   := 10 //Posicao Real a Esquerda em que a legenda esta
Local nLeftPos   := 0 //Posicao Real a Esquerda em que a legenda esta

Local nImgHeight := 15 //Altura da Imagem
Local nImgWidth  := 15 //Largura da Imagem
Local nTxtWidth  := 100 //Largura do Texto da Imagem
Local nQtdeSecao := 1 //Quantidade Secoes (Colunas)
Local nImgsSecao := 0 //Quantidade de Imagems por Secao

Local nQtde := 0  , nX    := 0
Local uAux1 := Nil, uAux2 := Nil

Default cTitulo  := ""
Default cLegenda := ""
Default aLegenda := ""
Default nModelo  := 1
Default aModelo  := {}

Private aShowLgnd := aClone( aLegenda )

//Valida os parametros do Titulo e Subtitulo
If Empty(cTitulo)
	cTitulo := If(ValType(cCadastro) == "C", cCadastro, STR0175) //"Legenda"
EndIf
If Empty(cLegenda)
	cLegenda := STR0175 //"Legenda"
EndIf

If nModelo == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Legenda Padrao do Protheus      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BrwLegenda(cTitulo, cLegenda, aShowLgnd)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Janela Personalizada da Legenda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Valida as Definicoes do Modelo
	nImgHeight := If(Len(aModelo) >= 1 .And. ValType(aModelo[1]) == "N", aModelo[1], nImgHeight)
	nImgWidth  := If(Len(aModelo) >= 2 .And. ValType(aModelo[2]) == "N", aModelo[2], nImgWidth)
	nTxtWidth  := If(Len(aModelo) >= 3 .And. ValType(aModelo[3]) == "N", aModelo[3], nTxtWidth)
	nQtdeSecao := If(Len(aModelo) >= 4 .And. ValType(aModelo[4]) == "N", aModelo[4], nQtdeSecao)

	//Calcula a distribuicao em Secoes (colunas)
	If nQtdeSecao > 1
		nImgsSecao := Len(aShowLgnd) / nQtdeSecao
		If (nImgsSecao % Int(nImgsSecao)) > 0 //Se for ponto flutuante
			nImgsSecao := Int(nImgsSecao) + 1 //arredonda para 1 a mais
		EndIf
	EndIf

	//Calcula o Tamanho da Janela
	nDlgHeight := nTamPnlTop + (Len(aShowLgnd) * (nImgHeight*2))
	nDlgWidth  := (250 + nTxtWidth) * nQtdeSecao
	//Tamanho Maximo
	nDlgHeight := If(nDlgHeight > nMaxHeight, nMaxHeight, nDlgHeight)
	nDlgWidth  := If(nDlgWidth > nMaxWidth, nMaxWidth, nDlgWidth)

	//--- Monta a Legenda
	DEFINE MSDIALOG oDlgLgnd TITLE cTitulo FROM 0,0 TO nDlgHeight,nDlgWidth OF oDlgPai PIXEL

		//Painel Pai do Dialog
		oPnlLgnd := TPanel():New(01, 01, , oDlgLgnd, , , , CLR_BLACK, CLR_WHITE, 100, 100)
		oPnlLgnd:Align := CONTROL_ALIGN_ALLCLIENT

			//Painel TOP
			oPnlTop := TPanel():New(01, 01, , oDlgLgnd, , , , CLR_BLACK, CLR_WHITE, 100, nTamPnlTop)
			oPnlTop:Align := CONTROL_ALIGN_TOP

				//Subtitulo da Janela
				TSay():New(010, nLeftIni, {|| cLegenda }, oPnlTop, , oLgndFont, , , , .T., CLR_BLACK, CLR_WHITE, 100, 020)

				//GroupBox de Enfeite
				TGroup():New(019, 003, 021, (nDlgWidth*0.50), , oPnlTop, , , .T.)

			//Painel ALL
			oPnlAll := TPanel():New(01, 01, , oDlgLgnd, , , , CLR_BLACK, CLR_WHITE, 100, 100)
			oPnlAll:Align := CONTROL_ALIGN_ALLCLIENT

				//ScrollBox
				oObjScroll := TScrollBox():New(oPnlAll, 0, 0, 100, 100, .T., .T., .T.)
				oObjScroll:nClrPane := CLR_WHITE
				oObjScroll:Align := CONTROL_ALIGN_ALLCLIENT

				//Monta as Imagens e os Textos da Legenda
				nTopPos  := nTopIni
				nLeftPos := nLeftIni
				nQtde    := 0
				For nX := 1 To Len(aShowLgnd)

					//Define a Posicao
					If nQtdeSecao > 1 .And. nQtde > nImgsSecao
						nTopPos  := nTopIni //Redefine a posicao ao Topo

						//Calcula qual a melhor posicao a Esquerda
						uAux1 := (nImgWidth + nTxtWidth + nLeftIni) //Posicao acrescentada da minima
						uAux2 := (nDlgWidth * 0.50) - nTxtWidth - nImgWidth - nLeftIni //Posicao maxima da Janela menos o conteudo (para melhor ajustar as colunas)


						nLeftPos := If(uAux2 >= uAux1, uAux2, uAux1) //Redefine a posicao a Esquerda (dando preferencia para o melhor ajuste das colunas 'uAux2')

						nQtde := 0
					EndIf

					nQtde++
					//Imagem
					TBitmap():New(nTopPos, nLeftPos, nImgHeight, nImgWidth, , &("aShowLgnd["+cValToChar(nX)+"][1]"), .T., oObjScroll,;
						 			, , .F., .F., , , .T., , .T., , .F.)
					//Descricao
					TSay():New(nTopPos+(nImgHeight/4), (nImgWidth+nLeftPos), &("{|| aShowLgnd["+cValToChar(nX)+"][2] }"), oObjScroll,;
									, , , , , .T., CLR_BLACK, CLR_WHITE, nTxtWidth, nImgHeight)

					//Acrescenta a Posicao ao Topo
					nTopPos += nImgHeight

				Next nX

	ACTIVATE MSDIALOG oDlgLgnd CENTERED
EndIf

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} NGCALCUSMD
Converte valor conforme conforme moeda repassada.

@param cCodIn Codigo do Insumo
@param cTipr  Tipo do Insumo
@param nQuant Quantidade
@param cLocal Local estoque (Almoxarifado)
@param cTipoH Tipo de Unidade de Hora
@param cEmp   Codigo da Empresa
@param cFil   Codigo da Filial
@param nRecur Quantidade de Recurso
@param cMoeda Moeda utilizada para conversao

@author Hugo R. Pereira
@since 28/05/2012
@version MP10
@return nValor Valor conforme a moeda repassada
/*/
//---------------------------------------------------------------------
Function NGCALCUSMD(cCodIn, cTipr, nQuant, cLocal, cTipoH, cEmp, cFil, nRecur, cMoeda)

	Local nCusto     := 0
	Private cMdCusto := "1"

	nCusto := NGCALCUSTI(cCodIn, cTipr, nQuant, cLocal, cTipoH, cEmp, cFil, nRecur,, cMoeda)

Return {nCusto, cMdCusto}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NGMEMOSYP ³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³ 18.03.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Busca memo da tabela SYP                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cChSYP  -> Campo com chave de relacionamento com SYP        ³±±
±±³          ³cFIL -> Codigo da Filial (opcional)                         ³±±
±±³          ³cEMP -> Codigo da Empresa (opcional)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³NGPROXMAN                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGMEMOSYP(cChSYP,cFIL,cEMP)
Local cMM := " "
Local aAREA := GetArea()

If cEMP <> NIL
	//Abre Arquivo SYP___ da empresa cEMP
	NGPrepTBL({{"SYP"}},cEMP)
EndIf

cFilSYP := NGTROCAFILI("SYP",cFIL,cEMP)

If !Empty(cChSYP)
 DbSelectArea("SYP")
 DbSetOrder(1)
 If DbSeek(cFilSYP+cChSYP)
  cMM := MSMM(SYP->YP_CHAVE,,,,3)
 EndIf
EndIf
RestArea(aAREA)

Return cMM

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGDOCPRINT ³ Autor ³ Thiago Olis Machado  ³ Data ³07/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime os documentos relacionados ao Banco de Conhecimento ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAMNT,SIGAMDT,SIGASGA                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³cCodEnt = Codigo da entidade a ser impressa                 ³±±
±±³          ³          Exemplo: "ST9"                                    ³±±
±±³          ³cFilEnt = Filial da entidade a ser impressa                 ³±±
±±³          ³cCodRel = Codigo do Relacionamento da entidade              ³±±
±±³          ³          Exemplo: "CA001"                                  ³±±
±±³          ³nIMPVIS = Indica se deve imprimir ou abrir o arquivo do     ³±±
±±³          ³          banco do conhecimento (1 = Abrir, 2=Imprimir)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NgDocPrint(cCodEnt,cFilEnt,cCodRel,nIMPVIS)
Local cFileName := ""
Local cParam    := ""
Local cDir      := ""
Local cDrive    := ""
Local cDirDocs  := MsDocPath()
Local nIMPV     := If(nIMPVIS == Nil,2,nIMPVIS)

DbSelectArea("AC9")
DbSetOrder(2)
DbSeek(xFilial("AC9")+cCodEnt+cFilEnt+cCodRel)

While !Eof() .and. AC9->AC9_FILIAL == xFilial("AC9") .and.;
                    AC9->AC9_FILENT == cFilEnt        .and.;
                    AC9->AC9_ENTIDA == cCodEnt			.and.;
                    AllTrim(AC9->AC9_CODENT) == AllTrim(cCodRel)

	DbSelectArea("ACB")
	DbSetOrder(1)
	DbSeek(xFilial("ACB")+AC9->AC9_CODOBJ)

	cFileName := GetTempPath() + AllTrim( ACB->ACB_OBJETO )

	SplitPath(cFileName, @cDrive, @cDir )
	cDir := Alltrim(cDrive) + Alltrim(cDir)
	cTempPath := GetTempPath()
	cPathFile := cDirDocs + "\" + AllTrim( ACB->ACB_OBJETO )

	Processa( { || lCopied := CpyS2T( cPathFile, cTempPath, .T. ) }, "Transferindo objeto", "Aguarde...",.F.)

	If nIMPV == 1 //Abri o arquivo para visualizacao
   	nRet := ShellExecute("Open",cFileName,cParam,cDir, 1 )
	Else          //Imprimi
	   nRet := ShellExecute("print",cFileName,cParam,cDir, 1 )
	EndIf

	DbSelectArea("AC9")
	DbSetOrder(2)
	DbSkip()
End

Return .t.


cFilSYP := NGTROCAFILI("SYP",cFIL,cEMP)

If !Empty(cChSYP)
	DbSelectArea("SYP")
	DbSetOrder(1)
	If DbSeek(cFilSYP+cChSYP)
		cMM := MSMM(SYP->YP_CHAVE,,,,3)
	EndIf
EndIf
RestArea(aAREA)

Return cMM

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGIntPIMS ³ Autor ³ Felipe Nathan Welter  ³ Data ³ 28/09/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Centraliza o envio de mensagem para integracao com o sistema³±±
±±³          ³PIMS atraves do EAI.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGIntPIMS(cAlias,nRecNo,nOp)

	Local aCampos := {}, aFields := {}
	Local nX := 0
	Private aLoadVar := {} //utilizada em PIMSGeraXML

	dbSelectArea(cAlias)
	dbGoTo(nRecNo)

	If !Eof() .And. SuperGetMV("MV_PIMSINT",.F.,.F.) .And. FindFunction("PIMSGeraXML")

		If cAlias == "TPN"

			If nOp == 3 .Or. nOp == 4 .Or. nOp == 5
				ST9->(dbSetOrder(01))
				ST9->(dbSeek(xFilial("ST9")+TPN->TPN_CODBEM))

				oStruct := FWFormStruct(1,"ST9")

				aFields := {"T9_CLIENTE","T9_LOJACLI","T9_SITBEM","T9_DTVENDA","T9_COMPRAD","T9_NFVENDA"}


				For nX := 1 To Len(aFields)
					nPos := aSCan(oStruct:aFields,{|x| x[3] = aFields[nX]})
					If nPos > 0
						aField := aClone(oStruct:aFields[nPos])
						aAdd(aCampos,aField)
						aAdd(aLoadVar,{aFields[nX],ST9->&(aFields[nX])})
					EndIf
				Next nX

				oStruct := FWFormStruct(1,"ST9")
				nPos := aSCan(oStruct:aFields,{|x| x[3] = "T9_MODELO"})
				If nPos > 0
					aAdd(aCampos,oStruct:aFields[nPos])
					oStruct:aFields[nPos][3] := "OPER"
					aAdd(aLoadVar,{"OPER",nOp})
				EndIf

				//Envia duas mensagens consecutivas, a primeira como Exclusao, a segunda de Inclusao (necessidade PIMS)
				If nOp == 3 .Or. nOp == 4
					For nX := 1 To 2
						nPos := asCan(aLoadVar,{|x| x[1] == "OPER"})
						If nPos > 0
							aLoadVar[nPos,2] := If(nX==1,5,3)
						EndIf
						PIMSGeraXML("UsageOfAssets","Utilizacao de Bens","2","TPN",aCampos)
					Next nX
				Else
					PIMSGeraXML("UsageOfAssets","Utilizacao de Bens","2","TPN",aCampos)
				EndIf

			EndIf

		ElseIf cAlias == "ST6"

			If nOp == 3 .Or. nOp == 4
				PIMSGeraXML("OperativeGroup","Grupo Operativo","2","ST6")
				PIMSGeraXML("OperationalCategory","Categoria Operacional","2","ST6")
			EndIf

		ElseIf cAlias == "ST7"

			If nOp == 3 .Or. nOp == 4
				PIMSGeraXML("AssetManufacturer","Fabricante de Bem","2","ST7")
			EndIf

		ElseIf cAlias == "TQR"

			If nOp == 3 .Or. nOp == 4
				PIMSGeraXML("ModelType","Tipo Modelo","2","TQR")
			EndIf

		ElseIf cAlias == "ST9"

			If nOp == 3 .Or. nOp == 4
				PIMSGeraXML("Asset","Bens","2","ST9")
			EndIf

		ElseIf cAlias == "SHB"

			If nOp == 3 .Or. nOp == 4
				PIMSGeraXML("WorkCenter","Centro de Trabalho","2","SHB")
			EndIf

		EndIf

	EndIf

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NGSX2EXIST³ Autor ³Evaldo Cevinscki Jr.   ³ Data ³19/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Checa no SX2 se a tabela informada no parametro existe      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cExistAlias- Alias da Tabela                   - Obrigatorio³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ lExistAlias = .t./.f.                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGSX2EXIST(cExistAlias)
Local aAreaA := GetArea()
Local lExistAlias := .f.

DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek(cExistAlias)
	lExistAlias := .t.
Else
	lExistAlias := .f.
EndIf
RestArea(aAreaA)

Return lExistAlias

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGVDHBomba ³ Autor ³Vitor Emanuel Batista ³ Data ³09/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se existe um outro abastecimento com data e hora  ³±±
±±³          ³ superior para o Tipo de Lancamento informado               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPosto  - TTV_POSTO                            -Obrigatorio³±±
±±³          ³ cLoja   - TTV_LOJA                             -Obrigatorio³±±
±±³          ³ cTanque - TTV_TANQUE                           -Obrigatorio³±±
±±³          ³ cBomba  - TTV_BOMBA                            -Obrigatorio³±±
±±³          ³ cData   - TTV_DATA                             -Obrigatorio³±±
±±³          ³ cHora   - TTV_HORA                             -Obrigatorio³±±
±±³          ³ cTipoLan- TTV_TIPOLA                           -Def. = 2   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet - .T. indica que existe/.F. nao existe                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGVDHBomba(cPosto,cLoja,cTanque,cBomba,dData,cHora,cTipoLan,cMotivo,cEmp,cFil)
	Local lRet := .T.
	Local cAliasQry, cQuery
	Local aArea := GetArea()

	If Inclui
		cAliasQry := GetNextAlias()
		cQuery := " SELECT 1 FROM " + RetSQLName("TQN")
		cQuery += " WHERE TQN_POSTO||TQN_LOJA||TQN_TANQUE||TQN_BOMBA||TQN_DTABAS||TQN_HRABAS = "+ValToSql(cPosto+cLoja+cTanque+cBomba+DTOS(dData)+cHora)
		cQuery += " AND D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

		dbSelectArea(cAliasQry)
		dbGoTop()
		If !Eof()
			MsgStop("Já existe um abastecimento com essas características:","Atenção")
			lRet := .F.
		EndIf
		(cAliasQry)->(dbCloseArea())
	Endif

	//Se nao existe a tabela TTV, retorna
	If lRet .And. !AliasInDic("TTV")
		lRet := .F.
	EndIf

	If lRet
		lRet := .F.
		cAliasQry := GetNextAlias()
		cQuery := " SELECT COUNT(*) AS TTV_COUNT FROM " + NGRetX2("TTV",cEmp) + " TTV "
		cQuery += " WHERE TTV.TTV_POSTO||TTV.TTV_LOJA||TTV.TTV_TANQUE||TTV.TTV_BOMBA  = "+ValToSql(cPosto+cLoja+cTanque+cBomba)
		cQuery += "		AND TTV.TTV_DATA||TTV.TTV_HORA > " + ValToSql(DTOS(dData)+cHora)
		If !Empty(cTipoLan)
			cQuery += " 	AND TTV.TTV_TIPOLA IN (" + cTipoLan + ")"
		EndIf
		If !Empty(cMotivo)
			cQuery += " 	AND TTV.TTV_MOTIVO IN ( " + cMotivo + ")"
		EndIf
		cQuery += "		AND TTV.TTV_FILIAL = " + ValToSql(NGTROCAFILI("TTV",cFil,cEmp)) + " AND TTV.D_E_L_E_T_ = '' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

		dbSelectArea(cAliasQry)
		dbGoTop()
		If !Eof() .And. (cAliasQry)->TTV_COUNT > 0
			lRet := .T.
		EndIf
		(cAliasQry)->(dbCloseArea())
   EndIf

	RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGDelTTVAba³ Autor ³Vitor Emanuel Batista ³ Data ³08/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exclui registro da TTV de acordo com o N. do Abastecimento ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ cNABAST - Numero do abastecimento a ser localizado na TTV  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGDelTTVAba(cNAbast)

	If !AliasInDic("TTV")
		Return
	EndIf

	dbSelectArea("TTV")
	dbSetOrder(2)
	If dbSeek(xFilial("TTV")+cNAbast)
		NGDelTTV()
	EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGFILIAL ³ Autor ³ Evaldo Cevinscki Jr.  ³ Data ³16/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para validar filial                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ nOpc = 1 para parametro De Filial                          ³±±
±±³          ³ nOpc = 2 para parametro Ate Filial                         ³±±
±±³          ³ cPar1 e cPar2 = MV_parXX correspondente aos parametros     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGFILIAL(nOpc,cPar1,cPar2)

If nOpc == 1
	If Empty(cPar1)
		Return .t.
	Else
		lRet := IIf(Empty(cPar1),.t.,ExistCpo('SM0',SM0->M0_CODIGO+cPar1))
	   If !lRet
	      Return .f.
	   EndIf
	EndIf
EndIf
If nOpc == 2
	If cPar2 != Replicate('Z',Len(cPar2))
   	lRet := IIf(ATECODIGO('SM0',SM0->M0_CODIGO+cPar1,SM0->M0_CODIGO+cPar2,02),.T.,.F.)
		If !lRet
	   	Return .f.
		EndIf
	Else
		Return .t.
	EndIf
EndIf

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGFilTPN  ³ Autor ³ Thiago Olis Machado  ³ Data ³04/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a filial do Bem no periodo solicitado.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NgFilTPN(cBem,dData,cHora,cPlacST9)
Local cFilTPN := ' ',cCCusto := ' ',cCentrab := ' '
Local aRet := {}
Local cTabST9, cTabTPN

//Alteracao do nome da tabela na query para multiempresa
dbSelectArea("ST9")
cTabST9 := Trim(DBINFO(DBI_FULLPATH))
dbSelectArea("TPN")
cTabTPN := Trim(DBINFO(DBI_FULLPATH))

Default cPlacST9 := ''

If Len(cTabST9) == 6 .and. Len(cTabTPN) == 6 .and. Substr(cTabST9,4) != Substr(cTabTPN,4)
	cTabTPN := "TPN"+Substr(cTabST9,4)
Else
	cTabTPN := RetSQLName("TPN")
Endif

cQry := GetNextAlias()

cQuery := " SELECT TPN_FILIAL,TPN_CCUSTO,TPN_CTRAB,TPN_DTINIC,TPN_HRINIC"
cQuery += " FROM " + cTabTPN + " TPN "

If !Empty(cPlacST9)
	cQuery += " JOIN " +RetSQLName("ST9")+ " ST9 ON ST9.T9_CODBEM = '"+cBem+"' "
EndIf

cQuery += " WHERE TPN.D_E_L_E_T_<>'*' AND "
cQuery += " TPN.TPN_CODBEM = '"+cBem+"'  "
If !Empty(cPlacST9)
	cQuery += " AND TPN.TPN_FILIAL = ST9.T9_FILIAL  "
	cQuery += " AND ST9.T9_PLACA = '"+cPlacST9+"' AND ST9.D_E_L_E_T_ = '' "
EndIf
cQuery += " ORDER BY TPN.TPN_DTINIC,TPN.TPN_HRINIC,TPN.R_E_C_N_O_ "
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cQry, .F., .T.)

While !EOF()
	If DtoS(dData) > (cQry)->TPN_DTINIC
		cFilTPN  := (cQry)->TPN_FILIAL
		cCCusto  := (cQry)->TPN_CCUSTO
		cCentrab := (cQry)->TPN_CTRAB
	ElseIf DtoS(dData) == (cQry)->TPN_DTINIC .And. cHora >= (cQry)->TPN_HRINIC
	  	cFilTPN  := (cQry)->TPN_FILIAL
	  	cCCusto  := (cQry)->TPN_CCUSTO
		cCentrab := (cQry)->TPN_CTRAB
	EndIf
	DbSelectArea(cQry)
	DbSkip()
End
(cQry)->( dbCloseArea() )
aRet := {cFilTPN,cCCusto,cCentrab}
Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CriaSXE	 ³Autor	³ Ary Medeiros 		  ³ Data ³			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria registro no SX8 para alias nao Localizado				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³CriaSXE() 															 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 														 ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaSXE(cAlias,cCpoSx8,cAliasSx8,nOrdSX8,lInServer)
Local cSavAlias := Alias(), nRecno, nOrdem, cNum, cFilCpo
Local lCampo := .t., cProva, aArquivos, nTamanho, lNetErr := .T., nTimes := 0
Local nHdl := -1, nTrys := 0, lFound, cCampo,cFilter, cSerie, nOrd, nNum, uRet
Local cMvUniao, cMvMunic
Local nFilNG := SubStr(cAliasSx8,1,2)

DEFAULT lInServer := .f.

cNum := Nil

If ( ExistBlock("CRIASXE") )
	uRet := ExecBlock("CRIASXE",.f.,.f.,{cAlias,cCpoSx8,cAliasSx8,nOrdSX8})
	If ( ValType(uRet) == 'C' )
		cNum 	:= uRet
		nTamanho:=Len(cNum)
	EndIf
EndIf

IF cNum == Nil
	nOrdSX8 := Iif(nOrdSX8 == Nil,1,nOrdSX8)
	Do Case
		Case cAlias == "SA1"
			cCampo := "A1_COD"
		Case cAlias == "SA2"
			cCampo := "A2_COD"
		Case cAlias == "SB1"
			cCampo := "B1_COD"
		Case cAlias == "SC1"
			cCampo := "C1_NUM"
		Case cAlias == "SC2"
			cCampo := "C2_NUM"
		Case cAlias == "SC5"
			cCampo := "C5_NUM"
		Case cAlias == "SC7"
			cCampo := "C7_NUM"
		Case cAlias == "SC8"
			cCampo := "C8_NUM"
		Case cAlias == "SI2"
			cCampo := "I2_NUM"
		Case cAlias == "SL1"
			cCampo := "L1_NUM"
		Case cAlias == "NFF"
		   IF cAliasSX8 == Nil
			   UserException("Invalid Use OF GetSXENum With NFF Alias")
			Endif
		   lCampo := .f.
		   cSerie := Subs(cAliasSX8,1,3)
			nTamanho := Len(SF2->F2_DOC)
			nOrd := SF2->(IndexOrd())
			SF2->(dbSetOrder(4))
			SF2->(DbGoTop())	// Nao tirar -> Ramalho
			SF2->(dbSeek(xFilial("SF2")+"zzzzz",.t.))
			SF2->(dbSkip(-1))
			IF SF2->(Bof()) .Or. SF2->F2_FILIAL+SF2->F2_SERIE != xFilial("SF2")+cSerie
			   nNum := 1
			Else
			   nNum := Val(SF2->F2_DOC) + 1
			Endif
			cNum := StrZero(nNum,nTamanho,0)
		SF2->(dbSetOrder(nOrd))
		Case cAlias == "CPR"
			lCampo := .f.
			cProva	 := GetMv("MV_PROVA")
			aArquivos := DIRECTORY(cProva+"SP*.*")
			If Len(aArquivos) == 0
				cNum := "0001"
			Else
				aArquivos:=ASORT(aArquivos,,, { | x ,y| x[1] < y[1] } )
				cNum := StrZero(Val(Substr(aArquivos[Len(aArquivos)][1],5,4))+1,4)
			EndIf
			nTamanho := 4
		Case cAlias == "_CT"    //Numeador do CTK
			lCampo := .f.
			nRec := SM0->(Recno())
			nOrd := CTK->(IndexOrd())
			nRecno := CTK->(Recno())
			SM0->(dbSeek(cEmpAnt))
			cNum := " "
			While !SM0->(Eof()) .and. SM0->M0_CODIGO == cEmpAnt
			   cFilTrb := xFilial("CTK")
			   dbSelectArea("CTK")
			   dbSetOrder(1)
			   dbSeek(cFilTrb+"zzzzzzzzzz",.t.)
			   dbSkip(-1)
			   IF CTK_FILIAL != cFilTrb .and. Empty(cNum)
			      cNum := "0000000001"
			   ElseIF cNum <= CTK->CTK_SEQUEN
			      cNum := SOMA1(CTK_SEQUEN)
			   Endif
			   nTamanho := 10
			   IF Empty(cFilTrb)
			      Exit
			   Endif
			   SM0->(dbSkip())
			End
			SM0->(dbGoto(nRec))
			CTK->(dbSetOrder(nOrd))
			CTK->(dbGoto(nRecno))
		Case cAlias == "TRB"
			lCampo := .f.
			cNum := "00001"
			nTamanho := 5
		Case cAlias == "SSC"
			cCampo := "SC_VIAGEM"
		Case cAlias == "SS2"
			cCampo := "S2_CODIGO"
		Case cAlias == "ACF"
			cCampo := "ACF_CODIGO"
		Case cAlias == "SUA"
			cCampo := "UA_NUM"
		Case cAlias == "SUC"
			cCampo := "UC_CODIGO"
		Case cAlias == "SY6"
			cCampo := "Y6_CODLEIT"
		Case cAlias == "SY4"
			cCampo := "Y4_CODEMP"
		Case cAlias == "SY8"
			cCampo := "Y8_CODREV"
		Case cAlias == "SYA"
			cCampo := "YA_CODPECA"
		Case cAlias == "SYE"
			cCampo := "YE_CODPEnd"
		Case cAlias == "SYR"
			cCampo := "YR_CODHIST"
		Case cAlias == "SYI"
			cCampo := "YI_CODAL"
		Case cAlias == "SYC"
			cCampo := "YC_CODPLAN"
		Case cAlias == "SGJ"         //GUTEMBERG
			cCampo := "GJ_FICHA"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Arquivos do modulo de Administracao de Oficina e Veiculos	  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cAlias == "SO8"
			cCampo := "O8_NUM"
		Case cAlias == "SO1"
			cCampo := "O1_CODIGO"
		Case cAlias == "SO2"
			cCampo := "O2_CODIGO"
		Case cAlias == "SO3"
			cCampo := "O3_CODIGO"
		Case cAlias == "SO5"
			cCampo := "O5_CODIGO"
		Case cAlias == "SV1"
			cCampo := "V1_CODIGO"
	EndCase
	If cCpoSX8 != Nil
		cCampo := cCpoSX8
	EndIf

	If lCampo
		cFilCpo := PrefixoCpo(cAlias)+"_FILIAL"
		DbSelectArea("SX3")
		DbSetOrder(2)
		DbSeek(cCampo)
		DbSetOrder(1)
		DbSelectArea(cAlias)
		nRecno := Recno()
		nOrdem := IndexOrd()
		DbSetOrder(nOrdSX8)
		cFilter := dbFilter()
		IF cAlias == "SA1"
		   cMvUniao := Padr(GetMV("MV_UNIAO"),6)
		   cMvMunic := Padr(GetMV("MV_MUNIC"),6)
	       DbSelectArea(cAlias)
		   Set Filter to ( A1_COD != cMvUniao .and. A1_COD != cMvMunic)
		ElseIf ( cAlias == 'SA2' )
		   cMvUniao := Padr(GetMV("MV_UNIAO"),6)
		   cMvMunic := Padr(GetMV("MV_MUNIC"),6)
	       DbSelectArea(cAlias)
		   SET FILTER TO ( A2_COD != cMvUniao .And. A2_COD != cMvMunic)
		ElseIF cAlias == "SB1"
		   Set Filter to Subs(B1_COD,1,3) != "MOD"
		Else
		   Set Filter to
		Endif
		DbGoTop()		// Nao tirar !!!!!!!! - Eh usado para resolver problema quando o SXE eh chamado apos o SetDummy
		DbSeek(nFilNG+'z',.t.)
		DbSkip(-1)
		DbSetOrder(nOrdem)
		If (Substr(&(cFilCpo),1,2) != nFilNG) .or. (LastRec()==0)
			cNum := Replicate("0",SX3->X3_TAMANHO)
		Else
			cNum := &(cCampo)
		EndIf
		DbGoTo(nRecno)
		If !Empty(cFilter)
			Set Filter to &cFilter
		Else
			SET FILTER TO
		EndIf
		cNum := Soma1(cNum)
		nTamanho := SX3->X3_TAMANHO

	EndIf

EndIf

IF lInServer
   Return cNum
Endif

nTrys := 0
While !LockByName("SOSXE"+cAlias)
	Inkey(3)
	nTrys++
	If nTrys > 20
		FINAL("PROBS.CRIASXE")
	EndIf
End

DbSelectArea("SXE")   //Garantir que nao existe o Registro
DbGoTop()
lFound := .f.

While !Eof()
	If XE_FILIAL+XE_ALIAS == cAliasSX8+cAlias
		lFound := .t.
		Exit
	EndIf
	DbSkip()
End

If !lFound
	While lNetErr
		dbAppEnd(.f.)
		lNetErr := NetErr()
		nTimes ++
		If nTimes > 20
			If NetCancel()
				Final( oemtoansi("Problema de GRAVACAO NO SX8") )
			Else
				nTimes := 0
			EndIf
		EndIf
		If ( lNetErr )
			Inkey( nTimes/24 )
		EndIf
	End
	MSRLock(Recno())
	Replace XE_ALIAS with cAlias, XE_TAMANHO with nTamanho,XE_FILIAL with cAliasSx8
	Replace XE_NUMERO with cNum
	dbCommit()
	MsRUnLock(Recno())
EndIf
UnLockByName("SOSXE"+cAlias)
Return cNum

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NGCALENHORA³ Autor ³In cio Luiz Kolling    ³ Data ³10/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula a quantidade de horas pelo calend rio                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dDINI  - Data inicial                       - Obrigat¢rio   ³±±
±±³          ³ hHINI  - Hora inicial                       - Obrigat¢rio   ³±±
±±³          ³ dDFIM  - Data final                         - Obrigat¢rio   ³±±
±±³          ³ hHFIM  - Hora final                         - Obrigat¢rio   ³±±
±±³          ³ cCALEN - Codigo do calendario               - Obrigat¢rio   ³±±
±±³          ³ cFIL   - Codigo da Filial                   - Opcional      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³nQTDHCAL - Quantidade de horas em valor numerico             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGCALENHORA(dDINI,cHINI,dDFIM,cHFIM,cCALEN,cFIL)
Local nQTDHCAL := 0, aCALENH,nDIASE,XH := 0

Local cFilSH7 := NGTROCAFILI("SH7",cFIL)

DbSelectArea("SH7")
DbSetorder(1)
If DbSeek(cFILSH7+cCALEN)
   aCALENH := NGCALENDAH(cCALEN,cFIL)
   If dDINI = dDFIM
      lPRIMH := .F.
      nDIASE := Dow(dDINI)
      lTERMI := .F.
      For XH := 1 To Len(aCALENH[nDIASE,2])
         If cHINI >= aCALENH[nDIASE,2,XH,1] .And. cHINI < aCALENH[nDIASE,2,XH,2]
            If !lPRIMH
               cHORAIN := cHINI
               lPRIMH  := .t.
            Else
               cHORAIN := aCALENH[nDIASE,2,XH,1]
            Endif

            If aCALENH[nDIASE,2,XH,2] >= cHFIM
               cHORAFI := cHFIM
               lTERMI  := .T.
            Else
               cHORAFI := aCALENH[nDIASE,2,XH,2]
            Endif
            nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)

            If lTERMI
               Exit
            Endif
         Else
            If aCALENH[nDIASE,2,XH,1] >= cHINI .And. aCALENH[nDIASE,2,XH,2] >= cHINI

               cHORAIN := aCALENH[nDIASE,2,XH,1]
               cHORAFI := If (aCALENH[nDIASE,2,XH,2] >= cHFIM,cHFIM,;
                          aCALENH[nDIASE,2,XH,2])

               nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)

               If cHORAFI >= cHFIM
                  Exit
               Endif
            Endif
         Endif

         If lPRIMH
            If XH < len(aCALENH[nDIASE,2])
               cHINI := aCALENH[nDIASE,2,XH+1,1]
            Endif
         Endif
         If cHINI > cHFIM
            Exit
         Endif

      Next XH
   Else
      nQDIAS := (dDFIM - dDINI)+1
      nLDIAS := 1
      dLDATA := dDINI
      While nLDIAS <= nQDIAS
         nDIASE := Dow(dLDATA)
         If dLDATA = dDINI
            lPRIMH := .F.
            lTERMI := .F.
            For XH := 1 To Len(aCALENH[nDIASE,2])
               If cHINI >= aCALENH[nDIASE,2,XH,1] .And. cHINI < aCALENH[nDIASE,2,XH,2]
                  If !lPRIMH
                     lPRIMH  := .t.
                  Endif
                  cHORAIN  := cHINI
                  cHORAFI  := aCALENH[nDIASE,2,XH,2]
                  nHORASF1 := Htom(cHORAFI)
                  nHORASI1 := Htom(cHORAIN)
                  nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)
               Else
                  If aCALENH[nDIASE,2,XH,1] >= cHINI .And. aCALENH[nDIASE,2,XH,2] >= cHINI
                     If !lPRIMH
                        lPRIMH  := .t.
                     Endif
                     cHORAIN  := aCALENH[nDIASE,2,XH,1]
                     cHORAFI  := aCALENH[nDIASE,2,XH,2]
                     nHORASF1 := Htom(cHORAFI)
                     nHORASI1 := Htom(cHORAIN)
                     nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)
                  Endif
               Endif

               If lPRIMH
                  If XH < len(aCALENH[nDIASE,2])
                     cHINI := aCALENH[nDIASE,2,XH+1,1]
                  Endif
               Endif
               If cHINI > cHFIM .And. dLDATA = dDFIM
                  Exit
               Endif
            Next XH
         Elseif dLDATA = dDFIM
            lPRIMH := .F.
            lTERMI := .F.
            For XH := 1 To Len(aCALENH[nDIASE,2])
               If cHFIM >= aCALENH[nDIASE,2,XH,1] .And. cHFIM <= aCALENH[nDIASE,2,XH,2]
                  cHORAIN  := aCALENH[nDIASE,2,XH,1]
                  cHORAFI  := cHFIM
                  nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)
                  Exit
               Else
                  cHORAIN  := aCALENH[nDIASE,2,XH,1]
                  cHORAFI  := aCALENH[nDIASE,2,XH,2]
                  nQTDHCAL := nQTDHCAL+Htom(cHORAFI)-Htom(cHORAIN)
               Endif
            Next XH
         Else
            nQTDHCAL := nQTDHCAL+Htom(aCALENH[nDIASE,1])
         Endif
         dLDATA += 1
         nLDIAS += 1
      End
   Endif

   cHORACAR := Alltrim(Mtoh(nQTDHCAL))
   nPOS2PON := AT(":",cHORACAR)

   If nPOS2PON > 0
      nHORAS1F := Substr(cHORACAR,1,(nPOS2PON-1))
      nMINUTOS := Substr(cHORACAR,(nPOS2PON+1))
      nQTDHCAL := Val(nHORAS1F+"."+nMINUTOS)
      nQTDHCAL := IF(nQTDHCAL < 0,0,nQTDHCAL)
   Endif
Endif
Return nQTDHCAL

//----------------------------------------------------------------------
/*/{Protheus.doc} NGPNEULOTE()
Função para utilização na integração com gestão de compras MATA103.PRW
Permite inserir pneus em lote ao lançar documento de entrada

@author Maria Elisandra de Paula
@since 04/11/2014
@version MP12
@return .T.
/*/
//---------------------------------------------------------------------
Function NGPNEULOTE()

	Local nPosCod		:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_COD"})
	Local nPosSerie	:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_SERIE"})
	Local nPosCC		:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_CC"})
	Local nPosQtd		:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_QUANT"})
	Local nPosVUnit	:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_VUNIT"})
	Local nPosDoc		:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_DOC"})
	Local nPosFornec	:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_FORNECE"})
	Local nPosLoja	:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_LOJA"})
	Local nPosLocal	:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_LOCAL"})
	Local dEmisSD1 	:= dDEmissao
	Local aFuncX 		:= {}
	Local lRet := .t.
	Local aST9 := {}
	Local nST9

	Local nAc := 0

	If !Empty(GetNewPar("MV_NGPNGR","")) .And. Empty(GetNewPar("MV_NGSTAFG", ""))

		ShowHelpDLG(STR0176,{STR0177+STR0178},2,{STR0179},2) //"Atenção" #  "O parâmetro 'MV_NGPNGR' está configurado mas o parâmetro 'MV_NGSTAFG' ainda não foi configurado. "
																	//"Esses parâmetros são utilizados no módulo de manutenção de ativos." # "Favor configurar o parâmetro 'MV_NGSTAFG'"
		Return .F.
	EndIf

	Begin Transaction

		//Coloca o parâmetro em um vetor
		If ";" $ SuperGetMV("MV_NGPNGR")
			aFuncX:= Strtokarr(Alltrim(SuperGetMV("MV_NGPNGR")) ,";")
		Else
			aFuncX := {Alltrim(SuperGetMV("MV_NGPNGR"))}
		EndIf

		For nAc:= 1  to len(aCols)
			dbSelectArea("SB1")
			dbSetOrder(1)
			If dbSeek(xFilial("SB1")+ aCols[nAc][nPosCod]) .And. aScan(aFuncX,{|x| Alltrim(x) == Alltrim(SB1->B1_GRUPO)}) > 0
				If int(aCols[nAc][nPosQtd]) >= 1
					lRet := fPNEULOTE(	aCols[nAc][nPosCod]	,;
											aCols[nAc][nPosSerie],;
											aCols[nAc][nPosCC]	,;
											aCols[nAc][nPosQtd]  ,;
											aCols[nAc][nPosVUnit],;
											aCols[nAc][nPosDoc]  ,;
											cA100For,;
											cLoja,dEmisSD1,;
											aCols[nAc][nPosLocal],;
											@aST9)
					If .Not. lRet
						Exit
					EndIf

				EndIf
			EndIf
		Next

		If lRet
			//Realiza a inclusão do Pneu pela classe MNTPNEU
			For nST9 := 1 to Len(aST9)
				oST9 := aST9[nST9]

				If oST9:IsValid()
					oST9:Upsert()
					If ExistBlock("PNEULOT2")
						ExecBlock("PNEULOT2",.f.,.f.)
					EndIf
				EndIf
				oST9:Free()
			Next nST9
		Else
			If Len( aST9 ) > 0
				oST9 := aTail( aST9 )
				oST9:ShowHelp()
				oST9:Free()
			EndIf
		EndIf

	End Transaction
Return lRet
//----------------------------------------------------------------------
/*/{Protheus.doc} fPNEULOTE()
Tela para inserir os produtos do grupo de pneus

@param cCodSD1 	- Código do produto
@param	nQuantSD1 	- Quantidade
@param cSerieSD1 	- Serie
@param cCustoSD1 	- Centro de Custo
@param nVUnitSD1	- Valor unitário
@param 	nDocSD1	- Doc
@param 	cFornecSD1	- Fornecedor
@param cLojaSD1	- Loja
@param 	dEmisSD1	- Data Emissao
@param 	cLocalSD1 - Local de estoque
@param 	aST9 - array de bens gerados
@author Maria Elisandra de Paula
@since 11/11/2014
@version MP12
@return .T.
/*/
//---------------------------------------------------------------------
Static Function fPNEULOTE(cCodSD1,cSerieSD1,cCustoSD1,nQuantSD1,nVUnitSD1,cDocSD1,cFornecSD1,cLojaSD1,dEmisSD1,cLocalSD1,aST9)


	Local cAliasQry := GetNextAlias()
	Local lSerie  	:= .t.
	Local lCcusto 	:= .t.
	Local aItens 		:= {"1=OR","2=R1","3=R2","4=R3","5=R4"}
	Local lOk 			:= .f.
	//Local cProxCodBem:= ""
	Local oDlg ,oPanel, oCodFami
	Local nQPneu := 0
	Local lRet := .T.

	Private oDesenho,oOr,oR1,oR2,oR3,oR4
	Private lKMOR := .T.

	Store .F. to lDESEN,lKMR1,lKMR2,lKMR3,lKMR4

 	If FindFunction("_MNTPNEU")
	 	RegToMemory("ST9",.T.)
	 	RegToMemory("TQS",.T.)
	EndIf

 	M->T9_FILIAL	:= xFilial('ST9')
 	M->T9_CODFAMI	:= Space(TamSx3("T9_CODFAMI")[1])
 	M->T9_TIPMOD 	:= Space(TamSx3("T9_TIPMOD")[1])
	M->T9_FABRICA := Space(TamSx3("T9_FABRICA")[1])
	If Empty(cCustoSD1)
		M->T9_CCUSTO	:= Space(TamSx3("T9_CCUSTO")[1])
	Else
		M->T9_CCUSTO	:= AllTrim(cCustoSD1)
		lCcusto := .F.
	EndIf
	M->T9_CALENDA := Space(TamSx3("T9_CALENDA")[1])
 	M->TQS_MEDIDA := Space(TamSx3("TQT_MEDIDA")[1])
	M->T9_DTGARAN	:= CTOD("  /  /    ")
	M->T9_PADRAO	:= 'N'
	M->T9_CATBEM	:= "3"
	M->T9_STATUS 	:= Alltrim(SuperGetMV("MV_NGSTAFG"))
	M->T9_DTCOMPR := dEmisSD1
	M->T9_ESTRUTU	:= "N"
	M->T9_TEMCONT	:= "P"
	M->T9_TPCONTA	:= "HODOMETRO"


	M->T9_DTULTAC	:= dEmisSD1
	M->T9_SERIE	:= M->D1_SERIE
	M->T9_CODESTO := AllTrim(cCodSD1)
	M->T9_LOCPAD	:= cLocalSD1
	M->T9_FORNECE := cFornecSD1
	M->T9_LOJA 	:= cLojaSD1
	M->T9_VALCPA 	:= nVUnitSD1
	M->T9_NFCOMPR := AllTrim(cDocSD1)
	M->T9_SITMAN 	:= 	"A"
	M->T9_SITBEM 	:=	"A"
	M->T9_MOVIBEM := "S"
	M->T9_PARTEDI := "2"

	M->TQS_FILIAL	:= xFilial('TQS')
 	M->TQS_DOT		:= Space(TamSx3("TQS_DOT")[1])
 	If Empty(cSerieSD1)
		M->D1_SERIE	:= Space(TamSx3("D1_SERIE")[1])
	Else
		M->D1_SERIE	:= AllTrim(cSerieSD1)
		lSerie := .F.
	EndIf
	M->TQS_DESENH := Space(TamSx3("TQS_DESENH")[1])
 	M->TQS_SULCAT := 0.0
 	M->TQS_BANDAA := Space(1)
 	M->TQS_KMOR 	:= 0
 	M->TQS_KMR1 	:= 0
 	M->TQS_KMR2 	:= 0
 	M->TQS_KMR3 	:= 0
 	M->TQS_KMR4 	:= 0
	M->TQS_SULCAT	:= M->TQS_SULCAT
	M->TQS_DTMEAT	:= dEmisSD1
	M->TQS_HRMEAT	:= SubStr(Time(),1,5)

	oDlg := FWDialogModal():New()
	oDlg:SetBackground(.T.)	 	// .T. -> escurece o fundo da janela
	oDlg:SetTitle(STR0180) // "Inclusão de Lote de Pneus"
	oDlg:SetEscClose(.F.)		//permite fechar a tela com o ESC
	oDlg:bValid := {||lOk}
	oDlg:SetSize(230,270)
	oDlg:EnableFormBar(.T.)
	oDlg:CreateDialog() //cria a janela (cria os paineis)
	oPanel := oDlg:getPanelMain()

	oDlg:createFormBar()//cria barra de botoes

		oScrollBox := TScrollBox():New(oPanel,0,0,270,230,.T.,.T.,.T.)
			oScrollBox:Align := CONTROL_ALIGN_ALLCLIENT

		@ 10,03 Say NGRETTITULO('T9_CODESTO') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 07,43 MsGet M->T9_CODESTO Picture "@!" size 40,07 When .f. Of oScrollBox Pixel

		@ 10,123 Say NGRETTITULO('T9_NOMESTQ') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 07,163 MsGet NGSEEK("SB1",M->T9_CODESTO,1,"B1_DESC") Picture "@!" size 80,07 When .f. Of oScrollBox Pixel

		@ 22,03 Say NGRETTITULO('T9_CODFAMI') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 19,43 MsGet oCodFami Var M->T9_CODFAMI Valid If(!Empty(M->T9_CODFAMI),ExistCpo("ST6",M->T9_CODFAMI),.t.) Picture "@!" size 40,07 F3 "ST6" Of oScrollBox Pixel HasButton

		@ 22,123 Say NGRETTITULO('T9_NOMFAMI') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 19,163 MsGet NGSEEK("ST6",M->T9_CODFAMI,1,"T6_NOME") Picture "@!" size 80,07 When .f. Of oScrollBox Pixel

		@ 34,03 Say NGRETTITULO('T9_TIPMOD') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 31,43 MsGet M->T9_TIPMOD Valid If(!Empty(M->T9_TIPMOD),ExistCpo("TQR",M->T9_TIPMOD),.t.) Picture "@!" size 40,07 F3 "TQR" Of oScrollBox Pixel HasButton

		@ 34,123 Say NGRETTITULO('T9_DESMOD') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 31,163 MsGet NGSEEK("TQR",M->T9_TIPMOD,1,"TQR_DESMOD") Picture "@!" size 80,07 When .f. Of oScrollBox Pixel

		@ 46,03 Say NGRETTITULO('T9_FABRICA') Of oScrollBox Pixel
		@ 43,43 MsGet M->T9_FABRICA Valid If(!Empty(M->T9_FABRICA),ExistCpo("ST7",M->T9_FABRICA),.t.)  Picture "@!" size 40,07 F3 "ST7" Of oScrollBox Pixel HasButton

		@ 46,123 Say NGRETTITULO('T9_NOMFABR') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 43,163 MsGet NGSEEK("ST7",M->T9_FABRICA,1,"T7_NOME") Picture "@!" size 80,07 When .f. Of oScrollBox Pixel

		@ 58,03 Say NGRETTITULO('T9_CCUSTO') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 55,43 MsGet M->T9_CCUSTO Valid If(!Empty(M->T9_CCUSTO),ExistCpo("CTT",M->T9_CCUSTO),.t.) Picture "@!" size 40,07 F3 "CTT" When lCcusto Of oScrollBox Pixel HasButton

		@ 58,123 Say NGRETTITULO('T9_NOMCUST') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 55,163 MsGet NGSEEK("CTT",M->T9_CCUSTO,1,"CTT_DESC01") Picture "@!" size 80,07 When .f. Of oScrollBox Pixel

		//M->T9_CALENDA
		@ 70,03 Say NGRETTITULO('T9_CALENDA') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 67,43 MsGet M->T9_CALENDA Valid If(!Empty(M->T9_CALENDA),ExistCpo("SH7",M->T9_CALENDA),.t.) Picture "@!" size 40,07 F3 "SH7" Of oScrollBox Pixel HasButton

		@ 70,123 Say NGRETTITULO('T9_NOMCALE') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 67,163 MsGet NGSEEK("SH7",M->T9_CALENDA,1,"H7_DESCRI") Picture "@!" size 80,07 When .f. Of oScrollBox Pixel


		@ 82,03 Say NGRETTITULO('TQS_MEDIDA') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 79,43 MsGet M->TQS_MEDIDA Valid If(!Empty(M->TQS_MEDIDA),ExistCpo("TQT",M->TQS_MEDIDA),.t.) Picture "@!" size 40,07 F3 "TQT" Of oScrollBox Pixel HasButton

		@ 82,123 Say NGRETTITULO('TQS_DESBEM') Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 79,163 MsGet NGSEEK("TQT",M->TQS_MEDIDA,1,"TQT_DESMED") Picture "@!" size 80,07 When .f. Of oScrollBox Pixel

		@ 94,03 Say NGRETTITULO('T9_DTGARAN') Of oScrollBox Pixel
		@ 91,43 MsGet M->T9_DTGARAN Picture "99/99/9999" Valid If(!Empty(M->T9_DTGARAN),VALDATA(M->T9_DTCOMPR,M->T9_DTGARAN,"DTGARAN"),.T.) size 50,07 Of oScrollBox Pixel HasButton

		@ 94,123 Say NGRETTITULO('TQS_DOT')  Of oScrollBox Pixel
		@ 91,163 MsGet M->TQS_DOT Picture "9999" Valid Valid If(!Empty(M->TQS_DOT), MNTA080DOT() .And. M->TQS_DOT > 0 , .t. ) size 40,07 Of oScrollBox Pixel

	 	@ 106,03 Say NGRETTITULO("D1_SERIE") Of oScrollBox Pixel
		@ 103,43 MsGet oSerie Var M->D1_SERIE Picture "@!" size 20,07  When lSerie Of oScrollBox Pixel

		@ 106,123 Say NGRETTITULO("TQS_SULCAT") Color CLR_HBLUE, CLR_WHITE Of oScrollBox Pixel
		@ 103,163 MsGet M->TQS_SULCAT Picture "@E 999.99" Valid If(!Empty(M->TQS_SULCAT), M->TQS_SULCAT >= 0 , .t. ) size 40,07 Of oScrollBox Pixel HasButton

		@ 118,03 Say NGRETTITULO("TQS_BANDAA") Of oScrollBox Pixel
		@ 115,43 Combobox oComb Var M->TQS_BANDAA Items aItens size 40,07 Of oScrollBox ;
			Valid ChangeBand(oDesenho,oOr,oR1,oR2,oR3,oR4) .And. PERTENCE('12345') .And. MNT80BANDA() Pixel

		@ 118,123 Say NGRETTITULO("TQS_DESENH") Of oScrollBox Pixel
		@ 115,163 MsGet oDesenho Var M->TQS_DESENH Valid If(!Empty(M->TQS_DESENH),ExistCpo("TQU",M->TQS_DESENH),.t.) Picture "@!" size 40,07 F3 "TQU" When lDESEN Of oScrollBox Pixel HasButton

		@ 130,03 Say NGRETTITULO("TQS_KMOR") Of oScrollBox Pixel
		@ 127,43 MsGet oOr Var M->TQS_KMOR Picture "@E 999999999" Valid If(!Empty(M->TQS_KMOR), M->TQS_KMOR >= 0 , .t. ) size 40,07 When lKMOR  Of oScrollBox Pixel

		@ 130,123 Say NGRETTITULO("TQS_KMR1") Of oScrollBox Pixel
		@ 127,163 MsGet oR1 Var M->TQS_KMR1 Picture "@E 999999999" Valid If(!Empty(M->TQS_KMR1), M->TQS_KMR1 >= 0 , .t. ) size 40,07 When lKMR1 Of oScrollBox Pixel

		@ 142,03 Say NGRETTITULO("TQS_KMR2") Of oScrollBox Pixel
		@ 139,43 MsGet oR2 Var M->TQS_KMR2 Picture "@E 999999999" Valid If(!Empty(M->TQS_KMR2), M->TQS_KMR2 >= 0 , .t. ) size 40,07 When lKMR2 Of oScrollBox Pixel

		@ 142,123 Say NGRETTITULO("TQS_KMR3") Of oScrollBox Pixel
		@ 139,163 MsGet oR3 Var M->TQS_KMR3 Picture "@E 999999999" Valid If(!Empty(M->TQS_KMR3), M->TQS_KMR3 >= 0 , .t. ) size 40,07 When lKMR3 Of oScrollBox Pixel

		@ 154,03 Say NGRETTITULO("TQS_KMR4") Of oScrollBox Pixel
		@ 151,43 MsGet oR4 Var M->TQS_KMR4 Picture "@E 999999999" Valid If(!Empty(M->TQS_KMR4), M->TQS_KMR4 >= 0 , .t. ) size 40,07 When lKMR4 Of oScrollBox Pixel

		oDlg:AddButton( 'Confirmar'	,{|| If(fObrigOk(),(lOk := .t. ,oDlg:Deactivate()),.f.)}, 'Confirmar' , , .T., .F., .T., )//

		oDlg:bInit := {||oCodFami:SetFocus()}

		nLinUlt := 151
		nColUlt := 43

		If ExistBlock("PNEULOT1")
			ExecBlock("PNEULOT1",.f.,.f.,{oScrollBox,nLinUlt,nColUlt})
		EndIf

	oDlg:activate()

	M->T9_CODBEM := RetNumBem()
	If Empty(M->T9_CODBEM)
		M->T9_CODBEM := fInformaCod()
	EndIf

	For nQPneu := 1 to int(nQuantSD1)
		//verifica se existe registro de pneu senão mostra tela para informar código do primeiro registro

		If nQPneu > 1
			M->T9_CODBEM := Soma1Old(M->T9_CODBEM)
		EndIf
		M->T9_LIMICON := 999999999
		M->TQS_CODBEM := M->T9_CODBEM
		M->TQS_NUMFOG := M->T9_CODBEM
		M->T9_NOME := NGSEEK("SB1",M->T9_CODESTO,1,"B1_DESC")
		M->T9_POSCONT   := M->TQS_KMOR+M->TQS_KMR1+M->TQS_KMR2+M->TQS_KMR3+M->TQS_KMR4
		M->T9_CONTACU   := M->TQS_KMOR+M->TQS_KMR1+M->TQS_KMR2+M->TQS_KMR3+M->TQS_KMR4
		//Verifica se a classe MNTPNEU está liberada no RPO,
		//realizando o processo pela classe e não manualmente
		If FindFunction("_MNTPNEU")
			oST9 := MntPneu():New
			oST9:SetOperation(3)
			oST9:MemoryToClass()
			oST9:Valid()
			aAdd(aST9,oST9)

			If .Not. oST9:IsValid()
				lRet := .F.
				Exit
			EndIf

		Else

			dbSelectArea("ST9")
			dbSetOrder()
			RecLock("ST9", .t.)
			ST9->T9_FILIAL	:= xFilial("ST9")
			ST9->T9_CODBEM	:= M->T9_CODBEM
			ST9->T9_TIPMOD	:= M->T9_TIPMOD
			ST9->T9_FABRICA	:= M->T9_FABRICA
			ST9->T9_CODFAMI	:= M->T9_CODFAMI
			ST9->T9_PADRAO	:= M->T9_PADRAO
			ST9->T9_CATBEM	:= M->T9_CATBEM
			ST9->T9_NOME 		:= M->T9_NOME
			ST9->T9_STATUS 	:= M->T9_STATUS
			ST9->T9_CCUSTO	:= M->T9_CCUSTO
			ST9->T9_CALENDA 	:= M->T9_CALENDA
			ST9->T9_DTCOMPR 	:= M->T9_DTCOMPR
			ST9->T9_ESTRUTU	:= M->T9_ESTRUTU
			ST9->T9_TEMCONT	:= M->T9_TEMCONT
			ST9->T9_TPCONTA	:= M->T9_TPCONTA
			ST9->T9_LIMICON 	:= M->T9_LIMICON
			ST9->T9_POSCONT   := M->T9_POSCONT
			ST9->T9_CONTACU   := M->T9_CONTACU
			ST9->T9_DTULTAC	:= M->T9_DTULTAC
			ST9->T9_SERIE		:= M->T9_SERIE
			ST9->T9_CODESTO	:= M->T9_CODESTO
			ST9->T9_FORNECE 	:= M->T9_FORNECE
			ST9->T9_LOJA 		:= M->T9_LOJA
			ST9->T9_VALCPA 	:= M->T9_VALCPA
			ST9->T9_NFCOMPR 	:= M->T9_NFCOMPR
			ST9->T9_SITMAN 	:= M->T9_SITMAN
			ST9->T9_SITBEM 	:= M->T9_SITBEM
			ST9->T9_MOVIBEM 	:= M->T9_MOVIBEM
			ST9->T9_PARTEDI 	:= M->T9_PARTEDI
			MsUnlock()
			//------------

			dbSelectArea("TQS")
			dbSetOrder(1)
			RecLock("TQS", .t.)

			TQS->TQS_FILIAL 	:= xFilial("TQS")
			TQS->TQS_CODBEM 	:= M->T9_CODBEM
			TQS->TQS_MEDIDA	:= M->TQS_MEDIDA
			TQS->TQS_NUMFOG 	:= M->TQS_NUMFOG
			TQS->TQS_SULCAT	:= M->TQS_SULCAT
			TQS->TQS_DTMEAT	:= M->TQS_DTMEAT
			TQS->TQS_HRMEAT	:= M->TQS_HRMEAT
			TQS->TQS_BANDAA	:= M->TQS_BANDAA
		 	TQS->TQS_DESENH	:= M->TQS_DESENH
			TQS->TQS_KMOR 	:= M->TQS_KMOR
		 	TQS->TQS_KMR1		:= M->TQS_KMR1
		 	TQS->TQS_KMR2		:= M->TQS_KMR2
		 	TQS->TQS_KMR3		:= M->TQS_KMR3
		 	TQS->TQS_KMR4		:= M->TQS_KMR4
		 	TQS->TQS_DOT		:= M->TQS_DOT  //semana e ano de fabricacao
			MsUnlock()

			/*
			//Parametros
			cVBEM   - C¢digo do bem                        - Obrigat¢rio
			nVCONT  - Valor do contador                    - Obrigat¢rio
			nVVARD  - Valor da varia‡Æo dia                - Obrigat¢rio
			dVDLEIT - Data da leitura                      - Obrigat¢rio
			nVACUM  - Valor do contador acumulado          - Obrigat¢rio
			nVIRACO - N£mero de viradas ia                 - Obrigat¢rio
			cVHORA  - Hora do lancamento                   - Obrigat¢rio
			nTIPOC  - Tipo do contador ( 1/2 )             - Obrigat¢rio
			cTIPOL  - Tipo de lancamento                   - Obrigat¢rio
			cFIHIS  - Codigo da filial do historico        - Obrigat¢rio
			cFICON  - Codigo da filial do contador
			*/


			//Gera registro de historico ( STP )
			NGGRAVAHIS(M->T9_CODBEM,ST9->T9_POSCONT,0,dEmisSD1,ST9->T9_CONTACU,0,SubStr(TIME(),1,5),1,"I",xFilial("ST9"))


		   If !NGIFDBSEEK('TPN',M->T9_CODBEM,1)
		      RecLock("TPN",.T.)
		      TPN->TPN_FILIAL := xFILIAL("TPN")
		      TPN->TPN_CODBEM := M->T9_CODBEM
		      TPN->TPN_DTINIC := dDATABASE
		      TPN->TPN_HRINIC := SubStr(Time(),1,5)
		      TPN->TPN_CCUSTO := M->T9_CCUSTO
		      TPN->TPN_CTRAB  := ""
		      TPN->TPN_UTILIZ := "U"
		      TPN->TPN_POSCON := ST9->T9_POSCONT
		      TPN->TPN_POSCO2 := ST9->T9_POSCONT
		      MsUnLock("TPN")
			EndIf

			//------------------------------------------------------------------
			// Grava histórico de sulco do pneu
			//------------------------------------------------------------------
			DBSelectArea( 'TQV' )
			DBSetOrder( 1 )
			DBSeek( xFilial("TQV") + M->T9_CODBEM + DToS( M->TQS_DTMEAT ) + M->TQS_HRMEAT + M->TQS_BANDAA  )
			If .Not. TQV->( Found() )
				RecLock( 'TQV' , .T. )
				TQV->TQV_FILIAL := xFilial("TQV")
				TQV->TQV_CODBEM := M->T9_CODBEM
				TQV->TQV_DTMEDI := M->TQS_DTMEAT
				TQV->TQV_HRMEDI := M->TQS_HRMEAT
				TQV->TQV_BANDA  := M->TQS_BANDAA
				TQV->TQV_DESENH := M->TQS_DESENH
			Else
				RecLock( 'TQV' , .F. )
			EndIf
			TQV->TQV_SULCO  := M->TQS_SULCAT
			MsUnLock( 'TQV' )

			//------------------------------------------------------------------
			// Grava histórico de status do pneu
			//------------------------------------------------------------------
			DBSelectArea( 'TQZ' )
			DBSetOrder( 1 )
			DBSeek( xFilial("TQZ") + M->T9_CODBEM + DToS( M->TQS_DTMEAT ) + M->TQS_HRMEAT + M->T9_STATUS )
			If .Not. TQZ->( Found() )
				RecLock( 'TQZ' , .T. )
				TQZ->TQZ_FILIAL := xFilial("TQZ")
				TQZ->TQZ_CODBEM := M->T9_CODBEM
				TQZ->TQZ_DTSTAT := M->TQS_DTMEAT
				TQZ->TQZ_HRSTAT := M->TQS_HRMEAT
				TQZ->TQZ_STATUS := M->T9_STATUS
				TQZ->TQZ_PRODUT := M->T9_CODESTO
				TQZ->TQZ_ALMOX  := M->T9_LOCPAD
			Else
				RecLock( 'TQZ' , .F. )
			EndIf
			TQZ->TQZ_PRODUT := M->T9_CODESTO
			TQZ->TQZ_ALMOX  := M->T9_LOCPAD
			MsUnLock( 'TQZ' )
			If ExistBlock("PNEULOT2")
				ExecBlock("PNEULOT2",.f.,.f.)
			EndIf
		EndIf

	Next nQPneu


Return lRet

//----------------------------------------------------------------------
/*/{Protheus.doc} RetNumBem()
Retorna o código do pneu para seguir sequencia de cadastro de bens

@author Maria Elisandra de Paula
@since 04/11/2014
@version MP12
@return .t.
/*/
//---------------------------------------------------------------------
Static Function RetNumBem()
	Local cProxCodBem := ""
	Local cAliasQry := GetNextAlias()


	cQuery := " SELECT MAX(T9_CODBEM) AS T9_CODBEM FROM " + RetSqlName( "ST9" ) + " ST9 WHERE D_E_L_E_T_ <> '*' "
	cQuery += "  AND T9_CATBEM = '3' "

	//TODO VERIFICAR SE DEVE UTILIZAR MV_NGDPST9 PARA NAO PERMITIR REPETIR CÓDIGOS ENTRE FILIAIS E EMPRESAS
	//cQuery += " AND T9_FILIAL =  '" + xFilial("ST9")+ "'"

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	dbSelectArea(cAliasQry)
	dbGotop()
	If !Empty((cAliasQry)->T9_CODBEM)
		cProxCodBem :=  Alltrim((cAliasQry)->T9_CODBEM)
		cProxCodBem := Soma1OLD(cProxCodBem)
	EndIf

	(cAliasQry)->(DbCloseArea())
Return cProxCodBem

//----------------------------------------------------------------------
/*/{Protheus.doc} ChangeBand()
Define cor do texto da banda

@param oDesenho,oOr,oR1,oR2,oR3,oR4 (Objetos referente a pneus)
@author Maria Elisandra de Paula
@since 04/11/2014
@version MP12
@return .t.
/*/
//---------------------------------------------------------------------
Static Function ChangeBand(oDesenho,oOr,oR1,oR2,oR3,oR4)

	oDesenho:nClrText := CLR_BLACK
	oOr:nClrText := CLR_BLACK
	oR1:nClrText := CLR_BLACK
	oR2:nClrText := CLR_BLACK
	oR4:nClrText := CLR_BLACK

	//{"1=OR","2=R1","3=R2","4=R3","5=R4"}
	If M->TQS_BANDAA <> "1"
		oDesenho:nClrText := CLR_HBLUE
	EndIf

	If M->TQS_BANDAA == "2"
		oR1:nClrText := CLR_HBLUE
	ElseIf M->TQS_BANDAA == "3"
		oR2:nClrText := CLR_HBLUE
	ElseIf M->TQS_BANDAA == "4"
		oR3:nClrText := CLR_HBLUE
	ElseIf M->TQS_BANDAA == "5"
		oR4:nClrText := CLR_HBLUE
	EndIf


Return .t.
//----------------------------------------------------------------------
/*/{Protheus.doc} fObrigOk()
Valida campos obrigatórios

@author Maria Elisandra de Paula
@since 04/11/2014
@version MP12
@return .t.
/*/
//---------------------------------------------------------------------

Static Function fObrigOk()

	Local lRetObr := .T.
	Local cCampoVazio

	If Empty(M->T9_TIPMOD)
		cCampoVazio := "T9_TIPMOD"
	ElseIf	Empty(M->T9_CODFAMI)
		cCampoVazio := "T9_CODFAMI"
	ElseIf	Empty(M->T9_CCUSTO)
		cCampoVazio := "T9_CCUSTO"
	ElseIf Empty(M->T9_CALENDA)
		cCampoVazio := "T9_CALENDA"
	ElseIf	Empty(M->TQS_MEDIDA)
		cCampoVazio := "TQS_MEDIDA"
	//ElseIf Empty(M->TQS_DOT)
	//	cCampoVazio := "TQS_DOT"
	ElseIf	Empty(M->TQS_SULCAT)
 	 	cCampoVazio := "TQS_SULCAT"
	ElseIf M->TQS_BANDAA != "1"
 		If M->TQS_BANDAA == "2" .And. Empty(M->TQS_KMR1)
			cCampoVazio := "TQS_KMR1"
		ElseIf	M->TQS_BANDAA == "3" .And. Empty(M->TQS_KMR2)
			cCampoVazio := "TQS_KMR2"
 		ElseIf	M->TQS_BANDAA == "4" .And. Empty(M->TQS_KMR3)
			cCampoVazio := "TQS_KMR3"
 		ElseIf	M->TQS_BANDAA == "5" .And. Empty(M->TQS_KMR4)
			cCampoVazio := "TQS_KMR4"
		ElseIf	Empty(M->TQS_DESENH)
			cCampoVazio := "TQS_DESENH"
 		EndIf
	//ElseIf  Empty(M->TQS_KMOR)
		//cCampoVazio := "TQS_KMOR"
	EndIf

	If !Empty(cCampoVazio)
		lRetObr := .F.
		HELP(" ",1,"OBRIGAT",,CHR(13)+cCampoVazio+Space(35),3)
	EndIf

Return lRetObr
//----------------------------------------------------------------------
/*/{Protheus.doc} fInformaCod()
Apresenta tela para informar nome do primeiro pneu

@author Maria Elisandra de Paula
@since 04/12/2014
@version MP12
@return
/*/
//---------------------------------------------------------------------
Static function fInformaCod()

	Local oDlg ,oPanel, oMensag
	Local cProxNum 	:= ""

	Local cMens1	:= STR0183+STR0184+STR0185

	M->T9_CODBEM := Space(TamSx3("T9_CODBEM")[1])

	Define Font oFontB Name "Arial" Size 07,15 bold //altura,largura letra 9,13
	oDlg := FWDialogModal():New()
		oDlg:SetBackground(.T.)	 	// .T. -> escurece o fundo da janela
		oDlg:SetTitle("")
		oDlg:SetEscClose(.F.)		//permite fechar a tela com o ESC
		oDlg:SetSize(90,190) 		//altura,largura
		oDlg:EnableFormBar(.T.)

		oDlg:CreateDialog() //cria a janela (cria os paineis)
		oDlg:createFormBar()//cria barra de botoes
		oPanel := oDlg:getPanelMain()


		@ 10,03 Say oMensag Var cMens1 Font oFontB size 185,60 Of oPanel  Pixel

		@ 50,03 MsGet M->T9_CODBEM  Picture "@!" size 70,07 Of oPanel Pixel

		oDlg:AddButton( 'Confirmar'	,{|| If(!Empty(M->T9_CODBEM),If(Empty(cProxNum := RetNumBem()),(ExistChav("ST9",M->T9_CODBEM) .and. oDlg:Deactivate()),;
											(MsgAlert(STR0181),oDlg:Deactivate())),MsgAlert(STR0182))},	'Confirmar' , , .T., .F., .T., )//"Foi inserido um pneu no banco de dados neste período, desta forma, será considerado o código já cadastrado."
																																				//"Favor informar o código do Pneu para continuar com o processo."
	oDlg:Activate()

	If !Empty(cProxNum)
		M->T9_CODBEM := cProxNum
	EndIf

Return M->T9_CODBEM


