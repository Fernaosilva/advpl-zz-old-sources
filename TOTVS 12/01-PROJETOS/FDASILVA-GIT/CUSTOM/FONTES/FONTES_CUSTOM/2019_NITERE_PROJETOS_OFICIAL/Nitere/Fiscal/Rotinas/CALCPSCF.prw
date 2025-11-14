#INCLUDE "rwmake.ch"
#Include "Protheus.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCALCPSCF	  บ Bruno ณ Peotheus 10      บ Data ณ  20/10/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Recalcula Pis e Cofins apura็ใo	SD1,SD2,SF1,SF2           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function CALCPSCF()

private		cChv		:= ""
private		nItem		:= 0
private		nValImp6	:= 0
private		nBasImp6	:= 0
private		nAlqImp6    := 0
private		nValImp5	:= 0
private		nBasImp5	:= 0
private		nAlqImp5    := 0
private		nValCofR	:= 0
private 	nBasCofR	:= 0
private 	nAlqCofR	:= 0
private		nValPisR	:= 0
private 	nBasPisR	:= 0
private 	nAlqPisR	:= 0
private		cClasFis 	:= ""
private		cCstPis		:= ""
private		cCstCof		:= ""
private		cCstIpi		:= ""
private		cIndNatFr	:= ""
private		cCodBcc		:= ""
private		cPerg		:= "CALPSCF"
                   

ValidPerg()

if !pergunte(cPerg,.T.)
	return
endif

IF MV_PAR03 == 1 .OR. MV_PAR03 == 3

	processa({||CLPSCFE()},'Processando documento de Entrada.')

ENDIF
	


IF MV_PAR03 == 2 .OR. MV_PAR03 == 3

	processa({||CLPSCFS()},'Processando documento de Saida.')

ENDIF        

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCALCPSCF  บAutor  ณMicrosiga           บ Data ณ  02/24/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ PROCESSA AS ENTRADAS                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION CLPSCFE()

dbSelectArea("SF1")     
ProcRegua(lastrec())
dbSetOrder(1)
DBGOTOP()

