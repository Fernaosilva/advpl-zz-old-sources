#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER880.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออออออออออออออออออปฑฑ
ฑฑบPrograma  ณGPER880   บAutor  ณRogerio Ribeiro        บ Data ณ  20/02/09                บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.     ณGera arq. magnetico PILA (Planilha Integrada de Liquidacao de Aportes)      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP     											                          บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                             บฑฑ
ฑฑวฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤถฑฑ
ฑฑบProgramador  ณ Data     ณ FNC            ณ  Motivo da Alteracao                        บฑฑ
ฑฑวฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤถฑฑ
ฑฑบ             ณ02/06/2009ณ                ณAlteracao nos campos das tabelas S009, S014  บฑฑ
ฑฑบ             ณ          ณ                ณe S021                                       บฑฑ
ฑฑบFrancisco Jr ณ07/01/2009ณ00000000259/2010ณCompatibilizar fonte para Gestao Corporativa.บฑฑ
ฑฑบ             ณ          ณ                ณ                                             บฑฑ
ฑฑบAdemar Jr.   ณ04/07/2011ณ00000012173/2011ณ- Ajuste para chamada do SX1->GP880F4 entre  บฑฑ
ฑฑบ             ณ          ณChamado_SDOQN6  ณ  outras alteracoes                          บฑฑ
ฑฑบAdemar Jr.   ณ06/02/2012ณ000000?????/2011ณ- Ajustes diversos conforme validacao em Cli-บฑฑ
ฑฑบ             ณ          ณChamado TEGDi2  ณ  ente Piloto .                              บฑฑ
ฑฑบAdemar Jr.   ณ07/01/2013ณChamado: TETHSC |-Ajuste para Limitar os campos 42,43 e 44 em บฑฑ
ฑฑบ             ณ          ณ                ณ 25 Salarios Minimos.                        บฑฑ
ฑฑบAdemar Jr.   ณ28/01/2013ณChamado: TGNZCW |-Implmentado geracao de linha do Beneficiarioบฑฑ
ฑฑบ             ณ          ณ                ณ UPC Adicional, conforme consta no Artigo 11,บฑฑ
ฑฑบ             ณ          ณ                ณ Numero 40 do Manual do Pila.                บฑฑ
ฑฑวฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤถฑฑ
ฑฑบM. Camargo   ณ15/122/013ณProyecto:       ณModificaciones respecto a los nuevos decretosบฑฑ
ฑฑบ             ณ          ณ                ณhasta el 2013 para el funcionamiento de la   บฑฑ
ฑฑบ             ณ          ณCOL118_RH       ณPILA los cuales consisten en la generaci๓n deบฑฑ
ฑฑบ             ณ          ณ                ณregistros conforme las novedades del periodo บฑฑ
ฑฑบ             ณ          ณRequerimiento:  ณasi como la generaci๓n de los archivos planosบฑฑ
ฑฑบ             ณ          ณ269704          ณy reporte en excel.                          บฑฑ
ฑฑวฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤถฑฑ
ฑฑบM. Camargo   ณ08/08/2014ณTQHD89          ณSe modifica query en funci๓n fGetEmpl para   บฑฑ
ฑฑบ             ณ          ณ                ณobtener nombre de SRa en DB                  บฑฑ
ฑฑวฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤถฑฑ
ฑฑบM. Camargo   ณ08/08/2014ณTSEMGZ          ณSe modifica funci๓n FgetEmpl tenํa nombre    บฑฑ
ฑฑบ             ณ          ณ                ณde tablas fijos.                             บฑฑ
ฑฑศอออออออออออออฯออออออออออฯออออออออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Function GPER880()
	Local aArea := getArea()
	Local nOpca		:= 0
	Local aSays		:= {}
	Local aButtons	:= {}
	Local lRun		:= .F.
		
	Private cCadastro 	:= OemToAnsi(STR0001) //"Geracao da Planilha Integrada de Liquidacao de Contribuicoes"
	//Private cProcessos	:= "" 
	 
	Pergunte("GP880F4", .F.)	
	
	AAdd(aSays, OemToAnsi(STR0002) )  //"Rotina para gerar os arquivos magneticos PILA."
	AAdd(aSays, OemToAnsi(STR0003) )  //"O sistema irแ gerar os arquivos de acordo com os parโmetros informados."

	// Para Gestao Corporativa.
	                                                              
	AAdd(aButtons, {5, .T., {|| Pergunte("GP880F4", .T.)  } } ) 
	AAdd(aButtons, {1, .T., {|| lRun:= .T., FechaBatch() } } )
	AAdd(aButtons, {2, .T., {|| lRun:= .F., FechaBatch() } } )
		
	FormBatch(cCadastro, aSays, aButtons)

	If lRun
		Proc2BarGauge(	{|| GPE880Exec() }	,;	//Acao a ser Executada
							NIL				,;	//Titulo do Dialogo         
							NIL				,;	//Mensagem para a 1a. BarGauge 
							NIL				,;	//Mensagem para a 2a. BarGauge
							.T.				,;	//Se habilitara o botao para "Abortar" o processo
							.T.				,;	//Se havera controle de estimativa de tempo na 1a. BarGauge
							.T.				,;	//Se havera conteole de estimativa de tempo na 2a. BarGauge
							.T.				 ;	//Se ira mostrar a 2a. BarGauge / Caso parametro esteja para todas as empreas
						)
	EndIf
	RestArea(aArea)
