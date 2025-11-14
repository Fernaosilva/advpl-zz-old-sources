
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "topconn.CH"  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR406 ³ Autor ³ Thiago Machado Correa  ³ Data ³ 16/06/04     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Livro 06 ANS - Registros de eventos Ressarcidos ou Recuperados ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR406()                                                      ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                              ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSR406()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCent 			:= __SetCentury() // Salva formato ano/data 2 ou 4 digitos
Private cNomeProg   := "PLSR406"
Private nCaracter   := 15
Private cTamanho    := "G"
Private cNroLvr    	:= "0006"
Private cTitulo     := "Registro de Eventos Ressarcidos ou Recuperados"
Private cDesc1      := "Registro de Eventos Ressarcidos ou Recuperados"
Private cDesc2      := ""
Private cDesc3      := ""
Private cCabec1     := "Nro Seq  Numero do Evento        Contrato                          Dt Emiss Nat Cob  Nome do Usuario Principal                           CNPJ/CPF            Data                   Valor"
Private cCabec2     := ""                                                                  
Private cAlias      := "BD5"
Private cPerg       := "PLR406"
Private wnRel       := "PLSR406"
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
PRIVATE M->BD5_CODINT := ""   // nao tirar esta declaracao pois usa na consulta padrao
Private cSigaadv 		:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() )))  //Windows
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria novo SX1...						                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lvr1SX1()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnRel := SetPrint(cAlias,wnRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,lCompres,cTamanho,{},lFiltro,lCrystal)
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Emite relat¢rio                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetCentury( "off" )   // habilita ano para 2 digitos
MsAguarde( {|| IMPPLSR406() }, cDesc1 ,"", .T.)
__SetCentury(If(lCent,"on","off")) // Retorna formato ano salvo anteriormente 2 ou 4 digitos
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³IMPPLSR406³ Autor ³ Thiago Machado Correa ³ Data ³ 16/06/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime detalhe do relatorio...                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function IMPPLSR406()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nQtdLin     := 65
Local cSQL
Local cNivCob  := ""
Local nOrdSel  := aReturn[8] 
Local cBD5Name := RetSQLName("BD5")
Local cBE4Name := RetSQLName("BE4")
Local cBKDName := RetSQLName("BKD")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do relatorio...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nSeq        := 0
Local cNumEve             //Numero do evento
Local cNumCon             //Numero do contrato
Local dDatEmi             //data da emissao do evento
Local cNaturez            //natureza
Local cCobert             //cobertura
Local cUsrPri             //nome do usuario principal
Local cCPF                //cpf/cnpj do usuario principal
Local nValor      := 0   //valor do evento
Local dDatEve             //data do reembolso ou ressarcimento do evento
Local pMoeda      := "@E 99,999.99"
Local nTotRess    := 0
Local nTotRecu    := 0
Local aStru       := {}
Local cTipo       := "",i
cTitulo := alltrim(Upper(cTitulo)) + " - Periodo: " + dtoc(dDatIni) + " a " + dtoc(dDatFim)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario...				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru,{"NUMEVE","C",022,0})
aadd(aStru,{"NUMCON","C",032,0})
aadd(aStru,{"DATEMI","C",008,0})
aadd(aStru,{"NATURE","C",001,0})
aadd(aStru,{"COBERT","C",003,0})
aadd(aStru,{"USRPRI","C",050,0})
aadd(aStru,{"CPFUSU","C",014,0})
aadd(aStru,{"VALTOT","N",013,2})
aadd(aStru,{"DATEVE","C",008,0})
aadd(aStru,{"TIPREG","C",001,0})

cNomArq	 := CriaTrab( aStru, .T. )
DbUseArea(.T.,,cNomArq,"Tmp",.T.)

