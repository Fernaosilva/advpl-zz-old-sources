
#INCLUDE "Plsa905.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSGEAG  Ё Autor Ё Tulio Cesar           Ё Data Ё 15.03.01 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Gerar cobranca para funcionario para auto-gestao.          Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
 ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PLSGEAU(cMatric,cMes,cAno,cNumCob,lValLiq)
Local nCont
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Parametros                                                          Ё
//Ё cMatric   - Matricula da Familia                                    Ё
//Ё cMes      - Mes de Referencia                                       Ё
//Ё cAno      - Ano de Referencia                                       Ё
//Ё cNumCob   - Numero de Cobranca                                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno em uma matriz na seguinte estrutura                         Ё
//Ё "1" - Cobranca gerada com sucesso...                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva dados BA3...                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nOrdBA3  := BA3->(IndexOrd())
LOCAL nRecBA3  := BA3->(Recno())
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis da rotina...                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL aCritica
LOCAL nSaldoAnt := 0
LOCAL nVlrDes   := 0
LOCAL nVlrCred  := 0     

DEFAULT lValLiq := .F.
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se ja existe cobranca...                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BK2->(DbSetOrder(1))

If ! lValLiq
   IF BK2->(MsSeek(xFilial("BK2")+cMatric+cAno+cMes))
      aCritica := {"4",STR0001+cAno+STR0002+cMes,0} //"Titulo ja existia no cadastro de descontos (BK2) neste ano/mes "###"/"
      Return(aCritica) 
   Endif   
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Trato gratuidade...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BH5->(DbSetOrder(1))
If BH5->(MsSeek(xFilial("BH5")+cMatric))
   If cAno+cMes >= BH5->(BH5_ANOINI+BH5_MESINI) .And. cAno+cMes <= BH5->(BH5_ANOFIM+BH5_MESFIM)
      aCritica := {"7",STR0003,0} //"Contrato Gratuito neste Ano/Mes"
      Return(aCritica)
   Endif
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe o contrato informado...                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA3->(DbSetOrder(1))
If ! BA3->(MsSeek(xFilial("BA3")+cMatric))
   BA3->(DbSetOrder(nOrdBA3))
   BA3->(DbGoTo(nRecBA3))
   aCritica := {"2",STR0004,0} //"Contrato invalido"
   Return(aCritica)
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciono no funcionario...               .                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! Empty(BA3->BA3_AGMTFU)
   SRA->(DbSetOrder(1))
   If ! SRA->(MsSeek(PLFilSRA(BA3->BA3_CODEMP)+BA3->BA3_AGMTFU))
      BA3->(DbSetOrder(nOrdBA3))
      BA3->(DbGoTo(nRecBA3))
      aCritica := {"5",STR0006,0} //"Funcionario do contrato invalido"
      Return(aCritica)
   Endif   
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiociona no Produto...                                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA2->(DbSetOrder(1))

If ! BA2->(MsSeek(xFilial("BA2")+BA3->BA3_CODPLA))
   BA3->(DbSetOrder(nOrdBA3))
   BA3->(DbGoTo(nRecBA3))
   aCritica := {"a",STR0007,0} //"Produto invalido"
   Return(aCritica)
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se o Grupo/Empresa deve ser cobrado taxa neste ano/mes...  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BG9->(DbSetOrder(1))

If ! BG9->(MsSeek(xFilial("BG9")+BA3->BA3_CODEMP))
   BA3->(DbSetOrder(nOrdBA3))
   BA3->(DbGoTo(nRecBA3))
   aCritica := {"b",STR0008,0} //"Grupo/Empresa invalido para este contrato"
   Return(aCritica)
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca o saldo atraves de funcao generica...                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aValor := PLVALCONT(cMatric,cAno,cMes,.F.,.F.,.T.)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura dados da area no arquivo de contratos...                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA3->(DbSetOrder(nOrdBA3))
BA3->(DbGoTo(nRecBA3))
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Devo buscar o saldo anterior a atualizar no mes atual...            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BK2->(DbSetOrder(1))

If cMes == "01"
   cMesAnt := "12"
   cAnoAnt := StrZero(Val(cAno)-1,4)
Else
   cMesAnt := StrZero(Val(cMes)-1,2)
   cAnoAnt := cAno
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Devo buscar acumular todos os lancamentos semelhantes...            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aTrab := {}

