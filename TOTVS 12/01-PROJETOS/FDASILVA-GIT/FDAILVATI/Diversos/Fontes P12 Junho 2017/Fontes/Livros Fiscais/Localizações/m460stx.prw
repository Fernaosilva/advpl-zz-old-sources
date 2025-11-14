#include "SIGAWIN.CH"        
#DEFINE _NOMEIMP   01 
#DEFINE _ALIQUOTA  02
#DEFINE _BASECALC  03
#DEFINE _IMPUESTO  04
#DEFINE _RATEOFRET 11
#DEFINE _IVAFLETE  12
#DEFINE _RATEODESP 13
#DEFINE _IVAGASTOS 14
#DEFINE _VLRTOTAL  3
#DEFINE _FLETE     4
#DEFINE _GASTOS    5

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ M460STX	³ Autor ³ Leonardo Ruben       ³ Data ³ 07.08.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CALCULO DA "SALES TAX" PARA OS ESTADOS UNIDOS               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Localizacoes                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ronny Ctvrtnik|01/02/01³      ³Reforma para codigo em cada aliq.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M460Stx(cCalculo,nItem,aInfo)

Local lRet := .T.
Local cTipoCli, cAgeRet
Local aImposto,lXFis,cImp,xRet,nOrdSFC,nRegSFC   
Local cAliasRot  := Alias()
Local cOrdemRot  := IndexOrd()
Local aItemINFO 
Local nBase := 0, nAliq:=0


lXFis := (MaFisFound() .and. ProcName(1)  <> "EXECBLOCK")

If !lXFis
   aItemINFO := ParamIxb[1]
   aImposto  := aClone(ParamIxb[2])  
   cImp      := aImposto[1]
   xRet		 := aImposto
Else
   cImp := aInfo[1]
   xRet := 0
Endif

If cModulo == 'FAT' .or. cModulo == 'TMK' .or. cModulo == 'FRT'
	cTipoCli   := SA1->A1_TIPO
    cZonNum    := SA1->A1_CODZON // Codigo ref. FF_NUM                 
    cAgeRet    := SA1->A1_RETIVA
Else
    cTipoForn  := SA2->A2_TIPO
    cZonNum    := SA2->A2_CODZON // Codigo ref. FF_NUM
    cAgeRet    := SA2->A2_RETIVA
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se e agente de retencao    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := (cAgeRet=="1")  // sim

If lRet
	//Verifica na SFF se existe ZonFis correspondente para:
	// * Calculo de Imposto;
	// * Obtencao de Aliquota;
	dbSelectArea("SFB")
	dbSetOrder(1)
	If dbSeek(xFilial("SFB")+cImp)
		If SFB->FB_TABELA == "N"
	      nAliq  := SFB->FB_ALIQ
	      	lRet := .T.
		Else                               
	      If (lXFis .and. cCalculo <> "B" ) .or. !lXFis                             
	   		dbSelectArea("SFF")
	   		dbGoTop()
	      	While !SFF->(EOF())
	      		If SFF->FF_IMPOSTO == cImp .and. SFF->FF_NUM == cZonNum  .and. Val(SFF->FF_ITEM) == Val(SFB->FB_CPOLVRO)
		    	   nAliq  := SFF->FF_ALIQ // Alicuota de Zona Fiscal 
	        		lRet := .T.
	      		Endif
	      		SFF->(DbSkip())
	      	Enddo     
	   	Endif             
	   Endif             
		If lRet 
	   	  If !lXFis
 		     nBase  := aItemINFO[_VLRTOTAL] + aItemINFO[_FLETE] + aItemINFO[_GASTOS] // Base de Cálculo
	   	     aImposto[_ALIQUOTA] := nAliq
	   	     aImposto[_BASECALC] := nBase 	   	     
             If Subs(aImposto[5],4,1) == "S"  
  		        aImposto[_BASECALC]	-=	aImposto[18]
		        nBase := aImposto[_BASECALC]
	         Endif	   	     
	   	     aImposto[_IMPUESTO]  := Round(nBase * (nAliq/100),2)
             xRet := aImposto
	   	  Else
             nBase:=MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
				If GetNewPar('MV_DESCSAI','1')=='1'
					nBase	+= MaFisRet(nItem,"IT_DESCONTO")
				Endif
				
	   	     If cCalculo $ "B|V"
                nOrdSFC:=(SFC->(IndexOrd()))
                nRegSFC:=(SFC->(Recno()))
                SFC->(DbSetOrder(2))
                If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+cImp)))
                   If SFC->FC_LIQUIDO=="S"
                      nBase -= If(SFC->FC_CALCULO=="T",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
                   Endif   
                Endif   
                SFC->(DbSetOrder(nOrdSFC))
                SFC->(DbGoto(nRegSFC))		                     
             EndIf
    	     Do Case
		        Case cCalculo=="B"
                     xRet:=nBase
       		    Case cCalculo=="A"
		             xRet:=nALiq
		        Case cCalculo=="V"
           		     xRet:=(nAliq * nBase)/100
			 EndCase
	   	  Endif
	   	Endif   
	Endif
EndIf
	
dbSelectArea( cAliasRot )
dbSetOrder( cOrdemRot )
Return( xRet ) 