while !eof()

	incProc()
	
    /*
	IF SF1->F1_EST == 'EX'
		dbSelectArea("SF1")
		dbskip()
		loop
	ENDIF
    */
         
	nItem := 0
	IF (DTOS(SF1->F1_DTDIGIT)>=dtos(MV_PAR01) .And. DTOS(SF1->F1_DTDIGIT)<=dtos(MV_PAR02) ;
		.AND. SF1->F1_DOC >= MV_PAR05 .AND. SF1->F1_DOC <= MV_PAR06 ;
		.AND. SF1->F1_SERIE >= MV_PAR07 .AND. SF1->F1_SERIE <= MV_PAR08 )                                                                                      
	
		MaFisIni(SF1->F1_FORNECE,SF1->F1_LOJA,"F",SF1->F1_TIPO,posicione("SA2",1,XFILIAL("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA,"A2_TIPO"),,,,"SB1","MT100")
		cChv := xfilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
	    
		dbSelectArea("SD1")
		ProcRegua(lastrec())
		dbSetOrder(1)
		DBGOTOP()
	
		IF !SD1->(dbseek(cChv))
			dbSelectArea("SF1")
			dbskip()
			mafisend()
			loop
		ENDIF
	
		while !eof() .AND. cChv == xfilial("SD1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
			nItem++
		
			MaFisAdd(SD1->D1_COD	,;  // Produto
					SD1->D1_TES 	,;  // TES
					SD1->D1_QUANT	,;  // Quantidade
					SD1->D1_VUNIT	,;  // Preco unitario
					SD1->D1_VALDESC	,;  // Valor do desconto
					""              ,;  // Numero da NF original
					""              ,;  // Serie da NF original
					0               ,;  // Recno da NF original
					SD1->D1_VALFRE  ,;  // Valor do frete do item
					SD1->D1_DESPESA ,;  // Valor da despesa do item
					SD1->D1_SEGURO  ,;  // Valor do seguro do item
	 				0				,;  // Valor do frete autonomo
					SD1->D1_TOTAL   ,;  // Valor da mercadoria
					0) 
	
			cClasFis 	:= alltrim(Posicione ("SB1", 1, xFilial ("SB1")+SD1->D1_COD, "B1_ORIGEM") ) + alltrim(Posicione ("SF4", 1, xFilial ("SF4")+SD1->D1_TES, "F4_SITTRIB") )
			cCstPis		:= alltrim(Posicione ("SF4", 1, xFilial ("SF4")+SD1->D1_TES, "F4_CSTPIS") )		
			cCstCof		:= alltrim(Posicione ("SF4", 1, xFilial ("SF4")+SD1->D1_TES, "F4_CSTCOF") )		
			cCstIpi		:= alltrim(Posicione ("SF4", 1, xFilial ("SF4")+SD1->D1_TES, "F4_CTIPI") )							
			cIndNatFre	:= alltrim(Posicione ("SF4", 1, xFilial ("SF4")+SD1->D1_TES, "F4_INDNTFR") )	
			cCodBcc		:= alltrim(Posicione ("SF4", 1, xFilial ("SF4")+SD1->D1_TES, "F4_CODBCC") )								
						
			nValImp5		:= MaFisRet(nItem,"IT_VALCF2")
			nBasImp5		:= MaFisRet(nItem,"IT_BASECF2")
			nAlqImp5		:= MaFisRet(nItem,"IT_ALIQCF2")

			nValImp6		:= MaFisRet(nItem,"IT_VALPS2")
			nBasImp6		:= MaFisRet(nItem,"IT_BASEPS2")
			nAlqImp6		:= MaFisRet(nItem,"IT_ALIQPS2")
			
			nValCofR		:= MaFisRet(nItem,"IT_VALCOF")
			nBasCofR		:= MaFisRet(nItem,"IT_BASECOF")
			nAlqCofR		:= MaFisRet(nItem,"IT_ALIQCOF")

			nValPisR		:= MaFisRet(nItem,"IT_VALPIS")
			nBasPisR		:= MaFisRet(nItem,"IT_BASEPIS")
			nAlqPisR		:= MaFisRet(nItem,"IT_ALIQPIS")
					
			reclock("SD1",.F.)
				SD1->D1_VALIMP5		:= nValImp5
				SD1->D1_BASIMP5		:= nBasImp5
				SD1->D1_ALQIMP5		:= nAlqImp5
	
				SD1->D1_VALIMP6		:= nValImp6
				SD1->D1_BASIMP6		:= nBasImp6
				SD1->D1_ALQIMP6		:= nAlqImp6
				
				SD1->D1_VALCOF		:= nValCofR
				SD1->D1_BASECOF		:= nBasCofR
				SD1->D1_ALQCOF		:= nAlqCofR
	
				SD1->D1_VALPIS		:= nValPisR
				SD1->D1_BASEPIS		:= nBasPisR
				SD1->D1_ALQPIS		:= nAlqPisR
											
				SD1->D1_CLASFIS		:= cClasFis
			msunlock()
						
			dbSelectArea("SFT")
			dbSetOrder(1) //FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA+FT_ITEM+FT_PRODUTO                                                                                  
			DBGOTOP()
			IF SFT->(dbseek(xfilial("SFT")+"E"+SD1->D1_SERIE+SD1->D1_DOC+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_ITEM+SD1->D1_COD)) .AND. MV_PAR04 = 1
				reclock("SFT",.F.)

					SFT->FT_VALIMP5		:= nValImp5
					SFT->FT_BASIMP5		:= nBasImp5
					SFT->FT_ALQIMP5		:= nAlqImp5
		
					SFT->FT_VALIMP6		:= nValImp6
					SFT->FT_BASIMP6		:= nBasImp6
					SFT->FT_ALQIMP6		:= nAlqImp6
					
					SFT->FT_VALCOF		:= nValCofR
					SFT->FT_BASECOF		:= nBasCofR
					SFT->FT_ALIQCOF		:= nAlqCofR
	
					SFT->FT_VALPIS		:= nValPisR
					SFT->FT_BASEPIS		:= nBasPisR
					SFT->FT_ALIQPIS		:= nAlqPisR 
							
                    SFT->FT_CTIPI		:= cCstIpi
                    SFT->FT_CSTPIS		:= cCstPis
                    SFT->FT_CSTCOF		:= cCstCof  
                                
					SFT->FT_INDNTFR		:= cIndNatFre
					SFT->FT_CODBCC		:= cCodBcc                                
				msunlock()				
				        		
			ENDIF
		
			dbSelectArea("SD1")																
			dbskip()
		EndDo
	
		dbSelectArea("SF1")     
	
		//IF	MaFisRet(,"NF_VALCF2")>0 .AND. MaFisRet(,"NF_VALPS2")>0
			reclock("SF1",.F.)
				SF1->F1_VALIMP5		:= MaFisRet(,"NF_VALCF2")
				SF1->F1_BASIMP5		:= MaFisRet(,"NF_BASECF2")
				SF1->F1_VALIMP6		:= MaFisRet(,"NF_VALPS2")
				SF1->F1_BASIMP6		:= MaFisRet(,"NF_BASEPS2")

				SF1->F1_VALPIS		:= MaFisRet(,"NF_VALPIS")
				SF1->F1_BASPIS		:= MaFisRet(,"NF_BASEPIS")
				SF1->F1_VALCOFI		:= MaFisRet(,"NF_VALCOF")
				SF1->F1_BASCOFI		:= MaFisRet(,"NF_BASECOF")
			msunlock()
		//ENDIF		    
		
		dbselectarea('SF3')
		dbsetorder(4) // filial + cli/forn + loja + nota + serie
		if dbseek(xfilial('SF3')+sf1->(f1_fornece+f1_loja+f1_doc+f1_serie)) .AND. MV_PAR04 = 1

			reclock("SF3",.F.)
				SF3->F3_VALIMP5		:= MaFisRet(,"NF_VALCF2")
				SF3->F3_BASIMP5		:= MaFisRet(,"NF_BASECF2")
				SF3->F3_VALIMP6		:= MaFisRet(,"NF_VALPS2")
				SF3->F3_BASIMP6		:= MaFisRet(,"NF_BASEPS2")
			msunlock()
		
		endif
	
	ENDIF

	dbSelectArea("SF1")
	
	mafisend()
	dbskip()
	
EndDo	    
      
    
dbCloseArea("SF1")    
dbCloseArea("SD1")    

RETURN()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCALCPSCF  บAutor  ณMicrosiga           บ Data ณ  02/24/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  PROCESSA AS SAIDAS                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION CLPSCFS()


dbSelectArea("SF2")     
ProcRegua(lastrec())
dbSetOrder(1)
DBGOTOP()

while !eof()
	incProc()                             
	nItem := 0
	IF (DTOS(SF2->F2_EMISSAO)>=dtos(MV_PAR01) .And. DTOS(SF2->F2_EMISSAO)<=dtos(MV_PAR02);
		.AND. SF2->F2_DOC >= MV_PAR05 .AND. SF2->F2_DOC <= MV_PAR06 ;
		.AND. SF2->F2_SERIE >= MV_PAR07 .AND. SF2->F2_SERIE <= MV_PAR08 )                                                                                      
	
		MaFisIni(SF2->F2_CLIENTE,SF2->F2_LOJA,"C",SF2->F2_TIPO,posicione("SA1",1,XFILIAL("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA,"A1_TIPO"),,,,"SB1","MATA461")
		cChv := xfilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA
	    
		dbSelectArea("SD2")
		ProcRegua(lastrec())
		dbSetOrder(3)
		DBGOTOP()
	
		IF !SD2->(dbseek(cChv))
			dbSelectArea("SF2")
			dbskip()
			mafisend()
			loop
		ENDIF
	        	
		while !eof() .AND. cChv == xfilial("SD2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA

			nItem++

			MaFisAdd(SD2->D2_COD	,;  // Produto
					SD2->D2_TES 	,;  // TES
					SD2->D2_QUANT	,;  // Quantidade
					SD2->D2_PRCVEN	,;  // Preco unitario
					SD2->D2_DESCON	,;  // Valor do desconto
					""              ,;  // Numero da NF original
					""              ,;  // Serie da NF original
					0               ,;  // Recno da NF original
					SD2->D2_VALFRE  ,;  // Valor do frete do item
					SD2->D2_DESPESA ,;  // Valor da despesa do item
					SD2->D2_SEGURO  ,;  // Valor do seguro do item
	 				0				,;  // Valor do frete autonomo
					SD2->D2_TOTAL   ,;  // Valor da mercadoria
					0) 
		

			nValImp5		:= MaFisRet(nItem,"IT_VALCF2")
			nBasImp5		:= MaFisRet(nItem,"IT_BASECF2")
			nAlqImp5		:= MaFisRet(nItem,"IT_ALIQCF2")

			nValImp6		:= MaFisRet(nItem,"IT_VALPS2")
			nBasImp6		:= MaFisRet(nItem,"IT_BASEPS2")
			nAlqImp6		:= MaFisRet(nItem,"IT_ALIQPS2")

			nValCofR		:= MaFisRet(nItem,"IT_VALCOF")
			nBasCofR		:= MaFisRet(nItem,"IT_BASECOF")
			nAlqCofR		:= MaFisRet(nItem,"IT_ALIQCOF")

			nValPisR		:= MaFisRet(nItem,"IT_VALPIS")
			nBasPisR		:= MaFisRet(nItem,"IT_BASEPIS")
			nAlqPisR		:= MaFisRet(nItem,"IT_ALIQPIS")

			reclock("SD2",.F.)
				SD2->D2_VALIMP5		:= nValImp5
				SD2->D2_BASIMP5		:= nBasImp5
				SD2->D2_ALQIMP5		:= nAlqImp5
	
				SD2->D2_VALIMP6		:= nValImp6
				SD2->D2_BASIMP6		:= nBasImp6
				SD2->D2_ALQIMP6		:= nAlqImp6

				SD2->D2_VALCOF		:= nValCofR
				SD2->D2_BASECOF		:= nBasCofR
				SD2->D2_ALQCOF		:= nAlqCofR
	
				SD2->D2_VALPIS		:= nValPisR
				SD2->D2_BASEPIS		:= nBasPisR
				SD2->D2_ALQPIS		:= nAlqPisR
			msunlock()
						
			dbSelectArea("SFT")
			dbSetOrder(1) //FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA+FT_ITEM+FT_PRODUTO                                                                                  
			DBGOTOP()
			IF SFT->(dbseek(xfilial("SFT")+"S"+SD2->D2_SERIE+SD2->D2_DOC+SD2->D2_CLIENTE+SD2->D2_LOJA+PADR(SD2->D2_ITEM,4," ")+SD2->D2_COD)) .AND. MV_PAR04 == 1
				reclock("SFT",.F.)
					SFT->FT_VALCOF		:= nValImp5
					SFT->FT_BASECOF		:= nBasImp5
					SFT->FT_ALIQCOF		:= nAlqImp5
	
					SFT->FT_VALPIS		:= nValImp6
					SFT->FT_BASEPIS		:= nBasImp6
					SFT->FT_ALIQPIS		:= nAlqImp6    

					SFT->FT_VALCOF		:= nValCofR
					SFT->FT_BASECOF		:= nBasCofR
					SFT->FT_ALIQCOF		:= nAlqCofR
	
					SFT->FT_VALPIS		:= nValPisR
					SFT->FT_BASEPIS		:= nBasPisR
					SFT->FT_ALIQPIS		:= nAlqPisR 
				msunlock()								        		
			ENDIF

			dbselectarea("SD2")
			dbskip()

		EndDo

		dbSelectArea("SF2")     
		//IF	MaFisRet(,"NF_VALCF2")>0 .AND. MaFisRet(,"NF_VALPS2")>0
			reclock("SF2",.F.)
				SF2->F2_VALIMP5		:= MaFisRet(,"NF_VALCF2")
				SF2->F2_BASIMP5		:= MaFisRet(,"NF_BASECF2")
				SF2->F2_VALIMP6		:= MaFisRet(,"NF_VALPS2")                       			
				SF2->F2_BASIMP6		:= MaFisRet(,"NF_BASEPS2")
			msunlock()             
		//ENDIF		    
		
		dbselectarea('SF3')
		dbsetorder(4) // filial + cli/forn + loja + nota + serie
		if dbseek(xfilial('SF3')+sf2->(f2_cliente+f2_loja+f2_doc+f2_serie)) .AND. MV_PAR04 = 1

			reclock("SF3",.F.)
				SF3->F3_VALIMP5		:= MaFisRet(,"NF_VALCF2")
				SF3->F3_BASIMP5		:= MaFisRet(,"NF_BASECF2")
				SF3->F3_VALIMP6		:= MaFisRet(,"NF_VALPS2")
				SF3->F3_BASIMP6		:= MaFisRet(,"NF_BASEPS2")
			msunlock()
		
		endif

	ENDIF

	dbSelectArea("SF2")
	
	mafisend()
	dbskip()
	
EndDo	    

dbCloseArea("SF2")    
dbCloseArea("SD2")    

return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCALCPSCF  บAutor  ณMicrosiga           บ Data ณ  02/24/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ CRIA PERGUNTAS                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION VALIDPERG()

Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)

cPerg :=Padr(cPerg,10)
//            01    02    03      04     05     06      07    08     09       10    11   12    13    14    15      16      17     18    19    20     21     22     23    24   25       26      27    28    29    30       31     32    33    34    35      36      37  38    39
//			Grupo/Ordem/Pergunt/PerSPA/PerEng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSPA1/DefENG1/Cnt01/Var02/Def02/DefSPA2/DefENG2/Cnt02/Var03/Def03/DefSPA3/DefENG3/Cnt03/Var04/Def04/DefSPA4/DefENG4/Cnt04/Var05/Def05/DefSPA5/DefENG5/Cnt05/F3/GRPSXG
//            01 , O2,  03                ,04    ,05 ,06        ,07,08,09,10 ,11 ,12,       13            ,14 ,15 ,16 ,            17,18 ,            19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38   ,39
aAdd(aRegs,{cPerg,"01","Data De  ? 			",""	,"","MV_CH1","D",8 ,0 ,0 ,"G","" ,"MV_PAR01",""            ,"" ,"" ,"'01/01/2007'","",""             ,"","","","","","","","","","","","","","","","","","",""   ,"","","",""})
aAdd(aRegs,{cPerg,"02","Data Ate ? 			",""	,"","MV_CH2","D",8 ,0 ,0 ,"G","" ,"MV_PAR02",""            ,"" ,"" ,"'31/12/2007'","",""             ,"","","","","","","","","","","","","","","","","","",""   ,"","","",""})
aAdd(aRegs,{cPerg,"03","Processa            ",""	,"","MV_CH3","C",6 ,0 ,0 ,"C","" ,"MV_PAR03","Entradas"    ,"","" ,""			  ,"","Saํdas"  ,"","","","","Ambos","","","","","","","","","","","","","",""   ,"","","",""})
aAdd(aRegs,{cPerg,"04","Grava SFT e SF3?    ",""	,"","MV_CH4","C",6 ,0 ,0 ,"C","" ,"MV_PAR04","Sim"    ,"","" ,""			  ,"","Nใo"  ,"","","","","","","","","","","","","","","","","","",""   ,"","","",""})
aAdd(aRegs,{cPerg,"05","Nf de?   	        ",""	,"","MV_CH5","C",9 ,0 ,0 ,"C","" ,"MV_PAR05",""    ,"","" ,""			  ,"",""  ,"","","","","","","","","","","","","","","","","","",""   ,"","","",""})
aAdd(aRegs,{cPerg,"06","Nf At้?   	        ",""	,"","MV_CH6","C",9 ,0 ,0 ,"C","" ,"MV_PAR06",""    ,"","" ,""			  ,"",""  ,"","","","","","","","","","","","","","","","","","",""   ,"","","",""})
aAdd(aRegs,{cPerg,"07","Serie de?   	    ",""	,"","MV_CH7","C",3 ,0 ,0 ,"C","" ,"MV_PAR07",""    ,"","" ,""			  ,"",""  ,"","","","","","","","","","","","","","","","","","",""   ,"","","",""})
aAdd(aRegs,{cPerg,"08","Serie At้?   	    ",""	,"","MV_CH8","C",3 ,0 ,0 ,"C","" ,"MV_PAR08",""    ,"","" ,""			  ,"",""  ,"","","","","","","","","","","","","","","","","","",""   ,"","","",""})


For i:= 1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:= 1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next j
		MsUnlock()
	Endif
Next i

RETURN