For nCont := 1 To Len(aValor)

    cCod := aValor[nCont,1]     
    nPos := Ascan(aTrab,{|a| a[1] = cCod})
    If nPos > 0
       aTrab[nPos,4] := aTrab[nPos,4] + aValor[nCont,4]
    Else
       aadd(aTrab,aValor[nCont])
    Endif      
Next

aValor := aClone(aTrab)


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Devo buscar acumular todos os lancamentos semelhantes...            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//aadd(aRetAuto,{"00","D","S",nRet,"",""})
aTrab := {}

For nCont := 1 To Len(aValor)

    cCod := aValor[nCont,5]     
    nPos := Ascan(aTrab,{|a| a[5] = cCod})
    If nPos > 0
       If aValor[nCont,2] == aTrab[nPos,2]
          aTrab[nPos,4] := aTrab[nPos,4] + aValor[nCont,4]
       Else
          If aTrab[nPos,4] >= aValor[nCont,4]
             aTrab[nPos,4] := aTrab[nPos,4] - aValor[nCont,4]       
          Else
             aTrab[nPos,4] := aValor[nCont,4] - aTrab[nPos,4]
          Endif   
       Endif   
    Else
       aadd(aTrab,aValor[nCont])
    Endif      
Next

aValor := aClone(aTrab)

/////////////////////

nTotal := 0
For nCont := 1 To Len(aValor)
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Ignora vetores com valor zero...                                    Ё
    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If aValor[nCont,4] == 0
       Loop
    Endif   
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Posiciona nos lancamentos...                                        Ё  
    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    BKO->(DbSetOrder(1))
    BKO->(MsSeek(xFilial("BKO")+aValor[nCont,1]))
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Acumula a variavel usomes...                                        Ё
    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    nUsoMes := aValor[nCont,4]
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Busca o saldo anterior para as contas que cons. limite despesa...   Ё
    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    nSaldoAnt := 0
    nValor    := aValor[nCont,4]
    If BK2->(MsSeek(xFilial("BK2")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+cAnoAnt+cMesAnt+aValor[nCont,1]))
       nSaldoAnt := nSaldoAnt + BK2->BK2_SALACU
    Endif  
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Utiliza rotina para verificar o desconto no mes atual...            Ё
    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If aValor[nCont,3] == "S" .And. aValor[nCont,2] == "D" .And. ! Empty(BA3->BA3_AGMTFU)
       nVlrDes := PLS900DS(BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC),nValor+nSaldoAnt)
    Else
       nVlrDes := nValor+nSaldoAnt
    Endif                                           
    
    nTotal := IF(BKO->BKO_TIPO=="D",nTotal+nVlrDes,nTotal-nVlrDes)
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Geracao do titulo OK. Retorno positivo da funcao...                 Ё   
    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If ! lValLiq
       BK2->(RecLock("BK2",.T.))  
       BK2->BK2_FILIAL := xFilial("BK2")
       BK2->BK2_CODINT := BA3->BA3_CODINT
       BK2->BK2_CODEMP := BA3->BA3_CODEMP
       BK2->BK2_MATRIC := BA3->BA3_MATRIC
       BK2->BK2_FILSRA := PLFilSRA(BA3->BA3_CODEMP)
       BK2->BK2_MATSRA := BA3->BA3_AGMTFU
       BK2->BK2_ANO    := cAno
       BK2->BK2_MES    := cMes
       BK2->BK2_VLRMES := nUsoMes
       BK2->BK2_SALANT := nSaldoAnt
       If Empty(BA3->BA3_MOTBLO)
          If nValor+nSaldoAnt > nVlrDes
             BK2->BK2_SALACU := (nValor+nSaldoAnt)-(nVlrDes)
          Endif   
          BK2->BK2_VALOR  := nVlrDes
       Else
          BK2->BK2_SALACU := nValor+nSaldoAnt
          BK2->BK2_VALOR  := 0
       Endif   
       BK2->BK2_CODLAN := aValor[nCont,1]
       BK2->BK2_TIPLAN := aValor[nCont,2]
       BK2->BK2_VERSIG := BKO->BKO_VERFOL
       BK2->BK2_VERSAN := BKO->BKO_VERSAN
       BK2->BK2_NUMCOB := cNumCob
       
       //Equalizador para ajustar decimais - Paulo e Tulio
       //_nRes           := BK2->BK2_SALACU + Round(BK2->BK2_VLRMES,2)
       //_nRes           := _nRes - BK2->BK2_SALANT 
       //BK2->BK2_SALACU := BK2->BK2_SALACU - _nRes
       
       BK2->(MsUnLock())
    Endif   
