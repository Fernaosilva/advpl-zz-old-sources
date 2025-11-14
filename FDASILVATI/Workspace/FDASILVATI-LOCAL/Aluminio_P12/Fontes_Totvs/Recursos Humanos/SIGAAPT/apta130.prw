#INCLUDE "protheus.ch"           		
#INCLUDE "apta130.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma     ณAPTA130   บ Autor ณ TANIA BRONZERI                บ Data ณ 22/04/2004  บฑฑ
ฑฑฬอออออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao    ณ Cadastro de Siglas de Registros de Classe                             บฑฑ
ฑฑบ             ณ                                                                       บฑฑ
ฑฑฬอออออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso          ณ Cadastro de Siglas de Registros de Classe                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณTania	    ณ 05/04/2005ณ Ficha         ณ Incluida rotina de verificacao do idioma  ณฑฑ
ฑฑณ             ณ           ณ 001083/2005-00ณ para montagem da tela.                    ณฑฑ
ฑฑณTania	    ณ 02/08/2006ณ 00096508      ณ Incluida a chamada da funcao Re8Testem(), ณฑฑ
ฑฑณ             ณ           ณ               ณ para criar o identificador profissional   ณฑฑ
ฑฑณ             ณ           ณ               ณ TST, e tirar a obrigatoriedade do CPF na  ณฑฑ
ฑฑณ     	    ณ           ณ               ณ RD0 - Pessoa.                             ณฑฑ
ฑฑณTania	    ณ 30/10/2006ณ 00103903      ณ Criados arrays dos campos da RE8 por idio-ณฑฑ
ฑฑณ             ณ           ณ               ณ ma para montagem do browse.               ณฑฑ
ฑฑณLuiz         | 05/12/2006ณ Melhoria      ณ Inclusao da funcao MenuDef() para         ณฑฑ  
ฑฑณGustavo      ณ-----------ณ---------------ณ versao 9.12                               ณฑฑ 
ฑฑณJonatas	    ณ 26/09/2007ณ  000000133521 ณ Ajuste em MenuDef() p/ habilitar pesquisa ณฑฑ
ฑฑณ     	    ณ-----------ณ---------------ณ nas opcoes do menu funcional.             ณฑฑ
ฑฑณAbel Ribeiro ณ 23/09/2008ณ  000000147629 ณ Ajuste no array aCposIdioma para mostrar  ณฑฑ
ฑฑณ             ณ-----------ณ---------------ณ campos corretamente qdo for exclusao      ณฑฑ
ฑฑณAlceu Pereiraณ21/01/2009 ณ83852008       ณInclusao da funcao AjustaSx3() para que o  ณฑฑ
ฑฑณ				ณ		    ณ			    ณcampo RE8_IDENT aceite somente numeros.	ณฑฑ
ฑฑณAldo Marini  ณ20/05/2013 ณTHFMGZ         ณInclusao da validacao na funcao AjustaSx3()ณฑฑ
ฑฑศอออออออออออออฯอออออออออออฯอออออออออออออออฯอออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Function APTA130 ( cAlias , nReg , nOpc , lExecAuto , lMaximized )

Local aArea			:= GetArea()
Local aIndexRE8		:= {}						
Local aBrowse		:= {}			
Local lExistOpc		:= ( ValType( nOpc ) == "N" )
Local uRet
Local lValida

Private cCadastro	:= OemToAnsi(STR0001)				//"Cadastro de Siglas Registros de Classe"    

