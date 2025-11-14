#include "Protheus.ch"
#include  "Loja550.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Loja550   ºAutor  ³Vendas Cliente		 º Data ³  14/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao fara a importacao do cadastro de produto baseado no  º±±
±±º          ³LK_CODBAR, B1_DESC e B0_PRV* para fornecer base de dados    º±±
±±º          ³para o QuickWay Checker da Itautec.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Loja550()   

Local cIndex		:= ""            	// Indice da area de trabalho
Local cChave		:= ""			 	// Chave de indice da area selecionada							   					
Local cCond			:= ""            	// Filtro para selecao dos registros
Local nIndex		:= 0             	// Indice da area selecionada
Local cQuery		                 	// Expressao da query
Local lQuery		:= .F.          	// Verifica se deve executar uma query
Local cAlias		:= ""           	// Alias da area selecionada
Local cModoSB0	    := ""           	// Modo decompartilhamento do arquivo SB0
Local cModoSB1	    := ""           	// Modo decompartilhamento do arquivo SB1
Local cModoSLK	    := ""           	// Modo decompartilhamento do arquivo SLK

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - SmartClient HTML³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction ("LjChkHtml")
	If LjChkHtml()
		FwAvisoHtml()
		Return
	EndIf
EndIf

cQuery	   := ""
AjustaSx1()

If Pergunte( "LJA550", .T. )     

	SX2->( dbSeek( "SB1" ) )
	cModoSB1 := SX2->X2_MODO

	SX2->( dbSeek( "SLK" ) )
	cModoSLK := SX2->X2_MODO 

	SX2->( dbSeek( "SB0" ) )
	cModoSB0 := SX2->X2_MODO

	#IFDEF TOP
		If !(TcSrvType() == "AS/400")
			lQuery := .T.     
			cAlias := GetNextAlias()
			cQuery := "SELECT "
	 		cQuery += "B1_FILIAL, B1_COD, B1_DESC, B1_PRV1, B1_CODBAR "
	 		cQuery += "FROM " + RetSqlName("SB1") + " "     
	 		cQuery += "WHERE "
			//Filtra de acordo com as filiais
	 		If cModoSB1 == "E"
		 		cQuery += "B1_FILIAL BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
	 		Else
		 		cQuery += "B1_FILIAL = '" + xFilial("SB1") + "' AND " 	
	 		EndIf
	
	 		cQuery += "B1_COD BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
	 		cQuery += "D_E_L_E_T_ = ''"
	    	cQuery := ChangeQuery( cQuery )
	    	dbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias )

		Else
			cAlias	:= "SB1"
			DbSelectArea( cAlias ) 
			DbSetOrder( 1 ) 
			cIndex	:= CriaTrab( Nil, .F. )    
			cChave	:= SB1->(IndexKey())
			//Filtra de acordo com as filiais
	 		If cModoSB1 == "E"
	    		cCond += "B1_FILIAL >= '" + mv_par01 + "' .AND. "   
				cCond += "B1_FILIAL <= '" + mv_par02 + "' .AND. "    
	 		Else
		 		cCond += "B1_FILIAL == '" + xFilial("SB1") + "' .AND. "
	 		EndIf
	   
	   		cCond	+= "B1_COD >= '" + mv_par03 + "' .AND. B1_COD <= '" + mv_par04 + "'" 	
		
			IndRegua(cAlias, cIndex, cChave, Nil, cCond, Nil )   
			nIndex := RetIndex(cAlias)
			DbSetOrder(nIndex+1)
	
    	EndIf
    
	#ELSE    
		cAlias	:= "SB1"
		DbSelectArea( cAlias ) 
		DbSetOrder( 1 ) 
		cIndex	:= CriaTrab( Nil, .F. )    
		cChave	:= SB1->(IndexKey())
		//Filtra de acordo com as filiais
 		If cModoSB1 == "E"
    		cCond += "B1_FILIAL >= '" + mv_par01 + "' .AND. "   
			cCond += "B1_FILIAL <= '" + mv_par02 + "' .AND. "    
	 	Else
		 	cCond += "B1_FILIAL == '" + xFilial("SB1") + "' .AND. "
	 	EndIf
   
   		cCond	+= "B1_COD >= '" + mv_par03 + "' .AND. B1_COD <= '" + mv_par04 + "'" 	
	
		IndRegua(cAlias, cIndex, cChave, Nil, cCond, Nil )   
		nIndex := RetIndex(cAlias)
		DbSetIndex(cIndex+OrdBagExt())
		DbSetOrder(nIndex+1)
	
	#ENDIF   
	//Montando o Array de acordo com a empresa
  	LjMontaProd( cModoSB1 , cModoSB0 , cModoSLK , cAlias )
  	
	dbSelectArea(cAlias)

	If lQuery
		dbCloseArea()
	Else
		dbClearFil()
		RetIndex(cAlias)
		If !Empty(cIndex)
			FErase(cIndex + OrdBagExt())
		EndIf
	EndIf
	MsgInfo(STR0001) //Arquivo de Exportação Gerado com Sucesso 
