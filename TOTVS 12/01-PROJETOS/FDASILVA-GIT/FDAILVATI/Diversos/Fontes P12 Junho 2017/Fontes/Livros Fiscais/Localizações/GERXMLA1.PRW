#INCLUDE "Protheus.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LFeqXMLan1 ³ Autor ³Nilton (Onsten)       ³ Data ³ 15.07.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrai arquivo de trabalho (NF entrada) para uso no INI de   ³±±
±±³          ³geração de arq. magneticos (XML) com impostos IVA, ICE, IR e ³±±
±±³          ³ Retenção de IVA e AIR	GERXMLA1                           ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³LuisEnríquez³13/01/17³SERINN001-934³-Se realiza merge para agregar cam- ³±±
±±³            ³        ³             ³ bios de creación de tablas tempo-  ³±±
±±³            ³        ³             ³ rales CTREE.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
*/

Function LFeqXMLan1 (cDtIni, cDtfim)

Local aCampos	:= {}
Local aCpLivr	:= {}
Local aPosLiv	:= {}  
Local nLop		:= 0              
Local nCont		:= 0  
Local aEspecie  := {}  
Local cEspecie	:= ""
Local cTpNF 
Local nVal
Local cCdSust 
Local cChave
Local cKey	
Local aAIR := {} 
local cDt
local oTmpTable := Nil
local aOrdem := {}

dbSelectArea("SFB")
dbSetOrder(1)
dbgotop()
dBSeek(xFilial("SFB"),.T.)
While SFB->(!EOF()) 
	aadd(aPosLiv,{SFB->FB_CODIGO,SFB->FB_CPOLVRO})
	SFB->(dbSkip())	
endDo

// 1=NF;2=NCI;3=NDI;4=NCP;5=NDP    (SFP)
aadd(aespecie, {"NF ","1"})
aadd(aespecie, {"NCI","2"})
aadd(aespecie, {"NDI","3"})
aadd(aespecie, {"NCP","4"})
aadd(aespecie, {"NDP","5"}) 
aadd(aespecie, {"RIR","6"})
aadd(aespecie, {"ICE","7"})
aadd(aespecie, {"IVA","8"})
                                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação do arquivo de trabalho
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
AADD(aCampos,{"FILIAL"  ,"C",002,0})   
AADD(aCampos,{"CLIEFOR" ,"C",015,0})   
AADD(aCampos,{"NFISCAL" ,"C",015,0})   
AADD(aCampos,{"SERIE"	,"C",005,0})   
AADD(aCampos,{"ESPECIE"	,"C",005,0})   
AADD(aCampos,{"CDSUSTEN","C",002,0})   
AADD(aCampos,{"TPLDPROV","C",002,0})   
AADD(aCampos,{"IDPROV"	,"C",013,0})   
AADD(aCampos,{"TPCOMPRO","C",002,0})   
AADD(aCampos,{"DTFECH"  ,"C",010,0})   
AADD(aCampos,{"ESTABEL"	,"C",003,0})   
AADD(aCampos,{"PTEMIS"	,"C",003,0})   
AADD(aCampos,{"SEQUENC"	,"C",009,0})   
AADD(aCampos,{"DTEMISS" ,"C",010,0})   
AADD(aCampos,{"AUTORIZ"	,"C",010,0})   
AADD(aCampos,{"BASNOGRV","N",013,2})   
AADD(aCampos,{"BASIMPON","N",013,2})   
AADD(aCampos,{"BASIMPGR","N",013,2})   
AADD(aCampos,{"TOTALICE","N",013,2})  
AADD(aCampos,{"TOTALIVA","N",013,2})   
AADD(aCampos,{"VLRETBEN","N",013,2})  
AADD(aCampos,{"VLRETSRV","N",013,2})  
AADD(aCampos,{"RETIVA100","N",013,2})  
AADD(aCampos,{"CDRETAIR","C",005,0})  
AADD(aCampos,{"BASRETAIR","N",013,2}) 
AADD(aCampos,{"ALQRETAIR","N",005,2}) 
AADD(aCampos,{"VALRETAIR","N",013,2}) 
AADD(aCampos,{"ESTRET1","C",003,0}) 
AADD(aCampos,{"PTEMRET1","C",003,0}) 
AADD(aCampos,{"SEQRET1","C",009,0}) 
AADD(aCampos,{"AUTRET1","C",010,0}) 
AADD(aCampos,{"DTEMRET1","D",010,0}) 
AADD(aCampos,{"ESTRET2","C",003,0}) 
AADD(aCampos,{"PTEMRET2","C",003,0}) 
AADD(aCampos,{"SEQRET2","C",009,0}) 
AADD(aCampos,{"AUTRET2","C",010,0}) 
AADD(aCampos,{"DTEMRET2","D",010,0})
AADD(aCampos,{"DOCMOD","C",002,0}) 
AADD(aCampos,{"ESTMOD","C",003,0})    
AADD(aCampos,{"PTEMMOD","C",003,0})    
AADD(aCampos,{"SEQMOD","C",009,0})    
AADD(aCampos,{"AUTMOD","C",010,0})    

oTmpTable := FWTemporaryTable():New("TRA") 
oTmpTable:SetFields( aCampos ) 
aOrdem	:=	{"FILIAL","CLIEFOR","NFISCAL","SERIE","ESPECIE","CDSUSTEN"} 
oTmpTable:AddIndex("IN1", aOrdem) 
oTmpTable:Create() 
 
cQry:=" SELECT F3.F3_FILIAL FILIAL, F3.F3_CLIEFOR CLIEFOR, F3.F3_LOJA LOJA, F3.F3_NFISCAL NFISCAL, F3.F3_SERIE SERIE, "
cQry+=" F3.F3_ESPECIE ESPECIE,  CASE WHEN FC.FC_IMPOSTO <> 'RIR' THEN 'IVA' ELSE 'RIR' END CODIMP , CASE F4.F4_ATUATF WHEN ' ' THEN 'N' ELSE F4.F4_ATUATF END ATUATF, F3.F3_EMISSAO EMISSAO "
cQry+=" FROM "+RetSqlName("SF3")+" F3,"+RetSqlName("SF4")+" F4,"+RetSqlName("SFC")+" FC,"+RetSqlName("SFB")+ " FB "
cQry+=" WHERE F3.D_E_L_E_T_='' AND F4.D_E_L_E_T_='' AND F3.F3_EMISSAO >='"+cDtIni+"' AND F3.F3_EMISSAO <= '"+cDtfim+"' AND F3.F3_TIPOMOV = 'C' "
	cQry+=" AND F3.F3_FILIAL='"+xFilial("SF3")+"' AND F4.F4_FILIAL = F3.F3_FILIAL AND F4.F4_CODIGO = F3.F3_TES "