Next

BKO->(DbGoTop())
While ! BKO->(Eof())
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Verifica a existencia do registro...                                Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      BK2->(DbSetOrder(1))
      IF BK2->(MsSeek(xFilial("BK2")+cMatric+cAno+cMes+BKO->BKO_CODLAN))
         BKO->(DbSkip())
         Loop
      Endif   
      
      If Ascan(aValor,{|a| a[1] = BKO->BKO_CODLAN}) > 0
         BKO->(DbSkip())
         Loop
      Endif   
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Acumula a variavel usomes...                                        Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      nUsoMes := 0
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Busca o saldo anterior para as contas que cons. limite despesa...   Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      nValor    := 0
      nSaldoAnt := 0
      If BK2->(MsSeek(xFilial("BK2")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)+cAnoAnt+cMesAnt+BKO->BKO_CODLAN))
         nSaldoAnt := nSaldoAnt + BK2->BK2_SALACU
      Endif  
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Utiliza rotina para verificar o desconto no mes atual...            Ё
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If BKO->BKO_CONFLI == "S" .And. BKO->BKO_TIPO == "D"
         nVlrDes := PLS900DS(BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC),nValor+nSaldoAnt)
      Else
         nVlrDes := nValor+nSaldoAnt
      Endif   
      
      nTotal := IF(BKO->BKO_TIPO=="D",nTotal+nVlrDes,nTotal-nVlrDes)
      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Geracao do titulo OK. Retorno positivo da funcao...                 Ё   
      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If ! lValLiq
         BK2->(RecLock("BK2",.T.))  
         BK2->BK2_FILIAL := xFilial("BK2")
         BK2->BK2_CODINT := BA3->BA3_CODINT
         BK2->BK2_CODEMP := BA3->BA3_CODEMP
         BK2->BK2_MATRIC := BA3->BA3_MATRIC
         BK2->BK2_FILSRA := PLFilSRA(BA3->BA3_CODEMP)
         BK2->BK2_MATSRA := BA3->BA3_AGMTFU
         BK2->BK2_ANO    := cAno
         BK2->BK2_MES    := cMes
         BK2->BK2_VLRMES := nUsoMes
         BK2->BK2_SALANT := nSaldoAnt
         If Empty(BA3->BA3_MOTBLO)
            If nValor+nSaldoAnt > nVlrDes
               BK2->BK2_SALACU := (nValor+nSaldoAnt)-(nVlrDes)
            Endif   
            BK2->BK2_VALOR  := nVlrDes
         Else
            BK2->BK2_SALACU := nValor+nSaldoAnt
            BK2->BK2_VALOR  := 0
         Endif   
         BK2->BK2_CODLAN := BKO->BKO_CODLAN
         BK2->BK2_TIPLAN := BKO->BKO_TIPO
         BK2->BK2_VERSIG := BKO->BKO_VERFOL
         BK2->BK2_VERSAN := BKO->BKO_VERSAN
         BK2->BK2_NUMCOB := cNumCob
         BK2->(MsUnLock())
      Endif

BKO->(DbSkip())
Enddo
aCritica := {"1",STR0009,nTotal} //"Titulo gerado com sucesso "

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apos gerar o desconto deve atualizar o BKN - Creditos/Debitos...    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Titulo gerado com sucesso. agora vou atualizar BKM...               Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! lValLiq
   If Select("BKN") > 0
      BKN->(DbSetOrder(3))                  
      aRecs := {}
      If BKN->(MsSeek(xFilial("BKN")+cMatric))
         While ! BKN->(Eof()) .And. BKN->(BKN_FILIAL+BKN_CODINT+BKN_CODEMP+BKN_MATRIC) == xFilial("BKN")+cMatric
               If Empty(BKN->BKN_LOTE)
                  aadd(aRecs,BKN->(Recno()))
               Endif
         BKN->(DbSkip())
         Enddo         
         
         For nCont := 1 To Len(aRecs)
             BKN->(DbGoTo(aRecs[nCont]))
             BKN->(RecLock("BKN",.F.))
             BKN->BKN_LOTE := cNumCob
             BKN->(MsUnLock())          
         Next    
      Endif
   Endif   