AjustaSx3()
Re8Testem()

 
Begin Sequence

	cAlias	:= "RE8"
	dbSelectArea("RE8")

	
    Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina

		
	IF ( lExistOpc )
	
		DEFAULT nReg	:= ( cAlias )->( Recno() )
		IF !Empty( nReg )
			( cAlias )->( MsGoto( nReg ) )
		EndIF
	
		DEFAULT lExecAuto := .F.
		IF ( lExecAuto )
	
			nPos := aScan( aRotina , { |x| x[4] == nOpc } )
			IF ( nPos == 0 )
				Break
			EndIF
			bBlock := &( "{ |a,b,c,d| " + aRotina[ nPos , 2 ] + "(a,b,c,d) }" )
			uRet := Eval( bBlock , cAlias , nReg , nPos )
			
		Else
			
			DEFAULT lMaximized := .F.
			uRet := Apta130Mnt( cAlias , nReg , nOpc , lMaximized )
			
		EndIF
	
	Else
		IF __LANGUAGE == "SPANISH"    
			aAdd(aBrowse,{"Identific.","RE8_IDENT" })
			aAdd(aBrowse,{"Descripcion","RE8_IDSCSP"})
			aAdd(aBrowse,{"Sigla","RE8_SIGLA" })
			aAdd(aBrowse,{"Des.Sigla","RE8_DSCSPA"})
			mBrowse( 6,1,22,75,"RE8",aBrowse) 
		ELSEIF __LANGUAGE == "ENGLISH" 
			aAdd(aBrowse,{"Identific.","RE8_IDENT" })
			aAdd(aBrowse,{"Ident.Descr.","RE8_IDSCEN"})
			aAdd(aBrowse,{"Sigla","RE8_SIGLA" })
			aAdd(aBrowse,{"Description","RE8_DSCENG" })
			mBrowse( 6,1,22,75,"RE8",aBrowse) 
		ELSE                                          
			aAdd(aBrowse,{"Identific.","RE8_IDENT" })
			aAdd(aBrowse,{"Descricao" ,"RE8_IDESCR"})
			aAdd(aBrowse,{"Sigla","RE8_SIGLA" })
			aAdd(aBrowse,{"Des.Sigla","RE8_DESCR" })
			mBrowse( 6,1,22,75,"RE8",aBrowse)          
		ENDIF
	EndIF

End Sequence

RestArea( aArea )

Return( uRet )

/*
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFuno    ณAPTA130VisณAutorณTania Bronzeri           ณ Data ณ22/04/2004ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescrio ณCadastro de Siglas de Registros de Classe ( Visualizar ) 	ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<vide parametros formais>          							ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<vide parametros formais>          							ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGenerico  	                                                ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Function APTA130Vis ( cAlias , nReg )
Return( Apta130Mnt( cAlias , nReg , 2 , .F. ) )

/*
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFuno    ณAPTA130IncณAutorณTania Bronzeri           ณ Data ณ22/04/2004ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescrio ณCadastro de Siglas de Registros de Classe ( Incluir )	   	ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<vide parametros formais>          							ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<vide parametros formais>          							ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGenerico  	                                                ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Function APTA130Inc( cAlias , nReg )
Return( Apta130Mnt( cAlias , nReg , 3 , .F. ) )

/*
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFuno    ณApta130MntณAutorณTania Bronzeri           ณ Data ณ22/04/2004ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescrio ณCadastro de Siglas de Registros de Classe ( Manutencao )	ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ<vide parametros formais>          							ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ<vide parametros formais>          							ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณUso       ณGenerico  	                                                ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Function Apta130Mnt( cAlias , nReg , nOpc , lMaximized )

Local uRet
Local aCposIdioma	:= {}

cAlias				:= "RE8"
DEFAULT nReg		:= ( cAlias )->( Recno() )
DEFAULT nOpc 		:= 2
DEFAULT lMaximized	:= .T.
     
Begin Sequence
dbSelectArea("RE8")
	IF __LANGUAGE == "SPANISH"
		aCposIdioma	:=	{ "RE8_IDENT" , "RE8_IDSCSP" , "RE8_SIGLA" , "RE8_DSCSPA" }
	ELSEIF __LANGUAGE == "ENGLISH"               
		aCposIdioma	:=	{ "RE8_IDENT" , "RE8_IDSCEN" , "RE8_SIGLA" , "RE8_DSCENG" }
	ELSE                                          
		aCposIdioma	:=	{ "RE8_IDENT" , "RE8_IDESCR" , "RE8_SIGLA" , "RE8_DESCR" }
	ENDIF
	IF ( nOpc == 1 )
		uRet := PesqBrw( cAlias , nReg )
	ElseIF ( nOpc == 2 )
		uRet := AxVisual( cAlias , nReg , nOpc , aCposIdioma , NIL , NIL , NIL , NIL , lMaximized )
	ElseIF ( nOpc == 3 )
		uRet := AxInclui( cAlias , nReg , nOpc , aCposIdioma , NIL , NIL , NIL , If( IsInCallStack("APTA120"),.T., NIL ), NIL , NIL , NIL , NIL , NIL , lMaximized )
	ElseIF ( nOpc == 4 )
		uRet := AxAltera( cAlias , nReg , nOpc , aCposIdioma , NIL , NIL , NIL , NIL , NIL , NIL , NIL , NIL , NIL , NIL , lMaximized )
	ElseIF ( nOpc == 5 )   
	    IF !( Val ( RE8->RE8_IDENT ) == 0 )
			IF ChkDelRegs("RE8")
				uRet := AxDeleta( cAlias , nReg , nOpc , NIL , aCposIdioma , NIL , NIL , NIL , lMaximized )
			EndIF
		Else
			MsgInfo( OemToAnsi( STR0007 + CRLF + STR0008 ) , cCadastro ) //"A chave a ser excluida  de uso exclusivo da Microsiga." // "A mesma no pode ser excluida."
	    EndIF
 	EndIF

End Sequence
	
Return( uRet )

/*
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFuno    ณ MenuDef		ณAutorณ  Luiz Gustavo     ณ Data ณ19/12/2006ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescrio ณIsola opcoes de menu para que as opcoes da rotina possam    ณ
ณ          ณser lidas pelas bibliotecas Framework da Versao 9.12 .      ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ< Vide Parametros Formais >									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณ Uso      ณGPEA130                                                     ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณ Retorno  ณaRotina														ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ< Vide Parametros Formais >									ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/   

Static Function MenuDef()

/*/
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Define Array contendo as Rotinas a executar do programa      ณ
ณ ----------- Elementos contidos por dimensao ------------     ณ
ณ 1. Nome a aparecer no cabecalho                              ณ
ณ 2. Nome da Rotina associada                                  ณ
ณ 3. Usado pela rotina                                         ณ
ณ 4. Tipo de Transao a ser efetuada                          ณ
ณ    1 - Pesquisa e Posiciona em um Banco de Dados             ณ
ณ    2 - Simplesmente Mostra os Campos                         ณ
ณ    3 - Inclui registros no Bancos de Dados                   ณ
ณ    4 - Altera o registro corrente                            ณ
ณ    5 - Remove o registro corrente do Banco de Dados          ณ
ณ 5.                                                           ณ
ณ 6. Visualiza opcao no menu funcional(default .T.)            ณ
ณ 7. Habilita pesquisa antes de executar a opcao selecionada   ณ
ณ    (utilizado como .T. apenas nos casos em que a pesquisa    ณ
ณ    nao eh realizada via PesqBrw ou AxPesqui).                ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
Local aRotina := {			{ STR0002 ,	"AxPesqui"		,	0	,	1	,,	.F.	} ,;	//"Pesquisar"
	             			{ STR0003 ,	"Apta130Mnt"	,	0	,	2	,,	   	} ,;	//"Visualizar"
	             			{ STR0004 ,	"Apta130Mnt"	,	0	,	3	,, 	   	} ,;	//"Incluir"
	             			{ STR0005 ,	"Apta130Mnt"	,	0	,	4	,,	   	} ,;	//"Alterar"
	             			{ STR0006 ,	"Apta130Mnt"	,	0	,	5	,,	   	} ;		//"Excluir"
	               		}