cQry+=" AND FC.FC_TES    = F3.F3_TES AND FC.FC_SEQ = '01' AND FB.FB_CODIGO = FC.FC_IMPOSTO "  
cQry+=" GROUP BY F3.F3_FILIAL, F3.F3_CLIEFOR, F3.F3_LOJA, F3.F3_NFISCAL, F3.F3_SERIE, F3.F3_ESPECIE, CASE WHEN FC.FC_IMPOSTO <> 'RIR' THEN 'IVA' ELSE 'RIR' END , F4.F4_ATUATF, F3.F3_EMISSAO "
cQry+=" ORDER BY F3.F3_FILIAL, F3.F3_CLIEFOR, F3.F3_LOJA, F3.F3_NFISCAL, F3.F3_SERIE, F3.F3_ESPECIE, CASE WHEN FC.FC_IMPOSTO <> 'RIR' THEN 'IVA' ELSE 'RIR' END , F4.F4_ATUATF, F3.F3_EMISSAO "


ChangeQuery(cQry)
dbUseArea(.T.,'TOPCONN',TcGenQry(,,Alltrim(cQry)),'NF1',.F.,.T.)

DbSelectArea("NF1")
DBGOTOP()                                                  
While NF1->(!EOF())
        RecLock("TRA",.T.)		
		dbselectarea("SF3")
		cNpos := aposliv[aScan(aposliv,{|x| x[1] == iif(NF1->CODIMP <> "RIR","IVA","RIR")})][2]	
		If NF1->CODIMP	$ "IVA|IVC|ICE|ICC"
			TRA->CDSUSTEN	:=	"01"
			IF NF1->ATUATF	= "S"
				TRA->CDSUSTEN	:= 	"03"
			endIf			
		EndIf
		If NF1->CODIMP	= "RIR"
		    cNpos := aposliv[aScan(aposliv,{|x| x[1] == "IVA"})][2]	
			TRA->CDSUSTEN	:=	"02"
			IF NF1->ATUATF	= "S"
				TRA->CDSUSTEN	:= 	"04"                                           
			endIf			
		EndIf
		TRA->FILIAL		:=		NF1->FILIAL
		TRA->CLIEFOR    :=		NF1->CLIEFOR
		TRA->NFISCAL    :=		NF1->NFISCAL                                
		TRA->SERIE		:=		NF1->SERIE
		TRA->ESPECIE	:=      NF1->ESPECIE
		If alltrim(substr(NF1->ESPECIE,1,2)) == "NF"
			TRA->TPCOMPRO 	:= "01"
		ElseIf alltrim(substr(NF1->ESPECIE,1,2)) == "NC"
			TRA->TPCOMPRO 	:= "04"			
		ElseIf alltrim(substr(NF1->ESPECIE,1,2)) == "ND"			
			TRA->TPCOMPRO 	:= "05"				
		Else					
			TRA->TPCOMPRO	:= NF1->ESPECIE
		EndIf 
		TRA->ESTABEL            := Substr(NF1->NFISCAL,1,3)
		TRA->PTEMIS				:= Substr(NF1->NFISCAL,4,3)
		TRA->SEQUENC			:= Iif(len(Substr(NF1->NFISCAL,7,10)) > 7,substr(NF1->NFISCAL,LEN(NF1->NFISCAL) - 13,7),substr(NF1->NFISCAL,7,7))
		TRA->DTEMISS			:= dtoc(stod(NF1->EMISSAO))
   		TRA->TPLDPROV			:= "01"		
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbgotop() 
		SA2->(dbSeek(xFilial("SA2")+NF1->CLIEFOR))			
       	If alltrim(SA2->A2_TIPDOC) $ "01"
       		TRA->TPLDPROV		:= "01"
       	EndIf
       	If alltrim(SA2->A2_TIPDOC) $ "02"
       		TRA->TPLDPROV		:= "02"
       	EndIf			
       	If alltrim(SA2->A2_TIPDOC) $ "03 "
       		TRA->TPLDPROV		:= "03"
       	EndIf	
		TRA->IDPROV				:= SA2->A2_CGC 
		if SA2->A2_CGC == " " 
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbgotop() 
			SA1->(dbSeek(xFilial("SA1")+NF1->CLIEFOR))			
			TRA->IDPROV			:= SA1->A1_CGC 			
		endif	
        cDt := '  /  /  '
		dbSelectArea("SF1")
		dbSetOrder(1)
		dbgotop()
	    if SF1->(dbSeek(xFilial("SF1")+NF1->NFISCAL+padr(NF1->SERIE,3)+NF1->CLIEFOR+NF1->LOJA))			
			cDt	:= dtoc(SF1->F1_DTLANC)
		endIf
		if cDt == '  /  /  '
			dbSelectArea("SF2")
			dbSetOrder(1)
			dbgotop()
		    if SF2->(dbSeek(xFilial("SF2")+NF1->NFISCAL+padr(NF1->SERIE,3)+NF1->CLIEFOR+NF1->LOJA))			
				cDt  := dtoc(SF2->F2_DTLANC)
			endIf
		endif 
		TRA->DTFECH	:= cDt
		dbSelectArea("SFP")
		dbSetOrder(5)
		dbgotop()
		cEspecie := ascan(aEspecie,{|x| x[1] == PADR(NF1->ESPECIE,3)}) 
		SFP->(dbSeek(xFilial("SFP")+NF1->FILIAL+PADR(NF1->SERIE,3)+iIf (cEspecie > 0, aespecie[cEspecie][2] ," ")))
		IF SFP->FP_ATIVO = '1' .AND. stod(NF1->EMISSAO) <= SFP->FP_DTAVAL
			If VAL(NF1->NFISCAL)	>= 	VAL(SFP->FP_NUMINI)	.AND. VAL(NF1->NFISCAL)	<=	VAL(SFP->FP_NUMFIM) 
				TRA->AUTORIZ        := SFP->FP_NUMAUT
			EndIf    
		EndIf
		TRA->CDRETAIR   := "303"
		TRA->ALQRETAIR  := 8.00
		TRA->ESTRET1	:= "000"
		TRA->PTEMRET1   := "000"
		TRA->SEQRET1    := "0"
		TRA->AUTRET1	:= "000"
		TRA->ESTRET2	:= "000"
		TRA->PTEMRET2   := "000"
		TRA->SEQRET2    := "0"
		TRA->AUTRET2	:= "000"
		TRA->DTEMRET2   := stod("00000000")
		TRA->DOCMOD     := "0"
		TRA->ESTMOD    	:= "000"
		TRA->PTEMMOD	:= "000"
		TRA->SEQMOD     := "0"
		TRA->AUTMOD     := "000"

        dbselectarea("SF3")
		dbsetorder(4)
		dbgotop()
		SF3->(dbseek(xFilial("SF3")+NF1->CLIEFOR+NF1->LOJA+NF1->NFISCAL+NF1->SERIE))
		While SF3->(!EOF()) .AND. SF3->F3_FILIAL  = xFilial("SF3") .AND. SF3->F3_CLIEFOR = NF1->CLIEFOR  ; 
		                    .AND. SF3->F3_LOJA    = NF1->LOJA      .AND. SF3->F3_NFISCAL = NF1->NFISCAL  ;
		                    .AND. SF3->F3_SERIE	  = NF1->SERIE

			aCpLivr := TesImpInf(SF3->F3_TES)
			cNpos := aposliv[aScan(aposliv,{|x| x[1] == aCpLivr[1][1]})][2]	

			cTpNF := Iif (aCpLivr[1][1] <> "RIR","IVA","RIR")
			if cTpNF = NF1->CODIMP
				if cTpnf = "IVA" 
		            dbselectarea("SF3")     
					if substr(aCpLivr[1][1],1,1) = "I" 
						If SF3->F3_EXENTAS	> 0
							TRA->BASNOGRV   += fieldget(fieldpos('F3_BASIMP'+alltrim(cNpos))) 
						endif
						If substr(aCpLivr[1][1],1,2)	= "IV"				
							If fieldget(fieldpos('F3_BASIMP'+alltrim(cNpos))) > 0
								if fieldget(fieldpos('F3_ALQIMP'+alltrim(cNpos))) = 0
									TRA->BASIMPON += 	fieldget(fieldpos('F3_BASIMP'+alltrim(cNpos))) 
								endIf
								if fieldget(fieldpos('F3_ALQIMP'+alltrim(cNpos))) <> 0
									TRA->BASIMPGR += 	fieldget(fieldpos('F3_BASIMP'+alltrim(cNpos))) 
								endIf							
								TRA->TOTALIVA 		  +=    fieldget(fieldpos('F3_VALIMP'+alltrim(cNpos)))
							endIf						
						endIf
						If substr(aCpLivr[1][1],1,2)	= "IC"				
						    TRA->TOTALICE 		  += 	fieldget(fieldpos('F3_VALIMP'+alltrim(cNpos))) 			
						endIf
					endIf
					if len(aCpLivr) > 1
						If aCpLivr[2][1] = "RV2"				
							cNpos := aposliv[aScan(aposliv,{|x| x[1] == aCpLivr[2][1]})][2]
						    TRA->RETIVA100 			  += 	fieldget(fieldpos('F3_VALIMP'+alltrim(cNpos))) 
						EndIf
					EndIf
					dbselectarea("SF1")
					dbsetorder(1)
					dbgotop()
					SF1->(Dbseek(xFilial("SF1")+SF3->F3_NFISCAL+SF3->F3_SERIE+SF3->F3_CLIEFOR+SF3->F3_LOJA))			
		
					dbSelectArea("SD1")
					dbSetOrder(1)
					dbgotop()
					SD1->(dbseek(xFilial("SD1")+SF3->F3_NFISCAL+SF3->F3_SERIE+SF3->F3_CLIEFOR+SF3->F3_LOJA))
					While SD1->(!EOF()) .AND. SD1->D1_FILIAL = xFilial("SD1") .AND. SD1->D1_DOC = SF3->F3_NFISCAL .AND. SD1->D1_SERIE = SF3->F3_SERIE ;
										.AND. SD1->D1_FORNECE = SF3->F3_CLIEFOR .AND. SD1->D1_LOJA = SF3->F3_LOJA
						dbSelectArea("SB1")
						dbSetOrder(4)
					
						SB1->(dbSeek(xFilial("SB1")+SD1->D1_COD))								
		
						IF SB1->B1_TPCLAS = "B"
							cNpos := aposliv[aScan(aposliv,{|x| x[1] == 'RV0'})][2]	
							nval := fieldget(fieldpos('D1_VALIMP'+alltrim(cNpos))) 
							If SF1->F1_TXMOEDA <> "1"					
		                        TRA->VLRETBEN += xMoeda(nval, SF1->F1_MOEDA,"1",f1_emissao,5,SF1->F1_TXMOEDA)
							endIf
						End
						If SB1->B1_TPCLAS = "S"
							cNpos := aposliv[aScan(aposliv,{|x| x[1] == 'RV1'})][2]	
							nval := fieldget(fieldpos('D1_VALIMP'+alltrim(cNpos))) 	
							If SF1->F1_TXMOEDA <> "1"					
		                        TRA->VLRETSER += xMoeda(nval, SF1->F1_MOEDA,"1",f1_emissao,5,SF1->F1_TXMOEDA)
							endIf
						End
						SD1->(dbSkip())
					endDo
				endIF
	       	    if cTpnf = "RIR"
					aAIR:={}			
					dbSelectArea("SFE")
					dbSetOrder(4)
					dbgotop()
					SFE->(dbSeek(xFilial("SFE")+NF1->CLIEFOR+NF1->LOJA+NF1->NFISCAL+NF1->SERIE))
					While SFE->(!EOF()) .AND. SFE->FE_FILIAL  = xFilial("SFE") .AND. SFE->FE_FORNECE = NF1->CLIEFOR  ; 
			    	                    .AND. SFE->FE_LOJA    = NF1->LOJA      .AND. SFE->FE_NFISCAL = NF1->NFISCAL  ;
	         		                    .AND. PADR(SFE->FE_SERIE,3)	  = NF1->SERIE
						iF SFE->FE_TIPO	= 	"R"
							nLop := ascan(aAIR,{|x| x[1] == SFE->FE_CONCEPT})				
			    	        if nLop == 0
				    			aadd(aAIR,{SFE->FE_CONCEPT,SFE->FE_VALBASE,SFE->FE_ALIQ,SFE->FE_RETENC,SFE->FE_NROCERT,SFE->FE_NUMAUT,SFE->FE_EMISSAO})
							Else	
						        aAIR[nLop][2] += aAIR[nLop][2] + SFE->FE_VALBASE
						        aAIR[nLop][4] += aAIR[nLop][4] + SFE->FE_RETENC		
							endIf		         
						EndIf 			
						SFE->(dbskip())
					enddo 
					for ncont := 1 to len(aAir)
						TRA->CDRETAIR   :=  aAir[ncont][1]
						TRA->BASRETAIR  := 	aAir[ncont][2]
						TRA->ALQRETAIR  := 	aAir[ncont][3]
						TRA->VALRETAIR  := 	aAir[ncont][4]
				    next ncont					
				endif
			endIf
			SF3->(dbSkip())
		endDo  
		dbSelectArea("SFE")
		dbSetOrder(4)
		dbgotop()
		SFE->(dbSeek(xFilial("SFE")+NF1->CLIEFOR+NF1->LOJA+NF1->NFISCAL+NF1->SERIE))
		While SFE->(!EOF()) .AND. SFE->FE_FILIAL  = xFilial("SFE") .AND. SFE->FE_FORNECE = NF1->CLIEFOR  ; 
    	                    .AND. SFE->FE_LOJA    = NF1->LOJA      .AND. SFE->FE_NFISCAL = NF1->NFISCAL  ;
   		                    .AND. SFE->FE_SERIE	  = NF1->SERIE
			iF SFE->FE_TIPO	=  substr(cTpNF,1,1)
				TRA->ESTRET1	:=  substr(SFE->FE_NROCERT,1,3)
				TRA->PTEMRET1   :=  substr(SFE->FE_NROCERT,4,3)
				TRA->SEQRET1    :=  substr(SFE->FE_NROCERT,7,7)
				TRA->AUTRET1	:=  SFE->FE_NUMAUT
				TRA->DTEMRET1	:=	SFE->FE_EMISSAO
				TRA->DOCMOD     := Iif (SFE->FE_ESPECIE $ "NCP|NCI","23","0")
				if TRA->DOCMOD = "0"
					TRA->DOCMOD 	:= Iif(SFE->FE_ESPECIE $ "NDP|NDI","24","0")
    			endif
				TRA->ESTMOD    	:= Iif (SFE->FE_ESPECIE $ "NCP|NCI|NDP|NDI",substr(SFE->FE_NROCERT,1,3),"000")
				TRA->PTEMMOD	:= Iif (SFE->FE_ESPECIE $ "NCP|NCI|NDP|NDI",substr(SFE->FE_NROCERT,4,3),"000")
				TRA->SEQMOD     := Iif (SFE->FE_ESPECIE $ "NCP|NCI|NDP|NDI",substr(SFE->FE_NROCERT,7,7),"0")
				TRA->AUTMOD     := Iif (SFE->FE_ESPECIE $ "NCP|NCI|NDP|NDI",TRA->AUTRET1,"000") 
			endif
			SFE->(dbskip())	
		enddo	
		TRA->ESTRET2	:= "000"
		TRA->PTEMRET2   := "000"
		TRA->SEQRET2    := "0"
		TRA->AUTRET2	:= "000"
		TRA->DTEMRET2   := stod("00000000")
		msunlock()
		NF1->(dbskip())	
