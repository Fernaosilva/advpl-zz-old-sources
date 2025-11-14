/*/
ÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛ
 Biblioteca Data Dictionary/ADVPL 
 
 ERM_DDTB.CH        Deve ser gravado na area destinada aos "#include"
 ERM_DDTB.PRW		Deve ser adicionado ao projeto
 
µDescricaoÆÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ
 Biblioteca que auxilia na interacao entre programas ADVPL (Microsiga) e os
 recursos do Dicionario de Dados
ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ
 ERM Solution (c) 2005                           http://www.ermsolution.com.br
 Autor  : Edman Rodrigues Miranda                erm@ermsolution.com.br                         
 Data   : 18/01/2005
 Engine : AdvPl
ÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛÛ
/*/                                    

#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

/*/
´Funcao ERMTBLÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Verifica a existencia da Tabela no Sistema
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Alias 
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 .T. Se a tabela existe caso contrario .F.
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMTBL( cAlias )

Local aArea   := SX2->(GetArea())  	// Salva Area
Local cFilter := SX2->(dbFilter()) 	// Salva Filtro
Local lReturn := .T.				// Flag de Retorno
Local cFile   := ""               	// Arquivo/Tabela

cAlias := PadR(AllTrim(Upper( cAlias )),Len( SX2->X2_CHAVE ))	

SX2->(dbClearFilter())				// Libera Filtro
SX2->(dbSetOrder(1))				// Seta index

If SX2->(dbSeek(cAlias))			// Posiciona SX2
   cFile   := SX2->X2_ARQUIVO		// Seta Arquivo/Tabela
   lReturn := !MSFile(cFile,,__cRdd)// Atualiza Flag de Retorno
EndIf                 

dbSelectArea("SX2")
RestArea(aArea)						// Retorna Area
Set Filter to &(cFilter)			// Retorna Filtro

Return lReturn

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao ERMDDFÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Cria estrutura basica
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Alias 
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Array com as estruturas basicas
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDF( cAlias )   
Local aArea   := SX2->(GetArea())		// Salva Area
Local cFilter := SX2->(dbFilter()) 		// Salva Filtro
Local aSX2 := Array(SX2->(fCount()))	// SubArray SX2
Local aSX3 := {}						// SubArray SX3
Local aSXA := {}						// SubArray SXA
Local aSXB := {}						// SubArray SXB
Local aSIX := {}						// SubArray SIX
Local nFLD := 0         				// Identificador de campo
                 
cAlias := PadR(AllTrim(Upper( cAlias )),Len( SX2->X2_CHAVE ))
SX2->(dbClearFilter())
SX2->(dbSetOrder(1))                                                                                                 


//Ú´Carrega EstruturaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If SX2->(dbSeek(cAlias))
		For nFLD := 1 To SX2->(fCount())
			aSX2[nFLD] := SX2->(FieldGet(nFLD))
		Next
	Else      
		For nFLD := 1 To SX2->(fCount())
			aSX2[nFLD] := SX2->(FieldGet(nFLD))
		Next
	
		nFLD 		:= SX2->(FieldPos("X2_CHAVE"))
		aSX2[nFLD] 	:= cAlias							// Alias do Arquivo
		nFLD 		:= SX2->(FieldPos("X2_ARQUIVO"))
		aSX2[nFLD] 	:= cAlias + SM0->M0_CODIGO + "0"	// Nome Padrao do Arquivo
		nFLD 		:= SX2->(FieldPos("X2_MODO"))		// Inicializa como Tabela Compartilhada
		aSX2[nFLD] 	:= "C"
	
	//Ú´Path Padrao de DadosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		SX2->(dbGoTop())                                
		While SX2->(Empty(X2_PATH) .And. !Eof());SX2->(dbSkip());End	// Posiciona no Primeiro Path
		If !Empty(SX2->X2_PATH)                     					// Verifica se e valido
			nFLD 		:= SX2->(FieldPos("X2_PATH"))	
			aSX2[nFLD] 	:= SX2->X2_PATH									// Seta Path da Tabela
		EndIf
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Path Padrao de DadosÃ
	
	EndIf              
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Carrega EstruturaÃ        

dbSelectArea("SX2")
RestArea(aArea)				// Restaura Area
Set Filter to &(cFilter)	// Restaura Filtro

Return {aSX2,aSX3,aSIX,aSXA,aSXB}

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


/*/
´Funcao ERMDDUÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Rotina para validar e prepara Dicionario de Dados para UpDate 
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Array com Estrutura da Tabela
 02. Flag de Atualizacao (Existecia ou Nao da Tabela)
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Retorna Falg de Atualizacao .T. ou .F.
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDU( aTable, lTable )   
Local aAreaSX2  := SX2->(GetArea())			// Tabela
Local aAreaSX3  := SX3->(GetArea())			// Estrutura
Local aAreaSX7  := SX7->(GetArea())			// Trigers  
Local aAreaSIX  := SIX->(GetArea())			// Indices
Local cFilter 	:= SX2->(dbFilter())	 	// Filtro
Local nFLD 	  	:= 0            	     	// Identificador de Campos
Local lSX3		:= .F.						// Flag para Atualizacao do Dicionario Fisico
Local lLock	  	:= .T.						// Flag Auxiliar para travamento de tabela
Local lLock2  	:= .T.						// Flag Auxiliar para travamento de tabela
Local cAlias	:= ""						// Alias Trabalhado
Local cArqSx2	:= "SX2"+SM0->M0_CODIGO+"0"	// Arquivo/Tabela Fisica

Local aUpdate	:= {"X3_TIPO"		,; 		// Campos Utilizados para acionar
					"X3_TAMANHO"	,;		// a atualizacao da tabela Fisica
					"X3_DECIMAL"	,;		// ( Acionadores do JOB )
				 	"X3_CONTEXT"}     

Local lReturn 	:= .T.						// Retorno Padrao
Local cSequen	:= ""						// Sequencia
Local i,j									// Incrementadores Padroes (Ponteiros de Registros)
Local aAux		:= {}						// Array Auxiliar

