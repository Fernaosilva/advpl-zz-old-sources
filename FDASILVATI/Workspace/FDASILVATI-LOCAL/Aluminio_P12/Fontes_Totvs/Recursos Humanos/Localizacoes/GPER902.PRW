#INCLUDE "Protheus.CH"
#INCLUDE "GPER902.CH"
#DEFINE   nColMax	2350 
#DEFINE   nLinMax	1900

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER902   ºAutor  ³Tiago Malta         º Data ³  10/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio Mensal INSS                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºA.Shibao	 |24/10/2013³THOVM6³Alterado para Sx1 para Gestao de Empresas,º±±
±±º          ³          ³      ³compatibilizado para v11				  º±±
±±ºR.Berti	 ³10/10/2014³TQTGTX³ANGOLA: Nova geracao arquivo TXT p/ INSS: º±±
±±º       	 ³          ³      ³    Opcao 262 RHUPDGPE - Novo GPER902A.PRWº±±
±±º       	 ³          ³      ³   (Replica de TQJEUR-P10)				  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPER902()      

Local cDesc    	:= STR0001
Local Titulo   	:= STR0001
Local WnRel     := "GPER902" 
Local aOrd	    := {}   

Private cAlias   := "SRA"
Private cPerg    := "GPER902" 
Private aReturn	 := { STR0002, 1 , STR0003 , 2, 2, 1,'',1 } 

   	AjustaSx1()
	Pergunte(cPerg,.F.)

	WnRel 	:= SetPrint( cAlias,WnRel,cPerg,@Titulo,cDesc,,,.F.,aOrd,,,,.F. )	

	If nLastKey == 27
		Return
	EndIf
	
	SetDefault(aReturn,cAlias)
	
	If nLastKey == 27
		Return
	EndIf

	Processa({|lEnd| GPER902P() })
 	
 	MS_FLUSH()

Return()    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER902P  ºAutor  ³Microsiga           º Data ³  02/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpL1: Indica chamada pelo fonte GPER902A, para gerar TXT. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GPER902P(lTXT)

Local cFilDe   := ""		//	Filial De
Local cFilAt   := ""		//	Filial Até
Local cMatDe   := ""		//	Matricula De
Local cMatAt   := ""		//	Matricula Até
Local cCCDe    := ""		//	Centro de Custo De 
Local cCCAt    := ""		//	Centro de Custo Até
Local cSit     := ""		//	Situacoes a Imp.
Local cCat     := ""		//	Categorias a Imp.
Local cPer     := ""		//	Periodo
Local cNpg     := ""		//	No.pagto
Local cProc    := ""		//	Processo
Local cRot     := ""
Local cSitQuery:= ""
Local cCatQuery:= ""
Local nReg     := 0      
Local nAlt     := 0 
Local cPathPict := GetSrvProfString("Startpath","") 
Local nFolha    := 1
Local nDMes     := 0
Local aAfast    := {}
Local nDiasFal  := 0
Local dDtaini   := ctod("//")
Local dDtafim   := ctod("//")
Local cAnoMes   := ""
Local nCount    := 0
Local P_DIASMES := Alltrim( Posicione( "RCA",1,xFilial("RCA")+"P_DIASMES","RCA_CONTEU" ) )
Local lImp1V    := .T.
Local nValFol   := 0 
Local nValSFN   := 0
Local nValSS    := 0
Local nTotFol   := 0 
Local nTotSFN   := 0
Local nTotSS    := 0
Local nTotSal   := 0
Local cAliasSra := "" 
Local cAlias    := ""
Local nTotPag   := 0
Local nTotPag1   := 0
Local nTotPag2   := 0
Local nTotPag3   := 0
Local nBaseInss  := 0

DEFAULT lTXT	:= .F.

