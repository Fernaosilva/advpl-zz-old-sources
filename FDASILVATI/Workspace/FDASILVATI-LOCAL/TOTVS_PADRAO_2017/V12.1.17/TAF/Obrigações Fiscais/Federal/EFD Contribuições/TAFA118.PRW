#INCLUDE "PROTHEUS.CH"
#Include "APWIZARD.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} 

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA118()

Local lEnd		:=	.F.

Local lJob		:=	.F.
Local nQtdThread	:=	0

Private oProcess	:=	NIL

oProcess := TAFProgress():New({|lEnd| A118PROC(@lEnd,@oProcess,lJob,nQtdThread)},"PROCESSANDO SPED CONTRIBUIÇÕES") 
oProcess:Activate()

Return( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} 

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function A118PROC(lEnd,oProcess,lJob,nQtdThread)

Local cNomeCfp		:= "SPDPISCOF" + FWGETCODFILIAL                     // Nome do arquivo CFP utilizado para resgatar inf. wizard
Local cDir			:= ""     
Local cFileDest		:= ""     
Local aLisFil		:= {}
Local aFilSel		:= {} 
Local cFilSel    	:= ""
Local nFil 			:= 0
Local cAliasQry     := GetNextAlias() 
Local lProcArq	 	:= .T.

Private aReg1010	:= {}
Private aWizard		:= {}  

                            
// ------------------------------
// Resgata informacoes da Wizard                                
// ------------------------------                              
If !lJob 
	If !XFUNLoadProf( cNomeCfp , @aWizard )	
		Return
	EndIf
Else 
	aWizard := aWizScreen
EndIf

dDataIni	:=  aWizard[1][1]	
dDataFim	:=  aWizard[1][2]	
cDir		:=	AllTrim(aWizard[1][4]) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Linux onde a barra e invertida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetRemoteType() == 2 // REMOTE_LINUX  
	If !Empty(cDir) .And. (SubStr (cDir, Len (cDir), 1)<>"/")
		cDir	+=	"/"
	EndIf
