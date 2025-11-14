#INCLUDE "PROTHEUS.CH" 
#INCLUDE "GPER015.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER015   ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Libro de Sueldo Digital                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º Data   ºLlamadoº  Motivo da Alteracao                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÅÍÍÍÍÍÍÍÍÅÍÍÍÍÍÍÍÅÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            º        º       º                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPER015()
Local oFld     := Nil
Local aCombo   := {}	

Private cCombo := ""
Private oDlg   := Nil
	
	aAdd( aCombo, STR0003 )
	aAdd( aCombo, STR0004 )

	DEFINE MSDIALOG oDlg TITLE STR0001 FROM 0,0 TO 125,450 OF oDlg PIXEL

	@ 006,006 TO 045,170 LABEL STR0002 OF oDlg PIXEL
	@ 020,010 COMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 100,8 PIXEL OF oFld
	
	@ 009,180 BUTTON STR0005 SIZE 036,016 PIXEL ACTION (oDlg:End(), IIf( Subs(cCombo,1,1) == "1", GPELibConc(), GPELibDet()))//GPLibSueld(Val(Subs(cCombo,1,1))) 
	@ 029,180 BUTTON STR0006 SIZE 036,016 PIXEL ACTION oDlg:End()
	
	ACTIVATE MSDIALOG oDlg CENTER
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPELibConc ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Libro de Sueldo Digital - Conceptos                         º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GPELibConc()
Local cPerg    := "GPER015A"
Local nOpcA    := 0
Local aSays    := {}
Local aButtons := {}

		Pergunte( cPerg, .F. )
		aAdd(aSays,OemToAnsi( STR0001 ) ) 
		aAdd(aButtons, { 5,.T.,{ || Pergunte(cPerg,.T. ) } } )
		aAdd(aButtons, { 1,.T.,{ |o| nOpcA := 1, o:oWnd:End() } } )
		aAdd(aButtons, { 2,.T.,{ |o| nOpcA := 2, o:oWnd:End() } } )             
		FormBatch( oemtoansi(STR0002), aSays , aButtons )
		
		If nOpcA == 1 
			Processa({ || GpeProcSRV() })
		EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GpeProcSRV ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Crea archivo de libro de sueldo digital - Conceptos         º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GpeProcSRV()
Local cNomArch := Alltrim(MV_PAR01)
Local cDirArch := Alltrim(MV_PAR02)
Local nArchTXT := 0
Local cLinea   := ""
	
	Makedir(cDirArch)
	IIf (!(Substr(cNomArch,Len(cNomArch) - 2, 3) $ "txt|TXT"), cNomArch += ".TXT", "")
	nArchTXT := CreaArch(cDirArch, cNomArch, ".TXT")
	
	If nArchTXT == -1
		Return
	EndIf
	
	dbSelectArea("SRV")
	SRV->(DBSetOrder(RETORDEM("SRV","RV_FILIAL+RV_COD")))
	While SRV->(!EOF())
		If !Empty(SRV->RV_CONAFIP) 
			cLinea := PADR(SRV->RV_COD, 6, " ")             //1 a 6 
			cLinea += PADR(SRV->RV_CONAFIP, 10, " ")        //7 a 16
			cLinea += PADR(SRV->RV_DESC, 150, " ")          //17 a 166
			cLinea += "1"                                   //167 a 167
			cLinea += IIf(SRV->RV_SIPAPOR == "S", "1", "0") //168 a 168
			cLinea += IIf(SRV->RV_SIPACON == "S", "1", "0") //169 a 169
			cLinea += IIf(SRV->RV_INSSPOR == "S", "1", "0") //170 a 170
			cLinea += IIf(SRV->RV_INSSCON == "S", "1", "0") //171 a 171
			cLinea += IIf(SRV->RV_OBRSPOR == "S", "1", "0") //172 a 172
			cLinea += IIf(SRV->RV_OBRSCON == "S", "1", "0") //173 a 173
			cLinea += IIf(SRV->RV_FONSPOR == "S", "1", "0") //174 a 174
			cLinea += IIf(SRV->RV_FONSCON == "S", "1", "0") //175 a 175
			cLinea += IIf(SRV->RV_RENAPOR == "S", "1", "0") //176 a 176
			cLinea += IIf(SRV->RV_RENACON == "S", "1", "0") //177 a 177
			cLinea += " "                                   //178 a 178
			cLinea += IIf(SRV->RV_ASIGCON == "S", "1", "0") //179 a 179
			cLinea += " "                                   //180 a 180
			cLinea += IIf(SRV->RV_FNECON == "S", "1", "0")  //181 a 181
			cLinea += " "                                   //182 a 182
			cLinea += IIf(SRV->RV_ARTCON == "S", "1", "0")  //183 a 183
			cLinea += IIf(SRV->RV_REDIPOR == "S", "1", "0") //184 a 184
			cLinea += " "                                   //185 a 185
			cLinea += IIf(SRV->RV_REESPOR == "S", "1", "0") //186 a 186
			cLinea += "         "                           //187 a 195
			cLinea += CRLF
			
			FWrite(nArchTXT, cLinea)
			cLinea := ""
		EndIf
		SRV->(dbSkip())
	EndDo
	
	FClose (nArchTXT)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPELibDet  ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Libro de sueldo digital - Detalle                           º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GPELibDet()
