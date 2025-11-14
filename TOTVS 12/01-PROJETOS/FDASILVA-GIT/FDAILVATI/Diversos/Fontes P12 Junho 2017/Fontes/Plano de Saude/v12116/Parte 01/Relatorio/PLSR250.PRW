
#INCLUDE "Plsr250.ch"
#include "PLSMGER.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR250 Ё Autor Ё Tulio Cesar            Ё Data Ё 27.07.00 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Posicao financeira por contrato.                           Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR250()                                                  Ё╠╠╠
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
//Ё Define nome da funcao                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function PLSR250()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis padroes para todos os relatorios...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nQtdLin
PRIVATE cNomeProg   := "PLSR250"
PRIVATE nCaracter   := 15
PRIVATE nLimite     := 132
PRIVATE cTamanho    := "M"
PRIVATE cTitulo     := FunDesc() //"PosiГЦo Financeira de CobranГa"
PRIVATE cDesc1      := STR0002
PRIVATE cDesc2      := "" 
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BA3"
PRIVATE cPerg       := "PLR250"
PRIVATE nRel        := "PLSR250"
PRIVATE nli         := 01
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aOrderns    := {STR0003}
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 }
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := STR0004
PRIVATE cCabec2     := ""
PRIVATE nColuna     := 00
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Parametros do relatorio (SX1)...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nTipoIm
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza perguntas                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1()  
AjustaSX1()

If FindFunction("CRIASXB595")      
	CriaSXB595()             
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nRel := SetPrint(cAlias,nRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi cancelada a operacao                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nLastKey  == 27
   Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa parametros do relatorio...                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)

nTipoImp   := mv_par01
cGruDe     := mv_par02
cGruAte    := mv_par03
cMatDe     := mv_par04
cMatAte    := mv_par05
lAberto    := If(mv_par06==1,.T.,.F.)
nConsid    := mv_par07
nQtdPar    := mv_par08
nDias      := mv_par09
cGrpCobDe  := mv_par10
cGrpCobAte := mv_par11
nVenctoDe  := mv_par12
nVenctoAte := mv_par13
cNatureDe  := mv_par14
cNatureAte := mv_par15
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura Limite de linhas                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nTipoImp == 1
   nQtdLin := 55
Else
   nQtdLin := 70
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o titulo...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTitulo := alltrim(cTitulo) + STR0005 + aOrderns[aReturn[8]]
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Emite relat╒rio                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde({|| R250Imp() }, cTitulo, "", .T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera filtro feito no arquivo BA3...                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA3->(DbClearFilter())
BA3->(RetIndex("BA3"))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R250Imp  Ё Autor Ё Tulio Cesar           Ё Data Ё 27.07.00 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime a listagem financeira por contrato...              Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R250Imp()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё IndRegua...                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nOrd    := aReturn[8]
Local nCont
LOCAL cFor
LOCAL cOrdem
LOCAL cInd    := CriaTrab(Nil,.F.)
LOCAL pMoeda  := "@E 99,999.99"
LOCAL nSaldo
LOCAL nQtdCon := 0
LOCAL nSalCon := 0
LOCAL i
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTxt(PLSTR0001)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta expressao de filtro para o IndRegua...                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFor := "BA3_FILIAL = '"+xFilial("BA3")+"'"

cFor := cFor + " .And. BA3_CODEMP >= '"+cGruDe+"' .And. BA3_CODEMP <= '"+cGruAte+"'"
cFor := cFor + " .And. BA3_MATRIC >= '"+cMatDe+"' .And. BA3_MATRIC <= '"+cMatAte+"'"
cFor := cFor + " .And. BA3_GRPCOB >= '"+cGrpCobDe+"' .And. BA3_GRPCOB <= '"+cGrpCobAte+"'"
cFor := cFor + " .And. BA3_VENCTO >= "+AllTrim(Str(nVenctoDe))+" .And. BA3_VENCTO <= "+AllTrim(Str(nVenctoAte))
cFor := cFor + " .And. BA3_NATURE >= '"+cNatureDe+"' .And. BA3_NATURE <= '"+cNatureAte+"'"

If ! Empty(aReturn[7])
   cFor := cFor + " .And. "+AllTrim(aReturn[7])
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta ordem de acordo com o parametro...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If     nOrd == 1
       cOrdem := "BA3_FILIAL+STR(BA3->BA3_VENCTO,3)+BA3_CODINT+BA3_CODEMP+BA3_MATRIC"
Endif      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta filtro de acordo com os grupos informados no parametro...          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA3->(IndRegua("BA3",cInd,cOrdem,nil,cFor,nil,.T.))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa fim de arquivo...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BA3->(Eof())
   Help("",1,"RECNO")
   Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Ordens Default...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(1))
