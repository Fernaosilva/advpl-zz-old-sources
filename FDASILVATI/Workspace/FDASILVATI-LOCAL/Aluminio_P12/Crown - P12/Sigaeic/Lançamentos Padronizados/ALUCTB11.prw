#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUCTB11 ³ Autor ³ Adriano Marion        ³ Data ³ 30/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lancamento Padrao 650/090                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Trata Importacao valor do FRETE           		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCOM/SigaEIC                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³29/01/08³ BOPS ³ Adcionar valor da despesa Siscomex       ³±±
±±³Marion      ³07/02/08³ BOPS ³ Adiciona valor impostos conforme TES     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³23/12/09³ Utilizar o parametro MV_SER_NFE na chave de     ³±±
±±³            ³        | pesquisa dos itens da nf, pois a nota que esta  ³±±
±±³            ³        | sendo contabilizada passou a ser a nota incluida³±±
±±³            ³        | manualmente qdo a mercadoria chega na empresa e ³±±
±±³            ³        | nao mais a nota gerada automaticamente pelo EIC ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ALUCTB11()

SetPrvt("_cArea,_nValor")


_cArea := Getarea() 
_nValor := 0
_cSerieNF := ALLTRIM(GetMv("MV_SER_NFE")) // Serie da nota fiscal eletronica   //Alberto - 23/12/09
_nTamanho := len(_cSerieNF)
_cSerieNF := _cSerieNF + space(3-_nTamanho)

DbSelectArea("SWN")
DbSetOrder(2)
//DbSeek(xFilial("SWN") + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA)
DbSeek(xFilial("SWN") + SD1->D1_DOC + _cSerieNF + SD1->D1_FORNECE + SD1->D1_LOJA) //Alberto - 23/12/09
Do While !Eof()                       .and.;
   SWN->WN_DOC     == SD1->D1_DOC     .and.;
   SWN->WN_SERIE   == _cSerieNF       .and.;   //SWN->WN_SERIE   == SD1->D1_SERIE   .and.;  //Alberto - 23/12/09
   SWN->WN_FORNECE == SD1->D1_FORNECE .and.;   
   SWN->WN_LOJA    == SD1->D1_LOJA    
   //*******************************
   //Incluido por Marion em 07/02/08
   //*******************************
   If Alltrim(StrZero(SWN->WN_LINHA,4)) == Alltrim(SD1->D1_ITEM)     
      _nValor := SWN->WN_IIVAL+SWN->WN_FRETE+SWN->WN_SEGURO+SWN->WN_FOB_R 
      If SF4->F4_LFICM <> 'T'
         _nValor += SWN->WN_VL_ICM
      Endif
      If SF4->F4_LFIPI <> 'T'
         _nValor += SWN->WN_IPIVAL
      Endif
      If SF4->F4_PISCRED <>'1' 
         _nValor += SWN->WN_VLRPIS+SWN->WN_VLRCOF 
      Endif                            
      //*******************************
   Endif
   DbSelectArea("SWN")
   DbSkip()
Enddo   

//*******************************
//Incluido por Marion em 29/01/08
//*******************************
_nValor += SD1->D1_DESPESA
//*******************************
  
Restarea(_cArea)

Return(_nValor)