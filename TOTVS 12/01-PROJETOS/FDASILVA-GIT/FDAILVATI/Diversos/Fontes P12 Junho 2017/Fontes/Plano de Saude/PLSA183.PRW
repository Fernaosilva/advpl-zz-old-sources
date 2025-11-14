
#include "protheus.ch"
#include "plsmger.ch"

#define nLinMax	    1430								//-- Numero maximo de Linhas
#define nColMax		2350								//-- Numero maximo de Colunas
#define nColIni		50                                  //-- Coluna Lateral (inicial) Esquerda

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA813   ºAutor  ³Tulio/Geraldo       º Data ³  08-10-03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Emissao / exportacao  de identificacao do usuario.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Este programa e um modelo para qualquer exportacao de dados para    ³
//³ confeccao de cartao magnetico ou impressao de carteirinha.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function PLSA183(cCodInt,cCodigo,oDlg, cExpRdm, lPrint)
Local nCols
LOCAL cSQL
LOCAL cPerg   := "PLSEXP"
LOCAL cTipo
LOCAL cOpePar
LOCAL cEmpDe
LOCAL cEmpAte 
LOCAL cConDe
LOCAL cConAte
LOCAL cSubDe
LOCAL cSubAte
LOCAL cMatrDe
LOCAL cMatrAte
LOCAL cCartZero     
LOCAL nQtd    := 0
LOCAL Titulo		:= cCadastro

LOCAL li 			:= 30 									//-- Contador de Linhas
LOCAL nCount		:= 0 
LOCAL nLinDetMax	:= 10 									//-- Numero maximo de linhas detalhe

LOCAL cDesc1 := ""
LOCAL cDesc2 := ""
LOCAL cDesc3 := ""
LOCAL aOrd
LOCAL CbCont
LOCAL cabec1
LOCAL cabec2
LOCAL cabec3
LOCAL nPos
LOCAL wnrel
LOCAL tamanho		:= "M"
LOCAL aArea			:= GetArea()
LOCAL lPrinter		:= .T.
LOCAL aGrpCar		:= {}
LOCAL cString		:= ""
Local aValor		:= 0
Local nOpcA			:= 0
Local oUsr
Local lExpRdm		:= .F.

PRIVATE aReturn 	:= { "Zebrado", 1,"Administracao", 2, 2, 1, "", 1 }
PRIVATE aLinha		:= { }
PRIVATE nomeprog	:= "PLSEXPIDE"
PRIVATE nLastKey 	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Objetos utilizados na impressao grafica                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oFont01,oFont02
Private oPrint

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca seus parametros...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPrint
	cPerg := "PLSREM"
	If ! Pergunte(cPerg,.T.)
	   Return({.F.,{}})
	Endif   
	
	lPrint := mv_par10 = 1

	cSQL := "SELECT BA1.R_E_C_N_O_ AS BA1REG FROM "+;
			BED->(RetSQLName("BED"))+" BED, " + BA1->(RetSQLName("BA1"))+" BA1 WHERE "
	cSQL += "BED_CDIDEN = '" + cCodigo + "' AND "
	cSQL += "BED_CODINT = '" + cCodInt + "' AND "

	cSQL += "BED_CODEMP >= '"+mv_par01+"' AND BED_CODEMP <= '"+mv_par02+"' AND "
	cSQL += "BED_CONEMP >= '"+mv_par03+"' AND BED_CONEMP <= '"+mv_par04+"' AND "
	cSQL += "BED_SUBCON >= '"+mv_par05+"' AND BED_SUBCON <= '"+mv_par06+"' AND "	
	cSQL += "BED_MATRIC >= '"+Subs(mv_par07,1,6)+"' AND BED_MATRIC <= '"+Subs(mv_par08,1,6)+"' AND "
	cSQL += "BED_TIPREG >= '"+Subs(mv_par07,7,2)+"' AND BED_TIPREG <= '"+Subs(mv_par08,7,2)+"' AND "
	cSQL += "BED_DTSOLI >= '"+Dtos(mv_par12)+"' AND BED_DTSOLI <= '"+Dtos(mv_par12)+"' AND "	
		
	cSQL += "BA1_CODINT = '" + cCodInt + "' AND "
	cSQL += "BED_CODEMP = BA1_CODEMP AND "
	cSQL += "BED_MATRIC = BA1_MATRIC AND "
	cSQL += "BED_TIPREG = BA1_TIPREG AND "
	If mv_par09 = 1
		cSQL += "BED_DIGITO = BA1.BA1_DIGITO AND BED_STATUS = '0' AND "
	Else
		cSQL += "BED_DIGITO = BA1.BA1_DIGITO AND "
	Endif
	cSQL += "BED_MOTIVO = '" + BDE->BDE_MOTIVO + "' AND "
	cSQL += "BA1.BA1_MOTBLO = ' ' AND "
 	cSQL += "BED.D_E_L_E_T_ = ' ' AND BA1.D_E_L_E_T_ = ' '"
	cOpePar := cCodInt
	
	PLSQuery(cSQL,"PLSEXPIDE")
	cTipo := 1
