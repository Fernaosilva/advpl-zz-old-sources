#INCLUDE "KEXG080.CH" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXG080  ºAutor  ³Fabio Fongaro       º Data ³  27/04/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Localizacao para Chile:                                   º±±
±±º          ³  No B1_TS e B1_TE devem estar com o TES para IVC           º±±
±±º          ³  (502 ou 504) e (002 e 004) caso nao tenha outro valor     º±±
±±º          ³  Se B1_Prod for servico (S/C/R) usa o 504, caso contrario  º±±
±±º          ³  usa o 502.                                                º±±
±±º          ³  Este rdmake esta no SX7,gatilho B1_PROD da base do Chile  º±±
±±º          ³  pois so esta sendo usado no Chile.								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³ 23/09/2003 - Ronaldo													  º±±
±±º 			 ³  Retirado do gatilho B1_PROD porque na versao 710 do KRMS  º±±
±±º 			 ³  Chile nao estaremos mais obrigando que o TES seja somente º±±
±±º          ³  os que foram fornecidos.							  				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXG080()

/*  RETIRADO DO GATILHO B1_PROD
LOCAL cTE      := M->B1_TE // T.E. do cadastro de produto
LOCAL cTS      := M->B1_TS // T.E. do cadastro de produto
LOCAL lAlterou := .F.      // Controla a alteracao do TES

// Mudanca no Tipo de Entrada
IF EMPTY( cTE ) .OR. cTE $ "002/004"
   // Verifica se e produto ou servico
   IF M->B1_PROD $ "S/C/R"
      lAlterou := IIF( cTE != "004" , .T. , lAlterou )
      cTE := "004"
   ELSE
      lAlterou := IIF( cTE != "002" , .T. , lAlterou )
      cTE := "002"
   ENDIF
ENDIF

// Mudanca no Tipo de Saida
IF EMPTY( cTS ) .OR. cTS $ "502/504"
   // Verifica se e produto ou servico
   IF M->B1_PROD $ "S/C/R"
      lAlterou := IIF( cTS != "504" , .T. , lAlterou )
      cTS := "504"
   ELSE
      lAlterou := IIF( cTS != "502" , .T. , lAlterou )
      cTS := "502"
   ENDIF
ENDIF

// Se houve mudanca exibe mensagem
IF lAlterou
    MsgInfo( STR0001 )
ENDIF

// Atribui os valores ou fica o mesmo
M->B1_TE := cTE
M->B1_TS := cTS
*/

RETURN(M->B1_PROD)