SA1->(DbSetOrder(1))
SA3->(DbSetOrder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLi := 100
R250Pag()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da impressao dos detalhes...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA3->(DbGoTop())

nQueb := 9999

While ! BA3->(Eof())
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica se foi abortada a impressao...                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If Interrupcao(lAbortPrint)
         nLi ++
         @ nLi, nColuna pSay PLSTR0002
         Exit
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Testa quebra...                                                    Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nQueb <> BA3->BA3_VENCTO
         nLi ++
         @ nLi, nColuna pSay alltrim(STR0006) + Str(BA3->BA3_VENCTO,3)
         nLi ++
         nQueb := BA3->BA3_VENCTO
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Posiciona no cliente do contrato...                                Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      IF ! SA1->(DbSeek(xFilial("SA1")+BA3->(BA3_CODCLI+BA3_LOJA)))
         cNomeCli := Space(Len(SA1->A1_NOME))
      Else                                     
         cNomeCli := SA1->A1_NOME
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Posiciona no vendedor...                                           Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      IF ! SA3->(DbSeek(xFilial("SA3")+BA3->(BA3_CODVEN)))
         cNomeVen := Space(Len(SA3->A3_NREDUZ))
      Else                                     
         cNomeVen := SA3->A3_NREDUZ
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Posiciona no titular...                                            Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BA1->(DbSetOrder(2))
      
      BA1->(DbSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem...                                                  Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cValue := "BA3->"+cOrdem
      cValue := &cValue
      MsProcTXT(STR0007+Str(nQueb,3)+"...")
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Importante: Neste relatorio os dados sao impressos a partir de     Ё
      //Ё             arrays...                                              Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      nCont  := 0
      nSaldo := 0
      aDados := {}
      aSE1   := {}
      lDados := .F.
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Dados do contrato...                                               Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aadd(aDados,BA3->BA3_CODINT + "." + BA3->BA3_CODEMP + "-" + BA3->BA3_MATRIC + Space(02) +;
                  dtoc(BA3->BA3_DATBAS) + Space(03) +;
                  cNomeCli + Space(01) +;
                  SA1->A1_TEL + Space(02) +;
                  substr(BA1->BA1_NOMUSR,1,32) + Space(01) +;
                  substr(BA1->BA1_TELEFO,1,12))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Posiciona no ultimo titulo para este contrato...                   Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      SE1->(DbSetOrder(GETMV("MV_PLORDE1")))
      SE1->(DbSeek(xFilial("SE1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+"9999",.T.))
      SE1->(DbSkip(-1))
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Cabecalho dos titulos para este contrato...                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aadd(aDados,STR0008)
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Busca os titulos que deverao ser impressos...                      Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      While SE1->( !Eof() .And. E1_FILIAL+E1_CODINT+E1_CODEMP+E1_MATRIC) == xFilial("SE1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)
            //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	        //Ё Salta titulos referentes a abatimentos                              Ё
	        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            If  SE1->E1_TIPO $ MVABATIM
                SE1->(DbSkip(-1))
                Loop
            Endif
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Testa parametros...                                                Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            If  lAberto .And. (SE1->E1_SALDO == 0 .Or. dtos(dDataBase) < dtos(SE1->E1_VENCTO))
                SE1->(DbSkip(-1))
                Loop
            Endif   
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Monta dados to titulo...                                           Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            aadd(aSE1,SE1->(RecNo()))
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Acumula dados...                                                   Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            nCont  ++
            nSaldo += SE1->E1_SALDO
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Verifica se considera numero de parcelas                           Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            If  nConsid == 1
                lDados := .T.
                If  nCont == nQtdPar
                    Exit
                Endif
            Endif   
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Verifica se considera dias de atraso                               Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            If  nConsid == 2 .and. (dDataBase - SE1->E1_VENCTO) >= nDias
                lDados := .T.
            Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Acessa titulo anterior...                                          Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      SE1->(DbSkip(-1))
      Enddo
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Monta dados to titulo...                                           Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      For i := 1 to len(aSE1)
          SE1->(dbGoTo(aSE1[i]))
          aadd(aDados,SE1->E1_MESBASE+"/"+SE1->E1_ANOBASE+Space(03)+;
                         dtoc(SE1->E1_VENCTO)+Space(03)+;
                         TransForm(SE1->E1_VALOR,pMoeda)+Space(03)+;
                         TransForm(SE1->E1_SALDO,pMoeda)+Space(04)+;
                         SE1->E1_NUMBCO+Space(04)+;
                         dtoc(SE1->E1_BAIXA)+Space(03)+;
                         TransForm(SE1->E1_VALLIQ,pMoeda))
      Next
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Testa se deve imprimir dados para este contrato...                 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If lDados
         nLi ++
         @ nli, nColuna pSay aDados[1] // Cabecalho do Contrato (1)
         nLi ++
         @ nli, nColuna pSay aDados[2] // Cabecalho dos titulos
         nLi ++
         //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
         //Ё Titulos do Contrato...                                             Ё
         //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         For nCont := 3 To Len(aDados)
             @ nLi, nColuna pSay aDados[nCont]
             nLi ++
         Next
         //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
         //Ё Imprime totais do contrato...                                      Ё
         //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
         nQtdCon ++                                                                
         nSalCon += nSaldo
         @ nLi, nColuna pSay STR0009 + space(20) + TransForm(nSaldo,pMoeda)
         nLi ++
         @ nLi, nColuna pSay Replicate("-",nLimite)
      Endif   
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Controle para salto de paginas...                                  Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      R250Pag()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa proximo registro...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA3->(DbSkip())
Enddo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime totais gerais...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nQtdCon > 0
   nLi ++
   @ nLi, nColuna pSay STR0009 + space(15) + TransForm(nSalCon,"@E 999,999,999.99") + space(28) + STR0010 + transform(nQtdCon,"@E 99,999")
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime rodade padrao do produto Microsiga                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Roda(0,space(10),cTamanho)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera impressao                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5] == 1
    Set Printer To
    Ourspool(nRel)
End
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R250Pag  Ё Autor Ё   Tulio Cesar         Ё Data Ё 20.01.00 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Avanca Pagina caso necessario...                           Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R250Pag()

If nLi > nQtdLin
   nLi       := 01
   nLi       := Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,nCaracter)
Endif


Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё CriaSX1   Ё Autor Ё Angelo Sperandio     Ё Data Ё 16.01.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Atualiza SX1                                               Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
/*/

Static Function CriaSX1()


Local aRegs	:=	{}

aadd(aRegs,{cPerg,"01","Modelo impressora ?           ","Modelo Impresora		","Printer model			","mv_ch1","N", 1,0,0,"C","","mv_par01","Matricial"     ,"Matricial"	,"Matrix"			,"","","Laser/Jato Tint","Laser/Chor.Tint"	,"Laser/Inkjet"		,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Grupo/empresa de ?            ","De Grupo / Empresa		","From Group/Company		","mv_ch2","C", 4,0,0,"G","","mv_par02",""            	,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"03","Grupo/empresa ate ?           ","A Grupo / Empresa		","To Group/Company			","mv_ch3","C", 4,0,0,"G","","mv_par03",""            	,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"04","Matricula de ?                ","De matricula			","From registration		","mv_ch4","C", 6,0,0,"G","","mv_par04",""            	,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"05","Matricula ate ?               ","A matricula			","To registration			","mv_ch5","C", 6,0,0,"G","","mv_par05",""            	,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"06","Somente em Aberto ?           ","Solamente Pendiente	","Pending only				","mv_ch6","N", 1,0,0,"C","","mv_par06","Sim"           ,"Si"			,"Yes"				,"","","Nao"			,"No"				,"No"				,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"07","Considerar ?                  ","Considerar				","Consider					","mv_ch7","N", 1,0,0,"C","","mv_par07","N. de parcelas","N. de cuotas"	,"Nbr. of instal."	,"","","Dias em atraso" ,"Dias en atraso"	,"Days in arrears"	,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"08","N. de parcelas ?              ","N╨ de cuotas 			","Number of installments	","mv_ch8","N", 3,0,0,"G","","mv_par08",""              ,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"09","Dias em atraso ?              ","Dias en  atraso 		","Days in arrears			","mv_ch9","N", 3,0,0,"G","","mv_par09",""              ,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"10","Grupo Cobranca De ?           ","De Grupo Cobranza		","From collection group	","mv_cha","C", 4,0,0,"G","","mv_par10",""              ,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"BR0PLS","BR0"),""})
aadd(aRegs,{cPerg,"11","Grupo Cobranca Ate ?          ","A Grupo Cobranza		","To collection group		","mv_chb","C", 4,0,0,"G","","mv_par11",""              ,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"BR0PLS","BR0"),""})
aadd(aRegs,{cPerg,"12","Dia Vencto De ?               ","De dia de vencimiento	","From due date			","mv_chc","N", 2,0,0,"G","","mv_par12",""              ,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"13","Dia Vencto Ate ?              ","A dia de vencimiento	","To due date 				","mv_chd","N", 2,0,0,"G","","mv_par13",""              ,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"14","Natureza De ?                 ","De naturaleza			","From Category			","mv_che","C",10,0,0,"G","","mv_par14",""              ,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","","SED",""})
aadd(aRegs,{cPerg,"15","Natureza Ate ?                ","A naturaleza			","To Category 				","mv_chf","C",10,0,0,"G","","mv_par15",""              ,""				,""					,"","",""               ,""					,""					,"","",""         ,"","","","",""       ,"","","","","","","","","SED",""})

PlsVldPerg( aRegs )
    
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠Ё Fun┤┘o    ЁAjustaSX1 Ё Autor Ё Julio C.Guerato       Ё Data Ё 17/03/10 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠Ё Descri┤┘o |Ajusta SX1 com as consultas padrУes                         Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso       Ё                                                            Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function AjustaSX1()
Local cF3:="B90PLS"

SX1->(DbSetOrder(1))

//Ajusta: Matricula De
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"04"))
    If SX1->X1_F3<>cF3
	    RecLock("SX1",.F.)
    	SX1->X1_F3:=cF3
	    SX1->(MsUnlock())
	EndIf
EndIf

//Ajusta: Matricula Ate
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"05"))
    If SX1->X1_F3<>cF3
	    RecLock("SX1",.F.)
        SX1->X1_F3:=cF3
        SX1->(MsUnlock())
    EndIf
EndIf

Return