nFLD 	:= SX2->(FieldPos("X2_CHAVE"))
cAlias 	:= PadR(AllTrim(aTable[1,nFLD]),Len( SX2->X2_CHAVE ))
SX2->(dbClearFilter())                                       

SX2->(dbSetOrder(1))	
SX7->(dbSetOrder(1))	
SXB->(dbSetOrder(1))	

If SX2->(dbSeek(cAlias))        
	lLock := .T.                
	For nFLD := 1 To SX2->(fCount())                                                                                 
	
	//Ú´Atualiza somente os Campos DivergentesÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If !(xValor( aTable[1,nFLD] ) == xValor( SX2->(FieldGet(nFLD)) ))
		
		   If lLock					// Verifica se o registro esta travado
		   	  lLock := .F.			// Registro Travado
		   	  RecLock("SX2",.F.)
		   EndIf              
		   
		   SX2->(FieldPut(nFLD,aTable[1,nFLD]))
		EndIf
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Atualiza somente os Campos DivergentesÃ		
	
	Next
Else                      
  	lLock := .F.             		// Registro Travado
  	RecLock("SX2",.T.)                                                                                               
  	
//Ú´Atualiza os CamposÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	For nFLD := 1 To SX2->(fCount())
	    SX2->(FieldPut(nFLD,aTable[1,nFLD]))
	Next
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Atualiza os CamposÃ			

EndIf

If !lLock
	SX2->(MsUnlock())	// Desbloqueia o Registro
EndIF       

//Ú´Verifica exclusao de CamposÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	SX3->(dbSetOrder(1))
	If SX3->(dbSeek(cAlias))  
	   While SX3->X3_ARQUIVO == cAlias .And. !SX3->(Eof())
			nFLD := SX3->(FieldPos("X3_CAMPO"))   
			
		//Ú´Verifica se o Campo esta contido no ArrayÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   		If Empty( aScan(aTable[2],{|e| AllTrim(e[nFLD]) == AllTrim(SX3->X3_CAMPO)}) )
			   If Upper(SX3->X3_CONTEXT) != "V"	// Nao considera campos Virtuais para Atulizao Fisica
			   	  lSX3 := .T.					// Atualiza Dicionario Fisico
			   EndIf
	   		   RecLock("SX3",.F.)
	   		   SX3->(dbDelete())  				// Deleta campo no Dicionario de Dados
	   		   SX3->(MsUnlock())				
	   		EndIf
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Verifica se o Campo esta contido no ArrayÃ	   		
		
	   		SX3->(dbSkip())  
	   End
	EndIf
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Verifica exclusao de CamposÃ
                                                                                                                     
//Ú´Verifica UpDate na EstruturaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	SX3->(dbSetOrder(2))
	For i := 1 To Len( aTable[2] )        
		nFLD 	:= SX3->(FieldPos("X3_CAMPO"))
		cCampo := PADR(Upper(aTable[2,i,nFLD]),Len(SX3->X3_CAMPO))
		
		If !SX3->(dbSeek(cCampo))  
		
		//´Campo NovoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		   lLock := .F.            				
		   RecLock("SX3",.T.)
		   nFLD  := SX3->(FieldPos("X3_CONTEXT"))
		   If Upper(aTable[2,i,nFLD]) != "V"	// Nao Considera Campos Virtuais para Atualizacao Fisica
		   	  lSX3 := .T.                  		// Atualiza Dicionario Fisico
		   EndIf
		   
		Else        
		   lLock := .T.
		EndIf
		                                                                                                             
		For nFLD := 1 To SX3->(fCount())                                                                             
		
		//Ú´Verifica se o Campo Foi ModificadoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If !(xValor(aTable[2,i,nFLD]) == xValor(SX3->(FieldGet(nFLD))))
			   
			   If lLock
			   	  lLock := .F.
			   	  RecLock("SX3",.F.)
			   EndIf                                                                                                 
		   
			   If !lSX3
			   
				//Ú´Analisa Campos da Estrutura FisicaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				   	If !Empty( aScan(aUpdate,{|e| AllTrim(e) == AllTrim(SX3->(FieldName(nFLD)))}) )     
	   					If Upper(aTable[2,i,SX3->(FieldPos("X3_CONTEXT"))]) != "V" .Or. 		;	// Nao Virtual
	   					   SX3->X3_CONTEXT != Upper(aTable[2,i,SX3->(FieldPos("X3_CONTEXT"))])		// Troca de Contexto
	   					   
	  						lSX3 := .T.		// Atualiza Arquivo/Tabela Fisica
	  						
	  					EndIf
			   	 	EndIf
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Analisa Campos da Estrutura FisicaÃ
				
			   EndIf
			   
			   SX3->(FieldPut(nFLD,aTable[2,i,nFLD]))
			EndIf
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Verifica se o Campo Foi ModificadoÃ			
	
		Next
		
	//Ú´Tratamento de Trigers do CampoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If Empty(aTable[2,i,SX3->(fCount())+1])
			SX7->(dbSeek(cCampo))	
		Else
			For j := 1 To Len(aTable[2,i,SX3->(fCount())+1])
				nFLD 	:= SX7->(FieldPos("X7_SEQUENC"))
				cSequen := aTable[2,i,SX3->(fCount())+1,j,nFLD]
				If SX7->(dbSeek(cCampo+cSequen))    
				
				//´Atualiza TrigersÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					RecLock("SX7",.F.)				
					For nFLD := 1 To SX7->(fCount())
						If !(xValor(aTable[2,i,SX3->(fCount())+1,j,nFLD]) == xValor(SX7->(FieldGet(nFLD))))
							SX7->(FieldPut(nFLD,aTable[2,i,SX3->(fCount())+1,j,nFLD]))
						EndIf
					Next     
					SX7->(MsUnlock())					
				Else
				
				//´Inclui TrigersÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					RecLock("SX7",.T.)
					For nFLD := 1 To SX7->(fCount())
						SX7->(FieldPut(nFLD,aTable[2,i,SX3->(fCount())+1,j,nFLD]))
					Next     
					SX7->(MsUnlock())					
				EndIf
			Next
			SX7->(dbSkip())
		EndIf
		
	//´Apaga Tregers Nao UtilizadosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		While SX7->X7_CAMPO == cCampo .And. !SX7->(Eof())
			RecLock("SX7",.F.)
			SX7->(dbDelete())  
			SX7->(MsUnlock())
			SX7->(dbSkip())
		End
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Tratamento de Trigers do CampoÃ			
		
		If !lLock
			SX3->(MsUnlock())
		EndIF       
	Next
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Verifica UpDate na EstruturaÃ

