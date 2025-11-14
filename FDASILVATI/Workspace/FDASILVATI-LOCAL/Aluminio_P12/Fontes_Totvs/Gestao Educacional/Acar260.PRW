#INCLUDE "acar260.ch" 
#INCLUDE "PROTHEUS.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR260	³ Autor ³ Priscila Arruda Prado ³ Data ³ 23/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o Plano de Ensino                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³ Felipe Rossi (Inclusao Sub-Turma)        ³ Data ³ 02/01/06 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR260(cNomArq)

private _cArqTmp  := ""
private cString   := "JA2"
private aOrd	  := {}
private nLastKey  := 0
private m_pag     := 1
private wnrel	  := cNomArq
private titulo	  := STR0001 + " - " + AllTrim(SM0->M0_NOME) + " - " //"PLANO DE ENSINO"
private cDesc1	  := STR0002 //"Emite a listagem dos planos de Ensino de acordo com os "
private cDesc2	  := STR0003 //"parâmetros informados"
private cDesc3    := ""
private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administração"
private cPerg     := "ACR260"
private cOrder    := ""
private nomeprog  := "ACAR260"
private _cTamanho := "G"
Private lWeb      := .F.
Private lSubTurma := JBL->( FieldPos( "JBL_SUBTUR" ) > 0 )
Private lTpHrAula := JAR->( FieldPos("JAR_TIPHOR") ) > 0 //Verifica se existe o campo na base hora aula por periodo.                                                                                         

Default wnrel := "ACAR260"
//wnrel := "ACAR260"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


lWeb := IsBlind()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 01      Curso Padrao De    ? ³
//³ 02      Curso Padrao Ate   ? ³
//³ 03      Disciplina De      ? ³
//³ 04      Disciplina Ate     ? ³
//³ 05      Periodo Letivo De  ? ³
//³ 06      Periodo Letivo Ate ? ³
//³ 07      Turma De           ? ³
//³ 08      Turma Ate          ? ³
//³ 09      Ano Letivo De      ? ³
//³ 10      Ano Letivo Ate     ? ³
//³ 11      Periodo do Ano De  ? ³
//³ 12      Periodo do Ano Ate ? ³
//³ 13      Turno De           ? ³
//³ 14      Turno Ate          ? ³
//³ 15      Sub-Turma De       ? ³
//³ 16      Sub-Turma Ate      ? ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !lWeb // Se não estiver chamando em Job (Sem utilizar objetos de janela)
	Pergunte(cPerg,.F.)
Else
	// forca a geracao do relatorio em disco, conforme indicacao do Fernandes
	__AIMPRESS[1]:=1
Endif

// Forcar a variavel para NIL, invertendo processamento na Setprint
__cInternet := NIL

SetPrintEnv(1)

//                  1       2        3     4       5      6      7      8   9    10  11        12  13   14 15 16   17
wnrel :=   SetPrint(cString,wnrel   ,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,_cTamanho,   ,.f. ,  ,  ,lWeb,.T.)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString,,lWeb)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
If !lweb
	Processa({||ACATRB260() })
Else
	ACATRB260()
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	If !lWeb
		OurSpool(wnrel)
	Endif
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos temporarios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	DbSelectarea("TRB")
	DbCloseArea()
Endif

DbSelectArea("JAZ")
RetIndex("JAZ")
DbSetOrder(1)
DbSelectArea("JAH")
RetIndex("JAH")
DbSetOrder(1)
DbSelectArea("JAE")
RetIndex("JAE")
DbSetOrder(1)
DbSelectArea("JC7")
RetIndex("JC7")
DbSetOrder(1)
DbSelectArea("JAR")
RetIndex("JAR")
DbSetOrder(1)

Return wnrel


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB260³ Autor ³ Priscila Arruda Prado ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 	      				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Academico              	                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³Revis„o   ³	Airton Nakamura							     ³ Data ³ 27/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Estrutura do arquivo TRB (codebase)                        ³±±
±±³          ³ Correcao do Filtro do Arquivo JAR (codebase)               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION ACATRB260()

Local cQuery     := ""
Local lTipGrd	 := JAF->( FieldPos( "JAF_TIPGRD" ) > 0 )

cQuery := "SELECT DISTINCT "
cQuery += "	JAH.JAH_CURSO  CURPAD, "
cQuery += "	JAH.JAH_CODIGO CURSO, "
cQuery += "	JAZ.JAZ_CODDIS DISCIP, "
cQuery += "	JAZ.JAZ_CODPRE CODPRE, "
cQuery += "	JAR.JAR_DATA1  VIGEN, "
cQuery += "	JAR.JAR_PERLET SEMESTRE, "
cQuery += "	JAR.JAR_HABILI HABILI, "
cQuery += "	JAZ.JAZ_ITEM   AULA, "
cQuery += "	JAF.JAF_DESMEC DCURSO, "
cQuery += "	JAR.JAR_DATA2  VIGEN2, "
cQuery += "	JAE.JAE_DESC   DDISCIP, "
cQuery += "	JAE.JAE_CARGA  CARGAH, "
cQuery += "	JAE.JAE_CARGEX CARGAE, "
cQuery += "	JAE.JAE_MEMO2  EMENTA, "
cQuery += "	JAE.JAE_MEMO4  OBJETIVO, "
cQuery += "	JAE.JAE_MEMO1  CONTEUDO, "
cQuery += "	JAE.JAE_MEMO3  BIBLIO, "
cQuery += "	JAE.JAE_MEMO5  METODO, "
cQuery += "	JAR.JAR_ANOLET ANOLET, "
cQuery += "	JAR.JAR_PERIOD PERANO, "
cQuery += "	JAH.JAH_TURNO  TURNO, "
cQuery += "	JAH.JAH_UNIDAD UNIDADE, "
cQuery += "	JBO.JBO_TURMA  TURMA, "
cQuery += "	JAF.JAF_TIPHOR TIPOHORA "
If lTipGrd
	cQuery += ", JAF.JAF_TIPGRD TIPGRD "  
