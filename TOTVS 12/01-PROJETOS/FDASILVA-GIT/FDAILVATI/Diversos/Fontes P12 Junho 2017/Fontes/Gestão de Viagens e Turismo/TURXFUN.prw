#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURXFUN.CH'

/*/{Protheus.doc} TA018F3
Função utilizada que exibe uma tela com os dados de campos na SX3 de um Alias informado
para se ser utulizado em pesquisas padrões específicas.
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@param cAlias, Caracter, Alias da Tabela que se deseja exibir os campos para seleção
@return Logico Indica se a operação ocorreu com sucesso
/*/
Function TRF3SX3( cAlias )
	
	Local	aCpos	:=	{}  //Array com os dados
	Local	aRet	:=	{}  //Array do retorno da opcao selecionada
	Local	oDlg	:=	Nil //Objeto Janela
	Local	oLbx	:=	Nil //Objeto List box
	Local	cTitulo	:=	STR0004  // Campos do sitema
	Local	lRet	:=	.F.
	Local	aArea	:=	GetArea()
	
	DbSelectArea( "SX3" )
	SX3->( DbSetOrder( 1 ) )
	SX3->( DbSeek( cAlias ) )
	
	Do While ! SX3->( Eof() ) .And. X3_ARQUIVO == cAlias
		
		If X3USO( SX3->X3_USADO ) .AND. SX3->X3_CONTEXT <> "V"
			
			aAdd( aCpos, { SX3->X3_CAMPO, X3Titulo() , X3Descric() } )
			
		End If
		
		SX3->( DbSkip() )
		
	End Do
	
	If Len( aCpos ) > 0
		
		DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0 , 0 TO 240 , 500 PIXEL
		
		@ 10 , 10 LISTBOX oLbx FIELDS HEADER STR0001 , STR0002 , STR0003  SIZE 230 , 95 OF oDlg PIXEL // CAMPO , TITULO , DESCRICAO
		
		oLbx:SetArray( aCpos )
		oLbx:bLine		:= { | | { aCpos[oLbx:nAt , 1 ] , aCpos[ oLbx:nAt , 2 ] , aCpos[ oLbx:nAt , 3 ] } }
		oLbx:bLDblClick	:= { | | { oDlg:End() , aRet := { oLbx:aArray[ oLbx:nAt , 1 ] , oLbx:aArray[ oLbx:nAt , 2 ] , oLbx:aArray[ oLbx:nAt,3 ] } } }
		
		DEFINE SBUTTON FROM 107 , 213 TYPE 1 ACTION ( oDlg:End() , aRet := { oLbx:aArray[ oLbx:nAt , 1 ] , oLbx:aArray[ oLbx:nAt , 2 ] , oLbx:aArray[ oLbx:nAt,3 ] } ) ENABLE OF oDlg
		
		ACTIVATE MSDIALOG oDlg CENTER
		
		If Len( aRet ) > 0
			
			lRet	:=	.T.
			SX3->( dbSetOrder( 2 ) )
			SX3->( dbSeek( aRet[ 1 ] ) )
			
		End If
		
	End If
	
	RestArea( aArea )
	
Return lRet
/*/{Protheus.doc} TA018X3Tit
Função utilizada para retornar o título ou a descrição de um campo
esta função tem a finalidade de ser utilizada em inicializadores de campo e/ou browser
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@param cCampo, Caracter, Nome técnico do campo
@param nTipo, Numérico, Tipo de Retorno desejado -> 1 = Titulo do Campo , 2 = Descricao do Campo
@return Caracter Título ou Descrição do campo
/*/
Function TRX3TitDsc( cCampo , nTipo)
	
	Local	cRet		:=	''
	Local	aArea	:=	GetArea()
	Default	cTipo	:=	1
	
	DbSelectArea( 'SX3' )
	DbSetOrder( 2 )
	
	If DbSeek( cCampo )
		
		If nTipo == 1
			
			cRet	:=	X3Titulo()
			
		Else
			
			cRet	:=	X3Descric()
			
		End If
		
	End If
	
	RestArea( aArea )
	
Return cRet