Else
	If !Empty(cDir) .And. (SubStr (cDir, Len (cDir), 1)<>"\")
		cDir	+=	"\"
	EndIf
EndIf

cFileDest	:=	AllTrim(cDir)+AllTrim(aWizard[1][5])
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Neste momento verifico se o processamento nao sera feito por Job, e se    ³
//³sim verifico se o usuario escolheu a opcao de seleciona filiais na Wizard,³
//³neste caso eu armazendo as filiais escolhidas na variavel cFilExex para   ³
//³posteriormente utilizar na query para contar os registros                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob .And. "1" $ aWizard[1][06]        
	                            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realizo a Verificacao das Filiais Selecionadas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLisFil  :=	xFunTelaFil(.T.)			
	If Empty( aLisFil )
		lProcArq := .F.
	Else				   	
	   	If Len( aLisFil ) > 0 
		    For nFil := 1 To Len( aLisFil )
		      	If ( aLisFil[nFil,1] ) 				                               		      				      		
		      		Aadd( aFilSel, {Alltrim( aLisFil[nFil,2] ),Alltrim( aLisFil[nFil,4] )} )
		      		cFilSel += "'" + Alltrim( aLisFil[nFil,2] ) + "',"
		       EndIf      
		   Next 
		   
   		   If Right( cFilSel, 1 ) == ","
			   cFilSel := Substr( cFilSel, 1, Len( cFilSel) - 1 ) 
		   EndIf  		   

		EndIf
	EndIf	 	
Else
	Aadd( aFilSel, {Alltrim( cFilAnt ), SM0->M0_CGC } )
	cFilSel := "'" + Alltrim( cFilAnt ) + "' "
EndIf   

// Verifica antes de iniciar o processamento se o diretorio selecionado existe.
If !ExistDir(cDir)	
	Aviso( "Não é possível gerar o arquivo" , "Não existe o diretório informado: " + Alltrim(cDir) + CRLF + "Selecione um diretório válido.",{"Fechar"},2)
	lProcArq := .F. 
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
//³A118SpdPC()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ     
If lProcArq          
	A118SpdPC( cAliasQry, aWizard, aFilSel, cFilSel,oProcess,cFileDest)
Else 
	oProcess:Inc1Progress( "Processamento cancelado." ) 
	oProcess:Inc2Progress( "Clique em Finalizar." )	
	oProcess:nCancel := 1
EndIf 


Return (Nil)  

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcSPDPC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0   

/*/
//-------------------------------------------------------------------     
Static Function A118SpdPC( cAliasQry, aWizard, aFilSel , cFilSel, oProcess,cFileDest)

Local	cTxtUsu		:= cFileDest
Local   cTxtSys		:= CriaTrab(,.F.)+".TXT"   
Local	nHdlTxt		:=	MsFCreate( cTxtSys )
Local 	nlI			:= 0
Local 	nTotReg		:= 1
Local   cBlocoP		:= SubStr(aWizard[1][8],1,1)   //1-Não; 2-Sim; 3-Exclusivamente  
//Local 	cRegCaixa	:= SubStr(aWizard[4][3],1,1) 
Local 	cFilBKP		:= FWGETCODFILIAL

//De acordo com o PVA, neste cenário gero apenas o Bloco I 
//do Sped Contribuições
Local  lGerBlocI     := AllTrim( SubStr( aWizard[2][4], 1, 1 ) ) == "3" 

Private aTotReg0     := {}
Private aTotReg1     := {}
Private aTotRegA     := {}
Private aTotRegD     := {}
Private aTotRegC     := {}
Private aTotRegF     := {}
Private aTotRegI     := {}
Private aTotRegM     := {}
Private aTotRegP     := {} 

If Upper( Right( Alltrim(cTxtUsu), 4 ) ) <> ".TXT"
	cTxtUsu := ( cTxtUsu + ".TXT" ) 
EndIf

//Atribui valor de objeto de tela
oProcess:Set1Progress( 7 )                             
oProcess:Set2Progress( 7 )

oProcess:Inc2Progress( "Gerando o Bloco 0... " )	

//Inicia a gravacao do bloco 0 (Zero) 
aTotReg0 := Bloco0PC( aWizard, aFilSel, nHdlTxt, lGerBlocI )

For nlI := 1 To Len( aTotReg0 )
	nTotReg += aTotReg0[nlI][2]
Next           

//Encerramento do Bloco 0
Reg0990( nHdlTxt, nTotReg )
nTotReg := 1
oProcess:Inc1Progress( "Gerando Sped Contribuições..." )	

If cBlocoP<>"3" 
	
	//De acordo com o Layout, Quando gerado o Bloco I nao devem ser gerados
	//os blocos A,C,D do Sped Contribuições
	
	//Inicia a gravacao do bloco A (Zero) 		
	oProcess:Inc2Progress( "Gerando o Bloco A... " )	
	aTotRegA := BlocoAPC( aWizard, aFilSel, nHdlTxt, lGerBlocI )
	
	For nlI := 1 To Len( aTotRegA )
		nTotReg += aTotRegA[nlI][2]
	Next                       
	
	//Encerramento do Bloco A
	RegA990( nHdlTxt, nTotReg )
	nTotReg		:= 1
	oProcess:Inc1Progress( "Gerando Sped Contribuições..." )		

	//Inicia a gravacao do bloco C 
	oProcess:Inc2Progress( "Gerando o Bloco C... " )	
	aTotRegC := BlocoCPC( aWizard, aFilSel, nHdlTxt, lGerBlocI )
	
	For nlI := 1 To Len( aTotRegC )
		nTotReg += aTotRegC[nlI][2]
	Next                      

	//Encerramento do Bloco C
	RegC990( nHdlTxt, nTotReg )
	nTotReg		:= 1  
	oProcess:Inc1Progress( "Gerando Sped Contribuições..." )	   
	
	//Inicia a Gravacao do Bloco D
	oProcess:Inc2Progress( "Gerando o Bloco D... " )	
	aTotRegD := BlocoDPC( nHdlTxt , aWizard, aFilSel, lGerBlocI )
	oProcess:Inc1Progress( "Gerando Sped Contribuições..." )	
	
	//Inicia a gravacao do bloco F 
	oProcess:Inc2Progress( "Gerando o Bloco F... " )	
	aTotRegF := BlocoF( aWizard, aFilSel, nHdlTxt )
	
	For nlI := 1 To Len( aTotRegF )
		nTotReg += aTotRegF[nlI][2]
	Next 
		
	//Encerramento do Bloco F
	RegF990( nHdlTxt, nTotReg )
	nTotReg		:= 1 
	oProcess:Inc1Progress( "Gerando Sped Contribuições..." )	 
	
	//Apenas realiza a geracao do Bloco I para periodo maior do que 01/08/2013 de acordo com layout
	If DToS( aWizard[1][1] ) >= "20130801" .And. lGerBlocI
		lGerBlocI := .T.
	Else
		lGerBlocI := .F.	
	EndIf 
		
	//Inicia a gravacao do bloco I 
	oProcess:Inc2Progress( "Gerando o Bloco I... " )	
	aTotRegI := BlocoI( aWizard, aFilSel, nHdlTxt, lGerBlocI )
	
	For nlI := 1 To Len( aTotRegI )
		nTotReg += aTotRegI[nlI][2]
	Next                       
	
	//Encerramento do Bloco I
	RegI990( nHdlTxt, nTotReg )
	nTotReg := 1
	oProcess:Inc1Progress( "Gerando Sped Contribuições..." )	   
    
	//Inicia a gravacao do bloco M             
	oProcess:Inc2Progress( "Gerando o Bloco M... " )	
	aTotRegM := BlocoM( aWizard, aFilSel, nHdlTxt, cFilSel  )
	oProcess:Inc1Progress( "Gerando Sped Contribuições..." )	 
	
	//Inicia a gravacao do bloco P 
	If cBlocoP$"1"
		oProcess:Inc2Progress( "Gerando o Bloco P... " )	
		aTotRegP := BlocoP( aWizard, aFilSel, nHdlTxt ) 
		oProcess:Inc1Progress( "Gerando Sped Contribuições..." )
		
	//Preciso gerar ao menos a abertura/encerramento do registro
	ElseIf cBlocoP$"2" 
		aTotRegP := BlocoP( aWizard, aFilSel, nHdlTxt )			 
	EndIf  
	
	//Inicia a gravacao do bloco 1  	
	oProcess:Inc2Progress( "Gerando o Bloco 1... " )	
	aTotReg1 := Bloco1PC( aWizard, aFilSel, nHdlTxt, cFilSel )  

	For nlI := 1 To Len( aTotReg1 )
		nTotReg += aTotReg1[nlI][2]
	Next                      
	
	//Encerramento do Bloco 1
	Reg1990( nHdlTxt, nTotReg ) 
	nTotReg		:= 1 
	oProcess:Inc1Progress( "Gerando Sped Contribuições..." )   	       
EndIf

//Bloco P    
If cBlocoP$"3" 
	aTotRegP := BlocoP( aWizard, aFilSel, nHdlTxt )
EndIf  

nTotReg := 1          

//CONTROLE E ENCERRAMENTO DO ARQUIVO DIGITAL
Bloco9( { aTotReg0, aTotRegA, aTotRegC, aTotRegD ,aTotRegF, aTotRegI ,aTotRegM , aTotRegP , aTotReg1 }, nHdlTxt ) 

If oProcess:nCancel = 1
	MsgAlert( "A geração do arquivo foi cancelada com sucesso!" )	
Else

	SaveTxt( nHdlTxt , cTxtSys , cTxtUsu )  
	
	oProcess:Inc1Progress( "Arquivo Gerado com Sucesso!" ) 
	oProcess:Inc2Progress( "Finalizado " )	
		
	MsgAlert( "Arquivo Gerado com Sucesso!" )
EndIf

//Restaura a Filial
cFilAnt := cFilBKP

Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegA990

Encerramento do Bloco A

@Param		nHdlTxt     -> Handle de Gravacao
			nTotReg	    -> Total do Bloco
			
@Return ( Nil )

@author Fabio V. Santana
@since	22/02/2013
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function RegA990( nHdlTxt, nTotReg )                                    
    
Local cString   := ""
Local cDelimit  := "|"
				
cString += cDelimit
cString += "A990" + cDelimit                  							   			   //01 - REG  		
cString += Alltrim( Transform( nTotReg, "@E 999999999999999999999" ) ) + cDelimit     //02 - QTD_LIN_C
cString	+= CRLF			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("A990",aTotRegA) 
					
WrtStrTxt( nHdlTxt , @cString )	

Return  ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC990

Encerramento do Bloco C

@Param		nHdlTxt     -> Handle de Gravacao
			nTotReg	    -> Total do Bloco
			
@Return ( Nil )

@author Fabio V. Santana
@since	22/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC990( nHdlTxt, nTotReg )                                    
    
Local cString   := ""
Local cDelimit  := "|"
				
cString += cDelimit
cString += "C990" + cDelimit                  							   			   //01 - REG  		
cString += Alltrim( Transform( nTotReg, "@E 999999999999999999999" ) ) + cDelimit     //02 - QTD_LIN_C
cString	+= CRLF			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("C990",aTotRegC) 		
			
WrtStrTxt( nHdlTxt , @cString )	

Return  ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF990

Encerramento do Bloco F

@Param		nHdlTxt     -> Handle de Gravacao
			nTotReg	    -> Total do Bloco
			
@Return ( Nil )

@author Fabio V. Santana
@since	22/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegF990( nHdlTxt, nTotReg )                                    
    
Local cString   := ""
Local cDelimit  := "|"
				
cString += cDelimit
cString += "F990" + cDelimit                  							   			   //01 - REG  		
cString += Alltrim( Transform( nTotReg, "@E 999999999999999999999" ) ) + cDelimit     //02 - QTD_LIN_C
cString	+= CRLF			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("F990",aTotRegF) 		
			
WrtStrTxt( nHdlTxt , @cString )	

Return  ( Nil )  

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0990

Encerramento do Bloco 0

@Param		nHdlTxt     -> Handle de Gravacao
			nTotReg	    -> Total do Bloco
			
@Return ( Nil )

@author Fabio V. Santana
@since	22/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg0990( nHdlTxt, nTotReg )                                    
    
Local cString   := ""
Local cDelimit  := "|"
				
cString += cDelimit
cString += "0990" + cDelimit                  							   			   //01 - REG  		
cString += Alltrim( Transform( nTotReg, "@E 999999999999999999999" ) ) + cDelimit     //02 - QTD_LIN_C
cString	+= CRLF			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("0990",aTotReg0) 		
			
WrtStrTxt( nHdlTxt , @cString )	

Return  ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg1990

Encerramento do Bloco 1

@Param		nHdlTxt     -> Handle de Gravacao
			nTotReg	    -> Total do Bloco
			
@Return ( Nil )

@author Fabio V. Santana
@since	22/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg1990( nHdlTxt, nTotReg )                                    
    
Local cString   := ""
Local cDelimit  := "|"
				
cString += cDelimit
cString += "1990" + cDelimit                  							   			   //01 - REG  		
cString += Alltrim( Transform( nTotReg, "@E 999999999999999999999" ) ) + cDelimit     //02 - QTD_LIN_C
cString	+= CRLF			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("1990",aTotReg1) 		
			
WrtStrTxt( nHdlTxt , @cString )	

Return  ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegI990

Encerramento do Bloco I

@Param		nHdlTxt     -> Handle de Gravacao
			nTotReg	    -> Total do Bloco
			
@Return ( Nil )

@author Fabio V. Santana
@since	22/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegI990( nHdlTxt, nTotReg )                                    
    
Local cString   := ""
Local cDelimit  := "|"
				
cString += cDelimit
cString += "I990" + cDelimit                  							   			   //01 - REG  		
cString += Alltrim( Transform( nTotReg, "@E 999999999999999999999" ) ) + cDelimit     //02 - QTD_LIN_C
cString	+= CRLF			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("I990",aTotRegC) 		
			
WrtStrTxt( nHdlTxt , @cString )	

Return  ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} A118GetTrib

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------		
Function A118GetTrib(aTribIte,cAliasQry,cReg,aTribNf)

Default aTribNF	:= {0,0,0,0,0,0}
Default cReg := "C100"  

If cReg == "C400"
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valores Referentes a PIS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasQry)->C3S_CODIGO == "06"	
	
		aTribIte[12] := (cAliasQry)->C6K_CST    // 12 - CST_PIS 
		aTribIte[13] += (cAliasQry)->C6K_VLRBC  // 13 - VL_BC_PIS							
		aTribIte[14] := (cAliasQry)->C6K_ALQPRD // 14 - ALIQ_PIS	        	
		aTribIte[15] += (cAliasQry)->C6K_QTDBC  // 15 - QUANT_BC_PIS
		aTribIte[16] += (cAliasQry)->C6K_ALQQTD // 16 - ALIQ_PIS_QUANT
		aTribIte[17] += (cAliasQry)->C6K_VLRTRB // 17 - VL_PIS
		aTribIte[31] += (cAliasQry)->C6J_VLRITE // 31 - VL_ITEM		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valores Referentes a COFINS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf (cAliasQry)->C3S_CODIGO == "07"	

		aTribIte[18] := (cAliasQry)->C6K_CST     // 18 - CST_COFINS 
		aTribIte[19] += (cAliasQry)->C6K_VLRBC   // 19 - VL_BC_COFINS	
		aTribIte[20] := (cAliasQry)->C6K_ALQPRD  // 20 - ALIQ_COFINS				
		aTribIte[21] += (cAliasQry)->C6K_QTDBC	  // 21 - QUANT_BC_COFINS
		aTribIte[22] += (cAliasQry)->C6K_ALQQTD  // 22 - ALIQ_COFINS_QUANT
		aTribIte[23] += (cAliasQry)->C6K_VLRTRB  // 23 - VL_COFINS		
		aTribIte[32] += (cAliasQry)->C6J_VLRITE  // 32 - VL_ITEM
										
	EndIf
	
ElseIf cReg == "C800"
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valores Referentes a PIS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasQry)->C3S_CODIGO == "06"	
	
		aTribIte[02] := (cAliasQry)->C5T_VLRPAU    	// 12 - CST_PIS 
		aTribIte[12] := (cAliasQry)->C5T_CST    	// 12 - CST_PIS 
		aTribIte[13] += (cAliasQry)->C5T_BASE  	// 13 - VL_BC_PIS							
		aTribIte[14] := (cAliasQry)->C5T_ALIQ 		// 14 - ALIQ_PIS	        	
		aTribIte[15] += (cAliasQry)->C5T_BASEQT  	// 15 - QUANT_BC_PIS
		aTribIte[16] += (cAliasQry)->C5T_ALIQQT 	// 16 - ALIQ_PIS_QUANT
		aTribIte[17] += (cAliasQry)->C5T_VALOR 	// 17 - VL_PIS		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valores Referentes a COFINS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf (cAliasQry)->C3S_CODIGO == "07"	

		aTribIte[03] := (cAliasQry)->C5T_VLRPAU    	// 12 - CST_PIS 	
		aTribIte[18] := (cAliasQry)->C5T_CST    	// 18 - CST_COFINS
		aTribIte[19] += (cAliasQry)->C5T_BASE  	// 19 - VL_BC_COFINS
		aTribIte[20] := (cAliasQry)->C5T_ALIQ 		// 20 - ALIQ_COFINS
		aTribIte[21] += (cAliasQry)->C5T_BASEQT  	// 21 - QUANT_BC_COFINS
		aTribIte[22] += (cAliasQry)->C5T_ALIQQT 	// 22 - ALIQ_COFINS_QUANT
		aTribIte[23] += (cAliasQry)->C5T_VALOR 	// 23 - VL_COFINS
									
	EndIf	

ElseIf cReg $ "C100|C175"
	
	If cReg == "C100"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valores Referentes a ICMS ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAliasQry)->C3S_CODIGO == "02"
			
			aTribIte[01] := (cAliasQry)->C35_CST 			// 01 - CST_ICMS 
			aTribIte[02] += (cAliasQry)->C35_BASE			// 02 - VL_BC_ICMS	
			aTribIte[03] := (cAliasQry)->C35_ALIQ	   		// 03 - ALIQ_ICMS		
			aTribIte[04] += (cAliasQry)->C35_VALOR			// 04 - VL_ICMS     
			
			aTribNF[01] += (cAliasQry)->C35_BASE			// 02 - VL_BC_ICMS	
			aTribNF[02] += (cAliasQry)->C35_VALOR			// 04 - VL_ICMS     
			 	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valores Referentes a ICMS ST     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		
		ElseIf (cAliasQry)->C3S_CODIGO == "04"	
						  
			aTribIte[05] += (cAliasQry)->C35_BASE			// 05 - VL_BC_ICMS_ST
			aTribIte[06] := (cAliasQry)->C35_ALIQ	   		// 06 - ALIQ_ST
			aTribIte[07] += (cAliasQry)->C35_VALOR		// 07 - VL_ICMS_ST       
			
			aTribNF[03] += (cAliasQry)->C35_BASE			// 05 - VL_BC_ICMS_ST
			aTribNF[04] += (cAliasQry)->C35_VALOR		// 07 - VL_ICMS_ST       

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valores Referentes a IPI³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (cAliasQry)->C3S_CODIGO == "05"	
		          
			aTribIte[08] := (cAliasQry)->C35_CST 			// 08 - CST_IPI
			aTribIte[09] += (cAliasQry)->C35_BASE			// 09 - VL_BC_IPI
			aTribIte[10] := (cAliasQry)->C35_ALIQ	   		// 10 - ALIQ_IPI
			aTribIte[11] += (cAliasQry)->C35_VALOR		// 11 - VL_IPI
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valores Referentes a ISS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (cAliasQry)->C3S_CODIGO == "01"	
		
			aTribIte[24] += (cAliasQry)->C35_VALOR
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valores Referentes a Retencao de Pis³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (cAliasQry)->C3S_CODIGO == "10"	
		
			aTribIte[25] += (cAliasQry)->C35_VALOR
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valores Referentes a Retencao de Cofins³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (cAliasQry)->C3S_CODIGO == "11"	
		
			aTribIte[26] += (cAliasQry)->C35_VALOR 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valores Referentes a PIS ST³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIF (cAliasQry)->C3S_CODIGO == "08"	
		  
			aTribIte[27] += (cAliasQry)->C35_VALOR
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valores Referentes a COFINS ST³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIF (cAliasQry)->C3S_CODIGO == "09"						
		
			aTribIte[28] += (cAliasQry)->C35_VALOR
		
		EndIf
		
	Endif
	
	If cReg $ "C100|C175"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valores Referentes a PIS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAliasQry)->C3S_CODIGO == "06"	
		
			aTribIte[12] := (cAliasQry)->C35_CST    	// 12 - CST_PIS 
			aTribIte[13] += (cAliasQry)->C35_BASE  	// 13 - VL_BC_PIS							
			aTribIte[14] := (cAliasQry)->C35_ALIQ  	// 14 - ALIQ_PIS	        	
			aTribIte[15] += (cAliasQry)->C35_BASEQT 	// 15 - QUANT_BC_PIS
			aTribIte[16] += (cAliasQry)->C35_ALIQQT	// 16 - ALIQ_PIS_QUANT
			aTribIte[17] += (cAliasQry)->C35_VALOR 	// 17 - VL_PIS		
			
			aTribNF[05] += (cAliasQry)->C35_VALOR 	// 17 - VL_PIS		
							 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valores Referentes a COFINS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf (cAliasQry)->C3S_CODIGO == "07"	
		
			aTribIte[18] := (cAliasQry)->C35_CST    // 18 - CST_COFINS 
			aTribIte[19] += (cAliasQry)->C35_BASE   // 19 - VL_BC_COFINS	
			aTribIte[20] := (cAliasQry)->C35_ALIQ   // 20 - ALIQ_COFINS				
			aTribIte[21] += (cAliasQry)->C35_BASEQT // 21 - QUANT_BC_COFINS
			aTribIte[22] += (cAliasQry)->C35_ALIQQT // 22 - ALIQ_COFINS_QUANT
			aTribIte[23] += (cAliasQry)->C35_VALOR  // 23 - VL_COFINS		
	
			aTribNF[06] += (cAliasQry)->C35_VALOR 	// 17 - VL_PIS
		Endif
				
	Endif
	
	If cReg== "C175"

		aTribIte[29] += (cAliasQry)->C30_VLRITE
		aTribIte[30] += (cAliasQry)->C30_VLDESC
	
	Endif
EndIf

Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} QrySPED

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/  
//-------------------------------------------------------------------
Function T118Qry( cAliasQry , nOpc, aWizard, cAlias, cFilSel, lConsolid, cCNPJ )              

Local   cWhere 	   := " "
Local   cWhere02   := " " 
Local   cWhere03   := " " 
Local   cWhere04   := " " 
Local   cWhere05   := " " 
Local   cSelect	   := " " 
Local   cOrderBy   := " "   
Local   cGroup	   := " "  
Local   cUnion	   := " "  
Local   cUnion02   := " "  
Local   cUnion03   := " "  
Local   cUnion04   := " "  
Local   cUnion05   := " "  
Local   xRet	   := NIL 
Local   cJoin 	   := " " 
Local 	dDataIni   := aWizard[01][01]
Local   dDataFim   := aWizard[01][02]	
Local 	cTpTrb		:= "" // Tipo do tributo 1-PIS / 2-COFINS
Local 	cSubQry		:= "" 

Default nOpc 	   := 0   

If cAlias == "C6O"

	cSelect := " SubString(C6O.C6O_PERIOD,1,6) C6O_PERIOD , SUM(C6O.C6O_NCTRMI) C6O_NCTRMI, "
	cSelect += " SUM(C6O.C6O_NCNTMI) C6O_NCNTMI, SUM(C6O.C6O_NCME) C6O_NCME, SUM(C6O.C6O_CUMUL) C6O_CUMUL, SUM(C6O.C6O_TOTAL) AS C6O_TOTAL "
  
	cJoin := RetSqlName('C6O') + " C6O "   
 
	cWhere := " C6O.C6O_PERIOD >= '" + DTOS(dDataIni) + "' AND C6O.C6O_PERIOD <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C6O.C6O_FILIAL = '" + xFilial("C6O") + "' "
	cWhere += " AND C6O.D_E_L_E_T_ = '' " 
 
	cGroup := "GROUP BY  SubString(C6O.C6O_PERIOD,1,6)"	    

ElseIf cAlias == "C1Z"

	cSelect := " SubString(C1Z.C1Z_PERIOD,1,4) C1Z_PERIOD , C1Z.C1Z_MESDIS, C1Z.C1Z_INFCOM "
  
	cJoin := RetSqlName('C1Z') + " C1Z "   
 
	cWhere := " SubString(C1Z.C1Z_PERIOD,1,4) >= '" + SubStr(DTOS(dDataIni),1,4) + "' AND SubString(C1Z.C1Z_PERIOD,1,4) <='" + SubStr(DTOS(dDataFim),1,4) + "' "
	cWhere += " AND C1Z.C1Z_FILIAL = '" + xFilial("C1Z") + "' "
	cWhere += " AND C1Z.D_E_L_E_T_ = '' "  
                                         
Elseif cAlias == "C2K"

	cSelect := " C2K.R_E_C_N_O_ C2KREC, SubString(C2K.C2K_PERIOD,1,6) C2K_PERIOD , SUM(C2K.C2K_RECTOT) C2K_RECTOT, "
	cSelect += " SUM(C2K.C2K_RECATI) C2K_RECATI, SUM(C2K.C2K_OUTREC) C2K_OUTREC, C2K.C2K_CODIGO"
  
	cJoin := RetSqlName('C2K') + " C2K " 
 
	cWhere := " C2K.C2K_PERIOD >= '" + DTOS(dDataIni) + "' AND C2K.C2K_PERIOD <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C2K.C2K_FILIAL = '" + xFilial("C2K") + "' "
	cWhere += " AND C2K.D_E_L_E_T_ = '' "  
 
 	If(Upper(AllTrim(TcGetDB())) $ ("INFORMIX|"))
 		// No informix não pode ter o substring no group by
		cGroup := "GROUP BY  C2K.C2K_PERIOD, C2K.C2K_CODIGO,C2K.R_E_C_N_O_"	 
	Else
		cGroup := "GROUP BY  SubString(C2K.C2K_PERIOD,1,6), C2K.C2K_CODIGO,C2K.R_E_C_N_O_"
	EndIf		
	
ElseIf cAlias == "C1H" 

	cSelect := " DISTINCT C1H.C1H_FILIAL, C1H.C1H_CODPAR, C1H.C1H_NOME, C09.C09_UF ,C09.C09_CODIGO ,C07.C07_CODIGO, C1H.C1H_CNPJ, C1H.C1H_CPF, C1H.C1H_CODPAI, " //C08.C08_CODIGO,
	cSelect += " C1H.C1H_IE, C1H.C1H_SUFRAM, C1H.C1H_END, C1H.C1H_NUM, C1H.C1H_COMPL, C1H.C1H_BAIRRO" //, C1I.C1I_DTALT, C1R.C1R_CODIGO, C1I.C1I_CTDANT "
	
	cJoin :=  RetSqlName('C20') + " C20 "
	cJoin += " JOIN " + RetSqlName( "C1H" ) + " C1H ON ( C1H.C1H_FILIAL = '" + xFilial( "C1H" ) + "' AND C1H.C1H_ID = C20.C20_CODPAR       AND C1H.D_E_L_E_T_ = '' ) "
	//cJoin += " LEFT JOIN " + RetSqlName( "C1I" ) + " C1I ON ( C1I.C1I_FILIAL = '" + xFilial( "C1I" ) + "' AND C1I.C1I_ID = C1H.C1H_ID           AND C1I.D_E_L_E_T_ = '' ) "
	//cJoin += " LEFT JOIN " + RetSqlName( "C1R" ) + " C1R ON ( C1R.C1R_FILIAL = '" + xFilial( "C1R" ) + "' AND C1R.C1R_ID = C1I.C1I_NRCAMP       AND C1R.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C07" ) + " C07 ON ( C07.C07_FILIAL = '" + xFilial( "C07" ) + "' AND C07.C07_ID = C1H.C1H_CODMUN       AND C07.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName( "C09" ) + " C09 ON ( C09.C09_FILIAL = '" + xFilial( "C09" ) + "' AND C09.C09_ID = C1H.C1H_UF           AND C09.D_E_L_E_T_ = '' ) " 

	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" 		 + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     

	cWhere += " AND C20.C20_CHVNF IN (SELECT DISTINCT(C2F.C2F_CHVNF) "
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '01', '06','07','08','09','10','11','14','15' ) ) "

	//Union com a tabela C3B	
	cUnion02 := RetSqlName("C3B") + " C3B " 
	cUnion02 += " JOIN " + RetSqlName( "C1H" ) + " C1H ON ( C1H.C1H_FILIAL = '" + xFilial( "C1H" ) + "' AND C1H.C1H_ID = C3B.C3B_CODPAR  AND C1H.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C1I" ) + " C1I ON ( C1I.C1I_FILIAL = '" + xFilial( "C1I" ) + "' AND C1I.C1I_ID = C1H.C1H_ID      AND C1I.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C1R" ) + " C1R ON ( C1R.C1R_FILIAL = '" + xFilial( "C1R" ) + "' AND C1R.C1R_ID = C1I.C1I_NRCAMP  AND C1R.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C07" ) + " C07 ON ( C07.C07_FILIAL = '" + xFilial( "C07" ) + "' AND C07.C07_ID = C1H.C1H_CODMUN  AND C07.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C09" ) + " C09 ON ( C09.C09_FILIAL = '" + xFilial( "C09" ) + "' AND C09.C09_ID = C1H.C1H_UF      AND C09.D_E_L_E_T_ = '' ) "
			
	cWhere02 := " C3B.C3B_DTOPER >= '" + DTOS(dDataIni) + "' AND C3B.C3B_DTOPER <='" + DTOS(dDataFim) + "' "
	cWhere02 += " AND C3B.C3B_FILIAL = '" + xFilial("C3B") + "' "
	cWhere02 += " AND C3B.D_E_L_E_T_ = '' " 
	
	//Union com a tabela C5F
	cUnion03 := RetSqlName("C5F") + " C5F " 
	cUnion03 += " JOIN " + RetSqlName( "C5G" ) + " C5G ON ( C5G.C5G_FILIAL = '" + xFilial( "C5G" ) + "' AND C5G.C5G_ID = C5F.C5F_ID AND C5G.D_E_L_E_T_  = '' ) "
	cUnion03 += " JOIN " + RetSqlName( "C6P" ) + " C6P ON ( C6P.C6P_FILIAL = '" + xFilial( "C6P" ) + "' AND C6P.C6P_ID = C5G.C5G_ID AND C6P.C6P_CDPAR = C5G.C5G_CDPAR AND C6P.C6P_CODMOD = C5G.C5G_CODMOD AND C6P.C6P_SER = C5G.C5G_SER AND C6P.C6P_SUBSER = C5G.C5G_SUBSER AND C6P.C6P_NUMDOC = C5G.C5G_NUMDOC AND C6P.C6P_DTOPER = C5G.C5G_DTOPER AND C6P.D_E_L_E_T_  = '' ) "
	cUnion03 += " JOIN " + RetSqlName( "C1H" ) + " C1H ON ( C1H.C1H_FILIAL = '" + xFilial( "C1H" ) + "' AND C1H.C1H_ID = C5G.C5G_CDPAR AND C1H.D_E_L_E_T_  = '' ) "	
	cUnion03 += " LEFT JOIN " + RetSqlName( "C1I" ) + " C1I ON ( C1I.C1I_FILIAL = '" + xFilial( "C1I" ) + "' AND C1I.C1I_ID = C1H.C1H_ID      AND C1I.D_E_L_E_T_ = '' ) "
	cUnion03 += " LEFT JOIN " + RetSqlName( "C1R" ) + " C1R ON ( C1R.C1R_FILIAL = '" + xFilial( "C1R" ) + "' AND C1R.C1R_ID = C1I.C1I_NRCAMP  AND C1R.D_E_L_E_T_ = '' ) "
	cUnion03 += " LEFT JOIN " + RetSqlName( "C07" ) + " C07 ON ( C07.C07_FILIAL = '" + xFilial( "C07" ) + "' AND C07.C07_ID = C1H.C1H_CODMUN  AND C07.D_E_L_E_T_ = '' ) "
	cUnion03 += " LEFT JOIN " + RetSqlName( "C09" ) + " C09 ON ( C09.C09_FILIAL = '" + xFilial( "C09" ) + "' AND C09.C09_ID = C1H.C1H_UF      AND C09.D_E_L_E_T_ = '' ) "	
	
	cWhere03 := " C5F.C5F_PERIOD >= '" + DTOS(dDataIni) + "' AND C5F.C5F_PERIOD <='" + DTOS(dDataFim) + "' AND "
	cWhere03 += " C5F.C5F_FILIAL = '" + xFilial("C5F") + "' "
	cWhere03 += " AND C5F.D_E_L_E_T_ = '' " 		
		
	//Union com a tabela C5J		
	cUnion04 := RetSqlName("C5J") + " C5J " 
	cUnion04 += " JOIN " + RetSqlName( "C5K" ) + " C5K ON ( C5K.C5K_FILIAL = '" + xFilial( "C5K" ) + "' AND C5J.C5J_ID = C5K.C5K_ID 		AND C5K.D_E_L_E_T_  = '' ) "
	cUnion04 += " JOIN " + RetSqlName( "C1H" ) + " C1H ON ( C1H.C1H_FILIAL = '" + xFilial( "C1H" ) + "' AND C1H.C1H_ID = C5K.C5K_CDPAR   	AND C1H.D_E_L_E_T_  = '' ) "	
	cUnion04 += " LEFT JOIN " + RetSqlName( "C1I" ) + " C1I ON ( C1I.C1I_FILIAL = '" + xFilial( "C1I" ) + "' AND C1I.C1I_ID = C1H.C1H_ID      	AND C1I.D_E_L_E_T_ = '' ) "
	cUnion04 += " LEFT JOIN " + RetSqlName( "C1R" ) + " C1R ON ( C1R.C1R_FILIAL = '" + xFilial( "C1R" ) + "' AND C1R.C1R_ID = C1I.C1I_NRCAMP  	AND C1R.D_E_L_E_T_ = '' ) "
	cUnion04 += " LEFT JOIN " + RetSqlName( "C07" ) + " C07 ON ( C07.C07_FILIAL = '" + xFilial( "C07" ) + "' AND C07.C07_ID = C1H.C1H_CODMUN  	AND C07.D_E_L_E_T_ = '' ) "
	cUnion04 += " LEFT JOIN " + RetSqlName( "C09" ) + " C09 ON ( C09.C09_FILIAL = '" + xFilial( "C09" ) + "' AND C09.C09_ID = C1H.C1H_UF      	AND C09.D_E_L_E_T_ = '' ) "	

	cWhere04 := " C5J.C5J_PERMOV >= '" + DTOS(dDataIni) + "' AND C5J.C5J_PERMOV <='" + DTOS(dDataFim) + "' AND "
	cWhere04 += " C5J.C5J_FILIAL = '" + xFilial("C5J") + "' "
	cWhere04 += " AND C5J.D_E_L_E_T_ = '' "     		
	 		
	cOrderBy := " C1H_CODPAR "

ElseIf cAlias == "C1N"

	cSelect := " DISTINCT C1N.C1N_FILIAL, C1N.C1N_CODNAT, C1N.C1N_DESNAT "
    
	cJoin :=  RetSqlName('C20') + " C20 "
	cJoin += " JOIN " + RetSqlName('C30') + " C30 ON (C30.C30_FILIAL  = '" + xFilial( "C30" ) + "' AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_= ' ') "		
	cJoin += " JOIN " + RetSqlName('C1N') + " C1N ON (C1N.C1N_FILIAL  = '" + xFilial( "C1N" ) + "' AND C1N.C1N_ID = C30.C30_NATOPE AND C1N.D_E_L_E_T_ = ' ' ) "    

	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" 		 + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     

	cWhere += " AND C20.C20_CHVNF IN (SELECT DISTINCT(C2F.C2F_CHVNF) "
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) )"
	
	cOrderbY := " ORDER BY C1N.C1N_CODNAT "
			
ElseIf cAlias == "C3Q" 

	cSelect := " DISTINCT C3Q.C3Q_FILIAL, C3Q.C3Q_CODINF , C3Q.C3Q_TXTCOM"
	
	cJoin :=  RetSqlName('C20') + " C20 "
	cJoin += " JOIN " + RetSqlName( "C21" ) + " C21 ON ( C21.C21_FILIAL = '" + xFilial( "C21" ) + "' AND C21.C21_CHVNF = C20.C20_CHVNF AND C21.D_E_L_E_T_ = '' ) "
	cJoin += " JOIN " + RetSqlName( "C3Q" ) + " C3Q ON ( C3Q.C3Q_FILIAL = '" + xFilial( "C3Q" ) + "' AND C3Q.C3Q_ID = C21.C21_CODINF   AND C3Q.D_E_L_E_T_ = '' ) "
	
//	cWhere := " C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='" + DTOS(dDataFim) + "' "
	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     

	cWhere += " AND C20.C20_CHVNF IN (SELECT DISTINCT(C2F.C2F_CHVNF) "
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) )"
	
	cOrderBy := " ORDER BY C3Q.C3Q_CODINF " 

/*ElseIf cAlias == "C1O"

	*************************************************
	-- ESTA QUERY FOI TRANSFERIDA PARA O FONTE
	-- TAFXSPD0 POIS NECESSITA DE UMA QUANTIDADE
	-- MUITO GRANDE DE UNIONS
	*************************************************

	cSelect := 	"DISTINCT C1O.C1O_FILIAL,C1O.C1O_CODIGO,C1O.C1O_DTALT,C1O.C1O_CODNAT,C1O.C1O_INDCTA,C1O.C1O_NIVEL,C1O.C1O_DESCRI,C1O.C1O_CTAREF,C1O.C1O_CNPJ, C2R.C2R_CODIGO "
	
	cJoin :=  RetSqlName('C20') + " C20 "
	cJoin += " INNER JOIN " + RetSqlName('C30') + " C30 ON (C30.C30_FILIAL  = '" + xFilial( "C30" ) + "' AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_= ' ') "		
	cJoin += " INNER JOIN " + RetSqlName('C1O') + " C1O ON (C1O.C1O_FILIAL  = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C30.C30_CTACTB AND C1O.D_E_L_E_T_= ' ') "		
	cJoin += " INNER JOIN " + RetSqlName('C2R') + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "		

	cWhere := " ( ( C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "' ) OR "
	cWhere += "   ( C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '"+ DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "' ) ) "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     
	cWhere += " AND C20.C20_CHVNF IN ( "
	cWhere += " 	SELECT DISTINCT( C2F.C2F_CHVNF ) "
 	cWhere += "		FROM " + RetSqlName( 'C2F' ) + " C2F "
	cWhere += " 	LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " 	WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) )"

	cUnion02 := RetSqlName("C3B") + " C3B "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C3B.C3B_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "	
	cWhere02  := " C3B.C3B_DTOPER BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "  
	cWhere02  += " C3B.C3B_FILIAL = '" + xFilial("C3B") + "' AND C3B.D_E_L_E_T_= ' '  "
	
	cOrderBy  := "C1O_FILIAL,C1O_CODIGO"
*/
ElseIf cAlias == "C1P"

	cSelect := 	"DISTINCT C1P.C1P_FILIAL, C1P.C1P_CODCUS,C1P.C1P_DTALT,C1P.C1P_CCUS " 
	
	cJoin :=  RetSqlName('C20') + " C20 "
	cJoin += " JOIN " + RetSqlName('C30') + " C30 ON (C30.C30_FILIAL  = '" + xFilial( "C30" ) + "' AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_= ' ') "		
	cJoin += " JOIN " + RetSqlName('C1P') + " C1P ON (C1P.C1P_FILIAL  = '" + xFilial( "C1P" ) + "' AND C1P.C1P_ID = C30.C30_CCUSTO AND C1P.D_E_L_E_T_= ' ') "		

	cWhere := " ( ( C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += "   ( C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '"+ DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "') ) "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "
	cWhere += " AND C20.C20_CHVNF = ( "
	cWhere += "		SELECT DISTINCT(C2F.C2F_CHVNF) "
	cWhere += " 	FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " 	LEFT JOIN " + RetSqlName('C3S') + " C3S ON ( 
	cWhere += "			C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ' ) "
	cWhere += " 	WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND "
	cWhere += "			  C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) )"	
	
	cUnion := RetSqlName("C3B") + " C3B "
	cUnion += " JOIN " + RetSqlName( "C1P" ) + " C1P ON ( C1P.C1P_FILIAL = '" + xFilial( "C1P" ) + "' AND C1P.C1P_ID = C3B.C3B_CODCUS AND C1P.D_E_L_E_T_ = '' ) " 
	
	cWhere02  := " C3B.C3B_DTOPER BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "  
	cWhere02  += " C3B.C3B_FILIAL = '" + xFilial("C3B") + "' AND C3B.D_E_L_E_T_= ' '  "
	
	cOrderBy := "C1P_FILIAL, C1P_CODCUS"
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Unidade de Medida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cAlias == "C1J"
	
	cSelect := " DISTINCT C1J.C1J_FILIAL, C1J.C1J_CODIGO, C1J.C1J_DESCRI
	
	cJoin := RetSqlName("C20") + " C20 "
	cJoin += " JOIN " + RetSqlName( "C30" ) + " C30 ON ( C30.C30_FILIAL = '" + xFilial( "C30" ) + "' AND C30.C30_CHVNF   = C20.C20_CHVNF   AND C30.D_E_L_E_T_ = '' ) "
	cJoin += " JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial( "C1L" ) + "' AND C1L.C1L_ID      = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "
	cJoin += " JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' AND C1J.C1J_ID = C1L.C1L_UM      AND C1J.D_E_L_E_T_ = '' ) "
		                                
	cUnion02 := RetSqlName("C20") + " C20 "		
	cUnion02 += " JOIN " + RetSqlName( "C30" ) + " C30 ON ( C30.C30_FILIAL = '" + xFilial( "C30" ) + "' AND C30.C30_CHVNF 	= C20.C20_CHVNF   AND C30.D_E_L_E_T_ = '' ) "
	cUnion02 += " JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial( "C1L" ) + "' AND C1L.C1L_ID  	= C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	
	cUnion02 += " JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' AND C1J.C1J_ID 	= C30.C30_UM      AND C1J.D_E_L_E_T_ = '' ) "
	
	cUnion03 := RetSqlName( "C6G" ) + " C6G "
	cUnion03 += "	LEFT JOIN " + RetSqlName( "C6I" ) + " C6I ON ( C6I.C6I_FILIAL = '" + xFilial( "C6I" ) + "' AND C6G.C6G_ID = C6I.C6I_ID AND C6G.C6G_DTMOV = C6I.C6I_DTMOV AND C6I.D_E_L_E_T_ = '' ) "
	cUnion03 += "	LEFT JOIN " + RetSqlName( "C6J" ) + " C6J ON ( C6J.C6J_FILIAL = '" + xFilial( "C6J" ) + "' AND C6I.C6I_ID = C6J.C6J_ID AND C6I.C6I_DTMOV = C6J.C6J_DTMOV AND C6I.C6I_CMOD = C6J.C6J_CMOD AND C6I.C6I_CODSIT = C6J.C6J_CODSIT AND C6I.C6I_NUMDOC = C6J.C6J_NUMDOC AND C6I.C6I_DTEMIS = C6J.C6J_DTEMIS AND C6J.D_E_L_E_T_ = '' ) 	"
	cUnion03 += "	JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial( "C1L" ) + "' AND C1L.C1L_ID  = C6J.C6J_IT  AND C1L.D_E_L_E_T_ = '' ) "
	cUnion03 += "	JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' AND C1J.C1J_ID = C1L.C1L_UM AND C1J.D_E_L_E_T_ = '' ) "		 	 
	
	cUnion04 := RetSqlName( "C6G" ) + " C6G "
	cUnion04 += "	LEFT JOIN " + RetSqlName( "C6I" ) + " C6I ON ( C6I.C6I_FILIAL = '" + xFilial( "C6I" ) + "' AND C6G.C6G_ID = C6I.C6I_ID AND C6G.C6G_DTMOV = C6I.C6I_DTMOV AND C6I.D_E_L_E_T_ = '' ) "
	cUnion04 += "	LEFT JOIN " + RetSqlName( "C6J" ) + " C6J ON ( C6J.C6J_FILIAL = '" + xFilial( "C6J" ) + "' AND C6I.C6I_ID = C6J.C6J_ID AND C6I.C6I_DTMOV = C6J.C6J_DTMOV AND C6I.C6I_CMOD = C6J.C6J_CMOD AND C6I.C6I_CODSIT = C6J.C6J_CODSIT AND C6I.C6I_NUMDOC = C6J.C6J_NUMDOC AND C6I.C6I_DTEMIS = C6J.C6J_DTEMIS AND C6J.D_E_L_E_T_ = '' ) 	"
	cUnion04 += "	JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial( "C1L" ) + "' AND C1L.C1L_ID  = C6J.C6J_IT  	AND C1L.D_E_L_E_T_ = '' ) "
	cUnion04 += "	JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' AND C1J.C1J_ID = C6J.C6J_UNDITE  AND C1J.D_E_L_E_T_ = '' ) "		 	
	
//	cWhere := " C20.C20_DTES >= '" + DToS( dDataIni ) + "' AND C20.C20_DTES <='" + DToS( dDataFim ) + "' AND "
	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" 		 + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' AND "	
	cWhere += " C20.D_E_L_E_T_ = '' "
    
	cWhere02 := " C30.C30_UM <> C1L.C1L_UM AND "
//	cWhere02 += " C20.C20_DTES >= '" + DToS( dDataIni ) + "' AND C20.C20_DTES <='" + DToS( dDataFim ) + "' AND "
	cWhere02 += " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere02 += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere02 += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' AND "	
	cWhere02 += " C20.D_E_L_E_T_ = '' "
		                                                                                                                         	
	cWhere03 := " C6G.C6G_DTMOV >= '" + DTOS( dDataIni ) + "' AND C6G.C6G_DTMOV <='" + DTOS( dDataFim ) + "' AND "
	cWhere03 += " C6G.C6G_FILIAL = '" + xFilial("C6G") + "' AND "	
	cWhere03 += " C6G.D_E_L_E_T_ = '' "    
                                                  
	cWhere04 := " C6J.C6J_UNDITE <> C1L.C1L_UM AND "
	cWhere04 += " C6G.C6G_DTMOV >= '" + DTOS( dDataIni ) + "' AND C6G.C6G_DTMOV <='" + DTOS( dDataFim ) + "' AND "
	cWhere04 += " C6G.C6G_FILIAL = '" + xFilial("C6G") + "' AND "	
	cWhere04 += " C6G.D_E_L_E_T_ = '' "    
					
	cOrderBy := " C1J_CODIGO "	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Produtos e Servicos / Alteracao Produtos e Servicos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cAlias == "C1L"
				
	cSelect := " DISTINCT C1L.C1L_FILIAL, C1L.C1L_CODIGO, C1L.C1L_DESCRI, C1L.C1L_CODBAR, C1J.C1J_FILIAL, C1J.C1J_CODIGO, C2M.C2M_CODIGO,  C0A.C0A_CODIGO, C0A.C0A_EXNCM, "
	cSelect += " C3Z.C3Z_CODIGO, C0B.C0B_CODIGO, C1L.C1L_ALQICM, C1L.C1L_DTINCL, C1M.C1M_DTALT , C1M.C1M_CTDANT,  C2Q.C2Q_NUMCPO, C0G.C0G_CODIGO, "
	cSelect += " C3X.C3X_CODGRU, C3X.C3X_DESCRI, C3V.C3V_CODIGO "
	
	cJoin := RetSqlName("C20") + " C20 "
	cJoin += " JOIN " + RetSqlName( "C30" ) + " C30 ON ( C30.C30_FILIAL = '" + xFilial( "C30" ) + "' AND C30.C30_CHVNF  = C20.C20_CHVNF   AND C30.D_E_L_E_T_ = '' ) "
	cJoin += " JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial( "C1L" ) + "' AND C1L.C1L_ID     = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C1M" ) + " C1M ON ( C1M.C1M_FILIAL = '" + xFilial( "C1M" ) + "' AND C1M.C1M_ID     = C1L.C1L_ID      AND C1M.C1M_DTALT  >= '" + DToS( dDataIni ) + "' AND C1M.C1M_DTALT  <= '" + DTos( dDataFim ) + "' AND C1M.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C2Q" ) + " C2Q ON ( C2Q.C2Q_FILIAL = '" + xFilial( "C2Q" ) + "' AND C2Q.C2Q_ID     = C1M.C1M_NRCAMP  AND C2Q.C2Q_NUMCPO IN( '01', '02' ) AND C2Q.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' AND C1J.C1J_ID     = C1L.C1L_UM      AND C1J.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C2M" ) + " C2M ON ( C2M.C2M_FILIAL = '" + xFilial( "C2M" ) + "' AND C2M.C2M_ID     = C1L.C1L_TIPITE  AND C2M.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C0A" ) + " C0A ON ( C0A.C0A_FILIAL = '" + xFilial( "C0A" ) + "' AND C0A.C0A_ID     = C1L.C1L_CODNCM  AND C0A.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C3Z" ) + " C3Z ON ( C3Z.C3Z_FILIAL = '" + xFilial( "C3Z" ) + "' AND C3Z.C3Z_ID     = C1L.C1L_CODGEN  AND C3Z.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C0B" ) + " C0B ON ( C0B.C0B_FILIAL = '" + xFilial( "C0B" ) + "' AND C0B.C0B_ID     = C1L.C1L_CODSER  AND C0B.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName( "C0G" ) + " C0G ON ( C0G.C0G_FILIAL = '" + xFilial( "C0G" ) + "' AND C0G.C0G_ID     = C1L.C1L_CODANP  AND C0G.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C3X" ) + " C3X ON ( C3X.C3X_FILIAL = '" + xFilial( "C3X" ) + "' AND C3X.C3X_ID     = C1L.C1L_CODIND  AND C3X.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName( "C3V" ) + " C3V ON ( C3V.C3V_FILIAL = '" + xFilial( "C3V" ) + "' AND C3V.C3V_ID     = C3X.C3X_CODTAB  AND C3V.D_E_L_E_T_ = '' ) "		
	
	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" 		 + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' AND "
	cWhere += " C20.D_E_L_E_T_ = '' "   

	cWhere += " AND C20.C20_CHVNF IN (SELECT DISTINCT(C2F.C2F_CHVNF) "
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '01', '06','07','08','09','10','11','14','15' ) ) "	
   	 
	//Union com a tabela C6G   	
   	cUnion02 := RetSqlName("C6G") + " C6G "		
	cUnion02 += " JOIN " + RetSqlName( "C6I" ) + " C6I ON ( C6I.C6I_FILIAL = '" + xFilial( "C6I" ) + "' AND C6I.C6I_ID = C6G.C6G_ID AND C6I.C6I_DTMOV = C6G.C6G_DTMOV AND C6I.D_E_L_E_T_ = '' ) 	
	cUnion02 += " JOIN " + RetSqlName( "C6J" ) + " C6J ON ( C6J.C6J_FILIAL = '" + xFilial( "C6J" ) + "' AND C6J.C6J_ID = C6I.C6I_ID AND C6J.C6J_DTMOV = C6I.C6I_DTMOV AND C6J.C6J_CMOD = C6I.C6I_CMOD AND C6J.C6J_CODSIT = C6I.C6I_CODSIT AND C6J.C6J_NUMDOC = C6I.C6I_NUMDOC AND C6J.C6J_DTEMIS = C6I.C6I_DTEMIS AND C6J.D_E_L_E_T_ = '' ) "	
	cUnion02 += " JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial( "C1L" ) + "' AND C1L.C1L_ID = C6J.C6J_IT      AND C1L.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C1M" ) + " C1M ON ( C1M.C1M_FILIAL = '" + xFilial( "C1M" ) + "' AND C1M.C1M_ID = C1L.C1L_ID      AND C1M.C1M_DTALT >= '" + DToS( dDataIni ) + "' AND C1M.C1M_DTALT <= '" + DTos( dDataFim ) + "' AND C1M.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C2Q" ) + " C2Q ON ( C2Q.C2Q_FILIAL = '" + xFilial( "C2Q" ) + "' AND C2Q.C2Q_ID = C1M.C1M_NRCAMP  AND C2Q.C2Q_NUMCPO IN( '01', '02' ) AND C2Q.D_E_L_E_T_ = '' ) "	
	cUnion02 += " LEFT JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' AND C1J.C1J_ID = C1L.C1L_UM      AND C1J.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C2M" ) + " C2M ON ( C2M.C2M_FILIAL = '" + xFilial( "C2M" ) + "' AND C2M.C2M_ID = C1L.C1L_TIPITE  AND C2M.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C0A" ) + " C0A ON ( C0A.C0A_FILIAL = '" + xFilial( "C0A" ) + "' AND C0A.C0A_ID = C1L.C1L_CODNCM  AND C0A.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C3Z" ) + " C3Z ON ( C3Z.C3Z_FILIAL = '" + xFilial( "C3Z" ) + "' AND C3Z.C3Z_ID = C1L.C1L_CODGEN  AND C3Z.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C0B" ) + " C0B ON ( C0B.C0B_FILIAL = '" + xFilial( "C0B" ) + "' AND C0B.C0B_ID = C1L.C1L_CODSER  AND C0B.D_E_L_E_T_ = '' ) " 
	cUnion02 += " LEFT JOIN " + RetSqlName( "C0G" ) + " C0G ON ( C0G.C0G_FILIAL = '" + xFilial( "C0G" ) + "' AND C0G.C0G_ID = C1L.C1L_CODANP  AND C0G.D_E_L_E_T_ = '' ) "
	cUnion02 += " LEFT JOIN " + RetSqlName( "C3X" ) + " C3X ON ( C3X.C3X_FILIAL = '" + xFilial( "C3X" ) + "' AND C3X.C3X_ID = C1L.C1L_CODIND  AND C3X.D_E_L_E_T_ = '' ) "		
	cUnion02 += " LEFT JOIN " + RetSqlName( "C3V" ) + " C3V ON ( C3V.C3V_FILIAL = '" + xFilial( "C3V" ) + "' AND C3V.C3V_ID = C3X.C3X_CODTAB  AND C3V.D_E_L_E_T_ = '' ) "		
	
	cWhere02 := " C6G.C6G_DTMOV >= '" + DTOS( dDataIni ) + "' AND C6G.C6G_DTMOV <='" + DTOS( dDataFim ) + "' AND "
	cWhere02 += " C6G.C6G_FILIAL = '" + xFilial("C6G") + "' AND "
	cWhere02 += " C6G.D_E_L_E_T_ = '' " 	
		
	//Union com a tabela C3B	
	cUnion03 := RetSqlName("C3B") + " C3B " 
	cUnion03 += " JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial( "C1L" ) + "' AND C1L.C1L_ID = C3B.C3B_CODITE  AND C1L.D_E_L_E_T_ = '' ) "
	cUnion03 += " LEFT JOIN " + RetSqlName( "C1M" ) + " C1M ON ( C1M.C1M_FILIAL = '" + xFilial( "C1M" ) + "' AND C1M.C1M_ID = C1L.C1L_ID      AND C1M.C1M_DTALT >= '" + DToS( dDataIni ) + "' AND C1M.C1M_DTALT <= '" + DTos( dDataFim ) + "' AND C1M.D_E_L_E_T_ = '' ) "
	cUnion03 += " LEFT JOIN " + RetSqlName( "C2Q" ) + " C2Q ON ( C2Q.C2Q_FILIAL = '" + xFilial( "C2Q" ) + "' AND C2Q.C2Q_ID = C1M.C1M_NRCAMP  AND C2Q.C2Q_NUMCPO IN( '01', '02' ) AND C2Q.D_E_L_E_T_ = '' ) "	
	cUnion03 += " LEFT JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' AND C1J.C1J_ID = C1L.C1L_UM      AND C1J.D_E_L_E_T_ = '' ) "
	cUnion03 += " LEFT JOIN " + RetSqlName( "C2M" ) + " C2M ON ( C2M.C2M_FILIAL = '" + xFilial( "C2M" ) + "' AND C2M.C2M_ID = C1L.C1L_TIPITE  AND C2M.D_E_L_E_T_ = '' ) "
	cUnion03 += " LEFT JOIN " + RetSqlName( "C0A" ) + " C0A ON ( C0A.C0A_FILIAL = '" + xFilial( "C0A" ) + "' AND C0A.C0A_ID = C1L.C1L_CODNCM  AND C0A.D_E_L_E_T_ = '' ) "
	cUnion03 += " LEFT JOIN " + RetSqlName( "C3Z" ) + " C3Z ON ( C3Z.C3Z_FILIAL = '" + xFilial( "C3Z" ) + "' AND C3Z.C3Z_ID = C1L.C1L_CODGEN  AND C3Z.D_E_L_E_T_ = '' ) "
	cUnion03 += " LEFT JOIN " + RetSqlName( "C0B" ) + " C0B ON ( C0B.C0B_FILIAL = '" + xFilial( "C0B" ) + "' AND C0B.C0B_ID = C1L.C1L_CODSER  AND C0B.D_E_L_E_T_ = '' ) " 
	cUnion03 += " LEFT JOIN " + RetSqlName( "C0G" ) + " C0G ON ( C0G.C0G_FILIAL = '" + xFilial( "C0G" ) + "' AND C0G.C0G_ID = C1L.C1L_CODANP  AND C0G.D_E_L_E_T_ = '' ) "
	cUnion03 += " LEFT JOIN " + RetSqlName( "C3X" ) + " C3X ON ( C3X.C3X_FILIAL = '" + xFilial( "C3X" ) + "' AND C3X.C3X_ID = C1L.C1L_CODIND  AND C3X.D_E_L_E_T_ = '' ) "		
	cUnion03 += " LEFT JOIN " + RetSqlName( "C3V" ) + " C3V ON ( C3V.C3V_FILIAL = '" + xFilial( "C3V" ) + "' AND C3V.C3V_ID = C3X.C3X_CODTAB  AND C3V.D_E_L_E_T_ = '' ) "			
		
	cWhere03 := " C3B.C3B_DTOPER >= '" + DTOS(dDataIni) + "' AND C3B.C3B_DTOPER <='" + DTOS(dDataFim) + "' "
	cWhere03 += " AND C3B.C3B_FILIAL = '" + xFilial("C3B") + "' "
	cWhere03 += " AND C3B.D_E_L_E_T_ = '' " 	
	
	//Union com a tabela C5F
	cUnion04 := RetSqlName("C5F") + " C5F " 
	cUnion04 += " JOIN " + RetSqlName( "C5G" ) + " C5G ON ( C5G.C5G_FILIAL = '" + xFilial( "C5G" ) + "' AND C5G.C5G_ID = C5F.C5F_ID AND C5G.D_E_L_E_T_  = '' ) "
	cUnion04 += " JOIN " + RetSqlName( "C6P" ) + " C6P ON ( C6P.C6P_FILIAL = '" + xFilial( "C6P" ) + "' AND C6P.C6P_ID = C5G.C5G_ID AND C6P.C6P_CDPAR = C5G.C5G_CDPAR AND C6P.C6P_CODMOD = C5G.C5G_CODMOD AND C6P.C6P_SER = C5G.C5G_SER AND C6P.C6P_SUBSER = C5G.C5G_SUBSER AND C6P.C6P_NUMDOC = C5G.C5G_NUMDOC AND C6P.C6P_DTOPER = C5G.C5G_DTOPER AND C6P.D_E_L_E_T_  = '' ) "
	cUnion04 += " JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial( "C1L" ) + "' AND C1L.C1L_ID = C6P.C6P_CODITE AND C1L.D_E_L_E_T_  = '' ) "				
	cUnion04 += " LEFT JOIN " + RetSqlName( "C1M" ) + " C1M ON ( C1M.C1M_FILIAL = '" + xFilial( "C1M" ) + "' AND C1M.C1M_ID = C1L.C1L_ID      AND C1M.C1M_DTALT >= '" + DToS( dDataIni ) + "' AND C1M.C1M_DTALT <= '" + DTos( dDataFim ) + "' AND C1M.D_E_L_E_T_ = '' ) "
	cUnion04 += " LEFT JOIN " + RetSqlName( "C2Q" ) + " C2Q ON ( C2Q.C2Q_FILIAL = '" + xFilial( "C2Q" ) + "' AND C2Q.C2Q_ID = C1M.C1M_NRCAMP  AND C2Q.C2Q_NUMCPO IN( '01', '02' ) AND C2Q.D_E_L_E_T_ = '' ) "	
	cUnion04 += " LEFT JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' AND C1J.C1J_ID = C1L.C1L_UM      AND C1J.D_E_L_E_T_ = '' ) "
	cUnion04 += " LEFT JOIN " + RetSqlName( "C2M" ) + " C2M ON ( C2M.C2M_FILIAL = '" + xFilial( "C2M" ) + "' AND C2M.C2M_ID = C1L.C1L_TIPITE  AND C2M.D_E_L_E_T_ = '' ) "
	cUnion04 += " LEFT JOIN " + RetSqlName( "C0A" ) + " C0A ON ( C0A.C0A_FILIAL = '" + xFilial( "C0A" ) + "' AND C0A.C0A_ID = C1L.C1L_CODNCM  AND C0A.D_E_L_E_T_ = '' ) "
	cUnion04 += " LEFT JOIN " + RetSqlName( "C3Z" ) + " C3Z ON ( C3Z.C3Z_FILIAL = '" + xFilial( "C3Z" ) + "' AND C3Z.C3Z_ID = C1L.C1L_CODGEN  AND C3Z.D_E_L_E_T_ = '' ) "
	cUnion04 += " LEFT JOIN " + RetSqlName( "C0B" ) + " C0B ON ( C0B.C0B_FILIAL = '" + xFilial( "C0B" ) + "' AND C0B.C0B_ID = C1L.C1L_CODSER  AND C0B.D_E_L_E_T_ = '' ) " 
	cUnion04 += " LEFT JOIN " + RetSqlName( "C0G" ) + " C0G ON ( C0G.C0G_FILIAL = '" + xFilial( "C0G" ) + "' AND C0G.C0G_ID = C1L.C1L_CODANP  AND C0G.D_E_L_E_T_ = '' ) "
	cUnion04 += " LEFT JOIN " + RetSqlName( "C3X" ) + " C3X ON ( C3X.C3X_FILIAL = '" + xFilial( "C3X" ) + "' AND C3X.C3X_ID = C1L.C1L_CODIND  AND C3X.D_E_L_E_T_ = '' ) "		
	cUnion04 += " LEFT JOIN " + RetSqlName( "C3V" ) + " C3V ON ( C3V.C3V_FILIAL = '" + xFilial( "C3V" ) + "' AND C3V.C3V_ID = C3X.C3X_CODTAB  AND C3V.D_E_L_E_T_ = '' ) "			

	cWhere04 := " C5F.C5F_PERIOD >= '" + DTOS(dDataIni) + "' AND C5F.C5F_PERIOD <='" + DTOS(dDataFim) + "' AND "
	cWhere04 += " C5F.C5F_FILIAL = '" + xFilial("C5F") + "' "
	cWhere04 += " AND C5F.D_E_L_E_T_ = '' " 		
    
	//Union com a tabela C5Q	
	cUnion05 := RetSqlName("C5Q") + " C5Q " 
	cUnion05 += " JOIN " + RetSqlName("C5R") + " C5R ON ( C5R.C5R_FILIAL = '" + xFilial("C5R") + "' AND C5R.C5R_ID = C5Q.C5Q_ID AND C5R.D_E_L_E_T_  = '' ) "		
	cUnion05 += " JOIN " + RetSqlName("C5S") + " C5S ON ( C5S.C5S_FILIAL = '" + xFilial("C5S") + "' AND C5S.C5S_ID = C5R.C5R_ID AND C5S.C5S_DTDOC = C5R.C5R_DTDOC AND C5S.C5S_CODSIT = C5R.C5R_CODSIT AND C5S.C5S_NUMCFE = C5R.C5R_NUMCFE AND C5S.D_E_L_E_T_ = '' ) "	
	cUnion05 += " JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID = C5S.C5S_CODIGO 	AND C1L.D_E_L_E_T_ = '' ) "    
	cUnion05 += " LEFT JOIN " + RetSqlName( "C1M" ) + " C1M ON ( C1M.C1M_FILIAL = '" + xFilial( "C1M" ) + "' AND C1M.C1M_ID = C1L.C1L_ID      AND C1M.C1M_DTALT >= '" + DToS( dDataIni ) + "' AND C1M.C1M_DTALT <= '" + DTos( dDataFim ) + "' AND C1M.D_E_L_E_T_ = '' ) "
	cUnion05 += " LEFT JOIN " + RetSqlName( "C2Q" ) + " C2Q ON ( C2Q.C2Q_FILIAL = '" + xFilial( "C2Q" ) + "' AND C2Q.C2Q_ID = C1M.C1M_NRCAMP  AND C2Q.C2Q_NUMCPO IN( '01', '02' ) AND C2Q.D_E_L_E_T_ = '' ) "	
	cUnion05 += " LEFT JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' AND C1J.C1J_ID = C1L.C1L_UM      AND C1J.D_E_L_E_T_ = '' ) "
	cUnion05 += " LEFT JOIN " + RetSqlName( "C2M" ) + " C2M ON ( C2M.C2M_FILIAL = '" + xFilial( "C2M" ) + "' AND C2M.C2M_ID = C1L.C1L_TIPITE  AND C2M.D_E_L_E_T_ = '' ) "
	cUnion05 += " LEFT JOIN " + RetSqlName( "C0A" ) + " C0A ON ( C0A.C0A_FILIAL = '" + xFilial( "C0A" ) + "' AND C0A.C0A_ID = C1L.C1L_CODNCM  AND C0A.D_E_L_E_T_ = '' ) "
	cUnion05 += " LEFT JOIN " + RetSqlName( "C3Z" ) + " C3Z ON ( C3Z.C3Z_FILIAL = '" + xFilial( "C3Z" ) + "' AND C3Z.C3Z_ID = C1L.C1L_CODGEN  AND C3Z.D_E_L_E_T_ = '' ) "
	cUnion05 += " LEFT JOIN " + RetSqlName( "C0B" ) + " C0B ON ( C0B.C0B_FILIAL = '" + xFilial( "C0B" ) + "' AND C0B.C0B_ID = C1L.C1L_CODSER  AND C0B.D_E_L_E_T_ = '' ) " 
	cUnion05 += " LEFT JOIN " + RetSqlName( "C0G" ) + " C0G ON ( C0G.C0G_FILIAL = '" + xFilial( "C0G" ) + "' AND C0G.C0G_ID = C1L.C1L_CODANP  AND C0G.D_E_L_E_T_ = '' ) "
	cUnion05 += " LEFT JOIN " + RetSqlName( "C3X" ) + " C3X ON ( C3X.C3X_FILIAL = '" + xFilial( "C3X" ) + "' AND C3X.C3X_ID = C1L.C1L_CODIND  AND C3X.D_E_L_E_T_ = '' ) "		
	cUnion05 += " LEFT JOIN " + RetSqlName( "C3V" ) + " C3V ON ( C3V.C3V_FILIAL = '" + xFilial( "C3V" ) + "' AND C3V.C3V_ID = C3X.C3X_CODTAB  AND C3V.D_E_L_E_T_ = '' ) "				

	cWhere05 := " C5R.C5R_DTDOC >= '" + DTOS(dDataIni) + "' AND C5R.C5R_DTDOC <='" + DTOS(dDataFim) + "' "  

	cOrderBy := " C1L_CODIGO, C1M_DTALT "    	