Return

        
/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
/*/
Function GPE880Exec()
	
	lOCAL aArea:=getArea()
	Local aFiliais:= {}
	Local cTmpVar, cTmpVar1, cTmpVar2, cARP, cSENA, cICBF	
	Local nCount
	Local nVerba
	Local cTime1, cTime2
	Local nCntFil
	Local nCntFunc:= 1
	Local oPila1 := Nil
	Local oPila2 := Nil
	Local oAcmPensao	:= HashTable():New()
	Local oAcmSaude	:= HashTable():New()
	Local oAcmRiscos	:= HashTable():New()
	Local oAcmCaixas	:= HashTable():New()
	Local oAcmSENA	:= HashTable():New()
	Local oAcmICBF	:= HashTable():New()
	Local oAcmMEN		:= HashTable():New()
	Local oAcmESAP	:= HashTable():New()
	Local oAcmTotal	:= HashTable():New()
	Local oFuncRecNo
	Local oFiles		:= ArrayList():New()
	Local cVrbAux		:= ""
	Local nXAcum
	Local n6DCPensao := 0
	Local n7DCPensao := 0
	Local n6DCSaude  := 0
	Local n7DCSaude  := 0
	Local n6DCRiscos	:= 0
	Local n7DCRiscos 	:= 0
	Local n6DCCajaC  	:= 0
	Local n7DCCajaC  	:= 0
	Local nSalMin 	:= 0
	
	Local aUPC 		:= {}
	Local nUPC		 := 0
	Local nItemUPC 	:= 0
	Local ni 			:= 0 
	Local nCount 		:= 0
	
	Local aStruRCP	:= {}
	Local aMovRCP 	:= {}
	Local aSR8		:= {}
	Local aRG1		:= {}
	Local nPostpMov 	:= 0
	Local aMat		:= {}
	Local aNIT		:= {}
	Local aEPS		:= {}
	Local aAFP		:= {}
	Local aARL		:= {}
	Local aCCF		:= {}
	Local cEntEPs		:= "" 
	Local cEntARL		:= ""
	Local cEntAFP		:= ""
	Local cEntCCF		:= ""
	Local nPosEps		:= 0
	Local nPosARL		:= 0
	Local nPosAFP		:= 0
	Local nPosCCF		:= 0
	Local nLin		:= 0
	Local cCodPila	:= NIL
	Local cFormaApr	:= ""
	Local aMovPer		:= {} 		// Almacena movimientos del periodo y del hist๓rico del periodo.
	Local aPeriodos	:= {}
	Local nCotAFP	    := 0
	Local nCotSalud	:= 0
	Local nPosSal		:= 0
	Local aStrSR8		:= {}
	Local nPosTpAus	:= 0
	Local cTpImss		:= ""
	Local nRegistros	:= 0
	Local nContEmp	:= 0
	Local cFile3 		:= ""
	Local aRG1		:= {}
	Local QSRA		:= ""
	Local nTarifa		:= 0

	Private nFormaApr		// MV_PAR01
	Private cFilMatr			// MV_PAR02
	Private cFilSuc			// MV_PAR03
	Private dPerPag 			// MV_PAR04
	Private cProcesso		// MV_PAR05
	Private cProcedim		// MV_PAR06
	Private cTipoPlan		// MV_PAR07
	Private nNumPlan			// MV_PAR08
	Private nPlanAsoc		// MV_PAR09
	Private dDataPag			// MV_PAR10
	Private cTipoAcc			// MV_PAR11
	Private dDTIni			// MV_PAR12
	Private dDtFim			// MV_PAR13
	Private cFile01			// MV_PAR14
	Private cFile02			// MV_PAR15
	Private cTipoArq			// MV_PAR16
	Private cCodPila		
	Private nLin	
	Private cDescRel		:= "" // Armazena a descricao do Roteiro selecionado (funcao Gpr040Roteiro).
	Private cCond			:= ""
	Private cRot			:= ""              
	Private lRotEmpty	:= .T. // Variavel utilizada na visuzaliza็ใo de roteiros em branco na consulta padrao
	Private dDtPerIni	:= Ctod("  /  /  ")
	Private dDtPerFim	:= Ctod("  /  /  ")
	Private dDtPago		:= Ctod("  /  /  ")
	Private lImpBase    	:= .T.
	Private nValAFPFunc 	:= 0
	Private nValAFPEmp  	:= 0
   Private aVerbasEmpr 	:= {}
	Private aPerFechado 	:= {}
	Private aPerAberto  	:= {}
	Private dFinPer		
	
	//----------------------------------------------------------------------------------------//
	// Verifica se o sistema esta atualizado e em caso Negativo, forca a execucao do RHUPDGPE //
	//----------------------------------------------------------------------------------------//
	dbSelectArea("SX3")
	//?dbSetOrder(RetOrder("SX3","X3_ARQUIVO+X3_ORDEM"))//-Ordem 1
	dbSetOrder(2)
	dbSeek("RQ_TPBENEF",.F.)
	If Alltrim(X3_CBOX) <> "1=Alimentos;2=Cooperativas;3=Executivos;4=UPC Adicional"
		Alert(STR0026)	//-"Base de dados desatualizada: Ajuste de UPC Adicional na Gera็ใo do PILA!"
		Return
	EndIf
	
	//----------------------------------------------------------------------------------------//
	// Carrega as Perguntas pra gerar o Arquivo Texto
	//----------------------------------------------------------------------------------------//
	Pergunte("GP880F4", .F.)	 
	
	nFormaApr	:= MV_PAR01
	cFilMatr	:= MV_PAR02
	cFilSuc	:= IIF(!Empty(MV_PAR03), MV_PAR03, MV_PAR02)
	dPerPag 	:= CTOD("01/" + MV_PAR04)
	cProcesso	:= MV_PAR05
	cProcedim	:= MV_PAR06
	cTipoPlan	:= MV_PAR07
	nNumPlan	:= MV_PAR08
	nPlanAsoc	:= MV_PAR09
	dDataPag	:= MV_PAR10
	cTipoAcc	:= MV_PAR11
	dDTIni		:= MV_PAR12
	dDtFim		:= MV_PAR13
	cFile01	:= MV_PAR14
	cFile02	:= MV_PAR15
	nTipoArq	:= MV_PAR16
	dFinPer 	:= MonthSum(dPerPag,1) -1
	nSalMin 	:= FTABELA("S019",1,4, dPerPag)
	aStruRCP 	:= RCP->(dbStruct())
	aStruSR8	:= SR8->(dbStruct())
	
	cFormaApr 	:= GetPresentationForm(nFormaApr)
	cFile3 := Substr(cFile02,1,at(".",cfile02)) + "xls"
	aPeriodos :=fgetPer(month(dPerPag),year(dPerPag))
	QSRA := FgetEmpl(aPeriodos)
	 
	DBSelectArea("SRA")
	DBSetOrder(1)

	//-------------------------------------------------------------------------------------//
	// Arquivo Tipo 1								                                       		//
	//-------------------------------------------------------------------------------------//
	oPila1 := PILA():New(1)
	oPila2 := PILA():New(2)
	oPila3 := PILA():New(2)	//-Objeto Beneficiario de UPC Adicional
	
	BarGauge1Set(2)
	cTime1 := Time()
	
	//-------------------------------------------------------------------------------------//
	// Arquivo Tipo 1 - Dados Gerais do Aportante										   //
	//-------------------------------------------------------------------------------------//
	IncPrcG1Time(STR0004, 12, cTime1, .T., 1, 1)	//"Arquivo Tipo 1 - Dados Gerais do Aportante"
	
	//# Se o parametro cFile02 estiver vazio, gera tudo no cFile01
	If !Empty(cFile02)
		IF nTipoArq <> 2
			oPila1:AddRecord()
			oPila1:SetField( "1", GetParameter("S011", cFilMatr, 4))
			oPila1:SetField( "2", GetParameter("S011", cFilMatr,11))
			oPila1:SetField( "3", SubSTr(getParameter("S011", cFilMatr,5),1,16))
			oPila1:SetField( "4", SubSTr(getParameter("S011", cFilMatr,5),17,1))
			oPila1:SetField( "5", IIF(nFormaApr == 3 .or. nFormaApr == 4, SM0->M0_CODFIL, ""))
			oPila1:SetField( "6", Iif(nFormaApr == 3 .or. nFormaApr == 4, SM0->M0_FILIAL, ""))
			oPila1:SetField( "7", GetParameter("S011", cFilMatr,6))
			oPila1:SetField( "8", GetParameter("S010", cFilMatr,7))
			oPila1:SetField( "9", GetParameter("S011", cFilMatr,7))
			oPila1:SetField("10", cFormaApr)
			oPila1:SetField("11", Substr(SM0->M0_ENDCOB,1,40))
			oPila1:SetField("12", SubStr(SM0->M0_CODMUN,1, 3))
			oPila1:SetField("13", GetParameter("S010", cFilMatr, 8))
			oPila1:SetField("14", GetParameter("S011", cFilMatr, 8))
			oPila1:SetField("15", SM0->M0_TEL)
			oPila1:SetField("16", SM0->M0_FAX)
			oPila1:SetField("17", GetParameter("S010", cFilMatr, 9))
			oPila1:SetField("18", SubStr(GetParameter("S010", cFilMatr,10), 1,16))
			oPila1:SetField("19", SubStr(GetParameter("S010", cFilMatr,10),17, 1))
			oPila1:SetField("20", GetParameter("S010", cFilMatr,15))
			oPila1:SetField("21", GetParameter("S010", cFilMatr,11))
			oPila1:SetField("22", GetParameter("S010", cFilMatr,12))
			oPila1:SetField("23", GetParameter("S010", cFilMatr,13))
			oPila1:SetField("24", GetParameter("S010", cFilMatr,14))
			oPila1:SetField("25", DateToStr(dDtIni))
			oPila1:SetField("26", cTipoAcc)
			oPila1:SetField("27", DateToStr(dDtFim))	
			oPila1:SetField("28", GetParameter("S011", cFilMatr, 9))
			oPila1:SetField("29", DateToStr(dPerPag, "YYYY-MM"))
			oPila1:SetField("30", GetParameter("S010", cFilMatr,16))	
			oPila1:SetField("31", IIF(GetParameter("S011", cFilMatr, 6) == "D",GetParameter("S012", cFilMatr,11),""))
			oPila1:SetField("32", IIF(GetParameter("S011", cFilMatr, 6) == "D",GetParameter("S010", cFilMatr, 8),""))	
			oPila1:SetField("33", GetParameter("S012", cFilMatr,12))
			oPila1:SetField("34", IIF(GetParameter("S011", cFilMatr, 6) == "D",GetParameter("S012", cFilMatr,13),""))	
			oPila1:SaveRecord()
			
			oPila1:WriteFile(cFile01)
		EndIF
	Else
					
		oPila2:SetField( "1", GetParameter("S011", cFilMatr, 4))
		oPila2:SetField( "2", GetParameter("S011", cFilMatr,11))
		oPila2:SetField( "3", SubSTr(getParameter("S011", cFilMatr,5),1,16))
		oPila2:SetField( "4", SubSTr(getParameter("S011", cFilMatr,5),17,1))
		oPila2:SetField( "5", IIF(nFormaApr == 3 .or. nFormaApr == 4, SM0->M0_CODFIL, ""))
		oPila2:SetField( "6", Iif(nFormaApr == 3 .or. nFormaApr == 4, SM0->M0_FILIAL, ""))
		oPila2:SetField( "7", GetParameter("S011", cFilMatr,6))
		oPila2:SetField( "8", GetParameter("S010", cFilMatr,7))
		oPila2:SetField( "9", GetParameter("S011", cFilMatr,7))
		oPila2:SetField("10", cFormApr)
		oPila2:SetField("11", Substr(SM0->M0_ENNCOB,1,40))
		oPila2:SetField("12", SubStr(SM0->M0_CODMUN,1, 3))
		oPila2:SetField("13", GetParameter("S010", cFilMatr, 8))
		oPila2:SetField("14", GetParameter("S011", cFilMatr, 8))
		oPila2:SetField("15", SM0->M0_TEL)
		oPila2:SetField("16", SM0->M0_FAX)
		oPila2:SetField("17", GetParameter("S010", cFilMatr, 9))
		oPila2:SetField("18", SubStr(GetParameter("S010", cFilMatr,10), 1,16))
		oPila2:SetField("19", SubStr(GetParameter("S010", cFilMatr,10),17, 1))
		oPila2:SetField("20", GetParameter("S010", cFilMatr,15))
		oPila2:SetField("21", GetParameter("S010", cFilMatr,11))
		oPila2:SetField("22", GetParameter("S010", cFilMatr,12))
		oPila2:SetField("23", GetParameter("S010", cFilMatr,13))
		oPila2:SetField("24", GetParameter("S010", cFilMatr,14))
		oPila2:SetField("25", DateToStr(dDtIni))
		oPila2:SetField("26", cTipoAcc)
		oPila2:SetField("27", DateToStr(dDtFim))
		oPila2:SetField("28", GetParameter("S011", cFilMatr, 9))
		oPila2:SetField("29", DateToStr(dPerPag, "YYYY-MM"))
		oPila2:SetField("30", GetParameter("S010", cFilMatr,16))	
		oPila2:SetField("31", IIF(GetParameter("S011", cFilMatr, 6) == "D",GetParameter("S012", cFilMatr,11),""))
		oPila2:SetField("32", IIF(GetParameter("S011", cFilMatr, 6) == "D",GetParameter("S010", cFilMatr, 8),""))
		oPila2:SetField("33", GetParameter("S012", cFilMatr,12))
		oPila2:SetField("34", IIF(GetParameter("S011", cFilMatr, 6) == "D",GetParameter("S012", cFilMatr,12),""))	
		
		oPila2:SaveRecord()		
	EndIf
	
	//-------------------------------------------------------------------------------------//
	// Arquivo Tipo 2 - Registro Tipo 1: Cabecalho                                         //
	//-------------------------------------------------------------------------------------//
	IncPrcG1Time(STR0005, 12, cTime1, .T., 2, 1)	//"Arquivo Tipo 2 - Registro Tipo 1: Cabecalho"

	DBSelectArea(QSRA)
	count to nRegistros
	(QSRA)->(dbGotop())		
			
	oPila2:AddRecord(1)
	oPila2:SetField( "1", 	"01")
	oPila2:SetField("2A", 	"0")
	oPila2:SetField("2B",	StrZero(1, 4))	
	oPila2:SetField( "3",	GetParameter("S011", cFilMatr, 4))
	oPila2:SetField( "4",	GetParameter("S011", cFilMatr,11))
	oPila2:SetField( "5",	SubSTr(getParameter("S011", cFilMatr,5),1,16))
	oPila2:SetField( "6",	SubSTr(getParameter("S011", cFilMatr,5),17,1))
	oPila2:SetField( "7",	cTipoPlan)
	oPila2:SetField( "8",	nNumPlan)
	oPila2:SetField( "9",	Iif(cTipoPlan $ "EIMSYTH",SPACE(10),DateToStr(dDataPag, "YYYY-MM-DD")))
	oPila2:SetField("10",	cFormaApr )
	oPila2:SetField("11",	IIF(nFormaApr == 3 .or. nFormaApr == 4,SM0->M0_CODFIL,''))	
	oPila2:SetField("12",	IIF(nFormaApr == 3 .or. nFormaApr == 4,SM0->M0_FILIAL,''))	
	oPila2:SetField("13",	IIF(cTipoPlan $ "AES",fgetCodPila(),IIF(cTipoPlan $ "I",'INDAPAR',NIL))) 
	oPila2:SetField("14",	IIf(cTipoPlan $ "YI",DateToStr(dPerPag, "YYYY-MM") ,DateToStr(MonthSub(dPerPag, 1), "YYYY-MM")))
	oPila2:SetField("15",	DateToStr(dPerPag, "YYYY-MM"))
	oPila2:SetField("16",	strZero(0,10))
	oPila2:SetField("17",	space(10))
	oPila2:SetField("18",	nRegistros)
	oPila2:SetField("19",	fBaseICB())
	oPila2:SetField("20",	GetParameter("S010",cFilMatr, 16) )
	oPila2:SetField("21",	GetParameter("S011",cFilMatr, 9))
	oPila2:SaveRecord()		
		
	
	IncPrcG1Time(STR0006, 12, cTime1, .T., 3, 1)	//"Arquivo Tipo 2 - Registro Tipo 2: Liquidacao detalhada das Contribuicoes"
	cTime2	:= Time()                
	BarGauge2Set(nRegistros)
	While (QSRA)->(!Eof()) 
		nContemp++
		IncPrcG2Time((QSRA)->RA_MAT + " - " + (QSRA)->RA_NOME,nRegistros, cTime2, .T., nContEmp, 1)	
		IF rTrim((QSRA)->RA_FILIAL) $ cFilSuc .And. rTrim((QSRA)->RA_PROCES) $ cProcesso .and. !Empty((QSRA)->RA_RG) 
			
			aMat := fFindMatAdic((QSRA)->RA_RG)
			
			if !(len(aMat)>0)
				AADD(aMat,{(QSRA)->RA_FILIAL,(QSRA)->RA_MAT})
			EndIf 
			aMovRCP := getMovRCP((QSRA)->RA_RG,aStruRCP,aMat)	
			
			
			//Campos de la RCP
			nPosTpMov 	:= aScan(aStruRCP, { |x,y| x[1] == "RCP_TPMOV" } )
			nPosEPS	:= aScan(aStruRCP, { |x,y| x[1] == "RCP_CODRPA" } )
			nPosARL	:= aScan(aStruRCP, { |x,y| x[1] == "RCP_NITARL" } )
			nPosAFP	:= aScan(aStruRCP, { |x,y| x[1] == "RCP_NITAFP" } )
			nPosSal	:= aScan(aStruRCP, { |x,y| x[1] == "RCP_SALMES" } )
			
			If aScan(aNIT,(QSRA)->RA_RG) == 0	// Para no procesar doble o triple un empleado con dos matrํculas.
				
				
				cEntEPS := (QSRA)->RA_CODRPAT
				cEntAFP := (QSRA)->RA_CODAFP
				cEntARL := (QSRA)->RA_NITARL
				cEntCCF := (QSRA)->RA_CXCOMP
													
				For nI := 1 to Len(aMovRCP)
					AADD(aNIT,(QSRA)->RA_RG) 
					Aafp := {}
					Aeps := {}
					nCount++
					cCodPila := ""
					oPila2:AddRecord(2)
					oPila2:SetField( "1","02")
					oPila2:SetField( "2",StrZero(nCount, 5))
			 		oPila2:SetField( "3",(QSRA)->RA_TPCIC )
			 		oPila2:SetField( "4",Substr((QSRA)->RA_RG,1,16) )
					oPila2:SetField( "5",(QSRA)->RA_TIPCOT)
			 		oPila2:SetField( "6",(QSRA)->RA_SUBCOT )
			 		oPila2:SetField( "7",IIF((QSRA)->RA_PGAPORT $ '1' ,'X',Space(1)) )
			 		oPila2:SetField( "8",IIF((QSRA)->RA_SALEST $ '1' ,'X',Space(1))  )
			 		oPila2:SetField( "9",POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_ESTADO"))
					oPila2:SetField("10",Substr(POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_MUNIC"),3,3))	
					oPila2:SetField("11",(QSRA)->RA_PRISOBR)
					oPila2:SetField("12",(QSRA)->RA_SECSOBR)
					oPila2:SetField("13",(QSRA)->RA_PRINOME)
					oPila2:SetField("14",(QSRA)->RA_SECNOME)
					
					cEntEPS := aMovRCP[nI,nPosEPS,2]
					cEntAFP := aMovRCP[nI,nPosAFP,2]
					cEntARL := aMovRCP[nI,nPosARL,2]
					
					If aMovRCP[nI,nPosTpMov,2] == "01" // ING: INGRESO						
						oPila2:SetField("15","X")
						oPila2:SetField("16"," ")
						oPila2:SetField("17"," ")
						oPila2:SetField("18"," ")
						oPila2:SetField("19"," ")
						oPila2:SetField("20"," ")
						oPila2:SetField("21"," ")
						oPila2:SetField("23"," ")	
						oPila2:SetField("31",Space(6))
						oPila2:SetField("32",Space(6))
						oPila2:SetField("33",Space(6))
						oPila2:SetField("34",Space(6))
					ElseIf aMovRCP[nI,nPosTpMov,2] == "02"	// RET: RETIRO
						oPila2:SetField("15"," ")
						oPila2:SetField("16","X")
						oPila2:SetField("17"," ")
						oPila2:SetField("18"," ")
						oPila2:SetField("19"," ")
						oPila2:SetField("20"," ")
						oPila2:SetField("21"," ")	
						oPila2:SetField("31",Space(6))
						oPila2:SetField("32",Space(6))
						oPila2:SetField("33",Space(6))
						oPila2:SetField("34",Space(6))
					ElseIf aMovRCP[nI,nPosTpMov,2] == "03"	// TAE: TRASLADO A OTRA EPS
						
						nLin 		:= FPOSTAB("S008",aMovRCP[nI,nPosEPS],"=",4)
						nLin 		:= IIF(nLin <> 0 ,nLin,1)
						cCodPila 	:= SubStr(FTABELA("S008",nLin,7),1,6) // para extraer el c๓digo de la PILA.
						cEntEPS 	:= aMovRCP[nI,nPosEPS,2]
										
						oPila2:SetField("15"," ")
						oPila2:SetField("16"," ")
						oPila2:SetField("17"," ")
						oPila2:SetField("18","X")
						oPila2:SetField("19"," ")
						oPila2:SetField("20"," ")
						oPila2:SetField("21"," ")
						oPila2:SetField("23"," ")
						oPila2:SetField("31",Space(6))
						oPila2:SetField("32",Space(6))
						oPila2:SetField("33",Space(6))
						oPila2:SetField("34",cCodPila)
					ElseIf aMovRCP[nI,nPosTpMov,2] == "04"	// TDE: TRASLADO DESDE OTRA EPS
						
						nLin 		:= FPOSTAB("S008",aMovRCP[nI,nPosEPS],"=",4)
						nLin 		:= IIF(nLin <> 0 ,nLin,1)
						cCodPila 	:= SubStr(FTABELA("S008",nLin,7),1,6) // para extraer el c๓digo de la PILA.
						cEntEPS 	:= aMovRCP[nI,nPosEPS,2]
					
						oPila2:SetField("15"," ")
						oPila2:SetField("16"," ")
						oPila2:SetField("17","X")
						oPila2:SetField("18"," ")
						oPila2:SetField("19"," ")
						oPila2:SetField("20"," ")
						oPila2:SetField("21"," ")
						oPila2:SetField("23"," ")	
						oPila2:SetField("31",Space(6))
						oPila2:SetField("32",Space(6))						
						oPila2:SetField("33",cCodPila)
						oPila2:SetField("34",Space(6))
					ElseIf aMovRCP[nI,nPosTpMov,2] == "05"	// VSP: VARIACION DE SALARIO PERMANENTE
						oPila2:SetField("15"," ")
						oPila2:SetField("16"," ")
						oPila2:SetField("17"," ")
						oPila2:SetField("18"," ")
						oPila2:SetField("19"," ")
						oPila2:SetField("20"," ")
						oPila2:SetField("21","X")
						oPila2:SetField("23"," ")	
						oPila2:SetField("29"," ")		
						oPila2:SetField("31",Space(6))
						oPila2:SetField("32",Space(6))						
						oPila2:SetField("33",Space(6))
						oPila2:SetField("34",Space(6))
					ElseIf aMovRCP[nI,nPosTpMov,2] == "08"	// TDP: TRASLADO DESDE OTRA AFP
					
						nLin 		:= FPOSTAB("S008",aMovRCP[nI,nPosAFP],"=",3)
						nLin 		:= IIF(nLin <> 0 ,nLin,1)
						cCodPila 	:= SubStr(FTABELA("S008",nLin,7),1,6) // para extraer el c๓digo de la PILA.
						cEntAFP	:= aMovRCP[nI,nPosAFP,2] 	
						
						oPila2:SetField("15"," ")
						oPila2:SetField("16"," ")
						oPila2:SetField("17"," ")
						oPila2:SetField("18"," ")
						oPila2:SetField("19","X")
						oPila2:SetField("20"," ")
						oPila2:SetField("21"," ")
						oPila2:SetField("23"," ")	
						oPila2:SetField("29"," ")	
						oPila2:SetField("31",cCodPila)	
						oPila2:SetField("32",Space(6))
						oPila2:SetField("33",Space(6))	
						oPila2:SetField("34",Space(6))
					ElseIf aMovRCP[nI,nPosTpMov,2] == "09"	// TAP: TRASLADO A OTRA AFP
					
						nLin 		:= FPOSTAB("S008",aMovRCP[nI,nPosAFP],"=",3)
						nLin 		:= IIF(nLin <> 0 ,nLin,1)
						cCodPila 	:= SubStr(FTABELA("S008",nLin,7),1,6) // para extraer el c๓digo de la PILA.
						cEntAFP	:= aMovRCP[nI,nPosAFP,2] 
						
						oPila2:SetField("15"," ")
						oPila2:SetField("16"," ")
						oPila2:SetField("17"," ")
						oPila2:SetField("18"," ")
						oPila2:SetField("19"," ")
						oPila2:SetField("20","X")
						oPila2:SetField("21"," ")	
						oPila2:SetField("23"," ")	
						oPila2:SetField("29"," ")	
						oPila2:SetField("31",Space(6))
						oPila2:SetField("32",cCodPila)
						oPila2:SetField("33",Space(6))
						oPila2:SetField("34",Space(6))	
					ElseIf aMovRCP[nI,nPosTpMov,2] == "10"	// VST: VARIACION DE SALARIO TRANSITORIA
						oPila2:SetField("15"," ")
						oPila2:SetField("16"," ")
						oPila2:SetField("17"," ")
						oPila2:SetField("18"," ")
						oPila2:SetField("19"," ")
						oPila2:SetField("20"," ")
						oPila2:SetField("21"," ")		
						oPila2:SetField("23","X")
						oPila2:SetField("29"," ")	
						oPila2:SetField("31",NIL)
						oPila2:SetField("32",NIL)
						oPila2:SetField("33",NIL)
						oPila2:SetField("34",NIL)
					ElseIf aMovRCP[nI,nPosTpMov,2] == "13"	// VCT: VARIACION CENTROS DE TRABAJO
						oPila2:SetField("15"," ")	
						oPila2:SetField("16"," ")
						oPila2:SetField("17"," ")
						oPila2:SetField("18"," ")
						oPila2:SetField("19"," ")
						oPila2:SetField("20"," ")
						oPila2:SetField("21"," ")		
						oPila2:SetField("23"," ")
						oPila2:SetField("29","X")
						oPila2:SetField("31",Space(6))
						oPila2:SetField("32",Space(6))
						oPila2:SetField("33",Space(6))		
						oPila2:SetField("34",Space(6))
					End IF
					
					nLin 		:= FPOSTAB("S008",(QSRA)->RA_CXCOMP,"=",4)
					nLin 		:= IIF(nLin <> 0 ,nLin,1)
					cCodPila 	:= SubStr(FTABELA("S008",nLin,7),1,6)
					
					aRG1 		:= getRegRG1(aMat,cEntAFP)
					
					oPila2:SetField("22",Iif(cTipoPlan=="A","A", Iif(cTipoPlan=="N","C", NIL)))					
					oPila2:SetField("24"," ")
					oPila2:SetField("25"," ")
					oPila2:SetField("26"," ")
					oPila2:SetField("27"," ")
					oPila2:SetField("28",IIF(len(aRG1)> 0,"X"," "))
					oPila2:SetField("30"," ")
					
					oPila2:SetField("35",cCodPila)
			
					aAFP := fgetMovPer(cEntAFP,aMat,"1106",aPeriodos)
					
					oPila2:SetField("36",aAFP[1,1])
					oPila2:SetField("40",aMovRCP[nI,nPosSal,2])
					oPila2:SetField("41",IIF(SRA->RA_TIPOSAL == '2', 'X', ' '))
					oPila2:SetField("42",aAFP[1,2])
					
					aEPS := fgetMovPer(cEntEPS,aMat,"0013",aPeriodos)	
					
					oPila2:SetField("37",aEps[1,1])
					oPila2:SetField("43",aEps[1,2])
					
					aARL := fgetMovPer(cEntARL,aMat,"0874",aPeriodos)
					oPila2:SetField("38",aARL[1,1])
					oPila2:SetField("44",aARL[1,2])
					
					aCCF := fgetMovPer("",aMat,"0875",aPeriodos)
					oPila2:SetField("39",aCCF[1,1])
					oPila2:SetField("45",aCCF[1,2])
													
					nCotAFP 	:= (GetParameter("S004",cFilMatr, 6) + GetParameter("S004",cFilMatr, 7))/100
				 					
					oPila2:SetField("46",ncotAFP)					
					
					aAFP := fgetMovPer(cEntAFP,aMat,"0859;0872",aPeriodos)
					oPila2:SetField("47",aAFP[1,2])					
					nCotAFP := aAFP[1,2]
										
					aMovPer:= fgetMovPer("",aMat,"1343",aPeriodos)
					oPila2:SetField("48",aMovPer[1,2])						
					nCotAFP += aMovPer[1,2]
					
					aMovPer:= fgetMovPer("",aMat,"1345",aPeriodos)
					oPila2:SetField("49",aMovPer[1,2])	
					nCotAFP += aMovPer[1,2]
					
					oPila2:SetField("50",nCotAFP)
					
					aMovPer:= fgetMovPer("",aMat,"1357",aPeriodos)
					oPila2:SetField("51",aMovPer[1,2])		
					
					aMovPer:= fgetMovPer("",aMat,"1358",aPeriodos)
					oPila2:SetField("52",aMovPer[1,2])	
					
					aMovPer:= fgetMovPer(cEntEPS,aMat,"1346",aPeriodos)
					oPila2:SetField("53",aMovPer[1,2])
					
					nCotSalud:= (GetParameter("S004",cFilMatr, 4) + GetParameter("S004",cFilMatr, 5))/100
					oPila2:SetField("54",nCotSalud)	
					
					aMovPer:= fgetMovPer(cEntEPS,aMat,"0065;0064;0871",aPeriodos)
					oPila2:SetField("55",aMovPer[1,2])
									
					If (QSRA)->RA_TIPCOT == '40'
						aMovPer:= fgetMovPer("",aMat,"1362",aPeriodos)
						oPila2:SetField("56",aMovPer[1,2])						
					Else
						oPila2:SetField("56",nil)					
					End If
					
					oPila2:SetField("57",0)
					oPila2:SetField("58",0)		
					oPila2:SetField("59",0)	
					oPila2:SetField("60",0)
					oPila2:SetField("61",POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_IMPSNO")/100)	
					oPila2:SetField("62",(QSRA)->RA_KEYLOC)
					
					aMovPer:= fgetMovPer(cEntArl,aMat,"0883",aPeriodos)
					oPila2:SetField("63",aMovPer[1,2])
					oPila2:SetField("64",GetParameter("S004",cFilMatr, 9)/100)	
					
					aMovPer:= fgetMovPer(cEntARL,aMat,"0876",aPeriodos)
					oPila2:SetField("65",aMovPer[1,2])	
					
					oPila2:SetField("66",GetParameter("S004",cFilMatr, 11)/100)					
					aMovPer:= fgetMovPer("",aMat,"0877",aPeriodos)
					oPila2:SetField("67",aMovPer[1,2])
					
					oPila2:SetField("68",GetParameter("S004",cFilMatr, 10)/100)					
					aMovPer:= fgetMovPer("",aMat,"0878",aPeriodos)
					oPila2:SetField("69",aMovPer[1,2])
					
					oPila2:SetField("70",GetParameter("S004",cFilMatr, 12)/100)					
					aMovPer:= fgetMovPer("",aMat,"1359",aPeriodos)
					oPila2:SetField("71",aMovPer[1,2])
					
					oPila2:SetField("72",GetParameter("S004",cFilMatr, 13)/100)
					aMovPer:= fgetMovPer("",aMat,"1360",aPeriodos)
					oPila2:SetField("73",aMovPer[1,2])
					
					aRG1 		:= getRegRG1(aMat,cEntAFP,.T.)
					oPila2:SetField("3A",IIF(len(aRG1)> 0,aRG1[1,1],Space(2)))
					oPila2:SetField("4A",IIF(len(aRG1)> 0,Substr(aRG1[1,2],1,16),Space(16)))
					
					oPila2:SetField("74",GetParameter("S012",cFilMatr, 12))					
					
					nLin 		:= FPOSTAB("S008",(QSRA)->RA_NITARL,"=",3)
					nLin 		:= IIF(nLin <> 0 ,nLin,1)
					cCodPila 	:= SubStr(FTABELA("S008",nLin,7),1,6)
					
					oPila2:SetField("75",IIF(cTipoPlan $ 'AES',cCodPila, IIF(cTipoPlan $ 'I','INDARP',NIL)))
					oPila2:SetField("76",POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_TIPARL"))
					oPila2:SaveRecord()														
				Next nI
				
				cEntEPS := (QSRA)->RA_CODRPAT
				cEntAFP := (QSRA)->RA_CODAFP
				cEntARL := (QSRA)->RA_NITARL
				cEntCCF := (QSRA)->RA_CXCOMP
								
				//Estructura array Ausentimos en el periodo
				//+------------------+
				//| 1.-Filial        |
				//| 2.-Matricula     |
				//| 3.-Tipo Afa		|
				//| 4.-Num ID			|
				//| 5.-fecha inicio	|
				//| 6.-Fecha Fin		|
				//| 7.-EPS				|
				//| 8.-AFP				|
				//| 9.-tp imss		|
				//|10.-No. autoriza	|
				//|11.-Concepto		|
				//+------------------+
						
				aMovSR8 := getAusSR8(aMat,aPeriodos)
											
				For nI := 1 to Len(aMovSR8)
					Aafp := {}
					Aeps := {}
					
					AADD(aNIT,(QSRA)->RA_RG) 
					cTpImss := aMovSr8[nI,9]
					aMovPer:= fgetMovPer("",aMat,"",aPeriodos,aMovSR8[nI,10],aMovSR8[nI,11])
					nCount++
					oPila2:AddRecord(2)
					oPila2:SetField( "1","02")
					oPila2:SetField( "2",StrZero(nCount, 5))
			 		oPila2:SetField( "3",(QSRA)->RA_TPCIC )
			 		oPila2:SetField( "4",Substr((QSRA)->RA_RG,1,16) )
					oPila2:SetField( "5",(QSRA)->RA_TIPCOT)
			 		oPila2:SetField( "6",(QSRA)->RA_SUBCOT )
			 		oPila2:SetField( "7",IIF((QSRA)->RA_PGAPORT $ '1' ,'X',Space(1)) )
			 		oPila2:SetField( "8",IIF((QSRA)->RA_SALEST $ '1' ,'X',Space(1))  )
			 		oPila2:SetField( "9",POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_ESTADO"))
					oPila2:SetField("10",Substr(POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_MUNIC"),3,3))	
					oPila2:SetField("11",(QSRA)->RA_PRISOBR)
					oPila2:SetField("12",(QSRA)->RA_SECSOBR)
					oPila2:SetField("13",(QSRA)->RA_PRINOME)
					oPila2:SetField("14",(QSRA)->RA_SECNOME)
					oPila2:SetField("15"," ")
					oPila2:SetField("16"," ")
					oPila2:SetField("17"," ")
					oPila2:SetField("18"," ")
					oPila2:SetField("19"," ")
					oPila2:SetField("20"," ")
					oPila2:SetField("21"," ")
					oPila2:SetField("22",Iif(cTipoPlan=="A","A", Iif(cTipoPlan=="N","C", NIL)))	
					oPila2:SetField("23"," ")
					
					Do Case  
						Case cTpImss $ "L|C"
							oPila2:SetField("24",IIF(cTpImss == "L" ,"X",IIF(cTpImss == "C","C"," ")))						
							oPila2:SetField("25"," ")
							oPila2:SetField("26"," ")
							oPila2:SetField("27"," ")
							oPila2:SetField("30"," ")																					
							oPila2:SetField("57",0)
							oPila2:SetField("58",0)		
							oPila2:SetField("59",0)	
							oPila2:SetField("60",0)
						Case cTpImss $ "E"
							oPila2:SetField("24"," ")						
							oPila2:SetField("25","X")
							oPila2:SetField("26"," ")
							oPila2:SetField("27"," ")
							oPila2:SetField("30"," ")		
							oPila2:SetField("57",aMovSR8[nI,10])							
							oPila2:SetField("58",aMovPer[1,2])
							oPila2:SetField("59",0)	
							oPila2:SetField("60",0)		
						Case cTpImss $ "M|P"
							oPila2:SetField("24"," ")						
							oPila2:SetField("25"," ")
							oPila2:SetField("26","X")
							oPila2:SetField("27"," ")
							oPila2:SetField("30"," ")		
							oPila2:SetField("57",0)
							oPila2:SetField("58",0)	
							oPila2:SetField("59",aMovSR8[nI,10])	
							oPila2:SetField("60",aMovPer[1,2])
						Case cTpImss $ "V"
							oPila2:SetField("24"," ")						
							oPila2:SetField("25"," ")
							oPila2:SetField("26"," ")
							oPila2:SetField("27","X")
							oPila2:SetField("30"," ")		
							oPila2:SetField("57",0)
							oPila2:SetField("58",0)	
							oPila2:SetField("59",0)	
							oPila2:SetField("60",0)	
						Case cTpImss $ "A"
							oPila2:SetField("24"," ")						
							oPila2:SetField("25"," ")
							oPila2:SetField("26"," ")
							oPila2:SetField("27"," ")
							oPila2:SetField("30","X")		
							oPila2:SetField("57",0)
							oPila2:SetField("58",0)	
							oPila2:SetField("59",0)	
							oPila2:SetField("60",0)	
					End Case
					aRG1 		:= getRegRG1(aMat,cEntAFP,.f.)
					oPila2:SetField("28",IIF(len(aRG1)> 0,"X"," "))
					oPila2:SetField("29"," ")
					oPila2:SetField("31"," ")
					oPila2:SetField("32"," ")
					oPila2:SetField("33"," ")
					oPila2:SetField("34"," ")
					nLin 		:= FPOSTAB("S008",(QSRA)->RA_CXCOMP,"=",4)
					nLin 		:= IIF(nLin <> 0 ,nLin,1)
					cCodPila 	:= SubStr(FTABELA("S008",nLin,7),1,6)
					
					oPila2:SetField("35",cCodPila)
					oPila2:SetField("36",0)
					oPila2:SetField("37",0)
					oPila2:SetField("38",0)
					oPila2:SetField("39",0)

					oPila2:SetField("40",(QSRA)->RA_SALARIO)
					oPila2:SetField("41",IIF((QSRA)->RA_TIPOSAL == '2', 'X', ' '))		
					oPila2:SetField("42",0)
					oPila2:SetField("43",0)
					oPila2:SetField("44",0)
					oPila2:SetField("45",0)										
					nCotAFP 	:= (GetParameter("S004",cFilMatr, 6) + GetParameter("S004",cFilMatr, 7))/100
				 				
					oPila2:SetField("46",nCotAFP)	
									
					oPila2:SetField("47",0)					
					oPila2:SetField("48",0)				
					oPila2:SetField("49",0)	
					oPila2:SetField("50",0)	
					oPila2:SetField("51",0)		
					oPila2:SetField("52",0)	
					oPila2:SetField("53",0)
					nCotSalud:= (GetParameter("S004",cFilMatr, 4) + GetParameter("S004",cFilMatr, 5))/100
					oPila2:SetField("54",nCotSalud)	
					oPila2:SetField("55",0)
					oPila2:SetField("56",0)					
					
					oPila2:SetField("61",POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_IMPSNO")/100)	
					oPila2:SetField("62",(QSRA)->RA_KEYLOC)
					oPila2:SetField("63",0)
					oPila2:SetField("64",GetParameter("S004",cFilMatr, 9)/100)						
					oPila2:SetField("65",0)	
					
					oPila2:SetField("66",GetParameter("S004",cFilMatr, 11)/100)		
					oPila2:SetField("67",0)
					
					oPila2:SetField("68",GetParameter("S004",cFilMatr, 10)/100)	
					oPila2:SetField("69",0)
					
					oPila2:SetField("70",GetParameter("S004",cFilMatr, 12)/100)	
					oPila2:SetField("71",0)
					
					oPila2:SetField("72",GetParameter("S004",cFilMatr, 13)/100)
					oPila2:SetField("73",0)
					
					aRG1 		:= getRegRG1(aMat,cEntAFP,.T.)
					oPila2:SetField("3A",IIF(len(aRG1)>0,aRG1[1,1],Space(2)))
					oPila2:SetField("4A",IIF(len(aRG1)> 0,Substr(aRG1[1,2],1,16),Space(16)))
					
					oPila2:SetField("74",GetParameter("S012",cFilMatr, 12))					
					
					nLin 		:= FPOSTAB("S008",(QSRA)->RA_NITARL,"=",4)
					nLin 		:= IIF(nLin <> 0 ,nLin,1)
					cCodPila 	:= SubStr(FTABELA("S008",nLin,7),1,6)
					
					oPila2:SetField("75",IIF(cTipoPlan $ 'AES',cCodPila, IIF(cTipoPlan $ 'I','INDARP',NIL)))
					oPila2:SetField("76",POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_TIPARL"))
					
					oPila2:SaveRecord()
				next Ni
				
				cEntEPS := (QSRA)->RA_CODRPAT
				cEntAFP := (QSRA)->RA_CODAFP
				cEntARL := (QSRA)->RA_NITARL
				cEntCCF := (QSRA)->RA_CXCOMP
				
				// Si no tuvo movimientos en tray lab ni ausentismos, genera un registro normal
				
				nCount++
					aRG1 		:= getRegRG1(aMat,cEntAFP,.F.)
					
					oPila2:AddRecord(2)
					oPila2:SetField( "1","02")
					oPila2:SetField( "2",StrZero(nCount, 5))
			 		oPila2:SetField( "3",(QSRA)->RA_TPCIC )
			 		oPila2:SetField( "4",Substr((QSRA)->RA_RG,1,16) )
					oPila2:SetField( "5",(QSRA)->RA_TIPCOT)
			 		oPila2:SetField( "6",(QSRA)->RA_SUBCOT )
			 		oPila2:SetField( "7",IIF((QSRA)->RA_PGAPORT $ '1' ,'X',Space(1)) )
			 		oPila2:SetField( "8",IIF((QSRA)->RA_SALEST $ '1' ,'X',Space(1))  )
			 		oPila2:SetField( "9",POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_ESTADO"))
					oPila2:SetField("10",Substr(POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_MUNIC"),3,3))	
					oPila2:SetField("11",(QSRA)->RA_PRISOBR)
					oPila2:SetField("12",(QSRA)->RA_SECSOBR)
					oPila2:SetField("13",(QSRA)->RA_PRINOME)
					oPila2:SetField("14",(QSRA)->RA_SECNOME)						
					oPila2:SetField("15"," ")
					oPila2:SetField("16"," ")
					oPila2:SetField("17"," ")
					oPila2:SetField("18"," ")
					oPila2:SetField("19"," ")
					oPila2:SetField("20"," ")
					oPila2:SetField("21"," ")
					oPila2:SetField("22",Iif(cTipoPlan=="A","A", Iif(cTipoPlan=="N","C", NIL)))					
					oPila2:SetField("23"," ")
					oPila2:SetField("24"," ")
					oPila2:SetField("25"," ")
					oPila2:SetField("26"," ")
					oPila2:SetField("27"," ")
					oPila2:SetField("28",oPila2:SetField("28",IIF(len(aRG1)> 0,"X"," ")))
					oPila2:SetField("30"," ")
					oPila2:SetField("31",Space(6))
					oPila2:SetField("32",Space(6))
					oPila2:SetField("33",Space(6))
					oPila2:SetField("34",Space(6))
					
					
					nLin 		:= FPOSTAB("S008",(QSRA)->RA_CXCOMP,"=",4)
					nLin 		:= IIF(nLin <> 0 ,nLin,1)
					cCodPila 	:= SubStr(FTABELA("S008",nLin,7),1,6)
										
										
					oPila2:SetField("35",cCodPila)
			
					aAFP := fgetMovPer(cEntAFP,aMat,"1106",aPeriodos)
					
					oPila2:SetField("36",aAFP[1,1])
					oPila2:SetField("40",(QSRA)->RA_SALARIO)
					oPila2:SetField("41",IIF((QSRA)->RA_TIPOSAL == '2', 'X', ' '))
					oPila2:SetField("42",aAFP[1,2])
					
					aEPS := fgetMovPer(cEntEPS,aMat,"0013",aPeriodos)	
					
					oPila2:SetField("37",aEps[1,1])
					oPila2:SetField("43",aEps[1,2])
					
					aARL := fgetMovPer(cEntARL,aMat,"0874",aPeriodos)
					oPila2:SetField("38",aARL[1,1])
					oPila2:SetField("44",aARL[1,2])
					
					aCCF := fgetMovPer("",aMat,"0875",aPeriodos)
					oPila2:SetField("39",aCCF[1,1])
					oPila2:SetField("45",aCCF[1,2])
													
					nCotAFP 	:= (GetParameter("S004",cFilMatr, 6) + GetParameter("S004",cFilMatr, 7))/100
				 					
					oPila2:SetField("46",nCotAFP)					
					
					aAFP := fgetMovPer("",aMat,"0859;0872",aPeriodos)
					oPila2:SetField("47",aAFP[1,2])					
					nCotAFP := aAFP[1,2]  
										
					aMovPer:= fgetMovPer("",aMat,"1343",aPeriodos)
					oPila2:SetField("48",aMovPer[1,2])						
					nCotAFP += aMovPer[1,2]
					
					aMovPer:= fgetMovPer("",aMat,"1345",aPeriodos)
					oPila2:SetField("49",aMovPer[1,2])	
					nCotAFP += aMovPer[1,2]
										
					oPila2:SetField("50",nCotAFP)	
					
					aMovPer:= fgetMovPer("",aMat,"1357",aPeriodos)
					oPila2:SetField("51",aMovPer[1,2])		
					
					aMovPer:= fgetMovPer("",aMat,"1358",aPeriodos)
					oPila2:SetField("52",aMovPer[1,2])	
					
					aMovPer:= fgetMovPer(cEntAFP,aMat,"1346",aPeriodos)
					oPila2:SetField("53",aMovPer[1,2])
					
					nCotSalud:= (GetParameter("S004",cFilMatr, 4) + GetParameter("S004",cFilMatr, 5))/100
					
					If nCotSalud == NIL
						nCotSalud := 0
					EndIF 
					 
					oPila2:SetField("54",nCotSalud)	
					
					aMovPer:= fgetMovPer(cEntEPS,aMat,"0065;0064;0871",aPeriodos)
					oPila2:SetField("55",aMovPer[1,2])
									
					If (QSRA)->RA_TIPCOT == '40'
						aMovPer:= fgetMovPer("",aMat,"1362",aPeriodos)
						oPila2:SetField("56",aMovPer[1,2])						
					Else
						oPila2:SetField("56",nil)					
					End If
					
					oPila2:SetField("57",0)
					oPila2:SetField("58",0)		
					oPila2:SetField("59",0)	
					oPila2:SetField("60",0)
					oPila2:SetField("61",POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_IMPSNO")/100)	
					oPila2:SetField("62",(QSRA)->RA_KEYLOC)
					
					aMovPer:= fgetMovPer(cEntARL,aMat,"0883",aPeriodos)
					oPila2:SetField("63",aMovPer[1,2])
					oPila2:SetField("64",GetParameter("S004",cFilMatr, 9)/100)	
					
					aMovPer:= fgetMovPer("",aMat,"0876",aPeriodos)
					oPila2:SetField("65",aMovPer[1,2])	
					
					oPila2:SetField("66",GetParameter("S004",cFilMatr, 11)/100)					
					aMovPer:= fgetMovPer("",aMat,"0877",aPeriodos)
					oPila2:SetField("67",aMovPer[1,2])
					
					oPila2:SetField("68",GetParameter("S004",cFilMatr, 10)/100)					
					aMovPer:= fgetMovPer("",aMat,"0878",aPeriodos)
					oPila2:SetField("69",aMovPer[1,2])
					
					oPila2:SetField("70",GetParameter("S004",cFilMatr, 12)/100)					
					aMovPer:= fgetMovPer("",aMat,"1359",aPeriodos)
					oPila2:SetField("71",aMovPer[1,2])
					
					oPila2:SetField("72",GetParameter("S004",cFilMatr, 13)/100)
					aMovPer:= fgetMovPer("",aMat,"1360",aPeriodos)
					oPila2:SetField("73",aMovPer[1,2])
					
					aRG1 		:= getRegRG1(aMat,cEntAFP,.T.)
					oPila2:SetField("3a",IIF(len(aRG1)> 0,aRG1[1,1],Space(2)))
					oPila2:SetField("4a",IIF(len(aRG1)> 0,Substr(aRG1[1,2],1,16),Space(16)))
					
					oPila2:SetField("74",GetParameter("S012",cFilMatr, 12))					
					
					nLin 		:= FPOSTAB("S008",(QSRA)->RA_NITARL,"=",4)
					nLin 		:= IIF(nLin <> 0 ,nLin,1)
					cCodPila 	:= SubStr(FTABELA("S008",nLin,7),1,6)
					
					oPila2:SetField("75",IIF(cTipoPlan $ 'AES',cCodPila, IIF(cTipoPlan $ 'I','INDARP',NIL)))
					oPila2:SetField("76",POSICIONE("RGC",1,XFILIAL("RGC") + (QSRA)->RA_KEYLOC,"RGC_TIPARL"))
					oPila2:SaveRecord()	
				
			End If
			
		End If
		
		
		(QSRA)->(DBSkip())
	EndDo	
		
	IF nTipoArq == 2
		oPila2:GenExcel(cFile3)
		MsgInfo(STR0016, STR0017)
	Else
		IF oPila2:WriteFile(Iif( !Empty(cFile02),cFile02,cFile01 ))
			
			MsgInfo(STR0016, STR0017)// "Arquivos gerados com sucesso!" , "Informacao"
		Else
			MsgInfo(STR0161, STR0017)// Error al generar archivos, verifique por favor.
		End If
	End IF
	RestArea(aArea)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ getParameter     ณ mayra.camargo      บ Data ณ  31/12/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene los parแmetros de las tablas alfanum้ricas.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ GetParameter(cTab,cFilTab, nPosCol)                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ  cTab   := C๓digo de la tabla alfanum้rica                 บฑฑ
ฑฑบ          ณ  cFilTab:= Filial que se esta buscando                     บฑฑ
ฑฑบ          ณ  nPosCol:= Campo buscado                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGPE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetParameter(cTab,cFilTab, nPosCol)
	Local nLin 	:= 0
	Local cReturn := ""
	Local aArea := getArea()
	dbselectarea("RCC")
	RCC->(DBGOTOP())
	nLin 	:= fPostab(cTab,cFilTab,"=",1)
	nLin 	:= IIF(nLin == 0 .or. nLin == NIL, 1, nLin)
	cReturn:= fTabela(cTab, nLin, nPosCol)
	
	RestArea(aArea)
Return cReturn


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function GetEntNIT(cTabela, cCodigo)
	Local cReturn	:= ""
	Local nPos		:= fPosTab(cTabela, cCodigo, "=", 4)

    If (nPos > 0)
    	cReturn	:= fTabela(cTabela, nPos, 6)
    EndIf
Return cReturn
                

/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function GetEntDesc(cTabela, cCodigo)
	Local cReturn	:= ""
	Local nPos		:= fPosTab(cTabela, cCodigo, "=", 4)

    If (nPos > 0)
    	cReturn	:= fTabela(cTabela, nPos, 5)
    EndIf
Return cReturn


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function GetEntCodPila(cTabela, cCodigo)
	Local cReturn	:= ""
	Local nPos		:= fPosTab(cTabela, cCodigo, "=", 4)
	Local nCol		:= 7
	/*
	If cTabela == ENTIDADES_ICBF .OR. cTabela == ENTIDADES_SENA
		nCol:= 8
	EndIf
	*/
    If (nPos > 0)
    	cReturn	:= fTabela(cTabela, nPos, nCol)
    EndIf