Else
	If ! Pergunte(cPerg,.T.)
	   Return({.F.,{}})
	Endif   
	
	cTipo    := mv_par01
	cOpePar  := mv_par03
	cEmpDe   := mv_par04
	cEmpAte  := mv_par05
	cConDe	 := mv_par06
	cConAte	 := mv_par07
	cSubDe	 := mv_par08
	cSubAte	 := mv_par09
	cMatrDe  := mv_par10
	cMatrAte := mv_par11
	cCartZero:= mv_par12
	
	If mv_par02 = 1	// Seleciona Usuarios
		aDadBED := {}
		aCabBED := {}

		Store Header "BED" TO aCabBED For X3_CAMPO $ "BED_USUARI,BED_NOMUSR"
		Store COLS Blank "BED" TO aDadBED FROM aCabBED

		DEFINE MSDIALOG oUsr TITLE "Selecao de Usuarios" FROM 000,000 TO 320,395 OF oMainWnd PIXEL

		oGetBED := TPLSBrw():New(005,007,190,140,nil  ,oUsr,nil    , nil      ,nil    ,nil  , nil, .T.  ,nil   ,.T.   ,nil   ,aCabBED  ,aDadBED,.F.      ,"BED" ,K_Alterar,"Usuarios Selecionados",nil,nil,nil,nil)

		oSBtn2 := SBUTTON():Create(oUsr)
		oSBtn2:cName := "oSBtn2"
		oSBtn2:cCaption := "oSBtn2"
		oSBtn2:nLeft := 8
		oSBtn2:nTop := 290
		oSBtn2:nWidth := 52
		oSBtn2:nHeight := 22
		oSBtn2:lShowHint := .F.
		oSBtn2:lReadOnly := .F.
		oSBtn2:Align := 0
		oSBtn2:lVisibleControl := .T.
		
		oSBtn2:bAction := { || nOpcA := 1,oUsr:End() }
		oSBtn2:nType := 1		// Ok
		
		oSBtn3 := SBUTTON():Create(oUsr)
		oSBtn3:cName := "oSBtn3"
		oSBtn3:cCaption := "oSBtn3"
		oSBtn3:nLeft := 330
		oSBtn3:nTop := 295
		oSBtn3:nWidth := 52
		oSBtn3:nHeight := 22
		oSBtn3:lShowHint := .F.
		oSBtn3:lReadOnly := .F.
		oSBtn3:Align := 0
		oSBtn3:lVisibleControl := .T.
		oSBtn3:bAction := { || nOpcA := 0,oUsr:End() }
		oSBtn3:nType := 2
		
		ACTIVATE MSDIALOG oUsr CENTERED
		
		If nOpcA = 0
			Return
		Endif
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona os usuarios...                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSQL := "SELECT R_E_C_N_O_ AS BA1REG FROM "+BA1->(RetSQLName("BA1"))+" BA1 WHERE "
		cSQL += "BA1_FILIAL = '"+xFilial("BA1")+"' AND "
		cSQL += "BA1_CODINT = '"+cOpePar+"' AND "
		cSQL += "BA1_CODEMP >= '"+cEmpDe+"' AND BA1_CODEMP <= '"+cEmpAte+"' AND "
		If !Empty(cConDe) .or. !Empty(cConAte)
			cSQL += "BA1_NUMCON >= '"+cConDe+"' AND BA1_NUMCON <= '"+cConAte+"' AND "
			If !Empty(cSubDe) .or. !Empty(cSubAte)
				cSQL += "BA1_SUBCON >= '"+cSubDe+"' AND BA1_SUBCON <= '"+cSubAte+"' AND "	
			Endif
		Endif
		cSQL += "BA1_MATRIC >= '"+Subs(cMatrDe,1,6)+"' AND BA1_MATRIC <= '"+Subs(cMatrAte,1,6)+"' AND "
		cSQL += "BA1_TIPREG >= '"+Subs(cMatrDe,7,2)+"' AND BA1_TIPREG <= '"+Subs(cMatrAte,7,2)+"' AND "
		cSQL += "BA1.BA1_MOTBLO = ' ' AND "
		
		If cCartZero == 1
		   cSQL += " BA1_VIACAR = 0 AND "
		Endif   
		
		cSQL += "NOT EXISTS(SELECT * FROM " + BED->(RetSQLName("BED")) + " WHERE "
		cSQL += "BED_FILIAL = '"+xFilial("BED")+"' AND "
		cSQL += "BED_CODINT = BA1.BA1_CODINT AND "
		cSQL += "BED_CODEMP = BA1.BA1_CODEMP AND "
		cSQL += "BED_MATRIC = BA1.BA1_MATRIC AND "
		cSQL += "BED_DIGITO = BA1.BA1_DIGITO AND BED_TIPREG = BA1.BA1_TIPREG AND "
		cSQL += "BED_DTSOLI = '" + Dtos(dDataBase) + "' AND "
		cSQL += "BED_MOTIVO = '" + M->BDE_MOTIVO + "' AND "
		cSQL += "D_E_L_E_T_ = '') AND D_E_L_E_T_ = ''"
		
		PLSQuery(cSQL,"PLSEXPIDE")
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja selecionado emissao...						     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define as fontes utilizadas no relatorio...                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFont01		:= TFont():New("Tahoma",08,08,,.T.,,,,.T.,.F.)		//negrito 	- Operadora
	oFont02		:= TFont():New("Tahoma",07,07,,.T.,,,,.T.,.F.)		//normal	- outros textoss
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cbcont  := 0
	cabec1  := " "
	cabec2  := " "
	cabec3  := " "
	cString := "BA1"
	aOrd    := {}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Objeto para impressao grafica							     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint 	:= TMSPrinter():New(cCadastro)
	//oPrint  :SetPortrait()				//--Modo retrato
	oPrint	:StartPage() 					//--Inicia uma nova pagina
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe alguma impressora  configurada para Impres.Grafica ...	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lPrinter	:= oPrint:IsPrinterActive()
	If !lPrinter
		oPrint:Setup()
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nome Default do relatorio em Disco											³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel:="PLSEXPIDE"
	wnrel:=SetPrint(cString,wnrel,,@Titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.F.,tamanho)
	If nLastKey = 27
		Set Filter To
		If Select("PLSEXPIDE") > 0
			PLSEXPIDE->(DbCloseArea())
		Endif
		Return
	Endif		