Local cPerg    := "GPER015B"
Local nOpcA    := 0
Local aSays    := {}
Local aButtons := {}

		Pergunte( cPerg, .F. )
		aAdd(aSays,OemToAnsi( STR0001 ) ) 
		aAdd(aButtons, { 5,.T.,{ || Pergunte(cPerg,.T. ) } } )
		aAdd(aButtons, { 1,.T.,{ |o| nOpcA := 1, o:oWnd:End() } } )
		aAdd(aButtons, { 2,.T.,{ |o| nOpcA := 2, o:oWnd:End() } } )             
		FormBatch( oemtoansi(STR0002), aSays , aButtons )
		
		If nOpcA == 1 
			Processa({ || GpeProcDet() })
		EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GpeProcDet ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Libro de Sueldo Digital - Detalle                           º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GpeProcDet()
Local aVerbas    := {}
Local cNomArch   := Alltrim(MV_PAR06)
Local cDirArch   := Alltrim(MV_PAR07)
Local nEmps      := 0
Local cLinea     := ""

Private aPerAbe    := {} //Periodo Abierto
Private aPerFec    := {} //Periodo Cerrado
Private nTotalEmp  := 0

Private cProcesso   := MV_PAR02 // Armazena o processo selecionado
Private cRoteiro    := MV_PAR01 // Armazena o Roteiro selecionado
Private cPeriod     := MV_PAR03 // Armazena o Periodo selecionado
Private cNumPago    := MV_PAR04 // Armazena o Periodo selecionado
Private cTipoLiq    := IIf(MV_PAR05 == 1, "M", IIf(MV_PAR05 == 2, "Q", "S"))
Private aConceptos  := {}
Private aConcepSRV  := {}
Private nArchTXT    := 0
Private nArchOK     := 0
Private dFchPago    := POSICIONE("RCH", 1, xFilial("RCH")+MV_PAR02+MV_PAR03+MV_PAR04+MV_PAR01 , "RCH_DTPAGO")
Private dFchDia     := Date()
Private cPictHrs    :=	"@E 99.99"
Private cPictVal    :=	"@E 999999999999.99"
	
	Makedir(cDirArch)
	IIf (!(Substr(cNomArch,Len(cNomArch) - 2, 3) $ "txt|TXT"), cNomArch += ".TXT", "")
	nArchTXT := CreaArch(cDirArch, "Original_" + cNomArch, ".TXT")
	nArchOK  := CreaArch(cDirArch, cNomArch, ".TXT")
	
	If nArchTXT == -1
		Return
	EndIf

	RetPerAbertFech(MV_PAR02 ,; // Processo selecionado na Pergunte.
							MV_PAR01	,; // Roteiro selecionado na Pergunte.
							MV_PAR03	,; // Periodo selecionado na Pergunte.
							MV_PAR04		,; // Numero de Pagamento selecionado na Pergunte.
							NIL			,; // Periodo Ate - Passar "NIL", pois neste relatorio eh escolhido apenas um periodo.
							NIL			,; // Numero de Pagamento Ate - Passar "NIL", pois neste relatorio eh escolhido apenas um numero de pagamento.
							@aPerAbe	,; // Retorna array com os Periodos e NrPagtos Abertos
							@aPerFec ) // Retorna array com os Periodos e NrPagtos Fechados
	
	GetConcep()
	
	DbSelectArea("SRA")
	SRA->(dbsetOrder(1))
	SRA->(dbGoTop())
	GrabaReg01() 
	While !SRA->(EOF())
		aVerbas   := RetVerbas(SRA->RA_FILIAL,SRA->RA_MAT,aConceptos,aPerAbe,aPerFec)
		If !Empty(aVerbas)	
			GrabaReg02()
			GrabaReg03(aVerbas)	
			GrabaReg04()
			nEmps += 1
		EndIf
		SRA->(DbSkip())
	EndDo
	
	FClose (nArchTXT)
	nArchTXT := FT_FUse(cDirArch + "Original_" + cNomArch)
	FT_FGoTop()

		Do  While !FT_FEOF() 
			cLinea := FT_FReadLn()
			If Substr(cLinea, 30, 6) == "#nEmp#"
				cLinea := Replace(cLinea, "#nEmp#", PADL(Alltrim(Str(nEmps)), 6, "0"))
			EndIf
			FWrite(nArchOK, cLinea += CRLF)
			FT_FSKIP()
		EndDo
	
	FT_FUSE()
	FClose (nArchOK)
	If File(cDirArch + "Original_" + cNomArch)
		FErase(cDirArch + "Original_" + cNomArch)
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GrabaReg01 ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Libro de Sueldo Digital - Detalle | Renglon 01              º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrabaReg01()
Local cLinea   := ""
	
	cLinea   := "01"
	cLinea   += PADL(SM0->M0_CGC, 11, " ")
	cLinea   += "SJ"
	cLinea   += cPeriod
	cLinea   += cTipoLiq
	cLinea   += PADL(cNumPago, 5, " ")
	cLinea   += IIf(cTipoLiq == "M", "30", IIf(cTipoLiq == "Q", "15", "07"))
	cLinea   += "#nEmp#"
	cLinea   += CRLF
	FWrite(nArchTXT, cLinea)
	cLinea := ""
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GrabaReg02 ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Libro de Sueldo Digital - Detalle | Renglon 02              º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrabaReg02()
Local cLinea   := ""
	
	cLinea   := "02"
	cLinea   += PADL(SRA->RA_CIC, 11, " ")
	cLinea   += PADR(SRA->RA_MAT, 10, " ")
	cLinea   += PADR("", 50, " ")
	cLinea   += PADR(SRA->RA_CBU, 22, " ")
	cLinea   += IIf(cTipoLiq == "M", "030", IIf(cTipoLiq == "Q", "015", "007"))
	cLinea   += DTOS(dFchPago)
	cLinea   += DTOS(dFchDia)
	cLinea   += IIf(Empty(SRA->RA_CBU), "2", "3")
	cLinea   += CRLF
	FWrite(nArchTXT, cLinea)
	cLinea := ""
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GrabaReg03 ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Libro de Sueldo Digital - Detalle | Renglon 03              º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrabaReg03(aVerbas)
Local nLoop    := 0
Local nPos     := 0
Local cLinea   := ""
	
	For nLoop := 1 To Len(aVerbas)
		nPos := aScan( aConcepSRV,{|x| x[1] == aVerbas[nLoop][03]} )
		cLinea   := "03"
		cLinea   += PADL(SRA->RA_CIC, 11, " ")
		cLinea   += PADR(aVerbas[nLoop][03], 10, " ")
		cLinea   += PADL(Alltrim(Transform(aVerbas[nLoop][06], cPictHrs)), 5, "0")
		cLinea   += " "
		cLinea   += PADL(Alltrim(Transform(aVerbas[nLoop][07], cPictVal)), 15, "0")
		cLinea   += IIf(aConcepSRV[nPos][3] == "1", "D", "C")
		cLinea   += CRLF
		FWrite(nArchTXT, cLinea)
		cLinea := ""
	Next
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GrabaReg04 ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Libro de Sueldo Digital - Detalle | Renglon 04              º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrabaReg04()
Local cFilRCB    := xFilial("RCB")
Local cFilRCC    := xFilial("RCC")
Local cNomeArq   := "S042"
Local cCpo       := ""
Local cFormula   := ""
Local cLectura   := SPACE(1) 
Local cFormE     := ""
Local cFormEOK   := ""
Local cLinea     := ""
Local nInicio    := 0
Local nLongitude := 0
Local nPoint     := 0
Local nLoop      := 0
Local aRCCS      := {}
Local aRCCE      := {}
Local aPos       := {,,,,}