Return cReturn


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ณ
ณ	U se tiver menos de 20 filiais ou nใo tenha filiais em mais de 5 cidades. 
ณ	C se tiver mais de 20 filiais ou tenha filiais em mais de 5 cidades. 
ณ	S se selecionar apenas uma filial na pergunte filial de ate. 
ณ	D depende da natureza juridica == 1,3,4 ou 5
ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function GetPresentationForm(nOpc)
	Local nEstados
	Local nFiliais
	Local cReturn

	Do Case
		Case nOpc == 1
			cReturn := "U"
		Case nOpc == 2
			cReturn := "C"
		Case nOpc == 3
			cReturn := "S"
		Case nOpc == 4
			cReturn := "D"
	EndCase 
Return cReturn


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function CountStates()
	Local aEstados	:= {}
	Local aArea		:= SM0->(GetArea())

	DBSelectArea("SM0")	
	DBGoTop()

	While !SM0->(EOF())
		If AScan(aEstados, {|x| x == SM0->M0_ESTENT}) == 0
			AAdd(aEstados, SM0->M0_ESTENT)
		EndIf
		
		SM0->(DBSkip())
	EndDo
	
	RestArea(aArea)
Return Len(aEstados)


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function fConvertString(cFilials)
	Local aBranchs	:= {}
	Local aArea		:= GetArea()
	Local cSucursal	:= cFilials
	Local nPosAnt 	:= 1
	Local nPosAct 	:=  At(";", cFilSuc)
	If nPosAct > 0
		While nPos > 0 .and. nPos <= len(cSucusal)
			AAdd(aBranchs,Substr(cSucursal,nPosAnt,nPosAct-1))
			cSucursal := Substr(cSucursal,nPosAct + 1)
			nPosAnt := nPosAct + 1
			nPosAct :=  At(";" , cSucursal)
		EndDo
	Else 
		AAdd(aBranchs,cFilials)
	End If

	RestArea(aArea)
