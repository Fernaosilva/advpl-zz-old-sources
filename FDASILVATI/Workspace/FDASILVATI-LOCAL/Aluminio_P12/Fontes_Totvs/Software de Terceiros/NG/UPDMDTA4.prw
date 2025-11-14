#Include "Protheus.ch"
#Include "UPDMDTCH.ch"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTA4
Update para criação do campo Data de início na tabela TNQ

@return

@sample U_UPDMDTA4()

@author Jean Pytter da Costa	
@since 11/07/2014
/*/
//---------------------------------------------------------------------
User Function UPDMDTA4()

	Local cModulo := "MDT"
	Local bPrepar := { | | fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := { | | fFinal() }
	
	NGCriaUpd( cModulo , bPrepar , nVersao , bFinish )
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Função que carrega variaveis para alteração de dicionario.

@return

@sample fInicio()

@author Jean Pytter da Costa	
@since 11/07/2014
/*/    
//---------------------------------------------------------------------
Static Function fInicio()
	
	aSX3 := {}
		
	//------------------
	// PREPARANDO SX3
	//------------------

	aAdd( aSX3 , { "TNQ" , Nil , "TNQ_DTINIC" , "D" , 8 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0209 , ;//X3_TITULO //"Data Início"
						STR0209 , ;//X3_TITSPA //"Data Início"
						STR0209 , ;//X3_TITENG //"Data Início"
						STR0209 , ;//X3_DESCRIC //"Data Iníc.do Participante" 
						STR0209 , ;//X3_DESCSPA //"Data Iníc.do Participante" 
						STR0209 , ;//X3_DESCENG //"Data Iníc.do Participante"
						"" , "A660DTCAND(2)" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "S" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
  
	//------------------
	// PREPARANDO HELP
	//------------------
	aAdd( aHelp , { "TNQ_DTINIC" , STR1356 + "." , , , " " } ) //"Data de início do participante na CIPA" 
	
Return  

//---------------------------------------------------------------------
/*/{Protheus.doc} fFinal
Define qual vai ser a funcionalidade do campo criado.

@return .T.
@sample fFinal()

@author Jean Pytter da Costa	
@since 11/07/2014
/*/    
//---------------------------------------------------------------------
Static Function fFinal()

	Local nAviso := Aviso( "DTCOMMAN" , STR1353 + STR1354 + STR1355 , { STR1357 , STR0209 } )//"Vazia"###"Data Início"
	//"Este update cria a data de início do componente no Mandato para fins de validação das abstenções de reuniões."
	//"Caso a data fique vazia, não validará datas na reunião, apenas a presença ou não deste, caso esteja preenchida vai considerar apenas as reuniões posteriores a entrada."
	//"Deseja manter esta data vazia ou preencher com a data de início do Mandato ?"
	
	If nAviso == 2
		dbSelectArea( "TNQ" )
		dbSetOrder( 1 )
		dbGoTop()
		While TNQ->( !Eof() )
			dbSelectArea( "TNN" )
			dbSetOrder( 1 )
			dbSeek( xFilial( "TNN" , TNQ->TQN_FILIAL ) + TNQ->TNQ_MANDAT )
			If !Empty( TNN->TNN_DTINIC )
				RecLock( "TNQ" , .F. )
				TNQ->TNQ_DTINIC := TNN->TNN_DTINIC
				TNQ->( MsUnLock() )
			EndIf
			TNQ->( dbSkip() )		
		End	
	EndIf
	
	If FindFunction( "NGSX3ORDER" )
		NGSX3ORDER( "TNQ_DTINIC" , "TNQ" , "TNQ_MAT" )
	EndIf
	
Return .T.