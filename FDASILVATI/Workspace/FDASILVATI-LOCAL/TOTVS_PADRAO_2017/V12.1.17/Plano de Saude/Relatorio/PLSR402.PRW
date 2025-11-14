
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "topconn.CH"

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR402 Ё Autor Ё Thiago Machado Correa  Ё Data Ё 03/06/04 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Livro 02 ANS - Contraprestacoes Recebidas e Canceladas     Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR402()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSR402()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis padroes para todos os relatorios...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cDesc2            := ""
Local cDesc3            := ""
Local aOrdens           := {"Documento"}
Local cAlias            := "SE1"
Local lCent := __SetCentury() // Salva formato ano/data 2 ou 4 digitos

Private wnrel
Private cNroLvr     	:= "0002"
Private cDesc1          := FunDesc() //"ContraprestaГУes Recebidas"
Private cTitulo     	:= FunDesc() //"ContraprestaГУes Recebidas"
Private cCabec1     	:= "Nro Seq Titulo     Documento    Emissao  Vencto   Pcl Contrato         Inicio   Termino Est Data    Nat Cob CNPJ/CPF           Nome do Usuario Principal                       Valor        Juros        Custo     Vlr Total"
Private cCabec2     	:= "                                                                                                            CPF do Titular     Nome do Titular/Dependentes"
Private cNomeProg   	:= "PLSR402"
Private cPerg       	:= "PLR402"
Private Li          	:= 01
Private m_pag       	:= 1
Private aReturn     	:= { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }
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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cOper, cEmpIni, cEmpFim, nValPF, nValPJ
Private lPLSR40201 := Existblock("PLSR40201")
Private lPLSR40202 := Existblock("PLSR40202")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel := "PLSR402"
wnRel := SetPrint(cAlias, wnRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,,cTamanho,,lFiltro, lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi cancelada a operacao                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nLastKey  == 27
    Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa parametros do relatorio...                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)
dBaiIni  := mv_par01
dBaiFim  := mv_par02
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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Emite relat╒rio                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
__SetCentury( "off" )   // habilita ano para 2 digitos
RptStatus({|| PLSR402IMP() },cDesc1,"Processando...")
__SetCentury(If(lCent,"on","off")) // Retorna formato ano salvo anteriormente 2 ou 4 digitos
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   ЁPLSR402IMPЁ Autor Ё Thiago Machado Correa Ё Data Ё 03/06/04 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio...                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/

Static Function PLSR402IMP()
Local i
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nQtdLin  := 64
Local cSQL
Local cSE1Name := RetSQLName("SE1")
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
Local dVencto
Local nValor   := 0
Local nJuros   := 0
Local nVlrTot  := 0
Local nCusto   := 0
Local nQtdRece    := 0
Local nParFatRece := 0
Local nJurosRece  := 0
Local nCustoRece  := 0
Local nVlrTotRece := 0
Local nQtdCanc    := 0
Local nParFatCanc := 0
Local nJurosCanc  := 0
Local nCustoCanc  := 0
Local nVlrTotCanc := 0
Local cCodUsu   := ""
Local nPos      := 0
Local cChave    := ""
Local cChv      := ""
Local lPrima    := .T. 
Local lPriFat   := .T.
Local lRec      := .F.
Local lCanc     := .F.
Local lRest     := .F.
Local dData     := stod("")                            
Local nInfEsp	:= 0
Local aTotEsp 	:= {}
Local cMvPLCDTGP := GETMV("MV_PLCDTGP")

Private cTipFat := ""

