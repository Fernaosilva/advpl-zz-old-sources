#INCLUDE "plsr401.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "topconn.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR401 ³ Autor ³ Thiago Machado Correa  ³ Data ³ 03/06/04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Livro 01 ANS - Registros de contraprestacoes Emitidas      ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR401()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSR401()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc2            := ""
Local cDesc3            := ""
Local aOrdens           := {STR0001} //"Documento"
Local cAlias            := "SE1"
Local lCent 			:= __SetCentury() // Salva formato ano/data 2 ou 4 digitos
Local aTotRet 			:= {}
Private wnrel
Private cNroLvr     	:= "0001"
Private cDesc1          := STR0002 //"Registro de Contratos e Contraprestacoes Emitidas"
Private cTitulo     	:= STR0002 //"Registro de Contratos e Contraprestacoes Emitidas"
Private cCabec1     	:= STR0003+"     "+STR0001+"    "+STR0004+"  "+STR0005+"   "+STR0006+"          "+STR0007+"   "+STR0008+"  "+STR0009+" "+STR0010+"           "+STR0011+"                        "+STR0012+"        "+STR0013+"        "+STR0014+"     "+STR0015 //"Nro Seq Titulo"###"Documento"###"Emissao"###"Vencto"###"Pcl Contrato"###"Inicio"###"Termino"###"Cancelam Nat Cob"###"CNPJ/CPF"###"Nome do Usuario Principal"###"Valor"###"Juros"###"Custo"###"Vlr Total"
Private cCabec2     	:= "                                                                                                           "+STR0016+"     "+STR0017 //"CPF do Titular"###"Nome do Titular/Dependentes"
Private cNomeProg   	:= "PLSR401"
Private cPerg       	:= "PLR401"
Private Li          	:= 01
Private m_pag       	:= 1
Private aReturn     	:= { STR0018, 1,STR0019, 1, 1, 1, "",1 } //"Zebrado"###"Administracao"
Private cTamanho	    := "G"
Private lDicion     	:= .F.
Private lCompres    	:= .F.
Private lCrystal    	:= .F.
Private lFiltro     	:= .T.
Private lAbortPrint 	:= .F.                                                                       
Private aStru			:= {}
Private nColuna         := 00
Private nLimite         := 220 
Private nPagina         := 1
Private cSigaadv 		:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() )))  //Windows
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cOper, cEmpIni, cEmpFim, nValPF, nValPJ, cMotBx
Private lPLSR40101 := Existblock("PLSR4011")
Private lPLSR40102 := Existblock("PLSR4012")
Private lPLSR40103 := Existblock("PLSR4013")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria novo SX1...						                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lvr1SX1()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "PLSR401"
wnRel := SetPrint(cAlias, wnRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,,cTamanho,,lFiltro, lCrystal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi cancelada a operacao                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nLastKey  == 27
    Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa parametros do relatorio...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
dEmiIni  := mv_par01
dEmiFim  := mv_par02
cOper    := mv_par03
cEmpIni  := mv_par04
cEmpFim  := mv_par05
nValPF   := mv_par06
nValPJ   := mv_par07
nImprime := mv_par08
cMotbx   := mv_par09
Do Case
   Case nImprime == 1 // Imprime somente Livro
        lLivro := .T.
        lLog   := .F.
   Case nImprime == 2 // Imprime somente log de ocorrencias
        lLivro := .F.
        lLog   := .T.
   Otherwise // Imprime ambos
        lLivro := .T.
        lLog   := .T.
EndCase        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Emite relat¢rio                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetCentury( "off" )   // habilita ano para 2 digitos
RptStatus({|| PLSR401IMP() },cDesc1,STR0020+"...") //"Processando"
__SetCentury(If(lCent,"on","off")) // Retorna formato ano salvo anteriormente 2 ou 4 digitos
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³PLSR401IMP³ Autor ³ Thiago Machado Correa ³ Data ³ 01/06/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime detalhe do relatorio...                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function PLSR401IMP()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local i
Local nQtdLin  := 64
Local cSQL
//Local nOrdSel  := aReturn[8] 
Local cSE1Name := RetSQLName("SE1")
//Local cBBTName := RetSQLName("BBT")

Local nSeq     := 1
Local cNumCon
Local cNumSeq
Local cNumTit
Local dEmissao
Local cUsrPri
Local cCPF
Local dIniCon
Local dTerCon
Local cNaturez
Local cCobert
Local dCanc
Local dVencto
//Local nNumPar  := 1

Local nValor   := 0
Local nJuros   := 0
//Local nParFat  := 0
Local nVlrTot  := 0
Local nCusto   := 0

Local nQtdEmit    := 0
Local nParFatEmit := 0
Local nJurosEmit  := 0
Local nCustoEmit  := 0
Local nVlrTotEmit := 0

//Local lBenBlo := .F.
//Local lBlqAns := .F.
Local lRec    := .F.
Local lRest   := .F.

//Local cCondicao := ""
//Local cCondUsu  := ""
Local cCodUsu   := ""
//Local cTmp      := ""
//Local aTemp     := {}
Local nPos      := 0
//Local nNroFam   := 0
Local cChave    := ""
Local cChv      := ""
//Local nNivel    := ""
//Local lAchou    := .F.
//Local lCbrUsu   := .F.   
Local lPrima    := .T. 
Local lPriFat   := .T.
//Local cChaveSa1 := ""
//Local nTemp     := 0
//Local nTemp1    := 0
//Local nTemp2    := 0
//Local aLegTmp1  := {}
//Local aLegTmp2  := {}
//Local cNivelCbr := ""  
Local dDatCan   := stod("")

Private cTipFat := ""

cTitulo := alltrim(Upper(cTitulo)) + "   -   "+STR0021+": " + dtoc(dEmiIni) + " a " + dtoc(dEmiFim)  //"Periodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa vetor com log de ocorrencias                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aLog := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada PLSR40101                                               ³
//³ Retorna campos (separados por virgula) para o select da query no SE1,    ³
//³ campos estes que poderao ser utilizados no ponto de entrada PLSR40102    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCampos := ""
If  lPLSR40101
    cCampos := Execblock("PLSR4011",.F.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona indices                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BI3->(DbSetOrder(1)) // Produto Saude
BA3->(DBSetOrder(1)) // Familia
BQU->(DbSetOrder(1)) // Bloqueio Sub-Contrato
BG1->(DbSetOrder(1)) // Bloqueio Familia
BG3->(DbSetOrder(1)) // Bloqueio Usuario
BG9->(DbSetOrder(1)) // Grupo Empresa
BM1->(DbSetOrder(4)) // Composicao da Cobranca
BA1->(DBSetOrder(2)) // Usuario
BT5->(DbSetOrder(1)) // Contrato
BQC->(DbSetOrder(1)) // Sub-Contrato
SA1->(DbSetOrder(1)) // Cliente
BII->(DbSetOrder(1)) // Natureza
SI6->(DbSetOrder(1)) // Cobertura
BA0->(DbSetOrder(1)) // Operadora
BBT->(DbSetOrder(7)) // Informacoes do PLS no Titulo    
BQB->(DbSetOrder(1)) // Versoes dos Contratos
BA0->(DbSetOrder(1)) // Operadora
SE5->(DbSetOrder(7)) // Movimento bancario

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona Operadora...					                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA0->(DbSeek(xFilial("BA0")+cOper))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara Query para Regua...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " SELECT COUNT(*) QTD "
cSQL += " FROM " + cSE1Name
cSQL += " WHERE E1_FILIAL  =  '" + xFilial("SE1") + "' AND "
cSQL +=       " E1_CODINT  =  '" + cOper          + "' AND "
cSQL +=       " E1_CODEMP  >= '" + cEmpIni        + "' AND "
cSQL +=       " E1_CODEMP  <= '" + cEmpFim        + "' AND "
cSQL +=       " E1_EMISSAO >= '" + dtos(dEmiIni)  + "' AND "
cSQL +=       " E1_EMISSAO <= '" + dtos(dEmiFim)  + "' AND "
cSQL += cSE1Name + ".D_E_L_E_T_ <> '*' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta filtro informado pelo usuario na funcao setprint              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7])+" ) "
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo SE1, para abri-lo com a query                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(dbCloseArea())
PLSQuery(cSQL,"SE1")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara Regua...    			                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(SE1->QTD)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "SELECT E1_PREFIXO, E1_NUM   , E1_PARCELA, E1_CODINT, E1_CODEMP, E1_MATRIC,  "
cSQL += "       E1_EMISSAO, E1_VENCTO, E1_VALOR  , E1_BAIXA , E1_TIPO  , E1_CLIENTE, "
cSQL += "       E1_LOJA   , E1_JUROS , E1_TIPREG , E1_CONEMP, E1_VERCON, E1_SUBCON,  "
cSQL += "       E1_VERSUB "
If  ! empty(cCampos)
     cSQL += "," + alltrim(cCampos) + " "
Endif
cSQL += " FROM " + cSE1Name
cSQL += " WHERE E1_FILIAL  =  '" + xFilial("SE1") + "' AND "
cSQL +=       " E1_CODINT  =  '" + cOper          + "' AND "
cSQL +=       " E1_CODEMP  >= '" + cEmpIni        + "' AND "
cSQL +=       " E1_CODEMP  <= '" + cEmpFim        + "' AND "
cSQL +=       " E1_EMISSAO >= '" + dtos(dEmiIni)  + "' AND "
cSQL +=       " E1_EMISSAO <= '" + dtos(dEmiFim)  + "' AND "
cSQL += cSE1Name + ".D_E_L_E_T_ <> '*' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acrescenta filtro informado pelo usuario na funcao setprint              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7])+" ) "
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena relatorio...										                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL += " ORDER BY E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo SE1, para abri-lo com a query                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(dbCloseArea())
PLSQuery(cSQL,"SE1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime termo de abertura...		                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! SE1->(Eof())
	If lLivro
		If !File("AbrLvr.ini")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mensagem quando nao encontra o arquivo                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMsg := STR0022 + chr(13) //"Arquivo AbrLvr.ini nao foi encontrado favor cria-lo "
			cMsg += STR0023 + cSigaadv + chr(13)								 //"no diretorio  "
			cMsg += STR0024 + chr(13) //"de acordo com o padrao da ANS "
			cMsg += STR0025 + chr(13)		 //"Obs.: Nao sera impresso o termo de abertura e encerramento do Livro "
			msgalert(cMsg,STR0026) //"AbrLvr.ini nao encontrado"
			lLivro := .F.
		Else
			AbrLvr()
		Endif
	Endif
Else
	lLivro := .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa SE1-Contas a Receber                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! SE1->(Eof())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Incrementa Regua...			                                         ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   IncRegua()

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se foi cancelada a impressao                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  Interrupcao(lAbortPrint)
       Li ++
       @ Li, nColuna pSay PLSTR0002
       Exit
   Endif                       

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Ponto de entrada PLSR40102                                            ³
   //³ Retorna .T./.F., indicando se o registro do SE1 deve ou nao ser       ³
   //³ incluido no livro da ANS                                              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  lPLSR40102
       If  ! Execblock("PLSR4012",.F.,.F.)
           SE1->(DBSkip())
           Loop
       Endif
   EndIf
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pocisiona BBT...      					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BBT->(DBSeek(xFilial("BB7")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
       SE1->(DBSkip())
       Loop
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pocisiona BG9...      					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BG9->(DBSeek(xFilial("BG9")+BBT->(BBT_CODOPE+BBT_CODEMP)))
       SE1->(DBSkip())
       Loop
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pocisiona BT5...      					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If val(BBT->BBT_CONEMP+BBT->BBT_VERCON) > 0
	   If ! BT5->(DBSeek(xFilial("BT5")+BBT->(BBT_CODOPE+BBT_CODEMP+BBT_CONEMP+BBT_VERCON)))
	       SE1->(DBSkip())
	       Loop
	   Endif
   Endif
      
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se foi cancelado                                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dDatCan := stod("")
   If  SE5->(DbSeek(xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
      If  SE5->E5_MOTBX == cMotbx
          dDatCan := SE1->E1_BAIXA
      Endif
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis                                                  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dEmissao  := SE1->E1_EMISSAO
   dVencto   := SE1->E1_VENCTO
   cNumTit   := SE1->(E1_PREFIXO + E1_NUM)
   nValor    := SE1->E1_VALOR
   cNumSeq   := BBT->BBT_CODIGO
   dCanc     := stod("")
   lRec      := .F.
   lRest     := .F.

   If BG9->BG9_TIPO == "1" // PF
       cTipFat := "F"
   Else
   	   If val(BT5->BT5_TIPOIN) <> val(GetNewPar("MV_PLSCDIE","1"))
       	   cTipFat := "R" // Repasse
   	   Else
       	   If val(BT5->BT5_TIPOIN) <> 0
	   	   	   cTipFat := "E" // Eventual
	       Else
	       	   cTipFat := "J" // PJ
	       Endif
   	   Endif
   Endif
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pocisiona BM1...      					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BM1->(DBSeek(xFilial("BM1")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
       SE1->(DBSkip())
       Loop
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pocisiona SA1...      					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! SA1->(DbSeek(xFilial("SA1")+SE1->(E1_CLIENTE+E1_LOJA)))
       SE1->(DBSkip())
       Loop
   Endif    

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Alimenta custo para emissao da cobranca...						     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If BG9->BG9_TIPO == "1"
   	   nCusto := nValPF
   Else
       nCusto := nValPJ
   Endif    

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Alimenta valores da fatura...									     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nValor  := ( SE1->E1_VALOR - nCusto )
   nVlrTot := SE1->E1_VALOR 
   lPriFat := .T. 

   cChave := BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT)
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Percorre todos Usuarios do Titulo...		                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   While BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT) == cChave .and. ! BM1->(eof())
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona Versao do Contrato...						                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If ! (BM1->BM1_VALOR > 0)
       	   BM1->(DbSkip())
       	   Loop
       Endif
       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona Versao do Contrato...						                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat <> "F"
		   If ! BQB->(DBSeek(xFilial("BQB")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_CONEMP+BM1_VERCON)))
		       cMsg := STR0027+"    " + space(3) //"Versao do Contrato (BQB) nao cadastrado"
		       cMsg += STR0028 + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3) //"Titulo Pxf/Num/P: "
		       cMsg += STR0029 + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG) //"Usuario: "
		       aadd(aLog,cMsg)
	       	   BM1->(DbSkip())
	       	   Loop
		   Endif
       Endif
       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona a Familia									                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BA3->(DBSeek(xFilial("BA3")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC)))
	       cMsg := STR0030+"    " + space(3) //"Familia (BA3) nao cadastrado"
	       cMsg += STR0028 + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3) //"Titulo Pxf/Num/P: "
	       cMsg += STR0031 + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC) //"Familia: "
	       aadd(aLog,cMsg)
       	   BM1->(DbSkip())
       	   Loop
	   Endif

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona o Usuario 									                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BA1->(DBSeek(xFilial("BA1")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)))
	       cMsg := STR0032+"    " + space(3) //"Usuario (BA1) nao cadastrado"
	       cMsg += STR0028 + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3) //"Titulo Pxf/Num/P: "
	       cMsg += STR0029 + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG) //"Usuario: "
	       aadd(aLog,cMsg)
       	   BM1->(DbSkip())
       	   Loop
	   Endif

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Pocisiona BA0...      					                             ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat $ "E#R"
		   If ! BA0->(DBSeek(xFilial("BA0")+BA1->BA1_OPEORI))
		       SE1->(DBSkip())
		       Loop
		   Endif    
	   Endif
   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Alimenta o numero do contrato...									     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       Do Case
           Case cTipFat == "F"
           	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC 
			   cUsrPri := substr(BA1->BA1_NOMUSR,1,40)
			   cCPF    := BA1->BA1_CPFUSR
           Case cTipFat == "J"	   
           	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON
			   cUsrPri := substr(BG9->BG9_DESCRI,1,40)
			   cCPF    := SA1->A1_CGC
           Otherwise
           	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + Space(10)
			   cUsrPri := substr(BA0->BA0_NOMINT,1,40)
			   cCPF    := BA0->BA0_CGC
       EndCase

       If cTipFat == "F" .and. BA1->BA1_TIPREG <> GETMV("MV_PLCDTGP")

		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Posiciona no Usuario Titular							                 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If ! BA1->(DBSeek(xFilial("BA1")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+GETMV("MV_PLCDTGP"))))
		       cMsg := STR0032+"    " + space(3) //"Usuario (BA1) nao cadastrado"
		       cMsg += STR0028 + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3) //"Titulo Pxf/Num/P: "
		       cMsg += STR0029 + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+GETMV("MV_PLCDTGP")) //"Usuario: "
		       aadd(aLog,cMsg)
	       	   BM1->(DbSkip())
	       	   Loop
		   Endif
		   
		   cUsrPri := substr(BA1->BA1_NOMUSR,1,40)
	       cCPF    := BA1->BA1_CPFUSR
	       
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Reposiciona o Usuario...	 							                 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   BA1->(DBSeek(xFilial("BA1")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)))
		   
	   Endif
	       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Alimenta data de inicio do contrato...							     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat $ "F#J"
		   dIniCon := BA1->BA1_DATINC
	   Else
		   dIniCon := BQB->BQB_DATINI
	   Endif
      
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Alimenta data de termino do contrato...							     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat $ "F#J"
		   dTerCon := VerifBloq(BA1->(BA1_CODINT + BA1_CODEMP + BA1_MATRIC),BA1->BA1_TIPREG,dEmiFim)
	   Else
		   dTerCon := BQB->BQB_DATFIN
	   Endif

       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa BI3-Produto Saude                                              ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA)))
	       cNaturez := strzero(val(BI3->BI3_TIPCON),1)
	       cCobert  := BI3->BI3_CODSEG
	   Else		  
		   If BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA)))
		       cNaturez := strzero(val(BI3->BI3_TIPCON),1)
		       cCobert  := BI3->BI3_CODSEG
		   Else    
		       cMsg := STR0033+"            " + space(3) //"Produto (BI3) nao cadastrado"
		       cMsg += STR0028 + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3) //"Titulo Pxf/Num/P: "
		       cMsg += STR0031 + BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC) //"Familia: "
		       aadd(aLog,cMsg)
		       BM1->(DBSkip())
		       Loop
		   Endif    
	   Endif

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Imprime linha da fatura se PJ...                					 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If cTipFat $ "J#E#R" .and. lPriFat
	   
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Imprime cabecalho...			                					 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If Li > nQtdLin
		       Livro1Cabec(cTitulo,cCabec1,cCabec2)
		   Endif
	   	   
	   	   cLinha  := Transform(nSeq,"@E 999,999") + Space(01)            
		   cLinha  += Transform(cNumTit,"@R XXX.XXXXXX") + Space(01)    
		   cLinha  += cNumSeq + Space(01) 								   
		   cLinha  += dtoc(dEmissao) + Space(01) 						   
		   cLinha  += dtoc(dVencto) + Space(01) 						   
		   cLinha  += "001" + Space(01)									   
		   cLinha  += cNumCon + Space(4) 
		   cLinha  += dtoc(dDatCan) + Space(09)
		   
		   Do Case
		      Case len(alltrim(cCPF)) == 11
		          cMascCpf := "@R XXX.XXX.XXX-XXXXXX"
		      Case len(alltrim(cCPF)) == 14
		          cMascCpf := "@R XX.XXX.XXX/XXXX-XX"
		      OtherWise
		          cMascCpf := "@R XXXXXXXXXXXXXXXXXX"
		   EndCase
		   
		   cLinha  += Transform(cCPF,cMascCpf) + Space(01)
		   cLinha  += cUsrPri + Space(01)
		   cLinha  += Transform(nValor ,"@E 99,999,999.99") + Space(01)
		   cLinha  += Transform(nJuros ,"@E  9,999,999.99") + Space(01)
		   cLinha  += Transform(nCusto ,"@E  9,999,999.99") + Space(01)
		   cLinha  += Transform(nVlrTot,"@E 99,999,999.99")
		
		   @ Li,nColuna pSay cLinha
		   Li ++ 		
		   
		   nSeq++

       Endif
	   
       lPrima  := .T.
       lPriFat := .F.
       aTmp    := {}
	   cChv    := BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC)

	   While BM1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT+BM1_CODINT+BM1_CODEMP+BM1_MATRIC) == (cChave+cChv) .and. ! BM1->(Eof())
           
		   cCodUsu := BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)
		   cCPF    := BA1->BA1_CPFUSR
		   nPos    := Ascan(aTmp,cCodUsu)
		   
		   If nPos = 0
		   	   Aadd(aTmp,cCodUsu)
		   Else
	       	   BM1->(DbSkip())
	       	   Loop
		   Endif

           If lPrima
           
           	   If cTipFat == "F"

			   	   cLinha  := Transform(nSeq,"@E 999,999") + Space(01)            
				   cLinha  += Transform(cNumTit,"@R XXX.XXXXXX") + Space(01)
				   cLinha  += cNumSeq + Space(01)
				   cLinha  += dtoc(dEmissao) + Space(01)
				   cLinha  += dtoc(dVencto) + Space(01)
				   cLinha  += "001" + Space(01)
				   cLinha  += cNumCon + Space(02)
				   cLinha  += dtoc(dIniCon) + Space(01)
				   cLinha  += dtoc(dTerCon) + Space(01) 						   
				   cLinha  += dtoc(dDatCan) + Space(02)
			       cLinha  += cNaturez + Space(02)
			       cLinha  += cCobert + Space(01)
				   
				   Do Case
				      Case len(alltrim(cCPF)) == 11
				          cMascCpf := "@R XXX.XXX.XXX-XXXXXX"
				      Case len(alltrim(cCPF)) == 14
				          cMascCpf := "@R XX.XXX.XXX/XXXX-XX"
				      OtherWise
				          cMascCpf := "@R XXXXXXXXXXXXXXXXXX"
				   EndCase
				   
				   cLinha  += Transform(cCPF,cMascCpf) + Space(01)
				   cLinha  += BM1->BM1_NOMUSR + Space(01)
				   cLinha  += Transform(nValor ,"@E 99,999,999.99") + Space(01)
				   cLinha  += Transform(nJuros ,"@E  9,999,999.99") + Space(01)
				   cLinha  += Transform(nCusto ,"@E  9,999,999.99") + Space(01)
				   cLinha  += Transform(nVlrTot,"@E 99,999,999.99")
				   
				   nSeq++
				
           	   Else

			   	   cLinha  := Space(72)            
				   cLinha  += dtoc(dIniCon) + Space(01) 						   
				   cLinha  += dtoc(dTerCon) + Space(11)
			       cLinha  += cNaturez + Space(02)
			       cLinha  += cCobert + Space(01)
				   
				   Do Case
				      Case len(alltrim(cCPF)) == 11
				          cMascCpf := "@R XXX.XXX.XXX-XXXXXX"
				      Case len(alltrim(cCPF)) == 14
				          cMascCpf := "@R XX.XXX.XXX/XXXX-XX"
				      OtherWise
				          cMascCpf := "@R XXXXXXXXXXXXXXXXXX"
				   EndCase
				   
				   cLinha  += Transform(cCPF,cMascCpf) + Space(01)
				   cLinha  += BM1->BM1_NOMUSR + Space(01)

           	   Endif
           
           Else
		   	   cLinha := Space(126)
           	   cLinha += BM1->BM1_NOMUSR
           Endif

		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Imprime cabecalho...			                					 ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If Li > nQtdLin
		       Livro1Cabec(cTitulo,cCabec1,cCabec2)
		   Endif

		   @ Li,nColuna pSay cLinha
		   Li ++ 		
		   
           lPrima := .F.

       	   BM1->(DbSkip())
	   EndDo

   EndDo

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acumula valores                                                   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nQtdEmit ++
   nParFatEmit += nValor
   nJurosEmit  += nJuros
   nCustoEmit  += nCusto
   nVlrTotEmit += nVlrTot

   SE1->(DbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Bops 00000117331                                                         ³
//³ Ponto de entrada PLSR40103                                               ³
//³ Objetivo do Ponto de Entrada é considerar informações que não foram      ³
//³ identificadas na rotina padrão, onde o padrão trata apenas informações   ³
//³ do Módulo PLS, e o ponto de entrada é para ajudar no tratamento de       ³
//³ informações externas ao PLS. E é necessário retornar valores.            ³
//³ acumulados para totalização do relatório.                                ³
//³ Retorna array com os valores acumulados no Ponto de Entrada              ³
//³                                                                          ³
//³ Parâmetros enviados:                                                     ³
//³  - Li      - Número da Linha                                             ³
//³  - nSeq    - Número da sequencia                                         ³
//³  - nJuros  - Valor de Juros                                              ³
//³  - nCusto  - Valor de Custo                                              ³
//³ Parâmetros recebidos:                                                    ³
//³  - nQtdEmit    - Quantidade acumulada de títulos selecionados            ³
//³  - nParFatEmit - Valor total menos total de custos                       ³
//³  - nJurosEmit  - Juros acumulados                                        ³
//³  - nCustoEmit  - Valor de custo acumulado                                ³
//³  - nVlrTotEmit - Valor total dos títulos selecionados                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPLSR40103
    aTotRet 	:= Execblock("PLSR4013",.F.,.F.,{Li,nSeq,nJuros,nCusto})
    nQtdEmit 	+= aTotRet[1]
   	nParFatEmit += aTotRet[2]
   	nJurosEmit  += aTotRet[3]
   	nCustoEmit  += aTotRet[4]
   	nVlrTotEmit += aTotRet[5]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona Operadora...					                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA0->(DbSeek(xFilial("BA0")+cOper))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime totalizador do livro...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLivro        

    If  Li+6 > nQtdLin
        Livro1Cabec(cTitulo,cCabec1,cCabec2)
    Endif

    @ Li,nColuna pSay ""
    Li ++ 

    @ Li,nColuna pSay replicate("=",nLimite)
    Li ++ 

    cLinha  := STR0034  //"Total Emitido: "
    cLinha  += Transform(nQtdEmit   ,"@E      9,999,999") + Space(01)
    cLinha  += space(142)
    cLinha  += Transform(nParFatEmit,"@E 99,999,999.99") + Space(01)
    cLinha  += Transform(nJurosEmit ,"@E  9,999,999.99") + Space(01)
    cLinha  += Transform(nCustoEmit ,"@E  9,999,999.99") + Space(01)
    cLinha  += Transform(nVlrTotEmit,"@E 99,999,999.99")
    @ Li, nColuna pSay cLinha                                                
    Li ++ 

    @ Li, nColuna pSay Replicate("=", nLimite)
    Li ++ 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Legenda...					                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    ImpLegenda(nQtdLin,nColuna)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime termo de encerramento...	                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !File("EncLvr.ini")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mensagem quando nao encontra o arquivo                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMsg := STR0035 + chr(13) //"Arquivo EncLvr.ini nao foi encontrado favor cria-lo "
		cMsg += STR0023 + cSigaadv + chr(13)										 //"no diretorio  "
		cMsg += STR0024 + chr(13) //"de acordo com o padrao da ANS "
		cMsg += STR0036 + chr(13)		 //"Obs.: Nao sera impresso o termo de encerramento do Livro "
		msgalert(cMsg,STR0037) //"EncLvr.ini nao encontrado"
		lLivro := .F.
	Else
		EncLvr()
    Endif

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime log de erros...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lLog .and. len(aLog) > 0
    Li := 99
    For i := 1 to len(aLog)
       If  Li > nQtdLin
           Livro1Cabec(cTitulo,cCabec1,cCabec2)
       Endif
       cLinha  := aLog[i]
       @ Li,nColuna pSay cLinha
       Li ++ 
    Next
    Roda(0,space(10),cTamanho)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(dbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera impressao                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  aReturn[5] == 1 
    Set Printer To
    Ourspool(wnRel)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do Relat¢rio                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

Function ImpLegenda(nQtdLin,nColuna)
Local aLegTmp1, aLegTmp2, nTmp, nTemp1, nTemp2, cLinha
	
	nTmp := 0
	aLegTmp1 := {}
    aLegTmp2 := {}
    
    If  Li+5 > nQtdLin
        Livro1Cabec(cTitulo,cCabec1,cCabec2)
    Else                     
	    For nTmp := 1 to 3
		    @ Li, nColuna pSay ""
	    	Li ++ 
	    Next	
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Natureza Juridica...				                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BII->(DbGoTop())
	
	While ! BII->(EOF())
        aadd(aLegTmp1,BII->BII_CODIGO + Space(1) + BII->BII_DESCRI)
		BII->(DbSkip())
	Enddo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cobertura...						                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BI6->(DbGoTop())
	
	While ! BI6->(EOF())
        aadd(aLegTmp2,BI6->BI6_CODSEG + Space(1) + BI6->BI6_DESCRI)
		BI6->(DbSkip())
	Enddo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime...							                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTemp1 := len(aLegTmp1)
	nTemp2 := len(aLegTmp2)
	nTemp  := nTemp1
	If nTemp2 > nTemp1
		nTemp := nTemp2
	Endif

	For nTmp:=1 to nTemp
	    If  Li > nQtdLin
	        Livro1Cabec(cTitulo,cCabec1,cCabec2)
	    Endif
		If nTmp == 1
			cLinha := STR0038 //"Natureza: "
		Else	
			cLinha := Space(10)
		Endif
	    If nTmp <= nTemp1
	    	cLinha += aLegTmp1[nTmp] + Space(5)
	    Else	
	    	cLinha += Space(39)
	    Endif
		If nTmp == 1
			cLinha += STR0039 //"Cobertura: "
		Else	
			cLinha += Space(11)
		Endif
	    If nTmp <= nTemp2
	    	cLinha += aLegTmp2[nTmp]
	    Endif

	    @ Li, nColuna pSay cLinha
	    Li ++ 
	Next

Return

Function VerifBloq(cMatricula,cTipoReg,dFim)
Local cBCAName, cQryBloq, lBlqAns, dDatBlo

   dDatBlo  := stod("        ")
   cBCAName := RetSQLName("BCA")

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se o usuario esta bloqueado. 							     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cQryBloq  := " SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ FROM " + cBCAName
   cQryBloq  += " WHERE BCA_FILIAL = '" + xFilial("BCA") + "' AND BCA_FILIAL = '" + xFilial("BCA") + "' AND BCA_MATRIC = '" + cMatricula + "' AND"
   cQryBloq  += " BCA_TIPREG = '" + cTipoReg + "' AND"
   cQryBloq  += " BCA_DATA <= '" + dtos(dFim) + "' AND "	
   cQryBloq  += cBCAName + ".D_E_L_E_T_ <> '*' "
   cQryBloq  += " ORDER BY BCA_DATA, R_E_C_N_O_"
   PLSQuery(cQryBloq,"BCAQRY")

   lBlqAns := .F.

   While ! BCAQRY->(eof())
	
	   lBlqAns := .F.
   	   	   			
	   do case 
	      case BCAQRY->BCA_NIVBLQ == 'U' // Nivel de Usuario
	         If BG3->(dbSeek(xFilial("BG3")+BCAQRY->BCA_MOTBLO))
	            If ! empty(BG3->BG3_BLQANS)
				   lBlqAns := .T.
				Endif	
	         Endif
		  case BCAQRY->BCA_NIVBLQ == 'F' // Nivel de Familia
		     If BG1->(dbSeek(xFilial("BG1")+BCAQRY->BCA_MOTBLO))
		        If ! empty(BG1->BG1_BLQANS)
		           lBlqAns := .T.
		        Endif	
		     Endif
		  case BCAQRY->BCA_NIVBLQ == 'S' // Nivel de Sub-Contrato
		     If BQU->(dbSeek(xFilial("BQU")+BCAQRY->BCA_MOTBLO))
		        If ! empty(BQU->BQU_BLQANS)
		           lBlqAns := .T.
		        Endif	
		     Endif
	   endcase
	
	   If lBlqAns .and. BCAQRY->BCA_TIPO == "0" // Bloqueio
	      dDatBlo := BCAQRY->BCA_DATA
	   Else
	      dDatBlo := stod("        ")
	   Endif 

	   BCAQRY->(dbSkip())
   Enddo

   BCAQRY->(DbCloseArea())

Return dDatBlo   

Function Livro1Cabec(cTitulo,cCabec1,cCabec2)
    
	Li := 2

    @ Li, nColuna pSay replicate("=",nLimite)
    Li++
    @ Li, nColuna pSay Space(65) + cTitulo + space(60) + STR0040 + strzero(nPagina,3) //"Pagina: "
    Li++
    @ Li, nColuna pSay replicate("=",nLimite)
    Li++
    @ Li, nColuna pSay cCabec1
    Li++
    @ Li, nColuna pSay cCabec2
    Li++
    @ Li, nColuna pSay replicate("-",nLimite)
    Li++

	nPagina++    

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lvr1SX1   ºAutor  ³Microsiga PLS        º Data ³  29/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o pergunte padrao                                       º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lvr1SX1()
Local aRegs	:=	{}
//Verifica versao e corrige o pergunte
If PlsGetVersao() >= 8
	If SX1->(msSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"03"))
		If Alltrim(SX1->X1_F3) == "B89" 
			   If SX1->(msSeek(cPerg+"09"))	
		           SX1->(RecLock("SX1",.F.))
	    	       SX1->(dbDelete())
	        	   SX1->(msUnLock())
	           Endif
	    Endif
	Endif
Endif
//VEFIRICA ALTERACAO DO SX1 E DELETA A ULTIMA PERGUNTA PARA QUE SEJA CRIADO NOVAMENTE
If  SX1->(msSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"08"))
	If SX1->X1_GSC <> "C" .OR. Alltrim(SX1->X1_DEF01) <> "Livro"
		   If SX1->(msSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"09"))
	           SX1->(RecLock("SX1",.F.))
    	       SX1->(dbDelete())
        	   SX1->(msUnLock())
           Endif
    Endif
