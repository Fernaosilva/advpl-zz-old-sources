#INCLUDE "acar780.ch"
#INCLUDE "PROTHEUS.CH"



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR780   บ Autor ณ Fernando Salvatori บ Data ณ  02/12/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de professores que nao lancaram notas            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGER                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณFabiana Leณ10/01/06 --> Inclusao sub-turma   				          ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR780()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cDesc1         := STR0001 // //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 // //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003 // //"Relat๓rio de professores que nใo lan็aram notas"
Local titulo         := STR0003 // //"Relat๓rio de professores que nใo lan็aram notas"
Local nLin           := 80
Local Cabec1         := ""
Local Cabec2         := ""
Local aOrd 			 := {}
Local cPerg          := "ACR780"
Local cArqTmp 		 := ""
   
Private lExistJH3 := TCCanOpen(RetSqlName("JH3"))
Private lSubTurma := JBL->( FieldPos( "JBL_SUBTUR" ) > 0 )
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "ACAR780"
Private nTipo        := 15
Private aReturn      := { STR0004, 1, STR0005, 2, 2, 1, "", 1} //### //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ACAR780"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณParametrizacao:               ณ
//ณ                              ณ
//ณMV_PAR01 -> Unidade de        ณ
//ณMV_PAR02 -> Unidade ate       ณ
//ณMV_PAR03 -> Professor de      ณ
//ณMV_PAR04 -> Professor ate     ณ
//ณMV_PAR05 -> Avaliacao de      ณ
//ณMV_PAR06 -> Avaliacao ate     ณ
//ณMV_PAR07 -> Curso padrao de   ณ
//ณMV_PAR08 -> Curso padrao ate  ณ
//ณMV_PAR09 -> Periodo Letivo de ณ
//ณMV_PAR10 -> Periodo Letivo ateณ
//ณMV_PAR11 -> Turma de          ณ
//ณMV_PAR12 -> Turma ate         ณ
//ณMV_PAR13 -> Ano Letivo de     ณ
//ณMV_PAR14 -> Ano Letivo ate    ณ
//ณMV_PAR15 -> Periodo do ano de ณ
//ณMV_PAR16 -> Periodo do ano ateณ
//ณMV_PAR17 -> Disciplina de     ณ
//ณMV_PAR18 -> Disciplina ate    ณ
//ณMV_PAR19 -> Area de           ณ
//ณMV_PAR20 -> Area ate          ณ
//ณMV_PAR21 -> Turno de          ณ
//ณMV_PAR22 -> Turno ate         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := SetPrint("JBR",NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,"JBR")

If nLastKey == 27
	Return
Endif

