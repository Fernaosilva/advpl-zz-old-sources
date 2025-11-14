#INCLUDE "PROTHEUS.CH"
#INCLUDE "ACAR980.CH"

//Posicoes das colunas do relatorio
#DEFINE DF_DATA                 00
#DEFINE DF_MAT                  11
#DEFINE DF_QUANT                45
#DEFINE DF_SOLIC                60
#DEFINE DF_CUSTO                75
#DEFINE DF_TOTAL                90



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAR980   º Autor ³ Fernando Salvatori º Data ³ 04/09/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relacao de Materiais                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR980

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1        := STR0001//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := STR0002//"de acordo com os parametros informados pelo usuario."
Local cDesc3        := STR0003//"Relação de Materiais"
Local cPict         := ""
Local titulo        := STR0003//"Relação de Materiais"
Local nLin          := 80
Local Cabec1        := ""
Local Cabec2        := ""
Local cArqTrb       := ""
Local imprime       := .T.
Local aOrd := {}
             
Private lSubTurma   := JEG->( FieldPos( "JEG_SUBTUR" ) > 0 )
Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 132
Private tamanho     := "M"
Private nomeprog    := "ACAR980" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { STR0004, 1, STR0005, 2, 2, 1, "", 1}//"Zebrado"//"Administracao"
Private nLastKey    := 0
Private cPerg       := "ACA980"
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "ACAR980" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString     := "JEG"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

#IFNDEF TOP
	MsgStop(STR0006,STR0007)//"Relatório disponível somente para versão em Top Connect"//"Atenção"
	Return Nil
#ENDIF

dbSelectArea("JEG")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros:                              ³
//³                                         ³
//³MV_PAR01 - Curso de ?                    ³
//³MV_PAR02 - Curso ate ?                   ³
//³MV_PAR03 - Unidade de ?                  ³
//³MV_PAR04 - Unidade ate ?                 ³
//³MV_PAR05 - Periodo Letivo de ?           ³
//³MV_PAR06 - Periodo Letivo ate ?          ³
//³MV_PAR07 - Habilitacao de ?              ³
//³MV_PAR08 - Habilitacao ate ?             ³
//³MV_PAR09 - Turma de ?                    ³
//³MV_PAR10 - Turma ate ?                   ³
//³MV_PAR11 - Turno de ?                    ³
//³MV_PAR12 - Turno ate ?                   ³
//³MV_PAR13 - Disciplina de ?               ³
//³MV_PAR14 - Disciplina ate ?              ³
//³MV_PAR15 - Professor de ?                ³
//³MV_PAR16 - Professor ate ?               ³
//³MV_PAR17 - Data de ?                     ³
//³MV_PAR18 - Data ate ?                    ³
//³MV_PAR19 - Gera solicitacao ? / Sim / Nao³
//³MV_PAR20 - Sub-Turma de ?                ³
//³MV_PAR21 - Sub-Turma até ?               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjustaSX1(cPerg)

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return Nil
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return Nil
Endif

nTipo := IIf(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando informacoes do relatorio (query)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({|| RunQuery(@cArqTrb)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Geracao de solicitacao de material(caso seja selecionado)           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR19 == 1
	Processa({|| RunGeraMat(cArqTrb)})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin,cArqTrb) },Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpando area temporaria.                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cArqTrb )
	dbSelectArea( cArqTrb )
	dbCloseArea()
	
	dbSelectArea( "JEG" )
	RetIndex( "JEG" )
	
	dbSelectArea( "JD2" )
	RetIndex( "JD2" )
	
	dbSelectArea( "JAH" )
	RetIndex( "JAH" )
	
	dbSelectArea( "SB1" )
	RetIndex( "SB1" )
	
	dbSelectArea( "JAF" )
	RetIndex( "JAF" )
	
	dbSelectArea( "JA3" )
	RetIndex( "JA3" )
	
	dbSelectArea( "JAE" )
	RetIndex( "JAE" )
	
	dbSelectArea( "JDK" )
	RetIndex( "JDK" )
	
	dbSelectArea( "SRA" )
	RetIndex( "SRA" )
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNQUERY  º Autor ³ Fernando Salvatori º Data ³ 04/09/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Realiza o filtro dos dados.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR980                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunQuery(cArqTrb)
Local cQuery := ""

ProcRegua( 2 )

cArqTrb := GetNextAlias()

cQuery := "SELECT DISTINCT  "

