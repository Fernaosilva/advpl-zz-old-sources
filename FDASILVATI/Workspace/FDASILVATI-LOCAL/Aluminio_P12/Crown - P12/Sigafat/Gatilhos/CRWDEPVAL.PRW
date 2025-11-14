#include "rwmake.ch"

User Function CRWDEPVAL()

SetPrvt("CRET,")

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³ CRWDEPVAL ³ Autor ³ Roberto(MR Consultoria)³ Data  28/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para validar o deposito informado                   ³±±
±±³	         ³     							    						    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³         Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³27/06/07³ Projeto CEMA - Alteracao do cod cliente D.Fechado ³±±
±±³Alberto     ³14/10/09³ Projeto on site Ambev JAguariuna (almox.26)       ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
cRet := "  "

*------------------------------*
* Incluido por Marion em 27/06/07 *
*------------------------------*
_cCliDep := GetMv("CE_CLIDEP")
*------------------------------*

*------------------------------*
* Incluido por Alberto   14/10/09 *
*------------------------------*
_cDeposito := GetMv("CE_DEPOSIT")
*------------------------------*
If !EMPTY(M->C5_DEPOSIT)
   *------------------------------*
   * Alterado por Marion em 27/06/07 *
   *------------------------------*
   //If M->C5_CLIENTE == "000015"
   If M->C5_CLIENTE $ _cCliDep   
   *------------------------------*
//	   If M->C5_DEPOSIT $ "08/09/10"
	   If M->C5_DEPOSIT $ _cDeposito //Alberto - 14/10/09
	   	cRet := M->C5_DEPOSIT  
		Else
		  	Alert("Deposito informado esta errado, Favor verificar no cadastro de cliente")
   		cRet := "  "
  		Endif
  	Else	
	   DbSelectArea("SA1")
	   If DbSeek(xFilial("SA1")+M->C5_CLIENTE+M->C5_LOJACLI)
	      cDepFech := A1_DEPFECH  
//	      IF cDepFech == C5_DEPOSIT .and. ! cDepFech $ "08/09/10"
	      IF cDepFech == C5_DEPOSIT .and. ! cDepFech $ _cDeposito //Alberto - 14/10/09
	   		cRet := M->C5_DEPOSIT
	   	Else
	   		Alert("Deposito informado esta errado, Favor verificar no cadastro de cliente")
	   		cRet := "  "
	   	EndIf
	   EndIf
	Endif 
EndIf 

Return(cRet)