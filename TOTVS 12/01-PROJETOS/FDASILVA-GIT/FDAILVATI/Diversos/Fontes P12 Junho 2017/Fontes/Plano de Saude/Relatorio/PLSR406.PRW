
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "topconn.CH"  
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR406 Ё Autor Ё Thiago Machado Correa  Ё Data Ё 16/06/04     Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддддддд╢╠╠╠
╠╠ЁDescricao Ё Livro 06 ANS - Registros de eventos Ressarcidos ou Recuperados Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR406()                                                      Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                              Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSR406()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis padroes para todos os relatorios...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local lCent 			:= __SetCentury() // Salva formato ano/data 2 ou 4 digitos
Private cNomeProg   := "PLSR406"
Private nCaracter   := 15
Private cTamanho    := "G"
Private cNroLvr    	:= "0006"
Private cTitulo     := FunDesc() //"Eventos Ressarcidos e Recuperados"
Private cDesc1      := FunDesc() //"Eventos Ressarcidos e Recuperados"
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

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnRel := SetPrint(cAlias,wnRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,lCompres,cTamanho,{},lFiltro,lCrystal)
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
//Ё Configura impressora                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Emite relat╒rio                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
__SetCentury( "off" )   // habilita ano para 2 digitos
MsAguarde( {|| IMPPLSR406() }, cDesc1 ,"", .T.)
__SetCentury(If(lCent,"on","off")) // Retorna formato ano salvo anteriormente 2 ou 4 digitos
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   ЁIMPPLSR406Ё Autor Ё Thiago Machado Correa Ё Data Ё 16/06/04 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio...                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function IMPPLSR406()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nQtdLin     := 65
Local cSQL
Local cNivCob  := ""
Local nOrdSel  := aReturn[8] 
Local cBD5Name := RetSQLName("BD5")
Local cBE4Name := RetSQLName("BE4")
Local cBKDName := RetSQLName("BKD")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do relatorio...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
Local oTempTMP

cTitulo := alltrim(Upper(cTitulo)) + " - Periodo: " + dtoc(dDatIni) + " a " + dtoc(dDatFim)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo temporario...				                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

//--< CriaГЦo do objeto FWTemporaryTable >---
oTempTMP := FWTemporaryTable():New( "Tmp" )
oTempTMP:SetFields( aStru )
oTempTMP:AddIndex( "INDTMP",{ "TIPREG","NUMEVE" } )

if( select( "Tmp" ) > 0 )
	Tmp->( dbCloseArea() )
endIf

oTempTMP:Create()

Tmp->(DbSetorder(1))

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

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona Operadora...					                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(DbSeek(xFilial("BA0")+cOper))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Glosas...				                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros BD5                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se houver filtro executa parse para converter expressoes adv para SQL    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7]) + " ) "
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena a consulta								                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL += "ORDER BY BD5_OPEUSR,BD5_CODEMP,BD5_MATRIC,BD5_TIPREG"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha o arquivo BD5, para abri-lo com a query                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BD5->(dbCloseArea())
PLSQuery(cSQL,"BD5")      

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa BD5 - Glosas				                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BD5->(Eof())

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Verifica se foi cancelada a impressao                                 Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  Interrupcao(lAbortPrint)
       Li ++
       @ Li, nColuna pSay PLSTR0002
       Exit
   Endif    
                      
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Mensagem de processamento                                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   MsProcTXT("Imprimindo "+BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)+"...")    
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa BA1-Usuario                                                    Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! BA1->(DBSeek(xFilial("BA1")+BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)))
       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
//     cMsg += "Usuario: " + BD5->(BD5_CODUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG) --> 09/11/2005 - Sandro
       cMsg += "Usuario: " + BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)
       aadd(aLog,cMsg)
       BD5->(DBSkip())
       Loop
   Endif 
   
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Se nao encontrar a familia, nao imprimo o evento                   Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  ! BA3->(DBSeek(xFilial("BA3")+BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC)))
       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
