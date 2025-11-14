#INCLUDE "PLSR030.ch"
#INCLUDE "PROTHEUS.CH"
#IFDEF TOP
   #INCLUDE "TOPCONN.CH"
#ENDIF   
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR030 Ё Autor Ё Marco Paulo            Ё Data Ё 24.10.01 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Lista Tabela Dinamica de Eventos                           Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR030()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial                               Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддеддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Associa arquivo de definicoes                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
#include "PLSMGER.CH"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define nome da funcao                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function PLSR030()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis padroes para todos os relatorios...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nQtdLin     := 48        // Qtd de Linhas Por Pagina
PRIVATE nLimite     := 132       // Limite de Colunas
PRIVATE cTamanho    := "M"       // P=Pequeno;M=Medio;G=Grande -> P=80;M=132;G=220 (colunas)
PRIVATE cTitulo     := STR0001 // Titulo do Relatorio //"Relatorios de TDE"
PRIVATE cDesc1      := STR0002 // Descritivo para o usuario //"Este relatorio ira emitir a listagem da"
PRIVATE cDesc2      := STR0003 // Descritivo para o usuario //"tabela dinamica de eventos."
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BA8" // Alias
PRIVATE cPerg       := "PLR030" // Pergunta padrao (SX1) dos parametros
PRIVATE cRel        := "PLSR030" // Nome do Relatorio
PRIVATE nli         := 01   // Variavel padrao para controlar numero de linha
PRIVATE nQtdini     := nli  // Variavel para controlar numero de linha inicial
PRIVATE m_pag       := 1    // Variavel padrao para contar numero da pagina
PRIVATE lCompres    := .F. // nao mude e padrao
PRIVATE lDicion     := .F. // nao mude e padrao
PRIVATE lFiltro     := .T. // Habilitar o filtro ou nao
PRIVATE lCrystal    := .F. // nao mudar controle do crystal reports
PRIVATE aOrderns    := {STR0004,STR0005} // Ordens disponiveis...         //"Operadora + Tabela Honorarios + Codigo TDE"###"Operadora + Tabela Honorarios + Descricao TDE"
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } // padrao nao mude
PRIVATE lAbortPrint := .F. // Controle para abortar (sempre como esta aqui)
PRIVATE cCabec1     := STR0006 // Primeira linha do cabecalho ; //"TABELA DE PROCEDIMENTOS"
PRIVATE cCabec2     := STR0007 // utilizado pela funcao cabec... //"   CODIGO            DESCRICAO                                                                       "
PRIVATE nColuna     := 03 // Numero da coluna que sera impresso as colunas
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do parametro...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cIntDe
PRIVATE cIntAte
PRIVATE cTabDe
PRIVATE cTabAte
PRIVATE cCodDe
PRIVATE cCodAte
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis de mascara (picture)                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE pMoeda      := "@E 99,999,999.99"
PRIVATE pQtd        := "99"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa ambiente do relatorio somente top...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! PLSRelTop()
   Return
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint (padrao)                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRel  := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi cancelada a operacao (padrao)                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nLastKey  == 27 // Verifica o cancelamento... 
   Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa parametros do relatorio...                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.) // e padrao, busca os parametros informados...

