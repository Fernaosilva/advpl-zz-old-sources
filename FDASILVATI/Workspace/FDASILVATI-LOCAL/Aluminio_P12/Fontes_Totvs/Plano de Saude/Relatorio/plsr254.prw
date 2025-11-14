
#include "PLSMGER.CH"
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR254 ³Autor  ³ Paulo Carnelossi       ³ Data ³ 21/08/03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Relatorio de Titulos Gerados, Baixados, e Bloqueados       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR254()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR254()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCdIntIni
Local cCdIntFim
Local cCdEmpIni
Local cCdEmpFim
Local cDtIni
Local cDtFin
Local cTipo

Local cDtAntIni, cDtAntFin


PRIVATE cNomeProg   := "PLSR254"
PRIVATE nCaracter   := 15
PRIVATE cTamanho    := "M"
PRIVATE cAlias      := "BA3"
PRIVATE cTitulo     := "Relatorio Gerencial de Titulos"
PRIVATE cDesc1      := "Relatorio Gerencial de Titulos"
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""
PRIVATE cPerg       := "PLR254"
PRIVATE cRel        := "PLSR254"
PRIVATE nLi         := 01
PRIVATE m_pag       := 1
PRIVATE aReturn     := { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }
PRIVATE lAbortPrint := .F.                                                                       
PRIVATE aOrdens     := { "Por Familia" }
PRIVATE lDicion     := .F.
PRIVATE lCompres    := .F.
PRIVATE lCrystal    := .F.
PRIVATE lFiltro     := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRel := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,lCompres,cTamanho,{},lFiltro,lCrystal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi cancelada a operacao                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey  == 27
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recebe parametros                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)            

cCdIntIni	:= mv_par01 ; cCdIntFim	:= mv_par02
cCdEmpIni	:= mv_par03 ; cCdEmpFim	:= mv_par04
cDtIni		:= dtos(mv_par05) ; cDtFin  	:= dtos(mv_par06)
nTipo    	:= mv_par07

cTitulo += " Mes:"+StrZero(Month(mv_par05),2)+"/"+Substr(cDtIni,1,4)

if Month(mv_par05) == 2 .Or. Month(mv_par05) == 4 .Or.;
   Month(mv_par05) == 6 .Or. Month(mv_par05) == 8 .Or.;
   Month(mv_par05) == 9 .Or. Month(mv_par05) == 11
    
    cDtAntIni   :=  Substr(cDtIni,1,4)+StrZero(Month(mv_par05)-1,2)+"01"
    cDtAntFin   :=  Substr(cDtIni,1,4)+StrZero(Month(mv_par05)-1,2)+"31"
    
Elseif Month(mv_par05) == 5 .Or. Month(mv_par05) == 7 .Or.;
       Month(mv_par05) == 10 .Or. Month(mv_par05) == 12
    cDtAntIni   :=  Substr(cDtIni,1,4)+StrZero(Month(mv_par05)-1,2)+"01"
    cDtAntFin   :=  Substr(cDtIni,1,4)+StrZero(Month(mv_par05)-1,2)+"30"
Elseif Month(mv_par05) == 3
    cDtAntIni   :=  Substr(cDtIni,1,4)+StrZero(Month(mv_par05)-1,2)+"01"
    cDtAntFin   :=  Substr(cDtIni,1,4)+StrZero(Month(mv_par05)-1,2)+"28"
Else
    cDtAntIni   :=  StrZero(Val(Substr(cDtIni,1,4))-1,4)+StrZero(12,2)+"01"
    cDtAntFin   :=  StrZero(Val(Substr(cDtIni,1,4))-1,4)+StrZero(12,2)+"31"