//Ú´Verifica IndicesÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	SIX->(dbSetOrder(1))                                                                                             

//´Atualiza Tabela de IndicesÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	For i := 1 To Len( aTable[3] )    
		nFLD 	:= SIX->(FieldPos("INDICE"))
		cCampo 	:= PADR(Upper(aTable[3,i,nFLD]),Len(SIX->INDICE))
		nFLD 	:= SIX->(FieldPos("ORDEM"))
		cCampo 	+= PADR(Upper(aTable[3,i,nFLD]),Len(SIX->ORDEM))
		
		If !SIX->(dbSeek(cCampo))  
		   lLock := .F.
		   RecLock("SIX",.T.)
		Else        
		   lLock := .T.
		EndIf                                                                                                        

		For nFLD := 1 To SIX->(fCount())  
			If aTable[3,i,nFLD] != SIX->(FieldGet(nFLD)) .And. (!Empty(SIX->(FieldGet(nFLD))) .Or. !Empty(aTable[3,i,nFLD]))
			   If lLock
			   	  lLock := .F.
			   	  RecLock("SIX",.F.)
			   EndIf              
			   SIX->(FieldPut(nFLD,aTable[3,i,nFLD]))
			EndIf
		Next
		
		If !lLock
			SIX->(MsUnlock())
		EndIF       
	Next                     

//´Apaga Indices Nao UtilizadosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	SIX->(dbSkip())
	nFLD 	:= SIX->(FieldPos("INDICE"))
	cCampo 	:= PADR(Upper(aTable[3,1,nFLD]),Len(SIX->INDICE))
	While SIX->INDICE == cCampo .And. !SIX->(Eof())
		RecLock("SIX",.F.)
		SIX->(dbDelete())  
		SIX->(MsUnlock())
		SIX->(dbSkip())
	End
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Verifica IndicesÃ

//Ú´Verifica FoldersÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	SXA->(dbSetOrder(1))                                                                                             

//´Atualiza Tabela de FoldersÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	For i := 1 To Len( aTable[4] )    
		nFLD 	:= SXA->(FieldPos("XA_ALIAS"))
		cCampo 	:= PADR(Upper(aTable[4,i,nFLD]),Len(SXA->XA_ALIAS))
		nFLD 	:= SXA->(FieldPos("XA_ORDEM"))
		cCampo 	+= PADR(Upper(aTable[4,i,nFLD]),Len(SXA->XA_ORDEM))
		
		If !SXA->(dbSeek(cCampo))  
		   lLock := .F.
		   RecLock("SXA",.T.)
		Else        
		   lLock := .T.
		EndIf                                                                                                        

		For nFLD := 1 To SXA->(fCount())  
			If !(xValor(aTable[4,i,nFLD]) == xValor(SXA->(FieldGet(nFLD))))
			   If lLock
			   	  lLock := .F.
			   	  RecLock("SXA",.F.)
			   EndIf              
			   SXA->(FieldPut(nFLD,aTable[4,i,nFLD]))
			EndIf
		Next
		
		If !lLock
			SXA->(MsUnlock())
		EndIF       
	Next                     

//´Apaga Folders Nao UtilizadosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Empty( aTable[4] )
		cCampo 	:= PADR(Upper(cAlias),Len(SXA->XA_ALIAS))		
		SXA->(dbSeek(cCampo))
	Else
		SXA->(dbSkip())
		nFLD 	:= SXA->(FieldPos("XA_ALIAS"))
		cCampo 	:= PADR(Upper(aTable[4,1,nFLD]),Len(SXA->XA_ALIAS))
	EndIf
	
	While SXA->XA_ALIAS == cCampo .And. !SXA->(Eof())
		RecLock("SXA",.F.)
		SXA->(dbDelete())  
		SXA->(MsUnlock())
		SXA->(dbSkip())
	End
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Verifica FoldersÃ

//Ú´Verifica ConsultasÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	SXB->(dbSetOrder(1))                                                                                             
	aAux := {}                        
	nFLD 	:= SXB->(FieldPos("XB_ALIAS"))          

//´Range de AliasÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	For i := 1 To Len( aTable[5] )    
		If Empty(aAux)	
		   AaDd(aAux,aTable[5,i,nFLD])		
		Else  
		   If Empty(aScan(aAux,{|e| e == aTable[5,i,nFLD]}) )
		   	  AaDd(aAux,aTable[5,i,nFLD])
		   EndIf
		EndIf
	Next                                                                                                             
	
//´Apaga Consultas Nao UtilizadosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	For i := 1 To Len( aAux )    
		cCampo 	:= aAux[i]
		If SXB->(dbSeek(cCampo))			
			While SXB->XB_ALIAS == cCampo .And. !SXB->(Eof())

			//Ú´Verifica se o registro e validoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				If Empty( aScan(aTable[5],{|e| 	e[SXB->(FieldPos("XB_ALIAS"))] == SXB->XB_ALIAS .And. ;	// Alias
												e[SXB->(FieldPos("XB_TIPO"))]  == SXB->XB_TIPO 	.And. ;	// Tipo
												e[SXB->(FieldPos("XB_SEQ"))]   == SXB->XB_SEQ 	.And. ;	// Sequencia
												e[SXB->(FieldPos("XB_COLUNA"))]== SXB->XB_COLUNA}))		// Coluna    

				//´Registro nao UtilizadoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					RecLock("SXB",.F.)
					SXB->(dbDelete())  
					SXB->(MsUnlock())
					
				EndIf                 
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Verifica se o registro e validoÃ
			
				SXB->(dbSkip())
			End
		EndIf
	Next

