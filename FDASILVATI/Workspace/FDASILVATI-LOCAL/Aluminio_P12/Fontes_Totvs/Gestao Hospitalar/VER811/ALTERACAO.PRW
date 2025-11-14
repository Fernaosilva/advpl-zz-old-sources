

// AQUI PATRICIA     TRANSFERENCIA

  		cPesquisa := M->GMA_SEQREG
   	DbSelectArea("GMA")
			 DbSetOrder(4)
			 If DbSeek(xFilial("GMA") + cPesquisa) // GMA/4
			 	RecLock("GMA",.T.)
     If FieldPos(GMA->GMA_SEQREG) > 0                   //Checar se existe campo para release 4 (transferir/alterar)
 	  	 GMA->GMA_SEQREG := GETSXENUM("GMA","GMA_SEQREG")
     EndIf
				 MsUnLock()
    EndIf


// AQUI PATRICIA   CANCELAMENTO

 		cPesquisa := M->GM9_SEQREG
  	DbSelectArea("GM9")
		 DbSetOrder(4)
		 If DbSeek(xFilial("GM9") + cPesquisa) // GM9/4
 	 	RecLock("GM9",.T.)
    If FieldPos(GM9->GM9_SEQREG) > 0                   //Checar se existe campo para release 4  (cancelar)
   	 GM9->GM9_SEQREG := GETSX8NUM("GM9","GM9_SEQREG")
  			HS_MsgInf("Registro Sequencial Nr: " + "GM9->GM9_SEQREG" , "Atenção" ,"Histórico do Cancelamento")
 	 	EndIf
   	MsUnLock()
 	 EndIf
 	 