#Include "Protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} F010121
Funcao de Processamento do relatorio JREF012 (Crystal)

@author Rodrigo Guerato
@since 16/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F010121()
	Local aArea    := GetArea()  //Salva a area
	Local aRet	   := {}		     //Armazena o retorno do param box
	Local aParam   := {}	        //Armazena os dados das perguntas   
	Local cParams  := ""		     //Parametros a serem passados no Crystal	
	Local cRelat   := "JREF0012" //Nome do arquivo .rpt
	Local cOptions := "1;0;1;Arquivo X Sistema"        
	Local nX			:= 0
	Local aTipos   := {"1=Ativos no arquivo sem cadastro no sistema", ;
	                   "2=Encerrados no arquivo e ativos no sistema", ;
	                   "3=Encerrados no sistema e ativos no arquivo"  }
	
	
	//Adicionar os dados das perguntas no parambox
	//Campos de Data
	aAdd( aParam, {1, "Data Inicial", cToD( Space(8) ),"","","","",50,.T.} )
	aAdd( aParam, {1, "Data Final"  , cToD( Space(8) ),"","","","",50,.T.} )
	
	//Campo de Combo	
	aAdd( aParam, {2, "Tipo Rel.", 1,aTipos,120,"",.T.} )
	
	// By JPP - 28/11/2013 - 09:53 - Inclusão de novos parâmetros de filtro. Chamado: THWOZ6.
	aAdd( aParam, {1, "Grupo"  , Space(06),"@!","","","",25,.F.} ) // NVE_CGRPLL
	aAdd( aParam, {1, "Cliente", Space(06),"@!","Vazio() .Or. ExistCpo('SA1')","SA1","",25,.F.} ) // NVE_CCLIEN
	aAdd( aParam, {1, "Loja Clien.", Space(02),"","","","",20,.F.} ) // NVE_LCLIEN
	aAdd( aParam, {1, "Sigla Socio", Space(10),"@!","","","",20,.F.} ) // NSZ_SIGSOC
	aAdd( aParam, {1, "Sigla Executr", Space(10),"@!","","","",20,.F.} ) // NSZ_SIGEXE
	// By JPP - 28/11/2013 - 09:53 - Fim da inclusão de novos parâmetros.
	
	//Executa o ParamBox
	If ParamBox(aParam, "Informe os parametros", @aRet)    
		For nX := 1 to Len(aRet)
		    If ValType(aRet[nX]) == "D"
				cParams += dToS( aRet[nX] ) + ";"
			Elseif ValType(aRet[nX]) == "N"
				//cParams += cValtoChar( aRet[nX] ) // By JPP - 28/11/2013 - 09:53 - Inclusão de novos parâmetros de filtro. Chamado: THWOZ6.
				cParams += cValtoChar( aRet[nX] )+";" // By JPP - 28/11/2013 - 09:53 - Inclusão de novos parâmetros de filtro. Chamado: THWOZ6.
			Elseif ValType(aRet[nX]) == "C"
				cParams += aRet[nX]+ ";" // By JPP - 28/11/2013 - 09:53 - Inclusão de novos parâmetros de filtro. Chamado: THWOZ6.
			Endif
		Next nX
	
		//Executa a chamada da Funcao do Crystal      
		CallCrys(cRelat, cParams, cOptions,.T.)
	Endif

	RestArea( aArea )
Return