//´Atualiza Tabela de ConsultasÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	For i := 1 To Len( aTable[5] )    
		nFLD 	:= SXB->(FieldPos("XB_ALIAS"))
		cCampo 	:= PADR(Upper(aTable[5,i,nFLD]),Len(SXB->XB_ALIAS))
		nFLD 	:= SXB->(FieldPos("XB_TIPO"))
		cCampo 	+= PADR(Upper(aTable[5,i,nFLD]),Len(SXB->XB_TIPO))
		nFLD 	:= SXB->(FieldPos("XB_SEQ"))
		cCampo 	+= PADR(Upper(aTable[5,i,nFLD]),Len(SXB->XB_SEQ))
		nFLD 	:= SXB->(FieldPos("XB_COLUNA"))
		cCampo 	+= PADR(Upper(aTable[5,i,nFLD]),Len(SXB->XB_COLUNA))
		
		If !SXB->(dbSeek(cCampo))	// Alias+Tipo+Sequencia+Coluna
		   lLock := .F.
		   RecLock("SXB",.T.)
		Else        
		   lLock := .T.
		EndIf                                                                                                        

		For nFLD := 1 To SXB->(fCount())  
			If !(xValor(aTable[5,i,nFLD]) == xValor(SXB->(FieldGet(nFLD))))
			   If lLock
			   	  lLock := .F.
			   	  RecLock("SXB",.F.)
			   EndIf              
			   SXB->(FieldPut(nFLD,aTable[5,i,nFLD]))
			EndIf
		Next
		
		If !lLock
			SXB->(MsUnlock())
		EndIF       
	Next                     
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Verifica ConsultasÃ
                                                                                                                     