EndIf	
if lSubTurma
	cQuery += ", JBL.JBL_MATPRF MATPRF "  
	cQuery += ", JBL.JBL_SUBTUR SUBTUR "  
EndIf	
If lTpHrAula
	cQuery += " , JAR.JAR_TIPHOR TPHRAULA"
EndIf

cQuery += "FROM "
cQuery += "	" + RetSQLName("JAZ") + " JAZ, "
cQuery += "	" + RetSQLName("JAH") + " JAH, "
cQuery += "	" + RetSQLName("JAR") + " JAR, "
cQuery += "	" + RetSQLName("JAE") + " JAE, "
cQuery += "	" + RetSQLName("JBO") + " JBO, "
cQuery += "	" + RetSQLName("JAF") + " JAF "

if lSubTurma
	cQuery += ", " + RetSQLName("JBL") + " JBL "
EndIf	

cQuery += "WHERE "
cQuery += "	    JAZ.JAZ_FILIAL  = '" + xFilial("JAZ") +"' "
cQuery += " and JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' "
cQuery += " and JAE.JAE_FILIAL  = '" + xFilial("JAE") +"' "
cQuery += " and JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' "
cQuery += " and JBO.JBO_FILIAL  = '" + xFilial("JBO") +"' "
cQuery += " and JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' "

if lSubTurma
	cQuery += " and JBL.JBL_FILIAL  = '" + xFilial("JBL") +"' "
EndIf

cQuery += " and JAF.JAF_COD     Between '" + mv_par01+ "' and '" + mv_par02 +"'"
cQuery += " and JAH.JAH_CURSO   Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JAE.JAE_CODIGO  Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JAZ.JAZ_CODDIS  Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JBO.JBO_PERLET  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JAR.JAR_PERLET  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JAZ.JAZ_PERLET  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JBO.JBO_TURMA   Between '" + mv_par07+ "' and '" + mv_par08 + "'"
cQuery += " and JAR.JAR_ANOLET  Between '" + mv_par09+ "' and '" + mv_par10 + "'"
cQuery += " and JAR.JAR_PERIOD  Between '" + mv_par11+ "' and '" + mv_par12 + "'"
cQuery += " and JAH.JAH_TURNO   Between '" + mv_par13+ "' and '" + mv_par14 + "'"

cQuery += " and JAZ.JAZ_CURSO  = JAH.JAH_CURSO "
cQuery += " and JAZ.JAZ_VERSAO = JAH.JAH_VERSAO "
cQuery += " and JAZ.JAZ_CURSO  = JAF.JAF_COD "
cQuery += " and JAZ.JAZ_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JAZ.JAZ_CODDIS = JAE.JAE_CODIGO "
cQuery += " and JAH.JAH_CODIGO = JAR.JAR_CODCUR "
cQuery += " and JAZ.JAZ_PERLET = JAR.JAR_PERLET "
cQuery += " and JAZ.JAZ_HABILI = JAR.JAR_HABILI "
cQuery += " and JAZ.JAZ_ANO    = JAR.JAR_ANOLET "
cQuery += " and JAZ.JAZ_PERIOD = JAR.JAR_PERIOD "
cQuery += " and JAZ.JAZ_PERLET = JAR.JAR_PERLET "
cQuery += " and JAZ.JAZ_HABILI = JAR.JAR_HABILI "
cQuery += " and JBO.JBO_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JBO.JBO_PERLET = JAR.JAR_PERLET "
cQuery += " and JBO.JBO_HABILI = JAR.JAR_HABILI "

if lSubTurma
	cQuery += " and JBL.JBL_CODCUR = JAH.JAH_CODIGO "
	cQuery += " and JBL.JBL_PERLET = JAR.JAR_PERLET "
	cQuery += " and JBL.JBL_HABILI = JAR.JAR_HABILI " 
	cQuery += " and JBL.JBL_TURMA = JBO.JBO_TURMA "
	cQuery += " and JBL.JBL_CODDIS = JAZ.JAZ_CODDIS "
	cQuery += " and ( JBL.JBL_SUBTUR = ' ' or JBL.JBL_SUBTUR BETWEEN '"+mv_par15+"' and '"+mv_par16+"' ) "
EndIf

If JAF->( FieldPos( "JAF_TIPGRD" ) > 0 )
	cQuery += " and JAF.JAF_TIPGRD <> '2' "
EndIf	

cQuery += " and JAZ.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JAE.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"
cQuery += " and JBO.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"

if lSubTurma
	cQuery += " and JBL.D_E_L_E_T_ <> '*'"
EndIf

if lSubTurma
	cQuery += "	Order by CURSO, SEMESTRE, HABILI, TURMA, DISCIP, SUBTUR, UNIDADE, AULA" 
Else
	cQuery += "	Order by CURSO, SEMESTRE, HABILI, TURMA, DISCIP, UNIDADE, AULA"
EndIf

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

TcSetField("TRB","CARGAH","N",4,0)
TcSetField("TRB","CARGAE","N",4,0)
TcSetField("TRB","VIGEN","D",8,0)
TcSetField("TRB","VIGEN2","D",8,0)