cQuery += " JAH.JAH_CURSO  TRB_CURSO,   "   //Curso Padrao
cQuery += " JAH.JAH_CODIGO TRB_CURVIG,  "   //Curso vIGENTE
cQuery += " JAH.JAH_UNIDAD TRB_UNIDAD,  "   //Local
cQuery += " JEG.JEG_PERLET TRB_PERLET,  "   //Periodo Letivo
cQuery += " JEG.JEG_HABILI TRB_HABILI,  "   //Habilitacao
cQuery += " JEG.JEG_TURMA  TRB_TURMA,   "   //Turma
cQuery += " JEG.JEG_CODMAT TRB_CODMAT,  "   //Codigo do Material
cQuery += " JEG.JEG_QTDE   TRB_QTDE,    "   //Quantidade de Materiais
cQuery += " JEG.JEG_NUMSA  TRB_NUMSA,   "   //Numero da Solicitacao ao Armazem
cQuery += " JEG.JEG_ITEMSA TRB_ITEMSA,  "   //Item da Solicitacao ao Armazem
cQuery += " JEG.JEG_AULA   TRB_AULA,    "   //Codigo da Aula
cQuery += " JEG.JEG_ITEM   TRB_ITEM,    "   //Item
cQuery += " JAH.JAH_TURNO  TRB_TURNO,   "   //Turno (Noturno, diurno,...)
cQuery += " JEG.JEG_CODDIS TRB_CODDIS,  "   //Disciplina
cQuery += " JD2.JD2_MATPRF TRB_MATPRF,  "   //Matricula do Professor
cQuery += " JD2.JD2_DATA   TRB_DATA,    "   //Data da Aula
cQuery += " JAF.JAF_DESC   TRB_DESCUR,  "   //Descricao do Curso
cQuery += " JA3.JA3_DESLOC TRB_DESLOC,  "   //Descricao do Local
cQuery += " JAE.JAE_DESC   TRB_DESDIS,  "   //Descricao da Disciplina
cQuery += " JDK.JDK_DESC   TRB_DESHAB,  "   //Descricao da Habilitacao
cQuery += " SB1.B1_UPRC    TRB_UPRC,    "   //Ultimo Preco de Venda (Produto/Compras)
cQuery += " SB1.B1_DESC    TRB_DESPRO,  "   //Ultimo Preco de Venda (Produto/Compras)
cQuery += " SB1.B1_UM      TRB_UM,      "   //Ultimo Preco de Venda (Produto/Compras)
cQuery += " SB1.B1_LOCPAD  TRB_LOCPAD,  "   //Ultimo Preco de Venda (Produto/Compras)
cQuery += " SRA.RA_NOME    TRB_NOMPROF, "   //Nome do Professor
cQuery += " SRA.RA_CC      TRB_CC       "   //Nome do Professor

If lSubTurma
	cQuery += ",JEG.JEG_SUBTUR     TRB_SUBTUR "   //Sub Turma
Endif
cQuery += "FROM "

cQuery += RetSQLName("JAH")+ " JAH, "

cQuery += RetSQLName("JEG")+ " JEG LEFT JOIN "
cQuery += RetSQLName("JDK")+ " JDK ON "
cQuery += " JDK.JDK_FILIAL = '"+xFilial("JDK")+"' AND "
cQuery += " JDK.D_E_L_E_T_ <> '*' AND "
cQuery += " JDK.JDK_CODIGO = JEG.JEG_HABILI, "

cQuery += RetSQLName("JD2")+ " JD2 LEFT JOIN "
cQuery += RetSQLName("SRA")+ " SRA ON "
cQuery += " SRA.RA_FILIAL  = '"+xFilial("SRA")+"' AND "
cQuery += " SRA.D_E_L_E_T_ <> '*' AND "
cQuery += " SRA.RA_MAT     = JD2.JD2_MATPRF, "

cQuery += RetSQLName("JAF")+ " JAF, "
cQuery += RetSQLName("JA3")+ " JA3, "
cQuery += RetSQLName("JAE")+ " JAE, "
cQuery += RetSQLName("SB1")+ " SB1 "


cQuery += "WHERE "
cQuery += " JAH.JAH_FILIAL = '"+xFilial("JAH")+"' AND "
cQuery += " JEG.JEG_FILIAL = '"+xFilial("JEG")+"' AND "
cQuery += " JD2.JD2_FILIAL = '"+xFilial("JD2")+"' AND "
cQuery += " JAF.JAF_FILIAL = '"+xFilial("JAF")+"' AND "
cQuery += " JA3.JA3_FILIAL = '"+xFilial("JA3")+"' AND "
cQuery += " JAE.JAE_FILIAL = '"+xFilial("JAE")+"' AND "
cQuery += " SB1.B1_FILIAL  = '"+xFilial("SB1")+"' AND "

