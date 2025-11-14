
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "topconn.CH"  
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR403 Ё Autor Ё Thiago Machado Correa  Ё Data Ё 15/06/04 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Livro 03 ANS - Registros de eventos conhecidos             Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR403()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSR403()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis padroes para todos os relatorios...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cNomeProg   := "PLSR403"
Private nCaracter   := 15
Private cTamanho    := "G"
Private cNroLvr     := "0003"
Private cTitulo     := "Registro de Eventos Conhecidos"
Private cDesc1      := "Registro de Eventos Conhecidos"
Private cDesc2      := ""
Private cDesc3      := ""
Private cCabec1     := ""
Private cCabec2     := ""                                                                  
Private cAlias      := "BD6"
Private cPerg       := "PLR403"
Private wnRel       := "PLSR403"
Private Li         	:= 01
Private nLi         := 01
Private m_pag       := 1
Private aReturn     := { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }
Private lAbortPrint := .F.                                                                       
Private aOrdens     := {"Matricula"}
Private lDicion     := .F.
Private lCompres    := .F.
Private lCrystal    := .F.
Private lFiltro     := .T.
Private nColuna     := 00
Private nLimite     := 220 
Private nPagina     := 1
Private cOper       := ""
Private cSigaadv 	:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() )))  //Windows

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1 e SXB						                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AtuSXB()
Lvr1SX1()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnRel := SetPrint(cAlias,wnRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,lCompres,cTamanho,{},lFiltro,lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё VerIfica se foi cancelada a operacao                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nLastKey  == 27
    Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa parametros do relatorio...                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.) 

dDatIni  := mv_par01
dDatFim  := mv_par02
cOper    := mv_par03
cEmpIni  := mv_par04
cEmpFim  := mv_par05
nImprime := mv_par06 

Do Case
    Case nImprime == 1 // Imprime somente Livro
	    lLivro := .T.
        lLog   := .F.
    Case nImprime == 2 // Imprime somente log de ocorrencias
        lLivro := .F.
        lLog   := .T.
    Case nImprime == 3 // Imprime ambos
    	lLivro := .T.
        lLog   := .T.
EndCase        
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura cabecalho                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(dtoc(dDatIni)) == 10
	cCabec1 := "Nro Seq  Numero do Evento        Contrato                         Nat  Cob Conhec.    Nome do Usuario Principal              CNPJ/CPF           Usuario do Evento                      Evento     Vct Ctr.             Valor"
