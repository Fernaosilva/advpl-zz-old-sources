#include "Protheus.ch"
#include  "Loja550.ch"

Static lExecAuto := .F. 	// Execu็ใo automatica

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณLoja550   บAutor  ณVendas Cliente		 บ Data ณ  14/09/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao fara a importacao do cadastro de produto baseado no  บฑฑ
ฑฑบ          ณLK_CODBAR, B1_DESC e B0_PRV* para fornecer base de dados    บฑฑ
ฑฑบ          ณpara o QuickWay Checker da Itautec.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Loja550(aParam)   

Local cIndex			:= ""            	// Indice da area de trabalho
Local cChave			:= ""			 	// Chave de indice da area selecionada							   					
Local cCond			:= ""            	// Filtro para selecao dos registros
Local nIndex			:= 0             	// Indice da area selecionada
Local cQuery		                 		// Expressao da query
Local lQuery			:= .F.          	// Verifica se deve executar uma query
Local cAlias			:= ""           	// Alias da area selecionada
Local cModoSB0		:= ""           	// Modo decompartilhamento do arquivo SB0
Local cModoSB1		:= ""           	// Modo decompartilhamento do arquivo SB1
Local cModoSLK		:= ""           	// Modo decompartilhamento do arquivo SLK

Default aParam		:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRelease 11.5 - SmartClient HTMLณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If FindFunction ("LjChkHtml")
	If LjChkHtml()
		FwAvisoHtml()
		Return
	EndIf
EndIf

cQuery	   := ""

If Len(aParam) > 0
	Pergunte( "LJA550", .F. )
	
	lExecAuto := .T.
	
	MV_PAR01	:= aParam[1] // Filial De
	MV_PAR02	:= aParam[2] // Filial Ate             	
	MV_PAR03	:= aParam[3] // Produto De
	MV_PAR04	:= aParam[4] // Produto Ate	
EndIf

If lExecAuto .Or. Pergunte( "LJA550", .T. )    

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
	
	If lExecAuto
		Conout(STR0001) //Arquivo de Exporta็ใo Gerado com Sucesso 
	Else
		MsgInfo(STR0001) //Arquivo de Exporta็ใo Gerado com Sucesso 
	EndIf	
EndIf

Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณLjGrvTxt  ณ Autor ณVendas Cliente			ณ Data ณ18/09/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณGrava o import.txt para a exportacao Itautec                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametro ณExpA1 : Array com os produtos que gerarao o arquivo texto   ณฑฑ
ฑฑณ			 ณExpC2 : Codigo da filial processada					      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function LjGrvTxt( aProduto, cFilAtu, cArquivo )

Local nHandle		:= 0					 			                            	// Handle do import.txt	  
Local nProd		:= 0								                            	// Variavel para controle do looping

Default cArquivo	:= LjArqImp(StrTran(AllTrim(cFilAtu)," ",""))+"import.txt"     // Arquivo que recebera' os produtos da importacao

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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณLjMontaProณ Autor ณVendas Cliente			ณ Data ณ18/09/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณMonta o arquivo de exportacao do produto                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametro ณExpC1 : Modo de compartilhamento do SB1					  ณฑฑ
ฑฑณ			 ณExpC2 : Modo de compartilhamento do SB0					  ณฑฑ
ฑฑณ			 ณExpC3 : Modo de compartilhamento do SLK					  ณฑฑ
ฑฑณ			 ณExpC4 : Alias da area selecionada 						  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/            
Static Function LjMontaProd( cModoSB1 , cModoSB0 , cModoSLK , cAlias )	

