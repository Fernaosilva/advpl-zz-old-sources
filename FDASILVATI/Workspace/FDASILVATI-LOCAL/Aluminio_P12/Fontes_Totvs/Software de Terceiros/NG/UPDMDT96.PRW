#include "protheus.ch"
#include "UPDMDTCH2.ch"

#define _nVersao 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT96	
UPDATE responsavel pela criação de TMH_RESPOS e a atribuição dos campo
TMH_COMBO e TMH_COMBO2 como não usados.

@return Nil

@sample U_UPDMDT96()

@author Guilherme Benkendorf
@since 06/03/2014
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDT96()

Local cModulo := "MDT"
Local bPrepar := {|| fInicio() }
Local bFinish := {|| fFinal() }
Local nVersao := _nVersao

NGCRIAUPD(cModulo,bPrepar,nVersao,bFinish)

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio	
Função de inicialização do UPDMDT96 v11.

@return Nil

@sample fInicio()

@author Guilherme Benkendorf
@since 06/03/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fInicio()

	aSX2      := {}
	aSX3      := {}
	aSx3Alter := {}
	aHelp     := {}

	//-----------------
	// Preparação SX2
	//-----------------
	
	aAdd(aSX2,{"TMH"})
	
	//-----------------
	// Preparação SX3
	//-----------------

	aAdd(aSX3,{ "TMH", Nil , "TMH_RESPOS" , "M" , 10 , 0 ,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					 STR0104, STR0104, STR0104                 ,; //Titulo //"Respostas"
					 STR0105, STR0105, STR0105                 ,; //"Respostas do Questionário"
					 "@!"                                      ,; //Picture
					 ""                                        ,; //Valid
					 X3_EMUSO_USADO                            ,; //Usado
					 ""                                        ,; //Relacao
					 "",0,X3_USADO_RESERV,"",""                ,; //F3,Nivel,Reserv,Check,Trigger
					 "","N","A","R",""                         ,; //Propri,Browse,Visual,Context,Obrigat
					 ""                                        ,; //VldUser
					 "","",""                                  ,; //Box Port.,Box Esp.,Box Ing.
					 "","MDT55WBOX(3)","","",""                ,; //PictVar,When,Ini BRW,GRP SXG,Folder		
					 "S","","",""," "," "                      }) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd( aSX3Alter, { "TMH", "TMH_COMBO"	, "X3_USADO"	, X3_NAOUSADO_USADO	} )
	aAdd( aSX3Alter, { "TMH", "TMH_COMBO2"	, "X3_USADO"	, X3_NAOUSADO_USADO	} )
	
	aAdd(aHelp,{"TMH_RESPOS"  , STR0106 } ) //"Informe as respostas do Questionário"

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fFinal	
Função de finalização do UPDMDT96 v11. Concatena os valores de TMH_COMBO
 e de TMH_COMBO2 em TMH_RESPOS.

@return Nil

@sample fFinal()

@author Guilherme Benkendorf
@since 06/03/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fFinal()
	
	dbSelectArea( "TMH" )
	dbSetOrder( 1 ) //TMH_FILIAL+TMH_QUESTI+TMH_QUESTA
	dbSeek( xFilial("TMH") )
	
	While TMH->( !Eof() ) .And. TMH->TMH_FILIAL == xFilial("TMH")
		
		If Empty( TMH->TMH_RESPOS )
			RecLock( "TMH", .F. )
				TMH->TMH_RESPOS := Alltrim( TMH->TMH_COMBO ) + Alltrim( TMH->TMH_COMBO2 )		
			TMH->( MsUnLock() )
		EndIf

		TMH->( dbSkip() )
	
	End
	
Return .T.