Else
	cCabec1 := "Nro Seq  Numero do Evento        Contrato                         Nat  Cob  Conhec.   Nome do Usuario Principal               CNPJ/CPF            Usuario do Evento                       Evento    Vct Ctr.           Valor"
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Emite relat╒rio                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde( {|| IMPPLSR403() }, cDesc1 ,"", .T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   ЁIMPPLSR403Ё Autor Ё Thiago Machado Correa Ё Data Ё 15/06/04 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio...                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function IMPPLSR403()   

Local i
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nQtdLin     := 65
Local cSQL        := ""
Local nOrdSel     := aReturn[8] 
Local cBD6Name    := RetSQLName("BD6")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do relatorio...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nSeq        := 0
Local dTerCon             //Termino do Contrato
Local cNumEve             //Numero do evento
Local dDatCon             //data do conhecimento do evento
Local dDatEve             //data da ocorrencia do evento
Local cUsuEve             //nome do usuario do evento
Local cNumCon             //Numero do contrato
Local cUsrPri             //nome do usuario principal
Local cCPF                //cnpj do usuario principal
Local cNaturez            //natureza
Local cCobert             //cobertura
Local nValor      := 0   //valor do evento
Local nTotProEmit := 0
Local nTotCreEmit := 0
Local nTotTotEmit := 0 
Local cChave      := ""
Local cCodCli     := ""
Local cLoja       := ""
Local cTipFat     := ""

cTitulo := alltrim(Upper(cTitulo)) + " - Periodo: " + dtoc(dDatIni) + " a " + dtoc(dDatFim)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa vetor com log de ocorrencias                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aLog := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTxt(PLSTR0001) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA3->(DBSetOrder(1)) // Familia/Usuario
BD1->(DBSetOrder(1)) // Locais de Atendimento
BA1->(DBSetOrder(2)) // Usuarios
BAU->(DBSetOrder(1)) // RDA
BI3->(DBSetOrder(1)) // Produto Saude
BQC->(DBSetOrder(1)) // Sub-Contrato
BT5->(DBSetOrder(1)) // Contrato
BG9->(DBSetOrder(1)) // Grupo/Empresa
SA1->(DBSetOrder(1)) // Cliente
BQU->(DbSetOrder(1)) // Bloqueio Sub-Contrato
BG1->(DbSetOrder(1)) // Bloqueio Familia
BG3->(DbSetOrder(1)) // Bloqueio Usuario
BA0->(DbSetOrder(1)) // Operadora
BQB->(DbSetOrder(1)) // Versoes dos Contratos

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona Operadora...					                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(DbSeek(xFilial("BA0")+cOper))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := " SELECT BD6_CODPEG, BD6_NUMERO, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, "
cSQL +=        " BD6_TIPREG, BD6_DTDIGI, BD6_CODPRO, BD6_VLRPAG, BD6_CODLOC, " 
cSQL +=        " BD6_CODLDP, BD6_NOMUSR, BD6_DATPRO, BD6_CODOPE, BD6_CODRDA  "
cSQL += " FROM " + cBD6Name 
cSQL += " WHERE BD6_FILIAL =        '" + xFilial("BD6") + "' AND "
cSQL +=       " BD6_CODOPE =        '" + cOper          + "' AND "
cSQL +=       " BD6_OPERDA =        '" + cOper          + "' AND "
cSQL +=       " (BD6_CODEMP BETWEEN '" + cEmpIni        + "' AND '"  + cEmpFim       + "') AND "
cSQL +=       " (BD6_DTDIGI BETWEEN '" + dtos(dDatIni)  + "' AND '"  + dtos(dDatFim) + "') AND "
cSQL +=       " BD6_FASE IN ('3','4') AND "
cSQL +=       " BD6_SITUAC = '1' AND " 
cSQL += cBD6Name + ".D_E_L_E_T_ <> '*' "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se houver filtro executa parse para converter expressoes adv para SQL    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! Empty(aReturn[7])
   cSQL += " AND (" + PLSParSQL(aReturn[7])+" ) "
Endif     
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё De acordo com a ordem....                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nOrdSel == 1
    cSQL += "ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO"
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha o arquivo BD6, para abri-lo com a query                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BD6->(dbCloseArea())
PLSQuery(cSQL,"BD6")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime termo de abertura...		                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! BD6->(Eof())
	If lLivro
		If !File("AbrLvr.ini")
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Mensagem quando nao encontra o arquivo                                   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cMsg := "O arquivo 'AbrLvr.ini' nЦo foi encontrado. Favor criА-lo no diretСrio" + chr(13)
			cMsg += "'" + cSigaadv + "'" + chr(13)							
			cMsg += "de acordo com o padrЦo da ANS " + chr(13)
			cMsg += "Obs.: NЦo serА impresso o termo de abertura e encerramento do Livro " + chr(13)
			msgalert(cMsg,"AbrLvr.ini nЦo encontrado")
			lLivro := .F.
		Else
			AbrLvr()
		EndIf
	EndIf
Else
	lLivro := .F.
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa BD6-Eventos de Contas Medicas                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BD6->(Eof())

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё VerIfica se foi cancelada a impressao                                 Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  Interrupcao(lAbortPrint)
       Li ++
       @ Li, nColuna pSay PLSTR0002
       Exit
   EndIf                       
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Mensagem de processamento                                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   MsProcTXT("Imprimindo "+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)+"...")
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa BA1-Usuario                                                    Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! BA1->(DBSeek(xFilial("BA1")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
//     cMsg += "Usuario: " + BD6->(BD6_CODUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) --> 09/11/2005 - Sandro
       cMsg += "Usuario: " + BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
       aadd(aLog,cMsg)
       BD6->(DBSkip())
       Loop
   EndIf

   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa BA3-Familia                                                 Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  ! BA3->(DBSeek(xFilial("BA3")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)))
       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
       cMsg += "Usuario: " + BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC)
       aadd(aLog,cMsg)
       BD6->(DBSkip())
       Loop
   EndIf

   If BA3->BA3_TIPOUS <> "1"
   
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Acessa Sub-Contrato...			                                     Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
	       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	       aadd(aLog,cMsg)
	       BD6->(DBSkip())
	       Loop
	   EndIf    
	
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Acessa Contrato...			                                         Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
	       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
	       aadd(aLog,cMsg)
	       BD6->(DBSkip())
	       Loop
	   EndIf    
	   
   EndIf	
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa Grupo/Empresa...			                                     Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BD6->(DBSkip())
       Loop
   EndIf    

   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa BD1-Local de atendimento									  Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  ! BD1->(DBSeek(xFilial("BD1")+BD6->BD6_CODOPE+BD6->BD6_CODLOC))
       cMsg := "Local de Atendimento nao cadastrado     " + space(3)
       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
       cMsg += "Local: " + BD6->BD6_CODLOC
       aadd(aLog,cMsg)
       BD6->(DBSkip())
       Loop
   EndIf

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa BI3-Produto Saude                                              Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA)))
       cNaturez := BI3->BI3_TIPCON
       cCobert  := BI3->BI3_CODSEG
   Else		  
	   If BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA)))
	       cNaturez := BI3->BI3_TIPCON
	       cCobert  := BI3->BI3_CODSEG
	   Else    
	       cMsg := "Produto (BI3) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
	       cMsg += "Produto: " + BA3->(BA3_CODINT+BA3_CODPLA)
	       aadd(aLog,cMsg)
	       BD6->(DBSkip())
	       Loop
	   EndIf    
   EndIf

   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Inicializa variaveis                                               Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   cNumEve := BD6->BD6_CODLDP + "." + BD6->BD6_CODPEG + "." + BD6->BD6_NUMERO
   dDatCon := BD6->BD6_DTDIGI
   dDatEve := BD6->BD6_DATPRO
   cUsuEve := SubStr(BD6->BD6_NOMUSR,1,38)
   nValor  := 0

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё IdentIfica tipo de usuario...			                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	       EndIf
   	   EndIf
   EndIf

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Pocisiona 0peradora...  					                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If cTipFat $ "E#R"
	   If ! BA0->(DBSeek(xFilial("BA0")+BA1->BA1_OPEORI))
	       cMsg := "Operadora Origem nao cadastrada    " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
       	   BD6->(DbSkip())
       	   Loop
	   EndIf    
   EndIf

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Posiciona Versao do Contrato...						                 Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If cTipFat <> "F"
	   If ! BQB->(DBSeek(xFilial("BQB")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	       cMsg := "Versao do Contrato (BQB) nao cadastrado    " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
       	   BD6->(DbSkip())
       	   Loop
	   EndIf
   EndIf

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Posiciona Cliente...													 Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   Do Case
//   	   Case BA1->BA1_COBNIV == "1"
//       	   cCodCli := BA1->BA1_CODCLI
//           cLoja   := BA1->BA1_LOJA
   	   Case BA3->BA3_COBNIV == "1"
	       cCodCli := BA3->BA3_CODCLI
	       cLoja   := BA3->BA3_LOJA
   	   Case BQC->BQC_COBNIV == "1" .and. BA3->BA3_TIPOUS <> "1"
	       cCodCli := BQC->BQC_CODCLI
	       cLoja   := BQC->BQC_LOJA
   	   Case BT5->BT5_COBNIV == "1" .and. BA3->BA3_TIPOUS <> "1"
	       cCodCli := BT5->BT5_CODCLI
	       cLoja   := BT5->BT5_LOJA
	   Otherwise    
	       cCodCli := BG9->BG9_CODCLI
	       cLoja   := BG9->BG9_LOJA
   EndCase
       
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Pocisiona SA1...      					                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
       cMsg := "Cliente (SA1) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
       aadd(aLog,cMsg)
       BD6->(DBSkip())
       Loop
   EndIf    
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Alimenta dados do usuario principal...                                Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   Do Case
       Case cTipFat == "F"
       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC + Space(16)
		   cUsrPri := SubStr(BA1->BA1_NOMUSR,1,38)
		   cCPF    := BA1->BA1_CPFUSR
        Case cTipFat $ "J#R"	   
       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON
		   cUsrPri := SubStr(BQC->BQC_DESCRI,1,38)
		   cCPF    := SA1->A1_CGC
       Otherwise
           cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + Space(10)
		   cUsrPri := SubStr(BA0->BA0_NOMINT,1,38)
		   cCPF    := BA0->BA0_CGC
   EndCase

   If cTipFat == "F" .and. BA1->BA1_TIPREG <> GETMV("MV_PLCDTGP")

	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Posiciona no Usuario Titular							                 Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If ! BA1->(DBSeek(xFilial("BA1")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+GETMV("MV_PLCDTGP"))))
	       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
//      cMsg += "Usuario: " + BD6->(BD6_CODUSR+BD6_CODEMP+BD6_MATRIC+"00") --> 09/11/2005 - Sandro
	       cMsg += "Usuario: " + BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+GETMV("MV_PLCDTGP"))
	       aadd(aLog,cMsg)
	       BD6->(DBSkip())
	       Loop
	   EndIf
	   
	   cUsrPri := SubStr(BA1->BA1_NOMUSR,1,38)
       cCPF    := BA1->BA1_CPFUSR
       
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Reposiciona o Usuario...	 							                 Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   BA1->(DBSeek(xFilial("BA1")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
	   
   EndIf
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё VerIfica termino do contrato...                                       Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If cTipFat $ "F#J"
	   dTerCon := VerIfBloq(BA1->(BA1_CODINT + BA1_CODEMP + BA1_MATRIC),GETMV("MV_PLCDTGP"),dDatFim)
   Else
	   dTerCon := BQB->BQB_DATFIN
   EndIf
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acumula valores da Guia...                                            Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   cChave := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)

   While (BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO))==cChave .and. ! BD6->(Eof())

	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Se nao encontrar a RDA, nao imprime o evento                       Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If  ! BAU->(DBSeek(xFilial("BAU")+BD6->BD6_CODRDA))
	       cMsg := "RDA nao cadastrada                      " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD6->BD6_CODLDP + " / " + BD6->BD6_CODPEG + " / " + BD6->BD6_NUMERO + space(3)
	       cMsg += "RDA: " + BD6->BD6_CODRDA
	       aadd(aLog,cMsg)
	       BD6->(DBSkip())
	       Loop
	   EndIf
	
       If  BAU->BAU_RECPRO == "1" //Rede Propria
           nTotProEmit := nTotProEmit + BD6->BD6_VLRPAG
       Else
           nTotCreEmit := nTotCreEmit + BD6->BD6_VLRPAG
       EndIf	   
       
	   nValor += BD6->BD6_VLRPAG
	   
       BD6->(DBSkip())
   EndDo
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё VerIfica se imprime livro                                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  lLivro
       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Trata quantidade de linhas...                                     Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       If  Li > nQtdLin
           Livro3Cabec(cTitulo,cCabec1,cCabec2)
       EndIf
       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Imprime 1. linha                                                  Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       nSeq++
       cLinha  := Transform(nSeq   ,"@E 999,999") + Space(02) 
       cLinha  += cNumEve  + Space(02)
       cLinha  += cNumCon  + Space(02) 
       cLinha  += cNaturez + Space(01) 
       cLinha  += cCobert  + IIf(Len(dtoc(dDatIni))==10,space(01),space(02)) 
       cLinha  += dtoc(dDatCon) + IIf(Len(dtoc(dDatIni))==10,space(01),space(02)) 
       cLinha  += cUsrPri       + IIf(Len(dtoc(dDatIni))==10,space(01),space(02)) 
       Do Case
          Case len(alltrim(cCPF)) == 11 ; cMascCpf := "@R XXX.XXX.XXX-XXXXXX"
          Case len(alltrim(cCPF)) == 14 ; cMascCpf := "@R XX.XXX.XXX/XXXX-XX"
          OtherWise                      ; cMascCpf := "@R XXXXXXXXXXXXXXXXXX"
       EndCase
       cLinha  += Transform(cCPF,cMascCpf) + IIf(Len(dtoc(dDatIni))==10,space(01),space(02)) 
       cLinha  += cUsuEve                  + IIf(Len(dtoc(dDatIni))==10,space(01),space(02)) 
       cLinha  += dtoc(dDatEve)            + IIf(Len(dtoc(dDatIni))==10,space(01),space(02)) 
       cLinha  += dtoc(dTerCon)            + space(02)
       cLinha  += Transform(nValor,"@E 999,999,999.99")
       @ Li,nColuna pSay cLinha
       Li ++ 
       nTotTotEmit := nTotTotEmit + nValor
   EndIf