ElseIf cAlias == "A100"

	cSelect +=	"C20.C20_CHVNF,C20.C20_NUMDOC, C20.C20_SERIE,C20.C20_INDOPE,C20.C20_INDEMI,C20.C20_CHVELE,C20.C20_SUBSER,"
	cSelect +=	"C20.C20_DTDOC,C20.C20_DTES,C20.C20_VLDOC,C20.C20_INDPAG,C20.C20_VLDESC,C1H.C1H_FILIAL, C1H.C1H_CODPAR,C02.C02_CODIGO,C1L.C1L_DESCRI,"
	cSelect +=  "C30.C30_CODITE,C30.C30_NUMITE,C30.C30_VLRITE,C30.C30_TOTAL, C30.R_E_C_N_O_ C30REC ,C30.C30_VLDESC,C11.C11_CODIGO,C30.C30_ORICRE,"
	cSelect +=  "C03.C03_CODIGO,C1O.C1O_FILIAL, C1O.C1O_CODIGO, C1P.C1P_FILIAL, C1P.C1P_CODCUS,C1L.C1L_FILIAL, C1L.C1L_CODIGO,C0X.C0X_CODIGO,"
	cSelect +=  "C3S.C3S_CODIGO,C35.C35_ALIQ,C35.C35_BASE,C35.C35_VALOR,C35.C35_CST,C35.C35_BASEQT,C35.C35_ALIQQT,"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado da base de calculo de PIS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_BASE) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '06' ) ) C20_BCPIS, " 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de PIS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '06' ) ) C20_VLPIS, "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado da base de calculo de COFINS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cSelect +=  "(SELECT SUM(C2F.C2F_BASE) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '07' ) ) C20_BCCOF, "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de COFINS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '07' ) ) C20_VLCOF, "
                                                                                                 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de PIS Retido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '10' ) ) C20_VLPISR, "
                                                                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de COFINS Retido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '11' ) ) C20_VLCOFR, "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de ISS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '01' ) ) C20_VLISS "
			
	cOrderBy := " ORDER BY C20.C20_NUMDOC,C30.C30_NUMITE,C30.C30_CODITE,C20.C20_DTES,C20.C20_SERIE"		
	
	cJoin :=  RetSqlName('C20') + " C20 "

	cJoin += " LEFT JOIN " + RetSqlName( "C1H" ) + " C1H ON (C1H.C1H_FILIAL 	= '" + xFilial( "C1H" ) + "' AND C1H.C1H_ID 	= C20.C20_CODPAR    AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( 'C01' ) + " C01 ON (C01.C01_FILIAL		= '" + xFilial( "C01" ) + "' AND C01.C01_ID    	= C20.C20_CODMOD 	AND C01.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( 'C02' ) + " C02 ON (C02.C02_FILIAL		= '" + xFilial( "C02" ) + "' AND C02.C02_ID    	= C20.C20_CODSIT 	AND C02.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( 'C30' ) + " C30 ON (C30.C30_FILIAL 	= '" + xFilial( "C30" ) + "' AND C30.C30_CHVNF 	= C20.C20_CHVNF  	AND C30.D_E_L_E_T_ = '' ) "		
	
	cJoin += " LEFT JOIN " + RetSqlName( 'C35' ) + " C35 ON (C35.C35_FILIAL    = '" + xFilial( "C35" ) + "' AND C35.C35_CHVNF 	= C30.C30_CHVNF 	AND C35.C35_NUMITE = C30.C30_NUMITE AND C35.D_E_L_E_T_= ' ') "		
	cJoin += " LEFT JOIN " + RetSqlName( 'C3S' ) + " C3S ON (C3S.C3S_FILIAL    = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID 	= C35.C35_CODTRI 	AND C3S.D_E_L_E_T_= ' ') "			
	
	cJoin += " LEFT JOIN " + RetSqlName( 'C11' ) + " C11 ON (C11.C11_FILIAL		= '" + xFilial( "C11" ) + "' AND C11.C11_ID    	= C30.C30_NATBCC 	AND C11.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C1L" ) + " C1L ON (C1L.C1L_FILIAL 	= '" + xFilial( "C1L" ) + "' AND C1L.C1L_ID    	= C30.C30_CODITE  	AND C1L.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON (C1O.C1O_FILIAL 	= '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID    	= C30.C30_CTACTB  	AND C1O.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C1P" ) + " C1P ON (C1P.C1P_FILIAL 	= '" + xFilial( "C1P" ) + "' AND C1P.C1P_ID    	= C30.C30_CCUSTO  	AND C1P.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( 'C03' ) + " C03 ON (C03.C03_FILIAL		= '" + xFilial( "C03" ) + "' AND C03.C03_ID    	= C30.C30_ORIGEM 	AND C03.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C0X" ) + " C0X ON (C0X.C0X_FILIAL 	= '" + xFilial( "C0X" ) + "' AND C0X.C0X_ID    	= C20.C20_INDFRT 	AND C0X.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( 'C0U' ) + " C0U ON (C0U.C0U_FILIAL		= '" + xFilial( "C0U" ) + "' AND C0U.C0U_ID    	= C20.C20_TPDOC 	AND C0U.D_E_L_E_T_ = '' ) "
	
//	cWhere := " C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='" + DTOS(dDataFim) + "' "
	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" 		 + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere += " AND C0U.C0U_CODIGO = '06' "               
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     

	cWhere += " AND C20.C20_CHVNF IN (SELECT DISTINCT(C2F.C2F_CHVNF) "
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '01', '06','07','08','09','10','11','14','15' ) )"
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Movimentacao de NFs³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cAlias == "C100"                                                      

	cSelect := " C20.C20_CHVNF  , C30.C30_NUMITE, C20.C20_INDOPE , C20.C20_INDEMI, C1H.C1H_FILIAL, C1H.C1H_CODPAR, C01.C01_CODIGO , C02.C02_CODIGO, C20.C20_SERIE , C20.C20_NUMDOC, C20.C20_CHVELE,  "
	cSelect += " C20.C20_DTDOC  , C20.C20_DTES  , C20.C20_VLDOC  , C20.C20_INDPAG, C20.C20_VLDESC, C20.C20_VLABNT, C20.C20_VLMERC,  C0X.C0X_CODIGO, "
	cSelect += " C20.C20_VLRFRT , C20.C20_VLRSEG, C20.C20_VLOUDE , C35.C35_CODTRI, C35.C35_BASE, C35.C35_VALOR,  C3S2.C3S_CODIGO, C1J.C1J_FILIAL, C1J.C1J_CODIGO ,  "
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO , C1L.C1L_DESCRI, C1L.C1L_ORIMER , C0Y.C0Y_CODIGO , C1N.C1N_FILIAL, C1N.C1N_CODNAT, C3T.C3T_CODIGO, C1O.C1O_FILIAL, C1O.C1O_CODIGO,"
	cSelect += " C03.C03_CODIGO , C30.R_E_C_N_O_ C30REC, C30.C30_TOTAL, C30.C30_QUANT , C30.C30_VLRITE , C30.C30_VLDESC, C30.C30_INDMOV, C30.C30_INDAPU,C30.C30_CFOP,C35.C35_CST,C35.C35_ALIQ,"
	cSelect += " C35.C35_BASEQT,C35.C35_ALIQQT,C30.C30_ORIGEM," 
    
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado da base de calculo de ICMS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_BASE) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
		
	If lConsolid
		cSelect +=  " WHERE C01.C01_CODIGO <> '55' AND C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '02' ) ) C20_BICM, " 	
	Else
		cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '02' ) ) C20_BICM, " 
	ENdIf
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado da base de calculo de ICMS ST³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cSelect +=  "(SELECT SUM(C2F.C2F_BASE) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 

	If lConsolid
		cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '04' ) ) C20_BICMST, "	
	Else
		cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '04' ) ) C20_BICMST, "
	EndIf    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de ICMS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	
	If lConsolid
		cSelect +=  " WHERE C01.C01_CODIGO <> '55' AND C2F.D_E_L_E_T_ = '' AND C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '02' ) ) C20_VLICM, "	
	Else
		cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '02' ) ) C20_VLICM, "
	EndIf    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de ICMS ST³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 

	If lConsolid
		cSelect +=  " WHERE C01.C01_CODIGO <> '55' AND C2F.D_E_L_E_T_ = '' AND C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '04' ) ) C20_VLICMST, "	
	Else
		cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '04' ) ) C20_VLICMST, "
    EndIf
                                                                                                 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de IPI³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	
	If lConsolid
		cSelect +=  " WHERE C01.C01_CODIGO <> '55' AND C2F.D_E_L_E_T_ = '' AND C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '05' ) ) C20_VLIPI, "	
	Else
		cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '05' ) ) C20_VLIPI, "
    EndIf
                                                                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de PIS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	
	If lConsolid
		cSelect +=  " WHERE C01.C01_CODIGO <> '55' AND C2F.D_E_L_E_T_ = '' AND C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06' ) ) C20_VLPIS, "	
	Else
		cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '06' ) ) C20_VLPIS, "
    EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de COFINS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	
	If lConsolid
		cSelect +=  " WHERE C01.C01_CODIGO <> '55' AND C2F.D_E_L_E_T_ = '' AND C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '07' ) ) C20_VLCOF, "  	
	Else
		cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '07' ) ) C20_VLCOF, "  
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de PIS ST³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	
	If lConsolid
		cSelect +=  " WHERE C01.C01_CODIGO <> '55' AND C2F.D_E_L_E_T_ = '' AND C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '08' ) ) C20_PISST, "  	
	Else
		cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '08' ) ) C20_PISST, "  
 	EndIf   
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o valor totalizado de COFINS ST³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect +=  "(SELECT SUM(C2F.C2F_VALOR) FROM "+RetSqlName('C2F')+ " C2F "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	
	If lConsolid
		cSelect +=  " WHERE C01.C01_CODIGO <> '55' AND C2F.D_E_L_E_T_ = '' AND C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '09' ) ) C20_COFST "  	   	
	Else
		cSelect +=  " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C2F.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN( '09' ) ) C20_COFST "  	   
    EndIf
    
    cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName("C30") + " C30 ON ( C30.C30_FILIAL = '" + xFilial("C30") + "' AND C30.C30_CHVNF = C20.C20_CHVNF 	AND C30.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1O.C1O_ID = C30.C30_CTACTB 		AND C1O.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C3T") + " C3T ON ( C3T.C3T_FILIAL = '" + xFilial("C3T") + "' AND C3T.C3T_ID  = C30.C30_CLENQ   	AND C3T.D_E_L_E_T_ = '' ) "				
	cJoin += " LEFT JOIN " + RetSqlName("C1N") + " C1N ON ( C1N.C1N_FILIAL = '" + xFilial("C1N") + "' AND C1N.C1N_ID  = C30.C30_NATOPE 	AND C1N.D_E_L_E_T_ = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y ON ( C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID  = C30.C30_CFOP 		AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C30.C30_CODITE  	AND C1L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C03") + " C03 ON ( C03.C03_FILIAL = '" + xFilial("C03") + "' AND C03.C03_ID  = C30.C30_ORIGEM	 	AND C03.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C1J") + " C1J ON ( C1J.C1J_FILIAL = '" + xFilial("C1J") + "' AND C1J.C1J_ID  = C30.C30_UM 		AND C1J.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C35") + " C35 ON ( C35.C35_FILIAL = '" + xFilial("C35") + "' AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE AND C35.C35_CODTRI IN('000002','000004', '000005', '000006','000007','000008','000009','000010','000011','000014','000015') AND C35.D_E_L_E_T_ = ' ' ) "
	
	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S2 ON ( C3S2.C3S_FILIAL = '" + xFilial("C3S") + "' AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName("C1H") + " C1H ON ( C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = '" + xFilial("C02") + "' AND C02.C02_ID    = C20.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C0X") + " C0X ON ( C0X.C0X_FILIAL = '" + xFilial("C0X") + "' AND C0X.C0X_ID    = C20.C20_INDFRT AND C0X.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C0U") + " C0U ON ( C0U.C0U_FILIAL	= '" + xFilial("C0U") + "' AND C0U.C0U_ID    = C20.C20_TPDOC  AND C0U.D_E_L_E_T_ = '' ) "	
	
	//cWhere := " C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='" + DTOS(dDataFim) + "' "
	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" 		 + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	
	If lConsolid
		cWhere += " AND C01.C01_CODIGO IN ( '01', '1B', '04' )
	Else
		cWhere += " AND C01.C01_CODIGO IN ( '01', '1B', '04', '55','65' )	
	EndIf                                                   
	
	cWhere += " AND C0U.C0U_CODIGO <> '06' "               
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' AND C20.C20_TPDOC <> '000003' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     

	cWhere += " AND (C20.C20_CHVNF IN (SELECT DISTINCT(C2F.C2F_CHVNF) " 
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) AND C2F.D_E_L_E_T_  = '')  OR C20.C20_CODSIT IN ('000003','000004','000005','000006'))"
	
	If aWizard[1][9] == "2-Não"
		/* Considera apenas documentos geradores de receita ou crédito 
		   Caso o documento fiscal contenha tanto itens sem direito à apropriação de crédito quanto
	       itens com direito, a nota fiscal deverá ser informada em sua integralidade (GUIA EFD 1.25) */
		cWhere += " AND EXISTS " 
	    cWhere += " (SELECT C352.C35_CHVNF "
	    cWhere += "    FROM  "+RetSqlName('C35')+" C352 " 	  
		cWhere += "   INNER JOIN  "+RetSqlName('C17')+" C17  ON C17.C17_FILIAL  = '"+xFilial("C17")+"' AND C17.C17_ID  = C352.C35_CST    AND C17.D_E_L_E_T_ = ' ' "
		cWhere += "   INNER JOIN  "+RetSqlName('C3S')+" C3S3 ON C3S3.C3S_FILIAL = '"+xFilial("C3S")+"' AND C3S3.C3S_ID = C352.C35_CODTRI AND C3S3.C3S_CODIGO IN ('06','07') AND C3S3.D_E_L_E_T_ = ' ' "
	    cWhere += "   WHERE C352.C35_FILIAL = '"+xFilial("C35")+"' "
	    cWhere += "     AND C352.C35_CHVNF = C20.C20_CHVNF "
	    cWhere += "     AND ((C17.C17_CODIGO NOT IN ('70', '71', '72','73','74', '98', '99') AND C20.C20_INDOPE = '0')"
	    cWhere += "          OR (C17.C17_CODIGO NOT IN ('07', '08', '09', '98', '99') AND C20.C20_INDOPE = '1')"
	    cWhere += "       )"
	    cWhere += "     AND C352.D_E_L_E_T_ = ' ' "
	    cWhere += " )"
	EndIf
    	
	cOrderBy := " ORDER BY C20.C20_NUMDOC,C30.C30_NUMITE,C30.C30_CODITE,C20.C20_DTES,C20.C20_SERIE,C30.C30_CFOP,C35.C35_CST,C35.C35_ALIQ"		

ElseIf cAlias == "C395"                                                      

	cSelect := " C20.C20_CHVNF  , C30.C30_NUMITE, C20.C20_INDOPE , C20.C20_INDEMI, C1H.C1H_FILIAL, C1H.C1H_CODPAR, C01.C01_CODIGO , C20.C20_SERIE , C20.C20_NUMDOC, C20.C20_CHVELE,  "
	cSelect += " C20.C20_DTDOC  , C20.C20_DTES  , C20.C20_VLDOC  , C20.C20_INDPAG, C20.C20_VLDESC, C20.C20_VLABNT, C20.C20_VLMERC,"
	cSelect += " C20.C20_VLRFRT , C20.C20_VLRSEG, C20.C20_VLOUDE , C35.C35_CODTRI, C35.C35_BASE, C35.C35_VALOR,  C3S2.C3S_CODIGO, C1L.C1L_FILIAL,"
	cSelect += " C1L.C1L_CODIGO , C1L.C1L_DESCRI, C1N.C1N_FILIAL, C1N.C1N_CODNAT , C1O.C1O_FILIAL, C1O.C1O_CODIGO,"
    cSelect += " C30.C30_QUANT,C30.C30_VLRITE, C30.C30_VLDESC, C30.C30_INDMOV, C30.C30_INDAPU, C35.C35_CST,C35.C35_ALIQ, C20.C20_SUBSER,C35.C35_BASEQT,C35.C35_ALIQQT"    
    
	cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName("C30") + " C30 ON ( C30.C30_FILIAL = '" + xFilial("C30") + "' AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1O.C1O_ID = C30.C30_CTACTB AND C1O.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C1N") + " C1N ON ( C1N.C1N_FILIAL = '" + xFilial("C1N") + "' AND C1N.C1N_ID  = C30.C30_NATOPE AND C1N.D_E_L_E_T_ = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	
	
	cJoin += " LEFT JOIN " + RetSqlName("C35") + " C35 ON ( C35.C35_FILIAL = '" + xFilial("C35") + "' AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE AND C35.C35_CODTRI IN('000006','000007','000008','000009','000010','000011','000014','000015') AND C35.D_E_L_E_T_ = ' ' ) "	
	
	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S2 ON ( C3S2.C3S_FILIAL = '" + xFilial("C3S") + "' AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName("C1H") + " C1H ON ( C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	
	cWhere := " C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C01.C01_CODIGO IN('02','2D','2E','59')"               
	cWhere += " AND C20.C20_INDOPE = '0' "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     

	cWhere += " AND C20.C20_CHVNF = (SELECT DISTINCT(C2F.C2F_CHVNF) "
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) )"	
    	
	cOrderBy := " ORDER BY C20.C20_NUMDOC,C30.C30_NUMITE,C30.C30_CODITE,C20.C20_DTES,C20.C20_SERIE"	

