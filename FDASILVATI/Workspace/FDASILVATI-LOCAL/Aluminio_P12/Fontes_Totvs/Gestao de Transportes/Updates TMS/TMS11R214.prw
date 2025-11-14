
#Include 'Protheus.ch'
//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R214
Remessa de Exportação TMS11R191 como base
Usado o compatibilizador 

@author Israel Alcantara Possoli
@since  12/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R214()

	Local aRet := {{},{},{},{},{},{},{},{},{}}
	
	//------------------------------------------------------------------------
	//  ESTRUTURA DO ARRAY aRET
	//------------------------------------------------------------------------
	// aRet[01] - Array com os dados SX2
	// aRet[02] - Array com os dados SIX
	// aRet[03] - Array com os dados SX3
	// aRet[04] - Array com os dados SX5
	// aRet[05] - Array com os dados SX7
	// aRet[06] - Array com os dados SXA
	// aRet[07] - Array com os dados SXB
	// aRet[08] - Array Ajuste Rotinas                                      
	// aRet[09] - Array com os dados SX6                                    
	//------------------------------------------------------------------------	
	
	aRet[3] := TMS214SX3()	
	aRet[5] := TMS214SX7()
    
Return( aRet )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R214Des
Retorna a Descricao do Update  
Uso Interno

@author Israel Alcantara Possoli
@since  12/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R214Des()
	Local aRet    := {}
	//------------------------------------------------------------------------
	//  ESTRUTURA DO ARRAY aRET
	//------------------------------------------------------------------------
	// aRet[01] - (C) Nome da Function
	// aRet[02] - (C) Descritivo do Update
	// aRet[03] - (L) Situação para determinar se o Update ja foi executado
	// aRet[04] - (C) Projeto Lógico
	// aRet[05] - (C) Boletim tecnico (Nome do Arquivo)
	//------------------------------------------------------------------------
	SX3->(DbSetOrder(1)) // X3_CAMPO
	SX3->(dbSeek("DTC"))

	AAdd( aRet, 'TMS11R214' )
	AAdd( aRet, 'Remessa de Exportação')
	AAdd( aRet, Empty(Posicione('SX3', 2, 'DTC_TIPNFC', 'X3_CBOX'))) 	
	AAdd( aRet, 'MLOG-46' )
	AAdd( aRet, '' )
	
Return( aRet )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS214SX3
Retorna os dados para atualizacao do SX3 
Uso Interno