nTipo := IIf(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. Tratamento dos dados                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Processa( {|| A780GerTmp(@cArqTmp) } )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Elimina o arquivo temporario e janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB")
dbCloseArea()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDepois de um dbCloseArea, nenhuma area fica ativa.                                       ณ
//ณEntao deixe uma tabela qualquer ativa para evitar problemas na entrada de outras rotinas.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("JA2")
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA780GerTmpบAutor  ณFernando Salvatori  บ Data ณ  03/12/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento dos dados do relatorio.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAR780                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A780GerTmp(cArqTmp)

Local cQuery    := ""			//Query do sistema

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ * Monta Query com os dados selecionados no parametro * 		 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT DISTINCT "
cQuery += "       JAH.JAH_UNIDAD UNIDADE, "
cQuery += "       JAH.JAH_DESC   CURSO, "
cQuery += "       JBL.JBL_PERLET PERLET, "
cQuery += "       JBL.JBL_HABILI HABILI, "
cQuery += "       JBL.JBL_TURMA  TURMA, "
cQuery += "       JBL.JBL_MATPRF MATPRF, "
cQuery += "       JAR.JAR_ANOLET ANOLET, "
cQuery += "       JAR.JAR_PERIOD PERIOD, "
cQuery += "       JBL.JBL_CODDIS CODDIS, "
cQuery += "       JBQ.JBQ_CODAVA CODAVA, "
cQuery += "       JBQ.JBQ_DESC   DESAVA, "
cQuery += "       JBQ.JBQ_CODCUR CODCUR, "
cQuery += "       JBQ.JBQ_TIPO   TIPOAVA, "
cQuery += "       JAE.JAE_DESC   DESCDISC, "
cQuery += "       JA3.JA3_DESLOC DESLOC, "

If lExistJH3
	cQuery += "  JH3.JH3_NOME   PROFESSOR, "
	cQuery += "  JH3.JH3_EMAIL  EMAIL, "
Else
	cQuery += "  SRA.RA_NOME    PROFESSOR, "
	cQuery += "  SRA.RA_EMAIL   EMAIL, "
EndIf

If lSubTurma
	cQuery += "   JBL.JBL_SUBTUR SUBTUR "
Else
	cQuery += "               '' SUBTUR "
EndIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Seleciona tabelas do sistema                           		 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery += "FROM "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAR")+" JAR, "
cQuery += RetSQLName("JBL")+" JBL, "
cQuery += RetSQLName("JAF")+" JAF, "
cQuery += RetSQLName("JBQ")+" JBQ, "
If lExistJH3
	cQuery += RetSQLName("JH3")+" JH3, "
Else
	cQuery += RetSQLName("SRA")+" SRA, "
EndIf
cQuery += RetSQLName("JAE")+" JAE, "
cQuery += RetSQLName("JA3")+" JA3, "
cQuery += RetSQLName("JAS")+" JAS "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta o Filtro dos parametros selecionados             		 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery += " WHERE JAH.JAH_FILIAL = '"+xFilial( "JAH" )+"' "
cQuery += "   AND JAF.JAF_FILIAL = '"+xFilial( "JAF" )+"' "
cQuery += "   AND JAR.JAR_FILIAL = '"+xFilial( "JAR" )+"' "
cQuery += "   AND JBL.JBL_FILIAL = '"+xFilial( "JBL" )+"' "
cQuery += "   AND JAE.JAE_FILIAL = '"+xFilial( "JAE" )+"' "
If lExistJH3
	cQuery +="AND JH3.JH3_FILIAL = '"+xFilial( "JH3" )+"' "
Else
	cQuery +="AND SRA.RA_FILIAL  = '"+xFilial( "SRA" )+"' "
EndIf
cQuery += "   AND JA3.JA3_FILIAL = '"+xFilial( "JA3" )+"' "
cQuery += "   AND JAS.JAS_FILIAL = '"+xFilial( "JAS" )+"' "
cQuery += "   AND JBQ.JBQ_FILIAL = '"+xFilial( "JBQ" )+"' "
cQuery += "   AND JAH.JAH_UNIDAD BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
cQuery += "   AND JBL.JBL_MATPRF BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
cQuery += "   AND JBQ_ITEM       BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
cQuery += "   AND JAF.JAF_COD    BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += "   AND JBQ_PERLET     BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
cQuery += "   AND JBL.JBL_TURMA  BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' "
cQuery += "   AND JAR.JAR_ANOLET BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' "
cQuery += "   AND JAR.JAR_PERIOD BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"' "
cQuery += "   AND JBL.JBL_CODDIS BETWEEN '"+MV_PAR17+"' AND '"+MV_PAR18+"' "
cQuery += "   AND JAF.JAF_AREA   BETWEEN '"+MV_PAR19+"' AND '"+MV_PAR20+"' "
cQuery += "   AND JAH.JAH_TURNO  BETWEEN '"+MV_PAR21+"' AND '"+MV_PAR22+"' "
cQuery += "   AND JAF.JAF_COD    = JAH.JAH_CURSO "
cQuery += "   AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += "   AND JAH.JAH_CODIGO = JBQ.JBQ_CODCUR "
cQuery += "   AND JAR.JAR_CODCUR = JBQ.JBQ_CODCUR "
cQuery += "   AND JAR.JAR_PERLET = JBQ.JBQ_PERLET "
cQuery += "   AND JBL.JBL_CODCUR = JBQ.JBQ_CODCUR "
cQuery += "   AND JBL.JBL_PERLET = JBQ.JBQ_PERLET " 
cQuery += "   AND JBL.JBL_HABILI = JBQ.JBQ_HABILI " 
cQuery += "   AND JAE.JAE_CODIGO = JBL.JBL_CODDIS "
If lExistJH3
	cQuery +="AND JH3.JH3_MATFUN = JBL.JBL_MATPRF "
Else
	cQuery +="AND SRA.RA_MAT     = JBL.JBL_MATPRF "
EndIf
cQuery += "   AND JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
cQuery += "   AND JBL.JBL_CODCUR = JAS.JAS_CODCUR "
cQuery += "   AND JBL.JBL_PERLET = JAS.JAS_PERLET "
cQuery += "   AND JBL.JBL_HABILI = JAS.JAS_HABILI "
cQuery += "   AND JBL.JBL_CODDIS = JAS.JAS_CODDIS "
cQuery += "   AND ( ( JAS_TIPNOT = '1' and JBQ_TIPO = '4' ) or ( JAS_TIPNOT <> '1' and JBQ_TIPO <> '4' ) ) "
cQuery += "   AND JBQ.D_E_L_E_T_ <> '*' "
cQuery += "   AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "   AND JAR.D_E_L_E_T_ <> '*' "
cQuery += "   AND JAS.D_E_L_E_T_ <> '*' "
cQuery += "   AND JBL.D_E_L_E_T_ <> '*' "
cQuery += "   AND JAF.D_E_L_E_T_ <> '*' "
cQuery += "   AND JAE.D_E_L_E_T_ <> '*' "
cQuery += "   AND JA3.D_E_L_E_T_ <> '*' "

If lExistJH3
	cQuery += "   AND JH3.D_E_L_E_T_ <> '*' "
Else
	cQuery += "   AND SRA.D_E_L_E_T_ <> '*' "
EndIf

cQuery += "   AND JBQ.JBQ_CODCUR NOT IN "
cQuery += "      ( SELECT DISTINCT JBR.JBR_CODCUR "
cQuery += "          FROM "+RetSQLName("JBR")+" JBR "
cQuery += "         WHERE JBR.JBR_FILIAL = '"+xFilial( "JBR" )+"'  "
cQuery += "           AND JBR.JBR_CODCUR = JBL.JBL_CODCUR "
cQuery += "           AND JBR.JBR_PERLET = JBL.JBL_PERLET "
cQuery += "           AND JBR.JBR_HABILI = JBL.JBL_HABILI "
cQuery += "           AND JBR.JBR_TURMA  = JBL.JBL_TURMA  "
cQuery += "           AND JBR.JBR_CODDIS = JBL.JBL_CODDIS "
cQuery += "           AND JBR.JBR_CODAVA = JBQ.JBQ_CODAVA "
cQuery += "           AND JBR.D_E_L_E_T_ <> '*' ) "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ordena por Professor, Unidade, Curso e Avaliacao       		 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery += "ORDER BY MATPRF, UNIDADE, CODCUR, CODAVA "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Faz o tratamento/compatibilidade com o Top Connect    		 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := ChangeQuery(cQuery)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria o ALIAS do arquivo temporario                     		 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ Fernando Salvatori บ Data ณ  02/12/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local aColunas   := Array(15) //Colunas do Relatorio
Local cMudaProf  := ""       //Guarda o codigo do ultimo professor para quebra
Local dData1
Local dData2
Local nSubTur := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Configuracao das colunas do relatorio.                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aColunas[1] := 00
aColunas[2] := TamSX3("JAH_CURSO")[1] + 1 //Curso
aColunas[3] := aColunas[2] + 35 + 2 //Descricao
aColunas[4] := aColunas[3] + TamSX3("JBL_PERLET")[1] + 5 //Periodo Letivo
aColunas[5] := aColunas[4] + TamSX3("JBL_HABILI")[1] + 1 //Habilitacao
aColunas[6] := aColunas[5] + 25 + 2 //Turma                           

//Depois da turma colocar a sub-turma
nSubTur :=  aColunas[6] + TamSX3("JBL_TURMA")[1] + 5 //Sub-turma
If lSubTurma                                                                           
	aColunas[7] := nSubTur + TamSX3("JBL_SUBTUR")[1] + 6
Else
	aColunas[7] := nSubTur + 4 + 6
EndIf
aColunas[8] := aColunas[7] + TamSX3("JAR_ANOLET")[1] + 2 //Ano
aColunas[9] := aColunas[8] + TamSX3("JAR_PERIOD")[1] + 2 //Periodo
aColunas[10] := aColunas[9] + TamSX3("JAE_CODIGO")[1] + 1 //Disciplina
aColunas[11] := aColunas[10] + 35 + 2 //Descricao Disciplina
aColunas[12] := aColunas[11] + 15 + 2 //Unidade
aColunas[13] := aColunas[12] + 17 + 2 //Avaliacao
aColunas[14] := aColunas[13] + 8 + 2 //Data Inicio
aColunas[15] := nSubTur //Posicao para impressao da sub-turma

JBL->( dbSetOrder(1) )
JAR->( dbSetOrder(1) )

dbSelectArea("TRB")
dbGoTop()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Seta a regua do relatorio o relatorio.                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SetRegua(RecCount())

While TRB->( !eof() )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o cancelamento pelo usuario...                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAbortPrint
		@nLin,00 PSAY STR0006 // //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	if TRB->TIPOAVA == "2" .and. !ACR780Exam( TRB->CODCUR, TRB->PERLET, TRB->HABILI, TRB->TURMA, TRB->CODDIS ) //Se for exame, apenas imprime se existir alunos naquela situa็ใo
		TRB->( dbSkip() )
		loop
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao do cabecalho do relatorio. . .                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
		@nLin,aColunas[1] PSAY STR0007 // //"Curso"
		@nLin,aColunas[3] PSAY STR0008 // //"Serie"
		@nLin,aColunas[4] PSAY STR0017 // //"Habilita็ใo"
		@nLin,aColunas[6] PSAY STR0009 // //"Turma"
		@nLin,aColunas[15] PSAY STR0018 // //"Sub-Turma"
		@nLin,aColunas[7] PSAY STR0010 // //"Ano"
		@nLin,aColunas[9] PSAY STR0011 // //"Materia"
		@nLin,aColunas[11] PSAY STR0012 // //"Unidade"
		@nLin,aColunas[12] PSAY STR0013 // //"Avaliacao"
		@nLin,aColunas[13] PSAY STR0015 // //"Dt.Inicio"
		@nLin,aColunas[14] PSAY STR0016 // //"Dt.Fim"

		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Impressao da linha grafica                                          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nLin += 1
		@nLin,00 PSAY __PrtThinLine()
		nLin += 1
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Destaque para cada vez que houver a troca do professor              ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If cMudaProf != TRB->MATPRF
			@nLin,00 PSAY STR0014+TRB->MATPRF+" - "+TRB->PROFESSOR + " - " + TRB->EMAIL // //"Professor: "
			cMudaProf := TRB->MATPRF
			nLin += 2
		EndIf
		
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Destaque para cada vez que houver a troca do professor              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If cMudaProf != TRB->MATPRF
		@nLin,00 PSAY __PrtThinLine()
		nLin += 1
		@nLin,00 PSAY STR0014+TRB->MATPRF+" - "+TRB->PROFESSOR + " - " + TRB->EMAIL // //"Professor: "
		cMudaProf := TRB->MATPRF
		nLin += 2
	EndIf

	JBL->( dbSeek( xFilial("JBL")+TRB->CODCUR+TRB->PERLET+TRB->HABILI+TRB->TURMA+TRB->CODDIS ) )
	JAR->( dbSeek( xFilial("JAR")+TRB->CODCUR+TRB->PERLET+TRB->HABILI ) )
	


	dData1 := POSICIONE("JBQ",3,xfilial("JBQ")+TRB->CODCUR + TRB->PERLET + TRB->HABILI + TRB->CODAVA ,"JBQ_DATA") 
	dData2 := POSICIONE("JBQ",3,xfilial("JBQ")+TRB->CODCUR + TRB->PERLET + TRB->HABILI + TRB->CODAVA ,"JBQ_DATA2")
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Corpo do Relatorio                                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea( "JDK" )

	@nLin,aColunas[1] PSAY TRB->CODCUR
	@nLin,aColunas[2] PSAY SubStr(TRB->CURSO,1,35)
	@nLin,aColunas[3] PSAY TRB->PERLET
	@nLin,aColunas[4] PSAY TRB->HABILI
	@nLin,aColunas[5] PSAY Left(Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC"), 25)
	@nLin,aColunas[6] PSAY TRB->TURMA
	If len(AllTrim(TRB->SUBTUR)) > 0
		@nLin,aColunas[15] PSAY AllTrim(TRB->SUBTUR) //Sub-Turma
	EndIf
	@nLin,aColunas[7] PSAY TRB->ANOLET
	@nLin,aColunas[8] PSAY TRB->PERIOD
	@nLin,aColunas[9] PSAY TRB->CODDIS
	@nLin,aColunas[10] PSAY SubStr(TRB->DESCDISC,1,35)
	@nLin,aColunas[11] PSAY SubStr(TRB->DESLOC,1,15)
	@nLin,aColunas[12] PSAY SubStr(TRB->DESAVA,1,17)
	@nLin,aColunas[13] PSAY dtoc(dData1)
	@nLin,aColunas[14] PSAY dtoc(dData2)

	
	nLin += 1
	
	dbSelectArea("TRB")
	
	TRB->( dbSkip() )
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACR780ExamบAutor  ณRafael Rodrigues    บ Data ณ 15/JAN/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe algum aluno em exame nesta turma e disci-บฑฑ
ฑฑบ          ณplina.                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACR780Exam( cCodCur, cPerLet, cHabili, cTurma, cCodDis )
Local lRet      := .F.
Local cQuery	:= ""
Local cArqTrb	:= CriaTrab(,.F.)

cQuery += "Select Count(*) QUANT "
cQuery += "  From "
cQuery += RetSQLName("JC7")+" JC7 "
cQuery += " Where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JC7_CODCUR = '"+cCodCur+"' "
cQuery += "   and JC7_PERLET = '"+cPerLet+"' "
cQuery += "   and JC7_HABILI = '"+cHabili+"' "
cQuery += "   and JC7_TURMA  = '"+cTurma+"' "
cQuery += "   and JC7_DISCIP = '"+cCodDis+"' "
cQuery += "   and JC7_OUTCUR = '      ' "
cQuery += "   and JC7_SITUAC = '6' "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery += " Union "

cQuery += "Select Count(*) QUANT "
cQuery += "  From "
cQuery += RetSQLName("JC7")+" JC7 "
cQuery += " Where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JC7_OUTCUR = '"+cCodCur+"' "
cQuery += "   and JC7_OUTPER = '"+cPerLet+"' "
cQuery += "   and JC7_OUTHAB = '"+cHabili+"' "
cQuery += "   and JC7_OUTTUR = '"+cTurma+"' "
cQuery += "   and JC7_DISCIP = '"+cCodDis+"' "
cQuery += "   and JC7_SITUAC = '6' "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
TCSetField( cArqTrb, "QUANT", "N", 14, 0 )

While !lRet .and. (cArqTrb)->( !Eof() )
	lRet := !Empty( (cArqTrb)->QUANT )
	(cArqTrb)->( dbSkip() )
End

(cArqTrb)->( dbCloseArea() )

Return lRet