EndDo 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona Operadora...					                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(DbSeek(xFilial("BA0")+cOper))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime totalizadores do livro...                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  lLivro
    If  Li+5 > nQtdLin
        Livro3Cabec(cTitulo,cCabec1,cCabec2)
    EndIf

    @ Li,nColuna pSay replicate("=",nLimite)
    Li ++ 

    cLinha  := "Totais"
    cLinha  += Space(171) + "Rede Propria       "         + space(10)
    cLinha  += TransForm(nTotProEmit,"@E 999,999,999.99")  
    @ Li, nColuna pSay cLinha
    Li ++ 

    cLinha  := Space(177) + "Terceiros          "         + space(10)
    cLinha  += TransForm(nTotCreEmit,"@E 999,999,999.99")
    @ Li, nColuna pSay cLinha
    Li ++ 

    cLinha  := Space(177) + "Total              "         + space(10)
    cLinha  += TransForm(nTotTotEmit,"@E 999,999,999.99") 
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
		cMsg := "O arquivo 'EncLvr.ini' nЦo foi encontrado. Favor criА-lo no diretСrio " + chr(13)
		cMsg += "'" + cSigaadv + "'" + chr(13)									
		cMsg += "de acordo com o padrЦo da ANS " + chr(13)
		cMsg += "Obs.: NЦo serА impresso o termo de encerramento do Livro " + chr(13)
		msgalert(cMsg,"EncLvr.ini nЦo encontrado")
		lLivro := .F.
	Else
		EncLvr()
    EndIf

EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime log de erros...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  lLog .and. len(aLog) > 0
    cCabec1 := "Log de ocorrencias"
    cCabec2 := ""
    Li := 99
    For i := 1 to len(aLog)
       If  Li > nQtdLin
           Livro3Cabec(cTitulo,cCabec1,cCabec2)
       EndIf
       cLinha  := aLog[i]
       @ Li,nColuna pSay cLinha
       Li ++ 
    Next
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BD6->(dbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera impressao                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5] == 1 
    Set Printer To
    Ourspool(wnRel)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return 

Function Livro3Cabec(cTitulo,cCabec1,cCabec2)
    
Li := 2

@ Li, nColuna pSay replicate("=",nLimite)
Li++
@ Li, nColuna pSay Space(75) + cTitulo + IIf(Len(dtoc(dDatIni))==10,space(69),space(73)) + "Pagina: " + strzero(nPagina,3)
Li++                     
@ Li, nColuna pSay replicate("=",nLimite)
Li++
@ Li, nColuna pSay cCabec1
Li++
@ Li, nColuna pSay replicate("-",nLimite)
Li++

nPagina++   

Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммямммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё Lvr1SX1  ╨ Autor Ё Microsiga           ╨ Data Ё  14/06/11   ╨╠╠
╠╠лммммммммммьммммммммммймммммммомммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Funcao para criar a pergunta                                ╨╠╠
╠╠╨          Ё                                                             ╨╠╠
╠╠лммммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё PLSR403                                                     ╨╠╠
╠╠хммммммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function Lvr1SX1() 