@author Israel Alcantara Possoli
@since  12/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS214SX3()
	Local aSX3      := {}
	Local cUsado	:= ""	// Campo Normal Sem Obrigatoriedade
	Local cReserv	:= ""	// Campo Normal Sem Obrigatoriedade
	Local cOrdemDT  := ""
	Local cCampoAlt := ""
	Local cOrdemOld := ""

	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))

	//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
	If SX3->( MsSeek( "DT3_ATALHO" ) )
		cUsado  := SX3->X3_USADO
		cReserv := SX3->X3_RESERV
	EndIf

	
	SX3->(DbSetOrder(2))
	If	SX3->(!DbSeek("DTC_DESTIP")) .And. SX3->(DbSeek("DTC_TIPNFC"))
		cOrdemDT  := SX3->X3_ORDEM
		cOrdemDT := Val(RetAsc(cOrdemDT,2,.F.)) + 1
		cOrdemDT := RetAsc(Str(cOrdemDT),2,.T.) //Guardar a ordem do DESTIP
		
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DTC"+cOrdemDT,.T.))
		cCampoAlt := SX3->X3_CAMPO
	EndIf 
	
	If !Empty(cCampoAlt)
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DTC"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf                 
	
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		
		SX3->(DbSetOrder(2))
		SX3->(MsSeek(cCampoAlt)) 
		RecLock("SX3",.F.)
		SX3->X3_ORDEM 	:= cOrdemOld
		MsUnLock()	 
	EndIf	
	
	If	SX3->(!DbSeek("DTC_DESTIP"))
		Aadd(aSX3,{	"DTC",;		//Arquivo
			cOrdemDT,;						//Ordem
			"DTC_DESTIP",;				//Campo
			"C",;							//Tipo
			60,;						   //Tamanho
			0,;					   	 	   //Decimal
			"Desc.Tipo NF",;	    	//Titulo
			"",;	    	           	//Titulo SPA
			"",;          				//Titulo ENG
			"Descr. Tipo NF Cliente",;	    //Descricao
			"",;		                  //Descricao SPA
			"",;	                     //Descricao ENG
			"@!",;							//Picture
			"",;							//VALID
			cUsado,;			//USADO
			'TmsValField("M->DTC_TIPNFC",.F.,"DTC_DESTIP")',; //RELACAO
			"",;   						//F3
			1,;		   						//NIVEL
			cReserv,;			//RESERV
			"",;							//CHECK
			"S",;							//TRIGGER
			"S",;							//PROPRI
			"N",;							//BROWSE
			"V",;							//VISUAL
			"V",;							//CONTEXT
			"",;							//OBRIGAT
			"",;							//VLDUSER
			"",;							//CBOX
			"",;							//CBOX SPA
			"",;				 		  	//CBOX ENG
			"",;							//PICTVAR
			"",;							//WHEN
			"",;							//INIBRW
			"",;							//SXG
			"1",;							//FOLDER
			"S"})							//PYME
	EndIf
			
	// DTC_TIPNFC - Retira o Combo Box e define a consulta DLC para buscar a informação
	DbSelectArea("SX3")
	dbSetOrder(2)
	If SX3->(MsSeek("DTC_TIPNFC")) 
		RecLock("SX3",.F.)
		SX3->X3_VALID  	:= "PERTENCE('0123456789A')"                                                                                                           
		SX3->X3_F3 	 	:= "DLC"
		SX3->X3_CBOXSPA	:= ''
		SX3->X3_CBOXENG	:= ''
		SX3->X3_CBOX 	:= ''
		SX3->X3_TRIGGER := 'S'
		MsUnLock()	 
	EndIf	


	//Tabela DV1
	cCampoAlt := ""
	cOrdemDT  := ""
	cOrdemOld := ""
	 
	SX3->(DbSetOrder(2))
	If	SX3->(!DbSeek("DV1_DESTIP")) .And.  SX3->(DbSeek("DV1_TIPNFC"))  
		cOrdemDT  := SX3->X3_ORDEM
		cOrdemDT := Val(RetAsc(cOrdemDT,2,.F.)) + 1
		cOrdemDT := RetAsc(Str(cOrdemDT),2,.T.) //Guardar a ordem do DESTIP
		
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DV1"+cOrdemDT,.T.))
		cCampoAlt := SX3->X3_CAMPO
	EndIf 
	
	If !Empty(cCampoAlt)
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DV1"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DV1"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf                 
	
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		
		SX3->(DbSetOrder(2))
		SX3->(MsSeek(cCampoAlt)) 
		RecLock("SX3",.F.)
		SX3->X3_ORDEM 	:= cOrdemOld
		MsUnLock()	 
	EndIf	
	
	If	SX3->(!DbSeek("DV1_DESTIP"))
		Aadd(aSX3,{	"DV1",;		//Arquivo
			cOrdemDT,;						//Ordem
			"DV1_DESTIP",;				//Campo
			"C",;							//Tipo
			60,;						   //Tamanho
			0,;					   	 	   //Decimal
			"Desc.Tipo NF",;	    	//Titulo
			"",;	    	           	//Titulo SPA
			"",;          				//Titulo ENG
			"Descr. Tipo NF Cliente",;	    //Descricao
			"",;		                  //Descricao SPA
			"",;	                     //Descricao ENG
			"@!",;							//Picture
			"",;							//VALID
			cUsado,;			//USADO
			'If(!Inclui, TmsValField("M->DV1_TIPNFC",.F.,"DV1_DESTIP"),"")',; 							//RELACAO
			"",;   						//F3
			1,;		   						//NIVEL
			cReserv,;			//RESERV
			"",;							//CHECK
			"S",;							//TRIGGER
			"S",;							//PROPRI
			"N",;							//BROWSE
			"V",;							//VISUAL
			"V",;							//CONTEXT
			"",;							//OBRIGAT
			"",;							//VLDUSER
			"",;							//CBOX
			"",;							//CBOX SPA
			"",;				 		  	//CBOX ENG
			"",;							//PICTVAR
			"",;							//WHEN
			"",;							//INIBRW
			"",;							//SXG
			"1",;							//FOLDER
			"S"})							//PYME
	EndIf
			
	DbSelectArea("SX3")
	dbSetOrder(2)
	
	If SX3->(MsSeek("DV1_TIPNFC")) 
		RecLock("SX3",.F.)
		SX3->X3_VALID  	:= "PERTENCE('0123456789A')"                                                                                                           
		SX3->X3_F3 	 	:= "DLC"
		SX3->X3_CBOXSPA	:= ''
		SX3->X3_CBOXENG	:= ''
		SX3->X3_CBOX 	:= ''
		SX3->X3_TRIGGER := 'S'
		MsUnLock()	 
	EndIf	
Return(aSX3)


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS214SX7
Funcao de processamento da gravacao do SX7 - Gatilhos 
Uso Interno

@author Israel Alcantara Possoli
@since  12/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS214SX7()
	Local aSX7      := {}
	
	SX7->(DbSetOrder(1))
	If SX7->(!dbSeek("DV1_TIPNFC"))
		Aadd(aSX7,{	;
			'DV1_TIPNFC'													, ; //X7_CAMPO
			'002'															, ; //X7_SEQUENC
			'TmsValField("M->DV1_TIPNFC",.F.,"DV1_DESTIP")'					, ; //X7_REGRA
			'DV1_DESTIP'													, ; //X7_CDOMIN
			'P'																, ; //X7_TIPO
			'N'																, ; //X7_SEEK
			''																, ; //X7_ALIAS
			1																, ; //X7_ORDEM
			''																, ; //X7_CHAVE
			''																, ; //X7_PROPRI
			''} ) 																//X7_CONDIC
	EndIf
	
	If SX7->(!dbSeek("DTC_TIPNFC"))
		Aadd(aSX7,{	;
			'DTC_TIPNFC'													, ; //X7_CAMPO
			'002'															, ; //X7_SEQUENC
			'TmsValField("M->DTC_TIPNFC",.F.,"DTC_DESTIP")'					, ; //X7_REGRA
			'DTC_DESTIP'													, ; //X7_CDOMIN
			'P'																, ; //X7_TIPO
			'N'																, ; //X7_SEEK
			''																, ; //X7_ALIAS
			1																, ; //X7_ORDEM
			''																, ; //X7_CHAVE
			''																, ; //X7_PROPRI
			''} ) 																//X7_CONDIC
	EndIf
Return aClone( aSX7 )