#INCLUDE "Rwmake.ch"

/*                                   
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF790  ºAutor  ³Fernando Machima    º Data ³  24/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para impressao de NF de saida gerada de    º±±
±±º          ³forma automatica                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF790()

Local _nX  
Local _aCodLiber  := IIf(Type("_aCodLib")#"U",_aCodLib,{})

Private _lImprFat  := .T.  //Utilizado no PE KEXF060 para o codigo de liberacao

For _nX := 1 to Len(aNotas)
  If cPaisLoc == "GUA"
     If Len(_aCodLiber) > 0  //Array alimentado no PE KEXF060
        _cCodLib  := _aCodLiber[_nX]
     EndIf   
  EndIf   

  SF2->(MsGoTo(aNotas[_nX][1]))
  
  mv_par01  := mv_par02 := SF2->F2_DOC  //Numero do documento
  mv_par03  := SF2->F2_SERIE            //Serie do documento
  mv_par04  := 2                        //Saida
  mv_par05  := 2                        //Nao digita os dados do cliente
  mv_par06  := 1                        //Imprime Servicos    
  mv_par07  := 1                        //NF

  KEXR600()
Next _nX  

If cPaisLoc == "GUA"
   _cCodLib    := ""      //Limpa a variavel que controla a liberacao da venda caso o cliente for de credito
EndIf

Return .T.