Local aRegs	:= {} 

cPerg := padr("PLR403",Len(SX1->X1_GRUPO))

DbSelectArea("SX1")
SX1->(DbSetOrder(1))
If SX1->(MsSeek(cPerg+"05")) .and. Alltrim(SX1->X1_F3) <> "B7APLS" 
	MsSeek(cPerg)
	While !Eof().and. Alltrim(SX1->X1_GRUPO) == "PLR403"
		SX1->(RecLock("SX1",.F.))
		DbDelete()
		SX1->(MsUnlock())	
		SX1->(DbSkip())
	EndDo

	aadd(aRegs,{cPerg,"01","Data De"          ,"","","mv_ch1","D",8,0,0,"G","","mv_par01",""     ,"","","","",""           ,"","","","",""     ,"","","","","","","","","","","","","",""      ,""})
	aadd(aRegs,{cPerg,"02","Data Ate"         ,"","","mv_ch2","D",8,0,0,"G","","mv_par02",""     ,"","","","",""           ,"","","","",""     ,"","","","","","","","","","","","","",""      ,""})
	aadd(aRegs,{cPerg,"03","Operadora"        ,"","","mv_ch3","C",4,0,0,"G","","mv_par03",""     ,"","","","",""           ,"","","","",""     ,"","","","","","","","","","","","","","B89PLS",""})
	aadd(aRegs,{cPerg,"04","Grupo Empresa De" ,"","","mv_ch4","C",4,0,0,"G","","mv_par04",""     ,"","","","",""           ,"","","","",""     ,"","","","","","","","","","","","","","B7APLS",""})
	aadd(aRegs,{cPerg,"05","Grupo Empresa Ate","","","mv_ch5","C",4,0,0,"G","","mv_par05",""     ,"","","","",""           ,"","","","",""     ,"","","","","","","","","","","","","","B7APLS",""})
	aadd(aRegs,{cPerg,"06","Imprime"          ,"","","mv_ch6","N",1,0,3,"C","","mv_par06","Livro","","","","","Ocorrencias","","","","","Ambos","","","","","","","","","","","","","",""      ,""})

	PlsVldPerg(aRegs)	