//     cMsg += "Usuario: " + BD5->(BD5_CODUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG) --> 09/11/2005 - Sandro
       cMsg += "Usuario: " + BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)
       aadd(aLog,cMsg)
       BD5->(DBSkip())
       Loop
   Endif  
   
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
	       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
	       cMsg += "Produto: " + BA3->(BA3_CODINT+BA3_CODPLA)
	       aadd(aLog,cMsg)
	       cNaturez := space(3)
	       cCobert  := space(3)
	   Endif    
   Endif

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa Grupo/Empresa...			                                     Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BD5->(DBSkip())
       Loop
   Endif    

   If  BA3->BA3_TIPOUS <> "1"

	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Acessa Contrato...			                                         Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
	       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
	       aadd(aLog,cMsg)
	       BD5->(DBSkip())
	       Loop
	   Endif    
	
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Acessa Sub-Contrato...			                                     Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
	       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	       aadd(aLog,cMsg)
	       BD5->(DBSkip())
	       Loop
	   Endif    
	
   Endif

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Identifica tipo de usuario...			                             Ё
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
	       Endif
   	   Endif
   Endif

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Pocisiona 0peradora...  					                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Posiciona Cliente...													 Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Pocisiona SA1...      					                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
       cMsg := "Cliente nao Cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BD5->BD5_CODLDP + " / " + BD5->BD5_CODPEG + " / " + BD5->BD5_NUMERO + space(3)
       cMsg += "Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BD5->(DBSkip())
       Loop
   Endif	   
   
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Inicializa variaveis                                               Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   cNumEve := BD5->BD5_CODLDP + "." + BD5->BD5_CODPEG + "." + BD5->BD5_NUMERO
   dDatEmi := BD5->BD5_DATPRO
   nValor  := BD5->BD5_VLRGLO
   dDatEve := BD5->BD5_DTDIGI
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Alimenta dados do usuario principal...                                Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Posiciona no Usuario Titular							                 Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
       
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Reposiciona o Usuario...	 							                 Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   BA1->(DBSeek(xFilial("BA1")+BD5->(BD5_OPEUSR+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)))
	   
   Endif
   
   cUsrPri := substr( (alltrim(cUsrPri) + space(50 - len(alltrim(cUsrPri)))),1,50 )

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acumula valores da Guia...                                            Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   nTotRecu := nTotRecu + nValor
       
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Verifica se imprime livro                                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  lLivro
       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Grava Registro	                                                 Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros BE4                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se houver filtro executa parse para converter expressoes adv para SQL    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7]) + " ) "
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena a consulta								                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL += "ORDER BY BE4_OPEUSR,BE4_CODEMP,BE4_MATRIC,BE4_TIPREG"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha o arquivo BE4, para abri-lo com a query                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BE4->(dbCloseArea())
PLSQuery(cSQL,"BE4")      

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa BE4 - Glosas				                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BE4->(Eof())

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Verifica se foi cancelada a impressao                                 Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  Interrupcao(lAbortPrint)
       Li ++
       @ Li, nColuna pSay PLSTR0002
       Exit
   Endif    
                      
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Mensagem de processamento                                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   MsProcTXT("Imprimindo "+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)+"...")    
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa BA1-Usuario                                                    Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! BA1->(DBSeek(xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)))
       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
       cMsg += "Usuario: " + BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)
       aadd(aLog,cMsg)
       BE4->(DBSkip())
       Loop
   Endif 
   
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Se nao encontrar a familia, nao imprimo o evento                   Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  ! BA3->(DBSeek(xFilial("BA3")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC)))
       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
       cMsg += "Usuario: " + BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)
       aadd(aLog,cMsg)
       BE4->(DBSkip())
       Loop
   Endif  
   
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
	       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
	       cMsg += "Produto: " + BA3->(BA3_CODINT+BA3_CODPLA)
	       aadd(aLog,cMsg)
	       cNaturez := space(3)
	       cCobert  := space(3)
	   Endif    
   Endif

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa Grupo/Empresa...			                                     Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BE4->(DBSkip())
       Loop
   Endif    

   If  BA3->BA3_TIPOUS <> "1"

	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Acessa Contrato...			                                         Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
	       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
	       aadd(aLog,cMsg)
	       BE4->(DBSkip())
	       Loop
	   Endif    
	
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Acessa Sub-Contrato...			                                     Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
	       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
	       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	       aadd(aLog,cMsg)
	       BE4->(DBSkip())
	       Loop
	   Endif    
	
   Endif

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Identifica tipo de usuario...			                             Ё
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
	       Endif
   	   Endif
   Endif

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Pocisiona 0peradora...  					                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Posiciona Cliente...													 Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Pocisiona SA1...      					                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
       cMsg := "Cliente nao Cadastrado            " + space(3)
       cMsg += "Local/Peg/Numero: " + BE4->BE4_CODLDP + " / " + BE4->BE4_CODPEG + " / " + BE4->BE4_NUMERO + space(3)
       cMsg += "Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BE4->(DBSkip())
       Loop
   Endif	   
   
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Inicializa variaveis                                               Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   cNumEve := BE4->BE4_CODLDP + "." + BE4->BE4_CODPEG + "." + BE4->BE4_NUMERO
   dDatEmi := BE4->BE4_DATPRO
   nValor  := BE4->BE4_VLRGLO
   dDatEve := BE4->BE4_DTDIGI
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Alimenta dados do usuario principal...                                Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Posiciona no Usuario Titular							                 Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
       
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Reposiciona o Usuario...	 							                 Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   BA1->(DBSeek(xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)))
	   
   Endif
   
   cUsrPri := substr( (alltrim(cUsrPri) + space(50 - len(alltrim(cUsrPri)))),1,50 )

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acumula valores da Guia...                                            Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   nTotRecu := nTotRecu + nValor
       
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Verifica se imprime livro                                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  lLivro
       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Grava Registro	                                                 Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Reembolsos...			                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := " SELECT BKD_CODRBS, BKD_CODINT, BKD_CODEMP, BKD_MATRIC, BKD_TIPREG, "
