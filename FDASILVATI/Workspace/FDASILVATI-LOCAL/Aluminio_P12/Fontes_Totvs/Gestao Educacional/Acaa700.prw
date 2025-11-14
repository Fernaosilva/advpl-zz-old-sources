#INCLUDE "FIVEWIN.CH"       
#INCLUDE "ACAA700.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA700  ³ Autor ³ Priscila A. Prado     ³ Data ³ 04/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina chama a rotina de clientes, MATA030.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA700()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

	Mata030()  // Clientes padrao do Siga   

Return Nil     



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC700ALTALU   ³ Autor ³Michelle Grecco       ³ Data ³11.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função para alterar os dados do aluno ou responsavel financeiro³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AC700ALTALU()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AC700ALTALU()  

Local cCodCli := ""
Local cLoja := ""                                            
Local cQuery := ""
Local aCpoCli 	 := {}
Local nInd       := 0    
Local aNovoEnd := {}     
Local cConteudo := ""
Local nAt := 0              
Local cEnd := ""   
Local cNum := "" 
Local cRA := "" 

dbSelectArea('JC1')

If TCCanOpen(RetSQLName("JA2")) .AND. !(SA1->(FieldPos("A1_NUMRA"))) == 0 .AND. ;
	(FieldPos('JC1_CLIENT')>0) .and. (FieldPos('JC1_LOJA')>0)
		
		//Caso nao trabalhe com o calendario financeiro 
		
		cQuery := " SELECT DISTINCT JC1.JC1_CLIENT " 
		cQuery += "	FROM " + RetSqlName("JC1") + " JC1 "
		cQuery += "	WHERE "   
		cQuery += "   	JC1.JC1_FILIAL = '" + xFilial("JC1") + "' "
		cQuery += "	    AND JC1.JC1_CLIENT	= '" + SA1->A1_COD + "' " 
		cQuery += "	    AND JC1.JC1_LOJA	= '" + SA1->A1_LOJA + "' "
		cQuery += "	    AND JC1.D_E_L_E_T_ = ' ' "       
				
		cQuery := ChangeQuery(cQuery)	  
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .F.)
		DbSelectArea("TMP")
		
		If !TMP->(Eof())       

				Aadd( aCpoCli, {"JC1_CLIENT" ,  SA1->A1_COD			, Nil } )
				Aadd( aCpoCli, {"JC1_LOJA",     SA1->A1_LOJA		, Nil } )
				Aadd( aCpoCli, {"JC1_NOME"   , 	SA1->A1_NOME        , Nil } ) 
				
				If SA1->A1_END <> (Alltrim(JC1->JC1_END)+", "+Alltrim(JC1->JC1_NUMEND))
					cEndCli     := SA1->A1_END
					nAt 	    := At(",",cEndCli)         
					cConteudo 	:= If(nAt>0,Subs(cEndCli,1,nAt-1),cEndCli)
					cNum 	    := Substr(cEndCli,nAt+1)    
					aNovoEnd    :=	AC700ALTEN(cConteudo,cNum)
					
					If Empty(aNovoEnd)
						TMP->(dbCloseArea()) 
						Return .F.
					Endif         					              
					
					Aadd( aCpoCli, {"JC1_END"		, aNovoEnd[1]    , Nil } )
					Aadd( aCpoCli, {"JC1_NUMEND"    , Alltrim(aNovoEnd[2])    , Nil } )
					
				EndIf
				
				Aadd( aCpoCli, {"JC1_CIDADE" 	, M->A1_MUN    , Nil } )
				Aadd( aCpoCli, {"JC1_EST"    	, M->A1_EST    , Nil } )
				Aadd( aCpoCli, {"JC1_BAIRRO" 	, M->A1_BAIRRO , Nil } )
				Aadd( aCpoCli, {"JC1_CEP"    	, M->A1_CEP    , Nil } )
				Aadd( aCpoCli, {"JC1_CPF"    	, M->A1_CGC    , Nil } )
				Aadd( aCpoCli, {"JC1_EMAIL" 	, M->A1_EMAIL  , Nil } )
				Aadd( aCpoCli, {"JC1_RG"     	, M->A1_RG     , Nil } )
				Aadd( aCpoCli, {"JC1_DTNASC" 	, M->A1_DTNASC , Nil } )
						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Faz a gravacao do JC1 - Responsavel Financeiro do Aluno                                                                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("JC1", .F. ) 
					
				For nInd := 1 To Len(aCpoCli)
					Replace &(aCpoCli[nInd,1]) With aCpoCli[nInd,2]
				Next
						
				JC1->(MsUnlock())   
		Else 	
				dbSelectArea("JA2")
				JA2->(dbSetOrder(5)) //JA2_FILIAL+JA2_CLIENT+JA2_LOJA
			 	If JA2->(dbSeek(xfilial("JA2")+M->A1_COD))
			 	
				 		cCodCli  := M->A1_COD
						cLojaCli := M->A1_LOJA
				
						Aadd( aCpoCli, {"JA2_CLIENT"	, cCodCli		, Nil } )
						Aadd( aCpoCli, {"JA2_LOJA"		, cLojaCli		, Nil } )
						Aadd( aCpoCli, {"JA2_NOME"   , M->A1_NOME    , Nil } )
						
						If M->A1_END <> (Alltrim(JA2->JA2_END)+", "+Alltrim(JA2->JA2_NUMEND))  				
						     cEndCli := M->A1_END
					    	 nAt 	:= At(",",cEndCli)         
					    	 cConteudo 	:= If(nAt>0,Subs(cEndCli,1,nAt-1),cEndCli)
					    	 cNum 	:= Substr(cEndCli,nAt+1)    
					    	 aNovoEnd :=	AC700ALTEN(cConteudo,cNum) 
					    
					    	 If Empty(aNovoEnd)       
					    	 	TMP->(dbCloseArea()) 
					    		Return .F.
						     Endif 
							 
							 Aadd( aCpoCli, {"JA2_END" 		 , aNovoEnd[1]  , Nil } )
							 Aadd( aCpoCli, {"JA2_NUMEND"    , Alltrim(aNovoEnd[2])  , Nil } )
							 
						EndIf
				
						Aadd( aCpoCli, {"JA2_CIDADE" 	, M->A1_MUN      , Nil } )
						Aadd( aCpoCli, {"JA2_EST"    	, M->A1_EST      , Nil } )
						Aadd( aCpoCli, {"JA2_BAIRRO" 	, M->A1_BAIRRO   , Nil } )
						Aadd( aCpoCli, {"JA2_CEP"    	, M->A1_CEP      , Nil } )
						Aadd( aCpoCli, {"JA2_FRESID" 	, (Alltrim(M->A1_DDD)+", "+Alltrim(M->A1_TEL)) , Nil } )  
						
						If M->A1_ENDCOB <> (Alltrim(JA2->JA2_ENDCOB)+", "+Alltrim(JA2->JA2_NUMCOB))
							cEndCli := M->A1_ENDCOB
							nAt     := 0
					    	nAt 	:= At(",",cEndCli)         
					    	cConteudo 	:= If(nAt>0,Subs(cEndCli,1,nAt-1),cEndCli)
					    	cNum 	:= Substr(cEndCli,nAt+1)    
					    	aNovoEnd :=	AC700ALTEN(cConteudo,cNum) 
					    
					    	 If Empty(aNovoEnd)   
					    	 	TMP->(dbCloseArea()) 
					    		Return .F.
						   	 Endif
							 
							 Aadd( aCpoCli, {"JA2_ENDCOB"    , aNovoEnd[1]  , Nil } )
							 Aadd( aCpoCli, {"JA2_NUMCOB"    , Alltrim(aNovoEnd[2])  , Nil } )
							 
						EndIf
						
				        Aadd( aCpoCli, {"JA2_CPF"    	, M->A1_CGC     , Nil } )
						Aadd( aCpoCli, {"JA2_EMAIL"  	, M->A1_EMAIL   , Nil } )
						Aadd( aCpoCli, {"JA2_RG"     	, M->A1_RG      , Nil } )
						Aadd( aCpoCli, {"JA2_DTNASC"	, M->A1_DTNASC  , Nil } )
						Aadd( aCpoCli, {"JA2_BAICOB"    , M->A1_BAIRROC  , Nil } )
						Aadd( aCpoCli, {"JA2_CEPCOB"    , M->A1_CEPC    , Nil } )
						Aadd( aCpoCli, {"JA2_CIDCOB"    , M->A1_MUNC    , Nil } )
						Aadd( aCpoCli, {"JA2_ESTCOB"    , M->A1_ESTC    , Nil } )
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Faz a gravacao do JA2 - Cadastro do Aluno                                                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("JA2")
						dbSetOrder(5)   // JA2_FILIAL+JA2_COD+JA2_LOJA
						RecLock("JA2", !dbSeek( xFilial("JA2") + cCodCli + cLojaCli ) )
						
						For nInd := 1 To Len(aCpoCli)
							Replace &(aCpoCli[nInd,1]) With aCpoCli[nInd,2]
						Next
						
						JA2->(MsUnlock())
				EndIf                   
		EndIf
	TMP->(dbCloseArea())
	 
