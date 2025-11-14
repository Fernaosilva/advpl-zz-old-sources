#Include "PROTHEUS.CH"
#INCLUDE "GPER710.CH"
#DEFINE   nColMax	3050
#DEFINE   nLinMax  2900

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER710    ºAutor   ³Erika Kanamori      º Data  ³  03/19/08     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Geração da Planilla de Aportes AFP´s                             º±±
±±º          ³                                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                              º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS      ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Luciana     |03/08/09|18153/2009 |Ajuste no Relatorio Aportes AFP para      |±±
±±|            |        |           |considerar os dias proporcionais em caso  |±±
±±|            |        |           |admissao e demissao no mes que esta sendo |±±
±±|            |        |           |gerado o relatorio                        |±±
±±|Luciana     |21/09/09|22681/2009 |Tratamento para considerar os dias propor-|±±
±±|            |        |           |cionais em caso de faltas sem justificati-|±±
±±|            |        |           |vas.                                      |±±
±±|Luciana     |04/12/09|28462/2009 |Tratamento para considerar os dias propor-|±±
±±|            |        |           |cionais baseados no campo R9_Desc da tabe-|±±
±±|            |        |           |la SR9 nos casos de admissao e demissao.  |±±
±±|Alex        |29/12/09|30658/2009 |Adaptação para a Gestão corporativa       |±±
±±|            |        |           |respeitar o grupo de campos de filiais.   |±±
±±|L.Trombini  |20/06/11|006600/2011|Inclusao e ajustes de colunas de acordo   |±±
±±|            |        |           |com o novo layout do relatorio            |±±
±±|Claudinei S.|09/01/12|022252/2011|Ajuste para a padronização da impressão em|±±
±±|            |        |     TDPBYP|paisagem e do cabeçalho em Ano/Mes/Dia.   |±±
±±|Claudinei S.|31/10/12|027383/2012|Ajuste nas colunas 21,22,23 e 24 conforme |±±
±±|            |        |     TG2014|leiaute.                                  |±±
±±|M.Silveira  |19/02/13|     TGJFA1|Ajustes p/disponibilizar os campos NUA/CUA|±±
±±|            |        |           |EXT e DEPTO que sao exigidos por lei.     |±±
±±³            ³        ³           ³                                          ³±±
±±³Jonathan Glz³06/05/15³ PCREQ-4256³Se elimina la funcion AjustaSX1T,la cual  ³±±
±±³            ³        ³           ³realiza la modificacion aldiccionario de  ³±±
±±³            ³        ³           ³datos(SX1) por motivo de adecuacion  nueva³±±
±±³            ³        ³           ³estructura de SXs para version 12         ³±±
±±³            ³        ³           ³Se cambia grupo de preguntas a GPR710A    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GPER710()

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Locais (Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Local cDesc1 		:= STR0024		//"Planilla de Aportes AFP´s"
Local cDesc2 		:= STR0002		//"Se imprimira de acuerdo con los parametros solicitados por el usuario."
Local cDesc3 		:= STR0003		//"Obs.: Debe imprimirse un Formulario Mensual para cada Filial."
Local cString		:= "SRA"        // alias do arquivo principal (Base)
Local aOrd      	:= {STR0004,STR0005,STR0006}		//"Sucursal + Matricula"###"Sucursal + C. Costo"###"Sucural + Nombre"


/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Private(Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private nomeprog	:= "GPER710"
Private aReturn 	:={ , 1,, 2, 2, 1,"",1 }
Private nLastKey 	:= 0
Private cPerg   	:= "GPR710A"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis Utilizadas na funcao IMPR                          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private Titulo	    := STR0024		//"Planilla de Aportes AFP´s"
Private nTamanho    := "G"
Private nTipo		:= 1
Private cFilialDe   := ""
Private cFilialAte  := ""
Private cMes 		:= ""
Private cAno		:= ""
Private cMatDe      := ""
Private cMatAte     := ""
Private cCustoDe    := ""
Private cCustoAte   := ""
Private cNomeDe     := ""
Private cNomeAte    := ""
Private cSit        := ""
Private cCat        := ""
Private nQtdDias	:= 0
Private oPrint

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objetos para Impressao Grafica - Declaracao das Fontes Utilizadas.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private  oFont06, oFont07, oFont08, oFont10, oFont12n

oFont06 := TFont():New("Courier New",6.5,6.6,,.F.,,,,.T.,.F.)
oFont07	:= TFont():New("Courier New",07,07,,.F.,,,,.T.,.F.)
oFont08 := TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)
oFont10 := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
oFont12n:= TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)     //Negrito//

