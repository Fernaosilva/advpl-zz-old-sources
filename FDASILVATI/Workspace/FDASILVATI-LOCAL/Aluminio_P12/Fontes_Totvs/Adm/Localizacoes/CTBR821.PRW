#Include "CTBR821.CH"
#Include "PROTHEUS.CH"

#DEFINE TAM_VALOR  20
#DEFINE TAM_CONTA  17

Static lFWCodFil := FindFunction("FWCodFil")
Static lCtbIsCube 	:= FindFunction("CtbIsCube")
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBR821  ³ Autor ³ Marco A. Gonzalez     ³ Data ³ 27/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Auxiliar por Terceros                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBR821(ExpC1,ExpC2,ExpD1,ExpD2,ExpC3,ExpC4,ExpC5,ExpL1,   ³±±
±±³          ³         ExpC6,ExpC7,ExpL2,ExpC8,ExpC9,ExpL3,ExpC10,ExpC11, ³±±
±±³          ³         ExpL4,ExpC12,ExpA1)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Cuenta Inicial                                     ³±±
±±³          ³ ExpC2 = Cuenta Final                                       ³±±
±±³          ³ ExpD1 = Fecha Inicial                                      ³±±
±±³          ³ ExpD2 = Fecha Final                                        ³±±
±±³          ³ ExpC3 = Moneda                                             ³±±
±±³          ³ ExpC4 = Saldo                                              ³±±
±±³          ³ ExpC5 = Set of Book                                        ³±±
±±³          ³ ExpL1 = Si C. Costo                                        ³±±
±±³          ³ ExpC6 = Costo Inicial                                      ³±±
±±³          ³ ExpC7 = Costo Final                                        ³±±
±±³          ³ ExpL2 = Si Item                                            ³±±
±±³          ³ ExpC8 = Item Inicial                                       ³±±
±±³          ³ ExpC9 = Item Final                                         ³±±
±±³          ³ ExpL3 = Si NIT                                             ³±±
±±³          ³ ExpC10 = NIT Inicial                                       ³±±
±±³          ³ ExpC11 = NIT Final                                         ³±±
±±³          ³ ExpL4 = Si salto de Linea                                  ³±±
±±³          ³ ExpC12 = Descripcion de Moneda                             ³±±
±±³          ³ ExpA1 = Matriz Filial                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Jonathan Glz³28/07/16³TVQILU³Modificacion para Colombia.               ³±±
±±³            ³        ³      ³Se agrega totalizador para cuenta, cuando ³±±
±±³            ³        ³      ³se imprime por NIT.                       ³±±
±±³Jonathan Glz³15/08/16³TVQILU³Modificacion para Colombia.               ³±±
±±³            ³        ³      ³se coloca de manera correcta el saldo ant.³±±
±±³            ³        ³      ³pues estaba saliendo el lado del NIT      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR821(	cContaIni, cContaFim, dDataIni, dDataFim, cMoeda, cSaldos,;
		cBook, lCusto, cCustoIni, cCustoFim, lItem, cItemIni, cItemFim,;
		lNit, cNitIni, cNitFim, lSaltLin, cMoedaDesc, aSelFil )

	Local aArea			:= GetArea()
	Local aCtbMoeda		:= {}
	Local cArqTmp		:= ""
	Local lOk			:= .T.
	Local lExterno		:= cContaIni <> Nil

	Private cTipoAnt	:= ""
	Private cPerg		:= "CTBR821"
	Private cNomeProg	:= STR0001 //"CTBR821"
	Private nSldTransp	:= 0 // Es utilizada para calcular el valor del transporte
	Private oReport
	Private nLin		:= 0
	Private cnPerg	 	:= "CTR400"

	DbSelectArea("CT0")
	CT0->(DbSetOrder(1))
	CT0->(DbSeek(xFilial("CT0")+ "05" ))

	Private cPlano		:= CT0->CT0_ENTIDA
	Private cCodigo		:= ""

	Default lCusto		:= .F.
	Default lItem		:= .F.
	Default lNit		:= .F.
	Default lSaltLin	:= .T.
	Default cMoedaDesc	:= cMoeda
	Default aSelFil		:= {}

	CTBR821SX1(cnPerg)
	aPergs := {}

	DbSelectArea("SX1")
	SX1->(DbSetOrder(1))
	SX1->(DbSeek(Padr(cnPerg,Len(X1_GRUPO))+"18"))

	If cpaisLoc =="COL"
		aAdd( aPergs , {"Imprime N.I.T. Vlr ?"		,"¿Imprime N.I.T. Valor ?" 		, "Print Value N.I.T. ?", "mv_chi"	, "N", 1	, ,	1	,"C" , "", "mv_par18", "Sim"	, "Si"		, "Yes"		, "", "", "Nao"			, "No"			, "No"			, "", "", "", "", "", ""	, "", "", "", "", "", ""	, "", "", "", "", ""		, "S" , ""		, "", "", {|| .T.}})
		aAdd( aPergs , {"Da N.I.T. de Valor ?"		,"¿De N.I.T. de Valor ?"   		, "From Value N.I.T. ?"	, "mv_chj"	, "C", 15	, ,		,"G" , "", "mv_par19", ""		, ""		, ""		, "", "", ""			, ""			, ""			, "", "", "", "", "", ""	, "", "", "", "", "", ""	, "", "", "", "", "CV01"	, "S" , "006"	, "", "", {|| .T.}})
		aAdd( aPergs , {"Ate N.I.T. de Valor ?"		,"¿A N.I.T. de Valor ?"			, "To Value N.I.T. ?"	, "mv_chk"	, "C", 15	, ,	1	,"G" , "", "mv_par20", ""		, ""		, ""		, "", "", ""			, ""			, ""			, "", "", "", "", "", ""	, "", "", "", "", "", ""	, "", "", "", "", "CV01"	, "S" , "006"	, "", "", {|| .T.}})
		aAdd( aPergs , {"Impr Cod NITValor ?"		,"¿Imprime Codigo NIT Valor ?"	, "Print Val.NITCode ?"	, "mv_chr"	, "N", 1	, ,	1	,"C" , "", "mv_par27", "Normal"	, "Normal"	, "Normal"	, "", "", "Reduzido"	, "Reducido"	, "Reduced"		, "", "", "", "", "", ""	, "", "", "", "", "", ""	, "", "", "", "", ""		, ""  , ""		, "", "", {|| .T.}})

		If !("N.I.T." $ SX1->X1_PERGUNT)
			AjustaSX1(cnPerg,aPergs)
		Endif

		SX1->(DbSeek(Padr(cnPerg,Len(X1_GRUPO))+"19"))
		If !(SX1->X1_TAMANHO == 15)
			AjustaSX1(cnPerg,aPergs)
		Endif

		aPergs:={}
		aAdd( aPergs , {"Ordena por ?", "¿Ordene por ?", "Order By ?", "mv_chp", "N", 1, , 1, "C", "", "mv_par39", "Conta", "Cuenta", "Count", "", "", "N.I.T", "N.I.T", "N.I.T", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S", "", "", "", {|| .T.}})
		SX1->(DbSeek(Padr(cnPerg,Len(X1_GRUPO))+"39"))
		If !("Ord" $ SX1->X1_PERGUNT)
			AjustaSX1(cnPerg,aPergs)
		Endif

	ElseIf cpaisLoc =="PER"
		aAdd( aPergs , {"Imprime R.U.C. Vlr ?"		, "¿Imprime R.U.C. Valor ?"		, "Print Value R.U.C. ?", "mv_chi"	, "N", 1, , 1, "C", "", "mv_par18", "Sim"		, "Si"		, "Yes"		, "", "", "Nao"		, "No"			, "No"		, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""		, "S", ""		, "", "", {|| .T.}})
		aAdd( aPergs , {"Da R.U.C. de Valor ?"		, "¿De R.U.C. de Valor ?"		, "From Value R.U.C.?"	, "mv_chj"	, "C", 6, ,  , "G", "", "mv_par19", ""			, ""		, ""		, "", "", ""		, ""			, ""		, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "CV01"	, "S", "006"	, "", "", {|| .T.}})
		aAdd( aPergs , {"Ate R.U.C. de Valor ?"		, "¿A R.U.C. de Valor ?"		, "To Value R.U.C. ?"	, "mv_chk"	, "C", 6, ,  , "G", "", "mv_par20", ""			, ""		, ""		, "", "", ""		, ""			, ""		, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "CV01"	, "S", "006"	, "", "", {|| .T.}})
		aAdd( aPergs , {"Impr Cod RUCValor ?"		, "¿Imprime Codigo RUC Valor ?"	, "Print Val.NITCode ?"	, "mv_chr"	, "N", 1, , 1, "C", "", "mv_par27", "Normal"	, "Normal"	, "Normal"	, "", "", "Reduzido", "Reducido"	, "Reduced"	, "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""		, "" , ""		, "", "", {|| .T.}})

		If !("R.U.C." $ SX1->X1_PERGUNT)
			AjustaSX1(cnPerg,aPergs)
		Endif
	EndIf
	lOk := AMIIn(34)		// Acceso solo para SIGACTB

	If lOk
		Pergunte(cnPerg, .F.)
		If !lExterno
			lOk := Pergunte(cnPerg, .t.)
		Endif
	Endif

	If lOk
		//Verifica si el informe fue llamado a partir de otro programa.
		If !lExterno
			lCusto	:= Iif(mv_par12 == 1,.T.,.F.)
			lItem	:= Iif(mv_par15 == 1,.T.,.F.)
			lNit	:= Iif(mv_par18 == 1,.T.,.F.)
			// Si la Filial no fue seleccionada, muestra la ventana para seleccionar las filiales
			If lOk .And. mv_par36 == 1 .And. Len( aSelFil ) <= 0
				aSelFil := AdmGetFil()

				If Len( aSelFil ) <= 0
					lOk := .F.
				EndIf
			EndIf
		Else  // En caso de que no sea externo, se actualizan los parametros por los pasados por referencia
			mv_par01 := cContaIni
			mv_par02 := cContaFim
			mv_par03 := dDataIni
			mv_par04 := dDataFim
			mv_par05 := cMoeda
			mv_par06 := cSaldos
			mv_par07 := cBook
			mv_par12 := If(lCusto =.T.,1,2)
			mv_par13 := cCustoIni
			mv_par14 := cCustoFim
			mv_par15 := If(lItem =.T.,1,2)
			mv_par16 := cItemIni
			mv_par17 := cItemFim
			mv_par18 := If(lNit =.T.,1,2)
			mv_par19 := cNitIni
			mv_par20 := cNitFim
			mv_par31 := If(lSaltLin==.T.,1,2)
			mv_par32 := 56
			mv_par34 := cMoedaDesc
		Endif
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica si usa Set Of Books + Plann Gerencial³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! ct040Valid(mv_par07) // Set Of Books
		lOk := .F.
	EndIf

	If lOk .And. mv_par32 < 10
		ShowHelpDlg("MINQTDELIN", {STR0002,STR0003},5,{STR0004,STR0005},5) //"Valor informado inválido " - "'Número de Lineas p/ Motivo' " - "Por favor, Introduzca una cantidad " - " mínimo 10 líneas"
		lOk := .F.
	EndIf

	If lOk
		aCtbMoeda	:= CtbMoeda(MV_PAR05) // Moneda?
		If Empty( aCtbMoeda[1] )
			Help(" ",1,"NOMOEDA")
			lOk := .F.
		Endif

		IF lOk .And. ! Empty( mv_par34 )
			aCtbMoeddesc := CtbMoeda(mv_par34) // Moneda?

			If Empty( aCtbMoeddesc[1] )
				Help(" ",1,"NOMOEDA")
				lOk := .F.
			Endif
			aCtbMoeddesc := nil
		Endif
	Endif

	If lOk
		CTBR821R4(aCtbMoeda,lCusto,lItem,lNit,@cArqTmp,aSelFil )
	Endif

	If Select("cArqTmp") > 0
		dbSelectArea("cArqTmp")
		Set Filter To
		cArqTmp->(dbCloseArea())

		If Select("cArqTmp") == 0
			FErase(cArqTmp+GetDBExtension())
			FErase(cArqTmp+OrdBagExt())
		EndIf
	EndIf
	RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CTBR821R4 º Autor ³ Marco A. Gonzalez  º Data ³  27/04/16  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Impresion del informe en R4                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ CTBR821R4(ExpA1,ExpL1,ExpL2,ExpL3,ExpC1,ExpA2)             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpA1 = Matriz Moneda                                      º±±
±±º          ³ ExpL1 = Si Costo                                           º±±
±±º          ³ ExpL2 = Si Item                                            º±±
±±º          ³ ExpL3 = Si NIT                                             º±±
±±º          ³ ExpC1 = Archivo Temporal                                   º±±
±±º          ³ ExpA2 = Matriz Filial                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR821R4(aCtbMoeda,lCusto,lItem,lNit,cArqTmp,aSelFil )

	oReport := ReportDef(aCtbMoeda,lCusto,lItem,lNit,@cArqTmp,aSelFil)
	oReport:PrintDialog()

	oReport := Nil

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ReportDef º Autor ³ Marco A. Gonzalez  º Data ³  27/04/16  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicion del objeto informe y secciones personalizables  º±±
±±º          ³ que seran utilizadas.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ReportDef(ExpA1,ExpL1,ExpL2,ExpL3,ExpC1,ExpA2)             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpA1 = Matriz Moneda                                      º±±
±±º          ³ ExpL1 = Si Costo                                           º±±
±±º          ³ ExpL2 = Si Item                                            º±±
±±º          ³ ExpL3 = Si NIT                                             º±±
±±º          ³ ExpC1 = Archivo Temporal                                   º±±
±±º          ³ ExpA2 = Matriz Filial                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(aCtbMoeda,lCusto,lItem,lNit,cArqTmp,aSelFil)

	Local oReport
	Local oSection1
	Local oSection1_1
	Local oSection2
	Local oSection2_1
	Local oSection3
	Local cDesc1		:= STR0006 //"Este programa ira  imprimir el libro Mayor,"
	Local cDesc2		:= STR0007 //" de acuerdo con los parámetros solicitados por"
	Local cDesc3		:= STR0008 //" el usuario."
	Local cTitulo		:= STR0009 //"Emision del Libro Mayor"
	Local cNormal		:= ""
	Local cPerg			:= "CTR400"
	Local aTamConta		:= TAMSX3("CT1_CONTA")
	Local aTamCusto		:= TAMSX3("CT3_CUSTO")
	Local nTamConta		:= Len(CriaVar("CT1_CONTA"))
	Local nTamHist		:= If(cPaisLoc$"CHI|ARG",29,Len(CriaVar("CT2_HIST")))
	Local nTamItem		:= Len(CriaVar("CTD_ITEM"))
	Local nTamNit		:= Len(CriaVar("CV0_CODIGO"))
	Local nTamLote		:= Len(CriaVar("CT2_LOTE")+CriaVar("CT2_SBLOTE")+CriaVar("CT2_DOC")+CriaVar("CT2_LINHA"))
	Local nTamSegOfi	:= IIF( cPaisLoc == "COL" , nTamLote + 4 , Len(CriaVar("CT2_SEGOFI")) )

	Local lAnalitico	:= Iif(mv_par08==1,.T.,.F.)	// Dia analitico o resumido
	Local nTamData		:= IIF( !lAnalitico .AND. cPaisLoc == "COL" .AND. mv_par39 == 2 , 40 , 10 )
	Local lPrintZero	:= IIf(mv_par30==1,.T.,.F.)	// Imprime valor 0.00    ?
	Local lSalto		:= Iif(mv_par21==1,.T.,.F.)	// Salto de pagina

	Local cSayCusto		:= CtbSayApro("CTT")
	Local cSayItem		:= CtbSayApro("CTD")
	Local cSayNit		:= "N.I.T."
	Local nDigitAte		:= 0
	Local aSetOfBook	:= CTBSetOf(mv_par07)	// Set Of Books
	Local cPicture		:= aSetOfBook[4]
	Local cDescMoeda	:= aCtbMoeda[2]
	Local nDecimais		:= DecimalCTB(aSetOfBook,mv_par05)	// Moneda
	Local nTamTransp	:= 0
	Local nTamFilial	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "CT2_FILIAL" )[1] )

	If MV_PAR35 == 1 // Coloca las entidades de tamano maximo 20 para impresion correcta de mascaras
		aTamCusto[1]	:= IF(cPaisLoc == "COL",15,20)
		nTamItem		:= IF(cPaisLoc == "COL",15,20)
		nTamNit			:= IF(cPaisLoc == "COL",15,20)
	EndIf

	If mv_par11 == 3	// Si el punto de referencia del codigo es de impresion
		nTamConta := Len(CT1->CT1_CODIMP)	// Usa el tamano de campo de codigo de impresion
	Else
		If lAnalitico
			If (lCusto .Or. lItem .Or. lNit)
				nTamConta := 30	// Tamano disponible en el informe para impresion
			Else
				nTamConta := 40 	// Tamano disponible en el informe para impresion
			Endif
		EndIf
	Endif

	If cPaisLoc = "PER"
		cSayNit := "R.U.C."
	Endif

	oReport := TReport():New(cNomeProg,cTitulo,cPerg, {|oReport| CTBR821Rep(oReport,aCtbMoeda,aSetOfBook,cPicture,cDescMoeda,nDecimais,nTamConta,lAnalitico,lCusto,lItem,lNit,cArqTmp,aSelFil)},cDesc1+cDesc2+cDesc3)

	oReport:SetTotalInLine(.F.)
	oReport:EndPage(.T.)

	If lAnalitico
		oReport:SetLandScape(.T.)
	Else
		oReport:SetPortrait(.T.)
	EndIf
	oReport:lFooterVisible 	:= .F.	// No imprime el pie de pagina de Protheus
	// oSection1
	oSection1 := TRSection():New(oReport,STR0010,{"cArqTmp"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)	//"Cuenta"

	If lSalto
		oSection1:SetPageBreak(.T.)
	EndIf
	If mv_par39 == 2 .AND. cPaisLoc == "COL"
		oSection1:SetHeaderSection(.F.)	//Exibe Cabecalho da Secao
		oSection1:SetHeaderPage(.F.)	//Exibe Cabecalho da Secao
		oSection1:SetLineStyle(.T.)   //Pone titulo del campo y aun lado el y valor
		OSection1:SetCharSeparator(" ")
		oSection1:SetHeaderBreak(.T.)
	EndIf

	If mv_par39 == 2
		If cPaisLoc == "COL"
			TRCell():New(oSection1,"CONTA"    ,"cArqTmp",STR0011         ,/*Picture*/,aTamConta[1]  ,/*lPixel*/,/*{|| }*/)	//"CUENTA"
			TRCell():New(oSection1,"SALDOANT" ,"cArqTmp",""              ,/*Picture*/,TAM_VALOR + 20,/*lPixel*/,{|| },"RIGHT",,"RIGHT") //Saldo anterior
			oSection1:Cell("SALDOANT"):SetCellBreak(.T.)
			TRCell():New(oSection1,"NIT"      ,"cArqTmp",Upper(cSayNit) ,/*Picture*/,nTamNit       ,/*lPixel*/,,/*"LEFT"*/,,/*"LEFT"*/)// Classe de Valor

			oSection1:SetReadOnly()
		Else
			TRCell():New(oSection1,"NIT" ,"cArqTmp",Upper(cSayNit)   ,/*Picture*/,nTamNit     ,/*lPixel*/,,/*"LEFT"*/,,/*"LEFT"*/)// Classe de Valor
			oSection1:SetReadOnly()
		EndIf
	Else
		TRCell():New(oSection1,"CONTA"	,"cArqTmp",STR0011,/*Picture*/,aTamConta[1],/*lPixel*/,/*{|| }*/)	//"CUENTA"
		TRCell():New(oSection1,"DESCCC"	,"cArqTmp",STR0012,/*Picture*/,nTamConta+20,/*lPixel*/,/*{|| }*/)	//"DESCRIPCION"
		oSection1:SetReadOnly()
	EndIf

	// oSection2
	oSection2 := TRSection():New(oReport,STR0013,{"cArqTmp","CT2"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)	//"Costo"
	oSection2:SetHeaderPage(.T.)
	oSection2:SetReadOnly()

	TRCell():New(oSection2, "DATAL"			, "cArqTmp"	, STR0014			, /*Picture*/, nTamData							               , /*lPixel*/, /*{|| }*/									                                                                                         , "LEFT"  , , "LEFT"  ,,,.F.) // "FECHA"

	IF cPaisLoc == "COL"
		TRCell():New(oSection2,"CORRELATIVO"	,""       ,"LOTE/SUB/DOC/LINHA",/*Picture*/,If(nTamSegOfi < 20, 20,nTamSegOfi),/*lPixel*/,{|| cArqTmp->LOTE+"/"+ cArqTmp->SUBLOTE+"/"+ cArqTmp->DOC+"/"+ cArqTmp->LINHA },/*"LEFT"*/,,/*"LEFT"*/,,,.F.)// "LOTE/SUB/DOC/LINHA"
	Else
		TRCell():New(oSection2, "CORRELATIVO"	, ""		, STR0015			, /*Picture*/, If(nTamSegOfi < 20, 20,nTamSegOfi)              , /*lPixel*/, {|| cArqTmp->SEGOFI }						                                                                                         , "LEFT"  , , "LEFT"  ,,,.F.) // "LOTE/SUB/DOC/LINEA"
	EndIf

	TRCell():New(oSection2, "HISTORICO"		, ""		, STR0016			, /*Picture*/, nTamHist							               , /*lPixel*/, {|| cArqTmp->HISTORICO}						                                                                                     , "LEFT"  , , "LEFT"  ,,,.F.) // "HISTORICO"
	TRCell():New(oSection2, "XPARTIDA"		, "cArqTmp"	, STR0017			, /*Picture*/, 20								               , /*lPixel*/, /*{|| }*/									                                                                                         , "LEFT"  , , "LEFT"  ,,,.F.) // "XPARTIDA"
	TRCell():New(oSection2, "CCUSTO"		, "cArqTmp"	, Upper(cSayCusto)	, /*Picture*/, aTamCusto[1]						               , /*lPixel*/, {|| IIF(lCusto == .T.,cArqTmp->CCUSTO,Nil) }                                                                                       , "LEFT"  , , "LEFT"  ,,,.F.) // Centro de Custo
	TRCell():New(oSection2, "ITEM"			, "cArqTmp"	, Upper(cSayItem)	, /*Picture*/, nTamItem							               , /*lPixel*/, {|| IIF(lItem == .T.,cArqTmp->ITEM,Nil) }	                                                                                         , "LEFT"  , , "LEFT"  ,,,.F.) // Item Contabil
	TRCell():New(oSection2, "NIT"			, "cArqTmp"	, Upper(cSayNit)	, /*Picture*/, nTamNit                                         , /*lPixel*/, {|| IIF(lNit == .T.,cArqTmp->NIT,Nil) }		                                                                                     , "LEFT"  , , "LEFT"  ,,,.F.) // Classe de Valor
	TRCell():New(oSection2, "CLANCDEB"		, "cArqTmp"	, STR0018			, /*Picture*/, IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR) , /*lPixel*/, {|| ValorCTB(cArqTmp->LANCDEB,,, IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR),nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.) }	 , /*"RIGHT"*/ , , "CENTER" ,,,.F.) // "DEBITO"
	TRCell():New(oSection2, "CLANCCRD"		, "cArqTmp"	, STR0019			, /*Picture*/, IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR) , /*lPixel*/, {|| ValorCTB(cArqTmp->LANCCRD,,, IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR),nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.) }	 , /*"RIGHT"*/ , , "CENTER" ,,,.F.) // "CREDITO"
	TRCell():New(oSection2, "CTPSLDATU"		, "cArqTmp"	, STR0020			, /*Picture*/, IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR) , /*lPixel*/, /*{|| }*/									                                                                                         , /*"RIGHT"*/ , , "CENTER" ,,,.F.) // "SALDO ATUAL"

	If cPaisLoc $ "CHI|ARG|PER"
		TRCell():New(oSection2,"SEGOFI"	,"cArqTmp","SEGOFI",/*Picture*/,TamSx3("CT2_SEGOFI")[1],/*lPixel*/,{|| cArqTmp->SEGOFI })
	EndIf

	//*************************************************************
	// Tratamento do campo SEGOFI para Chile e Argentina          *
	// Caso o relatorio seja resumido imprime na coluna historico *
	// Caso seja analitico imprime em uma nova coluna.            *
	//*************************************************************

	If cPaisLoc $ "CHI|ARG|PER" .and. lAnalitico //Se for relatorio analitico

		oSection2:Cell("HISTORICO"):SetSize(29)
		oSection2:Cell("HISTORICO"):SetBlock( { || Subs(cArqTmp->HISTORICO,1,29)})

	ElseIf cPaisLoc $ "CHI|ARG|PER" .and. !lAnalitico //Se for relatorio Resumido

		oSection2:Cell("SEGOFI"):Hide()
		oSection2:Cell("SEGOFI"):HideHeader()

		oSection2:Cell("CORRELATIVO"):SetTitle(" " + " - " + "SEGOFI")
		oSection2:Cell("CORRELATIVO"):SetSize(oSection2:Cell("CORRELATIVO"):GetSize() + Len(CriaVar("CT2_SEGOFI")) )
		oSection2:Cell("CORRELATIVO"):SetBlock( { || cArqTmp->SEGOFI+" - "+cArqTmp->SEGOFI } )
		oSection2:Cell("HISTORICO"):SetBlock( { || Subs(cArqTmp->HISTORICO,1,40)})
	EndIf

