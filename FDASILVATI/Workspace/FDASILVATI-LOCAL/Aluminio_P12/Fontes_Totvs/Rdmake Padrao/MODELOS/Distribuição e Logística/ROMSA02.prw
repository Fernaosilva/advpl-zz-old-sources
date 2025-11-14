#INCLUDE "protheus.ch"

//------------------------------------------------------------------------------------------------------------------
// Rotina utilizada na integração WMS Logix X ERP Prothus
//	A rotina serve para dar uma 'carga' na tabela de De/Para de códigos, pois alguns clientes
//	tem a base de dados já compatibilizada nas 2 pontas da integração
//
//	É gerado um .txt para o WMS Logix com os respectivos códigos
//	Quando o logix gerar um .txt com os códigos é possivel importa-los
//
//------------------------------------------------------------------------------------------------------------------

User Function ROMSA02()   
Local oButton1
Local oButton2
Local oGroup1
Local oRadMenu1
Local nRadMenu1 := 1
Static oDlg

  DEFINE MSDIALOG oDlg TITLE "Importa/Exporta TXT " FROM 000, 000  TO 170, 300 COLORS 0, 16777215 PIXEL

    @ 006, 007 GROUP oGroup1 TO 076, 132 PROMPT "Importa/Exporta TXT - De/Para de códigos" OF oDlg COLOR 0, 16777215 PIXEL
    @ 013, 009 RADIO oRadMenu1 VAR nRadMenu1 ITEMS "Importação","Exportação" SIZE 051, 022 OF oGroup1 COLOR 0, 16777215 PIXEL
    @ 054, 084 BUTTON oButton1 PROMPT "Sair" SIZE 037, 012 OF oGroup1 ACTION {|| oDlg:End() } PIXEL
    @ 054, 043 BUTTON oButton2 PROMPT "Processar" SIZE 037, 012 OF oGroup1 ACTION {|| Iif(nRadMenu1==1,ImportTxt(),ExportTxt() )   }PIXEL

  ACTIVATE MSDIALOG oDlg CENTERED

Return .T.    

//------------------------------------------------------------------------------------------------------------------
//
//------------------------------------------------------------------------------------------------------------------

Static Function ImportTxt()   

Local cCaminho  := LogEnvTxt( 'X' )
Local cEntity   := Space(20)           
Local cMarca    := Space(20)              
Local cAlias    := Space(3)          
local cCampo	 := Space(10) 

Static oDlgImport

//-----------------------------------------

oDlgImport := TDialog():New( 10, 10, 250, 600, "Importação de TXT",,,,,,,,, .T.,,,,, )

oDlgImport:lCentered := .T.

//-----------------------------------------

oSayCaminho  :=      TSay():New( 009, 005, { || "Caminho / Pasta"   }, oDlgImport,,,,,,.T.,,, 40, 20 )
oSayMarca    :=      TSay():New( 025, 005, { || "Marca"             }, oDlgImport,,,,,,.T.,,, 40, 20 )
oSayAlias    :=      TSay():New( 041, 005, { || "Tabela"            }, oDlgImport,,,,,,.T.,,, 40, 20 )
oSayCampo    :=      TSay():New( 057, 005, { || "Campo"             }, oDlgImport,,,,,,.T.,,, 40, 20 )

oGetCaminho  :=      TGet():New( 007, 050, bSetGet( cCaminho  ), oDlgImport, 200, 009, "@!",,,,,,,.T.,,, { || .T. },,,,,,,,,,,)
oGetMarca    :=      TGet():New( 023, 050, bSetGet( cMarca    ), oDlgImport, 050, 009, "@!",,,,,,,.T.,,, { || .T. },,,,,,,,,,,)
oGetAlias    :=      TGet():New( 039, 050, bSetGet( cAlias    ), oDlgImport, 050, 009, "@!",,,,,,,.T.,,, { || .T. },,,,,,,,,,,)
oGetCampo    :=      TGet():New( 055, 050, bSetGet( cCampo    ), oDlgImport, 050, 009, "@!",,,,,,,.T.,,, { || .T. },,,,,,,,,,,)

//-----------------------------------------

oBtnLocal  := TButton():New( 007, 255, "Localizar"  , oDlgImport, { || cCaminho := BscArqTXT( cCaminho ) }, 35, 12,,, .t., .T.,, "Pesquisar caminho do arquivo TXT",, { || .T. },, )