endDo
dbclosearea() 

return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LFeqXMLanV   ³ Autor ³Nilton (Onsten)     ³ Data ³ 15.07.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrai arquivo de trabalho (NF Saidas) para uso no INI de    ³±±
±±³          ³geração de arq. magneticos (XML) com impostos IVA, ICE, IR e ³±±
±±³          ³ Retenção de IVA 									   		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
*/

Function LFeqXMLanV (cDtIni, cDtfim)

Local aCampos	:= {}
Local aCpLivr	:= {}
Local aPosLiv	:= {}
Local cQbFIL, cQbCLI, cQbLOJA , cQbSERIE , cQbESP  // controle de quebra de acumulado
local oTmpTable := Nil
local aOrdem := {}

dbSelectArea("SFB")
dbSetOrder(1)
dbgotop()
dBSeek(xFilial("SFB"),.T.)
While SFB->(!EOF()) 
	aadd(aPosLiv,{SFB->FB_CODIGO,SFB->FB_CPOLVRO})
	SFB->(dbSkip())	
endDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação do arquivo de trabalho
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos,{"CLIEFOR"	,"C",006,0})
AADD(aCampos,{"ESPECIE"	,"C",002,0})
AADD(aCampos,{"CODESP"	,"C",002,0})
AADD(aCampos,{"CDCGC"	,"C",015,0})
AADD(aCampos,{"TIPDOC"  ,"C",002,0})
AADD(aCampos,{"QTDNF"	,"N",005,0})
AADD(aCampos,{"EXENTAS"	,"N",013,2})
AADD(aCampos,{"ALQZERO"	,"N",013,2})
AADD(aCampos,{"ALQNOZER","N",013,2})
AADD(aCampos,{"VALIMP"	,"N",013,2})
AADD(aCampos,{"IVARET"	,"N",013,2})
AADD(aCampos,{"VALIRR"	,"N",013,2})