ElseIf cAlias $ "C400/C490"                                                      

	cSelect := "C6F.C6F_ID,C6J.C6J_IT,C6K.C6K_CODTRI,C6I.C6I_NUMDOC,C6K.C6K_CST,C0W.C0W_CODIGO,C0W.C0W_ECFMOD,C0W.C0W_ECFFAB,C0W.C0W_ECFCX,C6G.C6G_DTMOV,C6G.C6G_PCREOP," 
	cSelect += "C6G.C6G_PCREDZ,C6G.C6G_NRCOPF,C6G.C6G_VLGRTF,C6G.C6G_VLBRU,C6J.C6J_VLRITE,C6K.C6K_VLRBC,C6K.C6K_ALQPRD,C6K.C6K_QTDBC,C02.C02_CODIGO," 
	cSelect += "C6K.C6K_ALQQTD,C6K.C6K_VLRTRB,C1L.C1L_CODIGO,C1O.C1O_FILIAL, C1O.C1O_CODIGO,C01.C01_CODIGO,C3S.C3S_CODIGO,C6I.C6I_CMOD,C6J.C6J_CCONT, C0Y.C0Y_CODIGO, C17.C17_CODIGO "

	If cAlias == "C490"
			
		cSelect += ",(SELECT MIN(C6I_DTMOV) FROM "
		cSelect += RetSqlName("C6F") + " C6F "   
	 
		cSelect += " LEFT JOIN " + RetSqlName("C6G") + " C6G ON ( C6G.C6G_FILIAL = '" + xFilial("C6G") + "' AND C6G.C6G_ID = C6F.C6F_ID AND C6G.D_E_L_E_T_ = '' ) 
		cSelect += " LEFT JOIN " + RetSqlName("C6I") + " C6I ON ( C6I.C6I_FILIAL = '" + xFilial("C6I") + "' AND C6I.C6I_ID = C6G.C6G_ID AND C6I.C6I_DTMOV = C6G.C6G_DTMOV AND C6I.D_E_L_E_T_ = '' ) 	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6J") + " C6J ON ( C6J.C6J_FILIAL = '" + xFilial("C6J") + "' AND C6J.C6J_ID = C6I.C6I_ID AND C6J.C6J_DTMOV = C6I.C6I_DTMOV AND C6J.C6J_CMOD = C6I.C6I_CMOD"
		cSelect += " AND C6J.C6J_CODSIT = C6I.C6I_CODSIT AND C6J.C6J_NUMDOC = C6I.C6I_NUMDOC AND C6J.C6J_DTEMIS = C6I.C6I_DTEMIS AND C6J.D_E_L_E_T_ = '' ) "	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6K") + " C6K ON ( C6K.C6K_FILIAL = '" + xFilial("C6K") + "' AND C6K.C6K_ID = C6J.C6J_ID AND C6K.C6K_DTMOV = C6J.C6J_DTMOV AND C6K.C6K_CMOD = C6J.C6J_CMOD"
		cSelect += " AND C6K.C6K_CODSIT = C6J.C6J_CODSIT AND C6K.C6K_NUMDOC = C6J.C6J_NUMDOC AND C6K.C6K_DTEMIS = C6J.C6J_DTEMIS AND C6K.C6K_IT = C6J.C6J_IT AND C6K.D_E_L_E_T_ = '' ) "
	 
	 	cSelect += " WHERE C6I.C6I_DTMOV >= '" + DTOS(dDataIni) + "' AND C6I.C6I_DTMOV <='" + DTOS(dDataFim) + "' " 							
		cSelect += " AND C01.C01_CODIGO IN ( '02' )	
		cSelect += " AND C6I.C6I_FILIAL = '" + xFilial("C6I") + "' "
		cSelect += " AND C6I.D_E_L_E_T_ = '' ) C6I_DCINI02 "   
		
		cSelect += ",(SELECT MAX(C6I_DTMOV) FROM "
		cSelect += RetSqlName("C6F") + " C6F "   
	 
		cSelect += " LEFT JOIN " + RetSqlName("C6G") + " C6G ON ( C6G.C6G_FILIAL = '" + xFilial("C6G") + "' AND C6G.C6G_ID = C6F.C6F_ID AND C6G.D_E_L_E_T_ = '' ) 
		cSelect += " LEFT JOIN " + RetSqlName("C6I") + " C6I ON ( C6I.C6I_FILIAL = '" + xFilial("C6I") + "' AND C6I.C6I_ID = C6G.C6G_ID AND C6I.C6I_DTMOV = C6G.C6G_DTMOV AND C6I.D_E_L_E_T_ = '' ) 	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6J") + " C6J ON ( C6J.C6J_FILIAL = '" + xFilial("C6J") + "' AND C6J.C6J_ID = C6I.C6I_ID AND C6J.C6J_DTMOV = C6I.C6I_DTMOV AND C6J.C6J_CMOD = C6I.C6I_CMOD"
		cSelect += " AND C6J.C6J_CODSIT = C6I.C6I_CODSIT AND C6J.C6J_NUMDOC = C6I.C6I_NUMDOC AND C6J.C6J_DTEMIS = C6I.C6I_DTEMIS AND C6J.D_E_L_E_T_ = '' ) "	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6K") + " C6K ON ( C6K.C6K_FILIAL = '" + xFilial("C6K") + "' AND C6K.C6K_ID = C6J.C6J_ID AND C6K.C6K_DTMOV = C6J.C6J_DTMOV AND C6K.C6K_CMOD = C6J.C6J_CMOD"
		cSelect += " AND C6K.C6K_CODSIT = C6J.C6J_CODSIT AND C6K.C6K_NUMDOC = C6J.C6J_NUMDOC AND C6K.C6K_DTEMIS = C6J.C6J_DTEMIS AND C6K.C6K_IT = C6J.C6J_IT AND C6K.D_E_L_E_T_ = '' ) "
	 
	 	cSelect += " WHERE C6I.C6I_DTMOV >= '" + DTOS(dDataIni) + "' AND C6I.C6I_DTMOV <='" + DTOS(dDataFim) + "' " 							
		cSelect += " AND C01.C01_CODIGO IN ( '02' )	
		cSelect += " AND C6I.C6I_FILIAL = '" + xFilial("C6I") + "' "
		cSelect += " AND C6I.D_E_L_E_T_ = '' ) C6I_DCFIM02 " 
		
		cSelect += ",(SELECT MIN(C6I_DTMOV) FROM "
		cSelect += RetSqlName("C6F") + " C6F "   
	 
		cSelect += " LEFT JOIN " + RetSqlName("C6G") + " C6G ON ( C6G.C6G_FILIAL = '" + xFilial("C6G") + "' AND C6G.C6G_ID = C6F.C6F_ID AND C6G.D_E_L_E_T_ = '' ) 
		cSelect += " LEFT JOIN " + RetSqlName("C6I") + " C6I ON ( C6I.C6I_FILIAL = '" + xFilial("C6I") + "' AND C6I.C6I_ID = C6G.C6G_ID AND C6I.C6I_DTMOV = C6G.C6G_DTMOV AND C6I.D_E_L_E_T_ = '' ) 	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6J") + " C6J ON ( C6J.C6J_FILIAL = '" + xFilial("C6J") + "' AND C6J.C6J_ID = C6I.C6I_ID AND C6J.C6J_DTMOV = C6I.C6I_DTMOV AND C6J.C6J_CMOD = C6I.C6I_CMOD"
		cSelect += " AND C6J.C6J_CODSIT = C6I.C6I_CODSIT AND C6J.C6J_NUMDOC = C6I.C6I_NUMDOC AND C6J.C6J_DTEMIS = C6I.C6I_DTEMIS AND C6J.D_E_L_E_T_ = '' ) "	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6K") + " C6K ON ( C6K.C6K_FILIAL = '" + xFilial("C6K") + "' AND C6K.C6K_ID = C6J.C6J_ID AND C6K.C6K_DTMOV = C6J.C6J_DTMOV AND C6K.C6K_CMOD = C6J.C6J_CMOD"
		cSelect += " AND C6K.C6K_CODSIT = C6J.C6J_CODSIT AND C6K.C6K_NUMDOC = C6J.C6J_NUMDOC AND C6K.C6K_DTEMIS = C6J.C6J_DTEMIS AND C6K.C6K_IT = C6J.C6J_IT AND C6K.D_E_L_E_T_ = '' ) "
	 
	 	cSelect += " WHERE C6I.C6I_DTMOV >= '" + DTOS(dDataIni) + "' AND C6I.C6I_DTMOV <='" + DTOS(dDataFim) + "' " 							
		cSelect += " AND C01.C01_CODIGO IN ( '2D' )	
		cSelect += " AND C6I.C6I_FILIAL = '" + xFilial("C6I") + "' "
		cSelect += " AND C6I.D_E_L_E_T_ = '' ) C6I_DCINI2D " 
		
		cSelect += ",(SELECT MAX(C6I_DTMOV) FROM "
		cSelect += RetSqlName("C6F") + " C6F "   
	 
		cSelect += " LEFT JOIN " + RetSqlName("C6G") + " C6G ON ( C6G.C6G_FILIAL = '" + xFilial("C6G") + "' AND C6G.C6G_ID = C6F.C6F_ID AND C6G.D_E_L_E_T_ = '' ) 
		cSelect += " LEFT JOIN " + RetSqlName("C6I") + " C6I ON ( C6I.C6I_FILIAL = '" + xFilial("C6I") + "' AND C6I.C6I_ID = C6G.C6G_ID AND C6I.C6I_DTMOV = C6G.C6G_DTMOV AND C6I.D_E_L_E_T_ = '' ) 	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6J") + " C6J ON ( C6J.C6J_FILIAL = '" + xFilial("C6J") + "' AND C6J.C6J_ID = C6I.C6I_ID AND C6J.C6J_DTMOV = C6I.C6I_DTMOV AND C6J.C6J_CMOD = C6I.C6I_CMOD"
		cSelect += " AND C6J.C6J_CODSIT = C6I.C6I_CODSIT AND C6J.C6J_NUMDOC = C6I.C6I_NUMDOC AND C6J.C6J_DTEMIS = C6I.C6I_DTEMIS AND C6J.D_E_L_E_T_ = '' ) "	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6K") + " C6K ON ( C6K.C6K_FILIAL = '" + xFilial("C6K") + "' AND C6K.C6K_ID = C6J.C6J_ID AND C6K.C6K_DTMOV = C6J.C6J_DTMOV AND C6K.C6K_CMOD = C6J.C6J_CMOD"
		cSelect += " AND C6K.C6K_CODSIT = C6J.C6J_CODSIT AND C6K.C6K_NUMDOC = C6J.C6J_NUMDOC AND C6K.C6K_DTEMIS = C6J.C6J_DTEMIS AND C6K.C6K_IT = C6J.C6J_IT AND C6K.D_E_L_E_T_ = '' ) "
	 
	 	cSelect += " WHERE C6I.C6I_DTMOV >= '" + DTOS(dDataIni) + "' AND C6I.C6I_DTMOV <='" + DTOS(dDataFim) + "' " 							
		cSelect += " AND C01.C01_CODIGO IN ( '2D' )	
		cSelect += " AND C6I.C6I_FILIAL = '" + xFilial("C6I") + "' "
		cSelect += " AND C6I.D_E_L_E_T_ = '' ) C6I_DCFIM2D " 
		
		cSelect += ",(SELECT MIN(C6I_DTMOV) FROM "
		cSelect += RetSqlName("C6F") + " C6F "   
	 
		cSelect += " LEFT JOIN " + RetSqlName("C6G") + " C6G ON ( C6G.C6G_FILIAL = '" + xFilial("C6G") + "' AND C6G.C6G_ID = C6F.C6F_ID AND C6G.D_E_L_E_T_ = '' ) 
		cSelect += " LEFT JOIN " + RetSqlName("C6I") + " C6I ON ( C6I.C6I_FILIAL = '" + xFilial("C6I") + "' AND C6I.C6I_ID = C6G.C6G_ID AND C6I.C6I_DTMOV = C6G.C6G_DTMOV AND C6I.D_E_L_E_T_ = '' ) 	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6J") + " C6J ON ( C6J.C6J_FILIAL = '" + xFilial("C6J") + "' AND C6J.C6J_ID = C6I.C6I_ID AND C6J.C6J_DTMOV = C6I.C6I_DTMOV AND C6J.C6J_CMOD = C6I.C6I_CMOD"
		cSelect += " AND C6J.C6J_CODSIT = C6I.C6I_CODSIT AND C6J.C6J_NUMDOC = C6I.C6I_NUMDOC AND C6J.C6J_DTEMIS = C6I.C6I_DTEMIS AND C6J.D_E_L_E_T_ = '' ) "	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6K") + " C6K ON ( C6K.C6K_FILIAL = '" + xFilial("C6K") + "' AND C6K.C6K_ID = C6J.C6J_ID AND C6K.C6K_DTMOV = C6J.C6J_DTMOV AND C6K.C6K_CMOD = C6J.C6J_CMOD"
		cSelect += " AND C6K.C6K_CODSIT = C6J.C6J_CODSIT AND C6K.C6K_NUMDOC = C6J.C6J_NUMDOC AND C6K.C6K_DTEMIS = C6J.C6J_DTEMIS AND C6K.C6K_IT = C6J.C6J_IT AND C6K.D_E_L_E_T_ = '' ) "
	 
	 	cSelect += " WHERE C6I.C6I_DTMOV >= '" + DTOS(dDataIni) + "' AND C6I.C6I_DTMOV <='" + DTOS(dDataFim) + "' " 							
		cSelect += " AND C01.C01_CODIGO IN ( '59' )	
		cSelect += " AND C6I.C6I_FILIAL = '" + xFilial("C6I") + "' "
		cSelect += " AND C6I.D_E_L_E_T_ = '' ) C6I_DCINI59 " 
		
		cSelect += ",(SELECT MAX(C6I_DTMOV) FROM "
		cSelect += RetSqlName("C6F") + " C6F "   
	 
		cSelect += " LEFT JOIN " + RetSqlName("C6G") + " C6G ON ( C6G.C6G_FILIAL = '" + xFilial("C6G") + "' AND C6G.C6G_ID = C6F.C6F_ID AND C6G.D_E_L_E_T_ = '' ) 
		cSelect += " LEFT JOIN " + RetSqlName("C6I") + " C6I ON ( C6I.C6I_FILIAL = '" + xFilial("C6I") + "' AND C6I.C6I_ID = C6G.C6G_ID AND C6I.C6I_DTMOV = C6G.C6G_DTMOV AND C6I.D_E_L_E_T_ = '' ) 	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6J") + " C6J ON ( C6J.C6J_FILIAL = '" + xFilial("C6J") + "' AND C6J.C6J_ID = C6I.C6I_ID AND C6J.C6J_DTMOV = C6I.C6I_DTMOV AND C6J.C6J_CMOD = C6I.C6I_CMOD"
		cSelect += " AND C6J.C6J_CODSIT = C6I.C6I_CODSIT AND C6J.C6J_NUMDOC = C6I.C6I_NUMDOC AND C6J.C6J_DTEMIS = C6I.C6I_DTEMIS AND C6J.D_E_L_E_T_ = '' ) "	
	
		cSelect += " LEFT JOIN " + RetSqlName("C6K") + " C6K ON ( C6K.C6K_FILIAL = '" + xFilial("C6K") + "' AND C6K.C6K_ID = C6J.C6J_ID AND C6K.C6K_DTMOV = C6J.C6J_DTMOV AND C6K.C6K_CMOD = C6J.C6J_CMOD"
		cSelect += " AND C6K.C6K_CODSIT = C6J.C6J_CODSIT AND C6K.C6K_NUMDOC = C6J.C6J_NUMDOC AND C6K.C6K_DTEMIS = C6J.C6J_DTEMIS AND C6K.C6K_IT = C6J.C6J_IT AND C6K.D_E_L_E_T_ = '' ) "
	 
	 	cSelect += " WHERE C6I.C6I_DTMOV >= '" + DTOS(dDataIni) + "' AND C6I.C6I_DTMOV <='" + DTOS(dDataFim) + "' " 							
		cSelect += " AND C01.C01_CODIGO IN ( '59' )	
		cSelect += " AND C6I.C6I_FILIAL = '" + xFilial("C6I") + "' "
		cSelect += " AND C6I.D_E_L_E_T_ = '' ) C6I_DCFIM59 " 										
	
	EndIF 
	   
	cJoin := RetSqlName("C6F") + " C6F " 

	cJoin += " LEFT JOIN " + RetSqlName("C6G") + " C6G ON ( C6G.C6G_FILIAL = '" + xFilial("C6G") + "' AND C6G.C6G_ID = C6F.C6F_ID AND C6G.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C6I") + " C6I ON ( C6I.C6I_FILIAL = '" + xFilial("C6I") + "' AND C6I.C6I_ID = C6G.C6G_ID AND C6I.C6I_DTMOV = C6G.C6G_DTMOV AND C6I.D_E_L_E_T_ = '' ) 	

	cJoin += " LEFT JOIN " + RetSqlName("C6J") + " C6J ON ( C6J.C6J_FILIAL = '" + xFilial("C6J") + "' AND C6J.C6J_ID = C6I.C6I_ID AND C6J.C6J_DTMOV = C6I.C6I_DTMOV AND C6J.C6J_CMOD = C6I.C6I_CMOD"
	cJoin += " AND C6J.C6J_CODSIT = C6I.C6I_CODSIT AND C6J.C6J_NUMDOC = C6I.C6I_NUMDOC AND C6J.C6J_DTEMIS = C6I.C6I_DTEMIS AND C6J.D_E_L_E_T_ = '' ) "	

	cJoin += " LEFT JOIN " + RetSqlName("C6K") + " C6K ON ( C6K.C6K_FILIAL = '" + xFilial("C6K") + "' AND C6K.C6K_ID = C6J.C6J_ID AND C6K.C6K_DTMOV = C6J.C6J_DTMOV AND C6K.C6K_CMOD = C6J.C6J_CMOD"
	cJoin += " AND C6K.C6K_CODSIT = C6J.C6J_CODSIT AND C6K.C6K_NUMDOC = C6J.C6J_NUMDOC AND C6K.C6K_DTEMIS = C6J.C6J_DTEMIS AND C6K.C6K_IT = C6J.C6J_IT AND C6K.D_E_L_E_T_ = '' ) "

	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S ON ( C3S.C3S_FILIAL = '" + xFilial("C3S") + "' AND C3S.C3S_ID = C6K.C6K_CODTRI 	AND C3S.D_E_L_E_T_ = '' ) "				
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1O.C1O_ID = C6J.C6J_CCONT 	AND C1O.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID = C6J.C6J_IT  	AND C1L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID = C6I.C6I_CMOD 	AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0W") + " C0W ON ( C0W.C0W_FILIAL = '" + xFilial("C0W") + "' AND C0W.C0W_ID = C6F.C6F_CODECF 	AND C0W.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y ON ( C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID = C6J.C6J_CFOP 	AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = '" + xFilial("C02") + "' AND C02.C02_ID = C6I.C6I_CMOD 	AND C02.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17 ON ( C17.C17_FILIAL = '" + xFilial("C17") + "' AND C17.C17_ID = C6K.C6K_CST  AND C6K.D_E_L_E_T_ = '' ) "		
	
	cWhere := " C6I.C6I_DTMOV >= '" + DTOS(dDataIni) + "' AND C6I.C6I_DTMOV <='" + DTOS(dDataFim) + "' "
	
	If cAlias == "C490"
		cWhere += " AND C01.C01_CODIGO IN ( '02', '2D', '59' )	
	Else
		cWhere += " AND C01.C01_CODIGO IN ( '02', '2D' ) AND ( C3S.C3S_CODIGO = '06' OR C3S.C3S_CODIGO = '07' )
	EndIf
	
	cWhere += " AND C6F.C6F_FILIAL = '" + xFilial("C6F") + "' "
	cWhere += " AND C6F.D_E_L_E_T_ = ''  "     
    
    If cAlias == "C490"	
		cOrderBy := " ORDER BY C6I.C6I_CMOD,C6K.C6K_CODTRI,C6J.C6J_IT,C6K.C6K_CST"
	Else
		cOrderBy := " ORDER BY C6F.C6F_ID, C6G.C6G_DTMOV, C3S.C3S_CODIGO, C1L.C1L_CODIGO, " 
		cOrderBy += " C17.C17_CODIGO, C6K.C6K_ALQPRD, C6K.C6K_ALQQTD, C1O.C1O_CODIGO " 	
	EndIf	                                                                        
	
ElseIf cAlias == "C380"                                                      

	cSelect := " C20.C20_CHVNF,C30.C30_NUMITE,C20.C20_INDOPE,C20.C20_INDEMI,C01.C01_CODIGO,C20.C20_SERIE,C20.C20_NUMDOC,"
	cSelect += " C20.C20_DTES,C20.C20_VLDOC,C35.C35_CODTRI, C35.C35_BASE, C35.C35_VALOR,  C3S2.C3S_CODIGO,"
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO,C1L.C1L_DESCRI, C1O.C1O_FILIAL, C1O.C1O_CODIGO,"
    cSelect += " C30.C30_TOTAL, C30.C30_CODITE, C30.C30_VLRITE, C35.C35_CST,C35.C35_ALIQ,C02.C02_CODIGO,C35.C35_BASEQT,C35.C35_ALIQQT," 

    cSelect += "(SELECT MIN(C20A.C20_DTDOC) "
	cSelect += " FROM "+RetSqlName("C20") + " C20A "  
	cSelect += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20A.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	 	 
	cSelect += " WHERE C20A.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20A.C20_DTDOC <='" + DTOS(dDataFim) + "' "
	cSelect += " AND C01.C01_CODIGO = '02' " 
	cSelect += " AND C20A.C20_INDOPE = '1' "
	cSelect += " AND C20A.C20_FILIAL = '" + xFilial("C20") + "' "
	cSelect += " AND C20A.D_E_L_E_T_ = '' )DTINI ," 
    
    cSelect += "(SELECT MAX(C20A.C20_DTDOC) "
	cSelect += " FROM "+RetSqlName("C20") + " C20A "  
	cSelect += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20A.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	 	 
	cSelect += " WHERE C20A.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20A.C20_DTDOC <='" + DTOS(dDataFim) + "' "
	cSelect += " AND C01.C01_CODIGO = '02' " 
	cSelect += " AND C20A.C20_INDOPE = '1' "
	cSelect += " AND C20A.C20_FILIAL = '" + xFilial("C20") + "' "
	cSelect += " AND C20A.D_E_L_E_T_ = '' )DTFIM ," 
    
    cSelect += "(SELECT MIN(C20A.C20_NUMDOC) "
	cSelect += " FROM "+RetSqlName("C20") + " C20A "  
	cSelect += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20A.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	 	 
	cSelect += " WHERE C20A.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20A.C20_DTDOC <='" + DTOS(dDataFim) + "' "
	cSelect += " AND C01.C01_CODIGO = '02' " 
	cSelect += " AND C20A.C20_INDOPE = '1' "
	cSelect += " AND C20A.C20_FILIAL = '" + xFilial("C20") + "' "
	cSelect += " AND C20A.D_E_L_E_T_ = '' )DOCINI ,"  
	
    cSelect += "(SELECT MAX(C20A.C20_NUMDOC) "
	cSelect += " FROM "+RetSqlName("C20") + " C20A "  
	cSelect += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20A.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	 	 
	cSelect += " WHERE C20A.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20A.C20_DTDOC <='" + DTOS(dDataFim) + "' "
	cSelect += " AND C01.C01_CODIGO = '02' " 
	cSelect += " AND C20A.C20_INDOPE = '1' "
	cSelect += " AND C20A.C20_FILIAL = '" + xFilial("C20") + "' "
	cSelect += " AND C20A.D_E_L_E_T_ = '' )DOCFIM, "

    cSelect += "(SELECT SUM(C20A.C20_VLDOC)"
	cSelect += " FROM "+RetSqlName("C20") + " C20A "
	cSelect += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20A.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cSelect += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = '" + xFilial("C02") + "' AND C02.C02_ID    = C20A.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "	
	cSelect += " WHERE C20A.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20A.C20_DTDOC <='" + DTOS(dDataFim) + "' "
	cSelect += " AND C01.C01_CODIGO = '02' "               
	cSelect += " AND C02.C02_CODIGO = '02' "               
	cSelect += " AND C20A.C20_INDOPE = '1' "
	cSelect += " AND C20A.C20_FILIAL = '" + xFilial("C20") + "' "
	cSelect += " AND C20A.D_E_L_E_T_ = '' ) VALCANC ,"
	
	cSelect += "(SELECT SUM(C20A.C20_VLDOC)"
	cSelect += " FROM "+RetSqlName("C20") + " C20A "
	cSelect += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20A.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cSelect += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = '" + xFilial("C02") + "' AND C02.C02_ID    = C20A.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "	
	cSelect += " WHERE C20A.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20A.C20_DTDOC <='" + DTOS(dDataFim) + "' "
	cSelect += " AND C01.C01_CODIGO = '02' "               
	cSelect += " AND C02.C02_CODIGO NOT IN ('02','03','04','05')"               
	cSelect += " AND C20A.C20_INDOPE = '1' "
	cSelect += " AND C20A.C20_FILIAL = '" + xFilial("C20") + "' "
	cSelect += " AND C20A.D_E_L_E_T_ = '' ) VALTOT "

	cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName("C30") + " C30 ON ( C30.C30_FILIAL = '" + xFilial("C30") + "' AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_  = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1O.C1O_ID = C30.C30_CTACTB AND C1O.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	

	cJoin += " LEFT JOIN " + RetSqlName("C35") + " C35 ON ( C35.C35_FILIAL = '" + xFilial("C35") + "' AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE AND C35.C35_CODTRI IN('000002','000004', '000005', '000006','000007','000008','000009','000010','000011','000014','000015') AND C35.D_E_L_E_T_ = ' ' ) "

	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S2 ON ( C3S2.C3S_FILIAL = '" + xFilial("C3S") + "' AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = '" + xFilial("C02") + "' AND C02.C02_ID    = C20.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "
	
	cWhere := " C20.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C01.C01_CODIGO = '02' "               
	cWhere += " AND C20.C20_INDOPE = '1' "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     

	cWhere += " AND C20.C20_CHVNF IN (SELECT DISTINCT(C2F.C2F_CHVNF) "
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) )"	
    
	If GetMv("MV_SKPENC") .And. !(GetMv("MV_SPEDCSC "))
		cWhere += " AND C35.C35_CST NOT IN ('000026','000027','000028','000030','000031','000032') " 
	Endif
		
	cOrderBY := " ORDER BY C20.C20_CHVNF,C30.C30_CODITE,C20.C20_NUMDOC,C35.C35_CST,C3S_CODIGO"

//Movimentacao de NFs
ElseIf cAlias == "C500"      
	
	cSelect := " C20.C20_CHVNF,C20.C20_DTDOC,C20.C20_DTES,C20.C20_SERIE,C20.C20_SUBSER,C20.C20_NUMDOC,C3Q.C3Q_CODINF,C1O.C1O_CODIGO,C35.C35_CST,C11.C11_CODIGO,C3S2.C3S_CODIGO,C35.C35_ALIQ,C1H.C1H_CODPAR,C01.C01_CODIGO,C02.C02_CODIGO, C35.C35_ALIQ, C35.C35_ALIQQT,"
	cSelect += " C20.C20_VLDOC C20_VLDOC, SUM(C30.C30_VLRITE) C30_VLRITE, SUM(C30.C30_TOTAL) C30_TOTAL, SUM(C35.C35_BASE) C35_BASE, SUM(C35.C35_BASEQT) C35_BASEQT, SUM(C35.C35_VALOR) C35_VALOR, " 
	
	//Retorna o valor totalizado de ICMS 
	cSelect +=  "(SELECT SUM(C352.C35_VALOR) FROM "+RetSqlName('C35')+ " C352 "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C352.C35_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	cSelect +=  " WHERE C20.C20_CHVNF = C352.C35_CHVNF AND C3S.C3S_CODIGO IN( '02' ) AND C352.D_E_L_E_T_ = ' ' ) C20_VLICM, " 
	
	//Retorna o valor totalizado de PIS
	cSelect +=  " (SELECT SUM(C352.C35_VALOR) FROM "+RetSqlName('C35')+ " C352 "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C352.C35_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	cSelect +=  " WHERE C20.C20_CHVNF = C352.C35_CHVNF AND C3S.C3S_CODIGO IN( '06' ) AND C352.D_E_L_E_T_ = ' ' ) C20_VLPIS, "
	
	//Retorna o valor totalizado de COFINS
	cSelect +=  "(SELECT SUM(C352.C35_VALOR) FROM "+RetSqlName('C35')+ " C352 "
	cSelect +=  " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C352.C35_CODTRI AND C3S.D_E_L_E_T_= ' ') " 
	cSelect +=  " WHERE C20.C20_CHVNF = C352.C35_CHVNF AND C3S.C3S_CODIGO IN( '07' ) AND C352.D_E_L_E_T_ = ' ' ) C20_VLCOF "	   
    
	cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName("C30") + " C30 ON ( C30.C30_FILIAL = '" + xFilial("C30") + "' AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1O.C1O_ID = C30.C30_CTACTB AND C1O.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C1N") + " C1N ON ( C1N.C1N_FILIAL = '" + xFilial("C1N") + "' AND C1N.C1N_ID  = C30.C30_NATOPE AND C1N.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C11") + " C11 ON ( C11.C11_FILIAL = '" + xFilial("C11") + "' AND C11.C11_ID  = C30.C30_NATBCC AND C11.D_E_L_E_T_ = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	

	cJoin += " LEFT JOIN " + RetSqlName("C35") + " C35 ON ( C35.C35_FILIAL = '" + xFilial("C35") + "' AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE AND C35.C35_CODTRI IN('000006','000007','000008','000009','000010','000011','000014','000015') AND C35.D_E_L_E_T_ = ' ' ) "

	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S2 ON ( C3S2.C3S_FILIAL = '" + xFilial("C3S") + "' AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName("C1H") + " C1H ON ( C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = '" + xFilial("C02") + "' AND C02.C02_ID    = C20.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "
   	cJoin += " LEFT JOIN " + RetSqlName("C21") + " C21 ON ( C21.C21_FILIAL = '" + xFilial( "C21" ) + "' AND C21.C21_CHVNF = C20.C20_CHVNF	AND C21.D_E_L_E_T_ = '' ) "
 	cJoin += " LEFT JOIN " + RetSqlName("C3Q") + " C3Q ON ( C3Q.C3Q_FILIAL = '" + xFilial( "C3Q" ) + "' AND C3Q.C3Q_ID    = C21.C21_CODINF	AND C3Q.D_E_L_E_T_ = '' ) "

//	cWhere := " C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='" + DTOS(dDataFim) + "' "
	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" 		 + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere += " AND C01.C01_CODIGO IN ( '06', '28', '29' ) "
	cWhere += " AND C20.C20_INDOPE = '0' " 
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     

	cWhere += " AND (C20.C20_CHVNF IN (SELECT DISTINCT(C2F.C2F_CHVNF) " 
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) ) OR C20.C20_CODSIT IN ('000003','000004','000005','000006'))"	
	
	cGroup := " GROUP BY C20.C20_CHVNF,C20.C20_DTDOC,C20.C20_DTES,C20.C20_SERIE,C20.C20_SUBSER,C20.C20_NUMDOC,C20.C20_VLDOC,C3Q.C3Q_CODINF,C1O.C1O_CODIGO,C35.C35_CST,C11.C11_CODIGO,C3S2.C3S_CODIGO,C35.C35_ALIQ,C1H.C1H_CODPAR,C01.C01_CODIGO,C02.C02_CODIGO, C35.C35_ALIQ, C35.C35_ALIQQT "
	
	cGroup += " ORDER BY C20.C20_NUMDOC,C20.C20_DTES,C20.C20_SERIE, C35.C35_CST"  
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Movimentacao de Bloco C600³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf cAlias == "C600"
			
	cSelect := " C20.C20_FILIAL, C20.C20_CHVNF, C20.C20_INDOPE, C20.C20_INDEMI, C20.C20_SERIE, C20.C20_SUBSER, C20.C20_NUMDOC, C20.C20_DTDOC, C20.C20_DTES, "
	cSelect += " C20.C20_VLDOC, C20.C20_VLDESC, C20.C20_VLMERC, C20_VLRDA, C3S2.C3S_CODIGO, "
	cSelect += " C30.C30_NUMITE, C30.C30_QUANT, C30.C30_VLRITE, C30.C30_VLDESC, C30.C30_CODITE, C30.C30_TOTAL, "
	cSelect += " C35.C35_ALIQ, C35.C35_BASEQT, C35.C35_ALIQQT, C35.C35_VLRPAU, C35.C35_CODTRI, C35.C35_BASE, C35.C35_VALOR, C35_VLNT, C35_CST,   "
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C0Y.C0Y_CODIGO, " 
	cSelect += " C1O.C1O_FILIAL, C1O.C1O_CODIGO, C1H.C1H_CODPAR, C01.C01_CODIGO , C02.C02_CODIGO, C07.C07_CODIGO, "
	cSelect += " C1J.C1J_FILIAL, C1J.C1J_CODIGO, "
	cSelect += " C0L.C0L_CODIGO, C0N.C0N_CODIGO, C09.C09_CODIGO "
		
	cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName("C30") + " C30  ON ( C30.C30_FILIAL  = '" + xFilial("C30") + "' AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_  = '' ) "		
	
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O  ON ( C1O.C1O_FILIAL  = '" + xFilial("C1O") + "' AND C1O.C1O_ID = C30.C30_CTACTB AND C1O.D_E_L_E_T_ = '' )  "
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y  ON ( C0Y.C0Y_FILIAL  = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID  = C30.C30_CFOP AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L  ON ( C1L.C1L_FILIAL  = '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C1J") + " C1J  ON ( C1J.C1J_FILIAL  = '" + xFilial("C1J") + "' AND C1J.C1J_ID  = C30.C30_UM AND C1J.D_E_L_E_T_ = '' ) "

	cJoin += " LEFT JOIN " + RetSqlName("C35") + " C35 ON ( C35.C35_FILIAL = '" + xFilial("C35") + "' AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE AND C35.C35_CODTRI IN('000002', '000004', '000006','000007','000008','000009','000010','000011','000014','000015') AND C35.D_E_L_E_T_ = ' ' ) "

	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S2 ON ( C3S2.C3S_FILIAL = '" + xFilial("C3S") + "' AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName("C1H") + " C1H ON ( C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C07") + " C07 ON ( C07.C07_FILIAL = '" + xFilial("C07") + "' AND C07.C07_UF    = C1H.C1H_UF AND C07.C07_ID = C1H.C1H_CODMUN AND C07.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C09") + " C09 ON ( C09.C09_FILIAL = '" + xFilial("C09") + "' AND C09.C09_ID = C1H.C1H_UF  AND C09.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = '" + xFilial("C02") + "' AND C02.C02_ID    = C20.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C2E") + " C2E ON ( C2E.C2E_FILIAL = '" + xFilial("C2E") + "' AND C2E.C2E_CHVNF = C20.C20_CHVNF AND C2E.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0L") + " C0L ON ( C0L.C0L_FILIAL = '" + xFilial("C0L") + "' AND C0L.C0L_ID    = C2E.C2E_CODCON AND C0L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0N") + " C0N ON ( C0N.C0N_FILIAL = '" + xFilial("C0N") + "' AND C0N.C0N_ID    = C2E.C2E_GRPTEN AND C0N.D_E_L_E_T_ = '' ) "	
		
	cWhere := " C20.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C01.C01_CODIGO IN ( '06', '28', '29' ) "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.C20_INDOPE = '1' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     

	cWhere += " AND C20.C20_CHVNF IN (SELECT DISTINCT(C2F.C2F_CHVNF) " 
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) )"		
    	
	cOrderBy := " ORDER BY C01.C01_CODIGO, C07.C07_CODIGO, C20.C20_SERIE, C20.C20_SUBSER, C0L.C0L_CODIGO, C20.C20_DTDOC, C30.C30_CODITE,C3S2.C3S_CODIGO,C35.C35_CST "	