EndIf

Return     


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё AtuSXB   Ё Autor Ё Microsiga             Ё Data Ё 14/06/11 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Funcao para atualizar o SXB                           	  Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё PLSR403                                                    Ё╠╠
╠╠юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function AtuSXB() 

Local aSXB    := {}
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
Local i       := 0
Local j       := 0
Local bAtu	  := .F.

DbSelectArea("SXB")
SXB->(DbSetorder(1))

If !SXB->(DbSeek("B7APLS"))        
	bAtu := .T.
    aAdd(aSXB,{"B7APLS","1","01","DB","Grupo/Empresa","Grupo/Empresa","Group/Company","BG9"             ,""})	 
	aAdd(aSXB,{"B7APLS","2","01","01","Codigo"       ,"Codigo"       ,"Code"         ,""                ,""})	 
	aAdd(aSXB,{"B7APLS","2","02","02","Descricao"    ,"Descripcion"  ,"Description"  ,""                ,""})						 
	aAdd(aSXB,{"B7APLS","4","01","01","Operadora"    ,"Operadora"    ,"Operator"     ,"BG9->BG9_CODINT" ,""})  
	aAdd(aSXB,{"B7APLS","4","01","02","Codigo"       ,"Codigo"       ,"Code"         ,"BG9->BG9_CODIGO" ,""})
	aAdd(aSXB,{"B7APLS","4","01","03","Descricao"    ,"Descripcion"  ,"Description"  ,"BG9->BG9_DESCRI" ,""})
	aAdd(aSXB,{"B7APLS","4","02","01","Operadora"    ,"Operadora"    ,"Operator"     ,"BG9->BG9_CODINT" ,""})
	aAdd(aSXB,{"B7APLS","4","02","02","Codigo"       ,"Codigo"       ,"Code"         ,"BG9->BG9_CODIGO" ,""})
	aAdd(aSXB,{"B7APLS","4","02","03","Descricao"    ,"Descripcion"  ,"Description"  ,"BG9->BG9_DESCRI" ,""})
	aAdd(aSXB,{"B7APLS","5","01",""  ,""             ,""             ,""             ,"BG9->BG9_CODIGO" ,""})
	aAdd(aSXB,{"B7APLS","6","01","01",""             ,""             ,""             ,"PlsFilTp6('BG9')",""})
EndIf

If !SXB->(DbSeek("B89PLS"))        
	bAtu := .T.
    aAdd(aSXB,{"B89PLS","1","01","DB","Operadoras de Saude","Operadoras de Salud","Health Operator","BA0" 							   ,""})	 
	aAdd(aSXB,{"B89PLS","2","01","02","Nome da Operadora"  ,"Nombre de Operadora","Operator Name"  ,""                       		   ,""})	 
	aAdd(aSXB,{"B89PLS","2","02","01","Codigo da Operadora","Codigo de Operadora","Operator Code"  ,""                                ,""})						 
	aAdd(aSXB,{"B89PLS","4","01","01","Codigo da Operadora","Codigo de Operadora","Operator Code"  ,"BA0->(BA0_CODIDE+'.'+BA0_CODINT)",""})  
	aAdd(aSXB,{"B89PLS","4","01","02","Nome da Operadora"  ,"Nombre de Operadora","Operator Name"  ,"BA0_NOMINT"                      ,""})
	aAdd(aSXB,{"B89PLS","4","02","03","Codigo da Operadora","Codigo de Operadora","Operator Code"  ,"BA0->(BA0_CODIDE+'.'+BA0_CODINT)",""})
	aAdd(aSXB,{"B89PLS","4","02","04","Nome da Operadora"  ,"Nombre de Operadora","Operator Name"  ,"BA0_NOMINT"                      ,""})
	aAdd(aSXB,{"B89PLS","5","01",""  ,""                   ,""                   ,""               ,"BA0->(BA0_CODIDE+BA0_CODINT)"    ,""})
EndIf

If bAtu
	For i:= 1 To Len(aSXB)
		RecLock("SXB",.T.)	
		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j	
		dbCommit()
		MsUnLock()
	Next i
EndIf

Return