EndIf

Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1 ³ Autor ³Vendas Cliente			³ Data ³14/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Acerta o arquivo de perguntas                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1()

Local aArea     := GetArea()		// Armazena a area corrente
Local aHelpPor	:= {}			   // Help em Portugues
Local aHelpEng	:= {}		 	   // Help em Ingles
Local aHelpEsp	:= {}			   // Help em Espanhol

AAdd(aHelpPor,"Filial Inicial para exportação ")
AAdd(aHelpPor,"dos produtos")
AAdd(aHelpEng,"Initial Branch for export ")
AAdd(aHelpEng,"of products")
AAdd(aHelpEsp,"Sucursal Inicial para exportación ")
AAdd(aHelpEsp,"de los productos")

PutSx1( "LJA550","01","De Filial         ?","De Sucursal       ?","From Branch       ?",;
		"mv_ch1","C",02,0,1,"G", Nil, Nil, Nil, Nil,"mv_par01", NIl, Nil, Nil, Nil, Nil, Nil,Nil, Nil,;
		Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, aHelpPor, aHelpEng, aHelpEsp )   
		
aHelpPor := {}
aHelpEng := {}
aHelpEsp := {}

AAdd(aHelpPor,"Filial Final para exportação ")
AAdd(aHelpPor,"dos produtos")
AAdd(aHelpEng,"Final Branch for export ")
AAdd(aHelpEng,"of products")
AAdd(aHelpEsp,"Sucursal Final para exportación ")
AAdd(aHelpEsp,"de los productos")

PutSx1( "LJA550","02","Ate Filial        ?","Hasta Sucursal    ?","To Branch         ?",;
		"mv_ch2","C",02,0,1,"G", Nil, Nil, Nil, Nil,"mv_par02", Nil, Nil,Nil, Nil, Nil, Nil, Nil, Nil,;
		Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, aHelpPor, aHelpEng, aHelpEsp )

aHelpPor	:= {}
aHelpEng	:= {}
aHelpEsp	:= {}

Aadd( aHelpPor, "Indica o produto inicial " )   
Aadd( aHelpPor, "da exportação." )
Aadd( aHelpEsp, "Indica el producto inicial " ) 
Aadd( aHelpEsp, "de la exportación." )
Aadd( aHelpEng, "It indicates the initial " )    
Aadd( aHelpEng, "export product." )

PutSx1( "LJA550","03","Produto Inicial"  ,"Producto Inicial","Initial Product",;
		"mv_ch3","C",15,0,0,"G", Nil, "SB1", Nil, Nil,"mv_par03",Nil, Nil, Nil, Nil, Nil, Nil, Nil,;
		Nil, Nil, Nil,	Nil, Nil, Nil, Nil, Nil, Nil, aHelpPor, aHelpEng, aHelpEsp)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpEsp	:= {}

Aadd( aHelpPor, "Indica o produto final " )
Aadd( aHelpPor, "da exportação." )
Aadd( aHelpEsp, "Indica el producto final " )   
Aadd( aHelpEsp, "de la exportación." )
Aadd( aHelpEng, "It indicates the final " )   
Aadd( aHelpEng, "export product." )

PutSx1( "LJA550","04","Produto Final"  ,"Producto Final","Final Product",;
		"mv_ch4","C",15,0,0,"G", Nil, "SB1", Nil, Nil, "mv_par04", Nil, Nil, Nil, Nil, Nil, Nil, Nil,;
		 Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, aHelpPor, aHelpEng, aHelpEsp)