ElseIf cAlias == "C600Cons"

	cSelect := " C01.C01_CODIGO, C09.C09_CODIGO, C07.C07_CODIGO, C7I.C7I_SER, C7I.C7I_SUB, C7I.C7I_CODCON, C7I.C7I_QTDCON, " 
	cSelect += " C7I.C7I_QTDCAN, C7I.C7I_DTDOC, C7I.C7I_VLDOC, C7I.C7I_VLDESC, C7I.C7I_CONS, C7I.C7I_VLFORN, C7I.C7I_VLSERV, "
	cSelect += " C7I.C7I_VLTERC, C7I.C7I_VLDA, C7I.C7I_BCICM, C7I.C7I_VLICM, C7I.C7I_BCICST, C7I.C7I_VLICST, C7I.C7I_VLPIS, "
	cSelect += " C7I.C7I_VLCOFI, " 
	cSelect += " C17P.C17_CODIGO CSTPIS, C7J.C7J_VLRITE, C7J.C7J_VLRBC, C7J.C7J_ALIQ, C7J.C7J_VL, C1OP.C1O_FILIAL, C1OP.C1O_CODIGO CTAPIS, "
	cSelect += " C17C.C17_CODIGO CSTCOF, C7K.C7K_VLRITE, C7K.C7K_VLBC, C7K.C7K_ALIQ, C7K.C7K_VL,C1OC.C1O_FILIAL, C1OC.C1O_CODIGO  CTACOF, "
	cSelect += " C1G.C1G_NUMPRO, C1G.C1G_INDPRO, C0L.C0L_CODIGO "
  
  	cJoin := RetSqlName("C7I") + " C7I "  //C600 - Consol.Diária Docs 06,28 e 29  
  	cJoin += " LEFT JOIN " + RetSqlName("C7J") + " C7J  ON ( C7I.C7I_FILIAL = C7J.C7J_FILIAL  AND C7I.C7I_ID = C7J.C7J_ID AND C7J.D_E_L_E_T_ = ' ' ) " //C601 - Documentos de Saídas Pis/Pasep 
  	cJoin += " LEFT JOIN " + RetSqlName("C7K") + " C7K  ON ( C7I.C7I_FILIAL = C7K.C7K_FILIAL  AND C7I.C7I_ID = C7K.C7K_ID AND C7K.D_E_L_E_T_ = ' ' ) "  //C605 - Documentos de Saídas Cofins    
  	cJoin += " LEFT JOIN " + RetSqlName("C7L") + " C7L  ON ( C7I.C7I_FILIAL = C7L.C7L_FILIAL  AND C7I.C7I_ID = C7L.C7L_ID AND C7L.D_E_L_E_T_ = ' ' ) "  //C609 - Processos Referenciados        

	//Municipios do IBGE
  	cJoin += " LEFT JOIN " + RetSqlName("C07") + " C07 ON ( C07.C07_FILIAL = '" + xFilial("C07") + "' AND C07.C07_ID = C7I.C7I_CODMUN AND C07.D_E_L_E_T_ = '' ) "
  	//Unidades Federativas                                  
  	cJoin += " LEFT JOIN " + RetSqlName("C09") + " C09 ON ( C09.C09_FILIAL = '" + xFilial("C09") + "' AND C09.C09_ID = C7I.C7I_UF     AND C09.D_E_L_E_T_ = '' ) "

  	//Modelos dos Documentos Fiscais 
  	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID  = C7I.C7I_CODMOD AND C01.D_E_L_E_T_ = '' ) "	

  	//Classe de Consumo E.Eletrica/Gas.
  	cJoin += " LEFT JOIN " + RetSqlName("C0L") + " C0L ON ( C0L.C0L_FILIAL = '" + xFilial("C0L") + "' AND C0L.C0L_ID  = C7I.C7I_CODCON AND C0L.D_E_L_E_T_ = '' ) "	

  	//Situação Tributaria Pis/Cofins
  	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17P ON ( C17P.C17_FILIAL = '" + xFilial("C17") + "' AND C17P.C17_ID = C7J.C7J_CST AND C17P.D_E_L_E_T_ = '' ) "
  	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17C ON ( C17C.C17_FILIAL = '" + xFilial("C17") + "' AND C17C.C17_ID = C7K.C7K_CST AND C17C.D_E_L_E_T_ = '' ) "

  	//Planos de Contas Contabeis
  	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1OP ON ( C1OP.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1OP.C1O_ID = C7J.C7J_CODCTA AND C1OP.D_E_L_E_T_ = '' )  "
  	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1OC ON ( C1OC.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1OC.C1O_ID = C7K.C7K_CODCTA AND C1OC.D_E_L_E_T_ = '' )  "
  	
  	//Processos referenciados
  	cJoin += " LEFT JOIN " + RetSqlName("C1G") + " C1G ON ( C1G.C1G_FILIAL = '" + xFilial("C1G") + "' AND C1G.C1G_ID = C7L.C7L_NUMPRO AND C1G.D_E_L_E_T_ = '' )  "
  	
	cWhere := "  C7I.C7I_FILIAL = '" + xFilial("C7I") + "' " 
	cWhere += "  AND C01.C01_CODIGO IN ( '06', '28', '29' ) AND C7I.D_E_L_E_T_ = '' "   

	
ElseIf cAlias == "C800"     

	cSelect +=	" C5R.C5R_CODSIT, C5R.C5R_NUMCFE, C5R.C5R_VLCFE, C5R.C5R_CHVCFE, C5R.C5R_CNPJ, C5R.C5R_CPF, C5R.C5R_VLDESC, C5R.C5R_VLMERC, C5R.C5R_VLOUTD, C5R.C5R_DTDOC," 
	cSelect +=	" C5S.C5S_CODIGO, C5S.C5S_VLOPR, C5S.C5S_CFOP, C5S.C5S_CODOBS, C5S.C5S_CODCTA,C1O.C1O_CODIGO,"
	cSelect +=	" C5T.C5T_CODTRI, C5T.C5T_CST, C5T.C5T_BASE, C5T.C5T_ALIQ, C5T.C5T_VALOR, C5T.C5T_BASEQT, C5T.C5T_ALIQQT,"
	cSelect +=	" C5Q.C5Q_ID, C02.C02_CODIGO, C0W.C0W_ECFFAB, C0Y.C0Y_CODIGO, C3S.C3S_CODIGO, C1L.C1L_FILIAL, C1L.C1L_CODIGO, C5T.C5T_VLRPAU "
	
	cSelect += ",(SELECT SUM(C5T.C5T_VALOR) FROM "
	cSelect += RetSqlName("C5R") + " C5RA "  		 	 	        
 	cSelect += " LEFT JOIN " + RetSqlName("C5S") + " C5S ON ( C5S.C5S_FILIAL = '" + xFilial("C5S") + "' AND C5S.C5S_ID = C5RA.C5R_ID AND C5S.C5S_DTDOC = C5RA.C5R_DTDOC AND C5S.C5S_CODSIT = C5RA.C5R_CODSIT AND C5S.C5S_NUMCFE = C5RA.C5R_NUMCFE AND C5S.D_E_L_E_T_ = '' ) " 	
	cSelect += " LEFT JOIN " + RetSqlName("C5T") + " C5T ON ( C5T.C5T_FILIAL = '" + xFilial("C5T") + "' AND C5T.C5T_ID = C5S.C5S_ID AND C5T.C5T_DTDOC = C5S.C5S_DTDOC AND C5T.C5T_CODSIT = C5S.C5S_CODSIT AND C5T.C5T_NUMCFE = C5S.C5S_NUMCFE AND C5T.C5T_CODIGO = C5S.C5S_CODIGO AND C5T.D_E_L_E_T_ = '' ) " 
	cSelect += " LEFT JOIN " + RetSqlName( 'C3S' ) + " C3S ON ( C3S.C3S_FILIAL = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C5T.C5T_CODTRI 	AND C3S.D_E_L_E_T_ = '' ) "					
	cSelect += " WHERE C5R.C5R_DTDOC >= '" + DTOS(dDataIni) + "' AND C5R.C5R_DTDOC <='" + DTOS(dDataFim) + "' "   
	cSelect += " AND C3S.C3S_CODIGO = '06' "
	cSelect += " AND C5T.C5T_NUMCFE = C5R.C5R_NUMCFE ) TOTPIS" 
	
	cSelect += ",(SELECT SUM(C5T.C5T_VALOR) FROM "
	cSelect += RetSqlName("C5R") + " C5RA "  		 	 	        
 	cSelect += " LEFT JOIN " + RetSqlName("C5S") + " C5S ON ( C5S.C5S_FILIAL = '" + xFilial("C5S") + "' AND C5S.C5S_ID = C5RA.C5R_ID AND C5S.C5S_DTDOC = C5RA.C5R_DTDOC AND C5S.C5S_CODSIT = C5RA.C5R_CODSIT AND C5S.C5S_NUMCFE = C5RA.C5R_NUMCFE AND C5S.D_E_L_E_T_ = '' ) " 	
	cSelect += " LEFT JOIN " + RetSqlName("C5T") + " C5T ON ( C5T.C5T_FILIAL = '" + xFilial("C5T") + "' AND C5T.C5T_ID = C5S.C5S_ID AND C5T.C5T_DTDOC = C5S.C5S_DTDOC AND C5T.C5T_CODSIT = C5S.C5S_CODSIT AND C5T.C5T_NUMCFE = C5S.C5S_NUMCFE AND C5T.C5T_CODIGO = C5S.C5S_CODIGO AND C5T.D_E_L_E_T_ = '' ) " 
	cSelect += " LEFT JOIN " + RetSqlName( 'C3S' ) + " C3S ON ( C3S.C3S_FILIAL = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C5T.C5T_CODTRI 	AND C3S.D_E_L_E_T_ = '' ) "					
	cSelect += " WHERE C5R.C5R_DTDOC >= '" + DTOS(dDataIni) + "' AND C5R.C5R_DTDOC <='" + DTOS(dDataFim) + "' "   
	cSelect += " AND C3S.C3S_CODIGO = '07' "
	cSelect += " AND C5T.C5T_NUMCFE = C5R.C5R_NUMCFE ) TOTCOF" 	
	
	cSelect += ",(SELECT SUM(C5T.C5T_VALOR) FROM "
	cSelect += RetSqlName("C5R") + " C5RA "  		 	 	        
 	cSelect += " LEFT JOIN " + RetSqlName("C5S") + " C5S ON ( C5S.C5S_FILIAL = '" + xFilial("C5S") + "' AND C5S.C5S_ID = C5RA.C5R_ID AND C5S.C5S_DTDOC = C5RA.C5R_DTDOC AND C5S.C5S_CODSIT = C5RA.C5R_CODSIT AND C5S.C5S_NUMCFE = C5RA.C5R_NUMCFE AND C5S.D_E_L_E_T_ = '' ) " 	
	cSelect += " LEFT JOIN " + RetSqlName("C5T") + " C5T ON ( C5T.C5T_FILIAL = '" + xFilial("C5T") + "' AND C5T.C5T_ID = C5S.C5S_ID AND C5T.C5T_DTDOC = C5S.C5S_DTDOC AND C5T.C5T_CODSIT = C5S.C5S_CODSIT AND C5T.C5T_NUMCFE = C5S.C5S_NUMCFE AND C5T.C5T_CODIGO = C5S.C5S_CODIGO AND C5T.D_E_L_E_T_ = '' ) " 
	cSelect += " LEFT JOIN " + RetSqlName( 'C3S' ) + " C3S ON ( C3S.C3S_FILIAL = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C5T.C5T_CODTRI 	AND C3S.D_E_L_E_T_ = '' ) "						
	cSelect += " WHERE C5R.C5R_DTDOC >= '" + DTOS(dDataIni) + "' AND C5R.C5R_DTDOC <='" + DTOS(dDataFim) + "' "   
	cSelect += " AND C3S.C3S_CODIGO = '02' "
	cSelect += " AND C5T.C5T_NUMCFE = C5R.C5R_NUMCFE ) TOTICMS"  
	
	cSelect += ",(SELECT SUM(C5T.C5T_VALOR) FROM "
	cSelect += RetSqlName("C5R") + " C5RA "  		 	 	        
 	cSelect += " LEFT JOIN " + RetSqlName("C5S") + " C5S ON ( C5S.C5S_FILIAL = '" + xFilial("C5S") + "' AND C5S.C5S_ID = C5RA.C5R_ID AND C5S.C5S_DTDOC = C5RA.C5R_DTDOC AND C5S.C5S_CODSIT = C5RA.C5R_CODSIT AND C5S.C5S_NUMCFE = C5RA.C5R_NUMCFE AND C5S.D_E_L_E_T_ = '' ) " 	
	cSelect += " LEFT JOIN " + RetSqlName("C5T") + " C5T ON ( C5T.C5T_FILIAL = '" + xFilial("C5T") + "' AND C5T.C5T_ID = C5S.C5S_ID AND C5T.C5T_DTDOC = C5S.C5S_DTDOC AND C5T.C5T_CODSIT = C5S.C5S_CODSIT AND C5T.C5T_NUMCFE = C5S.C5S_NUMCFE AND C5T.C5T_CODIGO = C5S.C5S_CODIGO AND C5T.D_E_L_E_T_ = '' ) " 
	cSelect += " LEFT JOIN " + RetSqlName( 'C3S' ) + " C3S ON ( C3S.C3S_FILIAL = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C5T.C5T_CODTRI 	AND C3S.D_E_L_E_T_ = '' ) "					
	cSelect += " WHERE C5R.C5R_DTDOC >= '" + DTOS(dDataIni) + "' AND C5R.C5R_DTDOC <='" + DTOS(dDataFim) + "' "   
	cSelect += " AND C3S.C3S_CODIGO = '08' "
	cSelect += " AND C5T.C5T_NUMCFE = C5R.C5R_NUMCFE ) TOTPISST" 
	
	cSelect += ",(SELECT SUM(C5T.C5T_VALOR) FROM "
	cSelect += RetSqlName("C5R") + " C5RA "  		 	 	        
 	cSelect += " LEFT JOIN " + RetSqlName("C5S") + " C5S ON ( C5S.C5S_FILIAL = '" + xFilial("C5S") + "' AND C5S.C5S_ID = C5RA.C5R_ID AND C5S.C5S_DTDOC = C5RA.C5R_DTDOC AND C5S.C5S_CODSIT = C5RA.C5R_CODSIT AND C5S.C5S_NUMCFE = C5RA.C5R_NUMCFE AND C5S.D_E_L_E_T_ = '' ) " 	
	cSelect += " LEFT JOIN " + RetSqlName("C5T") + " C5T ON ( C5T.C5T_FILIAL = '" + xFilial("C5T") + "' AND C5T.C5T_ID = C5S.C5S_ID AND C5T.C5T_DTDOC = C5S.C5S_DTDOC AND C5T.C5T_CODSIT = C5S.C5S_CODSIT AND C5T.C5T_NUMCFE = C5S.C5S_NUMCFE AND C5T.C5T_CODIGO = C5S.C5S_CODIGO AND C5T.D_E_L_E_T_ = '' ) " 
	cSelect += " LEFT JOIN " + RetSqlName( 'C3S' ) + " C3S ON ( C3S.C3S_FILIAL = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C5T.C5T_CODTRI 	AND C3S.D_E_L_E_T_ = '' ) "						
	cSelect += " WHERE C5R.C5R_DTDOC >= '" + DTOS(dDataIni) + "' AND C5R.C5R_DTDOC <='" + DTOS(dDataFim) + "' "   
	cSelect += " AND C3S.C3S_CODIGO = '09' "
	cSelect += " AND C5T.C5T_NUMCFE = C5R.C5R_NUMCFE ) TOTCOFST" 			   	

	
	cJoin := RetSqlName("C5Q") + " C5Q " 
	cJoin += " LEFT JOIN " + RetSqlName("C5R") + " C5R ON ( C5R.C5R_FILIAL = '" + xFilial("C5R") + "' AND C5R.C5R_ID = C5Q.C5Q_ID AND C5R.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C5S") + " C5S ON ( C5S.C5S_FILIAL = '" + xFilial("C5S") + "' AND C5S.C5S_ID = C5R.C5R_ID AND C5S.C5S_DTDOC = C5R.C5R_DTDOC AND C5S.C5S_CODSIT = C5R.C5R_CODSIT AND C5S.C5S_NUMCFE = C5R.C5R_NUMCFE AND C5S.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C5T") + " C5T ON ( C5T.C5T_FILIAL = '" + xFilial("C5T") + "' AND C5T.C5T_ID = C5S.C5S_ID AND C5T.C5T_DTDOC = C5S.C5S_DTDOC AND C5T.C5T_CODSIT = C5S.C5S_CODSIT AND C5T.C5T_NUMCFE = C5S.C5S_NUMCFE AND C5T.C5T_CODIGO = C5S.C5S_CODIGO AND C5T.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = '" + xFilial("C02") + "' AND C02.C02_ID = C5R.C5R_CODSIT AND C02.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0W") + " C0W ON ( C0W.C0W_FILIAL = '" + xFilial("C0W") + "' AND C0W.C0W_ID = C5Q.C5Q_MODSAT 	AND C0W.D_E_L_E_T_ = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y ON ( C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID = C5S.C5S_CFOP 	AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S ON ( C3S.C3S_FILIAL = '" + xFilial("C3S") + "' AND C3S.C3S_ID = C5T.C5T_CODTRI 	AND C3S.D_E_L_E_T_ = '' ) "				
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID = C5S.C5S_CODIGO 	AND C1L.D_E_L_E_T_ = '' ) "    
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL 	= '" + xFilial("C1O") + "' AND C1O.C1O_ID = C5S.C5S_CODCTA 	AND C1O.D_E_L_E_T_ = '' ) "

	cWhere := " C5R.C5R_DTDOC >= '" + DTOS(dDataIni) + "' AND C5R.C5R_DTDOC <='" + DTOS(dDataFim) + "' "  
	
	cOrderBy += " ORDER BY C5Q_MODSAT,C5R_NUMCFE,C5S_CODIGO,C5T_CST,C1O.C1O_FILIAL, C1O_CODIGO "

ElseIf cAlias == "C860"     

	cSelect +=	" C5R.C5R_CODSIT, C5R.C5R_NUMCFE, C5R.C5R_VLCFE, C5R.C5R_CHVCFE, C5R.C5R_CNPJ, C5R.C5R_CPF, C5R.C5R_VLDESC, C5R.C5R_VLMERC, C5R.C5R_VLOUTD, C5R.C5R_DTDOC," 
	cSelect +=	" C5S.C5S_CODIGO, C5S.C5S_VLOPR, C5S.C5S_CFOP, C5S.C5S_CODOBS, C5S.C5S_CODCTA,C1O.C1O_FILIAL, C1O.C1O_CODIGO,"
	cSelect +=	" C5Q.C5Q_ID, C02.C02_CODIGO, C0W.C0W_ECFFAB, C0Y.C0Y_CODIGO, C1L.C1L_CODIGO, C5S.C5S_ID, C5S.C5S_DTDOC, C5S.C5S_CODSIT, C5S.C5S_NUMCFE "
	
	cJoin := RetSqlName("C5Q") + " C5Q " 
	cJoin += " LEFT JOIN " + RetSqlName("C5R") + " C5R ON ( C5R.C5R_FILIAL = '" + xFilial("C5R") + "' AND C5R.C5R_ID = C5Q.C5Q_ID AND C5R.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C5S") + " C5S ON ( C5S.C5S_FILIAL = '" + xFilial("C5S") + "' AND C5S.C5S_ID = C5R.C5R_ID AND C5S.C5S_DTDOC = C5R.C5R_DTDOC AND C5S.C5S_CODSIT = C5R.C5R_CODSIT AND C5S.C5S_NUMCFE = C5R.C5R_NUMCFE AND C5S.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = '" + xFilial("C02") + "' AND C02.C02_ID = C5R.C5R_CODSIT AND C02.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0W") + " C0W ON ( C0W.C0W_FILIAL = '" + xFilial("C0W") + "' AND C0W.C0W_ID = C5Q.C5Q_MODSAT 	AND C0W.D_E_L_E_T_ = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y ON ( C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID = C5S.C5S_CFOP 	AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID = C5S.C5S_CODIGO 	AND C1L.D_E_L_E_T_ = '' ) "    
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL 	= '" + xFilial("C1O") + "' AND C1O.C1O_ID = C5S.C5S_CODCTA 	AND C1O.D_E_L_E_T_ = '' ) "

	cWhere := " C5R.C5R_DTDOC >= '" + DTOS(dDataIni) + "' AND C5R.C5R_DTDOC <='" + DTOS(dDataFim) + "' "  
	
	cOrderBy := " ORDER BY C5Q_MODSAT,C5R_DTDOC,C5S_CODIGO,C1O_CODIGO "

