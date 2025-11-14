#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#DEFINE _nVersao 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT90
Update que cria o campo TC_SEQUEN.
Campo sequencial que atualiza ordem na estrutura de bens.

@author Elynton Fellipe Bazzo
@since 07/04/2014
@version P11
/*/
//---------------------------------------------------------------------

User Function UPDMNT90()

	Local cModulo := "MNT"
	Local bPrepar := {||fInicioU90() }
	Local nVersao := _nVersao
	Local bFinish := {|| }
	
	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicioU90
Função que cria o campo TC_SEQUEN.

@author Elynton Fellipe Bazzo
@since 07/04/2014
@version P11
/*/
//--------------------------------------------------------------------- 

Static Function fInicioU90()
	
	aSX2  := {}
	aSix  := {}
	aSX3  := {}
	aHelp := {}
	
	//------------------------
	// PREPARANDO SX2 - TABELA
	//------------------------
	aAdd( aSX2, { "STC" } )
	
	//-------------------------
	// PREPARANDO SIX - INDICES
	//-------------------------
	aAdd( aSix, { "STC","8","TC_FILIAL+TC_CODBEM+STR(TC_SEQUEN,6)+TC_COMPONE",;
				STR0437,; //"Bem + Sequencial + Componente"
				STR0437,; //"Bem + Sequencial + Componente"
				STR0437,"S","S"}) //"Bem + Sequencial + Componente"

	//------------------------
	// PREPARANDO SX3 - CAMPOS
	//------------------------
	aAdd(aSX3,{	"STC",Nil,"TC_SEQUEN","N",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0434,STR0434,STR0434,; //"Sequencial"
				STR0435,STR0435,STR0435,;//"Sequência Ordinal"
				"999999",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aHelp,{"TC_SEQUEN",STR0436,Nil,Nil}) // "Código sequencial na estrutura de bens."

Return