Endif

lExpRdm := ExistBlock(cExpRdm)
If lExpRdm		// Chamada Inicial
	ExecBlock(cExpRdm, .F., .F., { 1, 1, lPrint, 0 })
Endif

If lPrint .Or. mv_par02 = 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciono a operadora..                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BA0->( dbSetorder(01) )  
	BA0->( MsSeek(xFilial("BA0")+cOpePar) )

	While ! PLSEXPIDE->(Eof())                                                  
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pocisiono o usuario...                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BA1->(DbGoTo(PLSEXPIDE->BA1Reg))
		
		PLSA183Bed(	lPrint, cTipo, cCodigo, @li, @nCount, @nLinDetMax, @nQtd,;
					cExpRdm, lExpRdm)
                                                       
		PLSEXPIDE->(DbSkip())
	Enddo
Else
	BA1->(DbSetOrder(2))
	For nCols := 1 To Len(oGetBED:aCols)
		If oGetBED:aCols[nCols, Len(oGetBED:aCols[nCols])]
			Loop
		Endif
	
		BA1->(MsSeek(xFilial("BA1") + oGetBED:aCols[nCols, 1]))
		PLSA183Bed(	lPrint, cTipo, cCodigo, @li, @nCount, @nLinDetMax, @nQtd,;
					cExpRdm, lExpRdm)
	Next	
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja selecionado impressao...                   						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Visualiza impressao grafica antes de imprimir								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Preview()
	
	RestArea( aArea)