pergunte("GPR710A",.F.)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Envia controle para a funcao SETPRINT                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="GPER710"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                         ³
³ mv_par01        //  Tipo de Relatorio(AFP Prevision ou Futuro³
³ mv_par02        //  Filial De						           ³
³ mv_par03        //  Filial Ate					           ³
³ mv_par04        //  Mes/Ano Competencia Inicial?             |
³ mv_par05        //  Matricula De                             ³
³ mv_par06        //  Matricula Ate                            ³
³ mv_par07        //  Centro de Custo De                       ³
³ mv_par08        //  Centro de Custo Ate                      ³
³ mv_par09        //  Nome De                                  ³
³ mv_par10        //  Nome Ate                                 ³
³ mv_par11        //  Situações a imp?                         ³
³ mv_par12        //  Categorias a imp?                        ³
³ mv_par13        //  Quantidade de dias cotados?              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
nOrdem   := aReturn[8]

nTipo 		:= mv_par01
cFilialDe 	:= mv_par02
cFilialAte  := mv_par03
cMes	 	:= Left(mv_par04,02)
cAno		:= Right(mv_par04,04)
cMatDe		:= mv_par05
cMatAte     := mv_par06
cCustoDe    := mv_par07
cCustoAte   := mv_par08
cNomeDe     := mv_par09
cNomeAte    := mv_par10
cSit        := mv_par11
cCat        := mv_par12
cMesAno		:= mv_par04



	//-- Objeto para impressao grafica
	oPrint 	:= TMSPrinter():New( If(nTipo=1, STR0022, STR0021) ) //"Planilla de Aportes AFP´s Previsión"
										                          //ou "Planilla de Aportes AFP´s Futuro de Bolivia"
	oPrint:SetLandscape()


Titulo := If(nTipo=1, STR0022, STR0021)//"Planilla de Aportes AFP´s Previsión"
					        //ou "Planilla de Aportes AFP´s Futuro de Bolivia"

RptStatus({|lEnd| IMPFUT(@lEnd,wnRel,cString,.F. )},Capital(Titulo))

	oPrint:Preview()  							// Visualiza impressao grafica antes de imprimir

Return





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMPFUT    ºAutor  ³Erika Kanamori      º Data ³  03/19/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function IMPFUT(lEnd,wnRel,cString )

Local cAcessaSRA	:= &( " { || " + ChkRH( "GPERFUT" , "SRA" , "2" ) + " } " )
Local cInicio		:= ""
Local cFim 			:= ""
Local nSavRec
Local nSavOrdem
Local nLin  		:= 380
Local aInfo 		:= {}
Local aPerAberto 	:= {}
Local aPerFechado	:= {}
Local aPerTodos		:= {}
Local aCodFol		:= {}
Local cFilAnt 		:= ""
Local cFilAux
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis para controle em ambientes TOP.                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cAlias   	:= ""
Local cQuery
Local aStruct  	:= {}
Local lQuery  	:= .F.
Local lJubilac	:= .F.
Local lMaior	:= .F.
lOCAL lVerba	:= .F.
Local cQryOrd 	:= ""
Local cCateg  	:= ""
Local cSitu   	:= ""
Local nAux
Local cPeriodos
Local nDiasProp := 0
Local nDias 	:= 0
Local nTotDias	:= 0
Local dAdmissa	:= ""
Local dDemissa	:= ""
Local cAliasSR9 := "QSR9"
Private cQrySRA := "SRA"
Private cQrySRD	:= "SRD"

//Private nBaseCot	:= 0 Mudança de Layout gravado por coluna
//Private nTotBaseCot := 0  Mudança de Layout gravado por coluna

//variaveis para impressão
Private nFunc 		:= 0
Private cIRLS 		:= ""
Private cFechNovedad:= ""
Private cTipoCI		:= ""
Private cNumNua		:= ""
Private nVCol21     := 0
Private nVCol22     := 0
Private nVCol23     := 0
Private nVCol24     := 0
Private nVCol25     := 0
Private nVCol26     := 0
Private nVCol27     := 0
Private nVCol28     := 0
Private nCol21Tot   := 0
Private nCol22Tot   := 0
Private nCol23Tot   := 0
Private nCol24Tot   := 0
Private nCol25Tot   := 0
Private nCol26Tot   := 0
Private nCol27Tot   := 0
Private nCol28Tot   := 0
Private	lReg		:= .F.
Private aSR9    	:= {}  // Centro de Custo

//Inicializa o mnemonico que ira armazenar as verbas de faltas a serem consideradas no tratamento.
SetMnemonicos(NIL,NIL,.T.,"P_DESCFALT")


#IFDEF TOP
	lQuery := .T.
#ELSE
    cQrySRA:= "SRA"
	dbSelectArea("SRA")
	nSavRec   := RecNo()
	nSavOrdem := IndexOrd()
#ENDIF

If nOrdem == 1
	If lQuery
		cQueryOrd := "RA_FILIAL, RA_MAT"
	Else
		dbSetOrder(1)
		SRA->( dbSeek( cFilialDe + cMatDe, .T. ) )
	Endif
	cInicio  := "(cQrySRA)->RA_FILIAL + (cQrySRA)->RA_MAT"
	cFim     := cFilialAte + cMatAte