Private cMes, cAno
Private cObra 
Private xQtdParC  
Private xQtdParF   
Private nMaxEM 		:= 0
Private nTotReten	:= 0	//Variável usada diretamente no layout SICORE
Private nTotDevol	:= 0 	//Variável usada diretamente no layout SICORE
Private nDiasTra
Private lRetencion	:= .T. //usado no controle SICORE
Private aPerFec 	:= {} 
Private aPerAbe		:= {}
Private aPerTodos	:= {}
Private aVerbasFunc	:= {} //Para uso nova funcao em modelo2
Private nHabMinGar  := 0

Private cSit1	 
Private cDiaSit1
Private cSit2	 
Private cDiaSit2
Private cSit3	 
Private cDiaSit3
Private cValN		:= "     0,00"
Private nCodEmp		:= 0
Private cConvenc    := "" 
Private aDatasSR8   := {}
Private dDtIngresso := Ctod("  /  /  ")
Private dDtDespido  := Ctod("  /  /  ")
Private dDtUltAfas  := Ctod("  /  /  ")
Private aRCMData	:= {}			//	Dados da tabela RCM
Private aRCMFields	:= {}			//  Estrutura da tabela RCM - direto do arquivo DBF
//Posicao dos campos da tabela RCM
Private nPosRCMFil	:= 0
Private nPosRCMPd	:= 0
Private nPosRCMTip	:= 0
Private nPosRCMSic  := 0
Private aQtdAus		:= {} //array contem a quantidade de dias para desconto do total de dias trabalhados Sicoss campo 041
  
	cAno := Substr(cPeriod,1,4)
	cMes := Substr(cPeriod,5,2)

	DbSelectArea("RCB")
	DbSetOrder(1)
	nPoint := 1
	If RCB->(DbSeek(cFilRCB + cNomeArq))
		While cFilRCB == RCB->RCB_FILIAL .And. cNomeArq == RCB->RCB_CODIGO
			cCpo:= Alltrim(RCB->RCB_CAMPOS)
			Do Case
				Case cCpo == "DESCRIPCIO"  
					aPos[1]:={nPoint, RCB_TAMAN}
				Case cCpo == "LECTURA"  
					aPos[2]:={nPoint, RCB_TAMAN}
				Case cCpo == "INICIO"  
					aPos[3]:={nPoint, RCB_TAMAN}
				Case cCpo == "LONGITUD"  
					aPos[4]:={nPoint, RCB_TAMAN}
				Case cCpo == "FORMULA"  
					aPos[5]:={nPoint, RCB_TAMAN}
			EndCase
			nPoint += RCB_TAMAN
			RCB->(DbSkip())
		EndDo
	EndIf

	cFilRCC:=xFilial("RCC")
	DbSelectArea("RCC")
	DbSetOrder(1)      
	DbSeek(xFilial()+cNomeArq)
	DbSeek(xFilial()+cNomeArq)
	Do While cFilRCC == RCC->RCC_FILIAL .And. cNomeArq == RCC->RCC_CODIGO
		cLectura	:= Alltrim(SubStr(RCC_CONTEU, aPos[2,1], aPos[2,2]))
		nInicio	:= Val(Alltrim(SubStr(RCC_CONTEU, apos[3,1], aPos[3,2])))
		nLongitude	:= Val(Alltrim(SubStr(RCC_CONTEU, aPos[4,1], aPos[4,2])))
		cFormula	:= Alltrim(SubStr(RCC_CONTEU, aPos[5,1], aPos[5,2]))
		
		AAdd(aRCCE,{cLectura,cFormula,nInicio,nLongitude})
		RCC->(DbSkip())	
	EndDo  
	
	If Val(StaticCall(GPER801,GRAUPAR,"C",.T.)) == 0   				 
		xQtdParC := "0" 
	Else
		xQtdParC := StaticCall(GPER801,GRAUPAR,"C",.T.)			 	 
	Endif
				 
	If Val(StaticCall(GPER801,GRAUPAR,"F",.T.)) == 0
		xQtdParF :=	 "00"		
	Else
		xQtdParF :=	StaticCall(GPER801,GRAUPAR,"F",.T.)			
	Endif
		
	aDatasSR8 := {}
	cSit1 := Space(02)
	cSit2 := Space(02)
	cSit3 := Space(02)
	
	cDiaSit1 := Space(02)
	cDiaSit2 := Space(02)
	cDiaSit3 := Space(02)
				
	For nLoop := 1 To Len(aRCCE)	
		If nLoop != 1
			cFormE := &(aRCCE[nLoop][2])
		Else
			cFormE := (aRCCE[nLoop][2])
		EndIf
		If Type("cFormE") == "N"	
			cFormEOK := Str(cFormE)
		Elseif Type("cFormE") == "D"
			cFormEOK := DtoC(cFormE)
		Else
			cFormEOK := cFormE
		EndIf
		If aRCCE[nLoop,4] > 0
			cLinea += PADR(cFormEOK,aRCCE[nLoop,4])
		Endif
	Next
	cLinea   += CRLF
	FWrite(nArchTXT, cLinea)
	cLinea := ""
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetVerbas  ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Regresa conceptos por empleado                              º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetVerbas(cFil,cMat,aConceptos,aPerAbe,aPerFec)
Local aVerbasFunc := {}

	aVerbasFunc	:= RetornaVerbasFunc(	cFil,;			// Filial do funcionario corrente
												cMat,;			// Matricula do funcionario corrente
												NIL,;			// 
												cRoteiro,;		// Roteiro selecionado na pergunte
												aConceptos,;	// aVerbasFilter
												aPerAbe,;		// Array com os Periodos e Numero de pagamento abertos
												aPerFec)		// Array com os Periodos e Numero de pagamento fechados