oBtnEnviar := TButton():New( 071, 215, "Enviar Arq.", oDlgImport, { || Processa( { || EnvArqTxt( cCaminho, cMarca, cAlias,cCampo ) } ) }, 35, 12,,, .t., .T.,, "Envio do arquivo TXT"            ,, { || .T. },, )
oBtnSair   := TButton():New( 071, 255, "Sair"       , oDlgImport, { || oDlgImport:End()  }, 35, 12,,, .t., .T.,, "Sair"  ,, { || .T. },, )
                                                     
oDlgImport:Activate()


Return .T.

//------------------------------------------------------------------------------------------------------------------
//
//------------------------------------------------------------------------------------------------------------------

Static Function ExportTxt()

Local oButton1
Local oButton2
Local oGroup1
Local oRadMenu1
Local nRadMenu1 := 1
Local oRadMenu2
Local nRadMenu2 := 1
Local cCaminho  := ""
Static oDlgExport

  DEFINE MSDIALOG oDlgExport TITLE "Exporta arquivo txt" FROM 000, 000  TO 300, 500 COLORS 0, 16777215 PIXEL

    @ 044, 011 GROUP oGroup1 TO 130, 243 PROMPT "Escolha a tabela" OF oDlgExport COLOR 0, 16777215 PIXEL
    @ 051, 015 RADIO oRadMenu2 VAR nRadMenu2 ITEMS "SA1 - Cliente","SA2 - Fornecedor","SA4 - Transportadora","SB1 - Produto" SIZE 074, 043 OF oGroup1 COLOR 0, 16777215 PIXEL
    @ 115, 177 BUTTON oButton1 PROMPT "Sair" SIZE 037, 012 OF oGroup1 ACTION {|| oDlgExport:End() } PIXEL
    @ 115, 135 BUTTON oButton2 PROMPT "Processar" SIZE 037, 012 OF oGroup1 ACTION { || Processa( { || GerTxt(nRadMenu2,cCaminho) }  ) }PIXEL
    @ 020, 061 MSGET oGet1 VAR cCaminho SIZE 159, 010 OF oGroup1 COLORS 0, 16777215 PIXEL
    @ 033, 181 BUTTON oButton3 PROMPT "Localizar" SIZE 037, 012 OF oGroup1 ACTION { || cCaminho := CGETFILE("/","Escolha o caminho", ,"C:/" ,.T., GETF_RETDIRECTORY ) } PIXEL
    @ 020, 017 SAY oSay1 PROMPT "Caminho / Pasta:" SIZE 052, 008 OF oDlgExport COLORS 0, 16777215 PIXEL
    
  ACTIVATE MSDIALOG oDlgExport CENTERED

Return .T.


//------------------------------------------------------------------------------------------------------------------
//
//------------------------------------------------------------------------------------------------------------------
Static Function EnvArqTxt( cCaminho,  cMarca , cAlias, cCampo ) 
Local cTxt := ""

If File( cCaminho )

	LogEnvTxt( 'Z',  cCaminho , cMarca , cAlias )

	FT_FUSE(cCaminho)
	
	FT_FGOTOP()

	While !FT_FEOF()
		cTxt += FT_FREADLN()	
		FT_FSKIP()
	End
	FT_FUSE()

	ProcTxt(cTxt,  cMarca, cAlias, cCampo)

EndIf

Return .t.

//------------------------------------------------------------------------------------------------------------------
//
//------------------------------------------------------------------------------------------------------------------
Static Function LogEnvTxt(cTipo,cTxt,  cMarca , cAlias)

Local cRet := Space( 200 )
Local nArq
Local nAt  
Local cString := ""

If cTipo $ 'X'

	If File( '\logenv.txt' )

		FT_FUSE( '\logenv.txt' )
	
		FT_FGOTOP()

		While !FT_FEOF()
			cRet += FT_FREADLN()
			FT_FSKIP()
		End
		FT_FUSE()

		If cTipo == 'X'
         cString := 'TXT: '
			nAt := At( cString , cRet )
	
			If nAt > 0
				cRet := SubStr( cRet, ( nAt + Len(cString) ), 100 )
			Else
				cRet := ''	
			EndIf		
		EndIf
	EndIf