cIntDe  := mv_par01
cIntAte := mv_par02
cTabDe  := mv_par03
cTabAte := mv_par04
cCodDe  := mv_par05
cCodAte := mv_par06
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora (padrao)                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Emite relat╒rio                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde({|| R030Imp() }, cTitulo, "", .T.) // Exibe dialogo padrao...
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R030Imp  Ё Autor Ё Marco Paulo           Ё Data Ё 24.10.01 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime TDE...                                             Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R030Imp()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cSQL
LOCAL nOrdSel := aReturn[8] // Ordem selecionada...
LOCAL cString     := "" // Variavel que guarda o registro corrente do arquivo de detalhes
//LOCAL cString1    := "" // Variavel que guarda o registro corrente do arquivo de detalhes
LOCAL cQtdStr     := 0  // Variavel que guarda a qtde de caracteres no registro corrente
LOCAL cCodTab     := ""  // Variavel que guarda o codigo da tabela do registro corrente
LOCAL cCabVar     := ""  // Variavel que guarda o cabecalho atual do registro
//LOCAL cCONT       := 0   // Variavel que conta numero de registros
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTxt(PLSTR0001) // Nao mude e padrao...
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz filtro no arquivo...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
#IFDEF TOP
        cSQL := "SELECT * FROM "+BA8->(RetSQLName("BA8"))+" WHERE "
        cSQL += "BA8_FILIAL = '"+xFilial("BA8")+"' "
        cSQL += "AND D_E_L_E_T_ = ' '  AND "
        cSQL += "BA8_CODTAB >= '"+cIntDe+cTabDe+"' AND BA8_CODTAB <= '"+cIntAte+cTabAte+"' AND "
        cSQL += "BA8_CODPRO >= '"+cCodDe+"' AND BA8_CODPRO <= '"+cCodAte+"'"
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Se houver filtro executa parse para converter expressoes adv para SQL    Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        If ! Empty(aReturn[7])
           cSQL += " and " + PLSParSQL(aReturn[7])
        Endif   
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Define order by de acordo com a ordem...                                 Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        If     nOrdSel == 1
               cSQL += " ORDER BY BA8_FILIAL+BA8_CODTAB+BA8_CODPRO"
        ElseIf nOrdSel == 2
               cSQL += " ORDER BY BA8_FILIAL+BA8_CODTAB+BA8_DESCRI"
        Endif       

        cSQL := PLSAvaSQL(cSQL)
        TCQUERY cSQL NEW ALIAS "BA8Trb"
#ENDIF        

BA8Trb->(DbGotop())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da impressao dos detalhes...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

While ! BA8Trb->(Eof())
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                  Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT(STR0008+BA8Trb->BA8_DESCRI+"...") //"Imprimindo "
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica se foi abortada a impressao...                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If Interrupcao(lAbortPrint)
         nLi ++
         @ nLi, nColuna pSay PLSTR0002
         Exit
      Endif                       

      cSQL := "SELECT * FROM "+BF8->(RetSQLName("BF8"))+" WHERE D_E_L_E_T_ = '' AND "
      cSQL += "BF8_FILIAL = '"+xFilial("BF8")+"' AND BF8_CODINT+BF8_CODIGO = '"+BA8Trb->(BA8_CODTAB)+ "' ORDER BY BF8_FILIAL+BF8_CODINT+BF8_CODIGO"
      cSQL := PLSAvaSQL(cSQL)
      #IFDEF TOP
         TCQUERY cSQL NEW ALIAS "BF8Trb"
      #ENDIF   
      BF8Trb->(DbGoTop())

      cCabec1 := "   " + "[ " + Rtrim(BF8Trb->BF8_DESCM) + " ]"
      cCabec2 := "   CODIGO            DESCRICAO                                                                       "
      cString := Transform(BA8Trb->BA8_CODPRO,PLSAMSKTb('B',BA8Trb->BA8_CODTAB,BA8Trb->BA8_CODPRO))
      cString := cString + space(16-len(cString)) + "  " + substr(BA8Trb->BA8_DESCRI,1,80) 
 
      cSQL := "SELECT * FROM "+BD4->(RetSQLName("BD4"))+" WHERE D_E_L_E_T_ = '' AND "
      cSQL += "BD4_FILIAL = '"+xFilial("BD4")+"' AND BD4_CODTAB+BD4_CODPRO = '"+BA8Trb->(BA8_CODTAB+BA8_CODPRO)+"' ORDER BY BD4_FILIAL+BD4_CODIGO"
      cSQL := PLSAvaSQL(cSQL)
      #IFDEF TOP
          TCQUERY cSQL NEW ALIAS "BD4Trb"
      #ENDIF    
      cQtdStr  := len(cString)
      BD4Trb->(DbGoTop())
      While ! BD4Trb->(Eof())