RestArea( aArea )

Return( Nil )      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LjGrvTxt  ³ Autor ³Vendas Cliente			³ Data ³18/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava o import.txt para a exportacao Itautec                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ExpA1 : Array com os produtos que gerarao o arquivo texto   ³±±
±±³			 ³ExpC2 : Codigo da filial processada					      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjGrvTxt( aProduto, cFilAtu )

Local nHandle	:= 0					 			                            // Handle do import.txt	  
Local cArquivo	:= LjArqImp(StrTran(AllTrim(cFilAtu)," ",""))+"import.txt"      // Arquivo que recebera' os produtos da importacao		
Local nProd		:= 0								                            // Variavel para controle do looping

ProcRegua( Len( aProduto ) )

If !File( cArquivo )
	nHandle := fCreate( cArquivo )
Else
	nHandle := fOpen( cArquivo, 1 )	
	fSeek( nHandle, 0, 2 )
EndIf

For nProd := 1 To Len( aProduto )
	fWrite( nHandle, aProduto[nProd])
	IncProc()
Next nProd

fClose( nHandle )

Return( Nil )  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LjMontaPro³ Autor ³Vendas Cliente			³ Data ³18/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o arquivo de exportacao do produto                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ExpC1 : Modo de compartilhamento do SB1					  ³±±
±±³			 ³ExpC2 : Modo de compartilhamento do SB0					  ³±±
±±³			 ³ExpC3 : Modo de compartilhamento do SLK					  ³±±
±±³			 ³ExpC4 : Alias da area selecionada 						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/            
Static Function LjMontaProd( cModoSB1 , cModoSB0 , cModoSLK , cAlias )	

Local cFilSB0	:= xFilial("SB0")                        // Filial do SB0
Local cFilSLK	:= xFilial("SLK")                        // Filial do SLK
Local cFilSB1   := xFilial("SB1")                        // Filial do SB1
Local nPreco	:= 0                                     // Preco do produto
Local cTabPad	:= "B0_PRV" + AllTrim( SuperGetMV( "MV_TABPAD", Nil, "1" ) )// Tabela a ser usada na importacao dos dados	
Local aProduto  := {}                                    // Array usado para gerar o arquivo no layout 
Local cFilAtu   := (cAlias)->(B1_FILIAL)                 // Filial processada
Local aArea     := (cAlias)->(GetArea())                 // Area corrente
Local aAreaSM0  := {}                                    // Area corrente do SM0
Local lCenVenda := SuperGetMv("MV_LJCNVDA",,.F.)	 //Integra com cenario de vendas
Local lLj7550VPR:= ExistBlock("LJ7550VPR")           //Verifica se existe o PE LJ7550VPR
Local lContinua := .T.                               //Verifica se continua no While 

If ( cModoSB1 == "E" .AND. cModoSB0 == "E" )
	While !Eof()  
		
		// Ponto de entrada LJ7550VPR
		If lLj7550VPR  
			lContinua := ExecBlock( "LJ7550VPR", .F., .F., {cAlias} ) 
			If ValType(lContinua) == "L" .AND. !lContinua 
				(cAlias)->(DbSkip())
				Loop
			EndIf
		EndIf	
				
		If ((cAlias)->B1_FILIAL >= mv_par01 .AND. (cAlias)->B1_FILIAL<=mv_par02)
			
			cFilAtu   := (cAlias)->(B1_FILIAL)
			nPreco	:= (cAlias)->B1_PRV1
	
			//Se o preco nao estiver no SB1 busca no SB0
			If nPreco <= 0 
			
				If lCenVenda
					nPreco := LjRetPrc((cAlias)->B1_COD,(cAlias)->B1_FILIAL)
				Else
					SB0->(dbSetOrder(1))
	
					cFilSB0	:= (cAlias)->B1_FILIAL
					If SB0->(dbSeek(cFilSB0+(cAlias)->B1_COD))
						nPreco	:= SB0->(&( cTabPad ))
					EndIf
				EndIf
				
			EndIf
		
			SLK->(dbSetOrder(2))
			
			If cModoSLK == "E"
				cFilSLK	:= (cAlias)->B1_FILIAL
			EndIf
	            
			If SLK->(dbSeek(cFilSLK+(cAlias)->B1_COD))
				aAdd( aProduto , LjGeraArq( AllTrim((cAlias)->B1_DESC), nPreco, AllTrim( SLK->LK_CODBAR ) ) )
			EndIf
					
			If !Empty((cAlias)->B1_CODBAR)	
			  	aAdd( aProduto , LjGeraArq( AllTrim((cAlias)->B1_DESC), nPreco, AllTrim((cAlias)->B1_CODBAR) ) )
			EndIf
		    
		EndIf
		If (cAlias)->B1_FILIAL == cFilAtu .AND. ((cAlias)->B1_FILIAL >= mv_par01 .AND.;
		   (cAlias)->B1_FILIAL<=mv_par02)
	   		LjGrvTxt( aProduto,cFilAtu )
	   		aProduto   := {}
	   		cFilAtu    := (cAlias)->B1_FILIAL
		EndIf
		dbSkip()		
	End