Endif    
    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura Impressora                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta RptStatus...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsAguarde( {|| ImpR254(cCdIntIni, cCdIntFim, cCdEmpIni, cCdEmpFim, cDtIni, cDtFin, nTipo, cDtAntIni, cDtAntFin) }  , "Imprimindo..." , "" , .T. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ ImpR254 ³ Autor ³ Paulo Carnelossi       ³ Data ³ 21/08/03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Relatorio ...                                              ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpR254(cCdIntIni, cCdIntFim, cCdEmpIni, cCdEmpFim, cDtIni, cDtFin, nTipo, cDtAntIni, cDtAntFin)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis genericas...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nQtdLin     := 53
Local nColuna     := 00
Local nLimite     := 132


Local cLinha  := Space(00)
Local pMoeda  := "@E 9,999,999.99"
//Local PQuant  := "@E 99999"

//Local cQuebra
//Local cInd
Local aCobr   := {}
Local aDif   := {}
Local aTotal   := {0,0,0,0,0,0}
Local I, J

For I := 1 to 31 
   aadd(aCobr,{0,0,0,0,0,0})
Next I
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta cabecalho...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCabec1 := "Dia/Vencto/Baixa    Vlr. Gerado    Vlr.Rcb.Ref.Mes   Vlr.Rcb.Ref.Ant.   Vlr.Usr.Bloq.Mes    Vlr.Usr.Inc.Mes      Vlr.Dif.Mens."

AcrValores( 1, aCobr, aDif, cCdIntIni, cCdIntFim, cCdEmpIni, cCdEmpFim, cDtIni, cDtFin, nTipo, cDtAntIni, cDtAntFin )
AcrValores( 2, aCobr, aDif, cCdIntIni, cCdIntFim, cCdEmpIni, cCdEmpFim, cDtIni, cDtFin, nTipo, cDtAntIni, cDtAntFin )
AcrValores( 3, aCobr, aDif, cCdIntIni, cCdIntFim, cCdEmpIni, cCdEmpFim, cDtIni, cDtFin, nTipo, cDtAntIni, cDtAntFin )
AcrValores( 4, aCobr, aDif, cCdIntIni, cCdIntFim, cCdEmpIni, cCdEmpFim, cDtIni, cDtFin, nTipo, cDtAntIni, cDtAntFin )          
AcrValores( 5, aCobr, aDif, cCdIntIni, cCdIntFim, cCdEmpIni, cCdEmpFim, cDtIni, cDtFin, nTipo, cDtAntIni, cDtAntFin )
AcrValores( 6, aCobr, aDif, cCdIntIni, cCdIntFim, cCdEmpIni, cCdEmpFim, cDtIni, cDtFin, nTipo, cDtAntIni, cDtAntFin )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime cabecalho...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R254Cab()        
nAux := 0

For I := 1 to Len(aCobr)

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se foi abortada a impressao...                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If Interrupcao(lAbortPrint)
         Exit
      Endif
      
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Incrementa a regua...                                              ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      MsPROCTxt("Imprimindo Vencimento: "+Str(I))

      cLinha := "  " +StrZero(I,2)+Space(8)
      J := 0
      For J := 1 to Len(aTotal)
         cLinha += Space(7)+Transform(aCobr[I,J],pMoeda)      
         aTotal[J] := aTotal[J] + aCobr[I,J]
      Next J                             
      nLi ++ ; @ nLi, nColuna pSay cLinha
      nAux ++
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Trata quantidade de linhas...                                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If nLi > nQtdLin
         R254Cab()
      Endif
      
Next I 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Rodape...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi++
@ nLi, nColuna pSay Replicate("-",nLimite)

cLinha  := "Totais:     "
cLinha1 := "Identificacao:"

For J := 1 to Len(aTotal)

   cLinha  += Space(7)+Transform(aTotal[J],pMoeda)
   if J == 1
     cLinha1 += Space(15)+StrZero(J,2)
   Else
     cLinha1 += Space(17)+StrZero(J,2)
   Endif  

Next J                                             

nLi++
@ nLi, nColuna pSay cLinha
nLi++
@ nLi, nColuna pSay cLinha1
nLi++
@ nLi, nColuna pSay Replicate("*",nLimite)
nLi++
nLi++
@ nLi, nColuna pSay "****************************************************************************" 
nLi++
@ nLi, nColuna pSay "*RESUMO:" 
nLi++
@ nLi, nColuna pSay "* (06)        = A - Dif. Mes Ant.: "+Transform(aTotal[6],pMoeda) 
nLi++
@ nLi, nColuna pSay "* (01 + 06)   = B - Saldo Inicial: "+Transform(aTotal[1]+aTotal[6],pMoeda)      
nLi++
@ nLi, nColuna pSay "* (05)        = C - Entradas.....: "+Transform(aTotal[5],pMoeda)
nLi++
@ nLi, nColuna pSay "* (04)        = D - Saidas.......: "+Transform(aTotal[4],pMoeda) 
nLi++
@ nLi, nColuna pSay "* (B + C - D) = E - Saldo Final..: "+Transform(aTotal[1]+aTotal[5]-aTotal[4]+aTotal[6],pMoeda)
nLi++
@ nLi, nColuna pSay "****************************************************************************" 
nLi++

If nLi+4 > nQtdLin
     R254Cab()
Endif

if nTipo == 2
   nLi++ 
   @ nLi, nColuna pSay "*******************************************************" 
   nLi++
   @ nLi, nColuna pSay "*Familias com diferenca de Valores de um mes para outro*" 
   nLi++
   @ nLi, nColuna pSay "*Familia                Valor Ant.         Valor Post. *" 
   nLi++
	@ nLi, nColuna pSay "*******************************************************" 
   j := 0
   
   For I := 1 to Len(aDif)
   
         if J <> aDif[I,1]
            nLi ++ 
            @ nLi, nColuna pSay "Dia do Vencimento: " + StrZero(aDif[I,1],2)
            J := aDif[I,1]
         Endif   
         nLi ++ 
         @ nLi, nColuna+2 pSay Substr(aDif[I,2],1,3)+"-"+Substr(aDif[I,2],4,4)+"-"+Substr(aDif[I,2],8,6)+"    "+Transform(aDif[I,3],pMoeda)+"        "+Transform(aDif[I,4],pMoeda)

         If nLi+5 > nQtdLin
            R254Cab()
         EndIf
         nLi++
         @ nLi+1, nColuna pSay "*******************************************************" 
         @ nLi+2, nColuna pSay "*Familias com diferenca de Valores de um mes para outro*" 
         @ nLi+3, nColuna pSay "*Familia                Valor Ant.         Valor Post. *" 
         @ nLi+4, nColuna pSay "*******************************************************" 
         nLi += 5
         
   Next I
    
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime rodape...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Roda(0,Space(10))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera impressao                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  aReturn[5] == 1
    Set Printer To
    Ourspool(crel)
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da impressao do relatorio...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ R254Cab ³ Autor ³ Paulo Carnelossi       ³ Data ³ 21/08/03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Cabecalho do relatorio.                                    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R254Cab()

nLi ++
nLi := cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))