Tmp->(DbCreateInd(cNomArq,"TIPREG+NUMEVE",{|| TIPREG+NUMEVE }))
Tmp->(DbSetorder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa vetor com log de ocorrencias                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aLog := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe mensagem...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsProcTxt(PLSTR0001) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona indices                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DBSetOrder(2)) // Usuarios
BA3->(DBSetOrder(1)) // Familia/Usuario
BI3->(DBSetOrder(1)) // Produto Saude
BG9->(DBSetOrder(1)) // Grupo/Empresa
BQC->(DBSetOrder(1)) // Sub-Contrato
BT5->(DBSetOrder(1)) // Contrato
BA0->(DbSetOrder(1)) // Operadora
SA1->(DBSetOrder(1)) // Cliente

BAU->(DBSetOrder(1)) // RDA
BQU->(DbSetOrder(1)) // Bloqueio Sub-Contrato
BG1->(DbSetOrder(1)) // Bloqueio Familia
BG3->(DbSetOrder(1)) // Bloqueio Usuario

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona Operadora...					                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA0->(DbSeek(xFilial("BA0")+cOper))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Glosas...				                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros BD5                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " SELECT BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_OPEUSR, BD5_CODEMP, "
cSQL +=        " BD5_MATRIC, BD5_TIPREG, BD5_DATPRO, BD5_VLRGLO, BD5_DTDIGI " 
cSQL += " FROM " + cBD5Name
cSQL += " WHERE BD5_CODOPE = '" + cOper + "' AND "
cSQL +=       " BD5_OPERDA = '" + cOper + "' AND "
cSQL +=       " BD5_CODEMP >= '" + cEmpIni + "' AND "
cSQL +=       " BD5_CODEMP <= '" + cEmpFim + "' AND "
cSQL +=       " BD5_DTDIGI >= '" + dtos(dDatIni) + "' AND "
cSQL +=       " BD5_DTDIGI <= '" + dtos(dDatFim) + "' AND "
cSQL +=       " BD5_FASE IN ('3','4') AND "
cSQL +=       " BD5_SITUAC = '1' AND BD5_VLRGLO > 0 AND "
cSQL += cBD5Name + ".D_E_L_E_T_ <> '*' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7]) + " ) "
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena a consulta								                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL += "ORDER BY BD5_OPEUSR,BD5_CODEMP,BD5_MATRIC,BD5_TIPREG"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo BD5, para abri-lo com a query                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD5->(dbCloseArea())
PLSQuery(cSQL,"BD5")      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BD5 - Glosas				                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BD5->(Eof())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se foi cancelada a impressao                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  Interrupcao(lAbortPrint)
       Li ++
       @ Li, nColuna pSay PLSTR0002
       Exit
   Endif    
                      
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Mensagem de processamento                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   MsProcTXT("Imprimindo "+BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)+"...")    
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BA1-Usuario                                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BA1->(DBSeek(xFilial("BA1")+BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)))
       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
//     cMsg += "Usuario: " + BD5->(BD5_CODUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG) --> 09/11/2005 - Sandro
       cMsg += "Usuario: " + BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)
       aadd(aLog,cMsg)
       BD5->(DBSkip())
       Loop
   Endif 
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se nao encontrar a familia, nao imprimo o evento                   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  ! BA3->(DBSeek(xFilial("BA3")+BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC)))
       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
