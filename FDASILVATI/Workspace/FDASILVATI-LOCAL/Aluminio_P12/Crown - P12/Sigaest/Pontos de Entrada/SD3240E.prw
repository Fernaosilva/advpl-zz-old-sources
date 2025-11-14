#include "rwmake.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SD3240E   ºAutor  ³Felipe (MRC)        º Data ³ 19/09/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto para limpar o campo D3_EMBARACA quando estornar a     º±±
±±º          ³requisicao                                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Ponto de entrada no MATA240  (Internos)                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Marion        ³20/07/06³Estorno de req. de tampa basica CEA           ³±±
±±³ Marion        ³17/07/07³Projeto CEMA                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function SD3240E()

_cArea := Getarea()

*------------------------------*
* Alterado por Marion em 20/07/06 *
*------------------------------*
//IF SM0->M0_CODFIL <> "02"
//	Restarea(_cArea)
//	Return .T.
//Endif                                     
*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*
//IF (SM0->M0_CODIGO+SM0->M0_CODFIL) $ "0202" 
IF (SM0->M0_CODIGO+SM0->M0_CODFIL) $ "0103"
*-------------------------------------------*
   If !Empty(ALLTRIM(M->D3_ORIGEM))
      dbSelectArea("SD3")
      dbSetOrder(2)
	  If dbSeek(xFilial()+ALLTRIM(M->D3_ORIGEM))
		 RecLock('SD3',.f.)
		 D3_EMBARCA := " "
		 MsUnlock()
		 Restarea(_cArea)
		 Return .T.
	  Else
		 Alert ("Problema ao liberar a etiqueta requisitada. Processo Cancelado!")
		 Restarea(_cArea)
		 Return .f.
	  EndIf
   EndIf
*------------------------------*
* Alterado por Marion em 20/07/06 *
*------------------------------*
*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*
//ElseIF (SM0->M0_CODIGO+SM0->M0_CODFIL) $ "3301" 
ElseIF (SM0->M0_CODIGO+SM0->M0_CODFIL) $ "0101"
   If !Empty(ALLTRIM(M->D3_ORIGEM))
      DbSelectArea("CB0")
      DbSetOrder(1)
	  If dbSeek(xFilial("CB0")+ALLTRIM(M->D3_ORIGEM))
		 RecLock('CB0',.f.)
		 CB0->CB0_NFSAI  := " "
		 CB0->CB0_SERIES := " "
		 MsUnlock()
		 Restarea(_cArea)
		 Return .T.
	  Else
		 Alert ("Problema ao liberar a etiqueta requisitada " + ALLTRIM(M->D3_ORIGEM) + ". Processo Cancelado!")
		 Restarea(_cArea)
		 Return .f.
	  EndIf
   EndIf
Else
   Restarea(_cArea)
   Return .T.
*------------------------------*
Endif