elseif TCCanOpen(RetSQLName("JA2")) .AND. ! SA1->(FieldPos("A1_NUMRA")) == 0 ;
	.and. FieldPos('JC1_CLIENT')=0 .and. FieldPos('JC1_LOJA')=0


	dbSelectArea('JA2')
	JA2->(dbSetOrder(5))
	JA2->(dbSeek(xFilial('JA2')+SA1->A1_COD+SA1->A1_LOJA))
	cRa := JA2->JA2_NUMRA
	cQuery := " SELECT DISTINCT JC1.JC1_NUMRA "
	cQuery += " FROM "+ retsqlname('JC1')+" JC1 " 
	cQuery += " WHERE JC1.JC1_FILIAL = '" + xFilial("JC1") + "' "
	cQuery += " AND JC1.JC1_NUMRA = '" + cRa + "' "
	cQuery += "	AND JC1.D_E_L_E_T_ = ' ' "       
	
	cQuery := ChangeQuery(cQuery)	  
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .F.)
	DbSelectArea("TMP")
		
	If !TMP->(Eof())       
		Aadd( aCpoCli, {"JC1_NOME"   , 	SA1->A1_NOME        , Nil } ) 
			
		Aadd( aCpoCli, {"JC1_CPF"    	, M->A1_CGC    , Nil } )
	  	Aadd( aCpoCli, {"JC1_EMAIL" 	, M->A1_EMAIL  , Nil } )
		Aadd( aCpoCli, {"JC1_RG"     	, M->A1_RG     , Nil } )
						
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz a gravacao do JC1 - Responsavel Financeiro do Aluno                                                                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("JC1", .F. ) 
				
		For nInd := 1 To Len(aCpoCli)
			Replace &(aCpoCli[nInd,1]) With aCpoCli[nInd,2]
		Next
						
		JC1->(MsUnlock())   
	Else 	
		dbSelectArea("JA2")
		JA2->(dbSetOrder(5)) //JA2_FILIAL+JA2_CLIENT+JA2_LOJA
	 	If JA2->(dbSeek(xfilial("JA2")+M->A1_COD))
	 	
			cCodCli  := M->A1_COD
			cLojaCli := M->A1_LOJA
				
		  	Aadd( aCpoCli, {"JA2_CLIENT"	, cCodCli		, Nil } )
		  	Aadd( aCpoCli, {"JA2_LOJA"		, cLojaCli		, Nil } )
			Aadd( aCpoCli, {"JA2_NOME"   , M->A1_NOME    , Nil } )
				
		 	If M->A1_END <> (Alltrim(JA2->JA2_END)+", "+Alltrim(JA2->JA2_NUMEND))  				
		     		cEndCli := M->A1_END
	    	 		nAt 	:= At(",",cEndCli)         
	    	 		cConteudo 	:= If(nAt>0,Subs(cEndCli,1,nAt-1),cEndCli)
	    	 		cNum 	:= Substr(cEndCli,nAt+1)    
	    	 		aNovoEnd :=	AC700ALTEN(cConteudo,cNum) 				    
	    	 		If Empty(aNovoEnd)       
						TMP->(dbCloseArea()) 
						Return .F.
		     		Endif 
							 
			 		Aadd( aCpoCli, {"JA2_END" 		 , aNovoEnd[1]  , Nil } )
			 		Aadd( aCpoCli, {"JA2_NUMEND"    , Alltrim(aNovoEnd[2])  , Nil } )
				 
			EndIf 			
			
			Aadd( aCpoCli, {"JA2_CIDADE" 	, M->A1_MUN      , Nil } )
			Aadd( aCpoCli, {"JA2_EST"    	, M->A1_EST      , Nil } )
			Aadd( aCpoCli, {"JA2_BAIRRO" 	, M->A1_BAIRRO   , Nil } )
			Aadd( aCpoCli, {"JA2_CEP"    	, M->A1_CEP      , Nil } )
			Aadd( aCpoCli, {"JA2_FRESID" 	, (Alltrim(M->A1_DDD)+", "+Alltrim(M->A1_TEL)) , Nil } )  
				
			If M->A1_ENDCOB <> (Alltrim(JA2->JA2_ENDCOB)+", "+Alltrim(JA2->JA2_NUMCOB))
				cEndCli := M->A1_ENDCOB
				nAt     := 0
		   		nAt 	:= At(",",cEndCli)         
		   		cConteudo 	:= If(nAt>0,Subs(cEndCli,1,nAt-1),cEndCli)
		   		cNum 	:= Substr(cEndCli,nAt+1)    
		   		aNovoEnd :=	AC700ALTEN(cConteudo,cNum) 
				    
				If Empty(aNovoEnd)   
		 			TMP->(dbCloseArea()) 
					Return .F.
		 		Endif
							 
				Aadd( aCpoCli, {"JA2_ENDCOB"    , aNovoEnd[1]  , Nil } )
				Aadd( aCpoCli, {"JA2_NUMCOB"    , Alltrim(aNovoEnd[2])  , Nil } )
				 
			EndIf
						
			Aadd( aCpoCli, {"JA2_CPF"    	, M->A1_CGC     , Nil } )
			Aadd( aCpoCli, {"JA2_EMAIL"  	, M->A1_EMAIL   , Nil } )
			Aadd( aCpoCli, {"JA2_RG"     	, M->A1_RG      , Nil } )
			Aadd( aCpoCli, {"JA2_DTNASC"	, M->A1_DTNASC  , Nil } )
			Aadd( aCpoCli, {"JA2_BAICOB"    , M->A1_BAIRROC  , Nil } )
    		Aadd( aCpoCli, {"JA2_CEPCOB"    , M->A1_CEPC    , Nil } )
			Aadd( aCpoCli, {"JA2_CIDCOB"    , M->A1_MUNC    , Nil } )
    		Aadd( aCpoCli, {"JA2_ESTCOB"    , M->A1_ESTC    , Nil } )
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz a gravacao do JA2 - Cadastro do Aluno                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JA2")
			dbSetOrder(5)   // JA2_FILIAL+JA2_COD+JA2_LOJA
			RecLock("JA2", !dbSeek( xFilial("JA2") + cCodCli + cLojaCli ) )
						
			For nInd := 1 To Len(aCpoCli)
				Replace &(aCpoCli[nInd,1]) With aCpoCli[nInd,2]
			Next
						
			JA2->(MsUnlock())
		EndIf                   
	EndIf	
	TMP->(dbCloseArea())
