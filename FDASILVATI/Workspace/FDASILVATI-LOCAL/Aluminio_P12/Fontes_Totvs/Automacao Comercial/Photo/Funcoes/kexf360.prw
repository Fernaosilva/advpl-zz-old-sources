#INCLUDE "RWMAKE.CH"   
#INCLUDE "KEXF360.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXF360 º Autor ³ Almeida/Mauricio   º Data ³  01/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Este ponto de Entrada ira tratar somente o caso onde o     º±±
±±º          ³ Perfil do Usuario  estiver em amarelo ou seja a oitava     º±±
±±º          ³ posicao no arquivo SLF do campo LF_ACESSO deve estar       º±±
±±º          ³ com "X"                                                    º±±
±±º          ³ Neste caso se abrira tela para digitar senha de autorizacaoº±±
±±º          ³ e a senha digitada deve ser de um usuario supervisor do    º±±
±±º          ³ do caixa corrente                                          º±±
±±º          ³ *** RETIRADO PORQUE NA VERSAO 710 JA E CONTROLADO NO PADRAOº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK - KRMS                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXF360()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			³
//³ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	³
//³ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lKLJ140CAN := ExistBlock("KLJ140CAN")
Local lRet       := .T.                                        
Local aArea      := GetArea()  
Local aAreaSL2   := SL2->(GetArea())
Local aAreaPA1   := PA1->(GetArea())                    
Local cSinaProd  := GetMV("MV_SINAPRO")
Local cEnvelopes := ""

// Verifica se eh um orçamento em aberto de sinal -> nao permite a exclusao.
PA1->(DbSetOrder(1))
SL2->(DbSetOrder(1))
If SL2->(DbSeek(xFilial("SL2") + SL1->L1_NUM))
   While !SL2->(Eof()) .and. SL2->L2_FILIAL == xFilial("SL2") .and. SL2->L2_NUM == SL1->L1_NUM
      If SL2->L2_VENDIDO # "S"   // orcamento em aberto
         If Upper(Alltrim(SL2->L2_PRODUTO)) == Upper(Alltrim(cSinaProd)) // produto SINAL
            If PA1->(DbSeek(xFilial("PA1") + SL2->L2_ENVELO))  // existe um Envelope 
               If PA1->PA1_FLGSTA # "C"  // envelope nao esta cancelado              
                  cEnvelopes += SL2->L2_ENVELO+"/"
               Endif
            Endif
         Endif                
      Endif
      SL2->(DbSkip())
   End
Endif

If !Empty(cEnvelopes)
   MsgAlert(STR006+" "+Left(cEnvelopes,Len(cEnvelopes)-1))  //"Orcamento de sinal nao pode ser cancelado. Utilize a rotina de estorno de captacao do(s) envelope(s)" 
   lRet := .F.   
Endif

If lKLJ140CAN
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³o ponto de entrada de customizacoes de erp sera	³
    //³ executado. 							     		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   lRet:=KLJ140CAN()
EndIf
                                   
RestArea(aAreaSL2)                             
RestArea(aAreaPA1)                             
RestArea(aArea)
RETURN(lRet)