Else
	If nOrdem == 2
		If lQuery
			cQueryOrd := "RA_FILIAL, RA_CC, RA_MAT"
		Else
			dbSetOrder(2)
			SRA->( dbSeek( cFilialDe + cCustoDe + cMatDe, .T. ) )
		Endif
		cInicio  := "(cQrySRA)->RA_FILIAL + (cQrySRA)->RA_CC + (cQrySRA)->RA_MAT"
		cFim     := cFilialAte + cCustoAte + cMatAte
	Elseif nOrdem == 3
		If lQuery
			cQueryOrd := "RA_FILIAL + RA_NOME + RA_MAT"
		Else
			dbSetOrder(3)
			SRA->( dbSeek( cFilialDe + cNomeDe + cMatDe, .T.) )
		Endif
		cInicio	:= "(cQrySRA)->RA_FILIAL + (cQrySRA)->RA_NOME + (cQrySRA)->RA_MAT"
		cFim	:= cFilialAte + cNomeAte + cMatAte
	Endif
Endif

If lQuery
	//Filtra do SRA: filial, matricula de/ate, centro de custo de/ate, categoria e situacoes
	cAlias := "SRA"
	cQrySRA := "QSRA"

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Buscar Situacao e Categoria em formato para SQL              ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cSitu   := "("
	For nAux := 1 To (Len( cSit )-1)
		cSitu += "'" + Substr( cSit, nAux, 1) + "',"
	Next nAux
	cSitu 	+= "'" + Substr( cSit, len(cSit)-1, 1) + "')"

	cCateg   := "("
	For nAux := 1 To (Len( cCat )-1)
		cCateg += "'" + Substr( cCat, nAux, 1) + "',"
	Next nAux
	cCateg	+= "'" + Substr( cCat, len(cCat)-1, 1) + "')"

	//montagem da query
	cQuery := "SELECT "
 	cQuery += " RA_FILIAL, RA_MAT, RA_PRISOBR, RA_SECSOBR, RA_PRINOME, RA_SECNOME, RA_NOME, RA_RG, RA_TIPODOC, RA_NRNUA, RA_NATURAL,"
 	cQuery += " RA_ADMISSA, RA_DEMISSA, RA_NASC, RA_TPAFP, RA_AFPOPC, RA_HRSMES, RA_CATFUNC, RA_JUBILAC, RA_TPSEGUR, RA_APELIDO"
	cQuery += " FROM " + RetSqlName(cAlias)
	cQuery += " WHERE "
	cQuery += " RA_FILIAL BETWEEN '" + cFilialDe + "' AND '" + cFilialAte + "'"
	cQuery += "  AND "
	cQuery += " RA_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'"
	cQuery += "  AND "
	cQuery += " RA_NOME BETWEEN '" + cNomeDe + "' AND '" + cNomeAte + "'"
	cQuery += "  AND "
	cQuery += " RA_CC BETWEEN '" + cCustoDe + "' AND '" + cCustoAte + "'"
	cQuery += "  AND "
	cQuery += " RA_TPAFP = '" + If(nTipo = 1, "1", "2") + "'"
	cQuery += "  AND "
	cQuery += " RA_SITFOLH IN " + cSitu
	cQuery += "  AND "
	cQuery += " RA_CATFUNC IN " + cCateg
	cQuery += " AND "
	cQuery += " D_E_L_E_T_ <> '*'
	cQuery += " ORDER BY " + cQueryOrd

	cQuery := ChangeQuery(cQuery)
	aStruct := (cAlias)->(dbStruct())

	If  MsOpenDbf(.T.,"TOPCONN",TcGenQry(, ,cQuery),cQrySRA,.T.,.T.)
		For nAux := 1 To Len(aStruct)
			If ( aStruct[nAux][2] <> "C" )
				TcSetField(cQrySRA,aStruct[nAux][1],aStruct[nAux][2],aStruct[nAux][3],aStruct[nAux][4])
			EndIf
		Next nAux                                   '
	Endif

	dbSelectArea(cQrySRA)
	(cQrySRA)->(dbGoTop())
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Regua de Processamento                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cQrySRA)->( SetRegua(RecCount()) )
	SetPrc(0,0)