//Ú´Tratamento tabela FisicaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lTable 					                                                                                     
	
	//´Tabela Nao Criada/DisponivelÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		dbSelectArea( cAlias )
		If File("\erm_obj\dd\" + cAlias + SM0->M0_CODIGO + "0.dd")
		   fErase("\erm_obj\dd\" + cAlias + SM0->M0_CODIGO + "0.dd")		// Elimina Flag de Atualizacao
		EndIf
		
	ElseIf lSX3 .Or. File("\erm_obj\dd\" + cAlias + SM0->M0_CODIGO + "0.dd")

		DbSelectArea("SX2")
		dBCloseArea()
	
		MsOpEndbf(.t. ,__LocalDriver,cArqSX2,"SX2",.f.,.f.)
		
		If Used()  

		//´Sistema DisponivelÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			OpenSX2Excl(cArqSx2,cArqSx2 + '1')		// Abre SX2 Exclusivo
			__SetX31Mode(.F.)						// Seta Modo
			
			If !Empty( Select(cAlias) )				// Verfica se a Tabela esta sendo utilizada/aberta
				(cAlias)->(dbCloseArea())			// Fecha Tabela
			EndIf
			
			X31UpdTable(cAlias)						// Atualiza dicionario de dados
			
			If __GetX31Error()                 		// Verifica se houve erro
			
			//´Erro na AtualizacaoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				If ValType( _ERMDDFLAG ) == "U"		// Flag para Display
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ cAlias + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
				Else
					ConOut(__GetX31Trace())
					ConOut("Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ cAlias + ". Verifique a integridade do dicionario e da tabela.")
				EndIf       
				DirOBJ()  							// Diretorio de Objetos ERM
				MemoWrite( "\erm_obj\dd\" + cAlias + SM0->M0_CODIGO + "0.dd", cAlias+","+SM0->M0_CODIGO+","+SM0->M0_CODFIL+","+GetEnvServer() )	
				lReturn := .F.                                                                                
			Else

			//´Atualizacao Concluida com SucessoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				If File("\erm_obj\dd\" + cAlias + SM0->M0_CODIGO + "0.dd")
				   fErase("\erm_obj\dd\" + cAlias + SM0->M0_CODIGO + "0.dd")	// Elimina Flag de Atualizacao
				EndIf
			EndIf
			DbSelectArea("SX2")                                         
			dBCloseArea()               
			
		Else

		//´Sistema Nao DisponivelÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			DirOBJ()   
			MemoWrite( "\erm_obj\dd\" + cAlias + SM0->M0_CODIGO + "0.dd", cAlias+","+SM0->M0_CODIGO+","+SM0->M0_CODFIL+","+GetEnvServer() )	
			lReturn := .F.
		EndIf
	
		dbUseArea( .T.,__LocalDriver,cArqSx2, "SX2", .T., .F. )			// Reabre SX2
		MsOpenIdx( cArqSx2 + '1', 'X2_CHAVE', .T., .T., , cArqSx2 )		// Seta Indices SX2
		DbSetOrder(1)
	EndIf
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Tratamento tabela FisicaÃ

RestArea(aAreaSIX)			// Restaura Area de Indices
RestArea(aAreaSX3)			// Restaura Area de Estrutura
RestArea(aAreaSX2)			// Restaura Area de Arquivos
RestArea(aAreaSX7)			// Restaura Area de Trigers

dbSelectArea("SX2")
Set Filter to &(cFilter)	// Restaura Filtro

Return lReturn				

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao ERMDDFLÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Acrescenta Novo Campo no Array de Estrutura
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Array com Estrutura do Arquivo
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 NIL
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDFL( aFile )   
Local nFLD  := 0         
Local nFPos := 0
                       
AaDd(aFile[2],Array(SX3->(fCount())+1))
nFPos := Len(aFile[2])

SX3->(dbGoBottom())
SX3->(dbSkip())

For nFLD := 1 To SX3->(fCount())
	aFile[2,nFPos,nFLD] := SX3->(FieldGet(nFLD))
Next                       
aFile[2,nFPos,nFLD] := {}

Return Nil

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao ERMDDIDÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Acrescenta Novo Indice no Array de Estrutura
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Array com Estrutura do Arquivo
 02. Alias
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 NIL
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDID( aFile, cAlias )   
Local nFLD  := 0         
Local nFPos := 0
                       
AaDd(aFile[3],Array(SIX->(fCount())))
nFPos := Len(aFile[3])

SIX->(dbGoBottom())
SIX->(dbSkip())

For nFLD := 1 To SIX->(fCount())
	aFile[3,nFPos,nFLD] := SIX->(FieldGet(nFLD))
Next                        

nFLD 	:= SIX->(FieldPos("ORDEM"))          
If nFPos > 1                  
   	aFile[3,nFPos,nFLD] := Soma1(aFile[3,nFPos-1,nFLD])
Else
	aFile[3,nFPos,nFLD] := "1"
EndIf
             
nFLD 	:= SIX->(FieldPos("INDICE"))          
aFile[3,nFPos,nFLD] := cAlias 

nFLD 	:= SIX->(FieldPos("PROPRI"))          
aFile[3,nFPos,nFLD] := "U" 
Return Nil

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao ERMDDIFÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Define descricao dos Indices
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Array com Estrutura do Arquivo
 02. Campo
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 NIL
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDIF( aFile, cCampo )   
Local nFLD   	:= 0         
Local nFPos  	:= 0
Local nFLDI	 	:= SIX->(FieldPos("CHAVE"))
Local nFLDDBRA	:= SIX->(FieldPos("DESCRICAO"))  
Local nFLDDSPA	:= SIX->(FieldPos("DESCSPA"))  
Local nFLDDENG	:= SIX->(FieldPos("DESCENG"))  
Local cChave 	:= ""                          
Local cDESCBRA  := ""
Local cDESCSPA  := ""
Local cDESCENG  := ""

cChave		:= AllTrim(aFile[3,Len(aFile[3]),nFLDI])
cDESCBRA  	:= AllTrim(aFile[3,Len(aFile[3]),nFLDDBRA])
cDESCSPA  	:= AllTrim(aFile[3,Len(aFile[3]),nFLDDSPA])
cDESCENG  	:= AllTrim(aFile[3,Len(aFile[3]),nFLDDENG])

nFLD 	:= SX3->(FieldPos("X3_CAMPO"))                  
cCampo	:= AllTrim(cCampo)
nFPos 	:= aScan(aFile[2],{|e| AllTrim(e[nFLD]) == cCampo})
If !Empty( nFPos )                           

	nFLD 	:= SX3->(FieldPos("X3_TIPO"))   	
	
	Do Case
		Case aFile[2,nFPos,nFLD] == "D"
			 cChave += (iif(Empty(cChave),"","+") + "DTOS("+cCampo+")")

		Case aFile[2,nFPos,nFLD] == "N"
			 cChave += (iif(Empty(cChave),"","+") + "STR("+cCampo+",")
			 nFLD 	:= SX3->(FieldPos("X3_TAMANHO"))   	
			 cChave += AllTrim(STR(aFile[2,nFPos,nFLD],10,0))+","
			 nFLD 	:= SX3->(FieldPos("X3_DECIMAL"))   				 
			 cChave += AllTrim(STR(aFile[2,nFPos,nFLD],10,0))+")"
			 
		OtherWise
			 cChave += (iif(Empty(cChave),"","+") + cCampo)
			 
	EndCase

	cChave 		:= PADR(cChave,Len(SIX->CHAVE))
	
	If !"_FILIAL"$Upper(cCampo)                         
		nFLD 		:= SX3->(FieldPos("X3_TITULO"))   		
		cDESCBRA  	+= (iif(Empty(cDESCBRA),""," + ") + AllTrim(aFile[2,nFPos,nFLD]))
		nFLD 		:= SX3->(FieldPos("X3_TITSPA"))   		
		cDESCSPA  	+= (iif(Empty(cDESCSPA),""," + ") + AllTrim(aFile[2,nFPos,nFLD]))
		nFLD 		:= SX3->(FieldPos("X3_TITENG"))   		
		cDESCENG  	+= (iif(Empty(cDESCENG),""," + ") + AllTrim(aFile[2,nFPos,nFLD]))

		cDESCBRA  	:= PADR(cDESCBRA,Len(SIX->DESCRICAO))
		cDESCSPA  	:= PADR(cDESCSPA,Len(SIX->DESCSPA))
		cDESCENG  	:= PADR(cDESCENG,Len(SIX->DESCENG))
	
		aFile[3,Len(aFile[3]),nFLDDBRA]	:= cDESCBRA  	
		aFile[3,Len(aFile[3]),nFLDDSPA] := cDESCSPA  	
		aFile[3,Len(aFile[3]),nFLDDENG] := cDESCENG  	
	EndIf    

	nFPos := Len(aFile[3])
	aFile[3,nFPos,nFLDI] := cChave
EndIf
 
Return Nil

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao ERMDDSFLÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Inclui campo Filial
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Alias
 02. Array da Tabela
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 NIL
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDSFL( cAlias, aFile )
SX3->(dbGoTop())
While !"_FILIAL"$SX3->(Upper(X3_CAMPO)) .And. !SX3->(Eof());SX3->(dbSkip());End

If "_FILIAL"$Upper(SX3->X3_CAMPO)
	U_ERMDDSFD( SX3->X3_CAMPO, cAlias, @aFile )
	nFLD := SX3->(FieldPos("X3_PROPRI"))	                         	
	aFile[2,Len(aFile[2]),nFLD]	:= "S"
EndIf

Return Nil

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao ERMDDSFLÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Inclui campo com Base no Dicionario de Dados
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Campo
 02. Alias
 03. Array da Tabela
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 NIL
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDSFD( cField, cAlias, aFile )
Local aArea    := SX3->(GetArea())
Local nFPos	   := Len(aFile[2])
Local cSeq	   := soma1(iif(nFPos == 1,"00",aFile[2,nFPos-1,SX3->(FieldPos("X3_ORDEM"))]))

cField := Upper(PADR(cField,Len(SX3->X3_CAMPO)))
SX3->(dbSetOrder(2))      
If SX3->(dbSeek(cField))  

	For nFLD := 1 To SX3->(fCount())
		aFile[2,nFPos,nFLD] := SX3->(FieldGet(nFLD))
	Next

	nFLD 			:= SX3->(FieldPos("X3_ARQUIVO"))	                         
	aFile[2,nFPos,nFLD]	:= cAlias

	If !"_FILIAL"$cField
		nFLD 			:= SX3->(FieldPos("X3_USADO"))	                         	
		aFile[2,nFPos,nFLD]	:= "€€€€€€€€€€€€€€ "
	
		nFLD 			:= SX3->(FieldPos("X3_RESERV"))	                         	
		aFile[2,nFPos,nFLD]	:= "þÀ"
	EndIf

	nFLD 			:= SX3->(FieldPos("X3_CAMPO"))	                         	
	aFile[2,nFPos,nFLD]	:= PADR(iif(left(cAlias,1) == "S",right(cAlias,2),cAlias) + SUBST(cField,At("_",cField)),Len(SX3->X3_CAMPO))

	nFLD 			:= SX3->(FieldPos("X3_RELACAO"))	                         	
	aFile[2,nFPos,nFLD]:= ""

	nFLD 			:= SX3->(FieldPos("X3_VALID"))	                         	
	aFile[2,nFPos,nFLD]:= ""
	
	nFLD 			:= SX3->(FieldPos("X3_TRIGGER"))	                         	
	aFile[2,nFPos,nFLD]:= ""

	nFLD 			:= SX3->(FieldPos("X3_WHEN"))	                         	
	aFile[2,nFPos,nFLD]:= ""

	nFLD 			:= SX3->(FieldPos("X3_INIBRW"))	                         	
	aFile[2,nFPos,nFLD]:= ""

	nFLD 			:= SX3->(FieldPos("X3_GRPSXG"))	                         	
	aFile[2,nFPos,nFLD]:= ""

	nFLD 			:= SX3->(FieldPos("X3_FOLDER"))	                         	
	aFile[2,nFPos,nFLD]:= ""

	nFLD 			:= SX3->(FieldPos("X3_PYME"))	                         	
	aFile[2,nFPos,nFLD]:= ""

	nFLD 			:= SX3->(FieldPos("X3_PICTVAR"))	                         	
	aFile[2,nFPos,nFLD]:= ""

	nFLD 			:= SX3->(FieldPos("X3_OBRIGAT"))	                         	
	aFile[2,nFPos,nFLD]:= ""

	nFLD 			:= SX3->(FieldPos("X3_PROPRI"))	                         	
	aFile[2,nFPos,nFLD]:= "U"

	nFLD 			:= SX3->(FieldPos("X3_ORDEM"))	                         	
	aFile[2,nFPos,nFLD]:= cSeq

EndIf
RestArea(aArea)
Return Nil

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao xValorÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Retornar Valores para Comparacao
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Valor Qualquer
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Valor Qualquer Tratado
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

Static Function xValor( xValor )
If ValType( xValor ) == "C"			// Tatamento para campo Caracter
   xValor := AllTrim( xValor ) 
EndIf
Return xValor

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao DirOBJÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Funcao especifica para Criar, caso nao existam, as pastas de objetos utilizada pelo recurso
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Nao recebe paramentros
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Esta funcao nao retorna valores ( NIL )
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

Static Function DirOBJ()
Local cMSG := ""

If !lIsDir( "\erm_obj\" )
	MakeDir( "\erm_obj\" )
	cMSG := "ERM Solution (c) " + str(year(date()),4) + "  eMail:erm@ermsolution.com.br / HP:wwww.ermsolution.com.br" + Chr(13)+Chr(10)
	cMSG += replicate("-",80) + Chr(13)+Chr(10)
	cMSG += "Este diretorio esta destinado aos objetos da ERM Solution"  + Chr(13)+Chr(10)
	cMSG += "Nao o remova para garantir o bom funcionamentos dos recursos ERM!" 
	MemoWrite( "\erm_obj\readme.txt", cMSG )
EndIf
       
If !lIsDir( "\erm_obj\dd\" )
	MakeDir( "\erm_obj\dd\" )               
	cMSG := "ERM Solution (c) " + str(year(date()),4) + "  eMail:erm@ermsolution.com.br / HP:wwww.ermsolution.com.br" + Chr(13)+Chr(10)
	cMSG += replicate("-",80) + Chr(13)+Chr(10)
	cMSG += "Este diretorio esta destinado ao controle do Dicionario de Dados"  + Chr(13)+Chr(10)
	cMSG += "Nao o remova para garantir o bom funcionamentos dos recursos ERM!" 
	MemoWrite( "\erm_obj\dd\readme.txt", cMSG )	
EndIf

Return Nil

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao ERMDDJÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Execucao Off-Line
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Nao recebe paramentros
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Esta funcao nao retorna valores ( NIL )
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDJ()
Local aDir 	 := Directory("\erm_obj\dd\*.dd")	// Arquivos/Tabelas a serem atualizadas
Local aBuff	 := {}								// Array Buffer de atualizacao
Local nFile  := 0	
Local cFile  := ""								// Arquivo
Local cBuff  := ""								// Buffer de atualizacao                   
Local cAlias := ""
Local cEmpJB := ""
Local cFilJB := ""
Local cEnvJB := ""

Private _ERMDDFLAG := .T.

For nFile := 1 To Len( aDir )
	cFile := AllTrim( Upper( aDir[nFile][1] ) )	// Arquivo
	cBuff := MemoRead( "\erm_obj\dd\" + cFile )	// Buffer
	aBuff := Split( cBuff, "," )				// Array do Buffer
	cAlias := aBuff[1]							// Alias
	cEmpJB := aBuff[2]							// Empresa
	cFilJB := aBuff[3]							// Filial
	cEnvJB := aBuff[4]							// Ambiente
	
	RPCSETType(3)                  						// Definie Para Varios Ambientes
	PREPARE ENVIRONMENT	EMPRESA 	cEmpJB 		;		// Empresa 
						FILIAL 		cFilJB 		;		// Filial
						FUNNAME 	"ERMJOBDD" 			// Programa

	If ExistBlock("DD"+cAlias,.F.,.F.) 					// Verifica se exista Estrutura Definida                     
	
	//Ú´Notifica o Server da ExecucaoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   ConOut("")		               					
	   ConOut(PADC("|ERM Solution|",60,"-"))			
	   
	   #IFDEF SPANISH
			ConOut("Table : " + cAlias + " - " + Posicione("SX2",1,cAlias,"X2_NOMESPA"))	   		
	   #ELSE
			#IFDEF ENGLISH
			   ConOut("Table : " + cAlias + " - " + Posicione("SX2",1,cAlias,"X2_NOMEENG"))	   			
			#ELSE
			   ConOut("Table : " + cAlias + " - " + Posicione("SX2",1,cAlias,"X2_NOME"))	   			
			#ENDIF
	   #ENDIF
	   
	   ConOut(Replicate("-",60))		   
	   ConOut("")		               	   	                      
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Notifica o Server da ExecucaoÃ	
		   
	   ExecBlock("DD"+cAlias,.F.,.F.)		// Executa Atualizacao
	   
	EndIf
	RESET ENVIRONMENT 
Next            
Return .T.                  
                                             
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao SplitÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Funcao especifica para separa string
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Recebe um conjunto de instrucoes e o delimitador
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Retorna um Array[Linhas] com uma linha para cada elemento
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

Static Function Split( 	xLine	,	; 	// Linha
						xSep 	)		// Separador

Local aLine := {}                                  

xLine += xSep

While At(xSep, xLine) > 0
	
	Aadd(aLine,Left(xLine,At(xSep, xLine)-1))  
	xLine := Subst(xLine,At(xSep, xLine)+len(xSep))  
	
End

Return aLine

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

	
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao ERMDDFDÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Acrescenta Novo Folder no Array de Estrutura
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Array com Estrutura do Arquivo
 02. Alias
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 NIL
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDFD( aFile, cAlias )   
Local nFLD  := 0         
Local nFPos := 0
                       
AaDd(aFile[4],Array(SXA->(fCount())))
nFPos := Len(aFile[4])

SXA->(dbGoBottom())
SXA->(dbSkip())

For nFLD := 1 To SXA->(fCount())
	aFile[4,nFPos,nFLD] := SXA->(FieldGet(nFLD))
Next                        

nFLD 	:= SXA->(FieldPos("XA_ORDEM"))          
If nFPos > 1                  
   	aFile[4,nFPos,nFLD] := Soma1(aFile[4,nFPos-1,nFLD])
Else
	aFile[4,nFPos,nFLD] := "1"
EndIf
             
nFLD 	:= SXA->(FieldPos("XA_ALIAS"))          
aFile[4,nFPos,nFLD] := cAlias 

nFLD 	:= SXA->(FieldPos("XA_PROPRI"))          
aFile[4,nFPos,nFLD] := "U" 
Return Nil

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao ERMDDTGÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Acrescenta Novo Folder no Array de Estrutura
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Array com Estrutura do Arquivo
 02. Alias
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 NIL
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDTG( aFile )   
Local cField	:= aFile[2,len(aFile[2]),SX3->(FieldPos("X3_CAMPO"))]                       
Local nFLD  	:= 0                                                 
Local nFPos 	:= 0
                                                                                            
aFile[2,len(aFile[2]),SX3->(FieldPos("X3_TRIGGER"))] := "S"
AaDd(aFile[2,len(aFile[2]),SX3->(fCount())+1],Array(SX7->(fCount())))
nFPos := Len(aFile[2,len(aFile[2]),SX3->(fCount())+1])

SX7->(dbGoBottom())
SX7->(dbSkip())

For nFLD := 1 To SX7->(fCount())
	aFile[2,len(aFile[2]),SX3->(fCount())+1,nFPos,nFLD] := SX7->(FieldGet(nFLD))
Next                        

nFLD 	:= SX7->(FieldPos("X7_SEQUENC"))          
If nFPos > 1                  
   	aFile[2,len(aFile[2]),SX3->(fCount())+1,nFPos,nFLD] := Soma1(aFile[2,len(aFile[2]),SX3->(fCount())+1,nFPos-1,nFLD])
Else                                                 
	aFile[2,len(aFile[2]),SX3->(fCount())+1,nFPos,nFLD] := StrZero(1,Len(SX7->X7_SEQUENC))
EndIf
             
nFLD 	:= SX7->(FieldPos("X7_CAMPO"))          
aFile[2,len(aFile[2]),SX3->(fCount())+1,nFPos,nFLD]  := cField 

nFLD 	:= SX7->(FieldPos("X7_PROPRI"))          
aFile[2,len(aFile[2]),SX3->(fCount())+1,nFPos,nFLD]  := "U" 
Return Nil

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao ERMDDXBÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 Acrescenta Nova Consulta no Array de Estrutura
 
´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 01. Array com Estrutura do Arquivo
 02. Alias
 03. Tipo
 04. Alias do SXB ( Siga da Consulta )
 05. Numero do Item
 06. Numero da Coluna
 07. Campo Auxiliar ( Qualquer Valor )
 
´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

 NIL
                                                                                                                                
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/                                                                                                                              

User Function ERMDDXB( aFile, cAlias, cTipo, cSXB, cItem, cCol, cAux )   
Local nFLD  := 0         
Local nFPos := 0
Local i		:= 0
                       
AaDd(aFile[5],Array(SXB->(fCount())))
nFPos := Len(aFile[5])

SXB->(dbGoBottom())
SXB->(dbSkip())

//Ú´Registro em BrancoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	For nFLD := 1 To SXB->(fCount())
		aFile[5,nFPos,nFLD] := SXB->(FieldGet(nFLD))
	Next                        
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Registro em BrancoÃ

//Ú´Define Estrutura da ConsultaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	nFLD 	:= SXB->(FieldPos("XB_ALIAS"))          
	aFile[5,nFPos,nFLD] := PADR(cSXB,Len(SXB->XB_ALIAS))	// Alias da Consulta Padrao
	
	Do Case 
	
	//´Cabecalho da ConsultaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   Case cTipo == "1"
			nFLD 	:= SXB->(FieldPos("XB_TIPO"))          
			aFile[5,nFPos,nFLD] := "1"
			
			nFLD 	:= SXB->(FieldPos("XB_SEQ"))          
			aFile[5,nFPos,nFLD] := "01"
			
			nFLD 	:= SXB->(FieldPos("XB_COLUNA"))          
			aFile[5,nFPos,nFLD] := "DB"
			
			nFLD 	:= SXB->(FieldPos("XB_CONTEM"))          
			aFile[5,nFPos,nFLD] := cAlias
	
			nFLD 	:= SXB->(FieldPos("XB_DESCRI"))          
			aFile[5,nFPos,nFLD] := aFile[1,SX2->(FieldPos("X2_NOME"))]
	
			nFLD 	:= SXB->(FieldPos("XB_DESCSPA"))          
			aFile[5,nFPos,nFLD] := aFile[1,SX2->(FieldPos("X2_NOMESPA"))]
	
			nFLD 	:= SXB->(FieldPos("XB_DESCENG"))          
			aFile[5,nFPos,nFLD] := aFile[1,SX2->(FieldPos("X2_NOMEENG"))]

	//´Habilita Funcao Incluir na Consulta PadraoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   Case cTipo == "2"
			nFLD 	:= SXB->(FieldPos("XB_TIPO"))          
			aFile[5,nFPos,nFLD] := "3"
			
			nFLD 	:= SXB->(FieldPos("XB_SEQ"))          
			aFile[5,nFPos,nFLD] := "01"
			
			nFLD 	:= SXB->(FieldPos("XB_COLUNA"))          
			aFile[5,nFPos,nFLD] := "01"
			
			nFLD 	:= SXB->(FieldPos("XB_CONTEM"))          
			aFile[5,nFPos,nFLD] := "01"
	
			nFLD 	:= SXB->(FieldPos("XB_DESCRI"))          
			aFile[5,nFPos,nFLD] := PADR("Cadastra Novo",Len(SXB->XB_DESCRI))
	
			nFLD 	:= SXB->(FieldPos("XB_DESCSPA"))          
			aFile[5,nFPos,nFLD] := PADR("Incluye Nuevo",Len(SXB->XB_DESCSPA))
	
			nFLD 	:= SXB->(FieldPos("XB_DESCENG"))          
			aFile[5,nFPos,nFLD] := PADR("Add New",Len(SXB->XB_DESCENG))

	//´Indice da ConsultaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   Case cTipo == "3"
			nFLD 	:= SXB->(FieldPos("XB_TIPO"))          
			aFile[5,nFPos,nFLD] := "2"
			
			nFLD 	:= SXB->(FieldPos("XB_SEQ"))          
			aFile[5,nFPos,nFLD] := cItem
			
			nFLD 	:= SXB->(FieldPos("XB_COLUNA"))          
			aFile[5,nFPos,nFLD] := Right("00"+AllTrim(cAux),2)
	
			nFLD 	:= SIX->(FieldPos("ORDEM"))		
			i := aScan(aFile[3],{|e| AllTrim(e[nFLD]) == cAux}) 	// Posiciona o registro no indice especificado
			
			If !Empty(i)
			
			//´Descricao Default dos CamposÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ			
				nFLD 	:= SXB->(FieldPos("XB_DESCRI"))          
				aFile[5,nFPos,nFLD] := PADR(aFile[3,i,SIX->(FieldPos("DESCRICAO"))],Len(SXB->XB_DESCRI))
		
				nFLD 	:= SXB->(FieldPos("XB_DESCSPA"))          
				aFile[5,nFPos,nFLD] := PADR(aFile[3,i,SIX->(FieldPos("DESCSPA"))],Len(SXB->XB_DESCSPA))
		
				nFLD 	:= SXB->(FieldPos("XB_DESCENG"))          
				aFile[5,nFPos,nFLD] := PADR(aFile[3,i,SIX->(FieldPos("DESCENG"))],Len(SXB->XB_DESCENG))
				
			EndIf
	
	//´Campos da ConsultaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   Case cTipo == "4"
			nFLD 	:= SXB->(FieldPos("XB_TIPO"))          
			aFile[5,nFPos,nFLD] := "4"
			
			nFLD 	:= SXB->(FieldPos("XB_SEQ"))          
			aFile[5,nFPos,nFLD] := cItem
			
			nFLD 	:= SXB->(FieldPos("XB_COLUNA"))          
			aFile[5,nFPos,nFLD] := cCol
	
			nFLD 	:= SX3->(FieldPos("X3_CAMPO"))
			cAux	:= AllTrim(Upper(PADR(cAux,Len(SX3->X3_CAMPO))))
			i := aScan(aFile[2],{|e| AllTrim(e[nFLD]) == cAux})  		// Posiciona o registro no campo especificado
	
			nFLD 	:= SXB->(FieldPos("XB_CONTEM"))          
			aFile[5,nFPos,nFLD] := PADR(cAux,Len(SXB->XB_CONTEM))
	
			If !Empty(i)	
			
			//´Descricao Default dos CamposÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				nFLD 	:= SXB->(FieldPos("XB_DESCRI"))          
				aFile[5,nFPos,nFLD] := PADR(aFile[2,i,SX3->(FieldPos("X3_TITULO"))],Len(SXB->XB_DESCRI))
		
				nFLD 	:= SXB->(FieldPos("XB_DESCSPA"))          
				aFile[5,nFPos,nFLD] := PADR(aFile[2,i,SX3->(FieldPos("X3_TITSPA"))],Len(SXB->XB_DESCSPA))
		
				nFLD 	:= SXB->(FieldPos("XB_DESCENG"))          
				aFile[5,nFPos,nFLD] := PADR(aFile[2,i,SX3->(FieldPos("X3_TITENG"))],Len(SXB->XB_DESCENG))
				
			EndIf

	//´Retorno da ConsultaÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   Case cTipo == "5"
			nFLD 	:= SXB->(FieldPos("XB_TIPO"))          
			aFile[5,nFPos,nFLD] := "5"
			
			nFLD 	:= SXB->(FieldPos("XB_SEQ"))          
			aFile[5,nFPos,nFLD] := cItem
	
			nFLD 	:= SXB->(FieldPos("XB_CONTEM"))          
			aFile[5,nFPos,nFLD] := PADR(cAux,Len(SXB->XB_CONTEM))
			
	EndCase
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Define Estrutura da ConsultaÃ        

Return Nil

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß