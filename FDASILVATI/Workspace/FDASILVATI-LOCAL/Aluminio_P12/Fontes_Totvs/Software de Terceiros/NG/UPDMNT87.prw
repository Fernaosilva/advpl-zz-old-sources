#Include "TOTVS.CH"
#Include "UPDMNTCH.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT87
Update para atualização do método de configuração de workflow (019473)

@author	Pedro Henrique Soares de Souza
@since		20/02/2014
@version	MP11
@return	Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNT87

	Local cModulo := "MNT"
	Local nVersao := 3
	Local bPrepar := {|| UPDMNT87INI() }
	Local bFinish := {|| UPDMNT87FIM() }

	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT87INI
Função que carrega variáveis para alteração do dicionário.

@author	Pedro Henrique Soares de Souza
@since		20/02/2014
@version	MP11
@return	Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNT87INI

	aSx2		:= {}
	aSix		:= {}
	aSx3		:= {}
	aSx7		:= {}
	aSx9		:= {}
	aSxb		:= {}
	aSx3Alter	:= {}
	aHelp		:= {}
	
	//--------------------------------------------
	// Preparando SX2 - Tabelas
	//-------------------------------------------- 
	aAdd(aSx2, {"TSK",,,,,,"TSK_FILIAL+TSK_FILMS+TSK_TIPUSE+TSK_CODFUN+TSK_PROCES",,} )
	
	//--------------------------------------------
	// Preparando SIX - Indices
	//--------------------------------------------
	aAdd( aSix, { "TSK","1","TSK_FILIAL+TSK_FILMS+TSK_TIPUSE+TSK_CODFUN+TSK_PROCES", STR0452, STR0452, STR0452,,} ) //"Filial Microsiga + Tipo de Funcionário + Funcionário + Processo" 
	aAdd( aSix, { "TSK","2","TSK_FILMS+TSK_PROCES", STR0453, STR0453, STR0453,,} ) //"Filial Microsiga + Processo"
	
	//--------------------------------------------
	// Preparando SX3 - Campos
	//--------------------------------------------
	aAdd(aSX3Alter,{"TSK","TSK_PROCES","X3_VALID","MNTA855VWF(M->TSK_PROCES)"})
	aAdd(aSX3Alter,{"TSK","TSK_TIPUSE","X3_VALID","Pertence('12') .AND. MNT855VAL()"})
	
	aAdd(aSX3Alter,{"TSK","TSK_CODFUN","X3_ORDEM","04"})
	aAdd(aSX3Alter,{"TSK","TSK_NOME","X3_ORDEM","05"})
	aAdd(aSX3Alter,{"TSK","TSK_EMAIL","X3_ORDEM","06"})
	aAdd(aSX3Alter,{"TSK","TSK_PROCES","X3_ORDEM","07"})
	
	aAdd(aSX3Alter,{"TSK","TSK_NOME","X3_VISUAL","A"})
	aAdd(aSX3Alter,{"TSK","TSK_EMAIL","X3_VISUAL","A"})	

	
	aAdd(aSX3Alter,{"TSK","TSK_NOME","X3_CONTEXT","R"})
	aAdd(aSX3Alter,{"TSK","TSK_EMAIL","X3_CONTEXT","R"})
	
	aAdd(aSX3Alter,{"TSK","TSK_CODFUN","X3_WHEN","MNT855WHEN('1')"})
	aAdd(aSX3Alter,{"TSK","TSK_NOME","X3_WHEN","MNT855WHEN('2')"}) 
	aAdd(aSX3Alter,{"TSK","TSK_EMAIL","X3_WHEN","MNT855WHEN('3')"})

	aAdd(aSx3, {	"TSK", "03", "TSK_TIPUSE", "C", 1, 0,; 		// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0445, STR0445, STR0445,;				// Tit. Port., Tit.Esp., Tit.Ing.		| ## "Tipo Usuário"
						STR0446, STR0446, STR0446,;				// Desc. Port., Desc.Esp., Desc.Ing.	| ## "Tipo de Usuário"
						"",;										// Picture
						"Pertence('12')",;						// Valid
						X3_EMUSO_USADO,;							// Usado
						"'1'",;										// Relacao
						"", 1, X3_OBRIGAT_RESERV, "", "",;		// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;					// Propri, Browse, Visual, Context, Obrigat
						"",;										// VldUser
						STR0447, STR0447, STR0447,;				// Box Port., Box Esp., Box Ing.		| ## "1=Usuário;2=Contato"
						"", "", "", "", "",; 						// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""}) 				// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
	
	aAdd(aSx3, {	"TSK", "08", "TSK_LISTWF", "M", 10, 0,; 	// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0448, STR0448, STR0448,;				// Tit. Port., Tit.Esp., Tit.Ing.		| ## "Lista WFs.  "
						STR0449, STR0449, STR0449,;				// Desc. Port., Desc.Esp., Desc.Ing.	| ## "Lista de Workflows" 
						"@!",;										// Picture
						"",;										// Valid
						X3_NAOUSADO_RESERV,; 						// Usado
						"",;										// Relacao
						"", 1, X3_NAOALTERA_USADO, "", "",;		// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "V", "R",;						// Propri, Browse, Visual, Context, Obrigat
						"",;										// VldUser
						"", "", "",;						 		// Box Port., Box Esp., Box Ing.
						"", "", "", "", "",; 						// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""}) 				// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra	
						
				
	//--------------------------------------
	// Preparando Helps
	//--------------------------------------------
	aAdd( aHelp, { "TSK_TIPUSE", STR0450 + "." } ) // "Indica o tipo do funcionário"
	aAdd( aHelp, { "TSK_LISTWF", STR0451 + "." } ) // "Indica quais workflows serão recebidos pelo usuário"

Return


//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT87FIM
Função que carrega variáveis para alteração do dicionário.

@author	Pedro Henrique Soares de Souza
@since		20/02/2014
@version	MP11
@return	Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNT87FIM()

    /*---------------------------------------------------------------------
     As inclusões na TSK serão baseadas na unificação de três processos
     antigos:
     
     1- Parâmetros: Onde antes haviam parametros controlando, serão passados
     para TSK;
     2- O que tinha na TSK será atualizado.
     3- O que tinha na TP0 será transferido para TSK 
    
    ---------------------------------------------------------------------*/
    Local aArea	:= GetArea()
    
    Local nX, nI, nY
    Local cTRBU87		:= GetNextAlias()
    Local vParWf		:= {"MV_NGMNT10", "MV_NGRESMU", "MV_NGRESIN", "MV_NGRESDO"}
    Local aEmail		:= {}
    Local aDadosTSK	:= {}
    Local cProc, cNextNum := ""
    Local cSequen := STRZERO(1, TAMSX3("TSK_CODFUN")[1])        
    Local nSizeSRA := If(FindFunction("FWSizeFilial"),FWSizeFilial(),TAMSX3("RA_FILIAL")[1])
    Local aDFU87 :={} 
    
    
    DbSelectArea("TSK")
    DbSetOrder(1)
    DbGoTop()
    While !EoF()
    
    	If Empty(TSK->TSK_TIPUSE)
    		RecLock("TSK",.F.)
    		TSK->TSK_TIPUSE := '1'
    		MsUnlock("TSK")
    	EndIf
    	DbSkip()
    
    End While
    
	dbSelectArea("SRA")
    
	Aadd(aDFU87,{"FILIAL" 	,"C" ,nSizeSRA			 	,0 })
	Aadd(aDFU87,{"EMAIL"  	,"C" ,TAMSX3("RA_EMAIL")[1]	,0 })
	Aadd(aDFU87,{"NOME"  	,"C" ,TAMSX3("RA_NOME")[1]	,0 })
	Aadd(aDFU87,{"MATRIC"  	,"C" ,TAMSX3("RA_MAT")[1]	,0 })

    
    vINDU87 := {"EMAIL"}
    
    cATRBU87 := NGCRIATRB(aDFU87, vINDU87, cTRBU87)
    
    DbSelectArea("SRA")
    DbSetOrder(1)
    DbGoTop()
    While !EoF()
    	If !Empty(SRA->RA_EMAIL)
	    	RecLock(cTRBU87,.T.)
	    	(cTRBU87)->(FILIAL)	:= SRA->RA_FILIAL
	    	(cTRBU87)->(EMAIL)	:= SRA->RA_EMAIL        
	    	(cTRBU87)->(NOME)	:= SRA->RA_NOME        
	    	(cTRBU87)->(MATRIC)	:= SRA->RA_MAT        
	    EndIf
    	
    	(cTRBU87)->(MsUnLock())
    	DbSelectArea("SRA")
    	DbSkip()
    EndDo
    
    For nI := 1 To Len(vParWf)
    	DbSelectArea('SX6')
    	DbsetOrder(01)
    	If DbSeek( xFilial( "SX6" ) + vParWf[nI] )
    		aAdd(aEmail, {})
    		aEmail[nI] := StrTokArr(X6_CONTEUD ,";")
    	EndIf
    	
    	If nI == 1
    		cProc := '1'
    	ElseIf nI == 2
    		cProc := '3'
    	ElseIf nI == 3
    		cProc := '4'
    	Else
    		cProc := '5'
    	EndIf
    	
    	For nY := 1 To Len(aEmail[nI])
    		If Empty(cNextNum)
    			cNextNum := NGNextNum("TSK","TSK_CODFUN")
    		Else
    			cNextNum := Soma1(cNextNum,Len(cNextNum))
    		EndIf
    		DbSelectArea(cTRBU87)
    		DbSetOrder(1)
    		If !Empty(aEmail[nI][nY]) 
    			If DbSeek(aEmail[nI][nY] )
    				aAdd(aDadosTSK, {(cTRBU87)->(FILIAL), (cTRBU87)->(FILIAL),'1', (cTRBU87)->(MATRIC), (cTRBU87)->(NOME), (cTRBU87)->(EMAIL), cProc})
    				dbSelectArea(cTRBU87)
    				dbSkip()
    			EndIf
    		EndIf
    	Next nY
    	UPD87TSK(aDadosTSK, vParWf[nI])
    	//Zero o numero sequencial para buscar na base de dados
    	cNextNum := ""
    Next nI
    
    NGDELETRB(cTRBU87,cATRBU87)
    
    RestArea( aArea )
    
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPD87TSK
Cria registros através das antigas informações em base referentes à
parâmetros, grupos de usuários e registros da tabela TSK.

@author Pedro Henrique Soares de Souza
@since      20/02/2014
@version    MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPD87TSK(aDadosTSK, vParWf)

Local aArea	:= GetArea()
Local nX

For nX := 1 To Len(aDadosTSK)
	
	dbSelectArea("TSL")
	dbSetOrder(1)
	If !dbseek( aDadosTSK[nX][1] )
		RecLock ("TSL", .T.)
		TSL->TSL_FILIAL := aDadosTSK[nX][1]
		TSL->TSL_FILMS	:= aDadosTSK[nX][2]
		MsUnlock("TSL")
	EndIf
		
	DbSelectArea("TSK")
	DbSetOrder(1)
	If !DbSeek( aDadosTSK[nX][1] + aDadosTSK[nX][2] + aDadosTSK[nX][3] + aDadosTSK[nX][4] + aDadosTSK[nX][7])
		
		
		DbSelectArea("SRA")
		DbSetOrder(1)
		If DbSeek( aDadosTSK[nX][2] + aDadosTSK[nX][4])

			RecLock ("TSK", .T.)
			TSK->TSK_FILIAL	:= aDadosTSK[nX][1]
			TSK->TSK_FILMS	:= aDadosTSK[nX][2]
			TSK->TSK_TIPUSE	:= aDadosTSK[nX][3]
			TSK->TSK_CODFUN	:= aDadosTSK[nX][4]
			TSK->TSK_NOME	:= aDadosTSK[nX][5]
			TSK->TSK_EMAIL	:= aDadosTSK[nX][6]
			TSK->TSK_PROCES	:= aDadosTSK[nX][7]
			MsUnlock("TSK")
		EndIf
	EndIf

	UPD87MEMO(vParWf, aDadosTSK[nX][2], aDadosTSK[nX][3], aDadosTSK[nX][4], aDadosTSK[nX][7],aDadosTSK[nX][1])
Next nX

RestArea( aArea )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPD87MEMO
Atualiza novo memo conforme informações contidas em base.

@author Pedro Henrique Soares de Souza
@since      20/02/2014
@version    MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPD87MEMO(vParWf, cFilMS, cTipo, cFunc, cProc,cFil)

Local aArea	:= GetArea()
Local cWf

If vParWf == "MV_NGMNT10" .And. cProc == "1"
	cWf := 	"MNTW010"
ElseIf vParWf == "MV_NGRESMU" .And. cProc == "3"
	cWf := "MNTW065#MNTW060#MNTW205" 
ElseIf vParWf == "MV_NGRESIN" .And. cProc == "4"
	cWf := "MNTW055#MNTW070"
ElseIf vParWf == "MV_NGRESDO" .And. cProc == "5"
	cWf := "MNTW200"
EndIf

If !Empty(cWf)
	DbSelectArea("TSK")
	DbSetOrder(1)
	If DbSeek(cFil+cFilMS+cTipo+cFunc+cProc)
		If !( cWF $ MSMM(TSK->TSK_LISTWF,,,,3)) 
			cWF += '#' + MSMM(TSK->TSK_LISTWF,,,,3)
		Else
			cWF := MSMM(TSK->TSK_LISTWF,,,,3)
		EndIf
		RecLock("TSK",.F.) 
		MSMM(TSK->TSK_LISTWF,,,cWf,1,,,"TSK","TSK_LISTWF")
		MsUnlock("TSK")
	EndIf
EndIf

RestArea( aArea )

Return