// Chamada da rotina de impressao do relat¢rio...
If !lweb
	RptStatus({||PROCREL260() })
Else
	PROCREL260()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL260³ Autor ³ Priscila Arruda Prado ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO									                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION PROCREL260()
Local cCurso     	:= ""
Local cDiscip    	:= ""
Local cSemestre  	:= ""
Local cHabilitacao 	:= ""
Local cTurma     	:= ""
Local cLinha     	:= ""
Local cMemo		 	:= ""
Local dDataFim		:= Ctod("  /  /  ")
Local nMemCount	 	:= 0
Local lInicio   	:= .T.
Local cTipoHora 	:= ""
Local nTotAulas 	:= 0
Local lImp      	:= .F.
local aAulas		:= {}
local nAula			:= 0
local nCount		:= 0
local lCont			:= .F.
Local dDia			:= Ctod("  /  /  ")
local aSx3Box		:= {}
local nLoop			:= 0
local dVigen1, dVigen2
local li 			:= 80
local cabec1 		:= " "
local cabec2 		:= " "

Local cMatPrfST 	:= ""
Local cSubTurma 	:= ""
Local cImpSubTur	:= ""

DbSelectArea("TRB")
dbGoTop()
TRB->( dbEval( {|| nCount++ } ) )
dbGoTop()

If !lWeb
	SetRegua( nCount )
Endif

While TRB->( !eof() )
	
	lImp := .T.          
	
	If !lInicio
		li += 3
		@ li,000 PSAY STR0007 //"DATA: ____/____/____         PROFESSOR(A): ____________________________________                    COORDENADOR(A): ____________________________________                    DIRETOR(A): ____________________________________"
		lInicio := .T.
	endif

	li := 80

	cCurso  		:= TRB->CURSO
	cDiscip 		:= TRB->DISCIP
	cSemestre 		:= TRB->SEMESTRE
	cHabilitacao 	:= TRB->HABILI
	cTurma    		:= TRB->TURMA

	//-- Se exitir subturma, ja sabe qual eh o professor
	if lSubTurma
		cMatPrfST := TRB->MATPRF
	else
		cMatPrfST := ""
	endif

	JBL->(dbSetOrder(1))
	JBL->(dbSeek(xFilial("JBL") + TRB->CURSO + TRB->SEMESTRE + TRB->HABILI + TRB->TURMA + TRB->DISCIP + cMatPrfST))
		
	dVigen1 := if( Empty( JBL->JBL_DATA1 ), TRB->VIGEN , JBL->JBL_DATA1 )
	dVigen2 := if( Empty( JBL->JBL_DATA2 ), TRB->VIGEN2, JBL->JBL_DATA2 )

	dDataFim := dVigen2

	//-- Se exitir subturma, passa a subturma como parametro para a geracao do array de aulas
	if lSubTurma
		cSubTurma  := TRB->SUBTUR
		cSubTurAtu := TRB->SUBTUR
		cImpSubTur := " " + STR0030 + cSubTurma //"SUB-TURMA: "
	else
		cSubTurma  := ""
		cImpSubTur := ""
		cSubTurAtu := ""
	endif

	aAulas := GetAulas( TRB->CURSO, TRB->SEMESTRE, TRB->HABILI, TRB->TURMA, TRB->DISCIP, dVigen1, dVigen2, cSubTurma )
	nTotAulas := 0
	dDia	:= cTod( Space(8) )

	while TRB->( !eof() ) .and. TRB->CURSO+TRB->SEMESTRE+TRB->HABILI+TRB->TURMA+TRB->DISCIP+cSubTurAtu == cCurso+cSemestre+cHabilitacao+cTurma+cDiscip+cSubTurma

		If !lWeb
			IncRegua()
		Endif

		If li > 55
			aSx3Box   := RetSx3Box( Posicione("SX3", 2, "JAF_TIPHOR", "X3CBox()" ),,, 1 )
			If lTpHrAula
				If !Empty(TRB->TPHRAULA)
					cTipoHora := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TPHRAULA } )][3] ))
				Else
					cTipoHora := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TIPOHORA } )][3] ))
				EndIf	                                                                                    
			Else
				cTipoHora := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TIPOHORA } )][3] ))
			EndIf

			Cabec( titulo + Alltrim( Posicione( "JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC" ) ),cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( Posicione( "JAH", 1, xFilial("JAH")+TRB->CURSO, "JAH_UNIDAD" ) ), nil ) )
			li := 06

			@li		, 000 PSAY Left( PadR( STR0008, 15 ) + TRB->CURPAD, 88 ) //"CURSO PADRÃO: "
			@li 	, 090 PSAY STR0011 + TRB->ANOLET + "/" + TRB->PERANO
			li++
			@li  	, 000 PSAY Left( PadR( STR0009, 15 ) + TRB->CURSO + " - " + Alltrim( TRB->DCURSO ), 88 )
			@li 	, 090 PSAY STR0010 + Tabela("F5", TRB->TURNO)
			li++
			@li  	, 000 PSAY PadR( STR0014, 15 ) + dtoc( TRB->VIGEN ) + " a " + dToc( TRB->VIGEN2 )

			If !Empty(TRB->HABILI)
				li++
				@li ,000 PSAY STR0029 + TRB->HABILI + " - " + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")  // "HABILITAÇÃO: "
			EndIf
                
			@li  	, 090 PSAY STR0012 + TRB->SEMESTRE
			@li 	, 110 PSAY STR0013 + TRB->TURMA + cImpSubTur
			li++
			@li 	, 000 PSAY PadR( STR0015, 15 ) + AllTrim( TRB->DISCIP ) + " - " + Alltrim( TRB->DDISCIP )//"DISCIPLINA: "
			@li 	, 090 PSAY PadR( STR0014, 15 ) + dtoc( dVigen1 ) + " a " + dToc( dVigen2 )
			li++
			@li  	, 000 PSAY PadR( STR0016, 15 ) + Alltrim( Transform( Max( TRB->CARGAH, TRB->CARGAE ), "@E 999,999") ) + STR0017 + cTipoHora //" HORA/"
			@li 	, 090 PSAY STR0018 + JBL->JBL_MATPRF + " - " + ACNomeProf( JBL->JBL_MATPRF ) //"   PROFESSOR(A): "
			li++
			@li  	, 000 PSAY __PrtThinLine()
		
			if lInicio

				@++li,000 PSAY STR0019  //"EMENTA: "
				cMemo     := alltrim( MSMM(TRB->EMENTA) )
				nMemCount := MlCount( cMemo ,200 )

				If !Empty( nMemCount )
					For nLoop := 1 To nMemCount
						if li > 55
							Cabec( titulo + Alltrim( Posicione( "JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC" ) ),cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( Posicione( "JAH", 1, xFilial("JAH")+TRB->CURSO, "JAH_UNIDAD" ) ), nil ) )
							li := 06
							
							@li  ,000 PSAY Left( PadR( STR0008, 15 ) + TRB->CURPAD, 88 ) //"CURSO PADRÃO: "
							@li++,090 PSAY STR0011 + TRB->ANOLET + "/" + TRB->PERANO
							@li  ,000 PSAY Left( PadR( STR0009, 15 ) + TRB->CURSO + " - " + Alltrim( TRB->DCURSO ), 88 )
							@li++,090 PSAY STR0010 + Tabela("F5", TRB->TURNO)
							@li  ,000 PSAY PadR( STR0014, 15 ) + dtoc( TRB->VIGEN ) + " a " + dToc( TRB->VIGEN2 )
							@li  ,090 PSAY STR0012 + TRB->SEMESTRE
							@li++,110 PSAY STR0013 + TRB->TURMA + cImpSubTur
							@li  ,000 PSAY PadR( STR0015, 15 ) + AllTrim( TRB->DISCIP ) + " - " + Alltrim( TRB->DDISCIP )//"DISCIPLINA: "
							@li++,090 PSAY PadR( STR0014, 15 ) + dtoc( dVigen1 ) + " a " + dToc( dVigen2 )
							@li  ,000 PSAY PadR( STR0016, 15 ) + Alltrim( Transform( Max( TRB->CARGAH, TRB->CARGAE ), "@E 999,999") ) + STR0017 + cTipoHora //" HORA/"
							@li++,090 PSAY STR0018 + JBL->JBL_MATPRF + " - " + ACNomeProf( JBL->JBL_MATPRF ) //"   PROFESSOR(A): "
							@li++,000 PSAY __PrtThinLine()
							@li++,000 PSAY STR0025	//(continuação)
						endif

						cLinha := MemoLine( cMemo, 200, nLoop )
						@li++,015 PSAY StrTran( StrTran( cLinha, Chr(13), "" ), Chr(10), "" )
					Next nLoop
				EndIf

				if li > 55
					Cabec( titulo + Alltrim( Posicione( "JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC" ) ),cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( Posicione( "JAH", 1, xFilial("JAH")+TRB->CURSO, "JAH_UNIDAD" ) ), nil ) )
					li := 06
					
					@li  ,000 PSAY Left( PadR( STR0008, 15 ) + TRB->CURPAD, 88 ) //"CURSO PADRÃO: "
					@li++,090 PSAY STR0011 + TRB->ANOLET + "/" + TRB->PERANO
					@li  ,000 PSAY Left( PadR( STR0009, 15 ) + TRB->CURSO + " - " + Alltrim( TRB->DCURSO ), 88 )
					@li++,090 PSAY STR0010 + Tabela("F5", TRB->TURNO)
					@li  ,000 PSAY PadR( STR0014, 15 ) + dtoc( TRB->VIGEN ) + " a " + dToc( TRB->VIGEN2 )
					@li  ,090 PSAY STR0012 + TRB->SEMESTRE
					@li++,110 PSAY STR0013 + TRB->TURMA + cImpSubTur
					@li  ,000 PSAY PadR( STR0015, 15 ) + AllTrim( TRB->DISCIP ) + " - " + Alltrim( TRB->DDISCIP )//"DISCIPLINA: "
					@li++,090 PSAY PadR( STR0014, 15 ) + dtoc( dVigen1 ) + " a " + dToc( dVigen2 )
					@li  ,000 PSAY PadR( STR0016, 15 ) + Alltrim( Transform( Max( TRB->CARGAH, TRB->CARGAE ), "@E 999,999") ) + STR0017 + cTipoHora //" HORA/"
					@li++,090 PSAY STR0018 + JBL->JBL_MATPRF + " - " + ACNomeProf( JBL->JBL_MATPRF ) //"   PROFESSOR(A): "
					@li++,000 PSAY __PrtThinLine()
				endif

				@++li,000 PSAY STR0020 //"OBJETIVO: "
				cMemo     := alltrim( MSMM(TRB->OBJETIVO) )
				nMemCount := MlCount( cMemo ,200 )

				If !Empty( nMemCount )
					For nLoop := 1 To nMemCount
						if li > 55
							Cabec( titulo + Alltrim( Posicione( "JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC" ) ),cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( Posicione( "JAH", 1, xFilial("JAH")+TRB->CURSO, "JAH_UNIDAD" ) ), nil ) )
							li := 06
							
							@li  ,000 PSAY Left( PadR( STR0008, 15 ) + TRB->CURPAD, 88 ) //"CURSO PADRÃO: "
							@li++,090 PSAY STR0011 + TRB->ANOLET + "/" + TRB->PERANO
							@li  ,000 PSAY Left( PadR( STR0009, 15 ) + TRB->CURSO + " - " + Alltrim( TRB->DCURSO ), 88 )
							@li++,090 PSAY STR0010 + Tabela("F5", TRB->TURNO)
							@li  ,000 PSAY PadR( STR0014, 15 ) + dtoc( TRB->VIGEN ) + " a " + dToc( TRB->VIGEN2 )
							@li  ,090 PSAY STR0012 + TRB->SEMESTRE
							@li++,110 PSAY STR0013 + TRB->TURMA + cImpSubTur
							@li  ,000 PSAY PadR( STR0015, 15 ) + AllTrim( TRB->DISCIP ) + " - " + Alltrim( TRB->DDISCIP )//"DISCIPLINA: "
							@li++,090 PSAY PadR( STR0014, 15 ) + dtoc( dVigen1 ) + " a " + dToc( dVigen2 )
							@li  ,000 PSAY PadR( STR0016, 15 ) + Alltrim( Transform( Max( TRB->CARGAH, TRB->CARGAE ), "@E 999,999") ) + STR0017 + cTipoHora //" HORA/"
							@li++,090 PSAY STR0018 + JBL->JBL_MATPRF + " - " + ACNomeProf( JBL->JBL_MATPRF ) //"   PROFESSOR(A): "
							@li++,000 PSAY __PrtThinLine()
							@li++,000 PSAY STR0025	//(continuação)
						endif

						cLinha := MemoLine( cMemo, 200, nLoop )
						@li++,015 PSAY StrTran( StrTran( cLinha, Chr(13), "" ), Chr(10), "" )
					Next nLoop
				EndIf
		
				if li > 55
					Cabec( titulo + Alltrim( Posicione( "JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC" ) ),cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( Posicione( "JAH", 1, xFilial("JAH")+TRB->CURSO, "JAH_UNIDAD" ) ), nil ) )
					li := 06
					
					@li  ,000 PSAY Left( PadR( STR0008, 15 ) + TRB->CURPAD, 88 ) //"CURSO PADRÃO: "
					@li++,090 PSAY STR0011 + TRB->ANOLET + "/" + TRB->PERANO
					@li  ,000 PSAY Left( PadR( STR0009, 15 ) + TRB->CURSO + " - " + Alltrim( TRB->DCURSO ), 88 )
					@li++,090 PSAY STR0010 + Tabela("F5", TRB->TURNO)
					@li  ,000 PSAY PadR( STR0014, 15 ) + dtoc( TRB->VIGEN ) + " a " + dToc( TRB->VIGEN2 )
					@li  ,090 PSAY STR0012 + TRB->SEMESTRE
					@li++,110 PSAY STR0013 + TRB->TURMA + cImpSubTur
					@li  ,000 PSAY PadR( STR0015, 15 ) + AllTrim( TRB->DISCIP ) + " - " + Alltrim( TRB->DDISCIP )//"DISCIPLINA: "
					@li++,090 PSAY PadR( STR0014, 15 ) + dtoc( dVigen1 ) + " a " + dToc( dVigen2 )
					@li  ,000 PSAY PadR( STR0016, 15 ) + Alltrim( Transform( Max( TRB->CARGAH, TRB->CARGAE ), "@E 999,999") ) + STR0017 + cTipoHora //" HORA/"
					@li++,090 PSAY STR0018 + JBL->JBL_MATPRF + " - " + ACNomeProf( JBL->JBL_MATPRF ) //"   PROFESSOR(A): "
					@li++,000 PSAY __PrtThinLine()
				endif

				@++li,000 PSAY STR0021  //"CONTEÚDO: "
				cMemo     := alltrim( MSMM(TRB->CONTEUDO) )
				nMemCount := MlCount( cMemo ,200 )

				If !Empty( nMemCount )
					For nLoop := 1 To nMemCount
						if li > 55
							Cabec( titulo + Alltrim( Posicione( "JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC" ) ),cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( Posicione( "JAH", 1, xFilial("JAH")+TRB->CURSO, "JAH_UNIDAD" ) ), nil ) )
							li := 06
							
							@li  ,000 PSAY Left( PadR( STR0008, 15 ) + TRB->CURPAD, 88 ) //"CURSO PADRÃO: "
							@li++,090 PSAY STR0011 + TRB->ANOLET + "/" + TRB->PERANO
							@li  ,000 PSAY Left( PadR( STR0009, 15 ) + TRB->CURSO + " - " + Alltrim( TRB->DCURSO ), 88 )
							@li++,090 PSAY STR0010 + Tabela("F5", TRB->TURNO)
							@li  ,000 PSAY PadR( STR0014, 15 ) + dtoc( TRB->VIGEN ) + " a " + dToc( TRB->VIGEN2 )
							@li  ,090 PSAY STR0012 + TRB->SEMESTRE
							@li++,110 PSAY STR0013 + TRB->TURMA + cImpSubTur
							@li  ,000 PSAY PadR( STR0015, 15 ) + AllTrim( TRB->DISCIP ) + " - " + Alltrim( TRB->DDISCIP )//"DISCIPLINA: "
							@li++,090 PSAY PadR( STR0014, 15 ) + dtoc( dVigen1 ) + " a " + dToc( dVigen2 )
							@li  ,000 PSAY PadR( STR0016, 15 ) + Alltrim( Transform( Max( TRB->CARGAH, TRB->CARGAE ), "@E 999,999") ) + STR0017 + cTipoHora //" HORA/"
							@li++,090 PSAY STR0018 + JBL->JBL_MATPRF + " - " + ACNomeProf( JBL->JBL_MATPRF ) //"   PROFESSOR(A): "
							@li++,000 PSAY __PrtThinLine()
							@li++,000 PSAY STR0025	//(continuação)
						endif

						cLinha := MemoLine( cMemo, 200, nLoop )
						@li++,015 PSAY StrTran( StrTran( cLinha, Chr(13), "" ), Chr(10), "" )
					Next nLoop
				EndIf
		
				if li > 55
					Cabec( titulo + Alltrim( Posicione( "JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC" ) ),cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( Posicione( "JAH", 1, xFilial("JAH")+TRB->CURSO, "JAH_UNIDAD" ) ), nil ) )
					li := 06
					
					@li  ,000 PSAY Left( PadR( STR0008, 15 ) + TRB->CURPAD, 88 ) //"CURSO PADRÃO: "
					@li++,090 PSAY STR0011 + TRB->ANOLET + "/" + TRB->PERANO
					@li  ,000 PSAY Left( PadR( STR0009, 15 ) + TRB->CURSO + " - " + Alltrim( TRB->DCURSO ), 88 )
					@li++,090 PSAY STR0010 + Tabela("F5", TRB->TURNO)
					@li  ,000 PSAY PadR( STR0014, 15 ) + dtoc( TRB->VIGEN ) + " a " + dToc( TRB->VIGEN2 )
					@li  ,090 PSAY STR0012 + TRB->SEMESTRE
					@li++,110 PSAY STR0013 + TRB->TURMA + cImpSubTur
					@li  ,000 PSAY PadR( STR0015, 15 ) + AllTrim( TRB->DISCIP ) + " - " + Alltrim( TRB->DDISCIP )//"DISCIPLINA: "
					@li++,090 PSAY PadR( STR0014, 15 ) + dtoc( dVigen1 ) + " a " + dToc( dVigen2 )
					@li  ,000 PSAY PadR( STR0016, 15 ) + Alltrim( Transform( Max( TRB->CARGAH, TRB->CARGAE ), "@E 999,999") ) + STR0017 + cTipoHora //" HORA/"
					@li++,090 PSAY STR0018 + JBL->JBL_MATPRF + " - " + ACNomeProf( JBL->JBL_MATPRF ) //"   PROFESSOR(A): "
					@li++,000 PSAY __PrtThinLine()
				endif

				@++li,000 PSAY STR0022  //"BIBLIOGRAFIA: "
				cMemo     := alltrim( MSMM(TRB->BIBLIO) )
				nMemCount := MlCount( cMemo ,200 )
		
				If !Empty( nMemCount )
					For nLoop := 1 To nMemCount
						if li > 55
							Cabec( titulo + Alltrim( Posicione( "JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC" ) ),cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( Posicione( "JAH", 1, xFilial("JAH")+TRB->CURSO, "JAH_UNIDAD" ) ), nil ) )
							li := 06
							
							@li  ,000 PSAY Left( PadR( STR0008, 15 ) + TRB->CURPAD, 88 ) //"CURSO PADRÃO: "
							@li++,090 PSAY STR0011 + TRB->ANOLET + "/" + TRB->PERANO
							@li  ,000 PSAY Left( PadR( STR0009, 15 ) + TRB->CURSO + " - " + Alltrim( TRB->DCURSO ), 88 )
							@li++,090 PSAY STR0010 + Tabela("F5", TRB->TURNO)
							@li  ,000 PSAY PadR( STR0014, 15 ) + dtoc( TRB->VIGEN ) + " a " + dToc( TRB->VIGEN2 )
							@li  ,090 PSAY STR0012 + TRB->SEMESTRE
							@li++,110 PSAY STR0013 + TRB->TURMA + cImpSubTur
							@li  ,000 PSAY PadR( STR0015, 15 ) + AllTrim( TRB->DISCIP ) + " - " + Alltrim( TRB->DDISCIP )//"DISCIPLINA: "
							@li++,090 PSAY PadR( STR0014, 15 ) + dtoc( dVigen1 ) + " a " + dToc( dVigen2 )
							@li  ,000 PSAY PadR( STR0016, 15 ) + Alltrim( Transform( Max( TRB->CARGAH, TRB->CARGAE ), "@E 999,999") ) + STR0017 + cTipoHora //" HORA/"
							@li++,090 PSAY STR0018 + JBL->JBL_MATPRF + " - " + ACNomeProf( JBL->JBL_MATPRF ) //"   PROFESSOR(A): "
							@li++,000 PSAY __PrtThinLine()
							@li++,000 PSAY STR0025	//(continuação)
						endif

						cLinha := MemoLine( cMemo, 200, nLoop )
						@li++,015 PSAY StrTran( StrTran( cLinha, Chr(13), "" ), Chr(10), "" )
					Next nLoop
				EndIf

				if li > 55
					Cabec( titulo + Alltrim( Posicione( "JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC" ) ),cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( Posicione( "JAH", 1, xFilial("JAH")+TRB->CURSO, "JAH_UNIDAD" ) ), nil ) )
					li := 06
					
					@li  ,000 PSAY Left( PadR( STR0008, 15 ) + TRB->CURPAD, 88 ) //"CURSO PADRÃO: "
					@li++,090 PSAY STR0011 + TRB->ANOLET + "/" + TRB->PERANO
					@li  ,000 PSAY Left( PadR( STR0009, 15 ) + TRB->CURSO + " - " + Alltrim( TRB->DCURSO ), 88 )
					@li++,090 PSAY STR0010 + Tabela("F5", TRB->TURNO)
					@li  ,000 PSAY PadR( STR0014, 15 ) + dtoc( TRB->VIGEN ) + " a " + dToc( TRB->VIGEN2 )
					@li  ,090 PSAY STR0012 + TRB->SEMESTRE
					@li++,110 PSAY STR0013 + TRB->TURMA + cImpSubTur
					@li  ,000 PSAY PadR( STR0015, 15 ) + AllTrim( TRB->DISCIP ) + " - " + Alltrim( TRB->DDISCIP )//"DISCIPLINA: "
					@li++,090 PSAY PadR( STR0014, 15 ) + dtoc( dVigen1 ) + " a " + dToc( dVigen2 )
					@li  ,000 PSAY PadR( STR0016, 15 ) + Alltrim( Transform( Max( TRB->CARGAH, TRB->CARGAE ), "@E 999,999") ) + STR0017 + cTipoHora //" HORA/"
					@li++,090 PSAY STR0018 + JBL->JBL_MATPRF + " - " + ACNomeProf( JBL->JBL_MATPRF ) //"   PROFESSOR(A): "
					@li++,000 PSAY __PrtThinLine()
				endif

				@++li,000 PSAY STR0028  //"METODOLOGIA: "
				cMemo     := alltrim( MSMM(TRB->METODO) )
				nMemCount := MlCount( cMemo ,200 )
		
				If !Empty( nMemCount )
					For nLoop := 1 To nMemCount
						if li > 55
							Cabec( titulo + Alltrim( Posicione( "JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC" ) ),cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,, if( ExistBlock("ACALogo"), U_ACALogo( Posicione( "JAH", 1, xFilial("JAH")+TRB->CURSO, "JAH_UNIDAD" ) ), nil ) )
							li := 06
							
							@li  ,000 PSAY Left( PadR( STR0008, 15 ) + TRB->CURPAD, 88 ) //"CURSO PADRÃO: "
							@li++,090 PSAY STR0011 + TRB->ANOLET + "/" + TRB->PERANO
							@li  ,000 PSAY Left( PadR( STR0009, 15 ) + TRB->CURSO + " - " + Alltrim( TRB->DCURSO ), 88 )
							@li++,090 PSAY STR0010 + Tabela("F5", TRB->TURNO)
							@li  ,000 PSAY PadR( STR0014, 15 ) + dtoc( TRB->VIGEN ) + " a " + dToc( TRB->VIGEN2 )
							@li  ,090 PSAY STR0012 + TRB->SEMESTRE
							@li++,110 PSAY STR0013 + TRB->TURMA + cImpSubTur
							@li  ,000 PSAY PadR( STR0015, 15 ) + AllTrim( TRB->DISCIP ) + " - " + Alltrim( TRB->DDISCIP )//"DISCIPLINA: "
							@li++,090 PSAY PadR( STR0014, 15 ) + dtoc( dVigen1 ) + " a " + dToc( dVigen2 )
							@li  ,000 PSAY PadR( STR0016, 15 ) + Alltrim( Transform( Max( TRB->CARGAH, TRB->CARGAE ), "@E 999,999") ) + STR0017 + cTipoHora //" HORA/"
							@li++,090 PSAY STR0018 + JBL->JBL_MATPRF + " - " + ACNomeProf( JBL->JBL_MATPRF ) //"   PROFESSOR(A): "
							@li++,000 PSAY __PrtThinLine()
							@li++,000 PSAY STR0025	//(continuação)
						endif

						cLinha := MemoLine( cMemo, 200, nLoop )
						@li++,015 PSAY StrTran( StrTran( cLinha, Chr(13), "" ), Chr(10), "" )
					Next nLoop
				EndIf

				@++li,000 PSAY __PrtThinLine()

				@++li,000 PSAY PadC( STR0023, 220 ) //"CONTROLE DE EXECUÇÃO DOS PROGRAMAS"
				@++li,000 PSAY __PrtThinLine()
				@++li,000 PSAY STR0024 //"Data       Matéria Lecionada                                                                                                            Rubrica        Observação"
				@++li,000 PSAY __PrtThinLine()

				lInicio := .F.
				
			else

				@++li,000 PSAY PadC( STR0023 + STR0025 , 220 ) //"CONTROLE DE EXECUÇÃO DOS PROGRAMAS"###" (continuação)"
				@++li,000 PSAY __PrtThinLine()
				@++li,000 PSAY STR0024 //"Data        Matéria Lecionada                                                                                                           Rubrica        Observação"
				@++li,000 PSAY __PrtThinLine()
				
				lCont := .T.
		
			endif
			
		Endif

		nAula := aScan( aAulas, { |x| x[1] == Val(TRB->AULA) } )
	
		if nAula > 0

			if dDia <> aAulas[nAula][2] .or. lCont
				if dDia <> aAulas[nAula][2]
					cMemo := ""
				endif
				if !empty( alltrim( MSMM(TRB->CODPRE) ) ) .and. cMemo <> alltrim( MSMM(TRB->CODPRE) )
				@ ++li,000 psay dtoc(aAulas[nAula][2])
				endif
				dDia := aAulas[nAula][2]
				lCont := .F.
			endif
		
			if cMemo <> alltrim( MSMM(TRB->CODPRE) )
			cMemo     := alltrim( MSMM(TRB->CODPRE) )
			nMemCount := MlCount( cMemo ,110 )

