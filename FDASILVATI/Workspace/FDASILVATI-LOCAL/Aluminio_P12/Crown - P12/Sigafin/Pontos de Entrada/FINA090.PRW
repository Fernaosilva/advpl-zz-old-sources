#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Fina090   ³AUTOR: ³Cristiane Giabardo     ³DATA: ³ 03/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de entrada para alterar a data da contabilizacao dos ³±±
±±³          ³ titulos de impostos(Pis/Cofins/Csll)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Baixa Automatica a pagar                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cristiane     ³06/10/06³ Tirei a condicao do ISS                      ³±±
±±³ Cristiane     ³09/10/06³ Tratamento p/validar a parc.Pis,Cofins, csll ³±±
±±³ Cristiane     ³09/01/07³ Coloquei para pegar o campo da tab. temp.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


USER FUNCTION FINA090()
//Declaracao da Iariaveis utilizadas no programa
SetPrvt("_cAlias,_nOrder,_nRecno,_cPref090,_cNumTit090,_cParc090,_cfilial090")
*      
                                  
//Armazena configuracao atual
_cAlias  := Alias()
_nOrder     := IndexOrd()
_nRecno     := Recno()
_cPref090   := SE2->E2_PREFIXO
_cNumtit090 := SE2->E2_NUM
_cParc090   := SE2->E2_PARCELA  
_cFilial090 := SE2->E2_FILIAL   
_cParcPis   := SE2->E2_PARCCOF
_cParcCof   := SE2->E2_PARCPIS
_cParcCsl   := SE2->E2_PARCSLL   
_cParAux    := '"'+_cparccof+"/"+_cparcpis+"/"+_cparccsl+'"'


IF SE2->E2_VRETPIS<>0 .OR. SE2->E2_VRETCOF<>0 .OR. SE2->E2_VRETCSL<>0

 dbSelectArea("__SE2")
 DBsetorder(1) 
 dbgotop()
 dbSeek(xFilial("SE2")+_cPref090 +_cNumtit090+_cParc090)
 if found()
   While !__SE2->(Eof()) .AND. _cFilial090=__SE2->E2_FILIAL .AND. _cPref090=__SE2->E2_PREFIXO ;
     .AND. _cNumTIT090=__SE2->E2_NUM 
*--------------------------------------------------------------* 
*  Alterado por Cristiane Giabardo - 09/01/2007                *
*--------------------------------------------------------------*  
   IF __SE2->E2_PARCELA $ _cParAux
     IF ALLTRIM(__SE2->E2_NATUREZ)$"PIS/CSLL/COFINS"
*--------------------------------------------------------------*  
        Reclock("__SE2",.f.)
        __SE2->E2_LA     := "S" 
        __SE2-> E2_EMIS1 := dBaixa
        MsUnlock()
     Endif
   Endif 
    __SE2->(DbSkip())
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