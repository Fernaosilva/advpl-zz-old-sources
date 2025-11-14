/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TDCEA009  º Autor ³ Antonio Cordeiro   º Data ³ JUNHO/2002  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³Cadastro Itens de faturamento para cessionarias             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Template/Estoque                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºArquivos  ³ LB5 - Itens de Faturamento cessionarias                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


#include "rwmake.ch" 
Template Function TDCEA009()  
CHKTEMPLATE("DCLEST")
AxCadastro("LB5","Itens de faturamento Cessionarias","U_EXCLUSAO()","U_ALTERACAO()")
Return(nil)

User Function ALTERACAO() 
SetPrvt("LRET,_MENS,")
lret:=.t.
_Mens:=""
IF M->LB5_DATA <= GETMV("MV_ULMES")
   _Mens:=" Data "+DTOC(M->LB5_DATA)+" Anterior a do Ultimo Fechamento "+DTOC(GETMV("MV_ULMES"))
   lret:=.f.
ENDIF
IF M->LB5_TIPO=="A"
   _Mens:=" Tipo de Lancamento Automatico Nao Pode Ser alterado "
   lret:=.f.
ENDIF
IF ! lRet
   MsgAlert(_Mens,"Processo Abortado")
ENDIF
Return(lret) 


User Function EXCLUSAO() 
SetPrvt("LRET,_MENS,")
lret:=.t.
_Mens:=""
IF LB5->LB5_DATA <= GETMV("MV_ULMES")
   _Mens:=" Data "+DTOC(LB5->LB5_DATA)+" Anterior a do Ultimo Fechamento "+DTOC(GETMV("MV_ULMES"))
   MsgAlert(_Mens,"Processo Abortado")
   lret:=.f.
ENDIF
Return(lret)