oTmpTable := FWTemporaryTable():New("TRB") 
oTmpTable:SetFields( aCampos ) 
aOrdem	:=	{"CLIEFOR","ESPECIE"} 
oTmpTable:AddIndex("IN1", aOrdem) 
oTmpTable:Create() 

DbSelectArea("TRB")

cQry:=" SELECT F3.F3_FILIAL FILIAL, F3.F3_CLIEFOR CLIEFOR, F3.F3_LOJA LOJA, F3.F3_NFISCAL NFISCAL, F3.F3_SERIE SERIE, F3.F3_ESPECIE ESPECIE , "
cQry+=" SUM(1) QTDNF , SUM(F3_EXENTAS) EXENTAS, SUM( CASE F3.F3_ALQIMP"+alltrim(aposliv[aScan(aposliv,{|x| x[1] == 'IVA'})][2])+" WHEN 0 THEN "
cQry+=" F3_BASIMP"+alltrim(aposliv[aScan(aposliv,{|x| x[1] == 'IVA'})][2])+" ELSE 0 END) ALQZERO, "
cQry+=" SUM( CASE F3_ALQIMP"+alltrim(aposliv[aScan(aposliv,{|x| x[1] == 'IVA'})][2])+" WHEN 0 THEN 0 ELSE 
cQry+=" F3_BASIMP"+alltrim(aposliv[aScan(aposliv,{|x| x[1] == 'IVA'})][2])+" END) ALQNOZER , "
cQry+=" SUM(F3_VALIMP"+alltrim(aposliv[aScan(aposliv,{|x| x[1] == 'IVA'})][2])+") VALIMP, 
cQry+=" SUM(F3_VALIMP"+alltrim(aposliv[aScan(aposliv,{|x| x[1] == 'RV0'})][2])+"+ "
cQry+=" F3_VALIMP"+alltrim(aposliv[aScan(aposliv,{|x| x[1] == 'RV1'})][2])+"+ "
cQry+=" F3_VALIMP"+alltrim(aposliv[aScan(aposliv,{|x| x[1] == 'RV2'})][2])+") IVARET, "
cQry+=" SUM(F3_VALIMP"+alltrim(aposliv[aScan(aposliv,{|x| x[1] == 'RIR'})][2])+") VALIRR "
cQry+=" FROM "+RetSqlName("SF3")+" F3 WHERE F3_EMISSAO >= '"+cDtIni+"' AND F3_EMISSAO <= '"+cDtfim+"' AND F3_TIPOMOV = 'V' AND F3.D_E_L_E_T_ = ' '"
cQry+=" GROUP BY F3.F3_FILIAL , F3.F3_CLIEFOR , F3.F3_LOJA , F3.F3_NFISCAL , F3.F3_SERIE , F3.F3_ESPECIE "
cQry+=" ORDER BY F3.F3_FILIAL , F3.F3_CLIEFOR , F3.F3_LOJA , F3.F3_NFISCAL , F3.F3_SERIE , F3.F3_ESPECIE "