cSQL +=        " BKD_DATDIG, BKD_DATA, BKD_VLRREM " 
cSQL += " FROM " + cBKDName 
cSQL += " WHERE BKD_CODINT = '" + cOper + "' AND "
cSQL +=       " BKD_CODEMP >= '" + cEmpIni + "' AND "
cSQL +=       " BKD_CODEMP <= '" + cEmpFim + "' AND "
cSQL +=       " BKD_DATDIG >= '" + dtos(dDatIni) + "' AND "
cSQL +=       " BKD_DATDIG <= '" + dtos(dDatFim) + "' AND "
cSQL += cBKDName + ".D_E_L_E_T_ <> '*' "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se houver filtro executa parse para converter expressoes adv para SQL    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7]) + " ) "
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena a consulta								                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL += "ORDER BY BKD_CODINT,BKD_CODEMP,BKD_MATRIC,BKD_TIPREG"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha o arquivo BD5, BE4 e BKD			  		                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BD5->(dbCloseArea())
BE4->(dbCloseArea())
BKD->(dbCloseArea())
PLSQuery(cSQL,"BKD")          

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa BKD - REEMBOLSO			                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BKD->(Eof())

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Verifica se foi cancelada a impressao                                 Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  Interrupcao(lAbortPrint)
       Li ++
       @ Li, nColuna pSay PLSTR0002
       Exit
   Endif    
                      
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Mensagem de processamento                                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   MsProcTXT("Imprimindo "+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)+"...")    
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa BA1-Usuario                                                    Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! BA1->(DBSeek(xFilial("BA1")+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)))
       cMsg := "Usuario (BA1) nao cadastrado            " + space(3)
       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
       cMsg += "Usuario: " + BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)
       aadd(aLog,cMsg)
       BKD->(DBSkip())
       Loop
   Endif   
   
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa BA3-Familia								                  Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  ! BA3->(DBSeek(xFilial("BA3")+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC)))
       cMsg := "Familia/Usuario (BA3) nao cadastrado    " + space(3)
       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
       cMsg += "Usuario: " + BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)
       aadd(aLog,cMsg)
       BKD->(DBSkip())
       Loop
   Endif    

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acessa Grupo/Empresa...			                                     Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
       cMsg := "Grupo/Empresa (BG9) nao cadastrado            " + space(3)
       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
       cMsg += "Grupo/Empresa: " + BA1->(BA1_CODINT+BA1_CODEMP)
       aadd(aLog,cMsg)
       BKD->(DBSkip())
       Loop
   Endif    
   
   If BA3->BA3_TIPOUS <> "1"
   
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Acessa Contrato...			                                         Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If ! BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	       cMsg := "Contrato (BT5) nao cadastrado            " + space(3)
	       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
	       cMsg += "Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
	       aadd(aLog,cMsg)
	       BKD->(DBSkip())
	       Loop
	   Endif    
	   
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Acessa Sub-Contrato...			                                     Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If ! BQC->(DbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	       cMsg := "Sub-Contrato (BQC) nao cadastrado            " + space(3)
	       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
	       cMsg += "Sub-Contrato: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	       aadd(aLog,cMsg)
	       BKD->(DBSkip())
	       Loop
	   Endif    

   Endif
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Identifica tipo de usuario...			                             Ё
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
	       Endif
   	   Endif
   Endif

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Pocisiona 0peradora...  					                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Posiciona Cliente...													 Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Pocisiona SA1...      					                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If ! SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
       cMsg := "Cliente nao Cadastrado            " + space(3)
       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
       aadd(aLog,cMsg)
       BKD->(DBSkip())
       Loop
   Endif	   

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
	       cMsg += "Reembolso: " + BKD->BKD_CODRBS + space(3)
	       cMsg += "Usuario: " + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	       aadd(aLog,cMsg)
	       BKD->(DBSkip())
	       Loop
	   Endif    
   Endif    
   
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Inicializa variaveis                                               Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   cNumEve := BKD->BKD_CODRBS
   dDatEmi := BKD->BKD_DATA
   nValor  := BKD->BKD_VLRREM
   dDatEve := BKD->BKD_DATDIG

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Alimenta dados do usuario principal...                                Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Posiciona no Usuario Titular							                 Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
       
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Reposiciona o Usuario...	 							                 Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   BA1->(DBSeek(xFilial("BA1")+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)))
	   
   Endif

   cUsrPri := substr( (alltrim(cUsrPri) + space(50 - len(alltrim(cUsrPri)))),1,50 )

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Acumula valores da Guia...                                            Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   nTotRess := nTotRess + nValor
       
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Verifica se imprime livro                                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  lLivro
       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Grava Registro	                                                 Ё
       //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona Operadora...					                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(DbSeek(xFilial("BA0")+cOper))

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime livro                                                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  lLivro
    
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime termo de abertura...		                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

    Tmp->(DbGoTop())
    
    While ! Tmp->(EOF())
    
    	cTipo := Tmp->TIPREG    
    	
	    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Trata quantidade de linhas...                                     Ё
	    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

		    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Trata quantidade de linhas...                                     Ё
		    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    If  Li > nQtdLin
		        Livro6Cabec(cTitulo,cCabec1,cCabec2)
		    Endif
		    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Imprime linha                                                     Ё
		    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime total...     				                                     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime total geral...     				                                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BKD->(dbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo temporario...                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
if( select( "Tmp" ) > 0 )
	oTempTMP:delete()
endIf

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