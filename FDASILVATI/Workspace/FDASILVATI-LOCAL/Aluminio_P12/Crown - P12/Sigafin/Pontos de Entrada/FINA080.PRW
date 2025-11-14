#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Fina080   ³AUTOR: ³Cristiane Giabardo     ³DATA: ³ 03/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de entrada para alterar a data da contabilizacao dos ³±±
±±³          ³ titulos de impostos(Pis/Cofins/Csll)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Baixa de titulo a pagar                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³09/10/06³ Tratamento p/validar a parc.Pis,Cofins, csll ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION FINA080()
//Declaracao da Iariaveis utilizadas no programa
SetPrvt("_cAlias,_nOrder,_nRecno,_cPref,_cNumTit,_cParc,_cfilial")
*                                        
//Armazena configuracao atual
_cAlias  := Alias()
_nOrder  := IndexOrd()
_nRecno  := Recno()
_cPref   := SE2->E2_PREFIXO
_cNumtit := SE2->E2_NUM
_cParc   := SE2->E2_PARCELA  
_cFilial := SE2->E2_FILIAL 
_cParcPis   := SE2->E2_PARCCOF
_cParcCof   := SE2->E2_PARCPIS
_cParcCsl   := SE2->E2_PARCSLL   
_cParAux    := '"'+_cparccof+"/"+_cparcpis+"/"+_cparccsl+'"'

IF SE2->E2_VRETPIS<>0 .OR. SE2->E2_VRETCOF<>0 .OR. SE2->E2_VRETCSL<>0

 dbSelectArea("SE2")
 DBsetorder(1)
 If (dbSeek(xFilial("SE2")+_cPref +_cNumtit+_cParc)) 
 
  While !SE2->(Eof()) .AND. _cFilial=SE2->E2_FILIAL .AND. _cPref=SE2->E2_PREFIXO ;
     .AND. _cNumTIT=SE2->E2_NUM 
*--------------------------------------------------------------* 
*  Alterado por Cristiane Giabardo - 09/10/2006                       *
*--------------------------------------------------------------*  
   IF SE2->E2_PARCELA $ _cParAux
    IF ALLTRIM(SE2->E2_NATUREZ)$ "PIS/CSLL/COFINS"
       Reclock("SE2",.f.)
        SE2->E2_LA     := "S" 
        SE2-> E2_EMIS1 := dBaixa
       MsUnlock()
    Endif
   Endif 
*--------------------------------------------------------------*     
   SE2->(DbSkip())
  Enddo      
 Endif
ENDIF
*
//Retorna configuracao anterior


DbSelectArea(_cAlias)
DbSetOrder(_nOrder)
DbGoTo(_nRecno)
*	         
Return()	