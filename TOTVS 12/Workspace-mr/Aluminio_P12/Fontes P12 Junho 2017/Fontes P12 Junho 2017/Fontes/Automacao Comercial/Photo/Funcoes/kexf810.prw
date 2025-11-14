#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXF810.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF810  ºAutor  ³Fernando Machima    º Data ³  02/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada chamado da TudoOK do cad. de Fornecedores. º±±
±±º		     ³Valida gravacao do Registro Fiscal                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS -El Salvador                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function KEXF810()

Local _lRet     := .T.      
Local _lFound   := .F.
Local _cCodForn := Space(TamSX3("A2_COD")[1])
Local _cLojForn := Space(TamSX3("A2_LOJA")[1])
Local _aArea    := GetArea()

If cPaisLoc == "SAL"
	DbSelectArea("SA2")
	DbSetOrder(3)
	If !Empty(M->A2_CGC) .And. DbSeek(xFilial("SA2")+M->A2_CGC)
		While !Eof() .And. xFilial("SA2")+M->A2_CGC == SA2->A2_FILIAL+SA2->A2_CGC .And.;
			!_lFound
			//Desconsiderar se for o proprio fornecedor
			If M->A2_COD == SA2->A2_COD
				DbSkip()
				Loop
			EndIf
			_lFound    := .T.
			_lRet      := .F.
			_cCodForn  := SA2->A2_COD
			_cLojForn  := SA2->A2_LOJA			
		End
	EndIf

    If !_lRet
	   MsgStop(STR0001+_cCodForn+"/"+_cLojForn)	  //"Registro Fiscal ja gravado para o fornecedor "
	Else
	    //Para Contribuinte forcar a digitacao do RF
		If M->A2_TIPO == "1"  //Contribuinte
		   If Empty(M->A2_CGC)                                                                    
		      _lRet  := .F.		   
		      MsgStop(STR0002)  //"Para Fornecedor Contribuinte, digitar o Registro Fiscal."		   
		   EndIf
		EndIf
	EndIf
EndIf

RestArea(_aArea)

Return (_lRet)