Return

//------------------------------------------------------------------------------------//
Static Function AcrValores(nOpcao, aCobr, aDif, cCdIntIni, cCdIntFim, cCdEmpIni, cCdEmpFim, cDtIni, cDtFin, nTipo, cDtAntIni, cDtAntFin )
Local cSQL := ""

If nOpcao == 1
    cSQL := "SELECT BA3_VENCTO as Vencto,SUM(E1_VALOR) as Valor, "
    cSQL += " COUNT(*) as Qtd FROM "+RetSqlName("SE1")
    cSQL += "  INNER JOIN "+RetSqlName("BA3")
    cSQL += "  ON E1_CODINT = BA3_CODINT AND "
    cSQL += " E1_CODEMP = BA3_CODEMP AND E1_MATRIC = BA3_MATRIC "
    cSQL += " WHERE E1_VENCTO >= '"+cDtIni+"' AND BA3_DATBAS < '"+cDtIni+"'"
    cSQL += "  AND (BA3_MOTBLO = '' OR BA3_DATBLO > '"+cDtIni+"')"
    cSQL += " AND E1_VENCTO <= '"+cDtFin+"' AND E1_PREFIXO <> 'UNI'"
    cSQL += "  AND "+RetSqlName("SE1")+".D_E_L_E_T_ = '' AND E1_MATRIC > ''"
    cSQL += "  AND "+RetSqlName("BA3")+".D_E_L_E_T_ = '' "
    cSql += " AND BA3_CODINT >= '"+cCdIntIni+"' AND BA3_CODINT <= '"+cCdIntFim+"'" 
    cSql += " AND BA3_CODEMP >= '"+cCdEmpIni+"' AND BA3_CODEMP <= '"+cCdEmpFim+"'" 
    cSQL += " GROUP BY BA3_VENCTO" 
    
Elseif nOpcao == 2

    cSQL := "SELECT BA3_VENCTO as Vencto,SUM(E1_VALOR) as Valor, "
    cSQL += " COUNT(*) as Qtd FROM "+RetSqlName("SE1")
    cSQL += " INNER JOIN "+RetSqlName("BA3")
    cSQL += " ON E1_CODINT = BA3_CODINT AND "
    cSQL += " E1_CODEMP = BA3_CODEMP AND E1_MATRIC = BA3_MATRIC "
    cSQL += " WHERE E1_VENCTO >= '"+cDtIni+"' AND E1_BAIXA >= '"+cDtIni+"' "
    cSQL += " AND E1_VENCTO <= '"+cDtFin+"' AND E1_BAIXA <= '"+cDtFin+"'"
    cSQL += " AND E1_PREFIXO <> 'UNI' AND "+RetSqlName("SE1")+".D_E_L_E_T_ = '' "
    cSQL += " AND E1_MATRIC > '' AND "+RetSqlName("BA3")+".D_E_L_E_T_ = '' "
    cSql += " AND BA3_CODINT >= '"+cCdIntIni+"' AND BA3_CODINT <= '"+cCdIntFim+"'" 
    cSql += " AND BA3_CODEMP >= '"+cCdEmpIni+"' AND BA3_CODEMP <= '"+cCdEmpFim+"'" 
    cSQL += " GROUP BY BA3_VENCTO" 

