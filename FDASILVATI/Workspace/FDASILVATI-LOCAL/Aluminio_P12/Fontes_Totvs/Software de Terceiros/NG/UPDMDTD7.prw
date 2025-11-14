#Include "Protheus.ch"
#Include "UPDMDTCH.ch"

#define UPDVERSAO 2

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTD7
Update para criação do campo memo de resposta da tabela TOX

@return

@sample U_UPDMDTD7()

@author Jackson Machado	
@since 07/03/2014
/*/
//---------------------------------------------------------------------
User Function UPDMDTD7()

	Local cModulo := "MDT"
	Local bPrepar := { | | fInicio() }
	Local nVersao := UPDVERSAO
	Local bVerEmp := { | | fVerEmp() }
	
	NGCriaUpd( cModulo , bPrepar , nVersao , , bVerEmp )
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Função que carrega variaveis para alteração de dicionario.

@return

@sample fInicio()

@author Jackson Machado	
@since 07/03/2014
/*/    
//---------------------------------------------------------------------
Static Function fInicio()
	
	aSX2 := {}
	aSX3 := {}
	
	//------------------
	// PREPARANDO SX2
	//------------------
	
	aAdd( aSX2 , { "TOX" , Nil , Nil , Nil , Nil , Nil , "TOX_FILIAL+TOX_LAUDO+DTOS(TOX_DTREAL)+TOX_QUESTI+TOX_QUESTA+TOX_RESPOS" } )
	
	//------------------
	// PREPARANDO SIX
	//------------------
	aAdd( aSIX , { "TOX" , "1" , ;//INDICE//ORDEM
						"TOX_FILIAL+TOX_LAUDO+DTOS(TOX_DTREAL)+TOX_QUESTI+TOX_QUESTA+TOX_RESPOS" , ;//CHAVE
						STR0780 + "+" + STR0976 + "+" + STR0906 + "+" + STR0909 + "+" + STR0235 , ;//DESCRICAO //"Laudo + Data Realização + Questionário + Questão + Resposta"
						STR0780 + "+" + STR0976 + "+" + STR0906 + "+" + STR0909 + "+" + STR0235 , ;//DESCSPA //"Laudo + Data Realização + Questionário + Questão + Resposta"
						STR0780 + "+" + STR0976 + "+" + STR0906 + "+" + STR0909 + "+" + STR0235 , "S" , "S" , "" } )//DESCENG//PROPRI//SHOWPESQ//NICKNAME //"Laudo + Data Realização + Questionário + Questão + Resposta"
						
	//------------------
	// PREPARANDO SX3
	//------------------

	aAdd( aSX3 , { "TOX" , Nil , "TOX_DESCRI" , "M" , 10 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0041 , ;//X3_TITULO //"Descrição"
						STR0041 , ;//X3_TITSPA //"Descrição"
						STR0041 , ;//X3_TITENG //"Descrição"
						STR0041 , ;//X3_DESCRIC //"Descrição"
						STR0041 , ;//X3_DESCSPA //"Descrição"
						STR0041 , ;//X3_DESCENG //"Descrição"
						"@!" , "" , X3_EMUSO_USADO , "" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						"" , ;//X3_CBOX
						"" , ;//X3_CBOXSPA
						"" , ;//X3_CBOXENG
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "N" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
  
	//------------------
	// PREPARANDO HELP
	//------------------
	aAdd( aHelp , { "TOX_DESCRI" , STR0041 + "." , , , " " } ) // "Descrição"
	
Return  
//---------------------------------------------------------------------
/*/{Protheus.doc} fVerEmp
Verifica as aplicações necessárias para execução do Update

@return Lógico - Retorna verdadeiro caso todas as condições sejam aplicadas

@sample fVerEmp()

@author Jackson Machado	
@since 07/03/2014
/*/    
//---------------------------------------------------------------------
Static Function fVerEmp()
	
	Local lRet := .T.
		
	If !NGCADICBASE( "TMH_COMBO2" , "D" , "TMH" , .F. )
		NGUpdObserv(	STR0664 + " UPDMDT19" + CRLF + ; // "Para utilizar este processo é necessário executar a função "
						STR0665 + " 00000027882/2010." , .F. )// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
		lRet := .F.
	EndIf

Return lRet