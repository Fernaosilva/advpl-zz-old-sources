#INCLUDE "UPDSGACH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 2
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA25()
Inclusao dos campos referentes ao cadastro de Produtos

@author  Elynton Fellipe Bazzo
@since   02/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
User Function UPDSGA25()

	Local cModulo := "SGA"
	Local bPrepar := {|| UPDSGA25INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| }

	NGCriaUpd( cModulo,bPrepar,nVersao )
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA25INI()
Funcao que carrega variaveis para alteracao do dicionario.

@author  Elynton Fellipe Bazzo
@since   02/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function UPDSGA25INI()

	aSX2 := {}
	aSX3 := {}
	
	//-------------------
	//PREPARANDO SX2 
	//-------------------
	aAdd(aSX2,{"SB1",Nil,Nil,Nil,Nil,Nil,Nil})
	
	//------------------
	//PREPARANDO SX3 
	//------------------
	aAdd(aSX3,{	'SB1',Nil,'B1_ORIGIBA','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0697,STR0697,STR0697,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR1098,STR1098,STR1098,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0698,;//Box Port.
					STR0698,;//Box Esp.
					STR0698,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3,{	'SB1',Nil,'B1_PROCED','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0372,STR0372,STR0372,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR1099,STR1099,STR1099,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0699,;//Box Port.
					STR0699,;//Box Esp.
					STR0699,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'SB1',Nil,'B1_ARMAZE','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0700,STR0700,STR0700,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0701,STR0701,STR0701,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("1234")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0702,;//Box Port.
					STR0702,;//Box Esp.
					STR0702,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//------------------
	//ºPREPARANDO HELP º
	//------------------
	aAdd(aHelp,{"B1_ORIGIBA",STR1098}) //"Informe a origem do IBAMA."
	aAdd(aHelp,{"B1_PROCED",STR1099}) //"Informe a Procedência do Resíduo."
	aAdd(aHelp,{"B1_ARMAZE",STR1104}) //"Informe o Tipo de Armazenamento do Resíduo."
	
Return