//				@ li,012 psay STR0027+Alltrim( TRB->AULA )	//"Aula "
			
			if !Empty( nMemCount )
				for nLoop := 1 to nMemCount
					cLinha := MemoLine( cMemo, 110, nLoop )
						@ li++,012 psay StrTran( StrTran( cLinha, Chr(13), "" ), Chr(10), "" )
				next nLoop
			endif
//				nTotAulas++
            endif
		endif

		TRB->( dbSkip() )

		if lSubTurma
			cSubTurAtu := TRB->SUBTUR
		else
			cSubTurAtu := ""
		endif
	end

//	@ ++li,000 PSAY STR0026 + Transform( nTotAulas, "999" )	//"Total de Aulas: "

	@ ++li,000 PSAY __PrtThinLine()	

end

If lImp
	li+=3
	@ ++li,000 PSAY STR0007 //"DATA: ____/____/____         PROFESSOR(A): ____________________________________                    COORDENADOR(A): ____________________________________                    DIRETOR(A): ____________________________________"
EndIf	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GetAulas ³ Autor ³ Rafael Rodrigues      ³ Data ³ 29/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR260                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetAulas( cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, dData1, dData2, cSubTurma )
local aRet		:= {}
local aAulas	:= {}
local aDayOff	:= {}
local nDia		:= 0
local nAula		:= 0
local dAula		:= dData1 - 1
local aAreaJBL	:= JBL->( GetArea() )