//     cMsg += "Usuario: " + BD5->(BD5_CODUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG) --> 09/11/2005 - Sandro
       cMsg += "Usuario: " + BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)
       aadd(aLog,cMsg)
       BD5->(DBSkip())
       Loop
   Endif  
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BI3-Produto Saude                                              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA)))
       cNaturez := BI3->BI3_TIPCON
       cCobert  := BI3->BI3_CODSEG
   Else		  
	   If BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA)))
	       cNaturez := BI3->BI3_TIPCON
	       cCobert  := BI3->BI3_CODSEG
	   Else    
	       cMsg := "Produto (BI3) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
	       cMsg += "Produto: " + BA3->(BA3_CODINT+BA3_CODPLA)
	       aadd(aLog,cMsg)
	       cNaturez := space(3)
	       cCobert  := space(3)
	   Endif    
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa Grupo/Empresa...			                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BD5->(DBSkip())
       Loop
   Endif    

   If  BA3->BA3_TIPOUS <> "1"

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Contrato...			                                         ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
	       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
	       aadd(aLog,cMsg)
	       BD5->(DBSkip())
	       Loop
	   Endif    
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Sub-Contrato...			                                     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
	       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	       aadd(aLog,cMsg)
	       BD5->(DBSkip())
	       Loop
	   Endif    
	
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Identifica tipo de usuario...			                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
   //³ Pocisiona 0peradora...  					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If cTipFat $ "E#R"
	   If ! BA0->(DBSeek(xFilial("BA0")+BA1->BA1_OPEORI))
	       cMsg := "Operadora Origem nao cadastrada    " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       BD5->(DBSkip())
	       Loop
	   Endif    
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona Cliente...													 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
   	   Case BA1->BA1_COBNIV == "1"
       	   cCodCli := BA1->BA1_CODCLI
           cLoja   := BA1->BA1_LOJA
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
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pocisiona SA1...      					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
       cMsg := "Cliente nao Cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
       cMsg += "Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BD5->(DBSkip())
       Loop
   Endif	   
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis                                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cNumEve := BD5->BD5_CODLDP + "." + BD5->BD5_CODPEG + "." + BD5->BD5_NUMERO
   dDatEmi := BD5->BD5_DATPRO
   nValor  := BD5->BD5_VLRGLO
   dDatEve := BD5->BD5_DTDIGI
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Alimenta dados do usuario principal...                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
       Case cTipFat == "F"
       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC + Space(16)
		   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
		   cCPF    := BA1->BA1_CPFUSR
       Case cTipFat == "J"	   
       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON
		   cUsrPri := substr(BG9->BG9_DESCRI,1,38)
		   cCPF    := SA1->A1_CGC
       Otherwise
           cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + Space(10)
		   cUsrPri := substr(BA0->BA0_NOMINT,1,38)
		   cCPF    := BA0->BA0_CGC
   EndCase

   If cTipFat == "F" .and. BA1->BA1_TIPREG <> GETMV("MV_PLCDTGP")

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona no Usuario Titular							                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BA1->(DBSeek(xFilial("BA1")+BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+GETMV("MV_PLCDTGP"))))
	       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
//      cMsg += "Usuario: " + BD5->(BD5_CODUSR+BD5_CODEMP+BD5_MATRIC+"00") --> 09/11/2005 - Sandro
	       cMsg += "Usuario: " + BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+GETMV("MV_PLCDTGP"))
	       aadd(aLog,cMsg)
	       BD5->(DBSkip())
	       Loop
	   Endif 
	   
	   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
       cCPF    := BA1->BA1_CPFUSR
       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Reposiciona o Usuario...	 							                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   BA1->(DBSeek(xFilial("BA1")+BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)))
	   
   Endif
   
   cUsrPri := substr( (alltrim(cUsrPri) + space(50 - len(alltrim(cUsrPri)))),1,50 )

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acumula valores da Guia...                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nTotRecu := nTotRecu + nValor
       
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se imprime livro                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  lLivro
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Grava Registro	                                                 ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Tmp->(Reclock("Tmp",.T.))
	   Tmp->NUMEVE := cNumEve
	   Tmp->NUMCON := cNumCon
	   Tmp->DATEMI := dtos(dDatEmi)
	   Tmp->NATURE := cNaturez
	   Tmp->COBERT := cCobert
	   Tmp->USRPRI := cUsrPri
	   Tmp->CPFUSU := cCPF
	   Tmp->VALTOT := nValor
	   Tmp->DATEVE := dtos(dDatEve)
  	   Tmp->TIPREG := "G"
	   Tmp->(MsUnlock())
   Endif

   BD5->(DBSkip())
