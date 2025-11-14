
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR029 Ё Autor Ё Alexander Santos       Ё Data Ё 18.03.05 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Monitorar dependentes                                      Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR029                                                    Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial                               Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддеддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё			 Ё      Ё  			  Ё 						              Ё╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSR029()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis padroes para todos os relatorios...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nQtdLin     := 58
PRIVATE nLimite     := 132     
PRIVATE cTamanho    := "M"     
PRIVATE cTitulo     := "Relacao de dependentes que irao atingir maioridade"
PRIVATE cDesc1      := "Este relatorio ira listar os dependentes que irao atingir"
PRIVATE cDesc2      := "maioridade, conforme parametros informados."
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BA1"
PRIVATE cPerg       := "PLR029"
PRIVATE cRel        := "PLSR029"
PRIVATE nli         := 99
PRIVATE m_pag       := 1    
PRIVATE lCompres    := .F. 
PRIVATE lDicion     := .F. 
PRIVATE lFiltro     := .T. 
PRIVATE lCrystal    := .F. 
PRIVATE aOrderns    := {} 
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } 
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := "  Matricula            Nome                                              Dt. Nascimento  Idade  UniversitАrio   Tp. Dependente"
PRIVATE cCabec2     := ""
PRIVATE nColuna     := 01 
PRIVATE aLinha      := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados do parametro...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cOper    
Private cEmpDe   
Private cEmpAte  
Private cConDe	 
Private cConAte	 
Private cSubDe	 
Private cSubAte	 
Private cMatDe   
Private cMatAte  
Private dDatDe	 
Private dDatAte	 
Private nIdadeN 
Private nIdadeU  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa ambiente do relatorio somente top...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  ! PLSRelTop()
    Return
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint (padrao)                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRel := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi cancelada a operacao (padrao)                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nLastKey  == 27 
    Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa parametros do relatorio...                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)      
