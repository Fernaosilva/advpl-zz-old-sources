#include 'protheus.ch'
#include 'parmtype.ch'

#DEFINE X3_USADO_EMUSO          "€€€€€€€€€€€€€€ "   //TORNA USADO POR TODOS OS MODULOS
#DEFINE X3_USADO_USADOKEY       "€€€€€€€€€€€€€€°"   //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_USADO_NAOUSADO       "€€€€€€€€€€€€€€€"   //TORNA NAO USADO PELOS MODULOS
#DEFINE X3_RES                  "€€"                //PERMITE ALTERAR OBRIGATORIO, BROWSE E FORMATO
#DEFINE X3_RESER                "þÀ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS
#DEFINE X3_RESER_ALTERA_TAM     "–À"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO
#DEFINE X3_RESER_ALT_TAM_DEC    "Ü+"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESER_NUMERICO       "øÇ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESERKEY             "ƒ€"                //PERMITE ALTERAR SOMENTE O BROWSE DO USO
#DEFINE X3_RESNAO               "›€"                //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_OBRIGATORIO          "Á€"                //TORNA OBRIGATORIO
#DEFINE X3_NAOOBRIGAT           "šÀ"                //TORNA NAO OBRIGATORIO

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

Function UPDOG00016()
	Local 	nx :=	0
	Local   cTCBuild  := "TCGetBuild"
	Local 	cUpdate	  := "UPDATE: UPDOG00016"	
    //------------------------------------
    // ***********************************
    // #### INFORMAR O NOME DO UPDATE ####
    // ***********************************
    //------------------------------------  
    AutoGrLog( cUpdate )

	oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..." )
	oProcess:IncRegua2( "Atualizando campos/índices" )

	// Alteração física dos arquivos
	__SetX31Mode( .F. )

	If FindFunction(cTCBuild)
		cTopBuild := &cTCBuild.()
	EndIf

	For nX := 1 To Len( aArqUpd )

		If Select( aArqUpd[nX] ) > 0
			dbSelectArea( aArqUpd[nX] )
			dbCloseArea()
		EndIf

		X31UpdTable( aArqUpd[nX] )

		If __GetX31Error()
			Alert( __GetX31Trace() )
			MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
			AutoGrLog( "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] )
		EndIf

		If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
			TcInternal( 25, "OFF" )
		EndIf

	Next nX
	
	//------------------------------------
	// Criando Tabelas com O AJUSTA
	//------------------------------------
	If .not. AliasIndic("NKN") 
		fAjusta('NKN')	//--Criando a NN8
		AutoGrLog( 'Criada a tabela NKN' )
	EndIF
	
	AutoGrLog( Replicate( "-", 128 ) )
	AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
	AutoGrLog( Replicate( "-", 128 ) )
	
Return

// Executa Ajusta de Tabelas que temos que Criar
Static Function Fajusta(cTab)

	Private cgrupo 		:= SM0->M0_CODIGO
	Private lApagarMV	:= .f.
	
	//Set Deleted Off
	
	//#IFDEF TOP
	//	TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
	//#ENDIF
	
	/** Criando SX1 **/
	dbSelectArea("SX1")
	dbSetOrder(1)
	&( "StaticCall( Ajusta" + AllTrim(ctab) + ", AjustaSX1 )" ) //"StaticCall( Ajusta"
	
	/** Criando SX2 **/
	dbSelectArea("SX2")
	dbSetOrder(1)
	&( "StaticCall( Ajusta" + AllTrim(ctab)  + ", AjustaSX2 )" ) //"StaticCall( Ajusta"
	
	/** Criando SX3 **/
	dbSelectArea("SX3")
	dbSetOrder(1)
	&( "StaticCall( Ajusta" + AllTrim(ctab) + ", AjustaSX3 )" )
	
	/** Criando SIX **/
	dbSelectArea("SIX")
	dbSetOrder(1)
	&( "StaticCall( Ajusta" + AllTrim(ctab) + ", AjustaSIX )" )
	
	/** Criando SX5 **/
	dbSelectArea("SX5")
	&( "StaticCall( Ajusta" + AllTrim(ctab) + ", AjustaSX5 )" )
	
	/** Criando SX6 **/
	dbSelectArea("SX6")
	dbSetOrder(1)
	&( "StaticCall( Ajusta" + AllTrim(ctab) + ", AjustaSX6 )" )
	
	/** Criando SX7 **/
	dbSelectArea("SX7")
	dbSetOrder(1)
	&( "StaticCall( Ajusta" + AllTrim(ctab) + ", AjustaSX7 )" )
	
	/** Criando SX9 **/
	dbSelectArea("SX9")
	dbSetOrder(1)
	&( "StaticCall( Ajusta" + AllTrim(ctab) + ", AjustaSX9 )" )
	
	/** Criando SXA **/
	dbSelectArea("SXA")
	dbSetOrder(1)
	&( "StaticCall( Ajusta" + AllTrim(ctab) + ", AjustaSXA )" )
	
	/** Criando SXB **/
	dbSelectArea("SXB")
	dbSetOrder(1)
	&( "StaticCall( Ajusta" + AllTrim(ctab) + ", AjustaSXB )" )

	//Set Deleted On

Return()