While (cQrySRA)->( !Eof() .And. &cInicio <= cFim )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua de Processamento                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncRegua()

	If lEnd
		@Prow()+1,0 PSAY cCancel
		Exit
	Endif

	cFil	:= (cQrySRA)->RA_FILIAL
	cMat	:= (cQrySRA)->RA_MAT
	dAdmissa :=(cQrySRA)->RA_ADMISSA
	dDemissa :=(cQrySRA)->RA_DEMISSA

	If cFilAnt <> (cQrySRA)->RA_FILIAL       //se a filial eh diferente da q acabou de imprimir, imprime rodape e
		If nLin <> 0380                            // seta nLinha para imprimir as informacoes em uma nova folha
		   	ImpRodape(@nLin)
			nLin := 0380
		Endif

		//carrega periodo da competencia selecionada
		cFilAux:= (cQrySRA)->RA_FILIAL
		fRetPerComp( cMes , cAno , , , , @aPerAberto , @aPerFechado , @aPerTodos )
		If len(aPerFechado) < 1
			cFilAux:= Space(FwGetTamFilial)
			fRetPerComp( cMes , cAno , cFilAux , , , @aPerAberto , @aPerFechado , @aPerTodos )
		Endif
		If len(aPerFechado) < 1        //Relatório só pode contemplar periodos fechados
			Return
		Endif

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Carrega Variaveis Codigos Da Folha                           ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If !fP_CodFol(@aCodFol,(cQrySRA)->RA_FILIAL)
			Return
		Endif

//		nTotBaseCot := 0
		nCol21Tot   :=0
		nCol22Tot   :=0
		nCol23Tot   :=0
		nCol24Tot   :=0
		nCol25Tot   :=0
		nCol26Tot   :=0
		nCol27Tot   :=0
		nCol28Tot   :=0
		nFunc:= 0
		cFilAnt := (cQrySRA)->RA_FILIAL

	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste Parametrizacao do Intervalo de Impressao            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !lQuery .And. ((SRA->RA_MAT < cMatDe)   .Or. (SRA->RA_MAT > cMatAte)    .Or. ;
		(SRA->RA_CC  < cCustoDe) .Or. (SRA->RA_CC  > cCustoAte)  .Or. ;
		(SRA->RA_NOME < cNomeDe) .Or. (SRA->RA_NOME > cNomeAte)  .Or. ;
		!(SRA->RA_CATFUNC $ cCat) .Or. !(SRA->RA_SITFOLH $ cSit))
			SRA->(dbSkip(1))
			Loop
	EndIf

		//-- Buscar a maior data dos registros para retornar os registros
		cDelet := Iif(TcSrvType() != "AS/400", "%D_E_L_E_T_ = ' '%", "%@DELETED@ = ' '%" )
		BeginSql ALIAS cAliasSR9
			SELECT R9_FILIAL, R9_MAT, R9_CAMPO, R9_DESC
			FROM %table:SR9%
			WHERE R9_FILIAL = %exp:cFil%
			  AND R9_MAT = %exp:cMat%
			  AND ( R9_CAMPO = 'RA_ADMISSA' OR R9_CAMPO = 'RA_DEMISSA')
			  AND %exp:cDelet%

		EndSql

   		aSR9 := {}
		While (cAliasSR9)-> (!EOF())
			rFil	:= (cAliasSR9)->R9_FILIAL
			rMat	:= (cAliasSR9)->R9_MAT
			dCampo	:= (cAliasSR9)->R9_CAMPO
   		 	dData	:= cTod(Substr((cAliasSR9)->R9_DESC,1,2)+"/"+Substr((cAliasSR9)->R9_DESC,4,2)+"/"+Substr((cAliasSR9)->R9_DESC,7,4))



	    	Aadd (aSR9,{rFil,rMat,dCampo,dData})

		(cAliasSR9)-> (dbSkip())
		Enddo
		(cAliasSR9)->(DbCloseArea())

		For nAux = 1 to Len(aSR9)
   			If MesAno(aSR9[nAux][4]) == cAno+cMes
				If aSR9[nAux][3] == "RA_ADMISSA"
					dAdmissa := aSR9[nAux][4]
				Endif
				If aSR9[nAux][3] == "RA_DEMISSA"
					dDemissa := aSR9[nAux][4]
				Endif
           	Endif
   		Next nAux


	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Consiste Filiais e Acessos                                             ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF !( (cQrySRA)->RA_FILIAL $ fValidFil() ) .or. !Eval( cAcessaSRA )
		dbSelectArea(cQrySRA)
		(cQrySRA)->( dbSkip() )
   		Loop
	Endif

	//zera variaveis para cada funcionario