Endif   

Return(aCritica)
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLS900DS Ё Autor Ё Tulio Cesar           Ё Data Ё 11.04.01 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Rotina para calcular o desconto do mes de acordo com limiteЁ╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
 ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PLS900DS(cMatric,nSaldoAcu)
LOCAL nVlrDes  
LOCAL nPerMax  
LOCAL nSalario 
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se o saldo acumulado for 0 nao existe desconto...                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nSaldoAcu <= 0
   Return(0)
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis da rotina...                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nVlrDes  := 0                  
nPerMax  := 0
nSalario := 0
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca a faixa de desconto padrao de limite...                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BG9->(DbSetOrder(1))
If ! BG9->(MsSeek(xFilial("BG9")+Subs(cMatric,4,4)))
   Return(nVlrDes)
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca o salario do funcionario...                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA3->(DbSetOrder(1))

If ! BA3->(MsSeek(xFilial("BA3")+cMatric))
   Return(nVlrDes)
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca o TITULAR...                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(2))

If ! BA1->(MsSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)))
   Return(nVlrDes)
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no SRA...                                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SRA->(DbSetOrder(1))

If ! SRA->(MsSeek(PLFilSRA(BA3->BA3_CODEMP)+BA3->BA3_AGMTFU))
   Return(nVlrDes)
Else
   nSalario := &(GetMV("MV_PLCOMSA"))
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca a faixa de desconto padrao de limite...                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nPerMax := PLSFAIDE(BG9->BG9_FAILIM,nSalario)

nPerDes := (nSaldoAcu*100)/nSalario

If nPerDes > nPerMax
   nVlrDes := (nSalario*nPerMax)/100
Else
   nVlrDes := nSaldoAcu
Endif

Return(nVlrDes)      




Function PLSLDANT(cMatric,cMes,cAno)
LOCAL nSaldoAnt := 0

If BK2->(MsSeek(xFilial("BK2")+cMatric+cAno+cMes))
   While ! BK2->(Eof()) .And. BK2->(BK2_FILIAL+BK2_CODINT+BK2_CODEMP+BK2_MATRIC+BK2_ANO+BK2_MES) == xFilial("BK2")+cMatric+cAno+cMes
         nSaldoAnt := nSaldoAnt + BK2->BK2_SALACU
   BK2->(DbSkip())
   Enddo      
Endif  

Return(nSaldoAnt)

Function PLSPGMES(cMatric,cMes,cAno)
LOCAL nPgMes := 0

If BK2->(MsSeek(xFilial("BK2")+cMatric+cAno+cMes))
   While ! BK2->(Eof()) .And. BK2->(BK2_FILIAL+BK2_CODINT+BK2_CODEMP+BK2_MATRIC+BK2_ANO+BK2_MES) == xFilial("BK2")+cMatric+cAno+cMes
         nPgMes := nPgMes + BK2->BK2_VLRMES
   BK2->(DbSkip())
   Enddo      
Endif  

Return(nPgMes)


/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSCREFAMЁ Autor Ё Tulio Cesar           Ё Data Ё 17.07.01 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Busca os creditos de uma familia. Ex: Reenbolso...         Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
 ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PLSCREFAM(cMatric,cAno,cMes)
LOCAL nVlrCred := 0
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busco os reenbolsos para esta familia...                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Select("BKD") > 0

   BKD->(DbSetOrder(3))

   If BKD->(MsSeek(xFilial("BKD")+cMatric+cAno+cMes))
      While ! BKD->(Eof()) .And. BKD->(BKD_FILIAL+BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_ANOBAS+BKD_MESBAS) ==xFilial("BKD")+cMatric+cAno+cMes
            BKE->(DbSetOrder(1))
            If BKE->(MsSeek(xFilial("BKE")+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG+BKD_SEQUEN)))
               While ! BKE->(Eof()) .And. BKE->(BKE_FILIAL+BKE_CODINT+BKE_CODEMP+BKE_MATRIC+BKE_TIPREG+BKE_SEQUEN) == xFilial("BKE")+BKD->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG+BKD_SEQUEN)
                     nVlrCred += BKE->BKE_VLRREM
               BKE->(DbSkip())
               Enddo
            Endif    
      BKD->(DbSkip())
      Enddo
   Endif   
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno da funcao como credito da familia...                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(nVlrCred)