Private oFont09, oFont09n,oFont10,oFont10n,oFont14n, cQuerySRA
    
	IF Substr(cPathPict,Len(cPathPict),1) <> "\"
		cPathPict += "\"
	Endif 
	
	cPathPict += "GPER902.bmp" 
	
	// Atencao: Ao alterar o Pergunte GPER902 pode ser necessario ajustar o fonte GPER902A.PRW e o Pergunte GPR902A.
	cFilDe := MV_PAR01		//	Filial De
	cFilAt := MV_PAR02		//	Filial Até
	cMatDe := MV_PAR03		//	Matricula De
	cMatAt := MV_PAR04		//	Matricula Até
	cCCDe  := MV_PAR05		//	Centro de Custo De 
	cCCAt  := MV_PAR06		//	Centro de Custo Até
	cSit   := MV_PAR07		//	Situacoes a Imp.
	cCat   := MV_PAR08		//	Categorias a Imp.
	cPer   := MV_PAR09		//	Periodo
	cNpg   := MV_PAR10		//	No.pagto
	cProc  := MV_PAR11		//	Processo

	For nReg:=1 to Len(cSit)
		cSitQuery += "'"+Subs(cSit,nReg,1)+"'"
		If ( nReg+1 ) <= Len(cSit)
			cSitQuery += "," 
		Endif
	Next nReg    
		
	For nReg:=1 to Len(cCat)
		cCatQuery += "'"+Subs(cCat,nReg,1)+"'"
		If ( nReg+1 ) <= Len(cCat)
			cCatQuery += "," 
		Endif
	Next nReg 

	cAliasSra 	:= "QrySRA"
	cQuerySra	:= "SELECT * FROM "	+ RetSqlName( "SRA" ) + " SRA1 "
	cQuerySra	+= " Where RA_FILIAL>= '"	+ cFilDe	+"' "
	cQuerySra	+= "AND   RA_FILIAL	<= '"	+ cFilAt	+"' "
	cQuerySra	+= "AND   RA_MAT	>= '"	+ cMatDe	+"' "
	cQuerySra	+= "AND   RA_MAT	<= '"	+ cMatAt	+"' "
	cQuerySra	+= "AND   RA_CC		>= '"	+ cCCDe 	+"' "
	cQuerySra	+= "AND   RA_CC		<= '"	+ cCCAt 	+"' "
	cQuerySra	+= "AND   RA_SITFOLH IN ("	+ cSitQuery	+") "
	cQuerySra	+= "AND   RA_CATFUNC IN ("	+ cCatQuery	+") "				
	cQuerySra	+= "AND   RA_PROCES  = '"	+ cProc  	+"' "
	
	If TcSrvType() == "AS/400"
		cQuerySra += "AND SRA1.@DELETED@ = ' ' "
	Else
		cQuerySra += "AND SRA1.D_E_L_E_T_ = ' ' "
	Endif        
	
	IF Select(cAliasSra) > 0 
		(cAliasSra)->( dbCloseArea() )
	Endif
	
	cQuery 		:= ChangeQuery(cQuerySra)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuerySra),cAliasSra)
			
	If !lTXT
	   	oPrint 	:= TMSPrinter():New( STR0001 )
		//	oPrint:SetPortrait()
		oPrint:SetLandscape()	

		oFont07 := TFont():New("Courier New",07,07,,.F.,,,,.T.,.F.)	
		oFont09 := TFont():New("Courier New",09,09,,.F.,,,,.T.,.F.)
		oFont09n:= TFont():New("Courier New",09,09,,.T.,,,,.T.,.F.)
		oFont10 := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
		oFont14n:= TFont():New("Courier New",14,14,,.T.,,,,.T.,.F.)
		
		oPrint:StartPage()   
		oPrint:SayBitmap(100 ,100 ,cPathPict,3200,2300) 
	EndIf
	
	ProcRegua((cAliasSra)->(RecCount())) 
	
	dbSelectArea(cAliasSra)
	(cAliasSra)->( dbgotop() ) 
		
	While (cAliasSra)->( !eof() ) 
        
 		IncProc((cAliasSra)->RA_FILIAL+" - "+(cAliasSra)->RA_MAT+" - "+(cAliasSra)->RA_NOME)
        
 		nValFol := 0
 		nValSFN := 0
 		nValSS  := 0
 		nDiasFal:= 0
 		nBaseInss:=0
 		
		cAlias := fBuscaDesc( (cAliasSra)->RA_FILIAL , (cAliasSra)->RA_MAT , cPer , cNPG , "FOL" )   		
		
		IF SELECT(cAlias) > 0

    		If lTXT .And. Len(aInfo)<1
				fInfo(@aInfo, (cAliasSra)->RA_FILIAL)     //carrega informacoes da filial
			EndIf

			(cAlias)->( dbgotop() )
			
			While (cAlias)->( !eof() )
				IF (cAlias)->RD_PD == FGETCODFOL("0064")//FOLHA
			    	nValFol  += (cAlias)->RD_VALOR
				ELSEIF (cAlias)->RD_PD == FGETCODFOL("0070")//13o
			    	nValSFN  += (cAlias)->RD_VALOR			
				ELSEIF (cAlias)->RD_PD == FGETCODFOL("0065")//FERIAS
			    	nValSFN  += (cAlias)->RD_VALOR			        
				ELSEIF (cAlias)->RD_PD == FGETCODFOL("0783")// Seg Social Emp.
			    	nValSS   += (cAlias)->RD_VALOR			        
			 	ENDIF
			 	
			 	IF  (cAlias)->RD_PD == FGETCODFOL("0013")// Base
				 	nBaseInss += (cAlias)->RD_VALOR
				ENDIF
						
				cAnoMes := (cAlias)->RD_DATARQ			        
				(cAlias)->( dbskip() )
			Enddo
		Endif
	 		
 	   	IF nValFol > 0 .OR. nValSFN > 0	
            
            IF (cAliasSra)->RA_SITFOLH == "D" 
               	dDtaini := Max( SToD((cAliasSra)->RA_ADMISSA) , CTOD( "01/"+Substr(cAnoMes,5,2) + "/" + Substr(cAnoMes,1,4) ) )
            	dDtafim := Dtoc(SToD( (cAliasSra)->RA_DEMISSA ))
            ELSE
               	dDtaini := Max( SToD((cAliasSra)->RA_ADMISSA ), CTOD( "01/"+Substr(cAnoMes,5,2) + '/' + Substr(cAnoMes,1,4) ) )
            	dDtafim := CTOD( Alltrim(STR(f_UltDia(dDtaini))) + '/' +Substr(cAnoMes,5,2) + '/' + Substr(cAnoMes,1,4) )
            Endif
            
           	nDMes     := IIF(P_DIASMES=='S',f_UltDia(dDtaini),30)
           	
           	// Apura faltas nas ausencias (SR8)
			fBuscaAfast(dDtaini,dDtafim,@aAfast) 
			Aeval( aAfast, { |x| iif( x[05]=="1"      , nDiasFal += x[11] , 0 ) } )
			
			nDMes -= nDiasFal
		    
			If lTXT

				G902Grava(cAliasSra,nBaseInss,nValSFN)	//Grava reg. arq. temporario

			Else

			    IF lImp1V
		        	oPrint:say (580 , 2730 , Str(nFolha) ,oFont10) 
		        	oPrint:say (560 , 1950 , MesExtenso(Substr(cAnoMes,5,2)) ,oFont10)  
		        	oPrint:say (560 , 2350 , Substr(cAnoMes,1,4) ,oFont10)  
		        	lImp1V := .F.
		     	ENDIF

				oPrint:say (953+nAlt ,175  , Substr( (cAliasSra)->RA_NISSPS ,1,15) ,oFont07)			        
		 		oPrint:say (953+nAlt ,420  , Substr( (cAliasSra)->RA_NOME ,1,26) ,oFont10)		
		 		oPrint:say (950+nAlt ,1020 , Substr(fDesc("SRJ",(cAliasSra)->RA_CODFUNC,"RJ_DESC"),1,30),oFont09) 
		 		oPrint:say (953+nAlt ,1490 , Transform( nBaseInss , "@E 999,999.99") ,oFont09)
				oPrint:say (953+nAlt ,1740 , Transform( nValSFN , "@E 999,999.99") ,oFont09)
		 		oPrint:say (953+nAlt ,1990 , Transform( nBaseInss , "@E 999,999.99") ,oFont09)
		 		oPrint:say (953+nAlt ,2280 , Transform( nValFol , "@E 999,999.99") ,oFont09)
				oPrint:say (953+nAlt ,2570 , Transform( nValSS  , "@E 999,999.99") ,oFont09)			
			 	nAlt += 60	

			EndIf

	 		nTotSFN += nValSFN
	 		nTotFol += nValFol
	 		nTotSS  += nValSS
	 		nTotSal += nBaseInss
		 	
		 	nCount ++
	 	Endif
 		 		
 		(cAliasSra)->( dbskip() )
 		
 	 	IF (1000+nAlt) >= nLinMax .Or. lTXT
 	 	
 	 		If !lTXT

				IF nFolha > 1
					oPrint:say (880 ,1485 , Transform( nTotPag , "@E 99,999,999.99") ,oFont09n)
					oPrint:say (880 ,1745 , Transform( nTotPag1 , "@E 99,999,999.99") ,oFont09n)
					oPrint:say (880 ,2005 , Transform( nTotPag , "@E 99,999,999.99") ,oFont09n)
			 		oPrint:say (880 ,2300 , Transform( nTotPag2 , "@E 99,999,999.99") ,oFont09n)
					oPrint:say (880 ,2600 , Transform( nTotPag3  , "@E 99,999,999.99") ,oFont09n)
				Endif
	 	 				
			    oPrint:say (110 ,1600 , SM0->M0_INSCANT ,oFont10)
	 	 	    oPrint:say (110 ,2550 , SM0->M0_CNAE ,oFont10)
	 	 	    oPrint:say (180 ,1550 , SM0->M0_NOMECOM ,oFont10)
	 	 	    oPrint:say (240 ,1600 , SM0->M0_ENDCOB ,oFont10)
	 	 	    oPrint:say (290 ,1600 , SM0->M0_CIDCOB ,oFont10)
	 	 	    oPrint:say (340 ,2000 , SM0->M0_CGC ,oFont10)    
	   	 	    oPrint:say (290 ,2150 , SM0->M0_CEPCOB  ,oFont10)
	   	 	    oPrint:say (290 ,2540 , SM0->M0_TEL  ,oFont10)
	   	 	    
			   	oPrint:say (1960 ,1435 , Transform( nTotPag , "@E 99,999,999.99") ,oFont09n)
				oPrint:say (1960 ,1680 , Transform( nTotPag1 , "@E 99,999,999.99") ,oFont09n)
			 	oPrint:say (1960 ,1935 , Transform( nTotPag , "@E 99,999,999.99") ,oFont09n)
		 	  	oPrint:say (1960 ,2220 , Transform( nTotPag2 , "@E 99,999,999.99") ,oFont09n)
				oPrint:say (1960 ,2510 , Transform( nTotPag3  , "@E 99,999,999.99") ,oFont09n)		
	        
			Else
				nGTotPag  += nTotSal
				nGTotPag1 += nTotSFN
			EndIf
			
			nTotPag  += nTotSal
 			nTotPag1 += nTotSFN
	 		nTotPag2 += nTotFol
 	 		nTotPag3 += nTotSS
 	 		 	 	    
 	 		nTotSFN := 0
	 		nTotFol := 0
	 		nTotSS  := 0
	 		nTotSal := 0
	 		
	 		nFolha ++
	 		
			If !lTXT
				oPrint:EndPage()			        
				oPrint:StartPage() 
				oPrint:SayBitmap(100 ,100 ,cPathPict,3200,2300)
			EndIf
			 
			lImp1V := .T.  
			nAlt   := 0

		ELSEIF (cAliasSra)->( eof() )  
		    
			If !lTXT
				IF nFolha > 1
					oPrint:say (880 ,1485 , Transform( nTotPag , "@E 99,999,999.99") ,oFont09n)
					oPrint:say (880 ,1745 , Transform( nTotPag1 , "@E 99,999,999.99") ,oFont09n)
					oPrint:say (880 ,2005 , Transform( nTotPag , "@E 99,999,999.99") ,oFont09n)
			 		oPrint:say (880 ,2300 , Transform( nTotPag2 , "@E 99,999,999.99") ,oFont09n)
					oPrint:say (880 ,2600 , Transform( nTotPag3  , "@E 99,999,999.99") ,oFont09n)
				Endif
				
			    oPrint:say (110 ,1600 , SM0->M0_INSCANT ,oFont10)
	 	 	    oPrint:say (110 ,2550 , SM0->M0_CNAE ,oFont10)
	 	 	    oPrint:say (180 ,1550 , SM0->M0_NOMECOM ,oFont10)
	 	 	    oPrint:say (240 ,1600 , SM0->M0_ENDCOB ,oFont10)
	 	 	    oPrint:say (290 ,1600 , SM0->M0_CIDCOB ,oFont10)
	 	 	    oPrint:say (340 ,2000 , SM0->M0_CGC ,oFont10)    
	   	 	    oPrint:say (290 ,2150 , SM0->M0_CEPCOB  ,oFont10)
	   	 	    oPrint:say (290 ,2540 , SM0->M0_TEL  ,oFont10)
			EndIf	   	 	    
	 	    
 	 	    nTotPag  += nTotSal
 			nTotPag1 += nTotSFN
	 		nTotPag2 += nTotFol
 	 		nTotPag3 += nTotSS

			If !lTXT

			   	oPrint:say (1960 ,1435 , Transform( nTotPag , "@E 99,999,999.99") ,oFont09n)
				oPrint:say (1960 ,1680 , Transform( nTotPag1 , "@E 99,999,999.99") ,oFont09n)
			 	oPrint:say (1960 ,1935 , Transform( nTotPag , "@E 99,999,999.99") ,oFont09n)
		 	  	oPrint:say (1960 ,2220 , Transform( nTotPag2 , "@E 99,999,999.99") ,oFont09n)
				oPrint:say (1960 ,2510 , Transform( nTotPag3  , "@E 99,999,999.99") ,oFont09n)		

				oPrint:say (2120 ,900 , Transform( nTotPag , "@E 99,999,999.99") ,oFont09n)
				oPrint:say (2180 ,900 , Transform( nTotPag3  , "@E 99,999,999.99") ,oFont09n)	
		  		oPrint:say (2250 ,900 , Transform( nTotPag2 , "@E 99,999,999.99") ,oFont09n)
		  		oPrint:say (2330 ,900 , Transform( Round(nTotPag2+nTotPag3,0), "@E 99,999,999.99") ,oFont09n)

			EndIf
	 	    
			nTotSFN := 0                                            
	 		nTotFol := 0
	 		nTotSS  := 0
	 		nTotSal := 0   	 			 		
		Endif
 		
	Enddo 
 					
	IF nCount == 0   
		Alert(STR0004) // "Nao ha dados para o relatorio, verifique os parametros!"
		Return()
	Endif
		
	If !lTXT
		oPrint:EndPage()
		oPrint:Preview()   
	EndIf
	
	IF SELECT(cAlias) > 0
		(cAlias)->( dbclosearea() )
	Endif
	
	IF SELECT(cAliasSra) > 0
  		(cAliasSra)->( dbCloseArea() )
 	Endif 
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSx1    ³ Autor ³ Tiago Malta        ³ Data ³08/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta SX1                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Folha Angola                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/        
Static Function  AjustaSx1()

