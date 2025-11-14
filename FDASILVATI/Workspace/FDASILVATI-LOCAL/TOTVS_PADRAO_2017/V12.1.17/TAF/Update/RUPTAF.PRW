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

Local nVerAtu	as numeric
Local nVerRUP	as numeric
Local nX		as numeric

nVerAtu	:=	Val( cRelStart )
nVerRUP	:=	Iif( cRelFinish == "000", Val( "014" ), Val( cRelFinish ) )
nX			:=	0

//Apenas se aplica para as versões 11 e 12
If cVersion == "11" .or. cVersion == "12"

	//Execução por Grupo de Empresas
	If cMode == "1"

		//Somente irá executar o laço se a versão do release do RUP for maior do que a versão
		//corrente da base do cliente
		For nX := nVerAtu to nVerRUP
		
			//Realiza a chamada da função refente as perguntas ( SX1 )
			FAtuTafSX1( nX )
		
			//Realiza a chamada da função refente aos índices ( SIX )
			FAtuTafSIX( nX )

			//Realiza a chamada da função refente aos campos ( SX2 )
			FAtuTafSX2( nX )
			
			//Realiza a chamada da função refente aos campos ( SX3 )
			FAtuTafSX3( nX )

			//Realiza a chamada da função refente aos gatilhos ( SX7 )
			FAtuTafSX7( nX )
			
			//Realiza a chamada da função refente as pastas e agrupamentos de campos ( SXA )
			FAtuTafSXA( nX )
			
			//Realiza a chamada da função refente as consultas padrões ( SXB )
			FAtuTafSXB( nX )
			
			//Realiza a chamada da função refente aos relacionamentos ( SX9 )
			FAtuTafSX9( nX )

			//Realiza a chamada da função refente ao help de campo
			FAtuTafHlp( nX )
			


		Next nX

	EndIf

EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FAtuTafSX1

Realiza a atualização do dicionário de dados SX1( Perguntas )

@Param		nRelease - Versão do release

@Return	( Nil )

@Author Daniel Schimidt
@Since 11/06/2015
@Version 1.0
/*/
//---------------------------------------------------------------------

Static Function FAtuTafSX1( nRelease , aUpdTask )

Local cRelease	as character
Local aAreaSX1	as array

Default aUpdTask	:=	{}

cRelease	:=	StrZero( nRelease, 3 )
aAreaSX1	:=	SX1->( GetArea() )

SX1->( DBSetOrder( 1 ) )

//Release 12.1.007
If cRelease == '007'
	If SX1->( MsSeek ( 'TAFINTEG  03' ) )
		If RecLock( 'SX1', .F. )
			SX1->X1_TAMANHO := 20
			SX1->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX1" , 'TAFINTEG  03' , "X1_TAMANHO" , "20" } )
	EndIf
Endif

RestArea( aAreaSX1 )

Return()


//---------------------------------------------------------------------
/*/{Protheus.doc} FAtuTafSX2

Realiza a atualização do dicionário de dados SX2( Tabelas )

@Param		nRelease - Versão do release

@Return	( Nil )

@Author Eduardo Bego Mantoan
@Since 29/03/2017
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function FAtuTafSX2( nRelease , aUpdTask )

Local cRelease	as character
Local aAreaSX2	as array

Default aUpdTask	:=	{}

cRelease	:=	StrZero( nRelease, 3 )
aAreaSX2	:=	SX2->( GetArea() )

SX2->( DBSetOrder( 1 ) )

//Release 12.1.016
If cRelease == "016"

	If SX2->( MsSeek( "CAJ" ) )
		If RecLock( "SX2", .F. )
			SX2->X2_MODO	:=	"C"
			SX2->X2_MODOUN	:=	"C"
			SX2->X2_MODOEMP	:=	"C"
			SX2->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAJ' , "X2_MODO"   , "C" } )
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAJ' , "X2_MODOUN" , "C" } )
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAJ' , "X2_MODOEMP" , "C" } )
	EndIf
	
	If SX2->( MsSeek( "CAX" ) )
		If RecLock( "SX2", .F. )
			SX2->X2_MODO	:=	"C"
			SX2->X2_MODOUN	:=	"C"
			SX2->X2_MODOEMP	:=	"C"
			SX2->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAX' , "X2_MODO"   , "C" } )
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAX' , "X2_MODOUN" , "C" } )
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAX' , "X2_MODOEMP" , "C" } )
	EndIf
	
	If SX2->( MsSeek( "CAL" ) )
		If RecLock( "SX2", .F. )
			SX2->X2_MODO	:=	"C"
			SX2->X2_MODOUN	:=	"C"
			SX2->X2_MODOEMP	:=	"C"
			SX2->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAL' , "X2_MODO"   , "C" } )
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAL' , "X2_MODOUN" , "C" } )
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAL' , "X2_MODOEMP" , "C" } )
	EndIf
	
	If SX2->( MsSeek( "CAK" ) )
		If RecLock( "SX2", .F. )
			SX2->X2_MODO	:=	"C"
			SX2->X2_MODOUN	:=	"C"
			SX2->X2_MODOEMP	:=	"C"
			SX2->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAK' , "X2_MODO"   , "C" } )
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAK' , "X2_MODOUN" , "C" } )
		aAdd( aUpdTask , { cEmpAnt , "SX2" , 'CAK' , "X2_MODOEMP" , "C" } )
	EndIf

Endif

RestArea( aAreaSX2 )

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
Static Function FAtuTafSX3( nRelease , aUpdTask )

Local cRelease	as character
Local aAreaSX3	as array

Default aUpdTask	:=	{}

