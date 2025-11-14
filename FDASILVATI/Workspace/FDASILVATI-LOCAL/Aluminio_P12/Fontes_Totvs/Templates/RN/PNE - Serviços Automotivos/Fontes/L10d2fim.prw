#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LJ10GRD2 º Autor ³ Gildesio Campos    º Data ³  20/12/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualizacao do Diagnostico de veiculos com produtos onde   º±±
±±º          ³ B1_DIAGNOS = "S"                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBS.:     ³ PE chamado na rotina Finalizar Venda - Apos Gravar SD2     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUSO       ³ TEMPLATE LOJA DE PNEUS - VENDA BALCAO                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function L10D2FIM()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _aArea,_aArSD2
Local _cModelo                      
Local _cMarca           
Local _cPaisOri           

ChkTemplate("PNEUS")

_aArea := GetArea()
_aArSD2 := SD2->(GetArea())

dbSelectArea("LA2")
dbSetOrder(1)
dbSeek(xFilial("LA2")+SL1->L1_CODCAR)

If Found()
   _cModelo := LA2->LA2_MODELO
   _cMarca  := LA2->LA2_FABRIC
   _cPaisOri:= LA2->LA2_PAIS
Else
   _cModelo := ""
   _cMarca  := ""
   _cPaisOri:= ""
EndIf   

dbSelectArea("SD2")
dbSetOrder(3)
dbSeek(xFilial("SD2")+SL1->L1_DOC+SL1->L1_SERIE)

While !Eof() .And. SL1->L1_DOC == SD2->D2_DOC .And. SL1->L1_SERIE == SD2->D2_SERIE

   dbSelectArea("SB1")
   dbSetOrder(1)
   dbSeek(xFilial("SB1")+SD2->D2_COD)
   
   If Found()
      If SB1->B1_DIAGNOS == "S" 
         
         dbSelectArea("LA3")
         dbSetOrder(1)
         dbSeek(xFilial("LA3")+SL1->L1_PLACA)
         
         If Found()
            RecLock("LA3",.F.) 
             LA3->LA3_CLIENT := SL1->L1_CLIENTE           
             LA3->LA3_LOJA   := SL1->L1_LOJA            
             LA3->LA3_KMATUA := SL1->L1_KMCHEGA           
             LA3->LA3_ULTDIA := SD2->D2_EMISSAO                        
            MsUnlock()
         Else
            RecLock("LA3",.T.) 
             LA3->LA3_FILIAL := xFilial("LA3")
             LA3->LA3_PLACA  := SL1->L1_PLACA           
             LA3->LA3_CODCAR := SL1->L1_CODCAR                      
             LA3->LA3_MODELO := _cModelo                      
             LA3->LA3_ANOFAB := SL1->L1_ANOFAB                      
             LA3->LA3_MARCA  := _cMarca           
             LA3->LA3_PAISOR := _cPaisOri           
             LA3->LA3_CLIENT := SL1->L1_CLIENTE           
             LA3->LA3_LOJA   := SL1->L1_LOJA            
             LA3->LA3_KMATUA := SL1->L1_KMCHEGA           
             LA3->LA3_ULTDIA := SD2->D2_EMISSAO                        
            MsUnlock()
         EndIf

         dbSelectArea("LA4")
         dbSetOrder(1)
         dbSeek(xFilial("LA4")+SL1->L1_PLACA+SD2->D2_COD)
         
         If Found()         
            RecLock("LA4",.F.)
             LA4->LA4_DATA   := SD2->D2_EMISSAO
             LA4->LA4_KMPXTR := (SL1->L1_KMCHEGA + SB1->B1_VIDAUTI)
             LA4->LA4_KMTROC := SL1->L1_KMCHEGA           
             LA4->LA4_LOJA   := SM0->M0_CODFIL          
            MsUnlock()
         Else
            RecLock("LA4",.T.)
             LA4->LA4_FILIAL := xFilial("LA4")  
             LA4->LA4_PLACA  := SL1->L1_PLACA
             LA4->LA4_PRODUT := SD2->D2_COD
             LA4->LA4_DATA   := SD2->D2_EMISSAO
             LA4->LA4_KMPXTR := (SL1->L1_KMCHEGA + SB1->B1_VIDAUTI)
             LA4->LA4_KMTROC := SL1->L1_KMCHEGA    
             LA4->LA4_LOJA   := SM0->M0_CODFIL
            MsUnlock()
         EndIf
      EndIf   
   EndIf 
   dbSelectArea("SD2")
   dbSkip()
End
SD2->(RestArea(_aArSD2))
RestArea(_aArea)
Return()   