Else

	nArq := FCREATE( '\logenv.txt' )

	FSEEK( nArq, 0, 2 )

	cRet := 'TXT: '   + Padr( cTxt,   200 ) + Chr( 10 ) + Chr( 13 )

	FWRITE( nArq, cRet )

   FCLOSE( nArq )

EndIf

Return cRet
//------------------------------------------------------------------------------------------------------------------
//
//------------------------------------------------------------------------------------------------------------------

Static Function BscArqTXT(cDirIni)

Local cArq     := PADR( "*.TXT", 27 ) + "|*.TXT"
Local cTitulo  := "Seleção de Arquivo contendo códigos"

Default cDirIni := "\"

cPath := CGETFILE( cArq, cTitulo, 0, cDirIni, .F. )

Return cPath  

//------------------------------------------------------------------------------------------------------------------
//
//------------------------------------------------------------------------------------------------------------------

Static Function ProcTxt( cTxt ,  cMarca, cAlias, cCampo)
Local aAreaSX2 := SX2->( GetArea() ) 

SX2->( dbSetOrder(1) )
If SX2->( dbSeek(cAlias) ) 
	XXFGrv( cTxt, cMarca, cAlias, cCampo)
EndIf

RestArea( aAreaSX2 )  
Return .T. 


//------------------------------------------------------------------------------------------------------------------
// Função criada para gravação do De/Para
//	O critério a ser utilizado deve ser definido aqui
//------------------------------------------------------------------------------------------------------------------

Static Function XXFGrv( cTxt, cMarca, cAlias, cCampo )
Local cValInt		:= ""
Local cValExt 		:= "" 
Local cCGC			:= "" 
Local cDesc			:= ""
Local cAliasQry 	:= ""
Local cQuery  	   := ""
Local cInscr		:= ""
Local aTxt	 		:= {}
Local nCount		:= 0 
Local nAt			:= 0 
Local nRat			:= 0

cAlias := AllTrim(cAlias)