Elseif nOpcao == 3

    cSQL := "SELECT BA3_VENCTO as Vencto,SUM(E1_VALOR) as Valor, "
    cSQL += " COUNT(*) as Qtd FROM "+RetSqlName("SE1")
    cSQL += " INNER JOIN "+RetSqlName("BA3")
    cSQL += " ON E1_CODINT = BA3_CODINT AND "
    cSQL += " E1_CODEMP = BA3_CODEMP AND E1_MATRIC = BA3_MATRIC "
    cSQL += " WHERE E1_VENCTO < '"+cDtIni+"' "
    cSQL += " AND E1_BAIXA >= '"+cDtIni+"' AND E1_BAIXA <= '"+cDtFin+"'"
    cSQL += " AND E1_PREFIXO <> 'UNI' AND "+RetSqlName("SE1")+".D_E_L_E_T_ = '' "
    cSQL += " AND E1_MATRIC > '' AND "+RetSqlName("BA3")+".D_E_L_E_T_ = '' "
    cSql += " AND BA3_CODINT >= '"+cCdIntIni+"' AND BA3_CODINT <= '"+cCdIntFim+"'" 
    cSql += " AND BA3_CODEMP >= '"+cCdEmpIni+"' AND BA3_CODEMP <= '"+cCdEmpFim+"'" 
    cSQL += " GROUP BY BA3_VENCTO" 

Elseif nOpcao == 4

    cSQL := "SELECT BA3_VENCTO as Vencto,SUM(E1_VALOR) as Valor, 
    cSQL += " COUNT(*) as Qtd FROM "+RetSqlName("SE1")
    cSQL += " INNER JOIN "+RetSqlName("BA3")
    cSQL += " ON E1_CODINT = BA3_CODINT AND "
    cSQL += " E1_CODEMP = BA3_CODEMP AND E1_MATRIC = BA3_MATRIC "
    cSQL += " WHERE E1_VENCTO >= '"+cDtIni+"' AND BA3_DATBLO >= '"+cDtIni+"'"
    cSQL += " AND E1_VENCTO <= '"+cDtFin+"' AND BA3_DATBLO <= '"+cDtFin+"'" 
    cSQL += " AND E1_PREFIXO <> 'UNI' AND "+RetSqlName("SE1")+".D_E_L_E_T_ = '' "
    cSQL += " AND E1_MATRIC > '' AND "+RetSqlName("BA3")+".D_E_L_E_T_ = '' "
    cSql += " AND BA3_CODINT >= '"+cCdIntIni+"' AND BA3_CODINT <= '"+cCdIntFim+"'" 
    cSql += " AND BA3_CODEMP >= '"+cCdEmpIni+"' AND BA3_CODEMP <= '"+cCdEmpFim+"'" 
    cSQL += " GROUP BY BA3_VENCTO" 

Elseif nOpcao == 5

    cSQL := "SELECT BA3_VENCTO as Vencto, SUM(E1_VALOR) as Valor, "
    cSQL += " COUNT(*) as Qtd FROM "+RetSqlName("SE1")
    cSQL += " INNER JOIN "+RetSqlName("BA3")
    cSQL += " ON E1_CODINT = BA3_CODINT AND "
    cSQL += " E1_CODEMP = BA3_CODEMP AND E1_MATRIC = BA3_MATRIC "
    cSQL += " WHERE E1_VENCTO >= '"+cDtIni+"' AND BA3_DATBAS >= '"+cDtIni+"'"
    cSQL += " AND E1_VENCTO <= '"+cDtFin+"' AND BA3_DATBAS <= '"+cDtFin+"'"
    cSQL += "  AND E1_PREFIXO <> 'UNI' AND "+RetSqlName("SE1")+".D_E_L_E_T_ = ''"
    cSQL += "  AND E1_MATRIC > '' AND "+RetSqlName("BA3")+".D_E_L_E_T_ = '' "
    cSql += " AND BA3_CODINT >= '"+cCdIntIni+"' AND BA3_CODINT <= '"+cCdIntFim+"'" 
    cSql += " AND BA3_CODEMP >= '"+cCdEmpIni+"' AND BA3_CODEMP <= '"+cCdEmpFim+"'" 
    cSQL += " GROUP BY BA3_VENCTO" 