//		nBaseCot	:= 0
		nDiasProp	:= 0
		nTotDias	:= 0
		nVCol21     := 0
		nVCol22     := 0
		nVCol23     := 0
		nVCol24     := 0
		nVCol25     := 0
		nVCol26     := 0
		nVCol27     := 0
		nVCol28     := 0

	//quantidade de dias padrao para todos os funcionarios
   		nQtdDias:= 30


	If lQuery
		cAlias := "SRD"
		cQrySRD := "QSRD"

		//busca periodos para formato Query
		cPeriodos   := "("
		For nAux:= 1 to (len(aPerFechado)-1)
			cPeriodos += "'" + aPerFechado[nAux][1] + "',"
		Next nAux
		cPeriodos += "'" + aPerFechado[len(aPerFechado)][1]+"')"

		//montagem da query
		cQuery := "SELECT "
		cQuery += " RD_FILIAL, RD_MAT, RD_PROCES, RD_ROTEIR, RD_PERIODO, RD_SEMANA, RD_HORAS, RD_VALOR, RD_PD, RD_TIPO1 "
		cQuery += " FROM " + RetSqlName(cAlias)
		cQuery += " WHERE "
		cQuery += " RD_FILIAL = '" + cFilAnt + "'"
		cQuery += " AND "
		cQuery += " RD_MAT ='" + (cQrySRA)->RA_MAT + "'"
		cQuery += " AND "
		cQuery += " RD_PERIODO IN " + cPeriodos
		cQuery += " AND "
		cQuery += " D_E_L_E_T_ <> '*'
		cQuery += " ORDER BY RD_FILIAL, RD_MAT, RD_PROCES, RD_ROTEIR, RD_PERIODO, RD_SEMANA"

		cQuery := ChangeQuery(cQuery)
		aStruct := (cAlias)->(dbStruct())
		If  MsOpenDbf(.T.,"TOPCONN",TcGenQry(, ,cQuery),cQrySRD,.T.,.T.)
			For nAux := 1 To Len(aStruct)
				If ( aStruct[nAux][2] <> "C" )
					TcSetField(cQrySRD,aStruct[nAux][1],aStruct[nAux][2],aStruct[nAux][3],aStruct[nAux][4])
				EndIf
			Next nAux
		Endif
	Else
		dbSelectArea(cQrySRD)
		dbSetOrder(5)
	Endif

	nIdade := 0
	For nAux:=1 to Len(aPerFechado)
		(cQrySRD)->(dbGoTop())
		If !lQuery
			dbSeek((cQrySRA)->(RA_FILIAL+RA_MAT)+ aPerFechado[nAux][7])
		Else
			While (cQrySRD)->(!Eof()) .And. !((cQrySRA)->(RA_FILIAL+RA_MAT)+aPerFechado[nAux][7]== (cQrySRD)->(RD_FILIAL+RD_MAT+RD_PROCES))
		   		(cQrySRD)->(dbSkip())
			End
		Endif
		nIdade:= Calc_Idade( aPerFechado[len(aPerfechado)][6] , (cQrySRA)->RA_NASC )
		While (cQrySRD)->(!Eof()) .And.  (cQrySRA)->(RA_FILIAL+RA_MAT)+aPerFechado[nAux][7]== (cQrySRD)->(RD_FILIAL+RD_MAT+RD_PROCES)

		  /*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Contribuinte de APF o campo RA_APFOPC=1 e obrigatorio, nao sendo aposentado a opcao 2 tambem se torna   ³
			³obrigatoria, aposentado e <65 anos o valor vai para a coluna 24 sendo >=65 anos vai para a coluna 23    ³
			³caso nao seja aposentado e >=65 anos vai para a coluna 22 sendo <65 vai para a coluna 21                ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			lJubilac := (cQrySRA)->RA_JUBILAC == "1"
			lMaior := nIdade >= 65
			lVerba := (cQrySRD)->RD_PD == aCodFol[731,1]

		    If lVerba
				If lJubilac .AND. "1" $ (cQrySRA)->RA_AFPOPC
					If !lMaior
						nVCol23 := (cQrySRD)->RD_VALOR
						lReg	:= .T.
					Elseif lMaior
						nVCol24 := (cQrySRD)->RD_VALOR
						lReg	:= .T.
			        EndIF
			    ElseiF !lJubilac .AND. "2" $ (cQrySRA)->RA_AFPOPC
					If !lMaior
						nVCol21 := (cQrySRD)->RD_VALOR
						lReg	:= .T.
					Elseif lMaior
						nVCol22 := (cQrySRD)->RD_VALOR
						lReg	:= .T.
					EndIf
				EndIf
			EndIf

			If(cQrySRD)->RD_PD == aCodFol[1112,1] .or. (cQrySRD)->RD_PD == aCodFol[1113,1] //armazena a verba de Contribuicao Adicional
					nVCol25 := (cQrySRD)->RD_VALOR
					lReg	:= .T.
			Endif

			If(cQrySRD)->RD_PD == aCodFol[0737,1]       // armazena Vivienda
					nVCol26 := (cQrySRD)->RD_VALOR
					lReg	:= .T.
			Endif
			If(cQrySRD)->RD_PD == aCodFol[1227,1]  .and. (cQrySRA)->RA_TPSEGUR == "E"     // armazena Fondo Solidario
					nVCol27 := (cQrySRD)->RD_VALOR
					lReg	:= .T.
			Endif
			If(cQrySRD)->RD_PD == aCodFol[1227,1]  .and. (cQrySRA)->RA_TPSEGUR <> "E"     // armazena Fondo Solidario MINEROS
					nVCol28 := (cQrySRD)->RD_VALOR
					lReg	:= .T.
			Endif
			If  Month(dAdmissa) == Val(cMes) .OR. Month(dDemissa)== Val(cMes)  .And. Year(dAdmissa) == Val(cAno) .Or. Year(dDemissa) == Val(cAno)
				If (cQrySRD)->RD_PD == aCodFol[0031,1]   //=Tratamento para mensalistas admissao
					nDiasProp := (cQrySRD)->RD_HORAS
				Elseif (cQrySRD)->RD_PD == aCodFol[0032,1] //=Tratamento para horistas admissao
					nDias:= (cQrySRA)->RA_HRSMES / 30
					nDiasProp := (cQrySRD)->RD_HORAS / nDias
				Elseif (cQrySRD)->RD_PD == aCodFol[0048,1] //=Tratamento para mensalistas e horistas na rescisao
					nDiasProp := (cQrySRD)->RD_HORAS
				Elseif (cQrySRD)->RD_PD == aCodFol[0165,1] .OR. (cQrySRA)->RA_CATFUNC == "C"  //=Tratamento para comissionados admissao e rescisao
					If Month(dAdmissa) == Val(cMes)
						nDiasProp := ( f_UltDia(aPerFechado[nAux][6]) -  Day(dAdmissa) + 1 )
					Else
						nDiasProp := Day( dDemissa )
					Endif
				Endif
			Endif
			//Verifica se a verba esta contida no mnemonico que armazena as verbas de Falta
			If (cQrySRD)->RD_PD $ P_DESCFALT
				If  (cQrySRD)->RD_TIPO1 $ "VD"
					nTotDias :=  (cQrySRD)->RD_HORAS
					nQtdDias := 30 - nTotDias
				Else
					nDias:= (cQrySRA)->RA_HRSMES / 30
					nTotDias := ((cQrySRD)->RD_HORAS / nDias )
					nQtdDias := 30 - nTotDias
				Endif
				If nDiasProp > 0
					nQtdDias := nDiasProp - nTotDias
				Endif
			Endif
			(cQrySRD)->(dbSkip())
		End
	Next nAux
	(cQrySRD)->(dbCloseArea())

	If lReg
		nFunc+=1
		nCol21Tot +=  nVCol21
		nCol22Tot +=  nVCol22
		nCol23Tot +=  nVCol23
		nCol24Tot +=  nVCol24
		nCol25Tot +=  nVCol25
		nCol26Tot +=  nVCol26
		nCol27Tot +=  nVCol27
		nCol28Tot +=  nVCol28

		cTipoCI := If( Empty((cQrySRA)->RA_TIPODOC) .Or. (cQrySRA)->RA_TIPODOC=="1", "CI", "PAS" )
		cNumNua := (cQrySRA)->RA_NRNUA

	  	//Funcionarios admitidos e demitidos no Mes/Ano de referencia
	 	If ( Month(dDemissa)== Val(cMes) .And.  Year(dDemissa) == Val(cAno) ) .And. ( Month(dAdmissa) == Val(cMes) .And. Year(dAdmissa) == Val(cAno) )
			cIRLS:= "R"
			cFechNovedad:= DtoC(dDemissa)
			nQtdDias := nDiasProp
		//Funcionarios admitidos no Mes/Ano de referencia
		ElseIf Month(dAdmissa) == Val(cMes) .And. Year(dAdmissa) == Val(cAno)
			cIRLS := "I"
		   	cFechNovedad:= DtoC(dAdmissa)
			nQtdDias := nDiasProp
		//Funcionarios demitidos no Mes/Ano de referencia
		Elseif Month(dDemissa)== Val(cMes) .And.  Year(dDemissa) == Val(cAno)
			cIRLS:= "R"
			cFechNovedad:= DtoC(dDemissa)
			nQtdDias := nDiasProp
		Else
			cIRLS := ""
			cFechNovedad:= ""
		Endif


		//controle de impressao
		If nLin == 0380
			ImpCabec()
		Endif

		ImpInfFunc(@nLin)
		nLin+= 30
		lReg:= .F.

		If nLin > 2800
			ImpRodape(@nLin)
			nLin := 0380
		Endif
	Endif

	(cQrySRA)->(dbSkip())
End

If nLin <> 0380
	ImpRodape(@nLin)
Endif

If !lQuery
	dbSelectArea("SRA")
	dbSetOrder(nSavOrdem)
	dbGoTo(nSavRec)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o alias padrao                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQuery
	If Select(cQrySRA) > 0
		(cQrySRA)->(dbCloseArea())
	Endif
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpCabec  ºAutor  ³Erika Kanamori      º Data ³  03/19/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpCabec()
oPrint:say ( 0075, 1400, If(nTipo=1,STR0023,STR0001), oFont12n)    //"PLANILLA DE APORTES AFP´s FUTURO DE BOLIVIA" ou "PLANILLA DE APORTES AFP´S PREVISIÓN"
oPrint:say ( 0130, 1700, MesExtenso(cMes)+"/"+cAno, oFont10)
oPrint:say ( 0175, 1500, STR0007+ (cAno+"/"+cMes+"/"+Transform(f_UltDia(CtoD("01/"+cMes+"/"+cAno)),"99")), oFont10) //"GESTION/MES/DIA : "

oPrint:say ( 0250, 0020, Replicate("-",155), oFont10)

oPrint:say ( 0310, 0020, STR0008, 	oFont07)	//"ITEM"
oPrint:say ( 0310, 0100, STR0009, 	oFont07)	//"TIPO"
oPrint:say ( 0310, 0180, STR0010,	oFont07)	//"NUMERO"
oPrint:say ( 0310, 0300, "EXT.",	oFont07)	//"NUA/CUA"
oPrint:say ( 0310, 0370, "NUA/CUA", oFont07)	//"NUA/CUA"

oPrint:say ( 0295, 0550, STR0036, 	oFont07)	//"NOME PATERNO"
oPrint:say ( 0325, 0550, STR0011, 	oFont07)	//"NOME PATERNO"
oPrint:say ( 0295, 0710, STR0036, 	oFont07)	//"NOME MATERNO"
oPrint:say ( 0325, 0710, STR0012, 	oFont07)	//"NOME MATERNO"
oPrint:say ( 0295, 0870, "APELL.", 	oFont07)	//"APELLIDO CASADA"
oPrint:say ( 0325, 0870, "CASADA", 	oFont07)	//"APELLIDO CASADA"

oPrint:say ( 0295, 1030, "PRIM.", 	oFont07)	//"PRIMER NOMBRE"
oPrint:say ( 0325, 1030, "NOMBRE",	oFont07)	//"PRIMER NOMBRE"

oPrint:say ( 0295, 1190, "SEGUN.", 	oFont07)	//"SEGUNDO NOMBRE"
oPrint:say ( 0325, 1190, "NOMBRE", 	oFont07)	//"SEGUNDO NOMBRE"

oPrint:say ( 0310, 1370, "DEPART.",	oFont07)	//"DEPARTAMENTO"
oPrint:say ( 0295, 1510, "I/R", 	oFont07)	//"NOVEDAD I/R/L/S"
oPrint:say ( 0325, 1510, "L/S", 	oFont07)	//"NOVEDAD I/R/L/S"

oPrint:say ( 0295, 1610, STR0015, 	oFont07)	//"FECH-NOVEDAD"
oPrint:say ( 0325, 1610, STR0037, 	oFont07)	//"FECH-NOVEDAD"
oPrint:say ( 0295, 1770, STR0016, 	oFont07)	//"DIAS-COT"
oPrint:say ( 0325, 1770, STR0038, 	oFont07)	//"DIAS-COT"

oPrint:say ( 0295, 1880, "TIPO", 	oFont07)	//"TIPO ASEGURADO"
oPrint:say ( 0325, 1880, "ASEG.", 	oFont07)	//"TIPO ASEGURADO"

oPrint:say ( 0295, 1990, "TOTAL", 	oFont07) 	//"TOTAL GANADO(21)"
oPrint:say ( 0325, 1990, STR0025, 	oFont07) 	//"TOTAL GANADO(21)"
oPrint:say ( 0295, 2160, "TOTAL", 	oFont07) 	//"TOTAL GANADO(22)"
oPrint:say ( 0325, 2160, STR0026, 	oFont07) 	//"TOTAL GANADO(22)"
oPrint:say ( 0295, 2330, "TOTAL", 	oFont07) 	//"TOTAL GANADO(23)"
oPrint:say ( 0325, 2330, STR0027, 	oFont07) 	//"TOTAL GANADO(23)"
oPrint:say ( 0295, 2500, "TOTAL", 	oFont07) 	//"TOTAL GANADO(24)"
oPrint:say ( 0325, 2500, STR0028, 	oFont07) 	//"TOTAL GANADO(24)"

oPrint:say ( 0295, 2670, "COTIZ", 	oFont07) 	//"COTIZACION ADICIONAL"
oPrint:say ( 0325, 2670, "ADIC.", 	oFont07) 	//"COTIZACION ADICIONAL"
oPrint:say ( 0295, 2850, STR0031, 	oFont07) 	//"FONDO"
oPrint:say ( 0325, 2850, STR0032, 	oFont07) 	//"VIVENDA"
oPrint:say ( 0295, 3010, STR0031, 	oFont07) 	//"FONDO"
oPrint:say ( 0325, 3010, STR0033, 	oFont07) 	//"SOLIDARIO"
oPrint:say ( 0295, 3170, STR0031, 	oFont07) 	//"FONDO"
oPrint:say ( 0325, 3170, STR0034, 	oFont07) 	//"SOLID.MAR"

oPrint:say ( 0350, 0020, Replicate("-",155), oFont10)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpInfFuncºAutor  ³Erika Kanamori      º Data ³  03/19/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpInfFunc(nLin)

Local cApelPat	:= SubStr((cQrySRA)->RA_PRISOBR,1,10)
Local cApelMat	:= SubStr((cQrySRA)->RA_SECSOBR,1,10)
Local cApelCas	:= SubStr((cQrySRA)->RA_APELIDO,1,10)
Local cPriNom	:= SubStr((cQrySRA)->RA_PRINOME,1,10)
Local cSegNom	:= SubStr((cQrySRA)->RA_SECNOME,1,10)

oPrint:say ( nLin, 0020, Transform(nFunc,"99999"),			oFont06)	//ITEM

oPrint:say ( nLin, 0100, cTipoCI,							oFont06)	//"TIPO"
oPrint:say ( nLin, 0160, (cQrySRA)->RA_RG,					oFont06)	//"NUMERO"
oPrint:say ( nLin, 0315, (cQrySRA)->RA_NATURAL,				oFont06)	//"EXT"
oPrint:say ( nLin, 0370, cNumNua,							oFont06)	//"NUA/CUA"

oPrint:say ( nLin, 0550, cApelPat,							oFont06)	//"APELLIDO PATERNO"
oPrint:say ( nLin, 0710, cApelMat,							oFont06)	//"APELLIDO MATERNO"
oPrint:say ( nLin, 0870, cApelCas,							oFont06)	//"APELLIDO DE CASADA"

oPrint:say ( nLin, 1030, cPriNom,							oFont06)	//"PRIMEIRO NOME"
oPrint:say ( nLin, 1190, cSegNom,							oFont06)	//"SEGUNDO NOME"
oPrint:say ( nLin, 1370, SubStr(SM0->M0_NOME,1,10), 		oFont06)	//"DEPARTAMENTO"

oPrint:say ( nLin, 1550, cIRLS,								oFont06)	//"I/R/L/S"
oPrint:say ( nLin, 1610, cFechNovedad,						oFont06)	//"FECH-NOVEDAD"
oPrint:say ( nLin, 1770, Transform(nQtdDias,"99"),			oFont06)	//"DIAS-COT"
oPrint:say ( nLin, 1880,(cQrySRA)->RA_TPSEGUR,				oFont06)	//"TP Segurado"

oPrint:say ( nLin, 1975, Transform(nVCol21, "999,999.99"),	oFont06)	//Total Ganado (21)
oPrint:say ( nLin, 2145, Transform(nVCol22, "999,999.99"), oFont06) 	//Total Ganado (22)
oPrint:say ( nLin, 2315, Transform(nVCol23, "999,999.99"), oFont06) 	//Total Ganado (23)
oPrint:say ( nLin, 2485, Transform(nVCol24, "999,999.99"), oFont06) 	//Total Ganado (24)
oPrint:say ( nLin, 2655, Transform(nVCol25, "999,999.99"), oFont06) 	//Cotizacion Adicional
oPrint:say ( nLin, 2825, Transform(nVCol26, "999,999.99"), oFont06) 	//Fondo Vivienda
oPrint:say ( nLin, 2995, Transform(nVCol27, "999,999.99"), oFont06) 	//Fondo Solidario
oPrint:say ( nLin, 3165, Transform(nVCol28, "999,999.99"), oFont06) 	//Fondo Solidario Mar

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpRodape ºAutor  ³Erika Kanamori      º Data ³  03/19/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpRodape(nLin)

oPrint:say ( nLin, 0050, STR0020+Transform(nFunc, "99999"), 		oFont08)	//"TOTAL GENERAL: "
oPrint:say ( nLin, 1935, Transform(nCol21Tot, "99,999,999.99"), 	oFont06)	//Total Ganado (21)
oPrint:say ( nLin, 2105, Transform(nCol22Tot, "99,999,999.99"), 	oFont06)	//Total Ganado (22)
oPrint:say ( nLin, 2275, Transform(nCol23Tot, "99,999,999.99"), 	oFont06)	//Total Ganado (23)
oPrint:say ( nLin, 2445, Transform(nCol24Tot, "99,999,999.99"), 	oFont06)	//Total Ganado (24)
oPrint:say ( nLin, 2615, Transform(nCol25Tot, "99,999,999.99"), 	oFont06)	//Total Cotizacion Adicional
oPrint:say ( nLin, 2785, Transform(nCol26Tot, "99,999,999.99"), 	oFont06)	//Total Fondo Vivienda
oPrint:say ( nLin, 2955, Transform(nCol27Tot, "99,999,999.99"), 	oFont06)	//Total Fondo Solidario
oPrint:say ( nLin, 3125, Transform(nCol28Tot, "99,999,999.99"), 	oFont06)	//Total Fondo Solidario MAR
oPrint:say ( nLin+50 , 0020, Replicate("-", 155), oFont10)

oPrint:Endpage()

Return