Enddo 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros BE4                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " SELECT BE4_CODOPE, BE4_CODLDP, BE4_CODPEG, BE4_NUMERO, BE4_OPEUSR, BE4_CODEMP, "
cSQL +=        " BE4_MATRIC, BE4_TIPREG, BE4_DATPRO, BE4_VLRGLO, BE4_DTDIGI " 
cSQL += " FROM " + cBE4Name
cSQL += " WHERE BE4_CODOPE = '" + cOper + "' AND "
cSQL +=       " BE4_OPERDA = '" + cOper + "' AND "
cSQL +=       " BE4_CODEMP >= '" + cEmpIni + "' AND "
cSQL +=       " BE4_CODEMP <= '" + cEmpFim + "' AND "
cSQL +=       " BE4_DTDIGI >= '" + dtos(dDatIni) + "' AND "
cSQL +=       " BE4_DTDIGI <= '" + dtos(dDatFim) + "' AND "
cSQL +=       " BE4_FASE IN ('3','4') AND "
cSQL +=       " BE4_SITUAC = '1' AND BE4_VLRGLO > 0 AND "
cSQL += cBE4Name + ".D_E_L_E_T_ <> '*' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7]) + " ) "
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena a consulta								                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL += "ORDER BY BE4_OPEUSR,BE4_CODEMP,BE4_MATRIC,BE4_TIPREG"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo BE4, para abri-lo com a query                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BE4->(dbCloseArea())
PLSQuery(cSQL,"BE4")      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BE4 - Glosas				                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BE4->(Eof())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se foi cancelada a impressao                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  Interrupcao(lAbortPrint)
       Li ++
       @ Li, nColuna pSay PLSTR0002
       Exit
   Endif    
                      
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Mensagem de processamento                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   MsProcTXT("Imprimindo "+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)+"...")    
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BA1-Usuario                                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BA1->(DBSeek(xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)))
       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
       cMsg += "Usuario: " + BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)
       aadd(aLog,cMsg)
       BE4->(DBSkip())
       Loop
   Endif 
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se nao encontrar a familia, nao imprimo o evento                   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  ! BA3->(DBSeek(xFilial("BA3")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC)))
       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
       cMsg += "Usuario: " + BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)
       aadd(aLog,cMsg)
       BE4->(DBSkip())
       Loop
   Endif  
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BI3-Produto Saude                                              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA)))
       cNaturez := BI3->BI3_TIPCON
       cCobert  := BI3->BI3_CODSEG
   Else		  
	   If BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA)))
	       cNaturez := BI3->BI3_TIPCON
	       cCobert  := BI3->BI3_CODSEG
	   Else    
	       cMsg := "Produto (BI3) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
	       cMsg += "Produto: " + BA3->(BA3_CODINT+BA3_CODPLA)
	       aadd(aLog,cMsg)
	       cNaturez := space(3)
	       cCobert  := space(3)
	   Endif    
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa Grupo/Empresa...			                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BE4->(DBSkip())
       Loop
   Endif    

   If  BA3->BA3_TIPOUS <> "1"

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Contrato...			                                         ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
	       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
	       aadd(aLog,cMsg)
	       BE4->(DBSkip())
	       Loop
	   Endif    
	
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Sub-Contrato...			                                     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
	       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	       aadd(aLog,cMsg)
	       BE4->(DBSkip())
	       Loop
	   Endif    
	
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Identifica tipo de usuario...			                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
   //³ Pocisiona 0peradora...  					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If cTipFat $ "E#R"
	   If ! BA0->(DBSeek(xFilial("BA0")+BA1->BA1_OPEORI))
	       cMsg := "Operadora Origem nao cadastrada    " + space(3)
	       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       BE4->(DBSkip())
	       Loop
	   Endif    
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona Cliente...													 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
   	   Case BA1->BA1_COBNIV == "1"
       	   cCodCli := BA1->BA1_CODCLI
           cLoja   := BA1->BA1_LOJA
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
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pocisiona SA1...      					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
       cMsg := "Cliente nao Cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
       cMsg += "Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BE4->(DBSkip())
       Loop
   Endif	   
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis                                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cNumEve := BE4->BE4_CODLDP + "." + BE4->BE4_CODPEG + "." + BE4->BE4_NUMERO
   dDatEmi := BE4->BE4_DATPRO
   nValor  := BE4->BE4_VLRGLO
   dDatEve := BE4->BE4_DTDIGI
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Alimenta dados do usuario principal...                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
       Case cTipFat == "F"
       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC + Space(16)
		   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
		   cCPF    := BA1->BA1_CPFUSR
       Case cTipFat == "J"	   
       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON
		   cUsrPri := substr(BG9->BG9_DESCRI,1,38)
		   cCPF    := SA1->A1_CGC
       Otherwise
           cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + Space(10)
		   cUsrPri := substr(BA0->BA0_NOMINT,1,38)
		   cCPF    := BA0->BA0_CGC
   EndCase

   If cTipFat == "F" .and. BA1->BA1_TIPREG <> GETMV("MV_PLCDTGP")

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona no Usuario Titular							                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BA1->(DBSeek(xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+GETMV("MV_PLCDTGP"))))
	       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
	       cMsg += "Usuario: " + BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+GETMV("MV_PLCDTGP"))
	       aadd(aLog,cMsg)
	       BE4->(DBSkip())
	       Loop
	   Endif 
	   
	   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
       cCPF    := BA1->BA1_CPFUSR
       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Reposiciona o Usuario...	 							                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   BA1->(DBSeek(xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)))
	   
   Endif
   
   cUsrPri := substr( (alltrim(cUsrPri) + space(50 - len(alltrim(cUsrPri)))),1,50 )

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acumula valores da Guia...                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nTotRecu := nTotRecu + nValor
       
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se imprime livro                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  lLivro
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Grava Registro	                                                 ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Tmp->(Reclock("Tmp",.T.))
	   Tmp->NUMEVE := cNumEve
	   Tmp->NUMCON := cNumCon
	   Tmp->DATEMI := dtos(dDatEmi)
	   Tmp->NATURE := cNaturez
	   Tmp->COBERT := cCobert
	   Tmp->USRPRI := cUsrPri
	   Tmp->CPFUSU := cCPF
	   Tmp->VALTOT := nValor
	   Tmp->DATEVE := dtos(dDatEve)
  	   Tmp->TIPREG := "G"
	   Tmp->(MsUnlock())
   Endif

   BE4->(DBSkip())