Return aVerbasFunc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetVerbas  ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Obtiene conceptos a utilizar                                º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetConcep()
Local cFilSRV		:= xFilial("SRV")

	SRV->(DBSetOrder(1))
	SRV->(DBSeek(cFilSRV))
	aConceptos := {}
	aConcepSRV := {}   			
	SRV->(DBEval( {|| IF(SRV->RV_TIPOCOD $ "1|2" .AND. !EMPTY(SRV->RV_CONAFIP), AAdd(aConceptos, {SRV->RV_COD}), NIL) }, {|| SRV->RV_FILIAL ==  cFilSRV} ) )
	SRV->(DBEval( {|| IF(SRV->RV_TIPOCOD $ "1|2" .AND. !EMPTY(SRV->RV_CONAFIP), AAdd(aConcepSRV, {SRV->RV_COD, RV_CONAFIP, RV_TIPOCOD}), NIL) }, {|| SRV->RV_FILIAL ==  cFilSRV} ) )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER015Dir ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Obtiene ruta donde sera creado archivo de texto             º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPER015Dir(nOpc)
Local lRuta := .F.
Local cRuta := ""

	cRuta := cGetFile( '|(*.*)|' , 'Seleccione Diretório', 0 , "C:\", .F., GETF_LOCALHARD + GETF_LOCALFLOPPY + GETF_RETDIRECTORY  )
	If !Empty(cRuta)
		If nOpc = 1
			MV_PAR02 := cRuta
		Else
			MV_PAR07 := cRuta
		EndIf
		lRuta := .T.
	EndIf
Return lRuta

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CreaArch   ºAutor  ³Luis Samaniego      ºFecha ³  21/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Crea archivo de texto                                       º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CreaArch(cDir, cNomArch, cExt)
Local nHdle     := 0
Local cDrive    := ""
Local cNewFile  := cDir + cNomArch

	SplitPath(cNewFile,@cDrive,@cDir,@cNomArch,@cExt)
	cDir := cDrive + cDir
	Makedir(cDir)
	cNomArc := cDir + cNomArch + cExt   

	nHdle := FCreate (cNomArc,0)
	If nHdle == -1
		Aviso( OemToAnsi(STR0007), OemToAnsi(STR0008 + cNomArc), {STR0009} )
	EndIf
Return nHdle

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldNPgLiq   ³ Autor ³ Raul Ortiz            ³ Data ³ 18/10/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida que esxita el número de pago informado en parametros   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldNPgLiq(nOpc)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpc - 1 = Base, 2 = Control                                  ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function VldNPgLiq(nOpc)
Local lRet := .T.
	
	DbSelectArea("RCH")
	RCH->(DbSetOrder(RETORDEM("RCH","RCH_FILIAL+RCH_PROCES+RCH_PER+RCH_NUMPAG+RCH_ROTEIR")))
	If nOpc == 1
		If !Empty(AllTrim(MV_PAR04))
			If !RCH->(dbSeek(xFilial("RCH")+MV_PAR02+MV_PAR03+MV_PAR04+MV_PAR01))
				lRet := .F.
				Alert(STR0010 + Alltrim(MV_PAR02) + STR0011 + Alltrim(MV_PAR01) + STR0012 + Alltrim(MV_PAR03) + STR0013 + Alltrim(MV_PAR04))
			EndIf
		Else
			lRet := .F.
			Alert(STR0014)
		EndIf
	EndIf
	RCH->(dbCloseArea("RCH"))
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldPerLiq   ³ Autor ³ Raul Ortiz            ³ Data ³ 18/10/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida el periodo informado en los parametros                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VldPerLiq()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpc - 1 = Base, 2 = Control                                  ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function VldPerLiq(nOpc)
Local lRet := .T.

	DbSelectArea("RCH")
	RCH->(DbSetOrder(RETORDEM("RCH","RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG")))
	If nOpc == 1
		If !Empty(AllTrim(MV_PAR03))
			If !RCH->(dbSeek(xFilial("RCH")+MV_PAR02+MV_PAR01+MV_PAR03))
				lRet := .F.
				Alert(STR0010 + Alltrim(MV_PAR02) + STR0011 + Alltrim(MV_PAR01) + STR0012 + Alltrim(MV_PAR03))	
			EndIf
		Else
			lRet := .F.
			Alert(STR0014)
		EndIf
	EndIf
	RCH->(dbCloseArea("RCH"))
Return lRet