ElseIf cModoSB1 == "C" .AND. cModoSB0 == "E"
	cFilAtu  := mv_par01
	aAreaSM0 := SM0->(GetArea())	
   	dbSelectArea("SM0")
	dbSetOrder(1)

	While cFilAtu <= mv_par02

		If SM0->(dbSeek(cEmpAnt+cFilAtu))

			While !(cAlias)->(Eof())

				// Ponto de entrada LJ7550VPR
				If lLj7550VPR 
					lContinua := ExecBlock( "LJ7550VPR", .F., .F., {cAlias} ) 
					If ValType(lContinua) == "L" .AND. !lContinua 
						(cAlias)->(DbSkip())
						Loop
			   		EndIf
				EndIf	
				
				nPreco	:= (cAlias)->B1_PRV1
				//Se o preco nao estiver no SB1 busca no SB0 ou DA0/DA1
				If nPreco <= 0  
					If lCenVenda
						nPreco := LjRetPrc((cAlias)->B1_COD,(cAlias)->B1_FILIAL)
					Else
						SB0->(dbSetOrder(1))
			    		If SB0->(dbSeek(cFilAtu+(cAlias)->B1_COD))
							nPreco	:= SB0->(&( cTabPad ))
			    		EndIf
		    		EndIf
			    EndIf
					
				SLK->(dbSetOrder(2))

		   		If cModoSLK == "E"
					cFilSLK	:= cFilAtu
				EndIf
			   	
		   		If SLK->(dbSeek(cFilSLK+(cAlias)->B1_COD))
					aAdd( aProduto , LjGeraArq( AllTrim((cAlias)->B1_DESC), nPreco, AllTrim( SLK->LK_CODBAR ) ) )
		    	EndIf
					
				If !Empty((cAlias)->B1_CODBAR)
					aAdd( aProduto , LjGeraArq( AllTrim((cAlias)->B1_DESC), nPreco, AllTrim((cAlias)->B1_CODBAR) ) )
				EndIf

			    (cAlias)->(dbSkip())			    
			End
			If ((cAlias)->(EOF()))
		       LjGrvTxt( aProduto,cFilAtu )
		       aProduto   := {}
		 	EndIf		 
		EndIf
		cFilAtu := cValToChar(Val(cFilAtu) + 1)
		(cAlias)->(dbGoTop())

		If Val(cFilAtu) > Val(mv_par02)
			Exit
		EndIf
		cFilAtu := StrZero(Val(cFilAtu),2)
	End
	RestArea(aAreaSM0)