cOper    := Mv_Par01
cEmpDe   := Mv_Par02
cEmpAte  := Mv_Par03
cConDe	 := Mv_Par04
cConAte	 := Mv_Par05
cSubDe	 := Mv_Par06
cSubAte	 := Mv_Par07
cMatDe   := Mv_Par08
cMatAte  := Mv_Par09
dDatDe	 := Mv_Par10
dDatAte	 := Mv_Par11
nIdadeN  := Mv_Par12
nIdadeU  := Mv_Par13
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora (padrao)                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Emite relat╒rio                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde({|| R029Imp() }, cTitulo, "", .T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R029Imp  Ё Autor Ё Alexander Santos      Ё Data Ё 04.11.02 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio...                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function R029Imp()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cSQL
LOCAL cCodEmp  := ''
LOCAL cCodCont := ''
LOCAL cCodSCont:= ''
Local cIdade
Local dDat
Local nAno
Local nMes
Local nDia
Local cDatIniN
Local cDatFimN
Local cDatIniU
Local cDatFimU
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTxt(PLSTR0001) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica data inicial de nascimento                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dDat := dDatDe
nAno := year(dDat) - nIdadeN
If  nAno < 0
    msgalert("Parametros incompativeis: Data De x Idade")
    Return
Endif    
nMes := month(dDat)
nDia := day(dDat)
If  nDia > 28 .and. nMes == 2
    nDia := 28
Endif    
cDatIniN := strzero(nAno,4) + strzero(nMes,2) + strzero(nDia,2)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica data final de nascimento                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dDat := dDatAte
nAno := year(dDat) - nIdadeN
If  nAno < 0
    msgalert("Parametros incompativeis: Data Ate x Idade")
    Return
Endif    
nMes := month(dDat)
nDia := day(dDat)
If  nDia > 28 .and. nMes == 2
    nDia := 28
Endif    
cDatFimN := strzero(nAno,4) + strzero(nMes,2) + strzero(nDia,2)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica data inicial de nascimento - universitario                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dDat := dDatDe
nAno := year(dDat) - nIdadeU
If  nAno < 0
    msgalert("Parametros incompativeis: Data De x Idade")
    Return
Endif    
nMes := month(dDat)
nDia := day(dDat)
If  nDia > 28 .and. nMes == 2
    nDia := 28
Endif    
cDatIniU := strzero(nAno,4) + strzero(nMes,2) + strzero(nDia,2)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica data final de nascimento - universitario                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dDat := dDatAte
nAno := year(dDat) - nIdadeU
If  nAno < 0
    msgalert("Parametros incompativeis: Data Ate x Idade")
    Return
Endif    
nMes := month(dDat)
nDia := day(dDat)
If  nDia > 28 .and. nMes == 2
    nDia := 28
Endif    
cDatFimU := strzero(nAno,4) + strzero(nMes,2) + strzero(nDia,2)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz filtro no arquivo...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT BA1.BA1_CODINT, BA1.BA1_CODEMP, BA1.BA1_MATRIC, BA1.BA1_TIPREG, BA1.BA1_CONEMP, BA1.BA1_VERCON, "
cSQL += "       BA1.BA1_NOMUSR, BA1.BA1_SUBCON, BA1.BA1_VERSUB, BA1.BA1_DATNAS, BA1.BA1_UNIVER, BRP.BRP_DESCRI  "
cSQL += "FROM " + RetSQLName("BA1") + " BA1, " + RetSQLName("BRP") + " BRP "
cSQL += "WHERE BA1.BA1_CODINT =  '" + cOper   + "' AND "
cSQL += "      BA1.BA1_CODEMP >= '" + cEmpDe  + "' AND BA1.BA1_CODEMP <= '" + cEmpAte + "' AND "
cSQL += "      BA1.BA1_CONEMP >= '" + cConDe  + "' AND BA1.BA1_CODEMP <= '" + cConAte + "' AND "
cSQL += "      BA1.BA1_SUBCON >= '" + cSubDe  + "' AND BA1.BA1_SUBCON <= '" + cSubAte + "' AND "
cSQL += "      BA1.BA1_MATRIC >= '" + cMatDe  + "' AND BA1.BA1_MATRIC <= '" + cMatAte + "' AND "
cSQL += "    ((BA1_UNIVER =  '1' AND BA1.BA1_DATNAS >= '" + cDatIniU + "' AND BA1.BA1_DATNAS <= '" + cDatFimU + "') OR "
cSQL += "     (BA1_UNIVER <> '1' AND BA1.BA1_DATNAS >= '" + cDatIniN + "' AND BA1.BA1_DATNAS <= '" + cDatFimN + "')) AND "
cSQL += "      BA1.BA1_TIPUSU = 'D' AND "
cSQL += "      BRP.BRP_CODIGO = BA1.BA1_GRAUPA AND "
cSQL += "      BA1.D_E_L_E_T_ = ' ' AND "
cSQL += "      BRP.D_E_L_E_T_ = ' ' "
cSQL += " ORDER BY BA1.BA1_CODINT,BA1.BA1_CODEMP,BA1.BA1_MATRIC,BA1.BA1_NOMUSR"

PLSQuery(cSQL,"BA1TRB")
BA1TRB->(DbGotop())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da impressao dos detalhes...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BA1TRB->(Eof())
   //зддддддддддд©
   //Ёpara checarЁ
   //юддддддддддды
   cFamilia   := BA1TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
   cGrupEmpr  := BA1TRB->(BA1_CODINT+BA1_CODEMP)
   cContrato  := BA1TRB->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
   cSubContr  := BA1TRB->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Exibe mensagem...                                                  Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   MsProcTXT("Imprimindo "+BA1TRB->(BA1_CODINT+"."+BA1_CODEMP+"."+BA1_MATRIC)+"...")
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Verifica se foi abortada a impressao...                            Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  Interrupcao(lAbortPrint)
       nLi ++
       @ nLi, nColuna pSay PLSTR0002
       Exit
   Endif                       
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Posiciono no Titular...                                                  Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   BA1->(DbSetOrder(2))// cFamilia
   If  ! BA1->(DbSeek(xFilial("BA1")+cFamilia+GETMV("MV_PLCDTGP")))
       MsgStop("Nao existe Titular: "+BA1->(BA1_CODINT+"."+BA1_CODEMP+"."+BA1_MATRIC)+"-00. Verifique.")
   Endif   
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Posiciono no Grupo-Empresa...                                            Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   BG9->(DbSetOrder(1))// BG9_CODINT + BG9_CODIGO + BG9_TIPO
   BG9->(DbSeek(xFilial("BG9")+cGrupEmpr))
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Pessoa juridica                                                          Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  BG9->BG9_TIPO == "2"
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Posiciono no Contrato...                                                 Ё
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       BT5->(DbSetOrder(1))// BT5_CODINT + BT5_CODIGO + BT5_NUMCON + BT5_VERSAO
       BT5->(DbSeek(xFilial("BT5")+cContrato))
       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
       //Ё Posiciono no Sub-Contrato...                                             Ё
       //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       BQC->(DbSetOrder(1))// BQC_CODIGO + BQC_NUMCON + BQC_VERCON + BQC_SUBCON + BQC_VERSUB
       BQC->(DbSeek(xFilial("BQC")+cSubContr))
   Endif
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Imprime grupo...                                                   Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If  nLi > nQtdLin - 5
       nLi := Cabec(cTitulo,cCabec1,cCabec2,cRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
   Endif                  
   If  (cCodEmp <> BA1TRB->BA1_CODEMP) .or. (cCodCont <> BA1TRB->BA1_CONEMP) .or. (cCodSCont <> BA1TRB->BA1_SUBCON)
       @ ++nLi, nColuna pSay "Grup/Empresa: "+BA1TRB->BA1_CODEMP+"-"+Substr(BG9->BG9_DESCRI,1,30)
       If  BG9->BG9_TIPO == "2"
           @ ++nLi, nColuna pSay "Contrato    : "+BA1TRB->BA1_CONEMP+" - Versao: "+BA1TRB->BA1_VERCON+" - "+;
                                 Posicione("BII",1,xFilial("BII")+BT5->BT5_TIPCON,"BII_DESCRI")
           @ ++nLi, nColuna pSay "Sub-Contrato: "+BA1TRB->BA1_SUBCON+"    - Versao: "+BA1TRB->BA1_VERSUB+" - "+BQC->BQC_DESCRI
       Endif
       ++nLi
       cCodEmp   := BA1TRB->BA1_CODEMP
       cCodCont  := BA1TRB->BA1_CONEMP
       cCodSCont := BA1TRB->BA1_SUBCON
   Endif    
   @ ++nLi,   nColuna pSay "Titular: "+BA1->BA1_CODINT+"."+BA1->BA1_CODEMP+"."+BA1->BA1_MATRIC+"-"+BA1->BA1_TIPREG + ' -  ' + BA1->BA1_NOMUSR
   While cFamilia == BA1TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё verifica proxima pagina...                                         Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If  nLi > nQtdLin
          nLi := Cabec(cTitulo,cCabec1,cCabec2,cRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
      Endif                  
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Calcula a idade    										         Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      cIdade := str(year(dDataBase) - year(BA1TRB->BA1_DATNAS),2)
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Imprime Dependentes										         Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      @ ++nLi, nColuna pSay BA1TRB->(BA1_CODINT+"."+BA1_CODEMP+"."+BA1_MATRIC+"-"+BA1_TIPREG)+Space(2)+;
      						BA1TRB->BA1_NOMUSR+Space(2)+;
      						dtoc(BA1TRB->BA1_DATNAS)+Space(9)+;
      						cIdade+Space(6)+;
      						iif(BA1TRB->BA1_UNIVER=='1','Sim','Nao')+Space(12)+;
      						BA1TRB->BRP_DESCRI 
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Acessa proximo registro...                                         Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BA1TRB->(DbSkip())
  Enddo    
  nLi := nLi + 2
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
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё CriaSX1  Ё Autor Ё Angelo Sperandio      Ё Data Ё 05/02/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Atualiza perguntas                                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CriaSX1()                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function CriaSX1()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Iniciliza variaveis                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aRegs	:=	{}
aadd(aRegs,{cPerg,"01","Operadora"        ,"","","mv_ch1","C", 4,0,0,"G","","mv_par01","" ,"","","","","","","","","","","","","","","","","","","","","","","","B89",""})
aadd(aRegs,{cPerg,"02","Grupo/Empresa De" ,"","","mv_ch2","C", 4,0,0,"G","","mv_par02","" ,"","","","","","","","","","","","","","","","","","","","","","","","B7A",""})
aadd(aRegs,{cPerg,"03","Grupo/Empresa Ate","","","mv_ch3","C", 4,0,0,"G","","mv_par03","" ,"","","","","","","","","","","","","","","","","","","","","","","","B7A",""})
aadd(aRegs,{cPerg,"04","Contrato De"      ,"","","mv_ch4","C",12,0,0,"G","","mv_par04","" ,"","","","","","","","","","","","","","","","","","","","","","","","B7B",""})
aadd(aRegs,{cPerg,"05","Contrato Ate"     ,"","","mv_ch5","C",12,0,0,"G","","mv_par05","" ,"","","","","","","","","","","","","","","","","","","","","","","","B7B",""})
aadd(aRegs,{cPerg,"06","Subcontrato De"   ,"","","mv_ch6","C", 9,0,0,"G","","mv_par06","" ,"","","","","","","","","","","","","","","","","","","","","","","","B7C",""})
aadd(aRegs,{cPerg,"07","Subcontrato Ate"  ,"","","mv_ch7","C", 9,0,0,"G","","mv_par07","" ,"","","","","","","","","","","","","","","","","","","","","","","","B7C",""})
aadd(aRegs,{cPerg,"08","Matricula De"     ,"","","mv_ch8","C", 6,0,0,"G","","mv_par08","" ,"","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"09","Matricula Ate"    ,"","","mv_ch9","C", 6,0,0,"G","","mv_par09","" ,"","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"10","Data De"          ,"","","mv_cha","D", 8,0,0,"G","","mv_par10","" ,"","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"11","Data Ate"         ,"","","mv_chb","D", 8,0,0,"G","","mv_par11","" ,"","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"12","Maioridade"       ,"","","mv_chc","N", 2,0,0,"G","","mv_par12","" ,"","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"13","Maior. Universit.","","","mv_chd","N", 2,0,0,"G","","mv_par13","" ,"","","","","","","","","","","","","","","","","","","","","","","","",""})
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PlsVldPerg(aRegs)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