Default cSubTurma := " "

JAR->( dbSetOrder(1) )
JAR->( dbSeek( xFilial("JAR")+cCodCur+cPerLet+cHabilitacao ) )

JBV->( dbSetOrder(1) )
JBV->( dbSeek(xFilial("JBV")+JAR->JAR_CALACA) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array aDayOut com os feriados do calendario academico em uso.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
while JBV->( !eof() ) .and. JBV->( JBV_FILIAL+JBV_COD ) == xFilial("JBV")+JAR->JAR_CALACA
	aAdd( aDayOff, { JBV->JBV_DTINI, JBV->JBV_DTFIM } )
	JBV->( dbSkip() )
end

JD2->( dbSetOrder(3) )	//JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_TURMA+JD2_DIASEM+JD2_ITEM...
JBL->( dbSetOrder(4) ) //JBL_FILIAL+JBL_CODDIS+JBL_CODCUR+JBL_PERLET+JBL_TURMA
JBL->( dbSeek( xFilial("JBL")+cDiscip+cCodCur+cPerLet+cHabilitacao+cTurma ) )

while JBL->( !eof() ) .and. JBL->( JBL_FILIAL+JBL_CODDIS+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA ) == xFilial("JBL")+cDiscip+cCodCur+cPerLet+cHabilitacao+cTurma

	if !Empty(cSubTurma)
		if cSubTurma <> JBL->JBL_SUBTUR
			JBL->( dbSkip() )
			loop
		endif
	endif

	if JD2->( dbSeek( xFilial("JD2")+JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM ) ) )
		while JD2->( !eof() ) .and. JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM ) == xFilial("JD2")+JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM )
			aAdd( aRet, { 0, JD2->JD2_DATA } )
			JD2->( dbSkip() )
		end
	else
		aAdd( aAulas, Val( JBL->JBL_DIASEM ) )
	endif
	JBL->( dbSkip() )