Return aBranchs


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function GetContributorClass()
	Local cReturn
	Local aArea	:= GetArea()
	Local nTotal

	DBSelectArea("SRA")

	COUNT TO nTotal FOR RA_SITFOLH != "D"
	
	If nTotal > 200
		cReturn:= "A"
	Else
		cReturn:= "B"	
	EndIf
	
	RestArea(aArea)
Return cReturn


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณfVerAfas  ณAutorณAbel Ribeiro               ณDataณ04/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณVerIfica afastamentos Funcionarios         			        ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function fVerAfas(cFilSRA, cMat, dPerPag)
	Local lAfast	:= .F.
	Local cQuery	:= ""
	Local cAlias	:= ""
	Local cTipoAf 	:= ""
	Local dDtIni1 	:= CTOD("//")
	Local dDtIni2  	:= CTOD("//")
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Busca os dias de afastamento do periodo corrente.  			 |
	//ณ 5=Suspensao de Contrato de Trabalho ou 1=Ausencia sem Pagto  |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aSR8Dados  := {}   //ARRAY para armazenar os dias de afastamento para posterior tratamento de dias aplicados
	nDiasAf := 0
	
	dDtInIfec:= FirstDate(dPerPag)
	dDtFimFec:= LastDate(dPerPag)
	
#IFDEF TOP
	cAlias := "Q1"
	cQuery := " SELECT RCM_TIPO FROM " + RetSqlName("RCM")
	cQuery += " WHERE RCM_TIPOAF IN ( '1','5' ) AND "              //Somente Tipo 1= Ausencia sem pagto e 5=Suspensao de COntrato de  Trabalho
	cQuery += " D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
	While (cAlias)->(!Eof())
		cTipoAf += "'" + (cAlias)->RCM_TIPO + "'"
		(cAlias)->(DbSkip())
		If (cAlias)->(!Eof())
			cTipoAf += ","
		EndIf
	Enddo
	
	(cAlias)->(DbCloseArea())
	
	If !Empty(cTipoAf) 
	    If Empty(cTipoAf)
	    	cTipoAf:= "''"
	    EndIf

		cAlias := GetNextAlias()
		cQuery := " SELECT * FROM " + RetSqlName("SR8") + " SR8 "
		cQuery += " WHERE R8_FILIAL = '" + cFilSRA + "' AND "
		cQuery += "       R8_MAT = '" + cMat + "' AND "
		cQuery += "       R8_TIPOAFA IN ( " + cTipoAf + ") AND "
		cQuery += "       D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

		lAfast := IIf(RECCOUNT() > 0,.T.,.F.)

		While (cAlias)->(!Eof()) .And. (cAlias)->( R8_FILIAL + R8_MAT ) = cFilSra + cMat               
			If (cAlias)->R8_DATAFIM < DTOS(dDtInIfec)
			   (cAlias)->(DbSkip() )       
			   LOOP
			EndIf
			
			If (cAlias)->R8_DATAINI > DTOS(dDtInIfec) 
			   dDTIni1 := (cAlias)->R8_DATAINI
			Else
			   dDTIni1 := dDtInIfec
			EndIf
			
			If (cAlias)->R8_DATAFIM < DTOS(dDtFimFec) 
			   dDTIni2 := (cAlias)->R8_DATAFIM
			Else
			   dDTIni2 := dDtFimFec
			EndIf
			
			If VALTYPE(dDTIni2) == 'C' 
				dDtIni2 := STOD(dDTIni2)
			EndIf
			    
			If VALTYPE(dDTIni1) == 'C'   
				dDtIni1 := STOD(dDTIni1)
			EndIf     
			    
			nDiasAf += SR8->R8_DURACAO	          
			lAfast := .T.	
			(cAlias)->(DbSkip() )
		EndDo	

		(cAlias)->(DbCloseArea())
	EndIf
#ENDIF
Return lAfast


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function GetNITCode(cTexto)
Local cReturn
Local nChars
Local nChar
Local cCaracter	:= "ฤ + / \ . ,"
Local cSubstit	:= ""
Local cNewLin	:= ""

	cTexto := Iif( Empty( cTexto ) .or. ValType( cTexto ) != "C", "" , cTexto )
	cTexto := "" + AllTrim(cTexto) + "  "
	
	nChars := Len( Alltrim(cTexto) )
	For nChar := 1 To nChars
		cImpCar := SubStr( cTexto , nChar , 1 )
		IF ( nAt := At( cImpCar , cCaracter ) ) > 0
			cImpCar := SubStr( cSubstit , nAt , 1 )
		EndIF
		cNewLin += cImpCar
	Next nChar

cReturn := SubStr(cNewLin, 1, Len(cNewLin) - 1)
Return cReturn


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function GetNITDigit(cNIT)
	Local cReturn:= "00"+AllTrim(cNIT)
	
	cReturn := SubStr(cReturn, Len(cReturn), 1)
Return cReturn


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function AcmPensao(oAcumulador, cCodAFP, nVal06, nVal07, nVal08, nVal09, nVal10)
	Local oAFP
	
	If !oAcumulador:ContainsKey(cCodAFP)
		oAFP:= HashTable():New()
		oAFP:Add( "6", nVal06)
		oAFP:Add( "7", nVal07)
		oAFP:Add( "8", nVal08)
		oAFP:Add( "9", nVal09)
		oAFP:Add("10", nVal10)
		oAFP:Add("COUNT", 1)
	Else
		oAFP:= oAcumulador:GetItem(cCodAFP)
		oAFP:SetItem( "6", oAFP:GetItem( "6") + nVal06)
		oAFP:SetItem( "7", oAFP:GetItem( "7") + nVal07)
		oAFP:SetItem( "8", oAFP:GetItem( "8") + nVal08)
		oAFP:SetItem( "9", oAFP:GetItem( "9") + nVal09)
		oAFP:SetItem("10", oAFP:GetItem("10") + nVal10)
		oAFP:SetItem("COUNT", oAFP:GetItem("COUNT") + 1)		
	EndIf
	
	oAcumulador:SetItem(cCodAFP, oAFP)
Return 


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function AcmSaude(oAcumulador, cCodEPS, nVal06, nVal07, nVal09, nVal11, nVal24, cCdAutIncap, cCdAutMater)
	Local oEPS

	If !oAcumulador:ContainsKey(cCodEPS)
		oEPS:= HashTable():New()
		oEPS:Add( "6", nVal06)
		oEPS:Add( "7", nVal07)
		oEPS:Add( "9", nVal09)
		oEPS:Add("11", nVal11)
		oEPS:Add("24", nVal24)
		oEPS:Add("COUNT", 1)
		oEPS:Add("MAX(9)", 0)
		oEPS:Add("MAX(11)", 0)
	Else
		oEPS:= oAcumulador:GetItem(cCodEPS)
		oEPS:SetItem( "6", oEPS:GetItem( "6") + nVal06)
		oEPS:SetItem( "7", oEPS:GetItem( "7") + nVal07)
		oEPS:SetItem( "9", oEPS:GetItem( "9") + nVal09)
		oEPS:SetItem("11", oEPS:GetItem("11") + nVal11)	
		oEPS:SetItem("24", oEPS:GetItem("24") + nVal24)
		oEPS:SetItem("COUNT", oEPS:GetItem("COUNT") + 1)		
	EndIf
	
	If nVal09 > oEPS:GetItem("MAX(9)")
		oEPS:SetItem("MAX(9)", nVal09)	
		oEPS:SetItem("8", cCdAutIncap)
	EndIf
	
	If nVal11 > oEPS:GetItem("MAX(11)")
		oEPS:SetItem("MAX(11)", nVal11)	
		oEPS:SetItem("10", cCdAutMater)
	EndIf
	
	oAcumulador:SetItem(cCodEPS, oEPS)
Return 


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function AcmRiscos(oAcumulador, cCodARP, nVal06, nVal08, cCdAutIncap, nVal09)
	Local oARP
	Default nVal09 := 0

	If !oAcumulador:ContainsKey(cCodARP)
		oARP:= HashTable():New()
		oARP:Add( "6", nVal06)
		oARP:Add( "8", nVal08)
		oARP:Add("COUNT", 1)

		oARP:Add("MAX(8)", 0)
	Else
		oARP:= oAcumulador:GetItem(cCodARP)
		oARP:SetItem("6", oARP:GetItem("6") + nVal06)
		oARP:SetItem("8", oARP:GetItem("8") + nVal08)
		oARP:SetItem("COUNT", oARP:GetItem("COUNT") + 1)
	EndIf

	If nVal08 > oARP:GetItem("MAX(8)")
		oARP:SetItem("MAX(8)", nVal09)	
		oARP:SetItem("7", cCdAutIncap)
	EndIf

	oAcumulador:SetItem(cCodARP, oARP)
Return 


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function AcmCaixas(oAcumulador, cCodCCF, nVal06)
	Local oCCF

	If !oAcumulador:ContainsKey(cCodCCF)
		oCCF:= HashTable():New()
		oCCF:Add( "6", nVal06)
		oCCF:Add("COUNT", 1)
	Else
		oCCF:= oAcumulador:GetItem(cCodCCF)
		oCCF:SetItem("6", oCCF:GetItem("6") + nVal06)
		oCCF:SetItem("COUNT", oCCF:GetItem("COUNT") + 1)		
	EndIf
	
	oAcumulador:SetItem(cCodCCF, oCCF)
Return 


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function AcmSENA(oAcumulador, cCodSENA, nVal06)
	Local oSENA

	If !oAcumulador:ContainsKey(cCodSENA)
		oSENA:= HashTable():New()
		oSENA:Add("6", nVal06)
		oSENA:Add("COUNT", 1)
	Else
		oSENA:= oAcumulador:GetItem(cCodSENA)
		oSENA:SetItem("6", oSENA:GetItem("6") + nVal06)
		oSENA:SetItem("COUNT", oSENA:GetItem("COUNT") + 1)		
	EndIf
	
	oAcumulador:SetItem(cCodSENA, oSENA)
