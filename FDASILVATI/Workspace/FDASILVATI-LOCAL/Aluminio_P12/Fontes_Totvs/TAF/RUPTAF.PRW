#Include "Protheus.ch"

					/* ******************************************** ATENÇÃO ********************************************

					SEMPRE QUE HOUVER MANUTENÇÃO NO RUP_TAF, DEVE SER AVALIADO A NECESSIDADE DE ADAPTAR O PROGRAMA
					UPDTAF.PRW, POIS EXISTE DEPENDENCIA ENTRE OS FONTES. PONTOS QUE DEVEM SER AVALIADOS:
					 -> Ao criar nova função no RUP_TAF, esta deve ser informada no array aFuncSx do UPDTAF
					 -> As funções do RUP_TAF devem ser todas STATIC, pois o UPDTAF faz a chamada através de STATICCALL
					 -> Todo release que houver mudança no RUP_TAF, a função checkEnvUpddistr() no UPDTAF deve ser revisada
					 	pois ela possui as regras que informam ao usuário a necessidade de aplicação do UPDDISTR dos pacotes
					 	segregados do TAF ( pacotes gerados sem marca e expedidos independentemente do release incremental )
	 	
			 		************************************************ ATENÇÃO ********************************************  */

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RUP_TAF 

Esta rotina tem como objetivo realizar a criação do RUP do TAF, ou seja, manutenir as informações
de dicionário de dados que não são contempladas no UPDDISTR

@Param cVersion   = Versão
		cMode       = Modo de Execução
		cRelStart  = Release Corrente do Cliente
		cRelFinish = Release que está sendo aplicada
		cLocaliz   = Pais do Dicionário 
		
@Author  Rodrigo Aguilar
@Since   09/04/2015
@Version 1.0  

@Return ( Nil )

/*/  
//--------------------------------------------------------------------------------------------------
Function RUP_TAF( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )

Local nVerAtu	:=	Val( cRelStart )
Local nVerRUP	:=	Iif( cRelFinish == "000", Val( "007" ), Val( cRelFinish ) )
Local nX		:=	0


//Apenas se aplica para as versões 11 e 12
If cVersion == "11" .or. cVersion == "12"

	//Execução por Grupo de Empresas
	If cMode == "1"

		//Somente irá executar o laço se a versão do release do RUP for maior do que a versão
		//corrente da base do cliente
		For nX := nVerAtu to nVerRUP
		
			//Realiza a chamada da função refente aos índices ( SIX )
			FAtuTafSX1( nX )
		
			//Realiza a chamada da função refente aos índices ( SIX )
			FAtuTafSIX( nX )

			//Realiza a chamada da função refente aos campos ( SX3 )
			FAtuTafSX3( nX )

			//Realiza a chamada da função refente aos gatilhos ( SX7 )
			FAtuTafSX7( nX )
			
			//Realiza a chamada da função refente as consultas padrões ( SXB )
			FAtuTafSXB( nX )
			
			//Realiza a chamada da função refente aos relacionamentos ( SX9 )
			FAtuTafSX9( nX )

		Next nX

	EndIf

EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FAtuTafSX1

Realiza a atualização do dicionário de dados SX3( Campos )

@Param		nRelease - Versão do release

@Return	( Nil )

@Author Daniel Schimidt
@Since 11/06/2015
@Version 1.0
/*/
//---------------------------------------------------------------------

Static Function FAtuTafSX1( nRelease )

Local aAreaSX1	:=	SX1->( GetArea() )
Local cRelease	:=	StrZero( nRelease, 3 )

SX1->( DBSetOrder( 1 ) )

//Release 12.1.007
If cRelease == '007'
	If SX1->( MsSeek ( 'TAFINTEG  03' ) )
		If RecLock( 'SX1', .F. )
			SX1->X1_TAMANHO := 20
			SX1->( MsUnlock() )
		EndIf
	EndIf
Endif

RestArea( aAreaSX1 )

