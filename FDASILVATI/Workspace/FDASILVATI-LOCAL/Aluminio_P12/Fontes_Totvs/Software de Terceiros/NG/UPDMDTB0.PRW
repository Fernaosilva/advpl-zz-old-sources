#Include "Protheus.ch"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTB0
Adequações Biométrica
Criação de novos campos para correta leitura e gravação biométrica

@return Nil

@sample
U_UPDMDT70()

@author Jackson Machado
@since 09/10/2014
@version 1.0
/*/ 
//---------------------------------------------------------------------

User Function UPDMDTB0()

	Local cModulo := "MDT"
	Local bPrepar := { | | fInicio() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd( cModulo , bPrepar , nVersao )

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample
fInicio()

@author Jackson Machado
@since 09/10/2014
/*/
//---------------------------------------------------------------------
Static Function fInicio()

	aSX2      		:= {}
	aSX3      		:= {}
	aSX3Alter		:= {}
	aSX6      		:= {}
	aSX7      		:= {}
	aSX7Alter 		:= {}
	aSIX      		:= {}
	aHelp     		:= {}
	
	//---------------------
	// Utilizacao de SX2
	//---------------------
	aAdd( aSX2 , { "TKE" } )
	
	
	//-----------------
	// Criacao de SX3
	//-----------------
	//TKE - Cadastro de Digitais (MDT)
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG5" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 5" , ;//Titulo **** "Dig. Part. 5"
					"Dig. Part. 5" , ;//Titulo SPA **** "Dig. Part. 5"
					"Dig. Part. 5" , ;//Titulo ENG **** "Dig. Part. 5"
					"Dig. Part. 5" , ;//Descrição  **** "Dig. Part. 5"
					"Dig. Part. 5" , ;//Descrição SPA **** "Dig. Part. 5"
					"Dig. Part. 5" , ;//Descrição ENG **** "Dig. Part. 5"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG6" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 6" , ;//Titulo **** "Dig. Part. 6"
					"Dig. Part. 6" , ;//Titulo SPA **** "Dig. Part. 6"
					"Dig. Part. 6" , ;//Titulo ENG **** "Dig. Part. 6"
					"Dig. Part. 6" , ;//Descrição  **** "Dig. Part. 6"
					"Dig. Part. 6" , ;//Descrição SPA **** "Dig. Part. 6"
					"Dig. Part. 6" , ;//Descrição ENG **** "Dig. Part. 6"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG7" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 7" , ;//Titulo **** "Dig. Part. 7"
					"Dig. Part. 7" , ;//Titulo SPA **** "Dig. Part. 7"
					"Dig. Part. 7" , ;//Titulo ENG **** "Dig. Part. 7"
					"Dig. Part. 7" , ;//Descrição  **** "Dig. Part. 7"
					"Dig. Part. 7" , ;//Descrição SPA **** "Dig. Part. 7"
					"Dig. Part. 7" , ;//Descrição ENG **** "Dig. Part. 7"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG8" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 8" , ;//Titulo **** "Dig. Part. 8"
					"Dig. Part. 8" , ;//Titulo SPA **** "Dig. Part. 8"
					"Dig. Part. 8" , ;//Titulo ENG **** "Dig. Part. 8"
					"Dig. Part. 8" , ;//Descrição  **** "Dig. Part. 8"
					"Dig. Part. 8" , ;//Descrição SPA **** "Dig. Part. 8"
					"Dig. Part. 8" , ;//Descrição ENG **** "Dig. Part. 8"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG9" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 9" , ;//Titulo **** "Dig. Part. 9"
					"Dig. Part. 9" , ;//Titulo SPA **** "Dig. Part. 9"
					"Dig. Part. 9" , ;//Titulo ENG **** "Dig. Part. 9"
					"Dig. Part. 9" , ;//Descrição  **** "Dig. Part. 9"
					"Dig. Part. 9" , ;//Descrição SPA **** "Dig. Part. 9"
					"Dig. Part. 9" , ;//Descrição ENG **** "Dig. Part. 9"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG10" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 10" , ;//Titulo **** "Dig. Part. 10"
					"Dig. Part. 10" , ;//Titulo SPA **** "Dig. Part. 10"
					"Dig. Part. 10" , ;//Titulo ENG **** "Dig. Part. 10"
					"Dig. Part. 10" , ;//Descrição  **** "Dig. Part. 10"
					"Dig. Part. 10" , ;//Descrição SPA **** "Dig. Part. 10"
					"Dig. Part. 10" , ;//Descrição ENG **** "Dig. Part. 10"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG11" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 11" , ;//Titulo **** "Dig. Part. 11"
					"Dig. Part. 11" , ;//Titulo SPA **** "Dig. Part. 11"
					"Dig. Part. 11" , ;//Titulo ENG **** "Dig. Part. 11"
					"Dig. Part. 11" , ;//Descrição  **** "Dig. Part. 11"
					"Dig. Part. 11" , ;//Descrição SPA **** "Dig. Part. 11"
					"Dig. Part. 11" , ;//Descrição ENG **** "Dig. Part. 11"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG12" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 12" , ;//Titulo **** "Dig. Part. 12"
					"Dig. Part. 12" , ;//Titulo SPA **** "Dig. Part. 12"
					"Dig. Part. 12" , ;//Titulo ENG **** "Dig. Part. 12"
					"Dig. Part. 12" , ;//Descrição  **** "Dig. Part. 12"
					"Dig. Part. 12" , ;//Descrição SPA **** "Dig. Part. 12"
					"Dig. Part. 12" , ;//Descrição ENG **** "Dig. Part. 12"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG12" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 12" , ;//Titulo **** "Dig. Part. 12"
					"Dig. Part. 12" , ;//Titulo SPA **** "Dig. Part. 12"
					"Dig. Part. 12" , ;//Titulo ENG **** "Dig. Part. 12"
					"Dig. Part. 12" , ;//Descrição  **** "Dig. Part. 12"
					"Dig. Part. 12" , ;//Descrição SPA **** "Dig. Part. 12"
					"Dig. Part. 12" , ;//Descrição ENG **** "Dig. Part. 12"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG13" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 13" , ;//Titulo **** "Dig. Part. 13"
					"Dig. Part. 13" , ;//Titulo SPA **** "Dig. Part. 13"
					"Dig. Part. 13" , ;//Titulo ENG **** "Dig. Part. 13"
					"Dig. Part. 13" , ;//Descrição  **** "Dig. Part. 13"
					"Dig. Part. 13" , ;//Descrição SPA **** "Dig. Part. 13"
					"Dig. Part. 13" , ;//Descrição ENG **** "Dig. Part. 13"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG14" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 14" , ;//Titulo **** "Dig. Part. 14"
					"Dig. Part. 14" , ;//Titulo SPA **** "Dig. Part. 14"
					"Dig. Part. 14" , ;//Titulo ENG **** "Dig. Part. 14"
					"Dig. Part. 14" , ;//Descrição  **** "Dig. Part. 14"
					"Dig. Part. 14" , ;//Descrição SPA **** "Dig. Part. 14"
					"Dig. Part. 14" , ;//Descrição ENG **** "Dig. Part. 14"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG15" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 15" , ;//Titulo **** "Dig. Part. 15"
					"Dig. Part. 15" , ;//Titulo SPA **** "Dig. Part. 15"
					"Dig. Part. 15" , ;//Titulo ENG **** "Dig. Part. 15"
					"Dig. Part. 15" , ;//Descrição  **** "Dig. Part. 15"
					"Dig. Part. 15" , ;//Descrição SPA **** "Dig. Part. 15"
					"Dig. Part. 15" , ;//Descrição ENG **** "Dig. Part. 15"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG16" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 16" , ;//Titulo **** "Dig. Part. 16"
					"Dig. Part. 16" , ;//Titulo SPA **** "Dig. Part. 16"
					"Dig. Part. 16" , ;//Titulo ENG **** "Dig. Part. 16"
					"Dig. Part. 16" , ;//Descrição  **** "Dig. Part. 16"
					"Dig. Part. 16" , ;//Descrição SPA **** "Dig. Part. 16"
					"Dig. Part. 16" , ;//Descrição ENG **** "Dig. Part. 16"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG17" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 17" , ;//Titulo **** "Dig. Part. 17"
					"Dig. Part. 17" , ;//Titulo SPA **** "Dig. Part. 17"
					"Dig. Part. 17" , ;//Titulo ENG **** "Dig. Part. 17"
					"Dig. Part. 17" , ;//Descrição  **** "Dig. Part. 17"
					"Dig. Part. 17" , ;//Descrição SPA **** "Dig. Part. 17"
					"Dig. Part. 17" , ;//Descrição ENG **** "Dig. Part. 17"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG18" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 18" , ;//Titulo **** "Dig. Part. 18"
					"Dig. Part. 18" , ;//Titulo SPA **** "Dig. Part. 18"
					"Dig. Part. 18" , ;//Titulo ENG **** "Dig. Part. 18"
					"Dig. Part. 18" , ;//Descrição  **** "Dig. Part. 18"
					"Dig. Part. 18" , ;//Descrição SPA **** "Dig. Part. 18"
					"Dig. Part. 18" , ;//Descrição ENG **** "Dig. Part. 18"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG19" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 19" , ;//Titulo **** "Dig. Part. 19"
					"Dig. Part. 19" , ;//Titulo SPA **** "Dig. Part. 19"
					"Dig. Part. 19" , ;//Titulo ENG **** "Dig. Part. 19"
					"Dig. Part. 19" , ;//Descrição  **** "Dig. Part. 19"
					"Dig. Part. 19" , ;//Descrição SPA **** "Dig. Part. 19"
					"Dig. Part. 19" , ;//Descrição ENG **** "Dig. Part. 19"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd( aSX3 , { "TKE" , Nil , "TKE_DIG20" , "C" , 200 , 0 , ; 	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"Dig. Part. 20" , ;//Titulo **** "Dig. Part. 20"
					"Dig. Part. 20" , ;//Titulo SPA **** "Dig. Part. 20"
					"Dig. Part. 20" , ;//Titulo ENG **** "Dig. Part. 20"
					"Dig. Part. 20" , ;//Descrição  **** "Dig. Part. 20"
					"Dig. Part. 20" , ;//Descrição SPA **** "Dig. Part. 20"
					"Dig. Part. 20" , ;//Descrição ENG **** "Dig. Part. 20"
					"@!" , ;//Picture
					"" , ;//VALID
					X3_EMUSO_USADO , ;//USADO
					"" , ;//RELACAO
					"" , 1 , X3_USADO_RESERV , "" , "" , "S" , ;//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , ;//CBOX
					" " , ;//CBOX SPA
					" " , ;//CBOX ENG
					"" , "" , " " , "" , "" , "N" , "" , ;//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
					"" , "" , "" , "" } )//ChkSQL,IdxSrv,Idx,Ortogra
					
Return