cTitulo := alltrim(Upper(cTitulo)) + "   -   Periodo: " + dtoc(dBaiIni) + " a " + dtoc(dBaiFim) 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa vetor com log de ocorrencias                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aLog := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada PLSR40201                                               Ё
//Ё Retorna campos (separados por virgula) para o select da query no SE1,    Ё
//Ё campos estes que poderao ser utilizados no ponto de entrada PLSR40202    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCampos := ""
If  lPLSR40201
    cCampos := Execblock("PLSR40201",.F.,.F.)
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona Operadora...					                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(DbSeek(xFilial("BA0")+cOper))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Prepara Query para Regua...                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := " SELECT COUNT(*) QTD "
cSQL += " FROM " + cSE1Name
cSQL += " WHERE E1_FILIAL =  '" + xFilial("SE1") + "' AND "
cSQL +=       " E1_CODINT =  '" + cOper          + "' AND "
cSQL +=       " E1_CODEMP >= '" + cEmpIni        + "' AND "
cSQL +=       " E1_CODEMP <= '" + cEmpFim        + "' AND "
cSQL +=       " E1_BAIXA  >= '" + dtos(dBaiIni)  + "' AND "
cSQL +=       " E1_BAIXA  <= '" + dtos(dBaiFim)  + "' AND "
cSQL += cSE1Name + ".D_E_L_E_T_ <> '*' "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acrescenta filtro informado pelo usuario na funcao setprint              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7])+" ) "
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha o arquivo SE1, para abri-lo com a query                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SE1->(dbCloseArea())
PLSQuery(cSQL,"SE1")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Prepara Regua...    			                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetRegua(SE1->QTD)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT E1_PREFIXO, E1_NUM   , E1_PARCELA, E1_CODINT, E1_CODEMP, E1_MATRIC,  "
cSQL += "       E1_EMISSAO, E1_VENCTO, E1_VALOR  , E1_BAIXA , E1_TIPO  , E1_CLIENTE, "
cSQL += "       E1_LOJA   , E1_JUROS , E1_TIPREG , E1_CONEMP, E1_VERCON, E1_SUBCON,  "
cSQL += "       E1_VERSUB "
If  ! empty(cCampos)
     cSQL += "," + alltrim(cCampos) + " "
Endif
cSQL += " FROM " + cSE1Name
cSQL += " WHERE E1_FILIAL =  '" + xFilial("SE1") + "' AND "
cSQL +=       " E1_CODINT =  '" + cOper          + "' AND "
cSQL +=       " E1_CODEMP >= '" + cEmpIni        + "' AND "
cSQL +=       " E1_CODEMP <= '" + cEmpFim        + "' AND "
cSQL +=       " E1_BAIXA  >= '" + dtos(dBaiIni)  + "' AND "
cSQL +=       " E1_BAIXA  <= '" + dtos(dBaiFim)  + "' AND "
cSQL += cSE1Name + ".D_E_L_E_T_ <> '*' "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acrescenta filtro informado pelo usuario na funcao setprint              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7])+" ) "
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena relatorio...										                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL += " ORDER BY E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO "

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha o arquivo SE1, para abri-lo com a query                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SE1->(dbCloseArea())
PLSQuery(cSQL,"SE1")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime termo de abertura...		                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! SE1->(Eof())
	If lLivro
		If !File("AbrLvr.ini")
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Mensagem quando nao encontra o arquivo                                   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cMsg := "Arquivo AbrLvr.ini nao foi encontrado favor cria-lo " + chr(13)
			cMsg += "no diretorio  " + cSigaadv + chr(13)
			cMsg += "de acordo com o padrao da ANS " + chr(13)
			cMsg += "Obs.: Nao sera impresso o termo de abertura e encerramento do Livro " + chr(13)
			msgalert(cMsg,"AbrLvr.ini nao encontrado")
			lLivro := .F.
		Else
			AbrLvr()
		Endif
	Endif
