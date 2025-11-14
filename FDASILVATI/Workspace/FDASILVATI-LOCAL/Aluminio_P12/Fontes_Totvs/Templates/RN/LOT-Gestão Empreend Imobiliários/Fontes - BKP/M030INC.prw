#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M030INC   ºAutor  ³Mauricio Canalle    º Data ³  07/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Avisa ao final do cadastro, apenas pra pessoa juridica, queº±±
±±º          ³os responsaveis devem ser incluidos como contatos(SU5/AC8)  º±± 
±±º          ³e grava no reg.do conjuge relacionado, o cliente incluido   º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CIA CITY                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function M030INC()                     

Local aArea := GetArea(), _cCli, _cLjCli

If SA1->A1_PESSOA == "F" .and. SA1->A1_CYCIVIL == "C" .and. !Empty(SA1->A1_CYCONJU)
   DbSelectArea("SA1")                
   _cCli   := SA1->A1_COD
   _cLjCli := SA1->A1_LOJA
   If SA1->(DbSeek( xFilial("SA1") + SA1->A1_CYCONJU + SA1->A1_CYLJCNJ))
      RecLock("SA1",.F.)
      SA1->A1_CYCONJU := _cCLi
      SA1->A1_CYLJCNJ := _cLjCli
      SA1->(MsUnlock()) 
   Endif
Endif

//If SA1->A1_PESSOA == "J"
//   MsgBox("Utilize a opcao Contatos (menu do cadastro) para incluir os responsaveis pelo cliente "+SA1->A1_COD+" - "+ALLTRIM(SA1->A1_NOME),"ATENCAO","INFO")
//Endif
                      
RestArea(aArea)
Return NIL