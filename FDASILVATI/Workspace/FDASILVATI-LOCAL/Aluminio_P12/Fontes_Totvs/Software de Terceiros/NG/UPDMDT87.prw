#INCLUDE "Protheus.CH"
#INCLUDE "UPDMDTCH1.CH"

#DEFINE UPDVERSAO 2

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT87
Alteracao da tabela TO5 para deixar de utilizar o campo TO5_SEQUEN

@return Nil

@sample
U_UPDMDT87()

@author Jackson Machado
@since 22/07/2013
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDT87()

	Local cModulo := "MDT" 
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| }
	Local bVerEmp := {|| fVerEmp() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample
fInicio()

@author Jackson Machado
@since 22/07/2013
/*/
//---------------------------------------------------------------------
Static Function fInicio()
		
	aSX2      		:= {}
	aSX3      		:= {}
	aSX3Alter 		:= {}
	aSX6      		:= {}
	aSX7      		:= {}
	aSIX      		:= {}
	aHelp     		:= {}
	
	aAdd( aSX2 , { "TO5" , Nil , Nil , Nil , Nil , Nil , "TO5_FILIAL+TO5_LAUDO+TO5_CODAMB+TO5_CODFUN" } )
	
	//aArea := GetArea()
	//dbSelectArea( "SIX" )
	//dbSetOrder( 1 )
	//dbSeek( PadR( "TO5" , Len( SIX->INDICE ) ) + "1" )
	//RecLock( "SIX" , .F. )
	//SIX->CHAVE := "TO5_FILIAL+TO5_LAUDO+TO5_CODAMB+TO5_CODFUN" 
	//SIX->( MsUnLock() )
	//RestArea( aArea )
	aAdd( aSix , {	"TO5" ,"1" , "TO5_FILIAL+TO5_LAUDO+TO5_CODAMB+TO5_CODFUN" , ;
					STR0333 + " + " + STR0900 + " + " + STR0139 , ; //"Laudo"#"Ambiente"#"Função"
					STR0333 + " + " + STR0900 + " + " + STR0139 , ; //"Laudo"#"Ambiente"#"Função"
					STR0333 + " + " + STR0900 + " + " + STR0139 , "S" , "		" , " " , "S" } ) //"Laudo"#"Ambiente"#"Função"
	
	aAdd( aSX3Alter , { "TO5" , "TO5_SEQUEN" , "X3_USADO" , X3_NAOUSADO_USADO } )
	aAdd( aSX3Alter , { "TO5" , "TO5_SEQUEN" , "X3_RESERV" , X3_NAOUSADO_RESERV } )
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fVerEmp
Verifica se existem registros duplicados

@return Nil

@sample
fVerEmp()

@author Jackson Machado
@since 22/07/2013
/*/
//---------------------------------------------------------------------
Static Function fVerEmp()
	
	//Variaveis de Controle
	Local nX		:= 0
	Local nY		:= 0
	Local nRecTO5	:= 0
	Local cFilTO5	:= ""
	Local cLaudo	:= ""
	Local cCodAmb	:= ""
	Local cCodFun	:= ""
	Local cOldLaudo	:= ""
	Local lRet		:= .T.//Controle de Retorno
	Local aAreaTO5	:= {}
	Local aIncon	:= {}//Array de inconsistências
	
	dbSelectArea( "TO5" )
	dbSetOrder( 1 )
	dbGoTop()
	While TO5->( !Eof() )
		//Salva valores do Registro Atual
	    aAreaTO5	:= TO5->( GetArea() )
	    nRecTO5		:= TO5->( Recno() )
	    cFilTO5		:= TO5->TO5_FILIAL
		cLaudo		:= TO5->TO5_LAUDO
		cCodAmb		:= TO5->TO5_CODAMB
		cCodFun		:= TO5->TO5_CODFUN
	    //Percorre todos os outros registros da TO5
	    dbSelectArea( "TO5" )
		dbSetOrder( 1 )
		dbGoTop()
	    While TO5->( !Eof() )
	    	//Caso encontre um com a mesma chave e recno diferente
	    	If TO5->( TO5_FILIAL + TO5_LAUDO + TO5_CODAMB + TO5_CODFUN ) == cFilTO5 + cLaudo + cCodAmb + cCodFun .And. TO5->( Recno() ) <> nRecTO5
	    		lRet := .F.//Altera retorno para falso
	    		If ( nPosLau := aScan( aIncon , { | x | x[ 1 ] + x[ 2 ] == cFilTO5 + cLaudo } ) ) > 0//Verifica se o laudo já possui inconsistência
	    			If aScan( aIncon[ nPosLau , 3 ] , { | x | x[ 3 ] == TO5->( Recno() ) } ) == 0//Caso possua, verifica se o recno já foi considerado
		    			aAdd( aIncon[ nPosLau , 3 ] , { TO5->TO5_CODAMB , TO5->TO5_CODFUN , TO5->( Recno() ) } )
		    		EndIf
	    		Else
	    			//Caso nao possua, adiciona no array de inconsistências o laudo inicial e o registro atual
		    		aAdd( aIncon , { cFilTO5 , cLaudo , { { cCodAmb , cCodFun , nRecTO5 } } } )
		    		aAdd( aIncon[ Len( aIncon ) , 3 ] , { TO5->TO5_CODAMB , TO5->TO5_CODFUN , TO5->( Recno() ) } )
		    	EndIf
	    	EndIf
	    	TO5->( dbSkip() )
	    End
	    RestArea( aAreaTO5 )
		TO5->( dbSkip() )
	End
	
	If !lRet//Caso tenha inconsistências, monta Memo do Update
		NGUpdObserv( STR0898 , .F. )//"Inconsistência de Base - Favor rever a tabela TO5 para que nenhum registro de chave TO5_FILIAL+TO5_LAUDO+TO5_CODAMB+TO5_CODFUN fique duplicado."
		NGUpdObserv( STR0899 , .F. )//"Descritivo de Inconsistência:"
		For nX := 1 To Len( aIncon )
			NGUpdObserv( STR0025 + ": " + aIncon[ nX , 1 ] + "; " + STR0333 + ":" + aIncon[ nX , 2 ] , .F. )//"Filial"##"Laudo"
			For nY := 1 To Len( aIncon[ nX , 3 ] )
				NGUpdObserv( "	" + STR0900 + ":" + aIncon[ nX , 3 , nY , 1 ] + ";" + STR0139 + ":" + aIncon[ nX , 3 , nY , 2 ] + ";" + "Recno" + ":" + cValToChar( aIncon[ nX , 3 , nY , 3 ] ) , .F. )//"Ambiente"##"Função"
			Next nY
		Next nX
	EndIf
	
Return lRet