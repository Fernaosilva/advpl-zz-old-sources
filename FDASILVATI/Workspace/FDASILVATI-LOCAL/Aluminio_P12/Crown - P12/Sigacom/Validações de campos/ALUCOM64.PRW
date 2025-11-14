#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUCOM64 ³AUTOR: ³ Ricardo Lima          ³DATA: ³ 25/09/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ bloqueia alteração da data de vencimento para fornecedores ³±±
±±³          ³ selecionados pelo campo Bloq. Alt. Vencto(A2_A_BLAVC)      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Chamado:  331268                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUCOM64

Local _lRet := .T.
Local _aOldArea :=GetArea()
Local _nPCNF := ""
Local _nITPCNF := ""
Local _a2blqalt := "2"


If Alltrim(FunName()) == "MATA103"

   DbSelectArea("SA2")
   DbSetOrder(1)
   if DbSeek(xFilial("SA2") + CA100FOR + CLOJA )
    _a2blqalt := SA2->A2_A_BLAVC
   endif

  if readvar() <> "CCONDICAO"
   
    IF _a2blqalt = "1"
   	 _lRet := .F.
   	 MsgBox("Para o Fornecedor Selecionado a Alteração da Data de Vencimento foi Bloqueada, Consulte o Setor de Suprimentos!", "Janela de Vencimento", "STOP")
    ENDIF
    
  ENDIF
  
 
  if readvar() = "CCONDICAO"
  
    _nPCNF := aScan(aHeader ,{ |x| Alltrim(x[2])=="D1_PEDIDO"}) 
    _nITPCNF := aScan(aHeader ,{ |x| Alltrim(x[2])=="D1_ITEMPC"})
    
    if !empty(acols[n][_nPCNF])
 
     if _a2blqalt = "1"
      DbSelectArea("SC7")
      DbSetOrder(1)
      if DbSeek(xFilial("SC7") + acols[n][_nPCNF] )
       CCONDICAO := SC7->C7_COND
       MsgBox("Para o Fornecedor Selecionado a Alteração da Condição de Pagamento foi Bloqueada, Consulte o Setor de Suprimentos!", "Janela de Vencimento", "STOP")
      endif   
     endif
    endif
  endif
 
endif

RestArea(_aOldArea)
Return _lRet