Enddo 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reembolsos...			                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := " SELECT BKD_CODRBS, BKD_CODINT, BKD_CODEMP, BKD_MATRIC, BKD_TIPREG, "
cSQL +=        " BKD_DATDIG, BKD_DATA, BKD_VLRREM " 
cSQL += " FROM " + cBKDName 
cSQL += " WHERE BKD_CODINT = '" + cOper + "' AND "
cSQL +=       " BKD_CODEMP >= '" + cEmpIni + "' AND "
cSQL +=       " BKD_CODEMP <= '" + cEmpFim + "' AND "
cSQL +=       " BKD_DATDIG >= '" + dtos(dDatIni) + "' AND "
cSQL +=       " BKD_DATDIG <= '" + dtos(dDatFim) + "' AND "
cSQL += cBKDName + ".D_E_L_E_T_ <> '*' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7]) + " ) "
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena a consulta								                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL += "ORDER BY BKD_CODINT,BKD_CODEMP,BKD_MATRIC,BKD_TIPREG"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo BD5, BE4 e BKD			  		                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BD5->(dbCloseArea())
BE4->(dbCloseArea())
BKD->(dbCloseArea())
PLSQuery(cSQL,"BKD")          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BKD - REEMBOLSO			                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BKD->(Eof())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se foi cancelada a impressao                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  Interrupcao(lAbortPrint)
       Li ++
       @ Li, nColuna pSay PLSTR0002
       Exit
   Endif    
                      
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Mensagem de processamento                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   MsProcTXT("Imprimindo "+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)+"...")    
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BA1-Usuario                                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BA1->(DBSeek(xFilial("BA1")+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)))
       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
       cMsg += "Usuario: " + BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)
       aadd(aLog,cMsg)
       BKD->(DBSkip())
       Loop
   Endif   
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BA3-Familia								                  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  ! BA3->(DBSeek(xFilial("BA3")+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC)))
       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
       cMsg += "Usuario: " + BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)
       aadd(aLog,cMsg)
       BKD->(DBSkip())
       Loop
   Endif    

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa Grupo/Empresa...			                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BKD->(DBSkip())
       Loop
   Endif    
   
   If BA3->BA3_TIPOUS <> "1"
   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Contrato...			                                         ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
	       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
	       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
	       aadd(aLog,cMsg)
	       BKD->(DBSkip())
	       Loop
	   Endif    
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Acessa Sub-Contrato...			                                     ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
	       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
	       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	       aadd(aLog,cMsg)
	       BKD->(DBSkip())
	       Loop
	   Endif    

   Endif
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Identifica tipo de usuario...			                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
   //³ Pocisiona 0peradora...  					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If cTipFat $ "E#R"
	   If ! BA0->(DBSeek(xFilial("BA0")+BA1->BA1_OPEORI))
	       cMsg := "Operadora Origem nao cadastrada    " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       BKD->(DBSkip())
	       Loop
	   Endif    
   Endif
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona Cliente...													 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
   	   Case BA1->BA1_COBNIV == "1"
       	   cCodCli := BA1->BA1_CODCLI
           cLoja   := BA1->BA1_LOJA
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

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pocisiona SA1...      					                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
       cMsg := "Cliente nao Cadastrado            " + space(3)
       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
       aadd(aLog,cMsg)
       BKD->(DBSkip())
       Loop
   Endif	   

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acessa BI3-Produto Saude                                              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA)))
       cNaturez := BI3->BI3_TIPCON
       cCobert  := BI3->BI3_CODSEG
   Else		  
	   If BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA)))
	       cNaturez := BI3->BI3_TIPCON
	       cCobert  := BI3->BI3_CODSEG
	   Else    
	       cMsg := "Produto (BI3) nao cadastrado            " + space(3)
	       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       BKD->(DBSkip())
	       Loop
	   Endif    
   Endif    
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa variaveis                                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cNumEve := BKD->BKD_CODRBS
   dDatEmi := BKD->BKD_DATA
   nValor  := BKD->BKD_VLRREM
   dDatEve := BKD->BKD_DATDIG

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Alimenta dados do usuario principal...                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
       Case cTipFat == "F"
       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC + Space(16)
		   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
		   cCPF    := BA1->BA1_CPFUSR
       Case cTipFat == "J"	   
       	   cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON
		   cUsrPri := substr(BG9->BG9_DESCRI,1,38)
		   cCPF    := SA1->A1_CGC
       Otherwise
           cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + Space(10)
		   cUsrPri := substr(BA0->BA0_NOMINT,1,38)
		   cCPF    := BA0->BA0_CGC
   EndCase

   If cTipFat == "F" .and. BA1->BA1_TIPREG <> GETMV("MV_PLCDTGP")

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Posiciona no Usuario Titular							                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If ! BA1->(DBSeek(xFilial("BA1")+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+GETMV("MV_PLCDTGP"))))
	       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
	       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
	       cMsg += "Usuario: " + BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+GETMV("MV_PLCDTGP"))
	       aadd(aLog,cMsg)
	       BKD->(DBSkip())
	       Loop
	   Endif   
	   
	   cUsrPri := substr(BA1->BA1_NOMUSR,1,38)
       cCPF    := BA1->BA1_CPFUSR
       
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Reposiciona o Usuario...	 							                 ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   BA1->(DBSeek(xFilial("BA1")+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)))
	   
   Endif

   cUsrPri := substr( (alltrim(cUsrPri) + space(50 - len(alltrim(cUsrPri)))),1,50 )

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Acumula valores da Guia...                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nTotRess := nTotRess + nValor
       
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se imprime livro                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  lLivro
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Grava Registro	                                                 ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Tmp->(Reclock("Tmp",.T.))
	   Tmp->NUMEVE := cNumEve
	   Tmp->NUMCON := cNumCon
	   Tmp->DATEMI := dtos(dDatEmi)
	   Tmp->NATURE := cNaturez
	   Tmp->COBERT := cCobert
	   Tmp->USRPRI := cUsrPri
	   Tmp->CPFUSU := cCPF
	   Tmp->VALTOT := nValor
	   Tmp->DATEVE := dtos(dDatEve)
  	   Tmp->TIPREG := "R"
	   Tmp->(MsUnlock())
   Endif

   BKD->(DBSkip())
