#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXF480.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF480    ºAutor  ³Sergio M. Rodrigues º Data ³  15/02/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ativa a leitura de CMC7 para equipamentos nao homologados noº±±
±±º          ³Sigaloja. Esse ponto de entrada e chamado no LOJXECF.PRX.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function KEXF480()
   Private cLeitura := Space(34)
   Private nOk := 1        // botao de cancelamento (1=ok, 2=cancela)

   aChequeLido := {}      // matriz de retorno com os dados do cheque
   AAdd(aChequeLido, Space(03))   // banco
   AAdd(aChequeLido, Space(06))   // cheque
   AAdd(aChequeLido, Space(04))   // agencia
   AAdd(aChequeLido, Space(10))   // conta
   
   While .T.
  	  Define MSDialog dlgCMC7 From 256,150 To 346,448 Title OemToAnsi("Leitura do Cheque - CMC7");
  	     Pixel Of GetWndDefault()
      @ 003,006 Say OemToAnsi(STR001) Size 129,8 Object lblMens1 // "Efetue a leitura do cheque no leitor de CMC7 ou"
      @ 012,006 Say OemToAnsi(STR002) Size 130,8 Object lblMens2 // "cancele a leitura, para digitar manualmente os dados."
      @ 030,006 Get cLeitura Size 43,10 Picture "@S20" Object oLeitura
      @ 030,084 BmpButton Type 1 Action(nOk := 1, Close(dlgCMC7))
      @ 030,116 BmpButton Type 2 Action(nOk := 2, Close(dlgCMC7))
      Activate Dialog dlgCMC7 Centered
      
      If nOk == 2     // botao cancelar pressionado
         Exit
      EndIf
      
      If Len(Alltrim(cLeitura)) > 30     
         // 
         // nao leu corretamente o cheque, ja que a leitura padrao do CMC7 eh de
         // 34 caracteres
         //
         aChequeLido[1] := Substr(cLeitura,02,03)  // banco
         aChequeLido[2] := Substr(cLeitura,14,06)  // cheque
         aChequeLido[3] := Substr(cLeitura,05,04)  // agencia
         aChequeLido[4] := Substr(cLeitura,23,10)  // conta
         Exit
      Else
         MsgBox(STR003 + Chr(13) +;
            STR004, ;
            STR005, "Alert")
         // "A leitura do cheque nao foi feita corretamente."
         // "Refaca-a ou cancele a leitura do cheque e digite os dados manualmente."
         // "Erro na Leitura"
      EndIf
   End
Return(aChequeLido)