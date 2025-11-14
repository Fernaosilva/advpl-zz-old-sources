#include "Totvs.ch"
#INCLUDE "UPDMDTCH1.ch"

#Define UPDVERSAO 1
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTC9
Cria os campos obrigatórios do eSocial para Integração com o Afastamento 

@return Nil

@sample U_UPDMDTC9()

@author Jackson Machado
@since 23/05/2016
@version 1.0
/*/ 
//---------------------------------------------------------------------
User Function UPDMDTC9()
	
	Local cModulo := "MDT" 
	Local bPrepar := { | | fInicio() }
	Local bVerEmp := { | | fVerEmp() }
	Local nVersao := UPDVERSAO
	NGCriaUpd( cModulo , bPrepar , nVersao , , bVerEmp )
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample fInicio()

@author Jackson Machado
@since 29/09/2015
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	
	aSX2 := {}
	aSX3 := {}
	aSIX := {}
	aSX7 := {}
	aSX9 := {}
	aHelp := {}
	
	//Tabelas utilizadas
	aAdd( aSX2 , { "TMK" } )
	aAdd( aSX2 , { "TNP" } )
	aAdd( aSX2 , { "TNY" } )
	
	//---------------------------------------------
	//Adequacao Estado - Emitentes
	//---------------------------------------------
	
	//-----------------
	// Alterando TMK
	//-----------------
		//Unidade da federação do médico responsável pelo exame médico.
		aAdd(aSX3,{	"TMK",Nil,"TMK_UF","C",TamSX3("CC2_EST")[1],0,; 	   		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0861, STR0861, STR0861,;		 		//Titulo //"UF Ent."
					STR0862, STR0862, STR0862,;				//Descrição//"UF Ent. Classe"
					"@!",;									//Picture
					"If(!Empty(M->TMK_UF),EXISTCPO('SX5','12'+M->TMK_UF),.T.)",;//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"12",1,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//-----------------
	// Alterando TNP
	//-----------------
		//Unidade da federação do médico responsável pelo exame médico.
		aAdd(aSX3,{	"TNP",Nil,"TNP_UF","C",TamSX3("CC2_EST")[1],0,; 	   		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0861, STR0861, STR0861,;		 		//Titulo //"UF Ent."
					STR0862, STR0862, STR0862,;				//Descrição//"UF Ent. Classe"
					"@!",;									//Picture
					"If(!Empty(M->TNP_UF),EXISTCPO('SX5','12'+M->TNP_UF),.T.)",;//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"12",1,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------
	// Alterando TNY
	//-----------------
		//Tipo de Afastamento eSocial
		aAdd(aSX3,{	"TNY",Nil,"TNY_TPEFD","C",TamSX3("R8_TPEFD")[1],0,; 	   		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1288, STR1288, STR1288,;		 		//Titulo //"Mot. Afast."
					STR1289, STR1289, STR1289,;				//Descrição//"Motivo de Afastamento"
					"@!",;									//Picture
					"Vazio() .Or. ValidRCC('S048',M->TNY_TPEFD,1,2)",;//Valid
					X3_EMUSO_USADO,;						//Usado
					"",;									//Relacao
					"S48",1,X3_USADO_RESERV,"","",;			//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
					"",;									//VldUser
					"","","",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","3",; 						//PictVar,When,Ini BRW,GRP SXG,Folder		
					"S","","",""," "," "}) 					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	//-----------------
	// Criacao de HELP
	//-----------------	
		//Unidade da federação do médico responsável pelo exame médico.
		aAdd( aHelp , { "TMK_UF" , STR0881 } )//CAMPO//DESCRICAO //"Informar o Distrito do médico responsável pelo exame médico.", "Informar a Unidade da federação do médico responsável pelo exame médico."
		//Unidade da federação do médico responsável pelo exame médico.
		aAdd( aHelp , { "TNP_UF" , STR0881 } )//CAMPO//DESCRICAO //"Informar o Distrito do médico responsável pelo exame médico.", "Informar a Unidade da federação do médico responsável pelo exame médico."
		//Tipo de Afastamento eSocial
		aAdd( aHelp , { "TNY_TPEFD" , STR1290 } )//CAMPO//DESCRICAO //"Tipo de Afastamento eSocial."
							
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fVerEmp
Função de verificação, para análisar a possibilidade de execução 
 do UPDATE.

@author Jackson Machado
@since 23/05/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fVerEmp()
	
	Local lRet := .T.
	
	If !NGCADICBASE("R8_TPEFD","A","SR8",.F.)
		NGUpdObserv( STR1291 ,.F.)//"Não foi possível aplicar o UPDATE. Há inconsistência no ambiente. Favor aplicar atualizações referentes ao eSocial do SIGAGPE."
		lRet := .F.
	EndIf
	
Return lRet