Return 


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function AcmICBF(oAcumulador, cCodICBF, nVal05)
	Local oICBF

	If !oAcumulador:ContainsKey(cCodICBF)
		oICBF:= HashTable():New()
		oICBF:Add("5", nVal05)
		oICBF:Add("COUNT", 1)
	Else
		oICBF:= oAcumulador:GetItem(cCodICBF)
		oICBF:SetItem("5", oICBF:GetItem("5") + nVal05)
		oICBF:SetItem("COUNT", oICBF:GetItem("COUNT") + 1)		
	EndIf
	
	oAcumulador:SetItem(cCodICBF, oICBF)
Return


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function AcmTotal(oAcumulador, cCampo, nValue)
	If !oAcumulador:ContainsKey(cCampo)
		oAcumulador:Add(cCampo, nValue)
	Else
		oAcumulador:SetItem(cCampo, oAcumulador:GetItem(cCampo) + nValue)
	EndIf
Return 


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Function fTipoPlanilha()
	Local cVarRet := Alltrim(ReadVar())
	Local cReturn := &(cVarRet)
	Local aOpcoes := {	"E - " + STR0018,;	//"Funcionแrios Empresas"
							"Y - " + STR0019,;	//"Aut๔nomos Empresas"
							"A - " + STR0020,;	//"Funcionแrios Adicionais"
							"I - " + STR0021,;	//"Aut๔nomos"
							"S - " + STR0022,;	//"Funcionแrios de Aut๔nomos"
							"M - " + STR0023,;	//"Mora"
							"N - " + STR0024;	//"Corre็๕es"
					 }  	
					    
			
	IF f_Opcoes(@cReturn, STR0025, aOpcoes, "EYAISMN", 12, 49, .T.)  // Chama funcao f_Opcoes
		&(cVarRet) := cReturn										 // Devolve Resultado
	EndIF
Return cReturn


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function GetValCodFol(aVerbas, cIdCalc, nCol)
	Local nReturn	:= 0
	Local cCodFol	:= fGetCodFol(cIdCalc)
	Local nPos		:= Ascan(aVerbas, {|x| x[3] == Iif( !Empty(cCodFol),cCodFol,"!!!") } )
	Local nPosAux	:= nPos+1

	While (nPos > 0)
		nReturn	+= aVerbas[nPos][nCol]

		nPos := Ascan(aVerbas, {|x| x[3] == cCodFol }, nPosAux)
		nPosAux	:= nPos+1
	EndDo
Return nReturn