Endif
//CASO NAO TENHA AS PERGUNTAS E CRIADO NO SX1
If  ! SX1->(msSeek(cPerg+Space(Len(SX1->X1_GRUPO)- Len(cPerg))+"09"))
    While .T.
       If  SX1->(msSeek(cPerg))
           SX1->(RecLock("SX1",.F.))
           SX1->(dbDelete())
           SX1->(msUnLock())
       Else
           Exit
       Endif
    Enddo
Endif

aadd(aRegs,{cPerg,"01","Data De            ?","","","mv_ch1","D", 8,0,0,"G","","mv_par01",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Data Ate           ?","","","mv_ch2","D", 8,0,0,"G","","mv_par02",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"03","Operadora          ?","","","mv_ch3","C", 4,0,0,"G","","mv_par03",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
aadd(aRegs,{cPerg,"04","Grupo Empr. De     ?","","","mv_ch4","C", 4,0,0,"G","","mv_par04",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"05","Grupo Empr. Ate    ?","","","mv_ch5","C", 4,0,0,"G","","mv_par05",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"06","Custo Pessoa Fisica?","","","mv_ch6","N",17,2,0,"G","","mv_par06",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"07","Custo Pessoa Jurid.?","","","mv_ch7","N",17,2,0,"G","","mv_par07",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"08","Imprime            ?","","","mv_ch8","N", 1,0,3,"C","","mv_par08","Livro"   ,"","","","","Ocorrencias","","","","","Ambos"	  ,"","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"09","Mot Baixa Cancelam. ","","","mv_ch9","C", 3,0,0,"G","","mv_par09",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",""   ,""})

PlsVldPerg( aRegs )

Return()