ChangeQuery(cQry)
dbUseArea(.T.,'TOPCONN',TcGenQry(,,Alltrim(cQry)),'NFV',.F.,.T.)

AADD(aCampos,{"TIPDOC"  ,"C",002,0})
AADD(aCampos,{"CDCGC"	,"C",015,0})
AADD(aCampos,{"ESPECIE"	,"C",002,0})
AADD(aCampos,{"QTDNF"	,"N",005,0})
AADD(aCampos,{"EXENTAS"	,"N",013,2})
AADD(aCampos,{"ALQZERO"	,"N",013,2})
AADD(aCampos,{"ALQNOZER","N",013,2})
AADD(aCampos,{"VALIMP"	,"N",013,2})
AADD(aCampos,{"IVARET"	,"N",013,2})
AADD(aCampos,{"VALIRR"	,"N",013,2})

cCliefor := ' '
DbSelectArea("NFV")
DBGOTOP()                                                  
While NFV->(!EOF())
        if NFV->FILIAL <> cQbFIL .OR. NFV->CLIEFOR <> cQbCLI .OR. NFV->LOJA <> cQbLOJA .OR. NFV->SERIE <> cQbSERIE .OR. NFV->ESPECIE <> cQbESP
			If cQbCLI <> ' '
			   msunlock()
            endIf
			RecLock("TRB",.T.)
			cQbFIL     	:= NFV->FILIAL
			cQbCLI    	:= NFV->CLIEFOR 
			cQbLOJA 	:= NFV->LOJA
			cQbSERIE	:= NFV->SERIE
			cQbESP		:= NFV->ESPECIE
			dbSelectArea("SA1")
			dbSetOrder(1)
			dBSeek(xFilial("SA1")+NFV->CLIEFOR+NFV->LOJA)
			If 		SA1->A1_TIPDOC	== '03'  	// RUC
				TRB->TIPDOC	:=	'04'
			ElseIf  SA1->A1_TIPDOC $ '01|08'   // DOCUMENTO NACIONAL DE IDENTIFICAÇÃO OU DOCUMENTO PROVISÓRIO DE IDENTIDADE 
				TRB->TIPDOC := 	'05'		// ATENÇÃO PARA ESPECIE "NV" LOGO ABAIXO QUE PODE SER INFORMADO RG NA SF2
			ElseIf	SA1->A1_TIPDOC $ '04|07'	// CADERNETA DE ESTRANGEIRO OU PASSAPORTE
				TRB->TIPDOC :=	'06'				
			Else
				TRB->TIPDOC :=  '07'
			EndIf				
			TRB->CDCGC			:= SA1->A1_CGC
			If substr(NFV->ESPECIE,1,2) == "NF"
				TRB->ESPECIE 	:= "01"
			ElseIf substr(NFV->ESPECIE,1,2) == "NC"
				TRB->ESPECIE 	:= "04"			
			ElseIf substr(NFV->ESPECIE,1,2) == "ND"			
				TRB->ESPECIE 	:= "05"				
			ElseIF NFV->ESPECIE ==	"NV"
				dbselectarea("SF2")
				dbsetorder(1)
				dbgotop()
				SF2->(dbseek,xfilial("SF2")+NFV->CLIEFOR+NFV->LOJA+NFV->NFISCAL+NFV->SERIE)
				If SF2->F2_RG <> ' '
					TRB->CDCGC	:=	SF2->F2_RG
					TRB->TIPDOC :=  '05'
				Else
				    If SA1->A1_CGC = ' '
				    	TRB->CDCGC	= '9999999999999'
				    	TRB->TIPDOC = '07'
				    endIf				
				endIf
			EndIf 
		endif			
	    TRB->QTDNF			+= NFV->QTDNF
	    TRB->EXENTAS		+= NFV->EXENTAS
		TRB->ALQZERO		+= NFV->ALQZERO
		TRB->ALQNOZER		+= NFV->ALQNOZER
		TRB->VALIMP			+= NFV->VALIMP
		TRB->IVARET			+= NFV->IVARET
		TRB->VALIRR			+= NFV->VALIRR
		NFV->(dbSkip())
EndDo
If cQbCLI <> ' '
   msunlock()
endIf
		      
dbclosearea()

