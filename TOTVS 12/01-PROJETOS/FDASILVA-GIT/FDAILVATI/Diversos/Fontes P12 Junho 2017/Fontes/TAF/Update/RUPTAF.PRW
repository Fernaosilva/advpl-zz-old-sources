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
		
			//Realiza a chamada da função refente aos índices ( SIX )
			FAtuTafSX1( nX )
		
			//Realiza a chamada da função refente aos índices ( SIX )
			FAtuTafSIX( nX )

			//Realiza a chamada da função refente aos campos ( SX2 )
			FAtuTafSX2( nX )
			
			//Realiza a chamada da função refente aos campos ( SX3 )
			FAtuTafSX3( nX )

			//Realiza a chamada da função refente aos gatilhos ( SX7 )
			FAtuTafSX7( nX )
			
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

Realiza a atualização do dicionário de dados SX3( Campos )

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
		
		aAdd( aUpdTask, { cEmpAnt, "SX3", "C9Q_DCODCA", "X3_VISUAL", "V" } )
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
	
	If SX3->( MsSeek("CMF_DNRPRO") )
		If RecLock("SX3", .F.)
			SX3->X3_RELACAO := 'Iif(!INCLUI .and. !Empty(CMF->CMF_NRPROC),Posicione("C1G",8,xFilial("C93")+CMF->CMF_NRPROC,"C1G_NUMPRO"),"")'                    
			SX3->( MsUnlock() )
		EndIf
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
	SX9->( DBSetOrder( 1 ) )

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

EndIf		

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
Local cKey			as character
Local aHelpPor	as array
Local aHelpEng	as array
Local aHelpSpa	as array
Local lUpdate		as logical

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