cQuery += " JAH.D_E_L_E_T_ <> '*' AND "
cQuery += " JEG.D_E_L_E_T_ <> '*' AND "
cQuery += " JD2.D_E_L_E_T_ <> '*' AND "
cQuery += " JAF.D_E_L_E_T_ <> '*' AND "
cQuery += " JA3.D_E_L_E_T_ <> '*' AND "
cQuery += " JAE.D_E_L_E_T_ <> '*' AND "
cQuery += " SB1.D_E_L_E_T_ <> '*' AND "

cQuery += " JAH.JAH_CURSO  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND "
cQuery += " JAH.JAH_UNIDAD BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' AND "
cQuery += " JEG.JEG_PERLET BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' AND "
cQuery += " JEG.JEG_HABILI BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' AND "
cQuery += " JEG.JEG_TURMA  BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' AND "
If lSubTurma
	cQuery += " JEG.JEG_SUBTUR  BETWEEN '"+MV_PAR20+"' AND '"+MV_PAR21+"' AND "
Endif
cQuery += " JAH.JAH_TURNO  BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' AND "
cQuery += " JEG.JEG_CODDIS BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' AND "
cQuery += " JD2.JD2_MATPRF BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"' AND "
cQuery += " JD2.JD2_DATA   BETWEEN '"+DtoS(MV_PAR17)+"' AND '"+DtoS(MV_PAR18)+"' AND "

cQuery += " JEG.JEG_CODCUR = JAH.JAH_CODIGO AND"
cQuery += " JD2.JD2_CODCUR = JAH.JAH_CODIGO AND "
cQuery += " JD2.JD2_PERLET = JEG.JEG_PERLET AND "
cQuery += " JD2.JD2_TURMA  = JEG.JEG_TURMA  AND "
cQuery += " JD2.JD2_HABILI = JEG.JEG_HABILI AND "
cQuery += " JAF.JAF_COD    = JAH.JAH_CURSO  AND "
cQuery += " JAF.JAF_VERSAO = JAH.JAH_VERSAO AND "
cQuery += " JAE.JAE_CODIGO = JEG.JEG_CODDIS AND "
cQuery += " JD2.JD2_CODDIS = JEG.JEG_CODDIS AND "
cQuery += " JD2.JD2_AULA   = JEG.JEG_AULA   AND "
cQuery += " SB1.B1_COD     = JEG.JEG_CODMAT AND "
cQuery += " JAF.JAF_ATIVO  = '1' AND "
cQuery += " JA3.JA3_CODLOC = JAH.JAH_UNIDAD "

cQuery += " ORDER BY TRB_CURSO, TRB_UNIDAD, TRB_PERLET, TRB_HABILI, TRB_TURMA, TRB_TURNO, TRB_CODDIS, TRB_MATPRF "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o tratamento/compatibilidade com o Top Connect    		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cQuery)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava um arquivo com a query para possiveis testes (DEBUG)   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MemoWrite("C:\ACAR980.SQL",cQuery)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o ALIAS do arquivo temporario                     		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"TOPCONN", TCGENQRY(,,cQuery),cArqTrb, .F., .T.)

TcSetField(cArqTrb,"TRB_QTDE"  ,"N",TamSX3("JEG_QTDE")[1]  ,TamSX3("JEG_QTDE")[2])
TcSetField(cArqTrb,"TRB_DATA"  ,"D",TamSX3("JD2_DATA")[1]  ,TamSX3("JD2_DATA")[2])
TcSetField(cArqTrb,"TRB_UPRC"  ,"N",TamSX3("B1_UPRC")[1]   ,TamSX3("B1_UPRC")[2])

IncProc();IncProc()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNGERAMATº Autor ³ Fernando Salvatori º Data ³ 04/09/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Gera solicitacoes de materiais.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR980                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunGeraMat(cArqTrb)
Local nCount  := 0  //Recno do temporario
Local cNumSA  := "" //Solicitacao ao Almoxarifado
Local nItemSA := "" //Item da solicitacao ao Almoxarifado
Local cQuebra := "" //Quebra da solicitacao de material

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da transacao.                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contando registros do temporario.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cArqTrb)
dbGotop()
dbEval( {|| nCount++ } )

dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Iniciando regua do sistema.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( nCount )