Local cFilSB0		:= xFilial("SB0")                        	// Filial do SB0
Local cFilSLK		:= xFilial("SLK")                        	// Filial do SLK
Local cFilSB1   	:= xFilial("SB1")                        	// Filial do SB1
Local nPreco		:= 0                                     	// Preco do produto
Local cTabPad		:= "B0_PRV" + AllTrim( SuperGetMV( "MV_TABPAD", Nil, "1" ) )// Tabela a ser usada na importacao dos dados	
Local aProduto  	:= {}                                    	// Array usado para gerar o arquivo no layout 
Local cFilAtu   	:= (cAlias)->(B1_FILIAL)                 	// Filial processada
Local aArea     	:= (cAlias)->(GetArea())                 	// Area corrente
Local aAreaSM0  	:= {}											// Area corrente do SM0
Local lCenVenda 	:= SuperGetMv("MV_LJCNVDA",,.F.)			//Integra com cenario de vendas
Local lLj7550VPR	:= ExistBlock("LJ7550VPR")           		//Verifica se existe o PE LJ7550VPR
Local lContinua 	:= .T.                               		//Verifica se continua no While 
Local cArquivo	:= LjArqImp(StrTran(AllTrim(cFilAtu)," ",""))+"import.txt"

If File( cArquivo )
	FErase( cArquivo )
EndIf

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
	   		LjGrvTxt( aProduto,cFilAtu, cArquivo )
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
		       LjGrvTxt( aProduto,cFilAtu, cArquivo )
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
			LjGrvTxt( aProduto,cFilAtu, cArquivo )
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณLjGeraArq ณ Autor ณVendas Cliente			ณ Data ณ18/09/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณMonta o arquivo de exportacao do produto                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametro ณExpC1 : Descricao do produto                                ณฑฑ
ฑฑณ          ณExpN2 : Preco do produto                                    ณฑฑ
ฑฑณ          ณExpC3 : Codigo de Barra                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ LjArqImp  บAutor ณ Vendas Clientes    บ Data ณ  14/12/07   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Determina a pasta para geracao do arquivo de importacao    นฑฑ
ฑฑบ          ณ do tira teima.                            				  บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametro ณ ExpC1 : Filial processada								  บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Pasta onde sera gerado o arquivo 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjArqImp(cFilAtu)
       
Local cDirArq		:= ""	// Diretorio de gravacao para o Arquivo
Local cClientDir			// Diretorio da aplicacao
Local lArqLog				// Verifica se tem o arquivo SIGALOJA.INI
Local cIniFile	:= GetADV97() 	
Local cPasta		:= GetPvProfString(GetEnvServer(),"StartPath","ERROR",cIniFile)

If lExecAuto
	MakeDir(cPasta+"\AUTOCOM")
	MakeDir(cPasta+"\AUTOCOM\TT"+cEmpAnt+cFilAtu)
	cDirArq := cPasta+"\AUTOCOM\TT"+cEmpAnt+AllTrim(cFilAtu)+"\"
Else
	If cClientDir == NIL
	   cClientDir  := GetClientDir()	
	EndIf
	If lArqLog == NIL
	   lArqLog  := File(cClientDir+"SIGALOJA.INI")
	EndIf
	
	MakeDir("\AUTOCOM")
	MakeDir("\AUTOCOM\TT"+cEmpAnt+cFilAtu)
	
	cDirArq  := "\AUTOCOM\TT"+cEmpAnt+AllTrim(cFilAtu)+"\"
EndIf	
	
Return (cDirArq) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLjRetPrc  บAutor  ณVendas CRM          บ Data ณ  24/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o preco correto para a filial solicitada, conside-  บฑฑ
ฑฑบ          ณrando DA0/DA1 ou SB0, conforme MV_LJCNVDA                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณLOJA550                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjRetPrc(cProduto,cFilTab)

Local aArea		:= GetArea()
Local nPreco	:= 0
Local cFilAtu	:= cFilAnt

cFilAnt	:= cFilTab

LjxeValPre(@nPreco, cProduto, /*cCliente*/, /*cLoja*/)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRestaura situacao anteriorณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cFilAnt	:= cFilAtu
RestArea(aArea)

Return nPreco