/*/
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFun…o    ณ          ณAutorณRogerio Ribeiro            ณDataณ11/03/2009ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescri…o ณ															ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<Vide Parametros Formais>									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGPER880			                    	   					ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Static Function ChangeFileName(cFile, cFil)
	Local cReturn:= FileNoExt(cFile)
	Local cExt   := StrTran(cFile, cReturn, "")
	Local cMyFil := StrTran(cFil, " ", "")
Return cReturn + "-" + cMyFil + cExt

Static Function DateToStr(dDate, cFormat)
	Local cReturn

	If cFormat == "YYYY-MM"
		cReturn := Year2Str(dDate) +"-"+ Month2Str(dDate)
	Elseif cFormat == "YYYYMM"
		cReturn := Year2Str(dDate) + Month2Str(dDate)
	Else
		cReturn := Year2Str(dDate) +"-"+ Month2Str(dDate) +"-"+ Day2Str(dDate)
	EndIf
Return cReturn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPER880   บAutor  ณ Equipe RH Inovacao บ Data ณ  22/09/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de arquivo magnetico - PILA                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Microsiga Protheus 11                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fBaseICB()

	Local aArea := GetArea()
	Local nRet 		:= 0
	Local cFields 	:= ""	
	Local cFiltro		:= ""
	Local cAliasQry 	:= GetNextAlias()

	Local cPDSRD		:= fGetCodfol("0875")
	Local cFil		:= ""
	Local cPeriodo 	:= DateToStr(CTOD("01/" + MV_PAR04),"YYYYMM")
	
	cFil := RANGESX1("RD_FILIAL", cFilSuc)
	cFil := iif(Empty(cFilSuc),"% SRD.RD_FILIAL='" + xFilial("SRD") +"' %","% SRD." + cFil+ " %")
	
	
	cFields := "% SUM(RD_VALOR) ID0875 %"  
	cFiltro := 	"% SRD." + RANGESX1("RD_PROCES", cProcesso)
	cFiltro += " AND SRD." + RANGESX1("RD_ROTEIR", cProcedim) + " %" 
	BeginSql alias cAliasQry
		SELECT %exp:cFields%
		FROM %table:SRD% SRD  
		INNER JOIN  %table:SRV% SRV 
		ON 	    SRD.RD_PD = SRV.RV_COD 	
		WHERE  %exp:cFil% AND
		  		%exp:CfILTRO%  AND
		   		SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND   
		   		SRV.RV_COD = %exp:Upper(cPDSRD)%
		  AND SRD.%notDel%
		  AND SRV.%notDel%
		  GROUP BY SRD.RD_FILIAL,RD_PD
	EndSql
	
		
	If (cAliasQry)->(ID0875) > 0
		nRet := (cAliasQry)->(ID0875)
	EndIf
	
	(cAliasqry)->(dbCloseArea())
	RestArea(aArea)
Return(nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfGetcodPilบAutor  ณmayra.camargo       บ Data ณ 31/12/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene el c๓digo de la pila de la tabla S008 seg๚n el nit บฑฑ
ฑฑบ          ณ de la entidad.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GPE                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FgetCodPila()
	Local cCodPila := ""
	Local cNitARL  := getParameter("S012",MV_PAR02,6) 
	Local nI := 0
	
	nI := fPostab("S008",cNITARL,"=",4)
	Ni := iif(Ni == 0, 1, nI)
	cCodPila := Substr(fTabela("S008",nI,7),1,6)

Return cCodPila
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณgetMovRCP บAutor  |mayra.camargo       บ Data ณ  31/12/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene los movimientos de tray. laboral seg๚n el          บฑฑ
ฑฑบ          ณ periodo para el empleado en cuestion                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ getMovRCP(cNIT,aHeader,aMat)                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcNIT := NIT  de la entidad a buscar                         บฑฑ
ฑฑบ          ณaHeader := Array con lso campos de la RCP                   บฑฑ
ฑฑบ          ณaMat := Matriculas a buscar ya que el empleado puede estar  บฑฑ
ฑฑบ          ณ en una o mแs sucursales                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ gpe                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function getMovRCP(cNIT,aHeader,aMat)
	Local aDados 		:= {}
	Local aArea		:= GetArea()
	Local cRCP		:= "RCP"
	Local aCols		:= {}
	Local cFields		:= ""
	Local cAliasRCP	:= GetNextAlias()
	Local cRCPTab		:= '%'+RetSqlName('RCP')+'%'
	Local cQryRCP 	:= "" 
	Local nFields		:= 0
	Local aTray		:= {}
	Local nPos		:= 0
	Local cMats		:= "%("
	Local cFils		:= "%("
	lOCAL Ni 			:= 0
	DEFAULT cNIT := (QSRA)->RA_RG
	DEFAULT aHeader := {}
	//- Carregar somente os itens gerados pelo select
				
	cFields := ""
		
	cFields :=  "%" 
	
	For nI := 1 to len(aMat)
		cMats += "'" + aMat[nI,2] + "'"
		cFils += "'" + aMat[nI,1] + "'"
		If nI < len(aMat)
			cMats += ","
			cFils += ","
		Else 
			cMats+= ")%"
			cFils+= ")%"
		End If
	Next nI		
	
	For nFields := 1 to len(aHeader)
				
		//If Ascan(aVirtual,{|x| x = aHeader[nFields,2]}) = 0
			cFields += AllTrim(aHeader[nFields,1])
			if nFields <len(aHeader)
	    		cFields += ", "
	    	End If
		//Endif
				
	Next nFields
	
	cFields +=  "%"
	 
	BeginSql alias cAliasRCP
		SELECT %exp:cFields%
		FROM %exp:cRCPtab%
		WHERE RCP_FILIAL IN %exp:cFils%
			  AND RCP_MAT IN %exp:cMats% //RCP_RG = %exp:cNIT%
		  AND RCP_DTMOV BETWEEN %exp:dPerPag% AND %exp:dFinPer%
		  AND %notDel% 
		  ORDER BY RCP_DTMOV,RCP_TPMOV,RCP_MAT 
	EndSql
	
	//-- Geracao das informacoes no array de Trajetoria Laboral do Funcionario
	While (cAliasRCP)->(!Eof())
		aTray := {}
		For nFields := 1 to LEN(aHeader)
			AADD(aTray,{aHeader[nFields,1] , (cAliasRCP)->&(aHeader[nFields,1])})		
		Next nFields
		
		AADD (aDados, aTray)
		(cAliasRCP)->(dbSkip())		
	EndDo
	(cAliasRCP)->( DbCloseArea() )
	
	RestArea(aArea)

Return aDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfgetmovperบAutor  |mayra.camargo       บ Data ณ  31/12/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene los movimientos de tray. laboral seg๚n el          บฑฑ
ฑฑบ          ณ periodo para el empleado en cuestion                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ getMovRCP(cNIT,aHeader,aMat)                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcNITEnt := NIT  de la entidad a buscar                      บฑฑ
ฑฑบ          ณaMat := Matriculas a buscar ya que el empleado puede estar  บฑฑ
ฑฑบ          ณ en una o mแs sucursales                                    บฑฑ
ฑฑบ          ณcIDCal := Identificador de cแlculo a buscar                 บฑฑ
ฑฑบ          ณcNumId := para el caso de ausentismos se busca por numid    บฑฑ
ฑฑบ          ณcNConcepto := para el caso de ausentismos se busca por Conc.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ gpe                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FgetMovPer(cNITEnt,aMat,cIDCal,aPer ,cNumID,cConcepto)
	Local aDados 		:= {}
	Local aArea		:= GetArea()
	Local cFields		:= ""
	Local cAliasMov	:= GetNextAlias()
	Local nFields		:= 0
	Local aTray		:= {}
	Local nPos		:= 0
	Local cMats		:= "%("
	Local cFils		:= "%("
	Local nI 			:= 0
	Local cRotSRD		:= "% SRD." + rangeSX1("RD_ROTEIR",cProcedim) + " %"
	Local cRotSRC		:= "% SRC." + rangeSX1("RC_ROTEIR",cProcedim) + " %"
	Local cPD			:= "" 
	Local cExpPer		:= "%"
	Local cExpEntSRC	:= ""
	Local cExpEntSRD	:= ""
	Local cExpFilSRC 	:= ""
	Local cExpFilSRD := ""
	Local nPos		:= 0
	Local cAux		:= ""
	Local nTam		:= TamSX3("RV_CODFOL")[1]
	
	DEFAULT cNITEnt 	:= Space(TamSx3("RA_MAT"))
	DEFAULT aMat 	   	:= {SRA->RA_FILIAL,SRA->RA_MAT}
	DEFAULT cNumID	:=  "%%"
	DEFAULT cConcepto:= ""
	DEFAULT cIDCal 	:= ""
	//- Carregar somente os itens gerados pelo select
	
	cExpFilSRC :=  IIF(!Empty(cExpFilSRC),"% AND SRC.RC_NUMID='" + cNumID+ "' %","%%")
	cExpFilSRD :=  IIF(!Empty(cExpFilSRD),"% AND SRD.RD_NUMID='" + cNumID+ "' %","%%")
	
	cExpEntSRC	:= IIF(!Empty(cNITEnt),"% AND SRC.RC_ENTIDAD='" + cNITEnt+ "' %","%%")
	cExpEntSRD	:= IIF(!Empty(cNITEnt),"% AND SRD.RD_ENTIDAD='" + cNITEnt+ "' %","%%")
	
	If !Empty(cIdCal)
				
		If AT(";", cIDCal) > 0
 			cAux := cIDCal
 			nPos := AT(";", cIDCal)
 			nI := 1
 			While nPos > 0 .and.  nPos <= len(cIDCal)
 				cPD +=  Fgetcodfol(Substr(cAux,nI,nTam)) +"','"
 				nI := nPos + 1
 				cAux := Substr(cAux,nI)
 				nPos := AT(";", cAux)
 				nI := 1
 			EndDo
 			IF !Empty(cAux)
 				cPD +=  Fgetcodfol(Substr(cAux,1)) +"','"
 			End If
 			If Substr(cPD,Len(cPD)-1,2)==",'"
		    	cPD:="%('" + Substr(cPD,1,Len(cPD)-2)+") %"
		    Else
			    cPD:= "%('" + cPD + "')%"
			Endif 
		Else
			cPD :="%('" + fgetcodfol(cIDCal)+ "') %" 
		End If
	Else	
		cPD :="%('" + cConcepto + "') %" 
	End If
	
	For nI := 1 to len(aMat)
		cMats += "'" + aMat[nI,2] + "'"
		cFils += "'" + aMat[nI,1] + "'"
		If nI < len(aMat)
			cMats += ","
			cFils += ","
		Else 
			cMats+= ")%"
			cFils+= ")%"
		End If
	Next nI			
	
	cExpPer := "%("
	For nI := 1 to len(aPer)
		cExpPer += "'" + aPer[nI,1] + "'"
		
		If nI < len(aPer)
			cExpPer += ","
		Else 
			cExpPer+= ")%"
		End If
	Next nI	
	
	BeginSql alias cAliasMov
		SELECT SUM(VALOR) AS VALOR, SUM(HORAS) AS HORAS
		FROM (
	
			SELECT sum(SRC.RC_VALOR) AS VALOR,sum(SRC.RC_HORAS) AS HORAS
			FROM %table:SRA% SRA	INNER JOIN %table:SRC% SRC 
			ON 	    SRA.RA_FILIAL = SRC.RC_FILIAL	AND
					SRA.RA_MAT    = SRC.RC_MAT		
			WHERE  SRA.RA_FILIAL IN %exp:cFils%
			  AND SRA.RA_MAT IN %exp:cMats% 
			  AND SRC.RC_PD IN %exp:cPD%
			  AND %exp:cRotSRC%
			  AND SRC.RC_PERIODO IN %exp:cExpPer%
			  AND SRA.%notDel% %exp:cExpFilSRC% AND SRC.%notDel% %exp:cExpEntSRC%
		UNION 
			SELECT sum(SRD.RD_VALOR) AS VALOR,sum(SRD.RD_HORAS) AS HORAS
			FROM %table:SRA% SRA	INNER JOIN %table:SRD% SRD 
			ON 	    SRA.RA_FILIAL = SRD.RD_FILIAL	AND
					SRA.RA_MAT    = SRD.RD_MAT		
			WHERE  SRA.RA_FILIAL IN %exp:cFils%
			  AND SRA.RA_MAT IN %exp:cMats% 
			  AND SRD.RD_PD IN %exp:cPD%
			  AND %exp:cRotSRD%
			  AND SRD.RD_PERIODO IN %exp:cExpPer%
			  AND SRA.%notDel% %exp:cExpFilSRD% AND SRD.%notDel% %exp:cExpEntSRD%		  	
		  ) V

	EndSql
	
	//-- Geracao das informacoes no array de Trajetoria Laboral do Funcionario
	While (cAliasMov)->(!Eof())
		AADD(aDados,{(cAliasMov)->HORAS,(cAliasMov)->VALOR})		
		(cAliasMov)->(dbSkip())		
	EndDo
	(cAliasMov)->( DbCloseArea() )
	
	RestArea(aArea)

Return aDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfFindMatAdic(cNIT)บAutor: mayra.camargoบ Data ณ 31/12/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca las matrํculas adicionales del empleado por NIT.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function fFindMatAdic(cNIT)
	Local aArea		:= GetArea()
	Local cFields
	Local cAliasSRA	:= GetNextAlias()
	Local aDados		:= {}
	Local nAusCont	:= 0
	Local nCampos
	Local cQryDep 	:= "" 
	Local cSRATab		:= '%'+RetSqlName('SRA')+'%'
	
	DEFAULT cNIT	 := SRA->RA_RG
	
	//- Carregar somente os itens gerados pelo select

	cFields := "%RA_FILIAL,RA_MAT,RA_PROCES%"			

	//-- Leitura dos registros por ordem de Sequencia
	BeginSql alias cAliasSRA
		SELECT %exp:cFields%
		FROM %table:SRA%
		WHERE RA_RG = %exp:cNIT%
		  AND %notDel%
		  ORDER BY RA_MAT 
	EndSql
	
	//-- Geracao das informacoes no array de Trajetoria Laboral do Funcionario
	While (cAliasSRA)->(!Eof())
		If rTrim((cAliasSRA)->RA_PROCES) $ cProcesso
			aadd(aDados,{(cAliasSRA)-> RA_FILIAL,(cAliasSRA)->RA_MAT ,(cAliasSRA)->RA_PROCES})
		End If
		(cAliasSRA)->( DbSkip() )			
	EndDo
	(cAliasSRA)->( DbCloseArea() )
	
	RestArea(aArea)
Return aDados
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfgetPer   บAutor  ณmayra.camargo       บ Data ณ 31/12/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca los c๓digos de los periodos comprendidos en el        บฑฑ
ฑฑบDesc.     ณmes/a๑o indicados en el parametro MV_PAR04                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function fgetPer(cMes,cYear)

	Local aPer := {}
	Local aArea := getArea()
	
	cMes := strZero(cMes,2) 
	cYear:= str(cYear,4)
	
	dbselectarea("RCH")
	dbSetOrder(7)
	
	if RCH->(dbSeek(XFILIAL("RCH")+cYear+cMes))	
		Do While RCH->(!EOF()) 
			If RCH->RCH_MES == cMes .AND. RCH->RCH_ANO == cYear .and. RCH->RCH_ROTEIR $ cProcedim .and. rTrim(RCH->RCH_PROCES) $ cProcesso
					AADD(aPer,{RCH->RCH_PER,RCH->RCH_ROTEIR,RCH->RCH_PROCES,RCH->RCH_DTINI,RCH->RCH_DTFIM})
			EndIF
			RCH->(DBSkip())
		EndDo
	eND iF
	RestArea(aArea)		
Return aPer
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณgetRegRG1 บAutor  | mayra.camargo      บ Data ณ  31/12/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณOntiene datos de la RG1                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ getRegRG1(aMat,cCodAFP,lIndica)                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMat := Matrํculas ab uscar.                                บฑฑ
ฑฑบ          ณcCodAFP:= codigo de la Entidad de pensi๓n                   บฑฑ
ฑฑบ          ณlindica:= .F. para bsucar por tipo de calculo ='A'          บฑฑ
ฑฑบ          ณ         .T. para buscar por concepto para id calculo 1362  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GPE                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function getRegRG1(aMat,cCodAFP,lIndica)
	Local aDados 		:= {}
	Local aArea		:= GetArea()
	Local cRG1		:= "RG1"
	Local aCols		:= {}
	Local cFields		:= ""
	Local cAliasRG1	:= GetNextAlias()
	Local cRCPTab		:= '%'+RetSqlName('RG1')+'%'
	Local cQryRCP 	:= "" 
	Local nFields		:= 0
	Local nI			:= 0
	Local cExpTpCalc	:= "%%"
	Local cMats		:= "%("
	Local cFils		:= "%("
	Local cPD 			:= "%%"
	DEFAULT cCodAFp	:= SRA->RA_CODAFP
	DEFAULT aMAT 		:= {SRA->RA_FILIAL,SRA->RA_MAT}
	DEFAULT lIndica	:= .F.
	//- Carregar somente os itens gerados pelo select
			
	cFields :=  ""
	cFields :=  "% RG1_TPDATO, RG1_TPBLEG %"
	cPd := fGetcodfol("1362")
	For nI := 1 to len(aMat)
		cMats += "'" + aMat[nI,2] + "'"
		cFils += "'" + aMat[nI,1] + "'"
		If nI < len(aMat)
			cMats += ","
			cFils += ","
		Else 
			cMats+= ")%"
			cFils+= ")%"
		End If
	Next nI			
	
	If lIndica
		cPd := "%AND RG1_PD IN ('"+ fGetcodfol("1362") +"') %"
	Else
		cPD := "%AND RG1_TPCALC = 'A' AND  RG1_TPBLEG='"+ cCodAFP +"' %"	
	End If
			 
	BeginSql alias cAliasRG1
		SELECT %exp:cFields%
		FROM  %table:RG1% 
		WHERE  RG1_FILIAL IN %exp:cFils%
		  AND RG1_MAT IN %exp:cMats% 
		  AND (RG1_DINIPG >= %exp:dPerPag% OR RG1_DFIMPG <= %exp:dFinPer%)
		  AND %notDel%  %exp:cPd%	
	EndSql
	
	//-- Geracao das informacoes no array de Afastamentos do Funcionario
	While (cAliasRG1)->(!Eof())
				
		//Estructura array
		//+------------------+
		//| 1.-Filial        |
		//| 2.-Matricula     |
		//+------------------+
			  
		AADD(aDados,{	(cAliasRG1)->RG1_TPDATO	,;
						(cAliasRG1)->RG1_TPBLEG	})				
		(cAliasRG1)->(dbSkip())
				
	EndDo
	(cAliasRG1)->( DbCloseArea() )
	
	RestArea(aArea)

Return aDados


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณgetAusSR8 บAutor  | mayra.camargo      บ Data ณ  31/12/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณOntiene ausentismos del periodo para el empleado dado.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ getAusSR8(cNIT,aMat,aHeader,aPer)                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMat := Matrํculas ab uscar.                                บฑฑ
ฑฑบ          ณaPEr:= array con codigos de periodos comprendidos en para-  บฑฑ
ฑฑบ          ณmetro MV_PAR04.                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GPE                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function getAusSR8(aMat,aPer)
	Local aDados 		:= {}
	Local aArea		:= GetArea()
	Local cSR8		:= "SR8"
	Local aCols		:= {}
	Local cFields		:= ""
	Local cAliasSR8	:= GetNextAlias()
	Local cRCPTab		:= '%'+RetSqlName('SR8')+'%'
	Local cQryRCP 	:= "" 
	Local nFields		:= 0
	Local nI			:= 0
	Local cExpPer		:= ""
	Local cExpTpImss	:= "%('A','M','P','G','V','L','C','E')%"
	Local cMats		:= "%("
	Local cFils		:= "%("
	DEFAULT aPer	:= {}
	DEFAULT aMAT 		:= {}
	
	//- Carregar somente os itens gerados pelo select
				
	cFields :=  ""
	cFields :=  "% SR8.R8_FILIAL, SR8.R8_MAT,SR8.R8_TIPOAFA,SR8.R8_NUMID,SR8.R8_DATAINI,"
	cFields +=	 "SR8.R8_DATAFIM,SR8.R8_CODRPAT, SR8.R8_NITAFP,RCM.RCM_TPIMSS,SR8.R8_NAUTORI,SR8.R8_PD %" 
	
	cExpPer := "%("
	For nI := 1 to len(aPer)
		cExpPer += "'" + aPer[nI,1] + "'"
		
		If nI < len(aPer)
			cExpPer += ","
		Else 
			cExpPer+= ")%"
		End If
	Next nI	
	
	For nI := 1 to len(aMat)
		cMats += "'" + aMat[nI,2] + "'"
		cFils += "'" + aMat[nI,1] + "'"
		If nI < len(aMat)
			cMats += ","
			cFils += ","
		Else 
			cMats+= ")%"
			cFils+= ")%"
		End If
	Next nI			
	
		 
	BeginSql alias cAliasSR8
		SELECT %exp:cFields%
		FROM  %table:SR8% SR8 INNER JOIN %table:RCM% RCM 
		ON SR8.R8_TIPOAFA = RCM.RCM_TIPO 
		WHERE  SR8.R8_FILIAL IN %exp:cFils%
		  AND SR8.R8_MAT IN %exp:cMats% 
		  AND (SR8.R8_DATAINI >= %exp:dPerPag% OR SR8.R8_DATAFIM <= %exp:dFinPer%)
		  AND SR8.%notDel% 
		  AND RCM.%notDel% 
		  AND RCM.RCM_TPIMSS IN %exp:cExpTpImss%
		  ORDER BY SR8.R8_DATAINI
	EndSql
	
	//-- Geracao das informacoes no array de Afastamentos do Funcionario
	While (cAliasSR8)->(!Eof())
				
		//Estructura array
		//+------------------+
		//| 1.-Filial        |
		//| 2.-Matricula     |
		//| 3.-Tipo Afa		|
		//| 4.-Num ID			|
		//| 5.-fecha inicio	|
		//| 6.-Fecha Fin		|
		//| 7.-EPS				|
		//| 8.-AFP				|
		//| 9.-tp imss		|
		//|10.-No. Autoriza	|
		//|11.-Concepto		|
		//+------------------+
			  
		AADD(aDados,{	(cAliasSR8)->R8_FILIAL	,;
						(cAliasSR8)->R8_MAT		,;
						(cAliasSR8)->R8_TIPOAFA	,;
						(cAliasSR8)->R8_NUMID	,;
						(cAliasSR8)->R8_DATAINI	,;
						(cAliasSR8)->R8_DATAFIM	,;
						(cAliasSR8)->R8_CODRPAT	,;
						(cAliasSR8)->R8_NITAFP	,;
						(cAliasSR8)->RCM_TPIMSS	,;
						(cAliasSR8)->R8_NAUTORI ,;
						(cAliasSR8)->R8_PD})				
		(cAliasSR8)->(dbSkip())
				
	EndDo
	(cAliasSR8)->( DbCloseArea() )
	
	RestArea(aArea)

Return aDados

//+--------------------------------------------------------------------------------------------------------------------------////
//| 	DEFINICIำN DE LA CLASE PILA                                                                                          |
//+-------------------------------------------------------------------------------------------------------------------------+////
#DEFINE PILA_TAMANHO	1
#DEFINE PILA_INICIO		2
#DEFINE PILA_FINAL		3
#DEFINE PILA_TIPO		4
#DEFINE PILA_DESCRICAO	5
#DEFINE PILA_FORMATO	6

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออออออออออออออออออปฑฑ
ฑฑบPrograma  ณGPER880   บAutor  ณRogerio Ribeiro        บ Data ณ  20/02/09                บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.     ณGera arq. magnetico PILA (Planilha Integrada de Liquidacao de Aportes)      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP     											                              บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                             บฑฑ
ฑฑวฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤถฑฑ
ฑฑบProgramador  ณ Data     ณ FNC            ณ  Motivo da Alteracao                        บฑฑ
ฑฑวฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤถฑฑ
ฑฑบ             ณ01/01/2009ณ                ณ                                             บฑฑ
ฑฑศอออออออออออออฯออออออออออฯออออออออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 
Class PILA from LongClassName
	Data nFileType
	Data nRecType
	Data oRecords
	Data oNewRec
 
	Method New(nFile) CONSTRUCTOR
	Method AddRecord(nRecord)
	Method FindRecord(nPos,nVal)
	Method SetField(cPosition, xValue)
	Method GetField(cPosition)
	Method SaveRecord()
	Method GetStructure(nFile, nRecord)
	Method BuildFileLines()
	Method WriteFile(cArquivo)
	Method genExcel(cArquivo)
EndClass


/// <summary>
/// 	
/// </summary>
/// <param name="nFile"></param>
/// <returns></returns>
Method New(nFile) Class PILA
	Self:nFileType	:= nFile
	Self:oRecords	:= ArrayList():New()
	Self:oNewRec	:= NIL//HashTable():New()
Return Self


/// <summary>
/// 	
/// </summary>
/// <param name="nRecord"></param>
/// <returns></returns>
Method AddRecord(nRecord) Class PILA
	Self:SaveRecord()
	Self:nRecType := nRecord
	
	Self:oNewRec:= HashTable():New()
Return 

/// <summary>
/// 	
/// </summary>
/// <param name="cPosition"></param>
/// <param name="xValue"></param>
/// <returns></returns>
Method SetField(cPosition, xValue) Class PILA
	Self:oNewRec:SetItem(cPosition, xValue)
Return 

/// <summary>
/// 	
/// </summary>
/// <param name="cPosition"></param>
/// <param name="xValue"></param>
/// <returns></returns>
Method GetField(cPosition) Class PILA	
Return Self:oNewRec:GetItem(cPosition)

/// <summary>
/// 	
/// </summary>
/// <returns></returns>
Method SaveRecord() Class PILA
	Local nIndex
	
	If Self:oNewRec != NIL
		nIndex:= AScan(Self:oRecords:ToArray(), {|oItem| oItem:GetKey() == (Self:nRecType+1)} )
		
		If nIndex > 0
			Self:oRecords:Insert(nIndex, DictionaryEntry():New(Self:nRecType, Self:oNewRec))
		Else
			Self:oRecords:Add(DictionaryEntry():New(Self:nRecType, Self:oNewRec))
		EndIf
	EndIf
	
	Self:oNewRec:= NIL
Return 

/// <summary>
/// 	
/// </summary>
/// <param name="cPosition"></param>
/// <param name="xValue"></param>
/// <returns></returns>
Method WriteFile(cArquivo) Class PILA
	Local nHandle	:= MSFCREATE(cArquivo, 0)
	Local aLines	:= Self:BuildFileLines()
	Local nCount
	
	IF FError() != 0 .AND. nHandle = -1 
		MsgInfo("Erro de Gravacao do Arquivo - Codigo DOS: " + STR(FError(), 3), "Erro")
		Return .F.
	Endif
	
	IF File( cArquivo )
		fErase( cArquivo )
	EndIF
	
    For nCount := 1 To Len(aLines)
	    Fwrite(nHandle, aLines[nCount] + CHR(13) + CHR(10) )
	Next nCount

	FClose(nHandle)
Return .T.


Method BuildFileLines() Class PILA
	Local aLines:= {}
	Local nCount
	Local nField
	Local nRecord
	Local cString
	Local oTmpRecord
	Local oStructure
			
	For nCount:= 1 to Self:oRecords:GetCount()		
		cString:= ""
		oTmpRecord	:= Self:oRecords:GetItem(nCount):GetValue()
		nRecord		:= Self:oRecords:GetItem(nCount):GetKey()
		oStructure	:= Self:GetStructure(Self:nFileType, nRecord)	

		For nField:= 1 To oStructure:GetCount()
			xValue:= oTmpRecord:GetItem( oStructure:GetKey(nField) )			
			aFieldStruct:= oStructure:GetValue(nField)
			
			IF Len(aFieldStruct) >= PILA_FORMATO
				xValue:= Eval(aFieldStruct[PILA_FORMATO], xValue, aFieldStruct[PILA_TAMANHO])
			Else
				If ValType(xValue) == "C"
					xValue:= PadR(xValue, aFieldStruct[PILA_TAMANHO])
				ElseIf ValType(xValue) == "N"
					xValue:= StrZero(xValue, aFieldStruct[PILA_TAMANHO])
				ElseIf ValType(xValue) == "D"
					xValue:= DTOS(xValue)
				ElseIf ValType(xValue) == "L"
					xValue:= IIF(xValue, "T", "F")
				ElseIf ValType(xValue) == "U"
					xValue:= Space(aFieldStruct[PILA_TAMANHO])
				EndIf
			EndIf
			
			cString+= xValue
		Next
		
		AAdd(aLines, cString)
	Next
Return aLines


Method genExcel(cFile) Class PILA
	Local aLines:= {}
	Local nCount
	Local nField
	Local nRecord
	Local cString
	Local oTmpRecord
	Local oStructure
	Local aColumn := {}
	Local aRow := {}
	Local cWorksht := "PILA"
	Local cTable	  := "Registro tipo 2"
	Local cCell := ""

	Local oExcel := FWMSEXCEL():New()
	oExcel:AddworkSheet(cWorksht)	
	oExcel:AddTable (cWorksht,cTable)
			
	For nCount:= 1 to Self:oRecords:GetCount()		
		cString:= ""
		oTmpRecord	:= Self:oRecords:GetItem(nCount):GetValue()
		nRecord		:= Self:oRecords:GetItem(nCount):GetKey()
		oStructure	:= Self:GetStructure(Self:nFileType, nRecord)	
		
		IF nCount > 1
			IF nCount == 2 
				For nField:= 1 To oStructure:GetCount()
					cCell := oStructure:GetValue(nField)[5]
					oExcel:AddColumn(cWorkSht,cTable,cCell,1,1)
				Next nField
		 	EndIF
		 	
			For nField:= 1 To oStructure:GetCount()
	
				xValue:= oTmpRecord:GetItem( oStructure:GetKey(nField) )			
				aFieldStruct:= oStructure:GetValue(nField)
				
				IF Len(aFieldStruct) >= PILA_FORMATO
					xValue:= Eval(aFieldStruct[PILA_FORMATO], xValue, aFieldStruct[PILA_TAMANHO])
				Else
					If ValType(xValue) == "C"
						xValue:= PadR(xValue, aFieldStruct[PILA_TAMANHO])
												
					ElseIf ValType(xValue) == "N"
						xValue:= StrZero(xValue, aFieldStruct[PILA_TAMANHO])
						
					ElseIf ValType(xValue) == "D"
						xValue:= DTOS(xValue)
						
					ElseIf ValType(xValue) == "L"
						xValue:= IIF(xValue, "T", "F")
						
					ElseIf ValType(xValue) == "U"
						xValue:= Space(aFieldStruct[PILA_TAMANHO])
						
					EndIf
				EndIf
				
				AADD(aLines,xValue)
			Next nField
			
			oExcel:AddRow(cWorksht,cTable,aLines)
			aLines := {}
		EndIF
		//AAdd(aLines, cString)
	Next
	
	oExcel:Activate()
	oExcel:GetXMLFile(cFile)
	conout("Archivo Generado Exitosamente.")
Return aLines

/// <summary>
/// 	
/// </summary>
/// <param name="nFile"></param>
/// <param name="nRecord"></param>
/// <returns></returns>
Method GetStructure(nFile, nRecord) Class PILA
	Local oStructure:= HashTable():New()
	
	If (nFile == 1)
		//				Campo	Tamanho	Inicio	Final	Tipo	Descri็ใo
		oStructure:Add( "1",	{200,	  1,	200,	"A",	STR0027} )
		oStructure:Add( "2",	{  2,	201,	202,	"A",	STR0028} )
		oStructure:Add( "3",	{ 16,	203,	218,	"A",	STR0029} )
		oStructure:Add( "4",	{  1,	219,	219,	"N",	STR0030} )
		oStructure:Add( "5",	{ 10,	220,	229,	"A",	STR0031} )
		oStructure:Add( "6",	{ 40,	230,	269,	"A",	STR0032} )
		oStructure:Add( "7",	{  1,	270,	270,	"A",	STR0033} )
		oStructure:Add( "8",	{  1,	271,	271,	"N",	STR0034} )
		oStructure:Add( "9",	{  1,	272,	272,	"A",	STR0035} )
		oStructure:Add("10",	{  1,	273,	273,	"A",	STR0036} )
		oStructure:Add("11",	{ 40,	274,	313,	"A",	STR0037} )
		oStructure:Add("12",	{  3,	314,	316,	"A",	STR0038} )
		oStructure:Add("13",	{  2,	317,	318,	"A",	STR0039} )
		oStructure:Add("14",	{  4,	319,	322,	"A",	STR0040} )
		oStructure:Add("15",	{ 10,	323,	332,	"A",	STR0041} )
		oStructure:Add("16",	{ 10,	333,	342,	"A",	STR0042} )
		oStructure:Add("17",	{ 60,	343,	402,	"A",	STR0043} )
		oStructure:Add("18",	{ 16,	403,	418,	"A",	STR0044} )
		oStructure:Add("19",	{  1,	419,	419,	"A",	STR0045} )
		oStructure:Add("20",	{  2,	420,	421,	"A",	STR0046} )
		oStructure:Add("21",	{ 20,	422,	441,	"A",	STR0047} )
		oStructure:Add("22",	{ 30,	442,	471,	"A",	STR0048} )
		oStructure:Add("23",	{ 20,	472,	491,	"A",	STR0049} )
		oStructure:Add("24",	{ 30,	492,	521,	"A",	STR0050} )
		oStructure:Add("25",	{ 10,	522,	531,	"A",	STR0051} )
		oStructure:Add("26",	{  1,	532,	532,	"N",	STR0052} )
		oStructure:Add("27",	{ 10,	533,	542,	"A",	STR0053} )
		oStructure:Add("28",	{  2,	543,	544,	"A",	STR0054} )
		oStructure:Add("29",	{  7,	545,	551,	"N",	STR0055} )
		oStructure:Add("30",	{  1,	552,	552,	"N",	STR0056} )
		oStructure:Add("31",	{  2,	553,	554,	"A",	STR0054} )
		oStructure:Add("32",	{  7,	555,	556,	"A",	STR0055} )
		oStructure:Add("33",	{  2,	553,	554,	"A",	"APORTANTE EXONERADO DEL PAGO DE APORTES"} )
		oStructure:Add("34",	{  7,	555,	556,	"A",	"APORTANTE QUE SE ACOGE A LOS BENEFICIOS DE LA LEY 1429"} )
	Else
		Do Case
			Case (nRecord == 0)
			//				Campo	Tamanho	Inicio	Final	Tipo	Descri็ใo
				oStructure:Add( "1",	{200,	  1,	200,	"A",	STR0027} )
				oStructure:Add( "2",	{  2,	201,	202,	"A",	STR0028} )
				oStructure:Add( "3",	{ 16,	203,	218,	"A",	STR0029} )
				oStructure:Add( "4",	{  1,	219,	219,	"N",	STR0030} )
				oStructure:Add( "5",	{ 10,	220,	229,	"A",	STR0031} )
				oStructure:Add( "6",	{ 40,	230,	269,	"A",	STR0032} )
				oStructure:Add( "7",	{  1,	270,	270,	"A",	STR0033} )
				oStructure:Add( "8",	{  1,	271,	271,	"N",	STR0034} )
				oStructure:Add( "9",	{  1,	272,	272,	"A",	STR0035} )
				oStructure:Add("10",	{  1,	273,	273,	"A",	STR0036} )
				oStructure:Add("11",	{ 40,	274,	313,	"A",	STR0037} )
				oStructure:Add("12",	{  3,	314,	316,	"A",	STR0038} )
				oStructure:Add("13",	{  2,	317,	318,	"A",	STR0039} )
				oStructure:Add("14",	{  4,	319,	322,	"A",	STR0040} )
				oStructure:Add("15",	{ 10,	323,	332,	"A",	STR0041} )
				oStructure:Add("16",	{ 10,	333,	342,	"A",	STR0042} )
				oStructure:Add("17",	{ 60,	343,	402,	"A",	STR0043} )
				oStructure:Add("18",	{ 16,	403,	418,	"A",	STR0044} )
				oStructure:Add("19",	{  1,	419,	419,	"A",	STR0045} )
				oStructure:Add("20",	{  2,	420,	421,	"A",	STR0046} )
				oStructure:Add("21",	{ 20,	422,	441,	"A",	STR0047} )
				oStructure:Add("22",	{ 30,	442,	471,	"A",	STR0048} )
				oStructure:Add("23",	{ 20,	472,	491,	"A",	STR0049} )
				oStructure:Add("24",	{ 30,	492,	521,	"A",	STR0050} )
				oStructure:Add("25",	{ 10,	522,	531,	"A",	STR0051} )
				oStructure:Add("26",	{  1,	532,	532,	"N",	STR0052} )
				oStructure:Add("27",	{ 10,	533,	542,	"A",	STR0053} )
				oStructure:Add("28",	{  2,	543,	544,	"A",	STR0054} )
				oStructure:Add("29",	{  7,	545,	551,	"N",	STR0055} )
				oStructure:Add("30",	{  1,	552,	552,	"N",	STR0056} )
				oStructure:Add("31",	{  2,	553,	554,	"A",	STR0054} )
				oStructure:Add("32",	{  7,	555,	556,	"A",	STR0055} )
				oStructure:Add("33",	{  2,	553,	554,	"A",	"APORTANTE EXONERADO DEL PAGO DE APORTES"} )
				oStructure:Add("34",	{  7,	555,	556,	"A",	"APORTANTE QUE SE ACOGE A LOS BENEFICIOS DE LA LEY 1429"} )
					
			Case (nRecord == 1)
				oStructure:Add(  "1",	{  2,	  1,	  2,	"N",	STR0061} )
				oStructure:Add( "2A",	{  1,	  3,	  3,	"N",	STR0062} )
				oStructure:Add( "2B",	{  4,	  4,	  7,	"N",	STR0063} )
				oStructure:Add(  "3",	{200,	  8,	207,	"A",	STR0064} )
				oStructure:Add(  "4",	{  2,	208,	209,	"A",	STR0065} )
				oStructure:Add(  "5",	{ 16,	210,	225,	"A",	STR0066} )
				oStructure:Add(  "6",	{  1,	226,	226,	"N",	STR0067} )
				oStructure:Add(  "7",	{  1,	227,	227,	"A",	STR0068} )
				oStructure:Add(  "8",	{ 10,	228,	237,	"N",	STR0069} )
				oStructure:Add(  "9",	{ 10,	238,	247,	"A",	STR0070} )
				oStructure:Add( "10",	{  1,	248,	248,	"A",	STR0071} )
				oStructure:Add( "11",	{ 10,	249,	258,	"A",	STR0072} )
				oStructure:Add( "12",	{ 40,	259,	298,	"A",	STR0073} )
				oStructure:Add( "13",	{  6,	299,	304,	"A",	STR0074} )
				oStructure:Add( "14",	{  7,	305,	311,	"A",	STR0075} )
				oStructure:Add( "15",	{  7,	312,	318,	"A",	STR0076} )
				oStructure:Add( "16",	{ 10,	319,	328,	"N",	STR0077} )
				oStructure:Add( "17",	{ 10,	329,	338,	"A",	STR0078} )
				oStructure:Add( "18",	{  5,	339,	343,	"N",	STR0079} )
				oStructure:Add( "19",	{ 12,	344,	355,	"N",	STR0080} )
				oStructure:Add( "20",	{  1,	356,	356,	"N",	STR0081} )
				oStructure:Add( "21",	{  2,	357,	358,	"N",	STR0082} )
			Case (nRecord == 2)
				oStructure:Add(  "1",	{  2,	  1,	  2,	"N",	STR0083} )
				oStructure:Add(  "2",	{  5,	  3,	  7,	"N",	STR0084} )
				oStructure:Add(  "3",	{  2,	  8,	  9,	"A",	STR0085} )
				oStructure:Add(  "4",	{ 16,	 10,	 25,	"A",	STR0086} )
				oStructure:Add(  "5",	{  2,	 26,	 27,	"N",	STR0087} )
				oStructure:Add(  "6",	{  2,	 28,	 29,	"N",	STR0088} )
				oStructure:Add(  "7",	{  1,	 30,	 30,	"A",	STR0089} )
				oStructure:Add(  "8",	{  1,	 31,	 31,	"A",	STR0090} )
				oStructure:Add(  "9",	{  2,	 32,	 33,	"N",	STR0091} )
				oStructure:Add( "10",	{  3,	 34,	 36,	"N",	STR0092} )
				oStructure:Add( "11",	{ 20,	 37,	 56,	"A",	STR0093} )
				oStructure:Add( "12",	{ 30,	 57,	 86,	"A",	STR0094} )
				oStructure:Add( "13",	{ 20,	 87,	106,	"A",	STR0095} )
				oStructure:Add( "14",	{ 30,	107,	136,	"A",	STR0096} )
				oStructure:Add( "15",	{  1,	137,	137,	"A",	STR0097} )
				oStructure:Add( "16",	{  1,	138,	138,	"A",	STR0098} )
				oStructure:Add( "17",	{  1,	139,	139,	"A",	STR0099} )
				oStructure:Add( "18",	{  1,	140,	140,	"A",	STR0100} )
				oStructure:Add( "19",	{  1,	141,	141,	"A",	STR0101} )
				oStructure:Add( "20",	{  1,	142,	142,	"A",	STR0102} )
				oStructure:Add( "21",	{  1,	143,	143,	"A",	STR0103} )
				oStructure:Add( "22",	{  1,	144,	144,	"A",	STR0104} )
				oStructure:Add( "23",	{  1,	145,	145,	"A",	STR0105} )
				oStructure:Add( "24",	{  1,	146,	146,	"A",	STR0106} )
				oStructure:Add( "25",	{  1,	147,	147,	"A",	STR0107} )
				oStructure:Add( "26",	{  1,	148,	148,	"A",	STR0108} )
				oStructure:Add( "27",	{  1,	149,	149,	"A",	STR0109} )
				oStructure:Add( "28",	{  1,	150,	150,	"A",	STR0110} )
				oStructure:Add( "29",	{  1,	151,	151,	"A",	STR0111} )
				oStructure:Add( "30",	{  2,	152,	153,	"N",	STR0112} )
				oStructure:Add( "31",	{  6,	154,	159,	"A",	STR0113} )
				oStructure:Add( "32",	{  6,	160,	165,	"A",	STR0114} )
				oStructure:Add( "33",	{  6,	166,	171,	"A",	STR0115} )
				oStructure:Add( "34",	{  6,	172,	177,	"A",	STR0116} )
				oStructure:Add( "35",	{  6,	178,	183,	"A",	STR0117} )
				oStructure:Add( "36",	{  2,	184,	185,	"N",	STR0118} )
				oStructure:Add( "37",	{  2,	186,	187,	"N",	STR0119} )
				oStructure:Add( "38",	{  2,	188,	189,	"N",	STR0120} )
				oStructure:Add( "39",	{  2,	190,	191,	"N",	STR0121} )
				oStructure:Add( "40",	{  9,	192,	200,	"N",	STR0122} )
				oStructure:Add( "41",	{  1,	201,	201,	"A",	STR0123} )
				oStructure:Add( "42",	{  9,	202,	210,	"N",	STR0124} )
				oStructure:Add( "43",	{  9,	211,	219,	"N",	STR0125} )
				oStructure:Add( "44",	{  9,	220,	228,	"N",	STR0126} )
				oStructure:Add( "45",	{  9,	229,	237,	"N",	STR0127} )
				oStructure:Add( "46",	{  7,	238,	244,	"N",	STR0128, {|nVal, nSize| StrZero(nVal, nSize, nSize-2) }} )
				oStructure:Add( "47",	{  9,	245,	253,	"N",	STR0129} )
				oStructure:Add( "48",	{  9,	254,	262,	"N",	STR0130} )
				oStructure:Add( "49",	{  9,	263,	271,	"N",	STR0131} )
				oStructure:Add( "50",	{  9,	272,	280,	"N",	STR0132} )
				oStructure:Add( "51",	{  9,	281,	289,	"N",	STR0133} )
				oStructure:Add( "52",	{  9,	290,	298,	"N",	STR0134} )
				oStructure:Add( "53",	{  9,	299,	307,	"N",	STR0135} )
				oStructure:Add( "54",	{  7,	308,	314,	"N",	STR0136, {|nVal, nSize| StrZero(nVal, nSize, nSize-2) }} )
				oStructure:Add( "55",	{  9,	315,	323,	"N",	STR0137} )
				oStructure:Add( "56",	{  9,	324,	332,	"N",	STR0138} )
				oStructure:Add( "57",	{ 15,	333,	347,	"A",	STR0139} )
				oStructure:Add( "58",   {  9,	348,	356,	"N",	STR0140} )
				oStructure:Add( "59",	{ 15,	357,	371,	"A",	STR0141} )
				oStructure:Add( "60",	{  9,	372,	380,	"N",	STR0142} )
				oStructure:Add( "61",	{  9,	381,	389,	"N",	STR0143, {|nVal, nSize| StrZero(nVal, nSize, nSize-2) } } )
				oStructure:Add( "62",	{  9,	390,	398,	"N",	STR0144} )
				oStructure:Add( "63",	{  9,	399,	407,	"N",	STR0145} )
				oStructure:Add( "64",	{  7,	408,	414,	"N",	STR0146, {|nVal, nSize| StrZero(nVal, nSize, nSize-2) }} )
				oStructure:Add( "65",	{  9,	415,	423,	"N",	STR0147} )
				oStructure:Add( "66",	{  7,	424,	430,	"N",	STR0148, {|nVal, nSize| StrZero(nVal, nSize, nSize-2) }} )
				oStructure:Add( "67",	{  9,	431,	439,	"N",	STR0149} )
				oStructure:Add( "68",	{  7,	440,	446,	"N",	STR0150, {|nVal, nSize| StrZero(nVal, nSize, nSize-2) }} )
				oStructure:Add( "69",	{  9,	447,	455,	"N",	STR0151} )
				oStructure:Add( "70",	{  7,	456,	462,	"N",	STR0152, {|nVal, nSize| StrZero(nVal, nSize, nSize-2) }} )
				oStructure:Add( "71",	{  9,	463,	471,	"N",	STR0153} )
				oStructure:Add( "72",	{  7,	472,	478,	"N",	STR0154, {|nVal, nSize| StrZero(nVal, nSize, nSize-2) }} )
				oStructure:Add( "73",{  9,	479,	487,	"N",	STR0155} )
				oStructure:Add( "3A",	{  2,	488,	489,	"A",	STR0156} )
				oStructure:Add( "4A",	{ 16,	490,	505,	"A",	STR0157} )
				oStructure:Add( "74",	{  1,	506,	506,	"A",	STR0158} )
				oStructure:Add( "75",	{  6,	507,	512,	"A",	STR0159} )
				oStructure:Add( "76",	{  1,	513,	513,	"A",	STR0160} )
				
			Case (nRecord == 3)
				oStructure:Add( "1",	{  2,	  1,	  2,	"N",	"Tipo de Registro"} )
				oStructure:Add( "2",	{  5,	  3,	  7,	"N",	"Sequencia"} )
				oStructure:Add( "3",	{  6,	  8,	 13,	"A",	"C๒digo da Administradora de Pens๕es"} )
				oStructure:Add( "4",	{ 16,	 14,	 29,	"A",	"N๚mero de Identifica็ใo da Administradora de Pensใo"} )
				oStructure:Add( "5",	{  1,	 30,	 30,	"N",	"Dํgito de verifica็ใo da Administradora de Pensใo"} )
				oStructure:Add( "6",	{ 10,	 31,	 40,	"N",	"Valor Total contribui็๕es obrigat๓rias reportadas"} )
				oStructure:Add( "7",	{ 10,	 41,	 50,	"N",	"Valor Total contribui็๕es voluntแrias realizadas pelos afiliados"} )
				oStructure:Add( "8",	{ 10,	 51,	 60,	"N",	"Valor Total contribui็๕es voluntแrias realizadas pelo aportante"} )
				oStructure:Add( "9",	{ 10,	 61,	 70,	"N",	"Valor Total Aportes a Fundo de Solidariedade Pensional Subconta de Solidariedade"} )
				oStructure:Add("10",	{ 10,	 71,	 80,	"N",	"Valor Total Aportes a Fundo de Solidariedade Pensional Subconta de Subsistencia"} )
				oStructure:Add("11",	{  4,	 81,	 84,	"N",	"N๚mero de dias de mora liquidados"} )
				oStructure:Add("12",	{ 10,	 85,	 94,	"N",	"Valor juros de mora sobre o valor total das contribui็๕es do perํodo liquidado"} )
				oStructure:Add("13",	{ 10,	 95,	104,	"N",	"Valor juros de mora sobre o valor total aporte Fundo de Solidariedade Pensional Subconta de Solidariedade"} )
				oStructure:Add("14",	{ 10,	105,	114,	"N",	"Valor juros de mora sobre o valor total aporte Fundo de Solidariedade Pensional Subconta de Subsistencia"} )
				oStructure:Add("15",	{ 10,	115,	124,	"N",	"TOTAL A PAGAR A ADMINISTRADORA"} )
				oStructure:Add("16",	{  6,	125,	130,	"N",	"Total de afiliados por Administradora"} )
			Case (nRecord == 4)
				oStructure:Add( "1",	{  2,	  1,	  2,	"N",	"Tipo de Registro"} )
				oStructure:Add( "2",	{  5,	  3,	  7,	"N",	"Sequencia"} )
				oStructure:Add( "3",	{  6,	  8,	 13,	"A",	"C๓digo da Administradora de Sa๚de"} )
				oStructure:Add( "4",	{ 16,	 14,	 29,	"A",	"Numero de Identifica็ใo (NIT) da EPS ou EOC"} )
				oStructure:Add( "5",	{  1,	 30,	 30,	"N",	"Dํgito de Verifica็ใo da EPS ou EOC"} )
				oStructure:Add( "6",	{ 10,	 31,	 40,	"N",	"Valor total contribui็ใo obrigat๓ria recolhidas para essa entidade"} )
				oStructure:Add( "7",	{ 10,	 41,	 50,	"N",	"Valor total UPC adicionais aportadas a essa administradora"} )
				oStructure:Add( "8",	{ 15,	 51,	 65,	"A",	"N๚mero da autoriza็ใo do pagamento das incapacidades"} )
				oStructure:Add( "9",	{ 10,	 66,	 75,	"N",	"Valor total das incapacidades pagas"} )
				oStructure:Add("10",	{ 15,	 76,	 90,	"A",	"N๚mero da autoriza็ใo de desconto das licen็as maternidade"} )
				oStructure:Add("11",	{ 10,	 91,	100,	"N",	"Valor total das licen็as maternidade ou paternidade"} )
				oStructure:Add("12",	{ 10,	101,	110,	"N",	"Valor lํquido aportes contribuidos"} )
				oStructure:Add("13",	{  4,	111,	114,	"N",	"N๚mero de dias de mora liquidados"} )
				oStructure:Add("14",	{ 10,	115,	124,	"N",	"Valor juros de mora, contribui็๕es obrigat๓rias"} )
				oStructure:Add("15",	{ 10,	125,	134,	"N",	"Valor juros de mora, UPC adicionais"} )
				oStructure:Add("16",	{ 10,	135,	144,	"N",	"Subtotal aportes contribuidos"} )
				oStructure:Add("17",	{ 10,	145,	154,	"N",	"Subtotal aportes UPC adicionais"} )
				oStructure:Add("18",	{ 10,	155,	164,	"N",	"N๚mero do formulแrio ๚nico ou planilha integrada inicial objeto de saldo a favor do empregador"} )
				oStructure:Add("19",	{ 10,	165,	174,	"N",	"Valor do saldo a favor do perํodo anterior correspondente a contribui็ใo obrigat๓ria"} )
				oStructure:Add("20",	{ 10,	175,	184,	"N",	"Valor do saldo a favor do perํodo anterior da UPC adicional"} )
				oStructure:Add("21",	{ 10,	185,	194,	"N",	"Total a pagar por contribui็ใo obrigat๓ria"} )
				oStructure:Add("22",	{ 10,	195,	204,	"N",	"Total a pagar por UPC adicional"} )
				oStructure:Add("23",	{ 10,	205,	214,	"N",	"TOTAL A PAGAR ภ ADMINISTRADORA"} )
				oStructure:Add("24",	{ 10,	215,	224,	"N",	"Valor fundo de solidariedade e garantia FOSYGA"} )
				oStructure:Add("25",	{  6,	225,	230,	"N",	"Total de afiliados por Administradora"} )
			Case (nRecord == 5)
				oStructure:Add( "1",	{  2,	  1,	  2,	"N",	"Tipo de Registro"} )
				oStructure:Add( "2",	{  5,	  3,	  7,	"N",	"Sequencia"} )
				oStructure:Add( "3",	{  6,	  8,	 13,	"A",	"C๒digo ARP"} )
				oStructure:Add( "4",	{ 16,	 14,	 29,	"A",	"N๚mero de Identifica็ใo da ARP"} )
				oStructure:Add( "5",	{  1,	 30,	 30,	"N",	"Dํgito de verifica็ใo da Administradora de Pensใo"} )
				oStructure:Add( "6",	{ 10,	 31,	 40,	"N",	"Valor Total contribui็๕es reportadas a essa administradora"} )
				oStructure:Add( "7",	{ 15,	 41,	 55,	"A",	"N๚mero de autoriza็ใo do pagamento das incapacidades"} )
				oStructure:Add( "8",	{ 10,	 56,	 65,	"N",	"Valor total das incapacidades pagas"} )
				oStructure:Add( "9",	{ 10,	 66,	 75,	"N",	"Valor dos aportes pagos a outros sistemas"} )
				oStructure:Add("10",	{ 10,	 76,	 85,	"N",	"Valor lํquido aportes contribuidos"} )
				oStructure:Add("11",	{  4,	 86,	 89,	"N",	"N๚mero de dias de mora liquidados"} )
				oStructure:Add("12",	{ 10,	 90,	 99,	"N",	"Valor juros de mora sobre as contribui็๕es obrigat๓rias"} )
				oStructure:Add("13",	{ 10,	100,	109,	"N",	"Subtotal aportes contribuidos"} )
				oStructure:Add("14",	{ 10,	110,	119,	"N",	"N๚mero do formulแrio ๚nico ou planilha integrada inicial objeto de saldo a favor do empregador"} )
				oStructure:Add("15",	{ 10,	120,	129,	"N",	"Valor do saldo a favor do perํodo anterior"} )
				oStructure:Add("16",	{ 10,	130,	139,	"N",	"TOTAL A PAGAR A ADMINISTRADORA"} )
				oStructure:Add("17",	{ 10,	140,	149,	"N",	"Fundo de Riscos Profissionais"} )
				oStructure:Add("18",	{  6,	150,	155,	"N",	"Total de afiliados por Administradora"} )
			Case (nRecord == 6)
				oStructure:Add( "1",	{  2,	  1,	  2,	"N",	"Tipo de Registro"} )
				oStructure:Add( "2",	{  5,	  3,	  7,	"N",	"Sequencia"} )
				oStructure:Add( "3",	{  6,	  8,	 13,	"A",	"C๒digo CCF"} )
				oStructure:Add( "4",	{ 16,	 14,	 29,	"A",	"N๚mero de Identifica็ใo CCF"} )
				oStructure:Add( "5",	{  1,	 30,	 30,	"N",	"Dํgito de verifica็ใo da CCF"} )
				oStructure:Add( "6",	{ 10,	 31,	 40,	"N",	"Valor aporte a essa Caixa de Compensa็ใo"} )
				oStructure:Add( "7",	{  4,	 41,	 44,	"N",	"N๚mero de dias de mora liquidados"} )
				oStructure:Add( "8",	{ 10,	 45,	 54,	"N",	"Valor juros de mora sobre o aporte"} )
				oStructure:Add( "9",	{ 10,	 55,	 64,	"N",	"Total a pagar a Caixa"} )
				oStructure:Add("10",	{  6,	 65,	 70,	"N",	"Total de afiliados por CCF"} )
			Case (nRecord == 7)				
				oStructure:Add( "1",	{  2,	  1,	  2,	"N",	"Tipo de Registro"} )
				oStructure:Add( "2",	{  5,	  3,	  7,	"N",	"Sequencia"} )
				oStructure:Add( "3",	{ 16,	  8,	 23,	"A",	"N๚mero de Identifica็ใo SENA"} )
				oStructure:Add( "4",	{  1,	 24,	 24,	"N",	"Dํgito de verifica็ใo SENA"} )
				oStructure:Add( "5",	{ 10,	 25,	 34,	"N",	"Valor aporte parafiscal"} )
				oStructure:Add( "6",	{  4,	 35,	 38,	"N",	"N๚mero de dias de mora liquidados"} )
				oStructure:Add( "7",	{ 10,	 39,	 48,	"N",	"Valor juros de mora sobre o aporte"} )
				oStructure:Add( "8",	{ 10,	 49,	 58,	"N",	"Total a pagar SENA"} )
				oStructure:Add( "9",	{  6,	 59,	 64,	"N",	"N๚mero de Pessoas"} )
			Case (nRecord == 8)
				oStructure:Add( "1",	{  2,	  1,	  2,	"N",	"Tipo de Registro"} )
				oStructure:Add( "2",	{  5,	  3,	  7,	"N",	"Sequencia"} )
				oStructure:Add( "3",	{ 16,	  8,	 23,	"A",	"N๚mero de Identifica็ใo ICBF"} )
				oStructure:Add( "4",	{  1,	 24,	 24,	"N",	"Dํgito de verifica็ใo da ICBF"} )
				oStructure:Add( "5",	{ 10,	 25,	 34,	"N",	"Valor contribui็๕es"} )
				oStructure:Add( "6",	{  4,	 35,	 38,	"N",	"N๚mero de dias de mora liquidados"} )
				oStructure:Add( "7",	{ 10,	 39,	 48,	"N",	"Valor juros de mora"} )
				oStructure:Add( "8",	{ 10,	 49,	 58,	"N",	"Total a pagar"} )
				oStructure:Add( "9",	{  6,	 59,	 64,	"N",	"N๚mero de Pessoas"} )
			Case (nRecord == 9)
				oStructure:Add( "1",	{  2,	  1,	  2,	"N",	"Tipo de Registro"} )
				oStructure:Add( "2",	{  5,	  3,	  7,	"N",	"Sequencia"} )
				oStructure:Add( "3",	{ 16,	  8,	 23,	"A",	"N๚mero de Identifica็ใo ESAP"} )
				oStructure:Add( "4",	{  1,	 24,	 24,	"N",	"Dํgito de verifica็ใo da ESAP"} )
				oStructure:Add( "5",	{ 10,	 25,	 34,	"N",	"Valor a pagar"} )
				oStructure:Add( "6",	{  4,	 35,	 38,	"N",	"N๚mero de dias de mora liquidados"} )
				oStructure:Add( "7",	{ 10,	 39,	 48,	"N",	"Valor juros de mora"} )
				oStructure:Add( "8",	{ 10,	 49,	 58,	"N",	"Total a pagar"} )
			Case (nRecord == 10)
				oStructure:Add( "1",	{  2,	  1,	  2,	"N",	"Tipo de Registro"} )
				oStructure:Add( "2",	{  5,	  3,	  7,	"N",	"Sequencia"} )
				oStructure:Add( "3",	{ 16,	  8,	 23,	"A",	"N๚mero de Identifica็ใo MEN"} )
				oStructure:Add( "4",	{  1,	 24,	 24,	"N",	"Dํgito de verifica็ใo da MEN"} )
				oStructure:Add( "5",	{ 10,	 25,	 34,	"N",	"Valor a pagar"} )
				oStructure:Add( "6",	{  4,	 35,	 38,	"N",	"N๚mero de dias de mora liquidados"} )
				oStructure:Add( "7",	{ 10,	 39,	 48,	"N",	"Valor juros de mora"} )
				oStructure:Add( "8",	{ 10,	 49,	 58,	"N",	"Total a pagar"} )
			Case (nRecord == 11)
				oStructure:Add( "1",	{  2,	  1,	  2,	"N",	"Tipo de Registro"} )
				oStructure:Add( "2",	{ 10,	  3,	 12,	"N",	"Total a pagar a Pens๕es"} )
				oStructure:Add( "3",	{ 10,	 13,	 22,	"N",	"Total a pagar a Sa๚de"} )
				oStructure:Add( "4",	{ 10,	 23,	 32,	"N",	"Total a pagar a Riscos Profissionais"} )
				oStructure:Add( "5",	{ 10,	 33,	 42,	"N",	"Total a pagar a Caixas de Compensa็ใo"} )
				oStructure:Add( "6",	{ 10,	 43,	 52,	"N",	"Total a pagar a SENA"} )
				oStructure:Add( "7",	{ 10,	 53,	 62,	"N",	"Total a pagar a ICBF"} )
				oStructure:Add( "8",	{ 10,	 63,	 72,	"N",	"Total a pagar a ESAP"} )
				oStructure:Add( "9",	{ 10,	 73,	 82,	"N",	"Total a pagar a Minist้rio da Educa็ใo"} )
				oStructure:Add("10",	{ 10,	 83,	 92,	"N",	"Total a pagar"} )
				oStructure:Add("11",	{ 10,	 93,	102,	"N",	"N๚mero de Administradoras de Pens๕es reportadas"} )
				oStructure:Add("12",	{ 10,	103,	112,	"N",	"N๚mero de EPS reportadas"} )
				oStructure:Add("13",	{ 10,	113,	122,	"N",	"N๚mero de ARP reportadas"} )
				oStructure:Add("14",	{ 10,	123,	132,	"N",	"N๚mero de CCF reportadas"} )		
		EndCase
	EndIf
Return oStructure

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPER880   บAutor  ณ Equipe RH Inovacao บ Data ณ  07/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de arquivo magnetico - PILA                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Microsiga Protheus 11                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/*
12=Cartao de Identidade; 13=C้dula Cidadania; 21=Cartใo Estrangeiro; 22=C้dula Estrangeiro; 31=NIT; 41=Passaporte

12-TI	Tarrjjetta de iidenttiidad
13-CC	C้dulla de ciiudadanํํa
22-CE	C้dulla de exttrranjjerrํํa
31-NI	N๚merro de iidenttiiffiicacii๓n ttrriibuttarriia
41-PA	Pasaporrtte
??-RC	Regiisttrro ciiviill
*/
Static Function fTpCic(nOpc)
Local cRet := Space(02)
Default nOpc := 1