cRelease	:=	StrZero( nRelease, 3 )
aAreaSX3	:=	SX3->( GetArea() )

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
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_CODCTA' , "X3_F3" , "" } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_CODCTA' , "X3_TRIGGER" , "" } )
	EndIf

	If SX3->( MsSeek( "CEP_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'Iif(!INCLUI .and. !Empty(CEP->CEP_IDCTA),Posicione("CFR",1,xFilial("CFR")+CEP->CEP_IDCTA,"CFR_DCODCT"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CEP_DCTA' , "X3_RELACAO" , 'Iif(!INCLUI .and. !Empty(CEP->CEP_IDCTA),Posicione("CFR",1,xFilial("CFR")+CEP->CEP_IDCTA,"CFR_DCODCT"),"")' } )
	EndIf

	If SX3->( MsSeek( "CHS_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'Iif(!INCLUI .and. !Empty(CHS->CHS_IDCTA),Posicione("CFR",1,xFilial("CFR")+CHS->CHS_IDCTA,"CFR_DCODCT"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CHS_DCTA' , "X3_RELACAO" , 'Iif(!INCLUI .and. !Empty(CHS->CHS_IDCTA),Posicione("CFR",1,xFilial("CFR")+CHS->CHS_IDCTA,"CFR_DCODCT"),"")' } )
	EndIf

	If SX3->( MsSeek( "CET_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'Iif(!INCLUI .and. !Empty(CET->CET_IDCTA),Posicione("CFR",1,xFilial("CFR")+CET->CET_IDCTA,"CFR_DCODCT"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CET_DCTA' , "X3_RELACAO" , 'Iif(!INCLUI .and. !Empty(CET->CET_IDCTA),Posicione("CFR",1,xFilial("CFR")+CET->CET_IDCTA,"CFR_DCODCT"),"")' } )
	EndIf

	If SX3->( MsSeek( "CET_DCTACP" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'Iif(!INCLUI .and. !Empty(CET->CET_IDCTAC),Posicione("CFR",1,xFilial("CFR")+CET->CET_IDCTAC,"CFR_DCODCT"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CET_DCTACP' , "X3_RELACAO" , 'Iif(!INCLUI .and. !Empty(CET->CET_IDCTAC),Posicione("CFR",1,xFilial("CFR")+CET->CET_IDCTAC,"CFR_DCODCT"),"")' } )
	EndIf

	If SX3->( MsSeek( "CEV_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'Iif(!INCLUI .and. !Empty(CEV->CEV_IDCTA),Posicione("CFR",1,xFilial("CFR")+CEV->CEV_IDCTA,"CFR_DCODCT"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CEV_DCTA' , "X3_RELACAO" , 'Iif(!INCLUI .and. !Empty(CEV->CEV_IDCTA),Posicione("CFR",1,xFilial("CFR")+CEV->CEV_IDCTA,"CFR_DCODCT"),"")' } )
	EndIf

	/********** eSocial **********/
	If SX3->( MsSeek( "C92_CDFPAS" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C92_CDFPAS' , "X3_BROWSE" , "N"  } )
	EndIf

	If SX3->( MsSeek( "C92_DCDFPA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C92_DCDFPA' , "X3_BROWSE" , "N"  } )
	EndIf

	If SX3->( MsSeek( "C92_CDTERC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C92_CDTERC' , "X3_BROWSE" , "N"  } )
	EndIf
EndIf

//Release 12.1.007
If cRelease == "007"

	If SX3->( MsSeek( "CM4_DTRABA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"XFUNRelac(48,'CM4_TRABAL')"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM4_DTRABA' , "X3_RELACAO" , "XFUNRelac(48,'CM4_TRABAL')"  } )
	EndIf
	
	If SX3->( MsSeek( "CMC_DTRABA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"XFUNRelac(48,'CMC_TRABAL')"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CMC_DTRABA' , "X3_RELACAO" , "XFUNRelac(48,'CMC_TRABAL')"  } )
	EndIf
	
	If SX3->( MsSeek( "CAQ_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CAQ->CAQ_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CAQ_CODCTA' , "X3_RELACAO" , "TAFIniPad(CAQ->CAQ_IDCODC)"  } )
	EndIf
	
	If SX3->( MsSeek( "CAT_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CAT->CAT_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CAT_CODCTA' , "X3_RELACAO" , "TAFIniPad(CAT->CAT_IDCODC)"  } )
	EndIf
	
	If SX3->( MsSeek( "CH5_CTAREF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CH5->CH5_IDCTAR)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CH5_CTAREF' , "X3_RELACAO" , "TAFIniPad(CH5->CH5_IDCTAR)"  } )
	EndIf
	
	If SX3->( MsSeek( "CAE_CTAREF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CAE->CAE_IDCTAR)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CAE_CTAREF' , "X3_RELACAO" , "TAFIniPad(CAE->CAE_IDCTAR)"  } )
	EndIf
	
	If SX3->( MsSeek( "CAG_CTAREF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CAG->CAG_IDCTAR)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CAG_CTAREF' , "X3_RELACAO" , "TAFIniPad(CAG->CAG_IDCTAR)"  } )
	EndIf
	
	If SX3->( MsSeek( "CEH_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CEH->CEH_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CEH_CODCTA' , "X3_RELACAO" , "TAFIniPad(CEH->CEH_IDCODC)"  } )
	EndIf
	
	If SX3->( MsSeek( "CHE_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CHE->CHE_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CHE_CODCTA' , "X3_RELACAO" , "TAFIniPad(CHE->CHE_IDCODC)"  } )
	EndIf
	
	If SX3->( MsSeek( "CEZ_CODCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CEZ->CEZ_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CEZ_CODCTA' , "X3_RELACAO" , "TAFIniPad(CEZ->CEZ_IDCODC)"  } )
	EndIf
	
	If SX3->( MsSeek( "CHG_CODIGO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"TAFIniPad(CHG->CHG_IDCODC)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CHG_CODIGO' , "X3_RELACAO" , "TAFIniPad(CHG->CHG_IDCODC)"  } )
	EndIf
	
	If SX3->( MsSeek( "CGV_INDEST" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := "1"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CGV_INDEST' , "X3_RELACAO" , "1"  } )
	EndIf
	
	If SX3->( MsSeek( "CEM_CNPJ" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VALID := '(Vazio().Or.XFUNVldPJF("CEM_PESSOA", ,.T.))'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CEM_CNPJ' , "X3_VALID" , '(Vazio().Or.XFUNVldPJF("CEM_PESSOA", ,.T.))'  } )
	EndIf

	If SX3->( MsSeek( "CEM_NOMEMP" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VALID := "XFUNVld(2,.F.)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CEM_NOMEMP' , "X3_VALID" , "XFUNVld(2,.F.)"  } )
	EndIf
	
	If SX3->( MsSeek( "CRP_DAGEQU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"XFUNRelac(73)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CRP_DAGEQU' , "X3_RELACAO" , "XFUNRelac(73)"  } )
	EndIf
	
	If SX3->( MsSeek( "CRP_DCODAN" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"XFUNRelac(74)"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CRP_DCODAN' , "X3_RELACAO" , "XFUNRelac(74)"  } )
	EndIf
	
	If SX3->( MsSeek( "CFR_REGECF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TRIGGER := "S"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_REGECF' , "X3_TRIGGER" , "S"  } )
	EndIf
	
	// BLOCO K
	
	If SX3->( MsSeek( "T18_ID" ) )
		If RecLock( "SX3", .F. )
			//SX3->X3_TAMANHO	:=	36
			SX3->X3_RELACAO	:=	"TAFGeraID('TAF')"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T18_ID' , "X3_RELACAO" , "TAFGeraID('TAF')"  } )
	EndIf
	
	If SX3->( MsSeek( "T25_ID" ) )
		If RecLock( "SX3", .F. )
			//SX3->X3_TAMANHO	:=	36
			SX3->X3_RELACAO	:=	"TAFGeraID('TAF')"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T25_ID' , "X3_RELACAO" , "TAFGeraID('TAF')"  } )
	EndIf
	
	If SX3->( MsSeek( "T25_IDINSU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"Id. Insumo"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T25_IDINSU' , "X3_TITULO" , "Id. Insumo"  } )
	EndIf
	
	If SX3->( MsSeek( "T25_DESINS" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"Desc. Insumo"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T25_DESINS' , "X3_TITULO" , "Desc. Insumo"  } )
	EndIf
	
	// ALTERAÇÕES COMENTADAS POIS A TABELA C80 FOI DESCONTINUADA, DEVE SER USADA A TABELA C6R PARA CÓDIGOS DA RECEITA
	/*//Início Release 12.1.012 congelado
	If SX3->( MsSeek(  "C80_ITEM" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_PICTURE	:=	"@!"
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C80_ITEM' , "X3_RELACAO" , "XFUNRelac(48,'CM4_TRABAL')"  } )
	EndIf

	If SX3->( MsSeek(  "C80_PERIDC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_PICTURE	:=	"@!"
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM4_DTRABA' , "X3_RELACAO" , "XFUNRelac(48,'CM4_TRABAL')"  } )
	EndIf

	If SX3->( MsSeek(  "C80_PERAFG" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_PICTURE	:=	"@!"
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM4_DTRABA' , "X3_RELACAO" , "XFUNRelac(48,'CM4_TRABAL')"  } )
	EndIf

	If SX3->( MsSeek(  "C80_DENOMI" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_PICTURE	:=	"@!"
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM4_DTRABA' , "X3_RELACAO" , "XFUNRelac(48,'CM4_TRABAL')"  } )
	EndIf*/

	If SX3->( MsSeek(  "C1E_MATRIZ" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VALID	:=	"TafVldMatz()"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1E_MATRIZ' , "X3_VALID" , "TafVldMatz()"  } )
	EndIf

	If SX3->( MsSeek(  "CUW_CODSCP" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VALID	:=	'xFunVldCmp("C1E",5) .and. TafVldSCP()'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CUW_CODSCP' , "X3_VALID" , 'xFunVldCmp("C1E",5) .and. TafVldSCP()'  } )
	EndIf

	If SX3->( MsSeek(  "CUW_DECSCP" ) )
		If RecLock( "SX3", .F. )
			//SX3->X3_TAMANHO	:=	220
			SX3->X3_TITULO	:=	"Descr. SCP"
			SX3->X3_RELACAO	:=	'Iif(!Empty(CUW->CUW_CODSCP),Posicione("C1E",5,xFilial("C1E")+CUW->CUW_CODSCP,"AllTrim(C1E_CODFIL)+' + "'"  + ' - ' + "'" + '+C1E_NOME"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CUW_DECSCP' , "X3_TITULO" , "Descr. SCP"  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CUW_DECSCP' , "X3_RELACAO" , 'Iif(!Empty(CUW->CUW_CODSCP),Posicione("C1E",5,xFilial("C1E")+CUW->CUW_CODSCP,"AllTrim(C1E_CODFIL)+' + "'"  + ' - ' + "'" + '+C1E_NOME"),"")'  } )
	EndIf

	If SX3->( MsSeek(  "CFR_REGECF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_PICTURE	:=	"@!"
			SX3->X3_VALID		:=	'Pertence(" 123456")'
			SX3->X3_TRIGGER	:=	""
			SX3->X3_BROWSE	:=	"N"
			SX3->X3_VISUAL	:=	"V"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_REGECF' , "X3_PICTURE" , "@!"  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_REGECF' , "X3_VALID" , 'Pertence(" 123456")'  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_REGECF' , "X3_TRIGGER" , ""  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_REGECF' , "X3_BROWSE" , "N"  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_REGECF' , "X3_VISUAL" , "V"  } )
	EndIf

	If SX3->( MsSeek(  "CFR_CODLAN" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_CODLAN' , "X3_BROWSE" , "N"  } )
	EndIf

	If SX3->( MsSeek(  "CFR_TRIBUT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL	:=	"V"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_TRIBUT' , "X3_VISUAL" , "V"  } )
	EndIf

	If SX3->( MsSeek(  "CFR_IDECTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->X3_CBOX		:=	"1=e-Lalur;2=e-Lacs"
			SX3->X3_CBOXSPA	:=	"1=e-Lalur;2=e-Lacs"
			SX3->X3_CBOXENG	:=	"1=e-Lalur;2=e-Lacs"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_IDECTA' , "X3_BROWSE" , "N"  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFR_IDECTA' , "X3_CBOX" , "1=e-Lalur;2=e-Lacs"  } )
	EndIf

	If SX3->( MsSeek( "T0J_TPTRIB" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := "xFunRelac()"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "T0J_TPTRIB", "X3_RELACAO", "xFunRelac()" } )
	EndIf

	If SX3->( MsSeek( "T0P_DPROCE" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'xFunRelac(61,"T0P_IDPROC")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "T0P_DPROCE", "X3_RELACAO", 'xFunRelac(61,"T0P_IDPROC")' } )
	EndIf

	//Final Release 12.1.012 congelado

EndIf 

//Release 12.1.008
//Devido ao release 12.1.8 nao possuir marca ( será expedido com a marca 12.1.7 ) a alteração
//abaixo será migrada para a validação "007"
/*If cRelease == "008"

	If SX3->( MsSeek( "CFR_REGECF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TRIGGER := "S"
			SX3->( MsUnlock() )
		EndIf
	EndIf

EndIf*/

//Release 12.1.014
If cRelease == "014"
	If SX3->( MsSeek( "C3H_VTXAD" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Vlr Ad Valor"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3H_VTXAD' , "X3_TITULO" , "Vlr Ad Valor"  } )
	EndIf
//EndIf

//If cRelease == "016"
	If SX3->( MsSeek( "T0Q_DCODAM" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'XFUNRelac()'
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T0Q_DCODAM' , "X3_RELACAO", 'XFUNRelac()'  } )
	EndIf
EndIf

If cRelease == "016" .Or. cRelease == "017" 
	If SX3->( MsSeek( "T1U_NRRIC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"Nr DNI"
			SX3->X3_DESCRIC	:=	"Nr.Doc.Nac.Ident"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_NRRIC' , "X3_TITULO"  , "Nr DNI" })
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_NRRIC' , "X3_DESCRIC" , "Nr.Doc.Nac.Ident" })
	EndIf

	If SX3->( MsSeek( "T1U_OREMRI" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"OrgUF EmiRIC"
			SX3->X3_DESCRIC	:=	"Org.UF.Emis.RIC"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_OREMRI' , "X3_TITULO"  , "OrgUF EmiRIC" })
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_OREMRI' , "X3_DESCRIC" , "Org.UF.Emis.RIC" })
	EndIf

	If SX3->( MsSeek( "T1U_OREMRG" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"OrgUF EmiRG"
			SX3->X3_DESCRIC	:=	"Org.UF.Emis.RG"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_OREMRG' , "X3_TITULO"  , "OrgUF EmiRG" })
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_OREMRG' , "X3_DESCRIC" , "Org.UF.Emis.RG" })
	EndIf

	If SX3->( MsSeek( "T1U_OREMRN" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"OrgUF EmiRNE"
			SX3->X3_DESCRIC	:=	"Org.UF.Emis.RNE"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_OREMRN' , "X3_TITULO"  , "OrgUF EmiRNE" })
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_OREMRN' , "X3_DESCRIC" , "Org.UF.Emis.RNE" })
	EndIf
	
	If SX3->( MsSeek( "T1U_OREMOC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"OrgUF EmiOC"
			SX3->X3_DESCRIC	:=	"Org.UF.Emis.OC"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_OREMOC' , "X3_TITULO"  , "OrgUF EmiOC" })
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_OREMOC' , "X3_DESCRIC" , "Org.UF.Emis.OC" })
	EndIf
EndIf

//Release 12.1.016
if cRelease >= "016"

	If SX3->( MsSeek( "C9L_DCODCA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:= 'XFUNRelac(87,"C9L_TRABAL")' 
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C9L_DCODCA' , "X3_RELACAO" , 'XFUNRelac(87,"C9L_TRABAL")'  } )
	EndIf

	If SX3->( MsSeek( "C9L_DTRABA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:= 'IIF(!INCLUI .AND. !EMPTY(C9L->C9L_TRABAL),Posicione("C9V",1,xFilial("C9V")+C9L->C9L_TRABAL,"C9V_MATRIC"),"") ' 
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C9L_DTRABA' , "X3_RELACAO" , 'IIF(!INCLUI .AND. !EMPTY(C9L->C9L_TRABAL),Posicione("C9V",1,xFilial("C9V")+C9L->C9L_TRABAL,"C9V_MATRIC"),"") '  } )
	EndIf

	If SX3->( MsSeek( "T09_DFATRI" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:= 'Iif(!INCLUI .and. !Empty(T09->T09_FATRIS),Posicione("T3E",1,xFilial("T3E")+T09->T09_FATRIS,' + '"T3E_CODIGO+' + "' – '" + '+T3E_DESCRI"),"")' 
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T09_DFATRI' , "X3_RELACAO" , 'Iif(!INCLUI .and. !Empty(T09->T09_FATRIS),Posicione("T3E",1,xFilial("T3E")+T09->T09_FATRIS,' + '"T3E_CODIGO+' + "' – '" + '+T3E_DESCRI"),"")'  } )
	EndIf

	If SX3->( MsSeek( "C1G_TPPROC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Tp. Processo"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1G_TPPROC' , "X3_TITULO" , "Tp. Processo"  } )
	EndIf

	If SX3->( MsSeek( "C0R_CODDA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf

		aAdd( aUpdTask, { cEmpAnt, "SX3", "C0R_CODDA", "X3_VISUAL", "V" } )
	EndIf

	If SX3->( MsSeek( "C0R_DCODRE" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := "TAF027Init()"
			SX3->( MsUnlock() )
		EndIf

		aAdd( aUpdTask, { cEmpAnt, "SX3", "C0R_DCODRE", "X3_RELACAO", "TAF027Init()" } )
	EndIf

	If SX3->( MsSeek( "C91_PROTUL" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C91_PROTUL", "X3_VISUAL", "V" } )
	EndIf
	
	If SX3->( MsSeek( "C91_ID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'TAFGeraID("TAF")'
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C91_ID", "X3_RELACAO", 'TAFGeraID("TAF")' } )
	EndIf	
	
	If SX3->( MsSeek( "C9V_DMUN" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DMUN", "X3_VISUAL", "V" } )
	EndIf
	
	If SX3->( MsSeek( "C9V_DGRINS" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DGRINS", "X3_VISUAL", "V" } )
	EndIf	

	If SX3->( MsSeek( "C9V_DCODPA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DCODPA", "X3_VISUAL", "V" } )
	EndIf
			
	If SX3->( MsSeek( "C9V_DCODUF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DCODUF", "X3_VISUAL", "V" } )
	EndIf
	
	If SX3->( MsSeek( "C9V_DCODMU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DCODMU", "X3_VISUAL", "V" } )
	EndIf	
				
	If SX3->( MsSeek( "C9V_DPAINA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DPAINA", "X3_VISUAL", "V" } )
	EndIf	
					
	If SX3->( MsSeek( "C9V_DUFCTP" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DUFCTP", "X3_VISUAL", "V" } )
	EndIf	
	
	If SX3->( MsSeek( "C9V_DUFCN" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DUFCN", "X3_VISUAL", "V" } )
	EndIf	
						
	If SX3->( MsSeek( "C9V_DPAIS" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DPAIS", "X3_VISUAL", "V" } )
	EndIf
							
	If SX3->( MsSeek( "C9V_DUF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DUF", "X3_VISUAL", "V" } )
	EndIf

	If SX3->( MsSeek( "C9V_DMUN" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DMUN", "X3_VISUAL", "V" } )
	EndIf
									
	If SX3->( MsSeek( "C9V_DTPLOG" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DTPLOG", "X3_VISUAL", "V" } )
	EndIf
										
	If SX3->( MsSeek( "C9V_DCONTE" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_DCONTE", "X3_VISUAL", "V" } )
	EndIf

	If SX3->( MsSeek( "T2E_DTPDE" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "T2E_DTPDE", "X3_VISUAL", "V" } )
	EndIf

	If SX3->( MsSeek( "CUP_DMOTVA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DMOTVA", "X3_VISUAL", "V" } )
	EndIf		
	
	If SX3->( MsSeek( "CUP_DNPRJE" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DNPRJE", "X3_VISUAL", "V" } )
	EndIf	

	If SX3->( MsSeek( "CUP_DCODCA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DCODCA", "X3_VISUAL", "V" } )
	EndIf	

	If SX3->( MsSeek( "CUP_DCODFU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DCODFU", "X3_VISUAL", "V" } )
	EndIf	

	If SX3->( MsSeek( "CUP_DCODCG" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DCODCG", "X3_VISUAL", "V" } )
	EndIf

	If SX3->( MsSeek( "CUP_DCODCB" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DCODCB", "X3_VISUAL", "V" } )
	EndIf

	If SX3->( MsSeek( "CUP_DESCAR" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DESCAR", "X3_VISUAL", "V" } )
	EndIf

	If SX3->( MsSeek( "CUP_DSCTPL" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DSCTPL", "X3_VISUAL", "V" } )
	EndIf			
	
	If SX3->( MsSeek( "CUP_DUFTRD" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DUFTRD", "X3_VISUAL", "V" } )
	EndIf	

	If SX3->( MsSeek( "CUP_DSCMTD" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )	
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DSCMTD", "X3_VISUAL", "V" } )
	EndIf	

	If SX3->( MsSeek( "CUP_DALVJU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )	
		EndIf
		
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CUP_DALVJU", "X3_VISUAL", "V" } )
	EndIf	

	If SX3->( MsSeek( "CRQ_DCODHO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )	
		EndIf
		
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CRQ_DCODHO", "X3_VISUAL", "V" } )
	EndIf	
	
	If SX3->( MsSeek( "C9V_PROTUL" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )	
		EndIf
		
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9V_PROTUL", "X3_VISUAL", "V" } )
	EndIf	

	If SX3->( MsSeek( "C9Q_DCODCA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'XFUNRelac(87,"C9Q_TRABAL")'                                                                                                     
			SX3->( MsUnlock() )	
		EndIf
		
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9Q_DCODCA", "X3_RELACAO", 'XFUNRelac(87,"C9Q_TRABAL")' } )
	EndIf	
	
	If SX3->( MsSeek( "LE2_DRUBR" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'XFUNRelac()'
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'LE2_DRUBR' , "X3_RELACAO", 'XFUNRelac()'  } )
	EndIf
	
	If SX3->( MsSeek( "LE4_DRUBR" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'XFUNRelac()'
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'LE4_DRUBR' , "X3_RELACAO", 'XFUNRelac()'  } )
	EndIf
	
	If SX3->( MsSeek( "T6Q_DRUBR" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'XFUNRelac()'
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T6Q_DRUBR' , "X3_RELACAO", 'XFUNRelac()'  } )
	EndIf
	
	If SX3->( MsSeek( "T6R_DRUBR" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'XFUNRelac()'
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T6R_DRUBR' , "X3_RELACAO", 'XFUNRelac()'  } )
	EndIf
	
	If SX3->( MsSeek( "T5Y_DRUBR" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'XFUNRelac()'
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T5Y_DRUBR' , "X3_RELACAO", 'XFUNRelac()'  } )
	EndIf

	If SX3->( MsSeek( "C9Q_DTRABA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI .AND. !EMPTY(C9Q->C9Q_TRABAL),Posicione("C9V",1,xFilial("C9V")+C9Q->C9Q_TRABAL,"C9V_MATRIC"),"")'                     
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C9Q_DTRABA' , "X3_RELACAO" , 'IF(!INCLUI .AND. !EMPTY(C9Q->C9Q_TRABAL),Posicione("C9V",1,xFilial("C9V")+C9Q->C9Q_TRABAL,"C9V_MATRIC"),"")' } )
	EndIf	

	If SX3->( MsSeek( "T3P_ID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'TAFGeraID("TAF")'
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "T3P_ID", "X3_RELACAO", 'TAFGeraID("TAF")' } )
	EndIf	

	If SX3->( MsSeek( "CRN_NPROCJ" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'IF(!INCLUI.AND.!EMPTY(CRN->CRN_IDPROC),POSICIONE("C1G",8, xFilial("C1G")+CRN->CRN_IDPROC +"1","C1G->C1G_NUMPRO"),"")'
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CRN_NPROCJ", "X3_RELACAO", 'IF(!INCLUI.AND.!EMPTY(CRN->CRN_IDPROC),POSICIONE("C1G",8, xFilial("C1G")+CRN->CRN_IDPROC +"1","C1G->C1G_NUMPRO"),"")' } )
	EndIf	
	
	If SX3->( MsSeek( "CM0_TPACID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_CBOX 	:= ''
			SX3->X3_CBOXSPA := ''
			SX3->X3_CBOXENG := ''
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CM0_TPACID", "X3_CBOX", '' } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CM0_TPACID", "X3_CBOXSPA", '' } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CM0_TPACID", "X3_CBOXENG", '' } )
    EndIf 
	
	If SX3->( MsSeek( "T1U_NOME" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'XFUNRelac()'
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_NOME' , "X3_RELACAO", 'XFUNRelac()'  } )
	EndIf
	
	If SX3->( MsSeek( "T1V_NOME" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'XFUNRelac()'
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1V_NOME' , "X3_RELACAO", 'XFUNRelac()'  } )
	EndIf
	
	If SX3->( MsSeek( "T0F_NOME" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'XFUNRelac()'
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T0F_NOME' , "X3_RELACAO", 'XFUNRelac()'  } )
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
	
	If SX3->( MsSeek( "CH5_CTAREF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_INIBRW := ''
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CH5_CTAREF' , "X3_INIBRW" , ''  } )
	EndIf
	
	If SX3->( MsSeek( "CH5_DCTARE" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_INIBRW := ''
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CH5_DCTARE' , "X3_INIBRW" , ''  } )
	EndIf     

	If SX3->( MsSeek( "C9M_DCODRU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	"XFUNRELAC(89)"			
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C9M_DCODRU' , "X3_RELACAO"  , 'XFUNRELAC(89)' })
	EndIf            		
endif

If cRelease >= "017"

	If SX3->( MsSeek(  "CM6_CODCID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_CODCID' , "X3_BROWSE" , "N"  } )
	EndIf
	
	If SX3->( MsSeek(  "CM6_DCODCID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_DCODCID' , "X3_BROWSE" , "N"  } )
	EndIf
	
	If SX3->( MsSeek(  "CM6_DIASAF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_DIASAF' , "X3_BROWSE" , "N"  } )
	EndIf
	
	If SX3->( MsSeek(  "CM6_IDPROF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_IDPROF' , "X3_BROWSE" , "N"  } )
	EndIf
	
	If SX3->( MsSeek(  "CM6_DIDPRO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_DIDPRO' , "X3_BROWSE" , "N"  } )
	EndIf
	
	If SX3->( MsSeek(  "CM6_STATUS" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_STATUS' , "X3_BROWSE" , "N"  } )
	EndIf
	
	If SX3->( MsSeek(  "CM6_FMOTAF" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_FMOTAF' , "X3_BROWSE" , "N"  } )
	EndIf
	
	If SX3->( MsSeek(  "CM6_DFMOTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_DFMOTA' , "X3_BROWSE" , "N"  } )
	EndIf
	
	If SX3->( MsSeek(  "CM6_OBSFIM" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_OBSFIM' , "X3_BROWSE" , "N"  } )
	EndIf
	
	If SX3->( MsSeek(  "CM6_STAFIM" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_STAFIM' , "X3_BROWSE" , "N"  } )
	EndIf

	If SX3->( MsSeek(  "CM6_DFUNC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"S"
			SX3->X3_INIBRW	:=	'Posicione("C9V",1,xFilial("C9V",CM6->CM6_FILIAL)+CM6->CM6_FUNC,"C9V_NOME")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_DFUNC' , "X3_BROWSE" , "S"  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CM6_DFUNC' , "X3_INIBRW" , 'Posicione("C9V",1,xFilial("C9V",CM6->CM6_FILIAL)+CM6->CM6_FUNC,"C9V_NOME")' } )
	EndIf

	If SX3->( MsSeek( "T1V_NIS" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL  := "V"
			SX3->X3_CONTEXT := "R"
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1V_NIS' , "X3_CONTEXT", 'R'  } )
	EndIf
	
	If SX3->( MsSeek( "T1U_NIS" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL  := "V"
			SX3->X3_CONTEXT := "R"
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T1U_NIS' , "X3_CONTEXT", 'R'  } )
	EndIf

	If SX3->( MsSeek( "CMF_NRPROC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_F3 := ""
			SX3->X3_TRIGGER := ""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMF_NRPROC", "X3_F3", "REMOVIDO" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMF_NRPROC", "X3_TRIGGER", "REMOVIDO" } )
	EndIf
	
	If SX3->( MsSeek( "CMF_NRLEIJ" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_CBOX := ""
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CMF_NRLEIJ' , "X3_CBOX", ''  } )
	EndIf
	
	If SX3->( MsSeek( "CUP_DNPRJE" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := 'Iif(!INCLUI,Posicione("C1G",8,xFilial("C1G")+CUP->CUP_NPROJE+"1","C1G_TPPROC+' + "'"  + ' - ' + "'" + '+C1G_NUMPRO"),"")'
			SX3->( MsUnlock() )
		EndIf   
		aAdd( aUpdTask , { cEmpAnt, "SX3", 'CUP_DNPRJE', "X3_RELACAO", 'Iif(!INCLUI,Posicione("C1G",8,xFilial("C1G")+CUP->CUP_NPROJE+"1","C1G_TPPROC+' + "'"  + ' - ' + "'" + '+C1G_NUMPRO"),"")' } )
	EndIf		
	
	If SX3->( MsSeek( "CUP_MOTCON" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"Hipot. Legal"
			SX3->X3_DESCRIC	:=	"Hipotese Legal Contrat."
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CUP_MOTCON' , "X3_TITULO"  , "Hipot. Legal"  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CUP_MOTCON' , "X3_DESCRIC" , "Hipotese Legal Contrat."  } )
	EndIf
	
	If SX3->( MsSeek( "CUP_TPINTT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"Tp.Insc.Est."
			SX3->X3_DESCRIC	:=	"Tipo Insc. Estab. Vincul."
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CUP_TPINTT' , "X3_TITULO"  , "Tp.Insc.Est."  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CUP_TPINTT' , "X3_DESCRIC" , "Tipo Insc. Estab. Vincul."  } )
	EndIf
	
	If SX3->( MsSeek( "CUP_NRINTT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"Nr.Insc.Est."
			SX3->X3_DESCRIC	:=	"Núm. Inscr. Estab. Vincul"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CUP_NRINTT' , "X3_TITULO"  , "Nr.Insc.Est."  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CUP_NRINTT' , "X3_DESCRIC" , "Núm. Inscr. Estab. Vincul"  } )
	EndIf

	If SX3->( MsSeek( "T0X_ID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'TafGeraID("TAF")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T0X_ID' , "X3_RELACAO" , 'TafGeraID("TAF")'  } )
	EndIf

	If SX3->( MsSeek( "CMK_DCODRU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:= 'Iif(!INCLUI.and.!Empty(CMK->CMK_CODRUB),Posicione("C8R",1,xFilial("C8R")+CMK->CMK_CODRUB,"RTRIM(C8R_CODRUB)+' + "'"  + '–'   + "'" + '+C8R_DESRUB"),"")' 
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CMK_DCODRU' , "X3_RELACAO" , 'Iif(!INCLUI.and.!Empty(CMK->CMK_CODRUB),Posicione("C8R",1,xFilial("C8R")+CMK->CMK_CODRUB,"RTRIM(C8R_CODRUB)+' + "'"  + '–'   + "'" + '+C8R_DESRUB"),"")'  } )
	EndIf

	If SX3->( MsSeek(  "T71_CODIGO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL	:=	"A"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T71_CODIGO' , "X3_VISUAL" , "A"  } )
	EndIf
	
	If SX3->( MsSeek(  "T71_DESCRI" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL	:=	"A"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T71_DESCRI' , "X3_VISUAL" , "A"  } )
	EndIf
	
	If SX3->( MsSeek(  "T71_CONV" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VISUAL	:=	"A"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T71_CONV' , "X3_VISUAL" , "A"  } )
	EndIf
	
	If SX3->( MsSeek(  "C4X_DESIPM" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO :=	'IF(!INCLUI.AND.!EMPTY(C4X->C4X_CODIPM),POSICIONE("LF0",1,xFilial("LF0")+C4X->C4X_CODIPM,"LF0_DESCRI"),"")'									
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4X_DESIPM' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C4X->C4X_CODIPM),POSICIONE("LF0",1,xFilial("LF0")+C4X->C4X_CODIPM,"LF0_DESCRI"),"")'  } )
	EndIf
	
	FAtualID36("018", aUpdTask) 
	
	If SX3->( MsSeek( "T20_QTDMOV" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO	:=	"Qtd.Mov. Ori"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T20_QTDMOV' , "X3_TITULO" , "Qtd.Mov. Ori"  } )
	EndIf
	If SX3->( MsSeek( "C4I_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(C4I->C4I_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C4I->C4I_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4I_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C4I->C4I_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C4I->C4I_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "C58_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(C58->C58_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C58->C58_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C58_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C58->C58_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C58->C58_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "C5M_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(C5M->C5M_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C5M->C5M_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5M_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C5M->C5M_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C5M->C5M_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf

	If SX3->( MsSeek( "C6M_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(C6M->C6M_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C6M->C6M_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C6M_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C6M->C6M_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C6M->C6M_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "C7J_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(C7J->C7J_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C7J->C7J_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7J_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C7J->C7J_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C7J->C7J_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf	
	
	If SX3->( MsSeek( "C7K_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(C7K->C7K_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C7K->C7K_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7K_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C7K->C7K_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C7K->C7K_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "CA9_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(CA9->CA9_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+CA9->CA9_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CA9_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(CA9->CA9_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+CA9->CA9_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "CAA_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(CAA->CAA_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+CAA->CAA_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CAA_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(CAA->CAA_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+CAA->CAA_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "C82_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(C82->C82_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C82->C82_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C82_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C82->C82_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C82->C82_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "C85_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(C85->C85_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C85->C85_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C85_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C85->C85_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C85->C85_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "CAD_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(CAD->CAD_CTA),POSICIONE("C1O",3,xFilial("C1O")+CAD->CAD_CTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CAD_DCTA' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C82->C82_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C82->C82_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "CAF_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(CAF->CAF_CTA),POSICIONE("C1O",3,xFilial("C1O")+CAF->CAF_CTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CAF_DCTA' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(CAF->CAF_CTA),POSICIONE("C1O",3,xFilial("C1O")+CAF->CAF_CTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "CEQ_DCTA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(CEQ->CEQ_CTA),POSICIONE("C1O",3,xFilial("C1O")+CEQ->CEQ_CTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CEQ_DCTA' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(CEQ->CEQ_CTA),POSICIONE("C1O",3,xFilial("C1O")+CEQ->CEQ_CTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "CHB_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(CHB->CHB_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+CHB->CHB_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CHB_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(CHB->CHB_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+CHB->CHB_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "T0O_DCONTC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(T0O->T0O_IDCC),POSICIONE("C1O",3,xFilial("C1O")+T0O->T0O_IDCC,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T0O_IDCC' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(T0O->T0O_IDCC),POSICIONE("C1O",3,xFilial("C1O")+T0O->T0O_IDCC,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf

	If SX3->( MsSeek( "C3B_DCODPA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(C3B->C3B_CODPAR),POSICIONE("C1H",5,xFilial("C1H")+C3B->C3B_CODPAR,' + '"TRIM(C1H_CODPAR)+' + "' - '" + '+C1H_NOME"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3B_CODPAR' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C3B->C3B_CODPAR),POSICIONE("C1H",5,xFilial("C1H")+C3B->C3B_CODPAR,' + '"TRIM(C1H_CODPAR)+' + "' - '" + '+C1H_NOME"),"")' } )
	EndIf
	
	If SX3->( MsSeek( "T31_NOME" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(T31->T31_CODPAR),POSICIONE("C1H",5,xFilial("C1H")+T31->T31_CODPAR,' + '"TRIM(C1H_CODPAR)+' + "' - '" + '+C1H_NOME"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T31_CODPAR' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(T31->T31_CODPAR),POSICIONE("C1H",5,xFilial("C1H")+T31->T31_CODPAR,' + '"TRIM(C1H_CODPAR)+' + "' - '" + '+C1H_NOME"),"")' } )
	EndIf

	If SX3->( MsSeek( "C3B_DCODCT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IF(!INCLUI.AND.!EMPTY(C3B->C3B_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C3B->C3B_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3B_DCODCT' , "X3_RELACAO" , 'IF(!INCLUI.AND.!EMPTY(C3B->C3B_CODCTA),POSICIONE("C1O",3,xFilial("C1O")+C3B->C3B_CODCTA,' + '"TRIM(C1O_CODIGO)+' + "' - '" + '+C1O_DESCRI"),"")' } )
	EndIf

	//Reinf R-2030
	If SX3->( MsSeek( "C9B_FILIAL" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_PICTURE := "@!"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_FILIAL", "X3_PICTURE" , "@!" } )
	EndIf

	If SX3->( MsSeek( "C9B_ID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_DESCRIC := "Identificador do Registro"
			SX3->X3_RELACAO := 'TAFGeraID( "TAF" )'
			SX3->X3_BROWSE := "N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_ID", "X3_DESCRIC" , "Identificador do Registro" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_ID", "X3_RELACAO" , 'TAFGeraID( "TAF" )' } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_ID", "X3_BROWSE" , "N" } )
	EndIf

	If SX3->( MsSeek( "C9B_VERSAO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Id Ver Reg"
			SX3->X3_DESCRIC := "Id da Versão do Registro"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_VERSAO", "X3_TITULO" , "Id Ver Reg" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_VERSAO", "X3_DESCRIC" , "Id da Versão do Registro" } )
	EndIf

	If SX3->( MsSeek( "C9B_INDAPU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE := "N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_INDAPU", "X3_BROWSE" , "N" } )
	EndIf

	If SX3->( MsSeek( "C9B_PERAPU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Per Apuração"
			SX3->X3_DESCRIC := "Período de Apuração"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_PERAPU", "X3_TITULO" , "Per Apuração" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_PERAPU", "X3_DESCRIC" , "Período de Apuração" } )
	EndIf

	If SX3->( MsSeek( "C9B_VERANT" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Id Ver Ant"
			SX3->X3_DESCRIC := "Id Versão Anterior Reg"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_VERANT", "X3_TITULO" , "Id Ver Ant" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_VERANT", "X3_DESCRIC" , "Id Versão Anterior Reg" } )
	EndIf

	If SX3->( MsSeek( "C9B_STATUS" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Status"
			SX3->X3_DESCRIC := "Status do Registro"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_STATUS", "X3_TITULO" , "Status" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_STATUS", "X3_DESCRIC" , "Status do Registro" } )
	EndIf

	If SX3->( MsSeek( "C9B_PROTUL" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Recibo"
			SX3->X3_DESCRIC := "Recibo da Transmissão"
			SX3->X3_BROWSE := "N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_PROTUL", "X3_TITULO" , "Recibo" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_PROTUL", "X3_DESCRIC" , "Recibo da Transmissão" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_PROTUL", "X3_BROWSE" , "N" } )
	EndIf

	If SX3->( MsSeek( "C9B_PROTPN" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Recibo Ant"
			SX3->X3_DESCRIC := "Recibo Trans Anterior"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_PROTPN", "X3_TITULO" , "Recibo Ant" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_PROTPN", "X3_DESCRIC" , "Recibo Trans Anterior" } )
	EndIf

	If SX3->( MsSeek( "C9B_EVENTO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Id Evento"
			SX3->X3_DESCRIC := "Identificação do Evento"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_EVENTO", "X3_TITULO" , "Id Evento" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_EVENTO", "X3_DESCRIC" , "Identificação do Evento" } )
	EndIf

	If SX3->( MsSeek( "C9B_ATIVO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Reg Ativo"
			SX3->X3_DESCRIC := "Registro Ativo"
			SX3->X3_PICTURE := ""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_ATIVO", "X3_TITULO" , "Reg Ativo" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_ATIVO", "X3_DESCRIC" , "Registro Ativo" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9B_ATIVO", "X3_PICTURE" , "" } )
	EndIf
	
	If SX3->(MsSeek("C9B_NRINSC"))
		If RecLock("SX3", .F.)
			SX3->X3_BROWSE := "S"
			SX3->(MsUnlock())
		EndIf
		aAdd(aUpdTask, {cEmpAnt, "SX3", "C9B_NRINSC", "X3_BROWSE" , "S"})
	EndIf

	If SX3->( MsSeek( "C9G_FILIAL" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_PICTURE := "@!"
			SX3->X3_BROWSE := "S"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_FILIAL", "X3_PICTURE" , "@!" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_FILIAL", "X3_BROWSE" , "S" } )
	EndIf

	If SX3->( MsSeek( "C9G_ID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_DESCRIC := "Identificador do Registro"
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_ID", "X3_DESCRIC" , "Identificador do Registro" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_ID", "X3_VISUAL" , "V" } )
	EndIf

	If SX3->( MsSeek( "C9G_VERSAO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Id Ver Reg"
			SX3->X3_DESCRIC := "Id da Versão do Registro"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_VERSAO", "X3_TITULO" , "Id Ver Reg" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_VERSAO", "X3_DESCRIC" , "Id da Versão do Registro" } )
	EndIf

	If SX3->( MsSeek( "C9G_CNPJOR" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "CNPJ Repasse"
			SX3->X3_DESCRIC := "CNPJ Emp Repasse Recursos"
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_CNPJOR", "X3_TITULO" , "CNPJ Repasse" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_CNPJOR", "X3_DESCRIC" , "CNPJ Emp Repasse Recursos" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_CNPJOR", "X3_VISUAL" , "V" } )
	EndIf

	If SX3->( MsSeek( "C9G_VLREPA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Vlr Brut Rec"
			SX3->X3_DESCRIC := "Valor Bruto Recebido"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_VLREPA", "X3_TITULO" , "Vlr Brut Rec" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9G_VLREPA", "X3_DESCRIC" , "Valor Bruto Recebido" } )
	EndIf

	If SX3->( MsSeek( "C9H_FILIAL" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_PICTURE := "@!"
			SX3->X3_BROWSE := "S"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9H_FILIAL", "X3_PICTURE" , "@!" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9H_FILIAL", "X3_BROWSE" , "S" } )
	EndIf

	If SX3->( MsSeek( "C9H_ID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_DESCRIC := "Identificador do Registro"
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9H_ID", "X3_DESCRIC" , "Identificador do Registro" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9H_ID", "X3_VISUAL" , "V" } )
	EndIf

	If SX3->( MsSeek( "C9H_VERSAO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Id Ver Reg"
			SX3->X3_DESCRIC := "Id da Versão do Registro"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9H_VERSAO", "X3_TITULO" , "Id Ver Reg" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9H_VERSAO", "X3_DESCRIC" , "Id da Versão do Registro" } )
	EndIf

	//Reinf R-2040
	If SX3->( MsSeek( "C9I_FILIAL" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_PICTURE := "@!"
			SX3->X3_BROWSE := "S"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_FILIAL", "X3_PICTURE" , "@!" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_FILIAL", "X3_BROWSE" , "S" } )
	EndIf

	If SX3->( MsSeek( "C9I_ID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_DESCRIC := "Identificador do Registro"
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_ID", "X3_DESCRIC" , "Identificador do Registro" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_ID", "X3_VISUAL" , "V" } )
	EndIf

	If SX3->( MsSeek( "C9I_VERSAO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Id Ver Reg"
			SX3->X3_DESCRIC := "Id da Versão do Registro"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_VERSAO", "X3_TITULO" , "Id Ver Reg" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_VERSAO", "X3_DESCRIC" , "Id da Versão do Registro" } )
	EndIf

	If SX3->( MsSeek( "C9I_CNPJAD" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "CNPJ Ass Des"
			SX3->X3_DESCRIC := "CNPJ Associação Desp"
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_CNPJAD", "X3_TITULO" , "CNPJ Ass Des" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_CNPJAD", "X3_DESCRIC" , "CNPJ Associação Desp" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_CNPJAD", "X3_VISUAL" , "V" } )
	EndIf

	If SX3->( MsSeek( "C9I_VLREPA" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Vlr Brut Rep"
			SX3->X3_DESCRIC := "Valor Bruto Repassado"
			SX3->X3_VISUAL := "A"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_VLREPA", "X3_TITULO" , "Vlr Brut Rep" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_VLREPA", "X3_DESCRIC" , "Valor Bruto Repassado" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9I_VLREPA", "X3_VISUAL" , "A" } )
	EndIf

	//Reinf R-2020
	If SX3->( MsSeek( "CMN_ID" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_DESCRIC := "Identificador do Registro"
			SX3->X3_RELACAO := 'TAFGeraID( "TAF" )'
			SX3->X3_BROWSE := "N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_ID", "X3_DESCRIC" , "Identificador do Registro" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_ID", "X3_RELACAO" , 'TAFGeraID( "TAF" )' } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_ID", "X3_BROWSE" , "N" } )
	EndIf
	
	If SX3->( MsSeek( "CMN_VERSAO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Id Ver Reg"
			SX3->X3_DESCRIC := "Id da Versão do Registro"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_VERSAO", "X3_TITULO"  , "Id Ver Reg" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_VERSAO", "X3_DESCRIC" , "Id da Versão do Registro" } )
	EndIf
	
	If SX3->( MsSeek( "CMN_PERAPU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Per Apuração"
			SX3->X3_DESCRIC := "Período da Apuração"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_PERAPU", "X3_TITULO"  , "Per Apuração" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_PERAPU", "X3_DESCRIC" , "Período da Apuração" } )
	EndIf
	
	If SX3->( MsSeek( "CMN_INDAPU" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE := "N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_INDAPU", "X3_BROWSE"  , "N" } )
	EndIf
	
	If SX3->( MsSeek( "CMN_PROTUL" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Recibo"
			SX3->X3_DESCRIC := "Recibo da Transmissão"
			SX3->X3_BROWSE := "N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_PROTUL", "X3_TITULO"  , "Recibo" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_PROTUL", "X3_DESCRIC" , "Recibo da Transmissão" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_PROTUL", "X3_BROWSE"  , "N" } )
	EndIf

	If SX3->( MsSeek( "CMN_PROTPN" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Recibo Ant"
			SX3->X3_DESCRIC := "Recibo Trans Anterior"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_PROTPN", "X3_TITULO"  , "Recibo Ant" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_PROTPN", "X3_DESCRIC" , "Recibo Trans Anterior" } )
	EndIf
	
	If SX3->( MsSeek( "CMN_ATIVO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Reg Ativo"
			SX3->X3_DESCRIC := "Registro Ativo"
			SX3->X3_PICTURE := ""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_ATIVO", "X3_TITULO" , "Reg Ativo" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CMN_ATIVO", "X3_DESCRIC" , "Registro Ativo" } )
	EndIf
	
	If SX3->( MsSeek( "CRO_NUMDOC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Núm NF"
			SX3->X3_DESCRIC := "Número da Nota Fiscal"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CRO_NUMDOC", "X3_TITULO"  , "Num NF" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "CRO_NUMDOC", "X3_DESCRIC" , "Número da Nota Fiscal" } )
	EndIf

	If SX3->( MsSeek( "T94_EXCLUI" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO := "Ativo ?"
			SX3->X3_DESCRIC := "TAG com Controle Ativo"
			SX3->X3_CBOX		:=	"1=Sim, Prevalece Tag Enviada no Xml;2=Não, Mantém a Informação Existente no TAF"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "T94_EXCLUI", "X3_TITULO"  , "Ativo ?" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "T94_EXCLUI", "X3_DESCRIC" , "TAG com Controle Ativo" } )
		aAdd( aUpdTask ,{ cEmpAnt ,"SX3", "T94_EXCLUI" ,"X3_CBOX" , "1=Sim, Prevalece Tag Enviada no Xml;2=Não, Mantém a Informação Existente no TAF" } )
	EndIf
	
	If SX3->( MsSeek(  "T93_PADRAO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_TITULO  := "Comp. Padrão"
			SX3->X3_DESCRIC := "Comportamento Padrao Tags"			
			SX3->X3_CBOX	  := "1=Exclui Tags Não Enviadas no XML;2=Não Exclui Tags Não Enviadas no XML"			
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", "T93_PADRAO", "X3_TITULO"  , "Comp. Padrão" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", "T93_PADRAO", "X3_DESCRIC" , "Comportamento Padrao Tags" } )		
		aAdd( aUpdTask, { cEmpAnt, "SX3", 'T93_PADRAO', "X3_CBOX" 	 , "1=Exclui Tags Não Enviadas no XML;2=Não Exclui Tags Não Enviadas no XML" } )
	EndIf
	
	If SX3->( MsSeek(  "T93_ATIVO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO := "2"						
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T93_ATIVO' , "X3_RELACAO" , '"2"'  } )		
	EndIf

	If SX3->( MsSeek(  "C99_DESCRI" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C99_DESCRI' , "X3_BROWSE" , "N"  } )
	EndIf
	
	If SX3->( MsSeek(  "C20_DESOBR" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_RELACAO	:=	'IIF(!INCLUI .AND. !EMPTY(C20->C20_IDOBR),POSICIONE("T9C",1,XFILIAL("T9C")+C20->C20_IDOBR,"T9C_DSCOBR"),"")'
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C20_DESOBR' , "X3_RELACAO" , 'IIF(!INCLUI .AND. !EMPTY(C20->C20_IDOBR),POSICIONE("T9C",1,XFILIAL("T9C")+C20->C20_IDOBR,"T9C_DSCOBR"),"")'  } )
	EndIf	
	
	If SX3->( MsSeek( "CMR_ATIVO" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VALID	:= 'Pertence("12")'		
			SX3->X3_CBOX	:= "1=Sim;2=Nao"			
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", 'CMR_ATIVO', "X3_VALID", 'Pertence("12")' } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", 'CMR_ATIVO', "X3_CBOX" , "1=Sim;2=Nao"    } )
	EndIf  
	
   	If SX3->( MsSeek( "C1G_TPPROC" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VALID	:= 'Pertence(" 1234") .AND. VldChvProc("C1G_TPPROC")'		
			SX3->X3_CBOX	:= "1=Judicial;2=Administrativo;3=Número de Benefício (NB) do INSS;4=Processo FAP"			
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", 'C1G_TPPROC', "X3_VALID", 'Pertence(" 1234") .AND. VldChvProc("C1G_TPPROC")' } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", 'C1G_TPPROC', "X3_CBOX" , "1=Judicial;2=Administrativo;3=Número de Benefício (NB) do INSS;4=Processo FAP" } )
	EndIf
	
	If SX3->( MsSeek( "CM8_TPAVIS" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_VALID	:= 'Pertence(" 12456")'		
			SX3->X3_CBOX	:= "1=Redução 2 Hrs/Dia;2=Red. Dias Corridos;4=Não Dispensado;5=Empreg.Rural Red. um Dia por Semana;6=Acordo(Empregado e Empregador)"			
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt, "SX3", 'CM8_TPAVIS', "X3_VALID", 'Pertence(" 12456")' } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", 'CM8_TPAVIS', "X3_CBOX" , "1=Redução 2 Hrs/Dia;2=Red. Dias Corridos;4=Não Dispensado;5=Empreg.Rural Red. um Dia por Semana;6=Acordo(Empregado e Empregador)" } )
	EndIf 
	
	If SX3->( MsSeek( "V0L_PERAPU" ) ) .And. SX3->X3_BROWSE	<>	"N"
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'V0L_PERAPU' , "X3_BROWSE" , "N"  } )
	EndIf                  

	If SX3->( MsSeek(  "C1H_PPES" ) )
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->X3_VALID		:= "Pertence('123').And.XFUNNWFunc('A053LogAlt')"                                                                                     
			SX3->X3_CBOX		:=	"1=Pessoa Física;2=Pessoa Jurídica;3=Outros"
			SX3->X3_CBOXSPA	:=	"1=Pessoa Física;2=Pessoa Jurídica;3=Outros"
			SX3->X3_CBOXENG	:=	"1=Pessoa Física;2=Pessoa Jurídica;3=Outros"
			SX3->( MsUnlock() )
		EndIf
	
		aAdd( aUpdTask, { cEmpAnt, "SX3", 'C1H_PPES', "X3_VALID", "Pertence('123').And.XFUNNWFunc('A053LogAlt')" } )
		aAdd( aUpdTask, { cEmpAnt, "SX3", 'C1H_PPES', "X3_CBOX" , "1=Pessoa Física;2=Pessoa Jurídica;3=Outros" } )
	Endif
	
	If SX3->( MsSeek( "T9F_ID" ) ) .And. SX3->X3_BROWSE	<>	"N"
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T9F_ID' , "X3_BROWSE" , "N"  } )
	EndIf  

	If SX3->( MsSeek( "CUF_IDGRP" ) ) .And. SX3->X3_BROWSE	<>	"N"
		If RecLock( "SX3", .F. )
			SX3->X3_BROWSE	:=	"N"
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CUF_IDGRP' , "X3_BROWSE" , "N"  } )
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
Static Function FAtuTafSX7( nRelease , aUpdTask )

Local cRelease	as character
Local aAreaSX7	as array

Default aUpdTask	:=	{}

cRelease	:=	StrZero( nRelease, 3 )
aAreaSX7	:=	SX7->( GetArea() )

//Seta Ordem de Pesquisa
SX7->( dbSetOrder( 1 ) )

//Release 12.1.004
if cRelease == '004'

	if SX7->( MsSeek ( 'C1M_NRCAMP' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_SEEK  := 'S'
			SX7->X7_ORDEM := 1
		SX7->( MsUnlock() )
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'C1M_NRCAMP' , "X7_SEEK" , 'S'  } )
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'C1M_NRCAMP' , "X7_ORDEM" , '1'  } )
	endif
	
	if SX7->( MsSeek ( 'CZM_CST' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_SEEK := 'S'
			SX7->X7_ORDEM := 3
		SX7->( MsUnlock() )
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'CZM_CST' , "X7_SEEK" , 'S'  } )
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'CZM_CST' , "X7_ORDEM" , '3'  } )
	endif
	
	if SX7->( MsSeek ( 'CZM_NATBC' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_SEEK := 'S'
			SX7->X7_ORDEM := 3
		SX7->( MsUnlock() )
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'CZM_NATBC' , "X7_SEEK" , 'S'  } )
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'CZM_NATBC' , "X7_ORDEM" , '3'  } )
	endif

ElseIf cRelease == "006"

	If SX7->( MsSeek( "CFR_CODCTA" ) )
		If RecLock( "SX7", .F. )
			SX7->( DBDelete() )
			SX7->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'CFR_CODCTA' , "" , "DELETADO"  } )
	EndIf

ElseIf cRelease == "007"
	if SX7->( MsSeek ( 'CMC_TRABAL' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_REGRA := "C9V->(C9V_CPF+' - '+C9V_NOME)"
		SX7->( MsUnlock() )
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'CMC_TRABAL' , "X7_REGRA" , "C9V->(C9V_CPF+' - '+C9V_NOME)"  } )
	endif
	
	if SX7->( MsSeek ( 'CM4_TRABAL' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_REGRA := "C9V->(C9V_CPF+' - '+C9V_NOME)"
		SX7->( MsUnlock() )
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'CM4_TRABAL' , "X7_REGRA" , "C9V->(C9V_CPF+' - '+C9V_NOME)"  } )
	endif

	//Início Release 12.1.012 congelado

	If SX7->( MsSeek( "CFR_REGECF" ) )
		While SX7->( !Eof() ) .and. SX7->X7_CAMPO == "CFR_REGECF"
			If RecLock( "SX7", .F. )
				SX7->( DBDelete() )
				SX7->( MsUnlock() )
			EndIf
			SX7->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'CFR_REGECF' , "" , "DELETADO"  } )
	EndIf

	//Final Release 12.1.012 congelado

ElseIf cRelease == "017"

	If SX7->( MsSeek( "CMF_NRPROC" ) )
		While SX7->( !Eof() ) .and. SX7->X7_CAMPO == "CMF_NRPROC"
			If RecLock( "SX7", .F. )
				SX7->( DBDelete() )
				SX7->( MsUnlock() )
			EndIf
			SX7->( DBSkip() )
		EndDo
		aAdd( aUpdTask, { cEmpAnt, "SX7", "CMF_NRPROC", "", "DELETADO" } )
	EndIf

ElseIf cRelease >= "018"

	If SX7->( MsSeek ( 'C2O_CODAJU' ) )
		RecLock( 'SX7', .F. )
			SX7->X7_REGRA := "C1B->(C1B_CODIGO+' - '+Substr(C1B_DESCRI,1,210))"
		SX7->( MsUnlock() )
		aAdd( aUpdTask , { cEmpAnt ,"SX7" , 'C2O_CODAJU' , "X7_REGRA" , "C1B->(C1B_CODIGO+' - '+Substr(C1B_DESCRI,1,210))"  } )
	endif


EndIf

//Restaura a Area Original
RestArea( aAreaSX7 )

Return ( nil )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FAtuTafSXA
Realiza a atualização do Dicionário de Dados SXA( Pastas e Agrupamentos de campos )

@Param	  nRelease - Versão do Release

@Author  Denis R. de Oliveira
@Since   23/11/2017
@Version 1.0  

@Return ( Nil )

/*/  
//--------------------------------------------------------------------------------------------------
Static Function FAtuTafSXA( nRelease , aUpdTask )

Local cRelease	as character
Local aAreaSXA	as array
Local lRec			as logical

Default aUpdTask	:=	{}

cRelease	:=	StrZero( nRelease, 3 )
aAreaSXA	:=	SXA->( GetArea() )
lRec		:=	.T.

//Release 12.1.016 / 12.1.017
If cRelease == "016" .Or. cRelease == "017" 
	
	SXA->(dbSetOrder(1))
	
	If SXA->(dbSeek("C8R"))
	
		While SXA->( !Eof() ) .and. SXA->XA_ALIAS == "C8R"
			If RecLock( "SXA", .F. )
				SXA->( DBDelete() )
				SXA->( MsUnlock() )
			EndIf
			SXA->( DBSkip() )
		EndDo
	
		aAdd( aUpdTask , { cEmpAnt ,"SXA" , "C8R" ,  , "DELETADAS PASTAS DA C8R"  } )
	
	EndIf

EndIf 

RestArea( aAreaSXA )

Return Nil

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
Static Function FAtuTafSXB( nRelease , aUpdTask )

Local cRelease	as character
Local aAreaSXB	as array
Local lRec			as logical

Default aUpdTask	:=	{}

cRelease	:=	StrZero( nRelease, 3 )
aAreaSXB	:=	SXB->( GetArea() )
lRec		:=	.T.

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
		aAdd( aUpdTask , { cEmpAnt ,"SXB" , 'CHD   9' , "XB_CONTEM" , 'TAFA372'  } )	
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
		aAdd( aUpdTask , { cEmpAnt ,"SXB" , 'C01   6' , "XB_CONTEM" , '@#xFunFilSXB()'  } )	
	EndIf
EndIf

RestArea( aAreaSXB )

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
Static Function FAtuTafSX9( nRelease , aUpdTask )

Local cRelease	as character

Default aUpdTask	:=	{}

cRelease	:=	StrZero( nRelease, 3 )

If cRelease == '007' 		 
	
	DbSelectArea( 'SX9' )
	SX9->( dbSetOrder( 1 ) ) 
	
	If SX9->( MsSeek( 'C1O' ) )
		while !SX9->(Eof()) .AND. SX9->X9_DOM == 'C1O'
			If Alltrim(SX9->X9_EXPCDOM) $ 'CHS_CTA|CEP_CTA|CET_CTA|CET_CTACP|CEV_CTA|CFR_IDCODL'
				Reclock('SX9',.F.)
				SX9->( DBDelete() )
				SX9->( MsUnlock() )
			Endif
		SX9->( dbSkip() )  
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C1O' , "" , 'DELETADO PARA CHS_CTA|CEP_CTA|CET_CTA|CET_CTACP|CEV_CTA|CFR_IDCODL'  } )
	EndIf
	
	If SX9->( MsSeek( "CFR" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "CFR"
			If AllTrim( SX9->X9_EXPCDOM ) == "CET_CTA"
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'CFR' , "" , 'DELETADO PARA CET_CTA'  } )
	EndIf

	//Início Release 12.1.012 congelado

	DBSelectArea( "SX9" )
	SX9->( DBSetOrder( 2 ) )
	If SX9->( MsSeek( "CFR" ) )
		While SX9->( !Eof() ) .and. AllTrim( SX9->X9_CDOM ) == "CFR"
			If AllTrim( SX9->X9_EXPCDOM ) == "CFR_IDCODL" .and. AllTrim( SX9->X9_DOM ) == "C1O"
				If Reclock( "SX9", .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'CFR' , "" , 'DELETADO PARA CFR_IDCODL'  } )
	EndIf

	//Final Release 12.1.012 congelado

Endif			

//Devido ao release 12.1.8 nao possuir marca ( será expedido com a marca 12.1.7 ) a alteração
//abaixo será migrada para a validação "007"
/*If cRelease == "008"

	DBSelectArea( "SX9" )
	SX9->( DBSetOrder( 1 ) )

	If SX9->( MsSeek( "C1O" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C1O"
			If AllTrim( SX9->X9_EXPCDOM ) == "CFR_IDCODL"
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
	EndIf

	If SX9->( MsSeek( "CFR" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "CFR"
			If AllTrim( SX9->X9_EXPCDOM ) == "CET_CTA"
				If Reclock( "SX9" , .F. )



					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
	EndIf

EndIf*/   				

If cRelease >= "017"

	DBSelectArea( "SX9" )
	SX9->( DBSetOrder( 1 ) ) //X9_DOM

	If SX9->( MsSeek( "CM6" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "CM6"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'CRE_AFASTA|CRF_AFASTA'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'CM6' , "" , 'DELETADO PARA CRE_AFASTA|CRF_AFASTA'  } )
	EndIf

	If SX9->( MsSeek( "C8B" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C8B"
			If SX9->X9_CDOM == "CUP" .Or. SX9->X9_CDOM == "CMD"
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C8B' , "" , 'DELETADO PARA CUP|CMD'  } )
	EndIf
	
	If SX9->( MsSeek( "C99" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C99"
			If SX9->X9_CDOM == "CUP"
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C99' , "" , 'DELETADO PARA CUP'  } )
	EndIf
	
	If SX9->( MsSeek( "C9V" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C9V"
			If SX9->X9_CDOM == "CMJ"
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C9V' , "" , 'DELETADO PARA CMJ'  } )
	EndIF
	
	If SX9->( MsSeek( "T2G" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T2G"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T2H_FILIAL|T2H_ID|T2H_VERSAO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T2G' , "" , 'DELETADO PARA T2H_FILIAL|T2H_ID|T2H_VERSAO'  } )
	EndIf
	                                                                                 
	If SX9->( MsSeek( "T2H" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T2H"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T2I_FILIAL|T2I_ID|T2I_VERSAO|T2I_CODCAT'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T2H' , "" , 'DELETADO PARA T2I_FILIAL|T2I_ID|T2I_VERSAO|T2I_CODCAT'  } )
	EndIf
	                                                                                                                                                                                                                 
	If SX9->( MsSeek( "T2H" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T2H"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T2J_FILIAL|T2J_ID|T2J_VERSAO|T2J_CODCAT'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T2H' , "" , 'DELETADO PARA T2J_FILIAL|T2J_ID|T2J_VERSAO|T2J_CODCAT'  } )
	EndIf
	                                                                                                                                                                               
	If SX9->( MsSeek( "T1O" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T1O"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6B_FILIAL|T6B_ID|T6B_VERSAO|T6B_IDESTA|T6B_INDCOM|T6B_TPINSA|T6B_NRINSA '
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T1O' , "" , 'DELETADO PARA T6B_FILIAL|T6B_ID|T6B_VERSAO|T6B_IDESTA|T6B_INDCOM|T6B_TPINSA|T6B_NRINSA '  } )
	EndIf                                                                                                                                                                                                                 
	                                                                                                                                                                                                                              
	If SX9->( MsSeek( "T3P" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T3P"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T3Q_FILIAL|T3Q_ID|T3Q_VERSAO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T3P' , "" , 'DELETADO PARA T3Q_FILIAL|T3Q_ID|T3Q_VERSAO'  } )
	EndIf
                                                                                                                                                                                                     
	If SX9->( MsSeek( "T3Q" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T3Q"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T3R_FILIAL|T3R_ID|T3R_VERSAO|T3R_DTPGTO|T3R_TPPGTO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T3Q' , "" , 'DELETADO PARA T3R_FILIAL|T3R_ID|T3R_VERSAO|T3R_DTPGTO|T3R_TPPGTO'  } )
	EndIf	
                                                                                                                                                                  
	If SX9->( MsSeek( "T3R" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T3R"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'LE2_FILIAL|LE2_ID|LE2_VERSAO|LE2_DTPGTO|LE2_TPPGTO|LE2_PERREF|LE2_IDEDMD|LE2_INDPGT'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T3R' , "" , 'DELETADO PARA LE2_FILIAL|LE2_ID|LE2_VERSAO|LE2_DTPGTO|LE2_TPPGTO|LE2_PERREF|LE2_IDEDMD|LE2_INDPGT'  } )
	EndIf
	                                                                                                                                                          
	If SX9->( MsSeek( "LE2" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "LE2"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'LE3_FILIAL|LE3_ID|LE3_VERSAO|LE3_DTPGTO|LE3_TPPGTO|LE3_PERREF|LE3_IDEDMD|LE3_INDPGT|LE3_IDRUBR'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'LE2' , "" , 'DELETADO PARA LE3_FILIAL|LE3_ID|LE3_VERSAO|LE3_DTPGTO|LE3_TPPGTO|LE3_PERREF|LE3_IDEDMD|LE3_INDPGT|LE3_IDRUBR'  } )
	EndIf
                                                                                                                                                                                                   
	If SX9->( MsSeek( "T3Q" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T3Q"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6P_FILIAL|T6P_ID|T6P_VERSAO|T6P_DTPGTO|T6P_TPPGTO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T3Q' , "" , 'DELETADO PARA T6P_FILIAL|T6P_ID|T6P_VERSAO|T6P_DTPGTO|T6P_TPPGTO'  } )
	EndIf
	
	If SX9->( MsSeek( "T6P" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T6P"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6Q_FILIAL|T6Q_ID|T6Q_VERSAO|DTOS(T6Q_DTPGTO)|T6Q_TPPGTO|T6Q_PERREF|T6Q_IDEDMD|T6Q_INDPGT'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T6P' , "" , 'DELETADO PARA T6Q_FILIAL|T6Q_ID|T6Q_VERSAO|DTOS(T6Q_DTPGTO)|T6Q_TPPGTO|T6Q_PERREF|T6Q_IDEDMD|T6Q_INDPGT'  } )
	EndIf
                                                                                                                                                             
	If SX9->( MsSeek( "T6P" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T6P"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6R_FILIAL|T6R_ID|T6R_VERSAO|DTOS(T6R_DTPGTO)|T6R_TPPGTO|T6R_PERREF|T6R_IDEDMD|T6R_INDPGT'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T6P' , "" , 'DELETADO PARA T6R_FILIAL|T6R_ID|T6R_VERSAO|DTOS(T6R_DTPGTO)|T6R_TPPGTO|T6R_PERREF|T6R_IDEDMD|T6R_INDPGT'  } )
	EndIf
                                                                                                                                                                                                   
	If SX9->( MsSeek( "T3Q" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T3Q"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T5U_FILIAL|T5U_ID|T5U_VERSAO|T5U_DTPGTO|T5U_TPPGTO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T3Q' , "" , 'DELETADO PARA T5U_FILIAL|T5U_ID|T5U_VERSAO|T5U_DTPGTO|T5U_TPPGTO'  } )
	EndIf
          
	If SX9->( MsSeek( "T5U" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T5U"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T5Y_FILIAL|T5Y_ID|T5Y_VERSAO|T5Y_DTPGTO|T5Y_TPPGTO|T5Y_IDCATE|T5Y_DTINIG'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T5U' , "" , 'DELETADO PARA T5Y_FILIAL|T5Y_ID|T5Y_VERSAO|T5Y_DTPGTO|T5Y_TPPGTO|T5Y_IDCATE|T5Y_DTINIG'  } )
	EndIf
	                                                                                                                                                                       
	If SX9->( MsSeek( "T5Y" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T5Y"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T5Z_FILIAL|T5Z_ID|T5Z_VERSAO|T5Z_DTPGTO|T5Z_TPPGTO|T5Z_IDCATE|T5Z_DTINIG|T5Z_IDRUBR'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T5Y' , "" , 'DELETADO PARA T5Z_FILIAL|T5Z_ID|T5Z_VERSAO|T5Z_DTPGTO|T5Z_TPPGTO|T5Z_IDCATE|T5Z_DTINIG|T5Z_IDRUBR'  } )
	EndIf
	                                                                                                                                                                                                        
	If SX9->( MsSeek( "T3Q" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T3Q"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T5V_FILIAL|T5V_ID|T5V_VERSAO|T5V_DTPGTO|T5V_TPPGTO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T3Q' , "" , 'DELETADO PARA T5V_FILIAL|T5V_ID|T5V_VERSAO|T5V_DTPGTO|T5V_TPPGTO'  } )
	EndIf	
                                                                                                                                                                                 
	If SX9->( MsSeek( "T5V" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T5V"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T5X_FILIAL|T5X_ID|T5X_VERSAO|T5X_DTPGTO|T5X_TPPGTO|T5X_IDCATE|T5X_PERREF'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T5V' , "" , 'DELETADO PARA T5X_FILIAL|T5X_ID|T5X_VERSAO|T5X_DTPGTO|T5X_TPPGTO|T5X_IDCATE|T5X_PERREF'  } )
	EndIf
                                                                                                                                                                                            
	If SX9->( MsSeek( "T14" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T14"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6C_ID|T6C_VERSAO|T6C_INDAPU|T6C_PERAPU|T6C_TRABAL|T6C_DEMPAG'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T14' , "" , 'DELETADO PARA T6C_ID|T6C_VERSAO|T6C_INDAPU|T6C_PERAPU|T6C_TRABAL|T6C_DEMPAG'  } )
	EndIf
 
	If SX9->( MsSeek( "T6C" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T6C"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6D_ID|T6D_VERSAO|T6D_INDAPU|T6D_PERAPU|T6D_TRABAL|T6D_DEMPAG|T6D_ESTABE'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T6C' , "" , 'DELETADO PARA T6D_ID|T6D_VERSAO|T6D_INDAPU|T6D_PERAPU|T6D_TRABAL|T6D_DEMPAG|T6D_ESTABE'  } )
	EndIf
                                                                                                                                                                                                                                                                                                                                           
	If SX9->( MsSeek( "T6D" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T6D"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6E_ID|T6E_VERSAO|T6E_INDAPU|T6E_PERAPU|T6E_TRABAL|T6E_DEMPAG|T6E_ESTABE|T6E_IDTRAB|T6E_CODCAT'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T6D' , "" , 'DELETADO PARA T6E_ID|T6E_VERSAO|T6E_INDAPU|T6E_PERAPU|T6E_TRABAL|T6E_DEMPAG|T6E_ESTABE|T6E_IDTRAB|T6E_CODCAT'  } )
	EndIf
                                                                                                                                               
    If SX9->( MsSeek( "T6F" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T6F"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6G_ID|T6G_VERSAO|T6G_INDAPU|T6G_PERAPU|T6G_TRABAL|T6G_DEMPAG|T6G_ESTABE|T6G_IDTRAB|T6G_CODCAT|T6G_CNPJOP'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T6F' , "" , 'DELETADO PARA T6G_ID|T6G_VERSAO|T6G_INDAPU|T6G_PERAPU|T6G_TRABAL|T6G_DEMPAG|T6G_ESTABE|T6G_IDTRAB|T6G_CODCAT|T6G_CNPJOP'  } )
	EndIf                                                                                                                                                                   
                                                                                                                                                                                            
	If SX9->( MsSeek( "T14" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T14"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T61_ID|T61_VERSAO|T61_INDAPU|T61_PERAPU|T61_TRABAL|T61_DEMPAG'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T14' , "" , 'DELETADO PARA T61_ID|T61_VERSAO|T61_INDAPU|T61_PERAPU|T61_TRABAL|T61_DEMPAG'  } )
	EndIf
 
	If SX9->( MsSeek( "T61" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T61"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6H_ID|T6H_VERSAO|T6H_INDAPU|T6H_PERAPU|T6H_TRABAL|T6H_DEMPAG|DTOS(T6H_DTLEI)|T6H_NUMLEI'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T61' , "" , 'DELETADO PARA T6H_ID|T6H_VERSAO|T6H_INDAPU|T6H_PERAPU|T6H_TRABAL|T6H_DEMPAG|DTOS(T6H_DTLEI)|T6H_NUMLEI'  } )
	EndIf
	
	If SX9->( MsSeek( "T6H" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T6H"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6I_ID|T6I_VERSAO|T6I_INDAPU|T6I_PERAPU|T6I_TRABAL|T6I_DEMPAG|DTOS(T6I_DTLEI)|T6I_NUMLEI|T6I_PERREF '
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T6H' , "" , 'DELETADO PARA T6I_ID|T6I_VERSAO|T6I_INDAPU|T6I_PERAPU|T6I_TRABAL|T6I_DEMPAG|DTOS(T6I_DTLEI)|T6I_NUMLEI|T6I_PERREF '  } )
	EndIf                                                                                                                                                     

	 If SX9->( MsSeek( "T6I" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T6I"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6J_ID|T6J_VERSAO|T6J_INDAPU|T6J_PERAPU|T6J_TRABAL|T6J_DEMPAG|DTOS(T6J_DTLEI)|T6J_NUMLEI|T6J_PERREF|T6J_ESTABE'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T6I' , "" , 'DELETADO PARA T6J_ID|T6J_VERSAO|T6J_INDAPU|T6J_PERAPU|T6J_TRABAL|T6J_DEMPAG|DTOS(T6J_DTLEI)|T6J_NUMLEI|T6J_PERREF|T6J_ESTABE'  } )
	EndIf                                                                                                                                           
             
	If SX9->( MsSeek( "T6J" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T6J"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6K_ID|T6K_VERSAO|T6K_INDAPU|T6K_PERAPU|T6K_TRABAL|T6K_DEMPAG|DTOS(T6K_DTLEI)|T6K_NUMLEI|T6K_PERREF|T6K_ESTABE|T6K_IDTRAB|T6K_CODCAT'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T6J' , "" , 'DELETADO PARA T6K_ID|T6K_VERSAO|T6K_INDAPU|T6K_PERAPU|T6K_TRABAL|T6K_DEMPAG|DTOS(T6K_DTLEI)|T6K_NUMLEI|T6K_PERREF|T6K_ESTABE|T6K_IDTRAB|T6K_CODCAT'  } )
	EndIf
	
	If SX9->( MsSeek( "C99" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C99"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T03_FILIAL|T03_ID|T03_VERSAO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C99' , "" , 'DELETADO PARA T03_FILIAL|T03_ID|T03_VERSAO'  } )
	EndIf
                                                                                                                                                                                                                        
	If SX9->( MsSeek( "C90" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C90"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'CRL_FILIAL|CRL_ID|CRL_VERSAO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C90' , "" , 'DELETADO PARA CRL_FILIAL|CRL_ID|CRL_VERSAO'  } )
	EndIf                                                                                                                                                                                                                              
	
	If SX9->( MsSeek( "T04" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T04"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T09_FILIAL|T09_ID|T09_VERSAO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T04' , "" , 'DELETADO PARA T09_FILIAL|T09_ID|T09_VERSAO'  } )
	EndIf                                                                                                                                                                                                                                    
	 	                                                                                                                                                                                                                           
	If SX9->( MsSeek( "T14" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "T14"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'C9N_ID|C9N_VERSAO|C9N_RECIBO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'T14' , "" , 'DELETADO PARA C9N_ID|C9N_VERSAO|C9N_RECIBO'  } )
	EndIf 
	                                                                                                                                                                                                                             
	If SX9->( MsSeek( "C9N" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C9N"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'C9O_ID|C9O_VERSAO|C9O_RECIBO|C9O_DTACOR|C9O_TPACOR'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C9N' , "" , 'DELETADO PARA C9O_ID|C9O_VERSAO|C9O_RECIBO|C9O_DTACOR|C9O_TPACOR'  } )
	EndIf
	
	If SX9->( MsSeek( "C90" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C90"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'C9P_ID|C9P_VERSAO|C9P_RECIBO|C9P_DTACOR|C9P_TPACOR|C9P_PERREF'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C90' , "" , 'DELETADO PARA C9P_ID|C9P_VERSAO|C9P_RECIBO|C9P_DTACOR|C9P_TPACOR|C9P_PERREF'  } )
	EndIf
	
                                                                                                                                                                                                                                      
	  
	If SX9->( MsSeek( "C9P" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C9P"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'C9Q_ID|C9Q_VERSAO|C9Q_DTACOR|C9Q_TPACOR|C9Q_PERREF|C9Q_ESTABE|C9Q_LOTACA'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C9P' , "" , 'DELETADO PARA C9Q_ID|C9Q_VERSAO|C9Q_DTACOR|C9Q_TPACOR|C9Q_PERREF|C9Q_ESTABE|C9Q_LOTACA'  } )
	EndIf                                                                                                                                                                                

	If SX9->( MsSeek( "C9Q" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C9Q"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'C9R_ID|C9R_VERSAO|C9R_DTACOR|C9R_TPACOR|C9R_PERREF|C9R_ESTABE|C9R_LOTACA|C9R_TRABAL|C9R_CODCAT'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C9Q' , "" , 'DELETADO PARA C9R_ID|C9R_VERSAO|C9R_DTACOR|C9R_TPACOR|C9R_PERREF|C9R_ESTABE|C9R_LOTACA|C9R_TRABAL|C9R_CODCAT'  } )
	EndIf

	                                                                                                                                                                                                                   
	If SX9->( MsSeek( "C9K" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C9K"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'C9L_ID|C9L_VERSAO|C9L_ESTABE|C9L_LOTACA'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C9K' , "" , 'DELETADO PARA C9L_ID|C9L_VERSAO|C9L_ESTABE|C9L_LOTACA'  } )
	EndIf
	                                                                                                                                                                                                                                 
	If SX9->( MsSeek( "C14" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C14"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'C9L_ID|C9L_VERSAO|C9L_RECIBO'
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C14' , "" , 'DELETADO PARA C9L_ID|C9L_VERSAO|C9L_RECIBO'  } )
	EndIf

	If SX9->( MsSeek( "C9L" ) )
		While SX9->( !Eof() ) .and. SX9->X9_DOM == "C9L"
			If AllTrim( SX9->X9_EXPCDOM ) $ 'T6Z_ID|T6_VERSAO|T6Z_RECIBO|T6Z_ESTABE|T6Z_LOTACA|T6Z_TRABAL '
				If Reclock( "SX9" , .F. )
					SX9->( DBDelete() )
					SX9->( MsUnlock() )
				EndIf
			EndIf
			SX9->( DBSkip() )
		EndDo
		aAdd( aUpdTask , { cEmpAnt ,"SX9" , 'C9L' , "" , 'DELETADO PARA T6Z_ID|T6_VERSAO|T6Z_RECIBO|T6Z_ESTABE|T6Z_LOTACA|T6Z_TRABAL '  } )
	EndIf

	SX9->( DBSetOrder( 2 ) ) //X9_CDOM+X9_DOM

	If SX9->( MsSeek( "C9HC9B" ) )
		If Reclock( "SX9", .F. )
			SX9->( DBDelete() )
			SX9->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt , "SX9", "C9H", "", "DELETADO PARA C9B_ID|C9B_VERSAO" } )
	EndIf

	If SX9->( MsSeek( "C9HC92" ) )
		If Reclock( "SX9", .F. )
			SX9->( DBDelete() )
			SX9->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt , "SX9", "C9H", "", "DELETADO PARA C92_ID" } )
	EndIf

	If SX9->( MsSeek( "C9IC9H" ) )
		If Reclock( "SX9", .F. )
			SX9->( DBDelete() )
			SX9->( MsUnlock() )
		EndIf
		aAdd( aUpdTask, { cEmpAnt , "SX9", "C9I", "", "DELETADO PARA C9H_ID|C9H_VERSAO|C9H_ESTABE" } )
	EndIf

	SX9->(DBSetOrder(2)) //X9_CDOM+X9_DOM
	If SX9->(MsSeek("C20T9C"))
		if Upper(AllTrim(SX9->X9_EXPCDOM)) == "C20_CODOBR"
			If Reclock("SX9", .F.)			
				SX9->X9_EXPCDOM := "C20_IDOBR"
				SX9->(MsUnlock())
			EndIf
		EndIf
		aAdd( aUpdTask, { cEmpAnt , "SX9", "C20", "", "PARA A CHAVE 'X9_CDOM+X9_DOM' ('C20T9C') FOI ALTERADO O X9_EXPCDOM DE 'C20_CODOBR' PARA 'C20_IDOBR'." } )
	EndIf
EndIf

Return()

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FAtuTafSIX 
Realiza a atualização do Dicionário de Dados SIX( Índices )

@Param	  nRelease - Versão do Release

@Author  Anderson Costa
@Since   11/08/2015
@Version 1.0  

@Return ( Nil )

/*/  
//--------------------------------------------------------------------------------------------------
Static Function FAtuTafSIX( nRelease , aUpdTask )

Local cRelease	as character
Local aAreaSIX	as array

Default aUpdTask	:=	{}

#IFDEF TOP
	cRelease	:=	StrZero( nRelease, 3 )
	aAreaSIX	:=	SIX->( GetArea() )
	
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
			
			aAdd( aUpdTask , { cEmpAnt ,"SIX" , 'CFQ2' , "CHAVE" , 'CFQ_FILIAL+DTOS(CFQ_PERIOD)+CFQ_TIPEXT+CFQ_PAIS'  } )
	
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
			
			aAdd( aUpdTask , { cEmpAnt ,"SIX" , 'CEM2' , "CHAVE" , 'CEM_FILIAL+DTOS(CEM_PERIOD)+CEM_PAIS+CEM_PESSOA+CEM_NOMEMP+CEM_IDQUAL'  } )
	
		EndIf
	
	EndIf

	//Release 12.1.017
	If cRelease == "017"

		If SIX->( MsSeek( "C9B1" ) )
			If RecLock( "SIX", .F. )
				SIX->DESCRICAO := "ID + Id Ver Reg"
				SIX->( MsUnlock() )
			EndIf

			aAdd( aUpdTask, { cEmpAnt, "SIX", "C9B1", "DESCRICAO", "ID + Id Ver Reg" } )
		EndIf

		If SIX->( MsSeek( "C9B3" ) )
			If RecLock( "SIX", .F. )
				SIX->DESCRICAO := "ID + Status"
				SIX->( MsUnlock() )
			EndIf

			aAdd( aUpdTask, { cEmpAnt, "SIX", "C9B3", "DESCRICAO", "ID + Status" } )
		EndIf

		If SIX->( MsSeek( "C9B4" ) )
			If RecLock( "SIX", .F. )
				SIX->DESCRICAO := "ID + Reg Ativo"
				SIX->( MsUnlock() )
			EndIf

			aAdd( aUpdTask, { cEmpAnt, "SIX", "C9B4", "DESCRICAO", "ID + Reg Ativo" } )
		EndIf

		If SIX->( MsSeek( "C9B5" ) )
			If RecLock( "SIX", .F. )
				SIX->DESCRICAO := "Recibo"
				SIX->( MsUnlock() )
			EndIf

			aAdd( aUpdTask, { cEmpAnt, "SIX", "C9B5", "DESCRICAO", "Recibo" } )
		EndIf

	EndIf

	//Restaura a Area Original
	RestArea( aAreaSIX )

#ENDIF

Return ( nil )

//---------------------------------------------------------------
/*/{Protheus.doc} FAtuTafHlp

Realiza a atualização do help de campo.

@Param		nRelease - Versão do Release

@Author	Felipe C. Seolin
@Since		17/05/2016
@Version	1.0
/*/
//---------------------------------------------------------------
Static Function FAtuTafHlp( nRelease , aUpdTask )

Local cRelease	as character
Local cKey		as character
Local aHelpPor	as array
Local aHelpEng	as array
Local aHelpSpa	as array
Local lUpdate	as logical

Default aUpdTask	:=	{}

cRelease	:=	StrZero( nRelease, 3 )
cKey		:=	""
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
lUpdate	:=	.F.

If cRelease == "007"

	//Início Release 12.1.012 congelado

	//**********CUW_CODSCP**********//
	cKey := "PCUW_CODSCP"

	aAdd( aHelpPor, "Deve representar neste campo a filial" )
	aAdd( aHelpPor, "SCP da filial sócio ostensivo (em " )
	aAdd( aHelpPor, "edição)." )

	lUpdate := .T.

	PutHelp( cKey, aHelpPor, aHelpEng, aHelpSpa, lUpdate )
	
	aAdd( aUpdTask , { cEmpAnt ,"HELP" , 'CUW_CODSCP' , "" , 'Deve representar neste campo a filial SCP da filial sócio ostensivo (em edição).' } )

	//Final Release 12.1.012 congelado

EndIf

If Len(aUpdTask) == 0
     aAdd( aUpdTask , { cEmpAnt , "Não existe atualizações para o Ambiente" , "Não existe atualizações para o Ambiente" , "Não existe atualizações para o Ambiente" , "Não existe atualizações para o Ambiente"  } )
EndIf

Return()

//---------------------------------------------------------------
/*/{Protheus.doc} FAtualID36

Funcão que contém a atualização do dicionário referente a mudança
dos ID dos cadastros para 36 posições.

@Param		nRelease - Versão do Release

@Author	Rafael Völtz
@Since		18/07/2017
@Version	1.0
/*/
//---------------------------------------------------------------
Static Function FAtualID36(cRelease, aUpdTask)

	Default aUpdTask	:=	{}
	
	/* Cad. Contas Contábeis */
	If SX3->( MsSeek("C1O_ID") )
		If RecLock("SX3", .F.)
			SX3->X3_RELACAO := 'TAFGeraId("TAF")'
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1O_ID' , "X3_BROWSE" , "N"  } )
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1O_ID' , "X3_RELACAO" , "TAFGeraId('TAF')"  } )
	EndIf
	
	If SX3->( MsSeek("C1O_CTASUP") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1O_CTASUP' , "X3_BROWSE" , "N"  } )		
	EndIf
	
	If SX3->( MsSeek("C1O_CTAREF") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1O_CTAREF' , "X3_BROWSE" , "N"  } )		
	EndIf
	
	/* Documento Fiscal */
	If SX3->( MsSeek("C20_CODCTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C20_CODCTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C20_CODCTA' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C30_CTACTB") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C30_CTACTB' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C30_CTACTB' , "X3_F3" , ""  } )
	EndIf	
	
	If SX3->( MsSeek("C32_CODPAR") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C32_CODPAR' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C32_CODPAR' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C37_CODPAR") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C37_CODPAR' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C37_CODPAR' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C37_CODPRE") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C37_CODPRE' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C37_CODPRE' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C38_CODPAR") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C38_CODPAR' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C38_CODPAR' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C3A_CPARCO") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3A_CPARCO' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3A_CPARCO' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C3A_CPARDE") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3A_CPARDE' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3A_CPARDE' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C3A_CPAREN") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3A_CPAREN' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3A_CPAREN' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C3A_CPARRE") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3A_CPARRE' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3A_CPARRE' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C3F_CPARCO") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3F_CPARCO' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3F_CPARCO' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C3F_CPARRE") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3F_CPARRE' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3F_CPARRE' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("C3G_CPARCO") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3G_CPARCO' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3G_CPARCO' , "X3_F3" , ""  } )
	EndIf
	
	If SX3->( MsSeek("T60_CODPAR") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T60_CODPAR' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T60_CODPAR' , "X3_F3" , ""  } )
	EndIf

	/* Bens/Comp. Atv Imobilizado */
	If SX3->( MsSeek("C2L_CODCTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C2L_CODCTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C2L_CODCTA' , "X3_F3" , ""  } )
	EndIf


	/*  Demais Docs Não Vinculados */
	If SX3->( MsSeek("C3B_CODCTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3B_CODCTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3B_CODCTA' , "X3_F3" , ""  } )
	EndIf
	
	
	/* Itens do Inventario */
	If SX3->( MsSeek("C5B_CODCTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5B_CODCTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5B_CODCTA' , "X3_F3" , ""  } )
	EndIf

	/* Itens Cupom Fiscal SAT CFe */	
	If SX3->( MsSeek("C5S_CODCTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5S_CODCTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5S_CODCTA' , "X3_F3" , ""  } )
	EndIf
	

	/*  Itens Doc.Fiscal Emitido ECF */	
	If SX3->( MsSeek("C6J_CCONT") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C6J_CCONT' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C6J_CCONT' , "X3_F3" , ""  } )
	EndIf

	/* Resumo por CFOP ICMS */	
	If SX3->( MsSeek("C6Z_CODCTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C6Z_CODCTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C6Z_CODCTA' , "X3_F3" , ""  } )
	EndIf

	/* Resumo Diário do ECF PIS */
	If SX3->( MsSeek("C7C_CTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7C_CTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7C_CTA' , "X3_F3" , ""  } )
	EndIf

	/* Resumo Resumo diário do ECF COFINS */
	If SX3->( MsSeek("C7D_CTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7D_CTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7D_CTA' , "X3_F3" , ""  } )
	EndIf

	/* Reg Anali. – CF-e (CÓDIGO 59) */	
	If SX3->( MsSeek("CAB_CODCTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CAB_CODCTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CAB_CODCTA' , "X3_F3" , ""  } )
	EndIf
	
	/* INICIO Resumo diário de Doc.      */
    If SX3->( MsSeek("C7Q_CTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7Q_CODCTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7Q_CODCTA' , "X3_F3" , ""  } )
	EndIf

	/* Documentos Emitidos SAT-CF-E */
    If SX3->( MsSeek("C7R_CTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7R_CODCTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7R_CODCTA' , "X3_F3" , ""  } )
	EndIf
	
	/* Bilhete Consolidados de Passag */ 
    If SX3->( MsSeek("C7U_CTA") )
		If RecLock("SX3", .F.)			
			SX3->X3_BROWSE	:=	"N"                    
			SX3->X3_F3		:=	""
			SX3->( MsUnlock() )
		EndIf
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7U_CODCTA' , "X3_BROWSE" , "N"  } )		
		aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7U_CODCTA' , "X3_F3" , ""  } )
	EndIf
	
	/*  Cad. Participantes */  
    If SX3->( MsSeek("C1H_ID") )
       If RecLock("SX3", .F.)
          SX3->X3_RELACAO := 'TAFGeraId("TAF")'
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1H_ID' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1H_ID' , "X3_RELACAO" , "TAFGeraId('TAF')"  } )
     EndIf
       
     If SX3->( MsSeek("C0R_CDPART") )
        If RecLock("SX3", .F.)                                    
           SX3->X3_BROWSE := "N"                    
           SX3->X3_F3     := ""
           SX3->( MsUnlock() )
        EndIf
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C0R_CDPART' , "X3_BROWSE" , "N"  } )                  
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C0R_CDPART' , "X3_F3" , ""  } )
     EndIf
         
     If SX3->( MsSeek("C20_CODPAR") )
        If RecLock("SX3", .F.)                                    
           SX3->X3_BROWSE := "N"                    
           SX3->X3_F3     := ""
           SX3->( MsUnlock() )
        EndIf
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C20_CODPAR' , "X3_BROWSE" , "N"  } )                  
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C20_CODPAR' , "X3_F3" , ""  } )
     EndIf     
	/*  Cad. Participantes */
	
	/*Identif. Documentos fiscais */
	If SX3->( MsSeek("C2V_CODPAR") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_BROWSE := "N"                    
	       SX3->X3_F3     := ""
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C2V_CODPAR' , "X3_BROWSE" , "N"  } )                  
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C2V_CODPAR' , "X3_F3" , ""  } )
	EndIf  
	/* Identif. Documentos fiscais */
	
	
	/*Informações adicionais ICMS ST */
	If SX3->( MsSeek("C3M_CODPAR") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_BROWSE := "N"                    
	       SX3->X3_F3     := ""
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3M_CODPAR' , "X3_BROWSE" , "N"  } )                  
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3M_CODPAR' , "X3_F3" , ""  } )
	EndIf  
	/* Informações adicionais ICMS ST*/
	
	/*Exportacoes indiretas */
	If SX3->( MsSeek("C4H_CODPAR") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_BROWSE := "N"                    
	       SX3->X3_F3     := ""
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4H_CODPAR' , "X3_BROWSE" , "N"  } )                  
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4H_CODPAR' , "X3_F3" , ""  } )
	EndIf  
	/* Exportacoes indiretas*/
	
	/*Ind.Doc.Fiscais - CIAP */
	If SX3->( MsSeek("C4U_CODPAR") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_BROWSE := "N"                    
	       SX3->X3_F3     := ""
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4U_CODPAR' , "X3_BROWSE" , "N"  } )                  
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4U_CODPAR' , "X3_F3" , ""  } )
	EndIf
	/* Ind.Doc.Fiscais - CIAP*/
	
	/*Totais Oper Cartao de Cred/Deb*/
	If SX3->( MsSeek("C59_CODPAR") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_BROWSE := "N"                    
	       SX3->X3_F3     := ""
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C59_CODPAR' , "X3_BROWSE" , "N"  } )                  
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C59_CODPAR' , "X3_F3" , ""  } )
	EndIf  
	
	If SX3->( MsSeek("C59_CPARTI") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_ORDEM:= "04"
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C59_CPARTI' , "X3_ORDEM" , "04"  } )
	EndIf
	/* Totais Oper Cartao de Cred/Deb*/
	
	/*Itens do Inventario*/
	If SX3->( MsSeek("C5B_CODPAR") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_BROWSE := "N"                    
	       SX3->X3_F3     := ""
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5B_CODPAR' , "X3_BROWSE" , "N"  } )                  
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5B_CODPAR' , "X3_F3" , ""  } )
	EndIf  
	/* Itens do Inventario*/
	
	/*Info. Adic. Ajustes Apur. Docu*/
	If SX3->( MsSeek("LEQ_CODPAR") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_BROWSE := "N"                    
	       SX3->X3_F3     := ""
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'LEQ_CODPAR' , "X3_BROWSE" , "N"  } )                  
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'LEQ_CODPAR' , "X3_F3" , ""  } )
	EndIf  
	/* Info. Adic. Ajustes Apur. Docu*/
	
	/*Correção Ap. Estoque Escritura*/
	If SX3->( MsSeek("LEY_CODPAR") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_BROWSE := "N"                    
	       SX3->X3_F3     := ""
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'LEY_CODPAR' , "X3_BROWSE" , "N"  } )                  
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'LEY_CODPAR' , "X3_F3" , ""  } )
	EndIf 
	
	If SX3->( MsSeek("T19_CODPAR") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_BROWSE := "N"                    
	       SX3->X3_F3     := ""
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T19_CODPAR' , "X3_BROWSE" , "N"  } )                  
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'T19_CODPAR' , "X3_F3" , ""  } )
	EndIf  
	/* Correção Ap. Estoque Escritura*/
	
	/* Cadastro de Observações*/
	If SX3->( MsSeek("C3Q_ID") )
       If RecLock("SX3", .F.)
          SX3->X3_RELACAO := 'TAFGeraId("TAF")'
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3Q_ID' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3Q_ID' , "X3_RELACAO" , "TAFGeraId('TAF')"  } )
     EndIf
     
     If SX3->( MsSeek("C21_CDINFO") )
	    If RecLock("SX3", .F.)                                    
	       SX3->X3_BROWSE := "N"                    
	       SX3->X3_F3     := ""
	       SX3->X3_ORDEM  := "04"
	       SX3->( MsUnlock() )
	    EndIf
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C21_CDINFO' , "X3_BROWSE" , "N"  } )                  
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C21_CDINFO' , "X3_F3" , 	  ""  } )
	    aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C21_CDINFO' , "X3_ORDEM" ,  "04"  } )
	EndIf  
     /* Cadastro de Observações*/
     
     /* Inventário */
	If SX3->( MsSeek("C5A_ID") )
       If RecLock("SX3", .F.)
          SX3->X3_RELACAO := 'TAFGeraId("TAF")'
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5A_ID' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5A_ID' , "X3_RELACAO" , "TAFGeraId('TAF')"  } )
     EndIf
     /* Inventário */
     
      /* Natureza de operação */
	If SX3->( MsSeek("C1N_ID") )
       If RecLock("SX3", .F.)
          SX3->X3_RELACAO := 'TAFGeraId("TAF")'
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1N_ID' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1N_ID' , "X3_RELACAO" , "TAFGeraId('TAF')"  } )
     EndIf
     
     If SX3->( MsSeek("CFQ_NATOPE") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFQ_NATOPE' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CFQ_NATOPE' , "X3_F3" , ""  } )
     EndIf
     /* Natureza de operação  */
     
      /* Item */
	If SX3->( MsSeek("C1L_ID") )
       If RecLock("SX3", .F.)
          SX3->X3_RELACAO := 'TAFGeraId("TAF")'
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1L_ID' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C1L_ID' , "X3_RELACAO" , "TAFGeraId('TAF')"  } )
     EndIf
     
     If SX3->( MsSeek("C3B_CODITE") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3B_CODITE' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3B_CODITE' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C4N_CODITE") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4N_CODITE' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4N_CODITE' , "X3_F3" , ""  } )        
     EndIf       
     
     If SX3->( MsSeek("C4X_CODITE") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4X_CODITE' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4X_CODITE' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C6Y_CODIGO") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C6Y_CODIGO' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C6Y_CODIGO' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C6Y_ITEM") )
       If RecLock("SX3", .F.)          
          SX3->X3_ORDEM      := "03"
          SX3->( MsUnlock() )
        EndIf        
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C6Y_ITEM' , "X3_ORDER" , "03"  } )                
     EndIf
     
     If SX3->( MsSeek("C7H_ITEM") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""          
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7H_ITEM' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7H_ITEM' , "X3_F3" , ""  } )
     EndIf
     
     If SX3->( MsSeek("C7H_CODITE") )
       If RecLock("SX3", .F.)          
          SX3->X3_ORDEM      := "05"
          SX3->( MsUnlock() )
        EndIf        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7H_CODITE' , "X3_ORDEM" , "05"  } )
     EndIf
     
     If SX3->( MsSeek("LEZ_CODPRO") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'LEZ_CODPRO' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'LEZ_CODPRO' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C85_CODITE") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C85_CODITE' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C85_CODITE' , "X3_F3" , ""  } )        
     EndIf
     /* Item  */
     
     /* Cta Contábil */
     If SX3->( MsSeek("C4L_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4L_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4L_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
          
     If SX3->( MsSeek("C4I_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4I_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C4I_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C58_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C58_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C58_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C5G_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5G_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5G_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C5K_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5K_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5K_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C5M_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5M_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C5M_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C6M_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C6M_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C6M_CODCTA' , "X3_F3" , ""  } )        
     EndIf
          
     If SX3->( MsSeek("C71_CTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C71_CTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C71_CTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C74_CTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C74_CTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C74_CTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C75_CTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C75_CTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C75_CTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C7J_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7J_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7J_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C7K_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7K_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7K_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C7Z_CTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7Z_CTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C7Z_CTA' , "X3_F3" , ""  } )        
     EndIf
     
     
     If SX3->( MsSeek("C85_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C85_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C85_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C82_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C82_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C82_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("CHF_CODCTA") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CHF_CODCTA' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'CHF_CODCTA' , "X3_F3" , ""  } )        
     EndIf
     
     If SX3->( MsSeek("C3B_CODPAR") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3B_CODPAR' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'C3B_CODPAR' , "X3_F3" , ""  } )        
     EndIf

     If SX3->( MsSeek("LEM_IDPAR") )
       If RecLock("SX3", .F.)          
          SX3->X3_BROWSE      := "N"                    
          SX3->X3_F3          :=  ""
          SX3->( MsUnlock() )
        EndIf
        
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'LEM_IDPAR' , "X3_BROWSE" , "N"  } )
        aAdd( aUpdTask , { cEmpAnt , "SX3" , 'LEM_IDPAR' , "X3_F3" , ""  } )        
     EndIf
Return