If FindFunction("CFGA070Mnt")
  
	If cAlias == 'SB1' 
	  	// Considera o arquivo de importação com a seguinte estrututa código externo
		aTxt := StrToKArr(cTxt,';')	   
	  	SB1->( dbSetOrder(1) )		
		
		For nCount := 1 To Len(aTxt)
		
		cValExt := PadR( aTxt[nCount],TamSX3("B1_COD")[1] ) 
		
		#IFDEF TOP
		  
			cAliasQry := GetNextAlias() 

			//nAt 	:= At('|',aTxt[nCount])		
			
			//cValExt 	:= SubStr(aTxt[nCount],1,nAt-1)
 	  		//cDesc		:= SubStr(aTxt[nCount],nAt+1, Len(aTxt[nCount]) - nAt )
			
			cQuery := " SELECT B1_COD, B1_DESC "
			cQuery += " FROM " + RetSQLName("SB1") + " SB1 "
			cQuery += " WHERE B1_FILIAL = '" + xFilial("SB1") + "' " 
			cQuery += " AND B1_COD = '" + cValExt  + "' "
			/*If !Empty(cDesc) 
				cQuery += " AND B1_DESC = '" + cDesc + "' "  
			EndIF */                 
			cQuery += " AND D_E_L_E_T_   = ' ' "   
			
			cQuery := ChangeQuery(cQuery)
 			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry) 
 			
 			If !Empty((cAliasQry)->B1_COD) 
 			
 	 			cValInt := (cAliasQry)->B1_COD	  	
	  	  		// Efetua a gravação do De/para na tabela XXF
	  	  		CFGA070Mnt( cMarca, cAlias, cCampo, cValExt, cValInt ) 
	  	  		 		
 			EndIF 
		  	
		  	(cAliasQry)->( DBCloseArea() )
		  	
	   #ELSE	   	
	  		
	  		If SB1->( dbSeek( xFilial("SB1") + cValExt ) )
	  				  		
		  		cValInt := cValExt	  	
	  	  		// Efetua a gravação do De/para na tabela XXF
	  	  		CFGA070Mnt( cMarca, cAlias, cCampo, cValExt, cValInt )  
	  	  	EndIf	 
	  	  	 	
	 	#ENDIF 
	 	
	 	Next nCount
	ElseIf cAlias == 'SA1'  
	
	 	// Considera o arquivo de importação com a seguinte estrututa código externo|CNPJ ou CPF |Incricao Estadual 	
	 	aTxt := StrToKArr(cTxt,';')
	 	
 		// A1_FILIAL+A1_CGC
	 	SA1->( dbSetOrder(3) )
	 	For nCount := 1 To Len(aTxt)
	 	
		 	nAt 	:= At('|',aTxt[nCount]) 
		 	nRat  := Rat('|',aTxt[nCount])  
		 	
			cValExt 	:= SubStr(aTxt[nCount],1,nAt-1)
			cCGC 		:= PadR(SubStr(aTxt[nCount],nAt+1, (nRat - 1 )- nAt ),TamSX3("A1_CGC")[1])
		 	cInscr	:= PadR(SubStr(aTxt[nCount],nRat+1,Len(aTxt[nCount]) - nRat ),TamSX3("A1_INSCR")[1]) 
		 	
		 	If !Empty(cCGC) .Or. !Empty(cInscr)
		 	
		 	#IFDEF TOP  
		 	
			 	cAliasQry := GetNextAlias() 	
			 	
			 	cQuery := " SELECT A1_COD, A1_LOJA "
			 	cQuery += " FROM " + RetSQLName("SA1") + " SA1 "
			 	cQuery += " WHERE A1_FILIAL 	= '" + xFilial("SA1") + "' "  	
			 	cQuery += " AND   A1_CGC 		= '" + cCGC   + "' "  	
			 	cQuery += " AND   A1_INSCR 	= '" + cInscr + "' "	
			 	cQuery += " AND 	D_E_L_E_T_  = ' ' "  
			 	
			 	cQuery := ChangeQuery(cQuery)
		 		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry) 
	         
	         If !Empty((cAliasQry)->A1_COD)
	         	
	         	cValInt := (cAliasQry)->A1_COD + (cAliasQry)->A1_LOJA  
	         	
	         	// Efetua a gravação do De/para na tabela XXF
			  	  	CFGA070Mnt( cMarca, cAlias, cCampo, cValExt, cValInt ) 
			  	  	
	         EndIf
				cCGC 		:= ""
	         cInscr 	:= ""  
	          
				(cAliasQry)->( DBCloseArea() ) 
				
		  			 
	  		#ELSE    
	  		
		 		If SA1->( dbSeek(xFilial("SA1") + cCGC) )
		 			cValInt := SA1->(A1_COD + A1_LOJA)
		 			
		 			// Efetua a gravação do De/para na tabela XXF
		  	  		CFGA070Mnt( cMarca, cAlias, cCampo, cValExt, cValInt )  	 			
		 			 	
		 		EndIf		
		  		cCGC := ""	  		
	  			
	  		#ENDIF
	  		 
	  		EndIf	  		
	  	Next nCount 	
	  			
	ElseIf cAlias == 'SA2' 
	  
		// Considera o arquivo de importação com a seguinte estrututa código externo|CNPJ ou CPF |Incricao Estadual 	
 		aTxt := StrToKArr(cTxt,';')
 		
	 	// A2_FILIAL+A2_CGC
	 	SA2->( dbSetOrder(3) )
	 	For nCount := 1 To Len(aTxt) 
	 		nAt 	:= At('|',aTxt[nCount])
		   nRat	:= Rat('|',aTxt[nCount])    
		 	   
		   cValExt 	:= SubStr(aTxt[nCount],1,nAt-1)
		   cCGC 		:= PadR(SubStr(aTxt[nCount],nAt+1, ( nRAt -1 )- nAt ),TamSX3("A2_CGC")[1])
		   cInscr	:= PadR(SubStr(aTxt[nCount],nRAt+1, Len(aTxt[nCount] ) - nRAt ), TamSX3("A2_INSCR")[1])    
		   
		   If !Empty(cCGC) .Or. !Empty(cInscr)
		   
	 		#IFDEF TOP
	 			
	 			cAliasQry := GetNextAlias()
	 			
	 			cQuery := " SELECT A2_COD, A2_LOJA "
	 			cQuery += " FROM "  + RetSQLName("SA2") + " SA2 "
	 			cQuery += " WHERE A2_FILIAL = '" + xFilial("SA2") + "' " 
	 			cQuery += " AND A2_CGC		 = '" + cCGC 	+ "' " 
	 			cQuery += " AND A2_INSCR 	 = '" + cInscr + "' "
	 			cQuery += " AND D_E_L_E_T_  = ' ' "    
	 			
	 			cQuery := ChangeQuery(cQuery) 
	 			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry) 
	 			 			
	 			If !Empty( (cAliasQry)->A2_COD )    
	 			
	 		   	cValInt := (cAliasQry)->A2_COD + (cAliasQry)->A2_LOJA                               
	 		      
	 		   	// Efetua a gravação do De/para na tabela XXF
		  	  		CFGA070Mnt( cMarca, cAlias, cCampo, cValExt, cValInt ) 
		  	  			 		   
	 			EndIf 
	 			
	 			cCGC 		:= ""
	 			cInscr   := ""
	 			
	 			(cAliasQry)->( DBCloseArea() )
	 			dbSelectArea('SA2') 

	 		#ELSE 	   

		 		If SA2->( dbSeek(xFilial("SA2") + cCGC) ) 
		 		
		 			cValInt := SA2->(A2_COD + A2_LOJA)
		 			
		 			// Efetua a gravação do De/para na tabela XXF
		  	  		CFGA070Mnt( cMarca, cAlias, cCampo, cValExt, cValInt )  	 			
		 			 	
		 		EndIf		
		  		cCGC := "" 
		  			 
	  		#ENDIF
	  		
	  		EndIf
	  			
	 	Next nCount
	
	ElseIf cAlias == 'SA4'
		// Considera o arquivo de importação com a seguinte estrututa código externo|CNPJ ou CPF |Incricao Estadual 	
 		aTxt := StrToKArr(cTxt,';')
		
		// A4_FILIAL + A4_CGC
		SA4->( dBSetOrder(3) )  
		
		For nCount := 1 To Len(aTxt)
		
			nAt 	:= At('|',aTxt[nCount])
		   nRat	:= Rat('|',aTxt[nCount])    
		 	   
		   cValExt 	:= SubStr(aTxt[nCount],1,nAt-1)
		   cCGC 		:= PadR(SubStr(aTxt[nCount],nAt+1, (nRAt - 1 ) - nAt ) , TamSX3("A4_CGC")[1])
		   cInscr	:= PadR(SubStr(aTxt[nCount],nRAt+1, Len(aTxt[nCount] ) - nRAt ), TamSX3("A4_INSEST")[1])   
		   
		   If !Empty(cCGC) .Or. !Empty(cInscr)
		   
		   #IFDEF TOP

		   	cAliasQry := GetNextAlias()
		   	
		   	cQuery := " SELECT A4_COD " 
		   	cQuery += " FROM " + RetSQLName("SA4") + " SA4 " 
		   	cQuery += " WHERE A4_FILIAL 	= '" + xFilial("SA4") + "' "
		   	cQuery += " AND A4_CGC 			= '" + cCGC + "' " 
		   	cQuery += " AND A4_INSEST 		= '" + cInscr + "' "
		   	cQuery += " AND D_E_L_E_T_    = ' ' "    
		   	
		   	cQuery := ChangeQuery(cQuery) 
	 			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry) 
		   	
		   	If !Empty( (cAliasQry)->A4_COD ) 
		   		cValInt := (cAliasQry)->A4_COD 
		   		
		   		// Efetua a gravação do De/para na tabela XXF
		  	  		CFGA070Mnt( cMarca, cAlias, cCampo, cValExt, cValInt ) 
		   		
		   	EndIf
		   	cCGC 		:= ""
	 			cInscr   := ""
	 			
		   	(cAliasQry)->( DBCloseArea() ) 	
		   #ELSE
		   	 
		   	If SA4->( dbSeek( xFilial("SA4") + cCGC ) ) 
		   		
		   		cValInt := SA4->A4_COD
		   		
		   		// Efetua a gravação do De/para na tabela XXF
		  	  		CFGA070Mnt( cMarca, cAlias, cCampo, cValExt, cValInt )
		   	EndIf   
		   	  
		   	cCGC := ""   
		   
		   #ENDIF 
		   
			EndIf
			 	  		
		Next nCount
	
	EndIf 