If nOpc = 1

	If SRA->RA_TPCIC == "12"
		cRet := "TI"
	ElseIf SRA->RA_TPCIC == "13"
		cRet := "CC"
	ElseIf SRA->RA_TPCIC == "21"
		cRet := "  "
	ElseIf SRA->RA_TPCIC == "22"
		cRet := "CE"
	ElseIf SRA->RA_TPCIC == "31"
		cRet := "NI"
	ElseIf SRA->RA_TPCIC == "41"
		cRet := "PA"
	EndIf

ElseIf nOpc = 2

	If SRQ->RQ_TPCIC == "12"
		cRet := "TI"
	ElseIf SRQ->RQ_TPCIC == "13"
		cRet := "CC"
	ElseIf SRQ->RQ_TPCIC == "21"
		cRet := "  "
	ElseIf SRQ->RQ_TPCIC == "22"
		cRet := "CE"
	ElseIf SRQ->RQ_TPCIC == "31"
		cRet := "NI"
	ElseIf SRQ->RQ_TPCIC == "41"
		cRet := "PA"
	EndIf

EndIf
Return(cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfGetEmpl()บAutor  ณ mayra.camargo      บ Data ณ  17/01/2014 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene los empleados que tienes registros en SRC y SRD    บฑฑ
ฑฑบ          ณ para el periodo, roteir y proceso seleccionado en params.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณFgetEmpl(aPer)                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaPer := Array con los c๓digos de los periodos comprendidos  บฑฑ
ฑฑบ          ณ		en el mes y a๑o dado en parแmetro MV_PAR04 del grupo บฑฑ
ฑฑบ          ณ       de preguntas gp880f4                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGPER880 COLOMBIA                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FgetEmpl(aPer)
	Local aArea		:= GetArea()
	Local cFields		:= ""
	Local cAliasMov	:= GetNextAlias()
	Local nFields		:= 0
	Local aTray		:= {}
	Local nI 			:= 0
	Local cRotSRD		:= "%SRD." + rangeSX1("RD_ROTEIR",cProcedim) + "%"
	Local cRotSRC		:= "% SRC." + rangeSX1("RC_ROTEIR",cProcedim) + "%"
	
	Local cExpFils	:= "%SRA." + rangeSX1("RA_FILIAL",cFilSuc) + "%" 
	Local cExpPer		:= ""//"%"
	Local cExpProc 	:= "%SRA." + rangeSX1("RA_PROCES",cProcesso) + "%"
	Local nTam		:= TamSX3("RV_CODFOL")[1]
	
	DEFAULT aPer 		:= {}
	//- Carregar somente os itens gerados pelo select
	
	
	cExpPer :="% IN ("
	For nI := 1 to len(aPer)
		cExpPer += "'" + aPer[nI,1] + "'"
		
		If nI < len(aPer)
			cExpPer += ","
		End If
	Next nI	
	cExpPer+= ")%"
	
	If !(len(aPer) <> 0)
		cExpPer:= "% IN (' ') %"
	EndIF 
	
	BeginSql alias cAliasMov
		SELECT SRA.*
		FROM %Table:SRA% SRA
		WHERE %exp:cExpFils%
			AND (SRA.RA_MAT IN (
			SELECT DISTINCT SRC.RC_MAT
			FROM %table:SRC% SRC
			WHERE   %exp:cRotSRC% AND SRC.RC_PERIODO %exp:cExpPer% AND SRC.%notDel%) OR 
			SRA.RA_MAT IN (
			SELECT DISTINCT SRD.RD_MAT
			FROM %table:SRD% SRD
			WHERE %exp:cRotSRD% AND SRD.RD_PERIODO %exp:cExpPer% AND SRD.%notDel%))
			AND %exp:cExpProc%
			AND SRA.%notDel%	  
	EndSql

	RestArea(aArea)
Return cAliasMov