return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LFeqXMLcan   ³ Autor ³Nilton (Onsten)     ³ Data ³ 15.07.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrai arquivo de trabalho (nf Canceladas) para uso no INI de³±±
±±³          ³geração de arq. magneticos (XML) 					   		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
*/

Function LFeqXMLcan (cDtIni, cDtfim)

Local aCampos	:= {}
Local aCpLivr	:= {}
Local aPosLiv	:= {}      
Local aespecie	:= {}
Local aNf		:= {}
Local cFlag		:= ""
Local cNfiscal 
Local nCont
local oTmpTable := Nil
local aOrdem := {}

aadd(aespecie, {"NF ","1"})
aadd(aespecie, {"NCI","2"})
aadd(aespecie, {"NDI","3"})
aadd(aespecie, {"NCP","4"})
aadd(aespecie, {"NDP","5"}) 
aadd(aespecie, {"RIR","6"})
aadd(aespecie, {"ICE","7"})
aadd(aespecie, {"IVA","8"})

AADD(aCampos,{"TIPDOC"  ,"C",002,0})
AADD(aCampos,{"ESTAB"	,"C",003,0})
AADD(aCampos,{"PTEMIS"	,"C",003,0})
AADD(aCampos,{"SEQINI"	,"C",009,0})
AADD(aCampos,{"SEQFIM"	,"C",009,0})
AADD(aCampos,{"AUTORIZ"	,"C",010,0})

oTmpTable := FWTemporaryTable():New("TRC") 
oTmpTable:SetFields( aCampos )
aOrdem	:=	{"TIPDOC","ESTAB","PTEMIS"} 
oTmpTable:AddIndex("IN1", aOrdem) 
oTmpTable:Create()
	 
DbSelectArea("TRC")


cQry:=" SELECT F3.F3_FILIAL FILIAL, F3.F3_CLIEFOR CLIEFOR, F3.F3_LOJA LOJA, F3.F3_NFISCAL NFISCAL, F3.F3_SERIE SERIE, F3.F3_ESPECIE ESPECIE "
cQry+=" FROM "+RetSqlName("SF3")+" F3 WHERE D_E_L_E_T_ = '*' AND F3_DTCANC >= '"+cDtini+"' AND F3_DTCANC <= '"+cDtfim+"'" 
cQry+=" GROUP BY F3.F3_FILIAL , F3.F3_CLIEFOR , F3.F3_LOJA , F3.F3_NFISCAL , F3.F3_ESPECIE, F3.F3_SERIE  "
cQry+=" ORDER BY F3.F3_FILIAL , F3.F3_CLIEFOR , F3.F3_LOJA , F3.F3_NFISCAL , F3.F3_ESPECIE, F3.F3_SERIE  "

ChangeQuery(cQry)
dbUseArea(.T.,'TOPCONN',TcGenQry(,,Alltrim(cQry)),'NFC',.F.,.T.)


DbSelectArea("NFC")
DBGOTOP()                                                  
While NFC->(!EOF())
		cFlag := ""		
		for nCont = 1 to len(aNf)
			if NFC->FILIAL = aNf[nCont][1] .AND. NFC->CLIEFOR = aNf[nCont][2] .AND. NFC->LOJA = aNf[nCont][3] .AND. substr(NFC->NFISCAL,1,3) = aNf[nCont][4] ;
			   .AND. substr(NFC->NFISCAL,3,3) = aNf[nCont][4] .AND. substr(NFC->NFISCAL,7,7) - 1 = aNf[nCont][6]
			   aNf[nCont][6] := substr(NFC->NFISCAL,7,7)
			   cFlag := "1"
			endIf
		next nCont
		if cFlag = ""
			aadd(aNf, {NFC->FILIAL,NFC->CLIEFOR,NFC->LOJA,substr(NFC->NFISCAL,1,3),substr(NFC->NFISCAL,4,3),substr(NFC->NFISCAL,7,7),substr(NFC->NFISCAL,7,7),NFC->SERIE,NFC->ESPECIE})
		endIf
		NFC->(DBSKIP())
endDo

for nCont = 1 to len(aNf)
    RecLock("TRC",.T.)
	If alltrim(substr(aNf[nCont][9],1,2)) == "NF"
		TRC->TIPDOC 	:= "01"
	ElseIf alltrim(substr(aNf[nCont][9],1,2)) == "NC"
		TRC->TIPDOC 	:= "04"			
	ElseIf alltrim(substr(aNf[nCont][9],1,2)) == "ND"			
		TRC->TIPDOC 	:= "05"				
	Else
		TRC->TIPDOC 	:= "07"
	EndIf
	TRC->ESTAB		:=	aNf[nCont][4]
	TRC->PTEMIS		:=	aNf[nCont][5]
	TRC->SEQINI  	:=	aNf[nCont][6]
	TRC->SEQFIM  	:=	aNf[nCont][7]
	cNfiscal		:= aNf[nCont][4]+aNf[nCont][5]+aNf[nCont][6]
	dbSelectArea("SFP")
	dbSetOrder(5)
	cEspecie := ascan(aEspecie,{|x| x[1] == PADR(aNf[nCont][9],3)})  
	SFP->(dbSeek(xFilial("SFP")+aNf[nCont][1]+PADR(aNf[nCont][8],3)+iIf (cespecie > 0,aespecie[cEspecie][2]," ")))
	If VAL(cNfiscal)	>= 	VAL(SFP->FP_NUMINI)	.AND. VAL(cNfiscal)	<=	VAL(SFP->FP_NUMFIM) 
		TRC->AUTORIZ        := SFP->FP_NUMAUT
	EndIf 
	MsUnlock()
next nCont

dbclosearea()     

TRelAN1()

return       



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TRelAN1  ºAutor  ³ Nilton MK          º Data ³  02/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio para conferencia dos dados para devolução de IVA  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                 Equador                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TRelAN1()

	Local oReport

	If TRepInUse()
		oReport := TRelAN1DeF()
		oReport:PrintDialog()	
	EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TRelAN1DeF	ºAutor  ³ Nilton MK          º Data ³  02/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³               DEFINE O RELATORIO                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³              Livro fiscal de entrada                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TRelAN1DeF()

	Local oReport
	Local oSection1