Enddo 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona Operadora...					                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA0->(DbSeek(xFilial("BA0")+cOper))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime livro                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lLivro
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime termo de abertura...		                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !File("AbrLvr.ini")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mensagem quando nao encontra o arquivo                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMsg := "Arquivo AbrLvr.ini nao foi encontrado favor cria-lo " + chr(13)
		cMsg += "no diretorio  " + cSigaadv + chr(13)								
		cMsg += "de acordo com o padrao da ANS " + chr(13)
		cMsg += "Obs.: Nao sera impresso o termo de abertura e encerramento do Livro " + chr(13)		
		msgalert(cMsg,"AbrLvr.ini nao encontrado")
		lLivro := .F.
	Else
		AbrLvr()
	Endif

    Tmp->(DbGoTop())
    
    While ! Tmp->(EOF())
    
    	cTipo := Tmp->TIPREG    
    	
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Trata quantidade de linhas...                                     ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If  Li > nQtdLin+5
	        Livro6Cabec(cTitulo,cCabec1,cCabec2)
	    Endif
	    
	    If cTipo == "G"
		    @ Li,nColuna pSay "Eventos Recuperados"
		Else
		    @ Li,nColuna pSay "Eventos Ressarcidos"
		Endif    
	    Li ++ 
	    @ Li,nColuna pSay replicate("-",nLimite)
	    Li ++ 
    
    	While (Tmp->TIPREG==cTipo) .and. ! Tmp->(EOF())

		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ Trata quantidade de linhas...                                     ³
		    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If  Li > nQtdLin
		        Livro6Cabec(cTitulo,cCabec1,cCabec2)
		    Endif
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ Imprime linha                                                     ³
		    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    nSeq++
		    cLinha  := Transform(nSeq   ,"@E 999,999") + Space(02) 
		    cLinha  += Tmp->NUMEVE + Space(02)
		    cLinha  += Tmp->NUMCON + Space(02) 
		    cLinha  += dtoc(stod(Tmp->DATEMI)) + Space(02)
		    cLinha  += Tmp->NATURE   + Space(02) 
		    cLinha  += Tmp->COBERT   + Space(02) 
		    cLinha  += Tmp->USRPRI   + Space(02) 
		    Do Case
		       Case len(alltrim(Tmp->CPFUSU)) == 11 ; cMascCpf := "@R XXX.XXX.XXX-XXXXXX"
		       Case len(alltrim(Tmp->CPFUSU)) == 14 ; cMascCpf := "@R XX.XXX.XXX/XXXX-XX"
		       OtherWise                             ; cMascCpf := "@R XXXXXXXXXXXXXXXXXX"
		    EndCase
		    cLinha  += Transform(Tmp->CPFUSU,cMascCpf) + Space(02)
		    cLinha  += dtoc(stod(Tmp->DATEVE)) + Space(02)
		    cLinha  += Transform(Tmp->VALTOT,"@E 999,999,999,999.99")
		    @ Li,nColuna pSay cLinha
		    Li ++ 
		
			Tmp->(DbSkip())
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime total...     				                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If  Li+5 > nQtdLin
	        Livro6Cabec(cTitulo,cCabec1,cCabec2)
	    Endif
	
	    @ Li,nColuna pSay replicate("-",nLimite)
	    Li ++ 
	    cLinha  := "TOTAL"
	    cLinha  += Space(166)  
	    If cTipo == "G"
		    cLinha  += TransForm(nTotRecu,"@E 999,999,999.99")  
		Else
		    cLinha  += TransForm(nTotRess,"@E 999,999,999.99")  
		Endif    
	    @ Li, nColuna pSay cLinha
	    Li ++ 
	    @ Li,nColuna pSay replicate("-",nLimite)
	    Li ++ 
	    @ Li,nColuna pSay ""
	    Li ++ 
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime total geral...     				                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If (nTotRecu+nTotRess)>0
    
	    If  Li+3 > nQtdLin
	        Livro6Cabec(cTitulo,cCabec1,cCabec2)
	    Endif
	
	    @ Li,nColuna pSay replicate("=",nLimite)
	    Li ++ 
	    cLinha  := "TOTAL GERAL"
	    cLinha  += Space(160)  
	    cLinha  += TransForm((nTotRecu+nTotRess),"@E 999,999,999.99")  
	    @ Li, nColuna pSay cLinha
	    Li ++ 
	    @ Li,nColuna pSay replicate("=",nLimite)
	    Li ++ 

	Endif    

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime log de erros...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lLog .and. len(aLog) > 0
    cCabec1 := "Log de ocorrencias"
    cCabec2 := ""
    Li := 99
    For i := 1 to len(aLog)
       If  Li > nQtdLin
           Livro6Cabec(cTitulo,cCabec1,cCabec2)
       Endif
       cLinha  := aLog[i]
       @ Li,nColuna pSay cLinha
       Li ++ 
    Next
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BKD->(dbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo temporario...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMP->(dbCloseArea())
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

Function Livro6Cabec(cTitulo,cCabec1,cCabec2)
    
	Li := 2

    @ Li, nColuna pSay replicate("=",nLimite)
    Li++
    @ Li, nColuna pSay Space(70) + cTitulo + space(62) + "Pagina: " + strzero(nPagina,3)
    Li++
    @ Li, nColuna pSay replicate("=",nLimite)
    Li++
    @ Li, nColuna pSay cCabec1
    Li++
    @ Li, nColuna pSay replicate("-",nLimite)
    Li++

	nPagina++    


Return

//---------------------------------------------------------------------------------//
Function A406_Rel()    // funcao para setar varmem para sxb - 09/11/2005 - Sandro
M->BD5_CODINT := mv_par03 // Operadora
Return(! Empty(mv_par03))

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
	If  SX1->(msSeek(cPerg+"03"))
		If Alltrim(SX1->X1_F3) == "    B89" 
			   If SX1->(msSeek(cPerg+"06"))	
		           SX1->(RecLock("SX1",.F.))
	    	       SX1->(dbDelete())
	        	   SX1->(msUnLock())
	           Endif
	    Endif
	Endif
Endif
//VEFIRICA ALTERACAO DO SX1 E DELETA A ULTIMA PERGUNTA PARA QUE SEJA CRIADO NOVAMENTE
If  SX1->(msSeek(cPerg+"04"))
	If SX1->X1_F3 <> "B7A"
		   If SX1->(msSeek(cPerg+"    06"))	
	           SX1->(RecLock("SX1",.F.))
    	       SX1->(dbDelete())
        	   SX1->(msUnLock())
           Endif
    Endif
Endif
//CASO NAO TENHA AS PERGUNTAS E CRIADO NO SX1
If  ! SX1->(msSeek(cPerg+"    06"))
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

aadd(aRegs,{cPerg,"01","Emissao De          ?","","","mv_ch1","D", 8,0,0,"G","","mv_par01",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Emissao Ate         ?","","","mv_ch2","D", 8,0,0,"G","","mv_par02",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"03","Operadora           ?","","","mv_ch3","C", 4,0,0,"G","","mv_par03",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
aadd(aRegs,{cPerg,"04","Empresa De          ?","","","mv_ch4","C", 4,0,0,"G","","mv_par04",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"05","Empresa Ate         ?","","","mv_ch5","C", 4,0,0,"G","","mv_par05",""        ,"","","","",""           ,"","","","",""          ,"","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"06","Imprime             ?","","","mv_ch6","N", 1,0,3,"C","","mv_par06","Livro"   ,"","","","","Ocorrencias","","","","","Ambos"	   ,"","","","","","","","","","","","","",""   ,""})
PlsVldPerg( aRegs )

Return()