//****************************************
// Oculta campos para relatorio resumido *
//****************************************
	If !lAnalitico // Resumido
		oSection2:Cell("CORRELATIVO"):Disable()
		oSection2:Cell("HISTORICO"):Disable()
		oSection2:Cell("XPARTIDA"):Disable()
	EndIf

	// Inibir a coluna FILIAL do relatorio quando utiliza multi-filiais
	If !lAnalitico
		nTamTransp := oSection2:Cell("DATAL"):GetSize() + oSection2:Cell("CORRELATIVO"):GetSize() + oSection2:Cell("HISTORICO"):GetSize();
			+ oSection2:Cell("CLANCDEB"):GetSize() + oSection2:Cell("CLANCCRD"):GetSize()+3
	Else
		nTamTransp := oSection2:Cell("DATAL"):GetSize() + oSection2:Cell("CORRELATIVO"):GetSize() + oSection2:Cell("HISTORICO"):GetSize();
			+ oSection2:Cell("XPARTIDA"):GetSize() + oSection2:Cell("CCUSTO"):GetSize();
			+ oSection2:Cell("ITEM"):GetSize() + oSection2:Cell("NIT"):GetSize() + oSection2:Cell("CLANCDEB"):GetSize();
			+ oSection2:Cell("CLANCCRD"):GetSize() + 4
	Endif

	oSection2:Cell("DATAL"):lHeaderSize			:= .F.
	oSection2:Cell("CORRELATIVO"):lHeaderSize	:= .F.
	oSection2:Cell("CLANCDEB"):lHeaderSize		:= .F.
	oSection2:Cell("CLANCCRD"):lHeaderSize		:= .F.
	oSection2:Cell("CTPSLDATU"):lHeaderSize		:= .F.

	//********************************
	// Imprime linha saldo anterior  *
	//********************************

	//oSection1_1 - Totalizadores Conta
	oSection1_1 := TRSection():New(oReport,STR0021,/*{"cArqTmp","CT2"}*/,/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/) //"Total  "
	oSection1_1:SetHeaderSection(.F.)
	oSection1_1:SetReadOnly()

	// Tamanho da coluna descrição da seção Section1_1
	nTamDesc := nTamData + nTamSegOfi + nTamHist
	TRCell():New(oSection1_1,"DESCRICAO","cArqTmp","",/*Picture*/,nTamDesc      ,/*lPixel*/,{|| })
	TRCell():New(oSection1_1,"SALDOANT"	,"cArqTmp","",/*Picture*/,TAM_VALOR + 20,/*lPixel*/,{|| },"RIGHT",,"RIGHT")

	//oSection3 - Totalizadores Transporte
	oSection3 := TRSection():New(oReport,STR0021,/*Alias*/,/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/,,,,,,.F.,,,)	//" Total Transporte"

	TRCell():New(oSection3,"CTRANSP"	,/*Alias*/,/*titulo*/,/*Picture*/,nTamTransp,/*lPixel*/,/*{||}*/ ,,,/*"RIGHT"*/,,,.F.)
	TRCell():New(oSection3,"CSLDATU"	,/*Alias*/,/*titulo*/,/*Picture*/,TAM_VALOR+2,/*lPixel*/,/*{||}*/,,,/*"RIGHT"*/,,,.F.)
	oSection3:SetHeaderSection(.F.)
	oSection3:SetReadOnly()

	oSection3:Cell("CTRANSP"):lHeaderSize := .F.
	oSection3:Cell("CSLDATU"):lHeaderSize := .F.

	If mv_par39 == 2 .AND. cPaisLoc == "COL"
		oSection2_1 := TRSection():New(oReport,STR0031,{"cArqTmp","CT2"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)	//"Total cuenta"
		oSection2_1:SetHeaderPage(.F.)
		oSection2_1:SetReadOnly()

		TRCell():New(oSection2_1, "PRINCIPAL"	, "", "", /*Picture*/, 133            , /*lPixel*/,	/*{|| }*/, "LEFT"  ,, "LEFT"  ,,, .F. )	// "Principal"
		TRCell():New(oSection2_1, "TOT_CDEB"	, "", "", /*Picture*/, TAM_VALOR + 10 , /*lPixel*/,	/*{|| }*/, "RIGHT" ,, "RIGHT" ,,, .F. )	// "Total DEBITO"
		TRCell():New(oSection2_1, "TOT_CCRD"	, "", "", /*Picture*/, TAM_VALOR + 10 , /*lPixel*/,	/*{|| }*/, "RIGHT" ,, "RIGHT" ,,, .F. )	// "Total CREDITO"
		TRCell():New(oSection2_1, "TOT_SLDATU"	, "", "", /*Picture*/, TAM_VALOR + 10 , /*lPixel*/,	/*{|| }*/, "RIGHT" ,, "RIGHT" ,,, .F. )	// "Total SALDO ATUAL"
	EndIf

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR821Rep º Autor ³ Marco A. Gonzalez  º Data ³  14/07/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Imprime el informe definido por el usuario de acuerdo con  º±±
±±º          ³ las secciones/celdas creadas en la funcion ReportDef()     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ CTBR821Rep(ExpO1,ExpA1,ExpA2,ExpC1,ExpC2,ExpN1,ExpN2,ExpL1,º±±
±±º          ³            ExpL2,ExpL3,ExpC3,ExpA3)                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpO1 = Objeto Reporte                                     º±±
±±º          ³ ExpA1 = Matriz Moneda                                      º±±
±±º          ³ ExpA2 = Matriz Set Of Book                                 º±±
±±º          ³ ExpC1 = Picture                                            º±±
±±º          ³ ExpC2 = Descripcion Moneda                                 º±±
±±º          ³ ExpN1 = Decimales                                          º±±
±±º          ³ ExpN2 = Tamano Cuenta                                      º±±
±±º          ³ ExpL1 = Si Analitico                                       º±±
±±º          ³ ExpL2 = Si Costo                                           º±±
±±º          ³ ExpL3 = Si Item                                            º±±
±±º          ³ ExpL4 = Si NIT                                             º±±
±±º          ³ ExpC3 = Archivo Temporal                                   º±±
±±º          ³ ExpA3 = Matriz Filial                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  CTBR821                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBR821Rep(oReport,aCtbMoeda,aSetOfBook,cPicture,cDescMoeda,nDecimais,nTamConta,lAnalitico,lCusto,lItem,lNIt,cArqTmp,aSelFil)

	Local oSection1		:= oReport:Section(1)
	Local oSection2		:= oReport:Section(2)
	Local oSection1_1	:= oReport:Section(3)
	Local oSection3		:= oReport:Section(4)
	Local oSection2_2  	:= IF(mv_par39 == 2 .AND. cPaisLoc == "COL",oReport:Section(5),NIL)
	Local cFiltro		:= oSection2:GetAdvplExp()
	Local cSayCusto		:= CtbSayApro("CTT")
	Local cSayItem		:= CtbSayApro("CTD")
	Local cSayNit		:= "NIT"
	Local aSaldo		:= {}
	Local aSaldoAnt		:= {}
	Local cContaIni		:= mv_par01 // De cuenta
	Local cContaFIm		:= mv_par02 // A cuenta
	Local cMoeda		:= mv_par05 // Moneda
	Local cSaldo		:= mv_par06 // Saldos
	Local cCustoIni		:= mv_par13 // De Centro de Costo
	Local cCustoFim		:= mv_par14 // A Centro de Costo
	Local cItemIni		:= mv_par16 // De Item
	Local cItemFim		:= mv_par17 // A Item
	Local cNitIni		:= mv_par19 // Imprime Clase de Valor?
	Local cNitFim		:= mv_par20 // A Clase de Valor
	Local cContaAnt		:= ""
	Local cDescConta	:= ""
	Local cCodRes		:= ""
	Local cResCC		:= ""
	Local cResItem		:= ""
	Local cResNit		:= ""
	Local cDescSint		:= ""
	Local cContaSint	:= ""
	Local cNormal		:= ""
	Local xConta		:= ""
	Local cSepara1		:= ""
	Local cSepara2		:= ""
	Local cSepara3		:= ""
	Local cSepara4		:= ""
	Local cMascara1		:= ""
	Local cMascara2		:= ""
	Local cMascara3		:= ""
	Local cMascara4		:= ""
	Local dDataAnt		:= CTOD("  /  /  ")
	Local dDataIni		:= mv_par03 // De fecha
	Local dDataFim		:= mv_par04 // A fecha
	Local nTotDeb		:= 0
	Local nTotCrd		:= 0
	Local nTotGerDeb	:= 0
	Local nTotGerCrd	:= 0
	Local nVlrDeb		:= 0
	Local nVlrCrd		:= 0
	Local nMovDeb		:= 0
	Local nMovCrd		:= 0
	Local nCont			:= 0
	Local nTotTransp	:= 0
	Local lNoMov		:= Iif(mv_par09==1,.T.,.F.) // Imprime cuenta sin movimento?
	Local lSldAnt		:= Iif(mv_par09==3,.T.,.F.) // Imprime cuenta sin movimento?
	Local lJunta		:= Iif(mv_par10==1,.T.,.F.) // Cuentas con mismo C. Costo?
	Local lPrintZero	:= Iif(mv_par30==1,.T.,.F.) // Imprime valor 0.00    ?
	Local lImpLivro		:= .t.
	Local lImpTermos	:= .f.
	Local lEmissUnica	:= If(GetNewPar("MV_CTBQBPG","M") == "M",.T.,.F.)	// U=Quebra única (.F.) ; M=Multiplas quebras (.T.)
	Local lSldAntCta	:= Iif(mv_par33 == 1, .T.,.F.)	// Saldo Ant. nivel?Cta/C.C/Item/Cl.Vlr
	Local lSldAntCC		:= Iif(mv_par33 == 2, .T.,.F.)	// Saldo Ant. nivel?Cta/C.C/Item/Cl.Vlr
	Local lSldAntIt		:= Iif(mv_par33 == 3, .T.,.F.)	// Saldo Ant. nivel?Cta/C.C/Item/Cl.Vlr
	Local lSldAntCv		:= Iif(mv_par33 == 4, .T.,.F.)	// Saldo Ant. nivel?Cta/C.C/Item/Cl.Vlr
	Local cMoedaDesc	:= Iif( Empty( mv_par34 ) , cMoeda , mv_par34 ) // RFC - 18/01/07 | BOPS 103653
	Local nMaxLin		:= mv_par32 // Num. lineas p/ Razon?
	Local nLinReport	:= 8
	Local lResetPag		:= .T.
	Local m_pag			:= 1	// Control de numeracion de paginas
	Local l1StQb		:= .T.
	Local nPagIni		:= mv_par22
	Local nPagFim		:= mv_par23
	Local nReinicia		:= mv_par24
	Local nBloco		:= 0
	Local nBlCount		:= 1
	Local cEspFil		:= ""
	Local cFilSTR		:= ""
	Local cMasc			:= ""
	Local aMasc			:= {}
	Local nMascFor		:= 0
	Local nPosMV		:= 0
	Local nAte			:= Len(alltrim(mv_par36))
	Local nX
	Local cNome			:= ""
	Local cTituloRep	:= ""
	Local nTotCredto	:= 0
	Local nTotDebito	:= 0
	local nTotSAldo		:= 0
	Local cConta		:= ""
	Local cNIT          := ""//EJM
	Local cCuenta		:= ""

	IF mv_par36 == 1 .And. Len( aSelFil ) <= 0
		aSelFil := AdmGetFil()
	EndIf

	If oReport:GetOrientation() == 1 .or. !lAnalitico // Resumido

		nTransp := oSection2:Cell("DATAL"):GetSize() + oSection2:Cell("CORRELATIVO"):GetSize() + oSection2:Cell("HISTORICO"):GetSize();
			+ oSection2:Cell("XPARTIDA"):GetSize()+ oSection2:Cell("CLANCDEB"):GetSize();
			+ oSection2:Cell("CLANCCRD"):GetSize()+6

		If oReport:nDevice == 1
			nTransp -= 20
		Endif

		oSection3:Cell("CTRANSP"):SetSize(nTransp)
		oSection2:Cell("CCUSTO"):Disable()
		oSection2:Cell("ITEM"):Disable()
		oSection2:Cell("NIT"):Disable()

		MsgAlert(STR0023)	// "Atención, las columnas de entidades Valor CI, C. Costo e Ítem Contable no serán impresas en modo Vertical u opción Resumido"

	Endif

	// Mascara de Cuonta
	cMascara1 := IIf (Empty(aSetOfBook[2]),GetMv("MV_MASCARA"),RetMasCtb(aSetOfBook[2],@cSepara1) )

	If lCusto .Or. lItem .Or. lNit
		// Mascara de Centro de Costo
		cMascara2 := IIf ( Empty(aSetOfBook[6]),GetMv("MV_MASCCUS"),RetMasCtb(aSetOfBook[6],@cSepara2) )
		// Mascara de Item Contable
		dbSelectArea("CTD")
		cMascara3 := IIf ( Empty(aSetOfBook[7]),ALLTRIM(STR(Len(CTD->CTD_ITEM))) , RetMasCtb(aSetOfBook[7],@cSepara3) )
		// Mascara de Clase de Valor
		dbSelectArea("CV0")
		cMascara4 := ALLTRIM(STR(Len(CV0->CV0_CODIGO)))
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impresion de Termo / Livro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
		Case mv_par29==1 ; lImpLivro:=.t. ; lImpTermos:=.f.
		Case mv_par29==2 ; lImpLivro:=.t. ; lImpTermos:=.t.
		Case mv_par29==3 ; lImpLivro:=.f. ; lImpTermos:=.t.
	EndCase

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Titulo del Reporte ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oReport:Title() == oReport:cRealTitle //If Type("NewHead")== "U"
		IF lAnalitico
			cTitulo	:= Iif(cPaisLoc=="PER", STR0024, STR0024)	//"RAZÓN ANALÍTICO EN "
			cTituloRep	:= cTitulo
			cTituloRep	:= cTitulo+	cDescMoeda + STR0026 + DTOC(dDataIni) +;	// " DE "  // EJM PARA MOSTRAR FECHA INICIO FIN
			STR0027 + DTOC(dDataFim) + CtbTitSaldo(mv_par06)	// " HASTA "       //// EJM PARA MOSTRAR FECHA INICIO FIN
		Else
			cTitulo	:=	Iif(cPaisLoc=="PER", STR0025, STR0025)	//"RAZÓN SINTÉTICO EN "
			cTituloRep	:= cTitulo+	cDescMoeda + STR0026 + DTOC(dDataIni) +;	// " DE "
			STR0027 + DTOC(dDataFim) + CtbTitSaldo(mv_par06)	// " HASTA "
		EndIf
	Else
		cTituloRep	:= oReport:Title()
		cTitulo	:= cTituloRep

	EndIf

	If FindFunction("CABRELPER") .and.  cPaisLoc=="PER"
		oReport:SetTitle(cTitulo)
		oReport:SetCustomText({|| CABRELPER( , , , , , dDataFim, oReport:Title(), , , , , oReport, .T., @lResetPag, @nPagIni, @nPagFim, @nReinicia, @m_pag, @nBloco, @nBlCount, @l1StQb, ,cTitulo)})
	Else
		oReport:SetTitle(cTituloRep)
		oReport:SetCustomText( {|| CtCGCCabTR( , , , , , dDataFim, oReport:Title(), , , , , oReport, .T., @lResetPag, @nPagIni, @nPagFim, @nReinicia, @m_pag, @nBloco, @nBlCount, @l1StQb)})
	Endif

	oSection1:OnPrintLine( {|| CTBR821Max(@nMaxLin,@nLinReport)} )
	oSection1_1:OnPrintLine( {|| CTBR821Max(@nMaxLin,@nLinReport)} )
	oSection2:OnPrintLine( {|| CTBR821Max(@nMaxLin,@nLinReport)} )

	oReport:OnPageBreak( {|| CTBR821Max(@nMaxLin,@nLinReport)} )

	If lImpLivro
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta archivo temporal para impresion ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgMeter({|	oMeter, oText, oDlg, lEnd | CTBR821NIT(	oMeter,oText,oDlg,lEnd,@cArqTmp,cContaIni,cContaFim,cCustoIni,cCustoFim,;
			cItemIni,cItemFim,cNitIni,cNitFim,cMoeda,dDataIni,dDataFim,;
			aSetOfBook,lNoMov,cSaldo,lJunta,IIF(mv_par39==1 .OR. cpaisLoc != "COL","1","4"),lAnalitico,,,cFiltro,lSldAnt,aSelFil) },;
			STR0028,; //STR	// "Creando Archivo Temporal..."
			STR0029)	//STR	// "Emisión del Motivo"

		dbSelectArea("cArqTmp")
		dbGoTop()

		oReport:SetMeter( RecCount() )
		oReport:NoUserFilter()

	Endif

	If mv_par39 == 2
		oBrkConta 	:= TRBreak():New( oSection2, { || cArqTmp->NIT }, OemToAnsi(STR0030), ) //"Total NIT"

		oTotDeb 	:= TRFunction():New( oSection2:Cell("CLANCDEB")	, ,"ONPRINT", oBrkConta,/*Titulo*/,cPicture,;
			{ || ValorCTB(nTotDeb  ,,,IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR),nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection2)
		oTotCred	:= TRFunction():New( oSection2:Cell("CLANCCRD")	, ,"ONPRINT", oBrkConta,/*Titulo*/,cPicture,;
			{ || ValorCTB(nTotCrd  ,,,IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR),nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection2)
		oTotTpSld 	:= TRFunction():New( oSection2:Cell("CTPSLDATU")	, ,"ONPRINT", oBrkConta,/*Titulo*/,cPicture,;
			{ || ValorCTB(nSaldoAtu,,,IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR-2),nDecimais,.T.,cPicture,cNormal,,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection2)
	Else
		oBrkConta 	:= TRBreak():New( oSection2, { || cArqTmp->CONTA }, OemToAnsi(STR0031), ) //"Total Cuenta"

		oTotDeb 	:= TRFunction():New( oSection2:Cell("CLANCDEB")	, ,"ONPRINT", oBrkConta,/*Titulo*/,cPicture,;
			{ || ValorCTB(nTotDeb  ,,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection2)
		oTotCred	:= TRFunction():New( oSection2:Cell("CLANCCRD")	, ,"ONPRINT", oBrkConta,/*Titulo*/,cPicture,;
			{ || ValorCTB(nTotCrd  ,,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection2)
		oTotTpSld 	:= TRFunction():New( oSection2:Cell("CTPSLDATU")	, ,"ONPRINT", oBrkConta,/*Titulo*/,cPicture,;
			{ || ValorCTB(nSaldoAtu,,,TAM_VALOR-2,nDecimais,.T.,cPicture,cNormal,,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection2)
	EndIf

	If lImpLivro .And. mv_par28 == 1	//Imprime total Geral

		oBrkEnd 	:= TRBreak():New( oReport, { || /*cArqTmp->(Eof())*/	}, OemToAnsi(STR0032), )	//"T O T A L  G E R A L  ==> "
		oTotGerDeb 	:= TRFunction():New( oSection2:Cell("CLANCDEB")	, ,"ONPRINT", oBrkEnd,/*Titulo*/,cPicture,;
			{ || ValorCTB(nTotGerDeb  ,,,IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR),nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection2)
		oTotGerCred	:= TRFunction():New( oSection2:Cell("CLANCCRD")	, ,"ONPRINT", oBrkEnd,/*Titulo*/,cPicture,;
			{ || ValorCTB(nTotGerCrd  ,,,IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR),nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.) },.F.,.F.,.F.,oSection2)

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Impresion de saldo anterior de Centro de Costo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection1_1:Cell("DESCRICAO"):SetBlock( {|| xConta } )
	oSection1_1:Cell("SALDOANT"):SetBlock( {|| STR0033 + ValorCTB(aSaldoAnt[6],,,TAM_VALOR,nDecimais,.T.,cPicture,cNormal,,,,,,lPrintZero,.F.) } )	//"SALDO ANTERIOR: "

	oSection1_1:Cell("DESCRICAO"):HideHeader()
	oSection1_1:Cell("SALDOANT"):HideHeader()

	//Si ha parametrizado con Plan Gerencial, muestra un mensaje de error y sale de la rutina
	If lImpLivro
		If cArqTmp->(EoF())
			// Atencao ### "Nao existem dados para os parâmetros especificados."
			Aviso(STR0034,STR0035,{STR0036}) //STR
			oReport:CancelPrint()
			Return
		Else
			While lImpLivro .And. cArqTmp->(!Eof()) .And. !oReport:Cancel()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³INICIO de 1a SECCION ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If oReport:Cancel()
					Exit
				EndIf

				If lSldAntCC
					aSaldo    := SaldTotCT3(cCustoIni,cCustoFim,cArqTmp->CONTA,cArqTmp->CONTA,cArqTmp->DATAL,cMoeda,cSaldo,aSelFil)
					aSaldoAnt := SaldTotCT3(cCustoIni,cCustoFim,cArqTmp->CONTA,cArqTmp->CONTA,dDataIni,cMoeda,cSaldo,aSelFil)
				ElseIf lSldAntIt
					aSaldo    := SaldTotCT4(cItemIni,cItemFim,cCustoIni,cCustoFim,cArqTmp->CONTA,cArqTmp->CONTA,cArqTmp->DATAL,cMoeda,cSaldo,aSelFil)
					aSaldoAnt := SaldTotCT4(cItemIni,cItemFim,cCustoIni,cCustoFim,cArqTmp->CONTA,cArqTmp->CONTA,dDataIni,cMoeda,cSaldo,aSelFil)
				Else
					IF mv_par39 == 1    //EJM Saldo incial por cuenta
						aSaldo    := SaldoCT7Fil(cArqTmp->CONTA,cArqTmp->DATAL,cMoeda,cSaldo,,,,aSelFil)
						aSaldoAnt := SaldoCT7Fil(cArqTmp->CONTA,dDataIni,cMoeda,cSaldo,"CTBR821",,,aSelFil)
					Else             //EJM saldo inicial por tercero,filtrando cc e item contable en CVX
					    aSaldo    := SldTotCVX(cArqTmp->NIT,cArqTmp->NIT,cArqTmp->CONTA,cArqTmp->CONTA,cCustoIni,cCustoFim,cItemIni,cItemFim,cArqTmp->DATAL,cMoeda,cSaldo,aSelFil)//EJM funcion para obtener saldo anterior por tercero
						aSaldoAnt := SldTotCVX(cArqTmp->NIT,cArqTmp->NIT,cArqTmp->CONTA,cArqTmp->CONTA,cCustoIni,cCustoFim,cItemIni,cItemFim,dDataIni,cMoeda,cSaldo,aSelFil)		//EJM funcion para obtener saldo anterior por tercero
					EndIf
				EndIf

				If CTBR821Fil(lNoMov,aSaldo,dDataIni,dDataFim)
					dbSkip()
					Loop
				EndIf

				If mv_par39 == 2
					if cPaisLoc == "COL"
						If cNIT==cArqTmp->NIT//cConta == cArqTmp->CONTA    EJM SALDO ANTERIOR A CADA CAMBIO DE NIT+ CUENTA
							//oSection1:Cell("CONTA"):Disable()
							//oSection1:Cell("SALDOANT"):Disable()
							oSection1:Cell("CONTA"):Enable()
							oSection1:Cell("SALDOANT"):Enable()
						else
							oSection1:Cell("CONTA"):Enable()
							oSection1:Cell("SALDOANT"):Enable()
							oSection1:Cell("SALDOANT"):SetBlock( {|| STR0033 + ValorCTB(aSaldoAnt[6],,,TAM_VALOR,nDecimais,.T.,cPicture,cNormal,,,,,,lPrintZero,.F.) } )	//"SALDO ANTERIOR: "
						EndIf
						oSection1:Cell("NIT"):SetBlock( { || EntidadeCTB(cArqTmp->NIT,0,0,TAM_CONTA,.F.,cMascara4,cSepara4,,,,,.F.) } )
					Else
						oSection1:Cell("NIT"):SetBlock( { || EntidadeCTB(cArqTmp->NIT,0,0,TAM_CONTA,.F.,cMascara4,cSepara4,,,,,.F.) } )
					Endif
				Else
					// Cuenta sintetica
					cContaSint := CTBR821Snt(cArqTmp->CONTA,@cDescSint,cMoeda,@cDescConta,@cCodRes,cMoedaDesc)
					cNormal := CT1->CT1_NORMAL

					oSection1:Cell("DESCCC"):SetBlock( { || " - " + cDescSint } )
					oSection1:Cell("DESCCC"):SetSize(LEN(cDescSint)+3)
					If mv_par11 == 3
						oSection1:Cell("CONTA" ):SetBlock( { || EntidadeCTB(CT1->CT1_CODIMP,0,0,nTamConta,.F.,cMascara1,cSepara1,,,,,.F.) } )
					Else
						oSection1:Cell("CONTA" ):SetBlock( { || EntidadeCTB(cContaSint,0,0,Len(cContaSint),.F.,cMascara1,cSepara1,,,,,.F.) } )
					Endif

				EndIf

				oSection3:Cell("CTRANSP"):SetBlock( { || Iif(nLinReport == 11,  STR0037, STR0037)}) //"Transporte"
				oSection3:Cell("CSLDATU"):SetBlock( { || ValorCTB(nSldTransp,,,TAM_VALOR-2,nDecimais,.T.,cPicture,cNormal,,,,,,lPrintZero,.F.) })

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inicio de Impresion de 1a SECCION³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oSection1:Init()
				nLin := 3

				oSection1:PrintLine()
				oSection1:Finish()

				If mv_par39 == 1
					xConta := STR0038 //"CUENTA - "

					If mv_par11 == 1	// Imprime Cod Normal
						xConta += EntidadeCTB(cArqTmp->CONTA,0,0,nTamConta,.F.,cMascara1,cSepara1,,,,,.F.)
					Else
						dbSelectArea("CT1")
						CT1->(dbSetOrder(1))
						MsSeek(xFilial("CT1")+cArqTMP->CONTA,.F.)
						If mv_par11 == 3	// Imprime Codigo de Impressao
							xConta += EntidadeCTB(CT1->CT1_CODIMP,0,0,nTamConta,.F.,cMascara1,cSepara1,,,,,.F.)
						Else										// Caso contrário usa codigo reduzido
							xConta += EntidadeCTB(CT1->CT1_RES,0,0,nTamConta,.F.,cMascara1,cSepara1,,,,,.F.)
						EndIf

						cDescConta := &("CT1->CT1_DESC" + cMoedaDesc )
					Endif

					If !lAnalitico
						xConta +=  " - " + Left(cDescConta,30)
					Else
						xConta +=  " - " + Left(cDescConta,40)
					Endif
				EndIf

				if cPaisLoc == "COL"
					If mv_par39 == 1
						oSection1_1:Init()
						nLin := 2
						oSection1_1:PrintLine()
						oSection1_1:Finish()
					EndIF
				Else
					oSection1_1:Init()
					nLin := 2
					oSection1_1:PrintLine()
					oSection1_1:Finish()
				EndIf

				nSaldoAtu := aSaldoAnt[6]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³FIN de 1a SECCION³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³INICIO de 2a SECCION³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("cArqTmp")

				cContaAnt:= IIF( mv_par39==1, cArqTmp->CONTA, cArqTmp->NIT )

				If mv_par39 == 1
					cCondic := "CONTA"
				Else
					cCondic := "NIT"
				EndIf

				dDataAnt	:= CTOD("  /  /  ")
				oSection2:Init()

				cCuenta := cArqTmp->CONTA
				Do While cArqTmp->(!Eof() .And. &cCondic == cContaAnt ) .And. !oReport:Cancel() .and.cArqTmp->CONTA==cCuenta
					cConta := cArqTmp->CONTA
                    cNIT   := cArqTmp->NIT//EJM
					If oReport:Cancel()
						Exit
					EndIf

					If dDataAnt <> cArqTmp->DATAL
						If ( cArqTmp->LANCDEB <> 0 .Or. cArqTmp->LANCCRD <> 0 )
							oSection2:Cell("DATAL"):SetBlock( { || dDataAnt } )
						Endif
						dDataAnt := cArqTmp->DATAL
					EndIf

					If lAnalitico //Si es informe analitico

						nSaldoAtu 	:= nSaldoAtu - cArqTmp->LANCDEB + cArqTmp->LANCCRD
						nTotDeb		+= cArqTmp->LANCDEB
						nTotCrd		+= cArqTmp->LANCCRD
						nTotGerDeb	+= cArqTmp->LANCDEB
						nTotGerCrd	+= cArqTmp->LANCCRD

			          	nTotCredto += cArqTmp->LANCCRD // EJM Acumulador analitico
			        	nTotDebito += cArqTmp->LANCDEB // EJM Acumulador analitico

						dbSelectArea("cArqTmp")

						If mv_par11 == 1 // Impr Cod (Normal/Reduzida/Cod.Impress)
							oSection2:Cell("XPARTIDA"):SetBlock( { || EntidadeCTB(cArqTmp->XPARTIDA,0,0,nTamConta,.F.,cMascara1,cSepara1,,,,,.F.) } )
						ElseIf mv_par11 == 3
							oSection2:Cell("XPARTIDA"):SetBlock( { || EntidadeCTB(CT1->CT1_CODIMP,0,0,nTamConta,.F.,cMascara1,cSepara1,,,,,.F.) } )
						Else
							dbSelectArea("CT1")
							CT1->(dbSetOrder(1))
							MsSeek(xFilial("CT1")+cArqTmp->XPARTIDA,.F.)
							oSection2:Cell("XPARTIDA"):SetBlock( { || EntidadeCTB(CT1->CT1_RES,0,0,TAM_CONTA,.F.,cMascara1,cSepara1,,,,,.F.) } )
						Endif

				   		If lCusto
							If mv_par25 == 1 //Imprime Cod. Centro de Costo Normal
								oSection2:Cell("CCUSTO"):SetBlock( { || EntidadeCTB(cArqTmp->CCUSTO,0,0,TAM_CONTA,.F.,cMascara2,cSepara2,,,,,.F.) } )
							Else
								dbSelectArea("CTT")
								CTT->(dbSetOrder(1))
								CTT->(dbSeek(xFilial("CTT")+cArqTmp->CCUSTO))
								cResCC := CTT->CTT_RES
								oSection2:Cell("CCUSTO"):SetBlock( { || EntidadeCTB(cResCC,0,0,TAM_CONTA,.F.,cMascara2,cSepara2,,,,,.F.) } )
								dbSelectArea("cArqTmp")
							Endif
						Endif
						If lItem	//Si imprime item
							If mv_par26 == 1 //Imprime Codigo Normal Item Contable
								oSection2:Cell("ITEM"):SetBlock( { || EntidadeCTB(cArqTmp->ITEM,0,0,TAM_CONTA,.F.,cMascara3,cSepara3,,,,,.F.) } )
							Else
								dbSelectArea("CTD")
								CTD->(dbSetOrder(1))
								CTD->(dbSeek(xFilial("CTD")+cArqTmp->ITEM))
								cResItem := CTD->CTD_RES
								oSection2:Cell("ITEM"):SetBlock( { || EntidadeCTB(cResItem,0,0,TAM_CONTA,.F.,cMascara3,cSepara3,,,,,.F.) } )
								dbSelectArea("cArqTmp")
							Endif
						Endif
						If lNIt //Si imprime clase de valor
							oSection2:Cell("NIT"):SetBlock( { || EntidadeCTB(cArqTmp->NIT,0,0,TAM_CONTA,.F.,cMascara4,cSepara4,,,,,.F.) } )
						Endif

						oSection2:Cell("CTPSLDATU"):SetBlock( { || ValorCTB(nSaldoAtu,,,IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR-2),nDecimais,.T.,cPicture,cNormal,,,,,,lPrintZero,.F.) } )
						nLin := 1
						oSection2:PrintLine()

						nSldTransp := nSaldoAtu // Valor a Transportar - 1

						oReport:IncMeter()

						// Busca complemento historio e imprime
						CTBR821Imp( oSection2 ) // oReport)

						cArqTmp->(dbSkip())

					Else // !lAnalitico -- Si fue resumido

						dbSelectArea("cArqTmp")

						While dDataAnt == cArqTmp->DATAL .And. cCuenta == cArqTmp->CONTA /*cContaAnt == cArqTmp->CONTA*/
							nVlrDeb	+= cArqTmp->LANCDEB
							nVlrCrd	+= cArqTmp->LANCCRD
							nTotGerDeb	+= cArqTmp->LANCDEB
							nTotGerCrd	+= cArqTmp->LANCCRD

							nTotCredto += cArqTmp->LANCCRD //   ejm  acumulador sintetico
			            	nTotDebito += cArqTmp->LANCDEB //   ejm  acumulador sintetico

							cArqTmp->(dbSkip())
						EndDo

						nSaldoAtu	:= nSaldoAtu - nVlrDeb + nVlrCrd
						oSection2:Cell("CLANCDEB"):SetBlock(  { || ValorCTB(nVlrDeb  ,,,IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR)  ,nDecimais,.F.,cPicture,"1"    ,,,,,,lPrintZero,.F.) })// Debito
						oSection2:Cell("CLANCCRD"):SetBlock(  { || ValorCTB(nVlrCrd  ,,,IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR)  ,nDecimais,.F.,cPicture,"2"    ,,,,,,lPrintZero,.F.) })// Credito
						oSection2:Cell("CTPSLDATU"):SetBlock( { || ValorCTB(nSaldoAtu,,,IF(cPaisLoc == "COL",TAM_VALOR + 10 ,TAM_VALOR-2),nDecimais,.T.,cPicture,cNormal,,,,,,lPrintZero,.F.) })// Senala saldo actual => Consulta Razon

						//	Imprime Section(1) - Resumida.
						nLin := 1
						oSection2:PrintLine()
						oReport:IncMeter()

						nSldTransp := nSaldoAtu // Valor a Transportar

						nTotDeb	+= nVlrDeb
						nTotCrd	+= nVlrCrd
						nVlrDeb	:= 0
						nVlrCrd	:= 0
					Endif // lAnalitico

		    //  nTotCredto += nTotCrd //   ejm   antes += nTotCrd sumaba acumulado varias veces en analitico
			//	nTotDebito += nTotDeb //   ejm   antes += nTotCrd sumaba acumulado varias veces en analitico

				nTotSAldo  += nSaldoAtu

				EndDo //cArqTmp->(!Eof()) .And. cArqTmp->CONTA == cContaAnt

				If nSldTransp != 0
					nLinReport+=3
				Endif
				oSection2:Finish()

				If mv_par39 == 2 .AND. cPaisLoc == "COL"
					If cConta <> cArqTmp->CONTA
						If !lAnalitico // Resumido
							oSection2_2:Cell("PRINCIPAL"):SetSize(32)
						Endif
						nTotCredto := ValorCTB( nTotCredto , , , TAM_VALOR + 10 , nDecimais , .F. , cPicture, "2"     ,,,,,, lPrintZero , .F. )
						nTotDebito := ValorCTB( nTotDebito , , , TAM_VALOR + 10 , nDecimais , .F. , cPicture, "1"     ,,,,,, lPrintZero , .F. )
						nTotSAldo  := ValorCTB( nTotSAldo  , , , TAM_VALOR + 10 , nDecimais , .F. , cPicture, cNormal ,,,,,, lPrintZero , .F. )

						oSection2_2:Init()
							oSection2_2:Cell("PRINCIPAL" ):SetValue( UPPER (STR0031) +" : " + cConta     )
							oSection2_2:Cell("TOT_CDEB"  ):SetValue( nTotDebito )
							oSection2_2:Cell("TOT_CCRD"  ):SetValue( nTotCredto )
							oSection2_2:Cell("TOT_SLDATU"):SetValue( nTotSAldo  )
							oSection2_2:PrintLine()
						oSection2_2:Finish()
						oReport:SkipLine(1)

						nTotCredto	:= 0
						nTotDebito	:= 0
						nTotSAldo	:= 0
					EndIf
				EndIf

				nSldTransp  := 0
				nSaldoAtu   := 0
				nTotDeb	    := 0
				nTotCrd	    := 0

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³FIN De 2a SECCION³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			EndDo //lImpLivro .And. !cArqTmp->(Eof())
		EndIf //!(cArqTmp->(RecCount()) == 0 .And. !Empty(aSetOfBook[5]))
	EndIf // lImpLivro

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Impressao dos Termos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lImpTermos	// Impresion de los terminos

		oSection2:SetHeaderPage(.F.) // Deshabilita la impresion

		cArqAbert:=GetNewPar("MV_LRAZABE","")
		cArqEncer:=GetNewPar("MV_LRAZENC","")

		If Empty(cArqAbert)
			ApMsgAlert(STR0039 +; //"Deben ser creados los parámetros MV_LRAZABE y MV_LRAZEN. "
			STR0040) //"Utilice como base el parámetro MV_LDIARAB."
		Endif
	Endif

	If lImpTermos .And. ! Empty(cArqAbert)
		dbSelectArea("SM0")
		aVariaveis:={}

		For nCont:=1 to FCount()
			If FieldName(nCont)=="M0_CGC"
				AADD(aVariaveis,{FieldName(nCont),Transform(FieldGet(nCont),"@R 99.999.999/9999-99")})
			Else
				If FieldName(nCont)=="M0_NOME"
					Loop
				EndIf
				AADD(aVariaveis,{FieldName(nCont),FieldGet(nCont)})
			Endif
		Next

		dbSelectArea("SX1")
		SX1->(dbSetOrder(1))
		SX1->(dbSeek( padr( "CTR402" , Len( X1_GRUPO ) , ' ' ) + "01" ))
		While ! Eof() .And. SX1->X1_GRUPO  == padr( "CTR402" , Len( X1_GRUPO ) , ' ' )
			AADD(aVariaveis,{Rtrim(Upper(X1_VAR01)),&(X1_VAR01)})
			SX1->(dbSkip())
		End

		If AliasIndic( "CVB" )
			dbSelectArea( "CVB" )
			CVB->(dbSeek( xFilial( "CVB" ) ))
			For nCont:=1 to FCount()
				If FieldName(nCont)=="CVB_CGC"
					AADD(aVariaveis,{FieldName(nCont),Transform(FieldGet(nCont),"@R 99.999.999/9999-99")})
				ElseIf FieldName(nCont)=="CVB_CPF"
					AADD(aVariaveis,{FieldName(nCont),Transform(FieldGet(nCont),"@R 999.999.999-99")})
				Else
					AADD(aVariaveis,{FieldName(nCont),FieldGet(nCont)})
				Endif
			Next
		EndIf

		AADD(aVariaveis,{"M_DIA",StrZero(Day(dDataBase),2)})
		AADD(aVariaveis,{"M_MES",MesExtenso()})
		AADD(aVariaveis,{"M_ANO",StrZero(Year(dDataBase),4)})

		If !File(cArqAbert)
			aSavSet:=__SetSets()
			cArqAbert:=CFGX024(,STR0041) // Editor de Termos de Livros //STR -> "Razón"
			__SetSets(aSavSet)
			Set(24,Set(24),.t.)
		Endif

		If !File(cArqEncer)
			aSavSet:=__SetSets()
			cArqEncer:=CFGX024(,STR0041) // Editor de Termos de Livros //STR -> "Razón"
			__SetSets(aSavSet)
			Set(24,Set(24),.t.)
		Endif

		If cArqAbert#NIL
			oReport:EndPage()
			ImpTerm2(cArqAbert,aVariaveis,,,,oReport)
		Endif
		If cArqEncer#NIL
			oReport:EndPage()
			ImpTerm2(cArqEncer,aVariaveis,,,,oReport)
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera arquivo TXT ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MV_PAR37 == 1
		CTBR821Ger(AllTrim(MV_PAR38))
	EndIf

	dbselectArea("CT2")
	If !Empty(dbFilter())
		dbClearFilter()
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR821MaxºAutor  ³ Marco A. Gonzalez  º Data ³  25/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³En base en el parametro MV_PAR31, cuyo contenido esta en la º±±
±±º          ³variable "nMaxLin",controla el salto de pagina en tReport.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ CTBR821Max(ExpN1,ExpN2)                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1 = Numero de Lineas por Razon                         º±±
±±º          ³ ExpN2 = Lineas de Reporte                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR820                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBR821Max(nMaxLin, nLinReport)

	Local oSection1	:= oReport:Section(1)
	Local oSection3	:= oReport:Section(4)
	Local lSalLin	:= IIf(mv_par31==1,.T.,.F.)//"Salta linha entre contas?"

	If oSection1:Printing() .AND. lSalLin
		oReport:SkipLine()
		nLinReport++
	Endif

	nLinReport+=nLin

	If nLinReport >= nMaxLin

		If nSldTransp != 0
			oSection3:Init()
			oSection3:PrintLine()
			oReport:EndPage()

			nLinReport := 11
			oSection3:PrintLine()
			oReport:SkipLine()
			oSection3:Finish()
		Else
			oReport:EndPage()
			nLinReport := 9 + nLin
		Endif
	Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR821Impº Autor ³Marco A. Gonzalez  º Data ³  27/04/16  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Regresa la descripcion de: cuenta contable, item, cento deº±±
±±º          ³costo o clase valor                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ CTBR821Imp(ExpO1)                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpO1 = Objeto Seccion                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR821                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBR821Imp(oSection2)

	oSection2:Cell("DATAL"		):Hide()
	oSection2:Cell("CORRELATIVO"):Hide()
	oSection2:Cell("XPARTIDA"	):Hide()
	oSection2:Cell("CCUSTO"		):Hide()
	oSection2:Cell("ITEM"		):Hide()
	oSection2:Cell("NIT"		):Hide()
	oSection2:Cell("CLANCDEB"	):Hide()
	oSection2:Cell("CLANCCRD"	):Hide()
	oSection2:Cell("CTPSLDATU"	):Hide()

	// Procura pelo complemento de historico
	dbSelectArea("CT2")
	CT2->(dbSetOrder(10))
	If MsSeek(xFilial("CT2")+cArqTMP->(DTOS(DATAL)+LOTE+SUBLOTE+DOC+SEQLAN+EMPORI+FILORI),.F.)
		CT2->(dbSkip())

		If CT2->CT2_DC == "4"	// TRATAMENTO PARA IMPRESSAO DAS CONTINUACOES DE HISTORICO
			While !CT2->(Eof()) .And.;
					CT2->CT2_FILIAL == xFilial("CT2") .And.;
					CT2->CT2_LOTE 	== cArqTMP->LOTE .And.;
					CT2->CT2_SBLOTE == cArqTMP->SUBLOTE .And.;
					CT2->CT2_DOC 	== cArqTmp->DOC .And.;
					CT2->CT2_SEQLAN == cArqTmp->SEQLAN .And.;
					CT2->CT2_EMPORI == cArqTmp->EMPORI .And.;
					CT2->CT2_FILORI == cArqTmp->FILORI .And.;
					CT2->CT2_DC 	== "4" .And.;
					DTOS(CT2->CT2_DATA) == DTOS(cArqTmp->DATAL)

				oSection2:Cell("HISTORICO"):SetBlock({|| CT2->CT2_HIST } )
				oSection2:Printline()

				CT2->(dbSkip())
			EndDo
		EndIf
	EndIf

	oSection2:Cell("HISTORICO"):SetBlock( { || cArqTmp->HISTORICO } )

	oSection2:Cell("DATAL"		):Show()
	oSection2:Cell("CORRELATIVO"):Show()
	oSection2:Cell("XPARTIDA"	):Show()
	oSection2:Cell("CCUSTO"		):Show()
	oSection2:Cell("ITEM"		):Show()
	oSection2:Cell("NIT"		):Show()
	oSection2:Cell("CLANCDEB"	):Show()
	oSection2:Cell("CLANCCRD"	):Show()
	oSection2:Cell("CTPSLDATU"	):Show()

	dbSelectArea("cArqTmp")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR821FilºAutor  ³Marco A. Gonzalez   º Data ³  27/04/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica si se imprime cuentas con movimiento basado en el º±±
±±º          ³ plan de cuenta.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ CTBR821Fil(ExpL1,ExpA2,ExpD3,ExpD4)                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpL1 = Indica si imprime movimiento reajustado            º±±
±±º          ³ ExpA2 = Saldo                                              º±±
±±º          ³ ExpD3 = Fecha Inicial                                      º±±
±±º          ³ ExpD4 = Fecha Final                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR821                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBR821Fil(lNoMov,aSaldo,dDataIni,dDataFim)

	Local lDeixa	:= .F.

	If !lNoMov //Si imprime cuenta sin movimento
		If aSaldo[6] == 0 .And. cArqTmp->LANCDEB ==0 .And. cArqTmp->LANCCRD == 0
			lDeixa	:= .T.
		Endif
	Endif

	If lNoMov .And. aSaldo[6] == 0 .And. cArqTmp->LANCDEB ==0 .And. cArqTmp->LANCCRD == 0
		If CtbExDtFim("CT1")
			dbSelectArea("CT1")
			CT1->(dbSetOrder(1))
			If MsSeek(xFilial()+cArqTmp->CONTA)
				If !CtbVlDtFim("CT1",dDataIni)
					lDeixa	:= .T.
				EndIf

				If !CtbVlDtIni("CT1",dDataFim)
					lDeixa	:= .T.
				EndIf

			EndIf
		EndIf
	EndIf

	dbSelectArea("cArqTmp")

Return (lDeixa)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CTBR821NIT³ Autor ³ Marco A. Gonzalez     ³ Data ³ 27/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Crea Archivo Temporal para imprimir la razon                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³CTBR821NIT(ExpO1,ExpO2,ExpO3,ExpL1,ExpC1,ExpC2,ExpC3,ExpC4, ³±±
±±³           ³           ExpC5,ExpC6,ExpC7,ExpC8,ExpC9,ExpD1,ExpD1,ExpA1, ³±±
±±³           ³           ExpL2,ExpC10,ExpL3,ExpC11,ExpL4,ExpC11,ExpC12,   ³±±
±±³           ³           ExpL5,ExpA2)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nombre del Archivo Temporal                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpO1 = Objeto oMeter                                      ³±±
±±³           ³ ExpO2 = Objeto oText                                       ³±±
±±³           ³ ExpO3 = Objeto oDlg                                        ³±±
±±³           ³ ExpL1 = Accion de Codeblock                                ³±±
±±³           ³ ExpC1 = Archivo Temporal                                   ³±±
±±³           ³ ExpC2 = Cuenta Inicial                                     ³±±
±±³           ³ ExpC3 = Cuenta Final                                       ³±±
±±³           ³ ExpC4 = C.Costo Inicial                                    ³±±
±±³           ³ ExpC5 = C.Costo Final                                      ³±±
±±³           ³ ExpC6 = Item Inicial                                       ³±±
±±³           ³ ExpC7 = Cl.Valor Inicial                                   ³±±
±±³           ³ ExpC8 = Cl.Valor Final                                     ³±±
±±³           ³ ExpC9 = Moneda                                             ³±±
±±³           ³ ExpD1 = Fecha Inicial                                      ³±±
±±³           ³ ExpD2 = Fecha Final                                        ³±±
±±³           ³ ExpA1 = Matriz Set Of Book                                 ³±±
±±³           ³ ExpL2 = Indica si imprime movimento reajustado o no.       ³±±
±±³           ³ ExpC10= Tipo de Saldo                                      ³±±
±±³           ³ ExpL3 = Indica si junta CC o no.                           ³±±
±±³           ³ ExpC11= Tipo de lanzamiento                                ³±±
±±³           ³ ExpL4 = Indica si imprime analitico o sintetico            ³±±
±±³           ³ ExpC11 = Indica moneda 2 para ser incluida en el informe   ³±±
±±³           ³ ExpC12 = Contenido Txt con el filtro del usuario (CT2)     ³±±
±±³           ³ ExpL5 = Si Saldo Anterior                                  ³±±
±±³           ³ ExpA2 = Matriz Filial                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR821NIT(oMeter,oText,oDlg,lEnd,cArqTmp,cContaIni,cContaFim,cCustoIni,cCustoFim,;
		cItemIni,cItemFim,cNitIni,cNitFim,cMoeda,dDataIni,dDataFim,;
		aSetOfBook,lNoMov,cSaldo,lJunta,cTipo,lAnalit,c2Moeda,;
		nTipo,cUFilter,lSldAnt,aSelFil)

	Local aTamConta		:= TAMSX3("CT1_CONTA")
	Local aTamCusto		:= TAMSX3("CT3_CUSTO")
	Local aTamVal		:= TAMSX3("CT2_VALOR")
	Local aCtbMoeda		:= {}
	Local aSaveArea		:= GetArea()
	Local aCampos
	Local cChave
	Local nTamHist		:= Len(CriaVar("CT2_HIST"))
	Local nTamItem		:= Len(CriaVar("CTD_ITEM"))
	Local nTamNit		:= Len(CriaVar("CV0_CODIGO"))
	Local nDecimais		:= 0
	Local cMensagem		:= STR0042	//STR // "El Plan Gerencial no está disponible en este informe."
	Local lCriaInd		:= .F.
	Local nTamFilial	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "CT2_FILIAL" )[1] )
	Local nTamLote		:= Len(CriaVar("CT2_LOTE")+CriaVar("CT2_SBLOTE")+CriaVar("CT2_DOC")+CriaVar("CT2_LINHA"))
	Local nTamSegOfi	:= IIF( cPaisLoc == "COL" , nTamLote + 4 , Len(CriaVar("CT2_SEGOFI")) )

	Default c2Moeda		:= ""
	Default nTipo		:= 1
	Default cUFilter	:= ""
	Default lSldAnt		:= .F.
	Default aSelFil		:= {}

	#IFDEF TOP
		If TcSrvType() != "AS/402" .And. cTipo == "1" .And. FunName() == 'CTBR821' .And. TCGetDb() $ "MSSQL7/MSSQL"
			DEFAULT cUFilter	:= ".T."
		Else
		#ENDIF

		Default cUFilter	:= ""

		#IFDEF TOP
		Endif
	#ENDIF

	// Retorna Decimais
	aCtbMoeda := CTbMoeda(cMoeda)
	nDecimais := aCtbMoeda[5]

	aCampos :={{ "CONTA"		, "C", aTamConta[1]	, 0				},;	// Codigo da Conta
				{ "XPARTIDA"	, "C", aTamConta[1]	, 0				},;	// Contra Partida
				{ "TIPO"		, "C", 01			, 0				},;	// Tipo do Registro (Debito/Credito/Continuacao)
				{ "LANCDEB"		, "N", aTamVal[1]+2	, nDecimais		},;	// Debito
				{ "LANCCRD"		, "N", aTamVal[1]+2	, nDecimais		},;	// Credito
				{ "SALDOSCR"	, "N", aTamVal[1]+2	, nDecimais		},;	// Saldo
				{ "TPSLDANT"	, "C", 01			, 0				},;	// Sinal do Saldo Anterior => Consulta Razao
				{ "TPSLDATU"	, "C", 01			, 0				},;	// Sinal do Saldo Atual => Consulta Razao
				{ "HISTORICO"	, "C", nTamHist		, 0				},;	// Historico
				{ "CCUSTO"		, "C", aTamCusto[1]	, 0				},;	// Centro de Custo
				{ "ITEM"		, "C", nTamItem		, 0				},;	// Item Contabil
				{ "NIT"			, "C", nTamNit		, 0				},;	// Classe de Valor
				{ "DATAL"		, "D", 10			, 0				},;	// Data do Lancamento
				{ "LOTE" 		, "C", 06			, 0				},;	// Lote
				{ "SUBLOTE" 	, "C", 03			, 0				},;	// Sub-Lote
				{ "DOC" 		, "C", 06			, 0				},;	// Documento
				{ "LINHA"		, "C", 03			, 0				},;	// Linha
				{ "SEQLAN"		, "C", 03			, 0				},;	// Sequencia do Lancamento
				{ "SEQHIST"		, "C", 03			, 0				},;	// Seq do Historico
				{ "EMPORI"		, "C", 02			, 0				},;	// Empresa Original
				{ "FILORI"		, "C", nTamFilial	, 0				},;	// Filial Original
				{ "NOMOV"		, "L", 01			, 0				},;	// Conta Sem Movimento
				{ "FILIAL"		, "C", nTamFilial	, 0				},;	// Filial do sistema
				{ "SEGOFI"		, "C", nTamSegOfi	, 0				}}	// Numero do Correlativo


	If ! Empty(c2Moeda)
		Aadd(aCampos, { "LANCDEB_1"	, "N", aTamVal[1]+2, nDecimais }) // Debito
		Aadd(aCampos, { "LANCCRD_1"	, "N", aTamVal[1]+2, nDecimais }) // Credito
		Aadd(aCampos, { "TXDEBITO"	, "N", aTamVal[1]+2, 6 }) // Taxa Debito
		Aadd(aCampos, { "TXCREDITO"	, "N", aTamVal[1]+2, 6 }) // Taxa Credito
	Endif

	// Se o arquivo temporario de trabalho esta aberto
	If ( Select ( "cArqTmp" ) > 0 )
		cArqTmp->(dbCloseArea())
	EndIf

	cArqTmp := CriaTrab(aCampos, .T.)
	dbUseArea( .T.,, cArqTmp, "cArqTmp", .F., .F. )
	lCriaInd := .T.

	DbSelectArea("cArqTmp")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Temporario do Arquivo de Trabalho 1.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipo == "1"	// Razao por Conta
		If FunName() <> "CTBC402"
			cChave   := "CONTA+DTOS(DATAL)+LOTE+SUBLOTE+DOC+LINHA+EMPORI+FILORI"
		Else
			cChave   := "CONTA+DTOS(DATAL)+LOTE+SUBLOTE+DOC+EMPORI+FILORI+LINHA"
		EndIf
	ElseIf cTipo == "2"	// Razao por Centro de Custo
		If lAnalit	// Se o relatorio for analitico
			If FunName() <> "CTBC440"
				cChave 	:= "CCUSTO+CONTA+DTOS(DATAL)+LOTE+SUBLOTE+DOC+LINHA+EMPORI+FILORI"
			Else
				cChave 	:= "CCUSTO+CONTA+DTOS(DATAL)+LOTE+SUBLOTE+DOC+EMPORI+FILORI+LINHA"
			EndIf
		Else
			cChave 	:= "CCUSTO+DTOS(DATAL)+LOTE+SUBLOTE+DOC+LINHA+EMPORI+FILORI"
		Endif
	ElseIf cTipo == "3"	//Razao por Item Contabil
		If lAnalit	// Se o relatorio for analitico
			If FunName() <> "CTBC480"
				cChave 	:= "ITEM+CONTA+DTOS(DATAL)+LOTE+SUBLOTE+DOC+LINHA+EMPORI+FILORI"
			Else
				cChave 	:= "ITEM+CONTA+DTOS(DATAL)+LOTE+SUBLOTE+DOC+EMPORI+FILORI+LINHA"
			Endif
		Else
			cChave 	:= "ITEM+DTOS(DATAL)+LOTE+SUBLOTE+DOC+LINHA+EMPORI+FILORI"
		Endif
	ElseIf cTipo == "4"	//Razao por Classe de Valor
		If lAnalit	// Se o relatorio for analitico
			If FunName() <> "CTBC490"
				If mv_par39 == 2 .AND. cPaisLoc == "COL"
					cChave 	:= "CONTA+NIT+DTOS(DATAL)+LOTE+SUBLOTE+DOC+LINHA+EMPORI+FILORI"
				ELSE
					cChave 	:= "NIT+CONTA+DTOS(DATAL)+LOTE+SUBLOTE+DOC+LINHA+EMPORI+FILORI"
				EndIf
			Else
				cChave 	:= "NIT+CONTA+DTOS(DATAL)+LOTE+SUBLOTE+DOC+EMPORI+FILORI+LINHA"
			EndIf
		Else
			If mv_par39 == 2 .AND. cPaisLoc == "COL"
				cChave 	:= "CONTA+NIT+DTOS(DATAL)+LOTE+SUBLOTE+DOC+LINHA+EMPORI+FILORI"
			ELSE
				cChave 	:= "NIT+DTOS(DATAL)+LOTE+SUBLOTE+DOC+LINHA+EMPORI+FILORI"
			EndIf
		Endif
	EndIf

	dbSelectArea("cArqTmp")

	If lCriaInd
		IndRegua("cArqTmp",cArqTmp,cChave,,,STR0043) //STR  //"Selecionando Registros..."
		dbSelectArea("cArqTmp")
		dbSetIndex(cArqTmp+OrdBagExt())
	Endif
	dbSetOrder(1)

	If !Empty(aSetOfBook[5])
		MsgAlert(cMensagem)
		Return
	EndIf

	//CT2->(dbGotop())
	#IFDEF TOP
		If TcSrvType() != "AS/402" .And. cTipo == "1" .And. FunName() == 'CTBR821' .And. TCGetDb() $ "MSSQL7/MSSQL"
			CTBR821Qry(oMeter,oText,oDlg,lEnd,cContaIni,cContaFim,cCustoIni,cCustoFim,;
				cItemIni,cItemFim,cNitIni,cNitFim,cMoeda,dDataIni,dDataFim,;
				aSetOfBook,lNoMov,cSaldo,lJunta,cTipo,c2Moeda,cUFilter,lSldAnt,aSelFil)
		Else
		#ENDIF
		// Monta Arquivo para gerar o Razao
	   //	CTBR821Raz(oMeter,oText,oDlg,lEnd,cContaIni,cContaFim,cCustoIni,cCustoFim,;
	   		CTBR821_(oMeter,oText,oDlg,lEnd,cContaIni,cContaFim,cCustoIni,cCustoFim,;
			cItemIni,cItemFim,cNitIni,cNitFim,cMoeda,dDataIni,dDataFim,;
			aSetOfBook,lNoMov,cSaldo,lJunta,cTipo,c2Moeda,nTipo,cUFilter,lSldAnt,aSelFil)
		#IFDEF TOP
		EndIf
	#ENDIF

	RestArea(aSaveArea)

Return cArqTmp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CTBR821Raz³ Autor ³ Marco A. Gonzalez     ³ Data ³ 27/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Realiza el filtrado de registros de razon                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³CTBR821Raz(ExpO1,ExpO2,ExpO3,ExpL1,ExpC2,ExpC3,ExpC4,ExpC5, ³±±
±±³           ³           ExpC6,ExpC7,ExpC8,ExpC9,ExpD1,ExpD2,ExpA1,ExpL2, ³±±
±±³           ³           ExpC10,ExpL3,ExpC11,ExpC12,ExpN1,ExpC13,ExpL4,   ³±±
±±³           ³           ExpA2)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpO1 = Objeto oMeter                                      ³±±
±±³           ³ ExpO2 = Objeto oText                                       ³±±
±±³           ³ ExpO3 = Objeto oDlg                                        ³±±
±±³           ³ ExpL1 = Accion de Codeblock                                ³±±
±±³           ³ ExpC2 = Cuenta Inicial                                     ³±±
±±³           ³ ExpC3 = Cuenta Final                                       ³±±
±±³           ³ ExpC4 = C.Costo Inicial                                    ³±±
±±³           ³ ExpC5 = C.Costo Final                                      ³±±
±±³           ³ ExpC6 = Item Inicial                                       ³±±
±±³           ³ ExpC7 = Cl.Valor Inicial                                   ³±±
±±³           ³ ExpC8 = Cl.Valor Final                                     ³±±
±±³           ³ ExpC9 = Moneda                                             ³±±
±±³           ³ ExpD1 = Fecha Inicial                                      ³±±
±±³           ³ ExpD2 = Fecha Final                                        ³±±
±±³           ³ ExpA1 = Matriz Set Of Book                                 ³±±
±±³           ³ ExpL2 = Indica se imprime movimento reajustado o no.       ³±±
±±³           ³ ExpC10= Tipo de Saldo                                      ³±±
±±³           ³ ExpL3 = Indica si junta CC o no.                           ³±±
±±³           ³ ExpC11= Tipo de lanzamiento                                ³±±
±±³           ³ ExpC12 = Indica moneda 2 para ser incluida en el informe   ³±±
±±³           ³ ExpN1 = Numero Tipo Lanzamiento                            ³±±
±±³           ³ ExpC13 = Contenido Txt con el Filtro de Usuario (CT2)      ³±±
±±³           ³ ExpL4 = Si saldo Anterior                                  ³±±
±±³           ³ ExpA2 = Matriz Filial                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//Function CTBR821Raz(oMeter,oText,oDlg,lEnd,cContaIni,cContaFim,cCustoIni,cCustoFim,;
Function CTBR821_(oMeter,oText,oDlg,lEnd,cContaIni,cContaFim,cCustoIni,cCustoFim,;
		cItemIni,cItemFim,cNitIni,cNitFim,cMoeda,dDataIni,dDataFim,;
		aSetOfBook,lNoMov,cSaldo,lJunta,cTipo,c2Moeda,nTipo,cUFilter,lSldAnt,aSelFil)

	Local cCpoChave		:= ""
	Local cTmpChave		:= ""
	Local cContaI		:= ""
	Local cContaF		:= ""
	Local cCustoI		:= ""
	Local cCustoF		:= ""
	Local cItemI		:= ""
	Local cItemF		:= ""
	Local cNitI			:= ""
	Local cNitF			:= ""
	Local cVldEnt		:= ""
	Local cAlias		:= ""
	Local lUFilter		:= !Empty(cUFilter)	// SE O FILTRO DE USUÁRIO NÃO ESTIVER VAZIO - TEM FILTRO DE USUÁRIO
	Local cFilMoeda		:= ""
	Local cAliasCT2		:= "CT2"
	Local bCond			:= {||.T.}
	Local cQryFil		:= '' // variavel de condicional da query
	Local cTmpCT2Fil

	#IFDEF TOP
		Local cQuery	:= ""
		Local cOrderBy	:= ""
		Local nI		:= 0
		Local aStru		:= {}
	#ENDIF

	Default cUFilter	:= ".T."
	Default lSldAnt		:= .F.
	Default aSelFil		:= {}

	cQryFil := " CT2_FILIAL " + GetRngFil( aSelFil ,"CT2", .T., @cTmpCT2Fil)

	cCustoI	:= CCUSTOINI
	cCustoF	:= CCUSTOFIM
	cContaI	:= CCONTAINI
	cContaF	:= CCONTAFIM
	cItemI	:= CITEMINI
	cItemF	:= CITEMFIM
	cNitI	:= CNITINI
	cNitF	:= CNITFIM

	#IFDEF TOP
		If TcSrvType() != "AS/402"
			If !Empty(c2Moeda)
				cFilMoeda	:= " (CT2_MOEDLC = '" + cMoeda + "' OR "
				cFilMoeda	+= " CT2_MOEDLC = '" + c2Moeda + "') "
			Else
				cFilMoeda	:= " CT2_MOEDLC = '" + cMoeda + "' "
			EndIf
		Else
		#ENDIF
		If !Empty(c2Moeda)
			cFilMoeda	:= " (CT2_MOEDLC = '" + cMoeda + "' .Or. "
			cFilMoeda	+= " CT2_MOEDLC = '" + c2Moeda + "') "
		Else
			cFilMoeda	:= " CT2_MOEDLC = '" + cMoeda + "' "
		EndIf
		#IFDEF TOP
		EndIf
	#ENDIF
	oMeter:nTotal := CT1->(RecCount())

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Obt‚m os d‚bitos ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipo <> "1"
		If cTipo = "2" .And. Empty(cCustoIni)
			CTT->(DbSeek(xFilial("CTT")))
			cCustoIni := CTT->CTT_CUSTO
		Endif
		If cTipo = "3" .And. Empty(cItemIni)
			CTD->(DbSeek(xFilial("CTD")))
			cItemIni := CTD->CTD_ITEM
		Endif
		If cTipo = "4" .And. Empty(cNitIni)
			CV0->(DbSeek(xFilial("CV0")+"01"))
			cClVlIni := CV0->CV0_CODIGO
		Endif
	Endif

	#IFDEF TOP
		If TcSrvType() != "AS/402"

			If cTipo == "1"
				dbSelectArea("CT2")
				CT2->(dbSetOrder(2))
				cValid	:= 	"CT2_DEBITO>='" + cContaIni + "' AND " +;
					"CT2_DEBITO<='" + cContaFim + "'"
				cVldEnt := "CT2_CCD>='" + cCustoIni + "' AND " +;
					"CT2_CCD<='"		+ cCustoFim	+ "' AND " +;
					"CT2_ITEMD>='"	+ cItemIni		+ "' AND " +;
					"CT2_ITEMD<='"	+ cItemFim		+ "' AND " +;
					"CT2_EC05DB>='"	+ cNitIni		+ "' AND " +;
					"CT2_EC05DB<='"	+ cNitFim		+ "'"
				cOrderBy := " CT2_FILIAL, CT2_DEBITO, CT2_DATA "
			ElseIf cTipo == "2"
				dbSelectArea("CT2")
				CT2->(dbSetOrder(4))
				cValid	:= 	"CT2_CCD >= '" + cCustoIni + "'  AND  " +;
					"CT2_CCD <= '" + cCustoFim + "'"
				cVldEnt := "CT2_DEBITO >= '" + cContaIni + "'  AND  " +;
					"CT2_DEBITO <= '"	+ cContaFim	+ "'  AND  " +;
					"CT2_ITEMD >= '"	+ cItemIni		+ "'  AND  " +;
					"CT2_ITEMD <= '"	+ cItemFim		+ "'  AND  " +;
					"CT2_EC05DB >= '"	+ cNitIni		+ "'  AND  " +;
					"CT2_EC05DB <= '"	+ cNitFim		+ "'"
				cOrderBy := " CT2_FILIAL, CT2_CCD, CT2_DATA "
			ElseIf cTipo == "3"
				dbSelectArea("CT2")
				CT2->(dbSetOrder(6))
				cValid := 	"CT2_ITEMD >= '" + cItemIni + "'  AND  " +;
					"CT2_ITEMD <= '" + cItemFim + "'"
				cVldEnt := "CT2_DEBITO >= '" + cContaIni + "'  AND  " +;
					"CT2_DEBITO <= '"	+ cContaFim	+ "'  AND  " +;
					"CT2_CCD >= '"	+ cCustoIni	+ "'  AND  " +;
					"CT2_CCD <= '"	+ cCustoFim	+ "'  AND  " +;
					"CT2_EC05DB >= '"	+ cNitIni		+ "'  AND  " +;
					"CT2_EC05DB <= '"	+ cNitFim		+ "'"
				cOrderBy := " CT2_FILIAL, CT2_ITEMD, CT2_DATA "
			ElseIf cTipo == "4"
				dbSelectArea("CT2")
				CT2->(dbSetOrder(8))
				cValid := "CT2_EC05DB >= '" + cNitIni + "'  AND  " +;
					"CT2_EC05DB <= '" + cNitFim + "'"
				cVldEnt := "CT2_DEBITO >= '" + cContaIni + "'  AND  " +;
					"CT2_DEBITO <= '"	+ cContaFim	+ "'  AND  " +;
					"CT2_CCD >= '"	+ cCustoIni	+ "'  AND  " +;
					"CT2_CCD <= '"	+ cCustoFim	+ "'  AND  " +;
					"CT2_ITEMD >= '"	+ cItemIni		+ "'  AND  " +;
					"CT2_ITEMD <= '"	+ cItemFim		+ "'"
				cOrderBy := " CT2_FILIAL, CT2_EC05DB, CT2_DATA "
			EndIf

			cAliasCT2 := "cAliasCT2"

			cQuery	:= " SELECT * "
			cQuery	+= " FROM " + RetSqlName("CT2")
			cQuery	+= " WHERE " + cQryFil + " AND "
			cQuery	+= cValid + " AND "
			cQuery	+= " CT2_DATA >= '" + DTOS(dDataIni) + "' AND "
			cQuery	+= " CT2_DATA <= '" + DTOS(dDataFim) + "' AND "
			cQuery	+= cVldEnt+ " AND "
			cQuery	+= cFilMoeda + " AND "
			cQuery	+= " CT2_TPSALD = '"+ cSaldo + "'"
			cQuery	+= " AND (CT2_DC = '1' OR CT2_DC = '3')"
			cQuery	+= " AND CT2_VALOR <> 0 "
			cQuery	+= " AND D_E_L_E_T_ = ' ' "
			cQuery	+= " ORDER BY "+ cOrderBy
			cQuery := ChangeQuery(cQuery)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCT2,.T.,.F.)
			aStru := CT2->(dbStruct())

			For ni := 1 to Len(aStru)
				If aStru[ni,2] != 'C'
					TCSetField(cAliasCT2, aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
				Endif
			Next ni

			If lUFilter	// ADICIONA O FILTRO DEFINIDO PELO USUÁRIO SE NÃO ESTIVER EM BRANCO
				If !Empty(cVldEnt)
					cVldEnt  += " AND "	// SE JÁ TIVER CONTEUDO, ADICIONA "AND"
					cVldEnt  += cUFilter	// ADICIONA O FILTRO DE USUÁRIO
				EndIf
			EndIf

			If (!lUFilter) .or. Empty(cUFilter)
				cUFilter := ".T."
			EndIf

			dbSelectArea(cAliasCT2)
			While !Eof()
				If &cUFilter
					CTBR821GrR(lJunta,cMoeda,cSaldo,"1",c2Moeda,cAliasCT2,nTipo)
					dbSelectArea(cAliasCT2)
				EndIf
				cAliasCT2->(dbSkip())
			EndDo
			If ( Select ( "cAliasCT2" ) <> 0 )
				dbSelectArea ( "cAliasCT2" )
				cAliasCT2->(dbCloseArea())
			Endif

		Else
		#ENDIF
		If cTipo == "1"
			dbSelectArea("CT2")
			CT2->(dbSetOrder(2))
			cValid	:= 	"CT2_DEBITO>='" + cContaIni + "' .And. " +;
				"CT2_DEBITO<='" + cContaFim + "'"
			cVldEnt := "CT2_CCD>='" + cCustoIni + "' .And. " +;
				"CT2_CCD<='"		+ cCustoFim	+ "' .And. " +;
				"CT2_ITEMD>='"	+ cItemIni		+ "' .And. " +;
				"CT2_ITEMD<='"	+ cItemFim		+ "' .And. " +;
				"CT2_EC05DB>='"	+ cNitIni		+ "' .And. " +;
				"CT2_EC05DB<='"	+ cNitFim		+ "'"
			bCond 	:= { ||CT2->CT2_DEBITO >= cContaIni .And. CT2->CT2_DEBITO <= cContaFim}
		ElseIf cTipo == "2"
			dbSelectArea("CT2")
			CT2->(dbSetOrder(4))
			cValid	:= 	"CT2_CCD >= '" + cCustoIni + "'  .And.  " +;
				"CT2_CCD <= '" + cCustoFim + "'"
			cVldEnt := 	"CT2_DEBITO >= '" + cContaIni + "'  .And.  " +;
				"CT2_DEBITO <= '"	+ cContaFim	+ "'  .And.  " +;
				"CT2_ITEMD >= '"	+ cItemIni		+ "'  .And.  " +;
				"CT2_ITEMD <= '"	+ cItemFim		+ "'  .And.  " +;
				"CT2_EC05DB >= '"	+ cNitIni		+ "'  .And.  " +;
				"CT2_EC05DB <= '"	+ cNitFim		+ "'"
		ElseIf cTipo == "3"
			dbSelectArea("CT2")
			CT2->(dbSetOrder(6))
			cValid 	:= 	"CT2_ITEMD >= '" + cItemIni + "'  .And.  " +;
				"CT2_ITEMD <= '" + cItemFim + "'"
			cVldEnt := "CT2_DEBITO >= '" + cContaIni + "'  .And.  " +;
				"CT2_DEBITO <= '"	+ cContaFim	+ "'  .And.  " +;
				"CT2_CCD >= '"	+ cCustoIni	+ "'  .And.  " +;
				"CT2_CCD <= '"	+ cCustoFim	+ "'  .And.  " +;
				"CT2_EC05DB >= '"	+ cNitIni		+ "'  .And.  " +;
				"CT2_EC05DB <= '"	+ cNitFim		+ "'"
		ElseIf cTipo == "4"
			dbSelectArea("CT2")
			CT2->(dbSetOrder(8))
			cValid := "CT2_EC05DB >= '" + cNitIni + "'  .And.  " +;
				"CT2_EC05DB <= '" + cNitFim + "'"
			cVldEnt := "CT2_DEBITO >= '" + cContaIni + "'  .And.  " +;
				"CT2_DEBITO <= '"	+ cContaFim	+ "'  .And.  " +;
				"CT2_CCD >= '"	+ cCustoIni	+ "'  .And.  " +;
				"CT2_CCD <= '"	+ cCustoFim	+ "'  .And.  " +;
				"CT2_ITEMD >= '"	+ cItemIni		+ "'  .And.  " +;
				"CT2_ITEMD <= '"	+ cItemFim		+ "'"
		EndIf

		If lUFilter	// ADICIONA O FILTRO DEFINIDO PELO USUÁRIO SE NÃO ESTIVER EM BRANCO
			If !Empty(cVldEnt)
				cVldEnt  += " .And. "	// SE JÁ TIVER CONTEUDO, ADICIONA ".AND."
			EndIf
		Endif

		cVldEnt  += cUFilter	// ADICIONA O FILTRO DE USUÁRIO

		If cTipo == "1"	// TRATAMENTO CONTAS A CREDITO

			dbSelectArea("CT2")
			CT2->(dbSetOrder(2))

			dbSelectArea("CT1")
			CT1->(dbSetOrder(3))
			cFilCT1 := xFilial("CT1")
			cFilCT2	:= xFilial("CT2")
			cContaIni := If(Empty(cContaIni),"",cContaIni)	// Se tiver espacos em branco usa "" p/ seek
			CT1->(dbSeek(cFilCT1+"2"+cContaIni,.T.))	// Procura inicial analitica

			While CT1->(!Eof()) .and. CT1->CT1_FILIAL == cFilCT1 .And. CT1->CT1_CONTA <= cContaFim
				dbSelectArea("CT2")
				MsSeek(cFilCT2+CT1->CT1_CONTA+DTOS(dDataIni),.T.)
				While !Eof() .And. CT2->CT2_FILIAL == cFilCT2 .And. CT2->CT2_DEBITO == CT1->CT1_CONTA .and. CT2->CT2_DATA <= dDataFim

					If CT2->CT2_VALOR = 0
						CT2->(dbSkip())
						Loop
					EndIf

					If Empty(c2Moeda)
						If CT2->CT2_MOEDLC <> cMoeda
							CT2->(dbSkip())
							Loop
						EndIF
					Else
						If !(&(cFilMoeda))
							CT2->(dbSkip())
							Loop
						EndIf
					EndIf

					If (CT2->CT2_DC == "1" .Or. CT2->CT2_DC == "3") .And. &(cValid) .And. &(cVldEnt) .And. CT2->CT2_TPSALD == cSaldo
						CT2->(CTBR821GrR(lJunta,cMoeda,cSaldo,"1",c2Moeda,cAliasCT2,nTipo))
					Endif
					dbSelectArea("CT2")
					CT2->(dbSkip())
				EndDo
				CT1->(dbSkip())
			EndDo
		Else
			dbSelectArea("CT2")

			cTabCad	:= "CTT"
			cEntIni	:= cCustoIni
			bCond		:= { || CT2->CT2_CCD == CTT->CTT_CUSTO}
			bCondCad	:= { || .T.}
			CT2->(dbSetOrder(4))

			If cTipo == "3"
				cTabCad	:= "CTD"
				cEntIni	:= cItemIni
				bCond		:= { || CT2->CT2_ITEMD == CTD->CTD_ITEM}
				CT2->(dbSetOrder(6))
			ElseIf cTipo == "4"
				cTabCad	:= "CV0"
				cEntIni	:= cNitIni
				bCond		:= { || CT2->CT2_EC05DB == CV0->CV0_CODIGO}
				CT2->(dbSetOrder(8))
			EndIf

			dbSelectArea(cTabCad)
			dbSetOrder(2)
			cFilEnt	:= xFilial(cTabCad)
			cFilCT2	:= xFilial("CT2")
			cEntIni	:= If(Empty(cEntIni),"",cEntIni)	// Se tiver espacos em branco usa "" p/ seek
			dbSeek(cFilEnt+"2"+cEntIni,.T.)	// Procura inicial analitica

			If cTipo == "2"
				bCondCad := {|| CTT->CTT_FILIAL == cFilEnt .and. CTT->CTT_CUSTO <= cCustoFim }
			ElseIf cTipo == "3"
				bCondCad := {|| CTD->CTD_FILIAL == cFilEnt .and. CTD->CTD_ITEM <= cItemFim }
			ElseIf cTipo == "4"
				bCondCad := {|| CTH->CTH_FILIAL == cFilEnt .and. CV0->CV0_CODIGO <= cNitFim }
			EndIf

			While (cTabCad)->(!Eof()) .and. Eval(bCondCad)	// WHILE DO CADASTRO DE ENTIDADES

				dbSelectArea("CT2")
				If cTipo == "2"
					MsSeek(cFilCT2+CTT->CTT_CUSTO+DTOS(dDataIni),.T.)
				ElseIf cTipo == "3"
					MsSeek(cFilCT2+CTD->CTD_ITEM+DTOS(dDataIni),.T.)
				Else
					MsSeek(cFilCT2+CV0->CV0_CODIGO+DTOS(dDataIni),.T.)
				EndIf

				dbSelectArea("CT2")	// WHILE CT2 - DEBITOS
				While CT2->(!Eof()) .And. CT2->CT2_FILIAL == cFilCT2 .and. Eval(bCond) .and. CT2->CT2_DATA <= dDataFim

					If CT2->CT2_VALOR = 0
						CT2->(dbSkip())
						Loop
					EndIf

					If Empty(c2Moeda)
						If CT2->CT2_MOEDLC <> cMoeda
							CT2->(dbSkip())
							Loop
						EndIF
					Else
						If !(&(cFilMoeda))
							CT2->(dbSkip())
							Loop
						EndIf
					EndIf

					If (CT2->CT2_DC == "1" .Or. CT2->CT2_DC == "3") .And. &(cVldEnt) .And. CT2->CT2_TPSALD == cSaldo
						CT2->(CTBR821GrR(lJunta,cMoeda,cSaldo,"1",c2Moeda,cAliasCT2,nTipo))
					Endif
					dbSelectArea("CT2")
					CT2->(dbSkip())
				EndDo
				cTabCad->(dbSkip())
			EndDo
		Endif

		#IFDEF TOP
		EndIf
	#ENDIF
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Obt‚m os creditos³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipo == "1"
		dbSelectArea("CT2")
		CT2->(dbSetOrder(3))
	ElseIf cTipo == "2"
		dbSelectArea("CT2")
		CT2->(dbSetOrder(5))
	ElseIf cTipo == "3"
		dbSelectArea("CT2")
		CT2->(dbSetOrder(7))
	ElseIf cTipo == "4"
		dbSelectArea("CT2")
		CT2->(dbSetOrder(9))
	EndIf

	#IFDEF TOP
		If TcSrvType() != "AS/402"
			If cTipo == "1"
				cValid	:= 	"CT2_CREDIT>='" + cContaIni + "' AND " +;
					"CT2_CREDIT<='" + cContaFim + "'"
				cVldEnt := "CT2_CCC>='" + cCustoIni + "' AND " +;
					"CT2_CCC<='"		+ cCustoFim	+ "' AND " +;
					"CT2_ITEMC>='"	+ cItemIni		+ "' AND " +;
					"CT2_ITEMC<='"	+ cItemFim		+ "' AND " +;
					"CT2_EC05CR>='"	+ cNitIni		+ "' AND " +;
					"CT2_EC05CR<='"	+ cNitFim		+ "'"
				cOrderBy := " CT2_FILIAL, CT2_CREDIT, CT2_DATA "
			ElseIf cTipo == "2"
				cValid := 	"CT2_CCC >= '" + cCustoIni + "'  AND  " +;
					"CT2_CCC <= '" + cCustoFim + "'"
				cVldEnt := "CT2_CREDIT >= '" + cContaIni + "'  AND  " +;
					"CT2_CREDIT <= '"	+ cContaFim	+ "'  AND  " +;
					"CT2_ITEMC >= '"	+ cItemIni		+ "'  AND  " +;
					"CT2_ITEMC <= '"	+ cItemFim		+ "'  AND  " +;
					"CT2_EC05CR >= '"	+ cNitIni		+ "'  AND  " +;
					"CT2_EC05CR <= '"	+ cNitFim		+ "'"
				cOrderBy := " CT2_FILIAL, CT2_CCC, CT2_DATA "
			ElseIf cTipo == "3"
				cValid	:= "CT2_ITEMC >= '" + cItemIni + "'  AND  " +;
					"CT2_ITEMC <= '" + cItemFim + "'"
				cVldEnt  := "CT2_CREDIT >= '" + cContaIni + "'  AND  " +;
					"CT2_CREDIT <= '"	+ cContaFim	+ "'  AND  " +;
					"CT2_CCC >= '"	+ cCustoIni	+ "'  AND  " +;
					"CT2_CCC <= '"	+ cCustoFim	+ "'  AND  " +;
					"CT2_EC05CR >= '"	+ cNitIni		+ "'  AND  " +;
					"CT2_EC05CR <= '"	+ cNitFim		+ "'"
				cOrderBy := " CT2_FILIAL, CT2_ITEMC, CT2_DATA "
			ElseIf cTipo == "4"
				cValid := "CT2_EC05CR >= '" + cNitIni + "'  AND  " +;
					"CT2_EC05CR <= '" + cNitFim + "'"
				cVldEnt := "CT2_CREDIT >= '" + cContaIni + "'  AND  " +;
					"CT2_CREDIT <= '"	+ cContaFim	+ "'  AND  " +;
					"CT2_CCC >= '"	+ cCustoIni	+ "'  AND  " +;
					"CT2_CCC <= '"	+ cCustoFim	+ "'  AND  " +;
					"CT2_ITEMC >= '"	+ cItemIni		+ "'  AND  " +;
					"CT2_ITEMC <= '"	+ cItemFim		+ "'"
				cOrderBy := " CT2_FILIAL, CT2_EC05CR, CT2_DATA "
			EndIf

			cAliasCT2	:= "cAliasCT2"

			cQuery	:= " SELECT * "
			cQuery	+= " FROM " + RetSqlName("CT2")
			cQuery	+= " WHERE " + cQryFil + " AND "
			cQuery	+= cValid + " AND "
			cQuery	+= " CT2_DATA >= '" + DTOS(dDataIni) + "' AND "
			cQuery	+= " CT2_DATA <= '" + DTOS(dDataFim) + "' AND "
			cQuery	+= cVldEnt+ " AND "
			cQuery	+= cFilMoeda + " AND "
			cQuery	+= " CT2_TPSALD = '"+ cSaldo + "' AND "
			cQuery	+= " (CT2_DC = '2' OR CT2_DC = '3') AND "
			cQuery	+= " CT2_VALOR <> 0 AND "
			cQuery	+= " D_E_L_E_T_ = ' ' "
			cQuery	+= " ORDER BY "+ cOrderBy
			cQuery := ChangeQuery(cQuery)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCT2,.T.,.F.)

			aStru := CT2->(dbStruct())

			For ni := 1 to Len(aStru)
				If aStru[ni,2] != 'C'
					TCSetField(cAliasCT2, aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
				Endif
			Next ni

			If lUFilter	// ADICIONA O FILTRO DEFINIDO PELO USUÁRIO SE NÃO ESTIVER EM BRANCO
				If !Empty(cVldEnt)
					cVldEnt  += " AND "	// SE JÁ TIVER CONTEUDO, ADICIONA "AND"
					cVldEnt  += cUFilter	// ADICIONA O FILTRO DE USUÁRIO
				EndIf
			EndIf

			If (!lUFilter) .or. Empty(cUFilter)
				cUFilter := ".T."
			EndIf

			dbSelectArea(cAliasCT2)
			While !Eof()
				If &cUFilter
					CTBR821GrR(lJunta,cMoeda,cSaldo,"2",c2Moeda,cAliasCT2,nTipo)
					dbSelectArea(cAliasCT2)
				EndIf
				cAliasCT2->(dbSkip())
			EndDo

			If ( Select ( "cAliasCT2" ) <> 0 )
				dbSelectArea ( "cAliasCT2" )
				cAliasCT2->(dbCloseArea ())
			Endif

		Else
		#ENDIF
		bCond	:= {||.T.}

		If cTipo == "1"
			cValid := "CT2_CREDIT>='" + cContaIni + "'.And." +;
				"CT2_CREDIT<='" + cContaFim + "'"
			cVldEnt := "CT2_CCC>='" + cCustoIni + "'.And." +;
				"CT2_CCC <='"		+ cCustoFim	+ "'.And." +;
				"CT2_ITEMC >='"	+ cItemIni		+ "'.And." +;
				"CT2_ITEMC <='"	+ cItemFim		+ "'.And." +;
				"CT2_EC05CR >='"	+ cNitIni		+ "'.And." +;
				"CT2_EC05CR <='"	+ cNitFim		+ "'"
			bCond 	:= { ||CT2->CT2_CREDIT >= cContaIni .And. CT2->CT2_CREDIT <= cContaFim}
		ElseIf cTipo == "2"
			cValid := 	"CT2_CCC >= '" + cCustoIni + "' .And. " +;
				"CT2_CCC <= '" + cCustoFim + "'"
			cVldEnt := "CT2_CREDIT >= '" + cContaIni + "' .And. " +;
				"CT2_CREDIT <= '"	+ cContaFim	+ "' .And. " +;
				"CT2_ITEMC >= '"	+ cItemIni		+ "' .And. " +;
				"CT2_ITEMC <= '"	+ cItemFim		+ "' .And. " +;
				"CT2_EC05CR >= '"	+ cNitIni		+ "' .And. " +;
				"CT2_EC05CR <= '"	+ cNitFim		+ "'"
		ElseIf cTipo == "3"
			cValid := "CT2_ITEMC >= '" + cItemIni + "' .And. " +;
				"CT2_ITEMC <= '" + cItemFim + "'"
			cVldEnt := 	"CT2_CREDIT >= '" + cContaIni + "' .And. " +;
				"CT2_CREDIT <= '"	+ cContaFim	+ "' .And. " +;
				"CT2_CCC >= '"	+ cCustoIni	+ "' .And. " +;
				"CT2_CCC <= '"	+ cCustoFim	+ "' .And. " +;
				"CT2_EC05CR >= '"	+ cNitIni		+ "' .And. " +;
				"CT2_EC05CR <= '"	+ cNitFim		+ "'"
		ElseIf cTipo == "4"
			cValid := "CT2_EC05CR >= '" + cNitIni + "' .And. " +;
				"CT2_EC05CR <= '" + cNitFim + "'"
			cVldEnt := "CT2_CREDIT >= '" + cContaIni + "' .And. " +;
				"CT2_CREDIT <= '"	+ cContaFim	+ "' .And. " +;
				"CT2_CCC >= '"	+ cCustoIni	+ "' .And. " +;
				"CT2_CCC <= '"	+ cCustoFim	+ "' .And. " +;
				"CT2_ITEMC >= '"	+ cItemIni		+ "' .And. " +;
				"CT2_ITEMC <= '"	+ cItemFim		+ "'"
		EndIf

		If lUFilter	// ADICIONA O FILTRO DEFINIDO PELO USUÁRIO SE NÃO ESTIVER EM BRANCO
			If !Empty(cVldEnt)
				cVldEnt  += " .And. "	// SE JÁ TIVER CONTEUDO, ADICIONA ".AND."
			EndIf
		Endif

		cVldEnt  += cUFilter	// ADICIONA O FILTRO DE USUÁRIO

		If cTipo == "1"	// TRATAMENTO CONTAS A CREDITO
			dbSelectArea("CT2")
			CT2->(dbSetOrder(3))

			dbSelectArea("CT1")
			CT1->(dbSetOrder(3))
			cFilCT1	:= xFilial("CT1")
			cFilCT2	:= xFilial("CT2")
			cContaIni	:= If(Empty(cContaIni),"",cContaIni)	// Se tiver espacos em branco usa "" p/ seek
			CT1->(dbSeek(cFilCT1+"2"+cContaIni,.T.))	// Procura inicial analitica

			While CT1->(!Eof()) .and. CT1->CT1_FILIAL == cFilCT1 .And. CT1->CT1_CONTA <= cContaFim
				dbSelectArea("CT2")
				MsSeek(cFilCT2+CT1->CT1_CONTA+DTOS(dDataIni),.T.)
				While !Eof() .And. CT2->CT2_FILIAL == cFilCT2 .And. CT2->CT2_CREDIT == CT1->CT1_CONTA .and. CT2->CT2_DATA <= dDataFim

					If CT2->CT2_VALOR = 0
						CT2->(dbSkip())
						Loop
					EndIf

					If (CT2->CT2_DC == "2" .Or. CT2->CT2_DC == "3") .And. &(cValid) .And. &(cVldEnt) .And. CT2->CT2_TPSALD == cSaldo
						If Empty(c2Moeda)
							If CT2->CT2_MOEDLC <> cMoeda
								CT2->(dbSkip())
								Loop
							EndIF
						Else
							If !(&(cFilMoeda))
								CT2->(dbSkip())
								Loop
							EndIf
						EndIf
						CT2->(CTBR821GrR(lJunta,cMoeda,cSaldo,"2",c2Moeda,cAliasCT2,nTipo))
					Endif
					dbSelectArea("CT2")
					CT2->(dbSkip())
				EndDo
				CT1->(dbSkip())
			EndDo
		Else
			dbSelectArea("CT2")

			cTabCad	:= "CTT"
			cEntIni	:= cCustoIni
			bCond		:= { || CT2->CT2_CCC == CTT->CTT_CUSTO}
			bCondCad	:= { || .T.}
			CT2->(dbSetOrder(5))

			If cTipo == "3"
				cTabCad	:= "CTD"
				cEntIni	:= cItemIni
				bCond		:= { || CT2->CT2_ITEMC == CTD->CTD_ITEM}
				CT2->(dbSetOrder(7))
			ElseIf cTipo == "4"
				cTabCad	:= "CTH"
				cEntIni	:= cNitIni
				bCond		:= { || CT2->CT2_EC05CR == CV0->CV0_CODIGO}
				CT2->(dbSetOrder(9))
			EndIf

			dbSelectArea(cTabCad)
			dbSetOrder(2)
			cFilEnt	:= xFilial(cTabCad)
			cFilCT2	:= xFilial("CT2")
			cEntIni	:= If(Empty(cEntIni),"",cEntIni)	// Se tiver espacos em branco usa "" p/ seek
			dbSeek(cFilEnt+"2"+cEntIni,.T.)	// Procura inicial analitica

			If cTipo == "2"
				bCondCad := {|| CTT->CTT_FILIAL == cFilEnt .and. CTT->CTT_CUSTO <= cCustoFim }
			ElseIf cTipo == "3"
				bCondCad := {|| CTD->CTD_FILIAL == cFilEnt .and. CTD->CTD_ITEM <= cItemFim }
			ElseIf cTipo == "4"
				bCondCad := {|| CTH->CTH_FILIAL == cFilEnt .and. CV0->CV0_CODIGO <= cNitFim }
			EndIf

			While (cTabCad)->(!Eof()) .and. Eval(bCondCad)	// WHILE DO CADASTRO DE ENTIDADES

				dbSelectArea("CT2")
				If cTipo == "2"
					MsSeek(cFilCT2+CTT->CTT_CUSTO+DTOS(dDataIni),.T.)
				ElseIf cTipo == "3"
					MsSeek(cFilCT2+CTD->CTD_ITEM+DTOS(dDataIni),.T.)
				Else
					MsSeek(cFilCT2+CV0->CV0_CODIGO+DTOS(dDataIni),.T.)
				EndIf

				dbSelectArea("CT2")	// WHILE CT2 - CREDITO
				While CT2->(!Eof()) .And. CT2->CT2_FILIAL == cFilCT2 .and. Eval(bCond) .and. CT2->CT2_DATA <= dDataFim

					If CT2->CT2_VALOR = 0
						CT2->(dbSkip())
						Loop
					EndIf

					If Empty(c2Moeda)
						If CT2->CT2_MOEDLC <> cMoeda
							CT2->(dbSkip())
							Loop
						EndIF
					Else
						If !(&(cFilMoeda))
							CT2->(dbSkip())
							Loop
						EndIf
					EndIf

					If (CT2->CT2_DC == "2" .Or. CT2->CT2_DC == "3") .And. &(cVldEnt) .And. CT2->CT2_TPSALD == cSaldo
						CT2->(CTBR821GrR(lJunta,cMoeda,cSaldo,"2",c2Moeda,cAliasCT2,nTipo))
					Endif
					dbSelectArea("CT2")
					Ct2->(dbSkip())
				EndDo
				cTabCad->(dbSkip())
			EndDo
		EndIf

		#IFDEF TOP
		EndIf
	#ENDIF

	If lNoMov .or. lSldAnt
		If cTipo == "1"
			dbSelectArea("CT1")
			CT1->(dbSetOrder(3))
			IndRegua(	Alias(),CriaTrab(nil,.f.),IndexKey(),,;
				"CT1_FILIAL == '" + xFilial("CT1") + "' .And. CT1_CONTA >= '" + cContaI + "' .And. CT1_CONTA <= '" +;
				cContaF + "' .And. CT1_CLASSE = '2'",STR0043)	//"Seleccionando Registros..."
			cCpoChave := "CT1_CONTA"
			cTmpChave := "CONTA"
		ElseIf cTipo == "2"
			dbSelectArea("CTT")
			CTT->(dbSetOrder(2))
			IndRegua(	Alias(),CriaTrab(nil,.f.),IndexKey(),,;
				"CTT_FILIAL == '" + xFilial("CTT") + "' .And. CTT_CUSTO >= '" + cCustoI + "' .And. CTT_CUSTO <= '" +;
				cCUSTOF + "' .And. CTT_CLASSE == '2'",STR0043)	//"Seleccionando Registros..."
			cCpoChave := "CTT_CUSTO"
			cTmpChave := "CCUSTO"
		ElseIf ctipo == "3"
			dbSelectArea("CTD")
			CTD->(dbSetOrder(2))
			IndRegua(	Alias(),CriaTrab(nil,.f.),IndexKey(),,;
				"CTD_FILIAL == '" + xFilial("CTD") + "' .And. CTD_ITEM >= '" + cItemI + "' .And. CTD_ITEM <= '" +;
				cITEMF + "' .And. CTD_CLASSE == '2'",STR0043)	//"Seleccionando Registros..."
			cCpoChave := "CTD_ITEM"
			cTmpChave := "ITEM"
		ElseIf ctipo == "4"
			dbSelectArea("CV0")
			CV0->(dbSetOrder(1))
			IndRegua(	Alias(),CriaTrab(nil,.f.),IndexKey(),,;
				"CV0_FILIAL == '" + xFilial("CTH") + "' .and. CV0_PLANO='01' .And. CV0_CODIGO >= '" + cNitI + "' .And. CV0_CODIGO <= '" +;
				cNitF + "' .And. CV0_CLASSE == '2'",STR0043) //"Seleccionando Registros..."
			cCpoChave := "CV0_CODIGO"
			cTmpChave := "NIT"
		EndIf

		cAlias := Alias()

		While ! Eof()
			dbSelectArea("cArqTmp")
			cKey2Seek	:= &(cAlias + "->" + cCpoChave)
			If !cArqTmp->(DbSeek(cKey2Seek))
				If lNoMov
					//CTBR821GrN(cKey2Seek,dDataIni,cTmpChave)
					CTBR82_(cKey2Seek,dDataIni,cTmpChave)
				ElseIf cTipo == "1"	// SOMENTE PARA O RAZAO POR CONTA
					// TRATA OS DADOS PARA A PERGUNTA "IMPRIME CONTA SEM MOVIMENTO" = "NAO C/ SLD.ANT."
					If SaldoCT7Fil(cKey2Seek,dDataIni,cMoeda,cSaldo,'CTBR821')[6] <> 0 .and. cArqTMP->CONTA <> cKey2Seek
						// SE TIVER SALDO ANTERIOR E NÃO TIVER MOVIMENTO GRAVADO
						//CTBR821GrN(cKey2Seek,dDataIni,cTmpChave)
						CTBR82_(cKey2Seek,dDataIni,cTmpChave)
					Endif
				EndIf
			Endif
			DbSelectArea(cAlias)
			cArqTmp->(dbSkip())
		EndDo

		DbSelectArea(cAlias)
		DbClearFil()
		RetIndex(cAlias)
	Endif

	CtbTmpErase(cTmpCT2Fil)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CTBR821GrR³ Autor ³ Marco A. Gonzalez     ³ Data ³ 27/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Guarda registros en archivo temporal - Razon               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ CTBR821GrR(ExpL1,ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpN1)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpL1 = Si junta CC o no                                   ³±±
±±³           ³ ExpC1 = Moneda                                             ³±±
±±³           ³ ExpC2 = Tipo de saldo                                      ³±±
±±            ³ ExpC3 = Tipo de lanzamiento                                ³±±
±±³           ³ ExpC4 = Indica moneda 2 para ser incluida en el informe    ³±±
±±³           ³ ExpC5 = Alias con el conteudo seleccionado de CT2          ³±±
±±³           ³ ExpN1 = Tipo                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR821GrR(lJunta,cMoeda,cSaldo,cTipo,c2Moeda,cAliasCT2,nTipo)
	Local cConta
	Local cContra
	Local cCusto
	Local cItem
	Local cNit
	Local cChave			:= ""
	Local lImpCPartida	:= GetNewPar("MV_IMPCPAR",.T.)	// Se .T., IMPRIME Contra-Partida para TODOS os tipos de lançamento (Débito, Credito e Partida-Dobrada),
                                                  		// se .F., NÃO IMPRIME Contra-Partida para NENHUM   tipo  de lançamento.
	Default cAliasCT2		:= "CT2"

	If !Empty(c2Moeda)
		If cTipo == "1"
			cChave	:=	(cAliasCT2)->(CT2_DEBITO+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_EMPORI+CT2_FILORI)
		Else
			cChave	:=	(cAliasCT2)->(CT2_CREDIT+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_EMPORI+CT2_FILORI)
		EndIf
	EndIf

	If cTipo == "1"
		cConta		:= (cAliasCT2)->CT2_DEBITO
		cContra		:= (cAliasCT2)->CT2_CREDIT
		cCusto		:= (cAliasCT2)->CT2_CCD
		cItem		:= (cAliasCT2)->CT2_ITEMD
		cNit		:= (cAliasCT2)->CT2_EC05DB
	EndIf
	If cTipo == "2"
		cConta		:= (cAliasCT2)->CT2_CREDIT
		cContra		:= (cAliasCT2)->CT2_DEBITO
		cCusto		:= (cAliasCT2)->CT2_CCC
		cItem		:= (cAliasCT2)->CT2_ITEMC
		cNit		:= (cAliasCT2)->CT2_EC05CR
	EndIf

	dbSelectArea("cArqTmp")
	dbSetOrder(1)
	If !Empty(c2Moeda)
		If MsSeek(cChave,.F.)
			Reclock("cArqTmp",.F.)
		Else
			RecLock("cArqTmp",.T.)
		EndIf
	Else
		RecLock("cArqTmp",.T.)
	EndIf

	Replace DATAL		With (cAliasCT2)->CT2_DATA
	Replace TIPO		With cTipo
	Replace LOTE		With (cAliasCT2)->CT2_LOTE
	Replace SUBLOTE		With (cAliasCT2)->CT2_SBLOTE
	Replace DOC			With (cAliasCT2)->CT2_DOC
	Replace LINHA		With (cAliasCT2)->CT2_LINHA
	Replace CONTA		With cConta

	If lImpCPartida
		Replace XPARTIDA	With cContra
	EndIf

	Replace CCUSTO		With cCusto
	Replace ITEM		With cItem
	Replace NIT			With cNit
	Replace HISTORICO	With (cAliasCT2)->CT2_HIST
	Replace EMPORI		With (cAliasCT2)->CT2_EMPORI
	Replace FILORI		With (cAliasCT2)->CT2_FILORI
	Replace SEQHIST		With (cAliasCT2)->CT2_SEQHIST
	Replace SEQLAN		With (cAliasCT2)->CT2_SEQLAN
	Replace NOMOV		With .F.	// Conta com movimento

	If cPaisLoc == "COL"
		Replace SEGOFI	With IIF( EMPTY( (cAliasCT2)->CT2_SEGOFI ) , (cAliasCT2)->CT2_LOTE+"/"+(cAliasCT2)->CT2_SBLOTE+"/"+(cAliasCT2)->CT2_DOC+"/"+(cAliasCT2)->CT2_LINHA , (cAliasCT2)->CT2_SEGOFI )	// Conta com movimento
	Else
		Replace SEGOFI	With (cAliasCT2)->CT2_SEGOFI	// Conta com movimento
	EndIf

	If cPaisLoc $ "CHI|ARG"
		Replace SEGOFI With (cAliasCT2)->CT2_SEGOFI	// Correlativo para Chile
	EndIf

	If Empty(c2Moeda)	//Se nao for Razao em 2 Moedas
		If cTipo == "1"
			Replace LANCDEB	With LANCDEB + (cAliasCT2)->CT2_VALOR
		EndIf
		If cTipo == "2"
			Replace LANCCRD	With LANCCRD + (cAliasCT2)->CT2_VALOR
		EndIf
		If (cAliasCT2)->CT2_DC == "3"
			Replace TIPO	With cTipo
		Else
			Replace TIPO 	With (cAliasCT2)->CT2_DC
		EndIf
	Else	//Se for Razao em 2 Moedas
		If (nTipo = 1 .Or. nTipo = 3) .And. (cAliasCT2)->CT2_MOEDLC = cMoeda	//Se Imprime Valor na Moeda ou ambos
			If cTipo == "1"
				Replace LANCDEB With (cAliasCT2)->CT2_VALOR
			Else
				Replace LANCCRD With (cAliasCT2)->CT2_VALOR
			EndIf
		EndIf
		If (nTipo = 2 .Or. nTipo = 3) .And. (cAliasCT2)->CT2_MOEDLC = c2Moeda	//Se Imprime Moeda Corrente ou Ambas
			If cTipo == "1"
				Replace LANCDEB_1	With (cAliasCT2)->CT2_VALOR
			Else
				Replace LANCCRD_1	With (cAliasCT2)->CT2_VALOR
			Endif
		EndIf
		If LANCDEB_1 <> 0 .And. LANCDEB <> 0
			Replace TXDEBITO  	With LANCDEB_1 / LANCDEB
		Endif
		If LANCCRD_1 <> 0 .And. LANCCRD <> 0
			Replace TXCREDITO 	With LANCCRD_1 / LANCCRD
		EndIf
		If (cAliasCT2)->CT2_DC == "3"
			Replace TIPO	With cTipo
		Else
			Replace TIPO 	With (cAliasCT2)->CT2_DC
		EndIf
	EndIf

	If nTipo = 1 .And. (LANCDEB + LANCCRD) = 0
		DbDelete()
	ElseIf nTipo = 2 .And. (LANCDEB_1 + LANCCRD_1) = 0
		DbDelete()
	Endif
	If ! Empty(c2Moeda) .And. LANCDEB + LANCDEB_1 + LANCCRD + LANCCRD_1 = 0
		DbDelete()
	Endif
	MsUnlock()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ CTBR821GrN ³ Autor ³ Marco A. Gonzalez   ³ Data ³ 27/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Guarda registros en archivo temporal sin movimiento.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ CTBR821GrN(ExpC1,ExpD1,ExpC2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpC1 = Contenido a ser guardado en el campo clave de      ³±±
±±³           ³         a cuerdo con la razon de impresion.                ³±±
±±³           ³ ExpD1 = Fecha para verificacion de movimiento de cuenta.   ³±±
±±³           ³ ExpC2 = Nombre del campo a escribir temporal.              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//Function CTBR821GrN(cConteudo,dDataL,cCpoTmp)
Function CTBR82_(cConteudo,dDataL,cCpoTmp)

	dbSelectArea("cArqTmp")
	dbSetOrder(1)

	RecLock("cArqTmp",.T.)
	Replace &(cCpoTmp)	With cConteudo
	If cCpoTmp = "CONTA"
		Replace HISTORICO		With STR0044	//"CUENTA SIN MOVIMIENTO EN EL PERIODO"
	ElseIf cCpoTmp = "CCUSTO"
		Replace HISTORICO		With Upper(AllTrim(CtbSayApro("CTT"))) + " "  + STR0045	//"SIN MOVIMIENTO EN EL PERIODO"
	ElseIf cCpoTmp = "ITEM"
		Replace HISTORICO		With Upper(AllTrim(CtbSayApro("CTD"))) + " "  + STR0045	//"SIN MOVIMIENTO EN EL PERIODO"
	ElseIf cCpoTmp = "NIT"
		Replace HISTORICO		With Upper(AllTrim("NIT")) + " "  + STR0045	//"SIN MOVIMIENTO EN EL PERIODO"
	Endif
	Replace DATAL 		WITH dDataL
	// Grava filial do sistema para uso no relatorio
	Replace FILORI		With cFilAnt
	MsUnlock()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CTBR821Snt³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 05/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Imprime cuenta sintetica de cuenta razon                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ CTBR821Snt(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Cuenta Sintetica	                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpC1 = Cuenta                                             ³±±
±±³           ³ ExpC2 = Descripcion de Cuenta Sintetica                    ³±±
±±³           ³ ExpC3 = Moneda                                             ³±±
±±³           ³ ExpC4 = Descripcion de Cuenta                              ³±±
±±³           ³ ExpC5 = Codigo reducido                                    ³±±
±±³           ³ ExpC6 = Descripcion de Moneda                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR821Snt(cConta,cDescSint,cMoeda,cDescConta,cCodRes,cMoedaDesc)

	Local aSaveArea		:= GetArea()

	Local nPosCT1	//Guarda a posicao no CT1
	Local cContaPai		:= ""
	Local cContaSint	:= ""

	// seta o default da descrição da moeda para a moeda corrente
	Default cMoedaDesc	:= cMoeda

	dbSelectArea("CT1")
	CT1->(dbSetOrder(1))
	If CT1->(dbSeek(xFilial("CT1")+cConta))
		nPosCT1	:= Recno()
		cDescConta	:= &("CT1->CT1_DESC" + cMoedaDesc )

		If Empty( cDescConta )
			cDescConta  := CT1->CT1_DESC01
		Endif

		cCodRes	:= CT1->CT1_RES
		cContaPai	:= CT1->CT1_CTASUP

		If CT1->(dbSeek(xFilial("CT1")+cContaPai))
			cContaSint	:= CT1->CT1_CONTA
			cDescSint	:= &("CT1->CT1_DESC" + cMoedaDesc )

			If Empty(cDescSint)
				cDescSint := CT1->CT1_DESC01
			Endif
		EndIf

		dbGoto(nPosCT1)
	EndIf

	RestArea(aSaveArea)

Return cContaSint

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CTBR821Qry³ Autor ³ Marco A. Gonzalez     ³ Data ³ 27/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Realiza la filtracion de los registros de razon             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³CTBR821Qry(ExpO1,ExpO2,ExpO3,ExpL1,cContaIni,cContaFim,     ³±±
±±³           ³   cCustoIni,cCustoFim, cItemIni,cItemFim,cNitIni,cNitFim,  ³±±
±±³           ³   cMoeda,dDataIni,dDataFim,aSetOfBook,lNoMov,cSaldo,lJunta,³±±
±±³           ³   cTipo)                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpO1 = Objeto oMeter                                      ³±±
±±³           ³ ExpO2 = Objeto oText                                       ³±±
±±³           ³ ExpO3 = Objeto oDlg                                        ³±±
±±³           ³ ExpL1 = Acao do Codeblock                                  ³±±
±±³           ³ ExpC2 = Conta Inicial                                      ³±±
±±³           ³ ExpC3 = Conta Final                                        ³±±
±±³           ³ ExpC4 = C.Custo Inicial                                    ³±±
±±³           ³ ExpC5 = C.Custo Final                                      ³±±
±±³           ³ ExpC6 = Item Inicial                                       ³±±
±±³           ³ ExpC7 = Cl.Valor Inicial                                   ³±±
±±³           ³ ExpC8 = Cl.Valor Final                                     ³±±
±±³           ³ ExpC9 = Moeda                                              ³±±
±±³           ³ ExpD1 = Data Inicial                                       ³±±
±±³           ³ ExpD2 = Data Final                                         ³±±
±±³           ³ ExpA1 = Matriz aSetOfBook                                  ³±±
±±³           ³ ExpL2 = Indica se imprime movimento zerado ou nao.         ³±±
±±³           ³ ExpC10= Tipo de Saldo                                      ³±±
±±³           ³ ExpL3 = Indica se junta CC ou nao.                         ³±±
±±³           ³ ExpC11= Tipo do lancamento                                 ³±±
±±³           ³ c2Moeda = Indica moeda 2 a ser incluida no relatorio       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR821Qry(oMeter,oText,oDlg,lEnd,cContaIni,cContaFim,cCustoIni,cCustoFim,;
		cItemIni,cItemFim,cNitIni,cNitFim,cMoeda,dDataIni,dDataFim,;
		aSetOfBook,lNoMov,cSaldo,lJunta,cTipo,c2Moeda,cUFilter,lSldAnt,aSelFil)

	Local aSaveArea		:= GetArea()
	Local nMeter		:= 0
	Local cQuery		:= ""
	Local aTamVlr		:= TAMSX3("CT2_VALOR")
	Local lNoMovim		:= .F.
	Local cContaAnt		:= ""
	Local cCampUSU		:= ""
	Local aStrSTRU		:= {}
	Local nStr			:= 0
	Local cQryFil		:= '' // variavel de condicional da query
	Local lImpCPartida	:= GetNewPar( "MV_IMPCPAR" , .T.)	// Se .T., IMPRIME Contra-Partida para TODOS os tipos de lançamento (Débito, Credito e Partida-Dobrada),
																	// se .F., NÃO IMPRIME Contra-Partida para NENHUM   tipo  de lançamento.
	Local cTmpCT2Fil
	Default lSldAnt		:= .F.
	Default aSelFil		:= {}

	// trataviva para o filtro de multifiliais
	cQryFil := " CT2.CT2_FILIAL " + GetRngFil( aSelFil, "CT2", .T., @cTmpCT2Fil )

	oMeter:SetTotal(CT2->(RecCount()))
	oMeter:Set(0)

	cQuery	:= " SELECT CT1_CONTA CONTA, ISNULL(CT2_CCD,'') CUSTO,ISNULL(CT2_ITEMD,'') ITEM, ISNULL(CT2_EC05DB,'') NIT, ISNULL(CT2_DATA,'') DDATA, ISNULL(CT2_TPSALD,'') TPSALD, "
	cQuery	+= " ISNULL(CT2_DC,'') DC, ISNULL(CT2_LOTE,'') LOTE, ISNULL(CT2_SBLOTE,'') SUBLOTE, ISNULL(CT2_DOC,'') DOC, ISNULL(CT2_LINHA,'') LINHA, ISNULL(CT2_CREDIT,'') XPARTIDA, ISNULL(CT2_HIST,'') HIST, ISNULL(CT2_SEQHIS,'') SEQHIS, ISNULL(CT2_SEQLAN,'') SEQLAN, '1' TIPOLAN, "

	//****************************************************
	//* TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO *
	//****************************************************
	cCampUSU := ""	// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
	If !Empty(cUFilter)	// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
		aStrSTRU := CT2->(dbStruct())	// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
		nStruLen := Len(aStrSTRU)
		For nStr := 1 to nStruLen	// LE A ESTRUTURA DA TABELA
			cCampUSU += aStrSTRU[nStr][1]+","	// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
		Next
	Endif
	cQuery	+= cCampUSU	// ADICIONA OS CAMPOS NA QUERY

	cQuery	+= " ISNULL(CT2_VALOR,0) VALOR, ISNULL(CT2_EMPORI,'') EMPORI, ISNULL(CT2_FILORI,'') FILORI"
	If cPaisLoc $ "CHI|ARG|PER"
		cQuery	+= ", ISNULL(CT2_SEGOFI,'') SEGOFI"
	EndIf

	cQuery += " FROM "+ RetSqlName("CT1") + " CT1 LEFT JOIN " + RetSqlName("CT2") + " CT2 "
	cQuery += " ON " + cQryFil

	cQuery	+= " AND CT2.CT2_DEBITO = CT1.CT1_CONTA"
	cQuery	+= " AND CT2.CT2_DATA >= '"		+ DTOS(dDataIni)	+ "' AND CT2.CT2_DATA <= '"		+ DTOS(dDataFim)	+ "'"
	cQuery	+= " AND CT2.CT2_CCD >= '"		+ cCustoIni			+ "' AND CT2.CT2_CCD <= '"		+ cCustoFim			+ "'"
	cQuery	+= " AND CT2.CT2_ITEMD >= '"	+ cItemIni			+ "' AND CT2.CT2_ITEMD <= '"	+ cItemFim			+ "'"
	cQuery	+= " AND CT2.CT2_EC05DB >= '"	+ cNitIni			+ "' AND CT2.CT2_EC05DB <= '"	+ cNitFim			+ "'"
	cQuery	+= " AND CT2.CT2_TPSALD = '"	+ cSaldo			+ "'"
	cQuery	+= " AND CT2.CT2_MOEDLC = '"	+ cMoeda			+ "'"
	cQuery	+= " AND (CT2.CT2_DC = '1' OR CT2.CT2_DC = '3') "
	cQuery	+= " AND CT2_VALOR <> 0 "
	cQuery	+= " AND CT2.D_E_L_E_T_ = ' ' "
	cQuery	+= " WHERE CT1.CT1_FILIAL = '"	+ xFilial("CT1")	+ "' "
	cQuery	+= " AND CT1.CT1_CLASSE = '2' "
	cQuery	+= " AND CT1.CT1_CONTA >= '"	+ cContaIni + "' AND CT1.CT1_CONTA <= '" + cContaFim + "'"
	cQuery	+= " AND CT1.D_E_L_E_T_ = '' "
	cQuery	+= " UNION "
	cQuery	+= " SELECT CT1_CONTA CONTA, ISNULL(CT2_CCC,'') CUSTO, ISNULL(CT2_ITEMC,'') ITEM, ISNULL(CT2_EC05CR,'') NIT, ISNULL(CT2_DATA,'') DDATA, ISNULL(CT2_TPSALD,'') TPSALD, "
	cQuery	+= " ISNULL(CT2_DC,'') DC, ISNULL(CT2_LOTE,'') LOTE, ISNULL(CT2_SBLOTE,'')SUBLOTE, ISNULL(CT2_DOC,'') DOC, ISNULL(CT2_LINHA,'') LINHA, ISNULL(CT2_DEBITO,'') XPARTIDA, ISNULL(CT2_HIST,'') HIST, ISNULL(CT2_SEQHIS,'') SEQHIS, ISNULL(CT2_SEQLAN,'') SEQLAN, '2' TIPOLAN, "

	//****************************************************
	//* TRATAMENTO PARA O FILTRO DE USUÁRIO NO RELATORIO *
	//****************************************************
	cCampUSU  := ""	// DECLARA VARIAVEL COM OS CAMPOS DO FILTRO DE USUÁRIO
	If !Empty(cUFilter)	// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
		aStrSTRU := CT2->(dbStruct())	// OBTEM A ESTRUTURA DA TABELA USADA NA FILTRAGEM
		nStruLen := Len(aStrSTRU)
		For nStr := 1 to nStruLen	// LE A ESTRUTURA DA TABELA
			cCampUSU += aStrSTRU[nStr][1]+","	// ADICIONANDO OS CAMPOS PARA FILTRAGEM POSTERIOR
		Next
	Endif

	cQuery	+= cCampUSU	// ADICIONA OS CAMPOS NA QUERY
	cQuery	+= " ISNULL(CT2_VALOR,0) VALOR, ISNULL(CT2_EMPORI,'') EMPORI, ISNULL(CT2_FILORI,'') FILORI "

	If cPaisLoc $ "CHI|ARG|PER"
		cQuery	+= ", ISNULL(CT2_SEGOFI,'') SEGOFI"
	EndIf

	cQuery += " FROM "+RetSqlName("CT1")+ ' CT1 LEFT JOIN '+ RetSqlName("CT2") + ' CT2 '
	cQuery += " ON " + cQryFil
	cQuery	+= " AND CT2.CT2_CREDIT =  CT1.CT1_CONTA "
	cQuery	+= " AND CT2.CT2_DATA >= '"		+ DTOS(dDataIni)	+ "' AND CT2.CT2_DATA <= '"		+ DTOS(dDataFim)	+ "'"
	cQuery	+= " AND CT2.CT2_CCC >= '"	 	+ cCustoIni			+ "' AND CT2.CT2_CCC <= '"		+ cCustoFim			+ "'"
	cQuery	+= " AND CT2.CT2_ITEMC >= '" 	+ cItemIni			+ "' AND CT2.CT2_ITEMC <= '"	+ cItemFim			+ "'"
	cQuery	+= " AND CT2.CT2_EC05CR >= '"	+ cNitIni			+ "' AND CT2.CT2_EC05CR <= '"	+ cNitFim			+ "'"
	cQuery	+= " AND CT2.CT2_TPSALD = '"	+ cSaldo			+ "'"
	cQuery	+= " AND CT2.CT2_MOEDLC = '"	+ cMoeda			+ "'"
	cQuery	+= " AND (CT2.CT2_DC = '2' OR CT2.CT2_DC = '3') "
	cQuery	+= " AND CT2_VALOR <> 0 "
	cQuery	+= " AND CT2.D_E_L_E_T_ = ' ' "
	cQuery	+= " WHERE CT1.CT1_FILIAL = '"	+ xFilial("CT1")	+ "' "
	cQuery	+= " AND CT1.CT1_CLASSE = '2' "
	cQuery	+= " AND CT1.CT1_CONTA >= '"	+ cContaIni		+ "' AND CT1.CT1_CONTA <= '"	+ cContaFim	+ "'"
	cQuery	+= " AND CT1.D_E_L_E_T_ = ''"

	cQuery := ChangeQuery(cQuery)

	//MemoWrite( 'c:\CTBR821.txt', cQuery )
	If Select("cArqCT2") > 0
		dbSelectArea("cArqCT2")
		cArqCT2->(dbCloseArea())
	Endif

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"cArqCT2",.T.,.F.)

	TcSetField("cArqCT2","CT2_VLR"+cMoeda,"N",aTamVlr[1],aTamVlr[2])
	TcSetField("cArqCT2","DDATA","D",8,0)

	If !Empty(cUFilter)	// SE O FILTRO DE USUÁRIO NAO ESTIVER VAZIO
		For nStr := 1 to nStruLen	// LE A ESTRUTURA DA TABELA
			If aStrSTRU[nStr][2] <> "C" .and. cArqCT2->(FieldPos(aStrSTRU[nStr][1])) > 0
				TcSetField("cArqCT2",aStrSTRU[nStr][1],aStrSTRU[nStr][2],aStrSTRU[nStr][3],aStrSTRU[nStr][4])
			EndIf
		Next
	Endif

	dbSelectarea("cArqCT2")

	dbSelectarea("cArqCT2")
	If Empty(cUFilter)
		cUFilter := ".T."
	Endif

	While !Eof()
		If Empty(cArqCT2->DDATA) //Se nao existe movimento
			cContaAnt	:= cArqCT2->CONTA
			cArqCT2->(dbSkip())
			If Empty(cArqCT2->DDATA) .And. cContaAnt == cArqCT2->CONTA
				lNoMovim	:= .T.
			EndIf
		Endif

		If &("cArqCT2->("+cUFilter+")")
			If lNoMovim
				If lNoMov
					If CtbExDtFim("CT1")
						dbSelectArea("CT1")
						CT1->(dbSetOrder(1))
						If MsSeek(xFilial()+cArqCT2->CONTA)
							If CtbVlDtFim("CT1",dDataIni)
							//	CTBR821GrN(cArqCT2->CONTA,dDataIni,"CONTA")	//Esta sendo passado "CONTA" fixo, porque essa funcao esta sendo
								CTBR82_(cArqCT2->CONTA,dDataIni,"CONTA")	//Esta sendo passado "CONTA" fixo, porque essa funcao esta sendo
							EndIf	//chamada somente para o CTBR821
						EndIf
					Else
						//CTBR821GrN(cArqCT2->CONTA,dDataIni,"CONTA")	//Esta sendo passado "CONTA" fixo, porque essa funcao esta sendo
						CTBR82_(cArqCT2->CONTA,dDataIni,"CONTA")	//Esta sendo passado "CONTA" fixo, porque essa funcao esta sendo
					EndIf	//chamada somente para o CTBR821
				ElseIf lSldAnt
					If SaldoCT7Fil(cArqCT2->CONTA,dDataIni,cMoeda,cSaldo,'CTBR821')[6] <> 0 .and. cArqTMP->CONTA <> cArqCT2->CONTA
					   //CTBR821GrN(cArqCT2->CONTA,dDataIni,"CONTA")
						CTBR82_(cArqCT2->CONTA,dDataIni,"CONTA")
					Endif
				EndIf
			Else
				RecLock("cArqTmp",.T.)
				Replace DATAL	With cArqCT2->DDATA
				Replace TIPO	With cArqCT2->DC
				Replace LOTE	With cArqCT2->LOTE
				Replace SUBLOTE	With cArqCT2->SUBLOTE
				Replace DOC		With cArqCT2->DOC
				Replace LINHA	With cArqCT2->LINHA
				Replace CONTA	With cArqCT2->CONTA
				Replace CCUSTO	With cArqCT2->CUSTO
				Replace ITEM	With cArqCT2->ITEM
				Replace NIT		With cArqCT2->NIT

				If lImpCPartida
					Replace XPARTIDA	With cArqCT2->XPARTIDA
				EndIf

				Replace HISTORICO	With cArqCT2->HIST
				Replace EMPORI		With cArqCT2->EMPORI
				Replace FILORI		With cArqCT2->FILORI
				Replace SEQHIST		With cArqCT2->SEQHIS
				Replace SEQLAN		With cArqCT2->SEQLAN

				If cPaisLoc $ "CHI|ARG|PER"
					Replace SEGOFI With cArqCT2->SEGOFI// Correlativo para Chile
				EndIf

				If cArqCT2->TIPOLAN = '1'
					Replace LANCDEB	With LANCDEB + cArqCT2->VALOR
				EndIf
				If cArqCT2->TIPOLAN = '2'
					Replace LANCCRD	With LANCCRD + cArqCT2->VALOR
				EndIf
				MsUnlock()
			Endif
		EndIf
		lNoMovim	:= .F.
		dbSelectArea("cArqCT2")
		cArqCT2->(dbSkip())
		nMeter++
		oMeter:Set(nMeter)
	Enddo

	CtbTmpErase(cTmpCT2Fil)

	RestArea(aSaveArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CTBR821SX1³ Autor ³  Marco A. Gonzalez  ³ Data ³ 27/12/16   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta as perguntas usadas da SX1.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPerg - Nome do grupo de perguntas.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CTBR821                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBR821SX1(cnPerg)

	PutSx1(cnPerg,"37","Gera Arquivo?","¿Genera Archivo?","Generates file?","MV_CH0","N",1,0,0,"C","","","","","MV_PAR37","Sim","Si","Yes","",;
		"Nao","No","No","","","","","","","","","",{"Informe se deve ser gerado o arquivo magnetico"},{"Generate a magnetic file"},{"Informe si debe generar un arquivo magnetico"})

	PutSx1(cnPerg,"38","Diretorio ?","¿Directorio?","Directory?","MV_CHV","C",40,0,0,"G","","DIR","","","MV_PAR38","","","","",;
		"","","","","","","","","","","","",{"Diretorio do arquivo"},{"Directory file determination"},{"Directorio de los archivos"})

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³CTBR821Ger³ Autor ³ Marco A. Gonzalez   ³ Data ³ 27/04/16   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Gera o arquivo magnético do Diario contabil                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Fiscal Peru - Diario contabil - Arquivo Magnetico          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBR821Ger(cDir)

	Local nHdl	 := 0
	Local cLin	 := ""
	Local cSep	 := "|"
	Local n		 := 0
	Local cArq	 := ""
	Local nCont	 := 0

	FOR nCont := LEN(ALLTRIM(cDir)) TO 1 STEP -1
		IF SUBSTR(cDir,nCont,1) == '\'
			cDir := Substr(cDir,1,nCont)
			EXIT
		ENDIF
	NEXT

	//Nome do arquivo TXT conforme layout (7_2Nombres) - SUNAT
	cArq += "LE"										// Fixo  'LE'
	cArq += AllTrim(SM0->M0_CGC)					// Ruc
	cArq += AllTrim(Str(Year(MV_PAR03)))			// Ano
	cArq += AllTrim(Strzero(Month(MV_PAR03),2))	// Mes
	cArq += "00"		// Fixo '00'
	cArq += "060100"	// Fixo '060100'
	cArq += "00"		// Fixo '00'
	cArq += "1"
	cArq += "1"
	cArq += "1"
	cArq += "1"
	cArq += ".TXT"	// Extensao

	nHdl := fCreate(cDir+cArq)
	If nHdl <= 0
		ApMsgStop(STR0046)	//"Ocurrió un error al crear el archivo"
	Else

		dbSelectArea("cArqTmp")
		cArqTmp->(dbGoTop())
		Do While cArqTmp->(!EOF())
			if cArqTmp->LANCDEB > 0 .or. cArqTmp->LANCCRD > 0
				//01 - Periodo
				cLin :=""
				cLin += SubStr(DTOS(cArqTmp->DATAL),1,6)+"00"
				cLin += cSep

				//02 - Num correlativo
				cLin += AllTrim(cArqTmp->SEGOFI)+cArqTmp->LINHA+IIF(cArqTmp->LANCDEB>0,'D','H')
				cLin += cSep

				//03 - Codigo da conta contabil
				cLin += cArqTmp->CONTA
				cLin += cSep

				//04  - Data da contabilizacao
				cLin += SubStr(DTOC(cArqTmp->DATAL),1,6)+SubStr(DTOS(cArqTmp->DATAL),1,4)
				cLin += cSep

				//05 - Historico
				cLin += cArqTmp->HISTORICO
				cLin += cSep

				//06  - Conta Debito
				cLin += cArqTmp->(Alltrim(Str(cArqTmp->LANCDEB)))
				cLin += cSep

				//07 - Conta Credito
				cLin += cArqTmp->(Alltrim(Str(cArqTmp->LANCCRD)))
				cLin += cSep

				//08 - Estado da Operacao
				cLin += '1'
				cLin += cSep

				cLin += chr(13)+chr(10)
				fWrite(nHdl,cLin)
			endif
			cArqTmp->(dbSkip())
			n:=n+1
		EndDo
		fClose(nHdl)

	EndIf

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SaldtotCVX ³ Autor ³ Pilar S. Albaladejo 			   ³ Data ³ 27/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna os saldos do intervalo de contas e centro de custo		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³SaldtotCVX(cCusIni,cCusFim,cContaIni,cContaFim,dData,cMoeda,cTpSald)	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³nSaldoAtu,nDebito,nCredito,nAtuDeb,nAtuCrd,nSaldoAnt,nAntDeb,nAntCrd   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												 			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Centro de Custo Inicial          				 			 ³±±
±±³          ³ ExpC2 = Centro de Custo Final            				 			 ³±±
±±³          ³ ExpC3 = Conta Final                      				 			 ³±±
±±³          ³ ExpC4 = Conta Final                      				 			 ³±±
±±³          ³ ExpD1 = Data                              			 				 ³±±
±±³          ³ ExpC3 = Moeda                            				 			 ³±±
±±³          ³ ExpC4 = Tipo de Saldo                       				 			 ³±±
±±³          ³ ExpC5 = Filial Especifica                   				 			 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function SldTotCVX(cNitIni,cNitFim,cContaIni,cContaFim,cCustoIni,cCustoFim,cItemIni,cItemFim,dData,cMoeda,cTpSald,aSelFil,lRecDesp0,cRecDesp,dDtZeraRD,;
lImpAntLP,dDataLP,cArqCVX,lConsSaldo)

Local aSaveArea	:= CVX->(GetArea())
Local aSaveAnt	:= GetArea()
Local lNaoAchei	:= .F.
Local nDebito	:= 0					// Valor Debito na Data
Local nCredito 	:= 0					// Valor Credito na Data
Local nAtuDeb  	:= 0					// Saldo Atual Devedor
Local nAtuCrd	:= 0					// Saldo Atual Credor
Local nVlDebAtu := 0					// Valor do Debito Atual
Local nVlCrdAtu := 0                    // Valor do Credito Atual
Local nVlDebAnt := 0					// Valor do Debito Anterior
Local nVlCrdAnt := 0                    // Valor do Credito Anterior
Local nAntDeb	:= 0					// Saldo Anterior Devedor
Local nAntCrd	:= 0					// Saldo Anterior Credor
Local nSaldoAnt := 0					// Saldo Anterior (com sinal)
Local nSaldoAtu := 0					// Saldo Atual (com sinal)
Local cCC
Local cConta
Local nCont		:= 0
Local nTamRecDes:= Len(Alltrim(cRecDesp))
Local aSldRecDes	:= {}
Local nSldRDAtuD	:=	0
Local nSldRDAtuC	:=	0
Local nSldAtuRD		:=	0
Local cContaAux
Local cCustoAux
Local lTeveAPLP
Local nRecOri
Local bCondLP
Local cQryFil	:= ""
Local cTipoSaldo	:= ""
Local lDefTop 		:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Local cCVXTmpFil
Local _lCtbIsCube	:= FindFunction( "CtbIsCube" ) .And. CtbIsCube()
Local cDtSldIni     := cValtochar(year(dData))+"0101"

DEFAULT cTpSald := Iif(Empty(cTpSald),"1",cTpSald)
DEFAULT lConsSaldo:= .F.
DEFAULT lRecDesp0	:= .F.
DEFAULT cRecDesp 	:= ""
DEFAULT dDtZeraRD	:= CTOD("  /  /  ")
DEFAULT lImpAntLp 	:= .F.
DEFAULT dDataLp	  	:= CTOD("  /  /  ")
DEFAULT aSelFil		:= {}
DEFAULT cArqCVX		:= Nil
Private __aTamVlr := TamSX3("CT7_ATUDEB")

cTipoSaldo := StrTran(StrTran(cTpSald,"','",""),";","")
cQryFil := GetRngFil( aSelFil, "CVX", .T., @cCVXTmpFil)

If lRecDesp0 .And. ( Empty(cRecDesp) .Or. Empty(dDtZeraRD) )
	lRecDesp0 := .F.
EndIf


IF cArqCVX == nil
	cArqCVX	:= RetSqlName("CVX")
Endif

cQuery := " SELECT SUM(CVX_SLDDEB) SLDANTDB, SUM(CVX_SLDCRD) SLDANTCR "
cQuery += " FROM " + cArqCVX
cQuery += " WHERE CVX_FILIAL " + cQryFil
cQuery += " AND CVX_NIV01 >= '"+cContaIni+"' "
cQuery += " AND CVX_NIV01 <= '"+cContaFim+"' "

If !lImpAntLP .And. lRecDesp0
	For nCont	:= 1 to nTamRecDes
		If nCont == 1
			cQuery += "	 AND ( (CVX_NIV01 NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"
		Else
			cQuery += "	 AND  (CVX_NIV01 NOT LIKE '"+Substr(cRecDesp,nCont,1)+"%')"
		EndIf
	Next
	cQuery += " OR "
	cQuery += " ( "
	For nCont	:= 1 to nTamRecDes
		If nTamRecDes == 1
			cQuery += " ( CVX_NIV01 LIKE '"+Substr(cRecDesp,nCont,1)+"%')  AND "
		Else
			If nCont == 1
				cQuery += " ( CVX_NIV01 LIKE '"+Substr(cRecDesp,nCont,1)+"%' OR "
			ElseIf nCont < nTamRecDes
				cQuery += "  CVX_NIV01 LIKE '"+Substr(cRecDesp,nCont,1)+"%' OR "
			ElseIf nCont == nTamRecDes
				cQuery += " CVX_NIV01 LIKE '"+Substr(cRecDesp,nCont,1)+"%') AND "
			EndIf
		EndIf
	Next
	cQuery += " CVX_DATA > '" +DTOS(dDtZeraRD)+"') "
	cQuery += " ) "
EndIf

cQuery += " AND CVX_NIV05 >= '"+cNitIni+"' "
cQuery += " AND CVX_NIV05 <= '"+cNitFim+"' "
cQuery += " AND CVX_NIV02 >= '"+cCustoIni+"' "
cQuery += " AND CVX_NIV02 <= '"+cCustoFim+"' "
cQuery += " AND CVX_NIV03 >= '"+cItemIni+"' "
cQuery += " AND CVX_NIV03 <= '"+cItemFim+"' "
cQuery += " AND CVX_MOEDA = '"+cMoeda+"' "
cQuery += " AND CVX_TPSALD IN ('"+cTpSald+"') "
cQuery += " AND CVX_DATA < '"+DTOS(dData)+"' "
cQuery += " AND ((CVX_DATA >= '"+cDtSldIni+"' AND  SUBSTRING(CVX_NIV01,1,1)>='4' ) OR (SUBSTRING(CVX_NIV01,1,1)<'4') )   "

If lCtbIsCube .And. CtbIsCube()
	cQuery += " 			AND CVX_CONFIG = '05' "
Else
	cQuery += " 			AND CVX_CONFIG = '01' "
EndIf

cQuery += "	 AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select("SLDTOTCVX") > 0
	dbSelectArea("SLDTOTCVX")
	SLDTOTCVX->(dbCloseArea())
Endif

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SLDTOTCVX",.T.,.F.)

TcSetField("SLDTOTCVX","SLDANTDB","N",__aTamVlr[1],__aTamVlr[2])
TcSetField("SLDTOTCVX","SLDANTCR","N",__aTamVlr[1],__aTamVlr[2])

dbSelectArea("SLDTOTCVX")
dbGoTop()

nAntDeb 	:= SLDTOTCVX->SLDANTDB
nAntCrd 	:= SLDTOTCVX->SLDANTCR

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query Mov. no Dia³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery := " SELECT SUM(CVX_SLDDEB) DEBITO, SUM(CVX_SLDCRD) CREDIT  "
cQuery += " FROM " + cArqCVX
cQuery += " WHERE CVX_FILIAL " + cQryFil
cQuery += " AND CVX_NIV01 >= '"+cContaIni+"' "
cQuery += " AND CVX_NIV01 <= '"+cContaFim+"' "
cQuery += " AND CVX_NIV05 >= '"+cNitIni+"' "
cQuery += " AND CVX_NIV05 <= '"+cNitFim+"' "
cQuery += " AND CVX_NIV02 >= '"+cCustoIni+"' "
cQuery += " AND CVX_NIV02 <= '"+cCustoFim+"' "
cQuery += " AND CVX_NIV03 >= '"+cItemIni+"' "
cQuery += " AND CVX_NIV03 <= '"+cItemFim+"' "
cQuery += " AND CVX_MOEDA = '"+cMoeda+"' "
cQuery += " AND CVX_TPSALD IN ('"+cTpSald+"') "
cQuery += " AND CVX_DATA = '"+DTOS(dData)+"' "
//cQuery += " AND CVX_DATA >= '"+cDtSldIni+"' "
cQuery	+= " 	AND ((CVX_DATA >= '"+cDtSldIni+"' AND  SUBSTRING(CVX_NIV01,1,1)>='4' ) OR (SUBSTRING(CVX_NIV01,1,1)<'4') )   "

If lCtbIsCube .And. CtbIsCube()
	cQuery += " 			AND CVX_CONFIG = '05' "
Else
	cQuery += " 			AND CVX_CONFIG = '01' "
EndIf

cQuery += " 	 AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
If Select("SLDTOTCVX") > 0
	dbSelectArea("SLDTOTCVX")
	SLDTOTCVX->(dbCloseArea())
Endif

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SLDTOTCVX",.T.,.F.)

TcSetField("SLDTOTCVX","DEBITO"  ,"N",__aTamVlr[1],__aTamVlr[2])
TcSetField("SLDTOTCVX","CREDIT"  ,"N",__aTamVlr[1],__aTamVlr[2])

dbSelectArea("SLDTOTCVX")
dbGoTop()

// Movimentacao da data
nDebito		:= SLDTOTCVX->DEBITO
nCredito	:= SLDTOTCVX->CREDIT

nAtuDeb := nAntDeb + nDebito
nAtuCrd := nAntCrd + nCredito

nSaldoAtu := nAtuCrd - nAtuDeb
nSaldoAnt := nAntCrd - nAntDeb

If Select("SLDTOTCVX") > 0
	dbSelectArea("SLDTOTCVX")
	SLDTOTCVX->(dbCloseArea())
	CtbTmpErase(cCVXTmpFil)
Endif

CVX->(RestArea(aSaveArea))
RestArea(aSaveAnt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]     [3]      [4]     [5]     [6]       [7]     [8]
Return {nSaldoAtu,nDebito,nCredito,nAtuDeb,nAtuCrd,nSaldoAnt,nAntDeb,nAntCrd}