ElseIf cAlias == "C860Cons"

	//SELECT PARA COMPOR OS REGISTROS C860 E C870//
	cSelect := " DISTINCT C7P.C7P_ID ID_PAI, C01.C01_CODIGO, C7P.C7P_NRSAT, C7P.C7P_DTMOV, C7P.C7P_CODMOD MODELO, C7P.C7P_DOCINI, C7P.C7P_DOCFIM," 
	cSelect += " 'C870' FILHO, C1L.C1L_CODIGO ITEM, C0Y.C0Y_CODIGO CFOP, C7Q.C7Q_VLRITE VLRITE, C17P.C17_CODIGO CSTPIS, "
	cSelect += " C7Q.C7Q_BCPIS BCPIS, C7Q.C7Q_ALQPIS ALQPIS, C7Q.C7Q_VLPIS VLPIS, C17C.C17_CODIGO CSTCOF, C7Q.C7Q_BCCOF BCCOF, C7Q.C7Q_ALQCOF ALQCOF, C7Q.C7Q_VLCOF VLCOF, "
	cSelect += " C1O.C1O_CODIGO CTA, NULL NUM_PROC, NULL IND_PROC, C1O.C1O_FILIAL "
	
	/*----------------------------------------------------------------------
		O DbselectArea abaixo é utilizado para proteção de dicionario.
		Ao remove-lo deve-se remover o TAFColumnPos.
	-----------------------------------------------------------------------*/
	//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)
  	DbSelectArea("C7Q")	
  	If TAFColumnPos( 'C7Q_VLDESC' )
    	cSelect += ", C7Q.C7Q_VLDESC VLDESC"      
	EndIf
  	C7Q->(DbCloseArea())

   	cJoin := RetSqlName("C7P") + " C7P " 
  	cJoin += " LEFT JOIN " + RetSqlName("C7Q") + " C7Q  ON ( C7P.C7P_FILIAL = C7Q.C7Q_FILIAL  AND C7P.C7P_ID = C7Q.C7Q_ID AND C7Q.D_E_L_E_T_ = ' ' ) " //C601 - Documentos de Saídas Pis/Pasep  	    
  	cJoin += " LEFT JOIN " + RetSqlName("C7S") + " C7S  ON ( C7P.C7P_FILIAL = C7S.C7S_FILIAL  AND C7P.C7P_ID = C7S.C7S_ID AND C7S.D_E_L_E_T_ = ' ' ) "  //C609 - Processos Referenciados        

  	//Modelos dos Documentos Fiscais 
  	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID  = C7P.C7P_CODMOD AND C01.D_E_L_E_T_ = '' ) "	

  	//CFOP
  	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y  ON ( C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID  = C7Q.C7Q_CFOP AND C0Y.D_E_L_E_T_ = '' ) "	

  	//ITEM
  	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L  ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C7Q.C7Q_IT AND C1L.D_E_L_E_T_ = '' ) "	

  	//Situação Tributaria Pis/Cofins
  	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17P  ON ( C17P.C17_FILIAL = '" + xFilial("C17") + "' AND C17P.C17_ID = C7Q.C7Q_CSTPIS AND C17P.D_E_L_E_T_ = '' ) "
  	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17C  ON ( C17C.C17_FILIAL = '" + xFilial("C17") + "' AND C17C.C17_ID = C7Q.C7Q_CSTCOF AND C17C.D_E_L_E_T_ = '' ) "
  	
  	//Planos de Contas Contabeis
  	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O  ON ( C1O.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1O.C1O_ID = C7Q.C7Q_CTA AND C1O.D_E_L_E_T_ = '' )  "
  	
  	//Processos referenciados
  	cJoin += " LEFT JOIN " + RetSqlName("C1G") + " C1G ON ( C1G.C1G_FILIAL = '" + xFilial("C1G") + "' AND C1G.C1G_ID = C7S.C7S_NUMPRO AND C1G.D_E_L_E_T_ = '' )  "
   	 	
	cWhere := "  C7P.C7P_FILIAL = '" + xFilial("C7P") + "' " 
	cWhere += "  AND C7P.C7P_DTMOV >= '" + DTOS(dDataIni) + "' AND C7P.C7P_DTMOV <='" + DTOS(dDataFim) + "' AND C7Q.D_E_L_E_T_ = ''" 
	
	//SELECT PARA COMPOR OS REGISTROS C860 E C880//
	cSelect02 := " DISTINCT C7P.C7P_ID ID_PAI, C01.C01_CODIGO, C7P.C7P_NRSAT, C7P.C7P_DTMOV, C7P.C7P_CODMOD MODELO, C7P.C7P_DOCINI, C7P.C7P_DOCFIM, " 
	cSelect02 += " 'C880' FILHO, C1LU.C1L_CODIGO UITEM, C0YU.C0Y_CODIGO UCFOP, C7R.C7R_VLRITE, "
	cSelect02 += " C17PU.C17_CODIGO UCSTPIS, C7R.C7R_BCPIS, C7R.C7R_ALQPIS, C7R.C7R_VLPIS, C17CU.C17_CODIGO UCSTCOF, "
	cSelect02 += " C7R.C7R_BCCOF, C7R.C7R_ALQCOF, C7R.C7R_VLCOF, C1OU.C1O_CODIGO UCTA, NULL NUM_PROC, NULL IND_PROC, C1O.C1O_FILIAL "
  	
  	/*----------------------------------------------------------------------
		O DbselectArea abaixo é utilizado para proteção de dicionario.
		Ao remove-lo deve-se remover o TAFColumnPos.
	-----------------------------------------------------------------------*/
  	//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)
  	DbSelectArea("C7R")
  	If TAFColumnPos( 'C7R_VLDESC' )
    	cSelect02 += ", C7R.C7R_VLDESC VLDESC"      
	EndIf
	
  	cUnion02 := RetSqlName("C7P") + " C7P " 
  	cUnion02 += " LEFT JOIN " + RetSqlName("C7Q") + " C7Q  ON ( C7P.C7P_FILIAL = C7Q.C7Q_FILIAL  AND C7P.C7P_ID = C7Q.C7Q_ID AND C7Q.D_E_L_E_T_ = ' ' ) " //C601 - Documentos de Saídas Pis/Pasep 
  	cUnion02 += " LEFT JOIN " + RetSqlName("C7R") + " C7R  ON ( C7P.C7P_FILIAL = C7R.C7R_FILIAL  AND C7P.C7P_ID = C7R.C7R_ID AND C7R.D_E_L_E_T_ = ' ' ) "  //C605 - Documentos de Saídas Cofins    
  	cUnion02 += " LEFT JOIN " + RetSqlName("C7S") + " C7S  ON ( C7P.C7P_FILIAL = C7S.C7S_FILIAL  AND C7P.C7P_ID = C7S.C7S_ID AND C7S.D_E_L_E_T_ = ' ' ) "  //C609 - Processos Referenciados        

  	//Modelos dos Documentos Fiscais 
  	cUnion02 += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID  = C7P.C7P_CODMOD AND C01.D_E_L_E_T_ = '' ) "	

  	//CFOP	
  	cUnion02 += " LEFT JOIN " + RetSqlName("C0Y") + " C0YU ON ( C0YU.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0YU.C0Y_ID  = C7R.C7R_CFOP AND C0YU.D_E_L_E_T_ = '' ) "	

  	//ITEM	
  	cUnion02 += " LEFT JOIN " + RetSqlName("C1L") + " C1LU ON ( C1LU.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1LU.C1L_ID  = C7R.C7R_IT AND C1LU.D_E_L_E_T_ = '' ) "	

  	//Situação Tributaria Pis/Cofins
  	cUnion02 += " LEFT JOIN " + RetSqlName("C17") + " C17PU ON ( C17PU.C17_FILIAL = '" + xFilial("C17") + "' AND C17PU.C17_ID = C7R.C7R_CSTPIS AND C17PU.D_E_L_E_T_ = '' ) "
  	cUnion02 += " LEFT JOIN " + RetSqlName("C17") + " C17CU ON ( C17CU.C17_FILIAL = '" + xFilial("C17") + "' AND C17CU.C17_ID = C7R.C7R_CSTCOF AND C17CU.D_E_L_E_T_ = '' ) "

  	//Planos de Contas Contabeis
  	cUnion02 += " LEFT JOIN " + RetSqlName("C1O") + " C1O  ON ( C1O.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1O.C1O_ID = C7Q.C7Q_CTA AND C1O.D_E_L_E_T_ = '' )  "
  	cUnion02 += " LEFT JOIN " + RetSqlName("C1O") + " C1OU ON ( C1OU.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1OU.C1O_ID = C7R.C7R_CTA AND C1OU.D_E_L_E_T_ = '' )  "
  	
  	//Processos referenciados
  	cUnion02 += " LEFT JOIN " + RetSqlName("C1G") + " C1G ON ( C1G.C1G_FILIAL = '" + xFilial("C1G") + "' AND C1G.C1G_ID = C7S.C7S_NUMPRO AND C1G.D_E_L_E_T_ = '' )  "
  	
	cWhere02 := "  C7P.C7P_FILIAL = '" + xFilial("C7P") + "' " 
	cWhere02 += " AND C7P.C7P_DTMOV >= '" + DTOS(dDataIni) + "' AND C7P.C7P_DTMOV <='" + DTOS(dDataFim) + "' AND C0YU.C0Y_CODIGO IS NOT NULL" 
	
	
	//SELECT PARA COMPOR OS REGISTROS C860 E C890//
	cSelect03 := " DISTINCT C7P.C7P_ID ID_PAI, C01.C01_CODIGO, C7P.C7P_NRSAT, C7P.C7P_DTMOV, C7P.C7P_CODMOD MODELO, C7P.C7P_DOCINI, C7P.C7P_DOCFIM, " 
	cSelect03 += " 'C890' FILHO, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, "
	cSelect03 += " NULL, NULL, NULL, NULL, C1G.C1G_NUMPRO, C1G.C1G_INDPRO, C1O.C1O_FILIAL  "
	
	/*----------------------------------------------------------------------
		O DbselectArea abaixo é utilizado para proteção de dicionario.
		Ao remove-lo deve-se remover o TAFColumnPos.
	-----------------------------------------------------------------------*/
	//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)	
  	If TAFColumnPos( 'C7R_VLDESC' )
  		cSelect03 += ", NULL"
  	EndIf
  	C7R->(DbCloseArea())
	
  	cUnion03 := RetSqlName("C7P") + " C7P " 
  	cUnion03 += " LEFT JOIN " + RetSqlName("C7Q") + " C7Q  ON ( C7P.C7P_FILIAL = C7Q.C7Q_FILIAL  AND C7P.C7P_ID = C7Q.C7Q_ID AND C7Q.D_E_L_E_T_ = ' ' ) " //C601 - Documentos de Saídas Pis/Pasep     
  	cUnion03 += " LEFT JOIN " + RetSqlName("C7S") + " C7S  ON ( C7P.C7P_FILIAL = C7S.C7S_FILIAL  AND C7P.C7P_ID = C7S.C7S_ID AND C7S.D_E_L_E_T_ = ' ' ) "  //C609 - Processos Referenciados        

  	//Modelos dos Documentos Fiscais 
  	cUnion03 += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID  = C7P.C7P_CODMOD AND C01.D_E_L_E_T_ = '' ) "	

   	//Planos de Contas Contabeis
  	cUnion03 += " LEFT JOIN " + RetSqlName("C1O") + " C1O  ON ( C1O.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1O.C1O_ID = C7Q.C7Q_CTA AND C1O.D_E_L_E_T_ = '' )  "
  	
  	//Processos referenciados
  	cUnion03 += " LEFT JOIN " + RetSqlName("C1G") + " C1G ON ( C1G.C1G_FILIAL = '" + xFilial("C1G") + "' AND C1G.C1G_ID = C7S.C7S_NUMPRO AND C1G.D_E_L_E_T_ = '' )  "
  	
	cWhere03 := "  C7P.C7P_FILIAL = '" + xFilial("C7P") + "' " 
	cWhere03 += " AND C7P.C7P_DTMOV >= '" + DTOS(dDataIni) + "' AND C7P.C7P_DTMOV <='" + DTOS(dDataFim) + "' AND C7S.C7S_NUMPRO IS NOT NULL" 
	
	cOrderBy := "ID_PAI"