EndIf

Return .T.  

//------------------------------------------------------------------------------------------------------------------
// 
//
//------------------------------------------------------------------------------------------------------------------
    
Static Function GerTxt( nRadio, cCaminho )
Local cTxt 		:= ""
Local cQuery   := ""
Local cAliasQry:= ""
Local cNomeArq	:= ""
Local nCount	:= 0 
Local nHandle	:= 0  

Default cCaminho := ""

#IFDEF TOP
   
   If nRadio == 1
	   
		cNomeArq		:= "CUSTOMER" + xFilial("SA1") + "_"
		cAliasQry 	:= GetNextAlias()
		
		cQuery := " SELECT A1_COD, A1_LOJA, A1_CGC , A1_INSCR " 
		cQuery += " FROM "  + RetSQLName("SA1") + " SA1 " 
		cQuery += " WHERE A1_FILIAL = '" + xFilial("SA1") + "' " 
		cQuery += " AND  D_E_L_E_T_  = ' ' " 
	   
		cQuery := ChangeQuery(cQuery) 
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry) 
	   
		While (cAliasQry)->( !Eof() )
		
			cTxt += (cAliasQry)->A1_COD + (cAliasQry)->A1_LOJA + "|" + (cAliasQry)->A1_CGC + "|" + (cAliasQry)->A1_INSCR + "|" + CRLF
			(cAliasQry)->( dbSkip() )			
		
		EndDo
		
		(cAliasQry)->( DBCloseArea() ) 	   
		
	ElseIf nRadio == 2  
	   
		cNomeArq  := "VENDOR" + xFilial("SA2") + "_"
  		cAliasQry := GetNextAlias()
		
		cQuery := " SELECT A2_COD, A2_LOJA, A2_CGC , A2_INSCR " 
		cQuery += " FROM "  + RetSQLName("SA2") + " SA2 " 
		cQuery += " WHERE A2_FILIAL = '" + xFilial("SA2") + "' " 
		cQuery += " AND D_E_L_E_T_  = ' ' " 
	   
		cQuery := ChangeQuery(cQuery) 
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry) 
	   
		While (cAliasQry)->( !Eof() )
		
			cTxt += (cAliasQry)->A2_COD + (cAliasQry)->A2_LOJA + "|" + (cAliasQry)->A2_CGC + "|" + (cAliasQry)->A2_INSCR + "|"+ CRLF
			(cAliasQry)->( dbSkip() )			
		
		EndDo
		
		(cAliasQry)->( DBCloseArea() ) 		
	
	ElseIf nRadio == 3
	                   
	 	cNomeArq  := "CARRIER" + xFilial("SA4")+"_"
		cAliasQry := GetNextAlias()
		
		cQuery := " SELECT A4_COD, A4_CGC , A4_INSEST " 
		cQuery += " FROM "  + RetSQLName("SA4") + " SA4 " 
		cQuery += " WHERE A4_FILIAL = '" + xFilial("SA4") + "' " 
		cQuery += " AND D_E_L_E_T_  = ' ' " 
	   
		cQuery := ChangeQuery(cQuery) 
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry) 
	   
		While (cAliasQry)->( !Eof() )
		
			cTxt += (cAliasQry)->A4_COD + "|" + (cAliasQry)->A4_CGC + "|" + (cAliasQry)->A4_INSEST + "|"+ CRLF
			(cAliasQry)->( dbSkip() )			
		
		EndDo
		
		(cAliasQry)->( DBCloseArea() ) 	
	
	ElseIf nRadio == 4
	   
	   cNomeArq	 := "ITEM" + xFilial("SB1") + "_"
		cAliasQry := GetNextAlias()
		
		cQuery := " SELECT B1_COD " 
		cQuery += " FROM "  + RetSQLName("SB1") + " SB1 " 
		cQuery += " WHERE B1_FILIAL = '" + xFilial("SB1") + "' " 
		cQuery += " AND D_E_L_E_T_  = ' ' " 
	   
		cQuery := ChangeQuery(cQuery) 
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry) 
	   
		While (cAliasQry)->( !Eof() )
		
			cTxt += (cAliasQry)->B1_COD + "|" + CRLF
			(cAliasQry)->( dbSkip() )			
		
		EndDo
		
		(cAliasQry)->( DBCloseArea() ) 
	
	EndIf
	
#ENDIF

nHandle := fCreate( cCaminho + cNomeArq +".txt")

If nHandle <> 1 
	FWRITE( nHandle , cTxt )
	FCLOSE(nHandle)  
	MsgInfo("Arquivo " + cNomeArq + ".txt gerado com sucesso ")
EndIf

Return