//	Local oSection2

	oReport := TReport():New("TRelIR","Anexo 1 Transaccional",,{|oReport| PrTRepAN1(oReport)},"Anexo Devolução de IVA")

	oReport:SetLandScape(.T.)


	//SECAO1 - Detalhe Das notas de compras
	oSection1 := TRSection():New(oReport,"Detalle Compras",{"TRA"})	
	TRCell():New(oSection1,"codsustento"    	,,,,25,.F.)
	TRCell():New(oSection1,"TpIdProv"       	,,,,25,.F.)
	TRCell():New(oSection1,"IdProv"   			,,,,25,.F.)
	TRCell():New(oSection1,"TipoComprobante"	,,,,25,.F.)
	TRCell():New(oSection1,"FechaRegist"    	,,,,25,.F.)
	TRCell():New(oSection1,"Estab"          	,,,,25,.F.)	
	TRCell():New(oSection1,"PtoEmi"         	,,,,25,.F.)	
	TRCell():New(oSection1,"Sec"     			,,,,25,.F.)
	TRCell():New(oSection1,"Emision"  			,,,,25,.F.)	
	TRCell():New(oSection1,"Autorizacion"   	,,,,25,.F.)	
	TRCell():New(oSection1,"BaseImponibleIVA"	,,,,25,.F.)	
	TRCell():New(oSection1,"BaseAliqZero"  		,,,,25,.F.)	
	TRCell():New(oSection1,"BaseAliqNOZer" 		,,,,25,.F.)	
	TRCell():New(oSection1,"MontoICE"	   		,,,,25,.F.)	
	TRCell():New(oSection1,"MontoIVA"	   		,,,,25,.F.)	
	TRCell():New(oSection1,"RetIVABienes"   	,,,,25,.F.)	
	TRCell():New(oSection1,"RetIVAServicios"   	,,,,25,.F.)	
	TRCell():New(oSection1,"RetIVA100%"   		,,,,25,.F.)	
	TRCell():New(oSection1,"conceptAIR"   		,,,,25,.F.)	
	TRCell():New(oSection1,"BaseImpAIR"   		,,,,25,.F.)		
	TRCell():New(oSection1,"AliqImpAIR"   		,,,,25,.F.)		
	TRCell():New(oSection1,"ValRetAir"   		,,,,25,.F.)		
	TRCell():New(oSection1,"Estabelec"   		,,,,25,.F.)		
	TRCell():New(oSection1,"PuntoEmis"   		,,,,25,.F.)		
	TRCell():New(oSection1,"Secuencia"   		,,,,25,.F.)		
	TRCell():New(oSection1,"Autorizacion"   	,,,,25,.F.)		
	TRCell():New(oSection1,"FechaEmisCERT"   	,,,,25,.F.)		
	TRCell():New(oSection1,"DocModific"   		,,,,25,.F.)		
	TRCell():New(oSection1,"EstabDOC"   		,,,,25,.F.)		
	TRCell():New(oSection1,"PuntoDOC"   		,,,,25,.F.)		
	TRCell():New(oSection1,"SecDOC"   			,,,,25,.F.)		
	TRCell():New(oSection1,"AutorDOC"   		,,,,25,.F.)	 

	//Detales das notas de vendas
	oSection2 := TRSection():New(oReport,"Detalhe Vendas",{"TRB"})	
	TRCell():New(oSection2,"Tp Id Cliente"  ,,,,25,.F.)	
	TRCell():New(oSection2,"Id Cliente"  	,,,,25,.F.)	
	TRCell():New(oSection2,"Tipo Comprov."  ,,,,25,.F.)	
	TRCell():New(oSection2,"Nr.Comprov."	,,,,25,.F.)
	TRCell():New(oSection2,"Base No Obj.IVA",,,,25,.F.)
	TRCell():New(oSection2,"Base Aliq 0 "   ,,,,25,.F.)	
	TRCell():New(oSection2,"Base Aliq > 0"  ,,,,25,.F.)	
	TRCell():New(oSection2,"Monto IVA"		,,,,25,.F.)	
	TRCell():New(oSection2,"Valor Ret IVA"  ,,,,25,.F.)	
	TRCell():New(oSection2,"Val. IR Retido" ,,,,25,.F.)	

	//Detales das notas canceladas
	oSection3 := TRSection():New(oReport,"Detalhe Anulados",{"TRC"})	
	TRCell():New(oSection3,"Tp Comprov"	,,,,25,.F.)	
	TRCell():New(oSection3,"Establec"  	,,,,25,.F.)	
	TRCell():New(oSection3,"Punto Emis" ,,,,25,.F.)	
	TRCell():New(oSection3,"Seq. Inic."	,,,,25,.F.)
	TRCell():New(oSection3,"Seq. Final"	,,,,25,.F.)
	TRCell():New(oSection3,"Autoriz"   	,,,,25,.F.)	

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrTRepAN1ºAutor ³Nilton  SServices   º Data ³  26/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Relatorio de conferencia de apoio a geração de XML ao DIMMº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Funcao oReport                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrTRepAN1(oReport)

	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(2)	
	Local oSection3 := oReport:Section(3)	
		
	oReport:PrintText('Relação de Notas para conferencia XML para anexo 1 (Transaccional) - Compras',(oReport:Row()),700,CLR_RED)
    oReport:IncRow(050)
	oReport:PrintText("Ruc do contribuinte : "+SM0->M0_CGC,(oReport:Row()),700,CLR_RED)
    oReport:IncRow(050)
	oReport:PrintText("Ano Declaracao : "+Substr(dTOs(MV_PAR01),1,4),(oReport:Row()),700,CLR_RED)
    oReport:IncRow(050)
	oReport:PrintText("Mes Declaracao : "+Substr(dTOs(MV_PAR01),5,2),(oReport:Row()),700,CLR_RED)	
    oReport:IncRow(100)
	oReport:PrintText('COMPRAS',(oReport:Row()),700,CLR_RED)
    oReport:IncRow(100)
      
	TRA->(dbGoTop())
	While TRA->(!EOF())		
		oReport:SetMeter(RecCount())	

		oSection1:Init() 	

		oReport:Section(1):Cell("codsustento"  		)	:SetBlock({|| TRA->CDSUSTEN})   	
		oReport:Section(1):Cell("TpIdProv"     		)	:SetBlock({|| TRA->TPLDPROV})   
		oReport:Section(1):Cell("IdProv"       		)	:SetBlock({|| TRA->IDPROV})   
		oReport:Section(1):Cell("TipoComprobante"	)	:SetBlock({|| TRA->TPCOMPRO})   
		oReport:Section(1):Cell("FechaRegist"  		)	:SetBlock({|| TRA->DTFECH}) 
		oReport:Section(1):Cell("Estab"        		)	:SetBlock({|| TRA->ESTABEL})  
		oReport:Section(1):Cell("PtoEmi"       		)	:SetBlock({|| TRA->PTEMIS  })  
		oReport:Section(1):Cell("Sec"          		)	:SetBlock({|| TRA->SEQUENC })  
		oReport:Section(1):Cell("Emision"	   		)	:SetBlock({|| TRA->DTEMISS })  
		oReport:Section(1):Cell("Autorizacion" 		)	:SetBlock({|| TRA->AUTORIZ })  
		oReport:Section(1):Cell("BaseImponibleIVA"	)	:SetBlock({|| TRA->BASNOGRV})  		
		oReport:Section(1):Cell("BaseAliqZero"    	)	:SetBlock({|| TRA->BASIMPON})  		
		oReport:Section(1):Cell("BaseAliqNOZer"		)	:SetBlock({|| TRA->BASIMPGR})  		
		oReport:Section(1):Cell("MontoICE"	   		)	:SetBlock({|| TRA->TOTALICE})  		
		oReport:Section(1):Cell("MontoIVA"	   		)	:SetBlock({|| TRA->TOTALIVA})  		
		oReport:Section(1):Cell("RetIVABienes"   	)	:SetBlock({|| TRA->VLRETBEN})  		
		oReport:Section(1):Cell("RetIVAServicios"   )	:SetBlock({|| TRA->VLRETSRV})  		
		oReport:Section(1):Cell("RetIVA100%"   		)	:SetBlock({|| TRA->RETIVA100})  		
		oReport:Section(1):Cell("conceptAIR"   		)	:SetBlock({|| TRA->CDRETAIR})  		
		oReport:Section(1):Cell("BaseImpAIR"   		)	:SetBlock({|| TRA->BASRETAIR})  			
		oReport:Section(1):Cell("AliqImpAIR"   		)	:SetBlock({|| TRA->ALQRETAIR})  				
		oReport:Section(1):Cell("ValRetAir"   		)	:SetBlock({|| TRA->VALRETAIR})  			
		oReport:Section(1):Cell("Estabelec"   		)	:SetBlock({|| TRA->ESTRET1})  				
		oReport:Section(1):Cell("PuntoEmis"   		)	:SetBlock({|| TRA->PTEMRET1})  			
		oReport:Section(1):Cell("Secuencia"   		)	:SetBlock({|| TRA->SEQRET1})  		
		oReport:Section(1):Cell("Autorizacion"   	)	:SetBlock({|| TRA->AUTRET1})  			
		oReport:Section(1):Cell("FechaEmisCERT"   	)	:SetBlock({|| TRA->DTEMRET1})  				
		oReport:Section(1):Cell("DocModific"   		)	:SetBlock({|| TRA->DOCMOD})  				
		oReport:Section(1):Cell("EstabDOC"   		)	:SetBlock({|| TRA->ESTMOD})  			
		oReport:Section(1):Cell("PuntoDOC"   		)	:SetBlock({|| TRA->PTEMMOD})  		
		oReport:Section(1):Cell("SecDOC"   			)	:SetBlock({|| TRA->SEQMOD})  		
		oReport:Section(1):Cell("AutorDOC"   		)	:SetBlock({|| TRA->AUTMOD})  			
			
		oSection1:Printline()				
	    oReport:IncRow(010)
		TRA->(dbSkip())
    End
	oSection1:Finish() 
	
    oReport:IncRow(100)
	oReport:PrintText('VENDAS',(oReport:Row()),700,CLR_RED)
    oReport:IncRow(100)		    
	    
	TRB->(dbGoTop())
	While TRB->(!EOF())		
		oReport:SetMeter(RecCount())	

		oSection2:Init() 	

		oReport:Section(2):Cell("Tp Id Cliente"  	)	:SetBlock({|| TRB->TIPDOC})   	
		oReport:Section(2):Cell("Id Cliente"  		)	:SetBlock({|| TRB->CDCGC})   	
		oReport:Section(2):Cell("Tipo Comprov."		)	:SetBlock({|| TRB->ESPECIE})   
		oReport:Section(2):Cell("Nr.Comprov."		)   :SetBlock({|| TRB->QTDNF}) 
		oReport:Section(2):Cell("Base No Obj.IVA"	)   :SetBlock({|| TRB->EXENTAS}) 		  
		oReport:Section(2):Cell("Base Aliq 0 " 		)	:SetBlock({|| TRB->ALQZERO})   
		oReport:Section(2):Cell("Base Aliq > 0"		)	:SetBlock({|| TRB->ALQNOZER}) 
		oReport:Section(2):Cell("Monto IVA"			)	:SetBlock({|| TRB->VALIMP})  
		oReport:Section(2):Cell("Valor Ret IVA"     )	:SetBlock({|| TRB->IVARET})  
		oReport:Section(2):Cell("Val. IR Retido"	)	:SetBlock({|| TRB->VALIRR}) 
		
		oSection2:Printline()				
	    oReport:IncRow(010)
		TRB->(dbSkip())
    End	    
	oSection2:Finish()
	
    oReport:IncRow(100)
	oReport:PrintText('Anulados',(oReport:Row()),700,CLR_RED)
    oReport:IncRow(100)		    
	    
	TRC->(dbGoTop())
	While TRC->(!EOF())		
		oReport:SetMeter(RecCount())	

		oSection3:Init() 	

		oReport:Section(3):Cell("Tp Comprov" 	)	:SetBlock({|| TRC->TIPDOC})   	
		oReport:Section(3):Cell("Establec" 		)	:SetBlock({|| TRC->ESTAB})   	
		oReport:Section(3):Cell("Punto Emis"	)	:SetBlock({|| TRC->PTEMIS})   
		oReport:Section(3):Cell("Seq. Inic."	)   :SetBlock({|| TRC->SEQINI}) 
		oReport:Section(3):Cell("Seq. Final"	)   :SetBlock({|| TRC->SEQFIM}) 		  
		oReport:Section(3):Cell("Autoriz"  		)	:SetBlock({|| TRC->AUTORIZ})   
		
		oSection3:Printline()				
	    oReport:IncRow(010)
		TRC->(dbSkip())
    End	    
	oSection3:Finish()
Return