Else
	lLivro := .F.
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa SE1-Contas a Receber                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! SE1->(Eof())
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Incrementa Regua...			                                         Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	IncRegua()
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se foi cancelada a impressao                                 Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  Interrupcao(lAbortPrint)
		Li ++
		@ Li, nColuna pSay PLSTR0002
		Exit
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ponto de entrada PLSR40202                                            Ё
	//Ё Retorna .T./.F., indicando se o registro do SE1 deve ou nao ser       Ё
	//Ё incluido no livro da ANS                                              Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  lPLSR40202
		If  ! Execblock("PLSR40202",.F.,.F.)
			SE1->(DBSkip())
			Loop
		Endif
	EndIf
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pocisiona BBT...      					                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ! BBT->(DBSeek(xFilial("BB7")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
		SE1->(DBSkip())
		Loop
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pocisiona BG9...      					                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ! BG9->(DBSeek(xFilial("BG9")+BBT->(BBT_CODOPE+BBT_CODEMP)))
		SE1->(DBSkip())
		Loop
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pocisiona BT5...      					                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If val(BBT->BBT_CONEMP+BBT->BBT_VERCON) > 0
		If ! BT5->(DBSeek(xFilial("BT5")+BBT->(BBT_CODOPE+BBT_CODEMP+BBT_CONEMP+BBT_VERCON)))
			SE1->(DBSkip())
			Loop
		Endif
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa variaveis de controle...                                   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lRec  := .F.
	lCanc := .F.
	lRest := .F.
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa variaveis                                                  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dEmissao  := SE1->E1_EMISSAO
	dVencto   := SE1->E1_VENCTO
	cNumTit   := SE1->(E1_PREFIXO + E1_NUM)
	nValor    := SE1->E1_VALOR
	cNumSeq   := BBT->BBT_CODIGO
	dData     := stod("")
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se foi cancelado                                          Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  SE5->(DbSeek(xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
		If  SE5->E5_MOTBX == cMotbx
			lCanc := .T.
		Endif
	Endif
	
	dData := SE1->E1_BAIXA
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica tipo de faturamento...			                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If BG9->BG9_TIPO == "1" // PF
		cTipFat := "F"
		
	Else
		If BT5->BT5_INTERC <> '1'
			cTipFat := "J" // PJ
			
		Elseif val(BT5->BT5_TIPOIN) <> val(GetNewPar("MV_PLSCDIE","1"))
			cTipFat := "E" // Eventual
		Else
			cTipFat := "R" // Repasse
		Endif
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pocisiona BM1...      					                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ! BM1->(DBSeek(xFilial("BM1")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
		SE1->(DBSkip())
		Loop
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pocisiona SA1...      					                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ! SA1->(DbSeek(xFilial("SA1")+SE1->(E1_CLIENTE+E1_LOJA)))
		SE1->(DBSkip())
		Loop
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Alimenta custo para emissao da cobranca...						     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If BG9->BG9_TIPO == "1"
		nCusto := nValPF
	Else
		nCusto := nValPJ
	Endif
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Alimenta valores da fatura...									     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nValor  := ( SE1->E1_VALOR - nCusto )
	nVlrTot := SE1->E1_VALOR
	lPriFat := .T.
	
	cChave := BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT)
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Percorre todos Usuarios do Titulo...		                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT) == cChave .and. ! BM1->(eof())
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona Versao do Contrato...						                 Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If ! (BM1->BM1_VALOR > 0)
			BM1->(DbSkip())
			Loop
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona Versao do Contrato...						                 Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cTipFat <> "F"
			If ! BQB->(DBSeek(xFilial("BQB")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_CONEMP+BM1_VERCON)))
				cMsg := "Versao do Contrato (BQB) nao cadastrado    " + space(3)
				cMsg += "Titulo Pxf/Num/P: " + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3)
				cMsg += "Usuario: " + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)
				aadd(aLog,cMsg)
				BM1->(DbSkip())
				Loop
			Endif
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona a Familia									                 Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If ! BA3->(DBSeek(xFilial("BA3")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC)))
			cMsg := "Familia (BA3) nao cadastrado    " + space(3)
			cMsg += "Titulo Pxf/Num/P: " + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3)
			cMsg += "Familia: " + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC)
			aadd(aLog,cMsg)
			BM1->(DbSkip())
			Loop
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona o Usuario 									                 Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If ! BA1->(DBSeek(xFilial("BA1")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)))
			cMsg := "Usuario (BA1) nao cadastrado    " + space(3)
			cMsg += "Titulo Pxf/Num/P: " + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3)
			cMsg += "Usuario: " + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)
			aadd(aLog,cMsg)
			BM1->(DbSkip())
			Loop
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pocisiona BA0...      					                             Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cTipFat $ "E#R"
			If ! BA0->(DBSeek(xFilial("BA0")+BA1->BA1_OPEORI))
				SE1->(DBSkip())
				Loop
			Endif
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Alimenta o numero do contrato...									     Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
		
		If cTipFat == "F" .and. BA1->BA1_TIPREG <> cMvPLCDTGP
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Posiciona no Usuario Titular							                 Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ! BA1->(DBSeek(xFilial("BA1")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+cMvPLCDTGP)))
				cMsg := "Usuario (BA1) nao cadastrado    " + space(3)
				cMsg += "Titulo Pxf/Num/P: " + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3)
				cMsg += "Usuario: " + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+cMvPLCDTGP)
				aadd(aLog,cMsg)
				BM1->(DbSkip())
				Loop
			Endif
			
			cUsrPri := substr(BA1->BA1_NOMUSR,1,40)
			cCPF    := BA1->BA1_CPFUSR
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Reposiciona o Usuario...	 							                 Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			BA1->(DBSeek(xFilial("BA1")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)))
			
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Alimenta data de inicio do contrato...							     Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cTipFat $ "F#J"
			dIniCon := BA1->BA1_DATINC
		Else
			dIniCon := BQB->BQB_DATINI
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Alimenta data de termino do contrato...							     Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cTipFat $ "F#J"
			dTerCon := VerifBloq(BA1->(BA1_CODINT + BA1_CODEMP + BA1_MATRIC),BA1->BA1_TIPREG,dBaiFim)
		Else
			dTerCon := BQB->BQB_DATFIN
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acessa BI3-Produto Saude                                              Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA)))
			cNaturez := strzero(val(BI3->BI3_TIPCON),1)
			cCobert  := BI3->BI3_CODSEG
		Else
			If BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA)))
				cNaturez := strzero(val(BI3->BI3_TIPCON),1)
				cCobert  := BI3->BI3_CODSEG
			Else
				cMsg := "Produto (BI3) nao cadastrado            " + space(3)
				cMsg += "Titulo Pxf/Num/P: " + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3)
				cMsg += "Familia: " + BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)
				aadd(aLog,cMsg)
				BM1->(DBSkip())
				Loop
			Endif
		Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime linha da fatura se PJ...                					 Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cTipFat $ "J#E#R" .and. lPriFat
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Imprime cabecalho...			                					 Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If Li > nQtdLin
				Livro2Cabec(cTitulo,cCabec1,cCabec2)
			Endif
			
			cLinha  := Transform(nSeq,"@E 999,999") + Space(01)
			cLinha  += Transform(cNumTit,"@R XXX.XXXXXX") + Space(01)
			cLinha  += cNumSeq + Space(01)
			cLinha  += dtoc(dEmissao) + Space(01)
			cLinha  += dtoc(dVencto) + Space(01)
			cLinha  += "001" + Space(01)
			cLinha  += cNumCon + Space(3)
			cLinha  += IIF(lCanc,"C","R") + Space(2)
			cLinha  += dtoc(dData) + Space(8)
			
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
			cLinha  += Transform(nValor ,"@E  9,999,999.99") + Space(01)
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
					cLinha  += cNumCon + Space(01)
					cLinha  += dtoc(dIniCon) + Space(01)
					cLinha  += dtoc(dTerCon) + Space(01)
					cLinha  += IIF(lCanc,"C","R") + Space(2)
					cLinha  += dtoc(dData) + Space(1)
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
					cLinha  += Transform(nValor ,"@E  9,999,999.99") + Space(01)
					cLinha  += Transform(nJuros ,"@E  9,999,999.99") + Space(01)
					cLinha  += Transform(nCusto ,"@E  9,999,999.99") + Space(01)
					cLinha  += Transform(nVlrTot,"@E 99,999,999.99")
					
					nSeq++
					
				Else
					
					cLinha  := Space(71)
					cLinha  += dtoc(dIniCon) + Space(01)
					cLinha  += dtoc(dTerCon) + Space(13)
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
				cLinha := Space(127)
				cLinha += BM1->BM1_NOMUSR
			Endif
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Imprime cabecalho...			                					 Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If Li > nQtdLin
				Livro2Cabec(cTitulo,cCabec1,cCabec2)
			Endif
			
			@ Li,nColuna pSay cLinha
			Li ++
			
			lPrima := .F.
			
			BM1->(DbSkip())
		EndDo
		
	EndDo
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula valores                                                   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ! lCanc
		nQtdRece++
		nParFatRece += nValor
		nJurosRece  += nJuros
		nCustoRece  += nCusto
		nVlrTotRece += nVlrTot
	Else
		nQtdCanc ++
		nParFatCanc += nValor
		nJurosCanc  += nJuros
		nCustoCanc  += nCusto
		nVlrTotCanc += nVlrTot
	Endif
	
	SE1->(DbSkip())