ElseIf cAlias $ "C180/C190"                                                      

	cSelect := " C20.C20_CHVNF  , C30.C30_NUMITE, C20.C20_INDOPE , C01.C01_CODIGO , C02.C02_CODIGO, C20.C20_SERIE , C20.C20_NUMDOC, C20.C20_CHVELE,  "
	cSelect += " C20.C20_DTDOC  , C20.C20_DTES  , C20.C20_VLDOC  , C20.C20_VLDESC, C20.C20_VLABNT, C20.C20_VLMERC, "
	cSelect += " C20.C20_VLRFRT , C35.C35_CODTRI, C35.C35_BASE, C35.C35_VALOR,  C3S2.C3S_CODIGO, "
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO , C1L.C1L_DESCRI, C0Y.C0Y_CODIGO, C1O.C1O_FILIAL, C1O.C1O_CODIGO,C1H.C1H_CNPJ,C1H.C1H_CPF,"
   	cSelect += " C30.C30_QUANT,C30.C30_VLRITE, C30.C30_VLDESC,C35.C35_CST,C35.C35_ALIQ,C35.C35_BASEQT,C35.C35_ALIQQT, C0A.C0A_CODIGO,C0A.C0A_EXNCM,C30.C30_TOTAL, "
   	cSelect += " C17.C17_CODIGO " 
    
    cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName("C30") + " C30 ON ( C30.C30_FILIAL = '" + xFilial("C30") + "' AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial("C1O") + "' AND C1O.C1O_ID  = C30.C30_CTACTB AND C1O.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y ON ( C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID  = C30.C30_CFOP AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0A") + " C0A ON ( C0A.C0A_FILIAL = '" + xFilial("C0A") + "' AND C0A.C0A_ID  = C1L.C1L_CODNCM  AND C0A.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C35") + " C35  ON ( C35.C35_FILIAL  = '" + xFilial("C35") + "' AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE )"
	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S2 ON ( C3S2.C3S_FILIAL = '" + xFilial("C3S") + "' AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = '" + xFilial("C01") + "' AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = '" + xFilial("C02") + "' AND C02.C02_ID    = C20.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C1H") + " C1H ON ( C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID 	  = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17 ON ( C17.C17_FILIAL = '" + xFilial("C17") + "' AND C17.C17_ID = C35.C35_CST AND C17.D_E_L_E_T_ = '' ) "					
	
	cWhere += " C01.C01_CODIGO IN ( '55','65' ) "
	
	If cAlias == "C180"
		cWhere += " AND C20.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "' "
		cWhere += " AND C20.C20_INDOPE = '1' " 
	Else
		cWhere += " AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='" + DTOS(dDataFim) + "' "
		cWhere += " AND C20.C20_INDOPE = '0' "	
	EndIf
	
	cWhere += " AND C02.C02_CODIGO NOT IN('02','03','04','05') "
	cWhere += " AND C35.C35_CODTRI IN('000006','000007') "
	cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     

	cWhere += " AND C20.C20_CHVNF IN (SELECT DISTINCT(C2F.C2F_CHVNF) " 
	cWhere += " FROM "+RetSqlName('C2F')+" C2F "
	cWhere += " LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
	cWhere += " WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) )"	
    	
	cOrderBy := " ORDER BY C30.C30_CODITE,C35.C35_CODTRI,C35.C35_CST,C0Y.C0Y_CODIGO,C1O.C1O_FILIAL, C1O.C1O_CODIGO"		

ElseIf cAlias == "F100"                                                      

	cSelect := " C3B.C3B_ID,C3B.C3B_DTOPER,C3D.C3D_CODIGO,C3B.C3B_CODPAR,C3B.C3B_CODITE,C3B.C3B_VLOPER,C3B.C3B_CSTPIS,C3B.C3B_VBCPIS,C3B.C3B_ALQPIS,C3B.C3B_VPIS, "
	cSelect += " C3B.C3B_CSTCOF,C3B.C3B_VBCCOF,C3B.C3B_ALQCOF,C3B.C3B_VCOF,C3B.C3B_NATBC,C3B.C3B_INDORI,C3B.C3B_CODCTA,C3B.C3B_CODCUS,C3B.C3B_DESDOC, "    
	cSelect += " C1O.C1O_FILIAL, C1O.C1O_CODIGO, C1L.C1L_FILIAL, C1L.C1L_CODIGO, C1P.C1P_FILIAL, C1P.C1P_CODCUS, C1H.C1H_FILIAL, C1H.C1H_CODPAR, C11.C11_CODIGO, C17P.C17_CODIGO AS C17_CSTPIS,C17C.C17_CODIGO AS C17_CSTCOF "    
       
	cJoin := RetSqlName("C3B") + " C3B " 
	
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O  ON ( C1O.C1O_FILIAL	= '" + xFilial("C1O") + "' AND C1O.C1O_ID = C3B.C3B_CODCTA AND C1O.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C3D") + " C3D  ON ( C3D.C3D_FILIAL	= '" + xFilial("C3D") + "' AND C3D.C3D_ID = C3B.C3B_INDOPE AND C3D.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L  ON ( C1L.C1L_FILIAL  	= '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C3B.C3B_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C1P") + " C1P  ON ( C1P.C1P_FILIAL  	= '" + xFilial("C1P") + "' AND C1P.C1P_ID = C3B.C3B_CODCUS AND C1P.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C1H") + " C1H  ON ( C1H.C1H_FILIAL  	= '" + xFilial("C1H") + "' AND C1H.C1H_ID = C3B.C3B_CODPAR AND C1H.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C11") + " C11  ON ( C11.C11_FILIAL  	= '" + xFilial("C11") + "' AND C11.C11_ID = C3B.C3B_NATBC AND C11.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17P ON ( C17P.C17_FILIAL 	= '" + xFilial("C17") + "' AND C17P.C17_ID = C3B.C3B_CSTPIS AND C17P.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17C ON ( C17C.C17_FILIAL 	= '" + xFilial("C17") + "' AND C17C.C17_ID = C3B.C3B_CSTCOF AND C17C.D_E_L_E_T_ = '' ) 
	
	cWhere := " C3B.C3B_DTOPER >= '" + DTOS(dDataIni) + "' AND C3B.C3B_DTOPER <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C3B.C3B_FILIAL = '" + xFilial("C3B") + "' "
	cWhere += " AND C3B.D_E_L_E_T_ = '' "     
   	
	cOrderBy := " ORDER BY C3B_DTOPER "	 
	
ElseIf cAlias == "F120"                                                      

	cSelect := " C4I.C4I_ID, C4I.C4I_PERIOD,C4I.C4I_NATBCR,C4K.C4K_CODIGO,C4I.C4I_INDORI,C4I.C4I_UTBIMO,C4I.C4I_VLENDE,C4I.C4I_PAVLEN,C4I.C4I_CSTPIS,C4I.C4I_VLBPIS,"
	cSelect += " C4I.C4I_ALQPIS,C4I.C4I_VLPIS,C4I.C4I_CSTCOF,C4I.C4I_VLBCOF,C4I.C4I_ALQCOF,C4I.C4I_VLRCOF,C4I.C4I_CODCTA,C4I.C4I_CODCUS,C4I.C4I_DESBIM,"          
	cSelect += " C1O.C1O_FILIAL, C1O.C1O_CODIGO, C1P.C1P_FILIAL, C1P.C1P_CODCUS, C11.C11_CODIGO, C17P.C17_CODIGO AS C17_CSTPIS,C17C.C17_CODIGO AS C17_CSTCOF "    
       
	cJoin := RetSqlName("C4I") + " C4I " 
	
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O  ON ( C1O.C1O_FILIAL		= '" + xFilial("C1O") + "' AND C1O.C1O_ID = C4I.C4I_CODCTA AND C1O.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C4K") + " C4K  ON ( C4K.C4K_FILIAL		= '" + xFilial("C4K") + "' AND C4K.C4K_ID = C4I.C4I_IDBMOB AND C4K.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C1P") + " C1P  ON ( C1P.C1P_FILIAL  	= '" + xFilial("C1P") + "' AND C1P.C1P_ID = C4I.C4I_CODCUS AND C1P.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C11") + " C11  ON ( C11.C11_FILIAL  	= '" + xFilial("C11") + "' AND C11.C11_ID = C4I.C4I_NATBCR AND C11.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17P ON ( C17P.C17_FILIAL 	= '" + xFilial("C17") + "' AND C17P.C17_ID = C4I.C4I_CSTPIS AND C17P.D_E_L_E_T_ = '' ) 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17C ON ( C17C.C17_FILIAL 	= '" + xFilial("C17") + "' AND C17C.C17_ID = C4I.C4I_CSTCOF AND C17C.D_E_L_E_T_ = '' ) 
	
	cWhere := " C4I.C4I_PERIOD >= '" + DTOS(dDataIni) + "' AND C4I.C4I_PERIOD <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C4I.C4I_FILIAL = '" + xFilial("C4I") + "' "
	cWhere += " AND C4I.D_E_L_E_T_ = '' "     
   	
	cOrderBy := " ORDER BY C4I_PERIOD "	
	
ElseIf cAlias == "F130"                                                      

	cSelect := " C4L.C4L_ID,C4L.C4L_PERIOD,C4L.C4L_NATBCR,C4L.C4L_IDBMOB,C4L.C4L_INDORI,C4L.C4L_UTBIMO,C4L.C4L_MESANO,C4L.C4L_VLAQBM,C4L.C4L_PAVAQS,C4L.C4L_BCCRED,C4L.C4L_INDNPC,"
	cSelect += " C4L.C4L_CSTPIS,C4L.C4L_VLBPIS,C4L.C4L_ALQPIS,C4L.C4L_VLPIS,C4L.C4L_CSTCOF,C4L.C4L_VLBCOF,C4L.C4L_ALQCOF,C4L.C4L_VLRCOF,C4L.C4L_CODCTA,C4L.C4L_DESBIM,C4L.C4L_CODCUS, "
	cSelect += " C1O.C1O_FILIAL, C1O.C1O_CODIGO, C1P.C1P_FILIAL, C1P.C1P_CODCUS, C11.C11_CODIGO, C17P.C17_CODIGO AS C17_CSTPIS,C17C.C17_CODIGO AS C17_CSTCOF, C4K.C4K_CODIGO "    
       
	cJoin := RetSqlName("C4L") + " C4L " 
	
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O  ON ( C1O.C1O_FILIAL		= '" + xFilial("C1O") + "' AND C1O.C1O_ID = C4L.C4L_CODCTA AND C1O.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C1P") + " C1P  ON ( C1P.C1P_FILIAL  	= '" + xFilial("C1P") + "' AND C1P.C1P_ID = C4L.C4L_CODCUS AND C1P.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C11") + " C11  ON ( C11.C11_FILIAL  	= '" + xFilial("C11") + "' AND C11.C11_ID = C4L.C4L_NATBCR AND C11.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17P ON ( C17P.C17_FILIAL 	= '" + xFilial("C17") + "' AND C17P.C17_ID = C4L.C4L_CSTPIS AND C17P.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17C ON ( C17C.C17_FILIAL 	= '" + xFilial("C17") + "' AND C17C.C17_ID = C4L.C4L_CSTCOF AND C17C.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C4K") + " C4K  ON ( C4K.C4K_FILIAL  	= '" + xFilial("C4K") + "' AND C4K.C4K_ID = C4L.C4L_IDBMOB AND C4K.D_E_L_E_T_ = '' ) 
	
	cWhere := " C4L.C4L_PERIOD >= '" + DTOS(dDataIni) + "' AND C4L.C4L_PERIOD <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C4L.C4L_FILIAL = '" + xFilial("C4L") + "' "
	cWhere += " AND C4L.D_E_L_E_T_ = '' "     
   	
	cOrderBy := " ORDER BY C4L_PERIOD "	 
	
ElseIf cAlias == "F150"                                                      

	cSelect := " C6M.C6M_ID,C6M.C6M_PERIOD,C6M.C6M_NATOPE,C6M.C6M_TOTEST,C6M.C6M_ESTIMP,C6M.C6M_VBCEST,	C6M.C6M_VBCMES,C6M.C6M_CSTPIS,C6M.C6M_ALQPIS, "
	cSelect += " C6M.C6M_CRDPIS,C6M.C6M_CSTCOF,C6M.C6M_ALQCOF,C6M.C6M_CRDCOF,C6M.C6M_DESEST,C6M.C6M_CODCTA, C1O.C1O_FILIAL, "
	cSelect += " C1O.C1O_CODIGO,C1N.C1N_CODNAT, C17P.C17_CODIGO AS C17_CSTPIS,C17C.C17_CODIGO AS C17_CSTCOF "    
       
	cJoin := RetSqlName("C6M") + " C6M " 

	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O  ON ( C1O.C1O_FILIAL		= '" + xFilial("C1O") + "' AND C1O.C1O_ID = C6M.C6M_CODCTA AND C1O.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C1N") + " C1N  ON ( C1N.C1N_FILIAL  	= '" + xFilial("C1N") + "' AND C1N.C1N_ID = C6M.C6M_NATOPE AND C1N.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17P ON ( C17P.C17_FILIAL 	= '" + xFilial("C17") + "' AND C17P.C17_ID = C6M.C6M_CSTPIS AND C17P.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17C ON ( C17C.C17_FILIAL 	= '" + xFilial("C17") + "' AND C17C.C17_ID = C6M.C6M_CSTCOF AND C17C.D_E_L_E_T_ = '' ) " 
	
	cWhere := " C6M.C6M_PERIOD >= '" + DTOS(dDataIni) + "' AND C6M.C6M_PERIOD <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C6M.C6M_FILIAL = '" + xFilial("C6M") + "' "
	cWhere += " AND C6M.D_E_L_E_T_ = '' "     
   	
	cOrderBy := " ORDER BY C6M_PERIOD "

ElseIf cAlias == "F200"                                                      

	cSelect := " C40.C40_ID,C40.C40_DTO,C40.C40_IO,C40.C40_UI,C40.C40_IEMP,	C40.C40_DESUNI,C40.C40_NUMCON,C40.C40_CPF,C40.C40_CNPJ,C40.C40_VTOTVE,C40.C40_VRECAC, "
	cSelect += " C40.C40_VTOTRE,C40.C40_CSTP,C40.C40_VBCPIS,C40.C40_ALQPIS,C40.C40_VPIS,C40.C40_CSTC,C40.C40_VBCCOF,C40.C40_ALQCOF,C40.C40_VCOFIN,	C40.C40_PERREC, "
	cSelect += " C40.C40_INDNAT,C40.C40_INFCOM, "	
	cSelect += " C17P.C17_CODIGO AS C17_CSTPIS,C17C.C17_CODIGO AS C17_CSTCOF, C41.C41_CODIGO, C42.C42_CODIGO "    
       
	cJoin := RetSqlName("C40") + " C40 " 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17P ON ( C17P.C17_FILIAL = '" + xFilial("C17") + "' AND C17P.C17_ID = C40.C40_CSTP AND C17P.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17C ON ( C17C.C17_FILIAL = '" + xFilial("C17") + "' AND C17C.C17_ID = C40.C40_CSTC AND C17C.D_E_L_E_T_ = '' ) " 	
	cJoin += " LEFT JOIN " + RetSqlName("C41") + " C41 ON  ( C41.C41_FILIAL  = '" + xFilial("C41") + "' AND C41.C41_ID  = C40.C40_IO   AND C41.D_E_L_E_T_  = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C42") + " C42 ON  ( C42.C42_FILIAL  = '" + xFilial("C42") + "' AND C42.C42_ID  = C40.C40_UI   AND C42.D_E_L_E_T_  = '' ) " 
		
	cWhere := " C40.C40_DTO >= '" + DTOS(dDataIni) + "' AND C40.C40_DTO <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C40.C40_FILIAL = '" + xFilial("C40") + "' "
	cWhere += " AND C40.D_E_L_E_T_ = '' "     
   	
	cOrderBy := " ORDER BY C40_DTO "      
	
ElseIf cAlias $ "F500/F510/F550/F560/1900"                                                      

	cSelect := " C82.C82_FILIAL,C82.C82_SUBSER,C82.C82_SERIE, C82.C82_PERIOD,C82.C82_ID,C82.C82_TPREG,C83.C83_VLREC,C82.C82_NUMDOC,C82.C82_INFCOM,C82.C82_CODMOD,C82.C82_CODSIT,C82.C82_CODCTA,C82.C82_QUANDC, "
	cSelect += " C83.C83_CSTPIS,C83.C83_VBCPIS,C83.C83_ALQPIS,C83.C83_QTBPIS,C83.C83_ALQPQT,C83.C83_VLPIS,C83.C83_VLDPIS,C83.C83_CSTCOF,C83.C83_VBCCOF,C83.C83_ALQCOF, "
	cSelect += " C83.C83_QTBCOF,C83.C83_ALQCQT,C83.C83_VLCOF,C83.C83_VLDCOF,C83.C83_CFOP,C01.C01_CODIGO,C02.C02_CODIGO,C1O.C1O_FILIAL,C1O.C1O_CODIGO,C17P.C17_CODIGO AS C17_CSTPIS,C17C.C17_CODIGO AS C17_CSTCOF, "
	cSelect += " C0Y.C0Y_CODIGO	
           	
	cJoin := RetSqlName("C82") + " C82 " 

	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O  ON ( C1O.C1O_FILIAL	  = '" + xFilial("C1O") + "' AND C1O.C1O_ID  = C82.C82_CODCTA 	AND C1O.D_E_L_E_T_ = '' ) 	"
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01  ON ( C01.C01_FILIAL	  = '" + xFilial("C01") + "' AND C01.C01_ID  = C82.C82_CODMOD 	AND C01.D_E_L_E_T_ = '' ) 	"
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02  ON ( C02.C02_FILIAL	  = '" + xFilial("C02") + "' AND C02.C02_ID  = C82.C82_CODSIT 	AND C02.D_E_L_E_T_ = '' ) 	"
	cJoin += " LEFT JOIN " + RetSqlName("C83") + " C83  ON ( C83.C83_FILIAL	  = '" + xFilial("C83") + "' AND C83.C83_ID  = C82.C82_ID 	  	AND C83.D_E_L_E_T_ = '' ) 	"
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17P ON ( C17P.C17_FILIAL = '" + xFilial("C17") + "' AND C17P.C17_ID = C83.C83_CSTPIS 	AND C17P.D_E_L_E_T_ = '' ) 	"
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17C ON ( C17C.C17_FILIAL = '" + xFilial("C17") + "' AND C17C.C17_ID = C83.C83_CSTCOF 	AND C17C.D_E_L_E_T_ = '' ) 	"
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y  ON ( C0Y.C0Y_FILIAL	  = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID  = C83.C83_CFOP 	AND C0Y.D_E_L_E_T_ = '' ) 	"
				
	cWhere := " C82.C82_PERIOD >= '" + DTOS(dDataIni) + "' AND C82.C82_PERIOD <='" + DTOS(dDataFim) + "' "

	If cAlias == "F500"
		cWhere += " AND C82.C82_TPREG = '1' AND C83.C83_ALQPIS > 0 "
		
	ElseIf cAlias == "F510"
		cWhere += " AND C82.C82_TPREG = '1' AND C83.C83_ALQPQT > 0 "
			
	ElseIf cAlias == "F550"
		cWhere += " AND C82.C82_TPREG = '2' AND C83.C83_ALQPIS > 0 "
		
	ElseIf cAlias == "F560"
		cWhere += " AND C82.C82_TPREG = '2' AND C83.C83_ALQPQT > 0 "
			
	ElseIf cAlias == "1900"	    	
		cWhere += " AND C82.C82_TPREG = '3' "
	EndIf
	
	cWhere += " AND C82.C82_FILIAL = '" + xFilial("C82") + "' "
	cWhere += " AND C82.D_E_L_E_T_ = '' "     
   	
	If cAlias == "1900"
		cOrderBy := " ORDER BY C82_ID, C01_CODIGO,C82_SERIE,C82_SUBSER,C02_CODIGO,C17_CSTPIS,C17_CSTCOF,C0Y_CODIGO,C1O.C1O_FILIAL,C1O_CODIGO"        		
	Else
		cOrderBy := " ORDER BY C01_CODIGO,C83_CSTPIS,C83_CSTCOF,C83_ALQPIS,C83_ALQCOF, C0Y_CODIGO, C1O_CODIGO"        
	EndIf	 

ElseIf cAlias == "F525"                                                      

	cSelect := " C85.C85_PERIOD,C85.C85_VLREC,C85.C85_INDREC,C85.C85_CNPJ,C85.C85_CPF,C85.C85_NUMDOC,C1L.C1L_FILIAL, C1L.C1L_CODIGO,C85.C85_VLRDE,C17P.C17_CODIGO CODPIS,C17C.C17_CODIGO CODCFS, "
	cSelect += " C1O.C1O_FILIAL,C1O.C1O_CODIGO,C85.C85_INFCOM "
           
	cJoin := RetSqlName("C85") + " C85 " 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17P ON ( C17P.C17_FILIAL = '" + xFilial("C17") + "' AND C17P.C17_ID = C85.C85_CSTPIS AND C17P.D_E_L_E_T_ = '' ) " 
	cJoin += " LEFT JOIN " + RetSqlName("C17") + " C17C ON ( C17C.C17_FILIAL = '" + xFilial("C17") + "' AND C17C.C17_ID = C85.C85_CSTCOF AND C17C.D_E_L_E_T_ = '' ) " 	
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O  ON ( C1O.C1O_FILIAL	  = '" + xFilial("C1O") + "' AND C1O.C1O_ID  = C85.C85_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L  ON ( C1L.C1L_FILIAL  	= '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C85.C85_CODITE  AND C1L.D_E_L_E_T_ = '' ) " 
		
	cWhere := " C85.C85_PERIOD >= '" + DTOS(dDataIni) + "' AND C85.C85_PERIOD <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C85.C85_FILIAL = '" + xFilial("C85") + "' "
	cWhere += " AND C85.D_E_L_E_T_ = '' "     
   	
	cOrderBy := " ORDER BY C85_PERIOD "  	

ElseIf cAlias == "F600"

    cSelect := " C5I.C5I_NATRET,C5I.C5I_DTRETE,C5I.C5I_CNPJ,C5I.C5I_INDDEC,C5I.C5I_VBCRET,C5I.C5I_RETPIS,C5I.C5I_RETCOF,C5I.C5I_VLRETE,C5I.C5I_CODREC,C5I.C5I_NATREC, "
	cSelect += " C1Q.C1Q_CODIGO "
	       
	cJoin := RetSqlName("C5I") + " C5I " 
	cJoin += " LEFT JOIN " + RetSqlName("C1Q") + " C1Q ON  ( C1Q.C1Q_FILIAL  = '" + xFilial("C1Q") + "' AND C1Q.C1Q_ID  = C5I.C5I_NATRET  AND C1Q.D_E_L_E_T_  = '' ) " 
		
	cWhere := " C5I.C5I_DTRETE >= '" + DTOS(dDataIni) + "' AND C5I.C5I_DTRETE <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C5I.C5I_FILIAL = '" + xFilial("C5I") + "' "
	cWhere += " AND C5I.D_E_L_E_T_ = '' "     
   	
	cOrderBy := " ORDER BY C5I_DTRETE "	 

ElseIf cAlias == "F700"

    cSelect := " C4Q.C4Q_IDORDE,C1S.C1S_CODIGO,C4Q.C4Q_IDNTOP,C4Q.C4Q_VLDPIS,C4Q.C4Q_VLDCOF,C4Q.C4Q_VLBCOP,C4Q.C4Q_CNPJ,C4Q.C4Q_INFCOM "

	cJoin := RetSqlName("C4Q") + " C4Q " 

	cJoin += " LEFT JOIN " + RetSqlName("C1S") + " C1S ON  ( C1S.C1S_FILIAL  = '" + xFilial("C1S") + "' AND C1S.C1S_ID  = C4Q.C4Q_IDORDE  AND C1S.D_E_L_E_T_  = '' ) " 
		
	cWhere := " C4Q.C4Q_PERIOD >= '" + DTOS(dDataIni) + "' AND C4Q.C4Q_PERIOD <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C4Q.C4Q_FILIAL = '" + xFilial("C4Q") + "' "
	cWhere += " AND C4Q.D_E_L_E_T_ = '' "     
   	
	cOrderBy := " ORDER BY C4Q_PERIOD "	

ElseIf cAlias == "F800"

    cSelect := " C4B.C4B_INDNAT,C4B.C4B_DTEVEN,C4B.C4B_CNPJ,C4B.C4B_PACONT,C4B.C4B_CODCRD,C4B.C4B_VCRDPI,C4B.C4B_VCRDCO,C4B.C4B_PERCRD,C4D.C4D_CODIGO  "

	cJoin := RetSqlName("C4B") + " C4B " 

	cJoin += " LEFT JOIN " + RetSqlName("C4D") + " C4D ON  ( C4D.C4D_FILIAL  = '" + xFilial("C4D") + "' AND C4D.C4D_ID  = C4B.C4B_CODCRD  AND C4D.D_E_L_E_T_  = '' ) " 
		
	cWhere := " C4B.C4B_DTEVEN >= '" + DTOS(dDataIni) + "' AND C4B.C4B_DTEVEN <='" + DTOS(dDataFim) + "' "
	cWhere += " AND C4B.C4B_FILIAL = '" + xFilial("C4B") + "' "
	cWhere += " AND C4B.D_E_L_E_T_ = '' "     
   	
	cOrderBy := " ORDER BY C4B_DTEVEN "	    
	
ElseIf cAlias $ "1100/1500"

	cSelect := " C5F.C5F_ID,C5F.C5F_TPTRIB,C5F.C5F_PERIOD,C5F.C5F_PERAPR,C5F_CDCRE,C5F.C5F_ORCRE,C5F.C5F_CNPJ,C4D.C4D_CODIGO,C5F.C5F_VLCRAP, "
	cSelect += " C5F.C5F_VLCREX,C5F.C5F_TCRAPU,C5F.C5F_VLCRDS,C5F.C5F_VCRRAN,C5F.C5F_VCRCAN,C5F.C5F_SLCDIS,C5F.C5F_VLCRDE, "
	cSelect += " C5F.C5F_VCRRAT,C5F.C5F_VCRCAT,C5F.C5F_VCRTRA,C5F.C5F_VLOTCR,C5F.C5F_SLCUTL,"			
	
	cSelect += " C5G.C5G_ID,C5G.C5G_CDPAR,C5G.C5G_CODMOD,C5G.C5G_SER,C5G.C5G_SUBSER,C5G.C5G_NUMDOC,C5G.C5G_DTOPER,C5G.C5G_CHVNFE,C5G.C5G_CODCTA, "
	cSelect += " C5G.C5G_CCUSTO,C5G.C5G_DCOMP,C5G.C5G_PERESC,C5G.C5G_CNPJRF, "
	
	cSelect += " C6P.C6P_ID,C6P.C6P_CODITE,C6P.C6P_VLOPER,C6P.C6P_CFOP,C6P.C6P_CNATBC,C6P.C6P_ORCRE,C6P.C6P_CSTPC,C6P.C6P_VLBCPC, "
	cSelect += " C6P.C6P_ALQPC,C6P.C6P_VLRPC,C6P.C6P_VLPCTM,C6P.C6P_VLPCNM,C6P.C6P_VLPCEX, "
	
	cSelect += " C1H.C1H_FILIAL, C1H.C1H_CODPAR,C1O.C1O_FILIAL, C1O.C1O_CODIGO,C01.C01_CODIGO,C1P.C1P_FILIAL, C1P.C1P_CODCUS,C1L.C1L_FILIAL, C1L.C1L_CODIGO,C0Y.C0Y_CODIGO,C11.C11_CODIGO,C17.C17_CODIGO "
			
	cJoin := RetSqlName("C5F") + " C5F " 
	
	cJoin += " LEFT JOIN " + RetSqlName( "C4D" ) + " C4D ON ( C4D.C4D_FILIAL = " + Iif( FWModeAccess( "C4D" , 3 ) == "C" , "'" + xFilial( "C4D" ) + "'" , "C5F.C5F_FILIAL" ) + " AND C4D.C4D_ID = C5F.C5F_CDCRE AND C4D.D_E_L_E_T_  = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C5G" ) + " C5G ON ( C5G.C5G_FILIAL = " + Iif( FWModeAccess( "C5G" , 3 ) == "C" , "'" + xFilial( "C5G" ) + "'" , "C5F.C5F_FILIAL" ) + " AND C5G.C5G_ID = C5F.C5F_ID AND C5G.D_E_L_E_T_  = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C6P" ) + " C6P ON ( C6P.C6P_FILIAL = " + Iif( FWModeAccess( "C6P" , 3 ) == "C" , "'" + xFilial( "C6P" ) + "'" , "C5F.C5F_FILIAL" ) + " AND C6P.C6P_ID = C5G.C5G_ID AND C6P.C6P_CDPAR = C5G.C5G_CDPAR AND C6P.C6P_CODMOD = C5G.C5G_CODMOD AND C6P.C6P_SER = C5G.C5G_SER AND C6P.C6P_SUBSER = C5G.C5G_SUBSER AND C6P.C6P_NUMDOC = C5G.C5G_NUMDOC AND C6P.C6P_DTOPER = C5G.C5G_DTOPER AND C6P.D_E_L_E_T_  = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C1H" ) + " C1H ON ( C1H.C1H_FILIAL = " + Iif( FWModeAccess( "C1H" , 3 ) == "C" , "'" + xFilial( "C1H" ) + "'" , "C5F.C5F_FILIAL" ) + " AND C1H.C1H_ID = C5G.C5G_CDPAR AND C1H.D_E_L_E_T_  = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = " + Iif( FWModeAccess( "C1O" , 3 ) == "C" , "'" + xFilial( "C1O" ) + "'" , "C5F.C5F_FILIAL" ) + " AND C1O.C1O_ID = C5G.C5G_CODCTA AND C1O.D_E_L_E_T_  = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName( "C01" ) + " C01 ON ( C01.C01_FILIAL = " + Iif( FWModeAccess( "C01" , 3 ) == "C" , "'" + xFilial( "C01" ) + "'" , "C5F.C5F_FILIAL" ) + " AND C01.C01_ID = C5G.C5G_CODMOD AND C01.D_E_L_E_T_  = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName( "C1P" ) + " C1P ON ( C1P.C1P_FILIAL = " + Iif( FWModeAccess( "C1P" , 3 ) == "C" , "'" + xFilial( "C1P" ) + "'" , "C5F.C5F_FILIAL" ) + " AND C1P.C1P_ID = C5G.C5G_CCUSTO AND C01.D_E_L_E_T_  = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "C5G.C5G_FILIAL" ) + " AND C1L.C1L_ID = C6P.C6P_CODITE AND C1L.D_E_L_E_T_  = '' ) "				
	cJoin += " LEFT JOIN " + RetSqlName( "C0Y" ) + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C5G.C5G_FILIAL" ) + " AND C0Y.C0Y_ID = C6P.C6P_CFOP AND C0Y.D_E_L_E_T_  = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName( "C11" ) + " C11 ON ( C11.C11_FILIAL = " + Iif( FWModeAccess( "C11" , 3 ) == "C" , "'" + xFilial( "C11" ) + "'" , "C5G.C5G_FILIAL" ) + " AND C11.C11_ID = C6P.C6P_CNATBC AND C11.D_E_L_E_T_  = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName( "C17" ) + " C17 ON ( C17.C17_FILIAL = " + Iif( FWModeAccess( "C17" , 3 ) == "C" , "'" + xFilial( "C17" ) + "'" , "C5G.C5G_FILIAL" ) + " AND C17.C17_ID = C6P.C6P_CSTPC AND C17.D_E_L_E_T_  = '' ) "					

	cWhere := " C5F.C5F_PERIOD >= '" + DTOS(dDataIni) + "' AND C5F.C5F_PERIOD <='" + DTOS(dDataFim) + "' AND "
	cWhere += " C5F.C5F_FILIAL IN (" + cFilSel + ") "

	If cAlias == "1100"
		cWhere += " AND C5F.C5F_TPTRIB = '1' "
	Else
		cWhere += " AND C5F.C5F_TPTRIB = '2' "	
	EndIf

	cWhere += " AND C5F.D_E_L_E_T_ = '' "     	
    	
	cOrderBy := " ORDER BY C5F_PERIOD "	 
	
ElseIf cAlias $ "1200/1600"

	cSelect := " C5J.C5J_ID,C5J.C5J_TPTRB,C5J.C5J_PERMOV,C5J.C5J_PERAPR,C1C.C1C_CODIGO,C5J.C5J_CNATC,C5J.C5J_VLCTAP,C5J.C5J_VLCRPC,  "
	cSelect += " C5J.C5J_VLEXDV,C5J.C5J_VLOUTD,C5J.C5J_VLEXPG,C5J.C5J_VLMULT,C5J.C5J_VLRJUR,C5J.C5J_DTREC,C5J.C5J_FILIAL  "
   
	cJoin := RetSqlName("C5J") + " C5J " 
	
	cJoin += " LEFT JOIN " + RetSqlName( "C1C" ) + " C1C ON ( C1C.C1C_FILIAL = " + Iif( FWModeAccess( "C1C" , 3 ) == "C" , "'" + xFilial( "C1C" ) + "'" , "C5J.C5J_FILIAL" ) + " AND C5J.C5J_CNATC = C1C.C1C_ID AND C1C.D_E_L_E_T_  = '' ) "

	cWhere := " C5J.C5J_PERMOV >= '" + DTOS(dDataIni) + "' AND C5J.C5J_PERMOV <='" + DTOS(dDataFim) + "' AND "
	cWhere += " C5J.C5J_FILIAL IN (" + cFilSel + ") "

	If cAlias == "1200"
		cWhere += " AND C5J.C5J_TPTRB = '1' "
	Else
		cWhere += " AND C5J.C5J_TPTRB = '2' "	
	EndIf

	cWhere += " AND C5J.D_E_L_E_T_ = '' "     	
    	
	cOrderBy := " ORDER BY C5J_PERMOV "		     

ElseIf cAlias $ "1300/1700"

	cSelect := " C5Z.C5Z_TPTRIB,C5Z.C5Z_PERIOD,C5Z.C5Z_PERRET,C5Z.C5Z_VLRRET,C5Z.C5Z_VLRRTD,C5Z.C5Z_VLRRES,C5Z.C5Z_VLRRDC,C1Q.C1Q_CODIGO "
   
	cJoin := RetSqlName("C5Z") + " C5Z " 
	
	cJoin += " LEFT JOIN " + RetSqlName( "C1Q" ) + " C1Q ON ( C1Q.C1Q_FILIAL = " + Iif( FWModeAccess( "C1Q" , 3 ) == "C" , "'" + xFilial( "C1Q" ) + "'" , "C5Z.C5Z_FILIAL" ) + " AND C5Z.C5Z_INDNAT = C1Q.C1Q_ID AND C1Q.D_E_L_E_T_  = '' ) "

	cWhere := " C5Z.C5Z_PERIOD >= '" + DTOS(dDataIni) + "' AND C5Z.C5Z_PERIOD <='" + DTOS(dDataFim) + "' AND "
	cWhere += " C5Z.C5Z_FILIAL IN (" + cFilSel + ") "

	If cAlias == "1300"
		cWhere += " AND C5Z.C5Z_TPTRIB = '1' "
	Else
		cWhere += " AND C5Z.C5Z_TPTRIB = '2' "	
	EndIf

	cWhere += " AND C5Z.D_E_L_E_T_ = '' "     	
    	
	cOrderBy := " ORDER BY C5Z_PERIOD " 
	
ElseIf cAlias == "1800"

	cSelect := " C53.C53_FILIAL,C53.C53_ID,C53.C53_PERIOD,C53.C53_INCIMO,C53.C53_RECREC,C53.C53_RECFIN,C53.C53_BCRET,C53.C53_ALQRET,C53.C53_VREC,C53.C53_DTREC,C53.C53_CODREC "
   
	cJoin := RetSqlName("C53") + " C53 " 

	cWhere := " C53.C53_PERIOD >= '" + DTOS(dDataIni) + "' AND C53.C53_PERIOD <='" + DTOS(dDataFim) + "' AND "
	cWhere += " C53.C53_FILIAL IN (" + cFilSel + ") "
	cWhere += " AND C53.D_E_L_E_T_ = '' "     	
    	
	cOrderBy := " ORDER BY C53_PERIOD "				
	 							
ElseIf cAlias$"P100"
	                
	cSelect := " 	C5M.C5M_ID		,C5M.C5M_DTINI 	,C5M.C5M_DTFIM 	,C5X.C5X_CODIGO ,C5M.C5M_VTOT 	  "	
	cSelect += " ,	C5M.C5M_VEXC	,C5M.C5M_BASE	,C5M.C5M_ALQCON	,C5M.C5M_VCON	,C5M.C5M_INFCOM "
	cSelect += " ,	C5M.C5M_VATIV 	,C5N.C5N_DETVAL	,C5N.C5N_INFCOM ,C5V.C5V_CODIGO ,C1O.C1O_FILIAL, C1O.C1O_CODIGO  "
	cSelect += " ,	C5P.C5P_CODIGO	"
	
	cJoin := RetSqlName("C5M") + " C5M "
	cJoin += " LEFT JOIN " + RetSqlName("C5N") + " C5N ON ( C5N.C5N_FILIAL = '" + xFilial("C5N") + "' AND C5M.C5M_ID=C5N.C5N_ID 		AND C5N.D_E_L_E_T_ = ' ' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C5V") + " C5V ON ( C5V.C5V_FILIAL = '" + xFilial("C5V") + "' AND C5M.C5M_CODATI=C5V.C5V_ID 	AND C5V.D_E_L_E_T_ = ' ' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial("C1O") + "' AND C5M.C5M_CODCTA=C1O.C1O_ID 	AND C1O.D_E_L_E_T_ = ' ' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C5X") + " C5X ON ( C5X.C5X_FILIAL = '" + xFilial("C5X") + "' AND C5N.C5N_NUMCMP=C5X.C5X_ID 	AND C5X.D_E_L_E_T_ = ' ' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C5P") + " C5P ON ( C5P.C5P_FILIAL = '" + xFilial("C5P") + "' AND C5N.C5N_CODDET=C5P.C5P_ID 	AND C5P.D_E_L_E_T_ = ' ' ) "	

	cWhere := " C5M.C5M_FILIAL = '" + xFilial("C5M") + "' "                                                                                                     
	cWhere += " AND C5M.C5M_DTINI >= '" + DTOS(dDataIni) + "' AND C5M.C5M_DTFIM <= '" + DTOS(dDataFim) + "' "
	cWhere += " AND C5M.D_E_L_E_T_ = ' ' "
	
	cOrderBy := " ORDER BY 1,2,3,4 "      

ElseIf cAlias$"P200"   

	cSelect := "	C81.C81_FILIAL , C81.C81_ID , C81.C81_DTMOV , C81.C81_VALTOT , C81.C81_CODREC  "
	cSelect += " , 	C6E.C6E_INDAJU, C6E.C6E_NUMDOC, C6E.C6E_VLRAJU, C6E.C6E_DESRES, C6E.C6E_DTREF  "
	cSelect += " , 	C1D.C1D_CODIGO "
	cSelect += " ,	(	SELECT SUM(C6ES.C6E_VLRAJU)  "
	cSelect += " 		FROM " + RetSqlName("C6E") + " C6ES "
	cSelect += " 		WHERE C6ES.D_E_L_E_T_ = ' '  "
	cSelect += " 		AND C6ES.C6E_FILIAL = '" + xFilial("C6E") + "' "
	cSelect += " 		AND C6ES.C6E_ID = C81.C81_ID "
	cSelect += "		AND C6ES.C6E_INDAJU = '1' "
	cSelect += "	) AS VLCRED "
	cSelect += ",	(	SELECT SUM(C6ES.C6E_VLRAJU) "
	cSelect += "		FROM " + RetSqlName("C6E") + " C6ES  "
	cSelect += "		WHERE C6ES.D_E_L_E_T_ = ' ' "
	cSelect += "		AND C6ES.C6E_FILIAL = '" + xFilial("C6E") + "' "
	cSelect += " 		AND C6ES.C6E_ID = C81.C81_ID "
	cSelect += " 		AND C6ES.C6E_INDAJU = '0' "
	cSelect += " 	) AS VLDEB "

	cJoin := RetSqlName("C81") + " C81 "            
	cJoin += " JOIN " + RetSqlName("C6E") + " C6E "
	cJoin += " ON (C6E.C6E_FILIAL = '" + xFilial("C6E") + "' AND C6E.C6E_ID = C81.C81_ID    AND C6E.D_E_L_E_T_ = ' ' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C1D") + " C1D "
	cJoin += " ON (C1D.C1D_FILIAL = '" + xFilial("C1D") + " ' AND C1D.C1D_ID = C6E.C6E_CODAJU    AND C1D.D_E_L_E_T_ = ' ' ) "
	cWhere := " C81.C81_DTMOV >= '" + DTOS(dDataIni) + "' AND C81.C81_DTMOV <= '" + DTOS(dDataFim) + "' "
	cWhere += " AND C81.C81_FILIAL = '" + xFilial("C81") + "' "
	cWhere += " AND C81.D_E_L_E_T_ = ' '  "     
	
	cOrderBy := " ORDER BY 1,2,3 "

ElseIf cAlias $ "M100|M500"        

	//Verifica se a chamada da funcao eh para geração da familia do M100 ou do M500 
	cTpTrb := Iif( cAlias == "M100", "1", "2" )   

	//Campos necessários para geração do M100
	cSelect := " M100.C49_FILIAL, M100.C49_PERIOD, M100.C49_ID, M100.C49_INDCOR, M100.C49_VLBCPC, M100.C49_ALIQPC, M100.C49_QTBCPC, M100.C49_ALPCQT, "
	cSelect += " M100.C49_VLCRED, M100.C49_VLAJAC, M100.C49_VLAJRD, M100.C49_VLCRDF, M100.C49_VLCRDI, "
	cSelect += " M100.C49_INDDCR, M100.C49_VLCRDE, M100.C49_SLDCRD, "
	cSelect += " C4D.C4D_CODIGO, "
	
	//Campos necessários para geração do M110
	cSelect += " M110.C4A_INDAJU, M110.C4A_VLAJPC, M110.C4A_NUMDOC, M110.C4A_DCAPUR, M110.C4A_DTREF, " 
	cSelect += " C1D.C1D_CODIGO, 

	//Campos necessários para geração do M115
	cSelect += " M115.CA9_DETVAL, M115.CA9_DETBCC, M115.CA9_DETALI, M115.CA9_DTAJUS, M115.CA9_DESAJU, "
	cSelect += " M115.CA9_INFCOM, " 
	cSelect += " C17.C17_CODIGO C17_CODIGO, C1O.C1O_CODIGO "  
			
	//Tabela Pai Principal para geração da familia - M100	
	cJoin 	:= RetSqlName( "C49" ) + " M100 "
	
	//Join para buscar o Código do Crédito - M100
	cJoin	+= " LEFT JOIN " + RetSqlName( "C4D" )  + " C4D "     
	cJoin	+= " 	ON( C4D.C4D_FILIAL = '" + xFilial( "C4D" ) + "' AND " 
	cJoin	+= "		C4D.C4D_ID = M100.C49_CODCRD AND C4D.D_E_L_E_T_ = ' ' ) "
				
	//Join com a tabela filho para geração dos registros M110
	cJoin	+= " LEFT JOIN " + RetSqlName( "C4A" )  + " M110 "
	cJoin	+= " 	ON( M110.C4A_FILIAL = '" + xFilial( "C4A" ) + "' AND "
	cJoin	+= "		M110.C4A_ID = M100.C49_ID AND M110.D_E_L_E_T_ = ' ' ) "

	//Join para buscar o código de Ajuste - M110
	cJoin	+= " LEFT JOIN " + RetSqlName( "C1D" )  + " C1D "     
	cJoin	+= " 	ON( C1D.C1D_FILIAL = '" + xFilial( "C1D" ) + "' AND " 
	cJoin	+= "		C1D.C1D_ID = M110.C4A_CAJAPC AND C1D.D_E_L_E_T_ = ' ' ) "
		
	//Join com a tabela filho para geração dos registros M115
	cJoin	+= " LEFT JOIN " + RetSqlName( "CA9" )  + " M115 "
	cJoin	+= " 	ON( M115.CA9_FILIAL = '" + xFilial( "CA9" ) + "' AND "
	cJoin	+= "		M115.CA9_ID = M110.C4A_ID AND M115.CA9_INDAJU = M110.C4A_INDAJU AND
	cJoin	+= "      M115.CA9_CAJAPC = M110.C4A_CAJAPC AND M115.CA9_NUMDOC = M110.C4A_NUMDOC AND M115.D_E_L_E_T_ = ' ' ) "
	
	//Join para buscar o CST - M115
	cJoin	+= " LEFT JOIN " + RetSqlName( "C17" )  + " C17 "     
	cJoin	+= " 	ON( C17.C17_FILIAL = '" + xFilial( "C17" ) + "' AND " 
	cJoin	+= "		C17.C17_ID = M115.CA9_CSTPC AND C17.D_E_L_E_T_ = ' ' ) "	

	//Join para buscar o código da conta contabil - M115
	cJoin	+= " LEFT JOIN " + RetSqlName( "C1O" )  + " C1O "     
	cJoin	+= " 	ON( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND " 
	cJoin	+= "		C1O.C1O_ID = M115.CA9_CODCTA AND C1O.D_E_L_E_T_ = ' ' ) "		

	//Tratamentos da clausula Where da Query principal 
	cWhere	:= " M100.C49_FILIAL IN (" + cFilSel + ") AND "  
	cWhere += " M100.C49_PERIOD >= '" + DTOS(dDataIni) + "' AND "
	cWhere += " M100.C49_PERIOD <= '" + DTOS(dDataFim) + "' AND "
	cWhere += " M100.C49_TIPTRB = '" + cTpTrb + "' AND "
	cWhere += " M100.D_E_L_E_T_ = ' ' "
	
	//Tratamentos de ordem de geração das informações pela chave de cada registro da familia que sera
	//gerado ( M100/M110/M115 ), esta ordem nao deve ser alterada pois as quebras na geracao de cada 
	//registro se baseia nesta ordem			
	cOrderBy := " ORDER BY M100.C49_PERIOD, M100.C49_CODCRD, M100.C49_INDCOR, M100.C49_ALIQPC, M100.C49_ALPCQT, M100.C49_INDDCR, "
	cOrderBy += " M110.C4A_INDAJU, C1D.C1D_CODIGO, M110.C4A_NUMDOC, "
	cOrderBy += " C17.C17_CODIGO, M115.CA9_DETBCC, M115.CA9_DTAJUS, C1O.C1O_CODIGO "
		
ElseIf cAlias $ "M200|M600"        

	//Verifica se a chamada da funcao eh para geração da familia do M200 ou do M600 
	cTpTrb := Iif( cAlias == "M200", "1", "2" )   
	
	//Campos necessários para geração do M200
	cSelect := " M200.C46_FILIAL, M200.C46_PERIOD, M200.C46_ID,     M200.C46_VLTCNC, "
	cSelect += " M200.C46_VLCRDE, M200.C46_VLCRDA, M200.C46_VLTNCD, M200.C46_VLRENC, "
	cSelect += " M200.C46_VLOTNC, M200.C46_VLNCRE, M200.C46_VLCUPE, M200.C46_VLRECU, "
	cSelect += " M200.C46_VLOTDE, M200.C46_VLCTCU, M200.C46_VLTCNT, "
	
	//Campos necessários para geração do M210
	cSelect += " C1C.C1C_CODIGO, M210.C48_CODCON, M210.C48_VLRCBR, M210.C48_VLBCCT, M210.C48_ALQPER,  "
	cSelect += " M210.C48_QTDBCC, M210.C48_ALQQTD, M210.C48_VLCTAP, M210.C48_VLALAC, "
	cSelect += " M210.C48_VLAJRD, M210.C48_VLCTDF, M210.C48_VLCTDA, M210.C48_VLCTPE  "               
	
	//Tabela Pai Principal para geração da familia - M200
	cJoin 	:= RetSqlName( "C46" ) + " M200 "    

	//Join com a tabela filha para geração do registro - M210
	cJoin	+= " LEFT JOIN " + RetSqlName( "C48" )  + " M210 "     
	cJoin	+= " 	ON( M210.C48_FILIAL = '" + xFilial( "C48" ) + "' AND "
	cJoin	+= "		M210.C48_ID = M200.C46_ID AND M210.D_E_L_E_T_ = ' ' ) "
		 
 	//Join com a tabela de Código da Contribuição Social - M210
	cJoin	+= " LEFT JOIN " + RetSqlName( "C1C" )  + " C1C "     
	cJoin	+= "	ON ( C1C.C1C_FILIAL = '" + xFilial("C1C") + "' AND "
	cJoin  += "		 C1C.C1C_ID = M210.C48_CODCON AND C1C.D_E_L_E_T_ = ' ' ) "
	
	//Tratamentos da clausula Where da Query principal
	cWhere	:= " M200.C46_FILIAL IN (" + cFilSel + ") AND "  
	cWhere += " M200.C46_PERIOD >= '" + dToS( dDataIni ) + "' AND M200.C46_PERIOD <= '" + dToS( dDataFim ) + "' AND "
	cWhere += " M200.C46_TIPTRB = '" + cTpTrb + "' AND "
	cWhere += " M200.D_E_L_E_T_ = ' ' "   

	//Tratamentos de ordem de geração das informações pela chave de cada registro da familia que sera
	//gerado ( M200/M205/M210 ), esta ordem nao deve ser alterada pois as quebras na geracao de cada 
	//registro se baseia nesta ordem			
	cOrderBy := " ORDER BY M200.C46_ID, "
	cOrderBy += " C1C.C1C_CODIGO, M210.C48_ALQPER, M210.C48_ALQQTD "        

ElseIf cAlias$"M300|M700"        

	// Tratamento para tipo de tributo 
	cTpTrb 	:= Iif(cAlias=="M300","1","2")    
	
	cSelect := "  "
	cSelect += " C4E.C4E_PERAPU, C4E.C4E_DTRECE, C4E.C4E_VCONTR, C4E.C4E_VCRDDI, C4E.C4E_VCONAN  "  
	cSelect += " , C1C.C1C_CODIGO "  
	cSelect += " , C0V.C0V_CODIGO "  
	
	cJoin 	:= RetSqlName("C4E") + " C4E "    
	cJoin	+= "LEFT JOIN " + RetSqlName("C1C")  + " C1C "     
	cJoin	+= "ON(C1C.C1C_FILIAL="+Iif(FWModeAccess("C1C",3)=="C","'"+xFilial("C1C")+"'","C4E.C4E_FILIAL")+ " AND C1C.C1C_ID=C4E.C4E_CODCON AND C1C.D_E_L_E_T_ = ' ' ) "
	cJoin	+= "LEFT JOIN " + RetSqlName("C0V")  + " C0V "     
	cJoin	+= "ON(C0V.C0V_FILIAL="+Iif(FWModeAccess("C0V",3)=="C","'"+xFilial("C0V")+"'","C4E.C4E_FILIAL")+ " AND C0V.C0V_ID=C4E.C4E_NATCRD AND C0V.D_E_L_E_T_ = ' ' ) "
	
	cWhere	:= " C4E.C4E_FILIAL IN (" + cFilSel + ") "  
	cWhere  += " AND C4E.C4E_DTMOV >= '" + DTOS(dDataIni) + "' AND C4E.C4E_DTMOV <= '" + DTOS(dDataFim) + "' "
	cWhere  += " AND C4E.C4E_TPTRIB = '" + cTpTrb + "' " 
	cWhere  += " AND C4E.C4E_DTRECE >= '" + DTOS(dDataIni) + "' AND C4E.C4E_DTRECE <= '" + DTOS(dDataFim) + "' " // A data deverá estar compreendida no período da atual escrituração.
	cWhere 	+= " AND C4E.D_E_L_E_T_ = ' ' "   
	
	cOrderBy := " ORDER BY 1,2 "       
	
ElseIf cAlias$"M350"        

	cSelect := " "
	cSelect += " C5E.C5E_PERIOD, C5E.C5E_TOTFOL, C5E.C5E_TOEXBC, C5E.C5E_VTOTBC, C5E.C5E_ALQPIS, C5E.C5E_VCOFOL  "  
	cJoin 	:= RetSqlName("C5E") + " C5E "    
	cWhere	:= " C5E.C5E_FILIAL IN (" + cFilSel + ") "  
	cWhere  += " AND C5E.C5E_PERIOD>= '" + DTOS(dDataIni) + "' AND C5E.C5E_PERIOD<= '" + DTOS(dDataFim) + "' "
	cWhere 	+= " AND C5E.D_E_L_E_T_ = ' ' "   
	cOrderBy := " ORDER BY 1 "     

ElseIf cAlias$"M400|M800"        

	// Tratamento para tipo de tributo 
	cTpTrb 	:= Iif(cAlias=="M400","1","2")   

	cSelect := " "
	cSelect += " C17.C17_CODIGO  , C1U.C1U_CODIGO  , C1O.C1O_FILIAL, C1O.C1O_CODIGO, C58.C58_DESCOM , SUM(C58.C58_VLRECB) AS VLTOT410   "
	cJoin 	:= RetSqlName("C58") + " C58 "     	     
	cJoin	+= "LEFT JOIN " + RetSqlName("C17")  + " C17 " 
	cJoin	+= "ON(C17.C17_FILIAL="+Iif(FWModeAccess("C17",3)=="C","'"+xFilial("C17")+"'","C58.C58_FILIAL")+ " AND C17.C17_ID=C58.C58_CSTPC AND C17.D_E_L_E_T_ = ' '  ) "
	cJoin	+= "LEFT JOIN " + RetSqlName("C1U")  + " C1U " 
	cJoin	+= "ON(C1U.C1U_FILIAL="+Iif(FWModeAccess("C1U",3)=="C","'"+xFilial("C1U")+"'","C58.C58_FILIAL")+ " AND C1U.C1U_ID=C58.C58_NATREC AND C1U.D_E_L_E_T_ = ' ' ) "
   	cJoin	+= "LEFT JOIN " + RetSqlName("C1O")  + " C1O "     
	cJoin	+= "ON(C1O.C1O_FILIAL="+Iif(FWModeAccess("C1O",3)=="C","'"+xFilial("C1O")+"'","C58.C58_FILIAL")+ " AND C1O.C1O_ID=C58.C58_CODCTA AND C1O.D_E_L_E_T_ = ' ' ) "           
	cWhere	:= " C58.C58_FILIAL IN (" + cFilSel + ") "  
	cWhere  += " AND C58.C58_PERIOD >= '" + DTOS(dDataIni) + "' AND C58.C58_PERIOD <= '" + DTOS(dDataFim) + "' "
	cWhere  += " AND C58.C58_TPTRIB = '" + cTpTrb + "' "
	cWhere 	+= " AND C58.D_E_L_E_T_ = ' ' "  
	cGroup  := "GROUP BY C17.C17_CODIGO  , C1U.C1U_CODIGO  , C1O.C1O_FILIAL, C1O.C1O_CODIGO, C58.C58_DESCOM  " 
	cGroup 	+= " ORDER BY 1, 2, 3 " 	

ElseIf cAlias == "I010"   

	cSelect +=	" DISTINCT CA2.CA2_CNPJ, CA2.CA2_INDATV, CA2.CA2_INFCOM, CA2.CA2_PERIOD, CA2.CA2_ID, CA2.CA2_FILIAL" 

	cJoin := RetSqlName("CA2") + " CA2 " 
	
//	cJoin += " LEFT JOIN " + RetSqlName("CA3") + " CA3 ON ( CA3.CA3_FILIAL = '" + xFilial("CA3") + "' AND CA3.CA3_ID = CA2.CA2_ID AND CA3.D_E_L_E_T_  = '' ) "		
//	cJoin += " LEFT JOIN " + RetSqlName("CA4") + " CA4 ON ( CA4.CA4_FILIAL = '" + xFilial("CA4") + "' AND CA4.CA4_ID = CA3.CA3_ID AND CA4.CA4_CSTPC = CA3.CA3_CSTPC AND CA4.CA4_ALQPIS = CA3.CA3_ALQPIS AND CA4.CA4_ALQCOF = CA3.CA3_ALQCOF AND CA4.D_E_L_E_T_  = '' ) "
//	cJoin += " LEFT JOIN " + RetSqlName("CA5") + " CA5 ON ( CA5.CA5_FILIAL = '" + xFilial("CA5") + "' AND CA5.CA5_ID = CA4.CA4_ID AND CA5.CA5_CSTPC = CA4.CA4_CSTPC AND CA5.CA5_ALQPIS = CA4.CA4_ALQPIS AND CA5.CA5_ALQCOF = CA4.CA4_ALQCOF AND CA5.D_E_L_E_T_  = '' ) "	 
//	cJoin += " LEFT JOIN " + RetSqlName("CA6") + " CA6 ON ( CA6.CA6_FILIAL = '" + xFilial("CA6") + "' AND CA6.CA6_ID = CA5.CA5_ID AND CA6.CA6_CSTPC = CA5.CA5_CSTPC AND CA6.CA6_ALQPIS = CA5.CA5_ALQPIS AND CA6.CA6_ALQCOF = CA5.CA5_ALQCOF AND CA6.CA6_NUMCPO = CA5.CA5_NUMCPO AND CA6.CA6_CODDET = CA5.CA5_CODDET AND CA6.CA6_CODCTA = CA5.CA5_CODCTA AND CA6.D_E_L_E_T_  = '' ) "
//	cJoin += " LEFT JOIN " + RetSqlName("CA7") + " CA7 ON ( CA7.CA7_FILIAL = '" + xFilial("CA7") + "' AND CA7.CA7_ID = CA6.CA6_ID AND CA7.CA7_CSTPC = CA6.CA6_CSTPC AND CA7.CA7_ALQPIS = CA6.CA6_ALQPIS AND CA7.CA7_ALQCOF = CA6.CA6_ALQCOF AND CA7.CA7_NUMCPO = CA6.CA6_NUMCPO AND CA7.CA7_CODDET = CA6.CA6_CODDET AND CA7.CA7_CODCTA = CA6.CA6_CODCTA AND CA7.D_E_L_E_T_  = '' ) "
//	cJoin += " LEFT JOIN " + RetSqlName("CA8") + " CA8 ON ( CA8.CA8_FILIAL = '" + xFilial("CA8") + "' AND CA8.CA8_ID = CA7.CA7_ID AND CA8.CA8_CSTPC = CA7.CA7_CSTPC AND CA8.CA8_ALQPIS = CA7.CA7_ALQPIS AND CA8.CA8_ALQCOF = CA7.CA7_ALQCOF AND CA8.CA8_NUMCPO = CA7.CA7_NUMCPO AND CA8.CA8_CODDET = CA7.CA7_CODDET AND CA8.CA8_CODCTA = CA7.CA7_CODCTA AND CA8.CA8_CODCOM = CA7.CA7_CODCOM AND CA8.CA8_CONTA = CA7.CA7_CONTA AND CA8.D_E_L_E_T_  = '' ) "

	cWhere := " SubString(CA2.CA2_PERIOD,3,4) = '" + SubStr(DTOS(dDataIni),1,4) + "' AND SubString(CA2.CA2_PERIOD,1,2) ='" + SubStr(DTOS(dDataFim),5,2) + "' "
	cWhere += " AND CA2.CA2_CNPJ = '" + cCnpj + "' AND CA2.D_E_L_E_T_ <> '*' "  
	
	cOrderBy := " ORDER BY CA2_PERIOD "
	 							
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Execucao da Query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cUnion  := "%" +cUnion + "%"
cUnion02  := "%" +cUnion02 + "%"
cUnion03  := "%" +cUnion03 + "%"
cUnion04  := "%" +cUnion04 + "%"
cUnion05  := "%" +cUnion05 + "%"

If cUnion == "% %" .And. cUnion02 == "% %"

	cSelect := "%" +cSelect+ "%"
	cWhere  := "%" +cWhere
	cGroup  := cGroup+"%"
	cJoin   := "%" +cJoin  + "%"

	BeginSql Alias cAliasQry                
	    SELECT							
		    %Exp:cSelect%
	    FROM 
	        %Exp:cJoin%
		WHERE
			%Exp:cWhere+cOrderBy+cGroup%    
	EndSql

ElseIf cUnion02 <> "% %" .And. cUnion05 <> "% %"

	cSelect  := "%" + cSelect  + "%" 
	cWhere   := "%" + cWhere   + "%"
	cWhere02 := "%" + cWhere02 + "%"
	cWhere03 := "%" + cWhere03 + "%"
	cWhere04 := "%" + cWhere04 + "%"
	cWhere05 := "%" + cWhere05 + "%"
	
	cJoin    := "%" + cJoin    + "%"
	
	cOrderBy := "%" + cOrderBy + "%"    
		
	BeginSql Alias cAliasQry     
	    SELECT							
		    %Exp:cSelect%
	    FROM              	
	        %Exp:cJoin%
		WHERE
			%EXP:cWhere% 
		UNION
		SELECT
			%Exp:cSelect%	 
		FROM
			%Exp:cUnion02%
		WHERE
			%EXP:cWhere02%  		           
		UNION
	    SELECT							
		    %Exp:cSelect%
	    FROM              	
	        %Exp:cUnion03%
		WHERE
			%EXP:cWhere03% 				
		UNION
	    SELECT							
		    %Exp:cSelect%
	    FROM              	
	        %Exp:cUnion04%
		WHERE
			%EXP:cWhere04% 							
		UNION
	    SELECT							
		    %Exp:cSelect%
	    FROM              	
	        %Exp:cUnion05%
		WHERE
			%EXP:cWhere05% 								
		ORDER BY
			%Exp:cOrderBy%					
	EndSql 
	
ElseIf cUnion04 <> "% %" .And. cUnion02 <> "% %"

	cSelect  := "%" + cSelect  + "%" 
	cWhere   := "%" + cWhere   + "%"
	cWhere02 := "%" + cWhere02 + "%"
	cWhere03 := "%" + cWhere03 + "%"
	cWhere04 := "%" + cWhere04 + "%"

	cJoin    := "%" + cJoin    + "%"
	
	cOrderBy := "%" + cOrderBy + "%"    
		
	BeginSql Alias cAliasQry     
	    SELECT							
		    %Exp:cSelect%
	    FROM              	
	        %Exp:cJoin%
		WHERE
			%EXP:cWhere% 
		UNION
		SELECT
			%Exp:cSelect%	 
		FROM
			%Exp:cUnion02%
		WHERE
			%EXP:cWhere02%  		           
		UNION
	    SELECT							
		    %Exp:cSelect%
	    FROM              	
	        %Exp:cUnion03%
		WHERE
			%EXP:cWhere03% 				
		UNION
	    SELECT							
		    %Exp:cSelect%
	    FROM              	
	        %Exp:cUnion04%
		WHERE
			%EXP:cWhere04% 							
		ORDER BY
			%Exp:cOrderBy%					
	EndSql	    					

ElseIf cUnion03 <> "% %" .And. cUnion02 <> "% %"
	
		cSelect    := "%" + cSelect  + "%" 
		cSelect02  := "%" + cSelect02  + "%"
		cSelect03  := "%" + cSelect03  + "%"
		cWhere     := "%" + cWhere   + "%"
		cWhere02   := "%" + cWhere02 + "%"
		cWhere03   := "%" + cWhere03 + "%"
		cWhere04   := "%" + cWhere04 + "%"
	
		cJoin    := "%" + cJoin    + "%"
		
		cOrderBy := "%" + cOrderBy + "%
	
		BeginSql Alias cAliasQry     
	    SELECT							
		    %Exp:cSelect%
	    FROM              	
	        %Exp:cJoin%
		WHERE
			%EXP:cWhere% 
		UNION
		SELECT
			%Exp:cSelect02%	 
		FROM
			%Exp:cUnion02%
		WHERE
			%EXP:cWhere02%  		           
		UNION
	    SELECT							
		    %Exp:cSelect03%
	    FROM              	
	        %Exp:cUnion03%
		WHERE
			%EXP:cWhere03% 											
		ORDER BY
			%Exp:cOrderBy%					
	EndSql


Else       

	cSelect  := "%" + cSelect  + "%" 
	cWhere   := "%" + cWhere   + "%"
	cWhere02 := "%" + cWhere02 + "%"
	cJoin    := "%" + cJoin    + "%"
	cOrderBy := "%" + cOrderBy + "%" 

   	BeginSql Alias cAliasQry                
	    SELECT							
		    %Exp:cSelect%
	    FROM 
	        %Exp:cJoin%
		WHERE
			%EXP:cWhere% 
		UNION
			SELECT
				%Exp:cSelect%	 
			FROM
				%Exp:cUnion%
			WHERE
				%Exp:cWhere02%                                                       
			ORDER BY
				%Exp:cOrderBy%    	
	EndSql                                                  
EndIf

// Demetrio - Para consulta.
// Demetrio - Comentar - Alterações para testes
//If cAlias == "C600" //.Or. cAlias == "1900"  // .Or. cAlias == "1900" .Or. cAlias == "C1N"
	//Aviso("Query - Testes: "+ cAlias, AllTrim(GetLastQuery()[2]),{"OK"},3)
//EndIf 

DbSelectArea(cAliasQry) 
xRet := Iif(nOpc==1,(cAliasQry)->C20COUNT,(cAliasQry)->(!EOF())) 

Return ( xRet )  

//-------------------------------------------------------------------
/*/{Protheus.doc} getObrigParam

Construção dos painéis para geração do arquivo.

@Return	aRet	-	Parametrização necessária para a rotina xFunWizard

@Author	Fabio V. Santana
@Since		22/02/2013
@Version	1.0

/*/
//-------------------------------------------------------------------
Static Function getObrigParam()	

Local	cNomWiz	   	:= "SPDPISCOF"+FWGETCODFILIAL 
Local 	cNomeAnt 	:= ""	
Local	aTxtApre	:= {}
Local	aPaineis	:= {}
Local	aItens1	:= {}
Local	aItens2	:= {}
Local	cTitObj1	:= ""
Local	cTitObj2	:= ""	
Local	aRet		:= {}
Local  nTamPer	:=	TamSX3( "C2J_ID" )[1] 
//
aAdd (aTxtApre, "Processando Empresa.")
aAdd (aTxtApre, "")	
aAdd (aTxtApre, "Preencha corretamente as informações solicitadas.")
aAdd (aTxtApre, "Informações necessárias para a geração do meio-magnético SPED CONTRIBUIÇÕES.")
	
//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 0³
//ÀÄÄÄÄÄÄÄÄÙ	
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos],  "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "")
aAdd (aPaineis[nPos], {})

cTitObj1	:=	"Data de:" ;								    cTitObj2	:=	"Data até:" //Data de - Data Ate 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aAdd (aPaineis[nPos][3], {2,,,3,,,,});							aAdd (aPaineis[nPos][3], {2,,,3,,,,}) 

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})


cTitObj1	:=	"Versão"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})


cTitObj1	:=	Replicate ("X", 3)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,3});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})


cTitObj1	:=	"Diretório do Arquivo Destino" ;				cTitObj2	:=	"Nome do Arquivo Destino"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})


cTitObj1	:=	Replicate ("X", 50);							cTitObj2	:=	Replicate ("X", 20)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});				aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,20})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})