Endif

If lExpRdm		// Chamada Apos a Finalizacao
	ExecBlock(cExpRdm, .F., .F., { 1, 3, lPrint, 0 })
Endif

If Select("PLSEXPIDE") > 0
	PLSEXPIDE->(DbCloseArea())
Endif

If oDlg <> Nil
	oDlg:End()
Endif

Return({.T.,{nQtd}})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA183Bed ³ Autor ³ Wagner Mobile Costa ³ Data ³ 16.09.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Grava os dados no BED e envia o conteudo para impressora   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA183Bed(lPrint, cTipo, cCodigo, li, nCount, nLinDetMax, nQtd,;
					cExpRdm, lExpRdm)
Local nCnt
Local dValida	:= dDataBase
Local nIdade 	:= Calc_Idade(dValida,BA1->BA1_DATNAS)
Local cSql		:= "", lOk := .T., lLido := .F.
Local dDatReno	:= Ctod("")
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pocisiono a familia...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA3->( dbSetorder(01) )
BA3->( MsSeek(xFilial("BA3")+BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC) )
                          
If BA3->BA3_TIPOUS = "2"	// Pessoa Juridica	
	cSQL := "SELECT * FROM "+BT0->(RetSQLName("BT0"))+" WHERE "
	cSQL += "BT0_FILIAL = '"+xFilial("BT0")+"' AND "
	cSQL += "BT0_CODIGO = '"+BA1->BA1_CODINT+BA1->BA1_CODEMP+"' AND "
	cSQL += "BT0_NUMCON = '"+BA1->BA1_CONEMP+"' AND "
	cSQL += "BT0_VERCON = '"+BA1->BA1_VERCON+"' AND "
	cSQL += "BT0_SUBCON = '"+BA1->BA1_SUBCON+"' AND "
	cSQL += "BT0_VERSUB = '"+BA1->BA1_VERSUB+"' AND "
	cSQL += "BT0_CODPRO = '"+BA3->BA3_CODPLA+"' AND "
	cSQL += "BT0_VERSAO = '"+BA3->BA3_VERSAO+"' AND "
	cSQL += "BT0_TIPUSR = '"+BA1->BA1_TIPUSU+"' AND "
	cSQL += "BT0_GRAUPA = '"+BA1->BA1_GRAUPA+"' AND "
	cSQL += "BT0_ESTCIV = '"+BA1->BA1_ESTCIV+"' AND "
	cSQL += "BT0_SEXO = '"+BA1->BA1_SEXO+"' AND "
	cSQL += "D_E_L_E_T_ = ' '"
	
	PLSQuery(cSQL,"PLSBT0")
	While ! Eof()
		If nIdade = BT0_IDAMAX