ElseIf ( cModoSB1 == "C" .AND. cModoSB0 == "C" )
	While !Eof()	    
		
		// Ponto de entrada LJ7550VPR
		If lLj7550VPR  
			lContinua := ExecBlock( "LJ7550VPR", .F., .F., {cAlias} ) 
			If ValType(lContinua) == "L" .AND. !lContinua 
				(cAlias)->(DbSkip())
				Loop
			EndIf
		EndIf	
		
		nPreco	:= (cAlias)->B1_PRV1
	 
		//Se o preco nao estiver no SB1 busca no SB0 ou DA0/DA1
		If nPreco <= 0  
			If lCenVenda
				nPreco := LjRetPrc((cAlias)->B1_COD,(cAlias)->B1_FILIAL)
			Else
				SB0->(dbSetOrder(1))
				If SB0->(dbSeek(cFilSB0+(cAlias)->B1_COD))
					nPreco	:= SB0->(&( cTabPad ))
				EndIf			
			EndIf
		EndIf
	
		SLK->(dbSetOrder(2))
		
		If ( cModoSB1 == "C" .AND. cModoSLK == "C" )
			If SLK->(dbSeek(cFilSLK+(cAlias)->B1_COD))
				aAdd( aProduto , LjGeraArq( AllTrim((cAlias)->B1_DESC), nPreco, AllTrim( SLK->LK_CODBAR ) ) )
			EndIf				
		EndIf
		If !Empty((cAlias)->B1_CODBAR)	
		   aAdd( aProduto , LjGeraArq( AllTrim((cAlias)->B1_DESC), nPreco, AllTrim((cAlias)->B1_CODBAR) ) )
		EndIf		
		(cAlias)->(dbSkip())
	End
	cFilAtu  := mv_par01
	aAreaSM0 := SM0->(GetArea())	
	dbSelectArea("SM0")
	dbSetOrder(1)
	While cFilAtu <= mv_par02
		If dbSeek(cEmpAnt+cFilAtu)
			LjGrvTxt( aProduto,cFilAtu )
		EndIf	
		
		cFilAtu := cValToChar(Val(cFilAtu) + 1)
		
		If Val(cFilAtu) > Val(mv_par02)
			Exit
		End
		cFilAtu := StrZero( Val(cFilAtu), 2 )
	End
	RestArea(aAreaSM0)
EndIf

RestArea(aArea)

Return( Nil )  
                               
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LjGeraArq ³ Autor ³Vendas Cliente			³ Data ³18/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o arquivo de exportacao do produto                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ExpC1 : Descricao do produto                                ³±±
±±³          ³ExpN2 : Preco do produto                                    ³±±
±±³          ³ExpC3 : Codigo de Barra                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjGeraArq( cDescricao, nPreco, cCodBar )

Local cProduto	:= ""
Local cPreco	:= ""
Local cEOL		:= Chr(13) + Chr(10)
	
If Len( cCodBar ) <= 14
	cCodBar	:= PadL( cCodBar, 14, "0" )
Else
    cCodBar := SUBSTR(cCodBar,1,14)
EndIf   
	
If Len( cDescricao ) <= 80 
	cDescricao := PadR( cDescricao, 80 )
EndIf	  	

cPreco		:= StrTran( StrZero( nPreco ,11, 2 ),".", "" )     
cProduto	:= "20000000I" + cCodBar + cDescricao + cPreco + cEOL

Return( cProduto )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ LjArqImp  ºAutor ³ Vendas Clientes    º Data ³  14/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Determina a pasta para geracao do arquivo de importacao    ¹±±
±±º          ³ do tira teima.                            				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpC1 : Filial processada								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Pasta onde sera gerado o arquivo 						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjArqImp(cFilAtu)
       
Local cDirArq     := ""				// Diretorio de gravacao para o Arquivo
Local cClientDir                    // Diretorio da aplicacao
Local lArqLog                       // Verifica se tem o arquivo SIGALOJA.INI

If cClientDir == NIL
   cClientDir  := GetClientDir()
EndIf
If lArqLog == NIL
   lArqLog  := File(cClientDir+"SIGALOJA.INI")
EndIf

MakeDir("\AUTOCOM")
MakeDir("\AUTOCOM\TT"+cEmpAnt+cFilAtu)

cDirArq  := "\AUTOCOM\TT"+cEmpAnt+AllTrim(cFilAtu)+"\"
	
Return (cDirArq) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjRetPrc  ºAutor  ³Vendas CRM          º Data ³  24/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o preco correto para a filial solicitada, conside-  º±±
±±º          ³rando DA0/DA1 ou SB0, conforme MV_LJCNVDA                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA550                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjRetPrc(cProduto,cFilTab)

Local aArea		:= GetArea()
Local nPreco	:= 0
Local cFilAtu	:= cFilAnt

cFilAnt	:= cFilTab

LjxeValPre(@nPreco, cProduto, /*cCliente*/, /*cLoja*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura situacao anterior³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAnt	:= cFilAtu
RestArea(aArea)

Return nPreco
