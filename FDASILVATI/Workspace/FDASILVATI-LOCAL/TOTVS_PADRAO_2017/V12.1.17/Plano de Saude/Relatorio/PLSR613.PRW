
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    ЁPLSR613  Ё Autor Ё Guilherme Brunoro      Ё Data Ё 04.11.02 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Lista Usuarios                                             Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR613                                                    Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial                               Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддеддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё06/01/2003Ё      Ё Brunoro     Ё controle de campos virtuais           Ё╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define nome da funcao                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function PLSR613()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis padroes para todos os relatorios...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nQtdLin     := 64    
PRIVATE nLimite     := 132     
PRIVATE cTamanho    := "M"     
PRIVATE cTitulo     := "Relatorio do cadastro de Usuarios" 
PRIVATE cDesc1      := "Este relatorio ira emitir os dados cadastrais ds"
PRIVATE cDesc2      := "Usuarios" 
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BA1"
PRIVATE cPerg       := "PLR613"
PRIVATE cRel        := "PLSR613"
PRIVATE nli         := 01   
PRIVATE m_pag       := 1    
PRIVATE lCompres    := .F. 
PRIVATE lDicion     := .F. 
PRIVATE lFiltro     := .T. 
PRIVATE lCrystal    := .F. 
PRIVATE aOrderns    := {"Codigo","Nome"} 
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } 
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := "" 
PRIVATE cCabec2     := ""
PRIVATE nColuna     := 01 
PRIVATE aLinha      := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do parametro...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cUsuDe   := mv_par01 // Usuario de
PRIVATE cUsuAte  := mv_par02 // Usuario ate
PRIVATE nAtivo   := mv_par03 // Somente ativos (Sim;Nao;Ambos)
PRIVATE cFolder  := mv_par04 // Folders a nao imprimir
PRIVATE cMatAnD	 
PRIVATE cMatAnA  
PRIVATE lImpMaA  
CriaSX1()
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
//Ё Verifica se foi cancelada a operacao (padrao)                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nLastKey  == 27 
   Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa parametros do relatorio...                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)
cUsuDe   := mv_par01
cUsuAte  := mv_par02
nAtivo   := mv_par03
cFolder  := mv_par04           
cMatAnD	 := mv_par05
cMatAnA  := mv_par06
lImpMaA  := If(mv_par07==1,.t.,.f.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora (padrao)                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Emite relat╒rio                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde({|| R613Imp() }, cTitulo, "", .T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R613Imp  Ё Autor Ё Guilherme Brunoro     Ё Data Ё 04.11.02 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio...                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R613Imp()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cSQL
LOCAL nOrdSel  := aReturn[8] 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cadastro da Rede de Atendimento...                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cBA1Name := RetSQLName("BA1")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis de trabalho...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cCodUsu
LOCAL cCampX3
LOCAL cCampCb
LOCAL cContX3
LOCAL cTypeX3   
LOCAL cArqOrd
LOCAL cArqSek      
LOCAL cSx3Sek                        
LOCAL cCampBx
LOCAL cResuBx
LOCAL lAux 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTxt(PLSTR0001) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz filtro no arquivo...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT * "
cSQL += "FROM "+cBA1Name+" "
cSQL += "WHERE "+cBA1Name+".D_E_L_E_T_ = '' AND "
cSQL += "BA1_FILIAL = '"+xFilial("BA1")+"'  AND "
cSQL += "BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG >= '"+cUsuDe+"' AND BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG <= '"+cUsuAte+"' "
If !Empty(cMatAnA)
	cSQL += "AND BA1_MATANT >= '"+cMatAnD+"' AND BA1_MATANT <= '"+cMatAnA+"' "
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё De acordo com parametro mv_par03 : bloqueado ou nao                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If      nAtivo == 1 //ativo
        cSQL += " AND BA1_MOTBLO = '' " 
ElseIf  nAtivo == 2 //bloqueado      
        cSQL += " AND BA1_MOTBLO <> '' "
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se houver filtro executa parse para converter expressoes adv para SQL    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! Empty(aReturn[7])
   cSQL += " AND (" + PLSParSQL(aReturn[7])+" ) "
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё De acordo com a ordem....                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If      nOrdSel == 1
        cSQL += "ORDER BY BA1_CODINT,BA1_CODEMP,BA1_MATRIC,BA1_TIPREG"
ElseIf  nOrdSel == 2       
        cSQL += "ORDER BY BA1_NOMUSR"
Endif

PLSQuery(cSQL,"BA1TRB")
BA1TRB->(DbGotop())
cCodUsu := BA1TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
R613Cabec()      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da impressao dos detalhes...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BA1TRB->(Eof())
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                  Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT("Imprimindo "+BA1TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)+"...")
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica se foi abortada a impressao...                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If Interrupcao(lAbortPrint)
         nLi ++
         @ nLi, nColuna pSay PLSTR0002
         Exit
      Endif                       
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Posiciono no Grupo-Empresa...                                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BG9->(DbSetOrder(1))// BG9_CODINT + BG9_CODIGO + BG9_TIPO
      BG9->(DbSeek(xFilial("BG9")+BA1TRB->(BA1_CODINT+BA1_CODEMP)))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Posiciono no Contrato...                                                 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BT5->(DbSetOrder(1))// BT5_CODINT + BT5_CODIGO + BT5_NUMCON + BT5_VERSAO
      BT5->(DbSeek(xFilial("BT5")+BA1TRB->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Posiciono no Sub-Contrato...                                             Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BQC->(DbSetOrder(1))// BQC_CODIGO + BQC_NUMCON + BQC_VERCON + BQC_SUBCON + BQC_VERSUB
      BQC->(DbSeek(xFilial("BQC")+BA1TRB->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Imprime grupo...                                                   Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If !lImpMaA
	      @ nLi, nColuna pSay "Usuario     : "+BA1TRB->BA1_CODINT+"-"+BA1TRB->BA1_CODEMP+"-"+BA1TRB->BA1_MATRIC+;
	                           "-"+BA1TRB->BA1_TIPREG+" - Nome: "+BA1TRB->BA1_NOMUSR
	  Else
	      @ nLi, nColuna pSay "Usuario     : "+BA1TRB->BA1_MATANT+" - Nome: "+BA1TRB->BA1_NOMUSR
	  Endif
      @ ++nLi, nColuna pSay "Grup/Empresa: "+BA1TRB->BA1_CODEMP+"-"+Substr(BG9->BG9_DESCRI,1,30)
      @ ++nLi, nColuna pSay "Contrato    : "+BA1TRB->BA1_CONEMP+" - Versao: "+BA1TRB->BA1_VERCON+" - "+;
                             Posicione("BII",1,xFilial("BII")+BT5->BT5_TIPCON,"BII_DESCRI")
      @ ++nLi, nColuna pSay "Sub-Contrato: "+BA1TRB->BA1_SUBCON+"    - Versao: "+;
                             BA1TRB->BA1_VERSUB+" - "+BQC->BQC_DESCRI
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё verifica proxima pagina...                                         Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nLi > nQtdLin
         R613Cabec()
      Endif 
      While cCodUsu == BA1TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Imprime BA1 - Usuarios...                                          Ё
            //Ё Posiciono no arquivo SXA (Folders)...                              Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            SXA->(DbSetOrder(01))//ALIAS+ORDEM
            If SXA->(Dbseek("BA1"))
               While ! SXA->(Eof()) .And. SXA->XA_ALIAS == cAlias
                    If SXA->XA_ORDEM $ cFolder
                       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
                       //Ё Acessa proximo registro...                                         Ё
                       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                       SXA->(DbSkip())
                       Loop
                     Endif
                     nLi++
                     @ ++nLi, nColuna pSay SXA->XA_DESCRIC
                     //@ ++nLi, nColuna pSay Replicate("-",131)
                     lAux    := .T.
                     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
                     //Ё verifica proxima pagina...                                         Ё
                     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                     If nLi > nQtdLin
                        R613Cabec()
                     Endif 
                     //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
                     //Ё Posiciono no arquivo SX3 (Dicionario)...                           Ё
                     //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                     SX3->(DbSetOrder(04))//ALIAS+FOLDER
                     If SX3->(Dbseek("BA1"+SXA->XA_ORDEM))
                        While ! SX3->(Eof()) .And. SX3->X3_ARQUIVO == cAlias .And. SX3->X3_FOLDER == SXA->XA_ORDEM
                            //    If SX3->X3_CONTEXT == "V" .Or. SX3->X3_VISUAL == "V" .Or. ! X3Uso(SX3->X3_USADO)
                                If ! X3Uso(SX3->X3_USADO)
                                   SX3->(DbSkip())
                                   Loop
                                Endif
                                cCampX3 := SX3->X3_CAMPO
                                cCampCb := cCampX3
                                cCampX3 := "BA1TRB->"+cCampX3
                                cTypeX3 := SX3->X3_TIPO
                                If SX3->X3_CONTEXT == "V"
                               	   // Chumbei
                                   If cCampX3 == "BA1TRB->BA1_DESUSU"
                                      cContX3 := Posicione("BIH",1,xFilial("BIH")+BA1TRB->BA1_TIPUSU,"BIH_DESCRI")
                                   Elseif  cCampX3 == "BA1TRB->BA1_DESGRA"
                                       cContX3 := Posicione("BRP",1,xFilial("BRP")+BA1TRB->BA1_GRAUPA,"BRP_DESCRI")
                                   Elseif  cCampX3 == "BA1TRB->BA1_DESCIV"
                                       cContX3 := Posicione("SX5",1,xFilial("SX5")+"33"+BA1TRB->BA1_ESTCIV,"X5_DESCRI")
                                   Elseif  cCampX3 == "BA1TRB->BA1_IDADE "
                                       cContX3 := Alltrim(Str(Calc_Idade(dDataBase,BA1TRB->BA1_DATNAS)))
                                   Elseif  cCampX3 == "BA1TRB->BA1_VLRIND"
                                       cContX3 := " "
                                   Elseif  cCampX3 == "BA1TRB->BA1_MATUSU"
                                       cContX3 := " "
                                   Elseif  cCampX3 == "BA1TRB->BA1_DESBLO"
                                       cContX3 := " "
                                   Elseif  cCampX3 == "BA1TRB->BA1_DESCFU"
                                       cContX3 := Posicione("SRJ",1,xFilial("SRJ")+BA1TRB->BA1_CODFUN,"RJ_DESC")
                                   Elseif  cCampX3 == "BA1TRB->BA1_DESSET"
                                       cContX3 := Posicione("BLM",1,xFilial("BLM")+BA1TRB->BA1_CODSET,"BLM_DESSET")
                                   Elseif  cCampX3 == "BA1TRB->BA1_DESPRF"
                                       cContX3 := Posicione("BCX",1,xFilial("BCX")+BA1TRB->BA1_CODPRF,"BCX_DESCRI")
                                   Else                                     
                                       cContX3 := " "
                                   Endif
                                Else
                                   If cTypeX3 == "N" 
			                           cContX3 := Alltrim(Str(&cCampX3))
                    	           Elseif cTypeX3 == "D"
                   		               cContX3 := Dtoc(&cCampX3)
                                   Else   
                                       cContX3 := &cCampX3        
                                   Endif
                                Endif                  
                                If lAux
                                   If ! Empty(SX3->X3_CBOX)
                                      cCampBx := "X3COMBO('"+cCampCb+"',"+cCampX3+")"
                                      cResuBx := &cCampBx
                                      @ ++nLi, nColuna pSay X3TITULO()+": "+cResuBx
                                      SX3->(DbSetOrder(04))//ALIAS+FOLDER
                                   Else  
                                      @ ++nLi, nColuna pSay X3TITULO()+": "+Subs(cContX3,1,40)
                                   Endif
                                   lAux    := .F.
                                Else 
                                   If ! Empty(SX3->X3_CBOX)
                                      cCampBx := "X3COMBO('"+cCampCb+"',"+cCampX3+")"
                                      cResuBx := &cCampBx
                                      @ nLi, 67 pSay X3TITULO()+": "+cResuBx
                                      SX3->(DbSetOrder(04))//ALIAS+FOLDER
                                   Else
                                      @ nLi, 67 pSay X3TITULO()+": "+Subs(cContX3,1,40)
                                   Endif
                                   lAux    := .T.
                                Endif
                                //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
                                //Ё verifica proxima pagina...                                         Ё
                                //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                                If nLi > nQtdLin
                                   R613Cabec()
                                Endif 
                        SX3->(DbSkip())
                        Enddo
                     Endif         
               SXA->(DbSkip())
               Enddo
            Endif
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Acessa proximo registro...                                         Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            BA1TRB->(DbSkip())
      Enddo
      nLi++
      cCodUsu := BA1TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Imprime cabecalho...                                                     Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      R613Cabec()      
Enddo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime rodape do relatorio...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Roda(0,space(10),cTamanho)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1TRB->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera impressao                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5] == 1 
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
╠╠ЁPrograma   Ё R613Cabec Ё Autor Ё Guilherme Brunoro    Ё Data Ё 04.11.02 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime Cabecalho                                          Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R613Cabec()      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLi ++
nLi := Cabec(cTitulo,cCabec1,cCabec2,cRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
nLi ++
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Return          

Static Function CriaSX1()

Local aRegs	:=	{}

aadd(aRegs,{cPerg,"05","Matr. Antiga de ?            ","","","mv_ch5","C", 17,0,0,"G",""           ,"mv_par5",""            	,"","","","",""               	,"","","","",""              ,"","","","",""       ,"","","","","","","","","",""})
aadd(aRegs,{cPerg,"06","Matr. Antiga ate ?           ","","","mv_ch6","C", 17,0,0,"G",""           ,"mv_par6",""            	,"","","","",""               	,"","","","",""              ,"","","","",""       ,"","","","","","","","","",""})
aadd(aRegs,{cPerg,"07","Imp. Matr. Antiga?           ","","","mv_ch7","N", 1,0,0,"C",""           ,"mv_par7","Sim"         	,"","","","","Nao"            	,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})

PlsVldPerg( aRegs )
    
Return                                                             