Do While !Eof()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exista solicitacao de material, nao realizo novamente.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( TRB_NUMSA )
		dbSkip()
		Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao dos dados de Solicitacao de Material ao Armazem.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SCP")
	dbSetOrder(1)
	
	If cQuebra != (cArqTrb)->(TRB_CURSO + TRB_UNIDAD + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_TURNO + TRB_CODDIS + TRB_MATPRF)
		cQuebra := (cArqTrb)->(TRB_CURSO + TRB_UNIDAD + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_TURNO + TRB_CODDIS + TRB_MATPRF)
		cNumSA  := CriaVar("CP_NUM")
		cNumSA  := IIf(Empty(cNumSA),NextNumero("SCP",1,"CP_NUM",.T.),cNumSA)
		nItemSA := 1
	Else
		nItemSA += 1
	EndIf
	
	If __lSX8
		ConfirmSX8()
	EndIf
	
	RecLock("SCP",.T.)
	
	SCP->CP_FILIAL	:= xFilial("SCP")
	SCP->CP_EMISSAO	:= dDataBase
	SCP->CP_SOLICIT	:= ""
	SCP->CP_NUM		:= cNumSA
	SCP->CP_ITEM	:= StrZero(nItemSA,TamSX3("CP_ITEM")[1],0)
	SCP->CP_PRODUTO	:= (cArqTrb)->(TRB_CODMAT)
	SCP->CP_QUANT	:= (cArqTrb)->(TRB_QTDE)
	SCP->CP_QTSEGUM	:= 0
	SCP->CP_UM		:= (cArqTrb)->(TRB_UM)
	SCP->CP_SEGUM	:= ""
	SCP->CP_DATPRF	:= dDataBase
	SCP->CP_LOCAL	:= (cArqTrb)->(TRB_LOCPAD)
	SCP->CP_CONTA	:= ""
	SCP->CP_CC		:= (cArqTrb)->(TRB_CC)
	SCP->CP_DESCRI	:= (cArqTrb)->(TRB_DESPRO)
	
	MsUnLock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo o codigo da solicitacao de material ao armazem na tabela de mat. real ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "JEG" )
	dbSetOrder( 1 )
	If dbSeek( xFilial("JEG")+(cArqTrb)->(TRB_CURVIG+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_CODDIS+TRB_AULA+TRB_ITEM) )
		RecLock( "JEG", .F. )
		JEG->JEG_NUMSA  := SCP->CP_NUM
		JEG->JEG_ITEMSA	:= SCP->CP_ITEM
		MsUnlock()
	EndIf
	
	dbSelectArea( cArqTrb )
	dbSkip()
EndDo

End Transaction

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Fernando Salvatori º Data ³ 04/09/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Faz a impressao do relatorio.                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR980                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,cArqTrb)
Local nCount   := 0     //Recno do Temporario
Local nTotGer  := 0     //Total geral dos valores de solicitacao de material
Local cQuebra  := ""    //Quebra do sistema

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contando registros na area temporaria.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cArqTrb)
dbGotop()
dbEval( {|| nCount++ } )

dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(nCount)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do primeiro cabecalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC980Cabec(@nLin, Titulo, Cabec1, Cabec2, NomeProg, Tamanho, nTipo)
cQuebra := 	TRB_CURSO + TRB_UNIDAD + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_TURNO + TRB_CODDIS + TRB_MATPRF

Do While !Eof()
	
	IncRegua(STR0008)//"Aguarde, imprimindo relatório..."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		@nLin,00 PSAY STR0009//"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TRB_CURSO + TRB_UNIDAD + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_TURNO + TRB_CODDIS + TRB_MATPRF != cQuebra .Or. nLin > 55
		@nLin,DF_TOTAL PSAY STR0010 + Transform( nTotGer, PesqPict("SB1","B1_UPRC") )//"Total Geral: "
		nTotGer := 0
		nLin := 80
		AC980Cabec(@nLin, Titulo, Cabec1, Cabec2, NomeProg, Tamanho, nTipo)
		
		cQuebra := 	TRB_CURSO + TRB_UNIDAD + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_TURNO + TRB_CODDIS + TRB_MATPRF
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao dos itens do relatorio.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@nLin,DF_DATA  PSAY DtoC(TRB_DATA)
	@nLin,DF_MAT   PSAY TRB_DESPRO
	@nLin,DF_QUANT PSAY StrZero( TRB_QTDE,TamSX3("JEG_QTDE")[1],0 )
	@nLin,DF_SOLIC PSAY TRB_NUMSA +" / "+TRB_ITEMSA
	@nLin,DF_CUSTO PSAY Transform( TRB_UPRC,PesqPict("SB1","B1_UPRC") )
	@nLin,DF_TOTAL PSAY Transform( TRB_UPRC * TRB_QTDE, PesqPict("SB1","B1_UPRC") )
	
	nTotGer += TRB_UPRC * TRB_QTDE
	
	nLin += 1
	
	dbSkip() // Avanca o ponteiro do registro no arquivo