EndIf

Return(.T.) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC700ALTEN    ³ Autor ³Michelle Grecco       ³ Data ³11.05.2007´±±                                                                       
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Dialog de Alteracao do Endereço do Aluno/Responsavel Financeiro³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AC700ALTEN()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³	                                                             ³±±                                                                    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                               ³±±                                                                                                                                       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AC700ALTEN(cEndAnt, cNumAnt)                                        

Local nOpca       := 0
Local oDlg
Local oNovoEnd         
Local oNumEnd
Local cNovoEnd := cEndAnt
Local cNumEnd := cNumAnt
Local aRet := {}         


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog da Alteracao do Endereço do Aluno ou Responsavel Financeiro   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE STR0001  FROM 00,00 TO 100,500 PIXEL  //"Alteração do Endereço no Cadastro do Aluno"
@ 15,05 TO 40,250 LABEL "" OF oDlg PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereço e Número do Endereço³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 025,008 SAY STR0002 SIZE  50,07 OF oDlg PIXEL  //"Endereço"
@ 023,035 MSGET oNovoEnd VAR cNovoEnd SIZE  140,10 OF oDlg PIXEL Picture "@!" READONLY
@ 025,180 SAY STR0003 SIZE    50,07 OF oDlg PIXEL  //"Numero"
@ 023,200 MSGET oNumEnd VAR cNumEnd SIZE 30,10 OF oDlg PIXEL READONLY

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, { || nOpca := 1, oDlg:End() }, { || nOpca := 0, oDlg:End() }) CENTER
                
If nOpca == 1 
	Aadd (aRet, cNovoEnd)
	Aadd (aRet, cNumEnd)                          

EndIf

Return aRet