Local   cPerg    := "GPER902" 
Local   aRegs    := {}
Local   aHelp    := {}
Local   aHelpE   := {}
Local   aHelpI   := {}
Local   cHelp    := ""
Local 	aArea	 := GetArea()
Local 	aSX1Area := SX1->(GetArea())

	aHelp	:= {"Informe ou selecione o código ",;
				"da filial para filtrar",;
				"os dados do relatório.        " }  
				
	aHelpE	:= {"Digite o elija el codigo de la ",;
				"sucursal para el filtro ",;
				"de los datos del informe.       " }
	             
	aHelpI	:= {"Inform or select the ",;
				"branch code to filter the   ",;
				"report data.                " } 
				
	Aadd(aRegs,{cPerg,"01","Filial De  ?                  ","¿De Sucursal ?                ","From Branch ?                 ","mv_ch1","C",FWGETTAMFILIAL,0,0,"G","             ","mv_par01","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","XM0   ","033","S",aHelp,aHelpI,aHelpE,cHelp})
	Aadd(aRegs,{cPerg,"02","Filial Até  ?                 ","¿A Sucursal ?                 ","To Branch ?                   ","mv_ch2","C",FWGETTAMFILIAL,0,0,"G","NaoVazio()   ","mv_par02","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","XM0   ","033","S",aHelp,aHelpI,aHelpE,cHelp})
	
	aHelp	:= {"Informe ou selecione o código ",;
				"da matricula para     ",;
				"filtrar os dados do relatório." }  
				
	aHelpE	:= {"Digite o elija el codigo de la ",;
				"matricula para el filtro ",;
				"de los datos del informe.       " }
	             
	aHelpI	:= {"Inform or select the ",;
				"branch code to filter the report",;
				"data.                           " } 
				
	Aadd(aRegs,{cPerg,"03","Matricula De  ?               ","¿De Matricula ?               ","From Registration ?           ","mv_ch3","C",06,0,0,"G","             ","mv_par03","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","SRA   ","","S",aHelp,aHelpI,aHelpE,cHelp})	
	Aadd(aRegs,{cPerg,"04","Matricula Até  ?              ","¿A Matricula ?                ","To Registration ?             ","mv_ch4","C",06,0,0,"G","NaoVazio()   ","mv_par04","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","SRA   ","","S",aHelp,aHelpI,aHelpE,cHelp})

	aHelp	:= {"Informe ou selecione o código ",;
				"do centro de custo para",;
				"filtrar os dados do relatório." }  
				
	aHelpE	:= {"Digite o elija el codigo del ",;
				"centro de costo para  ",;
				"filtro de los datos del informe." }
	             
	aHelpI	:= {"Inform or select the   ",;
				"cost center code to filter the",;
				"report data.                  " } 
	
	Aadd(aRegs,{cPerg,"05","Centro de Custo De  ?         ","¿De Centro de Costo ?         ","From Cost Center ?            ","mv_ch5","C",09,0,0,"G","             ","mv_par05","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","CTT   ","004","S",aHelp,aHelpI,aHelpE,cHelp})	
	Aadd(aRegs,{cPerg,"06","Centro de Custo Até  ?        ","¿A Centro de Costo ?          ","To Cost Center ?              ","mv_ch6","C",09,0,0,"G","NaoVazio()   ","mv_par06","              ","              ","              ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","               ","","","               ","               ","          ","","CTT   ","004","S",aHelp,aHelpI,aHelpE,cHelp})
   
	Aadd(aRegs,{cPerg,"07","Situacoes a Imp. ?"    ,"¿Situaciones a Imp. ?"                ,"Status To Print ?"              ,"mv_ch7","C", 5,0,0,"G","fSituacao" ,"mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpE,aHelpI,".RHSITUA."})
	Aadd(aRegs,{cPerg,"08","Categorias a Imp. ?"   ,"¿Categorias a Imp. ?"                  ,"Categories To Print ?"          ,"mv_ch8","C",15,0,0,"G","fCategoria","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","S",aHelp,aHelpE,aHelpI,".RHCATEG."})

	aHelp := {	"Informe o Período que deseja ",;
				"considerar para impressão do ",;
				"relatório, no formato AAAAMM." }
	aHelpE:= {	"Informe periodo, en formato AAAAMM, ",;
				"que desea considerar para impresion ",;
				"del informe." }
	aHelpI:= {	"Enter the Period to be considered for ",;
				"printing the report, in the format ",;
				"AAAAMM." }
	cHelp := ".RHPERPAG."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 

	Aadd(aRegs,{cPerg,"09" ,"Período ?"       ,"¿Periodo ?"     ,"Period?"      ,"MV_CH9" ,"C"  ,6      ,0     ,0     ,"G"  ,"PagRot('20','21')","MV_PAR09",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH",""    ,"S"  ,""      ,""       ,""      ,cHelp})
	
	
	aHelp := {	"Informe o Número do Pagamento que ",;
				"deseja considerar para impressão do ",;
				"relatório." }
	aHelpE:= {	"Informe el Numero Pago que desea ",;
				"considerar para impresion del informe." }
	aHelpI:= {	"Enter the Payment Number to be considered ",;
				"for printing the report." }
	cHelp := ".RHNUMPAG."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 

	Aadd(aRegs,{cPerg,"10" ,"Número Pagamento ?","¿Numero Pago ?" ,"Paym. Number ?" ,"MV_CHA","C" ,2      ,0     ,0     ,"G"  ,""   ,"MV_PAR10",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH01",""    ,"S"  ,""      ,""       ,""      ,cHelp})                                                                                         
	Aadd(aRegs,{cPerg,"11","Processo ?"            ,"¿Proceso ?"     ,"Process ?" ,"mv_chB",  "C" 	, 05	,0 , 0 , "G" , "Gpem020VldPrc() .and. Gpm020SetVar()"                   ,"MV_PAR11", ""              , ""                 , ""         , ""	 , ""    , ""	 			, ""      		, ""	 			, ""	, ""	 	, ""		, ""	 	, ""		, ""	, ""	, ""	, ""	 , ""	 , ""	 , ""	, ""	 , ""	   , ""		, ""	 	,"RCJ"   	, ""	 	, "S" , {},{},{},".RHPRO."		,"99999" })
	
ValidPerg(aRegs,cPerg,.F.)

SX1->(DbSetOrder(1))

If SX1->( MsSeek(PadR(cPerg,10)+"01") )
	If SX1->X1_TAMANHO != FWGETTAMFILIAL
	 	RecLock( "SX1", .F. )
 		SX1->X1_TAMANHO := FWGETTAMFILIAL
	 	MsUnLock()
	EndIf
EndIf
If SX1->( dbSeek(PadR(cPerg,10)+"02") )
	If SX1->X1_TAMANHO != FWGETTAMFILIAL
	 	RecLock( "SX1", .F. )
 		SX1->X1_TAMANHO := FWGETTAMFILIAL
	 	MsUnLock()
	EndIf
EndIf

RestArea(aSX1Area)
RestArea(aArea)
 
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fBuscaDesc ºAutor ³Tiago Malta         º Data ³  03/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função que busca valores do acumulado                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fBuscaDesc( cFil , cMat ,  cPer , cNPG , cRot )

Local cQuery	:= "" 
Local cAliasSRD := "" 

	cAliasSRD 	:= "QrySRD"
	cQuery 		:= "SELECT RD_DATARQ, RD_MAT,RD_PD, RD_VALOR, RD_HORAS"
	cQuery 		+= "FROM "	+ RetSqlName( "SRD" )	+ " SRD1 "
	cQuery 		+= "Where RD_FILIAL	= '"	+ cFil	+"' "
	cQuery 		+= "AND   RD_MAT	= '"	+ cMat	+"' "  
	cQuery 		+= "AND   RD_PERIODO= '"	+ cPer	+"' "  
	cQuery 		+= "AND   RD_SEMANA	= '"	+ cNPG	+"' "  
	cQuery 		+= "AND   RD_ROTEIR	= '"	+ cRot	+"' "  

	If TcSrvType() == "AS/400"
		cQuery += "AND SRD1.@DELETED@ = ' ' "
	Else
		cQuery += "AND SRD1.D_E_L_E_T_ = ' ' "
	Endif	    
	IF Select(cAliasSRD) > 0 
		(cAliasSRD)->( dbCloseArea() )
	Endif		
	cQuery 		:= ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSRD)
	
	dbSelectArea(cAliasSRD)
	(cAliasSRD)->(dbgotop())

Return(cAliasSRD)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GPR902Proc ³ Autor ³ Ricardo Berti	      ³ Data ³ 10/10/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Geracao do TXT INSS  										³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Recebe o nome do arquivo TXT, passado pelo GPER902A.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER902                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPR902Proc(cFile)

Private nGTotPag :=0
Private nGTotPag1:=0
Private cAliasTmp:=""
Private aInfo	 :={}

G902CriTMP()			//--- Cria arquivo temporario

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Processa os dados gravando arq. temporario   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Processa({|lEnd| GPER902P(.T.) })

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Gera o arquivo texto                         ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If Select(cAliasTMP) > 0 .And. (cAliasTMP)->(RecCount()) > 0  

	G902GerTXT()

Else
	MsgStop(STR0005+cArqNome)	// "Nao foi gerado o arquivo "
Endif

If Select(cAliasTMP) > 0
	dbSelectArea(cAliasTMP)
	dbCloseArea()
	FErase(cArqNome+GetDbExtension())
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ G902Grava  ³ Autor ³ Ricardo Berti	      ³ Data ³ 10/10/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³ Grava um registro no arq. temporario		                 	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPR902Proc()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function G902Grava(cQrySRA,nBaseInss,nValSFN)

RecLock(cAliasTMP,.T.)
(cAliasTMP)->TMP_SEGANT	:= (cQrySRA)->RA_NISSPS
(cAliasTMP)->TMP_SEGNEW	:= (cQrySRA)->RA_NSEGURO
(cAliasTMP)->TMP_NOME	:= (cQrySRA)->RA_NOME
(cAliasTMP)->TMP_SALB	:= nBaseInss
(cAliasTMP)->TMP_OUTREM	:= nValSFN
(cAliasTMP)->TMP_ADMIS	:= SToD((cQrySRA)->RA_ADMISSA)
If (cQrySRA)->RA_SITFOLH == "D"
	(cAliasTMP)->TMP_DEMIS	:= SToD( (cQrySRA)->RA_DEMISSA )
EndIf
(cAliasTMP)->(MsUnlock())

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³G902CriTMP³ Autor ³ Ricardo Berti	      	³ Data ³10/10/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cria arquivo temporario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPR902Proc()								  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function G902CriTMP()

Local aArea		:= GetArea()
Local aCampos   := {}
Local cTrab

cAliasTMP := GetNextAlias()

aAdd( aCampos, { 'TMP_SEGANT'	, "C", 09, 0 } )	
aAdd( aCampos, { 'TMP_SEGNEW'	, "C", 20, 0 } )	
aAdd( aCampos, { 'TMP_NOME'		, "C", 70, 0 } )
aAdd( aCampos, { 'TMP_SALB'		, "N", 14, 2 } )
aAdd( aCampos, { 'TMP_OUTREM'	, "N", 14, 2 } )
aAdd( aCampos, { 'TMP_ADMIS'	, "D",  8, 0 } )
aAdd( aCampos, { 'TMP_DEMIS'	, "D",  8, 0 } )

If Select(cAliasTMP) > 0
	dbSelectArea(cAliasTMP)
	dbCloseArea()
EndIf

//Efetua a criacao do arquivo temporario
cTrab := CriaTrab( aCampos )
dbUseArea( .T., Nil, cTrab, cAliasTMP, .F., .F. )

RestArea( aArea )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ G902GerTXT   ³ Autor ³ Ricardo Berti	     ³ Data ³ 10/10/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que gera o arquivo texto                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPR902Proc()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function G902GerTXT()

Local cLinDet	:= ""
Local cDtIni	:= ""
Local cDtFim	:= ""
Local nHandle 	:= MSFCREATE(cArqNome)
Local n10		:= 0
Local nTotSalB	:= 0
Local nTotOutR	:= 0

If FERROR() # 0 .Or. nHandle < 0
	Help('',1, "OPENERROR",,STR0006+cArqNome,1)  // "Erro na criação do arquivo "
	FClose(nHandle)
	Return Nil
EndIf

cDtIni := StrZero( Day( mv_par13 ), 2 ) + StrZero( Month( mv_par13 ), 2 ) + StrZero( Year( mv_par13 ), 4 )

// Registro 00 __________________________________
cLinDet		:=	"00"						+;
				cDtIni						+;	// DDMMAAAA
				"N"							+;	// Tipo da Folha Normal
				PadR(nNINSSAnt,9)  			+;	// Num.INSS Antigo
				PadR(nNINSSNew,20)			+;	// Num.INSS Novo
				PadR(aInfo[8],20)			+;	// NIF
				PadR(fTAcento(aInfo[3]),70)	+;  // Razao Social
				StrZero(Val(aInfo[19]),5)	+;  // Cod.Municipio
				Space(45)
FWrite(nHandle,cLinDet+CRLF)    

// Registro 10 __________________________________

dbSelectArea(cAliasTMP)
dbGoTop()

While !Eof()

	cDtIni := StrZero( Day( TMP_ADMIS ), 2 ) + StrZero( Month( TMP_ADMIS ), 2 ) + StrZero( Year( TMP_ADMIS ), 4 )
	cDtFim := If(Empty(TMP_DEMIS),Space(8),StrZero( Day( TMP_DEMIS ), 2 ) + StrZero( Month( TMP_DEMIS ), 2 ) + StrZero( Year( TMP_DEMIS ), 4 ))

	cLinDet	:=	"10"						+;
	          	TMP_SEGANT					+;
				TMP_SEGNEW					+;
				TMP_NOME					+;
				"00000"						+;  // Cat.Prof.Angola - nao obrigatorio
				StrZero(TMP_SALB*100,14)	+;
				StrZero(TMP_OUTREM*100,14)	+;
				cDtIni						+;
				cDtFim						+;
				Space(30)

	FWrite(nHandle,cLinDet+CRLF)    

	n10++
	nTotSalB += TMP_SALB
	nTotOutR += TMP_OUTREM

	dbSkip()
EndDo

// Registro 99 __________________________________
cLinDet		:=	"99"						+;
				StrZero(n10,10)				+;
				StrZero(0,10)				+;
				StrZero(nTotSalB*100,14)	+;
				StrZero(nTotOutR*100,14)	+;
				PadR(cNomeResp,40)			+;
				PadR(cEmailResp,50)			+;
				Space(40)
FWrite(nHandle,cLinDet+CRLF)    

FClose(nHandle)

MsgInfo(STR0007) // "O ficheiro foi gerado com sucesso."

Return Nil