end

while .T.

	dAula := ProxAula( dAula, aAulas, aDayOff, @nAula )
	
	if !Empty( dAula ) .and. dAula <= dData2
		aAdd( aRet, { 0, dAula } )
	else
		exit
	endif

end

aRet := aSort( aRet,,, {|x,y| x[2] < y[2]} )
aRet := aEval( aRet, {|x| x[1] := ++nDia} )

JBL->( RestArea( aAreaJBL ) )
Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ProxAula    ³ Autor ³ Rafael Rodrigues    ³ Data ³ 08/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica qual a data da proxima aula, de acordo com a data   ³±±
±±³          ³ o array de aulas semanais e o array de feriados passados nos ³±±
±±³          ³ parametros.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProxAula( dAula, aAulas, aDayOff, nAula )
local dRet	:= ctod( space(8) )
local i		:= 0
local nProx	:= 0
local lVira	:= .F.

if Empty( aAulas )
	Return dRet
endif

while .T.

	lVira := nAula > len(aAulas)
	nAula := if( nAula > len(aAulas), 1, nAula )
	nProx := if( nAula == len(aAulas), 1, nAula + 1 )

	if nAula > 0
		dRet := dAula
		while dow( dRet ) <> aAulas[nAula]
			dRet++
		end
	else
		dRet := dAula + 365
		nAula++

		for i := 1 to len( aAulas )
			if Dow( dAula ) > aAulas[i]
				dRet := if( dAula + ( 7 - ( Dow( dAula ) - aAulas[i] ) ) > dRet, dRet, dAula + ( 7 - ( Dow( dAula ) - aAulas[i] ) ) )
			else
				dRet := if( dAula + ( aAulas[i] - Dow( dAula ) ) > dRet, dRet, dAula + ( aAulas[i] - Dow( dAula ) ) )
			endif
		next i
	endif
	
	nAula++

	// trata a virada da semana
	dRet := if( dRet == dAula .and. lVira, dRet + 7, dRet )
	
	// Verifica se eh feriado, e finaliza o laco se for dia valido.
	if aScan( aDayOff, {|x| dRet >= x[1] .and. dRet <= x[2]} ) == 0
		exit
	else
		dAula := dRet
	endif

end

Return dRet