EndDo

@nLin,DF_CUSTO PSAY STR0010//"Total Geral: "
@nLin,DF_TOTAL PSAY Transform( nTotGer, PesqPict("SB1","B1_UPRC") )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC980Cabecº Autor ³ Fernando Salvatori º Data ³ 04/09/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cabecalho do Relatorio                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR980                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AC980Cabec(nLin, Titulo, Cabec1, Cabec2, NomeProg, Tamanho, nTipo)

If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 8
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho do relatorio.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@nLin,00 PSAY __PrtFatLine() //Linha grafica negrito
nLin += 1

@nLin,00 PSAY PadR(STR0011 + TRB_DESCUR,67) + STR0012 + TRB_DESLOC//"Curso: "//" Unidade: "
nLin += 1

@nLin,00 PSAY STR0013 + TRB_DESHAB//"Habilitação: "
nLin += 1

If lSubTurma
	@nLin,00 PSAY PadR(STR0014 + STR0024 + TRB_PERLET + "/" + TRB_TURMA + "/" + TRB_SUBTUR,67) + STR0015 + Posicione("SX5",1,xFilial("SX5")+"F5"+TRB_TURNO,"X5Descri()")//"Série/Turma: "//" Turno: "//"SubTurma"
Else
	@nLin,00 PSAY PadR(STR0014 + ": " + TRB_PERLET + "/" + TRB_TURMA,67) + STR0015 + Posicione("SX5",1,xFilial("SX5")+"F5"+TRB_TURNO,"X5Descri()")//"Série/Turma: "//" Turno: "
Endif
nLin += 1

@nLin,00 PSAY PadR(STR0016 + TRB_DESDIS,67) + STR0017 + TRB_NOMPROF//"Disciplina: "//" Professor: "
nLin += 1

@nLin,00 PSAY __PrtThinLine() //Linha grafica normal
nLin += 1

@nLin,DF_DATA  PSAY STR0018//"Data"
@nLin,DF_MAT   PSAY STR0019//"Material"
@nLin,DF_QUANT PSAY STR0020//"Quant."
@nLin,DF_SOLIC PSAY STR0021//"Solicitação"
@nLin,DF_CUSTO PSAY STR0022//"Custo"
@nLin,DF_TOTAL PSAY STR0023//"Total"
nLin += 1

@nLin,00 PSAY __PrtThinLine() //Linha grafica normal
nLin += 1

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ AjustaSX1 º Autor ³ Cristiane Tuji    º Data ³ 09/03/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria a consulta nos campos padrões caso não exista (Lupa)  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR980                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )
Local nTam:= 0

SX1->( dbSetOrder(1) )//X1_GRUPO+X1_ORDEM
nTam:=Len(SX1->X1_GRUPO)
if SX1->( dbSeek( Padr("ACA980",nTam)+"01" ) ) .and. SX1->X1_F3 <> "JAH"
	RecLock( "SX1", .F. )
	SX1->X1_F3		:= "JAH"
	SX1->( msUnlock() )
	if SX1->( dbSeek( Padr("ACA980",nTam)+"02" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "JAH"
		SX1->( msUnlock() )
	endif
	if SX1->( dbSeek( Padr("ACA980",nTam)+"03" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "JA3"
		SX1->( msUnlock() )
	endif
	if SX1->( dbSeek( Padr("ACA980",nTam)+"04" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "JA3"
		SX1->( msUnlock() )
	endif
	if SX1->( dbSeek( Padr("ACA980",nTam)+"07" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "JDK"
		SX1->( msUnlock() )
	endif
	if SX1->( dbSeek( Padr("ACA980",nTam)+"08" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "JDK"
		SX1->( msUnlock() )
	endif
	if SX1->( dbSeek( Padr("ACA980",nTam)+"11" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "F5"
		SX1->( msUnlock() )
	endif
	if SX1->( dbSeek( Padr("ACA980",nTam)+"12" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "F5"
		SX1->( msUnlock() )
	endif
	if SX1->( dbSeek( Padr("ACA980",nTam)+"13" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "JAC"
		SX1->( msUnlock() )
	endif
	if SX1->( dbSeek( Padr("ACA980",nTam)+"14" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "JAC"
		SX1->( msUnlock() )
	endif
	if SX1->( dbSeek( Padr("ACA980",nTam)+"15" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "J2B"
		SX1->( msUnlock() )
	endif
	if SX1->( dbSeek( Padr("ACA980",nTam)+"16" ) )
		RecLock( "SX1", .F. )
		SX1->X1_F3		:= "J2B"
		SX1->( msUnlock() )
	endif
endif

Return
