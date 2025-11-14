
Function PLSA066                                   
LOCAL cMatric
Local lCent := __SetCentury() // Salva formato ano/data 2 ou 4 digitos
Local aRet

If ! SX1->(DbSeek("PLS066"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLS066"
   SX1->X1_ORDEM   := ""
   SX1->X1_PERGUNT := "Matricula Antiga"
   SX1->X1_VARIAVL := "mv_ch1"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 17
   SX1->X1_GSC     := "G"
   SX1->(MsUnLock())
Endif   

If ! Pergunte("PLS066",.T.)
   Return
Endif   

cMatric := alltrim(mv_par01)

If     Len(cMatric) == 16
       If Modulo11(Subs(cMatric,1,15)) <> Subs(cMatric,16,1)        
          MsgStop("Digito invalido")
          Return
       Endif   
ElseIf Len(cMatric) == 17
       If Modulo11(Subs(cMatric,1,16)) <> Subs(cMatric,17,1)
          MsgStop("Digito invalido")
          Return
       Endif   
Else
       MsgStop("Matricula Invalida")
       Return
Endif

BA1->(DbSetOrder(2))
If BA1->(DbSeek(xFilial("BA1")+cMatric))
   MsgInfo("Matricula "+cMatric+" ja cadastrada para o usuario "+BA1->BA1_NOMUSR)
   Return
Endif   

BA1->(DbSetOrder(5))
If BA1->(DbSeek(xFilial("BA1")+cMatric))
   MsgInfo("Matricula "+cMatric+" ja cadastrada para o usuario "+BA1->BA1_NOMUSR)
   Return
Endif   

__SetCentury( "on" )   // habilita ano para 4 digitos
aRet := PLSA235(.F.,cMatric)
__SetCentury(If(lCent,"on","off")) // Retorna formato ano salvo anteriormente 2 ou 4 digitos
        
If aRet[1]
	MsgInfo("Inclusao feita com sucesso!!")
EndIf

Return