Return()



//---------------------------------------------------------------------
/*/{Protheus.doc} FAtuTafSX3

Realiza a atualização do dicionário de dados SX3( Campos )

@Param		nRelease - Versão do release

@Return	( Nil )

@Author Felipe C. Seolin
@Since 11/06/2015
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function FAtuTafSX3( nRelease )

Local aAreaSX3	:=	SX3->( GetArea() )
Local cRelease	:=	StrZero( nRelease, 3 )

SX3->( DBSetOrder( 2 ) )

//Release 12.1.006
If cRelease == "006"

	/********** ECF **********/
	If SX3->( MsSeek( "CFR_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_F3		:=	""
			SX3->X3_TRIGGER	:=	""
			SX3->( MsUnlock() )
		EndIf
	EndIf

	If SX3->( MsSeek( "CEP_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'Iif(!INCLUI .and. !Empty(CEP->CEP_IDCTA),Posicione("CFR",1,xFilial("CFR")+CEP->CEP_IDCTA,"CFR_DCODCT"),"")'
			SX3->( MsUnlock() )
		EndIf
	EndIf

	If SX3->( MsSeek( "CHS_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'Iif(!INCLUI .and. !Empty(CHS->CHS_IDCTA),Posicione("CFR",1,xFilial("CFR")+CHS->CHS_IDCTA,"CFR_DCODCT"),"")'
			SX3->( MsUnlock() )
		EndIf
	EndIf

	If SX3->( MsSeek( "CET_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'Iif(!INCLUI .and. !Empty(CET->CET_IDCTA),Posicione("CFR",1,xFilial("CFR")+CET->CET_IDCTA,"CFR_DCODCT"),"")'
			SX3->( MsUnlock() )
		EndIf
	EndIf

	If SX3->( MsSeek( "CET_DCTACP" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'Iif(!INCLUI .and. !Empty(CET->CET_IDCTAC),Posicione("CFR",1,xFilial("CFR")+CET->CET_IDCTAC,"CFR_DCODCT"),"")'
			SX3->( MsUnlock() )
		EndIf
	EndIf

	If SX3->( MsSeek( "CEV_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'Iif(!INCLUI .and. !Empty(CEV->CEV_IDCTA),Posicione("CFR",1,xFilial("CFR")+CEV->CEV_IDCTA,"CFR_DCODCT"),"")'
			SX3->( MsUnlock() )
		EndIf
	EndIf

	/********** eSocial **********/
	If SX3->( MsSeek( "C92_CDFPAS" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
	EndIf

	If SX3->( MsSeek( "C92_DCDFPA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
	EndIf

	If SX3->( MsSeek( "C92_CDTERC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
	EndIf
EndIf

//Release 12.1.007
If cRelease == "007"

	If SX3->( MsSeek( "CM4_DTRABA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"XFUNRelac(48,'CM4_TRABAL')"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CMC_DTRABA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"XFUNRelac(48,'CMC_TRABAL')"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CAQ_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CAQ->CAQ_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CAT_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CAT->CAT_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CH5_CTAREF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CH5->CH5_IDCTAR)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CAE_CTAREF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CAE->CAE_IDCTAR)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CAG_CTAREF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CAG->CAG_IDCTAR)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CEH_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CEH->CEH_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CHE_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CHE->CHE_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CEZ_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CEZ->CEZ_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CHG_CODIGO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CHG->CHG_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CGV_INDEST" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := "1"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CHR_CODLAN" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RESERV := "„€"
			SX3->( MsUnlock() )
		EndIf
	EndIf

	If SX3->( MsSeek( "CEM_CNPJ" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VALID := '(Vazio().Or.XFUNVldPJF("CEM_PESSOA", ,.T.))'
			SX3->( MsUnlock() )
		EndIf
	EndIf

	If SX3->( MsSeek( "CEM_NOMEMP" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VALID := "XFUNVld(2,.F.)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CRP_DAGEQU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"XFUNRelac(73)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	
	If SX3->( MsSeek( "CRP_DCODAN" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"XFUNRelac(74)"
			SX3->( MsUnlock() )
		EndIf
	EndIf
	If SX3->( MsSeek( "T03_DNRPRO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'Iif(!INCLUI .and. !Empty(T03->T03_IDPROC),Posicione("C1G",8,xFilial("C1G")+T03->T03_IDPROC,"C1G_NUMPRO"),"")'
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T03_DNRPRO' , "X3_RELACAO", 'Iif(!INCLUI .and. !Empty(T03->T03_IDPROC),Posicione("C1G",8,xFilial("C1G")+T03->T03_IDPROC,"C1G_NUMPRO"),"")'  } )
	EndIf	
	
	If SX3->( MsSeek( "T5N_IDPROC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VALID := 'XFUNVldCmp("C1G",3)'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CEM_CNPJ' , "X3_VALID" , 'XFUNVldCmp("C1G",3)'  } )
	EndIf
	
EndIf 

RestArea( aAreaSX3 )

Return()

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FAtuTafSX7 
Realiza a atualização do Dicionário de Dados SX7( Gatilhos )

@Param	  nRelease - Versão do Release

@Author  Rodrigo Aguilar
@Since   09/04/2015
@Version 1.0  

@Return ( Nil )

/*/  
//--------------------------------------------------------------------------------------------------
Static Function FAtuTafSX7( nRelease )

Local aAreaSX7 := SX7->( GetArea() )
Local cRelease := StrZero( nRelease, 3 )

//Seta Ordem de Pesquisa
SX7->( dbSetOrder( 1 ) )

//Release 12.1.004
if cRelease == '004'

	if SX7->( MsSeek ( 'C1M_NRCAMP' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_SEEK  := 'S'
			SX7->X7_ORDEM := 1
		SX7->( MsUnlock() )
	endif
	
	if SX7->( MsSeek ( 'CZM_CST' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_SEEK := 'S'
			SX7->X7_ORDEM := 3
		SX7->( MsUnlock() )
	endif
	
	if SX7->( MsSeek ( 'CZM_NATBC' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_SEEK := 'S'
			SX7->X7_ORDEM := 3
		SX7->( MsUnlock() )
	endif

ElseIf cRelease == "006"

	If SX7->( MsSeek( "CFR_CODCTA" ) )
		If RecLock( "SX7", .F. )
			SX7->( DBDelete() )
			SX7->( MsUnlock() )
		EndIf
	EndIf

ElseIf cRelease == "007"
	if SX7->( MsSeek ( 'CMC_TRABAL' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_REGRA := "C9V->(C9V_CPF+' - '+C9V_NOME)"
		SX7->( MsUnlock() )
	endif
	
	if SX7->( MsSeek ( 'CM4_TRABAL' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_REGRA := "C9V->(C9V_CPF+' - '+C9V_NOME)"
		SX7->( MsUnlock() )
	endif
EndIf

//Restaura a Area Original
RestArea( aAreaSX7 )

Return ( nil )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FAtuTafSXB
Realiza a atualização do Dicionário de Dados SXB( Consulta Padrão )

@Param	  nRelease - Versão do Release

@Author  Evandro dos Santos Oliveira
@Since   23/06/2015
@Version 1.0  

@Return ( Nil )

/*/  
//--------------------------------------------------------------------------------------------------
Static Function FAtuTafSXB (nRelease)

	Local cRelease := StrZero( nRelease, 3 )
	Local aAreaSXB := GetArea("SXB")
	Local lRec		 := .T. 
	
	If cRelease == "005" 
		If SXB->(MsSeek(PADR("CHD",6)+"9"))
			lRec := .F. 
		EndIf

		If RecLock("SXB",lRec)
			If lRec
				SXB->XB_ALIAS  := 'CHD'
				SXB->XB_TIPO	 := '9'
				SXB->XB_SEQ	 := '01'
				SXB->XB_COLUNA := 'AC'
			EndIf
			SXB->XB_CONTEM := 'TAFA372'
			SXB->( MsUnlock() )	
		EndIf
					
	EndIf 
	
	If cRelease == "007" 
	
			If SXB->(MsSeek(PADR("C01",6)+"6"))
				lRec := .F. 
			endif
			
			If RecLock("SXB",lRec)
				If lRec
					SXB->XB_ALIAS  := 'C01'
					SXB->XB_TIPO	 := '6'
					SXB->XB_SEQ	 := '01'
				EndIf
				SXB->XB_CONTEM  := '@#xFunFilSXB()'
				SXB->( MsUnlock() )
			EndIf
			
	EndIf

	RestArea(aAreaSXB)

Return Nil 


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FAtuTafSX9
Realiza a atualização do Dicionário de Dados SX9( Relacionamentos )

@Param	  nRelease - Versão do Release

@Author  Daniel Schimidt
@Since   06/08/2015
@Version 1.0  

@Return ( Nil )

/*/  
//--------------------------------------------------------------------------------------------------

Static Function FAtuTafSX9(nRelease)

Local cRelease := StrZero( nRelease, 3 )

	If cRelease == '007' 		 
		DbSelectArea( 'SX9' )
		dbSetOrder( 1 ) 
		If SX9->( MsSeek( 'C1O' ) )
			while !SX9->(Eof()) .AND. SX9->X9_DOM == 'C1O'
				If Alltrim(SX9->X9_EXPCDOM) $ 'CHS_CTA|CEP_CTA|CET_CTA|CET_CTACP|CEV_CTA'
					Reclock('SX9',.F.)
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				Endif
			SX9->( dbSkip() )  
			EndDo 
		EndIf
	Endif			   				

Return Nil


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FAtuTafSIX 
Realiza a atualização do Dicionário de Dados SIX( Gatilhos )

@Param	  nRelease - Versão do Release

@Author  Anderson Costa
@Since   11/08/2015
@Version 1.0  

@Return ( Nil )

/*/  
//--------------------------------------------------------------------------------------------------
Static Function FAtuTafSIX( nRelease )

Local aAreaSIX := SIX->( GetArea() )
Local cRelease := StrZero( nRelease, 3 )

//Seta Ordem de Pesquisa
SIX->( dbSetOrder( 1 ) )

//Release 12.1.007
If cRelease == '007'

	If SIX->( MsSeek ( 'CFQ2' ) )
		// *** Altera índice na SIX ***
		If RecLock( 'SIX', .F. )
			SIX->CHAVE  := 'CFQ_FILIAL+DTOS(CFQ_PERIOD)+CFQ_TIPEXT+CFQ_PAIS'
		EndIf

		SIX->( MsUnlock() )
		
		// *** Altera índice no banco de dados ***
		TcInternal(60,RetSqlName("CFQ") + "|" + RetSqlName("CFQ") + "2") //Exclui sem precisar baixar o TOP

		__SetX31Mode(.F.)
		
		X31UpdTable("CFQ")

	EndIf

	If SIX->( MsSeek ( 'CEM2' ) )
		// *** Altera índice na SIX ***
		If RecLock( 'SIX', .F. )
			SIX->CHAVE  := 'CEM_FILIAL+DTOS(CEM_PERIOD)+CEM_PAIS+CEM_PESSOA+CEM_NOMEMP+CEM_IDQUAL'
		EndIf

		SIX->( MsUnlock() )
		
		// *** Altera índice no banco de dados ***
		TcInternal(60,RetSqlName("CEM") + "|" + RetSqlName("CEM") + "2") //Exclui sem precisar baixar o TOP

		__SetX31Mode(.F.)
		
		X31UpdTable("CEM")

	EndIf

EndIf

//Restaura a Area Original
RestArea( aAreaSIX )

Return ( nil )