Elseif nOpcao == 6

    cSql := "SELECT TB1.BA3_VENCTO as VENCTO,TB1.E1_VALOR Ant,TB2.E1_VALOR Dep, "
    cSQL += " (TB2.E1_VALOR -TB1.E1_VALOR) VALOR ,TB2.BA3_CODINT,TB2.BA3_CODEMP, "
    cSQL += " TB2.BA3_MATRIC FROM" 
    
    cSql += " (SELECT BA3_CODINT+'-'+BA3_CODEMP+'-'+BA3_MATRIC MATRIC,E1_VALOR, "
    cSQL += " BA3_VENCTO FROM "+RetSqlName("SE1")
    cSQL += " INNER JOIN "+RetSqlName("BA3")
    cSQL += " ON E1_CODINT = BA3_CODINT AND "
    cSql += " E1_CODEMP = BA3_CODEMP AND E1_MATRIC = BA3_MATRIC "
    cSQL += " WHERE E1_VENCTO >= '"+cDtAntIni+"'"
    cSQL += " AND (BA3_MOTBLO = '' OR BA3_DATBLO > '"+cDtAntIni+"') "
    cSql += " AND BA3_DATBAS < '"+cDtAntIni+"' AND E1_VENCTO <= '"+cDtAntFin+"'"
    cSQL += " AND E1_PREFIXO <> 'UNI' AND "
    cSql += " "+RetSqlName("SE1")+".D_E_L_E_T_ = '' AND E1_MATRIC > ''"
    cSQL += "  AND "+RetSqlName("BA3")+".D_E_L_E_T_ = '') TB1 

    cSQL += " INNER JOIN "
    
    cSql += " (SELECT BA3_CODINT+'-'+BA3_CODEMP+'-'+BA3_MATRIC MATRIC, E1_VALOR, "
    cSQL += " BA3_VENCTO, BA3_CODINT,BA3_CODEMP,BA3_MATRIC "
    cSQL += " FROM "+RetSqlName("SE1")
    cSQL += " INNER JOIN "+RetSqlName("BA3")
    cSQL += " ON E1_CODINT = BA3_CODINT AND "
    cSql += " E1_CODEMP = BA3_CODEMP AND E1_MATRIC = BA3_MATRIC "
    cSQL += " WHERE E1_VENCTO >= '"+cDtIni+"'"
    cSQL += " AND (BA3_MOTBLO = '' OR BA3_DATBLO > '"+cDtIni+"') "
    cSql += " AND BA3_DATBAS < '"+cDtIni+"' AND E1_VENCTO <= '"+cDtFin+"'"
    cSQL += " AND E1_PREFIXO <> 'UNI' AND "
    cSql += " "+RetSqlName("SE1")+".D_E_L_E_T_ = '' AND E1_MATRIC > ''"
    cSQL += " AND "+RetSqlName("BA3")+".D_E_L_E_T_ = '') TB2 "

    cSql += " ON TB1.MATRIC = TB2.MATRIC "
    cSQL += " WHERE TB1.E1_VALOR <> TB2.E1_VALOR " 
    cSql += " AND TB2.BA3_CODINT >= '"+cCdIntIni+"' AND TB2.BA3_CODINT <= '"+cCdIntFim+"'" 
    cSql += " AND TB2.BA3_CODEMP >= '"+cCdEmpIni+"' AND TB2.BA3_CODEMP <= '"+cCdEmpFim+"'" 

    cSql += " ORDER BY TB1.BA3_VENCTO,TB2.BA3_CODINT,TB2.BA3_CODEMP,TB2.BA3_MATRIC"

Endif    

PLSQuery(cSQL,"Trab")
Trab->(DbGoTop())

While ! Trab->(Eof())

   If nOpcao == 6
      If nTipo == 2
         aadd(aDif,{Trab->Vencto,Trab->BA3_CODINT+Trab->BA3_CODEMP+Trab->BA3_MATRIC,Trab->Ant,Trab->Dep})
      Endif   
      If Trab->Vencto > 0
	      aCobr[Trab->Vencto,nOpcao] += Trab->Valor
	  Endif
   Else                  
      If Trab->Vencto > 0   
	      aCobr[Trab->Vencto,nOpcao] := Trab->Valor
	  Endif
   Endif   

	Trab->(DbSkip())

Enddo

Trab->(DbCloseArea())

Return