cTitObj1	:=	"Seleciona Filiais ?";							cTitObj2	:=  "Indicador de Apuração:" 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aItens1	:=	{}; 												aItens2	:=	{}
aAdd (aItens1, "1-Sim"); 										aAdd (aItens2, "") 
aAdd (aItens1, "2-Não");										aAdd (aItens2, "1-Base nos registros de consolidação") 
																aAdd (aItens2, "2-Base nos registros de individualização")
aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,,,,});				    aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,,,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})

aAdd (aPaineis[nPos][3], {1,"",,,,,,}); 						aAdd (aPaineis[nPos][3], {1,"",,,,,,})

aItens2	:=	{} 												
aAdd (aItens2, "2-Não") 
aAdd (aItens2, "1-Sim")	
aAdd (aItens2, "3-Exclusivamente")

aAdd (aPaineis[nPos][3], {1,"Gera informações da Apuração da Contribuição",,,,,,});   aAdd (aPaineis[nPos][3], {0,"",,,,,,})
aAdd (aPaineis[nPos][3], {1,"Previdenciária sobre Receita Bruta (Bloco P) ?",,,,,,}); aAdd (aPaineis[nPos][3], {1,"Considera NFs sem crédito/receita PIS/COFINS?",,,,,,})

aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,,,,});					aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,,,,})			

aAdd (aPaineis[nPos][3], {1,"",,,,,,});                      	aAdd (aPaineis[nPos][3], {1,"",,,,,,})
	
//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 1³
//ÀÄÄÄÄÄÄÄÄÙ	
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "")  
aAdd (aPaineis[nPos], {})


cTitObj1:=	"Código do Tipo de escrituração";  				   	 	cTitObj2:=	"Indicador de situação especial"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});						aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aItens1	:=	{};														aItens2	:=	{}
aAdd (aItens1, "0-Original");    	                            	aAdd (aItens2, "")																	
aAdd (aItens1, "1-Retificadora");					       			aAdd (aItens2, "0-Abertura")
															    	aAdd (aItens2, "1-Cisão" )
															    	aAdd (aItens2, "2-Fusão")
																	aAdd (aItens2, "3-Incorporação")
																	aAdd (aItens2, "4-Encerramento")

aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,});						aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});								aAdd (aPaineis[nPos][3], {0,"",,,,,,})			
    

cTitObj1:=	"Indicador da natureza da pessoa jurídica" ;	    	cTitObj2:=	"Indicador de tipo de atividade preponderante"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});						aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aItens1	:=	{};																		aItens2	:=	{}
aAdd (aItens1, "00-Pessoa Juríd.Geral(Não Partic.SCP)");			aAdd (aItens2, "0-Industrial ou equiparado a industrial")
aAdd (aItens1, "01-Sociedade Cooperat.(Não Partic.SCP)" );	   		aAdd (aItens2,"1-Prestador de serviços")
aAdd (aItens1, "02-Entidade Sujeita ao PIS/PASEP");					aAdd (aItens2, "2-Atividade de comércio" )
aAdd (aItens1, "03-Pessoa Juríd. Geral(Partic. SCP)");				aAdd (aItens2, "3-Atividade financeira" )
aAdd (aItens1, "04-Sociedade Cooperat.(Partic. SCP)");				aAdd (aItens2, "4-Atividade imobiliária" )
aAdd (aItens1, "05-Sociedade em Conta de Partic.SCP");				aAdd (aItens2, "9-Outros" )

aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,});						aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});								aAdd (aPaineis[nPos][3], {0,"",,,,,,})		


cTitObj1:=	"Núm. Recibo da Escri. Anterior a ser retificada"  ;   	cTitObj2:=	"Indicador do Tipo de Sociedade Cooperativa"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});						aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aItens1	:=	{};														aItens2	:=	{}
cTitObj1	:=	Replicate ("X", 41);                           		aAdd (aItens2, "")																	
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,41});					aAdd (aItens2, "01 -Cooperativa de Produção Agropecuária")
															    	aAdd (aItens2, "02 - Cooperativa de Consumo")
															    	aAdd (aItens2, "03 - Cooperativa de Crédito")
																	aAdd (aItens2, "04 - Cooperativa de Eletrificação Rural")
																	aAdd (aItens2, "05 - Cooperativa de Transporte Rodoviário de Cargas")
																	aAdd (aItens2, "06 - Cooperativa de Médicos")
																	aAdd (aItens2, "99 - Outras")
																	aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,})//

//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 2³
//ÀÄÄÄÄÄÄÄÄÙ
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "Identificação do Contabilista" )
aAdd (aPaineis[nPos], {})

cTitObj1	:=	"Contabilista" 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})

cTitObj1	:=	Replicate ("X", nTamPer)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,nTamPer,,,"C2J",{|| .t.}})

aAdd (aPaineis[nPos][3], {0,"",,,,,,})

//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 3³
//ÀÄÄÄÄÄÄÄÄÙ	
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "Dados sobre Regimes de Apuração" )  
aAdd (aPaineis[nPos], {})
 
cTitObj1	:=	"Incidência tributária no período"  ;				cTitObj2	:=	"Tipo de Contribuição Apurada" 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});						aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aItens1	:=	{};													    aItens2	:=	{}
aAdd (aItens1, "1-Regime não-cumulativo");                     		aAdd (aItens2, "1-Contribuição a Alíquota Básica")
aAdd (aItens1, "2-Regime cumulativo");				       			aAdd (aItens2, "2-Contribuição a Alíquotas Específicas")
aAdd (aItens1, "3-Regimes não-cumulativo e cumulativo")								    	
																    
aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,});						aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});						   		aAdd (aPaineis[nPos][3], {0,"",,,,,,})	
   
cTitObj1	:= "Indicador do Regime Exclusivamente Cumulativo";    	cTitObj2	:=	""
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});				    	aAdd (aPaineis[nPos][3], {1,,,,,,,})

aItens1	:=	{}
aAdd (aItens1, " ")
aAdd (aItens1, "1-Regime de Caixa")
aAdd (aItens1, "2-Regime Competência - Consolidada")
aAdd (aItens1, "9-Regime Competência - Detalhada")
	

aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,});						aAdd (aPaineis[nPos][3], {0,"",,,,,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});								aAdd (aPaineis[nPos][3], {0,"",,,,,,})
  
 
cTitObj1	:= "Indicador de Composição da Receita"	   ;	    	cTitObj2	:=	"Rateio Proporcional"  
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})		   ;			aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aItens1	:=	{};		         										aItens2	:=	{}   
aAdd (aItens1, "01-Clientes");										aAdd (aItens2, "2-Não")
aAdd (aItens1, "03-Título/Duplicata");								aAdd (aItens2, "1-Sim")
aAdd (aItens1, "04-Documento Fiscal")                             
aAdd (aItens1, "05-Item Vendido(Produtos e Serviços)")            
																	
																	
																	
aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,}); 						aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});            

aAdd( aRet, aTxtApre )
aAdd( aRet, aPaineis )
aAdd( aRet, cNomWiz )
aAdd( aRet, cNomeAnt )
aAdd( aRet, Nil )
aAdd( aRet, Nil )
aAdd( aRet, { || TAFA118() } )	//Code Block para o botão "Finalizar" deve executar a rotina responsável pela geração do arquivo

Return( aRet )