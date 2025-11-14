
#include "PLSMGER.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  ЁPLSUA170 Ё Autor Ё Marco Paulo          Ё Data Ё 30.08.2001 Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Exporta arquivos Padrao PTU                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Advanced Protheus 5.07                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                     Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё            ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL           Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data   Ё BOPS Ё  Motivo da Altera┤└o                     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSUA170
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cFileExp
PRIVATE ctabDe
PRIVATE ctabAte
PRIVATE clayDe
PRIVATE clayAte
PRIVATE csequDe
PRIVATE csequAte
PRIVATE nOrdem        
PRIVATE cAno
PRIVATE cMes
PRIVATE cIndTrab
PRIVATE cIndBU6 := CriaTrab(nil,.F.)
PRIVATE cOrdem
PRIVATE cFiltro                                              
PRIVATE aStruc:= {}
PRIVATE nCont := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca parametros da funcao...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//If ! Pergunte("PLUAH1",.T.)
//   Return
//Endif  

cFileExp := mv_par01
ctabDe   := mv_par02
ctabAte  := mv_par03
clayDe   := mv_par04
clayAte  := mv_par05
csequDe  := mv_par06
csequAte := mv_par07   
nOrdem   := mv_par08 // 1-Matricula Siga;2=Matricula Antiga
cAno     := mv_par09
cMes     := mv_par10
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama rotina de processamento...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde({ || PLSUH1Proc(), "Aguarde. Processando...", "", .T. })
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSUH1PROC Ё Autor Ё Marco Paulo       Ё Data Ё 30.08.2001 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Processamento...                                           Ё╠╠
╠╠юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSUH1PROC()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe msg...                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTXT("Aguarde. Lendo dados...")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta estrutura do arquivo de trabalho...                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aStruc,{"AU_CODTAB","C",04,0})
aadd(aStruc,{"AU_SEQUEN","C",04,0})
aadd(aStruc,{"AU_POSINI","N",04,0})
aadd(aStruc,{"AU_POSFIN","N",04,0})
aadd(aStruc,{"AU_CODCAM","C",04,0})
aadd(aStruc,{"AU_DESLAY","C",80,0})
aadd(aStruc,{"AU_CODTIP","C",04,0})
aadd(aStruc,{"AU_TAMANH","C",04,0})
aadd(aStruc,{"AU_CODUSO","C",04,0})
aadd(aStruc,{"AU_CODCON","C",04,0})
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Abre o arquivo de trabalho...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    
cIndTrab    := FWTemporaryTable():New( "TrbExp" )
cIndTrab:SetFields(aStruc)
cIndTrab:Create()

//If nOrdem == 1  // Matricula Microsiga  
   TrbExp->(DbCreateInd(cIndTrab,"AU_CODTAB+AU_SEQUEN",{||AU_CODTAB+AU_SEQUEN}))
//Else            // Matricula Antiga
//   TrbExp->(DbCreateInd(cIndTrab,"AE_MATANT+AE_CODANT",{||AE_MATANT+AE_CODANT}))
//Endif                                         
cTabde := "A502"
cTabate := "A502"
TrbExp->(DbSetIndex(cIndTrab))
TrbExp->(DbSetOrder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta dados para filtro no arquivo...                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cOrdBU6 := CriaTrab(nil,.F.)
cOrdem  := "BU6_FILIAL+BU6_CODTAB"
cFiltro := "BU6_FILIAL  = '"+xFilial("BU6")+"' .And. "+;
           "BU6_CODTAB >= '"+cTabDe+"' .And. BU6_CODTAB <= '"+cTabAte+"'"

BU6->(IndRegua("BU6",cIndBU6,cOrdem,nil,cFiltro,nil,.T.))
nIndexBU6 := BU6->(RetIndex("BU6"))

#IFNDEF TOP
    BU6->(dbSetIndex(cIndBU6+OrdBagExt()))
    BU6->(dbSetOrder(nIndexBU6))
#ENDIF
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da leitura do arquivo de contratos...                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BU6->(DbSeek(xFilial("BU6")))

BU6->(DbGoTop())

While ! BU6->(Eof())
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©   
      //Ё Posiciona no titular e no arquivo de movimentos...                       Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BU1->(DbSetOrder(1))
      
      If ! BU1->(DbSeek(xFilial("BU6")+BU6->(BU6_CODTAB)))
         BU6->(DbSkip())
         Loop
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe msg...                                                             Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      MsProcTXT("Exportanto "+BU6->(BU6_FILIAL+"."+BU6->BU6_CODTAB+" ..."))
      
      If BU6->BU6_SEQUEN <> ""
         nCont ++
         TrbExp->(RecLock("TrbExp",.T.)) 
         TrbExp->AU_SEQUEN := StrZero(nCont,6)
         TrbExp->AU_POSINI := BU6->BU6_POSINI
         TrbExp->AU_POSFIN := BU6->BU6_POSFIN
         TrbExp->AU_CODCAM := BU6->BU6_CODCAM
         TrbExp->AU_DESLAY := BU6->BU6_DESLAY
         TrbExp->AU_CODTIP := BU6->BU6_CODTIP
         TrbExp->AU_CODTAB := BU1->BU1_CODTAB
         TrbExp->(MsUnLock())
      Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa proximo registro...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BU6->(DbSkip())
Enddo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera filtro no arquivo de contratos...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BU6->(DbClearFilter())
BU6->(RetIndex("BU6"))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Agora gera o arquivo de exportacao...                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TrbExp->(DbGoTop())

Copy To &cFileExp SDF

TrbExp->(DbCloseArea())

Ferase(cIndTrab+"*.*")
Ferase(cIndBA3+"*.*")
cIndTrab:Delete()

MsgInfo("Exportacao Concluida com sucesso !!!")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