//        cString     := cString + "     "  +  If(len(Rtrim(BD4Trb->BD4_CODIGO))>=3,Rtrim(BD4Trb->BD4_CODIGO),Rtrim(BD4Trb->BD4_CODIGO) + " ") 
          cCabec2     := cCabec2 + "     "  +  If(len(Rtrim(BD4Trb->BD4_CODIGO))>=3,Rtrim(BD4Trb->BD4_CODIGO),Rtrim(BD4Trb->BD4_CODIGO) + " ") 
      BD4Trb->(DbSkip())
      Enddo                                          
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё IMPRIME O CABECALHO DA PRIMEIRA PAGINA                                   Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nLi == nQtdini .or. cCodtab <> BA8Trb->BA8_CODTAB 
         cCodTab := BA8Trb->BA8_CODTAB        
         cCabvar := cCabec2
         nli := Cabec(cTitulo,cCabec1,cCabec2)
         nli ++
      Endif   
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Imprime detalhe...                                                 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      IF BA8Trb->BA8_NIVEL <> "3" 
           _cNivel := UPPER(X3COMBO("BA8_NIVEL",BA8Trb->BA8_NIVEL))
           cString  := cString + "     " + _cNivel 
      ENDIF

      cString := cString + space(3) 
      
      BD4Trb->(DbGoTop())
      While ! BD4Trb->(Eof())
           cString  := cString + "  " + If(len(Ltrim(STR(BD4Trb->BD4_VALREF)))>=6,Ltrim(STR(BD4Trb->BD4_VALREF)),Ltrim(STR(BD4Trb->BD4_VALREF))+ space(6-len(Ltrim(STR(BD4Trb->BD4_VALREF)))))   
      BD4Trb->(DbSkip())
      Enddo                                          
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Imprime detalhe...                                                 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If cCabVar <> cCabec2 // Verifica se o cabecalho de itens mudou
         cCabvar := cCabec2
         // imprime linha divisoria
         @ nLi++,00 PSAY __PrtThinLine()  
         // imprime novo cabecalho de itens 
         @ nLi++,00 pSay cCabec2
         // imprime linha divisoria
         @ nLi++,00 PSAY __PrtThinLine()  
         // imprime itens 
         @ nLi,nColuna pSay cString 
         nLi ++   
      else   
         // imprime itens 
         @ nLi,nColuna pSay cString 
          nLi ++   
      Endif      
      If nLi > nQtdLin .or. cCodtab <> BA8Trb->BA8_CODTAB 
         cCodTab := BA8Trb->BA8_CODTAB
         cCabec1 := "   " + "[ " + Rtrim(BF8Trb->BF8_DESCM) + " ]"
         cCabvar := cCabec2
         R030Cabec() 
      Endif 

      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Fecha areas de arquivos abertas                                    Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BD4Trb->(DbCloseArea())

      BF8Trb->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa proximo registro...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA8Trb->(DbSkip())
Enddo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime rodape do relatorio...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//Roda(0,space(10),cTamanho)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA8Trb->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera impressao                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5] == 1 // Abre spooll se foi selecionado imprensao em disco...
    Set Printer To
    Ourspool(cRel)
End
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R030Cabec Ё Autor Ё Marco Paulo          Ё Data Ё 24.10.01 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime TDE...                                             Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R030Cabec()      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Roda(0,space(10),cTamanho)

nLi ++
nLi := Cabec(cTitulo,cCabec1,cCabec2,cRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
nLi ++
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return                                                                       
//            @ ++nLi,nColuna pSay cString + "  " + BD4Trb->BD4_CODIGO 
//            ncoluna := 00     
//            cString := space(cQtdStr)
//            ncoluna := (ncoluna+cQtdStr)-(len(BD4Trb->BD4_CODIGO)-5) 
//            @ ++nLi,nColuna pSay Ltrim(STR(BD4Trb->BD4_VALREF)) 
//            ncoluna := 0
                                                  
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSR030Tb  Ё Autor Ё Tulio Cesar          Ё Data Ё 29.08.2001 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Monta mascara virtualmente. Utilizado no campo BR9_CODPRO     Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSR030Tb(cCodTabPro,cOri)
LOCAL   cMascara   := ""
LOCAL   cRet  
LOCAL   nRecBF8    := BF8->(Recno())
LOCAL   vVAL       := 1

BF8->(DbClearFilter())

BF8->(DbSetOrder(1))
If ! BF8->(DbSeek(xFilial("BF8")+cCodTabPro))
   cRet := cOri
   Return(cRet)
Endif          

While ! BF8->(Eof()) .And. BF8->(BF8_FILIAL+BF8_CODINT+BF8_CODIGO) == xFilial("BF8")+cCodTabPro
      cMascara += Substr(cOri,vVal,Val(BF8->BF8_DIGITO))+BF8->BF8_SEPARA
      vVal     := vVal + Val(BF8->BF8_DIGITO)
BF8->(DbSkip())
Enddo      

BF8->(DbGoTo(nRecBF8))

cRet := cMascara

Return(cRet)