EndDo

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Executa ponto de entrada para impressao de informacoes do usuario...     |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Existblock("PLR402IE")
	aTotEsp := ExecBlock("PLR402IE",.f.,.f.,{	dBaiIni,dBaiFim,cOper,cEmpIni,cEmpFim,nValPF,nValPJ,;
												nImprime,cMotbx,cTitulo,cCabec1,cCabec2,Li,nQtdLin,nSeq})
Endif

If Len(aTotEsp) > 0
	Li := aTotEsp[1]
	For nInfEsp := 1 To Len(aTotEsp[2])
		If aTotEsp[2][nInfEsp][01] == "R"
			nQtdRece++
			nParFatRece += aTotEsp[2][nInfEsp][02]
			nJurosRece	+= aTotEsp[2][nInfEsp][03]
			nCustoRece 	+= aTotEsp[2][nInfEsp][04]
			nVlrTotRece += aTotEsp[2][nInfEsp][05]
    	Else
			nQtdCanc++
			cLinha  += space(140)
			nParFatCanc += aTotEsp[2][nInfEsp][02]
			nJurosCanc	+= aTotEsp[2][nInfEsp][03]
			nCustoCanc	+= aTotEsp[2][nInfEsp][04]
			nVlrTotCanc += aTotEsp[2][nInfEsp][05]
    	Endif		
	Next
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona Operadora...					                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(DbSeek(xFilial("BA0")+cOper))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime totalizador do livro...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lLivro

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Titulos Baixados...					                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  Li+6 > nQtdLin
		Livro2Cabec(cTitulo,cCabec1,cCabec2)
	Endif
	@ Li,nColuna pSay ""
	Li ++
	@ Li,nColuna pSay replicate("=",nLimite)
	Li ++
	cLinha  := "Total Recebido:  "
	cLinha  += Transform(nQtdRece   ,"@E      9,999,999") + Space(01)
	cLinha  += space(140)
	cLinha  += Transform(nParFatRece,"@E 99,999,999.99") + Space(01)
	cLinha  += Transform(nJurosRece ,"@E  9,999,999.99") + Space(01)
	cLinha  += Transform(nCustoRece ,"@E  9,999,999.99") + Space(01)
	cLinha  += Transform(nVlrTotRece,"@E 99,999,999.99")
	@ Li, nColuna pSay cLinha
	Li ++
	@ Li, nColuna pSay Replicate("=", nLimite)
	Li ++
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Titulos Cancelados...				                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cLinha  := "Total Cancelado: "
	cLinha  += Transform(nQtdCanc   ,"@E      9,999,999") + Space(01)
	cLinha  += space(140)
	cLinha  += Transform(nParFatCanc,"@E 99,999,999.99") + Space(01)
	cLinha  += Transform(nJurosCanc ,"@E  9,999,999.99") + Space(01)
	cLinha  += Transform(nCustoCanc ,"@E  9,999,999.99") + Space(01)
	cLinha  += Transform(nVlrTotCanc,"@E 99,999,999.99")
	@ Li, nColuna pSay cLinha
	Li ++
	@ Li, nColuna pSay Replicate("=", nLimite)
	Li ++
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime Legenda...					                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ImpLegenda(nQtdLin,nColuna)
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime termo de encerramento...	                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !File("EncLvr.ini")
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Mensagem quando nao encontra o arquivo                                   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cMsg := "Arquivo EncLvr.ini nao foi encontrado favor cria-lo " + chr(13)
		cMsg += "no diretorio  " + cSigaadv + chr(13)
		cMsg += "de acordo com o padrao da ANS " + chr(13)
		cMsg += "Obs.: Nao sera impresso o termo de encerramento do Livro " + chr(13)
		msgalert(cMsg,"EncLvr.ini nao encontrado")
		lLivro := .F.
	Else
		EncLvr()
	Endif

Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime log de erros...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  lLog .and. len(aLog) > 0
	Li := 99
	For i := 1 to len(aLog)
		If  Li > nQtdLin
			Livro2Cabec(cTitulo,cCabec1,cCabec2)
		Endif
		cLinha  := aLog[i]
		@ Li,nColuna pSay cLinha
		Li ++
	Next
	Roda(0,space(10),cTamanho)
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SE1->(dbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera impressao                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5] == 1
	Set Printer To
	Ourspool(wnRel)
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

Function Livro2Cabec(cTitulo,cCabec1,cCabec2)

Li := 2

@ Li, nColuna pSay replicate("=",nLimite)
Li++
@ Li, nColuna pSay Space(65) + cTitulo + space(60) + "Pagina: " + strzero(nPagina,3)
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