Return aRotina


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบFuncao    ณAjustaSx3     บ Autor ณ Alceu Pereira     บ Data ณ 21/01/2009 บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณAjuste da tabela SX3                                          บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SX3 Cadastro de Reg. Classe                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AjustaSx3()

Local aArea		:= GetArea()

SX3->( dbSetOrder(2)) 

If SX3->( dbSeek("RE8_IDENT") )
	If (SX3->X3_PICTURE) = '@!'	
		Reclock( "SX3", .F.)
		SX3->X3_PICTURE	:= '@E 999'	
		MsUnlock()
	EndIf
	If Upper(AllTrim((SX3->X3_VALID))) = 'EXISTCHAV("RE8") .AND. NAOVAZIO()'	
		Reclock( "SX3", .F.)
		SX3->X3_VALID	:= 'EXISTCHAV("RE8") .AND. NAOVAZIO() .AND. FA130IDENT()'	
		MsUnlock()
	EndIf
EndIf		

SX3->( dbSetOrder(1))   
RestArea( aArea )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบFuncao    ณFA130IDENT    บ Autor ณ IP RH Inovacao    บ Data ณ 21/01/2009 บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณValidacado campo RE8_IDENT para nใo aceitar 000               บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SX3 Cadastro de Reg. Classe                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function FA130IDENT()
Local lRet := .F.
Local cVarID := &(ReadVar())

If cVarID > "000" .And. cVarID <= "999"   
	lRet := .T.
Else
	Aviso(STR0009,STR0010,{"Ok"},2,STR0001) // "Aten็ใo" ### "Cadastro de Siglas de Registros de Classe" ### "Conteudo invalido, digite entre 001 e 999"
Endif

Return lRet