// Se mes da validade > Mes nascimento -> Validade do Usuario = Dia Nascimento/Mes Mascimento/Ano Validade;
			If Month(dValida) > Month(BA1->BA1_DATNAS)
				dValida := Ctod(Left(Dtoc(BA1->BA1_DATNAS), 6) + Str(Year(dValida), 4))
			Endif
		ElseIf nIdade > BT0_IDAMAX
			lOk := .F.
		Endif
		lLido := .T.
		DbSkip()
	EndDo
	DbCloseArea()
	
	If ! lLido
		cSQL := "SELECT * FROM "+BT0->(RetSQLName("BT0"))+" WHERE "
		cSQL += "BT0_FILIAL = '"+xFilial("BT0")+"' AND "
		cSQL += "BT0_CODIGO = '"+BA1->BA1_CODINT+BA1->BA1_CODEMP+"' AND "
		cSQL += "BT0_NUMCON = '"+BA1->BA1_CONEMP+"' AND "
		cSQL += "BT0_VERCON = '"+BA1->BA1_VERCON+"' AND "
		cSQL += "BT0_SUBCON = '"+BA1->BA1_SUBCON+"' AND "
		cSQL += "BT0_VERSUB = '"+BA1->BA1_VERSUB+"' AND "
		cSQL += "BT0_CODPRO = '"+BA3->BA3_CODPLA+"' AND "
		cSQL += "BT0_VERSAO = '"+BA3->BA3_VERSAO+"' AND "
		cSQL += "BT0_TIPUSR = '"+BA1->BA1_TIPUSU+"' AND "
		cSQL += "(BT0_GRAUPA = '"+BA1->BA1_GRAUPA+"' OR BT0_GRAUPA = ' ') AND "
		cSQL += "(BT0_ESTCIV = '"+BA1->BA1_ESTCIV+"' OR BT0_ESTCIV = ' ') AND "
		cSQL += "(BT0_SEXO = '"+BA1->BA1_SEXO+"' OR BT0_SEXO = '3') AND "
		cSQL += "D_E_L_E_T_ = ' '"
		
		PLSQuery(cSQL,"PLSBT0")
		While ! Eof()
			If nIdade = BT0_IDAMAX
	// Se mes da validade > Mes nascimento -> Validade do Usuario = Dia Nascimento/Mes Mascimento/Ano Validade;
				If Month(dValida) > Month(BA1->BA1_DATNAS)
					dValida := Ctod(Left(Dtoc(BA1->BA1_DATNAS), 6) + Str(Year(dValida), 4))
				Endif
			ElseIf nIdade > BT0_IDAMAX
				lOk := .F.
			Endif
			lLido := .T.
			DbSkip()
		EndDo
		DbCloseArea()
	Endif
Else
	cSQL := "SELECT * FROM "+BT1->(RetSQLName("BT1"))+" WHERE "
	cSQL += "BT1_FILIAL = '"+xFilial("BT1")+"' AND "
	cSQL += "BT1_CODIGO = '"+BA3->BA3_CODPLA+"' AND "
	cSQL += "BT1_VERSAO = '"+BA3->BA3_VERSAO+"' AND "
	cSQL += "BT1_TIPUSR = '"+BA1->BA1_TIPUSU+"' AND "
	cSQL += "BT1_GRAUPA = '"+BA1->BA1_GRAUPA+"' AND "
	cSQL += "BT1_ESTCIV = '"+BA1->BA1_ESTCIV+"' AND "
	cSQL += "BT1_SEXO = '"+BA1->BA1_SEXO+"' AND "
	cSQL += "D_E_L_E_T_ = ' '"
	
	PLSQuery(cSQL,"PLSBT1")
	While ! Eof()
		If nIdade = BT1_IDAMAX
// Se mes da validade > Mes nascimento -> Validade do Usuario = Dia Nascimento/Mes Mascimento/Ano Validade;
			If Month(dValida) > Month(BA1->BA1_DATNAS)
				dValida := Ctod(Left(Dtoc(BA1->BA1_DATNAS), 6) + Str(Year(dValida), 4))
			Endif
		ElseIf nIdade > BT1_IDAMAX
			lOk := .F.
		Endif
		lLido := .T.
		DbSkip()
	EndDo
	DbCloseArea()
	
	If ! lLido
		cSQL := "SELECT * FROM "+BT1->(RetSQLName("BT1"))+" WHERE "
		cSQL += "BT1_FILIAL = '"+xFilial("BT1")+"' AND "
		cSQL += "BT1_CODIGO = '"+BA3->BA3_CODPLA+"' AND "
		cSQL += "BT1_VERSAO = '"+BA3->BA3_VERSAO+"' AND "
		cSQL += "BT1_TIPUSR = '"+BA1->BA1_TIPUSU+"' AND "
		cSQL += "(BT1_GRAUPA = '"+BA1->BA1_GRAUPA+"' OR BT1_GRAUPA = ' ') AND "
		cSQL += "(BT1_ESTCIV = '"+BA1->BA1_ESTCIV+"' OR BT1_ESTCIV = ' ') AND "
		cSQL += "(BT1_SEXO = '"+BA1->BA1_SEXO+"' OR BT1_SEXO = '3') AND "
		cSQL += "D_E_L_E_T_ = ' '"
		
		PLSQuery(cSQL,"PLSBT1")
		While ! Eof()
			If nIdade = BT1_IDAMAX
	// Se mes da validade > Mes nascimento -> Validade do Usuario = Dia Nascimento/Mes Mascimento/Ano Validade;
				If Month(dValida) > Month(BA1->BA1_DATNAS)
					dValida := Ctod(Left(Dtoc(BA1->BA1_DATNAS), 6) + Str(Year(dValida), 4))
				Endif
			ElseIf nIdade > BT1_IDAMAX
				lOk := .F.
			Endif
			lLido := .T.
			DbSkip()
		EndDo
		DbCloseArea()
	Endif
Endif

If ! lOk
	BG3->( dbSetorder(01) )
	BG3->( MsSeek(xFilial("BG3")+GetMv("MV_PLSBVAL", .F., "199")) )
	PL260BLOUS("BA1",BA1->(Recno()),K_Alterar,.T.,GetMv("MV_PLSBVAL", .F., "199"),dDataBase,BG3->BG3_BLOFAT)
	Return
ElseIf BA1->BA1_MOTBLO <> ' '
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pocisiono a vida...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BTS->( dbSetorder(01) )
BTS->( MsSeek(xFilial("BTS")+BA1->BA1_MATVID) )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciono a empresa...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BG9->(DbSetOrder(1))
BG9->(MsSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))

If BA3->BA3_TIPOUS = "2"	// Pessoa Juridica	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciono no Sub-Contrato                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BQC->(DbSetOrder(1))
	BQC->(MsSeek(xFilial("BQC")+BA1->(	BA1_CODINT+BA1_CODEMP+BA1_CONEMP+;
										BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	If 	Type("M->BDE_DTRNCR") <> "U" .And.;
		! Empty(M->BDE_DTRNCR) .And. BQC->BQC_VALID <> M->BDE_DTRNCR
		BQC->(RecLock("BQC", .F.))
		BQC->BQC_VALID := M->BDE_DTRNCR
		BQC->(MsUnLock())
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pocisiono o produto...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BI3->( dbSetorder(01) )
BI3->( MsSeek(xFilial("BI3")+BA3->BA3_CODINT+BA3->BA3_CODPLA+BA3->BA3_VERSAO) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ chama o ponto de entrada com o lay-out do usuario...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If cTipo == 2
Else
	If ncount =  nLinDetMax

	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Linhas da carteirinha...                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oPrint:say(li,nColIni		, Alltrim(BA0->BA0_NOMINT),oFont01   )			//Operadora
	li += 40
	
	oPrint:say(li,nColIni		, Alltrim(BI3->BI3_DESCRI),oFont01   )			//Descricao do produto
	li += 40               

	oPrint:say(li,nColIni		, "Codigo:  "+Transform(	BA1->BA1_CODINT+BA1->BA1_CODEMP+;
	                                            	  	BA1->BA1_MATRIC+BA1->BA1_TIPREG+;
	                                            		BA1->BA1_DIGITO,"@R 9999.9999.999999.00-9"),oFont02    )	//Matricula
	                                            
	oPrint:say(li,nColIni+500 	, "Plano...:" ,oFont02 )			// Plano
	oPrint:say(li,nColIni+600 	, BI3->BI3_CODIGO ,oFont02 )		// Plano
	li += 40		                         
	                                                                    
	oPrint:say(li,nColIni 		, "Nome..:  "+BTS->BTS_NOMCAR	,oFont02 )	// Nome
	oPrint:say(li,nColIni+500 	, "Nasc....:" 				,oFont02 ) 	// Data nascimento
	oPrint:say(li,nColIni+600 	, Transform(dToc(BA1->BA1_DATNAS),"99/99/99"),oFont02 )	// Data nascimento
	li += 40
	
	oPrint:say(li,nColIni 		, "Incl....:  "+Transform(dToc(BA1->BA1_DATINC),"99/99/99"),oFont02 )	// Data inclusao
	oPrint:say(li,nColIni+280 	, "Alter.: " + Dtoc(dDataBase)		,oFont02 ) 	// Data alteracao
	If lPrint
		oPrint:say(li,nColIni+500 	, "Validade: " + Dtoc(BA1->BA1_DTVLCR),oFont02 )	// Data validade
	Else
		oPrint:say(li,nColIni+500 	, "Validade: " + Dtoc(dValida),oFont02 )	// Data validade
	Endif
	li += 40
	
	oPrint:say(li,nColIni 		, Alltrim(Posicione("BF7",1,xFilial("BF3")+BI3->BI3_ABRANG,"BF7_DESORI")),oFont02 )	// Abrangencia
	
	aGrpCar := PLSLISMSGC(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),BI3->BI3_CODINT+BI3->BI3_CODIGO,BI3->BI3_VERSAO,BA1->BA1_DATCAR,BA1->BA1_SEXO)
	For nCnt := 1 To Len(aGrpCar)
		If nCnt == 10
			Exit
		Endif
		oPrint:say(li,nColIni 	, aGrpCar[nCnt,2]+Space(05)+aGrpCar[nCnt,3]	,oFont02 )	// Grupos de Carencias ]
		li += 40
	Next
	li 		+= 100
	nCount	++
Endif				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Para qualquer exportacao ou emissao atualizar como modelo abaixo... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If ! lPrint
	aValor := PLSEXPIVL(BA3->BA3_CODINT,BA3->BA3_CODEMP,BA3->BA3_CONEMP,;
	BA3->BA3_VERCON,BA3->BA3_CODPLA,BA3->BA3_VERSAO,BG9->BG9_TIPO,(BA1->BA1_VIACAR+1),;
	BA1->BA1_TIPUSU,BA1->BA1_GRAUPA,BA1->BA1_MATRIC,BA1->BA1_TIPREG,;
	BA1->BA1_SUBCON,BA1->BA1_VERSUB,M->BDE_MOTIVO)
	BEGIN TRANSACTION

	BA1->(RecLock("BA1",.F.))
	If Empty(BA1->BA1_CDIDEN)
		BA1->BA1_CDIDEN := cCodigo
	Endif
	BA1->BA1_VIACAR := BA1->BA1_VIACAR + 1
	BA1->(MsUnLock())
	
	
	BED->(RecLock("BED",.T.))
	BED->BED_FILIAL := xFilial("BED")
	BED->BED_CODINT := BA1->BA1_CODINT
	BED->BED_CODEMP := BA1->BA1_CODEMP
	BED->BED_MATRIC := BA1->BA1_MATRIC
	BED->BED_TIPREG := BA1->BA1_TIPREG
	BED->BED_DIGITO := BA1->BA1_DIGITO
	BED->BED_VIACAR := aValor[7]
	BED->BED_DTSOLI := dDataBase
	BED->BED_ANMSFT := ""
	BED->BED_FATUR  := "0" // 1 igual a sim
	BED->BED_STATUS := "1" // Impresso
	BED->BED_CDIDEN := cCodigo
	BED->BED_CONEMP := BA1->BA1_CONEMP
	BED->BED_VERCON := BA1->BA1_VERCON
	BED->BED_SUBCON := BA1->BA1_SUBCON
	BED->BED_VERSUB := BA1->BA1_VERSUB
	BED->BED_VALOR  := aValor[1]
	BED->BED_COBRAR := aValor[2]
	BED->BED_PREFIX := aValor[3]
	BED->BED_NUMTIT := aValor[4]
	BED->BED_PARCEL := aValor[5]
	BED->BED_TIPTIT := aValor[6]
	BED->BED_MOTIVO := M->BDE_MOTIVO
	BED->BED_STATUS := If(cTipo == 1, "1", "0")	// Emitido
	BED->BED_DTRNCR := dDatReno
	BED->(MsUnLock())
	
	nQtd ++
	END TRANSACTION
Else
	If BED->(MsSeek(	xFilial("BED") + BA1->BA1_CODINT + BA1->BA1_CODEMP +;
	   					BA1->BA1_MATRIC + BA1->BA1_TIPREG + BA1->BA1_DIGITO +;
	   					"0" + cCodigo + "0"))
		BED->(RecLock("BED"))
		BED->BED_STATUS := "1" // Impresso
		BED->(MsUnLock())
	Endif
Endif

If lExpRdm		// Chamada no Detalhe de impressao
	ExecBlock(cExpRdm, .F., .F., { 1, 2, lPrint, 0 })
Endif


Return .T.
